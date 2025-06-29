Configuration Management

• Introduced suspend and resume

• Introduced standardized trace points

• Split document with RS Vehicle Update And Configuration Management

• Updated tracing to RS\_SAF document

• Renamed to RS\_UpdateAnd-ConfigurationManagement

• Added UCM Master concept

• Minor explanation improvements

• Added traceability to RS SAFETY

• Changed Document Status from Final to

requirement

requirement

document

published

5

1 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

• Spelling fixes

requirements

**Document Title** Requirements on Update and

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 887

Management

• Requirements on Operating System

• Requirements on Software Updates

• Requirements on Version Reporting

• Requirements on Data Transfer

• Requirements on Validation

• Requirement on Security

• Requirement on History

4

2 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

updates

• Initial release

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2018-10-31 18-10

2017-03-29 18-03

2017-10-27 17-10

Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Management

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-6-0) 7

[4 Constraints and assumptions](#page-7-0) 8

[5 Requirements Specification](#page-8-0) 9

[6 Requirements Tracing](#page-24-0) 25

[7 References](#page-25-0) 26

[A Appendix](#page-26-0) 27

[B Change history of AUTOSAR traceable items](#page-27-0) 28

[lease R23-11](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [B.1.1 Added Requirements in R23-11](#page-27-2) . . . . . . . . . . . . . . . . . 28 [B.1.2 Changed Requirements in R23-11](#page-27-3) . . . . . . . . . . . . . . . . 28 [B.1.3 Deleted Requirements in R23-11](#page-27-4) . . . . . . . . . . . . . . . . . 28

[lease R24-11](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [B.2.1 Added Requirements in R24-11](#page-28-1) . . . . . . . . . . . . . . . . . 29 [B.2.2 Changed Requirements in R24-11](#page-28-2) . . . . . . . . . . . . . . . . 29 [B.2.3 Deleted Requirements in R24-11](#page-28-3) . . . . . . . . . . . . . . . . . 29

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-27-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-28-0)

4 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

[5.1 Functional Overview](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.2 Functional Requirements](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2.1 Functional Cluster initialization](#page-9-1) . . . . . . . . . . . . . . . . . . 10 [5.2.2 Versions reporting](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2.3 Data management](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.2.4 Data transfer](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2.5 Software updates](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2.6 History, progress and status](#page-19-0) . . . . . . . . . . . . . . . . . . . 20 [5.2.7 Validation](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.2.8 Standardization of Log and Trace Messages](#page-23-0) . . . . . . . . . . 24

**Contents**

Management

This document specifies requirements of the AUTOSAR Adaptive Platform on the Update and Configuration Management ([UCM](#page-6-1)). The motivation of [UCM](#page-6-1) is to provide a standardized way to install, update and uninstall software on the adaptive platform safely

5 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

<span id="page-4-0"></span>**1 Scope of Document**

and securely.

Management

<span id="page-5-0"></span>**2 Conventions to be used**

([\[1\]](#page-25-1)).

Traceability ([\[1\]](#page-25-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

6 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

Management

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

that are not included in the AUTOSAR TR Glossary.

<span id="page-6-1"></span>UCM Update and Configuration Management

**Abbreviation / Acronym: Description:**

And to refer to the correct document.

**Term Description:**

<span id="page-6-10"></span><span id="page-6-9"></span><span id="page-6-8"></span><span id="page-6-5"></span><span id="page-6-4"></span><span id="page-6-3"></span><span id="page-6-2"></span>Adaptive Application see AUTOSAR TR Glossary AUTOSAR Adaptive Platform see AUTOSAR TR Glossary Functional Cluster see AUTOSAR TR Glossary Service see AUTOSAR TR Glossary Electronic Control Unit see AUTOSAR TR Glossary Machine see AUTOSAR TR Glossary Manifest see AUTOSAR TR Glossary Software Package see AUTOSAR TR Glossary Software Cluster see AUTOSAR TR Glossary Vehicle Package see AUTOSAR TR Glossary

The glossary below includes acronyms and abbreviations relevant to the [UCM](#page-6-1) module

<span id="page-6-7"></span>UCM Master UCM Master is distributing packages and coordinating an update

<span id="page-6-6"></span>Platform Health Manager The Platform Health Manager functional cluster performs health

**Table 3.1: Acronyms and Abbreviations**

Below acronyms and abbreviations relevant for this document are included in the AUTOSAR TR Glossary. This is to avoid duplicate definition of the technical term.

**Table 3.2: Reference to Technical Terms**

7 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

monitoring on the AUTOSAR Adaptive Platform

campaign in a vehicle

Backend Backend is a server hosting Software Packages

Management

<span id="page-7-0"></span>**4 Constraints and assumptions**

inclusion in a future release of this document.

evolve in future releases.

This chapter lists known limitations of [UCM](#page-6-1) in terms of unimplemented requirements. The intent is to provide an indication how the [AUTOSAR Adaptive Platform](#page-6-2) will

The functionality described above is subject to modification and will be considered for

8 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

Management

<span id="page-8-0"></span>**5 Requirements Specification**

<span id="page-8-1"></span>**5.1 Functional Overview**

• Installation of new software:

**–** Install software

**–** Update software

**–** Remove software

AUTOSAR\_RS\_UpdateAndConfigurationManagement.

document includes requirements on the following functionalities:

**–** Install persistent data for the software

**–** Update persistent data for the software

**–** Remove data created by the software

• Providing information of installed software:

**–** Names of installed software

**–** Versions of installed software

**–** Software dependency check

• Security and safety of the update process

**–** Authenticity and integrity validation

**–** Recovery of software after failure during update process

9 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

• Update of already installed software:

• Uninstallation of installed software:

This chapter describes all requirements driving the work to define the

One of the declared goals of [AUTOSAR Adaptive Platform](#page-6-2) is the ability to flexibly update the software and its configuration through local ("tester-based") or remote ("over-the-air") updates. UCM provides services for updating the software and its configuration running on [AUTOSAR Adaptive Platform](#page-6-2). [UCM](#page-6-1) is responsible for updates of [Adaptive Applications](#page-6-3) and changes to the [AUTOSAR Adaptive](#page-6-2) [Platform](#page-6-2) itself, including all functional clusters and the underlying OS. Therefore this

Management

<span id="page-9-0"></span>**5.2 Functional Requirements**

<span id="page-9-1"></span>**5.2.1 Functional Cluster initialization**

*Use Case:* Startup of functional cluster

–

*Description:* [UCM](#page-6-1) shall be intialized before starting to provide any services.

Calling APIs from uninitialized Functional Clusters that depend on prior

<span id="page-9-3"></span>**[RS\_UCM\_00002] [UCM](#page-6-1) shall support reporting version information for an**

*Description:* The [UCM](#page-6-1) shall provide functionality to retrieve version information describing the software installed on [AUTOSAR Adaptive Platform](#page-6-2). *Rationale:* [AUTOSAR Adaptive Platform](#page-6-2) shall support keeping software up-to-date

10 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

*Use Case:* Retrieve version information of the installed software to determine which software needs to be installed, updated or removed.

initialization cannot be performed properly and may lead to undefined behavior. Therefore the API is only offered after internal initialization is completed.

<span id="page-9-4"></span>**[RS\_UCM\_00044] [UCM](#page-6-1) Initialization** *Upstream requirements:* [RS\\_Main\\_00514](#page-24-1)

d

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* –

<span id="page-9-2"></span>**5.2.2 Versions reporting**

*Dependencies:* –

*Supporting Material:*

**[AUTOSAR Adaptive Platform](#page-6-2)**

–

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503](#page-24-3)

through vehicle's lifecycle.

Management

<span id="page-10-0"></span>**[RS\_UCM\_00010] [UCM](#page-6-1) shall support reporting of [Software Packages](#page-6-4) down-**

software downloaded, but not activated on [AUTOSAR Adaptive Platform](#page-6-2)

downloaded and which has been already downloaded and can now be installed.

reporting changes that are intended to be introduced to software configuration.

[AUTOSAR Adaptive Platform](#page-6-2) shall support retrieving information which changes shall be activated when update sequence goes through activation

*Description:* The [UCM](#page-6-1) shall provide functionality to retrieve information describing the

*Rationale:* [AUTOSAR Adaptive Platform](#page-6-2) shall support downloading data and continuing it after re-establishing a lost connection.

*Use Case:* Retrieve list of downloaded packages to know which data still needs to be

<span id="page-10-1"></span>**[RS\_UCM\_00011][UCM](#page-6-1) shall support reporting software versions which have been**

*Description:* After processing one or several [Software Packages](#page-6-4), [UCM](#page-6-1) shall support

*Use Case:* Retrieve list of installed software in order to check that all intended software have been installed and are ready for activation.

11 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

**installed and will be activated when new versions are activated**

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503](#page-24-3)

phase.

–

**loaded for [AUTOSAR Adaptive Platform](#page-6-2)**

d

c

d

c

*Dependencies:* –

–

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503](#page-24-3)

Management

<span id="page-11-1"></span>**[RS\_UCM\_00013] [UCM](#page-6-1) shall check that it has enough resources to receive, pro-**

*Rationale:* [AUTOSAR Adaptive Platform](#page-6-2) shall protect itself from resource starvation.

*Use Case:* Deny further transfers if no more resources for additional clients are available.

<span id="page-11-2"></span>**[RS\_UCM\_00014] [UCM](#page-6-1) shall check that correct amount of data has been trans-**

*Rationale:* [UCM](#page-6-1) shall make sure complete [Software Package](#page-6-4) was transferred.

*Use Case:* [UCM](#page-6-1) shall assure that same amount of data has been transferred as was

12 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

reserved in the downloaded request.

[UCM](#page-6-1) shall verify if the size of the received data is the same as the allocated amount stated in the download request in order to ensure the download was

[UCM](#page-6-1) shall assure that it has enough resources to receive, process and store the [Software Package](#page-6-4) and associated data. Resources may be for example memory, CPU time or network sockets. The resource check only covers the installation process. It is the responsibility of the integrator creating the [Software Package](#page-6-4) to ensure enough resources for actual execution are available on the [AUTOSAR Adaptive Platform](#page-6-2) (e.g. RAM, CPU time).

**cess and store the [Software Package](#page-6-4) and associated data**

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503](#page-24-3)

<span id="page-11-0"></span>**5.2.3 Data management**

d

c

d

c

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

–

**ferred for the [Software Package](#page-6-4)**

*Dependencies:* [\[RS\\_UCM\\_00013\]](#page-11-1)

–

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503](#page-24-3)

successful

*Status:* DRAFT

Management

<span id="page-12-2"></span>**[RS\_UCM\_00015] [UCM](#page-6-1) shall remove all unneeded data after [Software Package](#page-6-4)**

*Description:* [UCM](#page-6-1) shall remove all unneeded data such as logs, possible backups after [Software Package](#page-6-4) processing has finished

*Rationale:* [UCM](#page-6-1) shall make sure all unneeded resources are freed after [Software](#page-6-4)

<span id="page-12-1"></span>**[RS\_UCM\_00025] [UCM](#page-6-1) shall support receiving of [Software Package](#page-6-4) data**

*Use Case:* Receive [Software Package](#page-6-4)(s) from a DSA(Diagnostic Service

13 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

*Description:* [UCM](#page-6-1) shall receive the [Software Package](#page-6-4) from a Client

At the end of update process [UCM](#page-6-1) shall remove log files, stored backups for [Software Package](#page-6-4) and other temporary items created during update

[AUTOSAR Adaptive Platform](#page-6-2) shall support receiving updates using the ara::com service interface only. Therefore no local, e.g. file-based transfer shall

[Package](#page-6-4) processing has finished.

**processing has finished**

*Dependencies:* –

<span id="page-12-0"></span>**5.2.4 Data transfer**

*Use Case:*

*Supporting Material:*

d

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503](#page-24-3)

process.

–

*Upstream requirements:* [RS\\_Main\\_00503](#page-24-3)

be used.

–

Application).

Management

<span id="page-13-2"></span>**[RS\_UCM\_00019] UCM shall support simultaneous transfers multiple [Software](#page-6-4)**

*Description:* [UCM](#page-6-1) shall support simultaneous transfers of multiple [Software Packages](#page-6-4)

<span id="page-13-1"></span>**[RS\_UCM\_00001] [UCM](#page-6-1) shall support installing new software on [AUTOSAR Adap-](#page-6-2)**

*Description:* The [UCM](#page-6-1) shall provide functionality to install new software on the [AUTOSAR](#page-6-2)

*Rationale:* [AUTOSAR Adaptive Platform](#page-6-2) shall support keeping software up-to-date and to introduce new features through out vehicles life cycle.

14 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

Introduce new functionality with new Adaptive Application or replace old functionality by replacing old Adaptive Application with new Adaptive

*Use Case:* Receive Software Package(s) from a DSA(Diagnostic Service

[AUTOSAR Adaptive Platform](#page-6-2) shall support multiple update sources. Therefore several clients shall be able to transfer [Software Packages](#page-6-4) to

**[Packages](#page-6-4)**

*Rationale:*

*Supporting Material:*

d

c

d

c

*Upstream requirements:* [RS\\_Main\\_00503](#page-24-3)

*Dependencies:* [\[RS\\_UCM\\_00025\]](#page-12-1)

–

<span id="page-13-0"></span>**5.2.5 Software updates**

*Status:* DRAFT

**[tive Platform](#page-6-2)**

*Dependencies:* –

*Use Case:*

*Supporting Material:*

[UCM](#page-6-1) simultaneously.

Application).

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503](#page-24-3)

[Adaptive Platform](#page-6-2).

Application.

–

Management

<span id="page-14-1"></span>**[RS\_UCM\_00028] [UCM](#page-6-1) shall support updating Functional Clusters**

[Adaptive Platform](#page-6-2) software.

*Description:* The [UCM](#page-6-1) shall provide functionality to update the [AUTOSAR Adaptive](#page-6-2)

*Use Case:* Updating the [AUTOSAR Adaptive Platform](#page-6-2) with latest features and fixes.

<span id="page-14-2"></span>**[RS\_UCM\_00029] UCM shall support updating the underlying Operating System**

*Description:* The [UCM](#page-6-1) shall provide functionality to update the Operating System hosting the

fixes and new features through out the life-cycle of the vehicle

<span id="page-14-0"></span>**[RS\_UCM\_00003][UCM](#page-6-1) shall support updating installed software on Adaptive Plat-**

*Description:* [UCM](#page-6-1) shall provide functionality to update already installed software.

*Rationale:* [AUTOSAR Adaptive Platform](#page-6-2) shall support keeping software up-to-date

5

15 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

[AUTOSAR Adaptive Platform](#page-6-2) shall provide support for updating the entire vehicle software, including the Operating System under hosting the [AUTOSAR](#page-6-2) [Adaptive Platform](#page-6-2), in order to enable updating Operating System with

[AUTOSAR Adaptive Platform](#page-6-2) shall support keeping the [AUTOSAR](#page-6-2) [Adaptive Platform](#page-6-2) up-to-date and to introduce fixes to the [AUTOSAR](#page-6-2)

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503](#page-24-3)

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503](#page-24-3)

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503](#page-24-3)

through vehicle's life cycle.

[AUTOSAR Adaptive Platform](#page-6-2).

*Use Case:* Over-the-air updates including Operating System updates.

[Platform](#page-6-2).

–

*Status:* DRAFT

–

*Status:* DRAFT

*Status:* DRAFT

d

c

d

c

d

**form**

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

Management

4

<span id="page-15-0"></span>**[RS\_UCM\_00020] [UCM](#page-6-1) shall support cancellation of an update or install operation**

*Rationale:* [AUTOSAR Adaptive Platform](#page-6-2) shall support cancel of an update on user

*Use Case:* User can request cancellation of an operation if the installation or update is

<span id="page-15-1"></span>**[RS\_UCM\_00026] [UCM](#page-6-1) shall process installation of new [Software Packages](#page-6-4),**

[UCM](#page-6-1) shall process installation of new software, updates and removal of [Software Packages](#page-6-4) sequentially, only one [Software Package](#page-6-4) can be

[AUTOSAR Adaptive Platform](#page-6-2) shall support safe installation of Software Packages, therefore it shall not be possible to apply several modifications to

[Software Packages](#page-6-4) are transferred by multiple clients. One client starts installing, the other has to wait until installation is finished to install packages

16 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

*Use Case:* Update an application to achieve updated or fixed functionality.

*Description:* [UCM](#page-6-1) shall support cancellation of an update or install operation

**updates and removal of existing Software Packages sequentially**

installed software simultaneously.

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503](#page-24-3)

processed in time.

transferred by it.

–

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503](#page-24-3)

request.

unwanted.

–

*Supporting Material:*

c

d

c

d

Management

<span id="page-16-1"></span>**[RS\_UCM\_00004] [UCM](#page-6-1) shall support uninstalling software on [AUTOSAR Adap-](#page-6-2)**

*Description:* The [UCM](#page-6-1) shall provide functionality to uninstall already installed software.

*Rationale:* [AUTOSAR Adaptive Platform](#page-6-2) shall support removing unwanted, outdated

*Use Case:* Uninstall an application which will be replaced with other installed application or

<span id="page-16-2"></span>**[RS\_UCM\_00005] [UCM](#page-6-1) shall make sure that persistent data owned by uninstalled**

*Description:* The [UCM](#page-6-1) shall make sure that also persistent data is deleted with uninstalled

*Use Case:* Make sure install and uninstall cycle do not leave unused data and does not

<span id="page-16-0"></span>**[RS\_UCM\_00021] [UCM](#page-6-1) shall support atomic activation of installed or updated**

*Description:* [UCM](#page-6-1) shall support atomic activation of installed or updated [Software](#page-6-5)

*Rationale:* [UCM](#page-6-1) shall apply the modifications to NVM in an inactive memory area and atomically switch when the modifications are finished. 5

17 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

*Rationale:* Make sure the uninstall process does not leave unused data.

**[tive Platform](#page-6-2)**

*Dependencies:* –

**software is deleted**

*Dependencies:* –

**[Software Clusters](#page-6-5)**

*Status:* DRAFT

*Supporting Material:*

*Status:* DRAFT

*Supporting Material:*

d

c

d

c

d

*Status:* DRAFT

–

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503](#page-24-3)

or malfunctioning software.

which is not needed anymore.

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503](#page-24-3)

cause memory issues.

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503](#page-24-3)

[Clusters](#page-6-5)

software.

–

Management

4

<span id="page-17-0"></span>**[RS\_UCM\_00008] [UCM](#page-6-1) shall support a recovery mechanism in case of failed acti-**

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503,](#page-24-3) [RS\\_Main\\_00011,](#page-24-4) [RS\\_SAF\\_10027](#page-24-5)

*Description:* [UCM](#page-6-1) shall assure that, in case of failed update process, the system will recover to the state it was before the update process started.

*Rationale:* A failed update shall not result in a loss of desired functionality of the [AUTOSAR](#page-6-2)

*Use Case:* After a failed remote update the [AUTOSAR Adaptive Platform](#page-6-2) recovers to

<span id="page-17-1"></span>**[RS\_UCM\_00018] [UCM](#page-6-1) shall announce when an application has been installed,**

*Description:* [UCM](#page-6-1) shall make information available for other Functional Clusters that software

18 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

[UCM](#page-6-1) shall provide information of installed or updated application for Functional Clusters which subscribed to this information. E.g. Execution Manager to manage start of the application or for Health Manager to monitor the

*Rationale:* Several Functional Clusters need to be constantly aware of current software

features or configurations have been changed

*Dependencies:* –

*Supporting Material:*

c

d

c

d

c

**vation**

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

–

**updated or uninstalled**

*Use Case:* Install or update [Software Clusters](#page-6-5)

[Adaptive Platform](#page-6-2).

the previous system state.

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503](#page-24-3)

configuration has changed

functionality of the application.

–

*Status:* DRAFT

*Dependencies:* [\[RS\\_UCM\\_00021\]](#page-16-0)

–

Management

<span id="page-18-0"></span>**[RS\_UCM\_00027] [UCM](#page-6-1) shall be able to safely recover from unexpected interrup-**

*Rationale:* [UCM](#page-6-1) shall make sure that software should not be started up into inconsistent

<span id="page-18-1"></span>**[RS\_UCM\_00031] [UCM](#page-6-1) shall prevent installation of arbitrary previous version of**

*Rationale:* [UCM](#page-6-1) shall prevent installation of a version containing vulnerabilities which would

*Use Case:* An attacker could explore security vulnerabilities in the older version to hack the

19 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

At startup, [UCM](#page-6-1) shall be able to identify if some action was interrupted and exited in an uncontrolled way and needs to be reverted or finished to return the

After unexpected reset or crash [UCM](#page-6-1) shall identify that there was an interruption while an action was on going and [UCM](#page-6-1) shall handle this by reverting or by

[UCM](#page-6-1) shall check that the version of the provided [Software Package](#page-6-4) is not older, than the one that has been installed previously and prevent any attempt

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503,](#page-24-3) [RS\\_SAF\\_10027](#page-24-5)

software into the previous state

finishing the unfinished action.

and not updatable state

**an Adaptive Application or the Adaptive Platform**

allow security exploitation.

[AUTOSAR Adaptive Platform](#page-6-2).

**tion.**

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00150](#page-24-2)

–

to install it.

d

c

d

c

*Status:* DRAFT

Management

<span id="page-19-2"></span>**[RS\_UCM\_00047] [UCM](#page-6-1) Support for Update Suspend and Resume.**

*Description:* The [UCM](#page-6-1) shall provide functionality to suspend and resume ongoing processes

<span id="page-19-1"></span>**[RS\_UCM\_00023] [UCM](#page-6-1) shall provide an interface to read progress of the update**

*Use Case:* Provide progress information in order to indicate to the user of the off-board tester that ongoing update is alive and progressing.

take to complete the operation and if an error occurs.

20 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

During a [UCM](#page-6-1) operation the user would like to have an idea of how long will it

*Description:* [UCM](#page-6-1) shall provide an interface to read progress of the update

When processing of a big package or having long cleaning up, there is a high chance that there is a need to suspend due to shutdown of Machine or switch to a specific state or driving mode that forbids background processing due to

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503](#page-24-3)

during an update.

safety considerations.

–

<span id="page-19-0"></span>**5.2.6 History, progress and status**

*Upstream requirements:* [RS\\_Main\\_00150](#page-24-2)

*Rationale:* Make the information available to user

*Status:* DRAFT

*Dependencies:* –

*Supporting Material:*

*Status:* DRAFT

d

c

d

c

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

Management

<span id="page-20-2"></span>**[RS\_UCM\_00024] [UCM](#page-6-1) shall provide an interface to read the state of [UCM](#page-6-1)**

*Rationale:* [UCM](#page-6-1) shall provide its state to clients which can then react on changing states.

*Use Case:* One client is installing packages, another client has to wait until the state allows

<span id="page-20-1"></span>**[RS\_UCM\_00032] [UCM](#page-6-1) shall provide an interface to return [UCM](#page-6-1)'s action history**

*Rationale:* [UCM](#page-6-1) shall provide its action history to help [AUTOSAR Adaptive Platform](#page-6-2)

*Use Case:* In order to investigate the lifecycle of the Adaptive Platform an interface for extracting [UCM](#page-6-1)'s action history has to be provided.

*Description:* The [UCM](#page-6-1) production errors shall be reported to diagnostic manager *Rationale:* Production errors are reported to user and used for diagnostic purpose

21 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

*Description:* [UCM](#page-6-1) shall provide an interface to return [UCM](#page-6-1)'s action history.

*Description:* [UCM](#page-6-1) shall provide an interface to read the status of [UCM](#page-6-1)

the next operation.

*Status:* DRAFT

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

d

c

d

c

d

c

*Upstream requirements:* [RS\\_Main\\_00503](#page-24-3)

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00150](#page-24-2)

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00011](#page-24-4)

–

troubleshooting.

<span id="page-20-0"></span>**[RS\_UCM\_00045] [UCM](#page-6-1) shall report production errors**

*Use Case:* Report production errors like failing rollback

Management

<span id="page-21-1"></span>**[RS\_UCM\_00006] [UCM](#page-6-1) shall verify [Software Package](#page-6-4) authenticity and integrity**

*Description:* [UCM](#page-6-1) shall only allow installation of authenticated [Software Packages](#page-6-4) on the

*Rationale:* [AUTOSAR Adaptive Platform](#page-6-2) shall ensure that [Software Packages](#page-6-4) are

*Use Case:* Protection of [AUTOSAR Adaptive Platform](#page-6-2) from hacking attempts from

<span id="page-21-2"></span>**[RS\_UCM\_00012] [UCM](#page-6-1) shall check the consistency of transferred [Software](#page-6-4)**

22 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

To detect possible errors which might have occurred during creation of the [Software Package](#page-6-4), [UCM](#page-6-1) shall check that provided [Software Package](#page-6-4)

unmodified and come from trusted origins

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503,](#page-24-3) [RS\\_SAF\\_10039](#page-24-6)

[Package](#page-6-4) can be installed safely.

meta-data and content match.

*Description:* [UCM](#page-6-1) shall check the consistency of the received [Software Package](#page-6-4). *Rationale:* [AUTOSAR Adaptive Platform](#page-6-2) shall make sure that the [Software](#page-6-4)

<span id="page-21-0"></span>**5.2.7 Validation**

*Dependencies:* –

*Supporting Material:*

**[Package](#page-6-4)**

d

c

d

c

**using strong cryptographic techniques**

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503](#page-24-3)

Adaptive Platform

untrusted origin.

–

*Status:* DRAFT

–

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Status:* DRAFT

Management

<span id="page-22-0"></span>**[RS\_UCM\_00007] [UCM](#page-6-1) shall check that software dependencies are fulfilled**

*Description:* [UCM](#page-6-1) shall check dependencies configured for a [Software Package](#page-6-4).

the considered package are fulfilled.

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503,](#page-24-3) [RS\\_SAF\\_10002](#page-24-7)

the [Platform Health Manager](#page-6-6).

*Rationale:* [AUTOSAR Adaptive Platform](#page-6-2) shall make sure that the dependencies of

*Use Case:* Check that installed software is able to run with all needed dependencies available on [AUTOSAR Adaptive Platform](#page-6-2).

<span id="page-22-1"></span>**[RS\_UCM\_00030] [UCM](#page-6-1) shall be able to verify the updated software during activa-**

*Description:* [UCM](#page-6-1) shall require the updated software to be executed and verified before declaring that SW was successfully activated.

Manager can execute the software successfully.

*Rationale:* [UCM](#page-6-1) shall declare activation to be successful only after it detects that Execution

*Use Case:* Ensuring that safety-critical application can be executed and thus monitored by

23 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

*Status:* DRAFT

–

*Status:* DRAFT

–

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

d

c

**tion**

d

c

*Upstream requirements:* [RS\\_Main\\_00150,](#page-24-2) [RS\\_Main\\_00503](#page-24-3)

Management

<span id="page-23-0"></span>**5.2.8 Standardization of Log and Trace Messages**

*Status:* DRAFT

*Dependencies:* ara::log

d

c

*Rationale:*

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_01026](#page-24-8)

–

<span id="page-23-1"></span>**[RS\_UCM\_00046] [UCM](#page-6-1) shall support standardized trace points**

processing, and activation..

*Use Case:* Tracing of different phases during update.

*Description:* [UCM](#page-6-1) shall support standardized trace points during the update process.

Providing standardized trace points during update process provides information

of the ongoing events during different phases of update like transfer,

24 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

Management

[\[RS\\_UCM\\_00001\]](#page-13-1) [\[RS\\_UCM\\_00002\]](#page-9-3) [\[RS\\_UCM\\_00003\]](#page-14-0) [\[RS\\_UCM\\_00004\]](#page-16-1) [\[RS\\_UCM\\_00005\]](#page-16-2) [\[RS\\_UCM\\_00006\]](#page-21-1) [\[RS\\_UCM\\_00007\]](#page-22-0) [\[RS\\_UCM\\_00008\]](#page-17-0) [\[RS\\_UCM\\_00010\]](#page-10-0) [\[RS\\_UCM\\_00011\]](#page-10-1) [\[RS\\_UCM\\_00012\]](#page-21-2) [\[RS\\_UCM\\_00013\]](#page-11-1) [\[RS\\_UCM\\_00014\]](#page-11-2) [\[RS\\_UCM\\_00015\]](#page-12-2) [\[RS\\_UCM\\_00018\]](#page-17-1) [\[RS\\_UCM\\_00020\]](#page-15-0) [\[RS\\_UCM\\_00021\]](#page-16-0) [\[RS\\_UCM\\_00023\]](#page-19-1) [\[RS\\_UCM\\_00026\]](#page-15-1) [\[RS\\_UCM\\_00027\]](#page-18-0) [\[RS\\_UCM\\_00028\]](#page-14-1) [\[RS\\_UCM\\_00029\]](#page-14-2) [\[RS\\_UCM\\_00030\]](#page-22-1) [\[RS\\_UCM\\_00031\]](#page-18-1) [\[RS\\_UCM\\_00032\]](#page-20-1) [\[RS\\_UCM\\_00047\]](#page-19-2)

[\[RS\\_UCM\\_00001\]](#page-13-1) [\[RS\\_UCM\\_00002\]](#page-9-3) [\[RS\\_UCM\\_00003\]](#page-14-0) [\[RS\\_UCM\\_00004\]](#page-16-1) [\[RS\\_UCM\\_00005\]](#page-16-2) [\[RS\\_UCM\\_00006\]](#page-21-1) [\[RS\\_UCM\\_00007\]](#page-22-0) [\[RS\\_UCM\\_00008\]](#page-17-0) [\[RS\\_UCM\\_00010\]](#page-10-0) [\[RS\\_UCM\\_00011\]](#page-10-1) [\[RS\\_UCM\\_00012\]](#page-21-2) [\[RS\\_UCM\\_00013\]](#page-11-1) [\[RS\\_UCM\\_00014\]](#page-11-2) [\[RS\\_UCM\\_00015\]](#page-12-2) [\[RS\\_UCM\\_00018\]](#page-17-1) [\[RS\\_UCM\\_00019\]](#page-13-2) [\[RS\\_UCM\\_00020\]](#page-15-0) [\[RS\\_UCM\\_00021\]](#page-16-0) [\[RS\\_UCM\\_00024\]](#page-20-2) [\[RS\\_UCM\\_00025\]](#page-12-1) [\[RS\\_UCM\\_00026\]](#page-15-1) [\[RS\\_UCM\\_00027\]](#page-18-0) [\[RS\\_UCM\\_00028\]](#page-14-1) [\[RS\\_UCM\\_00029\]](#page-14-2) [\[RS\\_UCM\\_00030\]](#page-22-1) [\[RS\\_UCM\\_00047\]](#page-19-2)

[\[RS\\_UCM\\_00008\]](#page-17-0) [\[RS\\_UCM\\_00027\]](#page-18-0)

[\[RS\\_UCM\\_00046\]](#page-23-1)

[\[RS\\_UCM\\_00030\]](#page-22-1)

[\[RS\\_UCM\\_00012\]](#page-21-2)

<span id="page-24-0"></span>**6 Requirements Tracing**

<span id="page-24-2"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-24-3"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of

<span id="page-24-8"></span>**[RS\_Main\_01026]** AUTOSAR shall support tracing and

<span id="page-24-7"></span>**[RS\_SAF\_10002]** AUTOSAR shall provide mechanisms

<span id="page-24-5"></span>**[RS\_SAF\_10027]** AUTOSAR shall provide mechanisms

<span id="page-24-6"></span>**[RS\_SAF\_10039]** AUTOSAR shall support mechanisms

data.

configuration.

**Requirement Description Satisfied by**

deployment and reallocation of AUTOSAR Application Software

communication and application

<span id="page-24-1"></span>**[RS\_Main\_00514]** System Security Support [\[RS\\_UCM\\_00044\]](#page-9-4)

to support safe verification mechanisms of platform basic software modules, functional-clusters, software components, applications, services and their respective

to prevent the loss of a valid

to detect unintended alteration of

**Table 6.1: Requirements Tracing**

25 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

configuration data.

profiling on the target and onboard

software at runtime.

of these.

The following table references the features specified in [\[2\]](#page-25-2) and links to the fulfillments

<span id="page-24-4"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_UCM\\_00008\]](#page-17-0) [\[RS\\_UCM\\_00045\]](#page-20-0)

Management

<span id="page-25-0"></span>**7 References**

<span id="page-25-1"></span>[1] Standardization Template

AUTOSAR\_FO\_RS\_Main

<span id="page-25-2"></span>[2] Main Requirements

AUTOSAR\_FO\_TPS\_StandardizationTemplate

26 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

Management

27 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

<span id="page-26-0"></span>**A Appendix**

Management

<span id="page-27-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

**AUTOSAR Release R23-11**

[\[RS\\_UCM\\_00045\]](#page-20-0) [UCM](#page-6-1) shall report production errors

<span id="page-27-2"></span>**B.1.1 Added Requirements in R23-11**

<span id="page-27-3"></span>**B.1.2 Changed Requirements in R23-11**

<span id="page-27-4"></span>**B.1.3 Deleted Requirements in R23-11**

vehicle

[UCM](#page-6-1) subordinates

[RS\_UCM\_00038] [UCM Master](#page-6-7) shall interact with driver

[Packages](#page-6-9)

campaign

**Number Heading**

**Number Heading**

none

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-27-1"></span>**B.1 Traceable item history of this document according to**

**Table B.1: Added Requirements in R23-11**

[RS\_UCM\_00033] [UCM Master](#page-6-7) shall support reporting version information of a complete

[RS\_UCM\_00035] [UCM Master](#page-6-7) shall coordinate software update in a vehicle across multiple

[RS\_UCM\_00036] [UCM Master](#page-6-7) shall use platform communication services for interacting with

[RS\_UCM\_00037] [UCM Master](#page-6-7) shall ensure it is safe to perform any modification to the vehicle

5

28 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

[RS\_UCM\_00039] [UCM Master](#page-6-7) shall prevent processing of compromised [Vehicle](#page-6-9)

[RS\_UCM\_00042] [UCM Master](#page-6-7) shall provide an interface to read the state of an update

[RS\_UCM\_00034] [UCM Master](#page-6-7) shall record all [UCM Master](#page-6-7)'s action history

[Electronic Control Unit](#page-6-8)s

Management

4

[RS\_UCM\_00043] [UCM Master](#page-6-7) shall orchestrate a software update campaign according to the

**Table B.2: Deleted Requirements in R23-11**

<span id="page-28-0"></span>**B.2 Traceable item history of this document according to**

**Table B.3: Added Requirements in R24-11**

29 of 29 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

[Vehicle Package](#page-6-9)'s [Manifest](#page-6-10)

**Number Heading**

**AUTOSAR Release R24-11**

[\[RS\\_UCM\\_00046\]](#page-23-1) [UCM](#page-6-1) shall support standardized trace points [\[RS\\_UCM\\_00047\]](#page-19-2) [UCM](#page-6-1) Support for Update Suspend and Resume.

<span id="page-28-1"></span>**B.2.1 Added Requirements in R24-11**

<span id="page-28-2"></span>**B.2.2 Changed Requirements in R24-11**

<span id="page-28-3"></span>**B.2.3 Deleted Requirements in R24-11**

**Number Heading**

none

none

Management