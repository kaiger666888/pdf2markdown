and Configuration Management

• Initial release from split of SWS UCM

• Vehicle dependency handling

• VSM interface refactoring

**Document Title** Specification of Vehicle Update

**Document Change History**

1 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

document

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1090

Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Management

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other Functional Clusters](#page-9-0) 10

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-14-0) 15

[7.1 Functional cluster life-cycle](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 Startup](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.3 Shutdown](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4 Technical Overview](#page-14-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.5 V-UCM general behavior](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.6 UCM identification](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.7 V-UCM Software Packages transfer or streaming](#page-17-0) . . . . . . . . . . . . 18 [7.8 V-UCM retry strategy](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.9 Adaptive Applications interacting with V-UCM](#page-19-0) . . . . . . . . . . . . . . 20 [7.9.1 OTA Client](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.9.2 Vehicle Driver Interface](#page-21-0) . . . . . . . . . . . . . . . . . . . . . 22 [7.9.3 Vehicle State Manager](#page-22-0) . . . . . . . . . . . . . . . . . . . . . 23 [7.9.4 Flashing Adapter](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.9.5 UCM Diagnostic Application](#page-24-1) . . . . . . . . . . . . . . . . . . 25 [7.9.6 Non Adaptive Platform update](#page-26-0) . . . . . . . . . . . . . . . . . 27 [7.9.6.1 D-PDU API implementation support](#page-26-1) . . . . . . . . . 27 [7.9.6.2 Not required D-PDU API concepts](#page-27-0) . . . . . . . . . . 28 [7.9.6.3 Not required D-PDU API functions](#page-27-1) . . . . . . . . . . 28

[7.9.6.4 Classic platform update with V-UCM and diagnostic](#page-29-0)

[7.10 Status reporting](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.10.1 States](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.10.2 States Transitions](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.11 Campaign cancelling](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.12 Campaign Reporting](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.13 Content of Vehicle Package](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . 39

3 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[tool](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . 8 [3.2 Further applicable specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Known limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 Provided Interfaces](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2 Required Interfaces](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

Management

[7.14 Vehicle update security and confidentiality](#page-40-0) . . . . . . . . . . . . . . . . 41

[8 API specification](#page-41-0) 42

[9 Service Interfaces](#page-42-0) 43

[10 Configuration](#page-65-0) 66

[A Mentioned Manifest Elements](#page-66-0) 67

[B Platform Extension API \(normative\)](#page-73-0) 74

[C Interfaces to other Functional Clusters \(informative\)](#page-74-0) 75

4 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[C.1 Overview](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [C.2 Interface Tables](#page-74-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75

[10.1 Default Values](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [10.2 Semantic Constraints](#page-65-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66

[9.1 Type definitions](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [9.1.1 CampaignHistoryType](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . 45 [9.1.2 CampaignHistoryVectorType](#page-45-0) . . . . . . . . . . . . . . . . . . 46 [9.1.3 CampaignResultType](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . 46 [9.1.4 UCMMasterResolutionVectorType](#page-45-2) . . . . . . . . . . . . . . . 46 [9.1.5 UCMMasterResolutionType](#page-46-0) . . . . . . . . . . . . . . . . . . . 47 [9.1.6 UCMStepErrorVectorType](#page-46-1) . . . . . . . . . . . . . . . . . . . . 47 [9.1.7 UCMStepErrorType](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . 48 [9.1.8 SoftwarePackageStepType](#page-47-1) . . . . . . . . . . . . . . . . . . . 48 [9.1.9 UCMHistoryType](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . . . 48 [9.1.10 UCMHistoryVectorType](#page-48-0) . . . . . . . . . . . . . . . . . . . . . 49 [9.1.11 CampaignStateType](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . 49 [9.1.12 TransferStateType](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . 50 [9.1.13 SafetyConditionType](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . 50 [9.1.14 VehicleConditionCollectionType](#page-49-2) . . . . . . . . . . . . . . . . 50 [9.1.15 VehicleConditionType](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . 51 [9.1.16 SafetyStateType](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . 51 [9.1.17 SwNameVersionVectorType](#page-50-2) . . . . . . . . . . . . . . . . . . . 51 [9.1.18 VehicleUCMInfo](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [9.1.19 UCMIdentifiersAndVersionsType](#page-51-1) . . . . . . . . . . . . . . . . 52 [9.1.20 SwPackageDescType](#page-51-2) . . . . . . . . . . . . . . . . . . . . . . 52 [9.1.21 SwPackageDescVectorType](#page-52-0) . . . . . . . . . . . . . . . . . . 53 [9.2 Provided Service Interfaces](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . 53 [9.2.1 Vehicle Package Management](#page-52-2) . . . . . . . . . . . . . . . . . 53 [9.2.2 Vehicle Driver Application Interface](#page-58-0) . . . . . . . . . . . . . . 59 [9.2.3 Vehicle State Manager](#page-61-0) . . . . . . . . . . . . . . . . . . . . . 62 [9.3 Required Interface](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [9.4 Application Errors](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [9.4.1 Application Error Domain](#page-63-1) . . . . . . . . . . . . . . . . . . . . 64 [9.4.1.1 UCMErrorDomain](#page-63-2) . . . . . . . . . . . . . . . . . . . 64

Management

[D Packages distribution within vehicle detailed sequence examples](#page-75-0) 76

[E Security Analysis of Installation and Update](#page-86-0) 87

[F Demonstrator Examples](#page-88-0) 89

[G Change history of AUTOSAR traceable items](#page-115-0) 116

5 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[lease R23-11](#page-115-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [G.1.1 Added Specification Items in R23-11](#page-115-2) . . . . . . . . . . . . . . 116 [G.1.2 Changed Specification Items in R23-11](#page-118-0) . . . . . . . . . . . . 119 [G.1.3 Deleted Specification Items in R23-11](#page-118-1) . . . . . . . . . . . . . 119 [G.1.4 Added Constraints in R23-11](#page-119-0) . . . . . . . . . . . . . . . . . . 120 [G.1.5 Changed Constraints in R23-11](#page-119-1) . . . . . . . . . . . . . . . . 120 [G.1.6 Deleted Constraints in R23-11](#page-119-2) . . . . . . . . . . . . . . . . . 120

[G.1 Traceable item history of this document according to AUTOSAR Re-](#page-115-1)

[E.1 Securing Vehicle Package](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . . 87 [E.2 Securing Calls to V-UCM](#page-86-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [E.3 Suppressing Call to V-UCM](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . 88 [E.4 Resource Starvation](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88

[D.1 Collect information of present Software Clusters in vehicle](#page-75-1) . . . . . . . 76 [D.2 Action computation](#page-75-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [D.2.1 Pull package from Backend into vehicle](#page-76-0) . . . . . . . . . . . . 77 [D.2.2 Push package from backend into vehicle](#page-77-0) . . . . . . . . . . . 78 [D.3 Packages transfer from backend into targeted UCM](#page-78-0) . . . . . . . . . . . 79 [D.4 Package processing](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [D.5 Package activation](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [D.6 Package rollback](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [D.7 Campaign reporting](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86

Management

<span id="page-5-0"></span>**1 Introduction and functional overview**

document includes requirements on the following functionalities:

[Cluster](#page-6-9)s involved in the update campaign

• Interact with Human Driver about update campaign:

• Provide information of installed software in vehicle

• Provide information of update campaigns history

**–** Authenticate [Vehicle Package](#page-6-5)

patch them to targeted [ECU](#page-6-7)s

• Interact with [Vehicle State Manager](#page-6-8):

fore starting campaign

• Interact with [Backend](#page-6-3) to:

[Package](#page-6-5)

campaign

• Recovery in case of failure

in [Vehicle Package](#page-6-5)

This specification describes the functionality, API and the configuration for the AU-TOSAR functional cluster [Vehicle Update and Configuration Management](#page-6-1) which belongs to the [AUTOSAR Adaptive Platform](#page-6-2) Services. One of the declared goals of the [AUTOSAR Adaptive Platform](#page-6-2) is the ability to flexibly update the software and its configuration through local ("tester-based") or remote ("over-the-air") updates. [V-UCM](#page-6-1) provides services for updating the software and its configuration in a vehicle. [V-UCM](#page-6-1) is coordinating an update campaign within the vehicle. Therefore this

**–** Identify [Software Clusters](#page-6-4) that could be updated, installed or removed

**–** Confirm dependencies between [Software Clusters](#page-6-4) within vehicle be-

**–** Inform [Backend](#page-6-3) of needed [Software Packages](#page-6-6), receives them and dis-

**–** Inform which safety conditions that have to be applied according to [Vehicle](#page-6-5)

**–** Share the computed vehicle state to other Applications or [Functional](#page-6-9)

**–** Provides campaign state to trigger interaction with Human during update

**–** Get vehicle modification approval or consent from Human when configured

6 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Management

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

ule that are not included in the AUTOSAR TR Glossary.

<span id="page-6-14"></span>Application Error Errors returned by UCM Boot options Boot Manager Configuration VCI Vehicle Communication Interface

<span id="page-6-19"></span>RDF Root Description File MDF Module Description File

refer to the correct document.

**Term Description:**

<span id="page-6-22"></span><span id="page-6-21"></span><span id="page-6-15"></span><span id="page-6-13"></span><span id="page-6-11"></span><span id="page-6-9"></span><span id="page-6-7"></span><span id="page-6-6"></span><span id="page-6-5"></span><span id="page-6-4"></span><span id="page-6-2"></span>Adaptive Application see AUTOSAR TR Glossary AUTOSAR Adaptive Platform see AUTOSAR TR Glossary AUTOSAR Classic Platform see AUTOSAR TR Glossary Functional Cluster see AUTOSAR TR Glossary Service see AUTOSAR TR Glossary Electronic Control Unit see AUTOSAR TR Glossary Machine see AUTOSAR TR Glossary Manifest see AUTOSAR TR Glossary Software Package see AUTOSAR TR Glossary Software Cluster see AUTOSAR TR Glossary Vehicle Package see AUTOSAR TR Glossary Vehicle State Manager see [\[1\]](#page-7-3) AUTOSAR Glossary

<span id="page-6-10"></span>DM AUTOSAR Adaptive Diagnostic Management UCM Update and Configuration Management

<span id="page-6-3"></span>Backend Backend is a server hosting Software Packages

<span id="page-6-18"></span><span id="page-6-17"></span>MVCI Modular Vehicle Communication Interface

The glossary below includes acronyms and abbreviations relevant to the [V-UCM](#page-6-1) mod-

<span id="page-6-1"></span>V-UCM V-UCM is distributing packages and coordinating an update cam-

<span id="page-6-12"></span>OTA Client OTA Client is an Adaptive Application in communication with Backend Over The Air

<span id="page-6-20"></span>Vehicle Driver Application Vehicle Driver Application is an Adaptive Application in commu-

<span id="page-6-16"></span>D-PDU API Diagnostic Protocol Data Unit Application Programming Interface

integrity check verification method proving there has not been any alteration of

dependency check verification method proving that all configured dependencies will

Below acronyms and abbreviations relevant for this document are included in the AU-TOSAR TR Glossary. This is to avoid duplicate definition of the technical term. And to

<span id="page-6-8"></span>**Table 2.1: Reference to Technical Terms**

7 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

be fulfilled after finishing the activation.

the artefact content

paign in a vehicle (former name was UCM Master)

nication with Vehicle Driver Human to Machine Interface

Management

<span id="page-7-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_AP\_RS\_General

AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-7-8"></span>[6] Explanation of Adaptive Platform Design AUTOSAR\_AP\_EXP\_PlatformDesign

<span id="page-7-2"></span>**3.2 Further applicable specification**

AUTOSAR\_AP\_TPS\_ManifestSpecification

<span id="page-7-9"></span>[7] Specification of Manifest

for implementation of [V-UCM](#page-6-1).

<span id="page-7-3"></span>[1] Glossary

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-7-4"></span>[2] General Requirements specific to Adaptive Platform

<span id="page-7-5"></span>[3] Explanation of Adaptive Platform Software Architecture

<span id="page-7-7"></span>[5] Specification of Update and Configuration Management

<span id="page-7-6"></span>[4] Requirements on Vehicle Update and Configuration Management AUTOSAR\_AP\_RS\_VehicleUpdateAndConfigurationManagement

AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

AUTOSAR provides a general specification [\[2\]](#page-7-4) which is also applicable for [V-UCM](#page-6-1). The specification RS General shall be considered as additional and required specification

8 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Management

<span id="page-8-0"></span>**4 Constraints and assumptions**

<span id="page-8-2"></span>**4.2 Applicability to car domains**

9 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-8-1"></span>**4.1 Known limitations**

No restrictions to applicability.

No limitations

Management

<span id="page-9-0"></span>**5 Dependencies to other Functional Clusters**

Vehicle Update and Configuration Management.

*Interface Functional Cluster Purpose*

provided in [\[3\]](#page-7-5).

No provided interfaces

<span id="page-9-1"></span>**5.1 Provided Interfaces**

<span id="page-9-2"></span>**5.2 Required Interfaces**

+ GetCurrentTime() + GetRateDeviation()

daemon-based

<span id="page-9-3"></span>daemon-based

**other Functional Clusters**

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

«aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

«use» «aapRequiredPort»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

> «aapFunctionalCluster» Time Synchronization

This chapter provides an overview of the dependencies to other Functional Clusters in the AUTOSAR Adaptive Platform. Section [5.1](#page-9-1) ["Provided Interfaces"](#page-9-1) lists the interfaces provided by Vehicle Update and Configuration Management to other Functional Clusters. Section [5.2](#page-9-2) ["Required Interfaces"](#page-9-2) lists the interfaces required by

A detailed technical architecture documentation of the AUTOSAR Adaptive Platform is

**Table 5.1: Interfaces provided to other Functional Clusters**

+ DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

«aapFunctionalCluster» Vehicle Update and Configuration Management

> + RecoverFile() + ResetFile()

**Figure 5.1: Interfaces required by Vehicle Update and Configuration Management from**

10 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

«aapAPI,aapPortInterface» FileStorage

«use» «aapRequiredPort»

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

> «aapFunctionalCluster» Persistency

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«use» «aapRequiredPort»

Management

«aapAPI,aapNativeInterface» CryptoStack

«aapFunctionalCluster» Cryptography

daemon-based

«aapAPI,aapNativeInterface» ExecutionClient

«use» «use» «use»

«aapFunctionalCluster» Vehicle Update and Configuration Management

+ ReportExecutionState(ExecutionState): Result

«aapFunctionalCluster» Execution Management

**Figure 5.2: Interfaces required by Vehicle Update and Configuration Management from**

Figures [5.1](#page-9-3) and [5.2](#page-10-0) show the interfaces required by Vehicle Update and Configuration Management from other Functional Clusters within the AUTOSAR

«aapFunctionalCluster»

«use» «aapRequiredPort»

«aapAPI,aapAraComServiceInterface» PackageManagement

Adaptive Application «aapFunctionalCluster»

<span id="page-10-1"></span>**Figure 5.3: Interfaces required by Vehicle Update and Configuration Management from**

11 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

«aapProvidedPort» «aapProvidedPort»

Update and Configuration Management

daemon-based

Vehicle Update and Configuration Management daemon-based

«aapAccessControlled, aapServiceField»

«aapAccessControlled, aapServiceMethod»

+ CurrentStatus

+ GetSwClusterChangeInfo() + GetSwClusterInfo() + GetSwClusterManifestInfo() + GetSwPackages() + GetSwProcessProgress() + ProcessSwPackage() + RevertProcessedSwPackages()

Flashing Adapter

+ Activate() + Cancel() + DeleteTransfer() + Finish() + GetHistory() + GetId()

+ Rollback() + TransferData() + TransferExit() + TransferStart()

**Update and Configuration Management**

+ Create()

daemon-based

«aapAPI,aapNativeInterface» Logger

<span id="page-10-0"></span>«aapFunctionalCluster» Log and Trace

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

**other Functional Clusters**

Adaptive Platform.

daemon-based

Management

authenticity of Vehicle Packages.

received software packages.

received software packages.

received software packages.

received software packages.

PackageManagement This interface is used to control different Update and

inside Vehicle Update and Configuration Management to report their execution state to Execution

shall use this interface to log standardized messages.

should use this interface to store files, for example

should use this interface to store its internal state.

should use this interface to store files, for example

should use this interface to store its internal state.

should use this interface to store files, for example

should use this interface to store files, for example

Configuration Management instances and e.g., applications implementing the same interface located within the vehicle that act as an adapter to install software packages on third-party systems. Vehicle Update and Configuration Management is able to differentiate between the service instances by matching the result of GetId with an ID provided in a Software Package.

shall use this interface to get latest timestamp.

ExecutionClient This interface shall be used by the daemon process(es)

Management.

Figure [5.3](#page-10-1) shows the interfaces required by Vehicle Update and Configura-

Cryptography CryptoStack This interface may be used e.g., to verify the integrity and

Log and Trace Logger Vehicle Update and Configuration Management

Persistency FileStorageOperations Vehicle Update and Configuration Management

Persistency KeyValueStorageOperations Vehicle Update and Configuration Management

Persistency FileStorage Vehicle Update and Configuration Management

Persistency KeyValueStorage Vehicle Update and Configuration Management

Persistency ReadAccessor Vehicle Update and Configuration Management

Persistency ReadWriteAccessor Vehicle Update and Configuration Management

Time Synchronization SynchronizedTimeBaseConsumer Vehicle Update and Configuration Management

**Table 5.2: Interfaces required from other Functional Clusters**

12 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

tion Management from Update and Configuration Management.

*Functional Cluster Interface Purpose*

Execution Management

Update and Configuration Management

Management

[\[SWS\\_VUCM\\_01011\]](#page-17-1)

[\[SWS\\_VUCM\\_01279\]](#page-37-5)

[\[SWS\\_VUCM\\_00181\]](#page-52-3) [\[SWS\\_VUCM\\_00182\]](#page-58-1) [\[SWS\\_VUCM\\_00268\]](#page-51-3) [\[SWS\\_VUCM\\_00269\]](#page-52-4) [\[SWS\\_VUCM\\_01101\]](#page-20-0) [\[SWS\\_VUCM\\_01103\]](#page-20-1) [\[SWS\\_VUCM\\_01120\]](#page-22-1) [\[SWS\\_VUCM\\_01135\]](#page-22-2) [\[SWS\\_VUCM\\_01218\]](#page-33-1) [\[SWS\\_VUCM\\_01311\]](#page-39-0)

[\[SWS\\_VUCM\\_00181\]](#page-52-3) [\[SWS\\_VUCM\\_00182\]](#page-58-1) [\[SWS\\_VUCM\\_00251\]](#page-44-1) [\[SWS\\_VUCM\\_00252\]](#page-45-3) [\[SWS\\_VUCM\\_00253\]](#page-47-3) [\[SWS\\_VUCM\\_00254\]](#page-48-2) [\[SWS\\_VUCM\\_00255\]](#page-47-4) [\[SWS\\_VUCM\\_00256\]](#page-46-2) [\[SWS\\_VUCM\\_00290\]](#page-47-5) [\[SWS\\_VUCM\\_00291\]](#page-46-3) [\[SWS\\_VUCM\\_00296\]](#page-45-4) [\[SWS\\_VUCM\\_00304\]](#page-45-5) [\[SWS\\_VUCM\\_01247\]](#page-37-1) [\[SWS\\_VUCM\\_01248\]](#page-37-2) [\[SWS\\_VUCM\\_01266\]](#page-37-3) [\[SWS\\_VUCM\\_01267\]](#page-37-4) [\[SWS\\_VUCM\\_01268\]](#page-38-1) [\[SWS\\_VUCM\\_01269\]](#page-38-2)

[\[SWS\\_VUCM\\_00178\]](#page-52-5) [\[SWS\\_VUCM\\_00181\]](#page-52-3) [\[SWS\\_VUCM\\_00183\]](#page-61-1) [\[SWS\\_VUCM\\_00210\]](#page-33-2) [\[SWS\\_VUCM\\_00297\]](#page-18-1) [\[SWS\\_VUCM\\_00298\]](#page-18-2) [\[SWS\\_VUCM\\_00307\]](#page-51-4) [\[SWS\\_VUCM\\_00308\]](#page-51-5) [\[SWS\\_VUCM\\_01013\]](#page-17-2) [\[SWS\\_VUCM\\_01018\]](#page-17-3) [\[SWS\\_VUCM\\_01020\]](#page-18-3) [\[SWS\\_VUCM\\_01119\]](#page-20-2) [\[SWS\\_VUCM\\_01122\]](#page-26-2) [\[SWS\\_VUCM\\_01123\]](#page-26-3) [\[SWS\\_VUCM\\_01124\]](#page-26-4) [\[SWS\\_VUCM\\_01131\]](#page-28-0) [\[SWS\\_VUCM\\_01132\]](#page-28-1) [\[SWS\\_VUCM\\_01177\]](#page-48-3) [\[SWS\\_VUCM\\_01178\]](#page-49-3) [\[SWS\\_VUCM\\_01204\]](#page-32-1) [\[SWS\\_VUCM\\_01205\]](#page-14-5) [\[SWS\\_VUCM\\_01207\]](#page-33-3) [\[SWS\\_VUCM\\_01209\]](#page-33-4) [\[SWS\\_VUCM\\_01212\]](#page-33-5) [\[SWS\\_VUCM\\_01214\]](#page-33-6) [\[SWS\\_VUCM\\_01215\]](#page-33-7) [\[SWS\\_VUCM\\_01216\]](#page-33-8) [\[SWS\\_VUCM\\_01217\]](#page-33-9) [\[SWS\\_VUCM\\_01218\]](#page-33-1) [\[SWS\\_VUCM\\_01219\]](#page-34-0) [\[SWS\\_VUCM\\_01220\]](#page-34-1) [\[SWS\\_VUCM\\_01221\]](#page-34-2) [\[SWS\\_VUCM\\_01222\]](#page-34-3) [\[SWS\\_VUCM\\_01227\]](#page-34-4) [\[SWS\\_VUCM\\_01228\]](#page-34-5) [\[SWS\\_VUCM\\_01229\]](#page-35-0) [\[SWS\\_VUCM\\_01234\]](#page-35-1) [\[SWS\\_VUCM\\_01236\]](#page-35-2) [\[SWS\\_VUCM\\_01239\]](#page-35-3) [\[SWS\\_VUCM\\_01240\]](#page-35-4) [\[SWS\\_VUCM\\_01241\]](#page-35-5) [\[SWS\\_VUCM\\_01242\]](#page-35-6) [\[SWS\\_VUCM\\_01243\]](#page-36-1) [\[SWS\\_VUCM\\_01244\]](#page-36-2) [\[SWS\\_VUCM\\_01246\]](#page-36-3) [\[SWS\\_VUCM\\_01270\]](#page-36-4) [\[SWS\\_VUCM\\_01271\]](#page-36-5) [\[SWS\\_VUCM\\_01272\]](#page-23-0) [\[SWS\\_VUCM\\_01273\]](#page-37-6) [\[SWS\\_VUCM\\_01274\]](#page-37-7) [\[SWS\\_VUCM\\_01276\]](#page-35-7) [\[SWS\\_VUCM\\_01277\]](#page-36-6) [\[SWS\\_VUCM\\_01303\]](#page-39-1) [\[SWS\\_VUCM\\_01305\]](#page-40-2)

[\[SWS\\_VUCM\\_CONSTR\\_00003\]](#page-21-1) [\[SWS\\_VUCM\\_CONSTR\\_00005\]](#page-23-1) [\[SWS\\_VUCM\\_CONSTR\\_00006\]](#page-23-2) [\[SWS\\_VUCM\\_CONSTR\\_00009\]](#page-23-3) [\[SWS\\_VUCM\\_CONSTR\\_00011\]](#page-24-2) [\[SWS\\_VUCM\\_CONSTR\\_00015\]](#page-23-4) [\[SWS\\_VUCM\\_CONSTR\\_00018\]](#page-16-2)

5

13 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[\[SWS\\_VUCM\\_CONSTR\\_00013\]](#page-40-1)

The following tables reference the requirements specified in [\[4\]](#page-7-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

resources to receive, process and store the Software Package and

information of a complete vehicle

update in a vehicle across multiple Electronic Control Units

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-2"></span>**[RS\_UCM\_00013]** UCM shall check that it has enough

<span id="page-12-3"></span>**[RS\_VUCM\_00033]** V-UCM shall support reporting version

<span id="page-12-4"></span>**[RS\_VUCM\_00034]** V-UCM shall record all V-UCM's action history

<span id="page-12-1"></span>**[RS\_VUCM\_00035]** V-UCM shall coordinate software

associated data

Management

[\[SWS\\_VUCM\\_01005\]](#page-16-3) [\[SWS\\_VUCM\\_01015\]](#page-17-4)

[\[SWS\\_VUCM\\_00177\]](#page-50-3) [\[SWS\\_VUCM\\_00179\]](#page-61-2) [\[SWS\\_VUCM\\_00183\]](#page-61-1) [\[SWS\\_VUCM\\_00297\]](#page-18-1) [\[SWS\\_VUCM\\_00298\]](#page-18-2) [\[SWS\\_VUCM\\_01109\]](#page-22-3) [\[SWS\\_VUCM\\_01114\]](#page-49-4) [\[SWS\\_VUCM\\_01117\]](#page-21-2) [\[SWS\\_VUCM\\_01138\]](#page-50-4) [\[SWS\\_VUCM\\_01139\]](#page-22-4) [\[SWS\\_VUCM\\_01222\]](#page-34-3) [\[SWS\\_VUCM\\_01228\]](#page-34-5) [\[SWS\\_VUCM\\_01229\]](#page-35-0) [\[SWS\\_VUCM\\_01234\]](#page-35-1) [\[SWS\\_VUCM\\_01240\]](#page-35-4) [\[SWS\\_VUCM\\_01244\]](#page-36-2) [\[SWS\\_VUCM\\_01246\]](#page-36-3) [\[SWS\\_VUCM\\_01275\]](#page-23-5) [\[SWS\\_VUCM\\_01278\]](#page-23-6) [\[SWS\\_VUCM\\_01309\]](#page-49-5)

[\[SWS\\_VUCM\\_01016\]](#page-17-5)

[\[SWS\\_VUCM\\_01310\]](#page-50-5)

[\[SWS\\_VUCM\\_CONSTR\\_00003\]](#page-21-1) [\[SWS\\_VUCM\\_CONSTR\\_00004\]](#page-22-5) [\[SWS\\_VUCM\\_CONSTR\\_00005\]](#page-23-1) [\[SWS\\_VUCM\\_CONSTR\\_00006\]](#page-23-2) [\[SWS\\_VUCM\\_CONSTR\\_00007\]](#page-23-7) [\[SWS\\_VUCM\\_CONSTR\\_00009\]](#page-23-3) [\[SWS\\_VUCM\\_CONSTR\\_00018\]](#page-16-2)

[\[SWS\\_VUCM\\_CONSTR\\_00017\]](#page-21-5)

[\[SWS\\_VUCM\\_CONSTR\\_00016\]](#page-20-3)

[\[SWS\\_VUCM\\_CONSTR\\_00018\]](#page-16-2)

[\[SWS\\_VUCM\\_01265\]](#page-32-3)

[\[SWS\\_VUCM\\_01105\]](#page-21-3) [\[SWS\\_VUCM\\_01117\]](#page-21-2) [\[SWS\\_VUCM\\_01118\]](#page-21-4) [\[SWS\\_VUCM\\_01120\]](#page-22-1) [\[SWS\\_VUCM\\_01135\]](#page-22-2) [\[SWS\\_VUCM\\_01222\]](#page-34-3) [\[SWS\\_VUCM\\_01228\]](#page-34-5) [\[SWS\\_VUCM\\_01234\]](#page-35-1)

[\[SWS\\_VUCM\\_00136\]](#page-64-0) [\[SWS\\_VUCM\\_00181\]](#page-52-3) [\[SWS\\_VUCM\\_01221\]](#page-34-2) [\[SWS\\_VUCM\\_01301\]](#page-39-2) [\[SWS\\_VUCM\\_01302\]](#page-39-3) [\[SWS\\_VUCM\\_01306\]](#page-40-3)

[\[SWS\\_VUCM\\_00181\]](#page-52-3) [\[SWS\\_VUCM\\_01017\]](#page-17-6) [\[SWS\\_VUCM\\_01177\]](#page-48-3) [\[SWS\\_VUCM\\_01178\]](#page-49-3) [\[SWS\\_VUCM\\_01203\]](#page-32-2) [\[SWS\\_VUCM\\_01205\]](#page-14-5)

[\[SWS\\_VUCM\\_00136\]](#page-64-0) [\[SWS\\_VUCM\\_00179\]](#page-61-2) [\[SWS\\_VUCM\\_00180\]](#page-58-2) [\[SWS\\_VUCM\\_00181\]](#page-52-3) [\[SWS\\_VUCM\\_00182\]](#page-58-1) [\[SWS\\_VUCM\\_00210\]](#page-33-2) [\[SWS\\_VUCM\\_01003\]](#page-16-4) [\[SWS\\_VUCM\\_01014\]](#page-17-7) [\[SWS\\_VUCM\\_01015\]](#page-17-4) [\[SWS\\_VUCM\\_01016\]](#page-17-5) [\[SWS\\_VUCM\\_01201\]](#page-32-4) [\[SWS\\_VUCM\\_01207\]](#page-33-3) [\[SWS\\_VUCM\\_01209\]](#page-33-4) [\[SWS\\_VUCM\\_01212\]](#page-33-5) [\[SWS\\_VUCM\\_01228\]](#page-34-5) [\[SWS\\_VUCM\\_01275\]](#page-23-5) [\[SWS\\_VUCM\\_01280\]](#page-36-7) [\[SWS\\_VUCM\\_01301\]](#page-39-2) [\[SWS\\_VUCM\\_01302\]](#page-39-3) [\[SWS\\_VUCM\\_01303\]](#page-39-1) [\[SWS\\_VUCM\\_01305\]](#page-40-2) [\[SWS\\_VUCM\\_01306\]](#page-40-3) [\[SWS\\_VUCM\\_01307\]](#page-40-4) [\[SWS\\_VUCM\\_01308\]](#page-40-5)

4

<span id="page-13-5"></span>**[RS\_VUCM\_00038]** V-UCM shall interact with driver [\[SWS\\_VUCM\\_00180\]](#page-58-2) [\[SWS\\_VUCM\\_00182\]](#page-58-1)

compromised Vehicle Packages

read the state of an update campaign

update campaign according to the Vehicle Package's Manifest

<span id="page-13-1"></span>**[RS\_VUCM\_00046]** V-UCM initialization [\[SWS\\_VUCM\\_01019\]](#page-14-6)

**Table 6.1: RequirementsTracing**

14 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

**Requirement Description Satisfied by**

communication services for interacting with UCMs

perform any modification to the

<span id="page-13-4"></span>**[RS\_VUCM\_00036]** V-UCM shall use platform

<span id="page-13-3"></span>**[RS\_VUCM\_00037]** V-UCM shall ensure it is safe to

vehicle

<span id="page-13-6"></span>**[RS\_VUCM\_00039]** V-UCM shall prevent processing of

<span id="page-13-0"></span>**[RS\_VUCM\_00042]** V-UCM shall provide an interface to

<span id="page-13-2"></span>**[RS\_VUCM\_00043]** V-UCM shall orchestrate a software

Management

<span id="page-14-0"></span>**7 Functional specification**

<span id="page-14-1"></span>**7.1 Functional cluster life-cycle**

<span id="page-14-2"></span>**7.2 Startup**

state.c*[\(RS\\_VUCM\\_00046\)](#page-13-1)*

<span id="page-14-4"></span>**7.4 Technical Overview**

<span id="page-14-3"></span>**7.3 Shutdown**

unintended reboot.c*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00042\)](#page-13-0)*

The concrete initialization tasks are implementation specific.

No specific requirements for [V-UCM](#page-6-1)'s shutdown

<span id="page-14-5"></span>**[SWS\_VUCM\_01205]**{DRAFT} **[V-UCM](#page-6-1) internal state persistency** d[V-UCM](#page-6-1) shall persist its state to be able to resume on-going update campaign after an intended or

<span id="page-14-6"></span>**[SWS\_VUCM\_01019]**{DRAFT} **[V-UCM](#page-6-1) initialization** d[V-UCM](#page-6-1) shall offer its services only after its internal initialization has been completed, and then report kRunning

This requirement prevents calling [V-UCM](#page-6-1) API while internal initialization is on-going.

[V-UCM](#page-6-1) objective is to provide a standard Adaptive Autosar solution to safely and se-

[V-UCM](#page-6-1) receives packages from [Backend](#page-6-3) or Diagnostic tool (through Diagnostic Application), parses and interprets the [Vehicle Package](#page-6-5), transfers or streams [Software](#page-6-6) [Packages](#page-6-6) to suitable targets ([UCM](#page-6-10) or Flashing Adapter) and orchestrates the processing, activations and eventual rollbacks. All these actions are what is called a campaign which [V-UCM](#page-6-1) is coordinating. The [UCM](#page-6-10) of the machines in the same network of a

15 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

curely update a complete vehicle Over The Air or by a Diagnostic Tester.

[V-UCM](#page-6-1), candidates target of a campaign, are referred to as [UCM](#page-6-10)s.

Management

<span id="page-15-0"></span>**Figure 7.1: Example of [V-UCM](#page-6-1) architecture overview within a vehicle**

The [V-UCM](#page-6-1) could be considered as a set of add-on features that could enrich any [UCM](#page-6-10) instance. Therefore, as per the [UCM](#page-6-10) APIs, the [V-UCM](#page-6-1) APIs are part of the [AUTOSAR](#page-6-2) [Adaptive Platform](#page-6-2) [Service](#page-6-11)s. [UCM](#page-6-10) and [V-UCM](#page-6-1) have separate service instances.

The [OTA Client](#page-6-12) establishes a communication between [Backend](#page-6-3) and [V-UCM](#page-6-1) so that they can exchange information of the installed [Software Clusters](#page-6-4) in the vehicle and the [Software Clusters](#page-6-4) available in the [Backend](#page-6-3). This communication could be triggered by [OTA Client](#page-6-12) with a scheduler and [V-UCM](#page-6-1) to request the updates in case of newly available [Software Clusters](#page-6-4) (pull case) or by [Backend](#page-6-3) to push, for instance, an important security update to a fleet of vehicles (push case). The computation to find new [Software Clusters](#page-6-4) versions and resolution of dependencies

Vehicle Driver interface [Adaptive Application](#page-6-13) is required if it is needed during an update campaign to interact with vehicle human driver through for instance Human-Machine Interface. Download of packages from a [Backend](#page-6-3) could have various financial costs for the driver depending of communication types, so consent from driver

[Vehicle State Manager](#page-6-8) [Adaptive Application](#page-6-13) is required if it is needed during an update campaign to control the vehicle state for safety purposes. For instance, it could be required for safety to have standing still vehicle, shut-off engine, closed doors,

16 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

between [Software Clusters](#page-6-4) can be either done at [V-UCM](#page-6-1) or [Backend](#page-6-3).

etc. before starting an [UCM](#page-6-10) activation or during its processing.

could be suitable.

Management

The [V-UCM](#page-6-1) acts as a client of the service interface offered by the [UCM](#page-6-10), already specified in [UCM](#page-6-10). However, the [V-UCM](#page-6-1) also offers three different service interfaces to [OTA](#page-6-12) [Client](#page-6-12), Vehicle Driver interface and [Vehicle State Manager](#page-6-8) respectively. [V-UCM](#page-6-1) aggregates [UCM](#page-6-10)s states and can report its status field to a [Backend](#page-6-3) through its [OTA](#page-6-12)

A [V-UCM](#page-6-1) receives a [Vehicle Package](#page-6-5) and transfers or streams [Software Pack](#page-6-6)[age](#page-6-6)(s) to the [UCM](#page-6-10)s for an [AUTOSAR Adaptive Platform](#page-6-2) [Software Cluster](#page-6-4) update. A [Vehicle Package](#page-6-5) contains instructions for orchestrating updates between [ECU](#page-6-7)s. The [V-UCM](#page-6-1) provides information about [ECU](#page-6-7)s in the vehicle, installed software

<span id="page-16-4"></span>**[SWS\_VUCM\_01003] [V-UCM](#page-6-1) checks states of [UCM](#page-6-10)s** dA [V-UCM](#page-6-1) shall check the status of its [UCM](#page-6-10)s are all at kIdle CurrentStatus state before starting a campaign.c*[\(RS\\_-](#page-13-2)*

[V-UCM](#page-6-1) should for instance make sure that there is no ongoing diagnostic updates before starting an update campaign by checking the reported state(s) of the [UCM](#page-6-10)(s)

<span id="page-16-2"></span>**[SWS\_VUCM\_CONSTR\_00018] V-UCM uniqueness in vehicle** dAt any given point in time, at most one [V-UCM](#page-6-1) shall provide [VehiclePackageManagement](#page-52-6), [Ve](#page-58-3)[hicleDriverApplicationInterface](#page-58-3) and [VehicleStateManagerInterface](#page-61-3) services interfaces per network domain.c*[\(RS\\_VUCM\\_00043,](#page-13-2) [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_-](#page-13-3)*

There can be several V-UCMs running in the vehicle as backup but only one at a time

For [V-UCM](#page-6-1) to distribute [Software Packages](#page-6-6) to other [UCM](#page-6-10)s, [V-UCM](#page-6-1) has to identify [UCM](#page-6-10)s in vehicle. This identification could be at boot or later but at least before any communication with [Backend](#page-6-3) are engaged. Each [UCM](#page-6-10) has a unique identifier in [Ve](#page-6-5)[hicle Package](#page-6-5) [UcmModuleInstantiation](#page-69-0) called identifier to help [V-UCM](#page-6-1) transferring packages to targeted [UCM](#page-6-10)s. To get such identifier, [V-UCM](#page-6-1) will perform first a service discovery through ara::com to get all [UCM](#page-6-10)s service instances available. Then [V-UCM](#page-6-1) will call GetId method for each [UCM](#page-6-10)s returning each corresponding [UcmMod-](#page-69-0)

If an [ECU](#page-6-7) hosting a [UCM](#page-6-10) is replaced physically, it will register its services to the registry

<span id="page-16-3"></span>**[SWS\_VUCM\_01005] [V-UCM](#page-6-1) is discovering [UCM](#page-6-10)s in vehicle** d[V-UCM](#page-6-1) shall continuously look for [UCM](#page-6-10) service instances (use of StartFindService() call).c*[\(RS\\_VUCM\\_-](#page-13-4)*

17 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

at boot up and [V-UCM](#page-6-1) will be able to communicate with [UCM](#page-6-10)(s).

<span id="page-16-0"></span>**7.5 V-UCM general behavior**

and update campaign resolution.

can provide services in the vehicle.

<span id="page-16-1"></span>**7.6 UCM identification**

[uleInstantiation](#page-69-0) identifiers.

[Client](#page-6-12).

*[VUCM\\_00043\)](#page-13-2)*

*[VUCM\\_00037\)](#page-13-3)*

*[00036\)](#page-13-4)*

to be idle.

Management

If a [V-UCM](#page-6-1) is failing, another inactive [V-UCM](#page-6-1) could be used or activated by [OTA](#page-6-12)

Default (at boot) [V-UCM](#page-6-1)/[UCM](#page-6-10) hierarchy or priority could be optionally overwritten for each campaign based on [Vehicle Package](#page-6-5) content at the condition [OTA Client](#page-6-12)

[V-UCM](#page-6-1) has generally same transfer API as [UCM](#page-6-10) in order to simplify implementation and reuse code as much as possible (could be shared library between [UCM](#page-6-10) and [V-UCM](#page-6-1)).

It is necessary to distinguish [Vehicle Package](#page-6-5) (V-UCM specific) from [Software](#page-6-6)

<span id="page-17-1"></span>**[SWS\_VUCM\_01011] [TransferVehiclePackage](#page-57-0) InsufficientMemory** d[Trans](#page-57-0)[ferVehiclePackage](#page-57-0) method shall raise the [ApplicationError](#page-6-14) [kInsuffi](#page-64-1)[cientMemory](#page-64-1) if the [UCM](#page-6-10) buffer has not enough resources to process the correspond-

<span id="page-17-3"></span>**[SWS\_VUCM\_01018]**{DRAFT} **[TransferVehiclePackage](#page-57-0) [kBusyWithCampaign](#page-64-2)** d[TransferVehiclePackage](#page-57-0) method shall return the [ApplicationError](#page-6-14) [kBusy-](#page-64-2)[WithCampaign](#page-64-2), if the [OTA Client](#page-6-12) wants to start a new campaign, while a campaign

<span id="page-17-7"></span>**[SWS\_VUCM\_01014] Packages transferring sequence** d[TransferStart](#page-56-0) method shall raise the [ApplicationError](#page-6-14) [kUnexpectedPackage](#page-64-3) if the [Software Pack](#page-6-6)[age](#page-6-6) name parameter was not a value of the [RequestedPackage](#page-53-0) field.c*[\(RS\\_VUCM\\_-](#page-13-2)*

<span id="page-17-2"></span>**[SWS\_VUCM\_01013] Too big block size received by [V-UCM](#page-6-1)** dIn the case the received block size with [TransferData](#page-55-0) exceeds the block size returned by [Transfer-](#page-56-0)[Start](#page-56-0) or [TransferVehiclePackage](#page-57-0) for the same TransferId, [V-UCM](#page-6-1) shall raise the

<span id="page-17-4"></span>**[SWS\_VUCM\_01015] Invalid Vehicle Package manifest** d[TransferExit](#page-56-1) shall raise the [ApplicationError](#page-6-14) [kInvalidPackageManifest](#page-64-5) when a [Vehicle Pack](#page-6-5)[age](#page-6-5) manifest is not compliant with the AUTOSAR schema.c*[\(RS\\_VUCM\\_00036,](#page-13-4) [RS\\_-](#page-13-2)*

<span id="page-17-5"></span>**[SWS\_VUCM\_01016] Invalid Package Manifest** d[V-UCM](#page-6-1) shall raise the [Applica](#page-6-14)[tionError](#page-6-14) [kInvalidPackageManifest](#page-64-5) in case a manifest file is not compliant

<span id="page-17-6"></span>**[SWS\_VUCM\_01017] RequestedPackage field** dThe field [RequestedPackage](#page-53-0) shall contain the requested [Software Package](#page-6-6) name and version as configured in cam-

18 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[ApplicationError](#page-6-14) [kIncorrectBlockSize](#page-64-4).c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

with the AUTOSAR schema.c*[\(RS\\_VUCM\\_00036,](#page-13-4) [RS\\_VUCM\\_00043\)](#page-13-2)*

paign which is modelled by [VehiclePackage](#page-71-0).c*[\(RS\\_VUCM\\_00042\)](#page-13-0)*

<span id="page-17-0"></span>**7.7 V-UCM Software Packages transfer or streaming**

[Client](#page-6-12).

[Packages](#page-6-6) transfer.

*[00043\)](#page-13-2)*

*[VUCM\\_00043\)](#page-13-2)*

could properly parse [Vehicle Package](#page-6-5)s.

ing [Vehicle Package](#page-6-5).c*[\(RS\\_UCM\\_00013\)](#page-12-2)*

is already started and active.c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

Management

[OTA Client](#page-6-12) does not know what [Software Packages](#page-6-6) should be transferred in a given campaign contained in a [Vehicle Package](#page-6-5). [OTA Client](#page-6-12) can know what [Software Package](#page-6-6) is expected to be transferred by subscribing to [V-UCM](#page-6-1)'s [Re](#page-53-0)[questedPackage](#page-53-0) field. Version is added to support campaigns which need an update path for a [Software Package](#page-6-6) requiring an intermediate update to a transitional version. In this case the version parameter makes it unambiguous which package version

When [V-UCM](#page-6-1) or [OTA Client](#page-6-12) calls [TransferData](#page-55-0) method and it raises [Applica](#page-6-14)[tionError](#page-6-14) [kBlockInconsistent](#page-64-6), [V-UCM](#page-6-1) or [OTA Client](#page-6-12) can retry the [Trans](#page-55-0)[ferData](#page-55-0) method again later for the same block. This behaviour is configured by

<span id="page-18-3"></span>**[SWS\_VUCM\_01020]**{DRAFT} **Retry Strategy for BlockInconsistent** dWhen TransferData returns [ApplicationError](#page-6-14) [kBlockInconsistent](#page-64-6) more than [maximumNumberOfRetries](#page-70-1) within [retryIntervalTime](#page-70-2), then [V-UCM](#page-6-1) shall cancel the active campaign by transitioning to [kCancelling](#page-48-4) state and delete the failing pack-

If no retry strategy is needed, the maximum number of attempts can be specified as 0

When [V-UCM](#page-6-1) calls ProcessSwPackage method and it raises [ApplicationError](#page-6-14) [kServiceBusy](#page-64-7), [V-UCM](#page-6-1) can retry the ProcessSwPackage method again later for the

<span id="page-18-1"></span>**[SWS\_VUCM\_00297]**{DRAFT} **Retry Strategy for ServiceBusy** dWhen ProcessSwPackage returns [ApplicationError](#page-6-14) [kServiceBusy](#page-64-7) more than [maximumNum](#page-70-1)[berOfRetries](#page-70-1) within [retryIntervalTime](#page-70-2), then [V-UCM](#page-6-1) shall cancel the active campaign by transitioning to [kCancelling](#page-48-4) state and delete the failing package.c

If no retry strategy is needed, the maximum number of attempts can be specified as 0

When [V-UCM](#page-6-1) calls Activate method and it raises [ApplicationError](#page-6-14) [kUpdate-](#page-64-8)[SessionRejected](#page-64-8), [V-UCM](#page-6-1) can retry the Activate method again later to enter Up-

<span id="page-18-2"></span>**[SWS\_VUCM\_00298]**{DRAFT} **Retry Strategy for UpdateSessionRejected** dWhen Activate returns [ApplicationError](#page-6-14) [kUpdateSessionRejected](#page-64-8) more than [maximumNumberOfRetries](#page-70-1) within [retryIntervalTime](#page-70-2), then [V-UCM](#page-6-1) shall cancel the active campaign by transitioning to [kCancelling](#page-48-4) state.c*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_-](#page-13-3)*

19 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

date Session again. This behaviour is configured by [UcmRetryStrategy](#page-70-0).

same package. This behaviour is configured by [UcmRetryStrategy](#page-70-0).

shall be transferred as both have the same name assigned.

<span id="page-18-0"></span>**7.8 V-UCM retry strategy**

[UcmRetryStrategy](#page-70-0).

age.c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

in [UcmRetryStrategy](#page-70-0).

in [UcmRetryStrategy](#page-70-0).

*[VUCM\\_00037\)](#page-13-3)*

*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037\)](#page-13-3)*

Management

If no retry strategy is needed, the maximum number of attempts can be specified as 0

In order to have interoperability between several vendors platforms, [Adaptive Ap](#page-6-13)[plications](#page-6-13) interacting with [V-UCM](#page-6-1) via ara::com like [OTA Client](#page-6-12), [Vehicle State](#page-6-8) [Manager](#page-6-8) or Vehicle Driver Interface have their APIs specified. However, their detailed

[OTA Client](#page-6-12) is an [Adaptive Application](#page-6-13) that sets communication channel between [Backend](#page-6-3) and [V-UCM](#page-6-1). The communication between [Backend](#page-6-3) and [OTA Client](#page-6-12) is abstracted and details like protocol are out of scope for this specification document. [OTA Client](#page-6-12) should make sure [Backend](#page-6-3) is providing the right information and packages to the vehicle by identifying the vehicle, by for instance sending VIN to [Backend](#page-6-3).

[OTA Client](#page-6-12) uses the [V-UCM](#page-6-1) as a service provider via ara::com. Since transferring [Vehicle Packages](#page-6-5) and [Software Packages](#page-6-6) from [Backend](#page-6-3) to [V-UCM](#page-6-1) is [OTA](#page-6-12) [Client](#page-6-12)'s responsibility, [OTA Client](#page-6-12) should be able to accommodate any proprietary communication protocol used between [OTA Client](#page-6-12) and [Backend](#page-6-3) and convert it into ara::com transport protocol. [OTA Client](#page-6-12) should support [UCM](#page-6-10) [Software Packages](#page-6-6) transfer or streaming as specified in [\[5\]](#page-7-7), it should then provide at least the following

• Comply to the requirements of [\[5\]](#page-7-7) in the context of package transfer between [OTA](#page-6-12)

• [OTA Client](#page-6-12) should subscribe to [V-UCM](#page-6-1)'s [RequestedPackage](#page-53-0) field to know

• [OTA Client](#page-6-12) should subscribe to [V-UCM](#page-6-1)'s [TransferState](#page-52-7) field to know what

• [OTA Client](#page-6-12) should subscribe to [V-UCM](#page-6-1)'s [VehicleConditionCollection](#page-53-1) field to eventually make sure vehicle is in a safe state before transferring Pack-

• [OTA Client](#page-6-12) could support multiple data transfers in parallel, as specified in

In addition, [OTA Client](#page-6-12) could support the ability to pause or resume the package transfer for the current campaign to prioritize the transfer of the packages from a different campaign. The ability of [OTA Client](#page-6-12) to pause or resume the package transfer might be helpful in the case there is a need to cancel an ongoing campaign at [kTrans](#page-49-6)[ferring](#page-49-6) state to allow higher priority campaign to be performed. If a campaign is

20 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

what [Software Package](#page-6-6) is expected to be transferred

<span id="page-19-0"></span>**7.9 Adaptive Applications interacting with V-UCM**

behaviours are out of scope for this specification document.

in [UcmRetryStrategy](#page-70-0).

<span id="page-19-1"></span>**7.9.1 OTA Client**

functionality:

ages

[Client](#page-6-12) and [V-UCM](#page-6-1).

is campaign state

[SWS\_UCM\_00075] of [\[5\]](#page-7-7)

Management

cancelled during transfer of packages, [OTA Client](#page-6-12) has the possibility to recover the transfers using [GetSwPackages](#page-54-0) method (providing transferId, consecutive-BytesReceived and consecutiveBlocksReceived) but could also simply delete

Only one [V-UCM](#page-6-1) has to be used by [OTA Client](#page-6-12)s per network domain. As [V-UCM](#page-6-1) is distributing [Software Packages](#page-6-6) and coordinating [UCM](#page-6-10) subordinates, [OTA Client](#page-6-12)s in the same network domain have to make sure there are no already on-going campaigns when starting a new campaign with [TransferVehiclePackage](#page-57-0) method call by checking [V-UCM](#page-6-1)'s state with [TransferState](#page-52-7) field, in order to avoid any interfer-

<span id="page-20-0"></span>**[SWS\_VUCM\_01101] Provide information of installed [Software Clusters](#page-6-4) in vehicle** d[V-UCM](#page-6-1) shall provide a method [GetSwClusterInfo](#page-54-1) to return information of all

[V-UCM](#page-6-1) can aggregate [Software Cluster](#page-6-4) information from several [UCM](#page-6-10)s within a vehicle and returns the result to a [Backend](#page-6-3) which can compute if there is any new [Software Cluster](#page-6-4) available and decide to send to [V-UCM](#page-6-1) through [OTA Client](#page-6-12) a [Vehicle Package](#page-6-5). It is up to [OTA Client](#page-6-12) to make sure the synchronisation of the versions of [Software Packages](#page-6-6) present in [Backend](#page-6-3) and [Software Cluster](#page-6-4)s in the vehicles using [GetSwClusterInfo](#page-54-1) or [SwPackageInventory](#page-55-1) is recent enough

<span id="page-20-1"></span>**[SWS\_VUCM\_01103] Inform [Backend](#page-6-3) of needed [Software Packages](#page-6-6) for an update** dOn [SwPackageInventory](#page-55-1) call, [V-UCM](#page-6-1) shall compare the supplied list of available [Software Packages](#page-6-6) in the [Backend](#page-6-3) for the vehicle to its own internal information of present [Software Cluster](#page-6-4)s in the vehicle and return the list of [Software](#page-6-6)

The [OTA Client](#page-6-12) uses this returned [Software Packages](#page-6-6) list to request the selected packages to the [Backend](#page-6-3). As required by constraint [SWS\_UCM\_CONSTR\_- 00014] of [\[5\]](#page-7-7), each [Software Cluster](#page-6-4) corresponds to one [Software Package](#page-6-6)

<span id="page-20-3"></span>**[SWS\_VUCM\_CONSTR\_00016]**{DRAFT} **OTA Client use of RequestedPackage field** dWhen [V-UCM](#page-6-1) updates the [RequestedPackage](#page-53-0) field, the [OTA Client](#page-6-12) shall

<span id="page-20-2"></span>**[SWS\_VUCM\_01119]**{OBSOLETE} **Report information of [Software Packages](#page-6-6)** [d](#page-6-1) [V-UCM](#page-6-1) shall provide a method [GetSwPackages](#page-54-0) to return the identifiers, names, versions, Consecutive Bytes Received, Consecutive Blocks Received and states of [Soft-](#page-6-6)

At the invocation of method [GetSwPackages](#page-54-0), [V-UCM](#page-6-1) returns the identifiers, names, versions, Consecutive Bytes Received, Consecutive Blocks Received and states of

21 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

start the transfer of the requested [Software Package](#page-6-6).c*[\(RS\\_VUCM\\_00042\)](#page-13-0)*

the partially transferred packages with [DeleteTransfer](#page-53-2) method.

[Software Cluster](#page-6-4) that are in state kPresent.c*[\(RS\\_VUCM\\_00033\)](#page-12-3)*

before starting a campaign with [TransferVehiclePackage](#page-57-0) call.

ence and guarantee success of an update campaign.

[Packages](#page-6-6) selected for update.c*[\(RS\\_VUCM\\_00033\)](#page-12-3)*

and share the same [shortName](#page-66-1).

[ware Packages](#page-6-6).c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

[Software Packages](#page-6-6).

Management

[OTA Client](#page-6-12) can use the [GetSwPackages](#page-54-0) method to get the complete picture of the packages that are part of current campaign. Then, based on this information, the [OTA](#page-6-12) [Client](#page-6-12) can either start or continue the transfer of necessary software packages.

Vehicle driver interface could be required by legal constrains or communication cost consideration. To support mandatory safety and security critical updates, driver inter-

• Requesting transfer, processing or activation permission from vehicle driver

vehicle in order to proceed to next step into the update campaign

• Notifying vehicle driver of safety and security measures he has to apply to the

<span id="page-21-3"></span>**[SWS\_VUCM\_01105]**{OBSOLETE} **Interaction of [V-UCM](#page-6-1) with Vehicle Driver** d[V-](#page-6-1) [-UCM](#page-6-1) shall provide a method [DriverApproval](#page-59-0) in order to receive the confirmation of

<span id="page-21-5"></span>**[SWS\_VUCM\_CONSTR\_00017]**{DRAFT} **Interaction of [V-UCM](#page-6-1) with Vehicle Driver** dWhen vehicle driver accepts or denies the campaign, Vehicle Driver Application shall call [DriverApproval](#page-59-0) method of [VehicleDriverApplicationInterface](#page-58-3) to in-

The Vehicle Driver Interface [Adaptive Application](#page-6-13) could adapt its notification content related to safety by subscribing to the V-UCM's [VehicleConditionCol-](#page-58-4)

<span id="page-21-2"></span>**[SWS\_VUCM\_01117]**{DRAFT} **V-UCM [VehicleConditionCollection](#page-58-4) field** d[V-](#page-6-1) [-UCM](#page-6-1) shall provide to vehicle driver interface the [VehicleConditionCollection](#page-58-4) field containing the required safety condition for the campaign as configured in [safe-](#page-72-0)

[V-UCM](#page-6-1) can notify vehicle driver with [VehicleConditionCollection](#page-58-4) field if the vehicle safety is breached during the update, by for instance popping-up a message.

<span id="page-21-4"></span>**[SWS\_VUCM\_01118] V-UCM waiting for vehicle driver approval** dIn the case approval from driver is requested as configured in [VehiclePackage](#page-71-0), [V-UCM](#page-6-1) shall wait for [DriverApproval](#page-59-0) method with parameter [approval](#page-59-1)=True before transitioning state from [kVehiclePackageTransferring](#page-48-5) to [kSoftwarePackage\\_Transfer](#page-48-6)[ring](#page-48-6), [kSoftwarePackage\\_Transferring](#page-48-6) to [kProcessing](#page-48-7) or [kProcessing](#page-48-7) to

<span id="page-21-1"></span>**[SWS\_VUCM\_CONSTR\_00003] Exclusive use of Vehicle Driver Interface** dSoftware Integrator shall ensure that only one [Adaptive Application](#page-6-13) is using

22 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

the [V-UCM](#page-6-1)'s Vehicle Driver Interface.c*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037\)](#page-13-3)*

<span id="page-21-0"></span>**7.9.2 Vehicle Driver Interface**

the vehicle driver's approval.c*[\(RS\\_VUCM\\_00038\)](#page-13-5)*

form [V-UCM](#page-6-1) of the vehicle driver's decision.c*[\(RS\\_VUCM\\_00038\)](#page-13-5)*

[tyCondition](#page-72-0).c*[\(RS\\_VUCM\\_00038,](#page-13-5) [RS\\_VUCM\\_00037\)](#page-13-3)*

[kActivating](#page-48-8).c*[\(RS\\_VUCM\\_00038\)](#page-13-5)*

action can be used for:

[lection](#page-58-4) field.

Management

For example, the integrator may restrict the access of Vehicle Driver Interface from [V-UCM](#page-6-1) by configuring the Identity and Access Management functional cluster accord-

<span id="page-22-5"></span>**[SWS\_VUCM\_CONSTR\_00004] Unsupported safety by Vehicle driver interface** dIn the case the Vehicle Driver Interface [Adaptive Application](#page-6-13) does not support at least one safety condition contained in the [VehicleConditionCollection](#page-58-4) field, the Vehicle Driver Interface [Adaptive Application](#page-6-13) shall call the method [Repor](#page-59-2)[tUnsupportedSafetyConditions](#page-59-2) with parameter [UnsupportedSafetyCondi](#page-59-3)[tions](#page-59-3) containing all the safety conditions which are not supported by Vehicle Driver

<span id="page-22-1"></span>**[SWS\_VUCM\_01120] Provide [Software Packages](#page-6-6) general information** d[V-UCM](#page-6-1) shall provide a method [GetSwPackageDescription](#page-60-0) to return the description of each [Software Packages](#page-6-6) that are part of current campaign and that are contained in

<span id="page-22-2"></span>**[SWS\_VUCM\_01135]**{OBSOLETE} **Get Software Clusters descriptions from a vehicle** dAt [GetSwClusterInfo](#page-60-1) method call via [VehicleDriverApplicationIn](#page-58-3)[terface](#page-58-3) interface, [UCM Master](#page-6-1) shall return the descriptions of all [Software Clus](#page-6-4)[ters](#page-6-4) which are aggregated from all the [UCM](#page-6-10) Subordinates and all Flashing Adapters.c

[Vehicle State Manager](#page-6-8) is collecting states from the several vehicle [ECU](#page-6-7)s and informs [V-UCM](#page-6-1) when the safety state computed based on the safety policy referred in the [Vehicle Package](#page-6-5) is changing. If the safety policy is not met, the [V-UCM](#page-6-1) can for

• Inform vehicle driver that the safety conditions are not met to continue the update

• Based on vehicle package configuration, pause the update until policy is met or

<span id="page-22-4"></span>**[SWS\_VUCM\_01139]**{DRAFT} **[V-UCM](#page-6-1) configured behavior when vehicle safety is not met** dWhen a safety condition is not met, [V-UCM](#page-6-1) shall wait in case [violat](#page-72-1)[edSafetyConditionBehavior](#page-72-1) is set to [waitForVehicleSafeState](#page-72-2) or cancel the campaign when [violatedSafetyConditionBehavior](#page-72-1) is set to [cancelCam-](#page-72-3)

<span id="page-22-3"></span>**[SWS\_VUCM\_01109]**{DRAFT} **[V-UCM](#page-6-1) provides a safety interface** d[V-UCM](#page-6-1) shall set the [VehicleConditionCollection](#page-62-1) field taking the value from [safetyCondition](#page-72-0) attribute for each [VehicleRolloutStep](#page-71-1) of the [VehiclePackage](#page-71-0).c*[\(RS\\_VUCM\\_-](#page-13-3)*

[Vehicle State Manager](#page-6-8) Adaptive Application can inform any vehicle state

23 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Interface [Adaptive Application](#page-6-13).c*[\(RS\\_VUCM\\_00037\)](#page-13-3)*

[Vehicle Package](#page-6-5).c*[\(RS\\_VUCM\\_00033,](#page-12-3) [RS\\_VUCM\\_00038\)](#page-13-5)*

*[\(RS\\_VUCM\\_00033,](#page-12-3) [RS\\_VUCM\\_00038\)](#page-13-5)*

<span id="page-22-0"></span>**7.9.3 Vehicle State Manager**

cancel campaign

[paign](#page-72-3).c*[\(RS\\_VUCM\\_00037\)](#page-13-3)*

changes by calling [PublishSafetyState](#page-62-2) method.

instance:

*[00037\)](#page-13-3)*

ingly.

Management

<span id="page-23-1"></span>**[SWS\_VUCM\_CONSTR\_00005]**{DRAFT} **Safety state change** d[Vehicle State](#page-6-8) [Manager](#page-6-8) Adaptive Application shall call [PublishSafetyState](#page-62-2) method provided by [V-UCM](#page-6-1) when the safety state is changing.c*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037\)](#page-13-3)*

<span id="page-23-3"></span>**[SWS\_VUCM\_CONSTR\_00009]**{DRAFT} **Safety condition change** d[Vehicle](#page-6-8) [State Manager](#page-6-8) Adaptive Application shall call [PublishSafetyState](#page-62-2) method provided by [V-UCM](#page-6-1) when at least one state subelement of the field [VehicleCondition-](#page-62-1)

<span id="page-23-4"></span>**[SWS\_VUCM\_CONSTR\_00015]**{DRAFT} **Trigger on [kVehicleChecking](#page-48-9) state** dOn transition to [kVehicleChecking](#page-48-9) state provided by [CampaignState](#page-61-4) from [VehicleStateManagerInterface](#page-61-3), [Vehicle State Manager](#page-6-8) shall first perform

[Vehicle State Manager](#page-6-8) could be responsible for performing post-activation checks, interfacing with an application performing such checks, confirming backend

<span id="page-23-0"></span>**[SWS\_VUCM\_01272]**{DRAFT} **[VehicleCheck](#page-62-3) call not permitted** d[V-UCM](#page-6-1) shall return [ApplicationError](#page-6-14) [kOperationNotPermitted](#page-64-9) if [VehicleCheck](#page-62-3) method is

<span id="page-23-2"></span>**[SWS\_VUCM\_CONSTR\_00006]**{DRAFT} **Exclusive use of Vehicle State Manager** dSystem Integrator shall ensure that [Vehicle State Manager](#page-6-8) is the exclusive user

For example, the integrator may restrict the access to [Vehicle State Manager](#page-6-8) in

<span id="page-23-5"></span>**[SWS\_VUCM\_01275]**{DRAFT} **Safety conditions during activation** d[V-UCM](#page-6-1) shall apply the [safetyCondition](#page-72-0) of the last [VehicleRolloutStep](#page-71-1) to [VehicleCon](#page-62-1)[ditionCollection](#page-62-1) field during the ECUs activations as configured in the [Vehi-](#page-71-0)

<span id="page-23-7"></span>**[SWS\_VUCM\_CONSTR\_00007]**{DRAFT} **Unsupported safety conditions by Vehicle State Manager** dIn the case the requested [VehicleConditionCollection](#page-62-1) field is not referring to an existing safety condition implemented by [Vehicle State Man](#page-6-8)[ager](#page-6-8), the [Vehicle State Manager](#page-6-8) shall call [VehicleStateManagerInter](#page-61-3)[face](#page-61-3) service interface [PublishSafetyState](#page-62-2) method with parameter [safetyS](#page-62-4)[tates](#page-62-4) containing at least one value equal to 'NotSupported'.c*[\(RS\\_VUCM\\_00037\)](#page-13-3)*

<span id="page-23-6"></span>**[SWS\_VUCM\_01278]**{DRAFT} **[V-UCM](#page-6-1) behaviour in case a safety condition is not supported by [Vehicle State Manager](#page-6-8)** dIf there is at least one safety state returned by [PublishSafetyState](#page-62-2) method which equals to 'NotSupported', [V-UCM](#page-6-1) shall cancel the campaign and set [UCMMasterResolutionType](#page-46-4) to [kUnsupport-](#page-46-5)

24 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[Collection](#page-62-1) has been changed.c*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037\)](#page-13-3)*

checks to assess the post-activation state of the vehicle.c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

called in another [V-UCM](#page-6-1) state than [kVehicleChecking](#page-48-9).c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

of the [PublishSafetyState](#page-62-2) method.c*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037\)](#page-13-3)*

configuring the Identity and Access Management functional cluster accordingly.

is still reachable and further updates are still possible.

[clePackage](#page-71-0)c*[\(RS\\_VUCM\\_00043,](#page-13-2) [RS\\_VUCM\\_00037\)](#page-13-3)*

[edSafetyCondition](#page-46-5).c*[\(RS\\_VUCM\\_00037\)](#page-13-3)*

Management

Flashing Adapter is an application that is used in the case [V-UCM](#page-6-1) is updating a [AU-](#page-6-15)[TOSAR Classic Platform](#page-6-15) or any platform that can be flashed using diagnostic. It contains OEM specific diagnostic sequences and communicates via ara::com with the [V-UCM](#page-6-1) and the [AUTOSAR Adaptive Platform](#page-6-2), and uses an implementation of diagnostic protocol data unit application programming interface ([D-PDU API](#page-6-16)) to com-

Flashing Adapter contains the needed logic to put the [AUTOSAR Classic Platform](#page-6-15) [ECU](#page-6-7)s into the right update mode in order to avoid any timeout issues during update.

The data transfer from Flashing Adapter to the target [ECU](#page-6-7) via diagnostic communication can be subject to interruptions if communication on a higher priority protocol occurs, e.g. OBD services. In that case the Flashing Adapter can use a project specific strategy to detect the interruption, retry the transfer from the beginning, and decide

<span id="page-24-2"></span>**[SWS\_VUCM\_CONSTR\_00011]**{DRAFT} **Flashing Adapter provided interface** dFlashing Adapter shall provide the same ara::com service interface as [UCM](#page-6-10) ([SWS\_-

Artifacts handled Receives Software Packages Receives Vehicle Packages and Soft-

25 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

UCM API (Service) Package Management Vehicle Package Management

<span id="page-24-0"></span>**7.9.4 Flashing Adapter**

municate with Classic ECUs over the Vehicle Bus.

UCM\_00131] of [\[5\]](#page-7-7)).c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

**Client**

Purpose Update standalone ECU/Machine with-

Flow Diagnostic Tool -> Diagnostic Manager

Instance One instance per standalone Adaptive ECU/Machine

out involvement of V-UCM

-> Diagnostic App -> UCM

on Adaptive ECU, if needed)

Implemented by ECU Vendor and/or OEM OEM

<span id="page-24-1"></span>**7.9.5 UCM Diagnostic Application**

ECUs/Machines being updated

whether to notify or not the client about the transfer interruption.

**Diagnostic Application as UCM**

Adaptive only (incl. Classic Machines

Management

AUTOSAR AP R23-11

**Diagnostic Application as V-UCM**

Update ECU/Machine as part of vehi-

Diagnostic Tool -> Diagnostic Manager

Any ECU (Adaptive, Classic, Propri-

cle update through V-UCM

->Diagnostic App -> V-UCM

One instance per vehicle

ware Packages

**Client**

etary)

**Client**

**Diagnostic Application as UCM**

ing" in the document [\[5\]](#page-7-7)

• Figure "Vehicle Update Architecture" in AU-TOSAR\_EXP\_PlatformDesign

• Figure "Interfaces of UCM" in AU-TOSAR\_EXP\_SWArchitecture

**Table 7.1: The usage of UCM Diagnostic Application**

26 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

• Figures "Architecture overview for diagnostic use case", "Sequence diagram showing the update process", "Sequence diagram showing the data transmission", "Sequence diagram showing the package process-

**Client**

[\[6\]](#page-7-8)

[\[3\]](#page-7-5)

References

Management

AUTOSAR AP R23-11

**Diagnostic Application as V-UCM**

mission" in [\[5\]](#page-7-7)

• Figure [7.1,](#page-15-0) Figure [7.2](#page-29-1) in this document, Figure "Sequence diagram showing the data trans-

The interface provided by the [AUTOSAR Adaptive Platform](#page-6-2) in order to update non AUTOSAR Platform complies with the subset of ISO 22900-2:2017 ([D-PDU API](#page-6-16)) requirements. As this standard's coverage is wide, it is allowed to implement a reduced

The implementation of the [D-PDU API](#page-6-16) is processing binary data from the Flashing Adapter and do all of the required session, transport and network layer handling to send and receive the data on the physical vehicle bus with respect to the underlying protocols. The reason of using ISO 22900-2:2017 is to ensure that the specific Flashing Adapter from any vehicle or tool manufacturer can operate on a common software interface and can easily exchange [MVCI](#page-6-17) (Modular Vehicle Communication Interface)

In the case the targeted ECU by an update does not have the capability to switch between current and new [Software Cluster](#page-6-4), the vehicle package campaign should foresee to download not only the new version but also the currently installed version of the Software Cluster to be updated in order to make possible a rollback from the new version to the old version of the [Software Cluster](#page-6-4). The location to store the current [Software Package](#page-6-6) could be the Flashing Adapter but ultimately it has to be

As an implementation example, the pdu api source code and the communication pa-

<span id="page-26-2"></span>**[SWS\_VUCM\_01122]**{DRAFT} **Supported physical layers by [D-PDU API](#page-6-16) implementation** dISO\_11898\_2\_DWCAN (Dual Wire CAN), ISO\_11898\_3\_DWFTCAN (Dual Wire CAN Fault tolerant), SAE\_J2411\_SWCAN (Single Wire CAN) and IEEE\_802\_3(Ethernet) physical layers shall be supported if their respective physical vehicle bus is available inside the ECUc*[\(RS\\_VUCM\\_00035\)](#page-12-1)* All other physical layers

<span id="page-26-3"></span>**[SWS\_VUCM\_01123]**{DRAFT} **Supported application layers by [D-PDU API](#page-6-16) implementation** dISO\_15765\_3 (Unified diagnostic services, UDS on CAN, ISO withdrawn UDS), ISO\_14229\_3 (Unified diagnostic services on CAN implementation, UDSon-CAN) and ISO\_14229\_5 (Unified diagnostic services on Internet Protocol implementation, UDSonIP) application layers shall be supported if their respective application layer

<span id="page-26-4"></span>**[SWS\_VUCM\_01124]**{DRAFT} **Supported protocols by [D-PDU API](#page-6-16) implementation** dISO UDS on CAN with Application layer ISO\_15765\_3, ISO UDS on CAN with Application layer ISO\_14229\_3 (UDSonCAN) and ISO UDS on DoIP with Application layer ISO\_14229\_5 (UDSonIP) protocols shall be supported.c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

27 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

available to Flashing Adapter in order to flash it in case of a rollback.

API that is needed to update for instance a [AUTOSAR Classic Platform](#page-6-15).

<span id="page-26-0"></span>**7.9.6 Non Adaptive Platform update**

protocol module implementations.

rameters can be at appendix [F.](#page-88-0)

present in D-PDU API are optional.

<span id="page-26-1"></span>**7.9.6.1 D-PDU API implementation support**

is available inside the ECU.c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

All other application layers present in [D-PDU API](#page-6-16) are optional.

Management

These protocols are present in 'Table B.2 - Standard protocol combination list' of ISO

Dynamic Link Libraries for Windows operating system are not required. The Windows installation process out of ISO 22900-2:2017(E) chapter 8.7.2 is not applicable to the

A [D-PDU API](#page-6-16) implementation can be split at OSI-Layer 4 into a [D-PDU API](#page-6-16) imple-

The [D-PDU API](#page-6-16) implementation does not use the [D-PDU API](#page-6-16) root description file (RDF) as only one [D-PDU API](#page-6-16) implementation is required for [UCM](#page-6-10) within an [AUTOSAR](#page-6-2)

The only instance of the [D-PDU API](#page-6-16) within a [Software Cluster](#page-6-4) can be statically

The [D-PDU API](#page-6-16) implementation does not have to implement a protocol description

The Flashing Adapter can operate the [D-PDU API](#page-6-16) without using symbolic names and IDs during runtime. If the use case excludes frequent changes to the [MDF](#page-6-19)s, simple Flashing Adapter can even hardcode (e.g. in a header file) all necessary IDs and

[D-PDU API](#page-6-16) implementation does not need to be compatible to SAE J2534-1 and RP

[D-PDU API](#page-6-16) implementation does not need to implement the IOCTL filter data struc-

PDULockResource() and PDUUnlockResource() are used to lock and unlock exclusive access to a ComLogicalLink in case of parallel usage of the [D-PDU API](#page-6-16) implementation by multiple applications on the same physical communication link. Flashing of a Classic ECU always requires some exclusive access and should be handled in the

The [D-PDU API](#page-6-16) implementation does not have to implement the parameter

28 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[AUTOSAR Adaptive Platform](#page-6-2) which is using POSIX Operating System.

mentation on OSI-Layer 5 and the [VCI](#page-6-18)-Module on OSI-Layers 3 and 4.

The supported protocol module types are fixed in the [UCM](#page-6-10) use case.

operate the [D-PDU API](#page-6-16) without symbolic names.

<span id="page-27-1"></span>**7.9.6.3 Not required D-PDU API functions**

[AUTOSAR Adaptive Platform](#page-6-2) itself.

PDU\_IOCTL\_RESET

The Adaptive Platform does not need any migration path.

All other protocols are optional.

<span id="page-27-0"></span>**7.9.6.2 Not required D-PDU API concepts**

22900-2:2017(E).

[Adaptive Platform](#page-6-2).

file.

1210a.

ture.

linked with the Flashing Adapter.

Management

<span id="page-28-0"></span>**[SWS\_VUCM\_01131]**{DRAFT} **PDUIoCtl(PDU\_IOCTL\_RESET)** dThe call of PDUIoCtl(PDU\_IOCTL\_RESET) shall return the error code PDU\_ERR\_ID\_NOT\_SUPPORTED, if PDU\_IOCTL\_RESET is not implemented.c

<span id="page-28-1"></span>**[SWS\_VUCM\_01132]**{DRAFT} **PDUIoCtl(PDU\_IOCTL\_START\_MSG\_FILTER), PDUIoCtl(PDU\_IOCTL\_CLEAR\_MSG\_FILTER), PDUIoCtl( PDU\_IOCTL\_STOP\_MSG\_FILTER)** dThe call of PDUIoCtl() with any of the parameters PDU\_IOCTL\_START\_MSG, PDU\_IOCTL\_CLEAR\_MSG\_FILTER, PDU\_IOCTL\_SEND\_BREAK shall return the error code

The parameters PDU\_IOCTL\_START\_MSG, PDU\_IOCTL\_CLEAR\_MSG\_FILTER and PDU\_IOCTL\_CLEAR\_MSG\_FILTER are intended for the PassThru-Mode for comprimitives and therefore an implementation is not required for the Flashing Adapter.

The IOCTL command PDU\_IOCTL\_SEND\_BREAK is used to send a break signal on the ComLogicalLink. A break signal can only be sent on certain physical layers (e.g. SAE J1850 VPW physical links and UART physical links) which are not supported by

The [D-PDU API](#page-6-16) implementation of the [AUTOSAR Adap](#page-6-2)[tive Platform](#page-6-2) does not have to implement the returned codes PDU\_ERR\_CABLE\_UNKNOWN, PDU\_ERR\_RSC\_LOCKED, PDU\_ERR\_RSC\_NOT\_LOCKED, PDU\_ERR\_API\_SW\_OUT\_OF\_DATE and

There is no cable attached to the ECU and therefore no cable detection return code

Locking is not required for the Flashing Adapter, therefore PDU\_ERR\_RSC\_LOCKED

29 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

There is no separation of [D-PDU API](#page-6-16)-Software with the [MVCI](#page-6-17) protocol module firmware required in the [AUTOSAR Adap](#page-6-2)[tive Platform](#page-6-2), so PDU\_ERR\_API\_SW\_OUT\_OF\_DATE and

PDU\_ERR\_MODULE\_FW\_OUT\_OF\_DATE return codes could not occur.

and PDU\_ERR\_RSC\_NOT\_LOCKED return code could not occur.

PDU\_ERR\_ID\_NOT\_SUPPORTED.c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

PDU\_ERR\_MODULE\_FW\_OUT\_OF\_DATE.

PDU\_ERR\_CABLE\_UNKNOWN could occur.

*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

[UCM](#page-6-10).

Management

<span id="page-29-0"></span>**7.9.6.4 Classic platform update with V-UCM and diagnostic tool**

Adaptive AUTOSAR Machine

Vehicle State Manager

DoIP

UCM

UCM Master

UDS on DoIP

**Figure 7.2: Classic platform update with [V-UCM](#page-6-1) and diagnostic tool**

The Diagnostic Manager connects the Diagnostic tool to the Adaptive Platform. The diagnostic application is acting like an [OTA Client](#page-6-12) and uses the [V-UCM](#page-6-1) services to

Note that this approach allows to update through Diagnostic Tool not only Classic ECU,

30 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Garage tester

Driver Interface

VCI Module 2 Ethernet

> Classic AUTOSAR

Flashing Adapter

ISO 22900-2 (D-PDU API)

UDS on CAN

VCI Module 1 CAN

> <span id="page-29-1"></span>Classic AUTOSAR

push [Vehicle Packages](#page-6-5) and [Software Packages](#page-6-6).

but also Adaptive or Proprietary/Legacy Machines.

Updating Classic from diagnostic tester

Communication medium

Communication channel Ethernet or CAN/DoCAN Bus

Vehicle

Management

AUTOSAR AP R23-11

Classic AUTOSAR (ECU instance)

Non AUTOSAR

Concept paper yyyy-nn-dd 11

Diagnostic Application is acting like an OTA Client

Diagnostic application

> Diagnostic Manager

[V-UCM](#page-6-1) supports a mechanism to provide the state of an update campaign typically to [OTA Client](#page-6-12), [Vehicle Driver Application](#page-6-20) and [Vehicle State Manager](#page-6-8).

31 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-30-0"></span>**7.10 Status reporting**

Management

Transfer finished

SOFTWAREPACKAGE\_TRANSFERRING

do / DistributeSoftwarePackages

[not (InvalidPackageManifest | LackResources | FailedDependency) & approvalRequired[transfer]==False)]

> PROCESSING do / ProcessingSoftwarePackages

All Packages processed successfully [All SoftwarePackageStates == kProcessed & approvalRequired[activate]==True] /ApprovalRequired := True

> transferData(), transferExit(), TransferStart

Update start

TRANSFERRING Campaign

LackResources | FailedDependency |

cancelCampaign(), NonRecoverableFailure [InvalidPackageManifest]

cancelCampaign(), UCMMaster.deleteTransfer()

UPDATING

[(Start Proc. first SWP || A ll SWPs transferred) & ApprovalRequired[process]==False & All CurrentStatus==Idle]

DriverApproval(True) [approvalRequired[activate]==True] /ApprovalRequired := False

<span id="page-31-0"></span>**Figure 7.3: Campaign State Machine ([CampaignState](#page-58-5) field)**

32 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

NonRecoverableFailure, cancelCampaign()

All Packages processed successfully [All SoftwarePackageStates == kProcessed & approvalRequired[activate]==False]

VEHICLEPACKAGE\_TRANSFERRING

transferData()

[not (InvalidPackageManifest | LackResources | FailedDependency) & approvalRequired [transfer]==True)]

NonRecoverableFailure] DriverApproval(True)

[ApprovalRequired==True] /ApprovalRequired := False

DriverApproval(True) [approvalRequired[process]==True && All CurrentStatus==Idle] /ApprovalRequired := False

transferData(), transferExit(), TransferStart

do / VehiclePackageReceiving

/ApprovalRequired := True [InvalidPackageManifest |

transferExit()

start

transferVehiclePackage() [All CurrentStatus==Idle] /ApprovalRequired:=False

> Campaign aborted

All SWPs transferred [approvalRequired [process]==True] /ApprovalRequired := True

CANCELLING

[Any CurrentStatus == kRollingBackFailed]

do / Cancelling

[All CurrentStatus==Idle]

[SyncingDone]

ROLLINGBACK\_FAILED

Campaign failed

ActivationFailure, cancelCampaign()

stm DOC\_V-UCM\_StM\_CampaignState

SYNCING do / ComputeUpdates

IDLE

SwPackageInventory(), GetSwClusterInfo()

> [All CurrentStatus == Idle]

Campaign successful

VehicleCheck(True)

ACTIVATING

All CurrentStatus == Activated

VEHICLE\_CHECKING do / VehicleSanityCheck

VehicleCheck(False), cancelCampaign()

do / UCM.Activate()

All CurrentStatus == Activated

Management

Campaign start

Campaign aborted

transferVehiclePackage() [All CurrentStatus==Idle] /ApprovalRequired:=False

[SyncingDone]

IDLE

[All CurrentStatus==Idle]

**Figure 7.4: Campaign State Machine for OTA Client ([TransferState](#page-52-7) field)**

Diagrams [7.3](#page-31-0) and [7.4](#page-32-5) do not include behaviour after reset ([\[SWS\\_VUCM\\_01205\]](#page-14-5) for

<span id="page-32-4"></span>**[SWS\_VUCM\_01201] Sequential orchestration of campaigns** d[V-UCM](#page-6-1) shall orches-

<span id="page-32-3"></span>**[SWS\_VUCM\_01265] TransferState field** d[V-UCM](#page-6-1) shall provide the state of a campaign over the [TransferState](#page-52-7) field of the [V-UCM](#page-6-1)'s [VehiclePackageManagement](#page-52-6)

<span id="page-32-2"></span>**[SWS\_VUCM\_01203] CampaignState field** d[V-UCM](#page-6-1) shall provide the state of a campaign over the [CampaignState](#page-58-5) field of the [V-UCM](#page-6-1) [VehicleDriverApplication-](#page-58-3)[Interface](#page-58-3) and [VehicleStateManagerInterface](#page-61-3).c*[\(RS\\_VUCM\\_00042\)](#page-13-0)* There is an overview of the campaign state machine in Fig. [7.3](#page-31-0) detailing V-UCM campaign

<span id="page-32-1"></span>**[SWS\_VUCM\_01204] Initial state** d[V-UCM](#page-6-1) shall have [kIdle](#page-48-10) default state.c*[\(RS\\_-](#page-12-1)*

33 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

trate at most a single campaign at any one time.c*[\(RS\\_VUCM\\_00043\)](#page-13-2)*

SwPackageInventory(), GetSwClusterInfo()

SYNCING do / ComputeUpdates

<span id="page-32-5"></span>do / Cancelling

[Any CurrentStatus == kRollingBackFailed]

service interface.c*[\(RS\\_VUCM\\_00042\)](#page-13-0)*

stm DOC\_V-UCM\_StM\_TransferState

ROLLINGBACK\_FAILED

more details)

states and transitions.

<span id="page-32-0"></span>**7.10.1 States**

*[VUCM\\_00035\)](#page-12-1)*

[All CurrentStatus == Idle]

Management

AUTOSAR AP R23-11

TRANSFERRING

Transfer finished

UPDATING

Update start

Campaign failed

successful CANCELLING

Campaign

<span id="page-33-3"></span>**[SWS\_VUCM\_01207] Trigger on [kSoftwarePackage\\_Transferring](#page-48-6) state** dOn transition to [kSoftwarePackage\\_Transferring](#page-48-6) state and if all [UCM](#page-6-10)s part of the campaign are in kIdle state, [V-UCM](#page-6-1) shall start or resume transferring (Transfer-Start and TransferData as well as TransferExit if no streaming required) the software packages to the [UCM](#page-6-10)s according to the campaign orchestration.c*[\(RS\\_-](#page-12-1)*

<span id="page-33-4"></span>**[SWS\_VUCM\_01209] Trigger on [kProcessing](#page-48-7) state** dOn transition to [kProcess](#page-48-7)[ing](#page-48-7) state, [V-UCM](#page-6-1) shall call ProcessSwPackage method to [UCM](#page-6-10)s to start or resume processing the software packages ready for processing according to the campaign

<span id="page-33-2"></span>**[SWS\_VUCM\_00210] Transferring of software packages on [kProcessing](#page-48-7) state** dIf [V-UCM](#page-6-1) is in [kProcessing](#page-48-7) state, [V-UCM](#page-6-1) shall transfer [Software Packages](#page-6-6) to the [UCM](#page-6-10)s according to the campaign orchestration.c*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_-](#page-13-2)*

<span id="page-33-5"></span>**[SWS\_VUCM\_01212] Trigger on [kActivating](#page-48-8) state** dOn transition to [kActivat](#page-48-8)[ing](#page-48-8) state, [V-UCM](#page-6-1) shall ask [UCM](#page-6-10)s to activate the software with Activate method call according to the campaign orchestration as configured in the [VehiclePackage](#page-71-0).c

<span id="page-33-6"></span>**[SWS\_VUCM\_01214]**{DRAFT} **Final action on [kVehicleChecking](#page-48-9) state** dIf [V-UCM](#page-6-1) is in [kVehicleChecking](#page-48-9) state and receives the method [VehicleCheck](#page-62-3) call with parameter [vehicleCheckResolution](#page-62-5)=True, [V-UCM](#page-6-1) shall secondly commit (Finish)

<span id="page-33-7"></span>**[SWS\_VUCM\_01215]**{DRAFT} **Trigger on [kCancelling](#page-48-4) state** dOn transition to [kCancelling](#page-48-4) state, [V-UCM](#page-6-1) shall rollback (Rollback) the activated or being verified [Software Clusters](#page-6-4), and revert the processed packages (RevertProcessedSw-

<span id="page-33-8"></span>**[SWS\_VUCM\_01216] Final action on [kCancelling](#page-48-4) state** dIf [V-UCM](#page-6-1) is in [kCan](#page-48-4)[celling](#page-48-4) state and the rollback of software on all [UCM](#page-6-10)s is successful (successful Rollback and transition from kRollingBack to kRolledBack), [V-UCM](#page-6-1) shall secondly commit (Finish) the software on all [UCM](#page-6-10)s part of the campaign.c*[\(RS\\_VUCM\\_-](#page-12-1)*

<span id="page-33-9"></span>**[SWS\_VUCM\_01217] Monitoring of [UCM](#page-6-10)s** d[V-UCM](#page-6-1) shall subscribe to the CurrentStatus field, in order to follow the current campaign from the state of the [UCM](#page-6-10)s.c

<span id="page-33-1"></span>**[SWS\_VUCM\_01218] Transition from [kIdle](#page-48-10) state to [kSyncing](#page-48-11) state** dIf [V-UCM](#page-6-1) is in [kIdle](#page-48-10) state for [CampaignState](#page-58-5) field and [kIdle](#page-49-7) state for [TransferState](#page-52-7) [f](#page-52-7)ield, [V-UCM](#page-6-1) shall enter the [kSyncing](#page-48-11) state for [CampaignState](#page-58-5) and [kSyncing](#page-49-8) for

34 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

the software on all [UCM](#page-6-10)s part of the campaign.c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

Packages) of the [UCM](#page-6-10)s part of the campaign.c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

*[VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00043\)](#page-13-2)*

*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00043\)](#page-13-2)*

*[00043\)](#page-13-2)*

*[00035\)](#page-12-1)*

*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

<span id="page-33-0"></span>**7.10.2 States Transitions**

orchestration.c*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00043\)](#page-13-2)*

Management

[TransferState](#page-52-7) on a request to [GetSwClusterInfo](#page-54-1) or [SwPackageInventory](#page-55-1).c

<span id="page-34-0"></span>**[SWS\_VUCM\_01219] Transition from [kSyncing](#page-48-11) state to [kIdle](#page-48-10) state** dIf [V-UCM](#page-6-1) is in [kSyncing](#page-48-11) state for [CampaignState](#page-58-5) field and [kSyncing](#page-49-8) state for [Transfer-](#page-52-7)[State](#page-52-7) field, [V-UCM](#page-6-1) shall enter the [kIdle](#page-48-10) state and [kIdle](#page-49-7) for [TransferState](#page-52-7) on completion of [GetSwClusterInfo](#page-54-1) or [SwPackageInventory](#page-55-1).c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

<span id="page-34-1"></span>**[SWS\_VUCM\_01220] Transition from [kIdle](#page-48-10) state to [kVehiclePackageTrans](#page-48-5)[ferring](#page-48-5) and [kTransferring](#page-49-6) states** dIf [V-UCM](#page-6-1) is in [kIdle](#page-48-10) state for [Campaign-](#page-58-5)[State](#page-58-5) field and [kIdle](#page-49-7) state for [TransferState](#page-52-7) field, [V-UCM](#page-6-1) shall enter the [kVe](#page-48-5)[hiclePackageTransferring](#page-48-5) state and [kTransferring](#page-49-6) state on successful com-

<span id="page-34-2"></span>**[SWS\_VUCM\_01221] Transition from [kVehiclePackageTransferring](#page-48-5) state and [kTransferring](#page-49-6) state to [kCancelling](#page-48-4) state** dIf [V-UCM](#page-6-1) is in [kVehiclePack](#page-48-5)[ageTransferring](#page-48-5) state for [CampaignState](#page-58-5) field and [kTransferring](#page-49-6) state for [TransferState](#page-52-7) field, [V-UCM](#page-6-1) shall enter the [kCancelling](#page-48-4) state for [Campaign-](#page-58-5)[State](#page-58-5) and [kCancelling](#page-49-9) state for [TransferState](#page-52-7) on unsuccessful completion of [TransferExit](#page-56-1) ([Vehicle Package](#page-6-5)) or successful completion of [DeleteTrans](#page-53-2)[fer](#page-53-2) ([Vehicle Package](#page-6-5)) or non recoverable error of [TransferData](#page-55-0).c*[\(RS\\_VUCM\\_-](#page-12-1)*

<span id="page-34-3"></span>**[SWS\_VUCM\_01222] Transition from [kVehiclePackageTransferring](#page-48-5) state to [kSoftwarePackage\\_Transferring](#page-48-6) state** dIf [V-UCM](#page-6-1) is in [kVehiclePack](#page-48-5)[ageTransferring](#page-48-5) state, [V-UCM](#page-6-1) shall enter the [kSoftwarePackage\\_Transfer](#page-48-6)[ring](#page-48-6) state on successful completion of [TransferExit](#page-56-1) ([Vehicle Package](#page-6-5)).c*[\(RS\\_-](#page-12-1)*

<span id="page-34-4"></span>**[SWS\_VUCM\_01227] Transition from [kSoftwarePackage\\_Transferring](#page-48-6) state and [kTransferring](#page-49-6) state to [kCancelling](#page-48-4) state** dIf [V-UCM](#page-6-1) is in [kSoftwarePack](#page-48-6)[age\\_Transferring](#page-48-6) state for [CampaignState](#page-58-5) and [kTransferring](#page-49-6) state for [TransferState](#page-52-7), [V-UCM](#page-6-1) shall enter the [kCancelling](#page-48-4) state for [CampaignState](#page-58-5) and [kCancelling](#page-49-9) state for [TransferState](#page-52-7) on successful cancellation request [\(](#page-53-3) [CancelCampaign](#page-53-3)) or if there is a non recoverable transfer failure from one of the

<span id="page-34-5"></span>**[SWS\_VUCM\_01228] Transition from [kSoftwarePackage\\_Transferring](#page-48-6) state and [kTransferring](#page-49-6) state to [kProcessing](#page-48-7) state and [kUpdating](#page-49-10) state** dWhen [V-UCM](#page-6-1) is in [kSoftwarePackage\\_Transferring](#page-48-6) state for [CampaignState](#page-58-5) and [kTransferring](#page-49-6) state for [TransferState](#page-52-7), if all [Software Packages](#page-6-6) are ready for processing, all Software Packages from all [UCM](#page-6-10)s are at state kTransferred or at least one [Software Package](#page-6-6) started being processed by ProcessSwPackage call to one [UCM](#page-6-10) according to the campaign orchestration, [V-UCM](#page-6-1) shall enter the [kPro](#page-48-7)[cessing](#page-48-7) state for [CampaignState](#page-58-5) and [kUpdating](#page-49-10) state for [TransferState](#page-52-7).c

*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037,](#page-13-3) [RS\\_VUCM\\_00038,](#page-13-5) [RS\\_VUCM\\_00043\)](#page-13-2)*

35 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

pletion of [TransferVehiclePackage](#page-57-0).c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

*[VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037,](#page-13-3) [RS\\_VUCM\\_00038\)](#page-13-5)*

*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00033\)](#page-12-3)*

*[00035,](#page-12-1) [RS\\_VUCM\\_00039\)](#page-13-6)*

[UCM](#page-6-10)s.c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

Management

<span id="page-35-0"></span>**[SWS\_VUCM\_01229]**{DRAFT} **SafetyConditions while processing stream** dIn the case there is transition from [kSoftwarePackage\\_Transferring](#page-48-6) state to [kProcessing](#page-48-7) state, the SafetyConditions for [kProcessing](#page-48-7) state shall apply even though there are [Software Packages](#page-6-6) transferring.c*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_-](#page-13-3)*

It is integrator's responsibility to make sure in this use case that safety conditions for

<span id="page-35-1"></span>**[SWS\_VUCM\_01234] Transition from [kProcessing](#page-48-7) state to [kActivating](#page-48-8) state** dIf [V-UCM](#page-6-1) is in [kProcessing](#page-48-7) state and all software packages of the campaign have been successfully (successful ProcessSwPackage) processed and all [UCM](#page-6-10)s part to the campaign are in the kReady state, [V-UCM](#page-6-1) shall enter the [kActivating](#page-48-8) state.c

<span id="page-35-2"></span>**[SWS\_VUCM\_01236] Transition from [kProcessing](#page-48-7) state and [kUpdating](#page-49-10) state to [kCancelling](#page-48-4) state** dIf [V-UCM](#page-6-1) is in [kProcessing](#page-48-7) state for [CampaignState](#page-58-5) and [kUpdating](#page-49-10) state for [TransferState](#page-52-7), [V-UCM](#page-6-1) shall enter the [kCancelling](#page-48-4) state for [CampaignState](#page-58-5) and [kCancelling](#page-49-9) state for [TransferState](#page-52-7) on successful cancellation request ([CancelCampaign](#page-53-3)) or in case of non recoverable processing failure

<span id="page-35-3"></span>**[SWS\_VUCM\_01239] Transition from [kActivating](#page-48-8) state and [kUpdating](#page-49-10) state to [kCancelling](#page-48-4) state** dIf [V-UCM](#page-6-1) is in [kActivating](#page-48-8) state for [CampaignState](#page-58-5) and [kUpdating](#page-49-10) state for [TransferState](#page-52-7), [V-UCM](#page-6-1) shall enter the [kCancelling](#page-48-4) state for [CampaignState](#page-58-5) and [kCancelling](#page-49-9) state for [TransferState](#page-52-7) if any [UCM](#page-6-10)s part of the campaign unsuccessfully (unsuccessful Activate and transition from kVerifying

<span id="page-35-4"></span>**[SWS\_VUCM\_01240] Transition from [kActivating](#page-48-8) state to [kVehicleChecking](#page-48-9) state** dIf [V-UCM](#page-6-1) is in [kActivating](#page-48-8) state, [V-UCM](#page-6-1) shall enter the [kVehicleChecking](#page-48-9) state if all [UCM](#page-6-10)s part of the campaign successfully (successful Activate and transition from kVerifying to kActivated) completed activation.c*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_-](#page-13-3)*

<span id="page-35-5"></span>**[SWS\_VUCM\_01241]**{DRAFT} **Transition from [kVehicleChecking](#page-48-9) state and [kUpdating](#page-49-10) state to [kCancelling](#page-48-4) state** dIf [V-UCM](#page-6-1) is in [kVehicleChecking](#page-48-9) state for [CampaignState](#page-58-5) and [kUpdating](#page-49-10) state for [TransferState](#page-52-7), and receives the method [VehicleCheck](#page-62-3) call with parameter [vehicleCheckResolution](#page-62-5)=False, [V-](#page-6-1) [-UCM](#page-6-1) shall enter the [kCancelling](#page-48-4) state for [CampaignState](#page-58-5) and [kCancelling](#page-49-9)

<span id="page-35-6"></span>**[SWS\_VUCM\_01242] Transition from [kVehicleChecking](#page-48-9) state and [kUpdating](#page-49-10) state to [kIdle](#page-48-10) state** dIf [V-UCM](#page-6-1) is in [kVehicleChecking](#page-48-9) state for [CampaignState](#page-58-5) and [kUpdating](#page-49-10) state for [TransferState](#page-52-7) and all [UCM](#page-6-10)s part of the campaign transitioned from kCleaningUp to kIdle, [V-UCM](#page-6-1) shall enter the [kIdle](#page-48-10) state for [Cam-](#page-58-5)

<span id="page-35-7"></span>**[SWS\_VUCM\_01276]**{DRAFT} **Transition from [kRollingBackFailed](#page-48-12) state to [kI](#page-48-10)[dle](#page-48-10) state** dIf [V-UCM](#page-6-1) is in [kRollingBackFailed](#page-48-12) state for [CampaignState](#page-58-5) field and

36 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[paignState](#page-58-5) and [kIdle](#page-49-7) state for [TransferState](#page-52-7).c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

Processing will also cover safety approach of transferring.

*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037,](#page-13-3) [RS\\_VUCM\\_00038\)](#page-13-5)*

to kRollingBack) completed activation.c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

state for [TransferState](#page-52-7).c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

of one of the [UCM](#page-6-10)s.c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

*[VUCM\\_00037\)](#page-13-3)*

*[VUCM\\_00037\)](#page-13-3)*

Management

[kRollingBackFailed](#page-49-11) state for [TransferState](#page-52-7) field, [V-UCM](#page-6-1) shall enter the [kI](#page-48-10)[dle](#page-48-10) state and [kIdle](#page-49-7) for [TransferState](#page-52-7) when all [UCM](#page-6-10) CurrentStatus fields are

<span id="page-36-6"></span>**[SWS\_VUCM\_01277]**{DRAFT} **Transition from [kCancelling](#page-48-4) state to [kRolling-](#page-48-12)[BackFailed](#page-48-12) state** dIf [V-UCM](#page-6-1) is in [kCancelling](#page-48-4) state for [CampaignState](#page-58-5) field and [kCancelling](#page-49-9) state for [TransferState](#page-52-7) field, [V-UCM](#page-6-1) shall enter the [kRolling-](#page-48-12)[BackFailed](#page-48-12) state and [kRollingBackFailed](#page-49-11) for [TransferState](#page-52-7) when at least one [UCM](#page-6-10) CurrentStatus field transitions to kRollingBackFailed.c*[\(RS\\_VUCM\\_-](#page-12-1)*

<span id="page-36-1"></span>**[SWS\_VUCM\_01243] Transition from [kCancelling](#page-48-4) state to [kIdle](#page-48-10) state** dIf [V-](#page-6-1) [-UCM](#page-6-1) is in [kCancelling](#page-48-4) state for [CampaignState](#page-58-5) and [kCancelling](#page-49-9) state for [TransferState](#page-52-7) and all [UCM](#page-6-10)s part of the campaign transitioned from kCleaningUp to kIdle, [V-UCM](#page-6-1) shall enter the [kIdle](#page-48-10) state for [CampaignState](#page-58-5) and [kIdle](#page-49-7) state

<span id="page-36-3"></span>**[SWS\_VUCM\_01246]**{DRAFT}**Unreachable UCM during update campaign** dIn case a [UCM](#page-6-10) is not reachable by [V-UCM](#page-6-1) during an update campaign (from [kTransferring](#page-49-6) or [kUpdating](#page-49-10)), [V-UCM](#page-6-1) shall transit to [kCancelling](#page-48-4) state for [CampaignState](#page-58-5) and [kCancelling](#page-49-9) state for [TransferState](#page-52-7).c*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037\)](#page-13-3)*

[CancelCampaign](#page-53-3) method could be used at garage to unlock a blocked update. Details on action by [V-UCM](#page-6-1), like cleaning up the several [UCM](#page-6-10)s, changing [AUTOSAR Adap-](#page-6-2)

In case an update campaign was cancelled, a new update campaign could use again the already transferred [Software Packages](#page-6-6). [V-UCM](#page-6-1) could list transferred [Soft-](#page-6-6)

<span id="page-36-2"></span>**[SWS\_VUCM\_01244]**{DRAFT} **Cancellation of an update campaign shall be possible** dMethod [CancelCampaign](#page-53-3) from [V-UCM](#page-6-1) shall trigger a campaign cancel from [kTransferring](#page-49-6) or [kUpdating](#page-49-10) states (from [TransferState](#page-52-7) field).c*[\(RS\\_VUCM\\_-](#page-12-1)*

<span id="page-36-4"></span>**[SWS\_VUCM\_01270]**{DRAFT} **New campaign disabling** d[V-UCM](#page-6-1) shall remain in [kIdle](#page-48-10) when a [CancelCampaign](#page-53-3) method has been called with [disableCampaign](#page-53-4)

<span id="page-36-5"></span>**[SWS\_VUCM\_01271]**{DRAFT} **New campaign enabling** dMethod [AllowCampaign](#page-53-5) from [V-UCM](#page-6-1) shall reallow new campaign after a [CancelCampaign](#page-53-3) method was called

<span id="page-36-7"></span>**[SWS\_VUCM\_01280]**{DRAFT} **Maximum campaign duration** d[V-UCM](#page-6-1) shall cancel the campaign when the campaign duration (time from when [V-UCM](#page-6-1) transitions to [kTransfer](#page-47-6), considering only the active or powered Machine time and excluding time

37 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

at kIdle.c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

for [TransferState](#page-52-7).c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

<span id="page-36-0"></span>**7.11 Campaign cancelling**

*[00035,](#page-12-1) [RS\\_VUCM\\_00037\)](#page-13-3)*

parameter set.c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

[tive Platform](#page-6-2) states, etc. are implementation specific.

[ware Packages](#page-6-6) by calling the [UCM](#page-6-10)s with GetSwPackages.

with [disableCampaign](#page-53-4) parameter set.c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

*[00035\)](#page-12-1)*

Management

waiting for driver approvals) exceeds [maximumDurationOfCampaign](#page-71-2)c*[\(RS\\_VUCM\\_-](#page-13-2)*

Time counter starts after [TransferVehiclePackage](#page-57-0) method call and have to be

<span id="page-37-6"></span>**[SWS\_VUCM\_01273]**{DRAFT} **[CancelCampaign](#page-53-3) [kCancelFailed](#page-64-10) error** d[Cancel-](#page-53-3)[Campaign](#page-53-3) shall raise the error [ApplicationError](#page-6-14) [kCancelFailed](#page-64-10) in case can-

<span id="page-37-7"></span>**[SWS\_VUCM\_01274]**{DRAFT} **[CancelCampaign](#page-53-3) [kOperationNotPermitted](#page-64-9) error** d[CancelCampaign](#page-53-3) shall raise the error [ApplicationError](#page-6-14) [kOperationNot-](#page-64-9)[Permitted](#page-64-9) in case the [V-UCM](#page-6-1) states are at [kIdle](#page-49-7), [kSyncing](#page-49-8) or [kCancelling](#page-49-9).c

After campaign is finished (finish method has been sent to all [UCM](#page-6-10)s), [V-UCM](#page-6-1) should report to [Backend](#page-6-3) server status of the vehicle, with for instance updated information

<span id="page-37-1"></span>**[SWS\_VUCM\_01247] Method to read History Report** d[V-UCM](#page-6-1) shall provide a method [GetCampaignHistory](#page-54-2) to retrieve all actions that have been performed by [V-UCM](#page-6-1) when exiting state [kUpdating](#page-49-10) from a specific time window.c*[\(RS\\_VUCM\\_00034\)](#page-12-4)*

<span id="page-37-2"></span>**[SWS\_VUCM\_01248] Content of History Report** d[V-UCM](#page-6-1) shall save the point in time when [TransferVehiclePackage](#page-57-0) method is called and the point in time when [kIdle](#page-48-10) state is entered from any state except [kSyncing](#page-48-11) based on [timeBaseResource](#page-70-3) and

The elements of [UCMHistoryVectorType](#page-48-13) [\[SWS\\_VUCM\\_00254\]](#page-48-2) are not sorted.

<span id="page-37-5"></span>**[SWS\_VUCM\_01279] Keep history of Driver notification during campaign** dIf all [approvalRequired](#page-71-3) values are false in the campaign when [V-UCM](#page-6-1) is recording campaign history, [V-UCM](#page-6-1) shall unset [driverNotified](#page-45-6) attribute otherwise set it.c*[\(RS\\_-](#page-12-4)*

<span id="page-37-3"></span>**[SWS\_VUCM\_01266]**{DRAFT} **Subordinate Not Available On The Network** d[V-UCM](#page-6-1) shall record persistently into history the error [kSubordinateNotAvailableOn-](#page-46-6)[TheNetwork](#page-46-6) in case one of the UCM subordinate involved in the current campaign

<span id="page-37-4"></span>**[SWS\_VUCM\_01267]**{DRAFT} **Vehicle State Manager Communication Error** d[V-](#page-6-1) [-UCM](#page-6-1) shall record persistently the error [kVehicleStateManagerCommunication-](#page-46-7)[Error](#page-46-7) into history in case the communication with [Vehicle State Manager](#page-6-8) is not

38 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

the campaign result in [CampaignHistoryType](#page-44-2)c*[\(RS\\_VUCM\\_00034\)](#page-12-4)*

stops offering its [Service](#page-6-11) Interface.c*[\(RS\\_VUCM\\_00034\)](#page-12-4)*

persisted in order to resume after shutdown and restart of Machine.

celling of a campaign fails.c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

*[00043\)](#page-13-2)*

*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

*[VUCM\\_00034\)](#page-12-4)*

possible.c*[\(RS\\_VUCM\\_00034\)](#page-12-4)*

<span id="page-37-0"></span>**7.12 Campaign Reporting**

of [Software Clusters](#page-6-4) present in vehicle.

Management

<span id="page-38-1"></span>**[SWS\_VUCM\_01268]**{DRAFT} **Vehicle Driver Interface Communication Error** d[V-](#page-6-1) [-UCM](#page-6-1) shall record persistently the error [kVehicleDriverInterfaceCommunica](#page-46-8)[tionError](#page-46-8) into history in case the communication with Vehicle Driver Interface is no

<span id="page-38-2"></span>**[SWS\_VUCM\_01269]**{DRAFT} **Campaign cancellation history** dIf [CancelCam](#page-53-3)[paign](#page-53-3) method is called, [V-UCM](#page-6-1) shall record persistently the error [kCampaignCan-](#page-46-9)

• PUBLIC 公開

longer possible.c*[\(RS\\_VUCM\\_00034\)](#page-12-4)*

[celled](#page-46-9) into history.c*[\(RS\\_VUCM\\_00034\)](#page-12-4)*

<span id="page-38-0"></span>**7.13 Content of Vehicle Package**

Vehicle Package

overwriting default [V-UCM](#page-6-1) for this specific campaign.

Signed ARXML file

Software Package **manifest** A

Software Package **manifest** B

OEM authentication tag

Vehicle Package manifest

**Figure 7.5: Vehicle package overview**

A [Vehicle Package](#page-6-5) is typically assembled by an OEM [Backend](#page-6-3). A [Vehicle](#page-6-5) [Package](#page-6-5) has to be modelled as a so-called [VehiclePackage](#page-71-0) which describes the content of the [Vehicle Package](#page-6-5). It contains a collection of [Software Pack](#page-6-6)[age](#page-6-6) [Manifest](#page-6-21)s extracted from [Backend](#page-6-3) packages stored in the [Backend](#page-6-3) database. These [Software Package](#page-6-6)s have to be modelled as a so-called [SoftwarePack](#page-68-0)[age](#page-68-0) which describes the content of the [Software Package](#page-6-6). A [Vehicle Package](#page-6-5) contains only one [Vehicle Package](#page-6-5) [Manifest](#page-6-21). Several archive file formats could be used for the [Vehicle Package](#page-6-5) or [Software Package](#page-6-6) like .zip, gz, bz2, etc. [UCM](#page-6-10) and [V-UCM](#page-6-1) could implement several extraction algorithm compatible with several archiving formats and identify the right format to apply by analysing the file header.

It is possible that within an update campaign, several [Machine](#page-6-22) or [ECU](#page-6-7)s need to be updated/installed/removed by groups. Some [Software Clusters](#page-6-4) could require reboot of [Machine](#page-6-22) or [ECU](#page-6-7), some just a restart of [Adaptive Application](#page-6-13) or nothing (waiting passively for next reboot) to get activated. To optimize a campaign or fulfil dependencies, it could be required to activate [Software Clusters](#page-6-4) one after the other or several at once. To support all possible campaigns, the [Vehicle Pack](#page-6-5)[age](#page-6-5) includes a model describing this coordination. It also contains a way to identify the several involved [UCM](#page-6-10)s for packages distribution within the vehicle and potentially

39 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Software Package A Signed container

SoftwareCluster A

Signed container Executables Data Manifests

Software Package Manifest

Authentication tag

Software Cluster Manifest

Authentication tag

Management

AUTOSAR AP R23-11

Software Package B Signed container

SoftwareCluster B

Signed container Executables Data Manifests

Software Package Manifest

Authentication tag

Software Cluster Manifest

Authentication tag

You can find below for information purpose a description of the information that must

• Repository: uri, repository or diagnostic address, for history, tracking and security

• Vehicle Driver notifications: it might be needed to ask vehicle driver if [V-UCM](#page-6-1) can start transferring [Software Packages](#page-6-6), processing it and activating it but also

• Safety policy: safety policy index to be used as argument to subscribe a field to vehicle safety manager. With this field, [V-UCM](#page-6-1) will be informed at any time of

• Campaign orchestration: You can refer to [\[7\]](#page-7-9) for more details. This campaign model allows to group activation of several [UCM](#page-6-10)s and group [Software Pack-](#page-6-6)

<span id="page-39-2"></span>**[SWS\_VUCM\_01301]**{DRAFT} **[Vehicle Package](#page-6-5) authentication** dThe [Vehicle](#page-6-5) [Package](#page-6-5) shall be successfully authenticated by the [V-UCM](#page-6-1) using [CryptoService-](#page-66-2)[Certificate](#page-66-2) at [TransferData](#page-55-0) or [TransferExit](#page-56-1) call before any transfer of the [Software Packages](#page-6-6), otherwise raise [ApplicationError](#page-6-14) [kOperationNotPer-](#page-64-9)

If [Vehicle Package](#page-6-5) is not yet authenticated, [V-UCM](#page-6-1) does not accept any transfer of [Software Packages](#page-6-6) that are not confirmed to be part of Campaign for security

<span id="page-39-3"></span>**[SWS\_VUCM\_01302]**{DRAFT} **[Vehicle Package](#page-6-5) authentication failure** dIn case [Vehicle Package](#page-6-5) authentication fails at [TransferExit](#page-56-1) call, [V-UCM](#page-6-1) shall raise the [ApplicationError](#page-6-14) [kAuthenticationFailed](#page-64-11).c*[\(RS\\_VUCM\\_00039,](#page-13-6) [RS\\_-](#page-13-2)*

<span id="page-39-1"></span>**[SWS\_VUCM\_01303]**{DRAFT} **Dependencies between [Software Clusters](#page-6-4)** d[V-](#page-6-1) [-UCM](#page-6-1) shall check dependencies based on [Vehicle Package](#page-6-5) [Manifest](#page-6-21), [Software](#page-6-6) [Packages](#page-6-6) [Manifest](#page-6-21)s and information on already installed [Software Clusters](#page-6-4) and their dependencies retrieved from [UCM](#page-6-10)s using Package Manager service interface method GetSwClusterManifestInfo before a transfer of [Software Packages](#page-6-6).c

The vehicle dependency tree could be resolved by the backend after calling

<span id="page-39-0"></span>**[SWS\_VUCM\_01311] Semantic versionning** d[V-UCM](#page-6-1) shall compute [Soft](#page-67-0)[wareCluster](#page-67-0) dependency check comparing only MajorVersion and MinorVersion.c

40 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

inform him of the necessary safety requirements if applicable.

be contained in Vehicle Package manifest:

• Vehicle description: vehicle description

campaign if vehicle safety is met or not.

[ages](#page-6-6) processing and transferring.

[mitted](#page-64-9).c*[\(RS\\_VUCM\\_00039,](#page-13-6) [RS\\_VUCM\\_00043\)](#page-13-2)*

*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00043\)](#page-13-2)*

• [V-UCM](#page-6-1) identifiers list: defines backup [V-UCM](#page-6-1)s

purposes

purpose.

*[VUCM\\_00043\)](#page-13-2)*

[GetSwClusterInfo](#page-54-1).

*[\(RS\\_VUCM\\_00033\)](#page-12-3)*

Management

For [SoftwareCluster](#page-67-0) dependency check [SWS\_UCM\_00319] or [Vehicle Pack](#page-6-5)[age](#page-6-5) compatibility against [V-UCM](#page-6-1) [\[SWS\\_VUCM\\_01308\]](#page-40-5), PatchVersion and additional

The [Vehicle Package](#page-6-5) contains a [Vehicle Package](#page-6-5) manifest and [Software](#page-6-6) [Packages](#page-6-6) manifests of ARXML format in order to have interoperability between ven-

<span id="page-40-2"></span>**[SWS\_VUCM\_01305]**{DRAFT} **[Vehicle Package](#page-6-5) format** dWhen the [V-UCM](#page-6-1) receives a [Vehicle Package](#page-6-5) whose [Vehicle Package](#page-6-5) manifest and [Software](#page-6-6) [Package](#page-6-6) manifests formats are not ARXML, then the [V-UCM](#page-6-1) shall return [Applica](#page-6-14)[tionError](#page-6-14) [kInvalidPackageManifest](#page-64-5) from either [TransferData](#page-55-0) or [Trans](#page-56-1)[ferExit](#page-56-1) method call and transition from [kVehiclePackageTransferring](#page-48-5) or

<span id="page-40-4"></span>**[SWS\_VUCM\_01307]**{DRAFT} **[Vehicle Package](#page-6-5) format not supported** d[V-UCM](#page-6-1) shall return [ApplicationError](#page-6-14) [kUnsupportedPackageFormat](#page-64-12) from [Transfer-](#page-55-0)[Data](#page-55-0) or [TransferExit](#page-56-1) methods call in the case the [Vehicle Package](#page-6-5) format is

<span id="page-40-3"></span>**[SWS\_VUCM\_01306] [TransferExit](#page-56-1) Invalid package manifest** d[TransferExit](#page-56-1) shall raise the error [ApplicationError](#page-6-14) [kInvalidPackageManifest](#page-64-5) upon recep-

<span id="page-40-5"></span>**[SWS\_VUCM\_01308]**{DRAFT} **Check Vehicle Package version compatibility against V-UCM version** dAt [TransferExit](#page-56-1) call, [V-UCM](#page-6-1) shall raise [Application-](#page-6-14)[Error](#page-6-14) [kIncompatiblePackageVersion](#page-64-13) if the version for the [Vehicle Pack](#page-6-5)[age](#page-6-5) transferred expressed by [minimumSupportedUcmMasterVersion](#page-71-4) attribute is higher than the current version of V-UCM expressed by [version](#page-70-4) attribute.c*[\(RS\\_-](#page-13-2)*

The methods [GetSwClusterInfo](#page-54-1), [SwPackageInventory](#page-55-1) and GetHistory could

<span id="page-40-1"></span>**[SWS\_VUCM\_CONSTR\_00013]**{DRAFT} **Confidential information protection** dThe [VehiclePackageManagement](#page-52-6) and [VehicleDriverApplicationInterface](#page-58-3) interfaces shall only be called over secure communication channel providing confiden-

The [GetSwClusterInfo](#page-54-1), [SwPackageInventory](#page-55-1), [GetCampaignHistory](#page-54-2) and [GetSwPackages](#page-54-0) methods are using data that could identify vehicle user and there-

41 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

labels of [StrongRevisionLabelString](#page-69-1) are not considered.

[kTransferring](#page-49-6) to [kIdle](#page-48-10)c*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00043\)](#page-13-2)*

tion of an invalid manifest.c*[\(RS\\_VUCM\\_00039,](#page-13-6) [RS\\_VUCM\\_00043\)](#page-13-2)*

<span id="page-40-0"></span>**7.14 Vehicle update security and confidentiality**

not supported.c*[\(RS\\_VUCM\\_00043\)](#page-13-2)*

use private or confidential information.

tiality protection.c*[\(RS\\_VUCM\\_00033\)](#page-12-3)*

fore should be protected for confidentiality.

*[VUCM\\_00043\)](#page-13-2)*

dors.

Management

42 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-41-0"></span>**8 API specification**

There are no APIs defined in this release.

Management

«interface» Vehicle::ECU::Machine::AUTOSAR Adaptive Platform::VUCM::VPM:: VehiclePackageManagement

+ GetCampaignHistory(unsigned long, unsigned long): CampaignHistoryVectorType

+ SwPackageInventory(SwNameVersionVectorType): SwNameVersionVectorType + TransferData(TransferIdType, ByteVectorType, unsigned long): void

SWS\_VUCM\_00307

«dataType» UCMIdentifiersAndVersionsType + idAndVersion: UCMIdentifierAndVersionType [1..n] responsibilities

«dataType» VehicleUCMInfo + ucmsInfoVector: UCMIdentifiersAndVersionsType + vehicleUCMVersion: StrongRevisionLabelString responsibilities

<span id="page-42-0"></span>**9 Service Interfaces**

<span id="page-42-1"></span>**9.1 Type definitions**

kIdle = 0x00

 kUpdating = 0x03 kCancelling = 0x04

SWS\_VUCM\_01178

Tables are generated out of 'arxml' folder content.

This chapter lists all types provided by the [V-UCM](#page-6-1).

view of V-UCM types and service interfaces.

«enumeration» TransferStateType

 kVehiclePackageTransferring = 0x01 kSoftwarePackageTransferring = 0x02

responsibilities

«dataType» SwNameVersionVectorType + swNameVersionVectorType: SwNameVersionType [1..n] responsibilities

> «dataType» SwNameVersionType

+ name: SwNameType + version: StrongRevisionLabelString responsibilities

SWS\_VUCM\_00176

SWS\_VUCM\_00177

This chapter lists all provided and required service interfaces of the [V-UCM](#page-6-1).

The following figures are informative and only meant to support reader having global

+ AllowCampaign(): void + CancelCampaign(bool): void + DeleteTransfer(TransferIdType): void

SWS\_VUCM\_00181

**Figure 9.1: V-UCM Vehicle Package Management Service Interface**

43 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

«service» VUCM

VSM

«dataType» UCMIdentifierAndVersionType + id: UCMIdentifierType + version: StrongRevisionLabelString responsibilities

(from UCM API)

SWS\_UCM\_00309

VPM

VehiclePackageManagement

VDI

+ RequestedPackage: SwNameVersionType + TransferState: TransferStateType

+ GetSwClusterInfo(): SwClusterInfoVectorType + GetSwPackages(): SwPackageInfoVectorType + GetVehicleUCMInfo(): VehicleUCMInfo

+ TransferExit(TransferIdType): void

OTA Client

+ VehicleConditionCollection: VehicleConditionCollectionType

+ TransferStart(SwNameType, TransferIdType\*, unsigned int\*): void + TransferVehiclePackage(unsigned long, TransferIdType\*, unsigned int\*): void responsibilities

«use»

SWS\_VUCM\_00308

Management

«dataType» CampaignHistoryVectorType + campaignHistory: CampaignHistoryType [1..n] responsibilities

> «dataType» CampaignHistoryType + campaignResult: CampaignResultType + historyVector: UCMHistoryVectorType responsibilities

SWS\_VUCM\_00251

SWS\_VUCM\_00296

«dataType» UCMHistoryVectorType + history: UCMHistoryType [1..n] responsibilities

«dataType» UCMHistoryType + UCMHistory: HistoryVectorType + UCMid: UCMIdentifierType responsibilities

SWS\_VUCM\_00254

+ campaignStartTime: unsigned long

+ UCMStepError: UCMStepErrorType

+ driverNotified: bool

SWS\_VUCM\_00252

«enumeration» UcmMasterResolutionType

«dataType» UCMMasterResolutionVectorType + UcmMasterResolution: UcmMasterResolutionType responsibilities

«dataType» CampaignResultType + campaignResolution: UcmMasterResolutionType + campaignResolutionTime: UCMMasterResolutionVectorType

responsibilities

responsibilities

 kInvalidVehiclePackageManifest = 0x02 kSubordinateNotAvailableOnTheNetwork = 0x03 kVehicleStateManagerCommunicationError = 0x04 kVehicleDriverInterfaceCommunicationError = 0x05

 kCampaignCancelled = 0x06 kUnsupportedSafetyCondition = 0x07 kRollingBackFailed = 0x08

 kSuccess = 0x00 kUCMError = 0x01

SWS\_VUCM\_00304

SWS\_VUCM\_00256 «dataType»

«dataType» UCMStepErrorVectorType + UCMStepError: UCMStepErrorType responsibilities

SWS\_VUCM\_00291

«dataType» HistoryType

+ version: StrongRevisionLabelString responsibilities

(from UCM API)

+ action: ActionType + failureError: unsigned short + name: SwNameType + resolution: ResultType + time: uint64

«enumeration» UCM API::ActionType kUpdate = 0x00 kInstall = 0x01 kRemove = 0x02 responsibilities SWS\_UCM\_00132

SWS\_UCM\_00134

«dataType» HistoryVectorType + history: HistoryType [1..n] responsibilities

(from UCM API)

SWS\_UCM\_00135

UCMStepErrorType

+ softwarePackageStep: SoftwarePackageStepType

responsibilities

**Figure 9.2: V-UCM Vehicle Driver Application Interface**

44 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

+ returnedError: unsigned int

+ UCMid: UCMIdentifierType

SWS\_VUCM\_00253

SWS\_VUCM\_00290

«enumeration» CampaignStateType

 kVehiclePackageTransferrring = 0x02 kSoftwarePackageTransferring = 0x03

responsibilities

+ GetSwClusterInfo(): SwClusterInfoVectorType + GetSwPackageDescription(): SwPackageDescVectorType

«dataType» SwPackageDescVectorType + swPackageDescription: SwPackageDescType [1..n] responsibilities

+ GetSwProcessProgress(): unsigned int + GetSwTransferProgress(): unsigned int

> «dataType» SwPackageDescType

+ duration: int + packageAction: ActionType + swDesc: SwNameVersionType responsibilities SWS\_VUCM\_00268

SWS\_VUCM\_00269

«enumeration» SoftwarePackageStepType kTransfer = 0x00 kProcess = 0x01 kActivate = 0x02 responsibilities SWS\_VUCM\_00255

«enumeration» UCM API::ResultType

 kActivated = 0x00 kActivatedAndRolledBack = 0x01 kVerificationFailed = 0x02 responsibilities

SWS\_UCM\_00133

«interface» VehicleDriverApplicationInterface

«service» VUCM

VSM

VPM

Vehicle Driver Interface

«use»

ara:: com

VDI VehicleDriverApplicationInterface

+ GetCampaignHistory(unsigned long, unsigned long): CampaignHistoryVectorType

responsibilities

+ VehicleConditionCollection: VehicleConditionCollectionType

 kIdle = 0x00 kSyncing = 0x01

 kProcessing = 0x04 kActivating = 0x05 kVehicleChecking = 0x06 kCancelling = 0x07

SWS\_VUCM\_01177

+ ApprovalRequired: bool + CampaignState: CampaignStateType

+ AllowCampaign(): void + CancelCampaign(bool): void + DriverApproval(bool)

SWS\_VUCM\_00182

Management

«dataType» VehicleConditionType + condition: SafetyConditionType + safetyState: SafetyStateType responsibilities

«dataType» VehicleConditionCollectionType + vehicleConditionCollection: VehicleConditionType [1..n] responsibilities

SWS\_VUCM\_01310

«service» VUCM

**Figure 9.3: V-UCM Vehicle State Manager Interface**

<span id="page-44-1"></span>**[SWS\_VUCM\_00251]**{DRAFT} **Definition of ImplementationDataType Campaign**

45 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-44-2"></span>historyVector [UCMHistoryVectorType](#page-48-13)

repository UriString

VSM

VehicleStateManagerInterface

«primitive» SafetyConditionType

responsibilities

«use» SWS\_VUCM\_01114

VPM

SWS\_VUCM\_01309

VDI

«enumeration» CampaignStateType

+ CampaignState: CampaignStateType

Vehicle State Manager

«interface» Vehicle::ECU::Machine::AUTOSAR Adaptive Platform::VUCM:: VSM::VehicleStateManagerInterface

+ VehicleConditionCollection: VehicleConditionCollectionType + PublishSafetyState(VehicleConditionCollectionType): void

responsibilities

 kVehiclePackageTransferrring = 0x02 kSoftwarePackageTransferring = 0x03

responsibilities

<span id="page-44-0"></span>**9.1.1 CampaignHistoryType**

*Namespace* ara::vucm *Kind* STRUCTURE

*Derived from* -

c*[\(RS\\_VUCM\\_00034\)](#page-12-4)*

*Name* CampaignHistoryType

*Description* Campaign history

*Sub-elements* campaignResult [CampaignResultType](#page-45-7)

 kIdle = 0x00 kSyncing = 0x01

SWS\_VUCM\_00183

 kProcessing = 0x04 kActivating = 0x05 kVehicleChecking = 0x06 kCancelling = 0x07

+ VehicleCheck(bool): void

SWS\_VUCM\_01177

**HistoryType** d

Management

AUTOSAR AP R23-11

«enumeration» SafetyStateType Safe = 0x00 NotSafe = 0x01 NotSupported = 0x02 responsibilities SWS\_VUCM\_01138

<span id="page-45-4"></span>**[SWS\_VUCM\_00296]**{DRAFT} **Definition of ImplementationDataType Campaign**

<span id="page-45-3"></span>**[SWS\_VUCM\_00252]**{DRAFT} **Definition of ImplementationDataType Campaign**

<span id="page-45-7"></span>UCMStepError [UCMStepErrorVectorType](#page-46-10)

<span id="page-45-8"></span>BaseResourceMapping.timeBaseResource

*Description* Campaign Resolution. UCM gets time from Time Sync Functional Cluster via UcmToTime

<span id="page-45-5"></span>**[SWS\_VUCM\_00304]**{DRAFT} **Definition of ImplementationDataType UCMMaster**

46 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Sub-elements* campaignResolution [UCMMasterResolutionVectorType](#page-45-8)

<span id="page-45-6"></span>driverNotified bool

campaignStartTime uint64\_t campaignResolutionTime uint64\_t

<span id="page-45-0"></span>**9.1.2 CampaignHistoryVectorType**

*Namespace* ara::vucm

*Derived from* -

<span id="page-45-1"></span>**9.1.3 CampaignResultType**

*Namespace* ara::vucm *Kind* STRUCTURE

*Derived from* -

c*[\(RS\\_VUCM\\_00034\)](#page-12-4)*

**ResolutionVectorType** d

*Derived from* -

c*[\(RS\\_VUCM\\_00034\)](#page-12-4)*

*Namespace* ara::vucm

*Name* CampaignResultType

<span id="page-45-2"></span>**9.1.4 UCMMasterResolutionVectorType**

*Name* UCMMasterResolutionVectorType

*Description* Vector of V-UCM errors

*Kind* VECTOR <[UCMMasterResolutionType](#page-46-4)>

c*[\(RS\\_VUCM\\_00034\)](#page-12-4)*

**ResultType** d

*Name* CampaignHistoryVectorType

*Kind* VECTOR <[CampaignHistoryType](#page-44-2)>

*Description* Represents a list of Campaign history

**HistoryVectorType** d

<span id="page-45-9"></span>Management

<span id="page-46-2"></span>**[SWS\_VUCM\_00256]**{DRAFT} **Definition of ImplementationDataType UCMMaster**

<span id="page-46-4"></span>0x02 Vehicle Package manifest is invalid

<span id="page-46-7"></span>0x04 Communication error with Vehicle State Manager

<span id="page-46-9"></span><span id="page-46-8"></span><span id="page-46-5"></span>0x05 Communication error with Vehicle Driver Interface

0x03 UCM subordinate not reachable

kUnsupportedSafetyCondition 0x07 Safety condition not supported by Vehicle Driver Interface Adaptive Application kRollingBackFailed 0x08 One UCM failed to revert changes introduced with processed packages.

<span id="page-46-3"></span>**[SWS\_VUCM\_00291]**{DRAFT} **Definition of ImplementationDataType UCMStepEr-**

47 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-46-0"></span>**9.1.5 UCMMasterResolutionType**

*Namespace* ara::vucm

*Derived from* uint8\_t

*Name* UCMMasterResolutionType

*Range / Symbol Limit Description*

kUCMError 0x01 UCM error

kSuccess 0x00 Successful campaign

kCampaignCancelled 0x06 Campaign was cancelled

*Kind* TYPE\_REFERENCE

*Description* Campaign resolution

**ResolutionType** d

kInvalidVehiclePackage

kVehicleStateManager CommunicationError

kVehicleDriverInterface CommunicationError

c*[\(RS\\_VUCM\\_00034\)](#page-12-4)*

**rorVectorType** d

<span id="page-46-1"></span>**9.1.6 UCMStepErrorVectorType**

*Namespace* ara::vucm

*Derived from* -

c*[\(RS\\_VUCM\\_00034\)](#page-12-4)*

<span id="page-46-10"></span>*Name* UCMStepErrorVectorType

*Description* Vector of UCM's errors

*Kind* VECTOR <[UCMStepErrorType](#page-47-7)>

kSubordinateNotAvailableOn

Manifest

<span id="page-46-6"></span>TheNetwork

Management

<span id="page-47-3"></span>**[SWS\_VUCM\_00253]**{DRAFT} **Definition of ImplementationDataType UCMStepEr-**

<span id="page-47-7"></span>softwarePackageStep [SoftwarePackageStepType](#page-47-8)

<span id="page-47-4"></span>**[SWS\_VUCM\_00255]**{DRAFT} **Definition of ImplementationDataType Software**

<span id="page-47-5"></span>**[SWS\_VUCM\_00290]**{DRAFT} **Definition of ImplementationDataType UCMHistory**

48 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-47-9"></span>historyVector HistoryVectorType

<span id="page-47-8"></span>returnedError uint8\_t

*Description* UCM Software Package step at which error occurred

<span id="page-47-6"></span>kTransfer 0x00 Software Package transfer kProcess 0x01 Software Package processing kActivate 0x02 Software Cluster activation

<span id="page-47-0"></span>**9.1.7 UCMStepErrorType**

*Name* UCMStepErrorType

*Sub-elements* ucmId UCMIdentifierType

*Namespace* ara::vucm *Kind* STRUCTURE

*Description* UCM Error

<span id="page-47-1"></span>**9.1.8 SoftwarePackageStepType**

*Namespace* ara::vucm

*Derived from* uint8\_t

*Name* SoftwarePackageStepType

*Range / Symbol Limit Description*

*Kind* TYPE\_REFERENCE

*Derived from* -

c*[\(RS\\_VUCM\\_00034\)](#page-12-4)*

**PackageStepType** d

c*[\(RS\\_VUCM\\_00034\)](#page-12-4)*

**Type** d

<span id="page-47-2"></span>**9.1.9 UCMHistoryType**

*Derived from* -

c*[\(RS\\_VUCM\\_00034\)](#page-12-4)*

*Name* UCMHistoryType *Namespace* ara::vucm *Kind* STRUCTURE

*Description* History of an UCM

*Sub-elements* ucmId UCMIdentifierType

**rorType** d

Management

<span id="page-48-2"></span>**[SWS\_VUCM\_00254]**{DRAFT} **Definition of ImplementationDataType UCMHistory**

<span id="page-48-3"></span>**[SWS\_VUCM\_01177]**{DRAFT} **Definition of ImplementationDataType Campaign**

<span id="page-48-11"></span>kSyncing 0x01 V-UCM is providing the list of installed SWCLs (GetSwClusterInfo) or

<span id="page-48-7"></span>kProcessing 0x04 The processing of software packages on UCM subordinates is

<span id="page-48-4"></span>kCancelling 0x07 V-UCM is rolling-back the activated SWCLs on the UCM subordinates.

49 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-48-9"></span><span id="page-48-8"></span>kActivating 0x05 The activation of SWCLs on UCM subordinates is ongoing. kVehicleChecking 0x06 V-UCM is performing post-activation checks (OEM specific).

<span id="page-48-12"></span>kRollingBackFailed 0x08 One UCM failed to revert changes introduced with processed packages.

<span id="page-48-14"></span>computing the list of SWCLs to install (SwPackageInventory).

ongoing. The transferring of software packages may still occur.

<span id="page-48-5"></span>0x03 V-UCM is transferring software packages to the UCM subordinates.

<span id="page-48-10"></span>kIdle 0x00 V-UCM is ready to start a software update campaign.

kVehiclePackageTransferring 0x02 A vehicle package is being transferred to V-UCM.

<span id="page-48-0"></span>**9.1.10 UCMHistoryVectorType**

*Namespace* ara::vucm

*Derived from* -

<span id="page-48-1"></span>**9.1.11 CampaignStateType**

*Name* CampaignStateType

*Kind* TYPE\_REFERENCE

c*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00042\)](#page-13-0)*

*Description* Represents the status of Campaign. *Range / Symbol Limit Description*

*Namespace* ara::vucm

*Derived from* uint8\_t

c*[\(RS\\_VUCM\\_00034\)](#page-12-4)*

**StateType** d

<span id="page-48-6"></span>kSoftwarePackage\_ Transferring

<span id="page-48-13"></span>*Name* UCMHistoryVectorType

*Kind* VECTOR <[UCMHistoryType](#page-47-9)>

*Description* Vector of UCM sub histories

**VectorType** d

Management

<span id="page-49-13"></span>computing the list of SWCLs to install (SwPackageInventory).

<span id="page-49-3"></span>**[SWS\_VUCM\_01178]**{DRAFT} **Definition of ImplementationDataType Transfer**

<span id="page-49-8"></span>kSyncing 0x01 V-UCM is providing the list of installed SWCLs (GetSwClusterInfo) or

<span id="page-49-11"></span><span id="page-49-9"></span>kCancelling 0x04 An error occurred, campaign is being cancelled, reverting changes. kRollingBackFailed 0x05 One UCM failed to revert changes introduced with processed packages.

<span id="page-49-4"></span>**[SWS\_VUCM\_01114]**{DRAFT} **Definition of ImplementationDataType SafetyCon-**

<span id="page-49-5"></span>**[SWS\_VUCM\_01309]**{DRAFT} **Definition of ImplementationDataType VehicleCon-**

50 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Description* Represents the state of an update from OTA Client perspective.

<span id="page-49-7"></span>kIdle 0x00 V-UCM is ready to start a software update campaign.

<span id="page-49-10"></span><span id="page-49-6"></span>kTransferring 0x02 Vehicle or Software Packages are being transferred. kUpdating 0x03 Software Clusters are being updated in the vehicle.

<span id="page-49-0"></span>**9.1.12 TransferStateType**

*Name* TransferStateType

*Kind* TYPE\_REFERENCE

c*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00042\)](#page-13-0)*

<span id="page-49-12"></span>*Name* SafetyConditionType

*Description* The type of the Safety Conditions.

<span id="page-49-2"></span>**9.1.14 VehicleConditionCollectionType**

<span id="page-49-14"></span>*Name* VehicleConditionCollectionType

*Kind* VECTOR <[VehicleConditionType](#page-50-6)>

*Description* Represents a dynamic size array of vehicle safety conditions.

<span id="page-49-1"></span>**9.1.13 SafetyConditionType**

*Namespace* ara::vucm *Kind* STRING *Derived from* -

**ditionType** d

c*[\(RS\\_VUCM\\_00037\)](#page-13-3)*

**ditionCollectionType** d

*Derived from* -

c*[\(RS\\_VUCM\\_00037\)](#page-13-3)*

*Namespace* ara::vucm

*Range / Symbol Limit Description*

*Namespace* ara::vucm

*Derived from* uint8\_t

**StateType** d

Management

<span id="page-50-5"></span>**[SWS\_VUCM\_01310]**{DRAFT} **Definition of ImplementationDataType VehicleCon-**

<span id="page-50-4"></span>**[SWS\_VUCM\_01138]**{DRAFT} **Definition of ImplementationDataType SafetyState**

<span id="page-50-3"></span>**[SWS\_VUCM\_00177]**{DRAFT} **Definition of ImplementationDataType SwName**

51 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-50-0"></span>**9.1.15 VehicleConditionType**

*Namespace* ara::vucm *Kind* STRUCTURE

*Derived from* -

<span id="page-50-1"></span>**9.1.16 SafetyStateType**

*Name* SafetyStateType *Namespace* ara::vucm

*Derived from* uint8\_t

c*[\(RS\\_VUCM\\_00037\)](#page-13-3)*

**VersionVectorType** d

*Kind* TYPE\_REFERENCE

<span id="page-50-2"></span>**9.1.17 SwNameVersionVectorType**

*Namespace* ara::vucm

*Derived from* -

c*[\(RS\\_VUCM\\_00037\)](#page-13-3)*

<span id="page-50-8"></span>*Name* SwNameVersionVectorType

*Kind* VECTOR <SwNameVersionType>

*Description* Represents a dynamic size array of Software Name and Version

*Description* Represents the vehicle safety state. *Range / Symbol Limit Description* Safe 0x00 Safe Safety State. NotSafe 0x01 Not safe Safety State. NotSupported 0x02 Unsupported Safety State.

c*[\(RS\\_VUCM\\_00037\)](#page-13-3)*

**Type** d

*Name* VehicleConditionType

*Sub-elements* condition [SafetyConditionType](#page-49-12)

*Description* Safety state of one safety condition.

<span id="page-50-7"></span><span id="page-50-6"></span>state [SafetyStateType](#page-50-7)

**ditionType** d

Management

<span id="page-51-4"></span>**[SWS\_VUCM\_00307]**{DRAFT} **Definition of ImplementationDataType Vehicle**

<span id="page-51-8"></span>ucmsInfoVector [UCMIdentifiersAndVersionsType](#page-51-6)

<span id="page-51-5"></span>**[SWS\_VUCM\_00308]**{DRAFT} **Definition of ImplementationDataType UCMIdenti-**

*Description* Represents a vector of UCM Module Instantiation numbers and versions of UCMs.

<span id="page-51-3"></span>**[SWS\_VUCM\_00268]**{DRAFT} **Definition of ImplementationDataType SwPackage**

*Description* Contains general information related to SoftwarePackage that can be used by Human

52 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Description* Represents version information of Vehicle UCM and a dynamic size array of UCM

<span id="page-51-6"></span>subordinates Identifer and Version.

<span id="page-51-0"></span>**9.1.18 VehicleUCMInfo**

*Derived from* -

c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

**fiersAndVersionsType** d

*Derived from* -

c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

**DescType** d

*Namespace* ara::vucm

<span id="page-51-2"></span>**9.1.20 SwPackageDescType**

*Namespace* ara::vucm *Kind* STRUCTURE

*Derived from* -

c*[\(RS\\_VUCM\\_00033\)](#page-12-3)*

*Name* SwPackageDescType

*Sub-elements* swDesc SwNameVersionType

<span id="page-51-7"></span>packageAction ActionType

duration uint32\_t

Interface.

*Name* VehicleUCMInfo *Namespace* ara::vucm *Kind* STRUCTURE

<span id="page-51-1"></span>**9.1.19 UCMIdentifiersAndVersionsType**

*Name* UCMIdentifiersAndVersionsType

*Kind* VECTOR <UCMIdentifierAndVersionType>

*Sub-elements* vehicleUCMVersion StrongRevisionLabelString

**UCMInfo** d

Management

<span id="page-52-4"></span>**[SWS\_VUCM\_00269]**{DRAFT} **Definition of ImplementationDataType SwPackage**

This chapter lists all provided service interfaces of the [V-UCM](#page-6-1) to OTA Client Adaptive

<span id="page-52-5"></span>**[SWS\_VUCM\_00178]**{DRAFT} **Definition of Port VehiclePackageManagement pro-**

<span id="page-52-3"></span>**[SWS\_VUCM\_00181]**{DRAFT} **Definition of ServiceInterface VehiclePackageMan-**

53 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Kind* ProvidedPort *Interface* [VehiclePackageManagement](#page-52-6) *Description* Provide services like receiving and dispatching packages, provide history and status of update

<span id="page-52-0"></span>**9.1.21 SwPackageDescVectorType**

*Namespace* ara::vucm

*Derived from* -

c*[\(RS\\_VUCM\\_00033\)](#page-12-3)*

Application.

*Variation*

**agement** d

c*[\(RS\\_VUCM\\_00035\)](#page-12-1)*

*Namespace* ara::vucm

*HasGetter* true *HasNotifier* true *HasSetter* false

<span id="page-52-7"></span>*Field* TransferState

*Type* [TransferStateType](#page-49-13)

Service Interface

Port

*Name* SwPackageDescVectorType

<span id="page-52-1"></span>**9.2 Provided Service Interfaces**

<span id="page-52-2"></span>**9.2.1 Vehicle Package Management**

**vided by functional cluster VUCM** d

<span id="page-52-6"></span>campaigns, generally used by OTA Client.

*Description* The current status of Campaign from an OTA Client perspective.

*Name* VehiclePackageManagement

*Name* VehiclePackageManagement

*Kind* VECTOR <[SwPackageDescType](#page-51-7)>

*Description* Represents a dynamic size array of SwPackageDescType.

**DescVectorType** d

<span id="page-52-8"></span>Management

*Description* Software Package to be transferred to V-UCM, containing Software Package name and version as

The operation is not supported in the current context.

The operation is not supported in the current context.

54 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Field* RequestedPackage

*Type* SwNameVersionType

*Field* VehicleConditionCollection

*Type* [VehicleConditionCollectionType](#page-49-14)

<span id="page-53-4"></span><span id="page-53-3"></span>disableCampaign

*Variation*

[kOpera](#page-64-9)[tionNotPer](#page-64-9)[mitted](#page-64-9)

*Description* To allow a new campaign to start

*Description* Delete a transferred Software or Vehicle Package.

*Type* TransferIdType

*Errors* [kCancelFailed](#page-64-10)

*Method* AllowCampaign

*Method* DeleteTransfer

<span id="page-53-2"></span>id

*Variation*

[kInvalid-](#page-64-14)[TransferId](#page-64-14)

[kOpera](#page-64-9)[tionNotPer](#page-64-9)[mitted](#page-64-9)

*Direction* IN

*FireAndForget* false

*FireAndForget* false

*Parameter*

*Application Errors*

*Application Errors*

*Type* bool

*Direction* IN

*HasGetter* true *HasNotifier* true *HasSetter* false

*HasGetter* true *HasNotifier* true *HasSetter* false

*FireAndForget* false

*Parameter*

*Application Errors*

*Application*

*Method* CancelCampaign

<span id="page-53-1"></span><span id="page-53-0"></span>defined in Vehicle Package.

*Description* A set of safety conditions along with their corresponding states.

*Description* This method aborts an ongoing campaign processing of a Vehicle Package.

<span id="page-53-5"></span>Cancel failed.

*Description* Transfer ID of the currently running request.

The Transfer ID is invalid.

*Description* To forbid new campaign

Management

*Method* GetCampaignHistory

<span id="page-54-2"></span>timestampGE

*Variation*

*Variation*

*Variation*

swInfo

*Variation*

packages

*Variation*

vehicleUCMInfo

*Variation*

*Method* GetVehicleUCMInfo

*Method* GetSwClusterInfo

*Method* GetSwPackages

*FireAndForget* false

*FireAndForget* false

*FireAndForget* false

timestampLT

*FireAndForget* false

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Description* Getter method to retrieve all actions that have been performed by V-UCM.

*Description* Earliest timestamp (inclusive)

*Description* Latest timestamp (exclusive)

*Type* [CampaignHistoryVectorType](#page-45-9)

aggregated from UCM Subordinates or Flashing Adapters.

*Type* SwClusterInfoVectorType

*Description* List of Software Packages. *Type* SwPackageInfoVectorType

*Type* [VehicleUCMInfo](#page-51-8)

*Description* This method returns Vehicle UCM version and list of UCM Indentifiers and Versions.

*Description* The history of all actions that have been performed by V-UCM.

*Description* This method returns the information of the Software Clusters present in the Adaptive Platform,

*Description* List of installed SoftwareClusters that are in state kPresent.

*Description* This method returns the Software Packages that are part of current campaign handled by V-UCM.

*Description* version of available Vehicle UCM and UCM subordinates.

55 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Type* uint64\_t

*Type* uint64\_t

*Direction* IN

*Direction* IN campaignHistory

<span id="page-54-1"></span>*Direction* OUT

<span id="page-54-0"></span>*Direction* OUT

*Direction* OUT

*Direction* OUT

Management

*Description* List of available Software Packages in Backend corresponding to VIN.

*Method* SwPackageInventory

*Variation*

*Variation*

*Method* TransferData

id

*Variation*

*Variation*

*Variation*

[kOpera](#page-64-9)[tionNotPer](#page-64-9)[mitted](#page-64-9)

[kInvalid-](#page-64-14)[TransferId](#page-64-14)

[kIncorrect-](#page-64-15)[Block](#page-64-15)

[kIncorrect-](#page-64-4)[BlockSize](#page-64-4)

[kIncorrect-](#page-64-16)[Size](#page-64-16)

[kInsuffi](#page-64-1)[cientMemory](#page-64-1)

[kTransfer-](#page-64-17)[Failed](#page-64-17)

[kBlockIncon](#page-64-6)[sistent](#page-64-6)

blockCounter

data

*FireAndForget* false

<span id="page-55-1"></span>availableSoftwarePackages

*Direction* IN requiredSoftwarePackages

<span id="page-55-0"></span>*Direction* OUT

*Description* Transfer ID. *Type* TransferIdType

*Type* ByteVectorType

*Direction* IN

*Direction* IN

*Direction* IN

*Type* uint64\_t

*Type* [SwNameVersionVectorType](#page-50-8)

*Type* [SwNameVersionVectorType](#page-50-8)

*Description* Block-wise transfer of a Software or Vehicle Package to V-UCM.

*Description* List of Software Packages to be sent to V-UCM.

*Description* Data block of the Software or Vehicle Package.

*Description* Block counter value of the current block.

The Transfer ID is invalid.

VehiclePackage.

Start.

The operation is not supported in the current context.

The size of the block exceeds the provided block size from TransferStart or Transfer

The size of the Software or Vehicle Package exceeds the provided size in Transfer

The same block number is received twice.

Insufficient memory to perform operation.

Consistency check for transferred block failed.

5

56 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

UCM cannot persist transferred block.

*Description*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*FireAndForget* false

Management

The Vehicle Package or Software Package archiving format is not supported.

The version of the Software or Vehicle Package to be processed is not compatible

TransferExit has been called but total transferred data size does not match expected

The Vehicle Package or Software Package archiving format is not supported.

The version of the Software or Vehicle Package to be processed is not compatible

4

Package authentication failed.

Package integrity check failed.

<span id="page-56-1"></span>[kOldVersion](#page-64-19) Software Package version is too old.

*Description* Transfer ID of the currently running request.

The Transfer ID is invalid.

Package authentication failed.

Package integrity check failed.

[kOldVersion](#page-64-19) Software Package version is too old.

Vehicle Package and its contained Software Package Manifests.

*Description* Finish the transfer of a Software or Vehicle Package to V-UCM.

*Type* TransferIdType

Package manifest could not be read.

with the current version of UCM or V-UCM.

The operation is not supported in the current context.

data size provided with TransferStart call.

with the current version of UCM or V-UCM.

*Description* Start the transfer of a Software Package. The name of the Software Package to be transferred to V-UCM

5

57 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Activation is not allowed because dependencies are missing.

<span id="page-56-0"></span>must be provided. V-UCM will generate a Transfer ID for subsequent calls to TransferData, TransferExit, DeleteTransfer. Size of Software Package to be used to transfer to UCM subordinate is available in the

Package manifest could not be read.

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

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Method* TransferExit

id

*Variation*

[kOpera](#page-64-9)[tionNotPer](#page-64-9)[mitted](#page-64-9)

[kInvalid-](#page-64-14)[TransferId](#page-64-14)

[kInsuffi](#page-64-20)[cientData](#page-64-20)

[kAuthentica](#page-64-11)[tionFailed](#page-64-11)

[kUnsupport](#page-64-12)[edPackage-](#page-64-12)[Format](#page-64-12)

[kPackageIn](#page-64-18)[consistent](#page-64-18)

[kIncompati](#page-64-13)[blePackageV](#page-64-13)[ersion](#page-64-13)

[kInvalid-](#page-64-5)[PackageMani-](#page-64-5)

[kMissingDe](#page-64-21)[pendencies](#page-64-21)

[fest](#page-64-5)

*Method* TransferStart

*FireAndForget* false

*Direction* IN

*FireAndForget* false

[kUnsupport](#page-64-12)[edPackage-](#page-64-12)[Format](#page-64-12)

[kAuthentica](#page-64-11)[tionFailed](#page-64-11)

[kInvalid-](#page-64-5)[PackageMani-](#page-64-5)

[kIncompati](#page-64-13)[blePackageV](#page-64-13)[ersion](#page-64-13)

[kPackageIn](#page-64-18)[consistent](#page-64-18)

[fest](#page-64-5)

Management

The Software Package name does not correspond to the RequestedPackage field

New campaigns are disabled, calling AllowCampaign will enable new campaigns.

4

*Description* Size of the blocks to be received with TransferData method.

<span id="page-57-0"></span>Insufficient memory to perform operation.

*Description* Start the transfer of a Vehicle Package. The size of the Vehicle Package to be transferred to V-UCM must

ProcessSwPackage, DeleteTransfer. This call starts a new campaign.

*Description* Size (in bytes) of the Vehicle Package to be transferred.

*Description* Size of the blocks to be received with TransferData method.

Insufficient memory to perform operation.

c*[\(RS\\_VUCM\\_00033,](#page-12-3) [RS\\_VUCM\\_00034,](#page-12-4) [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00039,](#page-13-6)*

58 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Campaign has already started.

be provided. V-UCM will generate a Transfer ID for subsequent calls to TransferData, TransferExit,

*Description* Software Package Short Name of the Software Package to be transferred.

softwarePackageName

*Direction* IN

*Direction* OUT

*Direction* OUT

*Type* uint32\_t

*Type* uint64\_t

*Description* Return TransferId. *Type* TransferIdType

*Direction* IN

*Direction* OUT

*Direction* OUT

*Type* uint32\_t

value.

*Variation*

*Variation*

blockSize

*Variation*

[kUnexpected-](#page-64-3)[Package](#page-64-3)

[kInsuffi](#page-64-1)[cientMemory](#page-64-1)

*Method* TransferVehiclePackage

size

id

*Variation*

*Variation*

blockSize

*Variation*

[kBusyWith-](#page-64-2)[Campaign](#page-64-2)

[kNewCam](#page-64-22)[paignDis](#page-64-22)[abled](#page-64-22)

[kInsuffi](#page-64-1)[cientMemory](#page-64-1)

*[RS\\_VUCM\\_00042,](#page-13-0) [RS\\_VUCM\\_00043\)](#page-13-2)*

id

*Parameter*

*Parameter*

*Parameter*

*Application Errors*

*Application Errors*

*Parameter*

*Parameter*

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*FireAndForget* false

*Type* SwNameType

*Description* Return TransferId. *Type* TransferIdType Management

[face](#page-58-3)

<span id="page-58-0"></span>**9.2.2 Vehicle Driver Application Interface**

**face provided by functional cluster VUCM** d

*Name* VehicleDriverApplicationInterface

c*[\(RS\\_VUCM\\_00038,](#page-13-5) [RS\\_VUCM\\_00043\)](#page-13-2)*

*Name* VehicleDriverApplicationInterface

*Description* The current status of Campaign.

<span id="page-58-5"></span><span id="page-58-3"></span>Vehicle Package Manifest.

*Description* A set of safety conditions along with its corresponding states.

Adaptive Application.

Port

*Variation*

Service Interface

**cationInterface** d

*Namespace* ara::vucm

*Type* bool *HasGetter* true *HasNotifier* true *HasSetter* false

*HasGetter* true *HasNotifier* true *HasSetter* false

*HasGetter* true *HasNotifier* true *HasSetter* false

*Field* ApprovalRequired

*Field* CampaignState

*Type* [CampaignStateType](#page-48-14)

<span id="page-58-4"></span>*Field* VehicleConditionCollection

*Type* [VehicleConditionCollectionType](#page-49-14)

This chapter lists all provided service interfaces of the [V-UCM](#page-6-1) to the Vehicle Driver

<span id="page-58-2"></span>**[SWS\_VUCM\_00180]**{DRAFT} **Definition of Port VehicleDriverApplicationInter-**

*Kind* ProvidedPort *Interface* [VehicleDriverApplicationInter-](#page-58-3)

<span id="page-58-1"></span>**[SWS\_VUCM\_00182]**{DRAFT} **Definition of ServiceInterface VehicleDriverAppli-**

*Description* Flag to inform Adaptive Application if approval from Vehicle Driver is required at current state based on

59 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Description* To be used by Vehicle Driver Interface Adaptive Application in order to interact with human user.

Management

*Method* CancelCampaign

disableCampaign

*Variation*

[kOpera](#page-64-9)[tionNotPer](#page-64-9)[mitted](#page-64-9)

*Description* To allow a new campaign to start

<span id="page-59-1"></span><span id="page-59-0"></span>approval

*Variation*

*Variation*

timestampGE

*Variation*

timestampLT

*Method* GetCampaignHistory

*Type* bool

<span id="page-59-3"></span>UnsupportedSafetyConditions

*Type* uint64\_t

*Type* uint64\_t

*Direction* IN

*Direction* IN

<span id="page-59-2"></span>*Direction* IN

*Method* ReportUnsupportedSafetyConditions

*Errors* [kCancelFailed](#page-64-10)

*Method* AllowCampaign

*Method* DriverApproval

*FireAndForget* false

*FireAndForget* false

*FireAndForget* false

*FireAndForget* false

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Type* bool

*Direction* IN

*FireAndForget* false

*Parameter*

*Application Errors*

*Application*

*Description* This method aborts an ongoing campaign processing of a Vehicle Package.

Cancel failed.

*Description* Driver's approval or rejection

*Description* Called by Adaptive Application to inform V-UCM on all unsupported safety conditions

*Description* The list of all unsupported safety conditions *Type* [VehicleConditionCollectionType](#page-49-14)

*Description* Getter method to retrieve all actions that have been performed by V-UCM.

*Description* Earliest timestamp (inclusive)

*Description* Latest timestamp (exclusive)

5

60 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

The operation is not supported in the current context.

*Description* Called by Adaptive Application to inform V-UCM of the driver's notification resolution (approve or reject)

*Description* To forbid new campaign

Management

4

*Description* The history of all actions that have been performed by V-UCM.

*Description* This method returns the information of the Software Clusters present in the Adaptive Platform,

*Description* List of installed SoftwareClusters that are in state kPresent.

*Description* This method returns the general information of the Software Packages that are part of current campaign

*Description* Get the progress (0 - 100%) of the ProcessSwPackage calls executed by UCM subordinates for every

information available"'

*Description* Get the aggregated progress (0 - 100%) of the Software Packages being transferred to UCM

5

61 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Description* The progress of the ProcessSwPackage calls executed by UCM subordinates for

*Description* The progress of the Software Packages being transferred to UCM Subordinates (0% - 100%). 0x00 ... 0x64, 0xFF for "'No information available"'

every Software Packages of the campaign (0% - 100%). 0x00 ... 0x64, 0xFF for "'No

*Type* [CampaignHistoryVectorType](#page-45-9)

aggregated from UCM Subordinates or Flashing Adapters.

*Type* SwClusterInfoVectorType

*Description* List of Software Packages. *Type* [SwPackageDescVectorType](#page-52-8)

*Variation*

history

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Variation*

swInfo

*Variation*

*Method* GetSwPackageDescription

packages

*Variation*

progress

*Variation*

*Method* GetSwTransferToUCMProgress

progress

Subordinates.

*Method* GetSwProcessProgress

*Method* GetSwClusterInfo

*FireAndForget* false

*FireAndForget* false

*FireAndForget* false

*FireAndForget* false

*Parameter*

*Direction* IN

<span id="page-60-1"></span>*Direction* OUT

<span id="page-60-0"></span>*Direction* OUT

*Direction* OUT

Software Packages of the campaign.

*Type* uint8\_t

*Type* uint8\_t

*Direction* OUT

handled by V-UCM.

Management

4

*Description* The progress of the Software Packages being transferred to V-UCM (0% - 100%).

0x00 ... 0x64, 0xFF for "'No information available"'

c*[\(RS\\_VUCM\\_00033,](#page-12-3) [RS\\_VUCM\\_00034,](#page-12-4) [RS\\_VUCM\\_00038,](#page-13-5) [RS\\_VUCM\\_00043\)](#page-13-2)*

This chapter lists all provided service interfaces of the [V-UCM](#page-6-1) to the Vehicle State

<span id="page-61-2"></span>**[SWS\_VUCM\_00179]**{DRAFT} **Definition of Port VehicleStateManagerInterface**

*Kind* ProvidedPort *Interface* [VehicleStateManagerInterface](#page-61-3)

<span id="page-61-1"></span>**[SWS\_VUCM\_00183]**{DRAFT} **Definition of ServiceInterface VehicleStateManager**

62 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Description* To receive the vehicle safety states from Vehicle State Manager Adaptive Application.

*Description* Get the progress (0 - 100%) of the Software Packages being transferred to V-UCM.

*Variation*

progress

*Variation*

<span id="page-61-0"></span>**9.2.3 Vehicle State Manager**

Manager Adaptive Application.

**provided by functional cluster VUCM** d

c*[\(RS\\_VUCM\\_00037,](#page-13-3) [RS\\_VUCM\\_00043\)](#page-13-2)*

<span id="page-61-3"></span>*Name* VehicleStateManagerInterface

*Description* The current status of Campaign.

*Name* VehicleStateManagerInterface

*FireAndForget* false

*Parameter*

Port

*Variation*

**Interface** d

Service Interface

*Namespace* ara::vucm

*HasGetter* true *HasNotifier* true *HasSetter* false

<span id="page-61-4"></span>*Field* CampaignState

*Type* [CampaignStateType](#page-48-14)

*Direction* OUT

*Type* uint8\_t

*Direction* OUT

*Method* GetSwTransferToUCMMasterProgress

Management

*Description* A set of safety conditions, for which values are available in the Vehicle Package, to be computed by the Vehicle State Manager Adaptive Application, along with its corresponding computed state.

*Description* Safety conditions computed by the Vehicle State Manager Adaptive Application.

*Description* Method called by Vehicle State Manager Adaptive Application when safety state is changed

*Type* [VehicleConditionCollectionType](#page-49-14)

*Description* Method for Vehicle State Manager to inform V-UCM of vehicle check resolution

*Description* Vehicle check resolution. True if check succeeded.

<span id="page-62-6"></span>**[SWS\_VUCM\_01021]**{DRAFT} **Definition of Port PackageManagement required by**

*Description* Provides for the Adaptive Platform Machine services like receiving, processing and activating Software

63 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Packages. Also providing update history, status and Software Package and Software Cluster information.

*Kind* RequiredPort *Interface* PackageManagement

<span id="page-62-1"></span>*Field* VehicleConditionCollection

*Method* PublishSafetyState

*Method* VehicleCheck

*FireAndForget* false

<span id="page-62-4"></span><span id="page-62-2"></span>safetyStates

*Variation*

*Variation*

<span id="page-62-0"></span>**9.3 Required Interface**

**functional cluster VUCM** d

*Name* PackageManagement

<span id="page-62-3"></span>*Direction* IN

<span id="page-62-5"></span>vehicleCheckResolution

*Type* bool

*Direction* IN

c*[\(RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037\)](#page-13-3)*

*HasGetter* true *HasNotifier* true *HasSetter* false

*FireAndForget* false

*Parameter*

*Parameter*

*Variation*

c*()*

*Type* [VehicleConditionCollectionType](#page-49-14)

Management

<span id="page-63-0"></span>**9.4 Application Errors**

<span id="page-63-2"></span>**9.4.1.1 UCMErrorDomain**

<span id="page-63-1"></span>**9.4.1 Application Error Domain**

This section lists all application errors of the [V-UCM](#page-6-1).

64 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Management

<span id="page-64-15"></span><span id="page-64-13"></span><span id="page-64-11"></span><span id="page-64-10"></span><span id="page-64-6"></span><span id="page-64-2"></span>not compatible with the current version of UCM or V-UCM.

<span id="page-64-22"></span><span id="page-64-21"></span><span id="page-64-14"></span><span id="page-64-5"></span><span id="page-64-1"></span>match expected data size provided with TransferStart call.

<span id="page-64-0"></span>**[SWS\_VUCM\_00136]**{DRAFT} **Definition of Application Error Domain of func-**

kIncompatiblePackageVersion 24 The version of the Software or Vehicle Package to be processed is

kIncorrectBlockSize 30 The size of the block exceeds the provided block size from Transfer

kIncorrectSize 3 The size of the Software or Vehicle Package exceeds the provided

kInsufficientData 6 TransferExit has been called but total transferred data size does not

kMissingDependencies 21 Activation is not allowed because dependencies are missing. kNewCampaignDisabled 31 New campaigns are disabled, calling AllowCampaign will enable new campaigns.

kProcessSwPackageCancelled 22 The processing operation has been interrupted by a Cancel() call. kProcessedSoftwarePackageInconsistent 23 The processed Software Package integrity check has failed. kServiceBusy 12 Another processing is already ongoing and therefore the current

<span id="page-64-19"></span><span id="page-64-18"></span><span id="page-64-9"></span><span id="page-64-7"></span>processing request has to be rejected.

<span id="page-64-17"></span><span id="page-64-12"></span><span id="page-64-8"></span><span id="page-64-3"></span>RequestedPackage field value.

kOperationNotPermitted 5 The operation is not supported in the current context.

kSoftwareClusterMissing 37 The Software Cluster is not present in the Machine. kSwclRemovalDenied 39 Attempt to remove PLATFORM\_CORE Software Cluster.

kVerificationFailed 36 State Management returned verification failure

kUnexpectedPackage 32 The Software Package name does not correspond to the

kUnsupportedPackageFormat 40 The Vehicle Package or Software Package archiving format is not supported. kUpdateSessionRejected 33 Start of an update session was rejected by State Management

65 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

kTransferFailed 38 UCM cannot persist transferred block.

c*[\(RS\\_VUCM\\_00039,](#page-13-6) [RS\\_VUCM\\_00043\)](#page-13-2)*

<span id="page-64-20"></span>size in TransferStart.

<span id="page-64-16"></span><span id="page-64-4"></span>Start or TransferVehiclePackage.

**tional cluster VUCM** d

*Name Code Description*

kCancelFailed 16 Cancel failed.

kAuthenticationFailed 8 Package authentication failed.

kBusyWithCampaign 34 Campaign has already started.

kBlockInconsistent 25 Consistency check for transferred block failed.

kIncompatibleDelta 29 Delta package dependency check failed.

kIncorrectBlock 2 The same block number is received twice.

kInsufficientMemory 1 Insufficient memory to perform operation. kInvalidChecksumDescription 35 Checksum attribute not recognised. kInvalidPackageManifest 13 Package manifest could not be read.

kNotAbleToRevertPackages 15 RevertProcessedSwPackages failed. kOldVersion 9 Software Package version is too old.

kPackageInconsistent 7 Package integrity check failed. kPrepareUpdateFailed 19 Error during update preparation step.

kInvalidTransferId 4 The Transfer ID is invalid.

Management

The configuration structure of Vehicle Update And Configuration Management is described in [\[7\]](#page-7-9) by Platform Module Development / Update and Configuration Management. This chapter defines default values and semantic constraints for this configura-

This section defines semantic constraints for the configuration elements of Vehicle Up-

66 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

This section defines the default values for attributes defined in [\[7\]](#page-7-9).

<span id="page-65-0"></span>**10 Configuration**

<span id="page-65-1"></span>**10.1 Default Values**

<span id="page-65-2"></span>**10.2 Semantic Constraints**

date and Configuration Management defined in [\[7\]](#page-7-9).

tion model.

Management

<span id="page-66-2"></span>0..1 attr This attribute represents a description of the family of

0..1 attr This attribute can be used to provide information about the format used to create the certificate

0..1 ref The reference identifies the next higher certificate in the

the certificate identified by the SNI.

maximum length of the certificate in bytes.

crypto algorithm used to generate public key and signature of the cryptographic certificate.

hosts multiple servers (on the same port), each of them

If the client sends the SNI to the Server in the client hello, the server looks the SNI up in its certificate list and uses

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

<span id="page-66-0"></span>**A Mentioned Manifest Elements**

Chapter is generated.

*Class* **CryptoServiceCertificate**

*Aggregated by* ARPackage.element

format CryptoCertificateFormat Enum

*Class Referrable* (abstract)

*Base ARObject*

[CryptoService](#page-66-2) [Certificate](#page-66-2)

algorithmFamily CryptoCertificate

maximum Length

nextHigher Certificate

serverName Identification

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::SystemTemplate::SecureCommunication *Note* This meta-class represents the ability to model a cryptographic certificate. **Tags:** atp.recommendedPackage=CryptoServiceCertificates

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

AlgorithmFamilyEnum

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-66-3)*, *UploadableDesignElement*, *UploadablePackageElement*

PositiveInteger 0..1 attr This attribute represents the ability to define the

<span id="page-66-3"></span>**Table A.1: CryptoServiceCertificate**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-66-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

5

67 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

certificate chain.

using a different certificate.

String 0..1 attr Server Name Indication (SNI) is needed if the IP address

Management

composed of several shortNameFragments.

contained in the enclosing SoftwareCluster. Please note that the value of these checksums is only applicable at

**Tags:** atp.Splitkey=artifactChecksum.shortName, artifact

relevant in the context of the enclosing SoftwareCluster

functionGroup such that no other SoftwareCluster is

elements that cannot derive from UploadablePackage Element and that contribute to the completeness of the

\* ref Each SoftwareCluster can reserve the usage of a given

0..1 aggr This aggregation handles conflicts. If it yields true then the SoftwareCluster shall not be installed.

> **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=conflictsTo

definition of the SoftwareCluster. **Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=containedARElement

\* ref This reference identifies model elements that are required to complete the manifest content. **Stereotypes:** atpSplitable

0..1 aggr This aggregation can be taken to identify a dependency for the enclosing SoftwareCluster. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=dependsOn

considered in the context of a SoftwareCluster.

**Tags:** atp.Splitkey=containedPackageElement

**Tags:** xml.sequenceOffset=-90

4

<span id="page-67-0"></span>**Table A.2: Referrable**

*Note* This meta-class represents the ability to define an uploadable software-package, i.e. the SoftwareCluster

artifactLocator ArtifactLocator \* aggr This aggregation represents the artifact locations that are

ArtifactChecksum \* aggr This aggregation carries the checksums for artifacts

the time of configuration. **Stereotypes:** atpSplitable

Checksum.uri

allowed to use it

ARElement \* ref This reference represents the collection of model

FibexElement \* ref This allows for referencing FibexElements that need to be

Process \* ref This reference represent the processes contained in the

5

68 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

enclosing SoftwareCluster.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-66-3)*, *UploadableDeploymentElement*, *UploadablePackageElement*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

DependencyFormula

UploadablePackage

DependencyFormula

Element

dependsOn SoftwareCluster

Prototype

conflictsTo SoftwareCluster

**Tags:** atp.recommendedPackage=SoftwareClusters

shall contain all software and configuration for a given purpose.

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

*Class Referrable* (abstract)

*Class* **SoftwareCluster**

*Aggregated by* ARPackage.element

shortName Fragment

artifact Checksum

claimed FunctionGroup

contained ARElement

containedFibex Element

contained Package Element

contained Process

Management

ClusterDesigns applicable for the enclosing Software

DiagnosticDeploymentProps that are applicable for the

license of the enclosing SoftwareCluster. In many cases open source licenses require the inclusion of the full license text to any software that is released under the

that need to be included with the SoftwareCluster in order to establish infrastructure required for the installation of

the previous version. The list of changes might require

4

design SoftwareClusterDesign \* ref This reference represents the identification of all Software

license Documentation \* ref This attribute allows for the inclusion of the full text of a

releaseNotes Documentation 0..1 ref This attribute allows for the explanations of changes since

typeApproval String 0..1 attr This attribute carries the homologation information that

<span id="page-68-0"></span>**Table A.3: SoftwareCluster**

vendorId PositiveInteger 0..1 attr Vendor ID of this Implementation according to the

Cluster.

**Stereotypes:** atpUriDef

in terms of installation.

respective license.

the SoftwareCluster. **Stereotypes:** atpSplitable

AUTOSAR vendor list.

0..1 attr This attribute can be used to describe a version

vendor's signature.

referencing SoftwareCluster.

0..1 ref This reference identifies the applicable SoftwareCluster

0..1 attr This attribute controls the behavior of the SoftwareCluster

\* ref This reference identifies AdaptiveModuleInstantiations

**Tags:** atp.Splitkey=moduleInstantiation

the creation of multiple paragraphs of test.

may be specific for a given country.

0..1 ref This reference identifies the certificate that represents the

0..1 attr This attribute defines the action to be taken in the step of processing the enclosing SoftwarePackage.

installation of the SoftwareCluster completed.

0..1 attr This attribute governs the action to be taken after the

PositiveInteger 0..1 attr This size represents the size of the compressed Software Package.

5

69 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

information for the enclosing SoftwareCluster.

*Class* **SoftwareCluster**

SoftwareCluster DiagnosticDeployment

SoftwareCluster InstallationBehavior

AdaptiveModule Instantiation

[CryptoService](#page-66-2) [Certificate](#page-66-2)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

*Attribute Type Mult. Kind Note*

ActivationActionEnum

**Tags:** atp.recommendedPackage=SoftwarePackages

*Note* This meta-class represents the ability to formalize the content of a software package.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-66-3)*, *UploadableDeploymentElement*, *UploadablePackageElement*

version [StrongRevisionLabel](#page-69-1) [String](#page-69-1)

*Class* **SoftwarePackage**

*Aggregated by* ARPackage.element

activationAction SoftwarePackage

compressed Software PackageSize

actionType SoftwarePackageAction TypeEnum

Props

Enum

diagnostic Deployment Props

installation Behavior

module Instantiation

vendor Signature Management

SoftwareCluster for which the enclosing SoftwarePackage

operation of the SoftwarePackage is going to take for its transfer, processing and activation when updated standalone (not within an update campaign)

0..1 attr This attribute identifies the version of the included

can be used as a delta update

the UCM for this SoftwarePackage.

the packager generating the SoftwarePackage.

to the SoftwarePackage. The nature of this relation is actually more like an aggregation than a reference. But the relation is still modelled as a reference because two

0..1 ref This reference identifies the certificate that represents the

description of the purpose of the update.

ARElements cannot aggregate each other.

bytes) used in the UCM implementation.

has to be available on the target.

TimeValue 0..1 attr This attribute provides an estimation about how long the

RevisionLabelString 0..1 attr This attribute identifies the minimum supported version of

Documentation 0..1 ref The referenced Documentation is supposed to provide a

PositiveInteger 0..1 attr This attribute gives an indication about the storage that

pattern which requires three integer numbers separated by a dot, representing from left to right Major Version, MinorVersion, PatchVersion and additional labels for pre-release version and build metadata. Legal patterns are for example: 1.0.0-alpha+001 1.0.0+20130313144700 1.0.0-beta+exp.sha.5114f85

packager's signature.

4

packagerId PositiveInteger 0..1 attr This attribute identifies Id of the organization that provides

softwareCluster [SoftwareCluster](#page-67-0) 0..1 ref This reference identifies the SoftwareCluster that belongs

<span id="page-69-1"></span>**Table A.4: SoftwarePackage**

*Note* This primitive represents a revision label which identifies an object under version control. It represents a

xml.xsd.pattern=(0|[1-9]\d\*)\.(0|[1-9]\d\*)\.(0|[1-9]\d\*)(-((0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-z A-Z-]\*)(\.(0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-zA-Z-]\*))\*))?(\+([0-9a-zA-Z-]+(\.[0-9a-zA-Z-]+)\*))?

<span id="page-69-0"></span>**Table A.5: StrongRevisionLabelString**

*Base ARObject*, *AdaptiveModuleInstantiation*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*,

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.customType=STRONG-REVISION-LABEL-STRING

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Ucm *Note* This meta-class represents the ability to define the deployment of a UCM instantiation.

*Subclasses* UcmMasterModuleInstantiation, UcmSubordinateModuleInstantiation

*Aggregated by AtpClassifier*.atpFeature, Machine.moduleInstantiation *Attribute Type Mult. Kind Note*

*MultilanguageReferrable*, *NonOsModuleInstantiation*, *[Referrable](#page-66-3)*

identifier String 0..1 attr This represents the identification of a UCM.

maxBlockSize PositiveInteger 0..1 attr This attribute denotes the maximum block size (unit:

5

70 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Class* **SoftwarePackage**

[String](#page-69-1)

[StrongRevisionLabel](#page-69-1)

[CryptoService](#page-66-2) [Certificate](#page-66-2)

*Primitive* **StrongRevisionLabelString**

**Tags:**

xml.xsd.type=string

*Class UcmModuleInstantiation* (abstract)

deltaPackage Applicable Version

estimated DurationOf Operation

minimum SupportedUcm Version

packager Signature

purposeOf Update

uncompressed SoftwareCluster

Size

Management

0..1 attr This attribute defines the software version of the UCM on

version of the UCM is utilized.

Note that the definition of the version is required if the ability of the SoftwarePackage to require a minimum

UCM module instantiation shall attempt a retry.

4

<span id="page-70-0"></span>**Table A.6: UcmModuleInstantiation**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Ucm

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Ucm

**Tags:** atp.recommendedPackage=FCInteractions

*Element*, *UploadablePackageElement*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

*Attribute Type Mult. Kind Note*

update of vehicle software.

*Attribute Type Mult. Kind Note*

*Note* This meta-class maps the UCM Module Instantiation to the TimeSync Module Instantiation.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-66-3)*

*Attribute Type Mult. Kind Note*

*Note* This meta-class describes the configuration of the retry strategy for a sub-class of UcmModule

*Aggregated by* UcmMasterModuleInstantiation.blockInconsistent, UcmMasterModuleInstantiation.serviceBusy, Ucm

**Table A.7: UcmRetryStrategy**

*Base ARElement*, *ARObject*, *CollectableElement*, *FunctionalClusterInteractsWithFunctionalClusterMapping*,

ucm [UcmModuleInstantiation](#page-69-0) 0..1 ref This reference identifies the relevant UcmModule

<span id="page-70-5"></span>**Table A.8: UcmToTimeBaseResourceMapping**

*Note* This meta-class provides the ability to configure a notification of the vehicle driver with respect to the

5

71 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-66-3)*, *UploadableDeployment*

TimeBaseResource 0..1 ref This reference identifies the relevant TimeBaseResource.

Instantiation.

MasterModuleInstantiation.updateSessionRejected, UcmSubordinateModuleInstantiation.prepare Rollback, UcmSubordinateModuleInstantiation.prepareUpdate, UcmSubordinateModuleInstantiation.

PositiveInteger 0..1 attr This attribute defines the maximum number of time the

TimeValue 0..1 attr This attribute defines the time (in seconds) between two retry attempts.

this platform.

*Class UcmModuleInstantiation* (abstract)

Implementation.

verifyUpdate

*Class* **UcmToTimeBaseResourceMapping**

*Aggregated by* ARPackage.element

*Class* **VehicleDriverNotification**

*Aggregated by* [VehiclePackage.](#page-71-0)[driverNotification](#page-71-5)

*Base ARObject*

<span id="page-70-4"></span>version [StrongRevisionLabel](#page-69-1) [String](#page-69-1)

*Class* **UcmRetryStrategy**

<span id="page-70-1"></span>maximum NumberOf Retries

<span id="page-70-2"></span>retryInterval Time

<span id="page-70-3"></span>timeBase Resource Management

0..1 attr This attribute is used to configure the notification state.

\* aggr This aggregation provides the ability to configure the necessary driver notifications.

campaign based on the VehiclePackage is going to take.

UCM Master automatically cancels the campaign.

considered in the context of the VehiclePackage.

take over the master role if the master goes down.

the UCM Master for this VehiclePackage.

0..1 ref This reference identifies the certificate that represents the

4

<span id="page-71-0"></span>**Table A.9: VehicleDriverNotification**

*Note* This meta-class represents the ability to define a vehicle package for executing an update campaign.

repository UriString 0..1 attr This attribute identifies the repository where the Vehicle

ucm UcmDescription \* aggr This aggregation represents the UcmDescriptions to be

<span id="page-71-1"></span>**Table A.10: VehiclePackage**

5

72 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Note* This meta-class represents the ability to define a rollout-condition for a vehicle update campaign.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-66-3)*

*Attribute Type Mult. Kind Note*

<span id="page-71-6"></span>[VehicleRolloutStep](#page-71-1) \* aggr This represents the rollout qualification.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-66-3)*, *UploadableDeploymentElement*, *UploadablePackageElement*

Boolean 0..1 attr This attribute controls whether approval is required for the driver notification.

TimeValue 0..1 attr This attribute provides an estimation about how long the

<span id="page-71-2"></span>TimeValue 0..1 attr Maximum time allowed for the campaign to be active until

<span id="page-71-4"></span>RevisionLabelString 0..1 attr This attribute identifies the minimum supported version of

UcmDescription \* ref This reference lists the fallback order of Ucms that can

Documentation 0..1 ref This reference identifies the vehicle description.

packager's signature.

Package is stored.

*Class* **VehicleDriverNotification**

NotificationEnum

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=VehiclePackages

notificationState VehicleDriver

*Class* **VehiclePackage**

*Aggregated by* ARPackage.element

<span id="page-71-5"></span>[VehicleDriver](#page-70-5) [Notification](#page-70-5)

[CryptoService](#page-66-2) [Certificate](#page-66-2)

*Class* **VehicleRolloutStep**

*Aggregated by* [VehiclePackage.](#page-71-0)[rolloutQualification](#page-71-6)

<span id="page-71-3"></span>approval Required

driver Notification

estimated DurationOf Campaign

maximum DurationOf Campaign

minimum SupportedUcm MasterVersion

packager Signature

rollout Qualification (ordered)

ucmMaster Fallback (ordered)

vehicle Description Management

(e.g.: close the driver window) that need to be fulfilled before the rollout step can proceed and need to be maintained while the campaign's rolloutQualification is

4

<span id="page-72-0"></span>safetyCondition String \* attr This attribute represents a list of textual safety conditions

ucmProcessing UcmStep \* aggr This aggregation collects the UcmProcessingSteps that

**Table A.11: VehicleRolloutStep**

*Note* This enumeration provides formal options for the configuration of the reaction to a violated safety

cancelCampaign This enumerator supports the ability to cancel the update campaign in response to a violated safety

**Table A.12: ViolatedSafetyConditionBehaviorEnum**

73 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

This enumerator supports the ability to wait for the vehicle to acquire a safe state in response to a

executed.

<span id="page-72-4"></span>make up the rollout step.

0..1 attr This attribute provides options for the configuration of the reaction to a violated safety condition.

*Class* **VehicleRolloutStep**

[ViolatedSafetyCondition](#page-72-4) [BehaviorEnum](#page-72-4)

*Enumeration* **ViolatedSafetyConditionBehaviorEnum**

*Aggregated by* [VehicleRolloutStep.](#page-71-1)[violatedSafetyConditionBehavior](#page-72-1)

violated safety condition.

condition.

<span id="page-72-3"></span>condition.

*Literal Description*

waitForVehicleSafe

<span id="page-72-2"></span>State

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=0

<span id="page-72-1"></span>violatedSafety Condition Behavior

Management

<span id="page-73-0"></span>**B Platform Extension API (normative)**

The focus of the APIs in this section are for OEM-specific platform extensions. The abstraction of the interfaces is lower which could lead to a higher machine dependency.

74 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Management

<span id="page-74-0"></span>**C Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapters [8](#page-41-0) and [9\)](#page-42-0) can also be

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

75 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

provider. Additional interfaces, parameters and return values can be added.

<span id="page-74-1"></span>**C.1 Overview**

<span id="page-74-2"></span>**C.2 Interface Tables**

might depend e.g. on the used Operating System.

used for interaction between Functional Clusters.

Management

<span id="page-75-0"></span>**D Packages distribution within vehicle detailed**

<span id="page-75-1"></span>**D.1 Collect information of present Software Clusters in vehicle**

Adaptive platform A Adaptive platform B

GetSwClusterInfo()

:SwClusterInfoVector

**Figure D.1: Collect information of Software Clusters present in vehicle from several AU-**

In order to find out if there is a new update available from [Backend](#page-6-3) or the need to install or remove a [Software Cluster](#page-6-4), vehicle and [Backend](#page-6-3) have to share their current status and either [Backend](#page-6-3) or vehicle have to compute what [UCM Master](#page-6-1) actions are

[Backend](#page-6-3) will have the possibility to push a package into the vehicle when communi-

Communication trial between [Backend](#page-6-3) and [V-UCM](#page-6-1) can be done on driver's request or

76 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

V-UCM UCM 1

From a regular basis, [V-UCM](#page-6-1) and [UCM](#page-6-10) can collect information of present [Software](#page-6-4) [Clusters](#page-6-4) from the other [AUTOSAR Adaptive Platform](#page-6-2)s of the vehicle in order to be used later when communicating with [Backend](#page-6-3) and then determine if there are new

**sequence examples**

actions (update, remove, install) required.

**TOSAR Adaptive Platforms**

needed.

from a scheduler.

<span id="page-75-2"></span>**D.2 Action computation**

cation is established, for instance for security purpose.

Management

 

%& & #

:SwClusterInfoVector

GetSwClusterInfo()

MergeSwClusterInfoVectors()

' 

\$

<span id="page-76-0"></span>**D.2.1 Pull package from Backend into vehicle**

 

- 

 

##
 

loop

 

 

 

 - 

 

SwPackageInventory(SwNameVersionVector)

:SwNameVersionVector

:TransferState=IDLE

:TransferState=IDLE

:TransferState=Transferring

:transferId

TransferVehiclePackage

(Size)

:transferDataReturn

transferData(transferId, block, blockCounter)

transferExit(transferId)

:transferExitReturn

 - 

 

Case where vehicle is computing the difference between [Software Cluster](#page-6-4)s ver-

OTA Client V-UCM UCM 1 UCM 2

sions that are present in vehicle and the ones available in [Backend](#page-6-3).

 

  !"

Adaptive Platform A Adaptive Platform B

opt Optional

:SwClusterInfoVector

ComputeUpdates()

ComputeDependencies()

**Figure D.2: Pull package from backend**

77 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

GetSwClusterInfo()

 

Management

Adaptive Platform C

<span id="page-77-0"></span>**D.2.2 Push package from backend into vehicle**

:TransferState=IDLE

GetSwClusterInfo()

:TransferState=Transferring

:transferId

transferVehiclePackage(Size)

transferData(transferId, block, blockCounter)

:transferDataReturn

:transferExitReturn

transferExit(transferId)

:SwClusterInfoVector

BackendComputeUpdatesAndDependencies()

loop

Case where [Backend](#page-6-3) is computing the difference between [Software Cluster](#page-6-4)s ver-

OTA Client V-UCM UCM 1 UCM 2

-

 

 

GetSwClusterInfo()

:SwClusterInfoVector

-

MergeSwClusterInfoVectors()

--

ComputeDependencies()

**Figure D.3: Push package from backend**

78 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

 

 

 -

 

:SwClusterInfoVector

GetSwClusterInfo()

opt Optionnal

sions that are present in vehicle and the ones available in [Backend](#page-6-3).

Management

Adaptive Platform A Adpative platform B Adaptive platform C

<span id="page-78-0"></span>**D.3 Packages transfer from backend into targeted UCM**

opt Driver notification

:CampaignState = VehiclePackage\_Transferring

:transferExitReturn

transferExit(transferId)

:transferDataReturn

transferData(transferId, block, blockCounter)

:transferId

:TransferState = Transferring

CampaignState=VehiclePackage\_Transferring

TransferVehiclePackage

:TransferState = IDLE

(Size)

:

:CampaignState = VehiclePackage\_Transferring

:SwClusterInfo

GetSwPackageDescription()

GetSwClusterDescription()

:ApprovalRequired==True

subscribe(VehicleConditionCollection)

DriverApproval(Approval)

:SwPackageDescVectorType

:CampaignState = SoftwarePackage\_Transferring

loop transfer blocks

OTA Client Driver HMI V-UCM Vehicle State Manager UCM 1 UCM 2

opt Vehicle Safety condition

WaitApproval()

**Figure D.4: Stream packages blocks from backend into targeted UCM**

79 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

:SwClusterInfo

GetSwClusterInfo()

:SwClusterInfo

GetSwClusterInfo()

Get Metadata from Vehicle Package Manifest()

PublishSafetyState(VehicleConditionCollection)

subcribe(VehicleConditionCollection)

TemporaryStoreVehiclePackageManifest()

ManifestAuthentication(Signature)

ParseSWCLPackageManisfests(): ((UCM Slave1 Id, SWCLPackageBSize),( UCM slave2 Id, SWCLPackageBSize))

Management

Adaptive Platform A Adpative platform B Adaptive platform C

transferData(transferId1, block, blockCounter)

:transferDataReturn

transferExit(transferId1)

:transferExitReturn

:transferId1

transferExit(TransferId2)

transferExitReturn()

**Figure D.5: Stream packages blocks from backend into targeted UCM**

80 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

:transferId2

TransferStart (SWCLPackageBSize)

transferData(transferId2, Block, BlockCounter)

:transferDataReturn

OTA Client Driver HMI V-UCM Vehicle State Manager UCM 1 UCM 2

TransferStart (SWCLPackageASize)

par Transfers

loop Streaming of package A

loop Streaming of package B

:RequestedPackage == SWCLPackageBName

opt Progress check

:TransferExitReturn

TransferStart(SWCLPackageBName)

:transferId2

transferExit(transferId2)

:transferDataReturn

transferData(transferId2, Block, BlockCounter)

:transferExitReturn

:TransferState=Updating

:CampaignState=Processing

:transferDataReturn

transferExit(transferId1)

transferData(transferId1, block, BlockCounter)

:CampaignState = SoftwarePackage\_Transferring

:RequestedPackage == SWCLPackageAName

TransferStart(SWCLPackageAName)

:transferId

:SafetyState=True

:Progress

GetSwTransferProgress()

Management

AUTOSAR AP R23-11

-

checkAvailableMemory()

 

 

ConsistencyCheck(Checksum)

PackageAuthentication (PackageSignature)

-

 
-

CheckVersion(Version, PreviousVersion)

PackageAuthentication (PackageSignature)

CheckAvailableMemory()

 -

 

Driver HMI V-UCM Vehicle State Manager UCM 1 UCM 2

Subscribe(CurrentStatus)

:CurrentStatus=ready

ParseVehiclePackageManifest(): CampaignOrchestration, Dependencies

CheckVehicleSWCLDependencies (VehiclePackageDependencies)

Wait for Safe conditions()

WaitApproval()

subscribe(VehicleConditionCollection)

PublishSafetyState(VehicleConditionCollection)

**Figure D.6: Packages processing by UCMs**

81 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

PublishSafetyState(VehicleConditionCollection)

<span id="page-80-0"></span>**D.4 Package processing**

opt Vehicle driver notification for processing

opt Vehicle safety state

:CampaignState =

:CampaignState =

SoftwarePackage\_Transferring

SoftwarePackage\_Transferring

:ApprovalRequired==True

GetSwProcessProgress()

DriverApproval(True)

:Progress

:VehicleConditionCollection

:VehicleConditionCollection

:CampaignState = Processing

Management

ManifestConsistencyCheck()

ParseActionFromManifest()

CheckSWCLAvailableMemory (SWCLPayloadSize)

PackageIntegrityCheck()

Driver HMI V-UCM Vehicle State Manager UCM 1 UCM 2

GetProcessProgress(transferId1): ProcessingStatusType

:ProcessSwPackageReturn

:progress=100

GetSwPackages(SwInfoName2): SwClusterInfoVectorType

ProcessSwPackage(transferId2): ProcessSwPackageReturnType

:progress=100 GetProcessProgress(transferId2): ProcessingStatusType

**Figure D.7: Packages processing by UCMs**

82 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

ProcessSwPackage(transferId1): ProcessSwPackageReturnType

GetSwPackages(): SwClusterInfoVectorType

par Processes packages

:CampaignState = Processing

opt Check on-going processing

opt Check on-going processing

loop Until Progress = 100

:CampaignState = Activating

loop Until Progress = 100

Management

AUTOSAR AP R23-11

ManifestConsistencyCheck()

CheckSWCLAvailableMemory (SWCLPayloadSize)

ParseActionFromManifest()

PackageIntegrityCheck()

<span id="page-82-0"></span>**D.5 Package activation**

:CampaignState=kProcessing

:CampaignState=Processing

ApprovalRequired=True()

DriverApproval(True, SafetyStates)

:CampaignState=kActivating

opt Optional Action

Driver HMI V-UCM Vehicle State Manager UCM 1 UCM 2

opt Check Vehicle Safety conditions before/during activation

subscribe(VehicleConditionCollection)

:VehicleConditionCollection

Activate(ActivationMethod)

:CurrentStatus = kActivating

Subscribe(CurrentStatus)

:0

:CurrentStatus = kVerifying

:CurrentStatus = kActivated

**Figure D.8: Packages activation by UCMs**

83 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

: READY

:CurrentStatus = kActivated

:0

:VehicleState

:CurrentStatus = kVerifying

Activate(ActivationMethod)

Subscribe(CurrentStatus)

: READY Wait for Safe Vehicle()

:CurrentStatus = kActivating

par Activations could be performed in parallel

PublishSafetyState(All states safe)

WaitApproval()

Management

AUTOSAR AP R23-11

-

swapPartitionAndSyncThem()

DefineActivationMethod (Manifest or ActionMethod)

 

CheckPackageDependencies (SWCLDependencies)

> 

CheckPackageDependencies (SWCLDependencies)

startNewSWCLIfNeeded()

stopOldSWCLIfNeeded()

DefineActivationMethod (Manifest or ActionMethod)

 

 

 

Driver HMI V-UCM Vehicle State Manager UCM 1 UCM 2

:

CampaignState=Vehicle\_Checking

:

True)

VehicleCheck(VehicleCheckResolution ==

CampaignState=Vehicle\_Checking

:CampaignState=kIdle

Finish()

:CurrentStatus = kCleaningUp

:CurrentStatus = kIdle

**Figure D.9: Packages activation by UCMs**

84 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

:CurrentStatus = kCleaningUp

Finish()

:CurrentStatus = kIdle

VehicleChecks()

Management

:CurrentStatus = kRollingBack

RollBack()

:CurrentStatus = kVerifying

:CurrentStatus = kCleaningUp

Finish()

:CurrentStatus = kRolledBack

: READY

Subscribe(CurrentStatus)

:CurrentStatus = kActivating Activate(CampaignOrchestration)

<span id="page-84-0"></span>**D.6 Package rollback**

alt

[UCM verify failing]

[VSM agregated verify failing]

:TransferState=kIdle

:CampaignState=kIdle

**Figure D.10: Packages rollback by UCMs**

85 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

CampaignState=kCancelling

:TransferState=kCancelling

:

VehicleCheck(False)

OTA Client Vehicle State Manager Driver HMI V-UCM UCM 1

:CampaignState=kActivating

Management

AUTOSAR AP R23-11

CheckPackageDependencies (SWCLDependencies)

DefineActivationMethod (Manifest or ActionMethod)

Subscribe(CurrentStatus)

:IDLE

:GetHistoryReturnType

GetHistory(timeStampGE,

timeStampLT)

CampaignJudgement()

CampaignAggregation

()

**Figure D.11: Campaign reporting to backend**

86 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

OTA Client Driver HMI V-UCM UCM 1 UCM 2

:

CampaignState=IDLE

opt

par Checking UCM slaves states

Subscribe(CurrentStatus)

:IDLE

:GetHistoryReturnType

GetHistory(timeStampGE,

timeStampLT)

opt Check UCM state

<span id="page-85-0"></span>**D.7 Campaign reporting**

opt Optional Action

:CampaignHistoryType

getCampaignHistory(timeFrom, timeTo)

:CampaignHistoryType

GetCampaignHistory(timeForm, timeTo)

Management

<span id="page-86-0"></span>**E Security Analysis of Installation and Update**

on the selected topics:

<span id="page-86-1"></span>**E.1 Securing Vehicle Package**

authentication is done at TransferExit.

<span id="page-86-2"></span>**E.2 Securing Calls to V-UCM**

communication, is additionally required.

This chapter presents a summary for the security analysis of the V-UCM. Some of the threats could not be addressed by specifying AUTOSAR requirements. The main reason for not specifying the countermeasures is to allow vendors to flexibly decide on the solution that fits their setup. Here we aim to raise awareness and provide advice

V-UCM is following update campaign contained in the Vehicle Packages it receives. Therefore, integrity and authenticity of Vehicle Package are critical to protect system integrity. It shall be ensured that the Vehicle Package is neither illegitimately altered nor issued by unauthorized parties. This can be achieved by applying cryptographic techniques such as digital signatures. The period that a Vehicle Package resides in V-UCM before the campaign being completed shall not be neglected. It provides a window of opportunity for an attacker to tamper with the Vehicle Package after the

Information disclosure is another security threat category that might be applicable to a Vehicle Package. If it contains sensitive information, such as intellectual properties or cryptographic keys, require confidentiality protection in addition to integrity and au-

Another aspect of protecting a Vehicle Package is its freshness. An attacker may try to manipulate the system by downgrading the software via replaying an authentic but older Software Package. In this regard, the platform shall ensure that only newer packages (i.e. packages that contain newer version of installed SWCL) can be installed.

V-UCM provides a very critical functionality in the vehicle that allows modifying applications and platform components. In that sense, it is critical to prevent unauthorized access to V-UCM, meaning only legitimate callers should be allowed to reach the V-UCM service interfaces. This is primarily enforced in the communication layer supported by the Identity and Access Management. Additionally, the calls to the V-UCM interfaces shall be protected against altering, e.g. changing API arguments. When the service and client reside on the same machine, the security relies on the integrity of the operating system and the platform. In case, the service and the client are running on different machines, a secure communication, assuring authenticity and integrity of

Moreover, some API methods of the V-UCM interfaces returns sensitive information about the platform. This subset (for instance GetSwClusterInfo, GetCampaingHistory,

87 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

thenticity when being persisted or transmitted over a communication channel.

Management

GetSwPackages, SwPackageInventory) shall be protected against information disclo-

Multiple scenarios can be envisioned where an attacker targets suppressing the calls to V-UCM. The attack could block the calls to or the response from V-UCM. In both cases the caller of the service may assume that V-UCM is not responding and retries its request. This would lead to undesired overhead on the system. For such scenarios, it is recommended that both V-UCM and the Adaptive Applications interacting with V-UCM consider reporting security events when same calls repeatedly received at V-UCM or calls repeatedly fail at the caller side. This information could potentially be

According to the current specification, the available resources for transferring a Vehicle Package is only checked when TransferStart is called but not reserved. This means, while the transfer is ongoing, the system storage can be exhausted by other processes using the same storage media. In this regard, a solution could be to reserve the necessary resources for the Vehicle Package transfer or processing from the beginning to

88 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

sure and should only be reachable over a channel that provides confidentiality.

picked up by Intrusion Detection Systems or Anomaly Detection Systems.

<span id="page-87-0"></span>**E.3 Suppressing Call to V-UCM**

<span id="page-87-1"></span>**E.4 Resource Starvation**

prevent attacks aiming at such scenarios.

Management

<span id="page-88-0"></span>**F Demonstrator Examples**

Following is pdu api example header file:

 typedef uint8\_t UNUM8; /\* Unsigned numeric 8 bits.\*/ typedef int8\_t SNUM8; /\* Signed numeric 8 bits.\*/

Used to indicate a Handle value is

 typedef uint16\_t UNUM16; /\* Unsigned numeric 16 bits.\*/ typedef int16\_t SNUM16; /\* Signed numeric 16 bits.\*/ typedef uint32\_t UNUM32; /\* Unsigned numeric 32 bits.\*/ typedef int32\_t SNUM32; /\* Signed numeric 32 bits.\*/

typedef char CHAR8; /\* ASCII-coded 8-bit character value (ISO 8859-1 (Latin

constexpr UNUM32 PDU\_ID\_UNDEF = 0xFFFFFFFE; /\* Undefined ID value. Used to

 an ID value is undefined.\*/ constexpr UNUM32 PDU\_HANDLE\_UNDEF = 0xFFFFFFFF; /\* Undefined handle value.

PDU\_IT\_IO\_PROG\_VOLTAGE = 0x1001, /\* IOCTL Program Voltage item. \*/

PDU\_IT\_IO\_EVENT\_QUEUE\_PROPERTY = 0x1004, /\* IOCTL Event Queue Property

PDU\_IT\_UNIQUE\_RESP\_ID\_TABLE = 0x1700, /\* Unique Response Id Table Item

89 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

undefined. \*/

PDU\_IT\_IO\_BYTEARRAY = 0x1002, /\* IOCTL Byte Array item. \*/

PDU\_IT\_IO\_UNUM32 = 0x1000, /\* IOCTL UNUM32 item. \*/

PDU\_IT\_IO\_FILTER = 0x1003, /\* IOCTL Filter item. \*/

 PDU\_IT\_PARAM = 0x1200, /\* ComParam item \*/ PDU\_IT\_RESULT = 0x1300, /\* Result item \*/

PDU\_IT\_RSC\_ID = 0x1400, /\* Resource ID item \*/

PDU\_IT\_MODULE\_ID = 0x1600, /\* Module item \*/

PDU\_IT\_RSC\_STATUS = 0x1100, /\* Resource Status item \*/

 PDU\_IT\_STATUS = 0x1301, /\* Status notification item \*/ PDU\_IT\_ERROR = 0x1302, /\* Error notification item \*/ PDU\_IT\_INFO = 0x1303, /\* Information notification item \*/

PDU\_IT\_RSC\_CONFLICT = 0x1500, /\* Resource Conflict Item \*/

# define EXTERNC extern "C"

# define EXTERNC /\* EXTERNC \*/

#ifdef \_PDUAPI\_EXPORT

1)).\*/

indicate

typedef enum E\_PDU\_IT

item. \*/

\*/ } T\_PDU\_IT;

} T\_PDU\_COPT;

typedef enum E\_PDU\_COPT

 PDU\_COPT\_STARTCOMM = 0x8001, PDU\_COPT\_STOPCOMM = 0x8002, PDU\_COPT\_UPDATEPARAM = 0x8003, PDU\_COPT\_SENDRECV = 0x8004, PDU\_COPT\_DELAY = 0x8005,

PDU\_COPT\_RESTORE\_PARAM = 0x8006

{

{

#else // \_PDUAPI\_EXPORT

#endif // \_PDUAPI\_EXPORT

Management

PDU\_OBJT\_PROTOCOL = 0x8021, /\* Object type for object PROTOCOL of MDF.

 PDU\_OBJT\_BUSTYPE = 0x8022, /\* Object type for object BUSTYPE of MDF.\*/ PDU\_OBJT\_IO\_CTRL = 0x8023, /\* Object type for object IO\_CTRL of MDF.\*/ PDU\_OBJT\_COMPARAM = 0x8024, /\* Object type for object COMPARAM of MDF.

 PDU\_OBJT\_PINTYPE = 0x8025, /\* Object type for object PINTYPE of MDF.\*/ PDU\_OBJT\_RESOURCE = 0x8026 /\* Object type for object RESOURCE of MDF.\*/

90 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

{

{

{

{

{

{

\*/

\*/

} T\_PDU\_OBJT;

typedef enum E\_PDU\_OBJT

typedef enum E\_PDU\_STATUS

/\* Module status \*/

typedef enum E\_PDU\_INFO

typedef enum E\_PDU\_EVT\_DATA

typedef enum E\_PDU\_FILTER

PDU\_EVT\_DATA\_LOST = 0x0802

 PDU\_FLT\_PASS = 0x00000001, PDU\_FLT\_BLOCK = 0x00000002, PDU\_FLT\_PASS\_UUDT = 0x00000011, PDU\_FLT\_BLOCK\_UUDT = 0x00000012

typedef enum E\_PDU\_QUEUE\_MODE

} T\_PDU\_STATUS;

} T\_PDU\_INFO;

} T\_PDU\_EVT\_DATA;

} T\_PDU\_FILTER;

 PDU\_MODST\_READY = 0x8060, PDU\_MODST\_NOT\_READY = 0x8061, PDU\_MODST\_NOT\_AVAIL = 0x8062, PDU\_MODST\_AVAIL = 0x8063,

 /\* ComPrimitive status \*/ PDU\_COPST\_IDLE = 0x8010, PDU\_COPST\_EXECUTING = 0x8011, PDU\_COPST\_FINISHED = 0x8012, PDU\_COPST\_CANCELLED = 0x8013, PDU\_COPST\_WAITING = 0x8014, /\* ComLogicalLink status \*/ PDU\_CLLST\_OFFLINE = 0x8050, PDU\_CLLST\_ONLINE = 0x8051,

PDU\_CLLST\_COMM\_STARTED = 0x8052,

 PDU\_INFO\_MODULE\_LIST\_CHG = 0x8070, PDU\_INFO\_RSC\_LOCK\_CHG = 0x8071, PDU\_INFO\_PHYS\_COMPARAM\_CHG = 0x8072

PDU\_EVT\_DATA\_AVAILABLE = 0x0801,

Management

<sup>101</sup> PDU\_QUE\_UNLIMITED = 0x00000000, /\* In Unlimited Mode, the QueueSize is

<sup>102</sup> PDU\_QUE\_LIMITED = 0x00000001, /\* When the ComLogicalLink's event queue

<sup>106</sup> queue is deleted so that the new event

<sup>112</sup> PDU\_STATUS\_NOERROR = 0x00000000, /\* No error for the function call \*/ <sup>113</sup> PDU\_ERR\_FCT\_FAILED = 0x00000001, /\* Function call failed (generic

<sup>115</sup> PDU\_ERR\_COMM\_PC\_TO\_VCI\_FAILED = 0x00000011, /\* Communication between

<sup>116</sup> MVCI protocol module

<sup>119</sup> PDU\_ERR\_RESOURCE\_BUSY = 0x00000030, /\* the requested resource is

<sup>117</sup> PDU\_ERR\_PDUAPI\_NOT\_CONSTRUCTED = 0x00000020, /\* The D-PDU API has not

<sup>120</sup> PDU\_ERR\_RESOURCE\_TABLE\_CHANGED = 0x00000031, /\* Not used by the D-PDU

<sup>121</sup> PDU\_ERR\_RESOURCE\_ERROR = 0x00000032, /\* Not used by the D-PDU API \*/ <sup>122</sup> PDU\_ERR\_CLL\_NOT\_CONNECTED = 0x00000040, /\* The ComLogicalLink cannot be

<sup>123</sup> to perform the requested

<sup>126</sup> PDU\_ERR\_INVALID\_PARAMETERS = 0x00000050, /\* One or more of the

<sup>131</sup> PDU\_ERR\_ID\_NOT\_SUPPORTED = 0x00000062, /\* IOCTL command id not

<sup>133</sup> PDU\_ERR\_COMPARAM\_NOT\_SUPPORTED = 0x00000063, /\* ComParam id not

<sup>134</sup> D-PDU API \*/

<sup>128</sup> PDU\_ERR\_INVALID\_HANDLE = 0x00000060, /\* One or more of the handles

<sup>129</sup> the function are invalid. \*/ <sup>130</sup> PDU\_ERR\_VALUE\_NOT\_SUPPORTED = 0x00000061, /\* One of the option values

91 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<sup>127</sup> invalid. \*/

<sup>132</sup> D-PDU API \*/

<sup>124</sup> PDU\_ERR\_CLL\_NOT\_STARTED = 0x00000041, /\* The ComLogicalLink must be in

<sup>125</sup> state to perform the requested

<sup>118</sup> PDU\_ERR\_SHARING\_VIOLATION = 0x00000021, /\* A PDUDestruct was not called

<sup>103</sup> are placed on the event queue.\*/ <sup>104</sup> PDU\_QUE\_CIRCULAR = 0x00000002 /\* When the ComLogicalLink's event queue

<sup>105</sup> size has been reached), then the

<sup>107</sup> placed in the event queue.\*/

<sup>114</sup> PDU\_ERR\_RESERVED\_1 = 0x00000010, /\* Reserved by ISO 22900-2 \*/

ignored.\*/

<sup>108</sup> } T\_PDU\_QUEUE\_MODE;

failure) \*/

host and

failed \*/

API \*/

operation.\*/

operation. \*/

supplied in

109

<sup>111</sup> {

is full, no new items

is full (i.e. maximum

item can then be

<sup>110</sup> typedef enum E\_PDU\_ERROR

oldest event item in the

yet been constructed \*/

already in use.\*/

before another PDUConstruct \*/

in the PDU\_CLLST\_OFFLINE state

parameters supplied in the function are

supported by the implementation of the

supported by the implementation of the

the PDU\_CLLST\_COMM\_STARTED

in PDUConstruct is invalid. \*/

Management

<sup>135</sup> PDU\_ERR\_COMPARAM\_LOCKED = 0x00000064, /\* Physical ComParam cannot be

<sup>136</sup> another ComLogicalLink. \*/ <sup>137</sup> PDU\_ERR\_TX\_QUEUE\_FULL = 0x00000070, /\* The ComLogicalLink's transmit

<sup>139</sup> PDU\_ERR\_EVENT\_QUEUE\_EMPTY = 0x00000071, /\* No more event items are

<sup>142</sup> supported by the MVCI

<sup>144</sup> protocol module for the

<sup>145</sup> PDU\_ERR\_CABLE\_UNKNOWN = 0x00000082, /\* The cable attached to the MVCI

<sup>146</sup> module is of an unknown type. \*/ <sup>147</sup> PDU\_ERR\_NO\_CABLE\_DETECTED = 0x00000083, /\* No cable is detected by the

<sup>148</sup> PDU\_ERR\_CLL\_CONNECTED = 0x00000084, /\* The ComLogicalLink is already in

<sup>152</sup> PDU\_ERR\_RSC\_LOCKED = 0x000000A0, /\* The resource is already locked. \*/ <sup>153</sup> PDU\_ERR\_RSC\_LOCKED\_BY\_OTHER\_CLL = 0x000000A1, /\* The ComLogicalLink's

<sup>154</sup> another ComLogicalLink

<sup>155</sup> PDU\_ERR\_RSC\_NOT\_LOCKED = 0x000000A2, /\* The resource is already in the

<sup>156</sup> PDU\_ERR\_MODULE\_NOT\_CONNECTED = 0x000000A3, /\* The module is not in the

<sup>157</sup> PDU\_ERR\_API\_SW\_OUT\_OF\_DATE = 0x000000A4, /\* The API software is older

<sup>159</sup> PDU\_ERR\_MODULE\_FW\_OUT\_OF\_DATE = 0x000000A5, /\* The MVCI protocol module

<sup>166</sup> PDU\_ERR\_EVT\_NOERROR = 0x00000000, /\* No Error. Event type only returned

<sup>167</sup> there were no previous errors for

92 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<sup>158</sup> MVCI protocol module

<sup>161</sup> PDU\_ERR\_PIN\_NOT\_CONNECTED = 0x000000A6 /\* The requested Pin is not

<sup>160</sup> software. \*/

<sup>149</sup> PDU\_CLLST\_ONLINE state. \*/ <sup>150</sup> PDU\_ERR\_TEMPPARAM\_NOT\_ALLOWED = 0x00000090, /\* Physical ComParams

<sup>151</sup> ComParam. \*/

<sup>143</sup> PDU\_ERR\_MUX\_RSC\_NOT\_SUPPORTED = 0x00000081, /\* The specified pin /

<sup>140</sup> requested queue. \*/ <sup>141</sup> PDU\_ERR\_VOLTAGE\_NOT\_SUPPORTED = 0x00000080, /\* The voltage value

<sup>138</sup> ComPrimitive could not be queued

changed because it is locked by

available to be read from the

supplied in the IOCTL call is not

resource are not supported by the MVCI

queue is full; the

protocol module. \*/

MVCI protocol module \*/

unlocked state. \*/

<sup>164</sup> typedef enum E\_PDU\_ERR\_EVT

PDU\_MODST\_READY state. \*/

cannot be changed as a temporary

resource is currently locked by

software is older than the API

routed by supported cable \*/

on a PDUGetLastError if

the requested handle \*/

IOCTL call. \*/

protocol

the

. \*/

than the

<sup>162</sup> } T\_PDU\_ERROR;

163

<sup>165</sup> {

Software\*/

. \*/

Management

PDU\_ERR\_EVT\_FRAME\_STRUCT = 0x00000100, /\* CLL/CoP Error: The structure

transmit of a ComPrimitive PDU.

PDU\_ERR\_EVT\_TESTER\_PRESENT\_ERROR = 0x00000102, /\* CLL/CoP Error: Error

Present message or in

PDU\_ERR\_EVT\_RX\_TIMEOUT = 0x00000103, /\* CLL/CoP Error: Receive timer (e

PDU\_ERR\_EVT\_RX\_ERROR = 0x00000104, /\* CLL/CoP Error: Error encountered

expected responses received

from the vehicle bus (e.g.

PDU\_ERR\_EVT\_PROT\_ERR = 0x00000105, /\* CLL/CoP Error: Protocol error

of a ComPrimitive (e.g. if the

PDU\_ERR\_EVT\_VCI\_HARDWARE\_FAULT = 0x00000107, /\* Module Error: The MVCI

length of a ComPrimitive).\*/

 hardware error.\*/ PDU\_ERR\_EVT\_INIT\_ERROR = 0x00000108, /\* CLL/CoP Error: A failure

 initialization sequence. \*/ PDU\_ERR\_EVT\_RSC\_LOCKED = 0x00000109 /\* CLL Error: A physical ComParam

physical ComParam lock. \*/

93 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

PDU\_ERR\_EVT\_LOST\_COMM\_TO\_VCI = 0x00000106, /\* Module Error:

been lost.\*/

Communication to a MVCI protocol module has

Tester Present

is incorrect (e.g. wrong

 ). \*/ PDU\_ERR\_EVT\_TX\_ERROR = 0x00000101, /\* CLL/CoP Error: Error encountered

of the received protocol frame

encountered in transmitting a Tester

receiving an expected response to a

 ). \*/

frame number, missing FC ï¿<sup>1</sup>

.g. P2Max) expired with no

encountered during handling

protocol cannot handle the

protocol module has detected a

occurred during a protocol

was not set because of a

} T\_PDU\_ERR\_EVT;

} T\_PDU\_PC;

typedef enum E\_PDU\_PC

typedef enum E\_PDU\_PT

PDU\_PT\_UNDEFINED = 0x00000000,

 PDU\_PC\_UNDEFINED = 0, PDU\_PC\_TIMING = 1, PDU\_PC\_INIT = 2, PDU\_PC\_COM = 3, PDU\_PC\_ERRHDL = 4, PDU\_PC\_BUSTYPE = 5, PDU\_PC\_UNIQUE\_ID = 6, PDU\_PC\_TESTER\_PRESENT = 7

{

{

from the vehicle.\*/

checksum error ï¿<sup>1</sup>

in receiving a message

during

message. \*/

\*/

Management

 PDU\_PT\_UNUM8 = 0x00000101, /\* Unsigned byte \*/ PDU\_PT\_SNUM8 = 0x00000102, /\* Signed byte \*/

bytes with a maximum

ComParam BYTEFIELD

to an array of

item determines the type

the void \* pointer. This

maximum number of struct

struct entries. See

the definition. \*/

typedef enum E\_PDU\_CPST

} T\_PDU\_PT;

} T\_PDU\_CPST;

typedef struct

typedef struct

(\ref

} PDU\_DATA\_ITEM;

} PDU\_IO\_PROG\_VOLTAGE\_DATA;

typedef struct

} PDU\_ITEM;

{

{

{

{

entries with a maximum

ComParam LONGFIELD Data

 PDU\_PT\_UNUM16 = 0x00000103, /\* Unsigned two bytes \*/ PDU\_PT\_SNUM16 = 0x00000104, /\* Signed two bytes \*/ PDU\_PT\_UNUM32 = 0x00000105, /\* Unsigned four bytes \*/ PDU\_PT\_SNUM32 = 0x00000106, /\* Signed four bytes \*/

PDU\_PT\_BYTEFIELD = 0x00000107, /\* Structure contains an array of UNUM8

length and actual length fields. See

structures. The ComParamStructType

of structure to be typecasted onto

 data type for the definition. \*/ PDU\_PT\_STRUCTFIELD = 0x00000108, /\* Structure contains a void \* pointer

structure contains a field for

entries and the actual number of

ComParam STRUCTFIELD data type for

PDU\_PT\_LONGFIELD = 0x00000109 /\* Structure contains an array of UNUM32

length and actual length fields. See

T\_PDU\_IT ItemType; /\* Value= one of the IOCTL constants from T\_PDU\_IT

94 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

void\* pData; /\* Pointer to the specific IOCTL data structure.\*/

 UNUM32 ProgVoltage\_mv; /\* Programming voltage [mV].\*/ UNUM32 PinOnDLC; /\* Pin number on Data Link Connector.\*/

Type for the definition. \*/

PDU\_CPST\_SESSION\_TIMING = 0x00000001, /\* \see

PDU\_CPST\_ACCESS\_TIMING = 0x00000002 /\* \see

PDU\_PARAM\_STRUCT\_SESS\_TIMING\*/

PDU\_PARAM\_STRUCT\_ACCESS\_TIMING\*/

T\_PDU\_IT ItemType; /\* See T\_PDU\_IT.\*/

E\_PDU\_IT).\*/

Management

{

{

typedef struct

typedef struct

T\_PDU\_FILTER

filter

incoming

} PDU\_IO\_FILTER\_DATA;

} PDU\_IO\_FILTER\_LIST;

the

\*/

UNUM32

\*/

\*/

typedef struct

queue

typedef struct

\*/

UNUM32

typedef struct

} PDU\_RSC\_STATUS\_DATA;

typedef struct

{

{

{

{

} PDU\_IO\_BYTEARRAY\_DATA;

UNUM32 DataSize; /\* Number of bytes in the data array.\*/

 FilterType; /\* type of filter being configured \see T\_PDU\_FILTER.\*/ UNUM32 FilterNumber; /\* Filter Number. Used to replace filters and stop

UNUM32 FilterCompareSize; /\* Number of bytes used out of each of the

UNUM8 FilterPatternMessage[12]; /\* Pattern message to be compared to

FilterMaskMessage has been applied.

NumFilterEntries; /\* Number of Filter entries in the filter list array.

PDU\_IO\_FILTER\_DATA\* pFilterData; /\* Pointer to an array of filter data.

T\_PDU\_QUEUE\_MODE QueueMode; /\* Queue mode. see T\_PDU\_QUEUE\_MODE event

UNUM32 hMod; /\* Handle of a MVCI protocol module (IN parameter).\*/

T\_PDU\_IT ItemType; /\*! value=PDU\_IT\_RSC\_STATUS (IN parameter).\*/

UNUM32 ResourceStatus; /\* Resource Information Status (OUT Parameter).

95 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

UNUM8 FilterMaskMessage[12]; /\* Mask message to be ANDed to each

incoming message after the

UNUM32 QueueSize; /\* Maximum size of event queue. \*/

mode type values.\*/

UNUM32 ResourceId; /\* ID (IN parameter).\*/

} PDU\_IO\_EVENT\_QUEUE\_PROPERTY\_DATA;

messages arrays Range 1-12.\*/

UNUM8\* pData; /\* Pointer to the data array.\*/

filters.\*/

message.\*/

Management

NumEntries; /\* number of entries in pResourceStatusData (IN Parameter)

PDU\_RSC\_STATUS\_DATA\* pResourceStatusData; /\* array to contain resource

T\_PDU\_PT ComParamDataType; /\* Defines the data type of the ComParam \

 UNUM32 hMod; /\* handle of MVCI protocol module assigned by D-PDU.\*/ CHAR8\* pVendorModuleName; /\* Vendor specific information string for the

CHAR8\* pVendorAdditionalInfo; /\* Vendor specific additional information

T\_PDU\_STATUS ModuleStatus; /\* Status of MVCI protocol module detected

UNUM32 NumEntries; /\* number of entries written to the pModuleData

PDU\_MODULE\_DATA\* pModuleData; /\* pointer to array containing module

 UNUM32 NumIds; /\* number of resources that match PDU\_RSC\_DATA \*/ UNUM32\* pResourceIdArray; /\* pointer to a list of resource ids\*/

T\_PDU\_IT ItemType; /\* value = PDU\_IT\_RSC\_ID (IN parameter)\*/

UNUM32 NumModules; /\* number of entries in pResourceIdDataArray. \*/

\*pResourceIdDataArray; /\* pointer to an array of resource Id Item Data

96 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

T\_PDU\_PT; ComParam data type.\*/

void\* pComParamData; /\* pointer to ComParam data of type

UNUM32 ModuleTypeId; /\* MVCI protocol moduleTypeId.\*/

module identification.\*/

API session.\*/

T\_PDU\_IT ItemType; /\* value= PDU\_IT\_MODULE\_ID \*/

module handles \*/

.\*/

typedef struct

ref

} PDU\_PARAM\_ITEM;

unique

by D-PDU

} PDU\_MODULE\_DATA;

array \*/

types and

} PDU\_MODULE\_ITEM;

} PDU\_RSC\_ID\_ITEM\_DATA;

PDU\_RSC\_ID\_ITEM\_DATA

UNUM32 hMod; /\* Module handle\*/

typedef struct

typedef struct

\*/

typedef struct

string.\*/

typedef struct

{

{

{

{

{

status (IN Parameter).\*/

ComParamDataType.\*/

T\_PDU\_IT ItemType; /\* value= PDU\_IT\_PARAM.\*/

T\_PDU\_PC ComParamClass; /\* ComParam Class type.\*/

UNUM32 ComParamId; /\* ComParam Id.\*/

} PDU\_RSC\_STATUS\_ITEM;

Management

} PDU\_RSC\_ID\_ITEM;

UNUM32 DLCPinNumber; /\* Pin number on DLC \*/

 UNUM32 BusTypeId; /\* Bus Type Id (IN parameter) \*/ UNUM32 ProtocolId; /\* Protocol Id (IN parameter) \*/

UNUM32 ResourceId; /\* Conflicting Resource ID.\*/

T\_PDU\_IT ItemType; /\* value= PDU\_IT\_RSC\_CONFLICT.\*/

 UNUM32 NumPinData; /\* Number of items in the following array \*/ PDU\_PIN\_DATA\* pDLCPinData; /\* Pointer to array of PDU\_PIN\_DATA

UNUM32 hMod; /\* Handle of the MVCI protocol module with conflict.\*/

UNUM32 NumEntries; /\* Number of entries written to pRscConflictData.\*/

UNUM32 NumParamItems; /\* number of ComParams for the Unique Identifier

\*pParams; /\* pointer to array of ComParam items to uniquely define a

PDU\_ECU\_UNIQUE\_RESP\_DATA\* pUniqueData; /\* Pointer to array of table

97 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

\*pRscConflictData; /\* Pointer to array of PDU\_RSC\_CONFLICT\_DATA.\*/

UNUM32 UniqueRespIdentifier; /\* filled out by application \*/

response. The list is protocol specific \*/

 T\_PDU\_IT ItemType; /\* Value= PDU\_IT\_UNIQUE\_RESP\_ID\_TABLE \*/ UNUM32 NumEntries; /\* Number of entries in the table.\*/

T\_PDU\_IT ItemType; /\* Value= PDU\_IT\_RESULT or PDU\_IT\_STATUS or

UNUM32 DLCPinTypeId; /\* Pin ID \*/

typedef struct

} PDU\_PIN\_DATA;

typedef struct

} PDU\_RSC\_DATA;

typedef struct

typedef struct

typedef struct

\*/

ECU

typedef struct

typedef struct

UNUM32

PDU\_PARAM\_ITEM

structures\*/

} PDU\_RSC\_CONFLICT\_DATA;

PDU\_RSC\_CONFLICT\_DATA

} PDU\_RSC\_CONFLICT\_ITEM;

} PDU\_ECU\_UNIQUE\_RESP\_DATA;

entries for each ECU response.\*/

PDU\_IT\_INFO.\*/

} PDU\_UNIQUE\_RESP\_ID\_TABLE\_ITEM;

PDU\_IT\_ERROR or

{

{

{

{

{

{

{

Management

hCoP; /\* If item is from a ComPrimitive then the hCop contains the

ComPrimitive handle, else it contains PDU\_HANDLE\_UNDEF.\*/

void\* pData; /\* Points to the data for the specified Item Type.\*/

void\* pCoPTag; /\* ComPrimitive Tag. Should be ignored if

UNUM32 ExtraInfoData; /\* Optional additional information.\*/

T\_PDU\_ERR\_EVT ErrorCodeId; /\* Error code, binary information.\*/

translation via MDF file. Binary

UNUM32 NumFlagBytes; /\* Number of bytes in pFlagData array.\*/

UNUM32 NumHeaderBytes; /\* Number of header bytes contained in

UNUM32 NumFooterBytes; /\* Number of footer bytes contained in

UNUM32 ExtraErrorInfoId; /\* Optional additional error information, text

indicates no additional error information.

UNUM8\* pFlagData; /\* Pointer to flag bytes used for TxFlag, RxFlag, and

UNUM8\* pHeaderBytes; /\* Reference pointer to Response PDU Header bytes,

UNUM8\* pFooterBytes; /\* Reference pointer to Response PDU Footer bytes,

98 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

hCop=PDU\_HANDLE\_UNDEF.\*/

T\_PDU\_INFO InfoCode; /\* Information code.\*/

CllCreateFlag.\*/

array. \*/

array. \*/

if NumHeaderBytes = 0.\*/

if NumFooterBytes = 0.\*/

typedef T\_PDU\_STATUS PDU\_STATUS\_DATA;

UNUM32 Timestamp; /\* Timestamp in microseconds.\*/

valid

} PDU\_EVENT\_ITEM;

typedef struct

} PDU\_INFO\_DATA;

Information, 0

typedef struct

\*/

} PDU\_ERROR\_DATA;

typedef struct

} PDU\_FLAG\_DATA;

pHeaderBytes

pFooterBytes

typedef struct

NULL

NULL

typedef struct

} PDU\_EXTRA\_INFO;

PDU\_FLAG\_DATA RxFlag;

UNUM32 AcceptanceId;

UNUM32 UniqueRespIdentifier;

PDU\_FLAG\_DATA TimestampFlags;

{

{

{

{

{

Management

 UNUM32 TxMsgDoneTimestamp; UNUM32 StartMsgTimestamp; PDU\_EXTRA\_INFO\* pExtraInfo;

 UNUM32 MVCI\_Part1StandardVersion; UNUM32 MVCI\_Part2StandardVersion;

response matched.\*/

mask is applied.\*/

Data.\*/

 UNUM32 ResponseType; /\* 0 = positive response; 1 = negative response.\*/ UNUM32 AcceptanceId; /\* ID assigned by application to be returned in PDU\_RESULT\_DATA, which indicates which expected

UNUM8\* pPatternData; /\* Pointer to Pattern Data. Bytes to compare after

UNUM32 NumUniqueRespIds; /\* Number of items in the following array of

UNUM32\* pUniqueRespIds; /\* Array containing unique response identifiers

responses with a unique response identifier

in this array are considered, when trying to

UNUM32 Time; /\* Cycle time in ms for cyclic send operation or delay

99 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

them to this expected response. \*/

0' are don't care bits.\*/

UNUM32 NumMaskPatternBytes; /\* number of bytes in the Mask Data and

UNUM8\* pMaskData; /\* Pointer to Mask Data. Bits set to a ï¿<sup>1</sup>

response identifiers.\*/

 UNUM32 NumDataBytes; UNUM8\* pDataBytes; } PDU\_RESULT\_DATA;

 UNUM32 HwSerialNumber; CHAR8 HwName[64]; UNUM32 HwVersion; UNUM32 HwDate; UNUM32 HwInterface; CHAR8 FwName[64]; UNUM32 FwVersion; UNUM32 FwDate;

 CHAR8 VendorName[64]; CHAR8 PDUApiSwName[64]; UNUM32 PDUApiSwVersion; UNUM32 PDUApiSwDate; } PDU\_VERSION\_DATA;

typedef struct

typedef struct

Pattern

bits,

the

unique

. Only

found

typedef struct

time for

{

match

} PDU\_EXP\_RESP\_DATA;

ï¿<sup>1</sup>

{

{

Management

AUTOSAR AP R23-11

1' are care

PDU\_COPT\_DELAY ComPrimitive.\*/

ComPrimitive.\*/

specific

\*/

typedef struct

typedef struct

.\*/

entries in

entries the

} PDU\_PARAM\_STRUCTFIELD\_DATA;

the \ref

typedef struct

UNUM16

\*/

.\*/

\*/

diagnostic

activated

ComParam

} PDU\_PARAM\_BYTEFIELD\_DATA;

{

{

{

PDU\_EXP\_RESP\_DATA

} PDU\_COP\_CTRL\_DATA;

SNUM32 NumSendCycles; /\* Number of send cycles to be performed.\*/

UNUM32 TempParamUpdate; /\* Temporary ComParam settings for the

PDU\_FLAG\_DATA TxFlag; /\* Transmit Flag used to indicate protocol

SNUM32 NumReceiveCycles; /\* Number of receive cycles to be performed.\*/

 elements for the ComPrimitive's execution..\*/ UNUM32 NumPossibleExpectedResponses; /\* number of entries in \ref pExpectedResponseArray.\*/

\*pExpectedResponseArray; /\* pointer to an array of expected responses.

UNUM32 ParamMaxLen; /\* Contains the maximum number of UNUM8 bytes the

UNUM32 ParamActLen; /\* Contains the actual number of UNUM8 bytes in

T\_PDU\_CPST ComParamStructType; /\* Type of ComParam Structure being used

 ComParam can contain in \ref pStructArray.\*/ void\* pStructArray; /\* Pointer to an array of structs (typecasted to

session; /\* Session Number, for the diagnostic session of ISO 15765-3.

UNUM8 P2Max\_high; /\* Default P2Can\_Server\_max timing (1 ms resolution)

UNUM8 P2Max\_low; /\* Timing used for ComParam CP\_P2Min (1 ms resolution)

diagnostic session. Used for ComParam CP\_P2Star.

100 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

 UNUM8 P2Star\_high; /\* Enhanced (NRC 78 hex) P2Can\_Server\_max (10 ms resolution) supported by the server for the

supported by the server for the activated

session. Used for ComParam CP\_P2Max.\*/

UNUM8\* pDataArray; /\* Pointer to an array of \ref UNUM8 values.\*/

UNUM32 ParamMaxEntries; /\* Contains the maximum number of struct

UNUM32 ParamActEntries; /\* Contains the maximum number of struct

can contain in \ref pDataArray.\*/

pDataArray..\*/

\ref pStructArray.\*/

ComParamStructType).\*/

Management

P2Star\_low; /\* Timing (10 ms resolution) used for internal ECU use only

UNUM8 P2Min; /\* Minimum time (0,5 ms resolution) between tester request

UNUM8 P2Max; /\* Maximum time between tester request and ECU response(s)

UNUM8 P3Min; /\* Minimum time between end of ECU responses and start of

UNUM8 P3Max; /\* Maximum time between ECU responses and start of new

UNUM32 ParamMaxLen; /\* Contains the maximum number of UNUM32 entries

 ComParam can contain in \ref pDataArray.\*/ UNUM32 ParamActLen; /\* Contains the current number of UNUM32 entries

 ComParam can contain in \ref pDataArray.\*/ UNUM32\* pDataArray; /\* Pointer to an array of UNUM32 values.\*/

EXTERNC T\_PDU\_ERROR PDUConstruct(CHAR8\* pszOption, void\* pAPITag);

 EXTERNC T\_PDU\_ERROR PDUGetModuleIds(PDU\_MODULE\_ITEM\*\* pModuleIdList); EXTERNC T\_PDU\_ERROR PDUGetResourceIds(UNUM32 hMod, PDU\_RSC\_DATA\* pResourceIdData, PDU\_RSC\_ID\_ITEM\*\* pResourceIdList); EXTERNC T\_PDU\_ERROR PDUGetResourceStatus(PDU\_RSC\_STATUS\_ITEM\*

 EXTERNC T\_PDU\_ERROR PDUDestroyComLogicalLink(UNUM32 hMod, UNUM32 hCll); EXTERNC T\_PDU\_ERROR PDURegisterEventCallback(UNUM32 hMod, UNUM32 hCll,

101 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

typedef void (\*CALLBACKFNC)(T\_PDU\_EVT\_DATA eventType, UNUM32 hMod, UNUM32

ECU response(s). Used for ComParam CP\_P2Min.\*/

 UNUM8 P4Min; /\* Minimum inter byte time for tester request.\*/ UNUM8 TimingSet; /\* Set number allowing multiple sets of timing

UNUM8

{

{

.\*/

typedef struct

and

.\*/

new

tester

typedef struct

the

the

} PDU\_PARAM\_STRUCT\_SESS\_TIMING;

tester request.\*/

request.\*/

} PDU\_PARAM\_STRUCT\_ACCESS\_TIMING;

parameters.\*/

} PDU\_PARAM\_LONGFIELD\_DATA;

pResourceStatus);

 PDU\_RSC\_DATA\* pRscData, UNUM32 uiResourceId,

CALLBACKFNC fnCB);

PDU\_FLAG\_DATA\* pCllCreateFlag);

 void\* pCllTag, UNUM32\* phCll,

EXTERNC T\_PDU\_ERROR PDUDestruct();

hCll, void\* pCllTag, void\* pAPITag);

 EXTERNC T\_PDU\_ERROR PDUModuleConnect(UNUM32 hMod); EXTERNC T\_PDU\_ERROR PDUModuleDisconnect(UNUM32 hMod);

EXTERNC T\_PDU\_ERROR PDUCreateComLogicalLink(UNUM32 hMod,

Management

EXTERNC T\_PDU\_ERROR PDUGetComParam(UNUM32 hMod, UNUM32 hCll, UNUM32

EXTERNC T\_PDU\_ERROR PDUSetComParam(UNUM32 hMod, UNUM32 hCll, PDU\_PARAM\_ITEM

EXTERNC T\_PDU\_ERROR PDUCancelComPrimitive(UNUM32 hMod, UNUM32 hCll, UNUM32

PDUIoCtl(UNUM32 hMod, UNUM32 hCll, UNUM32 uiIoCtlCommandId, PDU\_DATA\_ITEM\*

EXTERNC T\_PDU\_ERROR PDUGetTimestamp(UNUM32 hMod, UNUM32\* puiTimestamp);

EXTERNC T\_PDU\_ERROR PDUGetObjectId(UNUM32 uiPDUObjectType, CHAR8\*

EXTERNC T\_PDU\_ERROR PDUGetConflictingResources(UNUM32 uiResourceId,

EXTERNC T\_PDU\_ERROR PDULockResource(UNUM32 hMod, UNUM32 hCll, UNUM32

EXTERNC T\_PDU\_ERROR PDUUnlockResource(UNUM32 hMod, UNUM32 hCll, UNUM32

 using BYTEFIELD\_PTR = std::shared\_ptr<const PDU\_PARAM\_BYTEFIELD\_DATA>; using STRUCTFIELD\_PTR = std::shared\_ptr<const PDU\_PARAM\_STRUCTFIELD\_DATA>;

102 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

uiParamId, PDU\_PARAM\_ITEM\*\* pParamItem);

 EXTERNC T\_PDU\_ERROR PDUConnect(UNUM32 hMod, UNUM32 hCll); EXTERNC T\_PDU\_ERROR PDUDisconnect(UNUM32 hMod, UNUM32 hCll);

EXTERNC T\_PDU\_ERROR PDUGetEventItem(UNUM32 hMod, UNUM32 hCll,

EXTERNC T\_PDU\_ERROR PDUGetVersion(UNUM32 hMod, PDU\_VERSION\_DATA\*

EXTERNC T\_PDU\_ERROR PDUStartComPrimitive(UNUM32 hMod,

EXTERNC T\_PDU\_ERROR PDUDestroyItem(PDU\_ITEM\* pItem);

EXTERNC T\_PDU\_ERROR PDUGetUniqueRespIdTable(UNUM32 hMod,

 PDU\_UNIQUE\_RESP\_ID\_TABLE\_ITEM\*\* pUniqueRespIdTable); EXTERNC T\_PDU\_ERROR PDUSetUniqueRespIdTable(UNUM32 hMod,

PDU\_UNIQUE\_RESP\_ID\_TABLE\_ITEM\* pUniqueRespIdTable);

pInputData, PDU\_DATA\_ITEM\*\* pOutputData);

pszShortName, UNUM32\* pPDUObjectId);

EXTERNC T\_PDU\_ERROR PDUGetStatus(UNUM32 hMod,

PDU\_RSC\_CONFLICT\_ITEM\*\* pConflictList);

T\_PDU\_STATUS\* puiStatusCode,

PDU\_MODULE\_ITEM\* pModuleList,

 UNUM32\* puiTimestamp, UNUM32\* puiExtraInfo);

uiLockMask);

uiLockMask);

 

EXTERNC T\_PDU\_ERROR PDUGetLastError(UNUM32 hMod,

\* pParamItem);

 T\_PDU\_COPT uiCoPType, UNUM32 uiCoPDataSize, UNUM8\* pCoPData,

pVersionData);

T\_PDU\_ERR\_EVT\* pErrorCode,

UNUM32\* pExtraErrorInfo);

PDU\_COP\_CTRL\_DATA\* pCopCtrlData,

PDU\_EVENT\_ITEM\*\* pEventItem);

UNUM32 hCll,

 void\* pCoPTag, UNUM32\* phCoP);

hCoP);

UNUM32 hCll,

UNUM32 hCll,

UNUM32 hCll,

 UNUM32 hCll, UNUM32 hCoP,

EXTERNC T\_PDU\_ERROR

 UNUM32\* phCoP, UNUM32\* pTimestamp, Management

using LONGFIELD\_PTR = std::shared\_ptr<const PDU\_PARAM\_LONGFIELD\_DATA>;

virtual ComParamData getComParamByName(ara::core::StringView name)

/// @brief Set ComParam based on the given PDU\_PARAM\_ITEM structure.

/// @return false if the ComParam Id is invalid or the paramType is

/// @return pointer to the filled PDU\_PARAM\_ITEM structure or Null

virtual std::shared\_ptr<PDU\_PARAM\_ITEM> getComParam(UNUM32 paramId)

103 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

/// @param param reference to PDU\_PARAM\_ITEM structure to be set

/// @return true if the ComParam is successfully set.

 /// @brief Communication Parameter Buffer implementation class ComParamBufferImpl final : public ComParamBuffer

bool setComParam(const PDU\_PARAM\_ITEM& param) override;

 /// @copybrief ComParamBuffer::setComParam() /// @copydetails ComParamBuffer::setComParam()

virtual bool setComParam(const PDU\_PARAM\_ITEM& param) = 0;

= std::variant<UNUM8, SNUM8, UNUM16, SNUM16, UNUM32, SNUM32,

BYTEFIELD\_PTR, STRUCTFIELD\_PTR, LONGFIELD\_PTR>;

virtual ~ComParamDictionary() = default;

/// @brief Communication Parameter Buffer

/// @brief Get the ComParam based on its name.

/// @param name ComParam name (e.g, CP\_P2Max)

class ComParamBuffer : public ComParamDictionary

/// @brief Get a ComParam based on its Id.

{

public:

///

///

///

 public: ///

///

///

///

///

///

public:

 }; 

{

 }; 

{

using ComParamData

 /// @brief ComParamDictionary class ComParamDictionary

/// @return ComParam value

const = 0;

different

pointer if

const = 0;

/// than UNUM32

/// @param paramId ComParam Id

/// the ParamId is invalid.

Management

///

///

is

///

///

///

///

///

///

{

};

override;

override;

 /// @param id ComParam Id /// @param name ComParam name /// @param paramType ComParam Type /// @param paramClass ComParam Class

/// @param data ComParam value

/// different than UNUM32

const ara::core::String& name,

/// @return number of the ComParams

/// @brief Get the number of the ComParams.

bool addComParam(UNUM32 id,

 T\_PDU\_PT paramType, T\_PDU\_PC paramClass, const void\* data);

std::size\_t size() const;

 /// @param id ComParam Id /// @param name ComParam name /// @param paramType ComParam Type /// @param paramClass ComParam Class

PDU\_PC\_UNIQUE\_ID

struct ParamKey

UNUM32 id;

/// @param data ComParam value

ara::core::String name;

 /// @copybrief ComParamBuffer::getComParam() /// @copydetails ComParamBuffer::setComParam()

 /// @copybrief ComParamDictionary::getComParamByName /// @copydetails ComParamDictionary::getComParamByName

std::shared\_ptr<PDU\_PARAM\_ITEM> getComParam(UNUM32 paramId) const

ComParamData getComParamByName(ara::core::StringView name) const

/// false if the ComParam Id/name is invalid or the paramType

/// @brief Add a ComParam to the ComParams list (@params\_)

/// @return true if the ComParam is successfully added.

/// @brief Add a ComParam to the URID table (@paramBuffer\_)

 /// @return true if the ComParam is successfully added. /// false if the parameter class is different than

/// @brief ComParam Key (Comparam Id and name)

ara::core::String getComParamNameById(UNUM32 paramId) const;

104 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Management

 }; 

{

 }; 

{

public:

public:

///

///

class URIDTable

{

};

{

{

 } };

{

}

{

}

private:

/// @brief ComParam Type and Class

 const T\_PDU\_PT paramType; const T\_PDU\_PC paramClass;

/// @brief ComParamKey compare

cmpParamKey>::const\_iterator; const\_iterator cbegin() const

return params\_.cbegin();

const\_iterator cend() const

return params\_.cend();

/// @brief List of ComParams

/// @brief URID Table Entry

return false;

if (a.id == b.id || a.name == b.name)

return (a.id < b.id) || (a.name < b.name);

bool operator()(const ParamKey& a, const ParamKey& b) const

using const\_iterator = ara::core::Map<ParamKey, ComParameter,

ara::core::Map<ParamKey, ComParameter, cmpParamKey> params\_;

class URIDTableEntry : public ComParamDictionary

virtual UNUM32 uniqueRespIdentifier() const = 0;

/// @brief Check if there is an entry in the URID table.

/// @return true if there is no entry in the URID table.

/// @return false if there is one or more entries in the URID table.

105 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

/// @brief Unique Response Identifier

/// @brief Unique Response Identifier Table

virtual ~URIDTable() = default;

struct ComParameter

ComParamData data;

struct cmpParamKey

Management

///

///

///

///

///

///

///

public:

;

override;

pointer if

};

{

///

///

///

///

///

com

structure).

const = 0;

virtual bool empty() const = 0;

/// @brief Set an URID Table entry

/// @brief Unique Response Identifier

/// @param paramId ComParam Id

 /// @param id ComParam Id /// @param name ComParam name /// @param paramType ComParam Type /// @param paramClass ComParam Class

/// @param data ComParam value

/// the ParamId is invalid.

UNUM32 uniqueRespIdentifier() const override;

virtual const URIDTableEntry& operator[](std::size\_t pos) const = 0;

/// @return pointer to the PDU\_UNIQUE\_RESP\_ID\_TABLE\_ITEM structure.

virtual std::shared\_ptr<PDU\_UNIQUE\_RESP\_ID\_TABLE\_ITEM> getTableItem()

/// @return false if Wrong number of com parameters is provided or a

explicit URIDTableEntryImpl(UNUM32 uniqueRespIdentifier = PDU\_ID\_UNDEF)

ComParamData getComParamByName(ara::core::StringView name) const

/// @brief Get a ComParam ,based on its Id, from the URID table.

/// @return pointer to the filled PDU\_PARAM\_ITEM structure or Null

std::shared\_ptr<PDU\_PARAM\_ITEM> getComParam(UNUM32 paramId) const;

106 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

/// @brief Add a ComParam to the URID table (@paramBuffer\_)

/// @brief Create the URID Table (PDU\_UNIQUE\_RESP\_ID\_TABLE\_ITEM

/// @return true if the URID Table entry is successfully set.

virtual bool set(const PDU\_UNIQUE\_RESP\_ID\_TABLE\_ITEM&) = 0;

/// parameter not supported by the protocol

 /// @brief Unique Response ID Table Entry implementation class URIDTableEntryImpl final : public URIDTableEntry

 /// @copybrief ComParamDictionary::getComParamByName /// @copydetails ComParamDictionary::getComParamByName Management

 /// @return true if the ComParam is successfully added. /// false if the parameter class is different than

ara::core::String getComParamNameById(UNUM32 paramId) const;

using const\_iterator = ComParamBufferImpl::const\_iterator;

PDU\_PC\_UNIQUE\_ID

 T\_PDU\_PT paramType, T\_PDU\_PC paramClass, const void\* data);

std::size\_t size() const;

const\_iterator cbegin() const

const\_iterator cend() const

return paramBuffer\_->cbegin();

return paramBuffer\_->cend();

UNUM32 uniqueRespIdentifier\_;

/// @brief URID Table implementation

 /// @copybrief URIDTable::empty() /// @copydetails URIDTable::empty()

bool empty() const override;

/// @brief URID table entries

class URIDTableImpl final : public URIDTable

 /// @copybrief URIDTable::getTableItem() /// @copydetails URIDTable::getTableItem()

 /// @copybrief URIDTable::URIDTableImpl() /// @copydetails URIDTable::URIDTableImpl()

explicit URIDTableImpl(URIDTableEntryImpl&& entry);

ara::core::Vector<URIDTableEntryImpl> entries\_;

/// @brief URID table

/// @brief Unique Response Identifier

std::unique\_ptr<ComParamBufferImpl> paramBuffer\_;

const URIDTableEntry& operator[](std::size\_t pos) const override;

std::shared\_ptr<PDU\_UNIQUE\_RESP\_ID\_TABLE\_ITEM> getTableItem() const

bool set(const PDU\_UNIQUE\_RESP\_ID\_TABLE\_ITEM& tableItem) override;

107 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

bool addComParam(UNUM32 id,

const ara::core::String& name,

///

 }; 

{

 }; 

private:

public:

override;

{

}

{

}

private:

Management

///

///

{

class PduApi

 public: ///

///

///

{

}

///

///

///

///

///

///

///

///

is

///

///

///

/// @brief Diagnostic protocol data unit (D-PDU API)

/// This class implement the main D-PDU API functions.

/// @return instance of the PduApi Singleton class

static PduApi\* getInstance()

static PduApi instance;

 /// @param OptionStr Not used /// @param pAPITag Not used

/// @return PDU\_STATUS\_NOERROR

T\_PDU\_ERROR PDUDestruct();

/// constructed,

/// connected.

/// available modules are detected.

/// Set the module status to "Ready"

T\_PDU\_ERROR PDUModuleConnect(UNUM32 hMod);

/// Set the module status to "Available"

/// @brief Disconnect the specified MVCI protocol module

return &instance;

constructed,

/// @brief Get the instance of the PduApi Singleton class

/// @brief Detecting all the available MVCI protocol modules

T\_PDU\_ERROR PDUConstruct(CHAR8\* OptionStr, void\* pAPITag);

/// Set the D-PDU API status to "Unconstructed"

/// @brief Destroy/erase the available modules and their data

/// @return PDU\_ERR\_SHARING\_VIOLATION if the D-PDU API is already

/// PDU\_STATUS\_NOERROR f the D-PDU API is not constructed and

/// @brief Establish connection to the specified MVCI protocol module

/// PDU\_ERR\_INVALID\_HANDLE if the MVCI protocol module Handle

/// invalid. PDU\_STATUS\_NOERROR if the module is successfully

108 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

 /// @param hMod Handle of the MVCI protocl module to be connected. /// @return PDU\_ERR\_PDUAPI\_NOT\_CONSTRUCTED if the D-PDU API is not

Management

 /// @param hMod Handle of the MVCI protocl module to be diconnected. /// @return PDU\_ERR\_PDUAPI\_NOT\_CONSTRUCTED if the D-PDU API is not

/// PDU\_ERR\_INVALID\_HANDLE if the MVCI protocol module Handle

/// PDU\_STATUS\_NOERROR if the module is successfully

/// string information and module status. Allocate

/// structure and fill the call-by-reference variable

/// and the Module handles for all the modules that are

T\_PDU\_ERROR PDUGetModuleIds(PDU\_MODULE\_ITEM\*\* pModuleIdList);

/// @param pItem Pointer to the item to be destroyed.

T\_PDU\_ERROR PDUDestroyItem(PDU\_ITEM\* pItem);

/// @param hMod Hanlde of the MVCI protocl module.

/// @return PDU\_ERR\_PDUAPI\_NOT\_CONSTRUCTED if the D-PDU API is not

/// PDU\_ERR\_INVALID\_PARAMETERS if the pModuleIdList parameter

/// PDU\_STATUS\_NOERROR if the function is successfully called.

/// Free memory reserved by the D-PDU API for the given item.

/// PDU\_ERR\_INVALID\_PARAMETERS if the pItem is invalid or NULL,

/// @return PDU\_ERR\_PDUAPI\_NOT\_CONSTRUCTED if the D-PDU API is not

/// PDU\_STATUS\_NOERROR if the item type is sucessfully

/// @brief Create a ComLogicalLink for the given ressource Id.

/// Stores the ComLogicalLink handle in phCll parameter.

/// @param phCll Call-by-reference for storage of the ComLogicalLink

/// @return PDU\_ERR\_PDUAPI\_NOT\_CONSTRUCTED if the D-PDU API is not

109 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

/// @brief Get module type Id, module handle information, vendor-

/// @param pModuleIdList Pointer for storing the pointer to Module Type

T\_PDU\_ERROR PDUModuleDisconnect(UNUM32 hMod);

/// constructed,

/// invalid.

PDU\_MODULE\_ITEM

/// constructed,

/// constructed,

 /// @param pRscData Not used. /// @param resourceId Ressource Id

/// @param pCllTag Not used.

/// @param pCllCreateFlag Not used.

destroyed.

handle.

/// @brief Destroy the given item.

pModuleIdList

connected.

/// NULL.

disconnected.

specific

Ids

is

///

///

///

///

///

///

is

///

///

Management

/// PDU\_ERR\_INVALID\_HANDLE if the MVCI protocol module Handle

/// PDU\_ERR\_INVALID\_PARAMETERS in case of Invalid NULL pointer

/// PDU\_STATUS\_NOERROR if the ComLogicalLink is sucessfully

/// Free memory reserved by the D-PDU API for the given

 /// @param hCll Handle of the ComLogicalLink to be destroyed. /// @return PDU\_ERR\_PDUAPI\_NOT\_CONSTRUCTED if the D-PDU API is not

/// PDU\_ERR\_INVALID\_HANDLE if the MVCI protocol module or

/// PDU\_ERR\_MODULE\_NOT\_CONNECTED if the MVCI protocol module

 /// been connected (i.e the module is not in "Ready" state). /// PDU\_STATUS\_NOERROR if the ComLogicalLink is successfully

 /// Associate the ComLogicalLink to the corresponding ComParams /// working buffer and the URID table. Set the ComLogicalLink to

/// PDU\_ERR\_MODULE\_NOT\_CONNECTED if the module is not connected

/// PDU\_ERR\_CLL\_CONNECTED if the ComLogicalLink is already in

/// PDU\_STATUS\_NOERROR if the ComLogicalLink is successfully

110 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

/// PDU\_ERR\_INVALID\_HANDLE if the MVCI protocol module or

T\_PDU\_ERROR PDUDestroyComLogicalLink(UNUM32 hMod, UNUM32 hCll);

/// @brief Connect the ComLogicalLink to the vehicle bus.

 /// @param hCll Handle of the ComLogicalLink to be connected. /// @return PDU\_ERR\_PDUAPI\_NOT\_CONSTRUCTED if the module is not

/// constructed,

 PDU\_RSC\_DATA\* pRscData, UNUM32 resourceId, void\* pCllTag, UNUM32\* phCll,

/// ComLogicalLink.

/// constructed,

/// destroyed.

/// PDU\_CLLST\_ONLINE state.

has not

PDU\_FLAG\_DATA\* pCllCreateFlag);

/// @brief Destroy the given ComLogicalLink

/// @param hMod Handle of the MVCI protocl module.

/// ComLogicalLink handles are invalid,

/// @param hMod Handle of MVCI protocol module.

/// ComLogicalLink handles are invalid,

/// phCLL or invalid ressource id.

T\_PDU\_ERROR PDUCreateComLogicalLink(UNUM32 hMod,

/// invalid.

is

for

///

///

///

///

///

///

the

,

the

constructed,

/// "online" state.

/// connected.

created.

Management

///

///

///

,

///

///

///

,

///

///

///

item

to the

constructed,

connected,

/// disconnected.

ComLogicalLink /// object.

constructed,

/// notification.

/// registered.

CALLBACKFNC fnCB);

/// information.

/// source.

T\_PDU\_ERROR PDUConnect(UNUM32 hMod, UNUM32 hCll);

/// @param hMod Handle of MVCI protocol module.

/// ComLogicalLink handles are invalid,

 /// @param hMod Handle of MVCI protocol module. /// @param hCll Hanlde of the ComLogicalLink.

/// ComLogicalLink handles are invalid,

 /// @param hMod Handle of MVCI protocol module. /// @param hCll Hanlde of the ComLogicalLink.

T\_PDU\_ERROR PDUDisconnect(UNUM32 hMod, UNUM32 hCll);

/// @brief Disonnect the ComLogicalLink from the vehicle bus.

 /// @param hCll Hanlde of the ComLogicalLink to be disconnected. /// @return PDU\_ERR\_PDUAPI\_NOT\_CONSTRUCTED if the module is not

/// PDU\_ERR\_CLL\_NOT\_CONNECTED if the ComLogicalLink is not

/// PDU\_ERR\_INVALID\_HANDLE if the MVCI protocol module or

/// @brief Register a callback function for event notification.

/// @param fnCB Reference of callback function to be used for event

/// PDU\_ERR\_MODULE\_NOT\_CONNECTED if the module is not connected

/// PDU\_STATUS\_NOERROR if the callback function is successfully

/// @brief Get the event item data (PDU\_EVENT\_ITEM) for the given event

/// Allocate memory for PDU\_EVENT\_ITEM and fill out the event

/// @param pEventItem Call-by-reference place for storing the pointer

111 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

/// event item corresponding to the given event, hMod and hCLL.

/// @return PDU\_ERR\_PDUAPI\_NOT\_CONSTRUCTED if the module is not

/// PDU\_ERR\_INVALID\_HANDLE if the MVCI protocol module or

/// PDU\_ERR\_FCT\_FAILED if the fnCB pointer is NULL.

T\_PDU\_ERROR PDURegisterEventCallback(UNUM32 hMod, UNUM32 hCll,

/// Add the callback function pointer to the propoer

/// PDU\_STATUS\_NOERROR if theComLogicalLink is successfully

/// PDU\_ERR\_MODULE\_NOT\_CONNECTED if the module is not connected

Management

/// @return PDU\_ERR\_PDUAPI\_NOT\_CONSTRUCTED if the module is not

/// PDU\_ERR\_EVENT\_QUEUE\_EMPTY ifno more event items are

/// PDU\_STATUS\_NOERROR if the event item is successfully

 /// @param uiCoPType Type of the ComPrimitive to be started. /// @param uiCoPDataSize Size of the ComPrimitive data.

/// @param pCoPData Reference of the buffer holding the data.

/// ComLogicalLink handles are invalid,

 /// @param hMod Handle of MVCI protocol module. /// @param hCll Hanlde of the ComLogicalLink.

/// ComLogicalLink handles are invalid,

T\_PDU\_ERROR PDUStartComPrimitive(UNUM32 hMod,

/// only the Send-Receive type)

PDU\_COP\_CTRL\_DATA\* pCopCtrlData,

 /// PDU\_ERR\_INVALID\_PARAMETERS if pEventItem pointer is NULL. /// PDU\_ERR\_INVALID\_HANDLE if the MVCI protocol module or

T\_PDU\_ERROR PDUGetEventItem(UNUM32 hMod, UNUM32 hCll, PDU\_EVENT\_ITEM\*\*

/// @brief Creates a ComPrimitive for sending/receiving data and place

/// @param pCopCtrlData Pointer to the control data structure for the

/// @param phCoP Call-by-reference place for storage of ComPrimitive

/// @return PDU\_ERR\_PDUAPI\_NOT\_CONSTRUCTED if the module is not

/// PDU\_ERR\_INVALID\_PARAMETERS if pCoPData or pCopCtrlData

/// PDU\_ERR\_INVALID\_HANDLE if the MVCI protocol module or

/// PDU\_COPT\_SENDRECV (the current D-PDU API implementation

/// PDU\_STATUS\_NOERROR if the ComPrimitive is successfully

/// @brief Get a ComParam from the ComParams buffer for the given

112 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

/// PDU\_ERR\_FCT\_FAILED if uiCoPType is different than

constructed,

available,

retrieved.

pEventItem);

/// the CoP Queue.

 /// ComPrimitive. /// @param pCoPTag Not used.

///

///

///

it in

handle

pointers

support

started.

UNUM32 hCll,

 void\* pCoPTag, UNUM32\* phCoP);

module and

 T\_PDU\_COPT uiCoPType, UNUM32 uiCoPDataSize, UNUM8\* pCoPData,

/// ComLogicalLink handles.

///

///

///

constructed,

/// are NULL.

Management

/// Allocate memory for the PDU\_PARAM\_ITEM results and fill out

/// @param uiParamId ID value of the ComParam to be requested (see MDF

/// @param pParamItem Call-by-reference place for storing the ComParam

/// PDU\_ERR\_MODULE\_NOT\_CONNECTED if the module is not connected

T\_PDU\_ERROR PDUGetComParam(UNUM32 hMod, UNUM32 hCll, UNUM32 uiParamId,

/// @brief Set a ComParam in the ComParams buffer for the given module

/// @param pParamItem ComParam item structure with the ComParam element

/// PDU\_ERR\_MODULE\_NOT\_CONNECTED if the module is not connected

/// PDU\_ERR\_INVALID\_PARAMETERS if pParamItem pointer is NULL or

/// @return PDU\_ERR\_PDUAPI\_NOT\_CONSTRUCTED if the module is not

/// PDU\_ERR\_INVALID\_HANDLE if the MVCI protocol module or

/// PDU\_ERR\_FCT\_FAILED if the ComLogicalLink is in "online"

/// PDU\_STATUS\_NOERROR if the given ComParam is successfully

T\_PDU\_ERROR PDUSetComParam(UNUM32 hMod, UNUM32 hCll, PDU\_PARAM\_ITEM\*

113 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

/// @brief Get information of all unique response identifiers

/// @return PDU\_ERR\_PDUAPI\_NOT\_CONSTRUCTED if the module is not

/// PDU\_ERR\_INVALID\_PARAMETERS if uiParamId is invalid or

/// PDU\_ERR\_INVALID\_HANDLE if the MVCI protocol module or

/// PDU\_STATUS\_NOERROR if the requested ComParam is

the

to get

item.

,

///

///

///

and

to be /// set.

,

the

state,

pParamItem);

configured for

set.

///

///

constructed,

constructed,

pParamItem

successfully /// retrieved.

/// pointer is NULL,

PDU\_PARAM\_ITEM\*\* pParamItem);

/// ComLogicalLink handles.

/// ComParam ID is invalid,

/// ComParam information in it.

/// the list of ComParam IDs).

 /// @param hMod Handle of MVCI protocol module. /// @param hCll Hanlde of the ComLogicalLink.

/// ComLogicalLink handles are invalid,

 /// @param hMod Handle of MVCI protocol module. /// @param hCll Hanlde of the ComLogicalLink.

/// ComLogicalLink handles are invalid,

Management

/// the ComLogicalLink.

 /// @param hMod Handle of MVCI protocol module. /// @param hCll Hanlde of the ComLogicalLink.

/// Response ID Table for the given CLL.

/// or the ComParam ID is invalid,

/// ComLogicalLink handles are invalid,

PDUGetUniqueRespIdTable(UNUM32 hMod, UNUM32 hCll,

 /// @param hMod Handle of MVCI protocol module. /// @param hCll Hanlde of the ComLogicalLink.

/// for the given ComLogicalLink.

/// or the ComParam ID is invalid,

/// ComLogicalLink handles are invalid,

PDUSetUniqueRespIdTable(UNUM32 hMod, UNUM32 hCll,

PDU\_UNIQUE\_RESP\_ID\_TABLE\_ITEM\* pUniqueRespIdTable);

PDU\_UNIQUE\_RESP\_ID\_TABLE\_ITEM\*\* pUniqueRespIdTable);

/// @brief Set Unique Response Id Table for a ComLogicalLink.

/// @return PDU\_ERR\_PDUAPI\_NOT\_CONSTRUCTED if the module is not

/// PDU\_ERR\_INVALID\_HANDLE if the MVCI protocol module or

/// PDU\_STATUS\_NOERROR if the URID table is successfully

/// PDU\_ERR\_FCT\_FAILED if the ComLogicalLink is in "online"

/// @param pUniqueRespIdTable Call-by-reference witch contains the URID

/// PDU\_ERR\_MODULE\_NOT\_CONNECTED if the module is not connected

/// PDU\_ERR\_INVALID\_PARAMETERS if pUniqueRespIdTable pointer is

114 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

/// @param pUniqueRespIdTable Call-by-reference place for storing the

/// PDU\_ERR\_MODULE\_NOT\_CONNECTED if the module is not connected

/// PDU\_ERR\_INVALID\_PARAMETERS if pUniqueRespIdTable pointer is

/// @return PDU\_ERR\_PDUAPI\_NOT\_CONSTRUCTED if the module is not

/// PDU\_ERR\_INVALID\_HANDLE if the MVCI protocol module or

/// PDU\_STATUS\_NOERROR if the URID table is successfully

///

Unique

NULL

retrieved.

T\_PDU\_ERROR

table

NULL

state.

T\_PDU\_ERROR

///

private:

{

retrieved.

~PduApi() = default;

enum class PduApiState

kUnconstructed = 0,

kConstructed

,

constructed,

,

///

///

///

constructed,

Management

using PduDataType = std::variant<std::shared\_ptr<PDU\_EVENT\_ITEM>,

/// @brief Allocate PDU\_MODULE\_ITEM structure and fill the call-by-

115 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

std::shared\_ptr<PDU\_UNIQUE\_RESP\_ID\_TABLE\_ITEM>>;

 /// @return the filled PDU\_MODULE\_ITEM structure std::shared\_ptr<PDU\_MODULE\_ITEM> createModuleItem();

ara::core::Map<UNUM32, Module> availableModules\_;

/// @brief D-PDU API data, events and param items

 /// @brief D-PDU API states (constructed, Not constructed) PduApiState pduapiStatus\_{PduApiState::kUnconstructed};

/// @brief list of the available MVCI protocol modules.

 std::shared\_ptr<PDU\_PARAM\_ITEM>, std::shared\_ptr<PDU\_RSC\_DATA>, std::shared\_ptr<PDU\_MODULE\_ITEM>, std::shared\_ptr<PDU\_RSC\_ID\_ITEM>,

};

PduApi();

///

reference

/// variable pModuleIdList

std::list<PduDataType> pduData\_;

};

Management

<span id="page-115-0"></span>**G Change history of AUTOSAR traceable items**

links in the document.

**TOSAR Release R23-11**

**Number Heading**

[\[SWS\\_VUCM\\_00178\]](#page-52-5)

[\[SWS\\_VUCM\\_00179\]](#page-61-2)

[\[SWS\\_VUCM\\_00180\]](#page-58-2)

<span id="page-115-2"></span>**G.1.1 Added Specification Items in R23-11**

VUCM

cluster VUCM

cluster VUCM

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-115-1"></span>**G.1 Traceable item history of this document according to AU-**

Definition of Port VehiclePackageManagement provided by functional cluster

Definition of Port VehicleStateManagerInterface provided by functional

Definition of Port VehicleDriverApplicationInterface provided by functional

[\[SWS\\_VUCM\\_00136\]](#page-64-0) Definition of Application Error Domain of functional cluster VUCM [\[SWS\\_VUCM\\_00177\]](#page-50-3) Definition of ImplementationDataType SwNameVersionVectorType

[\[SWS\\_VUCM\\_00181\]](#page-52-3) Definition of ServiceInterface VehiclePackageManagement [\[SWS\\_VUCM\\_00182\]](#page-58-1) Definition of ServiceInterface VehicleDriverApplicationInterface [\[SWS\\_VUCM\\_00183\]](#page-61-1) Definition of ServiceInterface VehicleStateManagerInterface [\[SWS\\_VUCM\\_00210\]](#page-33-2) Transferring of software packages on [kProcessing](#page-48-7) state [\[SWS\\_VUCM\\_00251\]](#page-44-1) Definition of ImplementationDataType CampaignHistoryType [\[SWS\\_VUCM\\_00252\]](#page-45-3) Definition of ImplementationDataType CampaignResultType [\[SWS\\_VUCM\\_00253\]](#page-47-3) Definition of ImplementationDataType UCMStepErrorType [\[SWS\\_VUCM\\_00254\]](#page-48-2) Definition of ImplementationDataType UCMHistoryVectorType [\[SWS\\_VUCM\\_00255\]](#page-47-4) Definition of ImplementationDataType SoftwarePackageStepType [\[SWS\\_VUCM\\_00256\]](#page-46-2) Definition of ImplementationDataType UCMMasterResolutionType

[\[SWS\\_VUCM\\_00268\]](#page-51-3) Definition of ImplementationDataType SwPackageDescType

[\[SWS\\_VUCM\\_00290\]](#page-47-5) Definition of ImplementationDataType UCMHistoryType

[\[SWS\\_VUCM\\_00307\]](#page-51-4) Definition of ImplementationDataType VehicleUCMInfo

[\[SWS\\_VUCM\\_00297\]](#page-18-1) Retry Strategy for ServiceBusy

[\[SWS\\_VUCM\\_00298\]](#page-18-2) Retry Strategy for UpdateSessionRejected

[\[SWS\\_VUCM\\_00269\]](#page-52-4) Definition of ImplementationDataType SwPackageDescVectorType

[\[SWS\\_VUCM\\_00291\]](#page-46-3) Definition of ImplementationDataType UCMStepErrorVectorType [\[SWS\\_VUCM\\_00296\]](#page-45-4) Definition of ImplementationDataType CampaignHistoryVectorType

[\[SWS\\_VUCM\\_00304\]](#page-45-5) Definition of ImplementationDataType UCMMasterResolutionVectorType

[\[SWS\\_VUCM\\_00308\]](#page-51-5) Definition of ImplementationDataType UCMIdentifiersAndVersionsType 5

116 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Management

4

[\[SWS\\_VUCM\\_01021\]](#page-62-6) Definition of Port PackageManagement required by functional cluster VUCM

PDUIoCtl(PDU\_IOCTL\_START\_MSG\_FILTER), PDUIoCtl(

PDU\_IOCTL\_CLEAR\_MSG\_FILTER), PDUIoCtl(

5

117 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[\[SWS\\_VUCM\\_01101\]](#page-20-0) Provide information of installed [Software Clusters](#page-6-4) in vehicle [\[SWS\\_VUCM\\_01103\]](#page-20-1) Inform [Backend](#page-6-3) of needed [Software Packages](#page-6-6) for an update

[\[SWS\\_VUCM\\_01114\]](#page-49-4) Definition of ImplementationDataType SafetyConditionType

[\[SWS\\_VUCM\\_01117\]](#page-21-2) V-UCM [VehicleConditionCollection](#page-58-4) field

[\[SWS\\_VUCM\\_01120\]](#page-22-1) Provide [Software Packages](#page-6-6) general information

[\[SWS\\_VUCM\\_01124\]](#page-26-4) Supported protocols by [D-PDU API](#page-6-16) implementation

[\[SWS\\_VUCM\\_01135\]](#page-22-2) Get Software Clusters descriptions from a vehicle [\[SWS\\_VUCM\\_01138\]](#page-50-4) Definition of ImplementationDataType SafetyStateType [\[SWS\\_VUCM\\_01139\]](#page-22-4) [V-UCM](#page-6-1) configured behavior when vehicle safety is not met [\[SWS\\_VUCM\\_01177\]](#page-48-3) Definition of ImplementationDataType CampaignStateType [\[SWS\\_VUCM\\_01178\]](#page-49-3) Definition of ImplementationDataType TransferStateType

[\[SWS\\_VUCM\\_01207\]](#page-33-3) Trigger on [kSoftwarePackage\\_Transferring](#page-48-6) state

[\[SWS\\_VUCM\\_01201\]](#page-32-4) Sequential orchestration of campaigns

[\[SWS\\_VUCM\\_01205\]](#page-14-5) [V-UCM](#page-6-1) internal state persistency

[\[SWS\\_VUCM\\_01209\]](#page-33-4) Trigger on [kProcessing](#page-48-7) state

[\[SWS\\_VUCM\\_01203\]](#page-32-2) CampaignState field

[\[SWS\\_VUCM\\_01204\]](#page-32-1) Initial state

[\[SWS\\_VUCM\\_01122\]](#page-26-2) Supported physical layers by [D-PDU API](#page-6-16) implementation [\[SWS\\_VUCM\\_01123\]](#page-26-3) Supported application layers by [D-PDU API](#page-6-16) implementation

PDU\_IOCTL\_STOP\_MSG\_FILTER)

**Number Heading**

[\[SWS\\_VUCM\\_01003\]](#page-16-4) [V-UCM](#page-6-1) checks states of [UCM](#page-6-10)s

[\[SWS\\_VUCM\\_01016\]](#page-17-5) Invalid Package Manifest [\[SWS\\_VUCM\\_01017\]](#page-17-6) RequestedPackage field

[\[SWS\\_VUCM\\_01019\]](#page-14-6) [V-UCM](#page-6-1) initialization

[\[SWS\\_VUCM\\_01005\]](#page-16-3) [V-UCM](#page-6-1) is discovering [UCM](#page-6-10)s in vehicle

[\[SWS\\_VUCM\\_01013\]](#page-17-2) Too big block size received by [V-UCM](#page-6-1) [\[SWS\\_VUCM\\_01014\]](#page-17-7) Packages transferring sequence [\[SWS\\_VUCM\\_01015\]](#page-17-4) Invalid Vehicle Package manifest

[\[SWS\\_VUCM\\_01020\]](#page-18-3) Retry Strategy for BlockInconsistent

[\[SWS\\_VUCM\\_01105\]](#page-21-3) Interaction of [V-UCM](#page-6-1) with Vehicle Driver [\[SWS\\_VUCM\\_01109\]](#page-22-3) [V-UCM](#page-6-1) provides a safety interface

[\[SWS\\_VUCM\\_01118\]](#page-21-4) V-UCM waiting for vehicle driver approval [\[SWS\\_VUCM\\_01119\]](#page-20-2) Report information of [Software Packages](#page-6-6)

[\[SWS\\_VUCM\\_01131\]](#page-28-0) PDUIoCtl(PDU\_IOCTL\_RESET)

[\[SWS\\_VUCM\\_01132\]](#page-28-1)

[\[SWS\\_VUCM\\_01011\]](#page-17-1) [TransferVehiclePackage](#page-57-0) InsufficientMemory

[\[SWS\\_VUCM\\_01018\]](#page-17-3) [TransferVehiclePackage](#page-57-0) [kBusyWithCampaign](#page-64-2)

Management

4

Transition from [kIdle](#page-48-10) state to [kVehiclePackageTransferring](#page-48-5) and

Transition from [kVehiclePackageTransferring](#page-48-5) state and

Transition from [kVehiclePackageTransferring](#page-48-5) state to

Transition from [kSoftwarePackage\\_Transferring](#page-48-6) state and

Transition from [kSoftwarePackage\\_Transferring](#page-48-6) state and [kTransferring](#page-49-6) state to [kProcessing](#page-48-7) state and [kUpdating](#page-49-10) state

Transition from [kProcessing](#page-48-7) state and [kUpdating](#page-49-10) state to [kCancelling](#page-48-4)

Transition from [kActivating](#page-48-8) state and [kUpdating](#page-49-10) state to [kCancelling](#page-48-4)

Transition from [kVehicleChecking](#page-48-9) state and [kUpdating](#page-49-10) state to [kIdle](#page-48-10)

Transition from [kVehicleChecking](#page-48-9) state and [kUpdating](#page-49-10) state to

[kTransferring](#page-49-6) state to [kCancelling](#page-48-4) state

[kSoftwarePackage\\_Transferring](#page-48-6) state

[kTransferring](#page-49-6) state to [kCancelling](#page-48-4) state

[\[SWS\\_VUCM\\_01234\]](#page-35-1) Transition from [kProcessing](#page-48-7) state to [kActivating](#page-48-8) state

[\[SWS\\_VUCM\\_01240\]](#page-35-4) Transition from [kActivating](#page-48-8) state to [kVehicleChecking](#page-48-9) state

5

118 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

**Number Heading**

[\[SWS\\_VUCM\\_01220\]](#page-34-1)

[\[SWS\\_VUCM\\_01221\]](#page-34-2)

[\[SWS\\_VUCM\\_01222\]](#page-34-3)

[\[SWS\\_VUCM\\_01227\]](#page-34-4)

[\[SWS\\_VUCM\\_01228\]](#page-34-5)

[\[SWS\\_VUCM\\_01236\]](#page-35-2)

[\[SWS\\_VUCM\\_01239\]](#page-35-3)

[\[SWS\\_VUCM\\_01241\]](#page-35-5)

[\[SWS\\_VUCM\\_01242\]](#page-35-6)

[\[SWS\\_VUCM\\_01212\]](#page-33-5) Trigger on [kActivating](#page-48-8) state

[\[SWS\\_VUCM\\_01215\]](#page-33-7) Trigger on [kCancelling](#page-48-4) state [\[SWS\\_VUCM\\_01216\]](#page-33-8) Final action on [kCancelling](#page-48-4) state

[\[SWS\\_VUCM\\_01217\]](#page-33-9) Monitoring of [UCM](#page-6-10)s

[\[SWS\\_VUCM\\_01214\]](#page-33-6) Final action on [kVehicleChecking](#page-48-9) state

[\[SWS\\_VUCM\\_01218\]](#page-33-1) Transition from [kIdle](#page-48-10) state to [kSyncing](#page-48-11) state [\[SWS\\_VUCM\\_01219\]](#page-34-0) Transition from [kSyncing](#page-48-11) state to [kIdle](#page-48-10) state

[kTransferring](#page-49-6) states

[\[SWS\\_VUCM\\_01229\]](#page-35-0) SafetyConditions while processing stream

[kCancelling](#page-48-4) state

[\[SWS\\_VUCM\\_01246\]](#page-36-3) Unreachable UCM during update campaign

[\[SWS\\_VUCM\\_01266\]](#page-37-3) Subordinate Not Available On The Network [\[SWS\\_VUCM\\_01267\]](#page-37-4) Vehicle State Manager Communication Error [\[SWS\\_VUCM\\_01268\]](#page-38-1) Vehicle Driver Interface Communication Error

[\[SWS\\_VUCM\\_01243\]](#page-36-1) Transition from [kCancelling](#page-48-4) state to [kIdle](#page-48-10) state [\[SWS\\_VUCM\\_01244\]](#page-36-2) Cancellation of an update campaign shall be possible

state

state

state

[\[SWS\\_VUCM\\_01247\]](#page-37-1) Method to read History Report [\[SWS\\_VUCM\\_01248\]](#page-37-2) Content of History Report

[\[SWS\\_VUCM\\_01269\]](#page-38-2) Campaign cancellation history

[\[SWS\\_VUCM\\_01272\]](#page-23-0) [VehicleCheck](#page-62-3) call not permitted

[\[SWS\\_VUCM\\_01270\]](#page-36-4) New campaign disabling [\[SWS\\_VUCM\\_01271\]](#page-36-5) New campaign enabling

[\[SWS\\_VUCM\\_01265\]](#page-32-3) TransferState field

Management

4

**Number Heading**

[\[SWS\\_VUCM\\_01278\]](#page-23-6)

none

none

[\[SWS\\_VUCM\\_01273\]](#page-37-6) [CancelCampaign](#page-53-3) [kCancelFailed](#page-64-10) error

[State Manager](#page-6-8)

[\[SWS\\_VUCM\\_01302\]](#page-39-3) [Vehicle Package](#page-6-5) authentication failure [\[SWS\\_VUCM\\_01303\]](#page-39-1) Dependencies between [Software Clusters](#page-6-4)

[\[SWS\\_VUCM\\_01306\]](#page-40-3) [TransferExit](#page-56-1) Invalid package manifest [\[SWS\\_VUCM\\_01307\]](#page-40-4) [Vehicle Package](#page-6-5) format not supported

[\[SWS\\_VUCM\\_01279\]](#page-37-5) Keep history of Driver notification during campaign

[\[SWS\\_VUCM\\_01275\]](#page-23-5) Safety conditions during activation

[\[SWS\\_VUCM\\_01280\]](#page-36-7) Maximum campaign duration

[\[SWS\\_VUCM\\_01305\]](#page-40-2) [Vehicle Package](#page-6-5) format

[\[SWS\\_VUCM\\_01311\]](#page-39-0) Semantic versionning

<span id="page-118-0"></span>**G.1.2 Changed Specification Items in R23-11**

<span id="page-118-1"></span>**G.1.3 Deleted Specification Items in R23-11**

[\[SWS\\_VUCM\\_01301\]](#page-39-2) [Vehicle Package](#page-6-5) authentication

[\[SWS\\_VUCM\\_01274\]](#page-37-7) [CancelCampaign](#page-53-3) [kOperationNotPermitted](#page-64-9) error

[\[SWS\\_VUCM\\_01276\]](#page-35-7) Transition from [kRollingBackFailed](#page-48-12) state to [kIdle](#page-48-10) state

[\[SWS\\_VUCM\\_01277\]](#page-36-6) Transition from [kCancelling](#page-48-4) state to [kRollingBackFailed](#page-48-12) state

[\[SWS\\_VUCM\\_01308\]](#page-40-5) Check Vehicle Package version compatibility against V-UCM version [\[SWS\\_VUCM\\_01309\]](#page-49-5) Definition of ImplementationDataType VehicleConditionCollectionType

**Table G.1: Added Specification Items in R23-11**

119 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[\[SWS\\_VUCM\\_01310\]](#page-50-5) Definition of ImplementationDataType VehicleConditionType

[V-UCM](#page-6-1) behaviour in case a safety condition is not supported by [Vehicle](#page-6-8)

Management

<span id="page-119-0"></span>**G.1.4 Added Constraints in R23-11**

**Number Heading**

<span id="page-119-1"></span>**G.1.5 Changed Constraints in R23-11**

<span id="page-119-2"></span>**G.1.6 Deleted Constraints in R23-11**

none

none

[\[SWS\\_VUCM\\_CONSTR\\_00005\]](#page-23-1) Safety state change

[\[SWS\\_VUCM\\_CONSTR\\_00009\]](#page-23-3) Safety condition change

[\[SWS\\_VUCM\\_CONSTR\\_00003\]](#page-21-1) Exclusive use of Vehicle Driver Interface

[\[SWS\\_VUCM\\_CONSTR\\_00006\]](#page-23-2) Exclusive use of Vehicle State Manager

[\[SWS\\_VUCM\\_CONSTR\\_00011\]](#page-24-2) Flashing Adapter provided interface [\[SWS\\_VUCM\\_CONSTR\\_00013\]](#page-40-1) Confidential information protection [\[SWS\\_VUCM\\_CONSTR\\_00015\]](#page-23-4) Trigger on [kVehicleChecking](#page-48-9) state [\[SWS\\_VUCM\\_CONSTR\\_00016\]](#page-20-3) OTA Client use of RequestedPackage field [\[SWS\\_VUCM\\_CONSTR\\_00017\]](#page-21-5) Interaction of [V-UCM](#page-6-1) with Vehicle Driver

[\[SWS\\_VUCM\\_CONSTR\\_00018\]](#page-16-2) V-UCM uniqueness in vehicle

[\[SWS\\_VUCM\\_CONSTR\\_00004\]](#page-22-5) Unsupported safety by Vehicle driver interface

[\[SWS\\_VUCM\\_CONSTR\\_00007\]](#page-23-7) Unsupported safety conditions by Vehicle State Manager

**Table G.2: Added Constraints in R23-11**

120 of 120 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Management