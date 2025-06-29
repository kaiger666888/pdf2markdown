• Requirements on Software Updates • Requirements on Data Transfer • Requirements on Version Reporting

• Requirements on Validation

• Initial release

Configuration Management

**Document Title** Requirements on Update and

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 887

**Document Status** Final

**Part of Standard Release** 18-03

2017-03-29 18-03

2017-10-27 17-10

1 of 18

AUTOSAR AP Release 18-03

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

2 of 18

writing from the publisher.

AUTOSAR AP Release 18-03

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Constraints and assumptions](#page-6-0) 7

[5 Functional Overview](#page-7-0) 8

[6 Requirements Specification](#page-8-0) 9

[7 Requirements Tracing](#page-16-0) 17

[8 References](#page-17-0) 18

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

[6.1 Versions reporting](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [6.2 Data management](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [6.2.1 Data transfer](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [6.3 Software updates](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [6.4 Logging, progress and status](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14 [6.5 Validation](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

**Table of Contents**

3 of 18

AUTOSAR AP Release 18-03

This document specifies requirements of the AUTOSAR Adaptive Platform on the Update and Configuration Management (UCM). The motivation of UCM is to provide a standardized way to install, update and uninstall software on the adaptive platform

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

<span id="page-3-0"></span>**1 Scope of Document**

safely and securely.

4 of 18

AUTOSAR AP Release 18-03

<span id="page-4-0"></span>**2 Conventions to be used**

Traceability.

for Traceability.

5 of 18

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-17-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-17-1), chapter Support

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

AUTOSAR AP Release 18-03

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

AUTOSAR Glossary [\[2\]](#page-17-2).

6 of 18

All acronyms and abbreviations relevant for this document are included in the

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

AUTOSAR AP Release 18-03

<span id="page-6-0"></span>**4 Constraints and assumptions**

inclusion in a future release of this document.

releases.

sidered in this release:

• [\[RS\\_UCM\\_00027\]](#page-13-1)

lease.

7 of 18

This chapter lists known limitations of UCM in terms of unimplemented requirements. The intent is to provide an indication how the Adaptive Platform will evolve in future

Software Cluster Manifest referred in [\[RS\\_UCM\\_00016\]](#page-15-0) is not specified in 18-03 re-

The following requirements are described within this document but not otherwise con-

The functionality described above is subject to modification and will be considered for

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

AUTOSAR AP Release 18-03

One of the declared goals of Adaptive AUTOSAR is the ability to flexibly update the software and its configuration through local ("tester-based") or remote ("over-the-air") updates. UCM provides services for updating the software and its configuration running on Adaptive Platform. UCM is responsible for updates of Adaptive Platform Applications and changes to the Adaptive Platform itself, including all functional clusters and the underlying OS. Therefore this document includes requirements on the following

<span id="page-7-0"></span>**5 Functional Overview**

• Installation of new software:

**–** Install persistent data for the software

**–** Update persistent data for the software

**–** Remove data created by the software

• Providing information of installed software:

**–** Names of installed software

**–** Versions of installed software

**–** Software dependency check

**–** Signature verification

• Security and safety of the update process

**–** Recovery of software after failure during update process

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

• Update of already installed software:

• Uninstallation of installed software:

**–** Install software

**–** Update software

**–** Remove software

functionality:

8 of 18

AUTOSAR AP Release 18-03

<span id="page-8-0"></span>**6 Requirements Specification**

lifecycle.

c*[\(RS\\_Main\\_00150,](#page-16-1) [RS\\_Main\\_00503\)](#page-16-2)*

c*[\(RS\\_Main\\_00150,](#page-16-1) [RS\\_Main\\_00503\)](#page-16-2)*

c*[\(RS\\_Main\\_00150,](#page-16-1) [RS\\_Main\\_00503\)](#page-16-2)*

**loaded for Adaptive Platform** d

<span id="page-8-2"></span>**[RS\_UCM\_00002] UCM shall support reporting version information for an Adap-**

*Description:* The UCM shall provide functionality to retrieve version information describing

*Rationale:* Adaptive Platform shall support keeping software up-to-date through vehicles

<span id="page-8-3"></span>**[RS\_UCM\_00010] UCM shall support reporting of Software Packages down-**

software downloaded, but not activated on Adaptive Platform

downloaded and which has been already downloaded and can now be installed.

*Description:* The UCM shall provide functionality to retrieve information describing the

*Rationale:* Adaptive Platform shall support downloading data and continuing it after

*Use Case:* Retrieve list of downloaded packages to know which data still needs to be

<span id="page-8-4"></span>**[RS\_UCM\_00011] UCM shall support reporting software versions which have**

*Description:* UCM shall support reporting software versions which have been installed and will be activated when new versions are activated

*Rationale:* Adaptive Platform shall support retrieving information which software is already updated and will be activated in the switch to new versions.

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Use Case:* Retrieve list of installed software in order to check that all intended software

have been installed and is ready for activation.

**been installed and will be activated when new versions are activated** d

re-establishing a lost connection.

*Use Case:* Retrieve version information of the installed software to determine which software needs to be installed, updated or removed.

the software installed on Adaptive Platform.

<span id="page-8-1"></span>**6.1 Versions reporting**

**tive Platform** d

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Supporting*

9 of 18

*Supporting*

*Supporting*

AUTOSAR AP Release 18-03

<span id="page-9-1"></span>**[RS\_UCM\_00013] UCM shall check that it has enough resources to receive, pro-**

available on the Adaptive Platform (e.g. RAM, CPU time).

*Use Case:* Deny further transfers if no more resources for additional clients are available.

<span id="page-9-2"></span>**[RS\_UCM\_00014] UCM shall check that correct amount of data has been trans-**

*Rationale:* UCM shall make sure complete Software Package was transferred.

reserved in the downloaded request.

*Use Case:* UCM shall assure that same amount of data has been transferred as was

<span id="page-9-3"></span>**[RS\_UCM\_00015] UCM shall remove all unneeded data after Software Package**

*Rationale:* UCM shall make sure all unneeded resources are freed after Software Package

*Use Case:* At the end of update process UCM shall remove log files, stored backups for

— AUTOSAR CONFIDENTIAL —

Software Package and other temporary items created during update process.

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Description:* UCM shall remove all unneeded data such as logs, possible backups after

Software Package processing has finished

processing has finished.

*Rationale:* Adaptive Platform shall protect itself from resource starvation.

UCM shall assure that it has enough resources to receive, process and store the Software Package and associated data. Resources may be for example memory, CPU time or network sockets. The resource check only covers the installation process. It is the responsibility of the integrator creating the Software Package to ensure enough resources for actual execution are

UCM shall verify if the size of the received data is the same as the allocated amount stated in the download request in order to ensure the download was

**cess and store the Software Package and associated data** d

<span id="page-9-0"></span>**6.2 Data management**

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

c*[\(RS\\_Main\\_00150,](#page-16-1) [RS\\_Main\\_00503\)](#page-16-2)*

**ferred for the Software Package** d

*Dependencies:* [\[RS\\_UCM\\_00013\]](#page-9-1)

c*[\(RS\\_Main\\_00150,](#page-16-1) [RS\\_Main\\_00503\)](#page-16-2)*

c*[\(RS\\_Main\\_00150,](#page-16-1) [RS\\_Main\\_00503\)](#page-16-2)*

successful

*Description:*

*Supporting*

*Description:*

*Supporting*

*Material:* –

**processing has finished** d

*Type:* draft

*Dependencies:* –

*Material:* –

*Supporting*

10 of 18

AUTOSAR AP Release 18-03

<span id="page-10-2"></span>**[RS\_UCM\_00025] UCM shall support efficient streaming of Software Package**

*Rationale:* Adaptive Platform shall support updates originating from another Adaptive

**[RS\_UCM\_00019] UCM shall support simultaneous transfer from multiple clients**

*Rationale:* Adaptive Platform shall support multiple update sources. Therefore several

<span id="page-10-3"></span>**[RS\_UCM\_00001] UCM shall support installing new software on Adaptive Plat-**

*Description:* The UCM shall provide functionality to install new software on the Adaptive

*Rationale:* Adaptive Platform shall support keeping software up-to-date and to introduce

<span id="page-10-4"></span>**[RS\_UCM\_00003] UCM shall support updating installed software on Adaptive**

— AUTOSAR CONFIDENTIAL —

Introduce new functionality with new Adaptive Application or replace old functionality by replacing old Adaptive Application with new Adaptive

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

new features through out vehicles life cycle.

clients shall be able to transfer Software Packages to UCM simultaneously.

Platform. Therefore no local, e.g. file-based transfer shall be used.

*Description:* UCM shall support efficient streaming of Software Package data

*Description:* UCM shall support simultaneous transfer from multiple clients

*Use Case:* Receive Software Package(s) from a DSA.

*Use Case:* Receive Software Package(s) from a DSA.

<span id="page-10-0"></span>**6.2.1 Data transfer**

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* [\[RS\\_UCM\\_00025\]](#page-10-2)

*Supporting*

*Supporting*

*Material:* –

<span id="page-10-1"></span>**6.3 Software updates**

Platform.

Application.

c*[\(RS\\_Main\\_00150,](#page-16-1) [RS\\_Main\\_00503\)](#page-16-2)*

*Type:* draft

*Dependencies:* –

*Material:* –

*Use Case:*

*Supporting*

**Platform** d

11 of 18

c*()*

d

c*()*

**form** d

**data** d

AUTOSAR AP Release 18-03

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Supporting*

12 of 18

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

*Supporting*

life cycle.

c*[\(RS\\_Main\\_00150,](#page-16-1) [RS\\_Main\\_00503\)](#page-16-2)*

*Use Case:* Update has timed out.

c*[\(RS\\_Main\\_00150,](#page-16-1) [RS\\_Main\\_00503\)](#page-16-2)*

*Description:* UCM shall provide functionality to update already installed software.

*Use Case:* Update an application to achieve updated or fixed functionality.

*Description:* UCM shall support cancel of an update or install operation

**dates and removal of Software Packages sequentially** d

software simultaneously.

available through Persistency

Platform Application

*Rationale:* To support changing the Adaptive Application configurations.

transferred by it.

c*[\(RS\\_Main\\_00150,](#page-16-1) [RS\\_Main\\_00503\)](#page-16-2)*

**storage for an Adaptive Application** d

*Rationale:* Adaptive Platform shall support cancel of an update on user request.

*Rationale:* Adaptive Platform shall support keeping software up-to-date through vehicles

<span id="page-11-1"></span>**[RS\_UCM\_00020] UCM shall support cancel of an update or install operation** d

<span id="page-11-2"></span>**[RS\_UCM\_00026] UCM shall process installation of new Software Packages, up-**

<span id="page-11-0"></span>**[RS\_UCM\_00017] UCM shall support installing and updating the persistent data**

*Description:* The UCM shall process the persistent data in the Software Package so that it is

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Use Case:* Install an Software Package to change the configuration for an Adaptive

Adaptive Platform shall support safe installation of Software Packages, therefore it shall not be possible to apply several modifications to installed

Software Packages are transferred by multiple clients. One client starts installing, the other has to wait until installation is finished to install packages

*Description:* UCM shall process installation of new software, updates and removal of

software sequentially, i.e. not in parallel.

AUTOSAR AP Release 18-03

<span id="page-12-2"></span>**[RS\_UCM\_00004] UCM shall support uninstalling software on Adaptive Platform**

*Use Case:* Uninstall an application which will be replaced with other installed application or

<span id="page-12-3"></span>**[RS\_UCM\_00005] UCM shall make sure that persistent data owned by uninstalled**

*Description:* The UCM shall make sure that also persistent data is deleted with uninstalled

*Use Case:* Make sure install and uninstall cycle do not leave unused data and does not

<span id="page-12-0"></span>**[RS\_UCM\_00021] UCM shall support atomic activation of installed or updated**

*Description:* UCM shall support atomic activation of installed or updated packages

*Rationale:* UCM shall apply the modifications to NVM in an inactive memory area and atomically switch when the modifications are finished.

*Use Case:* After a failed remote update the Adaptive Platform recovers to the previous

<span id="page-12-1"></span>**[RS\_UCM\_00008] UCM shall support a recovery mechanism in case of failed up-**

*Description:* UCM shall assure that, in case of failed update process, the system will recover to the state it was before the update process started. *Rationale:* A failed update shall not result in a loss of desired functionality of the Adaptive

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Rationale:* Make sure the uninstall process does not leave unused data.

*Description:* The UCM shall provide functionality to uninstall already installed software. *Rationale:* Adaptive Platform shall support removing unwanted or malfunctioning software.

which is not needed anymore.

c*[\(RS\\_Main\\_00150,](#page-16-1) [RS\\_Main\\_00503\)](#page-16-2)*

c*[\(RS\\_Main\\_00150,](#page-16-1) [RS\\_Main\\_00503\)](#page-16-2)*

c*[\(RS\\_Main\\_00150,](#page-16-1) [RS\\_Main\\_00503\)](#page-16-2)*

system state.

Platform.

software.

cause memory issues.

*Type:* draft

*Dependencies:* –

*Material:* –

**software is deleted** d

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Supporting*

**packages** d

*Supporting*

**date process** d

c*()*

13 of 18

*Supporting*

d

AUTOSAR AP Release 18-03

*Dependencies:* [\[RS\\_UCM\\_00021\]](#page-12-0)

*Supporting*

*Use Case:*

*Supporting*

*Description:*

*Use Case:*

*Supporting*

**cess** d

14 of 18

*Dependencies:* –

*Material:* –

*Type:* draft

**tion.** d

*Dependencies:* –

*Material:* –

*Type:* draft

*Material:* –

**updated or uninstalled** d

*Type:* draft

system state.

configuration

c*[\(RS\\_Main\\_00150,](#page-16-1) [RS\\_Main\\_00503\)](#page-16-2)*

c*[\(RS\\_Main\\_00150,](#page-16-1) [RS\\_Main\\_00503\)](#page-16-2)*

<span id="page-13-0"></span>**6.4 Logging, progress and status**

c*[\(RS\\_Main\\_00150,](#page-16-1) [RS\\_Main\\_00503,](#page-16-2) [RS\\_Main\\_00011\)](#page-16-3)*

*Use Case:* After a failed remote update the Adaptive Platform recovers to the previous

<span id="page-13-2"></span>**[RS\_UCM\_00018] UCM shall announce when an application has been installed,**

*Description:* UCM shall make information available for other Functional Clusters that

*Rationale:* Several Functional Clusters need to be constantly aware of current Software

<span id="page-13-1"></span>**[RS\_UCM\_00027] UCM shall be able to safely recover from unexpected interrup-**

*Rationale:* UCM shall make sure that software should not be started up into inconsistent

**[RS\_UCM\_00022] UCM shall support logging of the update or installation pro-**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

reverting or by finishing the unfinished action.

*Description:* UCM shall support logging of the update or installation process

At startup UCM shall be able to identify if some action was interrupted and exited in an uncontrolled way and needs to be reverted or finished to return the

After unexpected reset or crash UCM shall identify that there was an interruption while an action was on going and UCM shall handle this by

UCM shall provide information of installed or updated application for Functional Clusters which subscribed to this information. E.g. Execution Manager to manage start of the application or for Health Manager to monitor the

software configuration has changed

functionality of the application.

software into safe state

and unsafe state

AUTOSAR AP Release 18-03

*Rationale:* UCM shall support the logging of update or installation process to enable

*Use Case:* After a failed remote or local update the user accesses log information.

**[RS\_UCM\_00023] UCM shall provide an interface to read progress of the update**

**[RS\_UCM\_00024] UCM shall provide an interface to read internal status of UCM**

*Rationale:* UCM shall provide its internal state to clients which can then react on changing

*Use Case:* One client is installing packages, another client has to wait until the state allows

<span id="page-14-1"></span>**[RS\_UCM\_00006] UCM shall check Software Package authentication during pro-**

*Description:* UCM shall check whether a package to be installed onto Adaptive Platform is

*Rationale:* Adaptive platform shall make sure that origin of the Software Package can be

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

authenticated by means of signature verification.

*Use Case:* An untrusted origin can be an attempt to hack the Adaptive Platform.

debugging of a failed update or installation

*Description:* UCM shall provide an interface to read progress of the update

*Description:* UCM shall provide an interface to read internal status of UCM

*Rationale:* Make the information available to user

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

<span id="page-14-0"></span>**6.5 Validation**

*Type:* draft

*Dependencies:* –

*Material:* –

*Supporting*

15 of 18

*Supporting*

states.

**cessing using signature verification** d

trusted.

the next operation.

*Supporting*

*Supporting*

c*()*

d

c*()*

d

c*()*

AUTOSAR AP Release 18-03

<span id="page-15-2"></span>**[RS\_UCM\_00012] UCM shall check the consistency of Software Package during**

*Description:* UCM shall check the consistency of the Software Package to be installed onto

*Rationale:* Adaptive platform shall make sure that the Software Package can be installed

Package has not been altered during the transfer process.

<span id="page-15-1"></span>**[RS\_UCM\_00007] UCM shall check that software dependencies are fulfilled** d

*Rationale:* Adaptive platform shall make sure that the dependencies of the considered

*Use Case:* Check that installed software is able to run with all needed dependencies

<span id="page-15-0"></span>**[RS\_UCM\_00016] UCM shall check installed software is consistent with provided**

*Description:* UCM shall check that all the requested Software Packages have been installed as it has been described in Software Cluster Manifest *Rationale:* UCM shall check that Software Packages content matches with provided

*Use Case:* Consistency check for activation for update which covers several Software

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Description:* UCM shall check dependencies configured for a Software Package.

UCM shall check that provided Software Package data and content matches the description given by the Software Cluster Manifest file and that the Software

c*[\(RS\\_Main\\_00150,](#page-16-1) [RS\\_Main\\_00503\)](#page-16-2)*

c*[\(RS\\_Main\\_00150,](#page-16-1) [RS\\_Main\\_00503\)](#page-16-2)*

c*[\(RS\\_Main\\_00150,](#page-16-1) [RS\\_Main\\_00503\)](#page-16-2)*

**Software Cluster Manifest** d

*Type:* draft

*Dependencies:* –

*Material:* –

*Supporting*

16 of 18

Adaptive Platform.

safely and securely.

package are fulfilled.

available on Adaptive Platform.

Software Cluster Manifest

Packages.

c*[\(RS\\_Main\\_00150,](#page-16-1) [RS\\_Main\\_00503\)](#page-16-2)*

**processing** d

*Use Case:*

*Supporting*

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Supporting*

AUTOSAR AP Release 18-03

<span id="page-16-0"></span>**7 Requirements Tracing**

of these.

17 of 18

The following table references the features specified in [\[3\]](#page-17-3) and links to the fulfillments

**Requirement Description Satisfied by**

reallocation of AUTOSAR Application Software

<span id="page-16-3"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

<span id="page-16-1"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-16-2"></span>**[RS\_Main\_00503]** AUTOSAR shall provide a Software Platform that

after production

supports adaptation of communication topology

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

AUTOSAR AP Release 18-03

[\[RS\\_UCM\\_00008\]](#page-12-1)

[\[RS\\_UCM\\_00001\]](#page-10-3) [\[RS\\_UCM\\_00002\]](#page-8-2) [\[RS\\_UCM\\_00003\]](#page-10-4) [\[RS\\_UCM\\_00004\]](#page-12-2) [\[RS\\_UCM\\_00005\]](#page-12-3) [\[RS\\_UCM\\_00006\]](#page-14-1) [\[RS\\_UCM\\_00007\]](#page-15-1) [\[RS\\_UCM\\_00008\]](#page-12-1) [\[RS\\_UCM\\_00010\]](#page-8-3) [\[RS\\_UCM\\_00011\]](#page-8-4) [\[RS\\_UCM\\_00012\]](#page-15-2) [\[RS\\_UCM\\_00013\]](#page-9-1) [\[RS\\_UCM\\_00014\]](#page-9-2) [\[RS\\_UCM\\_00015\]](#page-9-3) [\[RS\\_UCM\\_00016\]](#page-15-0) [\[RS\\_UCM\\_00017\]](#page-11-0) [\[RS\\_UCM\\_00018\]](#page-13-2) [\[RS\\_UCM\\_00020\]](#page-11-1) [\[RS\\_UCM\\_00026\]](#page-11-2) [\[RS\\_UCM\\_00027\]](#page-13-1)

[\[RS\\_UCM\\_00001\]](#page-10-3) [\[RS\\_UCM\\_00002\]](#page-8-2) [\[RS\\_UCM\\_00003\]](#page-10-4) [\[RS\\_UCM\\_00004\]](#page-12-2) [\[RS\\_UCM\\_00005\]](#page-12-3) [\[RS\\_UCM\\_00006\]](#page-14-1) [\[RS\\_UCM\\_00007\]](#page-15-1) [\[RS\\_UCM\\_00008\]](#page-12-1) [\[RS\\_UCM\\_00010\]](#page-8-3) [\[RS\\_UCM\\_00011\]](#page-8-4) [\[RS\\_UCM\\_00012\]](#page-15-2) [\[RS\\_UCM\\_00013\]](#page-9-1) [\[RS\\_UCM\\_00014\]](#page-9-2) [\[RS\\_UCM\\_00015\]](#page-9-3) [\[RS\\_UCM\\_00016\]](#page-15-0) [\[RS\\_UCM\\_00017\]](#page-11-0) [\[RS\\_UCM\\_00018\]](#page-13-2) [\[RS\\_UCM\\_00020\]](#page-11-1) [\[RS\\_UCM\\_00026\]](#page-11-2) [\[RS\\_UCM\\_00027\]](#page-13-1)

<span id="page-17-0"></span>**8 References**

<span id="page-17-1"></span>[1] System Template

<span id="page-17-3"></span>[3] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-17-2"></span>[2] Glossary

18 of 18

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_TR\_Glossary

AUTOSAR AP Release 18-03