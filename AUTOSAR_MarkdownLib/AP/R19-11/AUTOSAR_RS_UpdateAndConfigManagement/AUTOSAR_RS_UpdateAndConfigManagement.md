Configuration Management

• Added UCM Master concept

• Changed Document Status from

• Minor explanation improvements

• Requirement on Security • Requirement on History

• Requirements on Validation

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

• Requirements on Operating System

• Requirements on Software Updates • Requirements on Data Transfer • Requirements on Version Reporting

requirements

• Spelling fixes

updates

• Initial release

— AUTOSAR CONFIDENTIAL —

Final to published

**Document Title** Requirements on Update and

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2017-03-29 18-03

2017-10-27 17-10

1 of 26

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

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

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 26

writing from the publisher.

Management

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Constraints and assumptions](#page-6-0) 7

[5 Functional Overview](#page-7-0) 8

[6 Requirements Specification](#page-8-0) 9

[7 Requirements Tracing](#page-23-0) 24

[8 References](#page-25-0) 26

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

[6.1 Versions reporting](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [6.2 Data management](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [6.2.1 Data transfer](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [6.3 Software updates](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [6.4 Logging, progress and status](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . 17 [6.5 Validation](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [6.6 UCM Master](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

**Table of Contents**

3 of 26

Management

This document specifies requirements of the AUTOSAR Adaptive Platform on the Update and Configuration Management ([UCM](#page-5-1)). The motivation of [UCM](#page-5-1) is to provide a standardized way to install, update and uninstall software on the adaptive platform safely

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

<span id="page-3-0"></span>**1 Scope of Document**

and securely.

4 of 26

Management

<span id="page-4-0"></span>**2 Conventions to be used**

Traceability.

for Traceability.

5 of 26

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-25-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-25-1), chapter Support

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

Management

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

that are not included in the [\[2,](#page-25-2) AUTOSAR glossary].

<span id="page-5-1"></span>UCM Update and Configuration Management

**Abbreviation / Acronym: Description:**

And to refer to the correct document.

6 of 26

**Term Description**

<span id="page-5-11"></span><span id="page-5-10"></span><span id="page-5-9"></span><span id="page-5-8"></span><span id="page-5-4"></span><span id="page-5-3"></span><span id="page-5-2"></span>Adaptive Application see [\[2\]](#page-25-2) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[2\]](#page-25-2) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-25-2) AUTOSAR Glossary Service see [\[2\]](#page-25-2) AUTOSAR Glossary Electronic Control Unit see [\[2\]](#page-25-2) AUTOSAR Glossary Machine see [\[2\]](#page-25-2) AUTOSAR Glossary Manifest see [\[2\]](#page-25-2) AUTOSAR Glossary Software Package see [\[2\]](#page-25-2) AUTOSAR Glossary Vehicle Package see [\[2\]](#page-25-2) AUTOSAR Glossary

The glossary below includes acronyms and abbreviations relevant to the [UCM](#page-5-1) module

<span id="page-5-5"></span>UCM Master UCM Master is distributing packages and coordinating an update

<span id="page-5-7"></span>Platform Health Manager The Platform Health Manager functional cluster performs health

Below acronyms and abbreviations relevant for this document are included in the AUTOSAR Glossary [\[2\]](#page-25-2). This is to avoid duplicate definition of the technical term.

**Table 3.1: Reference to Technical Terms**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

monitoring on the AUTOSAR Adaptive Platform

campaign in a vehicle

<span id="page-5-6"></span>Backend Backend is a server hosting Software Packages

Management

<span id="page-6-0"></span>**4 Constraints and assumptions**

inclusion in a future release of this document.

evolve in future releases.

sidered in this release:

7 of 26

• [\[RS\\_UCM\\_00027\]](#page-15-0)

This chapter lists known limitations of [UCM](#page-5-1) in terms of unimplemented requirements. The intent is to provide an indication how the [AUTOSAR Adaptive Platform](#page-5-2) will

The following requirements are described within this document but not otherwise con-

The functionality described above is subject to modification and will be considered for

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

Management

One of the declared goals of [AUTOSAR Adaptive Platform](#page-5-2) is the ability to flexibly update the software and its configuration through local ("tester-based") or remote ("over-the-air") updates. UCM provides services for updating the software and its configuration running on [AUTOSAR Adaptive Platform](#page-5-2). [UCM](#page-5-1) is responsible for updates of [Adaptive Applications](#page-5-3) and changes to the [AUTOSAR Adaptive](#page-5-2) [Platform](#page-5-2) itself, including all functional clusters and the underlying OS. Therefore this

document includes requirements on the following functionalities:

**–** Install persistent data for the software

**–** Update persistent data for the software

**–** Remove data created by the software

• Providing information of installed software:

**–** Names of installed software

**–** Versions of installed software

**–** Software dependency check

8 of 26

• Security and safety of the update process

**–** Authenticity and integrity validation

**–** Recovery of software after failure during update process

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

• Update of already installed software:

• Uninstallation of installed software:

<span id="page-7-0"></span>**5 Functional Overview**

• Installation of new software:

**–** Install software

**–** Update software

**–** Remove software

Management

<span id="page-8-0"></span>**6 Requirements Specification**

through vehicle's lifecycle.

<span id="page-8-2"></span>**[RS\_UCM\_00002] [UCM](#page-5-1) shall support reporting version information for an**

*Description:* The [UCM](#page-5-1) shall provide functionality to retrieve version information describing the software installed on [AUTOSAR Adaptive Platform](#page-5-2). *Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall support keeping software up-to-date

<span id="page-8-3"></span>**[RS\_UCM\_00010] [UCM](#page-5-1) shall support reporting of [Software Packages](#page-5-4) down-**

software downloaded, but not activated on [AUTOSAR Adaptive Platform](#page-5-2)

downloaded and which has been already downloaded and can now be installed.

reporting changes that are intended to be introduced to software configuration.

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Description:* The [UCM](#page-5-1) shall provide functionality to retrieve information describing the

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall support downloading data and continuing it after re-establishing a lost connection.

*Use Case:* Retrieve list of downloaded packages to know which data still needs to be

<span id="page-8-4"></span>**[RS\_UCM\_00011] [UCM](#page-5-1) shall support reporting software versions which have**

5

— AUTOSAR CONFIDENTIAL —

*Description:* After processing one or several [Software Packages](#page-5-4), [UCM](#page-5-1) shall support

**been installed and will be activated when new versions are activated** d

*Use Case:* Retrieve version information of the installed software to determine which software needs to be installed, updated or removed.

<span id="page-8-1"></span>**6.1 Versions reporting**

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Supporting Material:*

9 of 26

*Supporting Material:*

**[AUTOSAR Adaptive Platform](#page-5-2)** d

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

**loaded for [AUTOSAR Adaptive Platform](#page-5-2)** d

Management

4

*Use Case:* Retrieve list of installed software in order to check that all intended software

<span id="page-9-2"></span>**[RS\_UCM\_00033]**{DRAFT} **[UCM Master](#page-5-5) shall support reporting version informa-**

*Description:* The [UCM Master](#page-5-5) shall provide functionality to retrieve version information describing the software installed in a complete vehicle. *Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall support keeping software up-to-date

*Use Case:* Retrieve version information of the installed software to determine which software needs to be installed, updated or removed.

<span id="page-9-1"></span>**[RS\_UCM\_00013] [UCM](#page-5-1) shall check that it has enough resources to receive, pro-**

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall protect itself from resource starvation.

5

— AUTOSAR CONFIDENTIAL —

[UCM](#page-5-1) shall assure that it has enough resources to receive, process and store the [Software Package](#page-5-4) and associated data. Resources may be for example memory, CPU time or network sockets. The resource check only covers the installation process. It is the responsibility of the integrator creating the [Software Package](#page-5-4) to ensure enough resources for actual execution are available on the [AUTOSAR Adaptive Platform](#page-5-2) (e.g. RAM, CPU time).

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00491,](#page-23-2) [RS\\_Main\\_00503,](#page-24-0) [RS\\_Main\\_00650\)](#page-24-1)*

**cess and store the [Software Package](#page-5-4) and associated data** d

through vehicle's lifecycle.

have been installed and is ready for activation.

[AUTOSAR Adaptive Platform](#page-5-2) shall support retrieving information which changes shall be activated when update sequence goes through activation

*Rationale:*

*Supporting Material:*

*Dependencies:* –

phase.

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

–

<span id="page-9-0"></span>**6.2 Data management**

*Type:* valid

*Dependencies:* –

*Description:*

10 of 26

**tion of a complete vehicle** d

*Type:* draft

*Dependencies:* –

*Supporting Material:*

Management

4 *Use Case:* Deny further transfers if no more resources for additional clients are available.

<span id="page-10-2"></span>**[RS\_UCM\_00014]**{DRAFT} **[UCM](#page-5-1) shall check that correct amount of data has been**

*Rationale:* [UCM](#page-5-1) shall make sure complete [Software Package](#page-5-4) was transferred.

*Use Case:* [UCM](#page-5-1) shall assure that same amount of data has been transferred as was

<span id="page-10-3"></span>**[RS\_UCM\_00015]**{DRAFT} **[UCM](#page-5-1) shall remove all unneeded data after [Software](#page-5-4)**

<span id="page-10-1"></span>**[RS\_UCM\_00025] [UCM](#page-5-1) shall support efficient streaming of [Software Package](#page-5-4)**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Description:* [UCM](#page-5-1) shall remove all unneeded data such as logs, possible backups after [Software Package](#page-5-4) processing has finished

*Rationale:* [UCM](#page-5-1) shall make sure all unneeded resources are freed after [Software](#page-5-4)

[Package](#page-5-4) processing has finished.

reserved in the downloaded request.

[UCM](#page-5-1) shall verify if the size of the received data is the same as the allocated amount stated in the download request in order to ensure the download was

At the end of update process [UCM](#page-5-1) shall remove log files, stored backups for [Software Package](#page-5-4) and other temporary items created during update

*Supporting Material:*

*Description:*

*Supporting Material:*

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

*Dependencies:* [\[RS\\_UCM\\_00013\]](#page-9-1)

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

**[Package](#page-5-4) processing has finished** d

process.

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

*Type:* draft

*Dependencies:* –

<span id="page-10-0"></span>**6.2.1 Data transfer**

*Use Case:*

*Supporting Material:*

**data** d

11 of 26

*Type:* draft

**transferred for the [Software Package](#page-5-4)** d

successful

Management

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00503\)](#page-24-0)*

*Type:* valid

*Rationale:*

*Supporting Material:*

**[Packages](#page-5-4)** d

*Rationale:*

*Supporting Material:*

c*[\(RS\\_Main\\_00503\)](#page-24-0)*

<span id="page-11-0"></span>**6.3 Software updates**

**[Adaptive Platform](#page-5-2)** d

*Type:* draft

*Dependencies:* –

12 of 26

*Description:* [UCM](#page-5-1) shall support efficient streaming of [Software Package](#page-5-4) data

*Use Case:* Receive [Software Package](#page-5-4)(s) from a DSA(Diagnostic Service

<span id="page-11-2"></span>**[RS\_UCM\_00019] UCM shall support simultaneous transfers multiple [Software](#page-5-4)**

<span id="page-11-1"></span>**[RS\_UCM\_00001]**{DRAFT} **[UCM](#page-5-1) shall support installing new software on [AUTOSAR](#page-5-2)**

*Description:* The [UCM](#page-5-1) shall provide functionality to install new software on the [AUTOSAR](#page-5-2)

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall support keeping software up-to-date and to introduce new features through out vehicles life cycle.

5

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

[AUTOSAR Adaptive Platform](#page-5-2) shall support multiple update sources. Therefore several clients shall be able to transfer [Software Packages](#page-5-4) to

*Description:* [UCM](#page-5-1) shall support simultaneous transfers multiple [Software Packages](#page-5-4)

*Use Case:* Receive Software Package(s) from a DSA(Diagnostic Service

transfer shall be used.

Application).

[UCM](#page-5-1) simultaneously.

Application).

[Adaptive Platform](#page-5-2).

–

*Dependencies:* [\[RS\\_UCM\\_00025\]](#page-10-1)

–

[AUTOSAR Adaptive Platform](#page-5-2) shall support updates originating from another [AUTOSAR Adaptive Platform](#page-5-2). Therefore no local, e.g. file-based

Management

4

<span id="page-12-1"></span>**[RS\_UCM\_00028]**{DRAFT} **[UCM](#page-5-1) shall support updating Functional Clusters** d

*Description:* The [UCM](#page-5-1) shall provide functionality to update the [AUTOSAR Adaptive](#page-5-2)

*Use Case:* Updating the [AUTOSAR Adaptive Platform](#page-5-2) with latest features and fixes.

<span id="page-12-2"></span>**[RS\_UCM\_00029]**{DRAFT} **UCM shall support updating the underlying Operating**

*Description:* The [UCM](#page-5-1) shall provide functionality to update the Operating System hosting the

fixes and new features through out the life-cycle of the vehicle

<span id="page-12-0"></span>**[RS\_UCM\_00003]**{DRAFT} **[UCM](#page-5-1) shall support updating installed software on**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

[AUTOSAR Adaptive Platform](#page-5-2) shall provide support for updating the entire vehicle software, including the Operating System under hosting the [AUTOSAR](#page-5-2) [Adaptive Platform](#page-5-2), in order to enable updating Operating System with

[Adaptive Platform](#page-5-2) software.

[AUTOSAR Adaptive Platform](#page-5-2).

*Use Case:* Over-the-air updates including Operating System updates.

Introduce new functionality with new Adaptive Application or replace old functionality by replacing old Adaptive Application with new Adaptive

[AUTOSAR Adaptive Platform](#page-5-2) shall support keeping the [AUTOSAR](#page-5-2) [Adaptive Platform](#page-5-2) up-to-date and to introduce fixes to the [AUTOSAR](#page-5-2)

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**System** d

*Rationale:*

*Supporting Material:*

13 of 26

Application.

[Platform](#page-5-2).

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

**Adaptive Platform** d

Management

*Type:* draft

*Dependencies:* –

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

request.

unwanted.

processed in time.

transferred by it.

**tent data storage for an Adaptive Application** d

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

*Supporting Material:*

**operation** d

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

14 of 26

*Type:* draft

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Description:* [UCM](#page-5-1) shall provide functionality to update already installed software.

*Use Case:* Update an application to achieve updated or fixed functionality.

*Description:* [UCM](#page-5-1) shall support cancellation of an update or install operation

**updates and removal of existing Software Packages sequentially** d

installed software simultaneously.

through vehicle's life cycle.

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall support keeping software up-to-date

<span id="page-13-1"></span>**[RS\_UCM\_00020]**{DRAFT} **[UCM](#page-5-1) shall support cancellation of an update or install**

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall support cancel of an update on user

*Use Case:* User can request cancellation of an operation if the installation or update is

<span id="page-13-2"></span>**[RS\_UCM\_00026] [UCM](#page-5-1) shall process installation of new [Software Packages](#page-5-4),**

<span id="page-13-0"></span>**[RS\_UCM\_00017]**{DRAFT} **[UCM](#page-5-1) shall support installing and updating the persis-**

— AUTOSAR CONFIDENTIAL —

[UCM](#page-5-1) shall process installation of new software, updates and removal of [Software Packages](#page-5-4) sequentially, only one [Software Package](#page-5-4) can be

[AUTOSAR Adaptive Platform](#page-5-2) shall support safe installation of Software Packages, therefore it shall not be possible to apply several modifications to

[Software Packages](#page-5-4) are transferred by multiple clients. One client starts installing, the other has to wait until installation is finished to install packages

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

Management

*Description:* The [UCM](#page-5-1) shall process the persistent data in the [Software Package](#page-5-4) so that it

*Use Case:* Install a [Software Package](#page-5-4) to change the configuration for an [Adaptive](#page-5-3)

<span id="page-14-1"></span>**[RS\_UCM\_00004]**{DRAFT} **[UCM](#page-5-1) shall support uninstalling software on [AUTOSAR](#page-5-2)**

*Description:* The [UCM](#page-5-1) shall provide functionality to uninstall already installed software.

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall support removing unwanted, outdated

*Use Case:* Uninstall an application which will be replaced with other installed application or

<span id="page-14-2"></span>**[RS\_UCM\_00005]**{DRAFT} **[UCM](#page-5-1) shall make sure that persistent data owned by**

*Description:* The [UCM](#page-5-1) shall make sure that also persistent data is deleted with uninstalled

*Use Case:* Make sure install and uninstall cycle do not leave unused data and does not

<span id="page-14-0"></span>**[RS\_UCM\_00021]**{DRAFT} **[UCM](#page-5-1) shall support atomic activation of installed or up-**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Rationale:* Make sure the uninstall process does not leave unused data.

is available through Persistency

or malfunctioning software.

which is not needed anymore.

[Application](#page-5-3)

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

software.

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

cause memory issues.

**uninstalled software is deleted** d

*Type:* draft

*Dependencies:* –

**dated packages** d

15 of 26

*Supporting Material:*

*Rationale:* To support changing the Adaptive Application configurations.

*Type:* draft

*Dependencies:* –

**[Adaptive Platform](#page-5-2)** d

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

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

*Dependencies:* [\[RS\\_UCM\\_00021\]](#page-14-0)

–

*Supporting Material:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

16 of 26

*Dependencies:* –

–

<span id="page-15-0"></span>c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

*Description:* [UCM](#page-5-1) shall support atomic activation of installed or updated packages

the previous system state.

[Adaptive Platform](#page-5-2).

the previous system state.

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503,](#page-24-0) [RS\\_Main\\_00011\)](#page-23-3)*

configuration has changed

functionality of the application.

*Rationale:* [UCM](#page-5-1) shall apply the modifications to NVM in an inactive memory area and atomically switch when the modifications are finished.

*Use Case:* After a failed remote update the [AUTOSAR Adaptive Platform](#page-5-2) recovers to

<span id="page-15-1"></span>**[RS\_UCM\_00008]**{DRAFT} **[UCM](#page-5-1) shall support a recovery mechanism in case of**

*Description:* [UCM](#page-5-1) shall assure that, in case of failed update process, the system will recover to the state it was before the update process started.

*Rationale:* A failed update shall not result in a loss of desired functionality of the [AUTOSAR](#page-5-2)

*Use Case:* After a failed remote update the [AUTOSAR Adaptive Platform](#page-5-2) recovers to

<span id="page-15-2"></span>**[RS\_UCM\_00018] [UCM](#page-5-1) shall announce when an application has been installed,**

*Description:* [UCM](#page-5-1) shall make information available for other Functional Clusters that software

— AUTOSAR CONFIDENTIAL —

[UCM](#page-5-1) shall provide information of installed or updated application for Functional Clusters which subscribed to this information. E.g. Execution Manager to manage start of the application or for Health Manager to monitor the

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Rationale:* Several Functional Clusters need to be constantly aware of current software

features or configurations have been changed

Management

**[RS\_UCM\_00027]**{DRAFT} **[UCM](#page-5-1) shall be able to safely recover from unexpected**

*Rationale:* [UCM](#page-5-1) shall make sure that software should not be started up into inconsistent

<span id="page-16-2"></span>**[RS\_UCM\_00031]**{DRAFT} **[UCM](#page-5-1) shall prevent installation of arbitrary previous**

*Rationale:* [UCM](#page-5-1) shall prevent installation of a version containing vulnerabilities which would

*Use Case:* An attacker could explore security vulnerabilities in the older version to hack the

<span id="page-16-1"></span>**[RS\_UCM\_00022]**{DRAFT} **[UCM](#page-5-1) shall support logging of the update or installation**

5

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Description:* [UCM](#page-5-1) shall support logging of the update or installation process

software into safe state

finishing the unfinished action.

**version of an Adaptive Application or the Adaptive Platform** d

allow security exploitation.

[AUTOSAR Adaptive Platform](#page-5-2).

and unsafe state

At startup [UCM](#page-5-1) shall be able to identify if some action was interrupted and exited in an uncontrolled way and needs to be reverted or finished to return the

After unexpected reset or crash [UCM](#page-5-1) shall identify that there was an interruption while an action was on going and [UCM](#page-5-1) shall handle this by reverting or by

[UCM](#page-5-1) shall check that the version of the provided [Software Package](#page-5-4) is not older, than the one that has been installed previously and prevent any attempt

**interruption.** d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**process** d

17 of 26

*Dependencies:* –

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00150\)](#page-23-1)*

*Type:* draft

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

to install it.

–

<span id="page-16-0"></span>**6.4 Logging, progress and status**

*Type:* draft

Management

4

<span id="page-17-0"></span>**[RS\_UCM\_00023]**{DRAFT} **[UCM](#page-5-1) shall provide an interface to read progress of the**

*Use Case:* Provide progress information in order to indicate to the user of the off-board tester that ongoing update is alive and progressing.

take to complete the operation and if an error occurs.

<span id="page-17-2"></span>**[RS\_UCM\_00024]**{DRAFT} **[UCM](#page-5-1) shall provide an interface to read the state of [UCM](#page-5-1)**

*Rationale:* [UCM](#page-5-1) shall provide its state to clients which can then react on changing states.

*Use Case:* One client is installing packages, another client has to wait until the state allows

<span id="page-17-1"></span>**[RS\_UCM\_00032]**{DRAFT} **[UCM](#page-5-1) shall provide an interface to return [UCM](#page-5-1)'s action**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

During a [UCM](#page-5-1) operation the user would like to have an idea of how long will it

*Rationale:* [UCM](#page-5-1) shall support the logging of update or installation process to enable

*Use Case:* After a failed remote or local update the user accesses log information.

debugging of a failed update or installation

*Description:* [UCM](#page-5-1) shall provide an interface to read progress of the update

*Description:* [UCM](#page-5-1) shall provide an interface to read the status of [UCM](#page-5-1)

the next operation.

–

*Rationale:* Make the information available to user

*Dependencies:* –

c*[\(RS\\_Main\\_00150\)](#page-23-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00150\)](#page-23-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00503\)](#page-24-0)*

*Supporting Material:*

**history** d

18 of 26

*Supporting Material:*

d

–

*Supporting Material:*

**update** d

Management

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00150\)](#page-23-1)*

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Supporting Material:*

**history** d

*Description:* [UCM](#page-5-1) shall provide an interface to return [UCM](#page-5-1)'s action history.

troubleshooting.

subordinates history.

updates.

update.

–

c*[\(RS\\_Main\\_00491,](#page-23-2) [RS\\_Main\\_00650\)](#page-24-1)*

**state of an update campaign** d

*Use Case:* Vehicle update

–

c*[\(RS\\_Main\\_00491,](#page-23-2) [RS\\_Main\\_01008\)](#page-24-2)*

*Type:* draft

*Dependencies:* –

*Supporting Material:*

19 of 26

–

*Rationale:* [UCM](#page-5-1) shall provide its action history to help [AUTOSAR Adaptive Platform](#page-5-2)

*Use Case:* In order to investigate the lifecycle of the Adaptive Platform an interface for extracting [UCM](#page-5-1)'s action history has to be provided.

<span id="page-18-0"></span>**[RS\_UCM\_00034]**{DRAFT} **[UCM Master](#page-5-5) shall record all [UCM Master](#page-5-5)'s action**

*Rationale:* Keeping history can be needed for Legal reasons or to help troubleshoot failing

<span id="page-18-1"></span>**[RS\_UCM\_00042]**{DRAFT} **[UCM Master](#page-5-5) shall provide an interface to read the**

*Description:* [UCM Master](#page-5-5) shall inform [Backend](#page-5-6) at what stage is the update campaign for

*Rationale:* If a vehicle update is failing, it is important to know which [UCM](#page-5-1) subordinate and

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

instance during and OTA update.

at what state any failure occurred.

Support could be proposed to vehicle driver if an update is failing. Also, failing updates can be critical information for an OEM willing to monitor release of an

*Description:* [UCM Master](#page-5-5) shall keep history of campaign and aggregate all UCM

Management

<span id="page-19-1"></span>**[RS\_UCM\_00006]**{DRAFT} **[UCM](#page-5-1) shall verify [Software Package](#page-5-4) authenticity and**

*Description:* [UCM](#page-5-1) shall only allow installation of authenticated [Software Packages](#page-5-4) on the

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall ensure that [Software Packages](#page-5-4) are

*Use Case:* Protection of [AUTOSAR Adaptive Platform](#page-5-2) from hacking attempts from

<span id="page-19-3"></span>**[RS\_UCM\_00012]**{DRAFT} **[UCM](#page-5-1) shall check the consistency of transferred [Soft-](#page-5-4)**

<span id="page-19-2"></span>**[RS\_UCM\_00007]**{DRAFT} **[UCM](#page-5-1) shall check that software dependencies are ful-**

*Description:* [UCM](#page-5-1) shall check dependencies configured for a [Software Package](#page-5-4).

the considered package are fulfilled.

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall make sure that the dependencies of

*Use Case:* Check that installed software is able to run with all needed dependencies available on [AUTOSAR Adaptive Platform](#page-5-2).

5

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

To detect possible errors which might have occurred during creation of the [Software Package](#page-5-4), [UCM](#page-5-1) shall check that provided [Software Package](#page-5-4)

*Description:* [UCM](#page-5-1) shall check the consistency of the received [Software Package](#page-5-4). *Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall make sure that the [Software](#page-5-4)

[Package](#page-5-4) can be installed safely.

meta-data and content match.

unmodified and come from trusted origins

**integrity using strong cryptographic techniques** d

Adaptive Platform

untrusted origin.

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

<span id="page-19-0"></span>**6.5 Validation**

*Type:* draft

*Dependencies:* –

*Supporting Material:*

**[ware Package](#page-5-4)** d

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

**filled** d

20 of 26

Management

4

<span id="page-20-2"></span>**[RS\_UCM\_00030]**{DRAFT} **[UCM](#page-5-1) shall be able to verify the updated software dur-**

*Description:* [UCM](#page-5-1) shall require the updated software to be executed and verified before declaring that SW was successfully activated.

Manager can execute the software successfully.

the [Platform Health Manager](#page-5-7).

*Rationale:* [UCM](#page-5-1) shall declare activation to be successful only after it detects that Execution

*Use Case:* Ensuring that safety-critical application can be executed and thus monitored by

<span id="page-20-3"></span>**[RS\_UCM\_00039]**{DRAFT} **[UCM Master](#page-5-5) shall prevent processing of compro-**

*Description:* [UCM Master](#page-5-5) shall verify [Vehicle Packages](#page-5-8) integrity and authenticity using strong and state of the art cryptographic techniques *Rationale:* A [Vehicle Package](#page-5-8) may be subject to attacks during an OTA transmission

*Use Case:* Authentication and consistency check of [Vehicle Package](#page-5-8) prevents any changes to the Adaptive Platform from a malicious package.

<span id="page-20-1"></span>**[RS\_UCM\_00035]**{DRAFT} **[UCM Master](#page-5-5) shall coordinate software update in a ve-**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Supporting Material:*

**ing activation** d

*Type:* draft

*Dependencies:* –

*Supporting Material:*

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

–

c*[\(RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00503\)](#page-24-0)*

–

c*[\(RS\\_Main\\_00514,](#page-24-3) [RS\\_Main\\_01008\)](#page-24-2)*

**hicle across multiple [Electronic Control Unit](#page-5-9)s** d

**mised [Vehicle Packages](#page-5-8)** d

*Type:* draft

*Dependencies:* –

<span id="page-20-0"></span>**6.6 UCM Master**

*Supporting Material:*

21 of 26

Management

*Description:* [UCM Master](#page-5-5) is responsible of coordinating the distribution and processing of

<span id="page-21-0"></span>**[RS\_UCM\_00036]**{DRAFT} **[UCM Master](#page-5-5) shall use platform communication ser-**

<span id="page-21-1"></span>**[RS\_UCM\_00037]**{DRAFT} **[UCM Master](#page-5-5) shall ensure it is safe to perform any**

*Description:* [UCM Master](#page-5-5) shall start any update, removal or install of [Software](#page-5-4)

*Rationale:* [Software Package](#page-5-4) can have big or no impact on vehicle safety

<span id="page-21-2"></span>**[RS\_UCM\_00038]**{DRAFT} **[UCM Master](#page-5-5) shall interact with driver** d

— AUTOSAR CONFIDENTIAL —

have to consider vehicle safety.

In order for [UCM Master](#page-5-5) to distribute received [Software Packages](#page-5-4), it needs to discover the other [UCM](#page-5-1)s that could perform any modifications within

[Packages](#page-5-4) depending of safety requirements and kind of [Software Package](#page-5-4)

Performing an update of autonomous driving features will require for instance to have vehicle standing still, closed doors, etc. but a simple service might not

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

There could be dependencies between [Machine](#page-5-10)s or [ECU](#page-5-9)s that shall be

resolved by a central entity in the vehicle and that require specific processing or

[Software Packages](#page-5-4)s in several [ECU](#page-5-9)s

*Use Case:* Complete vehicle [Electronic Control Unit](#page-5-9)s update

*Description:* [UCM Master](#page-5-5) shall know all [UCM](#page-5-1)s reachable in Vehicle.

*Use Case:* Complete vehicle [Electronic Control Unit](#page-5-9)s update

activation ordering

–

c*[\(RS\\_Main\\_00011,](#page-23-3) [RS\\_Main\\_00503\)](#page-24-0)*

**vices for interacting with [UCM](#page-5-1) subordinates** d

the vehicle.

c*[\(RS\\_Main\\_00011,](#page-23-3) [RS\\_Main\\_00501,](#page-23-4) [RS\\_Main\\_00503\)](#page-24-0)*

–

–

**modification to the vehicle** d

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-23-3)*

*Use Case:*

*Supporting Material:*

22 of 26

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

Management

*Description:* [UCM Master](#page-5-5) shall notify the driver intended actions of the campaign and act

*Rationale:* In order to make sure a vehicle update is performed in a safe state if required, driver interaction, acknowledgement and action are needed.

<span id="page-22-0"></span>**[RS\_UCM\_00043]**{DRAFT} **[UCM Master](#page-5-5) shall orchestrate a software update**

*Rationale:* [UCM Master](#page-5-5) shall be instructed in which sequence and with what conditions

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

To control an update campaign, the [UCM Master](#page-5-5) will get from the [Backend](#page-5-6) the [Vehicle Package](#page-5-8) as unique input. Thus, [UCM Master](#page-5-5) shall be able to parse them and understand how it shall conduct the related update campaign

according to the driver's feedback

**campaign according to the [Vehicle Package](#page-5-8)'s [Manifest](#page-5-11)** d

an update shall be performed

c*[\(RS\\_Main\\_00011,](#page-23-3) [RS\\_Main\\_00150,](#page-23-1) [RS\\_Main\\_00650\)](#page-24-1)*

*Use Case:* Update of safety critical application in a vehicle

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-23-3)*

*Type:* draft

*Dependencies:* –

*Use Case:* Vehicle update

–

–

operations.

*Supporting Material:*

*Description:*

*Supporting Material:*

23 of 26

Management

<span id="page-23-0"></span>**7 Requirements Tracing**

of these.

24 of 26

The following table references the features specified in [\[3\]](#page-25-3) and links to the fulfillments

**Requirement Description Satisfied by**

reallocation of AUTOSAR Application Software

<span id="page-23-2"></span>**[RS\_Main\_00491]** AUTOSAR shall provide means for logging [\[RS\\_UCM\\_00033\]](#page-9-2)

<span id="page-23-4"></span>**[RS\_Main\_00501]** AUTOSAR shall support redundancy concepts [\[RS\\_UCM\\_00036\]](#page-21-0)

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

<span id="page-23-3"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

<span id="page-23-1"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

Management

AUTOSAR AP R19-11

[\[RS\\_UCM\\_00008\]](#page-15-1) [\[RS\\_UCM\\_00035\]](#page-20-1) [\[RS\\_UCM\\_00036\]](#page-21-0) [\[RS\\_UCM\\_00037\]](#page-21-1) [\[RS\\_UCM\\_00038\]](#page-21-2) [\[RS\\_UCM\\_00043\]](#page-22-0)

[\[RS\\_UCM\\_00001\]](#page-11-1) [\[RS\\_UCM\\_00002\]](#page-8-2) [\[RS\\_UCM\\_00003\]](#page-12-0) [\[RS\\_UCM\\_00004\]](#page-14-1) [\[RS\\_UCM\\_00005\]](#page-14-2) [\[RS\\_UCM\\_00006\]](#page-19-1) [\[RS\\_UCM\\_00007\]](#page-19-2) [\[RS\\_UCM\\_00008\]](#page-15-1) [\[RS\\_UCM\\_00010\]](#page-8-3) [\[RS\\_UCM\\_00011\]](#page-8-4) [\[RS\\_UCM\\_00012\]](#page-19-3) [\[RS\\_UCM\\_00013\]](#page-9-1) [\[RS\\_UCM\\_00014\]](#page-10-2) [\[RS\\_UCM\\_00015\]](#page-10-3) [\[RS\\_UCM\\_00017\]](#page-13-0) [\[RS\\_UCM\\_00018\]](#page-15-2) [\[RS\\_UCM\\_00020\]](#page-13-1) [\[RS\\_UCM\\_00021\]](#page-14-0) [\[RS\\_UCM\\_00022\]](#page-16-1) [\[RS\\_UCM\\_00023\]](#page-17-0) [\[RS\\_UCM\\_00026\]](#page-13-2) [\[RS\\_UCM\\_00027\]](#page-15-0) [\[RS\\_UCM\\_00028\]](#page-12-1) [\[RS\\_UCM\\_00029\]](#page-12-2) [\[RS\\_UCM\\_00030\]](#page-20-2) [\[RS\\_UCM\\_00031\]](#page-16-2) [\[RS\\_UCM\\_00032\]](#page-17-1) [\[RS\\_UCM\\_00033\]](#page-9-2) [\[RS\\_UCM\\_00043\]](#page-22-0)

[\[RS\\_UCM\\_00034\]](#page-18-0) [\[RS\\_UCM\\_00042\]](#page-18-1)

<span id="page-24-0"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of communication and application software at runtime.

<span id="page-24-3"></span>**[RS\_Main\_00514]** AUTOSAR shall support the development of secure systems

and software

25 of 26

<span id="page-24-1"></span>**[RS\_Main\_00650]** AUTOSAR shall support up - and download of data

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

<span id="page-24-2"></span>**[RS\_Main\_01008]** AUTOSAR shall provide secure communication with off-board entities

Management

AUTOSAR AP R19-11

[\[RS\\_UCM\\_00001\]](#page-11-1) [\[RS\\_UCM\\_00002\]](#page-8-2) [\[RS\\_UCM\\_00003\]](#page-12-0) [\[RS\\_UCM\\_00004\]](#page-14-1) [\[RS\\_UCM\\_00005\]](#page-14-2) [\[RS\\_UCM\\_00006\]](#page-19-1) [\[RS\\_UCM\\_00007\]](#page-19-2) [\[RS\\_UCM\\_00008\]](#page-15-1) [\[RS\\_UCM\\_00010\]](#page-8-3) [\[RS\\_UCM\\_00011\]](#page-8-4) [\[RS\\_UCM\\_00012\]](#page-19-3) [\[RS\\_UCM\\_00013\]](#page-9-1) [\[RS\\_UCM\\_00014\]](#page-10-2) [\[RS\\_UCM\\_00015\]](#page-10-3) [\[RS\\_UCM\\_00017\]](#page-13-0) [\[RS\\_UCM\\_00018\]](#page-15-2) [\[RS\\_UCM\\_00019\]](#page-11-2) [\[RS\\_UCM\\_00020\]](#page-13-1) [\[RS\\_UCM\\_00021\]](#page-14-0) [\[RS\\_UCM\\_00024\]](#page-17-2) [\[RS\\_UCM\\_00025\]](#page-10-1) [\[RS\\_UCM\\_00026\]](#page-13-2) [\[RS\\_UCM\\_00027\]](#page-15-0) [\[RS\\_UCM\\_00028\]](#page-12-1) [\[RS\\_UCM\\_00029\]](#page-12-2) [\[RS\\_UCM\\_00030\]](#page-20-2) [\[RS\\_UCM\\_00033\]](#page-9-2) [\[RS\\_UCM\\_00035\]](#page-20-1) [\[RS\\_UCM\\_00036\]](#page-21-0)

[\[RS\\_UCM\\_00039\]](#page-20-3)

[\[RS\\_UCM\\_00033\]](#page-9-2) [\[RS\\_UCM\\_00034\]](#page-18-0) [\[RS\\_UCM\\_00043\]](#page-22-0)

[\[RS\\_UCM\\_00039\]](#page-20-3) [\[RS\\_UCM\\_00042\]](#page-18-1)

<span id="page-25-0"></span>**8 References**

<span id="page-25-2"></span>[2] Glossary

26 of 26

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

<span id="page-25-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-25-3"></span>[3] Main Requirements

AUTOSAR\_RS\_Main

AUTOSAR\_TPS\_StandardizationTemplate

Management