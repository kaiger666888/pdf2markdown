Configuration Management

**Document Title** Specification of Update and

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 888

**Document Status** Final

**Part of Standard Release** 17-10

2017-10-27 17-10

1 of 13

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

2 of 13

writing from the publisher.

[1 Introduction and functional overview](#page-3-0) 4

[2 Acronyms and Abbreviations](#page-3-1) 4

[3 Related documentation](#page-3-2) 4

[4 Constraints and assumptions](#page-4-1) 5

[5 Dependencies between functional clusters](#page-4-4) 5

[6 Requirements Tracing](#page-5-0) 6

[7 Functional specification](#page-5-1) 6

[8 API specification](#page-8-1) 9

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

[8.1 Type definitions](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [8.1.1 InstallationRequestIdentifierType](#page-8-3) . . . . . . . . . . . . . . . . 9 [8.1.2 ProcessingResultType](#page-8-4) . . . . . . . . . . . . . . . . . . . . . . 9 [8.1.3 SwInfoListType](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [8.1.4 SwInfoType](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [8.1.5 PackageManagerTaskType](#page-9-2) . . . . . . . . . . . . . . . . . . . 10 [8.1.6 PackageManagerStatusType](#page-10-0) . . . . . . . . . . . . . . . . . . 11 [8.2 Service Interfaces](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [8.2.1 PackageManagement](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . 11 [8.2.1.1 Methods](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [8.2.1.2 Fields](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[7.1 Technical Overview](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [7.2 Software Package processing](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . 7 [7.2.1 Software update](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . 8 [7.2.2 Information reporting](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . 8 [7.2.3 Software update consistency](#page-8-0) . . . . . . . . . . . . . . . . . . 9

[3.1 Input documents & related standards and norms](#page-3-3) . . . . . . . . . . . . 4 [3.2 Related specification](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

[4.1 Limitations](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [4.2 Applicability to car domains](#page-4-3) . . . . . . . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

3 of 13

<span id="page-3-0"></span>**1 Introduction and functional overview**

ment functional cluster is responsible for:

in case of failure

This software specification contains the requirements, functional description and Adaptive Platform Service interfaces required to realize the Update and Configuration Management functional cluster of the AUTOSAR Adaptive Platform. The Update and Configuration Management functional cluster has the responsibility of updating, installing and removing software from an Adaptive Platform in a safe and secure way while not sacrificing the dynamic nature of the AUTOSAR Adaptive Platform. The Update and Configuration Manage-

• Checking preconditions to ensure an installation can be performed safely

• Validating the outcome of a software update to the Adaptive Platform

• Providing a way to revert the Adaptive Platform to a known functional state

In addition to updating and changing software on the Adaptive Platform, the Update and Configuration Managementcluster is also responsible for updates and changes to the Adaptive Platform itself, including all functional clusters, the

In order to allow flexibility in how the Update and Configuration Management cluster is used, it will expose its functionality via ara::com service interfaces, not direct APIs. This ensures that the user of the Update and Configuration Management

The glossary below includes acronyms and abbreviations relevant to the Update and

<span id="page-3-6"></span>UCM AUTOSAR Adaptive Update and Configuration Management

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

Configuration Management that are not included in the [\[1,](#page-3-4) AUTOSAR glossary].

functional cluster

<span id="page-3-3"></span>**3.1 Input documents & related standards and norms**

<span id="page-3-5"></span>[2] Requirements on Update and Configuration Management

underlying posix OS and it's kernel with the responsibilities defined above.

cluster does not have to be located on the same ECU.

<span id="page-3-1"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

<span id="page-3-2"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-3-4"></span>[1] Glossary

4 of 13

AUTOSAR\_RS\_UpdateAndConfigManagement

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-4-1"></span>**4 Constraints and assumptions**

transferring software packages directly to the UCM.

No security aspects are considered yet.

not considered in this release.

No restrictions to applicability.

this release.

5 of 13

validations are not considered in this release.

<span id="page-4-3"></span>**4.2 Applicability to car domains**

Management of application life cycle during update process isn't addressed in this release. Currently it is the responsibility of the Adaptive Application triggering the update

The UCM receives a locally available software package for processing. The software package is downloaded by another application, i.e. there is no ara::com interface for

Validation requirements, IE what to validate and what information is required to perform

Meta-data, configuration data or manifests contained inside a Software Package is mentioned in many places in this document. This is to showcase where such information will be stored for implementers, however the form or content of this meta-data are

A rollback to a stable version of the platform is not yet considered in this specification.

The UCM functional cluster exposes services to client applications via the ara::com middleware. The dependencies to other functional clusters hasn't been considered in

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-4-4"></span>**5 Dependencies between functional clusters**

<span id="page-4-5"></span>[3] Specification of Manifest

<span id="page-4-0"></span>**3.2 Related specification**

See chapter [3.1.](#page-3-3)

<span id="page-4-2"></span>**4.1 Limitations**

process.

[\[SWS\\_UCM\\_00001\]](#page-7-2)

[\[SWS\\_UCM\\_00004\]](#page-7-3)

[\[SWS\\_UCM\\_00003\]](#page-7-4)

[\[SWS\\_UCM\\_00002\]](#page-7-5)

[\[SWS\\_UCM\\_00002\]](#page-7-5)

[\[SWS\\_UCM\\_00005\]](#page-8-5)

[\[SWS\\_UCM\\_00007\]](#page-8-6)

[\[SWS\\_UCM\\_00008\]](#page-8-7)

The following tables reference the requirements specified in [\[2\]](#page-3-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

software on Adaptive Platform

installed software on Adaptive

stored by uninstalled software is

Package during processing

mechanism in case of failed

software information and consistently execute software updates.

To do so the following functionalities are provided:

1. Software update services (see [7.2.1\)](#page-7-0)

One of the declared goals of Adaptive AUTOSAR is the ability to flexibly update the software and its configuration through over-the-air updates. The UCM is therefor responsible for updates of Adaptive Platform Applications and changes to the Adaptive Platform itself, including all functional clusters and the underlying OS. To support changes in the software on an Adaptive Platform the UCM functional cluster realizes an Adaptive Platform service that handles software update requests. The UCM functional cluster provides service interfaces that expose its functionality to retrieve Adaptive Platform

2. An interface for querying the Adaptive Platform on its currently installed software

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

3. Update consistency checks along with precondition checks (see [7.2.3\)](#page-8-0)

of a Software Package

update process

software information for an

Adaptive Platform

<span id="page-5-3"></span>**[RS\_UCM\_00001]** UCM shall support installing new

<span id="page-5-7"></span>**[RS\_UCM\_00002]** UCM shall support reporting

<span id="page-5-6"></span>**[RS\_UCM\_00003]** UCM shall support updating

Platform

<span id="page-5-4"></span>**[RS\_UCM\_00004]** UCM shall support uninstalling software

<span id="page-5-5"></span>**[RS\_UCM\_00005]** UCM shall make sure that data

deleted

<span id="page-5-9"></span>**[RS\_UCM\_00007]** UCM shall check dependencies

<span id="page-5-10"></span>**[RS\_UCM\_00008]** UCM shall support recovering

<span id="page-5-1"></span>**7 Functional specification**

<span id="page-5-2"></span>**7.1 Technical Overview**

(see [7.2.2\)](#page-7-1)

6 of 13

<span id="page-5-8"></span>**[RS\_UCM\_00006]** UCM shall validate Software

<span id="page-5-0"></span>**6 Requirements Tracing**

• retrieve software updates via the Diagnostic Protocol or expose diagnostic services via UDS. This could be implemented by a Diagnostic Application or

• initiate the update process. UCM realizes a service interface to achieve this op-

• verify that the vehicle is in a correct state before executing a software update

• communicate with other Adaptive Platforms or Classic Platforms within the vehicle. Therefore management of software dependencies between different physical

However the UCM functional cluster is not responsible to:

procedure on demand.

another Adaptive Platform application, see Figure [7.1.](#page-6-1)

eration but it is not the initiator of the update process.

or virtual ECU software platforms is out of UCM's scope.

**Vehicle**

«device» **Adaptive ECU**

**AUTOSAR Adaptive Application Layer App A App B App ...**

**AUTOSAR Adaptive Platform Services + Foundation**

**ŝĂŐŶŽƐƚŝĐ Application**

«ServiceProvider» **UCM**

<span id="page-6-0"></span>**7.2 Software Package processing**

Software Package.

7 of 13

AUTOSAR AP Release 17-10

**Server**

**Offboard Diagnostic Client**

**Cloud**

«Image»

«Image»

«optional»

**Diagnostic** DoIP socket

**Manager (DM)**

<span id="page-6-1"></span>**Figure 7.1: Architecture overview for diagnostic use case**

This section presents a short summary of the relationship between the UCM and the

Beside application and configuration data each Software Package contains a manifest providing meta data like package name, version and other meta information needed for processing the package. As described in [\[3\]](#page-4-5) manifests are specified by

— AUTOSAR CONFIDENTIAL —

«Image»

CAN, CAN-FD, Ethernet

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

a meta model which already foresees to put meta data of a Uploadable Software Package below meta-class SoftwareCluster. As for now a SoftwareCluster

The data content of a Software Package can contain, for example, one or several Adaptive Applications, kernel or firmware updates, or updated configuration and cali-

The specification of the UCM functional cluster covers the basic functionality of a package manager, similar to the ones found in Linux based system, i.e. the UCM realizes

**[SWS\_UCM\_00001] Software installation** d The method ProcessSwPackage in the service interface sub:PackageManagement provided by the UCM shall expose the functionality for installing a Software Package. In this case the Software Pack-

<span id="page-7-5"></span>**[SWS\_UCM\_00002] Software uninstallation** d UCM provides a service interface that shall expose the functionality to uninstall software from the Adaptive Platform. In this case the contents of the Software Package is configuration data that describes which data to remove from the Adaptive Platform. In addition, the uninstallation process shall purge the persisted data owned by the removed applications contained in

<span id="page-7-4"></span>**[SWS\_UCM\_00003] Software update** d UCM shall provide a service interface that exposes the functionality in order to update the software of the Adaptive Platform. In this case the Software Package is modifying software currently present on the

<span id="page-7-3"></span>**[SWS\_UCM\_00004] Report software information** d To realize a coherent update process UCM shall provide a service interface, (GetInstalledSw), that enables querying the Adaptive Platform about its current software information. c*[\(RS\\_UCM\\_00002\)](#page-5-7)*

**[SWS\_UCM\_00006] Software update action reporting** d In order to indicate the status of an update action the UCM functional cluster shall provide a reporting mechanism that indicates a software update action success or failure on the action completion (see

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-7-2"></span>the installation, update or uninstallation of software on an Adaptive Platform.

age is extending the Adaptive Platform with new software. c*[\(RS\\_UCM\\_00001\)](#page-5-3)*

the Software Package. c*[\(RS\\_UCM\\_00004,](#page-5-4) [RS\\_UCM\\_00005\)](#page-5-5)*

Adaptive Platform. c*[\(RS\\_UCM\\_00003\)](#page-5-6)*

<span id="page-7-1"></span>**7.2.2 Information reporting**

GetInstallationResult). c*()*

8 of 13

does not yet specify properties specific for UCM.

bration data.

<span id="page-7-0"></span>**7.2.1 Software update**

The specification of the UCM describes the functional cluster behavior and interfaces that ensure the consistency of the Adaptive Platform software during and after the software modifications. In the following requirements a software update action is a software installation, uninstallation or update (see [\[SWS\\_UCM\\_00001\]](#page-7-2), [\[SWS\\_UCM\\_00002\]](#page-7-5)

**[SWS\_UCM\_00005] Software Package content validation** d To realize a coherent update process the UCM shall validate the Software Package before executing a

<span id="page-8-6"></span>**[SWS\_UCM\_00007] Software Package dependency validation** d To realize a coherent update process the UCM shall validate that the dependencies for the Software Package are met on the Adaptive Platform before executing a software update action.

<span id="page-8-7"></span>**[SWS\_UCM\_00008] Recovery mechanism** d As the UCM functional cluster cannot guarantee a fail-safe update action, a recovery functionality shall be implemented by the UCM. The recovery process must revert the Adaptive Platform software to a previous known functional state, e.g. by restoring a file system snapshot created before the

software update action by use of cryptographic signatures. c*[\(RS\\_UCM\\_00006\)](#page-5-8)*

<span id="page-8-0"></span>**7.2.3 Software update consistency**

<span id="page-8-5"></span>and [\[SWS\\_UCM\\_00003\]](#page-7-4)).

c*[\(RS\\_UCM\\_00007\)](#page-5-9)*

update action. c*[\(RS\\_UCM\\_00008\)](#page-5-10)*

<span id="page-8-1"></span>**8 API specification**

This chapter lists of types provided by the [UCM](#page-3-6).

*Name* InstallationRequestIdentifierType

installation request.

*Description* Represents a handle identifier used to reference a particular

*Description* Represents the result of processing a software package.

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-8-3"></span>**8.1.1 InstallationRequestIdentifierType**

*Name* ProcessingResultType

<span id="page-8-2"></span>**8.1 Type definitions**

*Kind* Type *Derived from* uint32

<span id="page-8-4"></span>**8.1.2 ProcessingResultType**

*Kind* Type *Derived from* uint8

9 of 13

SUCCESS 0x00 Software package has been

INVALID\_MANIFEST 0x01 Package manifest could not

INSUFFICIENT\_MEMORY 0x02 Not a enough disk space to

MISSING\_DEPENDENCIES 0x03 Package dependencies are

0xFF

RESERVED 0x04-

*Description* Represents a list of software packages that are described with their

*Description* Represents the information of a single software package needed for

— AUTOSAR CONFIDENTIAL —

*Name Type Description*

Name String Name of the software

Version String Version of the software

<span id="page-9-0"></span>**8.1.3 SwInfoListType**

*Kind* Type

<span id="page-9-1"></span>**8.1.4 SwInfoType**

*Name* SwInfoListType

*Name* SwInfoType

<span id="page-9-2"></span>**8.1.5 PackageManagerTaskType**

*Kind* Type *Derived from* uint8

10 of 13

*Name* PackageManagerTaskType

*Kind* Struct

*Derived from* List of type SwInfoType

name and version.

package management

*Description* Represents what task is currently executing

AUTOSAR AP Release 17-10

successfully processed.

perform installation.

Reserved for future use.

be read.

not fulfilled.

package

package

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

IDLE 0x00 No task is being executed INSTALL 0x01 Installation, Update or

ROLLBACK 0x02 Update has failed and

0xFF

READY 0x00 UCM is ready to start a new

BUSY 0x01 UCM is currently in the

FINISHING 0x02 All packages have been

ABORTING 0x03 Package installation failed,

0xFF

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

RESERVED 0x03-

*Description* Represents the state of current installation process

RESERVED 0x04-

This service interface offers methods for basic package management tasks.

— AUTOSAR CONFIDENTIAL —

<span id="page-10-0"></span>**8.1.6 PackageManagerStatusType**

*Kind* Type *Derived from* uint8

<span id="page-10-1"></span>**8.2 Service Interfaces**

<span id="page-10-2"></span>**8.2.1 PackageManagement**

*Name* ProcessSwPackage

<span id="page-10-3"></span>**8.2.1.1 Methods**

11 of 13

*Name* PackageManagerStatusType

AUTOSAR AP Release 17-10

Uninstallation is currently in

recovery is in process

installation process

process

unused)

middle of an installation

installed, but the update hasn't been committed yet (this state is currently

and UCM is currently

recovering to the previously working configuration (this state is currently unused)

Reserved for future use.

Reserved for future use.

progress

*Description* File path of the SW

*Description* Size of the SW package

*Description* Checksum of the SW

*Type* Variable size array of uint8

*Description* Handle ID for the

*Type* String

*Type* Uint64

*Direction* IN

*Direction* IN

*Direction* IN

*Direction* OUT

*Type* Uint32

*Direction* IN

*Direction* OUT

*Type* String

*Direction* OUT

*Direction* OUT

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

*Description* Read a SW Package and process it. The installation steps are derived from the description of the SW package meta data.

*Description* This method returns the result after a SW package has been processed.

*Description* This method returns the installed SW packages on the same adaptive

— AUTOSAR CONFIDENTIAL —

FilePath

*Parameters*

*Parameters*

SizeOfPackage

InstallationRequestId

InstallationRequestId

Checksum

*Name* GetInstallationResult

Result

*Name* GetInstalledSw

*Parameters* InstalledSw

12 of 13

LogFilePath

platform instance.

AUTOSAR AP Release 17-10

package archive

package archive

installation request

*Type* InstallationRequestIdentifierType

*Description* Handle ID of the request

*Description* Result of the processing *Type* ProcessingResultType

*Description* File path of the log file

*Description* List of installed software

*Type* SwInfoListType

that contains the log messages of the SW package processing

(name and version)

*Description* Contains the current status of the package management unit.

*Description* Contains the current task of the package management unit.

— AUTOSAR CONFIDENTIAL —

Document ID 888: AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-12-0"></span>**8.2.1.2 Fields**

*Name* CurrentStatus

*Name* CurrentTask

*HasGetter* yes *HasSetter* no *HasNotifier* yes

*HasGetter* yes *HasSetter* no *HasNotifier* yes

13 of 13

*Type* PackageManagerStatusType

*Type* PackageManagerTaskType