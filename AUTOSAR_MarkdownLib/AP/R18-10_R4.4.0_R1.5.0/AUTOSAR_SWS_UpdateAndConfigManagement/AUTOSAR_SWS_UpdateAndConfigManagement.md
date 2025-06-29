• Updated interaction other functional clusters like PER and EMO/SM • Introduction of vehicle package

• Extended and updated service

• Introduction of Software Package • Introduction to securing update

Configuration Management

**Document Title** Specification of Update and

**Document Change History**

— AUTOSAR CONFIDENTIAL —

distribution

interface

process

• Initial release

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 888

**Document Status** Final

**Part of Standard Release** 18-10

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

1 of 67

AUTOSAR AP Release 18-10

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

2 of 67

writing from the publisher.

AUTOSAR AP Release 18-10

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and abbreviations](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other functional clusters](#page-9-0) 10

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-14-0) 15

[8 API specification](#page-30-0) 31

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[7.1 Technical Overview](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.1 Software Package Management](#page-15-0) . . . . . . . . . . . . . . . . 16 [7.1.1.1 Software Package](#page-15-1) . . . . . . . . . . . . . . . . . . . 16 [7.1.1.2 Content of a Software Package](#page-16-0) . . . . . . . . . . . . 17 [7.1.1.3 Applications Persisted Data](#page-16-1) . . . . . . . . . . . . . . 17 [7.1.2 Runtime dependencies](#page-17-0) . . . . . . . . . . . . . . . . . . . . . 18 [7.1.3 Update scope and state management](#page-17-1) . . . . . . . . . . . . . 18 [7.2 Transferring Software Packages](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . 19 [7.3 Processing Software Packages](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . 21 [7.4 Status Reporting](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5 Activation and Rollback](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.5.1 Activation](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.5.2 Rollback](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.5.3 Boot options](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.5.4 Failing Activation](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.5.5 Boot monitoring](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.5.6 Finishing activation](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . 28 [7.6 Logging and history](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.7 Version Reporting](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.8 SoftwareCluster lifecycle](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.9 Securing Software Updates](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . 30

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 Interfaces to Adaptive State Management](#page-9-1) . . . . . . . . . . . . . . . . 10 [5.2 UCM service over ara::com](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.3 Interfaces to Adaptive Crypto Interface](#page-9-3) . . . . . . . . . . . . . . . . . . 10 [5.4 Interfaces to Identity and Access Management](#page-9-4) . . . . . . . . . . . . . 10

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.3 Further applicable specification](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . 8

**Table of Contents**

3 of 67

AUTOSAR AP Release 18-10

[9 Service Interfaces](#page-31-0) 32

[9.1 Type definitions](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [9.1.1 TransferIdType](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [9.1.2 SwInfoName](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [9.1.3 ByteVectorType](#page-31-4) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [9.1.4 SwPackageStateType](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . 33 [9.1.5 SwPackageInfoType](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . 33 [9.1.6 SwPackageInfoVectorType](#page-32-2) . . . . . . . . . . . . . . . . . . . 33 [9.1.7 SwClusterStateType](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . 34 [9.1.8 SwClusterInfoType](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . 34 [9.1.9 SwClusterInfoVectorType](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35 [9.1.10 LogLevelType](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [9.1.11 LogEntryType](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [9.1.12 LogVectorType](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [9.1.13 PackageManagerStatusType](#page-35-1) . . . . . . . . . . . . . . . . . . 36 [9.1.14 ActivateOptionType](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . 37 [9.1.15 ActionType](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.1.16 ResolutionType](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.1.17 GetHistoryType](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [9.1.18 GetHistoryVectorType](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . 38 [9.2 Service Interfaces](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [9.2.1 Provided Service Interfaces](#page-38-1) . . . . . . . . . . . . . . . . . . . 39 [9.2.1.1 Package Management](#page-38-2) . . . . . . . . . . . . . . . . . 39

[9.3 Application Errors](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [9.3.1 Application Error Domain](#page-45-1) . . . . . . . . . . . . . . . . . . . . 46 [9.3.1.1 UCMErrorDomain](#page-45-2) . . . . . . . . . . . . . . . . . . . 46

[10 Sequence diagrams](#page-47-0) 48

[A Not applicable requirements](#page-51-0) 52

[B Mentioned Class Tables](#page-52-0) 53

[C Interfaces to other Functional Clusters \(informative\)](#page-56-0) 57

[D Packages distribution within vehicle \(informative\)](#page-57-0) 58

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

4 of 67

[D.1 Overview](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [D.2 Packages distribution sequence diagrams](#page-58-0) . . . . . . . . . . . . . . . . 59 [D.2.1 UCM slave discovery](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . 59 [D.2.2 Collect information of present SWCLs in vehicle](#page-59-0) . . . . . . . 60

[C.1 Overview](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [C.2 Interfaces Tables](#page-56-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [C.2.1 UCM update notification](#page-56-3) . . . . . . . . . . . . . . . . . . . . . 57

[10.1 Update process](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [10.2 Data transmission](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.3 Package processing](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.4 Activation](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51

AUTOSAR AP Release 18-10

[D.2.3 Action computation](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . 61 [D.2.3.1 Pull package from backend into vehicle](#page-60-1) . . . . . . . . 61 [D.2.3.2 Push package from backend into vehicle](#page-62-0) . . . . . . . 63 [D.2.4 Packages transfer from backend into targeted UCM](#page-62-1) . . . . . 63 [D.2.5 Package processing](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . 65 [D.2.6 Package activation](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . 66 [D.2.7 Package rollback](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . 67 [D.2.8 Campaign reporting](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . 67

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

5 of 67

AUTOSAR AP Release 18-10

<span id="page-5-0"></span>**1 Introduction and functional overview**

nature of the [AUTOSAR Adaptive Platform](#page-6-1).

• Receiving and buffering software updates

• Validating the outcome of a software update

have to be located on the same ECU.

for:

tion

ure

6 of 67

This software specification contains the functional description and interfaces of the functional cluster Update and Configuration Management which belongs to the [AUTOSAR Adaptive Platform](#page-6-1) Services. Update and Configuration Management has the responsibility of installing, updating and removing software on an [AUTOSAR](#page-6-1) [Adaptive Platform](#page-6-1) in a safe and secure way while not sacrificing the dynamic

The Update and Configuration Management functional cluster is responsible

• Checking that enough resources are available to ensure a software update

• Version reporting of the software present in the [AUTOSAR Adaptive Platform](#page-6-1)

• Performing software updates and providing log messages and progress informa-

• Providing rollback functionality to restore a known functional state in case of fail-

In addition to updating and changing software on the [AUTOSAR Adaptive Plat](#page-6-1)[form](#page-6-1), the Update and Configuration Management is also responsible for updates and changes to the [AUTOSAR Adaptive Platform](#page-6-1) itself, including all functional clusters, the underlying POSIX OS and its kernel with the responsibilities defined above.

In order to allow flexibility in how Update and Configuration Management is used, it will expose its functionality via ara::com service interfaces, not direct APIs. This ensures that the user of the functional cluster Update and Configuration Management does not

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

AUTOSAR AP Release 18-10

<span id="page-6-0"></span>**2 Acronyms and abbreviations**

that are not included in the [\[1,](#page-7-4) AUTOSAR glossary].

**Abbreviation / Acronym: Description:**

**Term Description**

**Term Description**

7 of 67

<span id="page-6-5"></span><span id="page-6-3"></span>Application Error Errors returned by UCM Boot options Boot Manager Configuration

technical term. And to refer to the correct document.

<span id="page-6-1"></span>Adaptive Application see [\[1\]](#page-7-4) AUTOSAR Glossary Application see [\[1\]](#page-7-4) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[1\]](#page-7-4) AUTOSAR Glossary Adaptive Platform Foundation see [\[1\]](#page-7-4) AUTOSAR Glossary Adaptive Platform Services see [\[1\]](#page-7-4) AUTOSAR Glossary Manifest see [\[1\]](#page-7-4) AUTOSAR Glossary Executable see [\[1\]](#page-7-4) AUTOSAR Glossary Functional Cluster see [\[1\]](#page-7-4) AUTOSAR Glossary Machine see [\[1\]](#page-7-4) AUTOSAR Glossary Service see [\[1\]](#page-7-4) AUTOSAR Glossary Service Interface see [\[1\]](#page-7-4) AUTOSAR Glossary Service Discovery see [\[1\]](#page-7-4) AUTOSAR Glossary

<span id="page-6-4"></span>Execution Management see [\[3\]](#page-7-6) AUTOSAR Execution Management kRunning see [\[3\]](#page-7-6) AUTOSAR Execution Management

The glossary below includes acronyms and abbreviations relevant to the [UCM](#page-6-2) module

The definition of all technical terms used throughout this document, that are not in-

**Table 2.1: Technical Terms**

Some technical terms used in this document are already defined in the corresponding document mentioned in the table below. This is to avoid duplicate definition of the

**Table 2.2: Reference to Technical Terms**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

cluded in the official [\[1\]](#page-7-4) AUTOSAR Glossary or [\[2\]](#page-7-5) TPS Manifest Specification.

<span id="page-6-2"></span>DM AUTOSAR Adaptive Diagnostic Management UCM Update and Configuration Management

AUTOSAR AP Release 18-10

<span id="page-7-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_General

<span id="page-7-8"></span>[5] Specification of State Management

AUTOSAR\_TPS\_ManifestSpecification

AUTOSAR\_SWS\_ExecutionManagement

<span id="page-7-7"></span>[4] General Specification of Adaptive Platform

AUTOSAR\_SWS\_StateManagement

<span id="page-7-12"></span>[9] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

AUTOSAR\_RS\_SecurityManagement

<span id="page-7-3"></span>**3.3 Further applicable specification**

<span id="page-7-13"></span>[10] Specification of Persistency

<span id="page-7-2"></span>**3.2 Related specification**

for implementation of [UCM](#page-6-2).

See chapter [3.1.](#page-7-1)

8 of 67

AUTOSAR\_SWS\_Persistency

<span id="page-7-9"></span>[6] Specification of Communication Management

AUTOSAR\_SWS\_CommunicationManagement

<span id="page-7-10"></span>[7] Specification of Identity and Access Management AUTOSAR\_SWS\_IdentityAndAccessManagement

AUTOSAR\_RS\_UpdateAndConfigManagement

<span id="page-7-11"></span>[8] Requirements on Update and Configuration Management

<span id="page-7-14"></span>[11] Requirements on Security Management for Adaptive Platform

AUTOSAR provides a general specification [\[4\]](#page-7-7) which is also applicable for [UCM](#page-6-2). The specification SWS General shall be considered as additional and required specification

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-7-6"></span>[3] Specification of Execution Management

<span id="page-7-5"></span>[2] Specification of Manifest

<span id="page-7-4"></span>[1] Glossary

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR AP Release 18-10

<span id="page-8-0"></span>**4 Constraints and assumptions**

[UCM](#page-6-2) is not responsible to initiate the update process. [UCM](#page-6-2) realizes a service interface to achieve this operation. The user of this service interface is responsible to verify that the vehicle is in a safe state before executing a software update procedure on demand. It is also in the responsibility of the user to communicate with other [AUTOSAR Adap](#page-6-1)[tive Platform](#page-6-1)s or Classic Platforms within the vehicle. Therefore management of software dependencies between different physical or virtual ECU software platforms is currently out of [UCM](#page-6-2)'s scope but will be managed by the [UCM](#page-6-2) Master which will be

The [UCM](#page-6-2) receives a locally available software package for processing. The software package is usually downloaded from the OEM backend. The download of the software packages has to be done by another application, i.e. [UCM](#page-6-2) does not manage the connection to the OEM backend. Prior to triggering their processing, the software packages

The [UCM](#page-6-2) update process is designed to cover updates on use case with single [AUTOSAR Adaptive Platform](#page-6-1). [UCM](#page-6-2) can update Adaptive Applications, the [AUTOSAR Adaptive Platform](#page-6-1) itself, including all functional clusters and the underlying OS. Distinction between different types of updates, such as safety critical updates vs infotainment updates, isn't addressed in this release. Currently such distinction shall

The [UCM](#page-6-2) is not responsible for enforcing authentication and access control to the provided interfaces. The document currently does not provide any mechanism for the confidentiality protection as well as measures against denial of service attacks. The assumption is that the platform preserves the integrity of parameters exchanged be-

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

have to be transferred to [UCM](#page-6-2) by using the provided ara::com interface.

<span id="page-8-1"></span>**4.1 Limitations**

introduced in the next release.

be included into vendor specific meta-data.

<span id="page-8-2"></span>**4.2 Applicability to car domains**

tween UCM and its user.

No restrictions to applicability.

9 of 67

AUTOSAR AP Release 18-10

<span id="page-9-0"></span>**5 Dependencies to other functional clusters**

<span id="page-9-1"></span>**5.1 Interfaces to Adaptive State Management**

the restart of the updated software.

<span id="page-9-2"></span>**5.2 UCM service over ara::com**

<span id="page-9-3"></span>**5.3 Interfaces to Adaptive Crypto Interface**

<span id="page-9-4"></span>**5.4 Interfaces to Identity and Access Management**

authenticity and to decrypt confidential update data.

middleware.

10 of 67

The [UCM](#page-6-2) functional cluster exposes services to client applications via the ara::com

Certain applications can conflict with the update process or the newly updated package, and they need to be stopped during the update process. This could be achieved by putting the machine to a safe Machine State, for example Update State, or by activating a combination of suitable Function Groups and its states. It is the responsibility of the platform integrator to define this state or Function Groups. The application accessing the [UCM](#page-6-2), should make sure that the platform is switched to this

[UCM](#page-6-2) uses State Management interface field parameter FunctionGroupState to monitor

The [UCM](#page-6-2) shall provide a service interface over ara::com using methods and fields.

[UCM](#page-6-2) uses Crypto Interface for Adaptive Platform [**?**, ] to verify package integrity and

Communication Management,[\[6\]](#page-7-9) uses Identity and Access Management [\[7\]](#page-7-10) to validate the authorization of requests made to [UCM](#page-6-2)'s service interface [PackageManagement](#page-38-3).

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

state (using interfaces from State Management [\[5\]](#page-7-8)), before starting the update.

AUTOSAR AP Release 18-10

[\[SWS\\_UCM\\_00102\]](#page-17-2) [\[SWS\\_UCM\\_00124\]](#page-17-3)

[\[SWS\\_UCM\\_00001\]](#page-21-0) [\[SWS\\_UCM\\_00017\]](#page-23-0) [\[SWS\\_UCM\\_00073\]](#page-38-4) [\[SWS\\_UCM\\_00099\]](#page-17-4) [\[SWS\\_UCM\\_00131\]](#page-38-5) [\[SWS\\_UCM\\_00137\]](#page-21-1)

[\[SWS\\_UCM\\_00004\]](#page-28-3) [\[SWS\\_UCM\\_00038\]](#page-32-3) [\[SWS\\_UCM\\_00039\]](#page-32-4) [\[SWS\\_UCM\\_00040\]](#page-32-5) [\[SWS\\_UCM\\_00071\]](#page-31-5) [\[SWS\\_UCM\\_00077\]](#page-33-2) [\[SWS\\_UCM\\_00078\]](#page-33-3) [\[SWS\\_UCM\\_00079\]](#page-34-3) [\[SWS\\_UCM\\_00112\]](#page-16-2) [\[SWS\\_UCM\\_00130\]](#page-16-3) [\[SWS\\_UCM\\_00131\]](#page-38-5)

[\[SWS\\_UCM\\_00017\]](#page-23-0)

[\[SWS\\_UCM\\_00001\]](#page-21-0) [\[SWS\\_UCM\\_00137\]](#page-21-1)

[\[SWS\\_UCM\\_00001\]](#page-21-0) [\[SWS\\_UCM\\_00137\]](#page-21-1)

[\[SWS\\_UCM\\_00028\]](#page-19-0) [\[SWS\\_UCM\\_00038\]](#page-32-3) [\[SWS\\_UCM\\_00039\]](#page-32-4) [\[SWS\\_UCM\\_00040\]](#page-32-5) [\[SWS\\_UCM\\_00077\]](#page-33-2) [\[SWS\\_UCM\\_00078\]](#page-33-3) [\[SWS\\_UCM\\_00079\]](#page-34-3) [\[SWS\\_UCM\\_00136\]](#page-45-3)

[\[SWS\\_UCM\\_00026\]](#page-25-1) [\[SWS\\_UCM\\_00120\]](#page-17-5) [\[SWS\\_UCM\\_00128\]](#page-17-6) [\[SWS\\_UCM\\_00136\]](#page-45-3)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-10-0"></span>**6 Requirements Tracing**

<span id="page-10-4"></span>**[RS\_SM\_00001]** State Management shall

<span id="page-10-3"></span>**[RS\_UCM\_00001]** UCM shall support installing new

Platform

<span id="page-10-1"></span>**[RS\_UCM\_00002]** UCM shall support reporting

<span id="page-10-8"></span>**[RS\_UCM\_00003]** UCM shall support updating

Platform

Platform

<span id="page-10-7"></span>**[RS\_UCM\_00005]** UCM shall make sure that

<span id="page-10-5"></span>**[RS\_UCM\_00006]** UCM shall verify Software

<span id="page-10-2"></span>**[RS\_UCM\_00007]** UCM shall check that software

11 of 67

<span id="page-10-6"></span>**[RS\_UCM\_00004]** UCM shall support uninstalling

The following tables reference the requirements specified in [\[8\]](#page-7-11) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

support Function Group state change requests.

version information for an AUTOSAR Adaptive Platform

installed software on Adaptive

software on AUTOSAR Adaptive

persistent data owned by uninstalled software is deleted

Package authenticity and integrity using strong cryptographic techniques

dependencies are fulfilled

— AUTOSAR CONFIDENTIAL —

software on AUTOSAR Adaptive

AUTOSAR AP Release 18-10

[\[SWS\\_UCM\\_00005\]](#page-26-2) [\[SWS\\_UCM\\_00024\]](#page-21-2) [\[SWS\\_UCM\\_00095\]](#page-26-3) [\[SWS\\_UCM\\_00096\]](#page-27-3) [\[SWS\\_UCM\\_00097\]](#page-27-4) [\[SWS\\_UCM\\_00107\]](#page-25-2) [\[SWS\\_UCM\\_00109\]](#page-25-3) [\[SWS\\_UCM\\_00110\]](#page-26-4) [\[SWS\\_UCM\\_00111\]](#page-24-1) [\[SWS\\_UCM\\_00113\]](#page-16-4) [\[SWS\\_UCM\\_00126\]](#page-24-2) [\[SWS\\_UCM\\_00127\]](#page-24-3) [\[SWS\\_UCM\\_00131\]](#page-38-5) [\[SWS\\_UCM\\_00142\]](#page-26-5) [\[SWS\\_UCM\\_00146\]](#page-24-4)

[\[SWS\\_UCM\\_00038\]](#page-32-3) [\[SWS\\_UCM\\_00039\]](#page-32-4) [\[SWS\\_UCM\\_00040\]](#page-32-5) [\[SWS\\_UCM\\_00069\]](#page-20-1) [\[SWS\\_UCM\\_00077\]](#page-33-2) [\[SWS\\_UCM\\_00078\]](#page-33-3) [\[SWS\\_UCM\\_00079\]](#page-34-3) [\[SWS\\_UCM\\_00131\]](#page-38-5)

[\[SWS\\_UCM\\_00027\]](#page-24-5) [\[SWS\\_UCM\\_00030\]](#page-28-4) [\[SWS\\_UCM\\_00038\]](#page-32-3) [\[SWS\\_UCM\\_00039\]](#page-32-4) [\[SWS\\_UCM\\_00040\]](#page-32-5) [\[SWS\\_UCM\\_00077\]](#page-33-2) [\[SWS\\_UCM\\_00078\]](#page-33-3) [\[SWS\\_UCM\\_00079\]](#page-34-3) [\[SWS\\_UCM\\_00131\]](#page-38-5)

[\[SWS\\_UCM\\_00029\]](#page-21-3) [\[SWS\\_UCM\\_00038\]](#page-32-3) [\[SWS\\_UCM\\_00039\]](#page-32-4) [\[SWS\\_UCM\\_00040\]](#page-32-5) [\[SWS\\_UCM\\_00077\]](#page-33-2) [\[SWS\\_UCM\\_00078\]](#page-33-3) [\[SWS\\_UCM\\_00079\]](#page-34-3) [\[SWS\\_UCM\\_00104\]](#page-21-4) [\[SWS\\_UCM\\_00136\]](#page-45-3)

[\[SWS\\_UCM\\_00007\]](#page-19-1) [\[SWS\\_UCM\\_00008\]](#page-19-2) [\[SWS\\_UCM\\_00010\]](#page-19-3) [\[SWS\\_UCM\\_00087\]](#page-19-4) [\[SWS\\_UCM\\_00088\]](#page-19-5) [\[SWS\\_UCM\\_00091\]](#page-19-6) [\[SWS\\_UCM\\_00092\]](#page-19-7) [\[SWS\\_UCM\\_00098\]](#page-19-8) [\[SWS\\_UCM\\_00136\]](#page-45-3) [\[SWS\\_UCM\\_00140\]](#page-19-9) [\[SWS\\_UCM\\_00145\]](#page-19-10)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Requirement Description Satisfied by**

mechanism in case of failed

Software Packages downloaded for AUTOSAR Adaptive Platform

software versions which have been installed and will be

consistency of transferred

enough resources to receive, process and store the Software Package and associated data

— AUTOSAR CONFIDENTIAL —

Software Package

activated when new versions are

<span id="page-11-0"></span>**[RS\_UCM\_00008]** UCM shall support a recovery

<span id="page-11-2"></span>**[RS\_UCM\_00010]** UCM shall support reporting of

<span id="page-11-4"></span>**[RS\_UCM\_00011]** UCM shall support reporting

activated

<span id="page-11-3"></span>**[RS\_UCM\_00012]** UCM shall check the

<span id="page-11-1"></span>**[RS\_UCM\_00013]** UCM shall check that it has

12 of 67

update process

AUTOSAR AP Release 18-10

[\[SWS\\_UCM\\_00136\]](#page-45-3)

[\[SWS\\_UCM\\_00020\]](#page-27-5) [\[SWS\\_UCM\\_00131\]](#page-38-5)

[\[SWS\\_UCM\\_00011\]](#page-16-5) [\[SWS\\_UCM\\_00113\]](#page-16-4)

[\[SWS\\_UCM\\_00021\]](#page-20-2) [\[SWS\\_UCM\\_00131\]](#page-38-5)

[\[SWS\\_UCM\\_00007\]](#page-19-1) [\[SWS\\_UCM\\_00008\]](#page-19-2) [\[SWS\\_UCM\\_00010\]](#page-19-3) [\[SWS\\_UCM\\_00031\]](#page-31-6) [\[SWS\\_UCM\\_00075\]](#page-20-3) [\[SWS\\_UCM\\_00087\]](#page-19-4) [\[SWS\\_UCM\\_00088\]](#page-19-5) [\[SWS\\_UCM\\_00091\]](#page-19-6) [\[SWS\\_UCM\\_00092\]](#page-19-7) [\[SWS\\_UCM\\_00093\]](#page-20-4) [\[SWS\\_UCM\\_00098\]](#page-19-8) [\[SWS\\_UCM\\_00140\]](#page-19-9) [\[SWS\\_UCM\\_00141\]](#page-20-5) [\[SWS\\_UCM\\_00145\]](#page-19-10)

[\[SWS\\_UCM\\_00003\]](#page-21-5)

[\[SWS\\_UCM\\_00022\]](#page-25-4) [\[SWS\\_UCM\\_00025\]](#page-25-5) [\[SWS\\_UCM\\_00094\]](#page-26-6) [\[SWS\\_UCM\\_00114\]](#page-36-3) [\[SWS\\_UCM\\_00131\]](#page-38-5)

[\[SWS\\_UCM\\_00012\]](#page-28-5) [\[SWS\\_UCM\\_00041\]](#page-34-4) [\[SWS\\_UCM\\_00042\]](#page-34-5) [\[SWS\\_UCM\\_00043\]](#page-35-2) [\[SWS\\_UCM\\_00131\]](#page-38-5) [\[SWS\\_UCM\\_00143\]](#page-28-6) [\[SWS\\_UCM\\_00144\]](#page-28-7)

[\[SWS\\_UCM\\_00018\]](#page-21-6) [\[SWS\\_UCM\\_00131\]](#page-38-5)

[\[SWS\\_UCM\\_00019\]](#page-22-1) [\[SWS\\_UCM\\_00044\]](#page-35-3) [\[SWS\\_UCM\\_00080\]](#page-22-2) [\[SWS\\_UCM\\_00081\]](#page-23-1) [\[SWS\\_UCM\\_00082\]](#page-23-2) [\[SWS\\_UCM\\_00083\]](#page-23-3) [\[SWS\\_UCM\\_00084\]](#page-23-4) [\[SWS\\_UCM\\_00085\]](#page-23-5) [\[SWS\\_UCM\\_00086\]](#page-22-3) [\[SWS\\_UCM\\_00131\]](#page-38-5)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Requirement Description Satisfied by**

amount of data has been transferred for the Software

data after Software Package processing has finished

updating the persistent data storage for an Adaptive

application has been installed,

updated or uninstalled

transfers multiple update

update or install operation

activation of installed or updated

update or installation process

to read progress of the update

— AUTOSAR CONFIDENTIAL —

to read the state of UCM

<span id="page-12-9"></span>**[RS\_UCM\_00014]** UCM shall check that correct

Package

<span id="page-12-7"></span>**[RS\_UCM\_00015]** UCM shall remove all unneeded

<span id="page-12-0"></span>**[RS\_UCM\_00017]** UCM shall support installing and

Application

<span id="page-12-2"></span>**[RS\_UCM\_00018]** UCM shall announce when an

<span id="page-12-1"></span>**[RS\_UCM\_00019]** UCM shall support simultaneous

packages

<span id="page-12-4"></span>**[RS\_UCM\_00020]** UCM shall support cancel of an

packages

<span id="page-12-8"></span>**[RS\_UCM\_00022]** UCM shall support logging of the

<span id="page-12-3"></span>**[RS\_UCM\_00023]** UCM shall provide an interface

<span id="page-12-5"></span>**[RS\_UCM\_00024]** UCM shall provide an interface

13 of 67

<span id="page-12-6"></span>**[RS\_UCM\_00021]** UCM shall support atomic

AUTOSAR AP Release 18-10

[\[SWS\\_UCM\\_00007\]](#page-19-1) [\[SWS\\_UCM\\_00008\]](#page-19-2) [\[SWS\\_UCM\\_00010\]](#page-19-3) [\[SWS\\_UCM\\_00031\]](#page-31-6) [\[SWS\\_UCM\\_00032\]](#page-31-7) [\[SWS\\_UCM\\_00087\]](#page-19-4) [\[SWS\\_UCM\\_00088\]](#page-19-5) [\[SWS\\_UCM\\_00091\]](#page-19-6) [\[SWS\\_UCM\\_00092\]](#page-19-7) [\[SWS\\_UCM\\_00098\]](#page-19-8) [\[SWS\\_UCM\\_00131\]](#page-38-5) [\[SWS\\_UCM\\_00140\]](#page-19-9) [\[SWS\\_UCM\\_00145\]](#page-19-10)

[\[SWS\\_UCM\\_00017\]](#page-23-0) [\[SWS\\_UCM\\_00044\]](#page-35-3) [\[SWS\\_UCM\\_00122\]](#page-15-2)

[\[SWS\\_UCM\\_00100\]](#page-17-7)

[\[SWS\\_UCM\\_00101\]](#page-17-8)

[\[SWS\\_UCM\\_00095\]](#page-26-3) [\[SWS\\_UCM\\_00096\]](#page-27-3) [\[SWS\\_UCM\\_00097\]](#page-27-4) [\[SWS\\_UCM\\_00107\]](#page-25-2) [\[SWS\\_UCM\\_00108\]](#page-24-6) [\[SWS\\_UCM\\_00109\]](#page-25-3) [\[SWS\\_UCM\\_00111\]](#page-24-1) [\[SWS\\_UCM\\_00126\]](#page-24-2) [\[SWS\\_UCM\\_00127\]](#page-24-3) [\[SWS\\_UCM\\_00146\]](#page-24-4)

[\[SWS\\_UCM\\_00103\]](#page-29-1)

[\[SWS\\_UCM\\_00115\]](#page-28-8) [\[SWS\\_UCM\\_00131\]](#page-38-5) [\[SWS\\_UCM\\_00132\]](#page-36-4) [\[SWS\\_UCM\\_00133\]](#page-36-5) [\[SWS\\_UCM\\_00134\]](#page-37-2) [\[SWS\\_UCM\\_00135\]](#page-37-3)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Requirement Description Satisfied by**

streaming of Software Package

<span id="page-13-3"></span>**[RS\_UCM\_00025]** UCM shall support efficient

data

<span id="page-13-0"></span>**[RS\_UCM\_00026]** UCM shall process installation of

<span id="page-13-1"></span>**[RS\_UCM\_00028]** UCM shall support updating

<span id="page-13-2"></span>**[RS\_UCM\_00029]** UCM shall support updating the

<span id="page-13-4"></span>**[RS\_UCM\_00030]** UCM shall be able to verify the

activation

<span id="page-13-6"></span>**[RS\_UCM\_00031]** UCM shall prevent installation of

<span id="page-13-5"></span>**[RS\_UCM\_00032]** UCM shall provide an interface

14 of 67

adaptive platform

new Software Packages, updates and removal of existing Software Packages sequentially

underlying Operating System

arbitrary previous version of an adaptive application or the

to return UCM actions history

— AUTOSAR CONFIDENTIAL —

updated software before

Functional Clusters

AUTOSAR AP Release 18-10

<span id="page-14-0"></span>**7 Functional specification**

particular [UCM](#page-6-2) does not expose diagnostic services.

be made available/readable for diagnostics.

One of the declared goals of [AUTOSAR Adaptive Platform](#page-6-1) is the ability to flexibly update the software and its configuration through over-the-air updates. During the lifecycle of an [AUTOSAR Adaptive Platform](#page-6-1), [UCM](#page-6-2) is responsible to perform software

The [UCM](#page-6-2) functional cluster provides a service interface that exposes its functionality to retrieve [AUTOSAR Adaptive Platform](#page-6-1) software information and consistently execute software updates. Since ara::com is used, the client using the [UCM](#page-6-2) service interface can be located on the same [AUTOSAR Adaptive Platform](#page-6-1), but also remote

The service interface has been primarily designed with the goal to make it possible to use standard diagnostic services for downloading and installing software updates for the [AUTOSAR Adaptive Platform](#page-6-1). However, the methods and fields in the service interface are designed in such a way that they can be used in principle by any Adaptive Application. [UCM](#page-6-2) does not impose any specific protocol on how data is transferred to the [AUTOSAR Adaptive Platform](#page-6-1) and how package processing is controlled. In

To illustrate the diagnostic use-case, Figure [7.1](#page-14-2) shows a typical architecture with a Diagnostic Application establishing the link between [UCM](#page-6-2) DM [**?**, ]. The Diagnostic Client downloads a Software Package by standard UDS services. After decompression and verification steps inside the OEM-specific Diagnostic Application, the Software Package is passed to [UCM](#page-6-2) and processed. The result of this package processing can

**Diagnostic** DoIP socket

«optional»

«optional»

<span id="page-14-2"></span>Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Manager (DM)**

**Figure 7.1: Architecture overview for diagnostic use case**

— AUTOSAR CONFIDENTIAL —

**Vehicle**

«device» **Adaptive ECU**

**AUTOSAR Adaptive Application Layer App A App B App ...**

**AUTOSAR Adaptive Platform Services + Foundation**

**Diagnostic Application / OTA Client**

«ServiceProvider» **UCM**

15 of 67

modifications on the machine and to retain consistency of the whole system.

<span id="page-14-1"></span>**7.1 Technical Overview**

clients are possible.

AUTOSAR AP Release 18-10

**Server**

Cloud

**Diagnostic Client**

<span id="page-15-0"></span>**7.1.1 Software Package Management**

see chapter [7.3.](#page-20-0)

chapter [7.5](#page-24-0)

<span id="page-15-1"></span>**7.1.1.1 Software Package**

form a logical group.

[Adaptive Platform](#page-6-1), see [\[2\]](#page-7-5).

Software Package" as well as in [\[9\]](#page-7-12).

[ter](#page-54-0).[category](#page-53-0).

16 of 67

A [SoftwareCluster](#page-54-0) can act in two roles:

The [UCM](#page-6-2) update sequence consists three different phases:

[UCM](#page-6-2). For further information see chapter [7.2.](#page-18-0)

• Software Package transfer: A phase in which, one or several Software Packages are transferred from the Diagnostic Application Client to the internal buffer of the

• Software Package processing: A phase in which the [UCM](#page-6-2) performs the operation (kInstall, kUpdate, kRemove) on the relevant [SoftwareCluster](#page-54-0) (which shall be inactivated [not executed] during the operation). For further information

• Activation: A phase in which the [UCM](#page-6-2) checks the dependencies of the [Soft](#page-54-0)[wareCluster](#page-54-0)s that have been involved in the operation, then activates them and finally check that all the [SoftwareCluster](#page-54-0)s can be executed properly (via State Management [\[5\]](#page-7-8)) prior to finishing the update. For further information see

<span id="page-15-2"></span>**[SWS\_UCM\_00122] Software Package utilization** d The unit for deployment that the [UCM](#page-6-2) shall take as input is called Software Package, see [\[1\]](#page-7-4). Each Software Package

• 'Sub'-[SoftwareCluster](#page-54-0) : It is a [SoftwareCluster](#page-54-0) without diagnostic target

• 'Root'-[SoftwareCluster](#page-54-0) : It is a [SoftwareCluster](#page-54-0) with a diagnostic target address that may reference several other 'Sub'-[SoftwareCluster](#page-54-0)s, which thus

The two roles are expressed by reserved values of the attribute [SoftwareClus-](#page-54-0)

A software package has to be modelled as a so-called [SoftwareCluster](#page-54-0) which describes the content of a software package that has to be uploaded to the [AUTOSAR](#page-6-1)

The term Software Package is used for the "physical", uploadable software package that is processed by [UCM](#page-6-2) whereas the term [SoftwareCluster](#page-54-0) is used for the modeling element. In the model, the content of a [SoftwareCluster](#page-54-0) shall be determined by references to all required model elements. The [SoftwareCluster](#page-54-0) and the related model elements shall be put into a manifest that is part of the Software Package. The software package format and the update scope are described in chapter "Content of a

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

address, containing processes, executables and further elements

shall address a single [SoftwareCluster](#page-54-0). c*[\(RS\\_UCM\\_00026\)](#page-13-0)*

AUTOSAR AP Release 18-10

<span id="page-16-0"></span>**7.1.1.2 Content of a Software Package**

<span id="page-16-2"></span>seen in chapter Methodology and Manifest in [\[9\]](#page-7-12).

<span id="page-16-1"></span>**7.1.1.3 Applications Persisted Data**

<span id="page-16-3"></span>*[\(RS\\_UCM\\_00002\)](#page-10-1)*

*[\(RS\\_UCM\\_00017\)](#page-12-0)*

*[RS\\_UCM\\_00008\)](#page-11-0)*

17 of 67

as example sketched in Figure [7.2.](#page-16-6)

Each Software Package addresses a single [SoftwareCluster](#page-54-0) and contains manifests, executables and further data (depending on the role of the [SoftwareCluster](#page-54-0))

<span id="page-16-6"></span>**Figure 7.2: Software package content description**

A single SoftwarePackage is designed in a way that it could contain one or several executables of (Adaptive) Applications, kernel or firmware updates, or updated configuration and calibration data to be deployed on the [AUTOSAR Adaptive Platform](#page-6-1). An exemplary implementation of the adaptive workflow with Software Packages can be

**[SWS\_UCM\_00112] Software Cluster and version** d [SoftwareCluster](#page-54-0)'s manifest shall include a name and a version following semantic versioning 2.0.0 (https://semver.org/). A time stamp shall be trailing the Major.Minor.Patch version. c

**[SWS\_UCM\_00130] Software Cluster and version error** d If [SoftwareCluster](#page-54-0)'s manifest does not contain any version as specified in [\[SWS\\_UCM\\_00112\]](#page-16-2), [UCM](#page-6-2) shall

<span id="page-16-5"></span>**[SWS\_UCM\_00011] Updating persisted data** d The [UCM](#page-6-2) shall be able to create, update or remove any persistency data that is contained in the [SoftwareCluster](#page-54-0). c

<span id="page-16-4"></span>Further details on the persistent data can be found in Persistency Specification [\[10\]](#page-7-13).

**[SWS\_UCM\_00113] Rollback of persisted data** d The [UCM](#page-6-2) shall be able to rollback changes done to persistent data during update process. c*[\(RS\\_UCM\\_00017,](#page-12-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

raise the [ApplicationError](#page-6-3) [InvalidManifest](#page-46-0). c*[\(RS\\_UCM\\_00002\)](#page-10-1)*

AUTOSAR AP Release 18-10

Both 'Sub' and 'Root' [SoftwareCluster](#page-54-0) can have execution dependencies toward

<span id="page-17-5"></span>**[SWS\_UCM\_00120] Execution dependencies check** d [UCM](#page-6-2) shall check execution dependencies in the end of the update process before activating/switching to the new

The rationale is, if [UCM](#page-6-2) has to process several Software Packages, then execution dependencies may not be fulfilled at all times during the Software Packages process

**[SWS\_UCM\_00128]** d If dependency check fails, UCM shall raise the [Application-](#page-6-3)[Error](#page-6-3) [MissingDependencies](#page-46-1) and change its state from kActivating to kReady.

Software package processed by [UCM](#page-6-2) can contain Adaptive Applications, updates to [AUTOSAR Adaptive Platform](#page-6-1) itself or to the underlying OS. Update type depends

**[SWS\_UCM\_00099] Update of Adaptive Application** d [UCM](#page-6-2) shall be able to update

**[SWS\_UCM\_00100] Update of Functional Clusters** d [UCM](#page-6-2) shall be able to update all

<span id="page-17-8"></span>**[SWS\_UCM\_00101] Update of Host** d [UCM](#page-6-2) shall be able to update the underlying Operating System hosting the [AUTOSAR Adaptive Platform](#page-6-1). c*[\(RS\\_UCM\\_00029\)](#page-13-2)*

Definition of a safe state with respect to the system setup is the OEM responsibility. Based on the system setup and the application, the system might need to be switched into an **update** state, to free resource to speed up the update, to block normal usage of software which might cause interruptions to update process and to block using

**[SWS\_UCM\_00102] Update state** d For the updates of software components included into Machine State Function Group, [UCM](#page-6-2) shall check that system is set to **update** state.

In **update** state only the applications required for the Update process are executed. This way system is more robust, more resources are free and user is blocked from

It is the responsibility of the OEM Diagnostic Application to request the transition to

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Dependencies are described in the [SoftwareCluster](#page-54-0) metamodel, see [\[2\]](#page-7-5).

<span id="page-17-0"></span>**7.1.2 Runtime dependencies**

software version. c*[\(RS\\_UCM\\_00007\)](#page-10-2)*

<span id="page-17-6"></span>but must be fulfilled before changes can be activated.

<span id="page-17-1"></span>**7.1.3 Update scope and state management**

<span id="page-17-4"></span>on the content of the Software Package.

<span id="page-17-7"></span>Adaptive Applications c*[\(RS\\_UCM\\_00001\)](#page-10-3)*

Functional Clusters, including [UCM](#page-6-2) itself. c*[\(RS\\_UCM\\_00028\)](#page-13-1)*

<span id="page-17-2"></span>functionality which might be interrupted by the update sequence.

using applications, of which failure could cause safety risk to the user.

<span id="page-17-3"></span>**update** state, using suitable interfaces of Adaptive State Management [\[5\]](#page-7-8).

other [SoftwareCluster](#page-54-0)s.

c*[\(RS\\_UCM\\_00007\)](#page-10-2)*

c*[\(RS\\_SM\\_00001\)](#page-10-4)*

18 of 67

AUTOSAR AP Release 18-10

**[SWS\_UCM\_00124] Verify State** d As minimal check [UCM](#page-6-2) shall check that updated software is able to reach [kRunning](#page-6-4) state. For checking if the updated system can reach the [kRunning](#page-6-4) state, the system shall be set into **verify** state. c*[\(RS\\_SM\\_00001\)](#page-10-4)*

It is the responsibility of the OEM Diagnostic Application to request the transition to **verify** state, using suitable interfaces of Adaptive State Management [\[5\]](#page-7-8). Then, State Management [\[5\]](#page-7-8) will return a successful state change only if all the relevant processes have reached the [kRunning](#page-6-4) state. This gives a chance to perform a Rollback if some

Update of some components require a Machine reset to be performed. These components should be configured to be part of Machine State function group, as the update sequence of Machine State function group includes a Machine reset. Execution Manager, State Manager, Communication Manager and [UCM](#page-6-2) itself are good examples which probably require a Machine reset to activate the update. Other such components could be applications involved in the update sequence or applications involved in safety monitoring. Further details on Machine State function group can be found in

To speed up the overall data transmission time, the package transfer is decoupled from the processing and activation process. This section describes requirements for initiation of a data transfer, the data transmission and ending of the data transmission.

Each Software Package gets its own state as soon as it is being transferred to [UCM](#page-6-2). The state machine in Fig. [7.3](#page-18-1) specifies the lifecycle of a Software Package that is transferred to and processed by [UCM](#page-6-2). During this lifecycle, a Software Package is uniquely

**PackagesToProcess**

TransferData GetProcessProgress

Cancel

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

DeleteTransfer

ProcessSwPackage /CurrentStatus == BUSY

**TRANSFERRING TRANSFERRED PROCESSING**

Final

DeleteTransfer

TransferExit

Initial **PROCESSED**

<span id="page-18-1"></span>**Figure 7.3: State Machine for transferring packages using service interface [PackageM-](#page-38-3)**

— AUTOSAR CONFIDENTIAL —

DeleteTransfer

processes fails to reach the [kRunning](#page-6-4) state.

<span id="page-18-0"></span>**7.2 Transferring Software Packages**

identified with a [id](#page-42-0) that [UCM](#page-6-2) provides to the client.

TransferStart

**[anagement](#page-38-3)**

19 of 67

State Management [\[5\]](#page-7-8).

AUTOSAR AP Release 18-10

ProcessingFinished /CurrentStatus == READY

<span id="page-19-1"></span>**[SWS\_UCM\_00007] Data transfer at any time** d [UCM](#page-6-2) shall provide support to transfer Software Packages at any time when UCM is running. Transferring is decoupled from the [UCM](#page-6-2) Package Management states. c*[\(RS\\_UCM\\_00013,](#page-11-1) [RS\\_UCM\\_00019,](#page-12-1)*

<span id="page-19-5"></span>**[SWS\_UCM\_00088] Preparation of data transfer** d Data transfer shall be prepared with the method [TransferStart](#page-39-0). In the preparation step the number of bytes to be transferred is provided by the client and [UCM](#page-6-2) assigns a [id](#page-42-0) for the Software Package to

<span id="page-19-9"></span>**[SWS\_UCM\_00140] UCM insufficient memory** d [TransferStart](#page-39-0) method shall raise the [ApplicationError](#page-6-3) [InsufficientMemory](#page-45-4) if the UCM buffer has not enough resources to store the corresponding [ProcessSwPackage](#page-41-0). c

**[SWS\_UCM\_00008] Executing the data transfer** d After preparing of the data transfer, the transmission of the Software Package block-wise shall be supported by the method [TransferData](#page-40-0).c*[\(RS\\_UCM\\_00013,](#page-11-1) [RS\\_UCM\\_00019,](#page-12-1) [RS\\_UCM\\_00025\)](#page-13-3)*

<span id="page-19-10"></span>**[SWS\_UCM\_00145] Sequential order of data transfer** d The method [Transfer-](#page-40-0)[Data](#page-40-0) shall support the parameter [blockCounter](#page-40-1) that shall start with 0x01 and incremented by one for each subsequent block. c*[\(RS\\_UCM\\_00013,](#page-11-1) [RS\\_UCM\\_00019,](#page-12-1)*

**[SWS\_UCM\_00010] End of data transfer** d After transmission of a Software Package is completed, the transmission can be finished with method [TransferExit](#page-40-2). c

<span id="page-19-4"></span>**[SWS\_UCM\_00087] Insufficient amount of data transferred** d During [Transfer-](#page-40-2)[Exit](#page-40-2) [UCM](#page-6-2) shall check if all blocks of the software package have been transferred according to the [size](#page-39-1) parameter of [TransferStart](#page-39-0). If not [UCM](#page-6-2) shall return [ApplicationError](#page-6-3) [InsufficientData](#page-45-5). c*[\(RS\\_UCM\\_00013,](#page-11-1) [RS\\_UCM\\_00019,](#page-12-1)*

<span id="page-19-7"></span>**[SWS\_UCM\_00092] Package manifest consistency** d During [TransferExit](#page-40-2) [UCM](#page-6-2) shall raise the [ApplicationError](#page-6-3) [InvalidManifest](#page-46-0) if the manifest integrity check

**[SWS\_UCM\_00028] Package Authentication** d [UCM](#page-6-2) shall authenticate the Software

Content of the manifest shall contain signatures of the Software Package and [Trans](#page-40-2)[ferExit](#page-40-2) shall use hash algorithms and cryptographic signatures to validate the pack-

**[SWS\_UCM\_00098] Package Authentication failure** d During [TransferExit](#page-40-2) [UCM](#page-6-2) shall raise the [ApplicationError](#page-6-3) [AuthenticationFailed](#page-45-6), if the data authenti-

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-19-6"></span>cation check fails. c*[\(RS\\_UCM\\_00013,](#page-11-1) [RS\\_UCM\\_00019,](#page-12-1) [RS\\_UCM\\_00025\)](#page-13-3)*

be transferred. c*[\(RS\\_UCM\\_00013,](#page-11-1) [RS\\_UCM\\_00019,](#page-12-1) [RS\\_UCM\\_00025\)](#page-13-3)*

<span id="page-19-2"></span>*[\(RS\\_UCM\\_00013,](#page-11-1) [RS\\_UCM\\_00019,](#page-12-1) [RS\\_UCM\\_00025\)](#page-13-3)*

*[\(RS\\_UCM\\_00013,](#page-11-1) [RS\\_UCM\\_00019,](#page-12-1) [RS\\_UCM\\_00025\)](#page-13-3)*

<span id="page-19-0"></span>fails c*[\(RS\\_UCM\\_00013,](#page-11-1) [RS\\_UCM\\_00019,](#page-12-1) [RS\\_UCM\\_00025\)](#page-13-3)*

*[RS\\_UCM\\_00025\)](#page-13-3)*

<span id="page-19-3"></span>*[RS\\_UCM\\_00025\)](#page-13-3)*

*[RS\\_UCM\\_00025\)](#page-13-3)*

20 of 67

Package. c*[\(RS\\_UCM\\_00006\)](#page-10-5)*

<span id="page-19-8"></span>age authenticity as defined in [\[11\]](#page-7-14).

AUTOSAR AP Release 18-10

**[SWS\_UCM\_00091] Successful data transfer** d During [TransferExit](#page-40-2) [UCM](#page-6-2) shall not raise any [ApplicationError](#page-6-3) if the transfer of data could be successfully finished. c

**[SWS\_UCM\_00075] Multiple data transfers in parallel** d Handling of multiple data

<span id="page-20-5"></span>**[SWS\_UCM\_00141] UCM insufficient memory for parallel data transfer** d While a software package is being transferred, if UCM receives a subsequent [Transfer-](#page-39-0)[Start](#page-39-0) call targeting another software package, [UCM](#page-6-2) shall make sure that the sum of the size of both software packages (the one being transferred and the one requested to be transferred) does not exceed the size of the [UCM](#page-6-2) buffer. Otherwise, the [Transfer-](#page-39-0)[Start](#page-39-0) shall raise the [ApplicationError](#page-6-3) [InsufficientMemory](#page-45-4) and the newly

If [UCM](#page-6-2) provides enough buffering resources for Software Packages, several packages could be transferred (in parallel) before they are processed one after the other. The processing (i.e. unpacking and actually applying changes to the [AUTOSAR Adaptive](#page-6-1) [Platform](#page-6-1)) of Software Packages described by the state kProcessing is further de-

**[SWS\_UCM\_00021] Deleting transferred Software Packages** d [UCM](#page-6-2) shall provide a method [DeleteTransfer](#page-41-1) that shall delete the targeted Software Package and free

<span id="page-20-4"></span>**[SWS\_UCM\_00093] Transfer sequence** d If [TransferData](#page-40-0) or [TransferExit](#page-40-2) is called without prior call to [TransferStart](#page-39-0) [UCM](#page-6-2) shall raise the [ApplicationError](#page-6-3)

<span id="page-20-1"></span>**[SWS\_UCM\_00069] Report information on Software Packages** d [UCM](#page-6-2) shall provide a method [GetSwPackages](#page-39-2) of the interface service [PackageManagement](#page-38-3) to provide the identifiers, names and versions of Software Packages of any state.c

If software package is in kTransferring state, it is not possible to get versions or names as manifest could not be complete or accessible, therefore method [GetSw-](#page-39-2)[Packages](#page-39-2) should return empty values except for identifiers at this particular state.

In contrast to package transmission, only one Software Package can be processed at the same time to ensure consistency of the system. In the following, a software or package processing can involve any combination of an installation, update or removal of applications, configuration data, calibration data or manifests. It is up to the vendorspecific metadata inside a Software Package to describe the tasks [UCM](#page-6-2) has to perform for its processing. For a removal, this might involve metadata describing which data shall be deleted. Nevertheless, the communication sequence between the triggering application of the software modification and [UCM](#page-6-2) shall be the same in any case. For an

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

the resources reserved to store that Software Package. c*[\(RS\\_UCM\\_00018\)](#page-12-2)*

<span id="page-20-3"></span>*[\(RS\\_UCM\\_00013,](#page-11-1) [RS\\_UCM\\_00019,](#page-12-1) [RS\\_UCM\\_00025\)](#page-13-3)*

transfers in parallel shall be supported by [UCM](#page-6-2). c*[\(RS\\_UCM\\_00019\)](#page-12-1)*

requested transmission shall be rejected. c*[\(RS\\_UCM\\_00019\)](#page-12-1)*

[OperationNotPermitted](#page-45-7). c*[\(RS\\_UCM\\_00019\)](#page-12-1)*

<span id="page-20-0"></span>**7.3 Processing Software Packages**

<span id="page-20-2"></span>tailed in Sect. [7.3.](#page-20-0)

*[\(RS\\_UCM\\_00010\)](#page-11-2)*

21 of 67

AUTOSAR AP Release 18-10

update of an existing application, the Software Package can contain only partial data,

**[SWS\_UCM\_00001] Starting the package processing** d [UCM](#page-6-2) shall provide a method [ProcessSwPackage](#page-41-0) to process transferred Software Package. [id](#page-41-2) corresponding to Software Package shall be provided for this method. c*[\(RS\\_UCM\\_00001,](#page-10-3)*

<span id="page-21-1"></span>**[SWS\_UCM\_00137] Processing several update software packages** d [UCM](#page-6-2) shall support processing of several Software Packages by calling method [ProcessS](#page-41-0)[wPackage](#page-41-0) several times in sequence. c*[\(RS\\_UCM\\_00001,](#page-10-3) [RS\\_UCM\\_00004,](#page-10-6)*

<span id="page-21-6"></span>**[SWS\_UCM\_00018] Providing Progress Information** d [UCM](#page-6-2) shall provide a method [GetSwProcessProgress](#page-42-1) to query the package processing progress. Parameter [progress](#page-42-2) shall be set to a value representing the progress between 0% and 100%

<span id="page-21-3"></span>**[SWS\_UCM\_00029] Consistency Check of Manifest** d [UCM](#page-6-2) shall validate the content of the manifest against the schema defined for the meta-data(eg: for missing parameter or for value out of range of the parameter) and shall raise the [ApplicationError](#page-6-3)

<span id="page-21-4"></span>**[SWS\_UCM\_00104] Consistency Check of Package** d [UCM](#page-6-2) shall raise the [Appli](#page-6-3)[cationError](#page-6-3) [PackageInconsistent](#page-45-8) in case the package to be processed is not

<span id="page-21-5"></span>**[SWS\_UCM\_00003] Cancelling the package processing** d [UCM](#page-6-2) shall provide a method [Cancel](#page-43-0) to cancel the running package processing. [UCM](#page-6-2) shall then immediately abort the current package processing task, undo any changes and free any

<span id="page-21-2"></span>**[SWS\_UCM\_00024] Revert all processed Software Packages** d [UCM](#page-6-2) shall provide a method [RevertProcessedSwPackages](#page-42-3) to revert all changes done with [ProcessS-](#page-41-0)

Depending on the capabilities of [UCM](#page-6-2) and of the updated target, [Cancel](#page-43-0) and [Re](#page-42-3)[vertProcessedSwPackages](#page-42-3) shall revert all the changes that have been applied by [ProcessSwPackage](#page-41-0). For example, if an application with large resource files is updated "in place" (i.e. in the same partition) then it might not be feasible to revert the update. In this case, to perform a rollback the triggering application could download a

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Software Package to restore a stable version of the application.

<span id="page-21-0"></span>e.g. just an updated version of the execution manifest.

During package processing, the progress is provided.

*[RS\\_UCM\\_00004,](#page-10-6) [RS\\_UCM\\_00005\)](#page-10-7)*

(0x00 ... 0x64). c*[\(RS\\_UCM\\_00023\)](#page-12-3)*

consistent. c*[\(RS\\_UCM\\_00012\)](#page-11-3)*

[wPackage](#page-41-0). c*[\(RS\\_UCM\\_00008\)](#page-11-0)*

22 of 67

[InvalidManifest](#page-46-0). c*[\(RS\\_UCM\\_00012\)](#page-11-3)*

reserved resources. c*[\(RS\\_UCM\\_00020\)](#page-12-4)*

*[RS\\_UCM\\_00005\)](#page-10-7)*

AUTOSAR AP Release 18-10

Once Software Packages are transferred to [UCM](#page-6-2), they are ready to be processed to finally apply changes to the [AUTOSAR Adaptive Platform](#page-6-1). In contrast to the transmission, the processing and activation tasks have to happen in a strict sequential order.

To give an overview of the update sequence, the global state of [UCM](#page-6-2) is described in this section. The details of the processing and activation phases and the methods are

The global state of [UCM](#page-6-2) can be queried using the field [CurrentStatus](#page-38-6). The state

<span id="page-22-1"></span>**[SWS\_UCM\_00019] Status Field of Package Management** d The global state of [UCM](#page-6-2)

**PackageManagerStatus**

**ACTIVATING READY**

F Cancel

RevertProcessedSwPackages()

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

RevertProcessedSwPackages()

ProcessSwPackage()

shall be provided using the field [CurrentStatus](#page-38-6) c*[\(RS\\_UCM\\_00024\)](#page-12-5)*

Initial

**IDLE**

**CLEANING\_UP**

on Success

do / clean up

inish()

do / activate

ErrorDuringActivation Activate

<span id="page-22-4"></span>**Figure 7.4: State Machine for the package processing using service interface: [Package-](#page-38-3)**

[UCM](#page-6-2) supported method calls for each value of field [CurrentStatus](#page-38-6) are shown in

<span id="page-22-3"></span><span id="page-22-2"></span>**[SWS\_UCM\_00086] Unsupported method calls** d Unsupported method calls shall raise the [ApplicationError](#page-6-3) [OperationNotPermitted](#page-45-7). c*[\(RS\\_UCM\\_00024\)](#page-12-5)*

— AUTOSAR CONFIDENTIAL —

**ROLLING-BACK ACTIVATED**

Finish()

Rollback()

on

do /roll back to old version

**FAILED**

**[Management](#page-38-3)**

Fig. [7.4.](#page-22-4)

23 of 67

Rollback()

**ROLLED-BACK**

<span id="page-22-0"></span>**7.4 Status Reporting**

specified in the [7.3](#page-20-0) and [7.5.](#page-24-0)

machine for [CurrentStatus](#page-38-6) is shown in Fig. [7.4.](#page-22-4)

AUTOSAR AP Release 18-10

**BUSY** do / process SW package

ProcessSwPackage()

**[SWS\_UCM\_00080] Idle state of Package Management** d kIdle shall be the default state. Once [ProcessSwPackage](#page-41-0) is performed successfully, this state shall only be

<span id="page-23-1"></span>**[SWS\_UCM\_00081] Busy state of Package Management** d kBusy state shall be set only if [ProcessSwPackage](#page-41-0) has been called. This shall only be possible, if [Cur-](#page-38-6)

<span id="page-23-0"></span>**[SWS\_UCM\_00017] Sequential Software Package Processing** d Once method [ProcessSwPackage](#page-41-0) has been called by a client, further calls to the same method shall be rejected with [ApplicationError](#page-6-3) [GeneralReject](#page-45-9) as long as [CurrentStatus](#page-38-6) is different than kIdle or kReady. c*[\(RS\\_UCM\\_00001,](#page-10-3)*

<span id="page-23-2"></span>**[SWS\_UCM\_00082] Exit from Busy state of Package Management** d kBusy state shall be exited when processing of called method [ProcessSwPackage](#page-41-0) or [Revert-](#page-42-3)[ProcessedSwPackages](#page-42-3) has finished or when the processing of the package has been interrupted by calling [Cancel](#page-43-0). Following state reported by [CurrentStatus](#page-38-6) is kCleaning-up in case of a [RevertProcessedSwPackages](#page-42-3) call or kReady in case of a [ProcessSwPackage](#page-41-0) completion or in case of a [Cancel](#page-43-0) call. c*[\(RS\\_UCM\\_00024\)](#page-12-5)*

<span id="page-23-3"></span>**[SWS\_UCM\_00083] Ready state of Package Management** d kReady state shall be

• when [Activate](#page-43-1) fails due to an [ApplicationError](#page-6-3) [MissingDependencies](#page-46-1).

<span id="page-23-4"></span>**[SWS\_UCM\_00084] Activating state of Package Management** d kActivating shall be set when [Activate](#page-43-1) is called. This prepares the updated software to be executed in the next restart of the system or Function Group. c*[\(RS\\_UCM\\_00024\)](#page-12-5)*

After [Activate](#page-43-1) was performed successfully (all dependencies are satisfied), the system has to be restarted in case a A/B partition is used. In case the A/B partition is not used, all affected Function Groups or the platform could be restarted. Immediately after the processed Software Cluster has been restarted, a system check has to be performed in order to make sure the system is able to start up as expected. With this check it is verified that other safety relevant software like Functional Cluster Platform Health Manager is running and user can be protected from any issues caused by the

<span id="page-23-5"></span>**[SWS\_UCM\_00085] Activated state of Package Management** d kActivated state shall be set when system or all impacted Function Groups have been successfully

[UCM](#page-6-2) monitors FunctionGroupStates from State Management [\[5\]](#page-7-8) to conclude if activation was successful. kActivated state gives the client controlling the update process a chance to perform verification test, though functionality in verification state can

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

entered if a Clean-up has been performed successfully. c*[\(RS\\_UCM\\_00024\)](#page-12-5)*

[rentStatus](#page-38-6) is reported as kIdle or kReady. c*[\(RS\\_UCM\\_00024\)](#page-12-5)*

• after the package processing is finished successfully or

restarted into **verify** Function Group state. c*[\(RS\\_UCM\\_00024\)](#page-12-5)*

*[RS\\_UCM\\_00003,](#page-10-8) [RS\\_UCM\\_00026\)](#page-13-0)*

• [Cancel](#page-43-0) has been performed.

update after the update has finished.

reported

24 of 67

c*[\(RS\\_UCM\\_00024\)](#page-12-5)*

AUTOSAR AP Release 18-10

be limited. Client can also coordinate the results over several AUTOSAR Adaptive

If the system check is successful, the client can decide either to [Rollback](#page-43-2) the current active processing so that the previous processed working software gets started, or to perform [Finish](#page-44-0) so that the changes of processed software become permanent. By calling [Finish](#page-44-0) a clean-up is initiated and in case of A/B partition, a swap between the partitions happens and the newly inactive partition becomes a copy of the newly active partition. In case [Finish](#page-44-0) succeeds (including the clean-up), the current [Cur-](#page-38-6)

For [Rollback](#page-43-2) the update software needs to be deactivated and possibly reactivated from original version. e.g. self-update of [UCM](#page-6-2). For this reason [Rollback](#page-43-2) is also performed through two states, similarly as activation. Calling [Rollback](#page-43-2) sets [UCM](#page-6-2) into kRollingBack state where original software version is made executable and where original software is activated by the State Management [\[5\]](#page-7-8), then [UCM](#page-6-2) goes to kRolledBack state. In this state all the changes introduced during update process

<span id="page-24-2"></span>**[SWS\_UCM\_00126] Entering the RollingBack state** d kRollingBack shall be set when [Rollback](#page-43-2) is called. This prepares the original software to be executed in the next restart of the system or Function Group. c*[\(RS\\_UCM\\_00008,](#page-11-0) [RS\\_UCM\\_00030\)](#page-13-4)*

<span id="page-24-1"></span>**[SWS\_UCM\_00111] Entering the Rolled-back state** d [UCM](#page-6-2) shall switch the state into kRolledBack when State Management FunctionGroupState field indicates that all the software updated have been restarted or shutdown. c*[\(RS\\_UCM\\_00008,](#page-11-0)*

**[SWS\_UCM\_00146] Entering the Cleaning-up state** d [UCM](#page-6-2) shall switch the state into kCleaning-up state when [Finish](#page-44-0) or [RevertProcessedSwPackages](#page-42-3) is called. At that point of the sequence, [UCM](#page-6-2) shall clean up all temporary data of the processed packages (e.g. remove the "physical" software package [e.g. zip file] used to transport

<span id="page-24-3"></span>**[SWS\_UCM\_00127] Finishing update sequence** d kIdle shall be set when [Finish](#page-44-0) is called and the clean-up has been successfully performed. This finishes the update sequence and next sequence can be started. c*[\(RS\\_UCM\\_00008,](#page-11-0) [RS\\_UCM\\_00030\)](#page-13-4)*

<span id="page-24-6"></span>**[SWS\_UCM\_00108] Execution of the update software** d [UCM](#page-6-2) shall only commit updates which have been successfully executed. As part of Activation sequence a context switch to updated software is performed and updated software is executed, before

<span id="page-24-5"></span>**[SWS\_UCM\_00027] Notification of Activation or Rollback** d [UCM](#page-6-2) shall notify the activation or rollback of software packages to other Functional Clusters of the [AUTOSAR](#page-6-1)

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

the the SoftwareCluster to the [UCM](#page-6-2)). c*[\(RS\\_UCM\\_00008,](#page-11-0) [RS\\_UCM\\_00030\)](#page-13-4)*

update sequence can be successfully Finished. c*[\(RS\\_UCM\\_00030\)](#page-13-4)*

have been deactivated and can be cleaned by calling [Finish](#page-44-0).

Platforms and still perform a [Rollback](#page-43-2) if verification indicates the need for it.

[rentStatus](#page-38-6) changes to kIdle.

<span id="page-24-4"></span>*[RS\\_UCM\\_00030\)](#page-13-4)*

25 of 67

<span id="page-24-0"></span>**7.5 Activation and Rollback**

[Adaptive Platform](#page-6-1). c*[\(RS\\_UCM\\_00011\)](#page-11-4)*

AUTOSAR AP Release 18-10

Vendor specific solution dictates to which modules this information shall be made available, in which form and if this is done directly when change is done or when change is

The [SoftwareCluster](#page-54-0) state kPresent does not express whether a [Soft-](#page-54-0)

**[SWS\_UCM\_00107] Activated state** d [UCM](#page-6-2) state kActivated shall express that new version of updated [SoftwareCluster](#page-54-0) is executed. c*[\(RS\\_UCM\\_00008,](#page-11-0)*

The state management on the level of execution is handled by the [UCM](#page-6-2)'s client control-

[UCM](#page-6-2) has to be able to update several [SoftwareCluster](#page-54-0)s for an update campaign. However, these [SoftwareCluster](#page-54-0)s could have dependencies not satisfied if updates are processed and activated one by one. Therefore, [UCM](#page-6-2) splits the activation action

**[SWS\_UCM\_00026] Dependency Check** d At activation (i.e. when [Activate](#page-43-1) is called), [UCM](#page-6-2) shall check that dependencies described in the [SoftwareCluster](#page-54-0)s are all fulfilled. Unfulfilled dependencies shall raise the [ApplicationError](#page-6-3) [Miss-](#page-46-1)

<span id="page-25-5"></span>**[SWS\_UCM\_00025] Activation of [SoftwareCluster](#page-54-0)s** d [UCM](#page-6-2) shall offer method [Ac](#page-43-1)[tivate](#page-43-1) to enable execution of any pending changes from the previously processed Software Packages. After [Activate](#page-43-1) the new set of [SoftwareCluster](#page-54-0)s can be started. Activation covers all the processed Software Packages for all the clients. c

**[SWS\_UCM\_00022] Shared Activation of Software Packages** d [UCM](#page-6-2) shall activate all the processed Software Packages when [Activate](#page-43-1) is called. c*[\(RS\\_UCM\\_00021\)](#page-12-6)*

The activation method could either lead to a full system reset or restart of Function Groups impacted by the Software Package. When Software Package updates underlying OS, [AUTOSAR Adaptive Platform](#page-6-1) or any Application which is configured to be part of Machine State function group, the execution of updated software occurs through System Reset. In other cases function group restarts can be used to execute the updated software. Meta-data of Software Package defines the activation method, but it can be overruled using an optional input argument indicating if a system reset or

The [UCM](#page-6-2) does not trigger the restart of processed software. This needs to be performed by the client application. This is due to the fact that such restart might need to be synchronized between several Platforms/ECUs (e.g. during an update campaign where several dependent Software Packages from several ECUs have to be updated).

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

executed.

<span id="page-25-0"></span>**7.5.1 Activation**

*[RS\\_UCM\\_00030\)](#page-13-4)*

<span id="page-25-4"></span>*[\(RS\\_UCM\\_00021\)](#page-12-6)*

<span id="page-25-3"></span>26 of 67

ling the update process.

<span id="page-25-2"></span>[wareCluster](#page-54-0) is currently executed or not.

<span id="page-25-1"></span>from the general package processing.

[ingDependencies](#page-46-1). c*[\(RS\\_UCM\\_00007\)](#page-10-2)*

Function Group restart will occur.

AUTOSAR AP Release 18-10

**[SWS\_UCM\_00109] Entering the Activated state** d [UCM](#page-6-2) shall switch from kActivating state to kActivated when the State Management [\[5\]](#page-7-8) FunctionGroupState field notifies that the updated software is executed successfully i.e. when **verify** state

<span id="page-26-2"></span>**[SWS\_UCM\_00005] Rollback to the software prior to Finish the update process** d [UCM](#page-6-2) shall provide a method [Rollback](#page-43-2) to recover from an activation that went wrong.

Rollback can be called in the case of A/B partitions or [UCM](#page-6-2) uses some other solution to

**[SWS\_UCM\_00110] Rolling-back the software update** d During Rolling-Back [UCM](#page-6-2)

**[SWS\_UCM\_00142] Prevent software from blocking the Rollback operation** d While Rolling-Back, UCM can forcefully shutdown the newly processed software (i.e the one that needs to be the Rolled-back), if needed, in order to avoid this software

During update process the executed software is switched from original software to updated software and in case of rollback back, from updated software to original version. Which version of software is executed is dependent on the [UCM](#page-6-2) state and this is managed by the [UCM](#page-6-2). In case of platform and OS update the switch between software versions occurs through system reset and depending on the system design the Execution Management [\[3\]](#page-7-6) might be started before [UCM](#page-6-2). In this case there can't be direct interface between [UCM](#page-6-2) and Execution Management [\[3\]](#page-7-6) to define which versions of software would be executed. Instead this would be controlled through persistent controls

**[SWS\_UCM\_00094] Management of executable software** d [UCM](#page-6-2) shall manage which version of software is available for the Execution Management [\[3\]](#page-7-6) to launch. c

During the kActivating state [UCM](#page-6-2) modifies the [Boot options](#page-6-5) so that in the next restart for the updated software the new versions will be executed. In the kRolling-Back state [UCM](#page-6-2) modifies the [Boot options](#page-6-5) so that in the next restart of the updated software the original versions will be executed. Successful exit from kActivating and kRollingBack states is triggered by the FunctionGroupState from State Man-

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-26-5"></span>shall disable the changes done by the software update. c*[\(RS\\_UCM\\_00008\)](#page-11-0)*

is reported by State Management [\[5\]](#page-7-8). c*[\(RS\\_UCM\\_00008,](#page-11-0) [RS\\_UCM\\_00030\)](#page-13-4)*

<span id="page-26-4"></span>maintain backups of updated or removed Software Packages.

blocking the Rollback operation. c*[\(RS\\_UCM\\_00008\)](#page-11-0)*

<span id="page-26-6"></span>which are referred as [Boot options](#page-6-5) in this document.

<span id="page-26-0"></span>**7.5.2 Rollback**

c*[\(RS\\_UCM\\_00008\)](#page-11-0)*

<span id="page-26-1"></span>**7.5.3 Boot options**

*[\(RS\\_UCM\\_00021\)](#page-12-6)*

<span id="page-26-3"></span>agement.

27 of 67

AUTOSAR AP Release 18-10

**[SWS\_UCM\_00095] Entering the Activated state** d [UCM](#page-6-2) shall switch from kActivating state into the kActivated state when FunctionGroupState from State Management [\[5\]](#page-7-8) indicates that updated software has successfully reached the Application state [kRunning](#page-6-4) (i.e. when State Management report that the FunctionGroup that is mapped to the updated Software has reached the **verify** state). c*[\(RS\\_UCM\\_00008,](#page-11-0)*

<span id="page-27-3"></span>**[SWS\_UCM\_00096] Entering the Rolled-back state** d [UCM](#page-6-2) shall switch from kRollingBack state into the kRolledBack state when FunctionGroupState from State Management [\[5\]](#page-7-8) indicates that original software has successfully reached the

<span id="page-27-4"></span>**[SWS\_UCM\_00097] Entering the Failed state** d [UCM](#page-6-2) shall switch from kActivating state to kFailed state when FunctionGroupState from State Management [\[5\]](#page-7-8) indicates that updated software has not successfully reached the Running state (i.e. when State Management reports that the FunctionGroup that is mapped to the updated Software has not been able to reach the Verify state because one [or more] process of the updated software has not successfully reach the Process state [kRunning](#page-6-4)). c

Activation failure during OS and Platform-self updates can lead to state that system isn't able to reach point where [UCM](#page-6-2) and the client are able to function as expected and are able to execute the rollback. For these cases system should include component which is responsible to monitor that the OS and Platform will start up correctly. In case of failure, the Boot monitoring component should trigger a reset or modify the Boot

<span id="page-27-5"></span>**[SWS\_UCM\_00020] Finishing the packages activation** d [UCM](#page-6-2) shall provide a method [Finish](#page-44-0) to commit all the changes and clean up all temporary data of the packages

[UCM](#page-6-2) should also remove Software Packages, logs or any older versions of changed software to save storage space. It is up to implementer to remove or not the software

For [UCM](#page-6-2) to be able to free all unneeded resources while processing the [Finish](#page-44-0) request, it is up to the vendor and platform specific implementation to make sure that

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

obsolete versions of changed [SoftwareCluster](#page-54-0)s aren't executed anymore.

Application state [kRunning](#page-6-4). c*[\(RS\\_UCM\\_00008,](#page-11-0) [RS\\_UCM\\_00030\)](#page-13-4)*

*[RS\\_UCM\\_00030\)](#page-13-4)*

<span id="page-27-0"></span>**7.5.4 Failing Activation**

<span id="page-27-1"></span>**7.5.5 Boot monitoring**

options to trigger a rollback.

<span id="page-27-2"></span>**7.5.6 Finishing activation**

packages. c*[\(RS\\_UCM\\_00015\)](#page-12-7)*

processed.

28 of 67

*[\(RS\\_UCM\\_00008,](#page-11-0) [RS\\_UCM\\_00030\)](#page-13-4)*

AUTOSAR AP Release 18-10

<span id="page-28-5"></span>**[SWS\_UCM\_00012] Log message retrieving** d [UCM](#page-6-2) shall provide a method [Get-](#page-44-1)[Log](#page-44-1) to retrieve all log messages that have been stored by [UCM](#page-6-2) for specific [id](#page-44-2). c

**[SWS\_UCM\_00143] Log level setting** d [UCM](#page-6-2) shall provide a method [SetLogLevel](#page-44-3) to provide a log level for all subsequent log messages that are stored by [UCM](#page-6-2). c

**[SWS\_UCM\_00144] Log error** d [GetLog](#page-44-1) and [SetLogLevel](#page-44-3) shall be provided only in the context of a [id](#page-44-4), otherwise an [ApplicationError](#page-6-3) [InvalidTransferId](#page-45-10) shall

<span id="page-28-8"></span>**[SWS\_UCM\_00115] History** d [UCM](#page-6-2) shall provide a method [GetHistory](#page-45-11) to retrieve all

<span id="page-28-3"></span>**[SWS\_UCM\_00004] Report software information** d [UCM](#page-6-2) shall provide a method [GetSwClusterInfo](#page-39-3) of the interface service [PackageManagement](#page-38-3) to provide the identifiers and versions of the [SoftwareCluster](#page-54-0)s that are in state kActivated. c

**[SWS\_UCM\_00030] Report changes** d [UCM](#page-6-2) shall provide a method [GetSwCluster-](#page-39-4)[ChangeInfo](#page-39-4) of the interface service [PackageManagement](#page-38-3) to provide the identifiers and versions of the [SoftwareCluster](#page-54-0) that are in state kAdded, kUpdated or kRe-

**UPDATED**

<span id="page-28-9"></span>**Figure 7.5: State Machine for a [SoftwareCluster](#page-54-0)**

The state machine in Fig. [7.5](#page-28-9) describes the states of a [SoftwareCluster](#page-54-0). After processing a Software Package with a new [SoftwareCluster](#page-54-0) that was not yet existing

— AUTOSAR CONFIDENTIAL —

Finish RevertProcessedSwPackages

RevertProcessedSwPackages

RevertProcessedSwPackages

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

actions that have been performed by [UCM](#page-6-2). c*[\(RS\\_UCM\\_00032\)](#page-13-5)*

<span id="page-28-0"></span>**7.6 Logging and history**

be raised. c*[\(RS\\_UCM\\_00022\)](#page-12-8)*

<span id="page-28-1"></span>**7.7 Version Reporting**

moved. c*[\(RS\\_UCM\\_00011\)](#page-11-4)*

<span id="page-28-2"></span>**7.8 SoftwareCluster lifecycle**

**ADDED PRESENT**

ProcessSwPackage

Finish

<span id="page-28-6"></span>*[\(RS\\_UCM\\_00022\)](#page-12-8)*

<span id="page-28-7"></span>*[\(RS\\_UCM\\_00022\)](#page-12-8)*

<span id="page-28-4"></span>*[\(RS\\_UCM\\_00002\)](#page-10-1)*

Initial

29 of 67

AUTOSAR AP Release 18-10

**REMOVED**

Finish ProcessSwPackage

Final

on the [AUTOSAR Adaptive Platform](#page-6-1), the new [SoftwareCluster](#page-54-0) starts its lifecycle with state kAdded. After finishing update process with method [Finish](#page-44-0), it is in state kPresent. In another update process, by processing a Software Package with new data for the [SoftwareCluster](#page-54-0), it changes to kUpdated and returns to kPresent once update process has finished. If a Software Package is processed and it involves the deletion of an existing [SoftwareCluster](#page-54-0) the state changes to kRemoved. [Fin](#page-44-0)[ish](#page-44-0) commits the change and the removed [SoftwareCluster](#page-54-0) is not reported by [UCM](#page-6-2) any more. The state machine in Fig. [7.5](#page-28-9) describes the states of a [SoftwareCluster](#page-54-0). After processing a Software Package with a new [SoftwareCluster](#page-54-0) that was not yet existing on the [AUTOSAR Adaptive Platform](#page-6-1), the new [SoftwareCluster](#page-54-0) starts its lifecycle with state kAdded. After finishing update process with method [Finish](#page-44-0), it is in state kPresent. In another update process, by processing a Software Package with new data for the [SoftwareCluster](#page-54-0), it changes to kUpdated and returns to kPresent once update process has finished. If a Software Package is processed and it involves the deletion of an existing [SoftwareCluster](#page-54-0) the state changes to kRemoved. [Finish](#page-44-0) commits the change and the removed [SoftwareCluster](#page-54-0) is not

[UCM](#page-6-2) provides service interface using ara::com. There is no authentication of the client

<span id="page-29-1"></span>**[SWS\_UCM\_00103] Update to older software cluster version than currently present** d In order to avoid an attacker to install an old software cluster version having known security flaws, [UCM](#page-6-2) shall prohibit its processing. In case of such attempt, [UCM](#page-6-2) [TransferExit](#page-40-2) shall raise the [ApplicationError](#page-6-3) [OldVersion](#page-45-12), keep within

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[UCM](#page-6-2) shall authenticate the Software Package. You can refer to [7.2](#page-18-0)

history this tentative and delete old Software Package. c*[\(RS\\_UCM\\_00031\)](#page-13-6)*

reported by [UCM](#page-6-2) any more.

in [UCM](#page-6-2)'s update sequence.

30 of 67

<span id="page-29-0"></span>**7.9 Securing Software Updates**

AUTOSAR AP Release 18-10

<span id="page-30-0"></span>**8 API specification**

31 of 67

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

There are no APIs defined in this release.

AUTOSAR AP Release 18-10

<span id="page-31-0"></span>**9 Service Interfaces**

This chapter lists all types provided by the [UCM](#page-6-2).

<span id="page-31-6"></span>**[SWS\_UCM\_00031] TransferIdType table** d

*Description* Represents a handle identifier used to reference a particular transfer request.

<span id="page-31-9"></span>**Table 9.1: Implementation Data Type - TransferIdType**

<span id="page-31-8"></span>**Table 9.2: Implementation Data Type - SwInfoName**

<span id="page-31-10"></span>**Table 9.3: Implementation Data Type - ByteVectorType**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Name* TransferIdType *Kind* TYPE\_REFERENCE

c*[\(RS\\_UCM\\_00019,](#page-12-1) [RS\\_UCM\\_00025\)](#page-13-3)*

<span id="page-31-5"></span>**[SWS\_UCM\_00071] SwInfoName table** d

*Description* SoftwareCluster name.

<span id="page-31-7"></span>**[SWS\_UCM\_00032] ByteVectorType table** d

*Description* Byte vector representing raw data.

*Name* ByteVectorType *Kind* VECTOR *Subelements* uint8\_t *Derived from* -

*Name* SwInfoName *Kind* STRING *Derived from* -

*Derived from* uint32\_t

<span id="page-31-1"></span>**9.1 Type definitions**

<span id="page-31-2"></span>**9.1.1 TransferIdType**

<span id="page-31-3"></span>**9.1.2 SwInfoName**

c*[\(RS\\_UCM\\_00002\)](#page-10-1)*

c*[\(RS\\_UCM\\_00025\)](#page-13-3)*

32 of 67

<span id="page-31-4"></span>**9.1.3 ByteVectorType**

AUTOSAR AP Release 18-10

<span id="page-32-0"></span>**9.1.4 SwPackageStateType**

*Derived from* uint8\_t

*[RS\\_UCM\\_00012\)](#page-11-3)*

<span id="page-32-1"></span>**9.1.5 SwPackageInfoType**

*Derived from* -

<span id="page-32-2"></span>**9.1.6 SwPackageInfoVectorType**

*[RS\\_UCM\\_00012\)](#page-11-3)*

33 of 67

<span id="page-32-3"></span>**[SWS\_UCM\_00038] SwPackageStateType table** d

*Range / Symbol Limit Description*

<span id="page-32-4"></span>**[SWS\_UCM\_00039] SwPackageInfoType table** d

*Name* SwPackageInfoType *Kind* STRUCTURE *Subelements* Name [SwInfoName](#page-31-8)

*Description* Represents the state of a Software Package on the Platform.

kProcessing 0x02 Software package is currently being processed.

kProcessed 0x03 Software package processing finished.

<span id="page-32-7"></span>Version StringType

Size uint8\_t

*Description* Represents the information of a Software Package.

<span id="page-32-5"></span>**[SWS\_UCM\_00040] SwPackageInfoVectorType table** d

TransferID [TransferIdType](#page-31-9)

State [SwPackageStateType](#page-32-6)

kTransferring 0x00 Software package is being transferred, i.e. not completely received. kTransferred 0x01 Software package is completely transferred and ready to be processed.

**Table 9.4: Implementation Data Type - SwPackageStateType**

c*[\(RS\\_UCM\\_00002,](#page-10-1) [RS\\_UCM\\_00006,](#page-10-5) [RS\\_UCM\\_00010,](#page-11-2) [RS\\_UCM\\_00011,](#page-11-4)*

**Table 9.5: Implementation Data Type - SwPackageInfoType**

c*[\(RS\\_UCM\\_00002,](#page-10-1) [RS\\_UCM\\_00006,](#page-10-5) [RS\\_UCM\\_00010,](#page-11-2) [RS\\_UCM\\_00011,](#page-11-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Name* SwPackageStateType *Kind* TYPE\_REFERENCE

<span id="page-32-6"></span>AUTOSAR AP Release 18-10

*Name* SwPackageInfoVectorType

<span id="page-33-2"></span>**[SWS\_UCM\_00077] SwClusterStateType table** d

*Range / Symbol Limit Description*

<span id="page-33-3"></span>**[SWS\_UCM\_00078] SwClusterInfoType table** d

<span id="page-33-5"></span>Version StringType

*Description* Represents the information of a SoftwareCluster.

State [SwClusterStateType](#page-33-4)

*Name* SwClusterInfoType *Kind* STRUCTURE *Subelements* Name [SwInfoName](#page-31-8)

*Name* SwClusterStateType *Kind* TYPE\_REFERENCE

*Derived from* uint8\_t

*Description* Represents a dynamic size array of Software Packages

*Description* Represents the state of a SoftwareCluster on the adaptive platform.

kPresent 0x00 State of a SoftwareCluster that is installed on the adaptive platform

**Table 9.7: Implementation Data Type - SwClusterStateType**

c*[\(RS\\_UCM\\_00002,](#page-10-1) [RS\\_UCM\\_00006,](#page-10-5) [RS\\_UCM\\_00010,](#page-11-2) [RS\\_UCM\\_00011,](#page-11-4)*

**Table 9.8: Implementation Data Type - SwClusterInfoType**

c*[\(RS\\_UCM\\_00002,](#page-10-1) [RS\\_UCM\\_00006,](#page-10-5) [RS\\_UCM\\_00010,](#page-11-2) [RS\\_UCM\\_00011,](#page-11-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

kAdded 0x01 State of a SoftwareCluster that has been newly installed. kUpdated 0x02 State of a SoftwareCluster that has been updated. kRemoved 0x03 State of a SoftwareCluster that has been removed.

<span id="page-33-4"></span>and installation has finished.

**Table 9.6: Implementation Data Type - SwPackageInfoVectorType**

c*[\(RS\\_UCM\\_00002,](#page-10-1) [RS\\_UCM\\_00006,](#page-10-5) [RS\\_UCM\\_00010,](#page-11-2) [RS\\_UCM\\_00011,](#page-11-4)*

*Subelements* [SwPackageInfoType](#page-32-7)

*Kind* VECTOR

*Derived from* -

<span id="page-33-0"></span>**9.1.7 SwClusterStateType**

*[RS\\_UCM\\_00012\)](#page-11-3)*

*[RS\\_UCM\\_00012\)](#page-11-3)*

<span id="page-33-1"></span>**9.1.8 SwClusterInfoType**

*Derived from* -

*[RS\\_UCM\\_00012\)](#page-11-3)*

34 of 67

<span id="page-33-6"></span>AUTOSAR AP Release 18-10

<span id="page-34-0"></span>**9.1.9 SwClusterInfoVectorType**

*Kind* VECTOR

*Derived from* -

*[RS\\_UCM\\_00012\)](#page-11-3)*

<span id="page-34-1"></span>**9.1.10 LogLevelType**

c*[\(RS\\_UCM\\_00022\)](#page-12-8)*

35 of 67

<span id="page-34-2"></span>**9.1.11 LogEntryType**

*Name* SwClusterInfoVectorType

*Subelements* [SwClusterInfoType](#page-33-5)

<span id="page-34-4"></span>**[SWS\_UCM\_00041] LogLevelType table** d

*Range / Symbol Limit Description*

<span id="page-34-5"></span>**[SWS\_UCM\_00042] LogEntryType table** d

*Description* Represents the severity of the log messages.

kOff 0x00 Logging is deactivated.

kFatal 0x01 Only fatal messages are logged.

kError 0x02 Only messages up to error level are logged. kWarning 0x03 Only messages up to warning level are logged. kInfo 0x04 Only messages up to info level are logged. kDebug 0x05 Only messages up to debug level are logged. kVerbose 0x06 Only messages up to verbose level are logged.

<span id="page-34-6"></span>*Name* LogLevelType *Kind* TYPE\_REFERENCE

*Derived from* uint8\_t

<span id="page-34-3"></span>**[SWS\_UCM\_00079] SwClusterInfoVectorType table** d

*Description* Represents a dynamic size array of SoftwareClusters

**Table 9.9: Implementation Data Type - SwClusterInfoVectorType**

c*[\(RS\\_UCM\\_00002,](#page-10-1) [RS\\_UCM\\_00006,](#page-10-5) [RS\\_UCM\\_00010,](#page-11-2) [RS\\_UCM\\_00011,](#page-11-4)*

**Table 9.10: Implementation Data Type - LogLevelType**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-34-7"></span>AUTOSAR AP Release 18-10

*Name* LogEntryType *Kind* STRUCTURE

*Derived from* -

c*[\(RS\\_UCM\\_00022\)](#page-12-8)*

<span id="page-35-0"></span>**9.1.12 LogVectorType**

*Derived from* -

c*[\(RS\\_UCM\\_00022\)](#page-12-8)*

36 of 67

*Subelements* LogLevel [LogLevelType](#page-34-6)

<span id="page-35-2"></span>**[SWS\_UCM\_00043] LogVectorType table** d

*Description* Represents a list of log messages.

<span id="page-35-3"></span>**[SWS\_UCM\_00044] PackageManagerStatusType table** d

*Name* LogVectorType *Kind* VECTOR *Subelements* [LogEntryType](#page-35-4)

<span id="page-35-1"></span>**9.1.13 PackageManagerStatusType**

*Derived from* uint8\_t

*Name* PackageManagerStatusType *Kind* TYPE\_REFERENCE

*Description* Represents the state of UCM. *Range / Symbol Limit Description*

<span id="page-35-4"></span>Message StringType

**Table 9.11: Implementation Data Type - LogEntryType**

**Table 9.12: Implementation Data Type - LogVectorType**

kIdle 0x00 UCM is ready to start processing if software packages are present. kReady 0x01 UCM has processed one or several packages and waits for additional

kBusy 0x02 UCM is currently in the middle of processing a Software Package, i.e.

kActivated 0x04 Software changes introduced with processed Software Packages has

5

— AUTOSAR CONFIDENTIAL —

kRollingBack 0x05 UCM is reverting changes introduced with processed packages. kRolledBack 0x06 Software changes introduced with processed Software Packages has

kActivating 0x03 UCM is activating the processed packages.

<span id="page-35-5"></span>packages, activation or reversion of processed packages.

been deactivated and original software is executed.

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

a client has called ProcessSwPackage.

been activated and executed.

*Description* Represents a single log message with a log level.

AUTOSAR AP Release 18-10

4

**Table 9.13: Implementation Data Type - PackageManagerStatusType**

<span id="page-36-7"></span>**Table 9.14: Implementation Data Type - ActivateOptionType**

<span id="page-36-6"></span>**Table 9.15: Implementation Data Type - ActionType**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

kCleaningUp 0x07 Making sure that the system is in a clean state.

*Description* Represents the option parameter type of the Activate method.

kFunctionGroupRestart 0x01 Request restart of the functional group.

kDefault 0x00 No override, default behaviour.

kSystemReset 0x02 Request reset of the system.

kFailed 0x08 Activation failed.

<span id="page-36-3"></span>**[SWS\_UCM\_00114] ActivateOptionType table** d

*Range / Symbol Limit Description*

c*[\(RS\\_UCM\\_00024,](#page-12-5) [RS\\_UCM\\_00026\)](#page-13-0)*

*Name* ActivateOptionType *Kind* TYPE\_REFERENCE

<span id="page-36-4"></span>**[SWS\_UCM\_00132] ActionType table** d

*Kind* TYPE\_REFERENCE

*Description* Represents the UCM action. *Range / Symbol Limit Description*

<span id="page-36-5"></span>**[SWS\_UCM\_00133] ResolutionType table** d

kUpdate 0x00 Update of a SoftwareCluster.

kInstall 0x01 Installation of a new SoftwareCluster. kRemove 0x02 Removal of a SoftwareCluster.

*Name* ActionType

*Derived from* uint8\_t

<span id="page-36-0"></span>**9.1.14 ActivateOptionType**

*Derived from* uint8\_t

c*[\(RS\\_UCM\\_00021\)](#page-12-6)*

<span id="page-36-1"></span>**9.1.15 ActionType**

c*[\(RS\\_UCM\\_00032\)](#page-13-5)*

37 of 67

<span id="page-36-2"></span>**9.1.16 ResolutionType**

AUTOSAR AP Release 18-10

*Name* ResolutionType *Kind* TYPE\_REFERENCE

*Description* Represents the result of UCM action. *Range / Symbol Limit Description*

kFailed 0x01 UCM's action failed.

<span id="page-37-2"></span>**[SWS\_UCM\_00134] GetHistoryType table** d

*Name* GetHistoryType *Kind* STRUCTURE *Subelements* Time uint64\_t

kSuccessfull 0x00 UCM's action was successful.

<span id="page-37-5"></span>Name [SwInfoName](#page-31-8) Version StringType Action [ActionType](#page-36-6)

Resolution [ResolutionType](#page-37-4)

*Description* Time (UTC) in milliseconds of UCM's action resolution since 01.01.1970.

**Table 9.17: Implementation Data Type - GetHistoryType**

<span id="page-37-6"></span>**Table 9.18: Implementation Data Type - GetHistoryVectorType**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Table 9.16: Implementation Data Type - ResolutionType**

*Derived from* uint8\_t

c*[\(RS\\_UCM\\_00032\)](#page-13-5)*

<span id="page-37-0"></span>**9.1.17 GetHistoryType**

*Derived from* -

<span id="page-37-1"></span>**9.1.18 GetHistoryVectorType**

*Kind* VECTOR

*Derived from* -

c*[\(RS\\_UCM\\_00032\)](#page-13-5)*

38 of 67

<span id="page-37-3"></span>**[SWS\_UCM\_00135] GetHistoryType table** d

*Description* Represents a list of UCM actions

*Name* GetHistoryVectorType

*Subelements* [GetHistoryType](#page-37-5)

c*[\(RS\\_UCM\\_00032\)](#page-13-5)*

<span id="page-37-4"></span>AUTOSAR AP Release 18-10

<span id="page-38-0"></span>**9.2 Service Interfaces**

<span id="page-38-1"></span>**9.2.1 Provided Service Interfaces**

<span id="page-38-2"></span>**9.2.1.1 Package Management**

*Name* PackageManagement

*Name* PackageManagement *NameSpace* ara::ucm::pkgmgr

*Name* CurrentStatus

*HasGetter* true *HasNotifier* true *HasSetter* false

*Description* The current status of UCM. *Type* [PackageManagerStatusType](#page-35-5)

<span id="page-38-4"></span>Port

*Description Variation*

c*[\(RS\\_UCM\\_00001\)](#page-10-3)*

<span id="page-38-5"></span>Service Interface

Fields

Methods

39 of 67

This chapter lists all provided service interfaces of the [UCM](#page-6-2).

**[SWS\_UCM\_00073] ProvidedPort PackageManagement** d

**[SWS\_UCM\_00131] ProvidedInterface PackageManagement** d

*Kind* ProvidedPort *Interface* [PackageManagement](#page-38-3)

**Table 9.19: Port - PackageManagement**

<span id="page-38-6"></span><span id="page-38-3"></span>**Table 9.20: Service Interfaces - PackageManagement**

**Table 9.21: Service Interface PackageManagement - Field: CurrentStatus**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

AUTOSAR AP Release 18-10

*Name* GetSwClusterInfo

<span id="page-39-3"></span>SwInfo

*Variation*

*Name* GetSwClusterChangeInfo

SwInfo

*Variation*

<span id="page-39-2"></span>Packages

*Variation*

*Direction* OUT

*Type* uint32\_t

*Direction* IN

*Name* GetSwPackages

*Name* TransferStart

<span id="page-39-1"></span>size

*Variation*

*FireAndForget* false

*Parameter*

40 of 67

*FireAndForget* false

*Parameter*

*Direction* OUT

*Direction* OUT

*FireAndForget* false

*FireAndForget* false

*Parameter*

*Parameter*

*Description* This method returns a list of SoftwareClusters that are in state kPresent.

*Type* [SwClusterInfoVectorType](#page-34-7)

is extended in the course of processing Software Packages.

*Type* [SwClusterInfoVectorType](#page-34-7)

*Description* This method returns the Software Packages that available in UCM.

*Description* List of Software Packages. *Type* [SwPackageInfoVectorType](#page-33-6)

*Description* List of installed SoftwareClusters that are in state kPresent.

**Table 9.22: Service Interface PackageManagement - Method: GetSwClusterInfo**

*Description* This method returns a list pending changes to the set of SoftwareClusters on the adaptive platform. The

**Table 9.23: Service Interface PackageManagement - Method: GetSwClusterChangeInfo**

**Table 9.24: Service Interface PackageManagement - Method: GetSwPackages**

*Description* Start the transfer of a Software Package. The size of the Software Package to be transferred to UCM

*Description* Size (in bytes) of the Software Package to be transferred.

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

ProcessSwPackage, DeleteTransfer, GetLog and SetLogLevel.

<span id="page-39-0"></span>must be provided. UCM will generate a Transfer ID for subsequent calls to TransferData, TransferExit,

<span id="page-39-4"></span>returned list includes all SoftwareClusters that are to be added, updated or removed. The list of changes

*Description* List of SoftwareClusters that are in state kAdded,kUpdated or kRemoved.

AUTOSAR AP Release 18-10

4

Insufficient memory to perform operation.

**Table 9.25: Service Interface PackageManagement - Method: TransferStart**

id

*Name* TransferData

<span id="page-40-0"></span>id

*Variation*

*Variation*

*Variation*

[Incorrect-](#page-45-13)[Block](#page-45-13)

[Incorrect-](#page-45-14)[Size](#page-45-14)

[Insuffi](#page-45-4)[cientMemory](#page-45-4)

[Invalid-](#page-45-10)[TransferId](#page-45-10)

[Opera](#page-45-7)[tionNotPer](#page-45-7)[mitted](#page-45-7)

*Name* TransferExit

*FireAndForget* false *Parameter* id

<span id="page-40-1"></span>blockCounter

data

*FireAndForget* false

*Parameter*

*Application Errors*

*Parameter*

*Parameter*

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

41 of 67

*Variation*

[Insuffi](#page-45-4)[cientMemory](#page-45-4)

*Direction* OUT

*Description* Block-wise transfer of a Software Package to UCM.

*Description* Transfer ID. *Type* [TransferIdType](#page-31-9)

*Type* [ByteVectorType](#page-31-10)

*Description* Data block of the Software Package.

*Description* Block counter value of the current block.

The block counter value is not as expected.

Insufficient memory to perform operation.

**Table 9.26: Service Interface PackageManagement - Method: TransferData**

5

— AUTOSAR CONFIDENTIAL —

<span id="page-40-2"></span>The operation is not supported in the current context.

The Transfer ID is invalid.

The size of the Software Package exceeds the provided size in TransferStart.

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Direction* IN

*Direction* IN

*Direction* IN

*Type* uint32\_t

*Description* Finish the transfer of a Software Package to UCM.

*Description* Return TransferId. *Type* [TransferIdType](#page-31-9) AUTOSAR AP Release 18-10

TransferExit has been called but total transferred data size does not match expected

4

data size provided with TransferStart call.

Software Package authentication failed.

The operation is not supported in the current context.

**Table 9.27: Service Interface PackageManagement - Method: TransferExit**

Package integrity check failed.

[OldVersion](#page-45-12) Software Package version is too old.

The Transfer ID is invalid.

*Description* Transfer ID of the currently running request.

A general memory error occured.

<span id="page-41-0"></span>The operation is not supported in the current context.

**Table 9.28: Service Interface PackageManagement - Method: DeleteTransfer**

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

The Transfer ID is invalid.

*Description* The Transfer ID of this Software Package.

General reject.

*Type* [TransferIdType](#page-31-9)

*Description* Transfer ID of the currently running request.

*Type* [TransferIdType](#page-31-9)

*Variation*

[Insuffi](#page-45-5)[cientData](#page-45-5)

[PackageIn](#page-45-8)[consistent](#page-45-8)

[Authentica](#page-45-6)[tionFailed](#page-45-6)

[Invalid-](#page-45-10)[TransferId](#page-45-10)

*Description* Delete a transferred Software Package.

*Direction* IN

*Description* Process a previously transferred Software Package.

*Type* [TransferIdType](#page-31-9)

[Opera](#page-45-7)[tionNotPer](#page-45-7)[mitted](#page-45-7)

*Name* DeleteTransfer

<span id="page-41-1"></span>id

*Variation*

[GeneralRe](#page-45-9)[ject](#page-45-9)

[Invalid-](#page-45-10)[TransferId](#page-45-10)

[Opera](#page-45-7)[tionNotPer](#page-45-7)[mitted](#page-45-7)

*Name* ProcessSwPackage

<span id="page-41-2"></span>id

*Variation*

*FireAndForget* false

[GeneralMemo](#page-45-15)[ryError](#page-45-15)

*FireAndForget* false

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

*Parameter*

42 of 67

*Direction* IN

AUTOSAR AP Release 18-10

4

Package manifest could not be read.

Insufficient memory to perform operation.

**Table 9.29: Service Interface PackageManagement - Method: ProcessSwPackage**

*Description* Revert the changes done by processing (ProcessSwPackage) of one or several software packages.

RevertProcessedSwPackages failed.

**Table 9.30: Service Interface PackageManagement - Method: RevertProcessedSwPack-**

The operation is not supported in the current context.

<span id="page-42-1"></span>The operation is not supported in the current context.

*Description* The progress of the current package processing (0% - 100%). 0x00 ... 0x64, 0xFF

<span id="page-42-3"></span>RevertProcessedSwPackages has been called without prior processing of a

Package integrity check failed.

The Transfer ID is invalid.

Software Package.

*Description* Get the progress (0 - 100%) of the currently processed Software Package.

*Type* [TransferIdType](#page-31-9)

*Description* The Transfer ID of the Software Package.

for "'No information available"'

The Transfer ID is invalid.

**Table 9.31: Service Interface PackageManagement - Method: GetSwProcessProgress**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

has to be rejected.

[ServiceBusy](#page-45-16) Another processing is already ongoing and therefore the current processing request

*Direction* IN

[InvalidMani-](#page-46-0)

[PackageIn](#page-45-8)[consistent](#page-45-8)

[Insuffi](#page-45-4)[cientMemory](#page-45-4)

[Invalid-](#page-45-10)[TransferId](#page-45-10)

[Opera](#page-45-7)[tionNotPer](#page-45-7)[mitted](#page-45-7)

*Name* RevertProcessedSwPackages

[vert](#page-46-2)

[Opera](#page-45-7)[tionNotPer](#page-45-7)[mitted](#page-45-7)

*Name* GetSwProcessProgress

<span id="page-42-0"></span>id

*Variation*

<span id="page-42-2"></span>progress

*Variation*

[Invalid-](#page-45-10)[TransferId](#page-45-10)

*Direction* IN

*Type* uint8\_t

*Direction* OUT

[NothingToRe-](#page-46-2)

[NotAbleToRe](#page-46-3)[vertPackages](#page-46-3)

[fest](#page-46-0)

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

*Application Errors*

43 of 67

**ages**

*FireAndForget* false

*FireAndForget* false

AUTOSAR AP Release 18-10

*Name* Cancel

*FireAndForget* false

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

*Application Errors*

*Application Errors*

44 of 67

*Name* Rollback

*FireAndForget* false

*Name* Activate

*FireAndForget* false

<span id="page-43-0"></span>id

*Variation*

[Opera](#page-45-7)[tionNotPer](#page-45-7)[mitted](#page-45-7)

[Invalid-](#page-45-10)[TransferId](#page-45-10)

<span id="page-43-2"></span>[Nothing-](#page-46-5)[ToRollback](#page-46-5)

[NotAble-](#page-46-6)[ToRollback](#page-46-6)

*Description* This method activates the processed components.

*Description* The option of the activate. *Type* [ActivateOptionType](#page-36-7)

Activate failed.

[Opera](#page-45-7)[tionNotPer](#page-45-7)[mitted](#page-45-7)

<span id="page-43-1"></span>option

*Variation*

[Error-](#page-46-7)[DuringActi](#page-46-7)[vation](#page-46-7)

[rorNoValid-](#page-46-8)[Processing](#page-46-8)

[MissingDe](#page-46-1)[pendencies](#page-46-1)

[Opera](#page-45-7)[tionNotPer](#page-45-7)[mitted](#page-45-7)

[Er-](#page-46-8)

*Direction* IN

*Direction* IN

*Description* This method aborts an ongoing processing of a Software Package.

The operation is not supported in the current context.

Rollback cannot be performed due to no rollback data available.

Activate cannot be performed because previous processing is invalid.

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Activate cannot be performed because of missing dependencies.

The operation is not supported in the current context.

**Table 9.34: Service Interface PackageManagement - Method: Activate**

— AUTOSAR CONFIDENTIAL —

The operation is not supported in the current context.

**Table 9.33: Service Interface PackageManagement - Method: Rollback**

**Table 9.32: Service Interface PackageManagement - Method: Cancel**

The Transfer ID is invalid.

*Description* Rollback the system to the state before the packages were processed.

Rollback failed.

*Description* The Transfer ID. *Type* [TransferIdType](#page-31-9)

[CancelFailed](#page-46-4) Cancel failed.

AUTOSAR AP Release 18-10

*Description* This method finishes the processing for the current set of processed Software Packages. It does a cleanup of all data of the processing including the sources of the Software Packages.

The operation is not supported in the current context.

**Table 9.35: Service Interface PackageManagement - Method: Finish**

General reject.

*Name* Finish

*FireAndForget* false

*Name* SetLogLevel

<span id="page-44-4"></span><span id="page-44-3"></span>id

*Variation*

logLevel

*Variation*

[Invalid-](#page-45-10)[TransferId](#page-45-10)

*FireAndForget* false

<span id="page-44-0"></span>[GeneralRe](#page-45-9)[ject](#page-45-9)

*Description* This method sets the log level for a package.

*Direction* IN

*Direction* IN

*Description* The Transfer ID. *Type* [TransferIdType](#page-31-9)

*Type* [LogLevelType](#page-34-6)

*Description* The new log level to be used.

*Description* Getter method to poll for the log messages of the current Session.

*Description* The Transfer ID. *Type* [TransferIdType](#page-31-9)

*Description* The log messages.

*Type* LogType

*Direction* OUT

The Transfer ID is invalid.

The Transfer ID is invalid.

**Table 9.37: Service Interface PackageManagement - Method: GetLog**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Table 9.36: Service Interface PackageManagement - Method: SetLogLevel**

[Opera](#page-45-7)[tionNotPer](#page-45-7)[mitted](#page-45-7)

*Application Errors*

*Application Errors*

*Parameter*

*Parameter*

*Application Errors*

*Parameter*

*Parameter*

*Application Errors*

45 of 67

*Name* GetLog

*FireAndForget* false

<span id="page-44-2"></span><span id="page-44-1"></span>id

log

*Variation*

*Variation*

[Invalid-](#page-45-10)[TransferId](#page-45-10)

*Direction* IN

AUTOSAR AP Release 18-10

*Name* GetHistory

<span id="page-45-11"></span>history

*Variation*

*Direction* OUT

This chapter lists all application errors of the [UCM](#page-6-2).

*FireAndForget* false

*[RS\\_UCM\\_00032\)](#page-13-5)*

<span id="page-45-0"></span>**9.3 Application Errors**

<span id="page-45-1"></span>**9.3.1 Application Error Domain**

<span id="page-45-3"></span>**[SWS\_UCM\_00136] UCMErrorDomain** d

*Name Code Description*

GeneralReject 10 General reject.

InvalidTransferId 4 The Transfer ID is invalid.

PackageInconsistent 7 Package integrity check failed.

GeneralMemoryError 11 A general memory error occured.

AuthenticationFailed 8 Software Package authentication failed. OldVersion 9 Software Package version is too old.

InsufficientMemory 1 Insufficient memory to perform operation. IncorrectBlock 2 The block counter value is not as expected.

IncorrectSize 3 The size of the Software Package exceeds the provided size in TransferStart.

InsufficientData 6 TransferExit has been called but total transferred data size does not

ServiceBusy 12 Another processing is already ongoing and therefore the current

5

— AUTOSAR CONFIDENTIAL —

<span id="page-45-14"></span><span id="page-45-13"></span><span id="page-45-12"></span><span id="page-45-10"></span><span id="page-45-8"></span><span id="page-45-7"></span><span id="page-45-6"></span><span id="page-45-5"></span><span id="page-45-4"></span>match expected data size provided with TransferStart call.

<span id="page-45-16"></span><span id="page-45-15"></span><span id="page-45-9"></span>processing request has to be rejected.

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

OperationNotPermitted 5 The operation is not supported in the current context.

<span id="page-45-2"></span>**9.3.1.1 UCMErrorDomain**

46 of 67

*Parameter*

*Description* Getter method to retrieve all actions that have been performed by UCM.

*Type* [GetHistoryVectorType](#page-37-6)

*Description* The history of all actions that have been performed by UCM.

**Table 9.38: Service Interface PackageManagement - Method: GetHistory**

c*[\(RS\\_UCM\\_00001,](#page-10-3) [RS\\_UCM\\_00002,](#page-10-1) [RS\\_UCM\\_00008,](#page-11-0) [RS\\_UCM\\_00010,](#page-11-2) [RS\\_UCM\\_00011,](#page-11-4) [RS\\_UCM\\_00015,](#page-12-7) [RS\\_UCM\\_00018,](#page-12-2) [RS\\_UCM\\_00021,](#page-12-6) [RS\\_UCM\\_00022,](#page-12-8) [RS\\_UCM\\_00023,](#page-12-3) [RS\\_UCM\\_00024,](#page-12-5) [RS\\_UCM\\_00025,](#page-13-3)*

AUTOSAR AP Release 18-10

4

<span id="page-46-8"></span><span id="page-46-7"></span><span id="page-46-6"></span><span id="page-46-5"></span><span id="page-46-4"></span><span id="page-46-3"></span><span id="page-46-2"></span><span id="page-46-1"></span><span id="page-46-0"></span>processing of a Software Package.

NothingToRevert 14 RevertProcessedSwPackages has been called without prior

NothingToRollback 17 Rollback cannot be performed due to no rollback data available.

ErrorNoValidProcessing 20 Activate cannot be performed because previous processing is invalid. MissingDependencies 21 Activate cannot be performed because of missing dependencies. **Table 9.39: Application Errors of UCMErrorDomain**

c*[\(RS\\_UCM\\_00006,](#page-10-5) [RS\\_UCM\\_00007,](#page-10-2) [RS\\_UCM\\_00012,](#page-11-3) [RS\\_UCM\\_00013,](#page-11-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

InvalidManifest 13 Package manifest could not be read.

NotAbleToRevertPackages 15 RevertProcessedSwPackages failed.

CancelFailed 16 Cancel failed.

NotAbleToRollback 18 Rollback failed. ErrorDuringActivation 19 Activate failed.

*[RS\\_UCM\\_00014\)](#page-12-9)*

47 of 67

AUTOSAR AP Release 18-10

<span id="page-47-0"></span>**10 Sequence diagrams**

Diagnostic Application (OEM specific)

<span id="page-47-1"></span>**10.1 Update process**

**sd Update**

**ref**

**ref**

**ref**

48 of 67

AUTOSAR AP Release 18-10

«ServiceProvider» :UCM

**Data transmission**

**Processing**

**Activation**

**Figure 10.1: Sequence diagram showing the update process**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

«ServiceProvider» :UCM

<span id="page-48-0"></span>**10.2 Data transmission**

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

49 of 67

AUTOSAR AP Release 18-10

storeData (byteVector)

checkTransferredPackage()

<span id="page-49-0"></span>**10.3 Package processing**

Diagnostic Application (OEM specific)

**opt**

**opt**

**opt continously**

50 of 67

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

AUTOSAR AP Release 18-10

«ServiceProvider» :External Reference

FunctionGroupState\_{Function Group} (Verify)

Subscribe(FunctionGroupState\_{Function Group})

Cleanup()

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Figure 10.4: Sequence diagram showing the activation process**

— AUTOSAR CONFIDENTIAL —

checkPackageDependencies()

«ServiceProvider» :External Reference

<span id="page-50-0"></span>**10.4 Activation**

Diagnostic Application (OEM specific)

51 of 67

CurrentStatus(Activating)

:ActivateReturnType

Activate(): ActivateReturnType

:READY

Subscribe(CurrentStatus)

CurrentStatus(Activated)

Finish(): FinishReturnType

:FinishReturnType

AUTOSAR AP Release 18-10

Management

«ServiceSwCompo... State Management

<span id="page-51-0"></span>**A Not applicable requirements**

none

52 of 67

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

AUTOSAR AP Release 18-10

<span id="page-52-0"></span>**B Mentioned Class Tables**

*Base ARObject*, *MultilanguageReferrable*, *Referrable*

*Class Identifiable* (abstract)

Point

53 of 67

*Attribute Type Mul. Kind Note*

5

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractEvent*, *AbstractImplementationDataTypeElement*, *AbstractServiceInstance*,

<span id="page-52-1"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AdaptiveModuleInstantiation*, AdaptiveSwcInternalBehavior, ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartitionMapping, AsynchronousServerCallResultPoint, *AtpBlueprint*, *Atp Blueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, BswInternalTriggeringPoint, BswModuleDependency, *BuildActionEntity*, BuildActionEnvironment, CanTp Address, CanTpChannel, CanTpNode, Chapter, CheckpointTransition, ClassContentConditional, ClientId Definition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, *CryptoServiceMapping*, Data PrototypeGroup, DataTransformation, DdsRpcServiceDeployment, DependencyOnArtifact, Deterministic ClientResourceNeeds, *DiagEventDebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticData Element, DiagnosticFunctionInhibitSource, DiagnosticMasterToSlaveEventMapping, *DiagnosticRoutine Subfunction*, DoIpLogicAddress, E2EProfileConfiguration, ECUMapping, *EOCExecutableEntityRef Abstract*, EcuPartition, EcucContainerValue, *EcucDefinitionElement*, EcucDestinationUriDef, Ecuc EnumerationLiteralDef, EcucQuery, EcucValidationCondition, End2EndEventProtectionProps, EndToEnd Protection, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeature MapAssertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeature Restriction, FMFeatureSelection, FieldMapping, FireAndForgetMapping, FlatInstanceDescriptor, Flexray ArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPduPool, *FrameTriggering*, General Parameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, Hw AttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeaderFilterList, ISignalToI PduMapping, ISignalTriggering, *IdentCaption*, InterfaceMapping, InternalTriggeringPoint, J1939Shared AddressCluster, J1939TpNode, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, Mac MulticastGroup, McDataInstance, MemorySection, MethodMapping, ModeDeclaration, ModeDeclaration Mapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, NvBlockDescriptor, *Packageable Element*, ParameterAccess, PduToFrameMapping, PduTriggering, PerInstanceMemory, PersistencyFile Proxy, PersistencyKeyValuePair, PhmAction, *PhmActionItem*, PhmActionList, PhmArbitration, Phm LogicalExpression, PhmRule, *PhmSupervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ProcessToMachineMapping, Processor, ProcessorCore, PskIdentityToKeySlot Mapping, ResourceConsumption, ResourceGroup, *RestAbstractEndpoint*, RestElementDef, Rest ResourceDef, RootSwComponentPrototype, RootSwCompositionPrototype, RptComponent, Rpt Container, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptService Point, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobMapping, SecOcJobRequirement, *SecureComProps*, SecureCommunicationAuthenticationProps, *SecureCommunicationDeployment*, SecureCommunicationFreshnessProps, *ServerCallPoint*, *ServiceEventDeployment*, *ServiceField Deployment*, ServiceInstanceToSignalMapping, *ServiceInterfaceElementMapping*, ServiceInterface ElementSecureComConfig, ServiceInterfaceMapping, *ServiceMethodDeployment*, *ServiceNeeds*, Signal BasedFieldToISignalTriggeringMapping, SocketAddress, SomeipEventGroup, SomeipProvidedEvent Group, SomeipTpChannel, *SpecElementReference*, *StackUsage*, StartupConfig, StructuredReq, SupervisionCheckpoint, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwcTo ApplicationPartitionMapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, TcpOptionFilter List, *TimeBaseResource*, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtension Resource, TimingModeInstance, TlsCryptoCipherSuite, TlsJobMapping, Topic1, TpAddress, Traceable Text, *TracedFailure*, *TransformationProps*, TransformationPropsToServiceInterfaceElementMapping, TransformationTechnology, Trigger, VariableAccess, VariationPointProxy, ViewMap, VlanConfig, Wait

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

AUTOSAR AP Release 18-10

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

<span id="page-53-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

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

54 of 67

AUTOSAR AP Release 18-10

elements that cannot derive from UploadablePackage Element and that contribute to the completeness of the

considered in the context of a SoftwareCluster.

**Tags:** atp.Splitkey=containedPackageElement

ClusterDesigns applicable for the enclosing Software

extract applicable to the referencing SoftwareCluster

that need to be included with the SoftwareCluster in order to establish infrastructure required for the installation of

\* ref This reference identifies model elements that are required to complete the manifest content. **Stereotypes:** atpSplitable

\* aggr This aggregation can be taken to identify a dependency for the enclosing SoftwareCluster. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=dependsOn

\* aggr This aggregation represents the collection of diagnostic addresses that apply for the SoftwareCluster.

**Tags:** atp.Splitkey=diagnosticAddress

0..1 ref This reference represents the definition of the diagnostic

\* ref This reference identifies AdaptiveModuleInstantiations

**Tags:** atp.Splitkey=moduleInstantiation

Clusters of an "umbrella" SoftwareCluster.

**Tags:** atp.Splitkey=subSoftwareCluster

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

definition of the SoftwareCluster. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

atp.Status=draft

atp.Status=draft

atp.Status=draft

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

**Stereotypes:** atpSplitable

**Tags:** atp.Status=draft

the SoftwareCluster. **Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

atp.Status=draft

atp.Status=draft

[SoftwareCluster](#page-54-0) \* ref This reference is used to identify the sub-Software

5

— AUTOSAR CONFIDENTIAL —

atp.Status=draft

Cluster.

design SoftwareClusterDesign \* ref This reference represents the identification of all Software

Process \* ref This reference represent the processes contained in the

**Tags:** atp.Status=draft

enclosing SoftwareCluster. **Tags:** atp.Status=draft

FibexElement \* ref This allows for referencing FibexElements that need to be

*Class* **SoftwareCluster**

contained ARElement

containedFibex Element

contained Package Element

contained Process

diagnostic Address

diagnostic Extract

module Instantiation

subSoftware Cluster

55 of 67

**Tags:** atp.Status=draft

*Element*, *Referrable*

UploadablePackage

Element

Dependency

SoftwareCluster DiagnosticAddress

AdaptiveModule Instantiation

Set

DiagnosticContribution

dependsOn SoftwareCluster

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::UploadableSoftwarePackage

atp.recommendedPackage=SoftwareClusters

<span id="page-54-0"></span>shall contain all software and configuration for a given purpose.

*Note* This meta-class represents the ability to define an uploadable software-package, i.e. the SoftwareCluster

ARElement \* ref This reference represents the collection of model

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-52-1)*, *MultilanguageReferrable*, *Packageable*

AUTOSAR AP Release 18-10

information for the enclosing SoftwareCluster. The format of the version as well as how to tell a lower from a higher version is not prescribed by the AUTOSAR standard.

4

**Table B.2: SoftwareCluster**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

version String 1 attr This attribute can be used to describe a version

*Class* **SoftwareCluster**

56 of 67

AUTOSAR AP Release 18-10

<span id="page-56-0"></span>**C Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document. In addition, the standardized public interfaces which are accessible by user space applications

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

UCM shall provide the notification to other Functional Clusters that changes have been done to the software. This enables other functional clusters to check if updated manifests have changes relevant for the concerned Functional Cluster. This can be done

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

through the field CurrentStatus provided by the UCM service.

(see chapter [8\)](#page-30-0) can also be used for interaction between Functional Clusters.

<span id="page-56-1"></span>**C.1 Overview**

provider.

57 of 67

<span id="page-56-2"></span>**C.2 Interfaces Tables**

<span id="page-56-3"></span>**C.2.1 UCM update notification**

might depend e.g. on the used Operating System.

AUTOSAR AP Release 18-10

<span id="page-57-0"></span>**D Packages distribution within vehicle (informative)**

To prepare next releases of this specification, Update and Configuration Management team appends to this specification its future image of packages distribution from a backend within a vehicle and [UCM](#page-6-2)s coordination by sharing sequence diagrams. Intention of this appendix is to gather comments from Autosar community to ensure future

This vision involves so called [UCM](#page-6-2) master (former Vehicle Update Manager, VUM) which is communicating with backend through network means that are out of scope for this work. This [UCM](#page-6-2) master could be replaced by another [UCM](#page-6-2) ([UCM](#page-6-2) slaves) if [UCM](#page-6-2)

[UCM](#page-6-2) master receives a vehicle package manifest container sent by backend which contains all software cluster descriptions along with campaign orchestration needed by [UCM](#page-6-2) to distribute the Software Packages within vehicle. After manifest reception and authentication, [UCM](#page-6-2) master streams the Software Packages to the related [UCM](#page-6-2) slaves, perform processing and activation according to campaign orchestration defined sequence. More details could be found in document [\[9\]](#page-7-12)

**Figure D.1: Vehicle package overview**

It is considered that distribution method of packages via internet network into vehicle could also be performed using diagnostic. For instance, if there would be a car communication issue, we could imagine a technician from a garage would download from

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

API's quality. All described methods have to be later specified.

<span id="page-57-1"></span>**D.1 Overview**

master is failing.

58 of 67

AUTOSAR AP Release 18-10

a backend a vehicle package manifest along software packages that would then be pushed to UCM master via diagnostic service manager and diagnostic application.

[UCM](#page-6-2) master is generally acting like an application or [UCM](#page-6-2) client, following the already

**Figure D.2: Vehicle infrastructure example**

For [UCM](#page-6-2) master to distribute software packages to other [UCM](#page-6-2) slaves, [UCM](#page-6-2) master has to discover other [UCM](#page-6-2) slaves in vehicle. This discovery could be at boot or later but at least before any communication with backend are engaged. Each [UCM](#page-6-2) has a unique identifier that is part of SwClusterInfo type to help [UCM](#page-6-2) master streaming packages to

[UCM](#page-6-2) master offers *UCM slave discovery service* and receives data which are necessary to transfer packages to certain destinations. [UCM](#page-6-2) slaves send these data by responding the service from [UCM](#page-6-2) master. The data could be a combination of the destination information (e.g. IP address, MAC address, port number) but also could be a key which could link to the destination information by using certain structure (e.g. KVS, mapping table). *UCM slave discovery* can be done in a similar process to SOME/IP

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

specified general sequence (transfer, process, activate/rollback, finish).

<span id="page-58-0"></span>**D.2 Packages distribution sequence diagrams**

<span id="page-58-1"></span>**D.2.1 UCM slave discovery**

target [UCM](#page-6-2) slaves.

Service Discovery [\[6\]](#page-7-9).

59 of 67

AUTOSAR AP Release 18-10

**Figure D.3: Discover UCM slaves**

From a regular basis, [UCM](#page-6-2) master and slaves can collect information of present SWCLs from the other Adaptive Platforms of the vehicle in order to be used later when communicating with backend and then determine if there are new actions (update, remove,

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-59-0"></span>**D.2.2 Collect information of present SWCLs in vehicle**

install) required.

60 of 67

AUTOSAR AP Release 18-10

Adaptive platform A Adaptive platform B

:SwClusterInfoVector

**Figure D.4: Collect information of SWCLs present in vehicle from several Adaptive Plat-**

In order to find out if there is a new update available from backend or the need to install or remove a SWCL, vehicle and backend have to share their current status and either

Backend will have the possibility to push a package into the vehicle when communica-

Communication trial between backend and [UCM](#page-6-2) master can be done on driver's request

Case where vehicle is computing the difference between SWCLs versions that are

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

backend or vehicle have to compute what [UCM](#page-6-2) action is needed.

tion is established, for instance for security purpose.

<span id="page-60-1"></span>**D.2.3.1 Pull package from backend into vehicle**

present in vehicle and the ones available in backend.

GetSwClusterInfo()

**sd** [UseCase] 1. Determine installed SWCL in vehicle [Determine installed SWCL in vehicle]

Diagnostic tool *(from Actors)*

**forms**

<span id="page-60-0"></span>**D.2.3 Action computation**

or from a scheduler.

61 of 67

UCM master *(from Actors)* AUTOSAR AP Release 18-10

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

62 of 67

Backend *(from Actors)* AUTOSAR AP Release 18-10

Adaptive Platform <sup>B</sup> Adaptive Platform <sup>C</sup> Adaptive Platform <sup>A</sup>

:SwClusterInfoVector

GetSwClusterInfo()

UCM slave 1 *(from Actors)*

Management

UCM slave 2 *(from Actors)*

<span id="page-62-0"></span>**D.2.3.2 Push package from backend into vehicle**

present in vehicle and the ones available in backend.

**opt Optionnal** Backend is requesting installed

:SwClusterInfoVector, VIN

ComputeUpdatesAndDependencies()

<span id="page-62-1"></span>**D.2.4 Packages transfer from backend into targeted UCM**

VehicleSwPackage ()

**sd** [UseCase] 2.2 pushed package from backend [2.2 pushed package from backend]

EstablishCommunicationChannel()

:CommunicationEstablished

SendSwClusterInfo()

Backend is trying to establish communication with UCM master

SWClusters in vehicle

Backend *(from Actors)*

63 of 67

Case where backend is computing the difference between SWCLs versions that are

UCM master *(from Actors)*

Vehicle

UCM slave 1 *(from Actors)*

GetSwClusterInfo()

:SwClusterInfoVector

MergeSwClusterInfoVectors()

:SwClusterInfoVector

**Figure D.6: Push package from backend**

To reduce as much as possible the amount of data temporarily stored between backend and targeted [UCM](#page-6-2), package is divided in blocks that are streamed and counted, allowing easy resume in case of communication loss. Driver should be asked before

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

downloading package as communication could have safety and cost impact.

GetSwClusterInfo()

AUTOSAR AP Release 18-10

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

64 of 67

Backend *(from Actors)* AUTOSAR AP Release 18-10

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

<span id="page-64-0"></span>**D.2.5 Package processing**

What to do when failing dependencies ?

AskDriverForUpdateProcessing()

DriverApproval()

WaitApproval()

Driver *(from Actors)*

**opt**

65 of 67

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

UCM slave 1 *(from Actors)* AUTOSAR AP Release 18-10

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

<span id="page-65-0"></span>**D.2.6 Package activation**

DriverReady()

AskDriverForUpdateActivation()

Driver *(from Actors)*

**opt Optional Action**

**opt Optional Action**

66 of 67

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

AUTOSAR AP Release 18-10

Rollback()

:RollbackReturn

:ERROR

Activation(CampaignOrchestration)

:READY

Subscribe(CurrentStatus)

<span id="page-66-0"></span>**D.2.7 Package rollback**

Backend *(from Actors)*

**sd** [UseCase] 5.1 Software clusters rollback [5.1 Software clusters rollback]

**opt Inform failure to backend or driver**

<span id="page-66-1"></span>**D.2.8 Campaign reporting**

SWCLs present in vehicle.

67 of 67

InformBackendUpdateResult(SwClusterInfoType)

InformDriverUpdateResult ()

**Figure D.10: Packages rollback by UCMs**

After campaign is finished (finish method has been sent to all UCMs), UCM should report to backend server status of the vehicle, with for instance updated information of

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Driver *(from Actors)*

UCM master *(from Actors)* AUTOSAR AP Release 18-10

UCM slave 1 *(from Actors)*