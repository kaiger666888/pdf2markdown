Configuration Management

**Document Title** Requirements on Update and

**Document Change History**

— AUTOSAR CONFIDENTIAL —

• Spelling fixes

updates

• Initial release

• Minor explanation improvements

• Requirement on Security • Requirement on History

• Requirements on Validation

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

• Requirements on Operating System

• Requirements on Software Updates • Requirements on Data Transfer • Requirements on Version Reporting

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 887

**Document Status** Final

**Part of Standard Release** 19-03

2019-03-29 19-03

2018-10-31 18-10

2017-03-29 18-03

2017-10-27 17-10

1 of 23

AUTOSAR AP Release 19-03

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

2 of 23

writing from the publisher.

AUTOSAR AP Release 19-03

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Constraints and assumptions](#page-6-0) 7

[5 Functional Overview](#page-7-0) 8

[6 Requirements Specification](#page-8-0) 9

[7 Requirements Tracing](#page-20-0) 21

[8 References](#page-22-0) 23

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

[6.1 Versions reporting](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [6.2 Data management](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [6.2.1 Data transfer](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [6.3 Software updates](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [6.4 Logging, progress and status](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . 17 [6.5 Validation](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

**Table of Contents**

3 of 23

AUTOSAR AP Release 19-03

This document specifies requirements of the AUTOSAR Adaptive Platform on the Update and Configuration Management ([UCM](#page-5-1)). The motivation of [UCM](#page-5-1) is to provide a standardized way to install, update and uninstall software on the adaptive platform safely

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

<span id="page-3-0"></span>**1 Scope of Document**

and securely.

4 of 23

AUTOSAR AP Release 19-03

<span id="page-4-0"></span>**2 Conventions to be used**

Traceability.

for Traceability.

5 of 23

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-22-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-22-1), chapter Support

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

AUTOSAR AP Release 19-03

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

that are not included in the [\[2,](#page-22-2) AUTOSAR glossary].

<span id="page-5-1"></span>UCM Update and Configuration Management

**Abbreviation / Acronym: Description:**

And to refer to the correct document.

6 of 23

**Term Description**

<span id="page-5-4"></span><span id="page-5-3"></span><span id="page-5-2"></span>Adaptive Application see [\[2\]](#page-22-2) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[2\]](#page-22-2) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-22-2) AUTOSAR Glossary Service see [\[2\]](#page-22-2) AUTOSAR Glossary Software Package see [\[2\]](#page-22-2) AUTOSAR Glossary

The glossary below includes acronyms and abbreviations relevant to the [UCM](#page-5-1) module

<span id="page-5-5"></span>Platform Health Manager The Platform Health Manager functional cluster performs health

Below acronyms and abbreviations relevant for this document are included in the AUTOSAR Glossary [\[2\]](#page-22-2). This is to avoid duplicate definition of the technical term.

**Table 3.1: Reference to Technical Terms**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

monitoring on the AUTOSAR Adaptive Platform

AUTOSAR AP Release 19-03

<span id="page-6-0"></span>**4 Constraints and assumptions**

inclusion in a future release of this document.

evolve in future releases.

sidered in this release:

7 of 23

• [\[RS\\_UCM\\_00027\]](#page-15-0)

This chapter lists known limitations of [UCM](#page-5-1) in terms of unimplemented requirements. The intent is to provide an indication how the [AUTOSAR Adaptive Platform](#page-5-2) will

The following requirements are described within this document but not otherwise con-

The functionality described above is subject to modification and will be considered for

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

AUTOSAR AP Release 19-03

One of the declared goals of [AUTOSAR Adaptive Platform](#page-5-2) is the ability to flexibly update the software and its configuration through local ("tester-based") or remote ("over-the-air") updates. UCM provides services for updating the software and its configuration running on [AUTOSAR Adaptive Platform](#page-5-2). [UCM](#page-5-1) is responsible for updates of [Adaptive Applications](#page-5-3) and changes to the [AUTOSAR Adaptive](#page-5-2) [Platform](#page-5-2) itself, including all functional clusters and the underlying OS. Therefore this

document includes requirements on the following functionalities:

**–** Install persistent data for the software

**–** Update persistent data for the software

**–** Remove data created by the software

• Providing information of installed software:

**–** Names of installed software

**–** Versions of installed software

**–** Software dependency check

8 of 23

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

AUTOSAR AP Release 19-03

<span id="page-8-0"></span>**6 Requirements Specification**

through vehicle's lifecycle.

<span id="page-8-2"></span>**[RS\_UCM\_00002] [UCM](#page-5-1) shall support reporting version information for an**

*Description:* The [UCM](#page-5-1) shall provide functionality to retrieve version information describing the software installed on [AUTOSAR Adaptive Platform](#page-5-2). *Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall support keeping software up-to-date

<span id="page-8-3"></span>**[RS\_UCM\_00010] [UCM](#page-5-1) shall support reporting of [Software Packages](#page-5-4) down-**

software downloaded, but not activated on [AUTOSAR Adaptive Platform](#page-5-2)

downloaded and which has been already downloaded and can now be installed.

*Description:* The [UCM](#page-5-1) shall provide functionality to retrieve information describing the

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall support downloading data and continuing it after re-establishing a lost connection.

*Use Case:* Retrieve list of downloaded packages to know which data still needs to be

<span id="page-8-4"></span>**[RS\_UCM\_00011] [UCM](#page-5-1) shall support reporting software versions which have**

5

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

**been installed and will be activated when new versions are activated** d

*Use Case:* Retrieve version information of the installed software to determine which software needs to be installed, updated or removed.

<span id="page-8-1"></span>**6.1 Versions reporting**

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Supporting Material:*

9 of 23

*Supporting Material:*

**[AUTOSAR Adaptive Platform](#page-5-2)** d

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

**loaded for [AUTOSAR Adaptive Platform](#page-5-2)** d

AUTOSAR AP Release 19-03

4

*Use Case:* Retrieve list of installed software in order to check that all intended software

<span id="page-9-1"></span>**[RS\_UCM\_00013] [UCM](#page-5-1) shall check that it has enough resources to receive, pro-**

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall protect itself from resource starvation.

*Use Case:* Deny further transfers if no more resources for additional clients are available.

<span id="page-9-2"></span>**[RS\_UCM\_00014] [UCM](#page-5-1) shall check that correct amount of data has been trans-**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

[UCM](#page-5-1) shall assure that it has enough resources to receive, process and store the [Software Package](#page-5-4) and associated data. Resources may be for example memory, CPU time or network sockets. The resource check only covers the installation process. It is the responsibility of the integrator creating the [Software Package](#page-5-4) to ensure enough resources for actual execution are available on the [AUTOSAR Adaptive Platform](#page-5-2) (e.g. RAM, CPU time).

**cess and store the [Software Package](#page-5-4) and associated data** d

have been installed and is ready for activation.

component has been removed.

activation phase.

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

<span id="page-9-0"></span>**6.2 Data management**

*Type:* draft

*Dependencies:* –

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

**ferred for the [Software Package](#page-5-4)** d

*Description:*

*Supporting Material:*

10 of 23

After processing one or several [Software Packages](#page-5-4) [UCM](#page-5-1) shall support reporting changes that are intended to be introduced to software configuration. Changes shall be identified with the software component name accompanied either with the updated version number or with information that software

[AUTOSAR Adaptive Platform](#page-5-2) shall support retrieving information which software components will be updated when update sequence goes through

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

AUTOSAR AP Release 19-03

[UCM](#page-5-1) shall verify if the size of the received data is the same as the allocated amount stated in the download request in order to ensure the download was

At the end of update process [UCM](#page-5-1) shall remove log files, stored backups for [Software Package](#page-5-4) and other temporary items created during update

*Rationale:* [UCM](#page-5-1) shall make sure complete [Software Package](#page-5-4) was transferred.

*Use Case:* [UCM](#page-5-1) shall assure that same amount of data has been transferred as was

<span id="page-10-2"></span>**[RS\_UCM\_00015] [UCM](#page-5-1) shall remove all unneeded data after [Software Package](#page-5-4)**

<span id="page-10-1"></span>**[RS\_UCM\_00025] [UCM](#page-5-1) shall support efficient streaming of [Software Package](#page-5-4)**

5

— AUTOSAR CONFIDENTIAL —

[AUTOSAR Adaptive Platform](#page-5-2) shall support updates originating from another [AUTOSAR Adaptive Platform](#page-5-2). Therefore no local, e.g. file-based

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Description:* [UCM](#page-5-1) shall support efficient streaming of [Software Package](#page-5-4) data

transfer shall be used.

*Description:* [UCM](#page-5-1) shall remove all unneeded data such as logs, possible backups after [Software Package](#page-5-4) processing has finished

*Rationale:* [UCM](#page-5-1) shall make sure all unneeded resources are freed after [Software](#page-5-4)

[Package](#page-5-4) processing has finished.

reserved in the downloaded request.

*Type:* draft

successful

*Dependencies:* [\[RS\\_UCM\\_00013\]](#page-9-1)

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

process.

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

**processing has finished** d

*Type:* draft

*Dependencies:* –

<span id="page-10-0"></span>**6.2.1 Data transfer**

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

**data** d

*Rationale:*

11 of 23

*Description:*

*Supporting Material:*

AUTOSAR AP Release 19-03

4

<span id="page-11-3"></span>**[RS\_UCM\_00019] UCM shall support simultaneous transfers multiple [Software](#page-5-4)**

<span id="page-11-1"></span>**[RS\_UCM\_00001] [UCM](#page-5-1) shall support installing new software on [AUTOSAR Adap-](#page-5-2)**

*Description:* The [UCM](#page-5-1) shall provide functionality to install new software on the [AUTOSAR](#page-5-2)

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall support keeping software up-to-date and to introduce new features through out vehicles life cycle.

<span id="page-11-2"></span>**[RS\_UCM\_00028] [UCM](#page-5-1) shall support updating Functional Clusters** d

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

Introduce new functionality with new Adaptive Application or replace old functionality by replacing old Adaptive Application with new Adaptive

[AUTOSAR Adaptive Platform](#page-5-2) shall support multiple update sources. Therefore several clients shall be able to transfer [Software Packages](#page-5-4) to

*Description:* [UCM](#page-5-1) shall support simultaneous transfers multiple [Software Packages](#page-5-4)

*Use Case:* Receive Software Package(s) from a DSA(Diagnostic Service

*Use Case:* Receive [Software Package](#page-5-4)(s) from a DSA(Diagnostic Service

Application).

[UCM](#page-5-1) simultaneously.

Application).

[Adaptive Platform](#page-5-2).

Application.

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

–

*Dependencies:* [\[RS\\_UCM\\_00025\]](#page-10-1)

–

*Supporting Material:*

**[Packages](#page-5-4)** d

*Rationale:*

*Supporting Material:*

c*[\(RS\\_Main\\_00503\)](#page-21-0)*

**[tive Platform](#page-5-2)** d

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

12 of 23

<span id="page-11-0"></span>**6.3 Software updates**

c*[\(RS\\_Main\\_00503\)](#page-21-0)*

*Type:* draft

AUTOSAR AP Release 19-03

*Description:* The [UCM](#page-5-1) shall provide functionality to update the [AUTOSAR Adaptive](#page-5-2)

*Use Case:* Updating the [AUTOSAR Adaptive Platform](#page-5-2) with latest features and fixes.

<span id="page-12-2"></span>**[RS\_UCM\_00029] UCM shall support updating the underlying Operating System**

*Description:* The [UCM](#page-5-1) shall provide functionality to update the Operating System hosting the

fixes and new features through out the life-cycle of the vehicle

<span id="page-12-0"></span>**[RS\_UCM\_00003] [UCM](#page-5-1) shall support updating installed software on Adaptive**

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall support keeping software up-to-date

<span id="page-12-1"></span>**[RS\_UCM\_00020] [UCM](#page-5-1) shall support cancellation of an update or install operation**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Description:* [UCM](#page-5-1) shall provide functionality to update already installed software.

*Use Case:* Update an application to achieve updated or fixed functionality.

through vehicle's life cycle.

[AUTOSAR Adaptive Platform](#page-5-2) shall provide support for updating the entire vehicle software, including the Operating System under hosting the [AUTOSAR](#page-5-2) [Adaptive Platform](#page-5-2), in order to enable updating Operating System with

[Adaptive Platform](#page-5-2) software.

[AUTOSAR Adaptive Platform](#page-5-2).

*Use Case:* Over-the-air updates including Operating System updates.

[AUTOSAR Adaptive Platform](#page-5-2) shall support keeping the [AUTOSAR](#page-5-2) [Adaptive Platform](#page-5-2) up-to-date and to introduce fixes to the [AUTOSAR](#page-5-2)

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

d

13 of 23

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**Platform** d

d

[Platform](#page-5-2).

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

AUTOSAR AP Release 19-03

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

14 of 23

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

request.

unwanted.

processed in time.

transferred by it.

[Application](#page-5-3)

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

**storage for an Adaptive Application** d

–

<span id="page-13-0"></span>c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

*Description:* [UCM](#page-5-1) shall support cancellation of an update or install operation

**updates and removal of existing Software Packages sequentially** d

installed software simultaneously.

is available through Persistency

*Rationale:* To support changing the Adaptive Application configurations.

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall support cancel of an update on user

*Use Case:* User can request cancellation of an operation if the installation or update is

<span id="page-13-2"></span>**[RS\_UCM\_00026] [UCM](#page-5-1) shall process installation of new [Software Packages](#page-5-4),**

<span id="page-13-1"></span>**[RS\_UCM\_00017] [UCM](#page-5-1) shall support installing and updating the persistent data**

*Description:* The [UCM](#page-5-1) shall process the persistent data in the [Software Package](#page-5-4) so that it

*Use Case:* Install a [Software Package](#page-5-4) to change the configuration for an [Adaptive](#page-5-3)

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

[UCM](#page-5-1) shall process installation of new software, updates and removal of [Software Packages](#page-5-4) sequentially, only one [Software Package](#page-5-4) can be

[AUTOSAR Adaptive Platform](#page-5-2) shall support safe installation of Software Packages, therefore it shall not be possible to apply several modifications to

[Software Packages](#page-5-4) are transferred by multiple clients. One client starts installing, the other has to wait until installation is finished to install packages

AUTOSAR AP Release 19-03

**[RS\_UCM\_00004] [UCM](#page-5-1) shall support uninstalling software on [AUTOSAR Adap-](#page-5-2)**

*Description:* The [UCM](#page-5-1) shall provide functionality to uninstall already installed software.

or malfunctioning software.

which is not needed anymore.

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall support removing unwanted, outdated

*Use Case:* Uninstall an application which will be replaced with other installed application or

<span id="page-14-2"></span>**[RS\_UCM\_00005] [UCM](#page-5-1) shall make sure that persistent data owned by uninstalled**

*Description:* The [UCM](#page-5-1) shall make sure that also persistent data is deleted with uninstalled

*Use Case:* Make sure install and uninstall cycle do not leave unused data and does not

<span id="page-14-0"></span>**[RS\_UCM\_00021] [UCM](#page-5-1) shall support atomic activation of installed or updated**

*Description:* [UCM](#page-5-1) shall support atomic activation of installed or updated packages

*Rationale:* [UCM](#page-5-1) shall apply the modifications to NVM in an inactive memory area and atomically switch when the modifications are finished.

*Use Case:* After a failed remote update the [AUTOSAR Adaptive Platform](#page-5-2) recovers to

<span id="page-14-1"></span>**[RS\_UCM\_00008] [UCM](#page-5-1) shall support a recovery mechanism in case of failed up-**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Rationale:* Make sure the uninstall process does not leave unused data.

**[tive Platform](#page-5-2)** d

*Type:* draft

*Dependencies:* –

**software is deleted** d

*Type:* draft

*Dependencies:* –

*Supporting Material:*

**packages** d

*Supporting Material:*

**date process** d

15 of 23

*Type:* draft

*Dependencies:* –

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

software.

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

cause memory issues.

the previous system state.

*Supporting Material:*

AUTOSAR AP Release 19-03

*Description:* [UCM](#page-5-1) shall assure that, in case of failed update process, the system will recover to the state it was before the update process started.

*Rationale:* A failed update shall not result in a loss of desired functionality of the [AUTOSAR](#page-5-2)

*Use Case:* After a failed remote update the [AUTOSAR Adaptive Platform](#page-5-2) recovers to

<span id="page-15-1"></span>**[RS\_UCM\_00018] [UCM](#page-5-1) shall announce when an application has been installed,**

*Description:* [UCM](#page-5-1) shall make information available for other Functional Clusters that software

<span id="page-15-0"></span>**[RS\_UCM\_00027] [UCM](#page-5-1) shall be able to safely recover from unexpected interrup-**

*Rationale:* [UCM](#page-5-1) shall make sure that software should not be started up into inconsistent

5

— AUTOSAR CONFIDENTIAL —

At startup [UCM](#page-5-1) shall be able to identify if some action was interrupted and exited in an uncontrolled way and needs to be reverted or finished to return the

After unexpected reset or crash [UCM](#page-5-1) shall identify that there was an interruption while an action was on going and [UCM](#page-5-1) shall handle this by reverting or by

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

[UCM](#page-5-1) shall provide information of installed or updated application for Functional Clusters which subscribed to this information. E.g. Execution Manager to manage start of the application or for Health Manager to monitor the

*Rationale:* Several Functional Clusters need to be constantly aware of current software

features or configurations have been changed

[Adaptive Platform](#page-5-2).

the previous system state.

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503,](#page-21-0) [RS\\_Main\\_00011\)](#page-20-2)*

configuration has changed

functionality of the application.

software into safe state

finishing the unfinished action.

and unsafe state

*Type:* draft

**updated or uninstalled** d

*Type:* draft

*Supporting Material:*

*Use Case:*

*Supporting Material:*

**tion.** d

*Description:*

*Use Case:*

16 of 23

*Dependencies:* –

*Dependencies:* –

*Type:* draft

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

*Dependencies:* [\[RS\\_UCM\\_00021\]](#page-14-0)

–

AUTOSAR AP Release 19-03

4

<span id="page-16-3"></span>**[RS\_UCM\_00031] [UCM](#page-5-1) shall prevent installation of arbitrary previous version of**

*Rationale:* [UCM](#page-5-1) shall prevent installation of a version containing vulnerabilities which would

*Use Case:* An attacker could explore security vulnerabilities in the older version to hack the

<span id="page-16-1"></span>**[RS\_UCM\_00022] [UCM](#page-5-1) shall support logging of the update or installation process**

*Description:* [UCM](#page-5-1) shall support logging of the update or installation process

debugging of a failed update or installation

*Rationale:* [UCM](#page-5-1) shall support the logging of update or installation process to enable

*Use Case:* After a failed remote or local update the user accesses log information.

<span id="page-16-2"></span>**[RS\_UCM\_00023] [UCM](#page-5-1) shall provide an interface to read progress of the update** d

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

[UCM](#page-5-1) shall check that the version of the provided [Software Package](#page-5-4) is not older, than the one that has been installed previously and prevent any attempt

*Supporting Material:*

*Description:*

*Supporting Material:*

d

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00150\)](#page-20-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00150\)](#page-20-1)*

*Supporting Material:*

17 of 23

**an Adaptive Application or the Adaptive Platform** d

allow security exploitation.

[AUTOSAR Adaptive Platform](#page-5-2).

to install it.

–

<span id="page-16-0"></span>**6.4 Logging, progress and status**

–

AUTOSAR AP Release 19-03

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00150\)](#page-20-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00503\)](#page-21-0)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00150\)](#page-20-1)*

<span id="page-17-0"></span>**6.5 Validation**

18 of 23

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

*Description:* [UCM](#page-5-1) shall provide an interface to read progress of the update

*Use Case:* Provide progress information in order to indicate to the user of the off-board tester that ongoing update is alive and progressing.

take to complete the operation and if an error occurs.

<span id="page-17-3"></span>**[RS\_UCM\_00024] [UCM](#page-5-1) shall provide an interface to read the state of [UCM](#page-5-1)** d

*Rationale:* [UCM](#page-5-1) shall provide its state to clients which can then react on changing states.

*Use Case:* One client is installing packages, another client has to wait until the state allows

<span id="page-17-2"></span>**[RS\_UCM\_00032] [UCM](#page-5-1) shall provide an interface to return [UCM](#page-5-1)'s action history** d

*Rationale:* [UCM](#page-5-1) shall provide its action history to help [AUTOSAR Adaptive Platform](#page-5-2)

*Use Case:* In order to investigate the lifecycle of the Adaptive Platform an interface for extracting [UCM](#page-5-1)'s action history has to be provided.

<span id="page-17-1"></span>**[RS\_UCM\_00006] [UCM](#page-5-1) shall verify [Software Package](#page-5-4) authenticity and integrity**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Description:* [UCM](#page-5-1) shall provide an interface to read the status of [UCM](#page-5-1)

*Description:* [UCM](#page-5-1) shall provide an interface to return [UCM](#page-5-1)'s action history.

the next operation.

troubleshooting.

–

–

**using strong cryptographic techniques** d

During a [UCM](#page-5-1) operation the user would like to have an idea of how long will it

*Rationale:* Make the information available to user

AUTOSAR AP Release 19-03

*Description:* [UCM](#page-5-1) shall only allow installation of authenticated [Software Packages](#page-5-4) on the

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall ensure that [Software Packages](#page-5-4) are

*Use Case:* Protection of [AUTOSAR Adaptive Platform](#page-5-2) from hacking attempts from

<span id="page-18-1"></span>**[RS\_UCM\_00012] [UCM](#page-5-1) shall check the consistency of transferred [Software](#page-5-4)**

To detect possible errors which might have occurred during creation of the [Software Package](#page-5-4), [UCM](#page-5-1) shall check that provided [Software Package](#page-5-4)

*Description:* [UCM](#page-5-1) shall check the consistency of the received [Software Package](#page-5-4). *Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall make sure that the [Software](#page-5-4)

<span id="page-18-0"></span>**[RS\_UCM\_00007] [UCM](#page-5-1) shall check that software dependencies are fulfilled** d

*Description:* [UCM](#page-5-1) shall check dependencies configured for a [Software Package](#page-5-4).

the considered package are fulfilled.

*Rationale:* [AUTOSAR Adaptive Platform](#page-5-2) shall make sure that the dependencies of

*Use Case:* Check that installed software is able to run with all needed dependencies available on [AUTOSAR Adaptive Platform](#page-5-2).

<span id="page-18-2"></span>**[RS\_UCM\_00030] [UCM](#page-5-1) shall be able to verify the updated software during activa-**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

[Package](#page-5-4) can be installed safely.

meta-data and content match.

unmodified and come from trusted origins

*Type:* draft

*Dependencies:* –

*Supporting Material:*

**[Package](#page-5-4)** d

*Use Case:*

*Supporting Material:*

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

**tion** d

19 of 23

Adaptive Platform

untrusted origin.

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

AUTOSAR AP Release 19-03

*Description:* [UCM](#page-5-1) shall require the updated software to be executed and verified before declaring that SW was successfully activated.

Manager can execute the software successfully.

the [Platform Health Manager](#page-5-5).

*Rationale:* [UCM](#page-5-1) shall declare activation to be successful only after it detects that Execution

*Use Case:* Ensuring that safety-critical application can be executed and thus monitored by

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Type:* draft

*Dependencies:* –

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

*Supporting Material:*

20 of 23

AUTOSAR AP Release 19-03

<span id="page-20-0"></span>**7 Requirements Tracing**

of these.

21 of 23

The following table references the features specified in [\[3\]](#page-22-3) and links to the fulfillments

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

**Requirement Description Satisfied by**

reallocation of AUTOSAR Application Software

<span id="page-20-2"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

<span id="page-20-1"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

AUTOSAR AP Release 19-03

[\[RS\\_UCM\\_00008\]](#page-14-1)

[\[RS\\_UCM\\_00001\]](#page-11-1) [\[RS\\_UCM\\_00002\]](#page-8-2) [\[RS\\_UCM\\_00003\]](#page-12-0) [\[RS\\_UCM\\_00004\]](#page-13-0) [\[RS\\_UCM\\_00005\]](#page-14-2) [\[RS\\_UCM\\_00006\]](#page-17-1) [\[RS\\_UCM\\_00007\]](#page-18-0) [\[RS\\_UCM\\_00008\]](#page-14-1) [\[RS\\_UCM\\_00010\]](#page-8-3) [\[RS\\_UCM\\_00011\]](#page-8-4) [\[RS\\_UCM\\_00012\]](#page-18-1) [\[RS\\_UCM\\_00013\]](#page-9-1) [\[RS\\_UCM\\_00014\]](#page-9-2) [\[RS\\_UCM\\_00015\]](#page-10-2) [\[RS\\_UCM\\_00017\]](#page-13-1) [\[RS\\_UCM\\_00018\]](#page-15-1) [\[RS\\_UCM\\_00020\]](#page-12-1) [\[RS\\_UCM\\_00021\]](#page-14-0) [\[RS\\_UCM\\_00022\]](#page-16-1) [\[RS\\_UCM\\_00023\]](#page-16-2) [\[RS\\_UCM\\_00026\]](#page-13-2) [\[RS\\_UCM\\_00027\]](#page-15-0) [\[RS\\_UCM\\_00028\]](#page-11-2) [\[RS\\_UCM\\_00029\]](#page-12-2) [\[RS\\_UCM\\_00030\]](#page-18-2) [\[RS\\_UCM\\_00031\]](#page-16-3) [\[RS\\_UCM\\_00032\]](#page-17-2)

<span id="page-21-0"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of communication and application software at runtime.

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

22 of 23

AUTOSAR AP Release 19-03

[\[RS\\_UCM\\_00001\]](#page-11-1) [\[RS\\_UCM\\_00002\]](#page-8-2) [\[RS\\_UCM\\_00003\]](#page-12-0) [\[RS\\_UCM\\_00004\]](#page-13-0) [\[RS\\_UCM\\_00005\]](#page-14-2) [\[RS\\_UCM\\_00006\]](#page-17-1) [\[RS\\_UCM\\_00007\]](#page-18-0) [\[RS\\_UCM\\_00008\]](#page-14-1) [\[RS\\_UCM\\_00010\]](#page-8-3) [\[RS\\_UCM\\_00011\]](#page-8-4) [\[RS\\_UCM\\_00012\]](#page-18-1) [\[RS\\_UCM\\_00013\]](#page-9-1) [\[RS\\_UCM\\_00014\]](#page-9-2) [\[RS\\_UCM\\_00015\]](#page-10-2) [\[RS\\_UCM\\_00017\]](#page-13-1) [\[RS\\_UCM\\_00018\]](#page-15-1) [\[RS\\_UCM\\_00019\]](#page-11-3) [\[RS\\_UCM\\_00020\]](#page-12-1) [\[RS\\_UCM\\_00021\]](#page-14-0) [\[RS\\_UCM\\_00024\]](#page-17-3) [\[RS\\_UCM\\_00025\]](#page-10-1) [\[RS\\_UCM\\_00026\]](#page-13-2) [\[RS\\_UCM\\_00027\]](#page-15-0) [\[RS\\_UCM\\_00028\]](#page-11-2) [\[RS\\_UCM\\_00029\]](#page-12-2) [\[RS\\_UCM\\_00030\]](#page-18-2)

<span id="page-22-0"></span>**8 References**

<span id="page-22-2"></span>[2] Glossary

23 of 23

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

<span id="page-22-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-22-3"></span>[3] Main Requirements

AUTOSAR\_RS\_Main

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR AP Release 19-03