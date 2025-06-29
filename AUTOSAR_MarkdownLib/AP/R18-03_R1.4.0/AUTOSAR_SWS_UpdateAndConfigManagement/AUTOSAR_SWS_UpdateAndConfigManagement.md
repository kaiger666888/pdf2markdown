Configuration Management

• Extended and updated service

• Introduction of Software Package • Introduction to securing update

interface

process

• Initial release

**Document Title** Specification of Update and

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 888

**Document Status** Final

**Part of Standard Release** 18-03

2017-03-29 18-03

2017-10-27 17-10

1 of 51

AUTOSAR AP Release 18-03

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

2 of 51

writing from the publisher.

AUTOSAR AP Release 18-03

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-7-0) 8

[5 Dependencies between functional clusters](#page-8-0) 9

[6 Requirements Tracing](#page-9-0) 10

[7 Functional specification](#page-13-0) 14

[8 API specification](#page-24-0) 25

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[8.1 Type definitions](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.1.1 TransferIdType](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.1.2 SwInfoName](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.1.3 ByteVectorType](#page-24-4) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.1.4 TransferStartSuccessType and TransferStartReturnType](#page-25-0) . . . 26 [8.1.5 TransferDataReturnType](#page-25-1) . . . . . . . . . . . . . . . . . . . . 26 [8.1.6 TransferExitReturnType](#page-26-0) . . . . . . . . . . . . . . . . . . . . . 27 [8.1.7 ProcessResultType and ProcessSwPackageReturnType](#page-27-0) . . . 28 [8.1.8 SwPackageInfoStateType](#page-28-0) . . . . . . . . . . . . . . . . . . . . 29 [8.1.9 SwPackageInfoType and SwPackageInfoVectorType](#page-29-0) . . . . . 30 [8.1.10 SwClusterInfoStateType](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31

[7.1 Technical Overview](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2 Software Package Management](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.1 Software Package](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.1.1 Content of a Software Package](#page-15-0) . . . . . . . . . . . . 16 [7.2.1.2 Applications Persisted Data](#page-15-1) . . . . . . . . . . . . . . 16 [7.2.1.3 Runtime dependencies](#page-15-2) . . . . . . . . . . . . . . . . . 16 [7.2.2 Transferring Software Packages](#page-15-3) . . . . . . . . . . . . . . . . 16 [7.2.3 Processing Software Packages](#page-18-0) . . . . . . . . . . . . . . . . . 19 [7.2.4 Status Reporting](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.5 SoftwareCluster lifecycle](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22 [7.2.6 Activation and Rollback](#page-21-1) . . . . . . . . . . . . . . . . . . . . . 22 [7.2.7 Finishing activation](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.8 Logging](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.9 Version Reporting](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.10 Securing Software Updates](#page-23-2) . . . . . . . . . . . . . . . . . . . 24

[3.1 Input documents & related standards and norms](#page-6-1) . . . . . . . . . . . . 7 [3.2 Related specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Applicability to car domains](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . 8

**Table of Contents**

3 of 51

AUTOSAR AP Release 18-03

[8.1.11 SwClusterInfoType and SwClusterInfoVectorType](#page-30-1) . . . . . . 31 [8.1.12 LogLevel, LogEntryType and LogType](#page-31-0) . . . . . . . . . . . . . 32 [8.1.13 PackageManagerStatusType](#page-33-0) . . . . . . . . . . . . . . . . . . 34 [8.1.14 ActivateReturnType](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . 34 [8.1.15 CancelReturnType](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.1.16 RevertProcessedSwPackagesReturnType](#page-34-1) . . . . . . . . . . . 35 [8.1.17 RollbackReturnType](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . 36 [8.1.18 GeneralResponseType](#page-35-1) . . . . . . . . . . . . . . . . . . . . . 36 [8.1.19 FinishReturnType](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.2 Ports and Service Interfaces](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.2.1 PackageManagement](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . 38 [8.2.1.1 Methods](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.2.1.2 Fields](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 44

[9 Sequence diagrams](#page-44-0) 45

[A Interfaces to other Functional Clusters \(informative\)](#page-48-1) 49

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

4 of 51

[A.1 Overview](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [A.2 Interfaces Tables](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [A.2.1 Interfaces to Execution Management](#page-49-1) . . . . . . . . . . . . . 50 [A.2.2 Interfaces to Adaptive Crypto Interface](#page-49-2) . . . . . . . . . . . . 50 [A.2.3 Interfaces to Identity and Access Management](#page-50-0) . . . . . . . . 51

[9.1 Update process](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [9.2 Data transmission](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [9.3 Package processing](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [9.4 Activation](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49

AUTOSAR AP Release 18-03

<span id="page-4-0"></span>**1 Introduction and functional overview**

• Receiving and buffering software updates

• Validating the outcome of a software update

its kernel with the responsibilities defined above.

have to be located on the same ECU.

for:

tion

ure

5 of 51

This software specification contains the functional description and interfaces of the functional cluster Update and Configuration Management which belongs to the Adaptive Platform Services. Update and Configuration Management has the responsibility of installing, updating and removing software on an Adaptive Platform in a safe and secure way while not sacrificing the dynamic nature of the Adaptive Platform.

The Update and Configuration Management functional cluster is responsible

• Performing software updates and providing log messages and progress informa-

• Providing rollback functionality to restore a known functional state in case of fail-

In addition to updating and changing software on the Adaptive Platform, the Update and Configuration Management is also responsible for updates and changes to the Adaptive Platform itself, including all functional clusters, the underlying POSIX OS and

In order to allow flexibility in how Update and Configuration Management is used, it will expose its functionality via ara::com service interfaces, not direct APIs. This ensures that the user of the functional cluster Update and Configuration Management does not

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

• Version reporting of the software present in the Adaptive Platform

• Checking enough memory is available to ensure a software update

AUTOSAR AP Release 18-03

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

6 of 51

The glossary below includes acronyms and abbreviations relevant to the Update and

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Configuration Management that are not included in the [\[1,](#page-6-3) AUTOSAR glossary].

<span id="page-5-1"></span>UCM Update and Configuration Management

AUTOSAR AP Release 18-03

<span id="page-6-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-6-8"></span>[6] Specification of Manifest

<span id="page-6-9"></span>[7] Specification of Persistency

<span id="page-6-2"></span>**3.2 Related specification**

See chapter [3.1.](#page-6-1)

7 of 51

AUTOSAR\_SWS\_Persistency

<span id="page-6-4"></span>[2] Specification of Execution Management

AUTOSAR\_RS\_SecurityManagement

<span id="page-6-7"></span>[5] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

AUTOSAR\_TPS\_ManifestSpecification

AUTOSAR\_SWS\_ExecutionManagement

<span id="page-6-3"></span>[1] Glossary

<span id="page-6-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-6-5"></span>[3] Requirements on Update and Configuration Management

<span id="page-6-6"></span>[4] Requirements on Security Management for Adaptive Platform

AUTOSAR\_RS\_UpdateAndConfigManagement

<span id="page-6-10"></span>[8] Specification of Crypto Interface for Adaptive Platform

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-6-11"></span>[9] Specification of Identity and Access Management AUTOSAR\_SWS\_IdentityAndAccessManagement

AUTOSAR AP Release 18-03

<span id="page-7-0"></span>**4 Constraints and assumptions**

<span id="page-7-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

[UCM](#page-5-1) is not responsible to initiate the update process. [UCM](#page-5-1) realizes a service interface to achieve this operation. The user of this service interface is responsible to verify that the vehicle is in a safe state before executing a software update procedure on demand. It is also in the responsibility of the user to communicate with other Adaptive Platforms or Classic Platforms within the vehicle. Therefore management of software dependencies between different physical or virtual ECU software platforms is currently out of [UCM](#page-5-1)'s

The [UCM](#page-5-1) receives a locally available software package for processing. The software package is usually downloaded from the OEM backend. The download of the software packages has to be done by another application, i.e. [UCM](#page-5-1) does not manage the connection to the OEM backend. Prior to triggering their processing, the software packages

The [UCM](#page-5-1) update process is designed to cover updates on use case with single Adaptive Platform. [UCM](#page-5-1) can update Adaptive Applications, the Adaptive Platform itself, including all functional clusters and the underlying OS. Distinction between different types of updates, such as safety critical updates vs infotainment updates, isn't addressed in this release. Currently such distinction shall be included into vendor specific meta-data.

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

have to be transferred to [UCM](#page-5-1) by using the provided ara::com interface.

<span id="page-7-1"></span>**4.1 Limitations**

scope.

8 of 51

AUTOSAR AP Release 18-03

<span id="page-8-0"></span>**5 Dependencies between functional clusters**

middleware.

pleted.

9 of 51

The [UCM](#page-5-1) functional cluster exposes services to client applications via the ara::com

Certain applications can conflict with the update process or the newly updated package, and they need to be stopped during the update process. This could be achieved by putting the machine to a safe Machine State for example, Update State. Or by activating a combination of suitable Function Groups and its states. It is the responsibility of the platform integrator to define this state or Function Groups. And the application accessing the [UCM](#page-5-1), should make sure that the platform is switched to this state (using interfaces from Execution Management [\[2\]](#page-6-4)), before starting the update.

The [UCM](#page-5-1) shall use ara::com events to declare that an update was successfully com-

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

AUTOSAR AP Release 18-03

[\[SWS\\_UCM\\_00001\]](#page-18-1) [\[SWS\\_UCM\\_00017\]](#page-20-0) [\[SWS\\_UCM\\_00037\]](#page-28-1) [\[SWS\\_UCM\\_00059\]](#page-40-0) [\[SWS\\_UCM\\_00072\]](#page-28-2) [\[SWS\\_UCM\\_00073\]](#page-37-2)

[\[SWS\\_UCM\\_00004\]](#page-23-3) [\[SWS\\_UCM\\_00038\]](#page-29-1) [\[SWS\\_UCM\\_00039\]](#page-29-2) [\[SWS\\_UCM\\_00040\]](#page-30-2) [\[SWS\\_UCM\\_00052\]](#page-37-3) [\[SWS\\_UCM\\_00071\]](#page-24-5) [\[SWS\\_UCM\\_00077\]](#page-30-3) [\[SWS\\_UCM\\_00078\]](#page-31-1) [\[SWS\\_UCM\\_00079\]](#page-31-2)

[\[SWS\\_UCM\\_00017\]](#page-20-0) [\[SWS\\_UCM\\_00037\]](#page-28-1) [\[SWS\\_UCM\\_00059\]](#page-40-0) [\[SWS\\_UCM\\_00072\]](#page-28-2)

[\[SWS\\_UCM\\_00001\]](#page-18-1) [\[SWS\\_UCM\\_00037\]](#page-28-1) [\[SWS\\_UCM\\_00059\]](#page-40-0) [\[SWS\\_UCM\\_00072\]](#page-28-2)

[\[SWS\\_UCM\\_00001\]](#page-18-1)

[\[SWS\\_UCM\\_00028\]](#page-23-4) [\[SWS\\_UCM\\_00036\]](#page-27-1) [\[SWS\\_UCM\\_00038\]](#page-29-1) [\[SWS\\_UCM\\_00039\]](#page-29-2) [\[SWS\\_UCM\\_00040\]](#page-30-2) [\[SWS\\_UCM\\_00057\]](#page-39-0) [\[SWS\\_UCM\\_00074\]](#page-23-5) [\[SWS\\_UCM\\_00077\]](#page-30-3) [\[SWS\\_UCM\\_00078\]](#page-31-1) [\[SWS\\_UCM\\_00079\]](#page-31-2)

[\[SWS\\_UCM\\_00026\]](#page-22-1)

[\[SWS\\_UCM\\_00005\]](#page-22-2) [\[SWS\\_UCM\\_00024\]](#page-18-2) [\[SWS\\_UCM\\_00046\]](#page-34-2) [\[SWS\\_UCM\\_00049\]](#page-35-2) [\[SWS\\_UCM\\_00063\]](#page-42-0) [\[SWS\\_UCM\\_00064\]](#page-42-1)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-9-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[3\]](#page-6-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

version information for an

installed software on Adaptive

software on Adaptive Platform

Package authentication during processing using signature

persistent data owned by uninstalled software is deleted

dependencies are fulfilled

mechanism in case of failed

— AUTOSAR CONFIDENTIAL —

Adaptive Platform

software on Adaptive Platform

<span id="page-9-1"></span>**[RS\_UCM\_00001]** UCM shall support installing new

<span id="page-9-7"></span>**[RS\_UCM\_00002]** UCM shall support reporting

<span id="page-9-5"></span>**[RS\_UCM\_00003]** UCM shall support updating

Platform

<span id="page-9-2"></span>**[RS\_UCM\_00004]** UCM shall support uninstalling

<span id="page-9-3"></span>**[RS\_UCM\_00005]** UCM shall make sure that

<span id="page-9-8"></span>**[RS\_UCM\_00006]** UCM shall check Software

verification

<span id="page-9-6"></span>**[RS\_UCM\_00007]** UCM shall check that software

<span id="page-9-4"></span>**[RS\_UCM\_00008]** UCM shall support a recovery

10 of 51

update process

AUTOSAR AP Release 18-03

[\[SWS\\_UCM\\_00038\]](#page-29-1) [\[SWS\\_UCM\\_00039\]](#page-29-2) [\[SWS\\_UCM\\_00040\]](#page-30-2) [\[SWS\\_UCM\\_00054\]](#page-38-0) [\[SWS\\_UCM\\_00069\]](#page-18-3) [\[SWS\\_UCM\\_00077\]](#page-30-3) [\[SWS\\_UCM\\_00078\]](#page-31-1) [\[SWS\\_UCM\\_00079\]](#page-31-2)

[\[SWS\\_UCM\\_00027\]](#page-22-3) [\[SWS\\_UCM\\_00030\]](#page-23-6) [\[SWS\\_UCM\\_00038\]](#page-29-1) [\[SWS\\_UCM\\_00039\]](#page-29-2) [\[SWS\\_UCM\\_00040\]](#page-30-2) [\[SWS\\_UCM\\_00053\]](#page-37-4) [\[SWS\\_UCM\\_00077\]](#page-30-3) [\[SWS\\_UCM\\_00078\]](#page-31-1) [\[SWS\\_UCM\\_00079\]](#page-31-2)

[\[SWS\\_UCM\\_00036\]](#page-27-1) [\[SWS\\_UCM\\_00038\]](#page-29-1) [\[SWS\\_UCM\\_00039\]](#page-29-2) [\[SWS\\_UCM\\_00040\]](#page-30-2) [\[SWS\\_UCM\\_00057\]](#page-39-0) [\[SWS\\_UCM\\_00077\]](#page-30-3) [\[SWS\\_UCM\\_00078\]](#page-31-1) [\[SWS\\_UCM\\_00079\]](#page-31-2)

[\[SWS\\_UCM\\_00007\]](#page-16-0) [\[SWS\\_UCM\\_00008\]](#page-16-1) [\[SWS\\_UCM\\_00010\]](#page-17-0) [\[SWS\\_UCM\\_00033\]](#page-25-2) [\[SWS\\_UCM\\_00034\]](#page-25-3) [\[SWS\\_UCM\\_00035\]](#page-26-1) [\[SWS\\_UCM\\_00036\]](#page-27-1) [\[SWS\\_UCM\\_00055\]](#page-38-1) [\[SWS\\_UCM\\_00056\]](#page-39-1) [\[SWS\\_UCM\\_00057\]](#page-39-0)

[\[SWS\\_UCM\\_00035\]](#page-26-1) [\[SWS\\_UCM\\_00036\]](#page-27-1) [\[SWS\\_UCM\\_00056\]](#page-39-1) [\[SWS\\_UCM\\_00057\]](#page-39-0)

[\[SWS\\_UCM\\_00020\]](#page-22-4) [\[SWS\\_UCM\\_00050\]](#page-36-2) [\[SWS\\_UCM\\_00051\]](#page-36-3) [\[SWS\\_UCM\\_00058\]](#page-40-1) [\[SWS\\_UCM\\_00065\]](#page-42-2)

[\[SWS\\_UCM\\_00029\]](#page-22-5) [\[SWS\\_UCM\\_00036\]](#page-27-1) [\[SWS\\_UCM\\_00037\]](#page-28-1) [\[SWS\\_UCM\\_00057\]](#page-39-0) [\[SWS\\_UCM\\_00059\]](#page-40-0) [\[SWS\\_UCM\\_00072\]](#page-28-2)

[\[SWS\\_UCM\\_00011\]](#page-15-4)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Requirement Description Satisfied by**

for Adaptive Platform

Software Packages downloaded

software versions which have been installed and will be

consistency of Software Package during processing

enough resources to receive, process and store the Software Package and associated data

amount of data has been transferred for the Software

data after Software Package processing has finished

software is consistent with provided Software Cluster

updating the persistent data storage for an Adaptive

— AUTOSAR CONFIDENTIAL —

activated when new versions are

<span id="page-10-2"></span>**[RS\_UCM\_00010]** UCM shall support reporting of

<span id="page-10-4"></span>**[RS\_UCM\_00011]** UCM shall support reporting

activated

<span id="page-10-7"></span>**[RS\_UCM\_00012]** UCM shall check the

<span id="page-10-1"></span>**[RS\_UCM\_00013]** UCM shall check that it has

<span id="page-10-6"></span>**[RS\_UCM\_00014]** UCM shall check that correct

Package

<span id="page-10-5"></span>**[RS\_UCM\_00015]** UCM shall remove all unneeded

Manifest

<span id="page-10-0"></span>**[RS\_UCM\_00017]** UCM shall support installing and

Application

11 of 51

<span id="page-10-3"></span>**[RS\_UCM\_00016]** UCM shall check installed

AUTOSAR AP Release 18-03

[\[SWS\\_UCM\\_00021\]](#page-17-1) [\[SWS\\_UCM\\_00037\]](#page-28-1) [\[SWS\\_UCM\\_00048\]](#page-35-3) [\[SWS\\_UCM\\_00059\]](#page-40-0) [\[SWS\\_UCM\\_00060\]](#page-40-2) [\[SWS\\_UCM\\_00068\]](#page-43-1) [\[SWS\\_UCM\\_00072\]](#page-28-2)

[\[SWS\\_UCM\\_00007\]](#page-16-0) [\[SWS\\_UCM\\_00008\]](#page-16-1) [\[SWS\\_UCM\\_00010\]](#page-17-0) [\[SWS\\_UCM\\_00031\]](#page-24-6) [\[SWS\\_UCM\\_00033\]](#page-25-2) [\[SWS\\_UCM\\_00034\]](#page-25-3) [\[SWS\\_UCM\\_00035\]](#page-26-1) [\[SWS\\_UCM\\_00036\]](#page-27-1) [\[SWS\\_UCM\\_00055\]](#page-38-1) [\[SWS\\_UCM\\_00056\]](#page-39-1) [\[SWS\\_UCM\\_00057\]](#page-39-0) [\[SWS\\_UCM\\_00075\]](#page-17-2)

[\[SWS\\_UCM\\_00003\]](#page-18-4) [\[SWS\\_UCM\\_00047\]](#page-34-3) [\[SWS\\_UCM\\_00062\]](#page-41-0)

[\[SWS\\_UCM\\_00022\]](#page-21-2) [\[SWS\\_UCM\\_00023\]](#page-21-3) [\[SWS\\_UCM\\_00025\]](#page-22-6) [\[SWS\\_UCM\\_00046\]](#page-34-2) [\[SWS\\_UCM\\_00064\]](#page-42-1) [\[SWS\\_UCM\\_00076\]](#page-22-7)

[\[SWS\\_UCM\\_00012\]](#page-23-7) [\[SWS\\_UCM\\_00041\]](#page-32-0) [\[SWS\\_UCM\\_00042\]](#page-32-1) [\[SWS\\_UCM\\_00043\]](#page-32-2) [\[SWS\\_UCM\\_00066\]](#page-42-3) [\[SWS\\_UCM\\_00067\]](#page-43-2)

[\[SWS\\_UCM\\_00018\]](#page-18-5) [\[SWS\\_UCM\\_00061\]](#page-41-1)

[\[SWS\\_UCM\\_00019\]](#page-19-1) [\[SWS\\_UCM\\_00037\]](#page-28-1) [\[SWS\\_UCM\\_00044\]](#page-33-2) [\[SWS\\_UCM\\_00072\]](#page-28-2)

[\[SWS\\_UCM\\_00007\]](#page-16-0) [\[SWS\\_UCM\\_00008\]](#page-16-1) [\[SWS\\_UCM\\_00010\]](#page-17-0) [\[SWS\\_UCM\\_00031\]](#page-24-6) [\[SWS\\_UCM\\_00032\]](#page-25-4) [\[SWS\\_UCM\\_00033\]](#page-25-2) [\[SWS\\_UCM\\_00034\]](#page-25-3) [\[SWS\\_UCM\\_00035\]](#page-26-1) [\[SWS\\_UCM\\_00036\]](#page-27-1) [\[SWS\\_UCM\\_00055\]](#page-38-1) [\[SWS\\_UCM\\_00056\]](#page-39-1) [\[SWS\\_UCM\\_00057\]](#page-39-0)

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

**Requirement Description Satisfied by**

updated or uninstalled

application has been installed,

transfer from multiple clients

update or install operation

activation of installed or updated

update or installation process

to read progress of the update

to read internal status of UCM

streaming of Software Package

— AUTOSAR CONFIDENTIAL —

<span id="page-11-2"></span>**[RS\_UCM\_00018]** UCM shall announce when an

<span id="page-11-0"></span>**[RS\_UCM\_00019]** UCM shall support simultaneous

<span id="page-11-4"></span>**[RS\_UCM\_00020]** UCM shall support cancel of an

packages

<span id="page-11-7"></span>**[RS\_UCM\_00022]** UCM shall support logging of the

<span id="page-11-3"></span>**[RS\_UCM\_00023]** UCM shall provide an interface

<span id="page-11-5"></span>**[RS\_UCM\_00024]** UCM shall provide an interface

<span id="page-11-1"></span>**[RS\_UCM\_00025]** UCM shall support efficient

data

12 of 51

<span id="page-11-6"></span>**[RS\_UCM\_00021]** UCM shall support atomic

AUTOSAR AP Release 18-03

[\[SWS\\_UCM\\_00017\]](#page-20-0) [\[SWS\\_UCM\\_00044\]](#page-33-2) [\[SWS\\_UCM\\_00059\]](#page-40-0)

**Requirement Description Satisfied by**

new Software Packages, updates and removal of

Software Packages sequentially

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-12-0"></span>**[RS\_UCM\_00026]** UCM shall process installation of

13 of 51

AUTOSAR AP Release 18-03

<span id="page-13-0"></span>**7 Functional specification**

itself, including all functional clusters and the underlying OS.

One of the declared goals of Adaptive AUTOSAR is the ability to flexibly update the software and its configuration through over-the-air updates. During the lifecycle of an Adaptive Platform, [UCM](#page-5-1) is responsible to perform software modifications on the machine and to retain consistency of the whole system. Software updates processed by [UCM](#page-5-1) can address any application on the platform but also the Adaptive Platform

The [UCM](#page-5-1) functional cluster provides a service interface that exposes its functionality to retrieve Adaptive Platform software information and consistently execute software updates. Since ara::com is used, the client using the [UCM](#page-5-1) service interface can be located on the same Adaptive Platform, but also remote clients are possible. It is up to the Identity and Access Management [\[4\]](#page-6-6) to secure the access to the [UCM](#page-5-1) service

The service interface has been primarily designed with the goal to make it possible to use standard diagnostic services for uploading and installing software updates for the Adaptive Platform. However, the methods and fields in the service interface are designed in such a way that they can be used in principle by any Adaptive Application. [UCM](#page-5-1) does not impose any specific protocol how data is transferred to the Adaptive Platform and how package processing is controlled. In particular [UCM](#page-5-1) does not expose

To illustrate the diagnostic use-case, Figure [7.1](#page-14-2) shows a typical architecture with a Diagnostic Application establishing the link between [UCM](#page-5-1) and DM. The Diagnostic Client uploads a Software Package by standard UDS services. After decompression and verification steps inside the OEM-specific Diagnostic Application, the Software Package is passed to [UCM](#page-5-1) and processed. The result of this package processing can be made

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-13-1"></span>**7.1 Technical Overview**

interface.

14 of 51

diagnostic services.

available/readable for diagnostics.

AUTOSAR AP Release 18-03

**Vehicle**

«device» **Adaptive ECU**

**AUTOSAR Adaptive Application Layer App A App B App ...**

**AUTOSAR Adaptive Platform Services + Foundation**

**Diagnostic Application / OTA Client**

«ServiceProvider» **UCM**

<span id="page-14-0"></span>**7.2 Software Package Management**

<span id="page-14-1"></span>**7.2.1 Software Package**

[\[5\]](#page-6-7).

specification.

15 of 51

**Diagnostic** DoIP socket

«optional»

«optional»

**Manager (DM)**

<span id="page-14-2"></span>**Figure 7.1: Architecture overview for diagnostic use case**

The unit for deployment which is the input for the functional cluster Update and Configuration Management is a Software Package, see [\[1\]](#page-6-3). The content of a Software Package includes, for example, one or several executables of (Adaptive) Applications, kernel or firmware updates, or updated configuration and calibration data that shall be deployed on the Adaptive Platform. An exemplary implementation of the adaptive workflow with Software Packages can be seen in chapter Methodology and Manifest in

Formally, a software package is modeled as a so-called SoftwareCluster which describes the content of a software package that shall be uploaded to the Adaptive Platform, see [\[6\]](#page-6-8). The term Software Package is used for the physical, uploadable software package that is processed by [UCM](#page-5-1) whereas the term SoftwareCluster is used for the modeling element. In the model, the content of a SoftwareCluster is determined by references to all required model elements. The SoftwareCluster and the related model elements are put into a manifest that is part of the Software Package. The software package format and the update scope, e.g. complete or a delta update of a SoftwareCluster, is implementation specific and not covered by this

A SoftwareCluster can act in two roles. Either it is a 'Root'- SoftwareCluster which has a diagnostic target address or it is a 'Sub'-SoftwareCluster without diagnostic target address. The two roles are expressed by reserved values of the attribute

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

AUTOSAR AP Release 18-03

**Server**

Cloud

**Diagnostic Client**

SoftwareCluster.category. The 'Sub'-SoftwareCluster is a SoftwareCluster with processes, executables and further elements. A 'Root'-SoftwareCluster may reference several other 'Sub'-SoftwareClusters, which thus form a logical

Each Software Package addresses a single SoftwareCluster and contains manifests, executables and further data (depending on the role of the SoftwareCluster).

<span id="page-15-4"></span>**[SWS\_UCM\_00011] Updating persisted data** d The [UCM](#page-5-1) shall be able to create, update or remove any persistency data that is contained in the SoftwareCluster. The details of how to relate keys with its values or files shall be defined in the application's manifest but are not defined by this specification and left free for specific implementation. However, the type UploadablePackageElement shall be used as specified in Manifest Specification [\[6\]](#page-6-8) in order to be compatible with classes specified by Persis-

Both 'Sub'- and 'Root'-SoftwareCluster can have runtime dependencies to other SoftwareClusters. Runtime dependencies are checked by [UCM](#page-5-1) in the end of the update process before switching to the new software version. If [UCM](#page-5-1) has to process several Software Packages, then runtime dependencies may not be fulfilled at all times

The PackageManagement interface offers methods for receiving Software Packages and triggering their processing. The [UCM](#page-5-1) update sequence is clustered into three dif-

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Within the manifest of the SoftwareCluster a version is provided.

group.

<span id="page-15-0"></span>**7.2.1.1 Content of a Software Package**

<span id="page-15-1"></span>**7.2.1.2 Applications Persisted Data**

tency Specification [\[7\]](#page-6-9). c*[\(RS\\_UCM\\_00017\)](#page-10-0)*

<span id="page-15-2"></span>**7.2.1.3 Runtime dependencies**

during the Software Packages process.

<span id="page-15-3"></span>**7.2.2 Transferring Software Packages**

• Activation (see [7.2.6\)](#page-21-1).

• Software Package transfer (see this section),

• Software Package processing (see [7.2.3\)](#page-18-0) and

ferent phases:

16 of 51

AUTOSAR AP Release 18-03

To speed up the overall data transmission time, the package transfer is decoupled from the processing and activation process. This section describes requirements for initiation of a data transfer, the data transmission and ending of the data transmission.

Each Software Package gets its own state as soon as it is being transferred to [UCM](#page-5-1). The state machine in Fig. [7.2](#page-16-2) specifies the lifecycle of a Software Package that is transferred to and processed by [UCM](#page-5-1). During this lifecycle, a Software Package is uniquely

**PROCESSING**

Cancel

DeleteTransfer

ProcessingFinished /SwPackageProcessed

**TRANSFERRING TRANSFERRED**

TransferExit

ProcessSwPackage [CurrentStatus == READY]

GetProcessProgress

Final Initial

<span id="page-16-2"></span>**Figure 7.2: State Machine for transferring packages using service interface PackageM-**

<span id="page-16-0"></span>**[SWS\_UCM\_00007] Preparation of data transfer** d [UCM](#page-5-1) shall provide support to prepare a data transfer of a Software Package at any time. Preparation of several data transfers shall be supported by [UCM](#page-5-1). To prepare the data transfer, the method TransferStart shall be used. The method TransferStart shall support a parameter for the size (number of bytes) of the Software Package. Following return values shall be

• [UCM](#page-5-1) shall set result to Success if [UCM](#page-5-1) is ready to receive the data and the

• [UCM](#page-5-1) shall set result to InsufficientMemory if the buffer could not be allo-

• In case of result is set to Success [UCM](#page-5-1) shall set the TransferId to a valid value. This TransferId shall be used for all subsequent calls regarding trans-

ferring. The state of the Software Package shall be set to Transferring.

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-16-1"></span>c*[\(RS\\_UCM\\_00013,](#page-10-1) [RS\\_UCM\\_00019,](#page-11-0) [RS\\_UCM\\_00025\)](#page-11-1)*

buffer for the Software Package was Successfully allocated in memory.

identified with a TransferId that [UCM](#page-5-1) provides to the client.

TransferData

TransferStart

**anagement**

provided by [UCM](#page-5-1):

17 of 51

cated in memory.

AUTOSAR AP Release 18-03

**[SWS\_UCM\_00008] Executing the data transfer** d After preparing of the data transfer, the transmission of the Software Package block-wise shall be supported by the method TransferData. The method TransferData shall support the following pa-

• blockCounter starting with 0x01 and incremented by one for each subsequent

• [UCM](#page-5-1) shall set result to Success if data has been successfully received and

• [UCM](#page-5-1) shall set result to IncorrectBlock if the block counter does not match

• [UCM](#page-5-1) shall set result to IncorrectSize if the overall size of the stored data for the Software Package exceeds the size previously provided in TransferStart.

<span id="page-17-0"></span>**[SWS\_UCM\_00010] End of data transfer** d After transmission of all blocks of a software package, the transmission can be finished with method TransferExit. [UCM](#page-5-1)

• [UCM](#page-5-1) shall check if all blocks of the software package have been transferred according to the size parameter of TransferStart. If not [UCM](#page-5-1) shall set result

• [UCM](#page-5-1) shall set result to Success if the transfer of data could be successfully

• [UCM](#page-5-1) shall set result to PackageInconsistent, if the data integrity check

<span id="page-17-2"></span>**[SWS\_UCM\_00075] Multiple data transfers in parallel** d Handling of multiple data

<span id="page-17-1"></span>**[SWS\_UCM\_00021] Deleting transferred Software Packages** d [UCM](#page-5-1) shall provide a method DeleteTransfer that shall delete the targeted Software Package. c

For each Software Package the sequence TransferStart, TransferData, TransferExit shall be used. If [UCM](#page-5-1) provides enough buffering resources for Software Packages, several packages could be transferred (in parallel) before they are processed one after the other. The processing (i.e. unpacking and actually applying

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

rameters

block.

• id Returned by the TransferStart

• data The payload of the transferred block

c*[\(RS\\_UCM\\_00013,](#page-10-1) [RS\\_UCM\\_00019,](#page-11-0) [RS\\_UCM\\_00025\)](#page-11-1)*

c*[\(RS\\_UCM\\_00013,](#page-10-1) [RS\\_UCM\\_00019,](#page-11-0) [RS\\_UCM\\_00025\)](#page-11-1)*

transfers in parallel shall be supported by [UCM](#page-5-1). c*[\(RS\\_UCM\\_00019\)](#page-11-0)*

shall perform following steps during TransferExit

Following return values shall be provided by [UCM](#page-5-1):

stored in the local buffer.

with the expected value.

to InsufficientData.

finished.

fails.

*[\(RS\\_UCM\\_00018\)](#page-11-2)*

18 of 51

AUTOSAR AP Release 18-03

changes to the Adaptive Platform) of Software Packages described by the state Pro-

The state of a Software Package can be retrieved by GetSwPackages. The method GetSwPackages returns all Software Packages that have been successfully trans-

**[SWS\_UCM\_00069] Report information on Software Packages** d [UCM](#page-5-1) shall provide a method GetSwPackages of the interface service PackageManagement to provide the identifiers, names and versions of Software Packages of any state. c

In contrast to package transmission, only one Software Package can be processed at the same time to ensure consistency of the system. In the following, a software or package processing can involve any combination of an installation, update or removal of applications, configuration data, calibration data or manifests. It is up to the vendorspecific metadata inside a Software Package to describe the tasks [UCM](#page-5-1) has to perform for its processing. For a removal, this might involve metadata describing which data shall be deleted. Nevertheless, the communication sequence between the triggering application of the software modification and [UCM](#page-5-1) shall be the same in any case. For an update of an existing application, the Software Package can contain only partial data,

<span id="page-18-1"></span>**[SWS\_UCM\_00001] Starting the package processing** d [UCM](#page-5-1) shall provide a method ProcessSwPackage to process transferred Software Package. TransferId corresponding to Software Package shall be provided for this method. c*[\(RS\\_UCM\\_00001,](#page-9-1)*

<span id="page-18-5"></span>**[SWS\_UCM\_00018] Providing Progress Information** d [UCM](#page-5-1) shall provide a method GetSwProcessProgress to query the package processing progress. Parameter progress shall be set to a value representing the progress between 0% and 100%

<span id="page-18-4"></span>**[SWS\_UCM\_00003] Canceling the package processing** d [UCM](#page-5-1) shall provide a method Cancel to cancel the running package processing. [UCM](#page-5-1) shall then immediately abort the current package processing task, undo any changes and free any

<span id="page-18-2"></span>**[SWS\_UCM\_00024] Revert all processed Software Packages** d [UCM](#page-5-1) shall provide a method RevertProcessedSwPackages to revert all changes done with ProcessS-

Depending on the capabilities of [UCM](#page-5-1) and of the update target, Cancel and Revert-ProcessedSwPackages shall revert all the changes that have been applied by ProcessSwPackage. For example, if an application with large resource files is updated

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

cessing is further detailed in Sect. [7.2.3.](#page-18-0)

<span id="page-18-3"></span>ferred and are ready to be processed.

<span id="page-18-0"></span>**7.2.3 Processing Software Packages**

*[RS\\_UCM\\_00004,](#page-9-2) [RS\\_UCM\\_00005\)](#page-9-3)*

(0x00 ... 0x64). c*[\(RS\\_UCM\\_00023\)](#page-11-3)*

reserved resources. c*[\(RS\\_UCM\\_00020\)](#page-11-4)*

wPackage. c*[\(RS\\_UCM\\_00008\)](#page-9-4)*

19 of 51

e.g. just an updated version of the application manifest.

During package processing, the progress is provided.

*[\(RS\\_UCM\\_00010\)](#page-10-2)*

AUTOSAR AP Release 18-03

"in place" (i.e. in the same partition) then it might not be feasible to revert the update. In this case, to perform a rollback the triggering application could download a Software

Once Software Packages are transferred to [UCM](#page-5-1), they are ready to be processed to finally apply changes to the Adaptive Platform. In contrast to the transmission, the

To give an overview of the update sequence, the global state of [UCM](#page-5-1) is described in this section. The details of the processing and activation phases and the methods are

The global state of [UCM](#page-5-1) can be queried using the field CurrentStatus. The state machine for CurrentStatus is shown in Fig. [7.3.](#page-19-2) In addition to method calls in data transfer phase, at least the sequence of method calls specified in figure [7.3](#page-19-2) has to be supported by [UCM](#page-5-1), further sequences can be supported by vendor-specific implemen-

**BUSY**

SwPackageProcessed

ProcessSwPackage

Cancel [PackagesPreviouslyProcessed]

processing and activation tasks have to happen in a strict sequential order.

**ACTIVATING READY**

RevertProcessedSwPackages

Cancel [NoProcessedPackages]

ProcessSwPackage

Activate

<span id="page-19-1"></span>**[SWS\_UCM\_00019] Status Field of Package Management** d

[UCM](#page-5-1) shall provide a field CurrentStatus with following possible states.

<span id="page-19-2"></span>**Figure 7.3: State Machine for the package processing using service interface Package-**

• Idle This shall be the default state. Once ProcessSwPackage is performed

**–** Finish has been called to finish the Software Package processing or

the package processing fails before activating it with Activate.

— AUTOSAR CONFIDENTIAL —

**–** Cancel has been called before any other package has been processed or

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

successfully, this state shall only be entered under following conditions:

ActivationError Rollback

Package to restore a stable version of the application.

<span id="page-19-0"></span>**7.2.4 Status Reporting**

specified in the [7.2.3](#page-18-0) and [7.2.6.](#page-21-1)

Initial

**IDLE**

Finish

tations.

**Management**

20 of 51

AUTOSAR AP Release 18-03

**–** RevertProcessedSwPackages has been called in order to cancel pack-

• Busy state shall be set if ProcessSwPackage has been called. This shall only

**–** at least one Software Package is processed and Cancel has been called,

**–** when Activate fails or an error during Activating happens. In this case,

**–** when Rollback is performed. This indicates that it is possible to process

• Activating shall be set when Activate is called. This activates temporarily the current processed software for the next restart only. This means in case of a A/B partition for instance, the B partition is temporarily set as active for the next

After Activate was performed successfully (all dependencies are satisfied), the system has to be restarted in case a A/B partition is used. In case the A/B partition is not used, the particular Software Cluster or the platform could be restarted. Immediately after the processed Software Cluster has been restarted, a system check has to be performed in order to make sure the system runs as expected. This check makes sure, that the system never stays in a non-functional

If the system check fails, for instance because the system is not booting up, the watchdog has to restart the system with A partition again (A/B partition case) or previously active SWCL (no A/B partition case). UCM then detects that activating the processed software has failed and automatically changes the CurrentSta-

If the system check is successful, the client can decide either to Rollback the current active processing so that the previous processed working software gets started, or to perform Finish so that the changes of processed software become permanent. By calling Finish in case of A/B partition, a swap between the partitions happens and the newly inactive partition becomes a copy of the newly active partition. In case Finish succeeds, the current CurrentStatus

The value ServiceNotSupported of parameter errorContext of Application Error UCMServiceFailed supported by every method shown in [7.3](#page-19-2) can be used to decline a service when the current state is not supporting it. This also applies to all methods for package transmission, e.g. TransferExit before TransferStart is not supported.

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

age processing done via ProcessSwPackage before.

be possible, if CurrentStatus reported as Idle or Ready.

**–** after the package processing is finished successfully or

other Software Packages or revert all processed packages.

internal [UCM](#page-5-1) triggers ActivationError.

tus to Ready by triggering ActivationError.

• Ready state shall be reported

restart only.

state.

changes to Idle.

c*[\(RS\\_UCM\\_00024\)](#page-11-5)*

<span id="page-20-0"></span>21 of 51

AUTOSAR AP Release 18-03

**[SWS\_UCM\_00017] Sequential Software Package Processing** d Once method ProcessSwPackage has been called by a client, further calls to the same method shall be rejected with ProcessingResultType value Reject as long as CurrentStatus is reported as Busy. c*[\(RS\\_UCM\\_00001,](#page-9-1) [RS\\_UCM\\_00003,](#page-9-5)*

**[SWS\_UCM\_00022] Shared Activation of Software Packages** d [UCM](#page-5-1) shall activate all the processed Software Packages when Activate is called. c*[\(RS\\_UCM\\_00021\)](#page-11-6)*

<span id="page-21-3"></span>**[SWS\_UCM\_00023] Activating State** d Once method Activate has been called by a client, further calls to the ProcessSwPackage method shall be rejected with ProcessingResultType value Reject. Calling ProcessSwPackage is possible again once Finish is called to finalize the current update process. c*[\(RS\\_UCM\\_00021\)](#page-11-6)*

**UPDATED**

<span id="page-21-4"></span>**Figure 7.4: State Machine for a SoftwareCluster**

The state machine in Fig. [7.4](#page-21-4) describes the states of a SoftwareCluster. After processing a Software Package with a new SoftwareCluster that was not yet existing on the adaptive platform, the new SoftwareCluster starts its lifecycle with state Added. After finishing update process with method Finish, it is in state Present. In another update process, by processing a Software Package with new data for the SoftwareCluster, it changes to Updated and returns to Present once update process has finished. If a Software Package is processed and it involves the deletion of an existing SoftwareCluster the state changes to Removed. Finish commits the

change and the removed SoftwareCluster is not reported by [UCM](#page-5-1) any more.

The state Present does not express whether a SoftwareCluster is currently executed or not. The state management on the level of execution is handled by the vendor

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Finish RevertProcessedSwPackages

RevertProcessedSwPackages

RevertProcessedSwPackages

<span id="page-21-2"></span>*[RS\\_UCM\\_00026\)](#page-12-0)*

Initial

22 of 51

<span id="page-21-0"></span>**7.2.5 SoftwareCluster lifecycle**

<span id="page-21-1"></span>**7.2.6 Activation and Rollback**

and platform specific implementation.

**ADDED PRESENT**

ProcessSwPackage

Finish

AUTOSAR AP Release 18-03

**REMOVED**

Finish ProcessSwPackage

Final

[UCM](#page-5-1) has to be able to update several SoftwareCluster for an update campaign. However, these SoftwareCluster could have dependencies not satisfied if one activate or launch them one after the other. Therefore, [UCM](#page-5-1) splits the activation action from the general package processing. [UCM](#page-5-1) shall make sure all dependencies are satisfied before activating a partition or launching a SoftwareCluster. In case of A/B

<span id="page-22-5"></span>**[SWS\_UCM\_00029] Consistency Check of Manifests** d The meta data contained in the Software Package is crucial for a successful software modification and therefore consistency between manifests and processed software shall be checked before

<span id="page-22-6"></span>**[SWS\_UCM\_00025] Activation of SoftwareClusters** d [UCM](#page-5-1) shall offer method Activate to commit any pending changes from the previously processed Software Packages. After activation the new set of SoftwareClusters shall be started. Activation covers all the processed Software Packages for all the clients. c*[\(RS\\_UCM\\_00021\)](#page-11-6)*

<span id="page-22-7"></span>**[SWS\_UCM\_00076] Locking of activated software** d [UCM](#page-5-1) shall block any request to modify any SoftwareClusters after Activate has been called. Requests shall be

The [UCM](#page-5-1) does not trigger the restart of processed software. This needs to be performed

**[SWS\_UCM\_00026] Dependency Check** d At activation, [UCM](#page-5-1) shall check that dependencies described in the SoftwareClusters are all fulfilled. Unfulfilled dependencies shall raise an Application Error with errorContext set to value MissingDependen-

**[SWS\_UCM\_00005] Rollback to the software prior to the update process** d [UCM](#page-5-1) shall provide a method Rollback to recover from an activation that went wrong. Rollback can be called in the case of A/B partitions or [UCM](#page-5-1) uses some other solution to maintain backups of updated or removed Software Packages. c*[\(RS\\_UCM\\_00008\)](#page-9-4)*

<span id="page-22-3"></span>**[SWS\_UCM\_00027] Notification of Activation or Rollback** d [UCM](#page-5-1) shall notify other

Vendor specific solution dictates to which modules this information shall be made available, in which form and if this is done directly when change is done or when change is

<span id="page-22-4"></span>**[SWS\_UCM\_00020] Finishing the packages activation** d [UCM](#page-5-1) shall provide a method Finish to commit all the changes and clean up all temporary data of the packages processing. It could also remove Software Packages, logs or any older versions of

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

partition, [UCM](#page-5-1) shall not allow to modify any active partition.

SoftwareClusters can be activated. c*[\(RS\\_UCM\\_00016\)](#page-10-3)*

blocked until Rollback or Finish is called. c*[\(RS\\_UCM\\_00021\)](#page-11-6)*

Functional Clusters of the Adaptive Platform. c*[\(RS\\_UCM\\_00011\)](#page-10-4)*

changed software to save storage space. c*[\(RS\\_UCM\\_00015\)](#page-10-5)*

<span id="page-22-1"></span>by the client application.

<span id="page-22-2"></span>cies. c*[\(RS\\_UCM\\_00007\)](#page-9-6)*

<span id="page-22-0"></span>**7.2.7 Finishing activation**

executed.

23 of 51

AUTOSAR AP Release 18-03

For [UCM](#page-5-1) to be able to free all unneeded resources while processing the Finish request, it is up to the vendor and platform specific implementation to make sure that

<span id="page-23-7"></span>**[SWS\_UCM\_00012] Logging** d [UCM](#page-5-1) shall provide a method GetLog to retrieve all log messages that have been stored by [UCM](#page-5-1) for specific TransferId. [UCM](#page-5-1) shall provide a method SetLogLevel to provide a log level for all subsequent log messages that are stored by [UCM](#page-5-1). GetLog and SetLogLevel shall be provided only in the context of a TransferId, otherwise an Application Error shall be raised. c*[\(RS\\_UCM\\_00022\)](#page-11-7)*

<span id="page-23-3"></span>**[SWS\_UCM\_00004] Report software information** d [UCM](#page-5-1) shall provide a method GetSwClusterInfo of the interface service PackageManagement to provide the identifiers and versions of the SoftwareClusters that are in state Active. c

**[SWS\_UCM\_00030] Report changes** d [UCM](#page-5-1) shall provide a method GetSwCluster-ChangeInfo of the interface service PackageManagement to provide the identifiers and versions of the SoftwareCluster that are in state Added, Updated or Re-

[UCM](#page-5-1) provides service interface using ara::com. There is no authentication step in [UCM](#page-5-1)'s update sequence. Instead it is up to the Identity and Access Management [\[4\]](#page-6-6) to secure the access to the [UCM](#page-5-1) service interface. This way, only authorized applications are able

**[SWS\_UCM\_00028] Package Authentication** d [UCM](#page-5-1) shall authenticate the Software

Content of the manifest might contain signatures of the Software Package and ProcessSwPackage uses of checksum algorithms, cryptographic signatures or other ven-

**[SWS\_UCM\_00074] Failure of authentication** d When authentication of Software Package fails, [UCM](#page-5-1) shall raise an Application Error with errorContext set to value

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-23-5"></span>dor and/or OEM specific mechanisms to validate the package.

obsolete versions of changed SoftwareClusters aren't executed anymore.

<span id="page-23-0"></span>**7.2.8 Logging**

<span id="page-23-1"></span>**7.2.9 Version Reporting**

moved. c*[\(RS\\_UCM\\_00011\)](#page-10-4)*

<span id="page-23-4"></span>to access [UCM](#page-5-1)'s services.

24 of 51

Package. c*[\(RS\\_UCM\\_00006\)](#page-9-8)*

<span id="page-23-2"></span>**7.2.10 Securing Software Updates**

AuthenticationFailed. c*[\(RS\\_UCM\\_00006\)](#page-9-8)*

<span id="page-23-6"></span>*[\(RS\\_UCM\\_00002\)](#page-9-7)*

AUTOSAR AP Release 18-03

<span id="page-24-0"></span>**8 API specification**

This chapter lists the types provided by the [UCM](#page-5-1).

request.

ferIdType.c*[\(RS\\_UCM\\_00019,](#page-11-0) [RS\\_UCM\\_00025\)](#page-11-1)*

*Description* Represents a handle identifier used to reference a particular transfer

**Table 8.1: Definition of TransferIdType**

<span id="page-24-6"></span>**[SWS\_UCM\_00031] TransferIdType table** d [Table](#page-24-7) [8.1](#page-24-7) describes the type Trans-

**Table 8.2: Definition of SwInfoName**

<span id="page-24-5"></span>**[SWS\_UCM\_00071] SwInfoName table** d [Table](#page-24-8) [8.2](#page-24-8) describes the type SwInfoName.c

**Table 8.3: Definition of ByteVectorType**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Description* Represents a name identifying a SoftwareCluster

<span id="page-24-1"></span>**8.1 Type definitions**

<span id="page-24-2"></span>**8.1.1 TransferIdType**

*Kind* Type *Derived from* uint32

<span id="page-24-3"></span>**8.1.2 SwInfoName**

*[\(RS\\_UCM\\_00002\)](#page-9-7)*

25 of 51

<span id="page-24-4"></span>**8.1.3 ByteVectorType**

*Kind* Type

<span id="page-24-9"></span>*Name* ByteVectorType

*Derived from* Vector of type uint8

*Description* Byte vector representing raw data.

<span id="page-24-8"></span>*Name* SwInfoName

*Kind* Type *Derived from* string

<span id="page-24-7"></span>*Name* TransferIdType

AUTOSAR AP Release 18-03

<span id="page-25-4"></span>**[SWS\_UCM\_00032] ByteVectorType table** d [Table](#page-24-9) [8.3](#page-24-9) describes the type ByteVec-

kSuccess 0x00 Transfer of data has been

kInsufficientMemory 0x01 Not enough memory to

0xFF

<span id="page-25-0"></span>**8.1.4 TransferStartSuccessType and TransferStartReturnType**

*Description* Represents the return type of the TransferStart method.

kReserved 0x02-

**Table 8.4: Definition of TransferStartSuccessType**

<span id="page-25-2"></span>**[SWS\_UCM\_00033] TransferStartSuccessType table** d [Table](#page-25-5) [8.4](#page-25-5) describes the type TransferStartSuccessType.c*[\(RS\\_UCM\\_00013,](#page-10-1) [RS\\_UCM\\_00019,](#page-11-0)*

*Name Type Description*

**Table 8.5: Definition of TransferStartReturnType**

<span id="page-25-3"></span>**[SWS\_UCM\_00034] TransferStartReturnType table** d [Table](#page-25-6) [8.5](#page-25-6) describes the type TransferStartReturnType.c*[\(RS\\_UCM\\_00013,](#page-10-1) [RS\\_UCM\\_00019,](#page-11-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Type

Start Success Type

TransferId TransferId

TransferStartSuccess Transfer

torType.c*[\(RS\\_UCM\\_00025\)](#page-11-1)*

*Kind* Type *Derived from* uint8

*Range*

*[RS\\_UCM\\_00025\)](#page-11-1)*

*[RS\\_UCM\\_00025\)](#page-11-1)*

26 of 51

<span id="page-25-1"></span>**8.1.5 TransferDataReturnType**

<span id="page-25-7"></span>*Name* TransferDataReturnType

*Members*

*Kind* Struct

<span id="page-25-5"></span>*Name* TransferStartSuccessType

<span id="page-25-6"></span>*Name* TransferStartReturnType

*Description* Represents the return struct for TransferStart.

AUTOSAR AP Release 18-03

successfully initiated.

Reserved for future use.

The TransferId generated by UCM for this transfer

The result of the transfer

start operation.

store the Software

Package.

*Kind* Type *Derived from* uint8

*[RS\\_UCM\\_00019,](#page-11-0) [RS\\_UCM\\_00025\)](#page-11-1)*

<span id="page-26-0"></span>**8.1.6 TransferExitReturnType**

*Kind* Type *Derived from* uint8

27 of 51

<span id="page-26-2"></span>*Name* TransferExitReturnType

*Range*

*Description* Represents the return type of the TransferData method.

kReserved 0x06-

*Description* Represents the return type of the TransferExit method.

**Table 8.6: Definition of TransferDataReturnType**

<span id="page-26-1"></span>**[SWS\_UCM\_00035] TransferDataReturnType table** d [Table](#page-25-7) [8.6](#page-25-7) describes the type TransferDataReturnType.c*[\(RS\\_UCM\\_00013,](#page-10-1) [RS\\_UCM\\_00014,](#page-10-6)*

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

kSuccess 0x00 Data has been successfully

kIncorrectBlock 0x01 The block counter value is

kIncorrectSize 0x02 The size of the Software

kInsufficientMemory 0x03 Not enough memory to

kInvalidTransferId 0x04 The Transfer ID is invalid. kOperationNotPermitted 0x05 The operation is not

0xFF

AUTOSAR AP Release 18-03

transmitted and stored.

not as expected by [UCM](#page-5-1).

Package exceeds the provided size in TransferStart.

store the Software

permitted in the current

Reserved for future use.

Package.

state.

received.

call.

state.

kSuccess 0x00 Data transmission has

*Range*

*[RS\\_UCM\\_00025\)](#page-11-1)*

28 of 51

<span id="page-27-2"></span>*Name* ProcessResultType

*Kind* Type *Derived from* uint8

kInsufficientData 0x01 TransferExit has been

kPackageInconsistent 0x02 Transferred package

kReserved 0x05-

<span id="page-27-0"></span>**8.1.7 ProcessResultType and ProcessSwPackageReturnType**

**Table 8.7: Definition of TransferExitReturnType**

<span id="page-27-1"></span>**[SWS\_UCM\_00036] TransferExitReturnType table** d [Table](#page-26-2) [8.7](#page-26-2) describes the type TransferExitReturnType.c*[\(RS\\_UCM\\_00006,](#page-9-8) [RS\\_UCM\\_00012,](#page-10-7) [RS\\_UCM\\_00013,](#page-10-1) [RS\\_UCM\\_00014,](#page-10-6) [RS\\_UCM\\_00016,](#page-10-3) [RS\\_UCM\\_00019,](#page-11-0)*

*Description* Represents the result of processing one or several software packages.

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

kInvalidTransferId 0x03 The Transfer ID is invalid. kOperationNotPermitted 0x04 The operation is not

0xFF

AUTOSAR AP Release 18-03

been successfully finished. The complete Software Package has been

called but total transferred data size does not match

provided with TransferStart

integrity or authentication

permitted in the current

Reserved for future use.

expected data size

check failed.

kSuccess 0x00 Software package has been

kInvalidManifest 0x02 Package manifest could not

kInsufficientMemory 0x03 Insufficient memory to

kErrorAuthenticationFailed 0x06 Authentication of the

0xFF

kReserved 0x07-

*[RS\\_UCM\\_00016,](#page-10-3) [RS\\_UCM\\_00018,](#page-11-2) [RS\\_UCM\\_00024\)](#page-11-5)*

<span id="page-28-3"></span>*Name* ProcessSwPackageReturnType

*Kind* Struct

<span id="page-28-0"></span>**8.1.8 SwPackageInfoStateType**

*Members*

<span id="page-28-4"></span>29 of 51

**Table 8.8: Definition of ProcessResultType**

<span id="page-28-1"></span>**[SWS\_UCM\_00037] ProcessResultType table** d [Table](#page-27-2) [8.8](#page-27-2) describes the type ProcessResultType.c*[\(RS\\_UCM\\_00001,](#page-9-1) [RS\\_UCM\\_00003,](#page-9-5) [RS\\_UCM\\_00004,](#page-9-2)*

*Description* Represents the return struct for ProcessSwPackageReturnType.

result Process

transferId TransferId

*[RS\\_UCM\\_00004,](#page-9-2) [RS\\_UCM\\_00016,](#page-10-3) [RS\\_UCM\\_00018,](#page-11-2) [RS\\_UCM\\_00024\)](#page-11-5)*

**Table 8.9: Definition of ProcessSwPackageReturnType**

<span id="page-28-2"></span>**[SWS\_UCM\_00072] ProcessSwPackageReturnType table** d [Table](#page-28-3) [8.9](#page-28-3) describes the type ProcessSwPackageReturnType.c*[\(RS\\_UCM\\_00001,](#page-9-1) [RS\\_UCM\\_00003,](#page-9-5)*

— AUTOSAR CONFIDENTIAL —

*Name Type Description*

Result Type

Type

kInvalidTransferId 0x04 The Transfer ID is invalid. kOperationNotPermitted 0x05 The operation is not

kReject 0x01 Another processing is

*Range*

AUTOSAR AP Release 18-03

successfully processed.

already ongoing and therefore the current processing request has to

perform processing.

permitted in the current

software package failed.

Reserved for future use.

The result of the process

The transfer ID of the processed Software

operation

Package

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

be rejected.

be read.

state.

*Name* SwPackageInfoStateType

*[RS\\_UCM\\_00010,](#page-10-2) [RS\\_UCM\\_00011,](#page-10-4) [RS\\_UCM\\_00012\)](#page-10-7)*

<span id="page-29-3"></span>*Name* SwPackageInfoType

*[RS\\_UCM\\_00011,](#page-10-4) [RS\\_UCM\\_00012\)](#page-10-7)*

*Kind* Type

30 of 51

<span id="page-29-4"></span>*Name* SwPackageInfoVectorType

*Derived from* Vector of type SwPackageInfoType

*Kind* Struct

*Members*

<span id="page-29-0"></span>**8.1.9 SwPackageInfoType and SwPackageInfoVectorType**

*Description* Represents the information of a Software Package

State SwPackageInfo

*Description* Represents the state of a Software Package on the Platform.

kTransferring 0x00 Software package is being

kTransferred 0x01 Software package is

kProcessing 0x02 Software package is

**Table 8.10: Definition of SwPackageInfoStateType**

<span id="page-29-1"></span>**[SWS\_UCM\_00038] SwPackageInfoStateType table** d [Table](#page-28-4) [8.10](#page-28-4) describes the type SwPackageInfoStateType.c*[\(RS\\_UCM\\_00002,](#page-9-7) [RS\\_UCM\\_00006,](#page-9-8)*

*Name Type Description*

StateType

**Table 8.11: Definition of SwPackageInfoType**

<span id="page-29-2"></span>**[SWS\_UCM\_00039] SwPackageInfoType table** d [Table](#page-29-3) [8.11](#page-29-3) describes the type SwPackageInfoType.c*[\(RS\\_UCM\\_00002,](#page-9-7) [RS\\_UCM\\_00006,](#page-9-8) [RS\\_UCM\\_00010,](#page-10-2)*

— AUTOSAR CONFIDENTIAL —

Name SwInfoName Name of the Software

Version String Version of the Software

TransferID TransferIdType TransferID of the Software

Package

Package

Package

Package

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

State of the Software

*Kind* Type *Derived from* uint8 AUTOSAR AP Release 18-03

transferred, i.e. not completely received.

completely transferred and ready to be processed.

currently being processed.

*Description* Represents a list of Software Packages

*[RS\\_UCM\\_00010,](#page-10-2) [RS\\_UCM\\_00011,](#page-10-4) [RS\\_UCM\\_00012\)](#page-10-7)*

<span id="page-30-0"></span>**8.1.10 SwClusterInfoStateType**

*Kind* Type *Derived from* uint8

<span id="page-30-4"></span>*Name* SwClusterInfoStateType

platform.

**Table 8.12: Definition of SwPackageInfoVectorType**

<span id="page-30-2"></span>**[SWS\_UCM\_00040] SwPackageInfoVectorType table** d [Table](#page-29-4) [8.12](#page-29-4) describes the type SwPackageInfoVectorType.c*[\(RS\\_UCM\\_00002,](#page-9-7) [RS\\_UCM\\_00006,](#page-9-8)*

*Description* Represents the state of a SoftwareCluster on the adaptive

kPresent 0x00 State of a

kAdded 0x01 State of a

kUpdated 0x02 State of a

kRemoved 0x03 State of a

**Table 8.13: Definition of SwClusterInfoStateType**

<span id="page-30-3"></span>**[SWS\_UCM\_00077] SwClusterInfoStateType table** d [Table](#page-30-4) [8.13](#page-30-4) describes the type SwClusterInfoStateType.c*[\(RS\\_UCM\\_00002,](#page-9-7) [RS\\_UCM\\_00006,](#page-9-8)*

— AUTOSAR CONFIDENTIAL —

0xFF

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

kReserved 0x04-

*[RS\\_UCM\\_00010,](#page-10-2) [RS\\_UCM\\_00011,](#page-10-4) [RS\\_UCM\\_00012\)](#page-10-7)*

<span id="page-30-5"></span>*Name* SwClusterInfoType

*Kind* Struct

31 of 51

<span id="page-30-1"></span>**8.1.11 SwClusterInfoType and SwClusterInfoVectorType**

AUTOSAR AP Release 18-03

SoftwareCluster that is installed on the adaptive platform and installation

SoftwareCluster that has been newly installed.

SoftwareCluster that has been updated but not

SoftwareCluster that has been removed.

Reserved for future use.

has finished.

yet activated.

*Description* Represents the information of a SoftwareCluster

State SwClusterInfo

*Members*

*[RS\\_UCM\\_00011,](#page-10-4) [RS\\_UCM\\_00012\)](#page-10-7)*

*Kind* Type

<span id="page-31-3"></span>*Name* SwClusterInfoVectorType

*Derived from* Vector of type SwClusterInfoType

*[RS\\_UCM\\_00010,](#page-10-2) [RS\\_UCM\\_00011,](#page-10-4) [RS\\_UCM\\_00012\)](#page-10-7)*

<span id="page-31-0"></span>**8.1.12 LogLevel, LogEntryType and LogType**

<span id="page-31-4"></span>*Name* LogLevelType

*Kind* Type *Derived from* uint8

32 of 51

*Description* Represents a list of SoftwareClusters

*Name Type Description* Name SwInfoName Name of the

Version String Version of the

StateType

**Table 8.14: Definition of SwClusterInfoType**

<span id="page-31-1"></span>**[SWS\_UCM\_00078] SwClusterInfoType table** d [Table](#page-30-5) [8.14](#page-30-5) describes the type SwClusterInfoType.c*[\(RS\\_UCM\\_00002,](#page-9-7) [RS\\_UCM\\_00006,](#page-9-8) [RS\\_UCM\\_00010,](#page-10-2)*

**Table 8.15: Definition of SwClusterInfoVectorType**

<span id="page-31-2"></span>**[SWS\_UCM\_00079] SwClusterInfoVectorType table** d [Table](#page-31-3) [8.15](#page-31-3) describes the type SwClusterInfoVectorType.c*[\(RS\\_UCM\\_00002,](#page-9-7) [RS\\_UCM\\_00006,](#page-9-8)*

*Description* Represents the state of a Software Package on the Platform.

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

AUTOSAR AP Release 18-03

SoftwareCluster

SoftwareCluster

SoftwareCluster

State of the

logged.

level are logged.

level are logged.

message.

warning level are logged.

debug level are logged.

verbose level are logged.

Reserved for future use.

kOff 0x00 Logging is deactivated. kFatal 0x01 Only fatal messages are

*Range*

Type.c*[\(RS\\_UCM\\_00022\)](#page-11-7)*

*Kind* Struct

Type.c*[\(RS\\_UCM\\_00022\)](#page-11-7)*

*[\(RS\\_UCM\\_00022\)](#page-11-7)*

33 of 51

<span id="page-32-4"></span>*Name* LogType *Kind* Type

*Derived from* Vector of LogEntryType

*Description* Represents a list of log messages.

*Members*

<span id="page-32-3"></span>*Name* LogEntryType

kError 0x02 Only messages up to error

kInfo 0x04 Only messages up to info

kWarning 0x03 Only messages up to

kDebug 0x05 Only messages up to

kVerbose 0x06 Only messages up to

0xFF

kReserved 0x07-

*Description* Represents a single log message with a log level.

**Table 8.16: Definition of LogLevelType**

<span id="page-32-0"></span>**[SWS\_UCM\_00041] LogLevelType table** d [Table](#page-31-4) [8.16](#page-31-4) describes the type LogLevel-

*Name Type Description*

**Table 8.17: Definition of LogEntryType**

<span id="page-32-1"></span>**[SWS\_UCM\_00042] LogEntryType table** d [Table](#page-32-3) [8.17](#page-32-3) describes the type LogEntry-

**Table 8.18: Definition of LogType**

<span id="page-32-2"></span>**[SWS\_UCM\_00043] LogType table** d [Table](#page-32-4) [8.18](#page-32-4) describes the type LogType.c

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

LogLevel uint8 The log level of the log

Message String The log message.

AUTOSAR AP Release 18-03

kIdle 0x00 [UCM](#page-5-1) is ready to receive

kReady 0x01 [UCM](#page-5-1) has processed one or

kBusy 0x02 [UCM](#page-5-1) is currently in the

kActivating 0x03 [UCM](#page-5-1) is activating the

0xFF

kReserved 0x04-

type PackageManagerStatusType.c*[\(RS\\_UCM\\_00024,](#page-11-5) [RS\\_UCM\\_00026\)](#page-12-0)*

*Description* Represents the return type of the Activate method.

**Table 8.19: Definition of PackageManagerStatusType**

<span id="page-33-2"></span>**[SWS\_UCM\_00044] PackageManagerStatusType table** d [Table](#page-33-3) [8.19](#page-33-3) describes the

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-33-0"></span>**8.1.13 PackageManagerStatusType**

*Kind* Type *Derived from* uint8

<span id="page-33-1"></span>**8.1.14 ActivateReturnType**

*Kind* Type *Derived from* uint8

34 of 51

<span id="page-33-4"></span>*Name* ActivateReturnType

*Range*

<span id="page-33-3"></span>*Name* PackageManagerStatusType

*Description* Represents the state of [UCM](#page-5-1).

AUTOSAR AP Release 18-03

software packages or start processing if software packages are present.

several packages and waits for additional packages, activation or reversion of processed packages.

middle of processing a Software Package, i.e. a

ProcessSwPackage.

processed packages.

Reserved for future use.

client has called

packages where processed.

performed because previous processing is

performed because of missing dependencies.

Reserved for future use.

permitted in the current

Reserved for future use.

state.

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

invalid.

kSuccess 0x00 Activation successful. kErrorNoProcessedPackages 0x01 Activate failed because no

kErrorDuringActivation 0x02 Activate failed. kErrorNoValidProcessing 0x03 Activate cannot be

*Range*

kMissingDependencies 0x04 Activate cannot be

0xFF

kSuccess 0x00 Cancel successful. kError 0x01 Cancel failed.

kOperationNotPermitted 0x02 The operation is not

0xFF

kReserved 0x05-

tivateReturnType.c*[\(RS\\_UCM\\_00008,](#page-9-4) [RS\\_UCM\\_00021\)](#page-11-6)*

*Description* Represents the return type of the Cancel method.

kReserved 0x03-

**Table 8.21: Definition of CancelReturnType**

<span id="page-34-3"></span>**[SWS\_UCM\_00047] CancelReturnType table** d [Table](#page-34-4) [8.21](#page-34-4) describes the type Can-

— AUTOSAR CONFIDENTIAL —

<span id="page-34-0"></span>**8.1.15 CancelReturnType**

*Kind* Type *Derived from* uint8

*Range*

<span id="page-34-4"></span>*Name* CancelReturnType

celReturnType.c*[\(RS\\_UCM\\_00020\)](#page-11-4)*

*Kind* Type

35 of 51

<span id="page-34-1"></span>**8.1.16 RevertProcessedSwPackagesReturnType**

<span id="page-34-5"></span>*Name* RevertProcessedSwPackagesReturnType

**Table 8.20: Definition of ActivateReturnType**

<span id="page-34-2"></span>**[SWS\_UCM\_00046] ActivateReturnType table** d [Table](#page-33-4) [8.20](#page-33-4) describes the type Ac-

AUTOSAR AP Release 18-03

*Derived from* uint8

*Range*

*[\(RS\\_UCM\\_00018\)](#page-11-2)*

*Range*

<span id="page-35-0"></span>**8.1.17 RollbackReturnType**

*Kind* Type *Derived from* uint8

<span id="page-35-4"></span>*Name* RollbackReturnType

RollbackReturnType.c*[\(RS\\_UCM\\_00008\)](#page-9-4)*

<span id="page-35-5"></span>*Name* GeneralResponseType

<span id="page-35-1"></span>**8.1.18 GeneralResponseType**

*Kind* Type

36 of 51

method.

*Description* Represents the return type of the RevertProcessedSwPackages

kReserved 0x03-

*Description* Represents the return type of the Rollback method.

kReserved 0x03-

**Table 8.22: Definition of RevertProcessedSwPackagesReturnType**

<span id="page-35-3"></span>**[SWS\_UCM\_00048] RevertProcessedSwPackagesReturnType table** d [Ta](#page-34-5)[ble](#page-34-5) [8.22](#page-34-5) describes the type RevertProcessedSwPackagesReturnType.c

kSuccess 0x00 Packages have been

kNothingToRevert 0x01 RevertProcessedSwPackages

kNotAbleToRevertPackages 0x02 RevertProcessedSwPackages

0xFF

kSuccess 0x00 Rollback successful. kNothingToRollback 0x01 Rollback cannot be

0xFF

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

kNotAbleToRollback 0x02 Rollback failed.

**Table 8.23: Definition of RollbackReturnType**

<span id="page-35-2"></span>**[SWS\_UCM\_00049] RollbackReturnType table** d [Table](#page-35-4) [8.23](#page-35-4) describes the type

— AUTOSAR CONFIDENTIAL —

failed.

AUTOSAR AP Release 18-03

reverted successfully.

has been called without prior processing of a Software Package.

Reserved for future use.

performed due to no rollback data available.

Reserved for future use.

occured.

is invalid.

context.

occured.

state.

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

permitted in the current

Reserved for future use.

supported in the current

Reserved for future use.

*Derived from* uint8

*Range*

*Description* General response type used for SetLogLevel.

kReserved 0x05-

*Description* General response type used for SetLogLevel.

kReserved 0x03-

*Kind* ProvidedPort *Interface* PackageManagement

**Table 8.25: Definition of FinishReturnType**

<span id="page-36-3"></span>**[SWS\_UCM\_00051] FinishReturnType table** d [Table](#page-36-4) [8.25](#page-36-4) describes the type Fin-

— AUTOSAR CONFIDENTIAL —

GeneralResponseType.c*[\(RS\\_UCM\\_00015\)](#page-10-5)*

<span id="page-36-0"></span>**8.1.19 FinishReturnType**

*Kind* Type *Derived from* uint8

*Range*

37 of 51

<span id="page-36-4"></span>*Name* FinishReturnType

ishReturnType.c*[\(RS\\_UCM\\_00015\)](#page-10-5)*

<span id="page-36-5"></span>*Name* PackageManagement

<span id="page-36-1"></span>**8.2 Ports and Service Interfaces**

**Table 8.24: Definition of GeneralResponseType**

<span id="page-36-2"></span>**[SWS\_UCM\_00050] GeneralResponseType table** d [Table](#page-35-5) [8.24](#page-35-5) describes the type

kSuccess 0x00 General reject.

kUndefinedError 0x01 A general memory error

0xFF

kOperationNotPermitted 0x02 The operation is not

kSuccess 0x00 Request successful.

kOperationNotPermitted 0x04 The operation is not

0xFF

kGeneralMemoryError 0x02 A general memory error

kTransferIdInvalid 0x03 The transfer ID parameter

kGeneralReject 0x01 General reject.

AUTOSAR AP Release 18-03

*Description* List of installed

*Direction* OUT

*Description* List of

*Direction* OUT

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

SoftwareClusters that are in state kPresent. *Type* SwClusterInfoVectorType

> SoftwareClusters that are in state kAdded, kUpdated or kRemoved.

*Type* SwClusterInfoVectorType

*Description* Provides access to package management.

<span id="page-37-0"></span>**8.2.1 PackageManagement**

<span id="page-37-5"></span>*Name* GetSwClusterInfo

*Parameters* SwInfo

kPresent.

interface GetSwClusterInfo.c*[\(RS\\_UCM\\_00002\)](#page-9-7)*

Software Packages.

<span id="page-37-6"></span>*Name* GetSwClusterChangeInfo

SwInfo

<span id="page-37-1"></span>**8.2.1.1 Methods**

<span id="page-37-4"></span>38 of 51

provided port PortPackageManagement.c*[\(RS\\_UCM\\_00001\)](#page-9-1)*

**Table 8.26: Port - PackageManagement**

<span id="page-37-2"></span>**[SWS\_UCM\_00073] ProvidedPort PackageManagement** d[Table](#page-36-5) [8.26](#page-36-5) describes the

This service interface offers methods for basic package management tasks.

*Description* This method returns a list of SoftwareClusters that are in state

**Table 8.27: Method signature for GetSwClusterInfo**

<span id="page-37-3"></span>**[SWS\_UCM\_00052] PackageManager GetSwClusterInfo** d[Table](#page-37-5) [8.27](#page-37-5) describes the

**Table 8.28: Method signature for GetSwClusterChangeInfo**

— AUTOSAR CONFIDENTIAL —

SoftwareClusters on the adaptive platform. The returned list includes all SoftwareClusters that are to be added, updated or removed. The list of changes is extended in the course of processing

*Description* This method returns a list pending changes to the set of

AUTOSAR AP Release 18-03

*Description* List of Software

*Description* Size (in bytes) of the

*Description* Return value of the

transferred.

method. *Type* TransferStartReturnType

Software Package to be

*Direction* OUT

Package to be transferred to UCM must be provided. UCM will generate

*Type* uint32

*Direction* IN

*Direction* OUT

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

a Transfer ID for subsequent calls to TransferData, TransferExit,

Packages. *Type* SwPackageInfoVectorType

**[SWS\_UCM\_00053] PackageManager GetSwClusterChangeInfo** d[Table](#page-37-6) [8.28](#page-37-6) de-

**Table 8.29: Method signature for GetSwPackages**

<span id="page-38-0"></span>**[SWS\_UCM\_00054] PackageManager GetSwPackages** d[Table](#page-38-2) [8.29](#page-38-2) describes the

**Table 8.30: Method signature for TransferStart**

<span id="page-38-1"></span>**[SWS\_UCM\_00055] PackageManager TransferStart** d[Table](#page-38-3) [8.30](#page-38-3) describes the inter-

— AUTOSAR CONFIDENTIAL —

face TransferStart.c*[\(RS\\_UCM\\_00013,](#page-10-1) [RS\\_UCM\\_00019,](#page-11-0) [RS\\_UCM\\_00025\)](#page-11-1)*

*Description* Block-wise transfer of a Software Package to UCM.

*Description* Start the transfer of a Software Package. The size of the Software

ProcessSwPackage and SetLogLevel.

*Description* This method returns the Software Packages that available in [UCM](#page-5-1)

scribes the interface GetSwClusterChangeInfo.c*[\(RS\\_UCM\\_00011\)](#page-10-4)*

<span id="page-38-2"></span>*Name* GetSwPackages

interface GetSwPackages.c*[\(RS\\_UCM\\_00010\)](#page-10-2)*

size

result

<span id="page-38-4"></span>*Name* TransferData

*Parameters* Packages

<span id="page-38-3"></span>*Name* TransferStart

*Parameters*

39 of 51

AUTOSAR AP Release 18-03

*Description* Transfer ID. *Type* TransferIdType

*Description* Data block of the

*Type* ByteVectorType

*Description* Block counter value of

*Description* Return value of the

*Description* Transfer ID of the

*Type* TransferIdType

*Description* Return value of the

*Direction* IN

*Direction* OUT

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

currently running

request.

method. *Type* TransferExitReturnType

method. *Type* TransferDataReturnType

*Direction* IN

*Direction* IN

*Direction* IN

*Direction* OUT

**Table 8.31: Method signature for TransferData**

<span id="page-39-1"></span>**[SWS\_UCM\_00056] PackageManager TransferData** d[Table](#page-38-4) [8.31](#page-38-4) describes the interface TransferData.c*[\(RS\\_UCM\\_00013,](#page-10-1) [RS\\_UCM\\_00014,](#page-10-6) [RS\\_UCM\\_00019,](#page-11-0)*

**Table 8.32: Method signature for TransferExit**

<span id="page-39-0"></span>**[SWS\_UCM\_00057] PackageManager TransferExit** d[Table](#page-39-2) [8.32](#page-39-2) describes the interface TransferExit.c*[\(RS\\_UCM\\_00006,](#page-9-8) [RS\\_UCM\\_00012,](#page-10-7) [RS\\_UCM\\_00013,](#page-10-1)*

— AUTOSAR CONFIDENTIAL —

*[RS\\_UCM\\_00014,](#page-10-6) [RS\\_UCM\\_00016,](#page-10-3) [RS\\_UCM\\_00019,](#page-11-0) [RS\\_UCM\\_00025\)](#page-11-1)*

*Description* Delete a transferred Software Package.

*Description* Finish the transfer of a Software Package to UCM.

*Type* uint32

id

*Parameters*

*[RS\\_UCM\\_00025\)](#page-11-1)*

*Parameters*

40 of 51

<span id="page-39-2"></span>*Name* TransferExit

id

result

<span id="page-39-3"></span>*Name* DeleteTransfer

data

result

blockCounter

AUTOSAR AP Release 18-03

Software Package.

the current block.

request.

method. *Type* GeneralResponseType

*Description* Transfer ID of the

id

result

terface DeleteTransfer.c*[\(RS\\_UCM\\_00015\)](#page-10-5)*

<span id="page-40-3"></span>*Name* ProcessSwPackage

id

result

<span id="page-40-4"></span>*Name* RevertProcessedSwPackages

*Parameters* result

<span id="page-40-2"></span>41 of 51

*Parameters*

*Parameters*

*Type* TransferIdType

*Description* Return value of the

*Description* The Transfer ID of this

*Description* Result of the processing request.

*Description* The result of the Revert-

call. *Type* RevertProcessedSw

ProcessedSwPackages

PackagesReturnType

ReturnType

*Type* ProcessSwPackage

*Type* TransferIdType

*Direction* IN

*Direction* OUT

*Direction* OUT

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Software Package.

*Direction* IN

*Direction* OUT

**Table 8.33: Method signature for DeleteTransfer**

<span id="page-40-1"></span>**[SWS\_UCM\_00058] PackageManager DeleteTransfer** d[Table](#page-39-3) [8.33](#page-39-3) describes the in-

**Table 8.34: Method signature for ProcessSwPackage**

<span id="page-40-0"></span>**[SWS\_UCM\_00059] PackageManager ProcessSwPackage** d[Table](#page-40-3) [8.34](#page-40-3) describes the interface ProcessSwPackage.c*[\(RS\\_UCM\\_00001,](#page-9-1) [RS\\_UCM\\_00003,](#page-9-5)*

*Description* Revert the changes done by processing (ProcessSwPackage) of one or

**Table 8.35: Method signature for RevertProcessedSwPackages**

— AUTOSAR CONFIDENTIAL —

*[RS\\_UCM\\_00004,](#page-9-2) [RS\\_UCM\\_00016,](#page-10-3) [RS\\_UCM\\_00018,](#page-11-2) [RS\\_UCM\\_00026\)](#page-12-0)*

several software packages.

*Description* Process a previously transferred Software Package.

AUTOSAR AP Release 18-03

currently running

*Description* The Transfer ID of the

*Description* The progress of the

*Type* TransferIdType

*Direction* IN

*Type* uint8

*Direction* OUT

*Direction* IN

*Direction* OUT

*Direction* OUT

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Description* The Transfer ID. *Type* TransferIdType

*Description* Result of the cancel

*Type* CancelReturnType

request.

*Description* The result of the rollback operation.

*Type* RollbackReturnType

**[SWS\_UCM\_00060] PackageManager RevertProcessedSwPackages** d[Table](#page-40-4) [8.35](#page-40-4)

**Table 8.36: Method signature for GetSwProcessProgress**

<span id="page-41-1"></span>**[SWS\_UCM\_00061] PackageManager GetSwProcessProgress** d[Table](#page-41-2) [8.36](#page-41-2) de-

**Table 8.37: Method signature for Cancel**

<span id="page-41-0"></span>**[SWS\_UCM\_00062] PackageManager Cancel** d[Table](#page-41-3) [8.37](#page-41-3) describes the interface

*Description* Rollback the system to the state before the packages were processed.

**Table 8.38: Method signature for Rollback**

— AUTOSAR CONFIDENTIAL —

*Description* This method aborts an ongoing processing of a Software Package.

scribes the interface GetSwProcessProgress.c*[\(RS\\_UCM\\_00023\)](#page-11-3)*

describes the interface RevertProcessedSwPackages.c*[\(RS\\_UCM\\_00018\)](#page-11-2)*

*Description* Get the progress (0 - 100%) of the currently processed Software

<span id="page-41-2"></span>*Name* GetSwProcessProgress

id

*Parameters*

<span id="page-41-3"></span>*Name* Cancel

Cancel.c*[\(RS\\_UCM\\_00020\)](#page-11-4)*

<span id="page-41-4"></span>*Name* Rollback

*Parameters* result

42 of 51

*Parameters*

id

result

Package.

progress

AUTOSAR AP Release 18-03

Software Package.

current package

"'No information available"'

processing (0% - 100%). 0x00 ... 0x64, 0xFF for

*Description* The result of the activate call. *Type* ActivateReturnType

*Description* The result of the finish call.

*Type* FinishReturnType

*Description* The Transfer ID. *Type* TransferIdType

*Type* LogLevelType

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Description* The new log level to be used.

*Direction* IN

*Direction* IN

*Direction* OUT

*Direction* OUT

<span id="page-42-0"></span>**[SWS\_UCM\_00063] PackageManager Rollback** d[Table](#page-41-4) [8.38](#page-41-4) describes the interface

**Table 8.39: Method signature for Activate**

<span id="page-42-1"></span>**[SWS\_UCM\_00064] PackageManager Activate** d[Table](#page-42-4) [8.39](#page-42-4) describes the interface

*Description* This method finishes the processing for the current set of processed

including the sources of the Software Packages.

**Table 8.40: Method signature for Finish**

<span id="page-42-2"></span>**[SWS\_UCM\_00065] PackageManager Finish** d[Table](#page-42-5) [8.40](#page-42-5) describes the interface

**Table 8.41: Method signature for SetLogLevel**

<span id="page-42-3"></span>**[SWS\_UCM\_00066] PackageManager** d[Table](#page-42-6) [8.41](#page-42-6) describes the interface Set-

— AUTOSAR CONFIDENTIAL —

*Description* Getter method to poll for the log messages of the current Session.

*Description* This method sets the log level for the internal logging of the update

Software Packages. It does a cleanup of all data of the processing

*Description* This method activates the processed components.

Activate.c*[\(RS\\_UCM\\_00008,](#page-9-4) [RS\\_UCM\\_00021\)](#page-11-6)*

Rollback.c*[\(RS\\_UCM\\_00008\)](#page-9-4)*

<span id="page-42-4"></span>*Name* Activate

*Parameters* result

<span id="page-42-5"></span>*Name* Finish

*Parameters* result

Finish.c*[\(RS\\_UCM\\_00015\)](#page-10-5)*

*Parameters*

<span id="page-42-6"></span>*Name* SetLogLevel

LogLevel.c*[\(RS\\_UCM\\_00022\)](#page-11-7)*

<span id="page-42-7"></span>*Name* GetLog

43 of 51

process.

logLevel

id

AUTOSAR AP Release 18-03

*Description* The Transfer ID. *Type* TransferIdType

*Description* The log messages.

*Direction* IN

*Type* LogType

*Direction* OUT

**Table 8.42: Method signature for GetLog**

<span id="page-43-2"></span>**[SWS\_UCM\_00067] PackageManager GetLog** d[Table](#page-42-7) [8.42](#page-42-7) describes the interface

**Table 8.43: Field properties for CurrentStatus**

<span id="page-43-1"></span>**[SWS\_UCM\_00068] Field CurrentStatus** d[Table](#page-43-3) [8.43](#page-43-3) describes the field Cur-

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

id

log

GetLog.c*[\(RS\\_UCM\\_00022\)](#page-11-7)*

*HasGetter* yes *HasSetter* no *HasNotifier* yes

rentStatus.c*[\(RS\\_UCM\\_00018\)](#page-11-2)*

<span id="page-43-3"></span>*Name* CurrentStatus

*Description* The current status of [UCM](#page-5-1). *Type* PackageManagerStatusType

<span id="page-43-0"></span>**8.2.1.2 Fields**

44 of 51

*Parameters*

AUTOSAR AP Release 18-03

<span id="page-44-0"></span>**9 Sequence diagrams**

Diagnostic Application (OEM specific)

<span id="page-44-1"></span>**9.1 Update process**

**sd Update**

**ref**

**ref**

**ref**

45 of 51

AUTOSAR AP Release 18-03

«ServiceProvider» :UCM

**Data transmission**

**Processing**

**Activation**

**Figure 9.1: Sequence diagram showing the update process**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

«ServiceProvider» :UCM

<span id="page-45-0"></span>**9.2 Data transmission**

Diagnostic Application (OEM specific)

**loop for each sw-package**

**opt** 

46 of 51

**loop for each segment of a sw-package**

:GeneralResponseType

SetLogLevel(TransferId, LogLevel): GeneralResponseType

TransferStart(uint32): TransferStartReturnType :TransferStartReturnType

:TransferExitReturnType

**Figure 9.2: Sequence diagram showing the data transmission**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

TransferExit(TransferId): TransferExitReturnType

TransferData(TransferId, ByteVectorType, uint32): TransferDataReturnType

:TransferDataReturnType

**sd Data transmission**

AUTOSAR AP Release 18-03

storeData (byteVector)

checkTransferredPackage()

47 of 51

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-46-0"></span>AUTOSAR AP Release 18-03

:SwInfoVectorType

GetPackagesToProcess(SwInfoName): SwInfoVectorType

:ProcessSwPackageReturnType

ProcessSwPackage(TransferId): ProcessSwPackageReturnType

CurrentStatus= :BUSY

GetProcessProgress(TransferId): uint8, ProcessingStatusType

:progress = 100, SUCCESS

**Figure 9.3: Sequence diagram showing the package processing**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

CurrentStatus= :READY

GetProcessProgress(TransferId): uint8, ProcessingStatusType

:progress, ProcessingStatusType

CurrentStatus= :IDLE

Subscribe(CurrentStatus)

SetLogLevel(TransferId, LogLevel): GeneralResponseType

:GeneralResponseType

**9.3 Package processing**

Diagnostic Application (OEM specific)

**sd Processing**

**opt** 

**opt** 

**opt continously**

48 of 51

AUTOSAR AP Release 18-03

«ServiceProvider» :UCM

«ServiceProvider» :UCM

<span id="page-48-0"></span>**9.4 Activation**

Diagnostic Application (OEM specific)

<span id="page-48-2"></span>**A.1 Overview**

49 of 51

CurrentStatus= :ACTIVATING

Finish(): FinishReturnType

:FinishReturnType

might depend e.g. on the used Operating System.

**Figure 9.4: Sequence diagram showing the activation process**

<span id="page-48-1"></span>**A Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document. In addition, the standardized public interfaces which are accessible by user space applications

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

(see chapter [8\)](#page-24-0) can also be used for interaction between Functional Clusters.

provider. Additional interfaces, parameters and return values can be added.

:ActivateReturnType

:READY

Subscribe(CurrentStatus)

Activate(): ActivateReturnType

**sd Activation**

AUTOSAR AP Release 18-03

restartInstalledSoftwareIfNeeded()

swapPartitionsAndSynchronizeThem()

checkPackageDependencies()

<span id="page-49-0"></span>**A.2 Interfaces Tables**

<span id="page-49-1"></span>**A.2.1 Interfaces to Execution Management**

*Target* Execution Management

**Functionality** Request to stop a process

**Return value** Operation succeeded

*Target* Execution Management

**Functionality** Request to start a process

**Return value** Operation succeeded

to decrypt encrypted update data.

50 of 51

<span id="page-49-2"></span>**A.2.2 Interfaces to Adaptive Crypto Interface**

*Name proposal* \*StartProcess\*

**Parameters (inout)** None **Parameters (out)** None

*Name proposal* \*StopProcess\*

**Parameters (inout)** None **Parameters (out)** None

As described in chapter [5](#page-8-0) UCM uses interfaces to Execution Management [\[2\]](#page-6-4) to modify

Name Description Requirements

uration Management.

Name Description Requirements

uration Management.

be started.

general error process could not be started

UCM uses Crypto Interface for Adaptive Platform [\[8\]](#page-6-10) to verify package signatures and

— AUTOSAR CONFIDENTIAL —

**Table A.2: Process Start Request**

Start a specific process on the request from the Update and Config-

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

be stopped.

general error process could not be stopped

**Table A.1: Process Stop Request**

Stop a specific process on the request from the Update and Config-

machine state. Please refer to this document for definition of the used interfaces.

In addition to the interfaces provided in [\[2\]](#page-6-4), the following functions are required.

**Parameters (in)** process identifier Unique identifier of the process to

**Parameters (in)** process identifier Unique identifier of the process to

AUTOSAR AP Release 18-03

<span id="page-50-0"></span>**A.2.3 Interfaces to Identity and Access Management**

quests.

51 of 51

UCM uses Identity and Access Management [\[9\]](#page-6-11) to validate the authorization of re-

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

AUTOSAR AP Release 18-03