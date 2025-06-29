• Split document with RS Vehicle Update And Configuration Management

• Updated tracing to RS\_SAF document

• Renamed to RS\_UpdateAnd-ConfigurationManagement

• Added UCM Master concept

• Minor explanation improvements

• Requirement on Security

• Requirement on History

• Requirements on Operating System

document

published

updates

5

1 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

• Spelling fixes

requirements

• Added traceability to RS SAFETY

• Changed Document Status from Final to

Configuration Management

**Document Title** Requirements on Update and

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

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

• Requirements on Software Updates

• Requirements on Version Reporting

• Requirements on Data Transfer

• Requirements on Validation

• Initial release

4

2 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

AUTOSAR Release Management

AUTOSAR Release Management

2017-03-29 18-03

2017-10-27 17-10

Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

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

[6 Requirements Tracing](#page-20-0) 21

[7 References](#page-21-0) 22

[A Appendix](#page-22-0) 23

[B Change history of AUTOSAR traceable items](#page-23-0) 24

4 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

[lease R23-11](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [B.1.1 Added Requirements in R23-11](#page-23-2) . . . . . . . . . . . . . . . . . 24 [B.1.2 Changed Requirements in R23-11](#page-23-3) . . . . . . . . . . . . . . . . 24 [B.1.3 Deleted Requirements in R23-11](#page-23-4) . . . . . . . . . . . . . . . . . 24

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-23-1)

[5.1 Functional Overview](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.2 Functional Requirements](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2.1 Functional Cluster initialization](#page-9-1) . . . . . . . . . . . . . . . . . . 10 [5.2.2 Versions reporting](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2.3 Data management](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.2.4 Data transfer](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.2.5 Software updates](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2.6 History, progress and status](#page-16-0) . . . . . . . . . . . . . . . . . . . 17 [5.2.7 Validation](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

**Contents**

Management

This document specifies requirements of the AUTOSAR Adaptive Platform on the Update and Configuration Management ([UCM](#page-6-1)). The motivation of [UCM](#page-6-1) is to provide a standardized way to install, update and uninstall software on the adaptive platform safely

5 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

<span id="page-4-0"></span>**1 Scope of Document**

and securely.

Management

<span id="page-5-0"></span>**2 Conventions to be used**

StandardizationTemplate, chapter Support for Traceability.

chapter Support for Traceability.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template TPS-StandardizationTemplate,

The verbal forms for the expression of obligation specified in [TPS\_STDT\_- 00053] shall be used to indicate requirements, see Standardization Template TPS-

6 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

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

7 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

monitoring on the AUTOSAR Adaptive Platform

campaign in a vehicle

Backend Backend is a server hosting Software Packages

Management

<span id="page-7-0"></span>**4 Constraints and assumptions**

inclusion in a future release of this document.

evolve in future releases.

This chapter lists known limitations of [UCM](#page-6-1) in terms of unimplemented requirements. The intent is to provide an indication how the [AUTOSAR Adaptive Platform](#page-6-2) will

The functionality described above is subject to modification and will be considered for

8 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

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

9 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

• Update of already installed software:

• Uninstallation of installed software:

This chapter describes all requirements driving the work to define the

One of the declared goals of [AUTOSAR Adaptive Platform](#page-6-2) is the ability to flexibly update the software and its configuration through local ("tester-based") or remote ("over-the-air") updates. UCM provides services for updating the software and its configuration running on [AUTOSAR Adaptive Platform](#page-6-2). [UCM](#page-6-1) is responsible for updates of [Adaptive Applications](#page-6-3) and changes to the [AUTOSAR Adaptive](#page-6-2) [Platform](#page-6-2) itself, including all functional clusters and the underlying OS. Therefore this

Management

<span id="page-9-0"></span>**5.2 Functional Requirements**

<span id="page-9-1"></span>**5.2.1 Functional Cluster initialization**

*Use Case:* Startup of functional cluster

–

**[AUTOSAR Adaptive Platform](#page-6-2)** d

–

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503\)](#page-20-3)*

**loaded for [AUTOSAR Adaptive Platform](#page-6-2)** d

through vehicle's lifecycle.

*Description:* [UCM](#page-6-1) shall be intialized before starting to provide any services.

Calling APIs from uninitialized Functional Clusters that depend on prior

<span id="page-9-3"></span>**[RS\_UCM\_00002] [UCM](#page-6-1) shall support reporting version information for an**

*Description:* The [UCM](#page-6-1) shall provide functionality to retrieve version information describing the software installed on [AUTOSAR Adaptive Platform](#page-6-2). *Rationale:* [AUTOSAR Adaptive Platform](#page-6-2) shall support keeping software up-to-date

<span id="page-9-4"></span>**[RS\_UCM\_00010] [UCM](#page-6-1) shall support reporting of [Software Packages](#page-6-4) down-**

software downloaded, but not activated on [AUTOSAR Adaptive Platform](#page-6-2)

downloaded and which has been already downloaded and can now be installed.

*Use Case:* Retrieve version information of the installed software to determine which software needs to be installed, updated or removed.

*Description:* The [UCM](#page-6-1) shall provide functionality to retrieve information describing the

*Rationale:* [AUTOSAR Adaptive Platform](#page-6-2) shall support downloading data and continuing it after re-establishing a lost connection.

*Use Case:* Retrieve list of downloaded packages to know which data still needs to be

5

10 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

initialization cannot be performed properly and may lead to undefined behavior. Therefore the API is only offered after internal initialization is completed.

<span id="page-9-5"></span>**[RS\_UCM\_00044] [UCM](#page-6-1) Initialization** d

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-20-1)*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

<span id="page-9-2"></span>**5.2.2 Versions reporting**

Management

4

<span id="page-10-2"></span>**[RS\_UCM\_00011][UCM](#page-6-1) shall support reporting software versions which have been**

reporting changes that are intended to be introduced to software configuration.

[AUTOSAR Adaptive Platform](#page-6-2) shall support retrieving information which changes shall be activated when update sequence goes through activation

*Description:* After processing one or several [Software Packages](#page-6-4), [UCM](#page-6-1) shall support

*Use Case:* Retrieve list of installed software in order to check that all intended software have been installed and are ready for activation.

<span id="page-10-1"></span>**[RS\_UCM\_00013] [UCM](#page-6-1) shall check that it has enough resources to receive, pro-**

*Rationale:* [AUTOSAR Adaptive Platform](#page-6-2) shall protect itself from resource starvation.

*Use Case:* Deny further transfers if no more resources for additional clients are available.

<span id="page-10-3"></span>**[RS\_UCM\_00014]**{DRAFT} **[UCM](#page-6-1) shall check that correct amount of data has been**

5

11 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

[UCM](#page-6-1) shall verify if the size of the received data is the same as the allocated amount stated in the download request in order to ensure the download was

[UCM](#page-6-1) shall assure that it has enough resources to receive, process and store the [Software Package](#page-6-4) and associated data. Resources may be for example memory, CPU time or network sockets. The resource check only covers the installation process. It is the responsibility of the integrator creating the [Software Package](#page-6-4) to ensure enough resources for actual execution are available on the [AUTOSAR Adaptive Platform](#page-6-2) (e.g. RAM, CPU time).

**cess and store the [Software Package](#page-6-4) and associated data** d

**installed and will be activated when new versions are activated** d

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

*Dependencies:* –

–

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503\)](#page-20-3)*

phase.

–

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503\)](#page-20-3)*

–

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503\)](#page-20-3)*

**transferred for the [Software Package](#page-6-4)** d

successful

<span id="page-10-0"></span>**5.2.3 Data management**

Management

4

<span id="page-11-2"></span>**[RS\_UCM\_00015]**{DRAFT} **[UCM](#page-6-1) shall remove all unneeded data after [Software](#page-6-4)**

At the end of update process [UCM](#page-6-1) shall remove log files, stored backups for [Software Package](#page-6-4) and other temporary items created during update

[AUTOSAR Adaptive Platform](#page-6-2) shall support receiving updates using the ara::com service interface only. Therefore no local, e.g. file-based transfer shall

*Description:* [UCM](#page-6-1) shall remove all unneeded data such as logs, possible backups after [Software Package](#page-6-4) processing has finished

*Rationale:* [UCM](#page-6-1) shall make sure all unneeded resources are freed after [Software](#page-6-4)

<span id="page-11-1"></span>**[RS\_UCM\_00025] [UCM](#page-6-1) shall support receiving of [Software Package](#page-6-4) data** d

*Use Case:* Receive [Software Package](#page-6-4)(s) from a DSA(Diagnostic Service

12 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

*Description:* [UCM](#page-6-1) shall receive the [Software Package](#page-6-4) from a Client

*Rationale:* [UCM](#page-6-1) shall make sure complete [Software Package](#page-6-4) was transferred.

*Use Case:* [UCM](#page-6-1) shall assure that same amount of data has been transferred as was

reserved in the downloaded request.

[Package](#page-6-4) processing has finished.

*Dependencies:* [\[RS\\_UCM\\_00013\]](#page-10-1)

–

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503\)](#page-20-3)*

**[Package](#page-6-4) processing has finished** d

process.

be used.

–

Application).

–

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503\)](#page-20-3)*

*Supporting Material:*

*Dependencies:* –

<span id="page-11-0"></span>**5.2.4 Data transfer**

*Dependencies:* –

c*[\(RS\\_Main\\_00503\)](#page-20-3)*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

Management

<span id="page-12-3"></span>**[RS\_UCM\_00019] UCM shall support simultaneous transfers multiple [Software](#page-6-4)**

<span id="page-12-1"></span>**[RS\_UCM\_00001]**{DRAFT} **[UCM](#page-6-1) shall support installing new software on [AUTOSAR](#page-6-2)**

*Description:* The [UCM](#page-6-1) shall provide functionality to install new software on the [AUTOSAR](#page-6-2)

*Rationale:* [AUTOSAR Adaptive Platform](#page-6-2) shall support keeping software up-to-date and to introduce new features through out vehicles life cycle.

<span id="page-12-2"></span>**[RS\_UCM\_00028]**{DRAFT} **[UCM](#page-6-1) shall support updating Functional Clusters** d

*Use Case:* Updating the [AUTOSAR Adaptive Platform](#page-6-2) with latest features and fixes.

13 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

*Description:* The [UCM](#page-6-1) shall provide functionality to update the [AUTOSAR Adaptive](#page-6-2)

[Adaptive Platform](#page-6-2) software.

Introduce new functionality with new Adaptive Application or replace old functionality by replacing old Adaptive Application with new Adaptive

[AUTOSAR Adaptive Platform](#page-6-2) shall support keeping the [AUTOSAR](#page-6-2) [Adaptive Platform](#page-6-2) up-to-date and to introduce fixes to the [AUTOSAR](#page-6-2)

[AUTOSAR Adaptive Platform](#page-6-2) shall support multiple update sources. Therefore several clients shall be able to transfer [Software Packages](#page-6-4) to

*Description:* [UCM](#page-6-1) shall support simultaneous transfers of multiple [Software Packages](#page-6-4)

*Use Case:* Receive Software Package(s) from a DSA(Diagnostic Service

[UCM](#page-6-1) simultaneously.

Application).

[Adaptive Platform](#page-6-2).

Application.

[Platform](#page-6-2).

–

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503\)](#page-20-3)*

–

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503\)](#page-20-3)*

*Dependencies:* [\[RS\\_UCM\\_00025\]](#page-11-1)

–

**[Packages](#page-6-4)** d

*Rationale:*

*Supporting Material:*

c*[\(RS\\_Main\\_00503\)](#page-20-3)*

<span id="page-12-0"></span>**5.2.5 Software updates**

**[Adaptive Platform](#page-6-2)** d

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

Management

<span id="page-13-2"></span>**[RS\_UCM\_00029]**{DRAFT} **UCM shall support updating the underlying Operating**

*Description:* The [UCM](#page-6-1) shall provide functionality to update the Operating System hosting the

fixes and new features through out the life-cycle of the vehicle

<span id="page-13-0"></span>**[RS\_UCM\_00003]**{DRAFT} **[UCM](#page-6-1) shall support updating installed software on**

*Rationale:* [AUTOSAR Adaptive Platform](#page-6-2) shall support keeping software up-to-date

<span id="page-13-1"></span>**[RS\_UCM\_00020]**{DRAFT} **[UCM](#page-6-1) shall support cancellation of an update or install**

*Rationale:* [AUTOSAR Adaptive Platform](#page-6-2) shall support cancel of an update on user

*Use Case:* User can request cancellation of an operation if the installation or update is

14 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

*Description:* [UCM](#page-6-1) shall provide functionality to update already installed software.

*Use Case:* Update an application to achieve updated or fixed functionality.

*Description:* [UCM](#page-6-1) shall support cancellation of an update or install operation

through vehicle's life cycle.

[AUTOSAR Adaptive Platform](#page-6-2) shall provide support for updating the entire vehicle software, including the Operating System under hosting the [AUTOSAR](#page-6-2) [Adaptive Platform](#page-6-2), in order to enable updating Operating System with

[AUTOSAR Adaptive Platform](#page-6-2).

*Use Case:* Over-the-air updates including Operating System updates.

**System** d

*Rationale:*

*Supporting Material:*

*Dependencies:* –

**Adaptive Platform** d

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

**operation** d

*Supporting Material:*

–

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503\)](#page-20-3)*

–

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503\)](#page-20-3)*

request.

unwanted.

–

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503\)](#page-20-3)*

Management

<span id="page-14-2"></span>**[RS\_UCM\_00026] [UCM](#page-6-1) shall process installation of new [Software Packages](#page-6-4),**

<span id="page-14-0"></span>**[RS\_UCM\_00004]**{DRAFT} **[UCM](#page-6-1) shall support uninstalling software on [AUTOSAR](#page-6-2)**

*Description:* The [UCM](#page-6-1) shall provide functionality to uninstall already installed software.

*Rationale:* [AUTOSAR Adaptive Platform](#page-6-2) shall support removing unwanted, outdated

*Use Case:* Uninstall an application which will be replaced with other installed application or

<span id="page-14-1"></span>**[RS\_UCM\_00005]**{DRAFT} **[UCM](#page-6-1) shall make sure that persistent data owned by**

*Description:* The [UCM](#page-6-1) shall make sure that also persistent data is deleted with uninstalled

*Use Case:* Make sure install and uninstall cycle do not leave unused data and does not

15 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

*Rationale:* Make sure the uninstall process does not leave unused data.

[UCM](#page-6-1) shall process installation of new software, updates and removal of [Software Packages](#page-6-4) sequentially, only one [Software Package](#page-6-4) can be

[AUTOSAR Adaptive Platform](#page-6-2) shall support safe installation of Software Packages, therefore it shall not be possible to apply several modifications to

[Software Packages](#page-6-4) are transferred by multiple clients. One client starts installing, the other has to wait until installation is finished to install packages

**updates and removal of existing Software Packages sequentially** d

installed software simultaneously.

processed in time.

transferred by it.

or malfunctioning software.

which is not needed anymore.

–

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503\)](#page-20-3)*

–

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503\)](#page-20-3)*

software.

cause memory issues.

**uninstalled software is deleted** d

–

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503\)](#page-20-3)*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

**[Adaptive Platform](#page-6-2)** d

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

Management

<span id="page-15-0"></span>**[RS\_UCM\_00021]**{DRAFT} **[UCM](#page-6-1) shall support atomic activation of installed or up-**

<span id="page-15-1"></span>**[RS\_UCM\_00008]**{DRAFT} **[UCM](#page-6-1) shall support a recovery mechanism in case of**

*Description:* [UCM](#page-6-1) shall assure that, in case of failed update process, the system will recover to the state it was before the update process started.

*Rationale:* A failed update shall not result in a loss of desired functionality of the [AUTOSAR](#page-6-2)

*Use Case:* After a failed remote update the [AUTOSAR Adaptive Platform](#page-6-2) recovers to

<span id="page-15-2"></span>**[RS\_UCM\_00018] [UCM](#page-6-1) shall announce when an application has been installed,**

*Description:* [UCM](#page-6-1) shall make information available for other Functional Clusters that software

16 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

[UCM](#page-6-1) shall provide information of installed or updated application for Functional Clusters which subscribed to this information. E.g. Execution Manager to manage start of the application or for Health Manager to monitor the

*Rationale:* Several Functional Clusters need to be constantly aware of current software

features or configurations have been changed

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503,](#page-20-3) [RS\\_Main\\_00011,](#page-20-4) [RS\\_SAF\\_10027\)](#page-20-5)*

*Description:* [UCM](#page-6-1) shall support atomic activation of installed or updated [Software](#page-6-5)

*Rationale:* [UCM](#page-6-1) shall apply the modifications to NVM in an inactive memory area and atomically switch when the modifications are finished.

**dated [Software Clusters](#page-6-5)** d

*Dependencies:* –

**failed activation** d

*Supporting Material:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

[Clusters](#page-6-5)

–

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503\)](#page-20-3)*

*Dependencies:* [\[RS\\_UCM\\_00021\]](#page-15-0)

–

–

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503\)](#page-20-3)*

**updated or uninstalled** d

*Use Case:* Install or update [Software Clusters](#page-6-5)

[Adaptive Platform](#page-6-2).

the previous system state.

configuration has changed

functionality of the application.

Management

<span id="page-16-2"></span>**[RS\_UCM\_00027]**{DRAFT} **[UCM](#page-6-1) shall be able to safely recover from unexpected**

*Rationale:* [UCM](#page-6-1) shall make sure that software should not be started up into inconsistent

<span id="page-16-3"></span>**[RS\_UCM\_00031]**{DRAFT} **[UCM](#page-6-1) shall prevent installation of arbitrary previous ver-**

*Rationale:* [UCM](#page-6-1) shall prevent installation of a version containing vulnerabilities which would

*Use Case:* An attacker could explore security vulnerabilities in the older version to hack the

<span id="page-16-1"></span>**[RS\_UCM\_00023]**{DRAFT} **[UCM](#page-6-1) shall provide an interface to read progress of the**

*Use Case:* Provide progress information in order to indicate to the user of the off-board tester that ongoing update is alive and progressing.

take to complete the operation and if an error occurs.

17 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

During a [UCM](#page-6-1) operation the user would like to have an idea of how long will it

software into the previous state

finishing the unfinished action.

**sion of an Adaptive Application or the Adaptive Platform** d

allow security exploitation.

[AUTOSAR Adaptive Platform](#page-6-2).

*Description:* [UCM](#page-6-1) shall provide an interface to read progress of the update

and not updatable state

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503,](#page-20-3) [RS\\_SAF\\_10027\)](#page-20-5)*

to install it.

–

<span id="page-16-0"></span>**5.2.6 History, progress and status**

*Rationale:* Make the information available to user

At startup, [UCM](#page-6-1) shall be able to identify if some action was interrupted and exited in an uncontrolled way and needs to be reverted or finished to return the

After unexpected reset or crash [UCM](#page-6-1) shall identify that there was an interruption while an action was on going and [UCM](#page-6-1) shall handle this by reverting or by

[UCM](#page-6-1) shall check that the version of the provided [Software Package](#page-6-4) is not older, than the one that has been installed previously and prevent any attempt

**interruption.** d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**update** d

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00150\)](#page-20-2)*

*Dependencies:* –

c*[\(RS\\_Main\\_00150\)](#page-20-2)*

*Dependencies:* –

–

Management

<span id="page-17-2"></span>**[RS\_UCM\_00024]**{DRAFT} **[UCM](#page-6-1) shall provide an interface to read the state of [UCM](#page-6-1)**

*Rationale:* [UCM](#page-6-1) shall provide its state to clients which can then react on changing states.

*Use Case:* One client is installing packages, another client has to wait until the state allows

<span id="page-17-1"></span>**[RS\_UCM\_00032]**{DRAFT} **[UCM](#page-6-1) shall provide an interface to return [UCM](#page-6-1)'s action**

*Rationale:* [UCM](#page-6-1) shall provide its action history to help [AUTOSAR Adaptive Platform](#page-6-2)

*Use Case:* In order to investigate the lifecycle of the Adaptive Platform an interface for extracting [UCM](#page-6-1)'s action history has to be provided.

*Description:* [UCM](#page-6-1) shall provide an interface to read the status of [UCM](#page-6-1)

*Description:* [UCM](#page-6-1) shall provide an interface to return [UCM](#page-6-1)'s action history.

<span id="page-17-0"></span>**[RS\_UCM\_00045]**{DRAFT} **[UCM](#page-6-1) shall report production errors** d

*Use Case:* Report production errors like failing rollback

*Description:* The [UCM](#page-6-1) production errors shall be reported to diagnostic manager *Rationale:* Production errors are reported to user and used for diagnostic purpose

18 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

the next operation.

troubleshooting.

–

–

–

d

*Dependencies:* –

c*[\(RS\\_Main\\_00503\)](#page-20-3)*

*Dependencies:* –

c*[\(RS\\_Main\\_00150\)](#page-20-2)*

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-20-4)*

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

**history** d

Management

<span id="page-18-1"></span>**[RS\_UCM\_00006]**{DRAFT} **[UCM](#page-6-1) shall verify [Software Package](#page-6-4) authenticity and**

*Description:* [UCM](#page-6-1) shall only allow installation of authenticated [Software Packages](#page-6-4) on the

*Rationale:* [AUTOSAR Adaptive Platform](#page-6-2) shall ensure that [Software Packages](#page-6-4) are

*Use Case:* Protection of [AUTOSAR Adaptive Platform](#page-6-2) from hacking attempts from

<span id="page-18-3"></span>**[RS\_UCM\_00012]**{DRAFT} **[UCM](#page-6-1) shall check the consistency of transferred [Soft-](#page-6-4)**

<span id="page-18-2"></span>**[RS\_UCM\_00007]**{DRAFT} **[UCM](#page-6-1) shall check that software dependencies are ful-**

*Description:* [UCM](#page-6-1) shall check dependencies configured for a [Software Package](#page-6-4).

the considered package are fulfilled.

*Rationale:* [AUTOSAR Adaptive Platform](#page-6-2) shall make sure that the dependencies of

*Use Case:* Check that installed software is able to run with all needed dependencies available on [AUTOSAR Adaptive Platform](#page-6-2).

19 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

To detect possible errors which might have occurred during creation of the [Software Package](#page-6-4), [UCM](#page-6-1) shall check that provided [Software Package](#page-6-4)

*Description:* [UCM](#page-6-1) shall check the consistency of the received [Software Package](#page-6-4). *Rationale:* [AUTOSAR Adaptive Platform](#page-6-2) shall make sure that the [Software](#page-6-4)

[Package](#page-6-4) can be installed safely.

meta-data and content match.

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503,](#page-20-3) [RS\\_SAF\\_10039\)](#page-20-6)*

unmodified and come from trusted origins

**integrity using strong cryptographic techniques** d

Adaptive Platform

untrusted origin.

–

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503\)](#page-20-3)*

–

–

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503\)](#page-20-3)*

<span id="page-18-0"></span>**5.2.7 Validation**

*Dependencies:* –

*Supporting Material:*

**[ware Package](#page-6-4)** d

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Use Case:*

*Supporting Material:*

**filled** d

Management

<span id="page-19-0"></span>**[RS\_UCM\_00030]**{DRAFT} **[UCM](#page-6-1) shall be able to verify the updated software during**

*Rationale:* [UCM](#page-6-1) shall declare activation to be successful only after it detects that Execution

*Use Case:* Ensuring that safety-critical application can be executed and thus monitored by

20 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

*Description:* [UCM](#page-6-1) shall require the updated software to be executed and verified before declaring that SW was successfully activated.

Manager can execute the software successfully.

the [Platform Health Manager](#page-6-6).

c*[\(RS\\_Main\\_00150,](#page-20-2) [RS\\_Main\\_00503,](#page-20-3) [RS\\_SAF\\_10002\)](#page-20-7)*

**activation** d

*Supporting Material:*

*Dependencies:* –

–

Management

[\[RS\\_UCM\\_00001\]](#page-12-1) [\[RS\\_UCM\\_00002\]](#page-9-3) [\[RS\\_UCM\\_00003\]](#page-13-0) [\[RS\\_UCM\\_00004\]](#page-14-0) [\[RS\\_UCM\\_00005\]](#page-14-1) [\[RS\\_UCM\\_00006\]](#page-18-1) [\[RS\\_UCM\\_00007\]](#page-18-2) [\[RS\\_UCM\\_00008\]](#page-15-1) [\[RS\\_UCM\\_00010\]](#page-9-4) [\[RS\\_UCM\\_00011\]](#page-10-2) [\[RS\\_UCM\\_00012\]](#page-18-3) [\[RS\\_UCM\\_00013\]](#page-10-1) [\[RS\\_UCM\\_00014\]](#page-10-3) [\[RS\\_UCM\\_00015\]](#page-11-2) [\[RS\\_UCM\\_00018\]](#page-15-2) [\[RS\\_UCM\\_00020\]](#page-13-1) [\[RS\\_UCM\\_00021\]](#page-15-0) [\[RS\\_UCM\\_00023\]](#page-16-1) [\[RS\\_UCM\\_00026\]](#page-14-2) [\[RS\\_UCM\\_00027\]](#page-16-2) [\[RS\\_UCM\\_00028\]](#page-12-2) [\[RS\\_UCM\\_00029\]](#page-13-2) [\[RS\\_UCM\\_00030\]](#page-19-0) [\[RS\\_UCM\\_00031\]](#page-16-3)

[\[RS\\_UCM\\_00001\]](#page-12-1) [\[RS\\_UCM\\_00002\]](#page-9-3) [\[RS\\_UCM\\_00003\]](#page-13-0) [\[RS\\_UCM\\_00004\]](#page-14-0) [\[RS\\_UCM\\_00005\]](#page-14-1) [\[RS\\_UCM\\_00006\]](#page-18-1) [\[RS\\_UCM\\_00007\]](#page-18-2) [\[RS\\_UCM\\_00008\]](#page-15-1) [\[RS\\_UCM\\_00010\]](#page-9-4) [\[RS\\_UCM\\_00011\]](#page-10-2) [\[RS\\_UCM\\_00012\]](#page-18-3) [\[RS\\_UCM\\_00013\]](#page-10-1) [\[RS\\_UCM\\_00014\]](#page-10-3) [\[RS\\_UCM\\_00015\]](#page-11-2) [\[RS\\_UCM\\_00018\]](#page-15-2) [\[RS\\_UCM\\_00019\]](#page-12-3) [\[RS\\_UCM\\_00020\]](#page-13-1) [\[RS\\_UCM\\_00021\]](#page-15-0) [\[RS\\_UCM\\_00024\]](#page-17-2) [\[RS\\_UCM\\_00025\]](#page-11-1) [\[RS\\_UCM\\_00026\]](#page-14-2) [\[RS\\_UCM\\_00027\]](#page-16-2) [\[RS\\_UCM\\_00028\]](#page-12-2) [\[RS\\_UCM\\_00029\]](#page-13-2)

[\[RS\\_UCM\\_00008\]](#page-15-1) [\[RS\\_UCM\\_00027\]](#page-16-2)

[\[RS\\_UCM\\_00032\]](#page-17-1)

[\[RS\\_UCM\\_00030\]](#page-19-0)

[\[RS\\_UCM\\_00030\]](#page-19-0)

[\[RS\\_UCM\\_00012\]](#page-18-3)

<span id="page-20-0"></span>**6 Requirements Tracing**

<span id="page-20-2"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-20-3"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of

<span id="page-20-7"></span>**[RS\_SAF\_10002]** AUTOSAR shall provide mechanisms

<span id="page-20-5"></span>**[RS\_SAF\_10027]** AUTOSAR shall provide mechanisms

<span id="page-20-6"></span>**[RS\_SAF\_10039]** AUTOSAR shall support mechanisms

data.

configuration.

**Requirement Description Satisfied by**

deployment and reallocation of AUTOSAR Application Software

communication and application

<span id="page-20-1"></span>**[RS\_Main\_00514]** System Security Support [\[RS\\_UCM\\_00044\]](#page-9-5)

to support safe verification mechanisms of platform basic software modules, functional-clusters, software components, applications, services and their respective

to prevent the loss of a valid

to detect unintended alteration of

**Table 6.1: RequirementsTracing**

21 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

configuration data.

software at runtime.

of these.

The following table references the features specified in [\[1\]](#page-21-1) and links to the fulfillments

<span id="page-20-4"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_UCM\\_00008\]](#page-15-1) [\[RS\\_UCM\\_00045\]](#page-17-0)

Management

<span id="page-21-0"></span>**7 References**

<span id="page-21-1"></span>[1] Main Requirements

AUTOSAR\_FO\_RS\_Main

22 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

Management

23 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

<span id="page-22-0"></span>**A Appendix**

Management

<span id="page-23-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

**AUTOSAR Release R23-11**

[\[RS\\_UCM\\_00045\]](#page-17-0) [UCM](#page-6-1) shall report production errors

<span id="page-23-2"></span>**B.1.1 Added Requirements in R23-11**

<span id="page-23-3"></span>**B.1.2 Changed Requirements in R23-11**

<span id="page-23-4"></span>**B.1.3 Deleted Requirements in R23-11**

vehicle

[UCM](#page-6-1) subordinates

[RS\_UCM\_00038] [UCM Master](#page-6-7) shall interact with driver

[Packages](#page-6-9)

campaign

**Number Heading**

**Number Heading**

none

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-23-1"></span>**B.1 Traceable item history of this document according to**

**Table B.1: Added Requirements in R23-11**

[RS\_UCM\_00033] [UCM Master](#page-6-7) shall support reporting version information of a complete

[RS\_UCM\_00035] [UCM Master](#page-6-7) shall coordinate software update in a vehicle across multiple

[RS\_UCM\_00036] [UCM Master](#page-6-7) shall use platform communication services for interacting with

[RS\_UCM\_00037] [UCM Master](#page-6-7) shall ensure it is safe to perform any modification to the vehicle

[RS\_UCM\_00043] [UCM Master](#page-6-7) shall orchestrate a software update campaign according to the

**Table B.2: Deleted Requirements in R23-11**

24 of 24 Document ID 887: AUTOSAR\_AP\_RS\_UpdateAndConfigurationManagement

[RS\_UCM\_00039] [UCM Master](#page-6-7) shall prevent processing of compromised [Vehicle](#page-6-9)

[Vehicle Package](#page-6-9)'s [Manifest](#page-6-10)

[RS\_UCM\_00042] [UCM Master](#page-6-7) shall provide an interface to read the state of an update

[RS\_UCM\_00034] [UCM Master](#page-6-7) shall record all [UCM Master](#page-6-7)'s action history

[Electronic Control Unit](#page-6-8)s

Management