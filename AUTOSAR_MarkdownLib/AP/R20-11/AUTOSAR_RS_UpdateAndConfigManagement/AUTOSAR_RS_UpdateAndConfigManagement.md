• Added traceability to RS SAFETY

• Added UCM Master concept

• Changed Document Status from

• Minor explanation improvements

• Requirement on Security • Requirement on History

• Requirements on Validation

• Requirements on Operating System

• Requirements on Software Updates • Requirements on Data Transfer • Requirements on Version Reporting

document

requirements

• Spelling fixes

updates

• Initial release

1 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

Final to published

Configuration Management

**Document Title** Requirements on Update and

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2017-03-29 18-03

2017-10-27 17-10

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 887

Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Management

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Constraints and assumptions](#page-5-1) 6

[5 Requirements Specification](#page-6-0) 7

[6 Requirements Tracing](#page-22-0) 23

[7 References](#page-25-0) 26

3 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

[5.1 Functional Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [5.2 Functional Requirements](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [5.2.1 Versions reporting](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . 8 [5.2.2 Data management](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.2.3 Data transfer](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2.4 Software updates](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.2.5 Logging, progress and status](#page-15-0) . . . . . . . . . . . . . . . . . . 16 [5.2.6 Validation](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.2.7 UCM Master](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

**Table of Contents**

Management

This document specifies requirements of the AUTOSAR Adaptive Platform on the Update and Configuration Management ([UCM](#page-5-2)). The motivation of [UCM](#page-5-2) is to provide a standardized way to install, update and uninstall software on the adaptive platform safely

4 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

<span id="page-3-0"></span>**1 Scope of Document**

and securely.

Management

<span id="page-4-0"></span>**2 Conventions to be used**

StandardizationTemplate, chapter Support for Traceability.

chapter Support for Traceability.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template TPS-StandardizationTemplate,

The verbal forms for the expression of obligation specified in [TPS\_STDT\_- 00053] shall be used to indicate requirements, see Standardization Template TPS-

5 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

Management

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

that are not included in the AUTOSAR TR Glossary.

<span id="page-5-2"></span>UCM Update and Configuration Management

**Abbreviation / Acronym: Description:**

And to refer to the correct document.

**Term Description:**

<span id="page-5-13"></span><span id="page-5-12"></span><span id="page-5-11"></span><span id="page-5-5"></span><span id="page-5-4"></span><span id="page-5-3"></span>Adaptive Application see AUTOSAR TR Glossary AUTOSAR Adaptive Platform see AUTOSAR TR Glossary Functional Cluster see AUTOSAR TR Glossary Service see AUTOSAR TR Glossary Electronic Control Unit see AUTOSAR TR Glossary Machine see AUTOSAR TR Glossary Manifest see AUTOSAR TR Glossary Software Package see AUTOSAR TR Glossary Software Cluster see AUTOSAR TR Glossary Vehicle Package see AUTOSAR TR Glossary

<span id="page-5-10"></span><span id="page-5-7"></span><span id="page-5-1"></span>**4 Constraints and assumptions**

inclusion in a future release of this document.

evolve in future releases.

The glossary below includes acronyms and abbreviations relevant to the [UCM](#page-5-2) module

<span id="page-5-6"></span>UCM Master UCM Master is distributing packages and coordinating an update

<span id="page-5-9"></span>Platform Health Manager The Platform Health Manager functional cluster performs health

**Table 3.1: Acronyms and Abbreviations**

Below acronyms and abbreviations relevant for this document are included in the AUTOSAR TR Glossary. This is to avoid duplicate definition of the technical term.

**Table 3.2: Reference to Technical Terms**

This chapter lists known limitations of [UCM](#page-5-2) in terms of unimplemented requirements. The intent is to provide an indication how the [AUTOSAR Adaptive Platform](#page-5-3) will

The functionality described above is subject to modification and will be considered for

6 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

monitoring on the AUTOSAR Adaptive Platform

campaign in a vehicle

<span id="page-5-8"></span>Backend Backend is a server hosting Software Packages

Management

<span id="page-6-0"></span>**5 Requirements Specification**

AUTOSAR\_RS\_UpdateAndConfigManagement.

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

7 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

• Update of already installed software:

• Uninstallation of installed software:

<span id="page-6-1"></span>**5.1 Functional Overview**

• Installation of new software:

**–** Install software

**–** Update software

**–** Remove software

This chapter describes all requirements driving the work to define the

One of the declared goals of [AUTOSAR Adaptive Platform](#page-5-3) is the ability to flexibly update the software and its configuration through local ("tester-based") or remote ("over-the-air") updates. UCM provides services for updating the software and its configuration running on [AUTOSAR Adaptive Platform](#page-5-3). [UCM](#page-5-2) is responsible for updates of [Adaptive Applications](#page-5-4) and changes to the [AUTOSAR Adaptive](#page-5-3) [Platform](#page-5-3) itself, including all functional clusters and the underlying OS. Therefore this

Management

<span id="page-7-0"></span>**5.2 Functional Requirements**

**[AUTOSAR Adaptive Platform](#page-5-3)** d

–

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

–

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

**loaded for [AUTOSAR Adaptive Platform](#page-5-3)** d

through vehicle's lifecycle.

<span id="page-7-2"></span>**[RS\_UCM\_00002] [UCM](#page-5-2) shall support reporting version information for an**

*Description:* The [UCM](#page-5-2) shall provide functionality to retrieve version information describing the software installed on [AUTOSAR Adaptive Platform](#page-5-3). *Rationale:* [AUTOSAR Adaptive Platform](#page-5-3) shall support keeping software up-to-date

<span id="page-7-3"></span>**[RS\_UCM\_00010] [UCM](#page-5-2) shall support reporting of [Software Packages](#page-5-5) down-**

software downloaded, but not activated on [AUTOSAR Adaptive Platform](#page-5-3)

downloaded and which has been already downloaded and can now be installed.

reporting changes that are intended to be introduced to software configuration.

*Description:* The [UCM](#page-5-2) shall provide functionality to retrieve information describing the

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-3) shall support downloading data and continuing it after re-establishing a lost connection.

*Use Case:* Retrieve list of downloaded packages to know which data still needs to be

<span id="page-7-4"></span>**[RS\_UCM\_00011] [UCM](#page-5-2) shall support reporting software versions which have**

**been installed and will be activated when new versions are activated** d

*Description:* After processing one or several [Software Packages](#page-5-5), [UCM](#page-5-2) shall support

5

8 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Use Case:* Retrieve version information of the installed software to determine which software needs to be installed, updated or removed.

<span id="page-7-1"></span>**5.2.1 Versions reporting**

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Supporting Material:*

*Supporting Material:*

Management

4

*Use Case:* Retrieve list of installed software in order to check that all intended software have been installed and are ready for activation.

<span id="page-8-2"></span>**[RS\_UCM\_00033]**{DRAFT} **[UCM Master](#page-5-6) shall support reporting version informa-**

*Description:* The [UCM Master](#page-5-6) shall provide functionality to retrieve version information describing the software installed in a complete vehicle. *Rationale:* [AUTOSAR Adaptive Platform](#page-5-3) shall support keeping software up-to-date

*Use Case:* Retrieve version information of the installed software to determine which software needs to be installed, updated or removed.

<span id="page-8-1"></span>**[RS\_UCM\_00013] [UCM](#page-5-2) shall check that it has enough resources to receive, pro-**

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-3) shall protect itself from resource starvation.

5

9 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

[UCM](#page-5-2) shall assure that it has enough resources to receive, process and store the [Software Package](#page-5-5) and associated data. Resources may be for example memory, CPU time or network sockets. The resource check only covers the installation process. It is the responsibility of the integrator creating the [Software Package](#page-5-5) to ensure enough resources for actual execution are available on the [AUTOSAR Adaptive Platform](#page-5-3) (e.g. RAM, CPU time).

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00491,](#page-22-2) [RS\\_Main\\_00503,](#page-23-0) [RS\\_Main\\_00650\)](#page-23-1)*

**cess and store the [Software Package](#page-5-5) and associated data** d

through vehicle's lifecycle.

[AUTOSAR Adaptive Platform](#page-5-3) shall support retrieving information which changes shall be activated when update sequence goes through activation

*Rationale:*

*Supporting Material:*

*Dependencies:* –

phase.

–

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

–

**tion of a complete vehicle** d

*Type:* draft

*Dependencies:* –

<span id="page-8-0"></span>**5.2.2 Data management**

*Type:* valid

*Dependencies:* –

*Description:*

*Supporting Material:*

Management

4 *Use Case:* Deny further transfers if no more resources for additional clients are available.

<span id="page-9-2"></span>**[RS\_UCM\_00014]**{DRAFT} **[UCM](#page-5-2) shall check that correct amount of data has been**

*Rationale:* [UCM](#page-5-2) shall make sure complete [Software Package](#page-5-5) was transferred.

*Use Case:* [UCM](#page-5-2) shall assure that same amount of data has been transferred as was

<span id="page-9-3"></span>**[RS\_UCM\_00015]**{DRAFT} **[UCM](#page-5-2) shall remove all unneeded data after [Software](#page-5-5)**

At the end of update process [UCM](#page-5-2) shall remove log files, stored backups for [Software Package](#page-5-5) and other temporary items created during update

*Description:* [UCM](#page-5-2) shall remove all unneeded data such as logs, possible backups after [Software Package](#page-5-5) processing has finished

*Rationale:* [UCM](#page-5-2) shall make sure all unneeded resources are freed after [Software](#page-5-5)

<span id="page-9-1"></span>**[RS\_UCM\_00025] [UCM](#page-5-2) shall support receiving of [Software Package](#page-5-5) data** d

10 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

[Package](#page-5-5) processing has finished.

reserved in the downloaded request.

[UCM](#page-5-2) shall verify if the size of the received data is the same as the allocated amount stated in the download request in order to ensure the download was

*Supporting Material:*

*Description:*

*Supporting Material:*

*Type:* draft

–

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

**transferred for the [Software Package](#page-5-5)** d

successful

*Dependencies:* [\[RS\\_UCM\\_00013\]](#page-8-1)

–

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

**[Package](#page-5-5) processing has finished** d

process.

–

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

*Type:* draft

*Dependencies:* –

<span id="page-9-0"></span>**5.2.3 Data transfer**

*Use Case:*

*Supporting Material:*

Management

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00503\)](#page-23-0)*

*Type:* valid

be used.

–

*Dependencies:* [\[RS\\_UCM\\_00025\]](#page-9-1)

–

Application).

[UCM](#page-5-2) simultaneously.

Application).

[Adaptive Platform](#page-5-3).

*Rationale:*

*Supporting Material:*

**[Packages](#page-5-5)** d

*Rationale:*

*Supporting Material:*

c*[\(RS\\_Main\\_00503\)](#page-23-0)*

<span id="page-10-0"></span>**5.2.4 Software updates**

**[Adaptive Platform](#page-5-3)** d

*Type:* draft

*Dependencies:* –

*Description:* [UCM](#page-5-2) shall receive the [Software Package](#page-5-5) from a Client

*Use Case:* Receive [Software Package](#page-5-5)(s) from a DSA(Diagnostic Service

<span id="page-10-2"></span>**[RS\_UCM\_00019] UCM shall support simultaneous transfers multiple [Software](#page-5-5)**

*Description:* [UCM](#page-5-2) shall support simultaneous transfers of multiple [Software Packages](#page-5-5)

<span id="page-10-1"></span>**[RS\_UCM\_00001]**{DRAFT} **[UCM](#page-5-2) shall support installing new software on [AUTOSAR](#page-5-3)**

*Description:* The [UCM](#page-5-2) shall provide functionality to install new software on the [AUTOSAR](#page-5-3)

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-3) shall support keeping software up-to-date and to introduce new features through out vehicles life cycle.

5

11 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Use Case:* Receive Software Package(s) from a DSA(Diagnostic Service

[AUTOSAR Adaptive Platform](#page-5-3) shall support multiple update sources. Therefore several clients shall be able to transfer [Software Packages](#page-5-5) to

[AUTOSAR Adaptive Platform](#page-5-3) shall support receiving updates using the ara::com service interface only. Therefore no local, e.g. file-based transfer shall

Management

4

<span id="page-11-1"></span>**[RS\_UCM\_00028]**{DRAFT} **[UCM](#page-5-2) shall support updating Functional Clusters** d

*Description:* The [UCM](#page-5-2) shall provide functionality to update the [AUTOSAR Adaptive](#page-5-3)

*Use Case:* Updating the [AUTOSAR Adaptive Platform](#page-5-3) with latest features and fixes.

<span id="page-11-2"></span>**[RS\_UCM\_00029]**{DRAFT} **UCM shall support updating the underlying Operating**

*Description:* The [UCM](#page-5-2) shall provide functionality to update the Operating System hosting the

fixes and new features through out the life-cycle of the vehicle

<span id="page-11-0"></span>**[RS\_UCM\_00003]**{DRAFT} **[UCM](#page-5-2) shall support updating installed software on**

12 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

[AUTOSAR Adaptive Platform](#page-5-3) shall provide support for updating the entire vehicle software, including the Operating System under hosting the [AUTOSAR](#page-5-3) [Adaptive Platform](#page-5-3), in order to enable updating Operating System with

[Adaptive Platform](#page-5-3) software.

[AUTOSAR Adaptive Platform](#page-5-3).

*Use Case:* Over-the-air updates including Operating System updates.

Introduce new functionality with new Adaptive Application or replace old functionality by replacing old Adaptive Application with new Adaptive

[AUTOSAR Adaptive Platform](#page-5-3) shall support keeping the [AUTOSAR](#page-5-3) [Adaptive Platform](#page-5-3) up-to-date and to introduce fixes to the [AUTOSAR](#page-5-3)

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**System** d

*Rationale:*

*Supporting Material:*

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

**Adaptive Platform** d

Application.

[Platform](#page-5-3).

–

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

–

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

–

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

Management

*Type:* draft

*Dependencies:* –

–

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

request.

unwanted.

processed in time.

transferred by it.

–

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

–

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

*Supporting Material:*

**operation** d

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Type:* draft

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Description:* [UCM](#page-5-2) shall provide functionality to update already installed software.

*Use Case:* Update an application to achieve updated or fixed functionality.

*Description:* [UCM](#page-5-2) shall support cancellation of an update or install operation

**updates and removal of existing Software Packages sequentially** d

installed software simultaneously.

through vehicle's life cycle.

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-3) shall support keeping software up-to-date

<span id="page-12-0"></span>**[RS\_UCM\_00020]**{DRAFT} **[UCM](#page-5-2) shall support cancellation of an update or install**

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-3) shall support cancel of an update on user

*Use Case:* User can request cancellation of an operation if the installation or update is

<span id="page-12-1"></span>**[RS\_UCM\_00026] [UCM](#page-5-2) shall process installation of new [Software Packages](#page-5-5),**

13 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

[UCM](#page-5-2) shall process installation of new software, updates and removal of [Software Packages](#page-5-5) sequentially, only one [Software Package](#page-5-5) can be

[AUTOSAR Adaptive Platform](#page-5-3) shall support safe installation of Software Packages, therefore it shall not be possible to apply several modifications to

[Software Packages](#page-5-5) are transferred by multiple clients. One client starts installing, the other has to wait until installation is finished to install packages

Management

<span id="page-13-3"></span>**[RS\_UCM\_00017]**{DRAFT} **[UCM](#page-5-2) shall support installing and updating the persis-**

*Description:* The [UCM](#page-5-2) shall process the persistent data in the [Software Package](#page-5-5) so that it

*Use Case:* Install a [Software Package](#page-5-5) to change the configuration for an [Adaptive](#page-5-4)

<span id="page-13-1"></span>**[RS\_UCM\_00004]**{DRAFT} **[UCM](#page-5-2) shall support uninstalling software on [AUTOSAR](#page-5-3)**

*Description:* The [UCM](#page-5-2) shall provide functionality to uninstall already installed software.

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-3) shall support removing unwanted, outdated

*Use Case:* Uninstall an application which will be replaced with other installed application or

<span id="page-13-2"></span>**[RS\_UCM\_00005]**{DRAFT} **[UCM](#page-5-2) shall make sure that persistent data owned by**

*Description:* The [UCM](#page-5-2) shall make sure that also persistent data is deleted with uninstalled

*Use Case:* Make sure install and uninstall cycle do not leave unused data and does not

<span id="page-13-0"></span>**[RS\_UCM\_00021]**{DRAFT} **[UCM](#page-5-2) shall support atomic activation of installed or up-**

14 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Rationale:* Make sure the uninstall process does not leave unused data.

**tent data storage for an Adaptive Application** d

[Application](#page-5-4)

–

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

–

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

software.

–

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

**dated [Software Clusters](#page-5-7)** d

cause memory issues.

**uninstalled software is deleted** d

*Type:* draft

*Dependencies:* –

*Supporting Material:*

is available through Persistency

or malfunctioning software.

which is not needed anymore.

*Rationale:* To support changing the Adaptive Application configurations.

*Type:* draft

*Dependencies:* –

**[Adaptive Platform](#page-5-3)** d

*Type:* draft

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

Management

*Type:* draft

*Dependencies:* –

**failed update process** d

*Type:* draft

**updated or uninstalled** d

*Type:* valid

*Supporting Material:*

*Supporting Material:*

*[21704\)](#page-24-0)*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

–

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

[Clusters](#page-5-7)

–

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

*Dependencies:* [\[RS\\_UCM\\_00021\]](#page-13-0)

–

*Use Case:* Install or update [Software Clusters](#page-5-7)

[Adaptive Platform](#page-5-3).

the previous system state.

configuration has changed

functionality of the application.

*Description:* [UCM](#page-5-2) shall support atomic activation of installed or updated [Software](#page-5-7)

*Rationale:* [UCM](#page-5-2) shall apply the modifications to NVM in an inactive memory area and atomically switch when the modifications are finished.

<span id="page-14-0"></span>**[RS\_UCM\_00008]**{DRAFT} **[UCM](#page-5-2) shall support a recovery mechanism in case of**

*Description:* [UCM](#page-5-2) shall assure that, in case of failed update process, the system will recover to the state it was before the update process started.

*Rationale:* A failed update shall not result in a loss of desired functionality of the [AUTOSAR](#page-5-3)

*Use Case:* After a failed remote update the [AUTOSAR Adaptive Platform](#page-5-3) recovers to

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503,](#page-23-0) [RS\\_Main\\_00011,](#page-22-3) [RS\\_SAF\\_21701,](#page-23-2) [RS\\_SAF\\_-](#page-24-0)*

<span id="page-14-1"></span>**[RS\_UCM\_00018] [UCM](#page-5-2) shall announce when an application has been installed,**

*Description:* [UCM](#page-5-2) shall make information available for other Functional Clusters that software

15 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

[UCM](#page-5-2) shall provide information of installed or updated application for Functional Clusters which subscribed to this information. E.g. Execution Manager to manage start of the application or for Health Manager to monitor the

*Rationale:* Several Functional Clusters need to be constantly aware of current software

features or configurations have been changed

Management

<span id="page-15-2"></span>**[RS\_UCM\_00027]**{DRAFT} **[UCM](#page-5-2) shall be able to safely recover from unexpected**

*Rationale:* [UCM](#page-5-2) shall make sure that software should not be started up into inconsistent

<span id="page-15-3"></span>**[RS\_UCM\_00031]**{DRAFT} **[UCM](#page-5-2) shall prevent installation of arbitrary previous**

*Rationale:* [UCM](#page-5-2) shall prevent installation of a version containing vulnerabilities which would

*Use Case:* An attacker could explore security vulnerabilities in the older version to hack the

<span id="page-15-1"></span>**[RS\_UCM\_00022]**{DRAFT} **[UCM](#page-5-2) shall support logging of the update or installation**

16 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

software into the previous state

finishing the unfinished action.

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503,](#page-23-0) [RS\\_SAF\\_21701,](#page-23-2) [RS\\_SAF\\_21703\)](#page-23-3)*

**version of an Adaptive Application or the Adaptive Platform** d

allow security exploitation.

[AUTOSAR Adaptive Platform](#page-5-3).

and not updatable state

At startup, [UCM](#page-5-2) shall be able to identify if some action was interrupted and exited in an uncontrolled way and needs to be reverted or finished to return the

After unexpected reset or crash [UCM](#page-5-2) shall identify that there was an interruption while an action was on going and [UCM](#page-5-2) shall handle this by reverting or by

[UCM](#page-5-2) shall check that the version of the provided [Software Package](#page-5-5) is not older, than the one that has been installed previously and prevent any attempt

**interruption.** d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**process** d

*Dependencies:* –

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00150\)](#page-22-1)*

–

to install it.

–

<span id="page-15-0"></span>**5.2.5 Logging, progress and status**

*Type:* draft

Management

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00150\)](#page-22-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00150\)](#page-22-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00503\)](#page-23-0)*

*Supporting Material:*

**history** d

*Supporting Material:*

d

–

*Supporting Material:*

**update** d

*Description:* [UCM](#page-5-2) shall support logging of the update or installation process

debugging of a failed update or installation

*Description:* [UCM](#page-5-2) shall provide an interface to read progress of the update

*Description:* [UCM](#page-5-2) shall provide an interface to read the status of [UCM](#page-5-2)

the next operation.

–

*Rationale:* Make the information available to user

*Rationale:* [UCM](#page-5-2) shall support the logging of update or installation process to enable

*Use Case:* After a failed remote or local update the user accesses log information.

<span id="page-16-0"></span>**[RS\_UCM\_00023]**{DRAFT} **[UCM](#page-5-2) shall provide an interface to read progress of the**

*Use Case:* Provide progress information in order to indicate to the user of the off-board tester that ongoing update is alive and progressing.

take to complete the operation and if an error occurs.

<span id="page-16-2"></span>**[RS\_UCM\_00024]**{DRAFT} **[UCM](#page-5-2) shall provide an interface to read the state of [UCM](#page-5-2)**

*Rationale:* [UCM](#page-5-2) shall provide its state to clients which can then react on changing states.

*Use Case:* One client is installing packages, another client has to wait until the state allows

<span id="page-16-1"></span>**[RS\_UCM\_00032]**{DRAFT} **[UCM](#page-5-2) shall provide an interface to return [UCM](#page-5-2)'s action**

17 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

During a [UCM](#page-5-2) operation the user would like to have an idea of how long will it

Management

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00150\)](#page-22-1)*

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Supporting Material:*

**history** d

*Description:* [UCM](#page-5-2) shall provide an interface to return [UCM](#page-5-2)'s action history.

troubleshooting.

subordinates history.

updates.

update.

–

c*[\(RS\\_Main\\_00491,](#page-22-2) [RS\\_Main\\_00650\)](#page-23-1)*

**state of an update campaign** d

*Use Case:* Vehicle update

–

c*[\(RS\\_Main\\_00491,](#page-22-2) [RS\\_Main\\_01008\)](#page-23-4)*

*Type:* draft

*Dependencies:* –

*Supporting Material:*

–

*Rationale:* [UCM](#page-5-2) shall provide its action history to help [AUTOSAR Adaptive Platform](#page-5-3)

*Use Case:* In order to investigate the lifecycle of the Adaptive Platform an interface for extracting [UCM](#page-5-2)'s action history has to be provided.

<span id="page-17-0"></span>**[RS\_UCM\_00034]**{DRAFT} **[UCM Master](#page-5-6) shall record all [UCM Master](#page-5-6)'s action**

*Rationale:* Keeping history can be needed for Legal reasons or to help troubleshoot failing

<span id="page-17-1"></span>**[RS\_UCM\_00042]**{DRAFT} **[UCM Master](#page-5-6) shall provide an interface to read the**

*Description:* [UCM Master](#page-5-6) shall inform [Backend](#page-5-8) at what stage is the update campaign for

*Rationale:* If a vehicle update is failing, it is important to know which [UCM](#page-5-2) subordinate and

18 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

instance during and OTA update.

at what state any failure occurred.

Support could be proposed to vehicle driver if an update is failing. Also, failing updates can be critical information for an OEM willing to monitor release of an

*Description:* [UCM Master](#page-5-6) shall keep history of campaign and aggregate all UCM

Management

<span id="page-18-1"></span>**[RS\_UCM\_00006]**{DRAFT} **[UCM](#page-5-2) shall verify [Software Package](#page-5-5) authenticity and**

*Description:* [UCM](#page-5-2) shall only allow installation of authenticated [Software Packages](#page-5-5) on the

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-3) shall ensure that [Software Packages](#page-5-5) are

*Use Case:* Protection of [AUTOSAR Adaptive Platform](#page-5-3) from hacking attempts from

<span id="page-18-3"></span>**[RS\_UCM\_00012]**{DRAFT} **[UCM](#page-5-2) shall check the consistency of transferred [Soft-](#page-5-5)**

<span id="page-18-2"></span>**[RS\_UCM\_00007]**{DRAFT} **[UCM](#page-5-2) shall check that software dependencies are ful-**

*Description:* [UCM](#page-5-2) shall check dependencies configured for a [Software Package](#page-5-5).

the considered package are fulfilled.

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-3) shall make sure that the dependencies of

*Use Case:* Check that installed software is able to run with all needed dependencies available on [AUTOSAR Adaptive Platform](#page-5-3).

5

19 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

To detect possible errors which might have occurred during creation of the [Software Package](#page-5-5), [UCM](#page-5-2) shall check that provided [Software Package](#page-5-5)

*Description:* [UCM](#page-5-2) shall check the consistency of the received [Software Package](#page-5-5). *Rationale:* [AUTOSAR Adaptive Platform](#page-5-3) shall make sure that the [Software](#page-5-5)

[Package](#page-5-5) can be installed safely.

meta-data and content match.

unmodified and come from trusted origins

**integrity using strong cryptographic techniques** d

Adaptive Platform

untrusted origin.

–

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

–

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

<span id="page-18-0"></span>**5.2.6 Validation**

*Type:* draft

*Dependencies:* –

*Supporting Material:*

**[ware Package](#page-5-5)** d

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

**filled** d

Management

4

<span id="page-19-2"></span>**[RS\_UCM\_00030]**{DRAFT} **[UCM](#page-5-2) shall be able to verify the updated software dur-**

*Description:* [UCM](#page-5-2) shall require the updated software to be executed and verified before declaring that SW was successfully activated.

Manager can execute the software successfully.

the [Platform Health Manager](#page-5-9).

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503,](#page-23-0) [RS\\_SAF\\_21702\)](#page-23-5)*

**hicle across multiple [Electronic Control Unit](#page-5-11)s** d

*Rationale:* [UCM](#page-5-2) shall declare activation to be successful only after it detects that Execution

*Use Case:* Ensuring that safety-critical application can be executed and thus monitored by

<span id="page-19-3"></span>**[RS\_UCM\_00039]**{DRAFT} **[UCM Master](#page-5-6) shall prevent processing of compro-**

*Description:* [UCM Master](#page-5-6) shall verify [Vehicle Packages](#page-5-10) integrity and authenticity using strong and state of the art cryptographic techniques *Rationale:* A [Vehicle Package](#page-5-10) may be subject to attacks during an OTA transmission

*Use Case:* Authentication and consistency check of [Vehicle Package](#page-5-10) prevents any changes to the Adaptive Platform from a malicious package.

<span id="page-19-1"></span>**[RS\_UCM\_00035]**{DRAFT} **[UCM Master](#page-5-6) shall coordinate software update in a ve-**

20 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Supporting Material:*

**ing activation** d

*Type:* draft

*Dependencies:* –

*Supporting Material:*

–

c*[\(RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00503\)](#page-23-0)*

–

–

c*[\(RS\\_Main\\_00514,](#page-23-6) [RS\\_Main\\_01008\)](#page-23-4)*

**mised [Vehicle Packages](#page-5-10)** d

*Type:* draft

*Dependencies:* –

<span id="page-19-0"></span>**5.2.7 UCM Master**

*Supporting Material:*

Management

*Description:* [UCM Master](#page-5-6) is responsible of coordinating the distribution and processing of

<span id="page-20-0"></span>**[RS\_UCM\_00036]**{DRAFT} **[UCM Master](#page-5-6) shall use platform communication ser-**

<span id="page-20-1"></span>**[RS\_UCM\_00037]**{DRAFT} **[UCM Master](#page-5-6) shall ensure it is safe to perform any**

*Description:* [UCM Master](#page-5-6) shall start any update, removal or install of [Software](#page-5-5)

*Rationale:* [Software Package](#page-5-5) can have big or no impact on vehicle safety

<span id="page-20-2"></span>**[RS\_UCM\_00038]**{DRAFT} **[UCM Master](#page-5-6) shall interact with driver** d

21 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

have to consider vehicle safety.

c*[\(RS\\_Main\\_00011,](#page-22-3) [RS\\_SAF\\_21701,](#page-23-2) [RS\\_SAF\\_21703\)](#page-23-3)*

In order for [UCM Master](#page-5-6) to distribute received [Software Packages](#page-5-5), it needs to discover the other [UCM](#page-5-2)s that could perform any modifications within

[Packages](#page-5-5) depending of safety requirements and kind of [Software Package](#page-5-5)

Performing an update of autonomous driving features will require for instance to have vehicle standing still, closed doors, etc. but a simple service might not

There could be dependencies between [Machine](#page-5-12)s or [ECU](#page-5-11)s that shall be

resolved by a central entity in the vehicle and that require specific processing or

[Software Packages](#page-5-5)s in several [ECU](#page-5-11)s

*Use Case:* Complete vehicle [Electronic Control Unit](#page-5-11)s update

*Description:* [UCM Master](#page-5-6) shall know all [UCM](#page-5-2)s reachable in Vehicle.

*Use Case:* Complete vehicle [Electronic Control Unit](#page-5-11)s update

activation ordering

c*[\(RS\\_Main\\_00011,](#page-22-3) [RS\\_Main\\_00503,](#page-23-0) [RS\\_SAF\\_21703\)](#page-23-3)*

c*[\(RS\\_Main\\_00011,](#page-22-3) [RS\\_Main\\_00501,](#page-22-4) [RS\\_Main\\_00503\)](#page-23-0)*

**vices for interacting with [UCM](#page-5-2) subordinates** d

the vehicle.

–

–

**modification to the vehicle** d

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

–

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

Management

*Description:* [UCM Master](#page-5-6) shall notify the driver intended actions of the campaign and act

<span id="page-21-0"></span>**[RS\_UCM\_00043]**{DRAFT} **[UCM Master](#page-5-6) shall orchestrate a software update**

*Rationale:* [UCM Master](#page-5-6) shall be instructed in which sequence and with what conditions

22 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

To control an update campaign, the [UCM Master](#page-5-6) will get from the [Backend](#page-5-8) the [Vehicle Package](#page-5-10) as unique input. Thus, [UCM Master](#page-5-6) shall be able to parse them and understand how it shall conduct the related update campaign

In order to make sure a vehicle update is performed in a state where the vehicle can safely perform the update if required, driver interaction,

according to the driver's feedback

**campaign according to the [Vehicle Package](#page-5-10)'s [Manifest](#page-5-13)** d

an update shall be performed

c*[\(RS\\_Main\\_00011,](#page-22-3) [RS\\_Main\\_00150,](#page-22-1) [RS\\_Main\\_00650\)](#page-23-1)*

*Use Case:* Update of safety critical application in a vehicle

acknowledgement and action are needed.

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-22-3)*

*Type:* draft

*Dependencies:* –

*Use Case:* Vehicle update

–

–

operations.

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

Management

<span id="page-22-0"></span>**6 Requirements Tracing**

of these.

The following table references the features specified in [\[1\]](#page-25-1) and links to the fulfillments

**Requirement Description Satisfied by**

reallocation of AUTOSAR Application Software

<span id="page-22-2"></span>**[RS\_Main\_00491]** AUTOSAR shall provide means for logging [\[RS\\_UCM\\_00033\]](#page-8-2)

<span id="page-22-4"></span>**[RS\_Main\_00501]** AUTOSAR shall support redundancy concepts [\[RS\\_UCM\\_00036\]](#page-20-0)

23 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

<span id="page-22-3"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

<span id="page-22-1"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

Management

AUTOSAR AP R20-11

[\[RS\\_UCM\\_00008\]](#page-14-0) [\[RS\\_UCM\\_00035\]](#page-19-1) [\[RS\\_UCM\\_00036\]](#page-20-0) [\[RS\\_UCM\\_00037\]](#page-20-1) [\[RS\\_UCM\\_00038\]](#page-20-2) [\[RS\\_UCM\\_00043\]](#page-21-0)

[\[RS\\_UCM\\_00001\]](#page-10-1) [\[RS\\_UCM\\_00002\]](#page-7-2) [\[RS\\_UCM\\_00003\]](#page-11-0) [\[RS\\_UCM\\_00004\]](#page-13-1) [\[RS\\_UCM\\_00005\]](#page-13-2) [\[RS\\_UCM\\_00006\]](#page-18-1) [\[RS\\_UCM\\_00007\]](#page-18-2) [\[RS\\_UCM\\_00008\]](#page-14-0) [\[RS\\_UCM\\_00010\]](#page-7-3) [\[RS\\_UCM\\_00011\]](#page-7-4) [\[RS\\_UCM\\_00012\]](#page-18-3) [\[RS\\_UCM\\_00013\]](#page-8-1) [\[RS\\_UCM\\_00014\]](#page-9-2) [\[RS\\_UCM\\_00015\]](#page-9-3) [\[RS\\_UCM\\_00017\]](#page-13-3) [\[RS\\_UCM\\_00018\]](#page-14-1) [\[RS\\_UCM\\_00020\]](#page-12-0) [\[RS\\_UCM\\_00021\]](#page-13-0) [\[RS\\_UCM\\_00022\]](#page-15-1) [\[RS\\_UCM\\_00023\]](#page-16-0) [\[RS\\_UCM\\_00026\]](#page-12-1) [\[RS\\_UCM\\_00027\]](#page-15-2) [\[RS\\_UCM\\_00028\]](#page-11-1) [\[RS\\_UCM\\_00029\]](#page-11-2) [\[RS\\_UCM\\_00030\]](#page-19-2) [\[RS\\_UCM\\_00031\]](#page-15-3) [\[RS\\_UCM\\_00032\]](#page-16-1) [\[RS\\_UCM\\_00033\]](#page-8-2) [\[RS\\_UCM\\_00043\]](#page-21-0)

[\[RS\\_UCM\\_00034\]](#page-17-0) [\[RS\\_UCM\\_00042\]](#page-17-1)

<span id="page-23-0"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of communication and application software at runtime.

<span id="page-23-6"></span>**[RS\_Main\_00514]** AUTOSAR shall support the development of secure systems

and software

<span id="page-23-1"></span>**[RS\_Main\_00650]** AUTOSAR shall support up - and download of data

<span id="page-23-4"></span>**[RS\_Main\_01008]** AUTOSAR shall provide secure communication with off-board entities

<span id="page-23-2"></span>**[RS\_SAF\_21701]** Update and Configuration Management (UCM)

relevant software.

installed software.

feature is available.

<span id="page-23-3"></span>**[RS\_SAF\_21703]** If the verification of the update/installation of a

<span id="page-23-5"></span>**[RS\_SAF\_21702]** In case of software update/install of a safety

shall orchestrate the recovery to a safe operating mode in case of failed update process of a safety

relevant software, Update and Configuration Management shall verify the update/installation by checking the integrity of the updated or newly

safety relevant software fails, Update and Configuration Management shall ensure that a transition from non-hazardous state to a potentially hazardous state is not made unless the safety

24 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

Management

AUTOSAR AP R20-11

[\[RS\\_UCM\\_00001\]](#page-10-1) [\[RS\\_UCM\\_00002\]](#page-7-2) [\[RS\\_UCM\\_00003\]](#page-11-0) [\[RS\\_UCM\\_00004\]](#page-13-1) [\[RS\\_UCM\\_00005\]](#page-13-2) [\[RS\\_UCM\\_00006\]](#page-18-1) [\[RS\\_UCM\\_00007\]](#page-18-2) [\[RS\\_UCM\\_00008\]](#page-14-0) [\[RS\\_UCM\\_00010\]](#page-7-3) [\[RS\\_UCM\\_00011\]](#page-7-4) [\[RS\\_UCM\\_00012\]](#page-18-3) [\[RS\\_UCM\\_00013\]](#page-8-1) [\[RS\\_UCM\\_00014\]](#page-9-2) [\[RS\\_UCM\\_00015\]](#page-9-3) [\[RS\\_UCM\\_00017\]](#page-13-3) [\[RS\\_UCM\\_00018\]](#page-14-1) [\[RS\\_UCM\\_00019\]](#page-10-2) [\[RS\\_UCM\\_00020\]](#page-12-0) [\[RS\\_UCM\\_00021\]](#page-13-0) [\[RS\\_UCM\\_00024\]](#page-16-2) [\[RS\\_UCM\\_00025\]](#page-9-1) [\[RS\\_UCM\\_00026\]](#page-12-1) [\[RS\\_UCM\\_00027\]](#page-15-2) [\[RS\\_UCM\\_00028\]](#page-11-1) [\[RS\\_UCM\\_00029\]](#page-11-2) [\[RS\\_UCM\\_00030\]](#page-19-2) [\[RS\\_UCM\\_00033\]](#page-8-2) [\[RS\\_UCM\\_00035\]](#page-19-1) [\[RS\\_UCM\\_00036\]](#page-20-0)

[\[RS\\_UCM\\_00039\]](#page-19-3)

[\[RS\\_UCM\\_00033\]](#page-8-2) [\[RS\\_UCM\\_00034\]](#page-17-0) [\[RS\\_UCM\\_00043\]](#page-21-0)

[\[RS\\_UCM\\_00039\]](#page-19-3) [\[RS\\_UCM\\_00042\]](#page-17-1)

[\[RS\\_UCM\\_00008\]](#page-14-0) [\[RS\\_UCM\\_00027\]](#page-15-2) [\[RS\\_UCM\\_00037\]](#page-20-1)

[\[RS\\_UCM\\_00030\]](#page-19-2)

[\[RS\\_UCM\\_00027\]](#page-15-2) [\[RS\\_UCM\\_00035\]](#page-19-1) [\[RS\\_UCM\\_00037\]](#page-20-1)

<span id="page-24-0"></span>**[RS\_SAF\_21704]** Update and Configuration Management shall verify

case the verification fails.

the integrity of the new configuration and ensure that a well known configuration can be used in

25 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

Management

AUTOSAR AP R20-11

[\[RS\\_UCM\\_00008\]](#page-14-0)

26 of 26 Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

<span id="page-25-0"></span>**7 References**

<span id="page-25-1"></span>[1] Main Requirements

AUTOSAR\_RS\_Main

Management