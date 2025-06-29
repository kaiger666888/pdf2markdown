Configuration Management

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

— AUTOSAR CONFIDENTIAL —

• Initial release

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Document Title** Specification of Update and

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 888

**Document Status** Final

**Part of Standard Release** 19-03

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

1 of 73

AUTOSAR AP Release 19-03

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

2 of 73

writing from the publisher.

AUTOSAR AP Release 19-03

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and abbreviations](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other functional clusters](#page-10-0) 11

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-17-0) 18

[8 API specification](#page-35-0) 36

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[7.1 Technical Overview](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.1 Software Package Management](#page-18-0) . . . . . . . . . . . . . . . . 19 [7.1.1.1 Software Package](#page-18-1) . . . . . . . . . . . . . . . . . . . 19 [7.1.1.2 Content of a Software Package](#page-19-0) . . . . . . . . . . . . 20 [7.1.1.3 Applications Persisted Data](#page-19-1) . . . . . . . . . . . . . . 20 [7.1.2 Runtime dependencies](#page-20-0) . . . . . . . . . . . . . . . . . . . . . 21 [7.1.3 Update scope and state management](#page-20-1) . . . . . . . . . . . . . 21 [7.2 Transferring Software Packages](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . 22 [7.3 Processing Software Packages](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . 25 [7.4 Status Reporting](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.5 Activation and Rollback](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.5.1 Activation](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.5.2 Rollback](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.5.3 Boot options](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.5.4 Finishing activation](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . 33 [7.6 Robustness against reset](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.6.1 Boot monitoring](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.7 Logging and history](#page-32-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.8 Version Reporting](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.9 SoftwareCluster lifecycle](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.10 Securing Software Updates](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . 35

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 Interfaces to Adaptive State Management](#page-10-1) . . . . . . . . . . . . . . . . 11 [5.2 UCM service over ara::com](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.3 Interfaces to Adaptive Crypto Interface](#page-10-3) . . . . . . . . . . . . . . . . . . 11 [5.4 Interfaces to Identity and Access Management](#page-11-0) . . . . . . . . . . . . . 12

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.3 Further applicable specification](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

3 of 73

AUTOSAR AP Release 19-03

[9 Service Interfaces](#page-36-0) 37

[9.1 Type definitions](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.1.1 TransferIdType](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.1.2 SwInfoName](#page-36-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.1.3 ByteVectorType](#page-36-4) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.1.4 SwPackageStateType](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . 38 [9.1.5 SwPackageInfoType](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . 38 [9.1.6 SwPackageInfoVectorType](#page-38-0) . . . . . . . . . . . . . . . . . . . 39 [9.1.7 SwClusterStateType](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . 39 [9.1.8 SwClusterInfoType](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . . 39 [9.1.9 SwClusterInfoVectorType](#page-39-0) . . . . . . . . . . . . . . . . . . . . 40 [9.1.10 LogLevelType](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [9.1.11 LogEntryType](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [9.1.12 LogVectorType](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [9.1.13 PackageManagerStatusType](#page-40-2) . . . . . . . . . . . . . . . . . . 41 [9.1.14 ActivateOptionType](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . 42 [9.1.15 ActionType](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [9.1.16 ResultType](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [9.1.17 GetHistoryType](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [9.1.18 GetHistoryVectorType](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . 43 [9.2 Service Interfaces](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [9.2.1 Provided Service Interfaces](#page-43-1) . . . . . . . . . . . . . . . . . . . 44 [9.2.1.1 Package Management](#page-43-2) . . . . . . . . . . . . . . . . . 44

[9.3 Application Errors](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [9.3.1 Application Error Domain](#page-51-1) . . . . . . . . . . . . . . . . . . . . 52 [9.3.1.1 UCMErrorDomain](#page-51-2) . . . . . . . . . . . . . . . . . . . 52

[10 Sequence diagrams](#page-53-0) 54

[A Not applicable requirements](#page-57-0) 58

[B Mentioned Class Tables](#page-58-0) 59

[C Interfaces to other Functional Clusters \(informative\)](#page-62-0) 63

[D Packages distribution within vehicle \(informative\)](#page-63-0) 64

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

4 of 73

[D.1 Overview](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [D.2 Packages distribution sequence diagrams](#page-64-0) . . . . . . . . . . . . . . . . 65 [D.2.1 UCM slave discovery](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . 65 [D.2.2 Collect information of present SWCLs in vehicle](#page-65-0) . . . . . . . 66

[C.1 Overview](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [C.2 Interfaces Tables](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [C.2.1 UCM update notification](#page-62-3) . . . . . . . . . . . . . . . . . . . . . 63

[10.1 Update process](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [10.2 Data transmission](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [10.3 Package processing](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [10.4 Activation](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57

AUTOSAR AP Release 19-03

[D.2.3 Action computation](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . 67 [D.2.3.1 Pull package from backend into vehicle](#page-66-1) . . . . . . . . 67 [D.2.3.2 Push package from backend into vehicle](#page-68-0) . . . . . . . 69 [D.2.4 Packages transfer from backend into targeted UCM](#page-68-1) . . . . . 69 [D.2.5 Package processing](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . 71 [D.2.6 Package activation](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . 72 [D.2.7 Package rollback](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . 73 [D.2.8 Campaign reporting](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . 73

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

5 of 73

AUTOSAR AP Release 19-03

<span id="page-5-0"></span>**1 Introduction and functional overview**

dynamic nature of the [AUTOSAR Adaptive Platform](#page-6-1).

• Receiving and buffering software updates

• Validating the outcome of a software update

[Management](#page-6-2) does not have to be located on the same ECU.

for:

tion

ure

above.

6 of 73

This software specification contains the functional description and interfaces of the functional cluster Update and Configuration Management which belongs to the [AUTOSAR Adaptive Platform](#page-6-1) Services. [Update and Configuration Man](#page-6-2)[agement](#page-6-2) has the responsibility of installing, updating and removing software on an [AUTOSAR Adaptive Platform](#page-6-1) in a safe and secure way while not sacrificing the

The [Update and Configuration Management](#page-6-2) functional cluster is responsible

• Checking that enough resources are available to ensure a software update

• Version reporting of the software present in the [AUTOSAR Adaptive Platform](#page-6-1)

• Performing software updates and providing log messages and progress informa-

• Providing rollback functionality to restore a known functional state in case of fail-

In addition to updating and changing software on the [AUTOSAR Adaptive Plat](#page-6-1)[form](#page-6-1), the [Update and Configuration Management](#page-6-2) is also responsible for updates and changes to the [AUTOSAR Adaptive Platform](#page-6-1) itself, including all functional clusters, the underlying POSIX OS and its kernel with the responsibilities defined

In order to allow flexibility in how [Update and Configuration Management](#page-6-2) is used, it will expose its functionality via ara::com service interfaces, not direct APIs. This ensures that the user of the functional cluster [Update and Configuration](#page-6-2)

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

AUTOSAR AP Release 19-03

<span id="page-6-0"></span>**2 Acronyms and abbreviations**

that are not included in the [\[1,](#page-7-3) AUTOSAR glossary].

<span id="page-6-11"></span><span id="page-6-9"></span>Application Error Errors returned by UCM Boot options Boot Manager Configuration

technical term. And to refer to the correct document.

<span id="page-6-6"></span><span id="page-6-5"></span><span id="page-6-4"></span><span id="page-6-1"></span>Adaptive Application see [\[1\]](#page-7-3) AUTOSAR Glossary Application see [\[1\]](#page-7-3) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[1\]](#page-7-3) AUTOSAR Glossary AUTOSAR Classic Platform see [\[1\]](#page-7-3) AUTOSAR Glossary Adaptive Platform Foundation see [\[1\]](#page-7-3) AUTOSAR Glossary Adaptive Platform Services see [\[1\]](#page-7-3) AUTOSAR Glossary Manifest see [\[1\]](#page-7-3) AUTOSAR Glossary Executable see [\[1\]](#page-7-3) AUTOSAR Glossary Functional Cluster see [\[1\]](#page-7-3) AUTOSAR Glossary Machine see [\[1\]](#page-7-3) AUTOSAR Glossary Service see [\[1\]](#page-7-3) AUTOSAR Glossary Service Interface see [\[1\]](#page-7-3) AUTOSAR Glossary Service Discovery see [\[1\]](#page-7-3) AUTOSAR Glossary

<span id="page-6-10"></span><span id="page-6-8"></span>Execution Management see [\[2\]](#page-7-4) AUTOSAR Execution Management kRunning see [\[2\]](#page-7-4) AUTOSAR Execution Management

<span id="page-6-7"></span>Software Package see [\[1\]](#page-7-3) AUTOSAR Glossary

7 of 73

**Abbreviation / Acronym: Description:**

**Term Description**

The glossary below includes acronyms and abbreviations relevant to the UCM module

Some technical terms used in this document are already defined in the corresponding document mentioned in the table below. This is to avoid duplicate definition of the

**Table 2.1: Reference to Technical Terms**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-6-3"></span><span id="page-6-2"></span>DM AUTOSAR Adaptive Diagnostic Management UCM Update and Configuration Management

AUTOSAR AP Release 19-03

<span id="page-7-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_General

<span id="page-7-6"></span>[4] Specification of State Management

AUTOSAR\_SWS\_Cryptography

<span id="page-7-11"></span>[9] Specification of Manifest

<span id="page-7-13"></span>[11] Specification of Persistency

<span id="page-7-2"></span>**3.2 Related specification**

See chapter [3.1.](#page-7-1)

8 of 73

AUTOSAR\_SWS\_Persistency

<span id="page-7-4"></span>[2] Specification of Execution Management

AUTOSAR\_SWS\_ExecutionManagement

<span id="page-7-5"></span>[3] General Specification of Adaptive Platform

AUTOSAR\_SWS\_StateManagement

<span id="page-7-7"></span>[5] Specification of Cryptography for Adaptive Platform

AUTOSAR\_SWS\_CommunicationManagement

<span id="page-7-9"></span>[7] Specification of Identity and Access Management AUTOSAR\_SWS\_IdentityAndAccessManagement

AUTOSAR\_RS\_UpdateAndConfigManagement

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-7-12"></span>[10] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

AUTOSAR\_RS\_SecurityManagement

<span id="page-7-10"></span>[8] Requirements on Update and Configuration Management

<span id="page-7-14"></span>[12] Requirements on Security Management for Adaptive Platform

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-7-8"></span>[6] Specification of Communication Management

<span id="page-7-3"></span>[1] Glossary

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR AP Release 19-03

<span id="page-8-0"></span>**3.3 Further applicable specification**

for implementation of [UCM](#page-6-3).

9 of 73

AUTOSAR provides a general specification [\[3\]](#page-7-5) which is also applicable for [UCM](#page-6-3). The specification SWS General shall be considered as additional and required specification

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

AUTOSAR AP Release 19-03

<span id="page-9-0"></span>**4 Constraints and assumptions**

which will be introduced in the next release.

be included into vendor specific meta-data.

<span id="page-9-2"></span>**4.2 Applicability to car domains**

tween [UCM](#page-6-3) and its user.

10 of 73

No restrictions to applicability.

[UCM](#page-6-3) is not responsible to initiate the update process. [UCM](#page-6-3) realizes a service interface to achieve this operation. The user of this service interface is responsible to verify that the vehicle is in a safe state before executing a software update procedure on demand. It is also in the responsibility of the user to communicate with other [AUTOSAR Adap](#page-6-1)[tive Platforms](#page-6-1) or [AUTOSAR Classic Platforms](#page-6-4) within the vehicle. Therefore management of software dependencies between different physical or virtual ECU software platforms is currently out of [UCM](#page-6-3)'s scope but will be managed by the [UCM](#page-6-3) Master

The [UCM](#page-6-3) receives a locally available software package for processing. The software package is usually downloaded from the OEM backend. The download of the software packages has to be done by another application, i.e. [UCM](#page-6-3) does not manage the connection to the OEM backend. Prior to triggering their processing, the software packages

The [UCM](#page-6-3) update process is designed to cover updates on use case with single [AUTOSAR Adaptive Platform](#page-6-1). [UCM](#page-6-3) can update [Adaptive Applications](#page-6-5), the [AUTOSAR Adaptive Platform](#page-6-1) itself, including all functional clusters and the underlying OS. Distinction between different types of updates, such as safety critical updates vs infotainment updates, isn't addressed in this release. Currently such distinction shall

The [UCM](#page-6-3) is not responsible for enforcing authentication and access control to the provided interfaces. The document currently does not provide any mechanism for the confidentiality protection as well as measures against denial of service attacks. The assumption is that the platform preserves the integrity of parameters exchanged be-

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

have to be transferred to [UCM](#page-6-3) by using the provided ara::com interface.

<span id="page-9-1"></span>**4.1 Limitations**

AUTOSAR AP Release 19-03

<span id="page-10-0"></span>**5 Dependencies to other functional clusters**

middleware.

The [UCM](#page-6-3) functional cluster expose services to client applications via the ara::com

**Figure 5.1: [UCM](#page-6-3) dependencies to other Functional Clusters.**

Certain applications can conflict with the update process or the newly updated package, and they need to be stopped during the update process. This could be achieved by putting the machine to a safe Machine State, for example Update State, or by activating a combination of suitable Function Groups and its states. It is the responsibility of the platform integrator to define this state or Function Groups. The application accessing the [UCM](#page-6-3), should make sure that the platform is switched to this

[UCM](#page-6-3) uses State Management interface field parameter FunctionGroupState to monitor

The [UCM](#page-6-3) shall provide a service interface over ara::com using methods and fields.

[UCM](#page-6-3) uses Crypto Interface for [AUTOSAR Adaptive Platform](#page-6-1) [\[5\]](#page-7-7) to verify package

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

state (using interfaces from State Management [\[4\]](#page-7-6)), before starting the update.

<span id="page-10-1"></span>**5.1 Interfaces to Adaptive State Management**

the restart of the updated software.

11 of 73

<span id="page-10-2"></span>**5.2 UCM service over ara::com**

<span id="page-10-3"></span>**5.3 Interfaces to Adaptive Crypto Interface**

integrity and authenticity and to decrypt confidential update data.

AUTOSAR AP Release 19-03

<span id="page-11-0"></span>**5.4 Interfaces to Identity and Access Management**

12 of 73

Communication Management,[\[6\]](#page-7-8) uses Identity and Access Management [\[7\]](#page-7-9) to validate the authorization of requests made to [UCM](#page-6-3)'s service interface [PackageManagement](#page-43-3).

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

AUTOSAR AP Release 19-03

[\[SWS\\_UCM\\_00102\]](#page-20-2) [\[SWS\\_UCM\\_00124\]](#page-20-3)

[\[SWS\\_UCM\\_00001\]](#page-24-1) [\[SWS\\_UCM\\_00017\]](#page-27-0) [\[SWS\\_UCM\\_00073\]](#page-43-4) [\[SWS\\_UCM\\_00099\]](#page-20-4) [\[SWS\\_UCM\\_00131\]](#page-43-5) [\[SWS\\_UCM\\_00137\]](#page-24-2)

[\[SWS\\_UCM\\_00004\]](#page-33-2) [\[SWS\\_UCM\\_00038\]](#page-37-2) [\[SWS\\_UCM\\_00039\]](#page-37-3) [\[SWS\\_UCM\\_00040\]](#page-38-3) [\[SWS\\_UCM\\_00071\]](#page-36-5) [\[SWS\\_UCM\\_00077\]](#page-38-4) [\[SWS\\_UCM\\_00078\]](#page-38-5) [\[SWS\\_UCM\\_00079\]](#page-39-2) [\[SWS\\_UCM\\_00112\]](#page-19-2) [\[SWS\\_UCM\\_00130\]](#page-19-3) [\[SWS\\_UCM\\_00131\]](#page-43-5)

[\[SWS\\_UCM\\_00017\]](#page-27-0)

[\[SWS\\_UCM\\_00001\]](#page-24-1) [\[SWS\\_UCM\\_00137\]](#page-24-2)

[\[SWS\\_UCM\\_00001\]](#page-24-1) [\[SWS\\_UCM\\_00137\]](#page-24-2)

[\[SWS\\_UCM\\_00028\]](#page-23-0) [\[SWS\\_UCM\\_00038\]](#page-37-2) [\[SWS\\_UCM\\_00039\]](#page-37-3) [\[SWS\\_UCM\\_00040\]](#page-38-3) [\[SWS\\_UCM\\_00077\]](#page-38-4) [\[SWS\\_UCM\\_00078\]](#page-38-5) [\[SWS\\_UCM\\_00079\]](#page-39-2) [\[SWS\\_UCM\\_00136\]](#page-51-3)

[\[SWS\\_UCM\\_00026\]](#page-30-1) [\[SWS\\_UCM\\_00120\]](#page-20-5) [\[SWS\\_UCM\\_00128\]](#page-20-6) [\[SWS\\_UCM\\_00136\]](#page-51-3)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-4"></span>**[RS\_SM\_00001]** State Management shall

<span id="page-12-1"></span>**[RS\_UCM\_00002]** [UCM](#page-6-3) shall support reporting

<span id="page-12-8"></span>**[RS\_UCM\_00003]** [UCM](#page-6-3) shall support updating

Platform

<span id="page-12-6"></span>**[RS\_UCM\_00004]** [UCM](#page-6-3) shall support uninstalling

<span id="page-12-7"></span>**[RS\_UCM\_00005]** [UCM](#page-6-3) shall make sure that

<span id="page-12-5"></span>**[RS\_UCM\_00006]** [UCM](#page-6-3) shall verify [Software](#page-6-7)

<span id="page-12-2"></span>**[RS\_UCM\_00007]** [UCM](#page-6-3) shall check that software

13 of 73

[Platform](#page-6-1)

<span id="page-12-3"></span>**[RS\_UCM\_00001]** [UCM](#page-6-3) shall support installing new

The following tables reference the requirements specified in [\[8\]](#page-7-10) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

coordinate and control multiple sets of [Applications](#page-6-6) .

**Requirement Description Satisfied by**

software on [AUTOSAR](#page-6-1) [Adaptive Platform](#page-6-1)

version information for an [AUTOSAR Adaptive](#page-6-1)

installed software on Adaptive

software on [AUTOSAR](#page-6-1) [Adaptive Platform](#page-6-1)

persistent data owned by uninstalled software is deleted

[Package](#page-6-7) authenticity and integrity using strong cryptographic techniques

dependencies are fulfilled

— AUTOSAR CONFIDENTIAL —

AUTOSAR AP Release 19-03

[\[SWS\\_UCM\\_00005\]](#page-31-2) [\[SWS\\_UCM\\_00024\]](#page-25-1) [\[SWS\\_UCM\\_00096\]](#page-31-3) [\[SWS\\_UCM\\_00107\]](#page-30-2) [\[SWS\\_UCM\\_00110\]](#page-31-4) [\[SWS\\_UCM\\_00111\]](#page-29-1) [\[SWS\\_UCM\\_00113\]](#page-19-4) [\[SWS\\_UCM\\_00126\]](#page-29-2) [\[SWS\\_UCM\\_00127\]](#page-29-3) [\[SWS\\_UCM\\_00131\]](#page-43-5) [\[SWS\\_UCM\\_00142\]](#page-31-5) [\[SWS\\_UCM\\_00146\]](#page-29-4) [\[SWS\\_UCM\\_00155\]](#page-29-5)

[\[SWS\\_UCM\\_00038\]](#page-37-2) [\[SWS\\_UCM\\_00039\]](#page-37-3) [\[SWS\\_UCM\\_00040\]](#page-38-3) [\[SWS\\_UCM\\_00069\]](#page-24-3) [\[SWS\\_UCM\\_00077\]](#page-38-4) [\[SWS\\_UCM\\_00078\]](#page-38-5) [\[SWS\\_UCM\\_00079\]](#page-39-2) [\[SWS\\_UCM\\_00131\]](#page-43-5)

[\[SWS\\_UCM\\_00027\]](#page-29-6) [\[SWS\\_UCM\\_00030\]](#page-33-3) [\[SWS\\_UCM\\_00038\]](#page-37-2) [\[SWS\\_UCM\\_00039\]](#page-37-3) [\[SWS\\_UCM\\_00040\]](#page-38-3) [\[SWS\\_UCM\\_00077\]](#page-38-4) [\[SWS\\_UCM\\_00078\]](#page-38-5) [\[SWS\\_UCM\\_00079\]](#page-39-2) [\[SWS\\_UCM\\_00131\]](#page-43-5)

[\[SWS\\_UCM\\_00029\]](#page-25-2) [\[SWS\\_UCM\\_00038\]](#page-37-2) [\[SWS\\_UCM\\_00039\]](#page-37-3) [\[SWS\\_UCM\\_00040\]](#page-38-3) [\[SWS\\_UCM\\_00077\]](#page-38-4) [\[SWS\\_UCM\\_00078\]](#page-38-5) [\[SWS\\_UCM\\_00079\]](#page-39-2) [\[SWS\\_UCM\\_00104\]](#page-25-3) [\[SWS\\_UCM\\_00136\]](#page-51-3)

[\[SWS\\_UCM\\_00007\]](#page-22-0) [\[SWS\\_UCM\\_00008\]](#page-22-1) [\[SWS\\_UCM\\_00010\]](#page-22-2) [\[SWS\\_UCM\\_00087\]](#page-23-1) [\[SWS\\_UCM\\_00088\]](#page-22-3) [\[SWS\\_UCM\\_00091\]](#page-23-2) [\[SWS\\_UCM\\_00092\]](#page-23-3) [\[SWS\\_UCM\\_00098\]](#page-23-4) [\[SWS\\_UCM\\_00136\]](#page-51-3) [\[SWS\\_UCM\\_00140\]](#page-22-4) [\[SWS\\_UCM\\_00145\]](#page-22-5) [\[SWS\\_UCM\\_00156\]](#page-22-6)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Requirement Description Satisfied by**

mechanism in case of failed

<span id="page-13-0"></span>**[RS\_UCM\_00008]** [UCM](#page-6-3) shall support a recovery

<span id="page-13-2"></span>**[RS\_UCM\_00010]** [UCM](#page-6-3) shall support reporting of

<span id="page-13-4"></span>**[RS\_UCM\_00011]** [UCM](#page-6-3) shall support reporting

activated

<span id="page-13-3"></span>**[RS\_UCM\_00012]** [UCM](#page-6-3) shall check the consistency

[Package](#page-6-7)

<span id="page-13-1"></span>**[RS\_UCM\_00013]** [UCM](#page-6-3) shall check that it has

14 of 73

[Software Packages](#page-6-7) downloaded for [AUTOSAR](#page-6-1) [Adaptive Platform](#page-6-1)

software versions which have been installed and will be

of transferred [Software](#page-6-7)

enough resources to receive,

— AUTOSAR CONFIDENTIAL —

process and store the [Software Package](#page-6-7) and

associated data

activated when new versions are

update process

AUTOSAR AP Release 19-03

[\[SWS\\_UCM\\_00136\]](#page-51-3)

[\[SWS\\_UCM\\_00020\]](#page-32-4) [\[SWS\\_UCM\\_00131\]](#page-43-5)

[\[SWS\\_UCM\\_00011\]](#page-19-5) [\[SWS\\_UCM\\_00113\]](#page-19-4)

[\[SWS\\_UCM\\_00021\]](#page-23-5) [\[SWS\\_UCM\\_00131\]](#page-43-5)

[\[SWS\\_UCM\\_00007\]](#page-22-0) [\[SWS\\_UCM\\_00008\]](#page-22-1) [\[SWS\\_UCM\\_00010\]](#page-22-2) [\[SWS\\_UCM\\_00031\]](#page-36-6) [\[SWS\\_UCM\\_00075\]](#page-23-6) [\[SWS\\_UCM\\_00087\]](#page-23-1) [\[SWS\\_UCM\\_00088\]](#page-22-3) [\[SWS\\_UCM\\_00091\]](#page-23-2) [\[SWS\\_UCM\\_00092\]](#page-23-3) [\[SWS\\_UCM\\_00093\]](#page-24-4) [\[SWS\\_UCM\\_00098\]](#page-23-4) [\[SWS\\_UCM\\_00140\]](#page-22-4) [\[SWS\\_UCM\\_00141\]](#page-23-7) [\[SWS\\_UCM\\_00145\]](#page-22-5) [\[SWS\\_UCM\\_00148\]](#page-24-5) [\[SWS\\_UCM\\_00156\]](#page-22-6)

[\[SWS\\_UCM\\_00003\]](#page-25-4)

[\[SWS\\_UCM\\_00022\]](#page-30-3) [\[SWS\\_UCM\\_00025\]](#page-30-4) [\[SWS\\_UCM\\_00094\]](#page-31-6) [\[SWS\\_UCM\\_00114\]](#page-41-2) [\[SWS\\_UCM\\_00131\]](#page-43-5)

[\[SWS\\_UCM\\_00012\]](#page-32-5) [\[SWS\\_UCM\\_00041\]](#page-39-3) [\[SWS\\_UCM\\_00042\]](#page-40-3) [\[SWS\\_UCM\\_00043\]](#page-40-4) [\[SWS\\_UCM\\_00131\]](#page-43-5) [\[SWS\\_UCM\\_00143\]](#page-32-6) [\[SWS\\_UCM\\_00144\]](#page-33-4)

[\[SWS\\_UCM\\_00018\]](#page-24-6) [\[SWS\\_UCM\\_00131\]](#page-43-5)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Requirement Description Satisfied by**

amount of data has been transferred for the [Software](#page-6-7)

processing has finished

updated or uninstalled

updating the persistent data storage for an Adaptive

application has been installed,

transfers multiple [Software](#page-6-7)

an update or install operation

update or installation process

read progress of the update

— AUTOSAR CONFIDENTIAL —

activation of installed or updated

data after [Software Package](#page-6-7)

<span id="page-14-8"></span>**[RS\_UCM\_00014]** [UCM](#page-6-3) shall check that correct

[Package](#page-6-7)

<span id="page-14-6"></span>**[RS\_UCM\_00015]** [UCM](#page-6-3) shall remove all unneeded

<span id="page-14-0"></span>**[RS\_UCM\_00017]** [UCM](#page-6-3) shall support installing and

Application

<span id="page-14-1"></span>**[RS\_UCM\_00019]** UCM shall support simultaneous

[Packages](#page-6-7)

<span id="page-14-4"></span>**[RS\_UCM\_00020]** [UCM](#page-6-3) shall support cancellation of

packages

<span id="page-14-7"></span>**[RS\_UCM\_00022]** [UCM](#page-6-3) shall support logging of the

<span id="page-14-3"></span>**[RS\_UCM\_00023]** [UCM](#page-6-3) shall provide an interface to

15 of 73

<span id="page-14-5"></span>**[RS\_UCM\_00021]** [UCM](#page-6-3) shall support atomic

<span id="page-14-2"></span>**[RS\_UCM\_00018]** [UCM](#page-6-3) shall announce when an

AUTOSAR AP Release 19-03

[\[SWS\\_UCM\\_00019\]](#page-25-5) [\[SWS\\_UCM\\_00044\]](#page-40-5) [\[SWS\\_UCM\\_00080\]](#page-26-0) [\[SWS\\_UCM\\_00081\]](#page-27-1) [\[SWS\\_UCM\\_00082\]](#page-27-2) [\[SWS\\_UCM\\_00083\]](#page-27-3) [\[SWS\\_UCM\\_00084\]](#page-27-4) [\[SWS\\_UCM\\_00085\]](#page-28-0) [\[SWS\\_UCM\\_00086\]](#page-26-1) [\[SWS\\_UCM\\_00131\]](#page-43-5) [\[SWS\\_UCM\\_00147\]](#page-26-2) [\[SWS\\_UCM\\_00149\]](#page-26-3) [\[SWS\\_UCM\\_00150\]](#page-27-5) [\[SWS\\_UCM\\_00151\]](#page-27-6) [\[SWS\\_UCM\\_00152\]](#page-27-7) [\[SWS\\_UCM\\_00153\]](#page-27-8) [\[SWS\\_UCM\\_00154\]](#page-28-1)

[\[SWS\\_UCM\\_00007\]](#page-22-0) [\[SWS\\_UCM\\_00008\]](#page-22-1) [\[SWS\\_UCM\\_00010\]](#page-22-2) [\[SWS\\_UCM\\_00031\]](#page-36-6) [\[SWS\\_UCM\\_00032\]](#page-36-7) [\[SWS\\_UCM\\_00087\]](#page-23-1) [\[SWS\\_UCM\\_00088\]](#page-22-3) [\[SWS\\_UCM\\_00091\]](#page-23-2) [\[SWS\\_UCM\\_00092\]](#page-23-3) [\[SWS\\_UCM\\_00098\]](#page-23-4) [\[SWS\\_UCM\\_00131\]](#page-43-5) [\[SWS\\_UCM\\_00140\]](#page-22-4) [\[SWS\\_UCM\\_00145\]](#page-22-5) [\[SWS\\_UCM\\_00156\]](#page-22-6)

[\[SWS\\_UCM\\_00017\]](#page-27-0) [\[SWS\\_UCM\\_00044\]](#page-40-5) [\[SWS\\_UCM\\_00122\]](#page-18-2)

[\[SWS\\_UCM\\_00157\]](#page-32-7) [\[SWS\\_UCM\\_00158\]](#page-32-8)

[\[SWS\\_UCM\\_00100\]](#page-20-7)

[\[SWS\\_UCM\\_00101\]](#page-20-8)

[\[SWS\\_UCM\\_00096\]](#page-31-3) [\[SWS\\_UCM\\_00107\]](#page-30-2) [\[SWS\\_UCM\\_00108\]](#page-29-7) [\[SWS\\_UCM\\_00111\]](#page-29-1) [\[SWS\\_UCM\\_00126\]](#page-29-2) [\[SWS\\_UCM\\_00127\]](#page-29-3) [\[SWS\\_UCM\\_00146\]](#page-29-4) [\[SWS\\_UCM\\_00155\]](#page-29-5)

[\[SWS\\_UCM\\_00103\]](#page-34-1)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Requirement Description Satisfied by**

read the state of [UCM](#page-6-3)

streaming of [Software](#page-6-7)

new [Software Packages](#page-6-7) , updates and removal of existing Software Packages sequentially

recover from unexpected

underlying Operating System

arbitrary previous version of an Adaptive Application or the

— AUTOSAR CONFIDENTIAL —

updated software during

Functional Clusters

[Package](#page-6-7) data

<span id="page-15-0"></span>**[RS\_UCM\_00026]** [UCM](#page-6-3) shall process installation of

interruption.

<span id="page-15-2"></span>**[RS\_UCM\_00029]** UCM shall support updating the

<span id="page-15-5"></span>**[RS\_UCM\_00030]** [UCM](#page-6-3) shall be able to verify the

activation

<span id="page-15-7"></span>**[RS\_UCM\_00031]** [UCM](#page-6-3) shall prevent installation of

16 of 73

Adaptive Platform

<span id="page-15-6"></span>**[RS\_UCM\_00027]** [UCM](#page-6-3) shall be able to safely

<span id="page-15-1"></span>**[RS\_UCM\_00028]** [UCM](#page-6-3) shall support updating

<span id="page-15-4"></span>**[RS\_UCM\_00024]** [UCM](#page-6-3) shall provide an interface to

<span id="page-15-3"></span>**[RS\_UCM\_00025]** [UCM](#page-6-3) shall support efficient

AUTOSAR AP Release 19-03

[\[SWS\\_UCM\\_00115\]](#page-33-5) [\[SWS\\_UCM\\_00131\]](#page-43-5) [\[SWS\\_UCM\\_00132\]](#page-41-3) [\[SWS\\_UCM\\_00133\]](#page-42-3) [\[SWS\\_UCM\\_00134\]](#page-42-4) [\[SWS\\_UCM\\_00135\]](#page-42-5) [\[SWS\\_UCM\\_00160\]](#page-33-6)

**Requirement Description Satisfied by**

return [UCM](#page-6-3) 's action history

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-16-0"></span>**[RS\_UCM\_00032]** [UCM](#page-6-3) shall provide an interface to

17 of 73

AUTOSAR AP Release 19-03

<span id="page-17-0"></span>**7 Functional specification**

One of the declared goals of [AUTOSAR Adaptive Platform](#page-6-1) is the ability to flexibly update the software and its configuration through over-the-air updates. During the lifecycle of an [AUTOSAR Adaptive Platform](#page-6-1), [UCM](#page-6-3) is responsible to perform software

The [UCM](#page-6-3) [Functional Cluster](#page-6-8) provides a service interface that exposes its functionality to retrieve [AUTOSAR Adaptive Platform](#page-6-1) software information and consistently execute software updates. Since ara::com is used, the client using the [UCM](#page-6-3) service interface can be located on the same [AUTOSAR Adaptive Platform](#page-6-1), but

The service interface has been primarily designed with the goal to make it possible to use standard diagnostic services for downloading and installing software updates for the [AUTOSAR Adaptive Platform](#page-6-1). However, the methods and fields in the service interface are designed in such a way that they can be used in principle by any Adaptive Application. [UCM](#page-6-3) does not impose any specific protocol on how data is transferred to the [AUTOSAR Adaptive Platform](#page-6-1) and how package processing is controlled. In

As shown in Figure [7.1,](#page-17-2) wether the use case is an over-the-air update or garage update done through diagnostics, it is not visible to the [UCM](#page-6-3). The UCM Client abstracts the use case from the [UCM](#page-6-3) and forwards the data stream and sequence control commands to the [UCM](#page-6-3). Later in this document the term UCM Client is used to cover both roles:

**Diagnostic** DoIP socket

«optional»

«optional»

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Manager (DM)**

<span id="page-17-2"></span>**Figure 7.1: Architecture overview for diagnostic use case**

— AUTOSAR CONFIDENTIAL —

**Vehicle**

«device» **Adaptive ECU**

**AUTOSAR Adaptive Application Layer App A App B App ...**

**AUTOSAR Adaptive Platform Services + Foundation**

**Diagnostic Application / OTA Client**

«ServiceProvider» **UCM**

18 of 73

modifications on the machine and to retain consistency of the whole system.

<span id="page-17-1"></span>**7.1 Technical Overview**

also remote clients are possible.

particular [UCM](#page-6-3) does not expose diagnostic services.

Diagnostic Application and OTA Client.

AUTOSAR AP Release 19-03

**Server**

Cloud

**Diagnostic Client**

<span id="page-18-0"></span>**7.1.1 Software Package Management**

further information see chapter [7.3.](#page-24-0)

A [SoftwareCluster](#page-60-0) can act in two roles:

[AUTOSAR Adaptive Platform](#page-6-1), see [\[9\]](#page-7-11).

chapter "Content of a [Software Package](#page-6-7)" as well as in [\[10\]](#page-7-12).

chapter [7.5](#page-29-0)

<span id="page-18-1"></span>**7.1.1.1 Software Package**

form a logical group.

[ter](#page-60-0).[category](#page-59-0).

19 of 73

The [UCM](#page-6-3) update sequence consists three different phases:

of the [UCM](#page-6-3). For further information see chapter [7.2.](#page-21-0)

• [Software Package](#page-6-7) transfer: A phase in which, one or several [Software](#page-6-7) [Packages](#page-6-7) are transferred from the [UCM](#page-6-3)'s Client Application to the internal buffer

• [Software Package](#page-6-7) processing: A phase in which the [UCM](#page-6-3) performs the operation (kInstall, kUpdate, kRemove) on the relevant [SoftwareCluster](#page-60-0). For

• Activation: A phase in which the [UCM](#page-6-3) checks the dependencies of the [Soft](#page-60-0)[wareCluster](#page-60-0)s that have been involved in the operation, then activates them and finally check that all the [SoftwareCluster](#page-60-0)s can be executed properly (via State Management [\[4\]](#page-7-6)) prior to finishing the update. For further information see

<span id="page-18-2"></span>**[SWS\_UCM\_00122]**{DRAFT} **[Software Package](#page-6-7) utilization** d The unit for deployment that the [UCM](#page-6-3) shall take as input is called [Software Package](#page-6-7), see [\[1\]](#page-7-3). Each [Software Package](#page-6-7) shall address a single [SoftwareCluster](#page-60-0). c*[\(RS\\_UCM\\_00026\)](#page-15-0)*

• 'Sub'-[SoftwareCluster](#page-60-0) : It is a [SoftwareCluster](#page-60-0) without diagnostic target

• 'Root'-[SoftwareCluster](#page-60-0) : It is a [SoftwareCluster](#page-60-0) with a diagnostic target address that may reference several other 'Sub'-[SoftwareCluster](#page-60-0)s, which thus

The two roles are expressed by reserved values of the attribute [SoftwareClus-](#page-60-0)

A [Software Package](#page-6-7) has to be modelled as a so-called [SoftwareCluster](#page-60-0) which describes the content of a [Software Package](#page-6-7) that has to be uploaded to the

The term [Software Package](#page-6-7) is used for the "physical", uploadable [Software](#page-6-7) [Package](#page-6-7) that is processed by [UCM](#page-6-3) whereas the term [SoftwareCluster](#page-60-0) is used for the modeling element. In the model, the content of a [SoftwareCluster](#page-60-0) is define by references to all required model elements. The [SoftwareCluster](#page-60-0) and the related model elements define the content of the manifest that is part of the [Software](#page-6-7) [Package](#page-6-7). The [Software Package](#page-6-7) format and the update scope are described in

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

address, containing processes, executables and further elements

AUTOSAR AP Release 19-03

<span id="page-19-0"></span>**7.1.1.2 Content of a Software Package**

[ter](#page-60-0)) as example sketched in Figure [7.2.](#page-19-6)

<span id="page-19-3"></span>*[\(RS\\_UCM\\_00002\)](#page-12-1)*

*[RS\\_UCM\\_00008\)](#page-13-0)*

20 of 73

[fest](#page-52-0). c*[\(RS\\_UCM\\_00002\)](#page-12-1)*

<span id="page-19-1"></span>**7.1.1.3 Applications Persisted Data**

[wareCluster](#page-60-0). c*[\(RS\\_UCM\\_00017\)](#page-14-0)*

Each [Software Package](#page-6-7) addresses a single [SoftwareCluster](#page-60-0) and contains manifests, executables and further data (depending on the role of the [SoftwareClus-](#page-60-0)

<span id="page-19-6"></span>**Figure 7.2: [Software Package](#page-6-7) content description**

A single [Software Package](#page-6-7) is designed in a way that it could contain one or several executables of [Adaptive Applications](#page-6-5), kernel or firmware updates, or updated configuration and calibration data to be deployed on the [AUTOSAR Adaptive](#page-6-1) [Platform](#page-6-1). An exemplary implementation of the adaptive workflow with [Software](#page-6-7)

<span id="page-19-2"></span>**[SWS\_UCM\_00112]**{DRAFT} **Software Cluster and version** d [SoftwareCluster](#page-60-0)'s manifest shall include a name and a version following semantic versioning 2.0.0 (https://semver.org/). A time stamp shall be trailing the Major.Minor.Patch version. c

**[SWS\_UCM\_00130]**{DRAFT} **Software Cluster and version error** d If [SoftwareCluster](#page-60-0)'s manifest does not contain any version as specified in [\[SWS\\_UCM\\_00112\]](#page-19-2), [UCM](#page-6-3) shall raise the [ApplicationError](#page-6-9) [InvalidMani-](#page-52-0)

<span id="page-19-5"></span>**[SWS\_UCM\_00011]**{DRAFT} **Updating persisted data** d The [UCM](#page-6-3) shall be able to create, update or remove any persistency data that is contained in the [Soft-](#page-60-0)

Further details on the persistent data can be found in Persistency Specification [\[11\]](#page-7-13).

<span id="page-19-4"></span>**[SWS\_UCM\_00113]**{DRAFT} **Rollback of persisted data** d The [UCM](#page-6-3) shall be able to rollback changes done to persistent data during update process. c*[\(RS\\_UCM\\_00017,](#page-14-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[Packages](#page-6-7) can be seen in chapter Methodology and Manifest in [\[10\]](#page-7-12).

AUTOSAR AP Release 19-03

Both 'Sub' and 'Root' [SoftwareCluster](#page-60-0) can have execution dependencies toward

<span id="page-20-5"></span>**[SWS\_UCM\_00120]**{DRAFT} **Runtime dependencies check** d [UCM](#page-6-3) shall check runtime dependencies before the activation of the new software version. This action is

The rationale is, if [UCM](#page-6-3) has to process several [Software Packages](#page-6-7), then execution dependencies may not be fulfilled at all times during the [Software Packages](#page-6-7)

**[SWS\_UCM\_00128]**{DRAFT} d If dependency check fails, [UCM](#page-6-3) shall raise the [Appli](#page-6-9)[cationError](#page-6-9) [MissingDependencies](#page-52-1) and change its state from kActivating to

[Software Package](#page-6-7) processed by [UCM](#page-6-3) can contain [Adaptive Applications](#page-6-5), updates to [AUTOSAR Adaptive Platform](#page-6-1) itself or to the underlying OS. Update type

<span id="page-20-4"></span>**[SWS\_UCM\_00099]**{DRAFT} **Update of [Adaptive Application](#page-6-5)** d [UCM](#page-6-3) shall be

<span id="page-20-7"></span>**[SWS\_UCM\_00100]**{DRAFT} **Update of Functional Clusters** d [UCM](#page-6-3) shall be able to update all Functional Clusters, including [UCM](#page-6-3) itself. c*[\(RS\\_UCM\\_00028\)](#page-15-1)*

<span id="page-20-8"></span>**[SWS\_UCM\_00101]**{DRAFT} **Update of Host** d [UCM](#page-6-3) shall be able to update the un-

Definition of a safe state with respect to the system setup is the OEM responsibility. Based on the system setup and the application, the system might need to be switched into an **update** state, to free resource to speed up the update, to block normal usage of software which might cause interruptions to update process and to block using

**[SWS\_UCM\_00102]**{DRAFT} **Update state** d For the updates of software components included into Machine State Function Group, [UCM](#page-6-3) shall check that system

In **update** state only the applications required for the Update process are executed. This way system is more robust, more resources are free and user is blocked from

It is the responsibility of the UCM Client to request the transition to **update** state, using

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

derlying OS hosting the [AUTOSAR Adaptive Platform](#page-6-1). c*[\(RS\\_UCM\\_00029\)](#page-15-2)*

Dependencies are described in the [SoftwareCluster](#page-60-0) metamodel, see [\[9\]](#page-7-11).

done in the context of [Activate](#page-49-0). c*[\(RS\\_UCM\\_00007\)](#page-12-2)*

<span id="page-20-1"></span>**7.1.3 Update scope and state management**

depends on the content of the [Software Package](#page-6-7).

able to update [Adaptive Applications](#page-6-5) c*[\(RS\\_UCM\\_00001\)](#page-12-3)*

<span id="page-20-2"></span>functionality which might be interrupted by the update sequence.

using applications, of which failure could cause safety risk to the user.

<span id="page-20-3"></span>suitable interfaces of Adaptive State Management [\[4\]](#page-7-6).

is set to **update** state. c*[\(RS\\_SM\\_00001\)](#page-12-4)*

21 of 73

<span id="page-20-6"></span>process but must be fulfilled before changes can be activated.

<span id="page-20-0"></span>**7.1.2 Runtime dependencies**

other [SoftwareCluster](#page-60-0)s.

kReady. c*[\(RS\\_UCM\\_00007\)](#page-12-2)*

AUTOSAR AP Release 19-03

**[SWS\_UCM\_00124]**{DRAFT} **Verify State** d As minimal check [UCM](#page-6-3) shall check that processed [Software Package](#page-6-7) is able to reach [kRunning](#page-6-10) state. For checking if the updated software can reach the [kRunning](#page-6-10) state, the machine or the related Function Group (depending on what is updated) shall be set into **verify** state. c

After the Dependency Check has been performed successfully, kVerifying state is set (see chapter [7.4](#page-25-0) for more details). In this state, it is the responsibility of the UCM Client to request the transition to **verify** state, using suitable interfaces of Adaptive State Management [\[4\]](#page-7-6). Then, State Management [\[4\]](#page-7-6) will return a successful state change only if all the relevant processes have reached the [kRunning](#page-6-10) state. This gives a chance to perform a Rollback if some processes fails to reach the [kRunning](#page-6-10) state.

Update of some components require a Machine reset to be performed. These components should be configured to be part of Machine State function group, as the update sequence of Machine State function group includes a Machine reset. Execution Manager, State Manager, Communication Manager and [UCM](#page-6-3) itself are good examples which probably require a Machine reset to activate the update. Other such components could be applications involved in the update sequence or applications involved in safety monitoring. Further details on Machine State function group

To speed up the overall data transmission time, the package transfer is decoupled from the processing and activation process. This section describes requirements for initiation of a data transfer, the data transmission and ending of the data transmission.

Each [Software Package](#page-6-7) gets its own state as soon as it is being transferred to [UCM](#page-6-3). The state machine in Fig. [7.3](#page-22-7) specifies the lifecycle of a [Software Package](#page-6-7) that is transferred to and processed by [UCM](#page-6-3). During this lifecycle, a [Software Package](#page-6-7) is

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*[\(RS\\_SM\\_00001\)](#page-12-4)*

22 of 73

can be found in State Management [\[4\]](#page-7-6).

<span id="page-21-0"></span>**7.2 Transferring Software Packages**

uniquely identified with an [id](#page-48-0) that [UCM](#page-6-3) provides to the client.

AUTOSAR AP Release 19-03

**PackagesToProcess**

TransferData GetProcessProgress

Cancel

DeleteTransfer

ProcessSwPackage /CurrentStatus == BUSY

**TRANSFERRING TRANSFERRED PROCESSING**

Final

DeleteTransfer

TransferExit

TransferStart

<span id="page-22-3"></span>*[RS\\_UCM\\_00019,](#page-14-1) [RS\\_UCM\\_00025\)](#page-15-3)*

<span id="page-22-2"></span>*[RS\\_UCM\\_00019,](#page-14-1) [RS\\_UCM\\_00025\)](#page-15-3)*

*[\(RS\\_UCM\\_00013,](#page-13-1) [RS\\_UCM\\_00019,](#page-14-1) [RS\\_UCM\\_00025\)](#page-15-3)*

**[anagement](#page-43-3)**

<span id="page-22-5"></span>*[RS\\_UCM\\_00025\)](#page-15-3)*

23 of 73

Initial **PROCESSED**

<span id="page-22-7"></span>**Figure 7.3: State Machine for transferring packages using service interface [PackageM-](#page-43-3)**

<span id="page-22-0"></span>**[SWS\_UCM\_00007]**{DRAFT} **Data transfer at any time** d [UCM](#page-6-3) shall provide support to transfer [Software Packages](#page-6-7) at any time when [UCM](#page-6-3) is running. Transferring is decoupled from the [UCM](#page-6-3) Package Management states. c*[\(RS\\_UCM\\_00013,](#page-13-1)*

**[SWS\_UCM\_00088]**{DRAFT} **Preparation of data transfer** d Data transfer shall be prepared with the method [TransferStart](#page-45-0). In the preparation step the number of bytes to be transferred is provided by the client and [UCM](#page-6-3) assigns a [id](#page-48-0) for the [Software](#page-6-7) [Package](#page-6-7) to be transferred. c*[\(RS\\_UCM\\_00013,](#page-13-1) [RS\\_UCM\\_00019,](#page-14-1) [RS\\_UCM\\_00025\)](#page-15-3)*

<span id="page-22-4"></span>**[SWS\_UCM\_00140]**{DRAFT} **[UCM](#page-6-3) insufficient memory** d [TransferStart](#page-45-0) method shall raise the [ApplicationError](#page-6-9) [InsufficientMemory](#page-51-4) if the [UCM](#page-6-3) buffer has not enough resources to store the corresponding [Software Package](#page-6-7). c

<span id="page-22-1"></span>**[SWS\_UCM\_00008]**{DRAFT} **Executing the data transfer** d After preparing of the data transfer, the transmission of the [Software Package](#page-6-7) block-wise shall be supported by the method [TransferData](#page-45-1).c*[\(RS\\_UCM\\_00013,](#page-13-1) [RS\\_UCM\\_00019,](#page-14-1)*

**[SWS\_UCM\_00145]**{DRAFT} **Sequential order of data transfer** d The method [TransferData](#page-45-1) shall support the parameter [blockCounter](#page-45-2) that shall start with 0x01 and incremented by one for each subsequent block. c*[\(RS\\_UCM\\_00013,](#page-13-1)*

**[SWS\_UCM\_00010]**{DRAFT} **End of data transfer** d After transmission of a [Soft](#page-6-7)[ware Package](#page-6-7) is completed, the transmission can be finished with method [Trans-](#page-46-0)

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-22-6"></span>[ferExit](#page-46-0). c*[\(RS\\_UCM\\_00013,](#page-13-1) [RS\\_UCM\\_00019,](#page-14-1) [RS\\_UCM\\_00025\)](#page-15-3)*

DeleteTransfer

AUTOSAR AP Release 19-03

ProcessingFinished /CurrentStatus == READY

**[SWS\_UCM\_00156]**{DRAFT} **Procurement of Checksum** d During [TransferExit](#page-46-0), the client may also provide to the [UCM](#page-6-3) the Checksums (e.g. Checksum of the [Soft](#page-6-7)[ware Packages](#page-6-7), Checksum of the Payload) needed by the [UCM](#page-6-3) for performing the upcoming integrity checks. c*[\(RS\\_UCM\\_00013,](#page-13-1) [RS\\_UCM\\_00019,](#page-14-1) [RS\\_UCM\\_00025\)](#page-15-3)*

<span id="page-23-1"></span>**[SWS\_UCM\_00087]**{DRAFT} **Insufficient amount of data transferred** d During [TransferExit](#page-46-0) [UCM](#page-6-3) shall check if all blocks of the [Software Package](#page-6-7) have been transferred according to the [size](#page-45-3) parameter of [TransferStart](#page-45-0). If not [UCM](#page-6-3) shall return [ApplicationError](#page-6-9) [InsufficientData](#page-51-5). c*[\(RS\\_UCM\\_00013,](#page-13-1)*

**[SWS\_UCM\_00092]**{DRAFT} **Package consistency** d During [TransferExit](#page-46-0) [UCM](#page-6-3) shall raise the [ApplicationError](#page-6-9) [PackageInconsistent](#page-51-6) if the package integrity check fails. This package integrity check may be realized by the [UCM](#page-6-3) via a Package Checksum check or via other mechanisms. c*[\(RS\\_UCM\\_00013,](#page-13-1) [RS\\_UCM\\_00019,](#page-14-1)*

**[SWS\_UCM\_00028]**{DRAFT} **Package Authentication** d [UCM](#page-6-3) shall authenticate the

[Software Package](#page-6-7) contains signatures, which are used during update sequence to authenticate the source of the [Software Package](#page-6-7). Usage of hash algorithms and

**[SWS\_UCM\_00098]**{DRAFT} **Package Authentication failure** d During [Transfer-](#page-46-0)[Exit](#page-46-0) [UCM](#page-6-3) shall raise the [ApplicationError](#page-6-9) [AuthenticationFailed](#page-51-7), if the data authentication check fails. c*[\(RS\\_UCM\\_00013,](#page-13-1) [RS\\_UCM\\_00019,](#page-14-1) [RS\\_UCM\\_00025\)](#page-15-3)*

<span id="page-23-2"></span>**[SWS\_UCM\_00091]**{DRAFT} **Successful data transfer** d During [TransferExit](#page-46-0) [UCM](#page-6-3) shall not raise any [ApplicationError](#page-6-9) if the transfer of data could be success-

**[SWS\_UCM\_00075]**{DRAFT} **Multiple data transfers in parallel** d Handling of mul-

<span id="page-23-7"></span>**[SWS\_UCM\_00141]**{DRAFT} **[UCM](#page-6-3) insufficient memory for parallel data transfer** d While a [Software Package](#page-6-7) is being transferred, if [UCM](#page-6-3) receives a subsequent [TransferStart](#page-45-0) call targeting another [Software Package](#page-6-7), [UCM](#page-6-3) shall make sure that the sum of the size of both [Software Packages](#page-6-7) (the one being transferred and the one requested to be transferred) does not exceed the size of the [UCM](#page-6-3) buffer. Otherwise, the [TransferStart](#page-45-0) shall raise the [ApplicationError](#page-6-9) [Insufficient-](#page-51-4)[Memory](#page-51-4) and the newly requested transmission shall be rejected. c*[\(RS\\_UCM\\_00019\)](#page-14-1)*

If [UCM](#page-6-3) provide enough buffering resources for [Software Packages](#page-6-7), several packages could be transferred (in parallel) before they are processed one after the other. The processing (i.e. unpacking and actually applying changes to the [AUTOSAR Adap](#page-6-1)[tive Platform](#page-6-1)) of [Software Packages](#page-6-7) described by the state kProcessing is

**[SWS\_UCM\_00021]**{DRAFT} **Deleting transferred [Software Packages](#page-6-7)** d [UCM](#page-6-3) [s](#page-6-7)hall provide a method [DeleteTransfer](#page-46-1) that shall delete the targeted [Software](#page-6-7)

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-23-4"></span>cryptographic signatures to validate the package authenticity is defined in [\[12\]](#page-7-14).

<span id="page-23-6"></span>fully finished. c*[\(RS\\_UCM\\_00013,](#page-13-1) [RS\\_UCM\\_00019,](#page-14-1) [RS\\_UCM\\_00025\)](#page-15-3)*

tiple data transfers in parallel shall be supported by [UCM](#page-6-3). c*[\(RS\\_UCM\\_00019\)](#page-14-1)*

<span id="page-23-3"></span>*[RS\\_UCM\\_00019,](#page-14-1) [RS\\_UCM\\_00025\)](#page-15-3)*

[Software Package](#page-6-7). c*[\(RS\\_UCM\\_00006\)](#page-12-5)*

<span id="page-23-0"></span>*[RS\\_UCM\\_00025\)](#page-15-3)*

<span id="page-23-5"></span>further detailed in Sect. [7.3.](#page-24-0)

24 of 73

AUTOSAR AP Release 19-03

[Package](#page-6-7) and free the resources reserved to store that [Software Package](#page-6-7). c

<span id="page-24-4"></span>**[SWS\_UCM\_00093]**{DRAFT} **Transfer sequence** d For each [Software Package](#page-6-7) [UCM](#page-6-3) shall ensure that [TransferStart](#page-45-0), [TransferData](#page-45-1) and [TransferExit](#page-46-0) had

<span id="page-24-5"></span>**[SWS\_UCM\_00148]**{DRAFT} **Transfer sequence order** d Calling [TransferExit](#page-46-0) without calling [TransferData](#page-45-1) at least once shall raise the [ApplicationError](#page-6-9) [Op-](#page-51-8)

<span id="page-24-3"></span>**[SWS\_UCM\_00069]**{DRAFT} **Report information on [Software Packages](#page-6-7)** d [UCM](#page-6-3) shall provide a method [GetSwPackages](#page-44-0) of the interface service [PackageManage](#page-43-3)[ment](#page-43-3) to provide the identifiers, names and versions of [Software Packages](#page-6-7) of any

If [Software Package](#page-6-7) is in kTransferring state, it is not possible to get versions or names as manifest could not be complete or accessible, therefore method [GetSw-](#page-44-0)[Packages](#page-44-0) should return empty values except for identifiers at this particular state.

In contrast to package transmission, only one [Software Package](#page-6-7) can be processed at the same time to ensure consistency of the system. In the following, a software or package processing can involve any combination of an installation, update or removal of applications, configuration data, calibration data or manifests. It is up to the vendor-specific metadata inside a [Software Package](#page-6-7) to describe the tasks [UCM](#page-6-3) has to perform for its processing. For a removal, this might involve metadata describing which data needs to be deleted. Nevertheless, the communication sequence between the triggering application of the software modification and [UCM](#page-6-3) is the same in any case. For an update of an existing application, the [Software Package](#page-6-7) can contain only

<span id="page-24-1"></span>**[SWS\_UCM\_00001]**{DRAFT} **Starting the package processing** d [UCM](#page-6-3) shall provide a method [ProcessSwPackage](#page-47-0) to process transferred [Software Package](#page-6-7). [id](#page-47-1) corresponding to [Software Package](#page-6-7) shall be provided for this method. c

**[SWS\_UCM\_00137]**{DRAFT} **Processing several update [Software Packages](#page-6-7)** d [UCM](#page-6-3) shall support processing of several [Software Packages](#page-6-7) by calling method [ProcessSwPackage](#page-47-0) several times in sequence. c*[\(RS\\_UCM\\_00001,](#page-12-3)*

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

partial data, e.g. just an updated version of the execution manifest.

<span id="page-24-2"></span>*[\(RS\\_UCM\\_00001,](#page-12-3) [RS\\_UCM\\_00004,](#page-12-6) [RS\\_UCM\\_00005\)](#page-12-7)*

<span id="page-24-6"></span>During package processing, the progress is provided.

*[RS\\_UCM\\_00004,](#page-12-6) [RS\\_UCM\\_00005\)](#page-12-7)*

25 of 73

*[\(RS\\_UCM\\_00018\)](#page-14-2)*

been used. c*[\(RS\\_UCM\\_00019\)](#page-14-1)*

state.c*[\(RS\\_UCM\\_00010\)](#page-13-2)*

[erationNotPermitted](#page-51-8). c*[\(RS\\_UCM\\_00019\)](#page-14-1)*

<span id="page-24-0"></span>**7.3 Processing Software Packages**

AUTOSAR AP Release 19-03

**[SWS\_UCM\_00018]**{DRAFT} **Providing Progress Information** d [UCM](#page-6-3) shall provide a method [GetSwProcessProgress](#page-48-1) to query the package processing progress. Parameter [progress](#page-48-2) shall be set to a value representing the progress between 0% and

<span id="page-25-2"></span>**[SWS\_UCM\_00029]**{DRAFT} **Consistency Check of Manifest** d [UCM](#page-6-3) shall validate the content of the manifest against the schema defined for the meta-data(eg: for missing parameter or for value out of range of the parameter) and shall raise the [Appli](#page-6-9)[cationError](#page-6-9) [InvalidManifest](#page-52-0) if it finds discrepancies there. c*[\(RS\\_UCM\\_00012\)](#page-13-3)*

<span id="page-25-3"></span>**[SWS\_UCM\_00104]**{DRAFT} **Consistency Check of processed Package** d [UCM](#page-6-3) shall raise the [ApplicationError](#page-6-9) [ProcessedSoftwarePackageInconsistent](#page-52-2) if integrity check of the processed [Software Packages](#page-6-7) fails. This operation is realized by the [UCM](#page-6-3) to verify that it did not alter any files during the installation. This integrity check may be realized by the [UCM](#page-6-3) by checking the payload Checksum or by

<span id="page-25-4"></span>**[SWS\_UCM\_00003]**{DRAFT} **Cancelling the package processing** d [UCM](#page-6-3) shall provide a method [Cancel](#page-48-3) to cancel the running package processing. [UCM](#page-6-3) shall then immediately abort the current package processing task, undo any changes and free

<span id="page-25-1"></span>**[SWS\_UCM\_00024]**{DRAFT} **Revert all processed [Software Packages](#page-6-7)** d [UCM](#page-6-3) shall provide a method [RevertProcessedSwPackages](#page-47-2) to revert all changes done

Depending on the capabilities of [UCM](#page-6-3) and of the updated target, [Cancel](#page-48-3) and [Revert-](#page-47-2)[ProcessedSwPackages](#page-47-2) is used to revert all the changes that have been applied by [ProcessSwPackage](#page-47-0). For example, if an application with large resource files is updated "in place" (i.e. in the same partition) then it might not be feasible to revert the update. In this case, to perform a rollback the triggering application could download a

Once [Software Packages](#page-6-7) are transferred to [UCM](#page-6-3), they are ready to be processed to finally apply changes to the [AUTOSAR Adaptive Platform](#page-6-1). In contrast to the transmission, the processing and activation tasks have to happen in a strict sequential

To give an overview of the update sequence, the global state of [UCM](#page-6-3) is described in this section. The details of the processing and activation phases and the methods are

The global state of [UCM](#page-6-3) can be queried using the field [CurrentStatus](#page-43-6). The state

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[Software Package](#page-6-7) to restore a stable version of the application.

100% (0x00 ... 0x64). c*[\(RS\\_UCM\\_00023\)](#page-14-3)*

any other mechanisms. c*[\(RS\\_UCM\\_00012\)](#page-13-3)*

any reserved resources. c*[\(RS\\_UCM\\_00020\)](#page-14-4)*

with [ProcessSwPackage](#page-47-0). c*[\(RS\\_UCM\\_00008\)](#page-13-0)*

<span id="page-25-0"></span>**7.4 Status Reporting**

specified in the [7.3](#page-24-0) and [7.5.](#page-29-0)

<span id="page-25-5"></span>machine for [CurrentStatus](#page-43-6) is shown in Fig. [7.4.](#page-26-4)

order.

26 of 73

AUTOSAR AP Release 19-03

**BUSY** do / process SW package

**READY**

ProcessSwPackage()

**ACTIVATING** do / DependencyCheck

Activate()

OnFailure

Cancel()

**[SWS\_UCM\_00019]**{DRAFT} **Status Field of Package Management** d The global state of [UCM](#page-6-3) shall be provided using the field [CurrentStatus](#page-43-6) c*[\(RS\\_UCM\\_00024\)](#page-15-4)*

Cancel()

OnSuccess

<span id="page-26-4"></span>**Figure 7.4: State Machine for the package processing using service interface: [Package-](#page-43-3)**

[UCM](#page-6-3) supported method calls for each value of field [CurrentStatus](#page-43-6) are shown in

**[SWS\_UCM\_00086]**{DRAFT} **Unsupported method calls** d Unsupported method calls shall raise the [ApplicationError](#page-6-9) [OperationNotPermitted](#page-51-8). c

**[SWS\_UCM\_00080]**{DRAFT} **Idle state of Package Management** d kIdle shall be

<span id="page-26-2"></span>**[SWS\_UCM\_00147]**{DRAFT} **Return to the Idle state from Cleaning-up state** d kIdle state shall be set when the Clean-up operation has been completed succesfully. Once [ProcessSwPackage](#page-47-0) is performed successfully, [UCM](#page-6-3) is managing two software configurations, active and inactive. [UCM](#page-6-3) must go through kCleaningUp state to start

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

ProcessSwPackage()

RevertProcessedSwPackages()

RevertProcessedSwPackages()

**PackageManagerStatus**

Initial

**ROLLING-BACK ACTIVATED**

Rollback()

Finish()

do / roll back to old version

**[Management](#page-43-3)**

<span id="page-26-0"></span>*[\(RS\\_UCM\\_00024\)](#page-15-4)*

the default state. c*[\(RS\\_UCM\\_00024\)](#page-15-4)*

<span id="page-26-3"></span>a new update from kIdle state. c*[\(RS\\_UCM\\_00024\)](#page-15-4)*

<span id="page-26-1"></span>Fig. [7.4.](#page-26-4)

27 of 73

On Failure

**ROLLED-BACK**

**IDLE**

**CLEANING\_UP** do / clean up

**VERIFYING** do / MonitorApplicationRestart

Rollback() OnSuccess

Finish()

AUTOSAR AP Release 19-03

**[SWS\_UCM\_00149]**{DRAFT} **Return to the Idle state from Busy state** d kIdle state shall be set when [Cancel](#page-48-3) is called during the processing of a [Software Pack](#page-6-7)[age](#page-6-7), if no other [Software Package](#page-6-7)s were previously processed during this update

<span id="page-27-5"></span>**[SWS\_UCM\_00150]**{DRAFT} **Cancellation of a Software Package processing** d [ProcessSwPackage](#page-47-0) method shall raise the [ApplicationError](#page-6-9) [ProcessSwPack](#page-52-3)[ageCancelled](#page-52-3) if the [Cancel](#page-48-3) method has been called during the processing of a

<span id="page-27-1"></span>**[SWS\_UCM\_00081]**{DRAFT} **Busy state of Package Management** d kBusy state shall be set only if [ProcessSwPackage](#page-47-0) has been called. This shall only be possible,

<span id="page-27-0"></span>**[SWS\_UCM\_00017]**{DRAFT} **Sequential [Software Package](#page-6-7) Processing** d Once method [ProcessSwPackage](#page-47-0) has been called by a client, further calls to the same method shall be rejected with [ApplicationError](#page-6-9) [GeneralReject](#page-51-9) as long as [CurrentStatus](#page-43-6) is different than kIdle or kReady. c*[\(RS\\_UCM\\_00001,](#page-12-3)*

**[SWS\_UCM\_00082]**{DRAFT} **Exit from Busy state of Package Management** d kBusy state shall be exited when processing of called method [ProcessSwPack](#page-47-0)[age](#page-47-0) or [RevertProcessedSwPackages](#page-47-2) has finished or when the processing of the package has been interrupted by calling [Cancel](#page-48-3). Following state reported by [Cur](#page-43-6)[rentStatus](#page-43-6) is kCleaning-up in case of a [RevertProcessedSwPackages](#page-47-2) call or kReady in case of a [ProcessSwPackage](#page-47-0) completion or in case of a [Cancel](#page-48-3) call. c

**[SWS\_UCM\_00083]**{DRAFT} **Entering the Ready state of Package Management after a successful processing operation** d kReady state shall be set after a [Soft](#page-6-7)[ware Package](#page-6-7) processing has been completed successfully. c*[\(RS\\_UCM\\_00024\)](#page-15-4)*

<span id="page-27-6"></span>**[SWS\_UCM\_00151]**{DRAFT} **Entering the Ready state of Package Management after a Cancel call** d kReady state shall be set after [Cancel](#page-48-3) has been performed and at least one other [Software Package](#page-6-7) was previously processed during this update

<span id="page-27-7"></span>**[SWS\_UCM\_00152]**{DRAFT} **Entering the Ready state of Package Management after a missing dependency** d kReady state shall be set when [Activate](#page-49-0) fails due

<span id="page-27-4"></span>**[SWS\_UCM\_00084]**{DRAFT} **Entering the Activating state of Package Management** d kActivating shall be set when [Activate](#page-49-0) is called. This triggers the dependency check and prepares the processed [Software Package](#page-6-7) to be executed in the

<span id="page-27-8"></span>**[SWS\_UCM\_00153]**{DRAFT} **Action in Activating state of Package Management** d When kActivating is set, the [UCM](#page-6-3) shall perform a dependency check to ensure that

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

to an [ApplicationError](#page-6-9) [MissingDependencies](#page-52-1). c*[\(RS\\_UCM\\_00024\)](#page-15-4)*

next restart of the machine or Function Group. c*[\(RS\\_UCM\\_00024\)](#page-15-4)*

if [CurrentStatus](#page-43-6) is reported as kIdle or kReady. c*[\(RS\\_UCM\\_00024\)](#page-15-4)*

operation. c*[\(RS\\_UCM\\_00024\)](#page-15-4)*

[Software Package](#page-6-7). c*[\(RS\\_UCM\\_00024\)](#page-15-4)*

<span id="page-27-2"></span>*[RS\\_UCM\\_00003,](#page-12-8) [RS\\_UCM\\_00026\)](#page-15-0)*

<span id="page-27-3"></span>*[\(RS\\_UCM\\_00024\)](#page-15-4)*

28 of 73

operation. c*[\(RS\\_UCM\\_00024\)](#page-15-4)*

AUTOSAR AP Release 19-03

all the [Software Package](#page-6-7)s having dependencies toward each other have been processed successfully and shall return [ApplicationError](#page-6-9) [MissingDependencies](#page-52-1)

<span id="page-28-1"></span>**[SWS\_UCM\_00154]**{DRAFT} **Entering the Verifying state of Package Management** d kVerifying shall be set when ActivateReturnType is returned and no error has been raised in the context of the [Activate](#page-49-0) call. This implies that the dependency check have been performed successfully (all dependencies are satisfied) and that the

In kVerifying, the machine has to be restarted in case a A/B partition is used. In case the A/B partition is not used, all affected Function Groups or the platform could be restarted. Immediately after the processed [Software Package](#page-6-7) has been restarted, a system check has to be performed in order to make sure the machine is able to start up as expected. With this check it is verified that other safety relevant software like Functional Cluster Platform Health Manager is running and user can be protected from any issues caused by the update after the update has finished. To do so, one mechanism offered by the Adaptive Platform is to restart the processed [Software Package](#page-6-7) into a Verify Function Group state (refer to re-

**[SWS\_UCM\_00085]**{DRAFT} **Entering the Activated state of Package Management** d kActivated state shall be set when the machine or all impacted Function Groups (the ones related to the processed [Software Package](#page-6-7)) have been successfully restarted into **verify** Function Group state. Practically, this is done when the [\[4\]](#page-7-6) Function GroupState field notifies that the Verify state associated with the processed [Software Package](#page-6-7) has been reached (which means that all the updated

[UCM](#page-6-3) monitors FunctionGroupStates from State Management [\[4\]](#page-7-6) to conclude if activation was successful. kVerifying state gives the client controlling the update process a chance to perform verification test, though functionality in verify state can be limited. Client can also coordinate the results over several [AUTOSAR Adaptive Platforms](#page-6-1)

If the system check is successful, the client can decide either to [Rollback](#page-49-1) the current active processing so that the previous processed working software gets started, or to perform [Finish](#page-49-2) so that the changes of processed software become permanent. By calling [Finish](#page-49-2) a clean-up is initiated and in case of A/B partition, a swap between the partitions happens and the newly inactive partition becomes a copy of the newly active partition. In case [Finish](#page-49-2) succeeds (including the clean-up), the current [Cur-](#page-43-6)

For [Rollback](#page-49-1) the update software needs to be deactivated and possibly reactivated from original version. e.g. self-update of [UCM](#page-6-3). For this reason [Rollback](#page-49-1) is also performed through two states, similarly as activation. Calling [Rollback](#page-49-1) sets [UCM](#page-6-3) into kRollingBack state where original software version is made executable and where original software is activated by the State Management [\[4\]](#page-7-6), then [UCM](#page-6-3) goes to

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

processed [Software Package](#page-6-7) can now be executed. c*[\(RS\\_UCM\\_00024\)](#page-15-4)*

<span id="page-28-0"></span>quirement [\[SWS\\_UCM\\_00124\]](#page-20-3) and State Management [\[4\]](#page-7-6) specification).

processes have reached the [kRunning](#page-6-10) state). c*[\(RS\\_UCM\\_00024\)](#page-15-4)*

and still perform a [Rollback](#page-49-1) if verification indicates the need for it.

[rentStatus](#page-43-6) changes to kIdle.

29 of 73

if this check fails. c*[\(RS\\_UCM\\_00024\)](#page-15-4)*

AUTOSAR AP Release 19-03

kRolledBack state. In this state all the changes introduced during update process

<span id="page-29-2"></span>**[SWS\_UCM\_00126]**{DRAFT} **Entering the RollingBack state after a Rollback call** d kRollingBack shall be set when [Rollback](#page-49-1) is called. This prepares the original software to be executed in the next restart of the machine or Function Group. c

<span id="page-29-5"></span>**[SWS\_UCM\_00155]**{DRAFT} **Entering the RollingBack state after a failure in the Verifying state** d kRollingBack shall be set when a failure occurs in the Verifying state. Such failure could result from the [\[4\]](#page-7-6) Function GroupState field notifying that the updated processes could not be executed successfully (i.e. when verify state is

<span id="page-29-1"></span>**[SWS\_UCM\_00111]**{DRAFT} **Entering the Rolled-back state** d [UCM](#page-6-3) shall switch the state into kRolledBack when State Management FunctionGroupState field indicates that all the software updated have been restarted or shutdown. c*[\(RS\\_UCM\\_00008,](#page-13-0)*

**[SWS\_UCM\_00146]**{DRAFT} **Entering the Cleaning-up state** d [UCM](#page-6-3) shall switch the state into kCleaning-up state when [Finish](#page-49-2) or [RevertProcessedSwPackages](#page-47-2) is called. At that point of the sequence, [UCM](#page-6-3) shall clean up all temporary data of the processed packages (e.g. remove the "physical" [Software Package](#page-6-7) [e.g. zip file] used to transport the the SoftwareCluster to the [UCM](#page-6-3)). c*[\(RS\\_UCM\\_00008,](#page-13-0) [RS\\_UCM\\_00030\)](#page-15-5)*

<span id="page-29-3"></span>**[SWS\_UCM\_00127]**{DRAFT} **Finishing update sequence** d kIdle shall be set when [Finish](#page-49-2) is called and the clean-up has been successfully performed. This finishes the update sequence and next sequence can be started. c*[\(RS\\_UCM\\_00008,](#page-13-0)*

<span id="page-29-7"></span>**[SWS\_UCM\_00108]**{DRAFT} **Execution of the update software** d [UCM](#page-6-3) shall only commit updates which have been successfully executed. As part of Activation sequence a context switch to updated software is performed and updated software is executed, before update sequence can be successfully Finished. c*[\(RS\\_UCM\\_00030\)](#page-15-5)*

<span id="page-29-6"></span>**[SWS\_UCM\_00027]**{DRAFT} **Notification of Activation or Rollback** d [UCM](#page-6-3) shall notify the activation or rollback of [Software Packages](#page-6-7) to other Functional Clus-

Vendor specific solution dictates to which modules this information is available, in which form and if this is done directly when change is done or when change is executed.

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

ters of the [AUTOSAR Adaptive Platform](#page-6-1). c*[\(RS\\_UCM\\_00011\)](#page-13-4)*

have been deactivated and can be cleaned by calling [Finish](#page-49-2).

reported as not reached by [\[4\]](#page-7-6)). c*[\(RS\\_UCM\\_00008,](#page-13-0) [RS\\_UCM\\_00030\)](#page-15-5)*

*[\(RS\\_UCM\\_00008,](#page-13-0) [RS\\_UCM\\_00030\)](#page-15-5)*

<span id="page-29-4"></span>*[RS\\_UCM\\_00030\)](#page-15-5)*

*[RS\\_UCM\\_00030\)](#page-15-5)*

30 of 73

<span id="page-29-0"></span>**7.5 Activation and Rollback**

AUTOSAR AP Release 19-03

The [SoftwareCluster](#page-60-0) state kPresent does not express whether a [Soft-](#page-60-0)

**[SWS\_UCM\_00107]**{DRAFT} **Activated state** d [UCM](#page-6-3) state kActivated shall express that new version of updated [SoftwareCluster](#page-60-0) is executed. c*[\(RS\\_UCM\\_00008,](#page-13-0)*

The state management on the level of execution is handled by the [UCM](#page-6-3)'s client control-

[UCM](#page-6-3) has to be able to update several [SoftwareCluster](#page-60-0)s for an update campaign. However, these [SoftwareCluster](#page-60-0)s could have dependencies not satisfied if updates are processed and activated one by one. Therefore, [UCM](#page-6-3) splits the activation action

**[SWS\_UCM\_00026]**{DRAFT} **Dependency Check** d At activation (i.e. when [Acti](#page-49-0)[vate](#page-49-0) is called), [UCM](#page-6-3) shall check that dependencies described in the [SoftwareClus](#page-60-0)[ter](#page-60-0)s are all fulfilled. Unfulfilled dependencies shall raise the [ApplicationError](#page-6-9)

<span id="page-30-4"></span>**[SWS\_UCM\_00025]**{DRAFT} **Activation of [SoftwareCluster](#page-60-0)s** d [UCM](#page-6-3) shall offer method [Activate](#page-49-0) to enable execution of any pending changes from the previously processed [Software Packages](#page-6-7). After [Activate](#page-49-0) the new set of [SoftwareClus](#page-60-0)[ter](#page-60-0)s can be started. Activation covers all the processed [Software Packages](#page-6-7) for all

<span id="page-30-3"></span>**[SWS\_UCM\_00022]**{DRAFT} **Shared Activation of [Software Packages](#page-6-7)** d [UCM](#page-6-3) shall activate all the processed [Software Packages](#page-6-7) when [Activate](#page-49-0) is called. c

The activation method could either lead to a full system reset or restart of Function Groups impacted by the [Software Package](#page-6-7). When [Software Package](#page-6-7) updates underlying OS, [AUTOSAR Adaptive Platform](#page-6-1) or any [Adaptive Application](#page-6-5) which is configured to be part of Machine State function group, the execution of updated software occurs through system reset. In other cases Function Group restarts can be used to execute the updated software. Meta-data of [Software Pack](#page-6-7)[age](#page-6-7) defines the activation method, but it can be overruled using an optional input ar-

The [UCM](#page-6-3) does not trigger the restart of processed software. This needs to be performed by the client application. This is due to the fact that such restart might need to be synchronized between several Platforms/ECUs (e.g. during an update campaign where several dependent [Software Packages](#page-6-7) from several ECUs have to be updated).

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

gument indicating if a system reset or Function Group restart will occur.

<span id="page-30-0"></span>**7.5.1 Activation**

*[RS\\_UCM\\_00030\)](#page-15-5)*

ling the update process.

<span id="page-30-2"></span>[wareCluster](#page-60-0) is currently executed or not.

<span id="page-30-1"></span>from the general package processing.

the clients. c*[\(RS\\_UCM\\_00021\)](#page-14-5)*

*[\(RS\\_UCM\\_00021\)](#page-14-5)*

31 of 73

[MissingDependencies](#page-52-1). c*[\(RS\\_UCM\\_00007\)](#page-12-2)*

AUTOSAR AP Release 19-03

<span id="page-31-2"></span>**[SWS\_UCM\_00005]**{DRAFT} **Rollback to the software prior to Finish the update process** d [UCM](#page-6-3) shall provide a method [Rollback](#page-49-1) to recover from an activation that

Rollback can be called in the case of A/B partitions or [UCM](#page-6-3) uses some other solution to

**[SWS\_UCM\_00110]**{DRAFT} **Rolling-back the software update** d During Rolling-Back [UCM](#page-6-3) shall disable the changes done by the software update. c*[\(RS\\_UCM\\_00008\)](#page-13-0)*

<span id="page-31-5"></span>**[SWS\_UCM\_00142]**{DRAFT} **Prevent software from blocking the Rollback operation** d While Rolling-Back, [UCM](#page-6-3) can forcefully shutdown the newly processed software (i.e the one that needs to be the Rolled-back), if needed, in order to avoid this software

During update process the executed software is switched from original software to updated software and in case of rollback, from updated software to original version. Which version of software is executed is dependent on the [UCM](#page-6-3) state and this is managed by the [UCM](#page-6-3). In case of platform and OS update the switch between software versions occurs through system reset and depending on the system design the Execution Management [\[2\]](#page-7-4) might be started before [UCM](#page-6-3). In this case there can't be direct interface between [UCM](#page-6-3) and Execution Management [\[2\]](#page-7-4) to define which versions of software would be executed. Instead this would be controlled through persistent controls

**[SWS\_UCM\_00094]**{DRAFT} **Management of executable software** d [UCM](#page-6-3) shall manage which version of software is available for the Execution Management [\[2\]](#page-7-4) to

During the kActivating state [UCM](#page-6-3) modifies the [Boot options](#page-6-11) so that in the next restart for the updated software the new versions will be executed. In the kRolling-Back state [UCM](#page-6-3) modifies the [Boot options](#page-6-11) so that in the next restart of the updated software the original versions will be executed. Successful exit from kActivating and kRollingBack states is triggered by the FunctionGroupState from State Man-

**[SWS\_UCM\_00096]**{DRAFT} **Entering the Rolled-back state** d [UCM](#page-6-3) shall switch from kRollingBack state into the kRolledBack state when FunctionGroupState from State Management [\[4\]](#page-7-6) indicates that original software has successfully reached

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

the Application state [kRunning](#page-6-10). c*[\(RS\\_UCM\\_00008,](#page-13-0) [RS\\_UCM\\_00030\)](#page-15-5)*

<span id="page-31-4"></span>maintain backups of updated or removed [Software Packages](#page-6-7).

blocking the Rollback operation. c*[\(RS\\_UCM\\_00008\)](#page-13-0)*

<span id="page-31-6"></span>which are referred as [Boot options](#page-6-11) in this document.

<span id="page-31-0"></span>**7.5.2 Rollback**

<span id="page-31-1"></span>**7.5.3 Boot options**

launch. c*[\(RS\\_UCM\\_00021\)](#page-14-5)*

<span id="page-31-3"></span>agement.

32 of 73

went wrong. c*[\(RS\\_UCM\\_00008\)](#page-13-0)*

AUTOSAR AP Release 19-03

<span id="page-32-4"></span>**[SWS\_UCM\_00020]**{DRAFT} **Finishing the packages activation** d [UCM](#page-6-3) shall provide a method [Finish](#page-49-2) to commit all the changes and clean up all temporary data of the

[UCM](#page-6-3) should also remove [Software Packages](#page-6-7), logs or any older versions of changed software to save storage space. It is up to implementer to remove or not the [Software](#page-6-7)

For [UCM](#page-6-3) to be able to free all unneeded resources while processing the [Finish](#page-49-2) request, it is up to the vendor and platform specific implementation to make sure that

Failure during over-the-air updates could lead into corrupted or inconsistent software configuration and further updates might be blocked. For this reason [UCM](#page-6-3) needs to be

**[SWS\_UCM\_00157]**{DRAFT} **Detection of reset** d At start up [UCM](#page-6-3) shall identify if

<span id="page-32-8"></span>**[SWS\_UCM\_00158]**{DRAFT} **Cleanup of interrupted actions** d After uncontrolled reset [UCM](#page-6-3) shall perform cleanup and return the system into consistent state, from

Activation failure during OS and Platform-self updates can lead to a state in which the system is not able to reach a point where [UCM](#page-6-3) and the client are able to function as expected and thus not able to execute the rollback. For these cases the system should include component which is responsible to monitor that the OS and platform will start up correctly. In case of failure, the Boot monitoring component should trigger a reset

<span id="page-32-5"></span>**[SWS\_UCM\_00012]**{DRAFT} **Log message retrieving** d [UCM](#page-6-3) shall provide a method [GetLog](#page-50-0) to retrieve all log messages that have been stored by [UCM](#page-6-3) for specific [id](#page-50-1). c

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

where the client can continue in a controlled manner. c*[\(RS\\_UCM\\_00027\)](#page-15-6)*

obsolete versions of changed [SoftwareCluster](#page-60-0)s aren't executed anymore.

<span id="page-32-0"></span>**7.5.4 Finishing activation**

[Packages](#page-6-7). c*[\(RS\\_UCM\\_00015\)](#page-14-6)*

<span id="page-32-1"></span>**7.6 Robustness against reset**

<span id="page-32-2"></span>**7.6.1 Boot monitoring**

<span id="page-32-7"></span>robust against interruptions like power downs.

uncontrolled reset occurred. c*[\(RS\\_UCM\\_00027\)](#page-15-6)*

or modify the boot options to trigger a rollback.

<span id="page-32-3"></span>**7.7 Logging and history**

<span id="page-32-6"></span>*[\(RS\\_UCM\\_00022\)](#page-14-7)*

33 of 73

packages processed.

AUTOSAR AP Release 19-03

**[SWS\_UCM\_00143]**{DRAFT} **Log level setting** d [UCM](#page-6-3) shall provide a method [Set-](#page-49-3)[LogLevel](#page-49-3) to provide a log level for all subsequent log messages that are stored by

<span id="page-33-4"></span>**[SWS\_UCM\_00144]**{DRAFT} **Log error** d [GetLog](#page-50-0) and [SetLogLevel](#page-49-3) shall be provided only in the context of a [id](#page-50-2), otherwise an [ApplicationError](#page-6-9) [InvalidTrans-](#page-51-10)

<span id="page-33-5"></span>**[SWS\_UCM\_00115]**{DRAFT} **History** d [UCM](#page-6-3) shall provide a method [GetHistory](#page-50-3) to retrieve all actions that have been performed by [UCM](#page-6-3) in a specific time window. c

**[SWS\_UCM\_00160]**{DRAFT} **Processing results records** d [UCM](#page-6-3) shall save activation time and activation result of processed [Software Packages](#page-6-7) in the history. c

<span id="page-33-2"></span>**[SWS\_UCM\_00004]**{DRAFT} **Report software information** d [UCM](#page-6-3) shall provide a method [GetSwClusterInfo](#page-44-1) of the interface service [PackageManagement](#page-43-3) to provide the identifiers and versions of the [SoftwareCluster](#page-60-0)s that are in state kPre-

<span id="page-33-3"></span>**[SWS\_UCM\_00030]**{DRAFT} **Report changes** d [UCM](#page-6-3) shall provide a method [GetSwClusterChangeInfo](#page-44-2) of the interface service [PackageManagement](#page-43-3) to provide the identifiers and versions of the [SoftwareCluster](#page-60-0) that are in state kAdded,

**UPDATED**

<span id="page-33-7"></span>**Figure 7.5: State Machine for a [SoftwareCluster](#page-60-0)**

The state machine in Fig. [7.5](#page-33-7) describes the states of a [SoftwareCluster](#page-60-0). After processing a [Software Package](#page-6-7) with a new [SoftwareCluster](#page-60-0) that was not yet existing on the [AUTOSAR Adaptive Platform](#page-6-1), the new [SoftwareCluster](#page-60-0) starts

— AUTOSAR CONFIDENTIAL —

Finish RevertProcessedSwPackages

RevertProcessedSwPackages

RevertProcessedSwPackages

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[UCM](#page-6-3). c*[\(RS\\_UCM\\_00022\)](#page-14-7)*

<span id="page-33-6"></span>*[\(RS\\_UCM\\_00032\)](#page-16-0)*

*[\(RS\\_UCM\\_00032\)](#page-16-0)*

<span id="page-33-0"></span>**7.8 Version Reporting**

sent. c*[\(RS\\_UCM\\_00002\)](#page-12-1)*

Initial

34 of 73

kUpdated or kRemoved. c*[\(RS\\_UCM\\_00011\)](#page-13-4)*

**ADDED PRESENT**

ProcessSwPackage

Finish

<span id="page-33-1"></span>**7.9 SoftwareCluster lifecycle**

[ferId](#page-51-10) shall be raised. c*[\(RS\\_UCM\\_00022\)](#page-14-7)*

AUTOSAR AP Release 19-03

**REMOVED**

Finish ProcessSwPackage

Final

its lifecycle with state kAdded. After finishing update process with method [Finish](#page-49-2), it is in state kPresent. In another update process, by processing a [Software Pack](#page-6-7)[age](#page-6-7) with new data for the [SoftwareCluster](#page-60-0), it changes to kUpdated and returns to kPresent once update process has finished. If a [Software Package](#page-6-7) is processed and it involves the deletion of an existing [SoftwareCluster](#page-60-0) the state changes to kRemoved. [Finish](#page-49-2) commits the change and the removed [SoftwareCluster](#page-60-0) is not reported by [UCM](#page-6-3) any more. The state machine in Fig. [7.5](#page-33-7) describes the states of a [SoftwareCluster](#page-60-0). After processing a [Software Package](#page-6-7) with a new [Soft](#page-60-0)[wareCluster](#page-60-0) that was not yet existing on the [AUTOSAR Adaptive Platform](#page-6-1), the new [SoftwareCluster](#page-60-0) starts its lifecycle with state kAdded. After finishing update process with method [Finish](#page-49-2), it is in state kPresent. In another update process, by processing a [Software Package](#page-6-7) with new data for the [SoftwareCluster](#page-60-0), it changes to kUpdated and returns to kPresent once update process has finished. If a [Software Package](#page-6-7) is processed and it involves the deletion of an existing [Soft](#page-60-0)[wareCluster](#page-60-0) the state changes to kRemoved. [Finish](#page-49-2) commits the change and the

[UCM](#page-6-3) provides service interface using ara::com. There is no authentication of the

**[SWS\_UCM\_00103]**{DRAFT} **Update to older software cluster version than currently present** d In order to avoid an attacker to install an old software cluster version having known security flaws, [UCM](#page-6-3) shall prohibit its processing. In case of such attempt, [UCM](#page-6-3) [TransferExit](#page-46-0) shall raise the [ApplicationError](#page-6-9) [OldVersion](#page-51-11), keep within

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

history this tentative and delete old [Software Package](#page-6-7). c*[\(RS\\_UCM\\_00031\)](#page-15-7)*

removed [SoftwareCluster](#page-60-0) is not reported by [UCM](#page-6-3) any more.

<span id="page-34-1"></span>For authentication of the [Software Package](#page-6-7), you can refer to [7.2](#page-21-0)

<span id="page-34-0"></span>**7.10 Securing Software Updates**

client in [UCM](#page-6-3)'s update sequence.

35 of 73

AUTOSAR AP Release 19-03

<span id="page-35-0"></span>**8 API specification**

36 of 73

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

There are no APIs defined in this release.

AUTOSAR AP Release 19-03

<span id="page-36-0"></span>**9 Service Interfaces**

*Name* TransferIdType *Kind* TYPE\_REFERENCE

c*[\(RS\\_UCM\\_00019,](#page-14-1) [RS\\_UCM\\_00025\)](#page-15-3)*

*Name* SwInfoName *Kind* STRING *Derived from* -

*Description* SoftwareCluster name.

*Derived from* uint64\_t

This chapter lists all types provided by the [UCM](#page-6-3).

<span id="page-36-6"></span>**[SWS\_UCM\_00031]**{DRAFT} **TransferIdType table** d

<span id="page-36-5"></span>**[SWS\_UCM\_00071]**{DRAFT} **SwInfoName table** d

<span id="page-36-7"></span>**[SWS\_UCM\_00032]**{DRAFT} **ByteVectorType table** d

*Description* Represents a handle identifier used to reference a particular transfer request.

<span id="page-36-9"></span>**Table 9.1: Implementation Data Type - TransferIdType**

<span id="page-36-8"></span>**Table 9.2: Implementation Data Type - SwInfoName**

<span id="page-36-10"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-36-1"></span>**9.1 Type definitions**

<span id="page-36-2"></span>**9.1.1 TransferIdType**

<span id="page-36-3"></span>**9.1.2 SwInfoName**

c*[\(RS\\_UCM\\_00002\)](#page-12-1)*

37 of 73

<span id="page-36-4"></span>**9.1.3 ByteVectorType**

*Name* ByteVectorType *Kind* VECTOR *Subelements* uint8\_t *Derived from* -

AUTOSAR AP Release 19-03

<span id="page-37-4"></span>4

**Table 9.3: Implementation Data Type - ByteVectorType**

kTransferring 0x00 Software package is being transferred, i.e. not completely received. kTransferred 0x01 Software package is completely transferred and ready to be processed.

**Table 9.4: Implementation Data Type - SwPackageStateType**

c*[\(RS\\_UCM\\_00002,](#page-12-1) [RS\\_UCM\\_00006,](#page-12-5) [RS\\_UCM\\_00010,](#page-13-2) [RS\\_UCM\\_00011,](#page-13-4)*

<span id="page-37-5"></span>Version StrongRevisionLabelString

**Table 9.5: Implementation Data Type - SwPackageInfoType**

c*[\(RS\\_UCM\\_00002,](#page-12-1) [RS\\_UCM\\_00006,](#page-12-5) [RS\\_UCM\\_00010,](#page-13-2) [RS\\_UCM\\_00011,](#page-13-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

TransferID [TransferIdType](#page-36-9)

State [SwPackageStateType](#page-37-4)

*Description* Byte vector representing raw data.

<span id="page-37-2"></span>**[SWS\_UCM\_00038]**{DRAFT} **SwPackageStateType table** d

*Description* Represents the state of a Software Package on the Platform.

kProcessing 0x02 Software package is currently being processed.

kProcessed 0x03 Software package processing finished.

<span id="page-37-3"></span>**[SWS\_UCM\_00039]**{DRAFT} **SwPackageInfoType table** d

Size uint8\_t

*Description* Represents the information of a Software Package.

c*[\(RS\\_UCM\\_00025\)](#page-15-3)*

*[RS\\_UCM\\_00012\)](#page-13-3)*

<span id="page-37-1"></span>**9.1.5 SwPackageInfoType**

*Derived from* -

*[RS\\_UCM\\_00012\)](#page-13-3)*

38 of 73

*Name* SwPackageInfoType *Kind* STRUCTURE *Subelements* Name [SwInfoName](#page-36-8)

<span id="page-37-0"></span>**9.1.4 SwPackageStateType**

*Derived from* uint8\_t

*Name* SwPackageStateType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

AUTOSAR AP Release 19-03

<span id="page-38-0"></span>**9.1.6 SwPackageInfoVectorType**

*Kind* VECTOR

*Derived from* -

<span id="page-38-1"></span>**9.1.7 SwClusterStateType**

*Name* SwClusterStateType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Derived from* uint8\_t

*[RS\\_UCM\\_00012\)](#page-13-3)*

*[RS\\_UCM\\_00012\)](#page-13-3)*

39 of 73

<span id="page-38-2"></span>**9.1.8 SwClusterInfoType**

*Name* SwClusterInfoType *Kind* STRUCTURE *Subelements* Name [SwInfoName](#page-36-8)

*Name* SwPackageInfoVectorType

*Subelements* [SwPackageInfoType](#page-37-5)

<span id="page-38-3"></span>**[SWS\_UCM\_00040]**{DRAFT} **SwPackageInfoVectorType table** d

*Description* Represents a dynamic size array of Software Packages

<span id="page-38-4"></span>**[SWS\_UCM\_00077]**{DRAFT} **SwClusterStateType table** d

<span id="page-38-5"></span>**[SWS\_UCM\_00078]**{DRAFT} **SwClusterInfoType table** d

*Description* Represents the state of a SoftwareCluster on the adaptive platform.

kPresent 0x00 State of a SoftwareCluster that is installed on the adaptive platform

**Table 9.7: Implementation Data Type - SwClusterStateType**

c*[\(RS\\_UCM\\_00002,](#page-12-1) [RS\\_UCM\\_00006,](#page-12-5) [RS\\_UCM\\_00010,](#page-13-2) [RS\\_UCM\\_00011,](#page-13-4)*

kAdded 0x01 State of a SoftwareCluster that has been newly installed. kUpdated 0x02 State of a SoftwareCluster that has been updated. kRemoved 0x03 State of a SoftwareCluster that has been removed.

Version StrongRevisionLabelString

<span id="page-38-7"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

State [SwClusterStateType](#page-38-6)

<span id="page-38-6"></span>and installation has finished.

**Table 9.6: Implementation Data Type - SwPackageInfoVectorType**

c*[\(RS\\_UCM\\_00002,](#page-12-1) [RS\\_UCM\\_00006,](#page-12-5) [RS\\_UCM\\_00010,](#page-13-2) [RS\\_UCM\\_00011,](#page-13-4)*

<span id="page-38-8"></span>AUTOSAR AP Release 19-03

4

**Table 9.8: Implementation Data Type - SwClusterInfoType**

c*[\(RS\\_UCM\\_00002,](#page-12-1) [RS\\_UCM\\_00006,](#page-12-5) [RS\\_UCM\\_00010,](#page-13-2) [RS\\_UCM\\_00011,](#page-13-4)*

<span id="page-39-5"></span>**Table 9.9: Implementation Data Type - SwClusterInfoVectorType**

c*[\(RS\\_UCM\\_00002,](#page-12-1) [RS\\_UCM\\_00006,](#page-12-5) [RS\\_UCM\\_00010,](#page-13-2) [RS\\_UCM\\_00011,](#page-13-4)*

**Table 9.10: Implementation Data Type - LogLevelType**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Description* Represents the information of a SoftwareCluster.

<span id="page-39-2"></span>**[SWS\_UCM\_00079]**{DRAFT} **SwClusterInfoVectorType table** d

*Description* Represents a dynamic size array of SoftwareClusters

<span id="page-39-3"></span>**[SWS\_UCM\_00041]**{DRAFT} **LogLevelType table** d

*Description* Represents the severity of the log messages.

kOff 0x00 Logging is deactivated.

kFatal 0x01 Only fatal messages are logged.

kError 0x02 Only messages up to error level are logged. kWarning 0x03 Only messages up to warning level are logged. kInfo 0x04 Only messages up to info level are logged. kDebug 0x05 Only messages up to debug level are logged. kVerbose 0x06 Only messages up to verbose level are logged.

*Range / Symbol Limit Description*

*Derived from* -

<span id="page-39-0"></span>**9.1.9 SwClusterInfoVectorType**

*Kind* VECTOR

*Derived from* -

*[RS\\_UCM\\_00012\)](#page-13-3)*

<span id="page-39-1"></span>**9.1.10 LogLevelType**

c*[\(RS\\_UCM\\_00022\)](#page-14-7)*

40 of 73

<span id="page-39-4"></span>*Name* LogLevelType *Kind* TYPE\_REFERENCE

*Derived from* uint8\_t

*Name* SwClusterInfoVectorType

*Subelements* [SwClusterInfoType](#page-38-7)

*[RS\\_UCM\\_00012\)](#page-13-3)*

AUTOSAR AP Release 19-03

<span id="page-40-0"></span>**9.1.11 LogEntryType**

*Derived from* -

c*[\(RS\\_UCM\\_00022\)](#page-14-7)*

<span id="page-40-1"></span>**9.1.12 LogVectorType**

*Derived from* -

c*[\(RS\\_UCM\\_00022\)](#page-14-7)*

41 of 73

*Name* LogVectorType *Kind* VECTOR *Subelements* [LogEntryType](#page-40-6)

<span id="page-40-2"></span>**9.1.13 PackageManagerStatusType**

*Derived from* uint8\_t

*Name* PackageManagerStatusType *Kind* TYPE\_REFERENCE

*Description* Represents the state of UCM. *Range / Symbol Limit Description*

*Name* LogEntryType *Kind* STRUCTURE

*Subelements* LogLevel [LogLevelType](#page-39-4)

<span id="page-40-3"></span>**[SWS\_UCM\_00042]**{DRAFT} **LogEntryType table** d

*Description* Represents a single log message with a log level.

<span id="page-40-4"></span>**[SWS\_UCM\_00043]**{DRAFT} **LogVectorType table** d

*Description* Represents a list of log messages.

<span id="page-40-6"></span>Message LogMessageType

**Table 9.11: Implementation Data Type - LogEntryType**

<span id="page-40-8"></span>**Table 9.12: Implementation Data Type - LogVectorType**

kIdle 0x00 UCM is ready to start processing if software packages are present. kReady 0x01 UCM has processed one or several packages and waits for additional

kBusy 0x02 UCM is currently in the middle of processing a Software Package, i.e.

kActivating 0x03 UCM is performing the dependency check and preparing the activation

5

— AUTOSAR CONFIDENTIAL —

<span id="page-40-7"></span>packages, activation or reversion of processed packages.

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

a client has called ProcessSwPackage.

of the processed Software packages.

<span id="page-40-5"></span>**[SWS\_UCM\_00044]**{DRAFT} **PackageManagerStatusType table** d

AUTOSAR AP Release 19-03

4 kActivated 0x04 Software changes introduced with processed Software Packages has

kRollingBack 0x05 UCM is reverting changes introduced with processed packages. kRolledBack 0x06 Software changes introduced with processed Software Packages has

kVerifying 0x08 UCM (via State Management) is checking that the processed

**Table 9.13: Implementation Data Type - PackageManagerStatusType**

**Table 9.14: Implementation Data Type - ActivateOptionType**

<span id="page-41-4"></span>**Table 9.15: Implementation Data Type - ActionType**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

kCleaningUp 0x07 Making sure that the system is in a clean state.

<span id="page-41-2"></span>**[SWS\_UCM\_00114]**{DRAFT} **ActivateOptionType table** d

kDefault 0x00 No override, default behaviour.

kSystemReset 0x02 Request reset of the system.

*Description* Represents the option parameter type of the Activate method.

kFunctionGroupRestart 0x01 Request restart of the functional group.

c*[\(RS\\_UCM\\_00024,](#page-15-4) [RS\\_UCM\\_00026\)](#page-15-0)*

*Name* ActivateOptionType *Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

<span id="page-41-3"></span>**[SWS\_UCM\_00132]**{DRAFT} **ActionType table** d

kUpdate 0x00 Update of a SoftwareCluster.

kInstall 0x01 Installation of a new SoftwareCluster. kRemove 0x02 Removal of a SoftwareCluster.

<span id="page-41-0"></span>**9.1.14 ActivateOptionType**

*Derived from* uint8\_t

c*[\(RS\\_UCM\\_00021\)](#page-14-5)*

<span id="page-41-1"></span>**9.1.15 ActionType**

c*[\(RS\\_UCM\\_00032\)](#page-16-0)*

42 of 73

*Name* ActionType

*Derived from* uint8\_t

*Kind* TYPE\_REFERENCE

*Description* Represents the UCM action. *Range / Symbol Limit Description*

been activated and executed.

been deactivated and original software is executed.

<span id="page-41-5"></span>packages have been properly restarted.

AUTOSAR AP Release 19-03

<span id="page-42-0"></span>**9.1.16 ResultType**

c*[\(RS\\_UCM\\_00032\)](#page-16-0)*

<span id="page-42-1"></span>**9.1.17 GetHistoryType**

*Derived from* -

<span id="page-42-2"></span>**9.1.18 GetHistoryVectorType**

*Kind* VECTOR

*Derived from* -

43 of 73

*Name* GetHistoryVectorType

*Subelements* [GetHistoryType](#page-42-7)

c*[\(RS\\_UCM\\_00032\)](#page-16-0)*

*Name* GetHistoryType *Kind* STRUCTURE *Subelements* Time uint64\_t

*Name* ResultType

*Derived from* uint8\_t

*Kind* TYPE\_REFERENCE

<span id="page-42-3"></span>**[SWS\_UCM\_00133]**{DRAFT} **ResultType table** d

*Description* Represents the result of UCM action. *Range / Symbol Limit Description*

kFailed 0x01 UCM's action failed.

<span id="page-42-4"></span>**[SWS\_UCM\_00134]**{DRAFT} **GetHistoryType table** d

<span id="page-42-5"></span>**[SWS\_UCM\_00135]**{DRAFT} **GetHistoryType table** d

<span id="page-42-7"></span>Name [SwInfoName](#page-36-8)

Action [ActionType](#page-41-4) Resolution [ResultType](#page-42-6)

Version StrongRevisionLabelString

*Description* Time refers to the activation time of the software cluster. It is represented in milliseconds of UCM's action resolution since 01.01.1970 (UTC). **Table 9.17: Implementation Data Type - GetHistoryType**

<span id="page-42-8"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

kSuccessfull 0x00 UCM's action was successful.

<span id="page-42-6"></span>**Table 9.16: Implementation Data Type - ResultType**

AUTOSAR AP Release 19-03

4

**Table 9.18: Implementation Data Type - GetHistoryVectorType**

*Description* Represents a list of UCM actions

This chapter lists all provided service interfaces of the [UCM](#page-6-3).

**[SWS\_UCM\_00073]**{DRAFT} **ProvidedPort PackageManagement** d

*Kind* ProvidedPort *Interface* [PackageManagement](#page-43-3)

**[SWS\_UCM\_00131]**{DRAFT} **ProvidedInterface PackageManagement** d

**Table 9.19: Port - PackageManagement**

<span id="page-43-6"></span><span id="page-43-3"></span>**Table 9.20: Service Interfaces - PackageManagement**

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

c*[\(RS\\_UCM\\_00032\)](#page-16-0)*

<span id="page-43-4"></span>Port

*Description Variation*

c*[\(RS\\_UCM\\_00001\)](#page-12-3)*

<span id="page-43-5"></span>Service Interface

Fields

44 of 73

<span id="page-43-0"></span>**9.2 Service Interfaces**

<span id="page-43-1"></span>**9.2.1 Provided Service Interfaces**

<span id="page-43-2"></span>**9.2.1.1 Package Management**

*Name* PackageManagement

*Name* PackageManagement *NameSpace* ara::ucm::pkgmgr

*Name* CurrentStatus

*HasGetter* true

*Description* The current status of UCM. *Type* [PackageManagerStatusType](#page-40-7) AUTOSAR AP Release 19-03

4

**Table 9.21: Service Interface PackageManagement - Field: CurrentStatus**

*Description* List of installed SoftwareClusters that are in state kPresent.

**Table 9.22: Service Interface PackageManagement - Method: GetSwClusterInfo**

*Description* This method returns a list pending changes to the set of SoftwareClusters on the adaptive platform. The

**Table 9.23: Service Interface PackageManagement - Method: GetSwClusterChangeInfo**

**Table 9.24: Service Interface PackageManagement - Method: GetSwPackages**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-44-2"></span>returned list includes all SoftwareClusters that are to be added, updated or removed. The list of changes

*Description* List of SoftwareClusters that are in state kAdded,kUpdated or kRemoved.

*Description* This method returns a list of SoftwareClusters that are in state kPresent.

*Type* [SwClusterInfoVectorType](#page-39-5)

is extended in the course of processing Software Packages.

*Type* [SwClusterInfoVectorType](#page-39-5)

*Description* This method returns the Software Packages that available in UCM.

*Description* List of Software Packages. *Type* [SwPackageInfoVectorType](#page-38-8)

*HasNotifier* true *HasSetter* false

*FireAndForget* false

*FireAndForget* false

*Parameter*

*Name* GetSwClusterInfo

<span id="page-44-1"></span>SwInfo

*Variation*

*Name* GetSwClusterChangeInfo

SwInfo

*Variation*

<span id="page-44-0"></span>Packages

*Variation*

*Direction* OUT

*Name* GetSwPackages

*FireAndForget* false

*Parameter*

45 of 73

*Direction* OUT

*Direction* OUT

Methods

*Parameter*

AUTOSAR AP Release 19-03

*Description* Start the transfer of a Software Package. The size of the Software Package to be transferred to UCM

*Description* Size (in bytes) of the Software Package to be transferred.

Insufficient memory to perform operation.

**Table 9.25: Service Interface PackageManagement - Method: TransferStart**

ProcessSwPackage, DeleteTransfer, GetLog and SetLogLevel.

<span id="page-45-0"></span>must be provided. UCM will generate a Transfer ID for subsequent calls to TransferData, TransferExit,

*Name* TransferStart

<span id="page-45-3"></span>size

id

*Name* TransferData

<span id="page-45-1"></span>id

*Variation*

*Variation*

*Variation*

[Incorrect-](#page-51-12)[Block](#page-51-12)

[Incorrect-](#page-51-13)[Size](#page-51-13)

[Insuffi](#page-51-4)[cientMemory](#page-51-4)

[Invalid-](#page-51-10)[TransferId](#page-51-10)

<span id="page-45-2"></span>blockCounter

data

*FireAndForget* false

*Variation*

*Variation*

[Insuffi](#page-51-4)[cientMemory](#page-51-4)

*Type* uint64\_t

*Description* Return TransferId. *Type* [TransferIdType](#page-36-9)

*Direction* IN

*Direction* OUT

*Description* Block-wise transfer of a Software Package to UCM.

*Description* Transfer ID. *Type* [TransferIdType](#page-36-9)

*Type* [ByteVectorType](#page-36-10)

*Description* Data block of the Software Package.

*Description* Block counter value of the current block.

The block counter value is not as expected.

Insufficient memory to perform operation.

5

— AUTOSAR CONFIDENTIAL —

The Transfer ID is invalid.

The size of the Software Package exceeds the provided size in TransferStart.

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Direction* IN

*Direction* IN

*Direction* IN

*Type* uint32\_t

*FireAndForget* false

*Parameter*

*Parameter*

*Application Errors*

*Parameter*

*Parameter*

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

46 of 73

AUTOSAR AP Release 19-03

4

Software Package authentication failed.

Software Package authentication failed.

**Table 9.26: Service Interface PackageManagement - Method: TransferData**

data size provided with TransferStart call.

Software Package authentication failed.

The operation is not supported in the current context.

**Table 9.27: Service Interface PackageManagement - Method: TransferExit**

Package integrity check failed.

[OldVersion](#page-51-11) Software Package version is too old.

The Transfer ID is invalid.

*Description* Transfer ID of the currently running request.

A general memory error occured.

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

General reject.

*Type* [TransferIdType](#page-36-9)

The operation is not supported in the current context.

TransferExit has been called but total transferred data size does not match expected

Package integrity check failed.

Package integrity check failed.

*Description* Transfer ID of the currently running request.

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

*Parameter*

*Application Errors*

*Application Errors*

47 of 73

*Name* TransferExit

<span id="page-46-0"></span>id

*Variation*

[Insuffi](#page-51-5)[cientData](#page-51-5)

[PackageIn](#page-51-6)[consistent](#page-51-6)

[Authentica](#page-51-7)[tionFailed](#page-51-7)

[Invalid-](#page-51-10)[TransferId](#page-51-10)

*Description* Delete a transferred Software Package.

*Direction* IN

[Opera](#page-51-8)[tionNotPer](#page-51-8)[mitted](#page-51-8)

*Name* DeleteTransfer

<span id="page-46-1"></span>id

*Variation*

[GeneralRe](#page-51-9)[ject](#page-51-9)

[GeneralMemo](#page-51-14)[ryError](#page-51-14)

*FireAndForget* false

*Direction* IN

*FireAndForget* false

[PackageIn](#page-51-6)[consistent](#page-51-6)

[Authentica](#page-51-7)[tionFailed](#page-51-7)

[Authentica](#page-51-7)[tionFailed](#page-51-7)

[PackageIn](#page-51-6)[consistent](#page-51-6)

*Description* Finish the transfer of a Software Package to UCM.

*Type* [TransferIdType](#page-36-9)

[Opera](#page-51-8)[tionNotPer](#page-51-8)[mitted](#page-51-8)

AUTOSAR AP Release 19-03

4

**Table 9.28: Service Interface PackageManagement - Method: DeleteTransfer**

<span id="page-47-0"></span>The operation is not supported in the current context.

[ServiceBusy](#page-52-4) Another processing is already ongoing and therefore the current processing request

The processed Software Package integrity check has failed.

The Transfer ID is invalid.

*Description* The Transfer ID of this Software Package.

has to be rejected.

Package manifest could not be read.

Insufficient memory to perform operation.

Software Package authentication failed.

*Description* Revert the changes done by processing (ProcessSwPackage) of one or several software packages.

RevertProcessedSwPackages failed.

5

— AUTOSAR CONFIDENTIAL —

Software Package.

**Table 9.29: Service Interface PackageManagement - Method: ProcessSwPackage**

The operation is not supported in the current context.

The processing operation has been interrupted by a Cancel() call.

<span id="page-47-2"></span>RevertProcessedSwPackages has been called without prior processing of a

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

The Transfer ID is invalid.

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

48 of 73

*FireAndForget* false

[Invalid-](#page-51-10)[TransferId](#page-51-10)

*Description* Process a previously transferred Software Package.

*Type* [TransferIdType](#page-36-9)

[Opera](#page-51-8)[tionNotPer](#page-51-8)[mitted](#page-51-8)

*Name* ProcessSwPackage

<span id="page-47-1"></span>id

*Variation*

[fest](#page-52-0)

[tent](#page-52-2)

[Insuffi](#page-51-4)[cientMemory](#page-51-4)

[Invalid-](#page-51-10)[TransferId](#page-51-10)

[ProcessSw-](#page-52-3)[PackageCan](#page-52-3)[celled](#page-52-3)

[Authentica](#page-51-7)[tionFailed](#page-51-7)

*Name* RevertProcessedSwPackages

[vert](#page-52-5)

[NothingToRe-](#page-52-5)

[NotAbleToRe](#page-52-6)[vertPackages](#page-52-6)

[Opera](#page-51-8)[tionNotPer](#page-51-8)[mitted](#page-51-8)

*Direction* IN

[InvalidMani-](#page-52-0)

[Processed-](#page-52-2)[Soft](#page-52-2)[warePack](#page-52-2)[ageInconsis-](#page-52-2)

*FireAndForget* false

AUTOSAR AP Release 19-03

4

**Table 9.30: Service Interface PackageManagement - Method: RevertProcessedSwPack-**

*Description* Get the progress (0 - 100%) of the currently processed Software Package.

*Type* [TransferIdType](#page-36-9)

*Description* The Transfer ID of the Software Package.

for "'No information available"'

The Transfer ID is invalid.

The Transfer ID is invalid.

*Description* This method aborts an ongoing processing of a Software Package.

*Description* The Transfer ID. *Type* [TransferIdType](#page-36-9)

[CancelFailed](#page-52-7) Cancel failed.

**Table 9.31: Service Interface PackageManagement - Method: GetSwProcessProgress**

The operation is not supported in the current context.

**Table 9.32: Service Interface PackageManagement - Method: Cancel**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-48-1"></span>The operation is not supported in the current context.

*Description* The progress of the current package processing (0% - 100%). 0x00 ... 0x64, 0xFF

*Application Errors*

*Parameter*

*Parameter*

*Application Errors*

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

49 of 73

*Name* Cancel

*FireAndForget* false

<span id="page-48-3"></span>id

*Variation*

[Opera](#page-51-8)[tionNotPer](#page-51-8)[mitted](#page-51-8)

[Invalid-](#page-51-10)[TransferId](#page-51-10)

*Direction* IN

**ages**

[Opera](#page-51-8)[tionNotPer](#page-51-8)[mitted](#page-51-8)

*Name* GetSwProcessProgress

<span id="page-48-0"></span>id

*Variation*

<span id="page-48-2"></span>progress

*Variation*

[Invalid-](#page-51-10)[TransferId](#page-51-10)

*Direction* IN

*Type* uint8\_t

*Direction* OUT

*FireAndForget* false

AUTOSAR AP Release 19-03

*Name* Rollback

<span id="page-49-1"></span>[Nothing-](#page-52-8)[ToRollback](#page-52-8)

[NotAble-](#page-52-9)[ToRollback](#page-52-9)

*Description* This method activates the processed components.

*Description* The option of the activate. *Type* [ActivateOptionType](#page-41-5)

Activate failed.

General reject.

[Opera](#page-51-8)[tionNotPer](#page-51-8)[mitted](#page-51-8)

<span id="page-49-0"></span>option

*Variation*

[Error-](#page-52-10)[DuringActi](#page-52-10)[vation](#page-52-10)

[rorNoValid-](#page-52-11)[Processing](#page-52-11)

[MissingDe](#page-52-1)[pendencies](#page-52-1)

<span id="page-49-2"></span>[GeneralRe](#page-51-9)[ject](#page-51-9)

*Description* This method sets the log level for a package.

[Opera](#page-51-8)[tionNotPer](#page-51-8)[mitted](#page-51-8)

[Opera](#page-51-8)[tionNotPer](#page-51-8)[mitted](#page-51-8)

[Er-](#page-52-11)

*Direction* IN

*FireAndForget* false

*Name* Activate

*FireAndForget* false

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

50 of 73

*Name* Finish

*FireAndForget* false

*Name* SetLogLevel

*FireAndForget* false

*Description* Rollback the system to the state before the packages were processed.

Rollback failed.

Rollback cannot be performed due to no rollback data available.

Activate cannot be performed because previous processing is invalid.

Activate cannot be performed because of missing dependencies.

The operation is not supported in the current context.

<span id="page-49-3"></span>The operation is not supported in the current context.

**Table 9.35: Service Interface PackageManagement - Method: Finish**

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Table 9.34: Service Interface PackageManagement - Method: Activate**

*Description* This method finishes the processing for the current set of processed Software Packages. It does a cleanup of all data of the processing including the sources of the Software Packages.

The operation is not supported in the current context.

**Table 9.33: Service Interface PackageManagement - Method: Rollback**

AUTOSAR AP Release 19-03

4

<span id="page-50-2"></span>id

*Parameter*

*Parameter*

*Application Errors*

*Parameter*

*Parameter*

*Application Errors*

*Parameter*

51 of 73

*Name* GetHistory

*Parameter* timestampLT

*FireAndForget* false

*Name* GetLog

*FireAndForget* false

<span id="page-50-1"></span><span id="page-50-0"></span>id

log

*Variation*

*Variation*

[Invalid-](#page-51-10)[TransferId](#page-51-10)

<span id="page-50-3"></span>timestampGE

*Variation*

*Direction* IN

*Direction* OUT

*Variation*

logLevel

*Variation*

[Invalid-](#page-51-10)[TransferId](#page-51-10)

*Direction* IN

*Direction* IN

*Description* The Transfer ID. *Type* [TransferIdType](#page-36-9)

*Type* [LogLevelType](#page-39-4)

*Description* The new log level to be used.

*Description* Getter method to poll for the log messages of the current Session.

*Description* The Transfer ID. *Type* [TransferIdType](#page-36-9)

*Description* The log messages. *Type* [LogVectorType](#page-40-8)

The Transfer ID is invalid.

The Transfer ID is invalid.

*Description* Getter method to retrieve all actions that have been performed by UCM.

*Description* Earliest timestamp (inclusive)

*Description* Latest timestamp (exclusive)

*Type* uint64\_t

*Direction* IN

**Table 9.37: Service Interface PackageManagement - Method: GetLog**

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Table 9.36: Service Interface PackageManagement - Method: SetLogLevel**

AUTOSAR AP Release 19-03

4

*Description* The history of all actions that have been performed by UCM.

**Table 9.38: Service Interface PackageManagement - Method: GetHistory**

c*[\(RS\\_UCM\\_00001,](#page-12-3) [RS\\_UCM\\_00002,](#page-12-1) [RS\\_UCM\\_00008,](#page-13-0) [RS\\_UCM\\_00010,](#page-13-2) [RS\\_UCM\\_00011,](#page-13-4) [RS\\_UCM\\_00015,](#page-14-6) [RS\\_UCM\\_00018,](#page-14-2) [RS\\_UCM\\_00021,](#page-14-5) [RS\\_UCM\\_00022,](#page-14-7) [RS\\_UCM\\_00023,](#page-14-3) [RS\\_UCM\\_00024,](#page-15-4) [RS\\_UCM\\_00025,](#page-15-3)*

*Type* uint64\_t

*Type* [GetHistoryVectorType](#page-42-8)

*Direction* IN

*Direction* OUT

This chapter lists all application errors of the [UCM](#page-6-3).

<span id="page-51-3"></span>**[SWS\_UCM\_00136]**{DRAFT} **UCMErrorDomain** d

InvalidTransferId 4 The Transfer ID is invalid.

PackageInconsistent 7 Package integrity check failed.

GeneralMemoryError 11 A general memory error occured.

AuthenticationFailed 8 Software Package authentication failed. OldVersion 9 Software Package version is too old.

InsufficientMemory 1 Insufficient memory to perform operation. IncorrectBlock 2 The block counter value is not as expected.

IncorrectSize 3 The size of the Software Package exceeds the provided size in TransferStart.

InsufficientData 6 TransferExit has been called but total transferred data size does not

<span id="page-51-14"></span><span id="page-51-9"></span>5

— AUTOSAR CONFIDENTIAL —

<span id="page-51-13"></span><span id="page-51-12"></span><span id="page-51-11"></span><span id="page-51-10"></span><span id="page-51-8"></span><span id="page-51-7"></span><span id="page-51-6"></span><span id="page-51-5"></span><span id="page-51-4"></span>match expected data size provided with TransferStart call.

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

OperationNotPermitted 5 The operation is not supported in the current context.

*Name Code Description*

GeneralReject 10 General reject.

*Variation*

history

*Parameter*

*[RS\\_UCM\\_00032\)](#page-16-0)*

<span id="page-51-0"></span>**9.3 Application Errors**

<span id="page-51-1"></span>**9.3.1 Application Error Domain**

<span id="page-51-2"></span>**9.3.1.1 UCMErrorDomain**

52 of 73

*Variation*

AUTOSAR AP Release 19-03

4 ServiceBusy 12 Another processing is already ongoing and therefore the current

NothingToRevert 14 RevertProcessedSwPackages has been called without prior

NothingToRollback 17 Rollback cannot be performed due to no rollback data available.

ErrorNoValidProcessing 20 Activate cannot be performed because previous processing is invalid. MissingDependencies 21 Activate cannot be performed because of missing dependencies. ProcessSwPackageCancelled 22 The processing operation has been interrupted by a Cancel() call. ProcessedSoftwarePackageInconsistent 23 The processed Software Package integrity check has failed.

<span id="page-52-3"></span><span id="page-52-2"></span><span id="page-52-1"></span>**Table 9.39: Application Errors of UCMErrorDomain**

c*[\(RS\\_UCM\\_00006,](#page-12-5) [RS\\_UCM\\_00007,](#page-12-2) [RS\\_UCM\\_00012,](#page-13-3) [RS\\_UCM\\_00013,](#page-13-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

InvalidManifest 13 Package manifest could not be read.

NotAbleToRevertPackages 15 RevertProcessedSwPackages failed.

CancelFailed 16 Cancel failed.

NotAbleToRollback 18 Rollback failed. ErrorDuringActivation 19 Activate failed.

*[RS\\_UCM\\_00014\)](#page-14-8)*

53 of 73

<span id="page-52-4"></span><span id="page-52-0"></span>processing request has to be rejected.

<span id="page-52-11"></span><span id="page-52-10"></span><span id="page-52-9"></span><span id="page-52-8"></span><span id="page-52-7"></span><span id="page-52-6"></span><span id="page-52-5"></span>processing of a Software Package.

AUTOSAR AP Release 19-03

<span id="page-53-0"></span>**10 Sequence diagrams**

Diagnostic Application (OEM specific)

<span id="page-53-1"></span>**10.1 Update process**

**sd Update**

**ref**

**ref**

**ref**

54 of 73

AUTOSAR AP Release 19-03

«ServiceProvider» :UCM

**Data transmission**

**Processing**

**Activation**

**Figure 10.1: Sequence diagram showing the update process**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

«ServiceProvider» :UCM

<span id="page-54-0"></span>**10.2 Data transmission**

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

55 of 73

AUTOSAR AP Release 19-03

storeData (byteVector)

checkTransferredPackage()

<span id="page-55-0"></span>**10.3 Package processing**

Diagnostic Application (OEM specific)

**opt**

**opt**

**opt continously**

56 of 73

GetSwProcessProgress(TransferId): uint8

:progress

:progress = 100, SUCCESS

**Figure 10.3: Sequence diagram showing the package processing**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

CurrentStatus= :READY

GetSwProcessProgress(TransferId): uint8

CurrentStatus= :BUSY

:ProcessSwPackageReturnType

ProcessSwPackage(TransferId): ProcessSwPackageReturnType

: SwPackageInfoVectorType

GetSwPackages(): SwPackageInfoVectorType

SetLogLevel(TransferId, LogLevel)

CurrentStatus= :IDLE

Subscribe(CurrentStatus)

AUTOSAR AP Release 19-03

«ServiceProvider» :External Reference

FunctionGroupState\_{Function Group} (Verify)

Subscribe(FunctionGroupState\_{Function Group})

Cleanup()

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Figure 10.4: Sequence diagram showing the activation process**

— AUTOSAR CONFIDENTIAL —

checkPackageDependencies()

«ServiceProvider» :External Reference

<span id="page-56-0"></span>**10.4 Activation**

Diagnostic Application (OEM specific)

57 of 73

CurrentStatus(Activating)

:ActivateReturnType

Activate(): ActivateReturnType

:READY

Subscribe(CurrentStatus)

CurrentStatus(Activated)

Finish(): FinishReturnType

:FinishReturnType

AUTOSAR AP Release 19-03

Management

«ServiceSwCompo... State Management

<span id="page-57-0"></span>**A Not applicable requirements**

none

58 of 73

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

AUTOSAR AP Release 19-03

<span id="page-58-0"></span>**B Mentioned Class Tables**

*Base ARObject*, *MultilanguageReferrable*, *Referrable*

ViewMap, VlanConfig, WaitPoint *Attribute Type Mul. Kind Note*

59 of 73

*Class Identifiable* (abstract)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractEvent*, *AbstractImplementationDataTypeElement*, *AbstractServiceInstance*,

<span id="page-58-1"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AdaptiveModuleInstantiation*, AdaptiveSwcInternalBehavior, ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartitionMapping, AsynchronousServerCallResultPoint, *AtpBlueprint*, *Atp Blueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, BswInternalTriggeringPoint, BswModuleDependency, *BuildActionEntity*, BuildActionEnvironment, CanTp Address, CanTpChannel, CanTpNode, Chapter, CheckpointTransition, ClassContentConditional, ClientId Definition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, *CryptoServiceMapping*, Data PrototypeGroup, DataTransformation, DdsRpcServiceDeployment, DependencyOnArtifact, Deterministic ClientResourceNeeds, *DiagEventDebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticData Element, DiagnosticFunctionInhibitSource, DiagnosticMasterToSlaveEventMapping, *DiagnosticRoutine Subfunction*, DoIpLogicAddress, E2EProfileConfiguration, ECUMapping, *EOCExecutableEntityRef Abstract*, EcuPartition, EcucContainerValue, *EcucDefinitionElement*, EcucDestinationUriDef, Ecuc EnumerationLiteralDef, EcucQuery, EcucValidationCondition, End2EndEventProtectionProps, EndToEnd Protection, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeature MapAssertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeature Restriction, FMFeatureSelection, FieldMapping, FireAndForgetMapping, FlatInstanceDescriptor, Flexray ArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPduPool, *FrameTriggering*, General Parameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, Hw AttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeaderFilterList, ISignalToI PduMapping, ISignalTriggering, *IdentCaption*, InterfaceMapping, InternalTriggeringPoint, J1939Shared AddressCluster, J1939TpNode, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, Mac MulticastGroup, McDataInstance, MemorySection, MethodMapping, ModeDeclaration, ModeDeclaration Mapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, NvBlockDescriptor, *Packageable Element*, ParameterAccess, PduToFrameMapping, PduTriggering, PerInstanceMemory, PersistencyFile Proxy, PersistencyKeyValuePair, PhmAction, *PhmActionItem*, PhmActionList, PhmArbitration, Phm LogicalExpression, PhmRule, *PhmSupervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ProcessDesignToMachineDesignMapping, ProcessToMachineMapping, Processor, ProcessorCore, PskIdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, *Rest*

*AbstractEndpoint*, RestElementDef, RestResourceDef, RootSwComponentPrototype, RootSw CompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, Sec OcJobMapping, SecOcJobRequirement, *SecureComProps*, SecureCommunicationAuthenticationProps, *SecureCommunicationDeployment*, SecureCommunicationFreshnessProps, *ServerCallPoint*, *Service EventDeployment*, *ServiceFieldDeployment*, ServiceInstanceToSignalMapping, *ServiceInterfaceElement Mapping*, ServiceInterfaceElementSecureComConfig, ServiceInterfaceMapping, *ServiceMethod Deployment*, *ServiceNeeds*, SignalBasedFieldToISignalTriggeringMapping, SocketAddress, Someip EventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, StartupConfig, StructuredReq, SupervisionCheckpoint, SwGenericAxisParamType, SwServiceArg, Swc ServiceDependency, SwcToApplicationPartitionMapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, TcpOptionFilterList, *TimeBaseResource*, TimingCondition, *TimingConstraint*, *Timing Description*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, TlsJobMapping, Topic1, TpAddress, TraceableText, *TracedFailure*, *TransformationProps*, TransformationPropsToService InterfaceElementMapping, TransformationTechnology, Trigger, VariableAccess, VariationPointProxy,

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

AUTOSAR AP Release 19-03

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR

The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of

If the id namespace is omitted, DCE is assumed.

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

0..1 aggr This represents a general but brief (one paragraph)

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-50

**Tags:** xml.sequenceOffset=-40

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-30

the IDs is not in practice disputed.

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

question is built or is used. Therefore it is a

are mere design notes.

DocumentationBlock.

4

<span id="page-59-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

models.

An example is

**Table B.1: Identifiable**

— AUTOSAR CONFIDENTIAL —

**Tags:** xml.attribute=true

*Class Identifiable* (abstract) desc MultiLanguageOverview Paragraph

60 of 73

AUTOSAR AP Release 19-03

0..1 aggr This aggregation handles conflicts. If it yields true then the SoftwareCluster shall not be installed.

> elements that cannot derive from UploadablePackage Element and that contribute to the completeness of the

considered in the context of a SoftwareCluster.

**Tags:** atp.Splitkey=containedPackageElement

ClusterDesigns applicable for the enclosing Software

extract applicable to the referencing SoftwareCluster

\* ref This reference identifies model elements that are required to complete the manifest content. **Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=conflictsTo

definition of the SoftwareCluster. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

atp.Status=draft

atp.Status=draft

atp.Status=draft

atp.Status=draft

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

**Stereotypes:** atpSplitable

**Tags:** atp.Status=draft

atp.Status=draft

Cluster.

design SoftwareClusterDesign \* ref This reference represents the identification of all Software

5

— AUTOSAR CONFIDENTIAL —

Process \* ref This reference represent the processes contained in the

**Tags:** atp.Status=draft

enclosing SoftwareCluster. **Tags:** atp.Status=draft

0..1 aggr This aggregation can be taken to identify a dependency for the enclosing SoftwareCluster. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=dependsOn

\* aggr This aggregation represents the collection of diagnostic addresses that apply for the SoftwareCluster.

**Tags:** atp.Splitkey=diagnosticAddress

0..1 ref This reference represents the definition of the diagnostic

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

FibexElement \* ref This allows for referencing FibexElements that need to be

ARElement \* ref This reference represents the collection of model

*Class* **SoftwareCluster**

conflictsTo SoftwareCluster

contained ARElement

containedFibex Element

contained Package Element

contained Process

diagnostic Address

diagnostic Extract

61 of 73

**Tags:** atp.Status=draft

*Element*, *Referrable*

DependencyFormula

UploadablePackage

DependencyFormula

SoftwareCluster DiagnosticAddress

Set

DiagnosticContribution

Element

dependsOn SoftwareCluster

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::UploadableSoftwarePackage

atp.recommendedPackage=SoftwareClusters

<span id="page-60-0"></span>shall contain all software and configuration for a given purpose.

*Note* This meta-class represents the ability to define an uploadable software-package, i.e. the SoftwareCluster

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-58-1)*, *MultilanguageReferrable*, *Packageable*

AUTOSAR AP Release 19-03

a license of the enclosing SoftwareCluster. In many cases open source licenses require the inclusion of the full license text to any software that is released under the

that need to be included with the SoftwareCluster in order to establish infrastructure required for the installation of

the previous version. The list of changes might require

4

license Documentation \* ref This attribute allows for the inclusion of the the full text of

releaseNotes Documentation 0..1 ref This attribute allows for the explanations of changes since

vendorId PositiveInteger 1 attr Vendor ID of this Implementation according to the

**Table B.2: SoftwareCluster**

— AUTOSAR CONFIDENTIAL —

[SoftwareCluster](#page-60-0) \* ref This reference is used to identify the sub-Software

respective license. **Tags:** atp.Status=draft

the SoftwareCluster. **Stereotypes:** atpSplitable

**Tags:** atp.Status=draft

**Stereotypes:** atpSplitable

AUTOSAR vendor list.

1 attr This attribute can be used to describe a version

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

vendor's signature. **Tags:** atp.Status=draft

atp.Status=draft

atp.Status=draft

\* ref This reference identifies AdaptiveModuleInstantiations

**Tags:** atp.Splitkey=moduleInstantiation

the creation of multiple paragraphs of test.

Clusters of an "umbrella" SoftwareCluster.

**Tags:** atp.Splitkey=subSoftwareCluster

1 ref This reference identifies the certificate that represents the

information for the enclosing SoftwareCluster.

*Class* **SoftwareCluster**

AdaptiveModule Instantiation

CryptoService Certificate

version StrongRevisionLabel String

module Instantiation

subSoftware Cluster

vendor Signature

62 of 73

AUTOSAR AP Release 19-03

<span id="page-62-0"></span>**C Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document. In addition, the standardized public interfaces which are accessible by user space applications

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

UCM shall provide the notification to other Functional Clusters that changes have been done to the software. This enables other functional clusters to check if updated manifests have changes relevant for the concerned Functional Cluster. This can be done

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

through the field CurrentStatus provided by the UCM service.

(see chapter [8\)](#page-35-0) can also be used for interaction between Functional Clusters.

<span id="page-62-1"></span>**C.1 Overview**

provider.

63 of 73

<span id="page-62-2"></span>**C.2 Interfaces Tables**

<span id="page-62-3"></span>**C.2.1 UCM update notification**

might depend e.g. on the used Operating System.

AUTOSAR AP Release 19-03

<span id="page-63-0"></span>**D Packages distribution within vehicle (informative)**

To prepare next releases of this specification, Update and Configuration Management team appends to this specification its future image of packages distribution from a backend into a vehicle and between different [UCM](#page-6-3)s by sharing sequence diagrams. Intention of this appendix is to gather comments from Autosar community to ensure

This vision involves so called [UCM](#page-6-3) master (former Vehicle Update Manager, VUM) which is communicating with backend through network means that are out of scope for this work. This [UCM](#page-6-3) master could be replaced by another [UCM](#page-6-3) ([UCM](#page-6-3) slaves) if [UCM](#page-6-3)

[UCM](#page-6-3) master receives a vehicle package manifest container sent by backend which contains all software cluster descriptions along with campaign orchestration needed by [UCM](#page-6-3) to distribute the Software Packages within vehicle. After manifest reception and authentication, [UCM](#page-6-3) master streams the Software Packages to the related [UCM](#page-6-3) slaves, perform processing and activation according to campaign orchestration defined sequence. More details could be found in document [\[10\]](#page-7-12)

**Figure D.1: Vehicle package overview**

It is considered that distribution method of packages via internet network into vehicle could also be performed using diagnostic. For instance, if there would be a car communication issue, we could imagine a technician from a garage would download from

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

future API's quality. All described methods have to be later specified.

<span id="page-63-1"></span>**D.1 Overview**

master is failing.

64 of 73

AUTOSAR AP Release 19-03

a backend a vehicle package manifest along software packages that would then be pushed to UCM master via diagnostic service manager and diagnostic application.

[UCM](#page-6-3) master is generally acting like an application or [UCM](#page-6-3) client, following the already

**Figure D.2: Vehicle infrastructure example**

For [UCM](#page-6-3) master to distribute software packages to other [UCM](#page-6-3) slaves, [UCM](#page-6-3) master has to discover other [UCM](#page-6-3) slaves in vehicle. This discovery could be at boot or later but at least before any communication with backend are engaged. Each [UCM](#page-6-3) has a unique identifier that is part of SwClusterInfo type to help [UCM](#page-6-3) master streaming packages to

[UCM](#page-6-3) master offers *UCM slave discovery service* and receives data which are necessary to transfer packages to certain destinations. [UCM](#page-6-3) slaves send these data by responding the service from [UCM](#page-6-3) master. The data could be a combination of the destination information (e.g. IP address, MAC address, port number) but also could be a key which could link to the destination information by using certain structure (e.g. KVS, mapping table). *UCM slave discovery* can be done in a similar process to SOME/IP

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

specified general sequence (transfer, process, activate/rollback, finish).

<span id="page-64-0"></span>**D.2 Packages distribution sequence diagrams**

<span id="page-64-1"></span>**D.2.1 UCM slave discovery**

target [UCM](#page-6-3) slaves.

Service Discovery [\[6\]](#page-7-8).

65 of 73

AUTOSAR AP Release 19-03

**Figure D.3: Discover UCM slaves**

From a regular basis, [UCM](#page-6-3) master and slaves can collect information of present SWCLs from the other Adaptive Platforms of the vehicle in order to be used later when communicating with backend and then determine if there are new actions (update, remove,

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-65-0"></span>**D.2.2 Collect information of present SWCLs in vehicle**

install) required.

66 of 73

AUTOSAR AP Release 19-03

Adaptive platform A Adaptive platform B

:SwClusterInfoVector

**Figure D.4: Collect information of SWCLs present in vehicle from several Adaptive Plat-**

In order to find out if there is a new update available from backend or the need to install or remove a SWCL, vehicle and backend have to share their current status and either

Backend will have the possibility to push a package into the vehicle when communica-

Communication trial between backend and [UCM](#page-6-3) master can be done on driver's request

Case where vehicle is computing the difference between SWCLs versions that are

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

backend or vehicle have to compute what [UCM](#page-6-3) action is needed.

tion is established, for instance for security purpose.

<span id="page-66-1"></span>**D.2.3.1 Pull package from backend into vehicle**

present in vehicle and the ones available in backend.

GetSwClusterInfo()

**sd** [UseCase] 1. Determine installed SWCL in vehicle [Determine installed SWCL in vehicle]

Diagnostic tool *(from Actors)*

**forms**

<span id="page-66-0"></span>**D.2.3 Action computation**

or from a scheduler.

67 of 73

UCM master *(from Actors)* AUTOSAR AP Release 19-03

UCM slave 1 *(from Actors)*

Vehicle

UCM master *(from Actors)*

**opt Optional**

UCM master is trying to establish communication with backend based on scheduler and depending of platform and vehicle state

MergeSwClusterInfoVectors()

:SwClusterInfoVector

GetSwClusterInfo()

**sd** [UseCase] 2.1 Pull package from backend [2.1 Pull package from backend]

-->New API

UCM Master could regularly (scheduler or diag trigger) update whole vehicle installed SWCluters

UCM master should discover at vehicle boot the other UCM slaves

Add UCM id in SwClusterInfoVector

type

SWClusters that can be updated but also pushed by

> VehicleSwPackage ()

ComputeUpdatesAndDependencies()

**Figure D.5: Pull package from backend**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

RequestSwClusterPackages (SwClusterInfoVector)

:CommunicationEstablished

SendSwClusterInfo(SwClusterInfoVector, VIN)

AvailableSwClusters(): SwClusterInfoVector

EstablishCommunicationChannel()

backend

68 of 73

Backend *(from Actors)* AUTOSAR AP Release 19-03

Adaptive Platform <sup>B</sup> Adaptive Platform <sup>C</sup> Adaptive Platform <sup>A</sup>

:SwClusterInfoVector

GetSwClusterInfo()

UCM slave 1 *(from Actors)*

Management

UCM slave 2 *(from Actors)*

<span id="page-68-0"></span>**D.2.3.2 Push package from backend into vehicle**

present in vehicle and the ones available in backend.

**opt Optionnal** Backend is requesting installed

:SwClusterInfoVector, VIN

ComputeUpdatesAndDependencies()

<span id="page-68-1"></span>**D.2.4 Packages transfer from backend into targeted UCM**

VehicleSwPackage ()

**sd** [UseCase] 2.2 pushed package from backend [2.2 pushed package from backend]

EstablishCommunicationChannel()

:CommunicationEstablished

SendSwClusterInfo()

Backend is trying to establish communication with UCM master

SWClusters in vehicle

Backend *(from Actors)*

69 of 73

Case where backend is computing the difference between SWCLs versions that are

UCM master *(from Actors)*

Vehicle

UCM slave 1 *(from Actors)*

GetSwClusterInfo()

:SwClusterInfoVector

MergeSwClusterInfoVectors()

:SwClusterInfoVector

**Figure D.6: Push package from backend**

To reduce as much as possible the amount of data temporarily stored between backend and targeted [UCM](#page-6-3), package is divided in blocks that are streamed and counted, allowing easy resume in case of communication loss. Driver should be asked before

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

downloading package as communication could have safety and cost impact.

GetSwClusterInfo()

AUTOSAR AP Release 19-03

Management

UCM slave 2 *(from Actors)*

Adpative platform B Adaptive platform C

checkAvailableMemory()

Vehicle

TemporyStoreVehiclePackageManifest()

ParseSWCLPackageManisfests(): ((UCM Slave1 Id, SWCLPackageBSize),( UCM slave2 Id, SWCLPackageBSize))

UCM slave 1 *(from Actors)*

Adaptive Platform A

Counter argument for efficient resume

transferExit(transferId1)

:transferDataReturn

transferData(transferId1, block, blockCounter)

TransferStart(SWCLPackageASize)

:transferId1

TransferStart (SWCLPackageBSize)

transferExit(TransferId2)

**Figure D.7: Stream packages blocks from backend into targeted UCM**

— AUTOSAR CONFIDENTIAL —

:transferDataReturn

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

transferData(transferId2, Block, BlockCounter)

:transferId2

UCM master *(from Actors)*

**sd** [UseCase] 3 Distribute Software packages to UCM slaves [3 Distribute Software packages to UCM slaves]

:Approved

WaitApproval()

AskDriverForPackageDownload()

Driver *(from Actors)*

SendVehicleSwPackageManifest(VehicleSwPackageManifest)

**par Transfers could be performed in parallel**

**opt**

**loop Streaming of package A**

BlockDownload(Block): PackageAName, counter

DownloadFinished(PackageAName)

DownloadBlockTrigger(PackageAName, counter)

BlockDownload(Block): PackageBName, counter

DownloadFinished(PackageBName)

DownloadBlockTrigger(PackageBName, counter)

**loop Streaming of package B**

70 of 73

Backend *(from Actors)* AUTOSAR AP Release 19-03

UCM slave 2 *(from Actors)*

UCM master creates connection with UCM slaves

Management

CheckAvailableMemory()

1. if upgrade, Check InstalledVersion < NewVersion 2. if delta package, Check

> CheckSWCLAvailableMemory (SWCLPayloadSize)

ParseActionFromManifest()

PacakgeIntegrityCheck(PackageSignature)

CheckVersion(Version, PreviousVersion)

InstalledVersion=PreviousVersion What to do if failing ?

ParseActionFromManifest()

CheckSWCLAvailableMemory (SWCLPayloadSize)

CheckVersion(Version, PreviousVersion)

PackageIntegrityCheck(PackageSignature)

Could be needed starting point if any preceding interruption

UCM slave 2 *(from Actors)*

<span id="page-70-0"></span>**D.2.5 Package processing**

What to do when failing dependencies ?

AskDriverForUpdateProcessing()

DriverApproval()

WaitApproval()

Driver *(from Actors)*

**opt**

71 of 73

**sd** [UseCase] 4 Software packages processing [4 Software packages processing]

UCM master *(from Actors)*

**par Processes packages in parallel opt**

**opt**

**loop Until Progress = 100**

GetProcessProgress(transferId1): ProcessingStatusType

:progress=100

ProcessSwPackage(transferId1): ProcessSwPackageReturnType

GetPackagesToProcess(SwInfoName1): SwInfoVectorType

CheckVehicleSWCLDependencies (VehiclePackageDependencies)

:Idle

Subscribe(CurrentStatus)

ParseVehiclePackageManifest(): CampaignOrchestration, Dependencies

:progress=100

**Figure D.8: Packages processing by UCMs**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

GetProcessProgress(transferId2): ProcessingStatusType

ProcessSwPackage(transferId2): ProcessSwPacakgeReturnType

GetPackagesToProcess(SwInfoName2): SwInfoVectorType

**loop Until Progress = 100**

UCM slave 1 *(from Actors)* AUTOSAR AP Release 19-03

UCM slave 2 *(from Actors)*

Partition activation

swapPartitionAndSyncThem()

CheckPackageDependencies (PackageDependencies)

DefineActivationMethod(PackageContentType or ActionMethod)

Sw restart activation

startNewSWCLIfNeeded()

stopOldSWCLIfNeeded()

CheckPackageDependencies (PackageDependencies)

DefineActivationMethod(PackageContentType or ActionMethod)

<span id="page-71-0"></span>**D.2.6 Package activation**

DriverReady()

AskDriverForUpdateActivation()

Driver *(from Actors)*

**opt Optional Action**

**opt Optional Action**

72 of 73

InformBackendUpdateResult(): SWCLVector:Status

InformDriverUpdateResult()

**sd** [UseCase] 5 Software packages activation [5 Software packages activation]

UCM master *(from Actors)*

> API to be changed Optional Argument

CheckVehicleState()

:READY

Activate(ActivationMethod)

Subscribe(CurrentStatus)

Finish()

:ActivateReturn = ACTIVATING

**par Activations could be performed in parallel**

UCM slave 1 *(from Actors)*

Checking EMO from all Adaptive platforms

:ActivateReturn = ACTIVATING

Finish()

**Figure D.9: Packages activation by UCMs**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Activate(CampaignOrchestration)

:READY

Subscribe(CurrentStatus)

AUTOSAR AP Release 19-03

Rollback()

:RollbackReturn

:ERROR

Activation(CampaignOrchestration)

:READY

Subscribe(CurrentStatus)

<span id="page-72-0"></span>**D.2.7 Package rollback**

Backend *(from Actors)*

**sd** [UseCase] 5.1 Software clusters rollback [5.1 Software clusters rollback]

**opt Inform failure to backend or driver**

<span id="page-72-1"></span>**D.2.8 Campaign reporting**

SWCLs present in vehicle.

73 of 73

InformBackendUpdateResult(SwClusterInfoType)

InformDriverUpdateResult ()

**Figure D.10: Packages rollback by UCMs**

After campaign is finished (finish method has been sent to all UCMs), UCM should report to backend server status of the vehicle, with for instance updated information of

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Driver *(from Actors)*

UCM master *(from Actors)* AUTOSAR AP Release 19-03

UCM slave 1 *(from Actors)*