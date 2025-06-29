• Requirements on Operating System

• Requirements on Software Updates • Requirements on Data Transfer • Requirements on Version Reporting

• Requirement on Security • Requirement on History

• Requirements on Validation

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

Configuration Management

**Document Title** Requirements on Update and

**Document Change History**

— AUTOSAR CONFIDENTIAL —

updates

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 887

**Document Status** Final

**Part of Standard Release** 18-10

2018-10-31 18-10

2017-03-29 18-03

2017-10-27 17-10

1 of 23

AUTOSAR AP Release 18-10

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

AUTOSAR AP Release 18-10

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

AUTOSAR AP Release 18-10

This document specifies requirements of the AUTOSAR Adaptive Platform on the Update and Configuration Management (UCM). The motivation of UCM is to provide a standardized way to install, update and uninstall software on the adaptive platform

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

<span id="page-3-0"></span>**1 Scope of Document**

safely and securely.

4 of 23

AUTOSAR AP Release 18-10

<span id="page-4-0"></span>**2 Conventions to be used**

Traceability.

for Traceability.

5 of 23

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-22-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-22-1), chapter Support

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

AUTOSAR AP Release 18-10

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

AUTOSAR Glossary [\[2\]](#page-22-2).

6 of 23

All acronyms and abbreviations relevant for this document are included in the

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

AUTOSAR AP Release 18-10

<span id="page-6-0"></span>**4 Constraints and assumptions**

inclusion in a future release of this document.

in future releases.

7 of 23

sidered in this release:

• [\[RS\\_UCM\\_00027\]](#page-15-0)

This chapter lists known limitations of UCM in terms of unimplemented requirements. The intent is to provide an indication how the AUTOSAR Adaptive Platform will evolve

The following requirements are described within this document but not otherwise con-

The functionality described above is subject to modification and will be considered for

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

AUTOSAR AP Release 18-10

One of the declared goals of AUTOSAR Adaptive Platform is the ability to flexibly update the software and its configuration through local ("tester-based") or remote ("overthe-air") updates. UCM provides services for updating the software and its configuration running on AUTOSAR Adaptive Platform. UCM is responsible for updates of AUTOSAR Adaptive Platform Applications and changes to the AUTOSAR Adaptive Platform itself, including all functional clusters and the underlying OS. Therefore this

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

AUTOSAR AP Release 18-10

<span id="page-8-0"></span>**6 Requirements Specification**

<span id="page-8-2"></span>**[RS\_UCM\_00002] UCM shall support reporting version information for an**

*Description:* The UCM shall provide functionality to retrieve version information describing the software installed on AUTOSAR Adaptive Platform.

*Rationale:* AUTOSAR Adaptive Platform shall support keeping software up-to-date

*Use Case:* Retrieve version information of the installed software to determine which software needs to be installed, updated or removed.

<span id="page-8-3"></span>**[RS\_UCM\_00010] UCM shall support reporting of Software Packages down-**

software downloaded, but not activated on AUTOSAR Adaptive Platform

downloaded and which has been already downloaded and can now be installed.

*Description:* The UCM shall provide functionality to retrieve information describing the

*Use Case:* Retrieve list of downloaded packages to know which data still needs to be

after re-establishing a lost connection.

*Rationale:* AUTOSAR Adaptive Platform shall support downloading data and continuing it

<span id="page-8-4"></span>**[RS\_UCM\_00011] UCM shall support reporting software versions which have**

5

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

**been installed and will be activated when new versions are activated** d

through vehicles lifecycle.

<span id="page-8-1"></span>**6.1 Versions reporting**

**AUTOSAR Adaptive Platform** d

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

**loaded for AUTOSAR Adaptive Platform** d

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Supporting Material:*

9 of 23

*Supporting Material:*

AUTOSAR AP Release 18-10

4

*Rationale:* AUTOSAR Adaptive Platform shall support retrieving information which

have been installed and is ready for activation.

*Use Case:* Retrieve list of installed software in order to check that all intended software

<span id="page-9-1"></span>**[RS\_UCM\_00013] UCM shall check that it has enough resources to receive, pro-**

*Rationale:* AUTOSAR Adaptive Platform shall protect itself from resource starvation.

*Use Case:* Deny further transfers if no more resources for additional clients are available.

<span id="page-9-2"></span>**[RS\_UCM\_00014] UCM shall check that correct amount of data has been trans-**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

UCM shall assure that it has enough resources to receive, process and store the Software Package and associated data. Resources may be for example memory, CPU time or network sockets. The resource check only covers the installation process. It is the responsibility of the integrator creating the Software Package to ensure enough resources for actual execution are available on the AUTOSAR Adaptive Platform (e.g. RAM, CPU time).

component has been removed.

**cess and store the Software Package and associated data** d

After processing one or several Software Packages UCM shall support

reporting changes that are intended to be introduced to software configuration. Changes shall be identified with the software component name accompanied either with the updated version number or with information that software

software is already updated and will be activated in the switch to new versions.

*Description:*

*Supporting Material:*

*Dependencies:* –

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

<span id="page-9-0"></span>**6.2 Data management**

*Type:* draft

*Dependencies:* –

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

**ferred for the Software Package** d

*Description:*

*Supporting Material:*

10 of 23

AUTOSAR AP Release 18-10

UCM shall verify if the size of the received data is the same as the allocated amount stated in the download request in order to ensure the download was

*Rationale:* UCM shall make sure complete Software Package was transferred.

reserved in the downloaded request.

*Use Case:* UCM shall assure that same amount of data has been transferred as was

<span id="page-10-2"></span>**[RS\_UCM\_00015] UCM shall remove all unneeded data after Software Package**

*Description:* UCM shall remove all unneeded data such as logs, possible backups after

*Rationale:* UCM shall make sure all unneeded resources are freed after Software Package

*Use Case:* At the end of update process UCM shall remove log files, stored backups for

<span id="page-10-1"></span>**[RS\_UCM\_00025] UCM shall support efficient streaming of Software Package**

5

— AUTOSAR CONFIDENTIAL —

*Description:* UCM shall support efficient streaming of Software Package data

*Use Case:* Receive Software Package(s) from a DSA(Diagnostic Service

Software Package and other temporary items created during update process.

AUTOSAR Adaptive Platform shall support updates originating from another AUTOSAR Adaptive Platform. Therefore no local, e.g. file-based transfer shall

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

Software Package processing has finished

processing has finished.

*Type:* draft

successful

*Dependencies:* [\[RS\\_UCM\\_00013\]](#page-9-1)

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

be used.

Application).

**processing has finished** d

*Type:* draft

*Dependencies:* –

<span id="page-10-0"></span>**6.2.1 Data transfer**

*Type:* draft

*Dependencies:* –

*Supporting Material:*

**data** d

*Rationale:*

11 of 23

*Description:*

*Supporting Material:*

AUTOSAR AP Release 18-10

4

<span id="page-11-3"></span>**[RS\_UCM\_00019] UCM shall support simultaneous transfers multiple update**

AUTOSAR Adaptive Platform shall support multiple update sources. Therefore

several clients shall be able to transfer Software Packages to UCM

<span id="page-11-1"></span>**[RS\_UCM\_00001] UCM shall support installing new software on AUTOSAR Adap-**

*Description:* The UCM shall provide functionality to install new software on the AUTOSAR

*Rationale:* AUTOSAR Adaptive Platform shall support keeping software up-to-date and to introduce new features through out vehicles life cycle.

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

<span id="page-11-2"></span>**[RS\_UCM\_00028] UCM shall support updating Functional Clusters** d

Introduce new functionality with new Adaptive Application or replace old functionality by replacing old Adaptive Application with new Adaptive

*Description:* UCM shall support simultaneous transfers multiple update packages

*Use Case:* Receive Software Package(s) from a DSA(Diagnostic Service

*Supporting Material:*

**packages** d

*Rationale:*

*Supporting Material:*

c*[\(RS\\_Main\\_00503\)](#page-21-0)*

**tive Platform** d

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

12 of 23

<span id="page-11-0"></span>**6.3 Software updates**

c*[\(RS\\_Main\\_00503\)](#page-21-0)*

*Type:* draft

–

simultaneously.

Application).

Adaptive Platform.

Application.

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

*Dependencies:* [\[RS\\_UCM\\_00025\]](#page-10-1)

–

AUTOSAR AP Release 18-10

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

13 of 23

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**Platform** d

d

Platform.

software.

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

*Description:* The UCM shall provide functionality to update the AUTOSAR Adaptive

*Use Case:* Updating the AUTOSAR Adaptive Platform with latest features and fixes.

<span id="page-12-2"></span>**[RS\_UCM\_00029] UCM shall support updating the underlying Operating System**

*Description:* The UCM shall provide functionality to update the Operating System hosting

<span id="page-12-0"></span>**[RS\_UCM\_00003] UCM shall support updating installed software on Adaptive**

*Description:* UCM shall provide functionality to update already installed software.

*Use Case:* Update an application to achieve updated or fixed functionality.

through vehicles life cycle.

*Rationale:* AUTOSAR Adaptive Platform shall support keeping software up-to-date

<span id="page-12-1"></span>**[RS\_UCM\_00020] UCM shall support cancel of an update or install operation** d

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

AUTOSAR Adaptive Platform shall provide support for updating the entire vehicle software, including the Operating System under hosting the AUTOSAR

the AUTOSAR Adaptive Platform.

*Use Case:* Over-the-air updates including Operating System updates

Adaptive Platform.

AUTOSAR Adaptive Platform shall support keeping the AUTOSAR Adaptive Platform up-to-date and to introduce fixes to the AUTOSAR Adaptive Platform

AUTOSAR AP Release 18-10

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

–

<span id="page-13-2"></span>c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

in time.

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

**storage for an Adaptive Application** d

–

<span id="page-13-0"></span>c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

transferred by it.

*Description:* UCM shall support cancellation of an update or install operation

**dates and removal of existing Software Packages sequentially** d

installed software simultaneously.

available through Persistency

Adaptive Platform Application

*Rationale:* To support changing the Adaptive Application configurations.

*Rationale:* AUTOSAR Adaptive Platform shall support cancel of an update on user

*Use Case:* User can request cancellation of an operation if the installation or update is

**[RS\_UCM\_00026] UCM shall process installation of new Software Packages, up-**

UCM shall process installation of new software, updates and removal of software packages sequentially, only one software package can be processed

AUTOSAR Adaptive Platform shall support safe installation of Software Packages, therefore it shall not be possible to apply several modifications to

Software Packages are transferred by multiple clients. One client starts installing, the other has to wait until installation is finished to install packages

<span id="page-13-1"></span>**[RS\_UCM\_00017] UCM shall support installing and updating the persistent data**

*Description:* The UCM shall process the persistent data in the Software Package so that it is

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Use Case:* Install a Software Package to change the configuration for an AUTOSAR

AUTOSAR AP Release 18-10

**[RS\_UCM\_00004] UCM shall support uninstalling software on AUTOSAR Adap-**

*Use Case:* Uninstall an application which will be replaced with other installed application or

<span id="page-14-2"></span>**[RS\_UCM\_00005] UCM shall make sure that persistent data owned by uninstalled**

*Description:* The UCM shall make sure that also persistent data is deleted with uninstalled

*Use Case:* Make sure install and uninstall cycle do not leave unused data and does not

<span id="page-14-0"></span>**[RS\_UCM\_00021] UCM shall support atomic activation of installed or updated**

*Description:* UCM shall support atomic activation of installed or updated packages

*Rationale:* UCM shall apply the modifications to NVM in an inactive memory area and atomically switch when the modifications are finished.

*Use Case:* After a failed remote update the AUTOSAR Adaptive Platform recovers to the

**[RS\_UCM\_00008] UCM shall support a recovery mechanism in case of failed up-**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Rationale:* Make sure the uninstall process does not leave unused data.

*Description:* The UCM shall provide functionality to uninstall already installed software. *Rationale:* AUTOSAR Adaptive Platform shall support removing unwanted, outdated or

malfunctioning software.

which is not needed anymore.

**tive Platform** d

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

<span id="page-14-1"></span>c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

cause memory issues.

previous system state.

*Supporting Material:*

AUTOSAR AP Release 18-10

*Description:* UCM shall assure that, in case of failed update process, the system will recover to the state it was before the update process started.

*Use Case:* After a failed remote update the AUTOSAR Adaptive Platform recovers to the

**[RS\_UCM\_00018] UCM shall announce when an application has been installed,**

*Description:* UCM shall make information available for other Functional Clusters that

features or configurations have been changed

*Rationale:* Several Functional Clusters need to be constantly aware of current software

<span id="page-15-0"></span>**[RS\_UCM\_00027] UCM shall be able to safely recover from unexpected interrup-**

*Rationale:* UCM shall make sure that software should not be started up into inconsistent

5

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

reverting or by finishing the unfinished action.

At startup UCM shall be able to identify if some action was interrupted and exited in an uncontrolled way and needs to be reverted or finished to return the

After unexpected reset or crash UCM shall identify that there was an interruption while an action was on going and UCM shall handle this by

UCM shall provide information of installed or updated application for Functional Clusters which subscribed to this information. E.g. Execution Manager to manage start of the application or for Health Manager to monitor the

software configuration has changed

functionality of the application.

software into safe state

and unsafe state

*Rationale:* A failed update shall not result in a loss of desired functionality of the

AUTOSAR Adaptive Platform.

previous system state.

<span id="page-15-1"></span>c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503,](#page-21-0) [RS\\_Main\\_00011\)](#page-20-2)*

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

AUTOSAR AP Release 18-10

4

<span id="page-16-3"></span>**[RS\_UCM\_00031] UCM shall prevent installation of arbitrary previous version of**

*Rationale:* UCM shall prevent installation of a version containing vulnerabilities which

*Use Case:* An attacker could explore security vulnerabilities in the older version to hack the

<span id="page-16-1"></span>**[RS\_UCM\_00022] UCM shall support logging of the update or installation pro-**

*Description:* UCM shall support logging of the update or installation process

debugging of a failed update or installation

*Rationale:* UCM shall support the logging of update or installation process to enable

*Use Case:* After a failed remote or local update the user accesses log information.

**[RS\_UCM\_00023] UCM shall provide an interface to read progress of the update**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

UCM shall check that the version of the provided Software Package is newer than the one that has been installed previously and prevent any attempt to

*Supporting Material:*

*Description:*

*Supporting Material:*

**cess** d

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

–

<span id="page-16-0"></span>**6.4 Logging, progress and status**

–

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00150\)](#page-20-1)*

*Type:* draft

*Dependencies:* –

<span id="page-16-2"></span>c*[\(RS\\_Main\\_00150\)](#page-20-1)*

*Supporting Material:*

d

17 of 23

**an adaptive application or the adaptive platform** d

install older versions.

would allow security exploitation.

AUTOSAR Adaptive Platform.

AUTOSAR AP Release 18-10

*Type:* draft

*Dependencies:* – *Use Case:* –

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

*Description:* UCM shall provide an interface to read progress of the update

take to complete the operation and if an error occurs.

<span id="page-17-3"></span>**[RS\_UCM\_00024] UCM shall provide an interface to read the state of UCM** d

*Rationale:* UCM shall provide its state to clients which can then react on changing states.

*Use Case:* One client is installing packages, another client has to wait until the state allows

<span id="page-17-2"></span>**[RS\_UCM\_00032] UCM shall provide an interface to return UCM actions history** d

*Rationale:* UCM shall provide its actions history to help AUTOSAR Adaptive Platform

*Use Case:* A developer or operator wants to investigate platform errors that could be

<span id="page-17-1"></span>**[RS\_UCM\_00006] UCM shall verify Software Package authenticity and integrity**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Description:* UCM shall provide an interface to read the status of UCM

*Description:* UCM shall provide an interface to return UCM actions history.

During a UCM operation the user would like to have an idea of how long will it

*Rationale:* Make the information available to user

the next operation.

troubleshooting.

related to UCM actions.

–

–

**using strong cryptographic techniques** d

AUTOSAR AP Release 18-10

*Description:* UCM shall check whether a package to be installed onto AUTOSAR Adaptive

*Use Case:* An untrusted origin can be an attempt to hack the AUTOSAR Adaptive Platform.

<span id="page-18-1"></span>**[RS\_UCM\_00012] UCM shall check the consistency of transferred Software Pack-**

*Rationale:* AUTOSAR Adaptive Platform shall make sure that the Software Package can

<span id="page-18-0"></span>**[RS\_UCM\_00007] UCM shall check that software dependencies are fulfilled** d

*Rationale:* AUTOSAR Adaptive Platform shall make sure that the dependencies of the

*Use Case:* Check that installed software is able to run with all needed dependencies

**[RS\_UCM\_00030] UCM shall be able to verify the updated software before acti-**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

available on AUTOSAR Adaptive Platform.

*Description:* UCM shall check dependencies configured for a Software Package.

considered package are fulfilled.

UCM shall check that provided Software Package data and content passes the cryptographic verification so that the Software Package has not been altered

*Description:* UCM shall check the consistency of the received Software Package.

be installed safely and securely.

during the transfer process.

*Rationale:* AUTOSAR Adaptive Platform shall make sure that origin of the Software

Platform is authenticated.

Package can be trusted.

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

**vation** d

19 of 23

*Use Case:*

*Supporting Material:*

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

–

<span id="page-18-2"></span>c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

*Supporting Material:*

**age** d

AUTOSAR AP Release 18-10

*Description:* UCM shall require the updated software to be executed and verified before

*Rationale:* UCM shall allow activation of updates only after it is tested that Execution Manager can execute the software successfully.

*Use Case:* Ensuring that safety-critical application can be executed and thus monitored by

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

setting it in the active state.

the Platform Health Manager.

*Type:* draft

*Dependencies:* –

–

c*[\(RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00503\)](#page-21-0)*

*Supporting Material:*

20 of 23

AUTOSAR AP Release 18-10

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

AUTOSAR AP Release 18-10

[\[RS\\_UCM\\_00008\]](#page-14-1)

[\[RS\\_UCM\\_00001\]](#page-11-1) [\[RS\\_UCM\\_00002\]](#page-8-2) [\[RS\\_UCM\\_00003\]](#page-12-0) [\[RS\\_UCM\\_00004\]](#page-13-0) [\[RS\\_UCM\\_00005\]](#page-14-2) [\[RS\\_UCM\\_00006\]](#page-17-1) [\[RS\\_UCM\\_00007\]](#page-18-0) [\[RS\\_UCM\\_00008\]](#page-14-1) [\[RS\\_UCM\\_00010\]](#page-8-3) [\[RS\\_UCM\\_00011\]](#page-8-4) [\[RS\\_UCM\\_00012\]](#page-18-1) [\[RS\\_UCM\\_00013\]](#page-9-1) [\[RS\\_UCM\\_00014\]](#page-9-2) [\[RS\\_UCM\\_00015\]](#page-10-2) [\[RS\\_UCM\\_00017\]](#page-13-1) [\[RS\\_UCM\\_00018\]](#page-15-1) [\[RS\\_UCM\\_00020\]](#page-12-1) [\[RS\\_UCM\\_00021\]](#page-14-0) [\[RS\\_UCM\\_00022\]](#page-16-1) [\[RS\\_UCM\\_00023\]](#page-16-2) [\[RS\\_UCM\\_00026\]](#page-13-2) [\[RS\\_UCM\\_00027\]](#page-15-0) [\[RS\\_UCM\\_00028\]](#page-11-2) [\[RS\\_UCM\\_00029\]](#page-12-2) [\[RS\\_UCM\\_00030\]](#page-18-2) [\[RS\\_UCM\\_00031\]](#page-16-3) [\[RS\\_UCM\\_00032\]](#page-17-2)

<span id="page-21-0"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of communication and application software at runtime.

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

22 of 23

AUTOSAR AP Release 18-10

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

AUTOSAR AP Release 18-10