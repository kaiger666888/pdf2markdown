and Configuration Management

• Refactored progress monitoring

and resume requirement

• Vehicle dependency handling

• VSM interface refactoring

document

• Adapted V-UCM to UCM new suspend

• Initial release from split of SWS UCM

**Document Title** Specification of Vehicle Update

**Document Change History**

1 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1090

Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

[7 Functional specification](#page-15-0) 16

[7.1 Functional cluster life-cycle](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.1 Startup](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.2 Shutdown](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2 Technical Overview](#page-15-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.3 V-UCM general behavior](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.4 UCM identification](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.5 V-UCM Software Packages transfer or streaming](#page-18-1) . . . . . . . . . . . . 19 [7.6 V-UCM retry strategy](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.7 Adaptive Applications interacting with V-UCM](#page-22-0) . . . . . . . . . . . . . . 23 [7.7.1 OTA Client](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.7.2 Vehicle Driver Interface](#page-25-0) . . . . . . . . . . . . . . . . . . . . . 26 [7.7.3 Vehicle State Manager](#page-27-0) . . . . . . . . . . . . . . . . . . . . . 28 [7.7.4 Flashing Adapter](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.7.5 UCM Diagnostic Application](#page-30-0) . . . . . . . . . . . . . . . . . . 31 [7.7.6 Non Adaptive Platform update](#page-32-0) . . . . . . . . . . . . . . . . . 33 [7.7.6.1 D-PDU API implementation support](#page-32-1) . . . . . . . . . 33 [7.7.6.2 Not required D-PDU API concepts](#page-33-0) . . . . . . . . . . 34 [7.7.6.3 Not required D-PDU API functions](#page-34-0) . . . . . . . . . . 35

[7.7.6.4 Classic platform update with V-UCM and diagnostic](#page-35-0)

[7.8 Status reporting](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.8.1 States](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.8.2 States Transitions](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.9 Campaign cancelling](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.10 Campaign Reporting](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.11 Content of Vehicle Package](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . 48

3 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[tool](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . 8 [3.2 Further applicable specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Known limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 Provided Interfaces](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2 Required Interfaces](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

Management

[7.12 Vehicle update security and confidentiality](#page-50-0) . . . . . . . . . . . . . . . . 51 [7.13 Reporting](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.13.1 Security Events](#page-50-2) . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.13.2 Log Messages](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.13.2.1 Standardized Logging](#page-51-1) . . . . . . . . . . . . . . . . . 52 [7.13.3 Violation Messages](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . 57 [7.13.4 Production Errors](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . 58

[8 API specification](#page-58-0) 59

[9 Service Interfaces](#page-59-0) 60

[10 Configuration](#page-94-0) 95

4 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[10.1 Default Values](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [10.2 Semantic Constraints](#page-94-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95

[9.1 Type definitions](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [9.1.1 CampaignHistoryType](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . 62 [9.1.2 CampaignHistoryVectorType](#page-62-0) . . . . . . . . . . . . . . . . . . 63 [9.1.3 CampaignResultType](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . 63 [9.1.4 VUCMResolutionVectorType](#page-63-0) . . . . . . . . . . . . . . . . . . 64 [9.1.5 VUCMResolutionType](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . 64 [9.1.6 UCMStepErrorVectorType](#page-64-0) . . . . . . . . . . . . . . . . . . . . 65 [9.1.7 UCMStepErrorType](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . 65 [9.1.8 SoftwarePackageStepType](#page-65-0) . . . . . . . . . . . . . . . . . . . 66 [9.1.9 UCMHistoryType](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . 66 [9.1.10 UCMHistoryVectorType](#page-66-0) . . . . . . . . . . . . . . . . . . . . . 67 [9.1.11 CampaignStateType](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . 67 [9.1.12 CampaignStateProgressInfoType](#page-67-0) . . . . . . . . . . . . . . . 68 [9.1.13 TransferStateType](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . 68 [9.1.14 SafetyConditionType](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . 69 [9.1.15 VehicleConditionCollectionType](#page-68-1) . . . . . . . . . . . . . . . . 69 [9.1.16 VehicleConditionType](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . 70 [9.1.17 SafetyStateType](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . 70 [9.1.18 SwNameVersionVectorType](#page-70-0) . . . . . . . . . . . . . . . . . . . 71 [9.1.19 VehicleUCMInfo](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . . . 71 [9.1.20 UCMIdentifiersAndVersionsType](#page-71-0) . . . . . . . . . . . . . . . . 72 [9.1.21 SwPackageDescType](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . 72 [9.1.22 SwPackageDescVectorType](#page-72-0) . . . . . . . . . . . . . . . . . . 73 [9.1.23 VehiclePackageDescriptionType](#page-72-1) . . . . . . . . . . . . . . . . 73 [9.2 Provided Service Interfaces](#page-72-2) . . . . . . . . . . . . . . . . . . . . . . . . 73 [9.2.1 Vehicle Package Management](#page-72-3) . . . . . . . . . . . . . . . . . 73 [9.2.2 Vehicle Driver Application Interface](#page-83-0) . . . . . . . . . . . . . . 84 [9.2.3 Vehicle State Manager](#page-89-0) . . . . . . . . . . . . . . . . . . . . . 90 [9.3 Required Interface](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [9.4 Application Errors](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [9.4.1 Application Error Domain](#page-92-2) . . . . . . . . . . . . . . . . . . . . 93 [9.4.1.1 UCMErrorDomain](#page-92-3) . . . . . . . . . . . . . . . . . . . 93

Management

[A Mentioned Manifest Elements](#page-95-0) 96

[B Platform Extension API \(normative\)](#page-102-0) 103

[C Interfaces to other Functional Clusters \(informative\)](#page-103-0) 104

[D Packages distribution within vehicle detailed sequence examples](#page-104-0) 105

[E Security Analysis of Installation and Update](#page-114-0) 115

[F Demonstrator Examples](#page-116-0) 117

[G Change history of AUTOSAR traceable items](#page-143-0) 144

[lease R23-11](#page-143-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 144 [G.1.1 Added Specification Items in R23-11](#page-143-2) . . . . . . . . . . . . . . 144 [G.1.2 Changed Specification Items in R23-11](#page-146-0) . . . . . . . . . . . . 147 [G.1.3 Deleted Specification Items in R23-11](#page-146-1) . . . . . . . . . . . . . 147 [G.1.4 Added Constraints in R23-11](#page-147-0) . . . . . . . . . . . . . . . . . . 148 [G.1.5 Changed Constraints in R23-11](#page-147-1) . . . . . . . . . . . . . . . . 148 [G.1.6 Deleted Constraints in R23-11](#page-147-2) . . . . . . . . . . . . . . . . . 148

[lease R24-11](#page-147-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148 [G.2.1 Added Specification Items in R24-11](#page-147-4) . . . . . . . . . . . . . . 148 [G.2.2 Changed Specification Items in R24-11](#page-149-0) . . . . . . . . . . . . 150 [G.2.3 Deleted Specification Items in R24-11](#page-150-0) . . . . . . . . . . . . . 151 [G.2.4 Added Constraints in R24-11](#page-151-0) . . . . . . . . . . . . . . . . . . 152 [G.2.5 Changed Constraints in R24-11](#page-151-1) . . . . . . . . . . . . . . . . 152 [G.2.6 Deleted Constraints in R24-11](#page-151-2) . . . . . . . . . . . . . . . . . 152

[G.1 Traceable item history of this document according to AUTOSAR Re-](#page-143-1)

[G.2 Traceable item history of this document according to AUTOSAR Re-](#page-147-3)

5 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[E.1 Securing Vehicle Package](#page-114-1) . . . . . . . . . . . . . . . . . . . . . . . . . 115 [E.2 Securing Calls to V-UCM](#page-114-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [E.3 Suppressing Call to V-UCM](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . 116 [E.4 Resource Starvation](#page-115-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 116

[C.1 Overview](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [C.2 Interface Tables](#page-103-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104

[D.1 Collect information of present Software Clusters in vehicle](#page-104-1) . . . . . . . 105 [D.2 Action computation](#page-104-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [D.2.1 Pull package from Backend into vehicle](#page-104-3) . . . . . . . . . . . . 105 [D.2.2 Push package from backend into vehicle](#page-105-0) . . . . . . . . . . . 106 [D.3 Packages transfer from backend into targeted UCM](#page-107-0) . . . . . . . . . . . 108 [D.4 Package processing](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [D.5 Package activation](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [D.6 Package rollback](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [D.7 Campaign reporting](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114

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

6 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

dependency check verification method proving that all configured dependencies in

**Table 2.1: Acronyms and Abbreviations**

Below acronyms and abbreviations relevant for this document are included in the AU-TOSAR TR Glossary. This is to avoid duplicate definition of the technical term. And to

**Table 2.2: Reference to Technical Terms**

<span id="page-6-8"></span>7 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

the artefact content

paign in a vehicle (former name was UCM Master)

nication with Vehicle Driver Human to Machine Interface

vehicle will be fulfilled before transfer of Software Packages.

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

8 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Management

<span id="page-8-0"></span>**4 Constraints and assumptions**

<span id="page-8-2"></span>**4.2 Applicability to car domains**

9 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

+ GetRateDeviation()

daemon-based

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

<span id="page-9-3"></span>daemon-based

**other Functional Clusters**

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

10 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

«aapAPI,aapPortInterface» FileStorage

«use» «aapRequiredPort»

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

> «aapFunctionalCluster» Persistency

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetCurrentValueSize() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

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

11 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

«aapProvidedPort» «aapProvidedPort»

Update and Configuration Management

daemon-based

Vehicle Update and Configuration Management daemon-based

«aapAccessControlled, aapServiceField»

«aapAccessControlled, aapServiceMethod»

+ CurrentStatus

+ Activate() + Cancel() + DeleteTransfer() + Finish() + GetHistory() + GetId() + GetProgress() + GetSwClusterChangeInfo() + GetSwClusterInfo() + GetSwClusterManifestInfo() + GetSwPackages() + ProcessSwPackage() + RegisterSoftwarePackage() + RevertProcessedSwPackages()

+ Rollback() + TransferData() + TransferExit() + TransferStart()

**Update and Configuration Management**

Flashing Adapter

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

Configuration Management.

inside Vehicle Update and Configuration Management to report their execution state to Execution

shall use this interface to log standardized messages.

shall use this interface to get latest timestamp.

Configuration Management instances and e.g., applications implementing the same interface located within the vehicle that act as an adapter to install software packages on third-party systems. Vehicle Update and Configuration Management is able to differentiate between the service instances by matching the result of GetId with an ID provided in a Software Package.

ExecutionClient This interface shall be used by the daemon process(es)

Management.

PackageManagement This interface is used to control different Update and

Figure [5.3](#page-10-1) shows the interfaces required by Vehicle Update and Configura-

Cryptography CryptoStack This interface may be used e.g., to verify the integrity and

Log and Trace Logger Vehicle Update and Configuration Management

Persistency KeyValueStorage Used to store the internal state of Vehicle Update and

Time Synchronization SynchronizedTimeBaseConsumer Vehicle Update and Configuration Management

**Table 5.2: Interfaces required from other Functional Clusters**

12 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Persistency FileStorage Used to store files of received vehicle packages.

tion Management from Update and Configuration Management.

*Functional Cluster Interface Purpose*

Execution Management

Update and Configuration Management

Management

[\[SWS\\_VUCM\\_01011\]](#page-18-2)

[\[SWS\\_VUCM\\_00181\]](#page-73-0) [\[SWS\\_VUCM\\_00182\]](#page-84-0) [\[SWS\\_VUCM\\_00268\]](#page-71-2) [\[SWS\\_VUCM\\_00269\]](#page-72-4) [\[SWS\\_VUCM\\_01101\]](#page-23-0) [\[SWS\\_VUCM\\_01103\]](#page-23-1) [\[SWS\\_VUCM\\_01120\]](#page-27-1) [\[SWS\\_VUCM\\_01135\]](#page-27-2) [\[SWS\\_VUCM\\_01140\]](#page-72-5) [\[SWS\\_VUCM\\_01150\]](#page-88-0) [\[SWS\\_VUCM\\_01151\]](#page-88-1) [\[SWS\\_VUCM\\_01152\]](#page-89-1) [\[SWS\\_VUCM\\_01168\]](#page-77-0) [\[SWS\\_VUCM\\_01169\]](#page-78-0) [\[SWS\\_VUCM\\_01170\]](#page-78-1) [\[SWS\\_VUCM\\_01171\]](#page-79-0) [\[SWS\\_VUCM\\_01218\]](#page-41-1) [\[SWS\\_VUCM\\_01311\]](#page-49-0)

[\[SWS\\_VUCM\\_00181\]](#page-73-0) [\[SWS\\_VUCM\\_00182\]](#page-84-0) [\[SWS\\_VUCM\\_00251\]](#page-61-1) [\[SWS\\_VUCM\\_00252\]](#page-62-2) [\[SWS\\_VUCM\\_00253\]](#page-64-2) [\[SWS\\_VUCM\\_00254\]](#page-66-2) [\[SWS\\_VUCM\\_00255\]](#page-65-2) [\[SWS\\_VUCM\\_00256\]](#page-63-2) [\[SWS\\_VUCM\\_00290\]](#page-65-3) [\[SWS\\_VUCM\\_00291\]](#page-64-3) [\[SWS\\_VUCM\\_00296\]](#page-62-3) [\[SWS\\_VUCM\\_00304\]](#page-63-3) [\[SWS\\_VUCM\\_01034\]](#page-21-0) [\[SWS\\_VUCM\\_01149\]](#page-87-0) [\[SWS\\_VUCM\\_01167\]](#page-77-1) [\[SWS\\_VUCM\\_01247\]](#page-46-0) [\[SWS\\_VUCM\\_01248\]](#page-46-1) [\[SWS\\_VUCM\\_01266\]](#page-46-2) [\[SWS\\_VUCM\\_01267\]](#page-46-3) [\[SWS\\_VUCM\\_01268\]](#page-46-4) [\[SWS\\_VUCM\\_01269\]](#page-47-1) [\[SWS\\_VUCM\\_01279\]](#page-46-5)

[\[SWS\\_VUCM\\_00178\]](#page-73-1) [\[SWS\\_VUCM\\_00181\]](#page-73-0) [\[SWS\\_VUCM\\_00183\]](#page-90-0) [\[SWS\\_VUCM\\_00210\]](#page-40-0) [\[SWS\\_VUCM\\_00297\]](#page-21-1) [\[SWS\\_VUCM\\_00298\]](#page-21-2) [\[SWS\\_VUCM\\_00307\]](#page-70-2) [\[SWS\\_VUCM\\_00308\]](#page-71-3) [\[SWS\\_VUCM\\_01013\]](#page-19-0) [\[SWS\\_VUCM\\_01018\]](#page-19-1) [\[SWS\\_VUCM\\_01020\]](#page-21-3) [\[SWS\\_VUCM\\_01021\]](#page-92-4) [\[SWS\\_VUCM\\_01022\]](#page-67-2) [\[SWS\\_VUCM\\_01033\]](#page-20-1) [\[SWS\\_VUCM\\_01119\]](#page-24-0) [\[SWS\\_VUCM\\_01122\]](#page-32-2) [\[SWS\\_VUCM\\_01123\]](#page-32-3) [\[SWS\\_VUCM\\_01124\]](#page-33-1) [\[SWS\\_VUCM\\_01131\]](#page-34-1) [\[SWS\\_VUCM\\_01132\]](#page-34-2) [\[SWS\\_VUCM\\_01143\]](#page-85-0) [\[SWS\\_VUCM\\_01145\]](#page-85-1) [\[SWS\\_VUCM\\_01146\]](#page-86-0) [\[SWS\\_VUCM\\_01156\]](#page-74-0) [\[SWS\\_VUCM\\_01157\]](#page-74-1) [\[SWS\\_VUCM\\_01160\]](#page-75-0) [\[SWS\\_VUCM\\_01161\]](#page-76-0) [\[SWS\\_VUCM\\_01172\]](#page-90-1) [\[SWS\\_VUCM\\_01175\]](#page-24-1) [\[SWS\\_VUCM\\_01177\]](#page-66-3) [\[SWS\\_VUCM\\_01178\]](#page-67-3) [\[SWS\\_VUCM\\_01204\]](#page-39-1) [\[SWS\\_VUCM\\_01205\]](#page-15-5) [\[SWS\\_VUCM\\_01207\]](#page-39-2) [\[SWS\\_VUCM\\_01209\]](#page-40-1) [\[SWS\\_VUCM\\_01212\]](#page-40-2) [\[SWS\\_VUCM\\_01214\]](#page-40-3) [\[SWS\\_VUCM\\_01215\]](#page-40-4) [\[SWS\\_VUCM\\_01216\]](#page-40-5) [\[SWS\\_VUCM\\_01217\]](#page-41-2) [\[SWS\\_VUCM\\_01218\]](#page-41-1) [\[SWS\\_VUCM\\_01219\]](#page-41-3) [\[SWS\\_VUCM\\_01220\]](#page-41-4) [\[SWS\\_VUCM\\_01221\]](#page-41-5) [\[SWS\\_VUCM\\_01222\]](#page-41-6) [\[SWS\\_VUCM\\_01227\]](#page-42-0) [\[SWS\\_VUCM\\_01228\]](#page-42-1) [\[SWS\\_VUCM\\_01229\]](#page-42-2) [\[SWS\\_VUCM\\_01234\]](#page-42-3) [\[SWS\\_VUCM\\_01236\]](#page-42-4) [\[SWS\\_VUCM\\_01239\]](#page-43-0) [\[SWS\\_VUCM\\_01240\]](#page-43-1) [\[SWS\\_VUCM\\_01241\]](#page-43-2) [\[SWS\\_VUCM\\_01242\]](#page-43-3) [\[SWS\\_VUCM\\_01243\]](#page-44-1) [\[SWS\\_VUCM\\_01244\]](#page-44-2) 5

[\[SWS\\_VUCM\\_CONSTR\\_00013\]](#page-50-3)

[\[SWS\\_VUCM\\_01283\]](#page-47-2)

The following tables reference the requirements specified in [\[4\]](#page-7-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

resources to receive, process and store the Software Package and

information of a complete vehicle

update in a vehicle across multiple Electronic Control Units

5

13 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-2"></span>**[RS\_UCM\_00013]** UCM shall check that it has enough

<span id="page-12-4"></span>**[RS\_VUCM\_00033]** V-UCM shall support reporting version

<span id="page-12-3"></span>**[RS\_VUCM\_00034]** V-UCM shall record all V-UCM's action history

<span id="page-12-1"></span>**[RS\_VUCM\_00035]** V-UCM shall coordinate software

associated data

Management

[\[SWS\\_VUCM\\_01305\]](#page-49-2)

[\[SWS\\_VUCM\\_CONSTR\\_00003\]](#page-26-0) [\[SWS\\_VUCM\\_CONSTR\\_00005\]](#page-28-1) [\[SWS\\_VUCM\\_CONSTR\\_00006\]](#page-29-1) [\[SWS\\_VUCM\\_CONSTR\\_00009\]](#page-28-2) [\[SWS\\_VUCM\\_CONSTR\\_00011\]](#page-30-1) [\[SWS\\_VUCM\\_CONSTR\\_00015\]](#page-28-3) [\[SWS\\_VUCM\\_CONSTR\\_00018\]](#page-17-1)

[\[SWS\\_VUCM\\_01005\]](#page-18-3) [\[SWS\\_VUCM\\_01015\]](#page-19-2) [\[SWS\\_VUCM\\_01016\]](#page-19-3) [\[SWS\\_VUCM\\_01021\]](#page-92-4) [\[SWS\\_VUCM\\_01033\]](#page-20-1) [\[SWS\\_VUCM\\_01034\]](#page-21-0) [\[SWS\\_VUCM\\_01143\]](#page-85-0) [\[SWS\\_VUCM\\_01156\]](#page-74-0) [\[SWS\\_VUCM\\_01157\]](#page-74-1) [\[SWS\\_VUCM\\_01172\]](#page-90-1)

[\[SWS\\_VUCM\\_00177\]](#page-70-3) [\[SWS\\_VUCM\\_00179\]](#page-89-2) [\[SWS\\_VUCM\\_00183\]](#page-90-0) [\[SWS\\_VUCM\\_00297\]](#page-21-1) [\[SWS\\_VUCM\\_00298\]](#page-21-2) [\[SWS\\_VUCM\\_01109\]](#page-27-3) [\[SWS\\_VUCM\\_01114\]](#page-68-2) [\[SWS\\_VUCM\\_01117\]](#page-25-1) [\[SWS\\_VUCM\\_01138\]](#page-69-2) [\[SWS\\_VUCM\\_01139\]](#page-27-4) [\[SWS\\_VUCM\\_01141\]](#page-26-1) [\[SWS\\_VUCM\\_01145\]](#page-85-1) [\[SWS\\_VUCM\\_01146\]](#page-86-0) [\[SWS\\_VUCM\\_01160\]](#page-75-0) [\[SWS\\_VUCM\\_01161\]](#page-76-0) [\[SWS\\_VUCM\\_01174\]](#page-91-0) [\[SWS\\_VUCM\\_01179\]](#page-92-5) [\[SWS\\_VUCM\\_01222\]](#page-41-6) [\[SWS\\_VUCM\\_01228\]](#page-42-1) [\[SWS\\_VUCM\\_01229\]](#page-42-2) [\[SWS\\_VUCM\\_01234\]](#page-42-3) [\[SWS\\_VUCM\\_01240\]](#page-43-1) [\[SWS\\_VUCM\\_01244\]](#page-44-2) [\[SWS\\_VUCM\\_01246\]](#page-44-3) [\[SWS\\_VUCM\\_01275\]](#page-29-2) [\[SWS\\_VUCM\\_01278\]](#page-29-3) [\[SWS\\_VUCM\\_01309\]](#page-68-3) [\[SWS\\_VUCM\\_01310\]](#page-69-3)

[\[SWS\\_VUCM\\_CONSTR\\_00003\]](#page-26-0) [\[SWS\\_VUCM\\_CONSTR\\_00004\]](#page-26-2) [\[SWS\\_VUCM\\_CONSTR\\_00005\]](#page-28-1) [\[SWS\\_VUCM\\_CONSTR\\_00006\]](#page-29-1) [\[SWS\\_VUCM\\_CONSTR\\_00007\]](#page-29-4) [\[SWS\\_VUCM\\_CONSTR\\_00009\]](#page-28-2) [\[SWS\\_VUCM\\_CONSTR\\_00018\]](#page-17-1) [\[SWS\\_VUCM\\_CONSTR\\_00019\]](#page-28-4)

[\[SWS\\_VUCM\\_CONSTR\\_00017\]](#page-25-3)

[\[SWS\\_VUCM\\_01306\]](#page-50-4)

[\[SWS\\_VUCM\\_01265\]](#page-39-4)

[\[SWS\\_VUCM\\_CONSTR\\_00016\]](#page-24-3)

[\[SWS\\_VUCM\\_01105\]](#page-25-2) [\[SWS\\_VUCM\\_01117\]](#page-25-1) [\[SWS\\_VUCM\\_01118\]](#page-26-3) [\[SWS\\_VUCM\\_01120\]](#page-27-1) [\[SWS\\_VUCM\\_01135\]](#page-27-2) [\[SWS\\_VUCM\\_01142\]](#page-84-1) [\[SWS\\_VUCM\\_01144\]](#page-85-2) [\[SWS\\_VUCM\\_01147\]](#page-86-1) [\[SWS\\_VUCM\\_01148\]](#page-87-1) [\[SWS\\_VUCM\\_01159\]](#page-75-1) [\[SWS\\_VUCM\\_01173\]](#page-91-1) [\[SWS\\_VUCM\\_01222\]](#page-41-6) [\[SWS\\_VUCM\\_01228\]](#page-42-1) [\[SWS\\_VUCM\\_01234\]](#page-42-3)

[\[SWS\\_VUCM\\_00136\]](#page-93-0) [\[SWS\\_VUCM\\_00181\]](#page-73-0) [\[SWS\\_VUCM\\_01176\]](#page-24-2) [\[SWS\\_VUCM\\_01221\]](#page-41-5) [\[SWS\\_VUCM\\_01301\]](#page-48-0) [\[SWS\\_VUCM\\_01302\]](#page-49-3)

[\[SWS\\_VUCM\\_00181\]](#page-73-0) [\[SWS\\_VUCM\\_01017\]](#page-19-4) [\[SWS\\_VUCM\\_01022\]](#page-67-2) [\[SWS\\_VUCM\\_01143\]](#page-85-0) [\[SWS\\_VUCM\\_01156\]](#page-74-0) [\[SWS\\_VUCM\\_01157\]](#page-74-1) [\[SWS\\_VUCM\\_01169\]](#page-78-0) [\[SWS\\_VUCM\\_01172\]](#page-90-1) [\[SWS\\_VUCM\\_01177\]](#page-66-3) [\[SWS\\_VUCM\\_01178\]](#page-67-3) [\[SWS\\_VUCM\\_01203\]](#page-39-3) [\[SWS\\_VUCM\\_01205\]](#page-15-5)

4 [\[SWS\\_VUCM\\_01246\]](#page-44-3) [\[SWS\\_VUCM\\_01270\]](#page-45-1) [\[SWS\\_VUCM\\_01271\]](#page-45-2) [\[SWS\\_VUCM\\_01272\]](#page-28-0) [\[SWS\\_VUCM\\_01273\]](#page-45-3) [\[SWS\\_VUCM\\_01274\]](#page-45-4) [\[SWS\\_VUCM\\_01276\]](#page-43-4) [\[SWS\\_VUCM\\_01277\]](#page-44-4) [\[SWS\\_VUCM\\_01283\]](#page-47-2) [\[SWS\\_VUCM\\_01303\]](#page-49-1)

4

**Requirement Description Satisfied by**

communication services for interacting with UCMs

perform any modification to the

<span id="page-13-4"></span>**[RS\_VUCM\_00038]** V-UCM shall interact with driver [\[SWS\\_VUCM\\_00180\]](#page-83-1) [\[SWS\\_VUCM\\_00182\]](#page-84-0)

5

14 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-13-2"></span>**[RS\_VUCM\_00036]** V-UCM shall use platform

<span id="page-13-1"></span>**[RS\_VUCM\_00037]** V-UCM shall ensure it is safe to

vehicle

<span id="page-13-3"></span>**[RS\_VUCM\_00039]** V-UCM shall prevent processing of

<span id="page-13-0"></span>**[RS\_VUCM\_00042]** V-UCM shall provide an interface to

compromised Vehicle Packages

read the state of an update campaign

Management

[\[SWS\\_VUCM\\_00136\]](#page-93-0) [\[SWS\\_VUCM\\_00179\]](#page-89-2) [\[SWS\\_VUCM\\_00180\]](#page-83-1) [\[SWS\\_VUCM\\_00181\]](#page-73-0) [\[SWS\\_VUCM\\_00182\]](#page-84-0) [\[SWS\\_VUCM\\_00210\]](#page-40-0) [\[SWS\\_VUCM\\_01003\]](#page-17-2) [\[SWS\\_VUCM\\_01014\]](#page-19-5) [\[SWS\\_VUCM\\_01015\]](#page-19-2) [\[SWS\\_VUCM\\_01016\]](#page-19-3) [\[SWS\\_VUCM\\_01021\]](#page-92-4) [\[SWS\\_VUCM\\_01023\]](#page-17-3) [\[SWS\\_VUCM\\_01142\]](#page-84-1) [\[SWS\\_VUCM\\_01143\]](#page-85-0) [\[SWS\\_VUCM\\_01144\]](#page-85-2) [\[SWS\\_VUCM\\_01145\]](#page-85-1) [\[SWS\\_VUCM\\_01146\]](#page-86-0) [\[SWS\\_VUCM\\_01147\]](#page-86-1) [\[SWS\\_VUCM\\_01148\]](#page-87-1) [\[SWS\\_VUCM\\_01156\]](#page-74-0) [\[SWS\\_VUCM\\_01157\]](#page-74-1) [\[SWS\\_VUCM\\_01158\]](#page-74-2) [\[SWS\\_VUCM\\_01159\]](#page-75-1) [\[SWS\\_VUCM\\_01160\]](#page-75-0) [\[SWS\\_VUCM\\_01161\]](#page-76-0) [\[SWS\\_VUCM\\_01162\]](#page-76-1) [\[SWS\\_VUCM\\_01163\]](#page-79-1) [\[SWS\\_VUCM\\_01164\]](#page-81-0) [\[SWS\\_VUCM\\_01165\]](#page-82-0) [\[SWS\\_VUCM\\_01166\]](#page-82-1) [\[SWS\\_VUCM\\_01172\]](#page-90-1) [\[SWS\\_VUCM\\_01173\]](#page-91-1) [\[SWS\\_VUCM\\_01174\]](#page-91-0) [\[SWS\\_VUCM\\_01180\]](#page-25-4) [\[SWS\\_VUCM\\_01201\]](#page-38-0) [\[SWS\\_VUCM\\_01207\]](#page-39-2) [\[SWS\\_VUCM\\_01209\]](#page-40-1) [\[SWS\\_VUCM\\_01212\]](#page-40-2) [\[SWS\\_VUCM\\_01228\]](#page-42-1) [\[SWS\\_VUCM\\_01275\]](#page-29-2) [\[SWS\\_VUCM\\_01280\]](#page-45-5) [\[SWS\\_VUCM\\_01282\]](#page-43-5) [\[SWS\\_VUCM\\_01301\]](#page-48-0) [\[SWS\\_VUCM\\_01302\]](#page-49-3) [\[SWS\\_VUCM\\_01303\]](#page-49-1) [\[SWS\\_VUCM\\_01305\]](#page-49-2) [\[SWS\\_VUCM\\_01306\]](#page-50-4) [\[SWS\\_VUCM\\_01307\]](#page-50-5)

[\[SWS\\_VUCM\\_01308\]](#page-50-6)

[\[SWS\\_VUCM\\_CONSTR\\_00018\]](#page-17-1)

[\[SWS\\_VUCM\\_01024\]](#page-53-0) [\[SWS\\_VUCM\\_01025\]](#page-52-0) [\[SWS\\_VUCM\\_01026\]](#page-55-0) [\[SWS\\_VUCM\\_01027\]](#page-55-1) [\[SWS\\_VUCM\\_01028\]](#page-56-1) [\[SWS\\_VUCM\\_01029\]](#page-54-0) [\[SWS\\_VUCM\\_01030\]](#page-56-2) [\[SWS\\_VUCM\\_01031\]](#page-53-1) [\[SWS\\_VUCM\\_01032\]](#page-54-1) [\[SWS\\_VUCM\\_01312\]](#page-51-2) [\[SWS\\_VUCM\\_01313\]](#page-51-3) [\[SWS\\_VUCM\\_01314\]](#page-51-4) [\[SWS\\_VUCM\\_01315\]](#page-51-5) [\[SWS\\_VUCM\\_01316\]](#page-51-6) [\[SWS\\_VUCM\\_01317\]](#page-52-1) [\[SWS\\_VUCM\\_01318\]](#page-52-2) [\[SWS\\_VUCM\\_01319\]](#page-52-3) [\[SWS\\_VUCM\\_01320\]](#page-52-4)

4

**Table 6.1: Requirements Tracing**

15 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

**Requirement Description Satisfied by**

update campaign according to the Vehicle Package's Manifest

<span id="page-14-0"></span>**[RS\_VUCM\_00046]** V-UCM initialization [\[SWS\\_VUCM\\_01019\]](#page-15-6)

<span id="page-14-2"></span>**[RS\_VUCM\_00047]** UCM shall support standardized trace points

<span id="page-14-1"></span>**[RS\_VUCM\_00043]** V-UCM shall orchestrate a software

Management

<span id="page-15-0"></span>**7 Functional specification**

<span id="page-15-1"></span>**7.1 Functional cluster life-cycle**

<span id="page-15-6"></span>**[SWS\_VUCM\_01019] [V-UCM](#page-6-1) initialization** *Upstream requirements:* [RS\\_VUCM\\_00046](#page-14-0)

No specific requirements for [V-UCM](#page-6-1)'s shutdown

and then report kRunning state.c

<span id="page-15-4"></span>**7.2 Technical Overview**

intended or unintended reboot.c

<span id="page-15-2"></span>**7.1.1 Startup**

<span id="page-15-3"></span>**7.1.2 Shutdown**

<span id="page-15-5"></span>**[SWS\_VUCM\_01205] [V-UCM](#page-6-1) internal state persistency** *Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00042](#page-13-0)

The concrete initialization tasks are implementation specific.

d[V-UCM](#page-6-1) shall persist its state to be able to resume on-going update campaign after an

d[V-UCM](#page-6-1) shall offer its services only after its internal initialization has been completed,

This requirement prevents calling [V-UCM](#page-6-1) API while internal initialization is on-going.

[V-UCM](#page-6-1) objective is to provide a standard Adaptive Autosar solution to safely and se-

[V-UCM](#page-6-1) receives packages from [Backend](#page-6-3) or Diagnostic tool (through Diagnostic Application), parses and interprets the [Vehicle Package](#page-6-5), transfers or streams [Software](#page-6-6) [Packages](#page-6-6) to suitable targets ([UCM](#page-6-10) or Flashing Adapter) and orchestrates the processing, activations and eventual rollbacks. All these actions are what is called a campaign which [V-UCM](#page-6-1) is coordinating. The [UCM](#page-6-10) of the machines in the same network of a

16 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

curely update a complete vehicle Over The Air or by a Diagnostic Tester.

[V-UCM](#page-6-1), candidates target of a campaign, are referred to as [UCM](#page-6-10)s.

Management

<span id="page-16-0"></span>**Figure 7.1: Example of [V-UCM](#page-6-1) architecture overview within a vehicle**

The [V-UCM](#page-6-1) could be considered as a set of add-on features that could enrich any [UCM](#page-6-10) instance. Therefore, as per the [UCM](#page-6-10) APIs, the [V-UCM](#page-6-1) APIs are part of the [AUTOSAR](#page-6-2) [Adaptive Platform](#page-6-2) [Service](#page-6-11)s. [UCM](#page-6-10) and [V-UCM](#page-6-1) have separate service instances.

The [OTA Client](#page-6-12) establishes a communication between [Backend](#page-6-3) and [V-UCM](#page-6-1) so that they can exchange information of the installed [Software Clusters](#page-6-4) in the vehicle and the [Software Clusters](#page-6-4) available in the [Backend](#page-6-3). This communication could be triggered by [OTA Client](#page-6-12) with a scheduler and [V-UCM](#page-6-1) to request the updates in case of newly available [Software Clusters](#page-6-4) (pull case) or by [Backend](#page-6-3) to push, for instance, an important security update to a fleet of vehicles (push case). The computation to find new [Software Clusters](#page-6-4) versions and resolution of dependencies

Vehicle Driver interface [Adaptive Application](#page-6-13) is required if it is needed during an update campaign to interact with vehicle human driver through for instance Human-Machine Interface. Download of packages from a [Backend](#page-6-3) could have various financial costs for the driver depending of communication types, so consent from driver

[Vehicle State Manager](#page-6-8) [Adaptive Application](#page-6-13) is required if it is needed during an update campaign to control the vehicle state for safety purposes. For instance, it could be required for safety to have standing still vehicle, shut-off engine, closed doors,

17 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

between [Software Clusters](#page-6-4) can be either done at [V-UCM](#page-6-1) or [Backend](#page-6-3).

etc. before starting an [UCM](#page-6-10) activation or during its processing.

could be suitable.

Management

The [V-UCM](#page-6-1) acts as a client of the service interface offered by the [UCM](#page-6-10), already specified in [UCM](#page-6-10). However, the [V-UCM](#page-6-1) also offers three different service interfaces to [OTA](#page-6-12) [Client](#page-6-12), Vehicle Driver interface and [Vehicle State Manager](#page-6-8) respectively. [V-UCM](#page-6-1) aggregates [UCM](#page-6-10)s states and can report its status field to a [Backend](#page-6-3) through its [OTA](#page-6-12)

A [V-UCM](#page-6-1) receives a [Vehicle Package](#page-6-5) and transfers or streams [Software Pack](#page-6-6)[age](#page-6-6)(s) to the [UCM](#page-6-10)s for an [AUTOSAR Adaptive Platform](#page-6-2) [Software Cluster](#page-6-4) update. A [Vehicle Package](#page-6-5) contains instructions for orchestrating updates between [ECU](#page-6-7)s. The [V-UCM](#page-6-1) provides information about [ECU](#page-6-7)s in the vehicle, installed software

dA [V-UCM](#page-6-1) shall check the status of its [UCM](#page-6-10)s involved in the campaign as described in the Vehicle Package are all at kPreparing update state (UpdateStateType) of the [UCM](#page-6-10)s CurrentStatus field before transitioning from [kVehiclePackageTrans](#page-66-4)[ferring](#page-66-4) to [kSoftwarePackage\\_Transferring](#page-66-5) and before transitioning to [kPro-](#page-66-6)

[V-UCM](#page-6-1) should for instance make sure that there is no ongoing diagnostic updates before starting an update campaign by checking the reported state(s) of the [UCM](#page-6-10)(s)

dAt any given point in time, at most one [V-UCM](#page-6-1) shall provide [VehiclePackageM](#page-73-2)[anagement](#page-73-2), [VehicleDriverApplicationInterface](#page-84-2) and [VehicleStateMan-](#page-90-2)

There can be several [V-UCM](#page-6-1)s running in the vehicle as backup but only one at a time

dAll [UcmStep](#page-99-0) from one [VehicleRolloutStep](#page-101-0) can be done concurrently and in any

18 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-17-1"></span>**[SWS\_VUCM\_CONSTR\_00018] V-UCM uniqueness in vehicle**

[agerInterface](#page-90-2) services interfaces per network domain.c

*Upstream requirements:* [RS\\_VUCM\\_00043,](#page-14-1) [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037](#page-13-1)

<span id="page-17-0"></span>**7.3 V-UCM general behavior**

and update campaign resolution.

*Upstream requirements:* [RS\\_VUCM\\_00043](#page-14-1)

can provide services in the vehicle.

<span id="page-17-3"></span>**[SWS\_VUCM\_01023] UcmStep order** *Upstream requirements:* [RS\\_VUCM\\_00043](#page-14-1)

<span id="page-17-2"></span>**[SWS\_VUCM\_01003] [V-UCM](#page-6-1) checks states of [UCM](#page-6-10)s**

[Client](#page-6-12).

[cessing](#page-66-6).c

to be idle.

order.c

Management

For [V-UCM](#page-6-1) to distribute [Software Packages](#page-6-6) to other [UCM](#page-6-10)s, [V-UCM](#page-6-1) has to identify [UCM](#page-6-10)s in vehicle. This identification could be at boot or later but at least before any communication with [Backend](#page-6-3) are engaged. Each [UCM](#page-6-10) has a unique identifier in [Ve](#page-6-5)[hicle Package](#page-6-5) [UcmModuleInstantiation](#page-98-0) called identifier to help [V-UCM](#page-6-1) transferring packages to targeted [UCM](#page-6-10)s. To get such identifier, [V-UCM](#page-6-1) will perform first a service discovery through ara::com to get all [UCM](#page-6-10)s service instances available. Then [V-UCM](#page-6-1) will call GetId method for each [UCM](#page-6-10)s returning each corresponding [UcmMod-](#page-98-0)

If an [ECU](#page-6-7) hosting a [UCM](#page-6-10) is replaced physically, it will register its services to the registry

d[V-UCM](#page-6-1) shall continuously look for [UCM](#page-6-10) service instances (use of StartFindService()

If a [V-UCM](#page-6-1) is failing, another inactive [V-UCM](#page-6-1) could be used or activated by [OTA](#page-6-12)

Default (at boot) [V-UCM](#page-6-1)/[UCM](#page-6-10) hierarchy or priority could be optionally overwritten for each campaign based on [Vehicle Package](#page-6-5) content at the condition [OTA Client](#page-6-12)

[V-UCM](#page-6-1) has generally same transfer API as [UCM](#page-6-10) in order to simplify implementation and reuse code as much as possible (could be shared library between [UCM](#page-6-10) and [V-UCM](#page-6-1)).

It is necessary to distinguish [Vehicle Package](#page-6-5) (V-UCM specific) from [Software](#page-6-6)

d[TransferVehiclePackage](#page-82-2) method shall raise the [ApplicationError](#page-6-14) [kMemo](#page-93-1)[ryInsufficient](#page-93-1) if the [UCM](#page-6-10) buffer has not enough resources to process the corre-

19 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

at boot up and [V-UCM](#page-6-1) will be able to communicate with [UCM](#page-6-10)(s).

<span id="page-18-3"></span>**[SWS\_VUCM\_01005] [V-UCM](#page-6-1) is discovering [UCM](#page-6-10)s in vehicle**

<span id="page-18-1"></span>**7.5 V-UCM Software Packages transfer or streaming**

<span id="page-18-2"></span>**[SWS\_VUCM\_01011] [TransferVehiclePackage](#page-82-2) InsufficientMemory**

<span id="page-18-0"></span>**7.4 UCM identification**

[uleInstantiation](#page-98-0) identifiers.

call).c

[Client](#page-6-12).

[Packages](#page-6-6) transfer.

*Upstream requirements:* [RS\\_VUCM\\_00036](#page-13-2)

could properly parse [Vehicle Package](#page-6-5)s.

*Upstream requirements:* [RS\\_UCM\\_00013](#page-12-2)

sponding [Vehicle Package](#page-6-5).c

Management

<span id="page-19-1"></span>**[SWS\_VUCM\_01018] [TransferVehiclePackage](#page-82-2) [kBusyWithCampaign](#page-93-2)**

d[TransferVehiclePackage](#page-82-2) method shall return the [ApplicationError](#page-6-14) [kBusy-](#page-93-2)

A diagnostic tester can interfere with the [V-UCM](#page-6-1), which often results in a campaign constantly failing. Therefore, [V-UCM](#page-6-1) allows new campaigns to be temporarily blocked

d[TransferStart](#page-82-3) method shall raise the [ApplicationError](#page-6-14) [kPackageUnex](#page-93-3)[pected](#page-93-3) if the [Software Package](#page-6-6) name parameter was not a value of the [Request-](#page-74-3)

dIn the case the received block size with [TransferData](#page-79-2) exceeds the block size returned by [TransferStart](#page-82-3) or [TransferVehiclePackage](#page-82-2) for the same TransferId,

d[TransferExit](#page-81-1) shall raise the [ApplicationError](#page-6-14) [kPackageManifestInvalid](#page-93-5) when a [Vehicle Package](#page-6-5) manifest is not compliant with the AUTOSAR schema.c

d[V-UCM](#page-6-1) shall raise the [ApplicationError](#page-6-14) [kPackageManifestInvalid](#page-93-5) in case a

dThe field [RequestedPackage](#page-74-3) shall contain the requested [Software Package](#page-6-6) name and version as configured in campaign which is modelled by [VehiclePack-](#page-100-0)

20 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

*Upstream requirements:* [RS\\_VUCM\\_00043](#page-14-1)

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

to avoid this type of situation.

[edPackage](#page-74-3) field.c

[WithCampaign](#page-93-2), if [V-UCM](#page-6-1) is not at kIdle statec

<span id="page-19-5"></span>**[SWS\_VUCM\_01014] Packages transferring sequence**

<span id="page-19-0"></span>**[SWS\_VUCM\_01013] Too big block size received by [V-UCM](#page-6-1)**

<span id="page-19-2"></span>**[SWS\_VUCM\_01015] Invalid Vehicle Package manifest** *Upstream requirements:* [RS\\_VUCM\\_00036,](#page-13-2) [RS\\_VUCM\\_00043](#page-14-1)

*Upstream requirements:* [RS\\_VUCM\\_00036,](#page-13-2) [RS\\_VUCM\\_00043](#page-14-1)

manifest file is not compliant with the AUTOSAR schema.c

<span id="page-19-3"></span>**[SWS\_VUCM\_01016] Invalid Package Manifest**

<span id="page-19-4"></span>**[SWS\_VUCM\_01017] RequestedPackage field**

*Upstream requirements:* [RS\\_VUCM\\_00042](#page-13-0)

[age](#page-100-0).c

[V-UCM](#page-6-1) shall raise the [ApplicationError](#page-6-14) [kBlockSizeIncorrect](#page-93-4).c

Management

<span id="page-20-1"></span>**[SWS\_VUCM\_01033] Unreachable UCM during Packages transferring sequence**

dIf during the Software Package Transfer from V-UCM Client through [V-UCM](#page-6-1) to an [UCM](#page-6-10)

methods of Vehicle Package Management service interface the target [UCM](#page-6-10) becomes unreachable, i.e. method invocation failed due to network errors, [V-UCM](#page-6-1) shall raise the [ApplicationError](#page-6-14) [kUCMNotAvailableOnTheNetwork](#page-63-4) and add this event into Campaign History providing the reason in "returnedError" attribute of [UCMStepEr-](#page-64-4)

[OTA Client](#page-6-12) does not know what [Software Packages](#page-6-6) should be transferred in a given campaign contained in a [Vehicle Package](#page-6-5). [OTA Client](#page-6-12) can know what [Software Package](#page-6-6) is expected to be transferred by subscribing to [V-UCM](#page-6-1)'s [Re](#page-74-3)[questedPackage](#page-74-3) field. Version is added to support campaigns which need an update path for a [Software Package](#page-6-6) requiring an intermediate update to a transitional version. In this case the version parameter makes it unambiguous which package version

[V-UCM](#page-6-1) can transfer Software Packages only to UCMs that are available. [V-UCM](#page-6-1) is not

When [V-UCM](#page-6-1) or [OTA Client](#page-6-12) calls [TransferData](#page-79-2) method and it raises [Applica](#page-6-14)[tionError](#page-6-14) [kBlockInconsistent](#page-93-7), [V-UCM](#page-6-1) or [OTA Client](#page-6-12) can retry the [Trans](#page-79-2)[ferData](#page-79-2) method again later for the same block. This behaviour is configured by

21 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00036](#page-13-2)

[rorType](#page-64-4) as [kUCMNotAvailableOnTheNetwork](#page-93-6).c

shall be transferred as both have the same name assigned.

responsible of waking up any potentially sleeping UCMs.

For the [VehiclePackageManagement](#page-73-2) Service Interface methods

using:

• [TransferStart](#page-82-3),

• [TransferData](#page-79-2),

• [TransferExit](#page-81-1),

• [DeleteTransfer](#page-76-2),

• [TransferStart](#page-82-3),

• [TransferData](#page-79-2),

• [TransferExit](#page-81-1),

• [DeleteTransfer](#page-76-2),

<span id="page-20-0"></span>**7.6 V-UCM retry strategy**

[UcmRetryStrategy](#page-99-1).

Management

<span id="page-21-3"></span>**[SWS\_VUCM\_01020] Retry Strategy for BlockInconsistent**

dWhen TransferData returns [ApplicationError](#page-6-14) [kBlockInconsistent](#page-93-7) more than [maximumNumberOfRetries](#page-99-2) within [retryIntervalTime](#page-99-3), then [V-UCM](#page-6-1) shall cancel the active campaign by transitioning to [kCancelling](#page-66-7) state and delete the fail-

If no retry strategy is needed, the maximum number of attempts can be specified as 0

When [V-UCM](#page-6-1) calls ProcessSwPackage method and it raises [ApplicationError](#page-6-14) [kServiceBusy](#page-93-8), [V-UCM](#page-6-1) can retry the ProcessSwPackage method again later for the

dWhen ProcessSwPackage returns [ApplicationError](#page-6-14) [kServiceBusy](#page-93-8) more than [maximumNumberOfRetries](#page-99-2) within [retryIntervalTime](#page-99-3), then [V-UCM](#page-6-1) shall cancel the active campaign by transitioning to [kCancelling](#page-66-7) state and delete the fail-

If no retry strategy is needed, the maximum number of attempts can be specified as 0

When [V-UCM](#page-6-1) calls Activate method and it raises [ApplicationError](#page-6-14) [kUpdate-](#page-93-9)[SessionRejected](#page-93-9), [V-UCM](#page-6-1) can retry the Activate method again later to enter Up-

dWhen Activate returns [ApplicationError](#page-6-14) [kUpdateSessionRejected](#page-93-9) more than [maximumNumberOfRetries](#page-99-2) within [retryIntervalTime](#page-99-3), then [V-UCM](#page-6-1) shall

If no retry strategy is needed, the maximum number of attempts can be specified as 0

dIf [V-UCM](#page-6-1) cannot reach one or more UCMs when calling the PackageManagement

22 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

date Session again. This behaviour is configured by [UcmRetryStrategy](#page-99-1).

<span id="page-21-2"></span>**[SWS\_VUCM\_00298] Retry Strategy for UpdateSessionRejected**

cancel the active campaign by transitioning to [kCancelling](#page-66-7) state.c

<span id="page-21-0"></span>**[SWS\_VUCM\_01034] Retry Strategy for Transfer methods**

*Upstream requirements:* [RS\\_VUCM\\_00034,](#page-12-3) [RS\\_VUCM\\_00036](#page-13-2)

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037](#page-13-1)

same package. This behaviour is configured by [UcmRetryStrategy](#page-99-1).

<span id="page-21-1"></span>**[SWS\_VUCM\_00297] Retry Strategy for ServiceBusy** *Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037](#page-13-1)

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

ing package.c

ing package.c

in [UcmRetryStrategy](#page-99-1).

in [UcmRetryStrategy](#page-99-1).

Service Interface methods

• [TransferStart](#page-82-3),

in [UcmRetryStrategy](#page-99-1).

Management

more than [maximumNumberOfRetries](#page-99-2) within [retryIntervalTime](#page-99-3), then [V-UCM](#page-6-1) shall cancel the active campaign by transitioning to [kCancelling](#page-66-7) state, add this event into Campaign History providing the reason in "returnedError" attribute of [UCMStepEr](#page-64-4)[rorType](#page-64-4) as [kUCMNotAvailableOnTheNetwork](#page-93-6). If no retry strategy is needed, the

The same attribute [UcmRetryStrategy](#page-99-1) is used for retry strategies specified in

In order to have interoperability between several vendors platforms, [Adaptive Ap](#page-6-13)[plications](#page-6-13) interacting with [V-UCM](#page-6-1) via ara::com like [OTA Client](#page-6-12), [Vehicle State](#page-6-8) [Manager](#page-6-8) or Vehicle Driver Interface have their APIs specified. However, their detailed

[OTA Client](#page-6-12) is an [Adaptive Application](#page-6-13) that sets communication channel between [Backend](#page-6-3) and [V-UCM](#page-6-1). The communication between [Backend](#page-6-3) and [OTA Client](#page-6-12) is abstracted and details like protocol are out of scope for this specification document. [OTA Client](#page-6-12) should make sure [Backend](#page-6-3) is providing the right information and packages to the vehicle by identifying the vehicle, by for instance sending VIN to [Backend](#page-6-3).

[OTA Client](#page-6-12) uses the [V-UCM](#page-6-1) as a service provider via ara::com. Since transferring [Vehicle Packages](#page-6-5) and [Software Packages](#page-6-6) from [Backend](#page-6-3) to [V-UCM](#page-6-1) is [OTA](#page-6-12) [Client](#page-6-12)'s responsibility, [OTA Client](#page-6-12) should be able to accommodate any proprietary communication protocol used between [OTA Client](#page-6-12) and [Backend](#page-6-3) and convert it into ara::com transport protocol. [OTA Client](#page-6-12) should support [UCM](#page-6-10) [Software Packages](#page-6-6) transfer or streaming as specified in [\[5\]](#page-7-7), it should then provide at least the following

• Comply to the requirements of [\[5\]](#page-7-7) in the context of package transfer between [OTA](#page-6-12)

• [OTA Client](#page-6-12) should subscribe to [V-UCM](#page-6-1)'s [RequestedPackage](#page-74-3) field to know

• [OTA Client](#page-6-12) should subscribe to [V-UCM](#page-6-1)'s [TransferState](#page-74-4) field to know what

23 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

what [Software Package](#page-6-6) is expected to be transferred

maximum number of attempts can be specified as 0 in [UcmRetryStrategy](#page-99-1).c

<span id="page-22-0"></span>**7.7 Adaptive Applications interacting with V-UCM**

behaviours are out of scope for this specification document.

• [TransferData](#page-79-2),

• [TransferExit](#page-81-1),

[\[SWS\\_VUCM\\_01020\]](#page-21-3).

<span id="page-22-1"></span>**7.7.1 OTA Client**

functionality:

[Client](#page-6-12) and [V-UCM](#page-6-1).

is campaign state

• [DeleteTransfer](#page-76-2),

Management

• [OTA Client](#page-6-12) should subscribe to [V-UCM](#page-6-1)'s [VehicleConditionCollection](#page-75-2) field to eventually make sure vehicle is in a safe state before transferring Pack-

• [OTA Client](#page-6-12) could support multiple data transfers in parallel, as specified in

In addition, [OTA Client](#page-6-12) could support the ability to pause or resume the package transfer for the current campaign to prioritize the transfer of the packages from a different campaign. The ability of [OTA Client](#page-6-12) to pause or resume the package transfer might be helpful in the case there is a need to cancel an ongoing campaign at [kTrans](#page-67-4)[ferring](#page-67-4) state to allow higher priority campaign to be performed. If a campaign is cancelled during transfer of packages, [OTA Client](#page-6-12) has the possibility to recover the transfers using [GetSwPackages](#page-78-2) method (providing transferId, consecutive-BytesReceived and consecutiveBlocksReceived) but could also simply delete

Only one [V-UCM](#page-6-1) has to be used by [OTA Client](#page-6-12)s per network domain. As [V-UCM](#page-6-1) is distributing [Software Packages](#page-6-6) and coordinating [UCM](#page-6-10) subordinates, [OTA Client](#page-6-12)s in the same network domain have to make sure there are no already on-going campaigns when starting a new campaign with [TransferVehiclePackage](#page-82-2) method call by checking [V-UCM](#page-6-1)'s state with [TransferState](#page-74-4) field, in order to avoid any interfer-

<span id="page-23-0"></span>**[SWS\_VUCM\_01101] Provide information of installed [Software Clusters](#page-6-4) in ve-**

d[V-UCM](#page-6-1) shall provide a method [GetSwClusterInfo](#page-77-2) to return information of all [Soft-](#page-6-4)

[V-UCM](#page-6-1) can aggregate [Software Cluster](#page-6-4) information from several [UCM](#page-6-10)s within a vehicle and returns the result to a [Backend](#page-6-3) which can compute if there is any new [Software Cluster](#page-6-4) available and decide to send to [V-UCM](#page-6-1) through [OTA Client](#page-6-12) a [Vehicle Package](#page-6-5). It is up to [OTA Client](#page-6-12) to make sure the synchronisation of the versions of [Software Packages](#page-6-6) present in [Backend](#page-6-3) and [Software Cluster](#page-6-4)s in the vehicles using [GetSwClusterInfo](#page-77-2) or [SwPackageInventory](#page-79-3) is recent enough

<span id="page-23-1"></span>**[SWS\_VUCM\_01103] Inform [Backend](#page-6-3) of needed [Software Packages](#page-6-6) for an up-**

dOn [SwPackageInventory](#page-79-3) call, [V-UCM](#page-6-1) shall compare the supplied list of available [Software Packages](#page-6-6) in the [Backend](#page-6-3) for the vehicle to its own internal information of present [Software Cluster](#page-6-4)s in the vehicle and return the list of [Software Pack-](#page-6-6)

24 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

the partially transferred packages with [DeleteTransfer](#page-76-2) method.

before starting a campaign with [TransferVehiclePackage](#page-82-2) call.

ence and guarantee success of an update campaign.

*Upstream requirements:* [RS\\_VUCM\\_00033](#page-12-4)

*Upstream requirements:* [RS\\_VUCM\\_00033](#page-12-4)

[ages](#page-6-6) selected for update.c

[ware Cluster](#page-6-4) that are in state kPresent.c

ages

**hicle**

**date**

[SWS\_UCM\_00075] of [\[5\]](#page-7-7)

Management

The [OTA Client](#page-6-12) uses this returned [Software Packages](#page-6-6) list to request the selected packages to the [Backend](#page-6-3). As required by constraint [SWS\_UCM\_CONSTR\_- 00014] of [\[5\]](#page-7-7), each [Software Cluster](#page-6-4) corresponds to one [Software Package](#page-6-6)

dWhen [V-UCM](#page-6-1) updates the [RequestedPackage](#page-74-3) field, the [OTA Client](#page-6-12) shall start the

d[V-UCM](#page-6-1) shall provide a method [GetSwPackages](#page-78-2) to return the identifiers, names, versions, Consecutive Bytes Received, Consecutive Blocks Received and states of [Soft-](#page-6-6)

At the invocation of method [GetSwPackages](#page-78-2), [V-UCM](#page-6-1) returns the identifiers, names, versions, Consecutive Bytes Received, Consecutive Blocks Received and states of [Software Packages](#page-6-6) that are handled by [V-UCM](#page-6-1) which could be stored in [V-UCM](#page-6-1) or already transfered into UCM, depending on [Vehicle Package](#page-6-5) content (Soft-

[OTA Client](#page-6-12) can use the [GetSwPackages](#page-78-2) method to get the complete picture of the packages that are part of current campaign. Then, based on this information, the [OTA](#page-6-12) [Client](#page-6-12) can either start or continue the transfer of necessary software packages.

dWhen deleting a [Software Package](#page-6-6) with [DeleteTransfer](#page-76-2) method, [V-UCM](#page-6-1) shall delete the [Software Package](#page-6-6) eventually stored in [V-UCM](#page-6-1) and its equivalent in UCM

dIn case UCM fails to authenticate a [Software Package](#page-6-6) and raises [Application-](#page-6-14)[Error](#page-6-14) [kAuthenticationFailed](#page-93-10), [V-UCM](#page-6-1) shall delete the [Software Packages](#page-6-6) eventually stored in [V-UCM](#page-6-1) and its equivalent in UCM by having a [DeleteTransfer](#page-76-2)

25 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-24-3"></span>**[SWS\_VUCM\_CONSTR\_00016] OTA Client use of RequestedPackage field**

<span id="page-24-0"></span>**[SWS\_VUCM\_01119] Report information of [Software Packages](#page-6-6)**

and share the same [shortName](#page-95-1).

*Upstream requirements:* [RS\\_VUCM\\_00042](#page-13-0)

*Status:* OBSOLETE *Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

[ware Packages](#page-6-6).c

warePackageStoring.storing).

if already transferred.c

method call to UCM.c

transfer of the requested [Software Package](#page-6-6).c

<span id="page-24-1"></span>**[SWS\_VUCM\_01175] Software Package deletion**

<span id="page-24-2"></span>**[SWS\_VUCM\_01176] Software Package authentication failure**

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

*Upstream requirements:* [RS\\_VUCM\\_00039](#page-13-3)

Management

<span id="page-25-4"></span>**[SWS\_VUCM\_01180] DeleteTranfer OperationNotPermited error**

dIf [V-UCM](#page-6-1) receives [DeleteTransfer](#page-76-2) call at state not being [kIdle](#page-66-8), [kSyncing](#page-66-9) or [kCancelling](#page-66-7), [V-UCM](#page-6-1) shall raise [ApplicationError](#page-6-14) [kOperationNotPermit-](#page-93-11)

For the methods [GetSwPackages](#page-78-2), [GetSwClusterInfo](#page-77-2), [GetCampaignHistory](#page-77-3), [SwPackageInventory](#page-79-3), [V-UCM](#page-6-1) can collect information from several UCMs that are

Vehicle driver interface could be required by legal constrains or communication cost consideration. To support mandatory safety and security critical updates, driver inter-

• Requesting transfer, processing or activation permission from vehicle driver

vehicle in order to proceed to next step into the update campaign

<span id="page-25-3"></span>**[SWS\_VUCM\_CONSTR\_00017] Interaction of [V-UCM](#page-6-1) with Vehicle Driver**

<span id="page-25-1"></span>**[SWS\_VUCM\_01117] V-UCM [VehicleConditionCollection](#page-85-3) field**

*Upstream requirements:* [RS\\_VUCM\\_00038,](#page-13-4) [RS\\_VUCM\\_00037](#page-13-1)

<span id="page-25-2"></span>**[SWS\_VUCM\_01105] Interaction of [V-UCM](#page-6-1) with Vehicle Driver**

• Notifying vehicle driver of safety and security measures he has to apply to the

d[V-UCM](#page-6-1) shall provide a method [Approve](#page-86-2) in order to receive the confirmation of the

dWhen vehicle driver accepts the campaign, Vehicle Driver Application shall call [Ap](#page-86-2)[prove](#page-86-2) method of [VehicleDriverApplicationInterface](#page-84-2) to inform [V-UCM](#page-6-1) of the

The Vehicle Driver Interface [Adaptive Application](#page-6-13) could adapt its notification content related to safety by subscribing to the V-UCM's [VehicleConditionCol-](#page-85-3)

d[V-UCM](#page-6-1) shall provide to vehicle driver interface the [VehicleConditionCollection](#page-85-3) field containing the required safety condition for the campaign as configured in [safe-](#page-101-1)

26 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

available. [V-UCM](#page-6-1) is not responsible of waking up any potentially sleeping UCMs.

*Upstream requirements:* [RS\\_VUCM\\_00043](#page-14-1)

<span id="page-25-0"></span>**7.7.2 Vehicle Driver Interface**

*Status:* OBSOLETE *Upstream requirements:* [RS\\_VUCM\\_00038](#page-13-4)

*Upstream requirements:* [RS\\_VUCM\\_00038](#page-13-4)

vehicle driver's approval.c

vehicle driver's decision.c

[lection](#page-85-3) field.

[tyCondition](#page-101-1).c

action can be used for:

[ted](#page-93-11).c

Management

[V-UCM](#page-6-1) can notify vehicle driver with [VehicleConditionCollection](#page-85-3) field if the vehicle safety is breached during the update, by for instance popping-up a message.

dIn the case approval from driver is requested as configured in [VehiclePack](#page-100-0)[age](#page-100-0), [V-UCM](#page-6-1) shall wait for [Approve](#page-86-2) method call before transitioning from [kVe](#page-66-4)[hiclePackageTransferring](#page-66-4) to [kSoftwarePackage\\_Transferring](#page-66-5), [kSoft](#page-66-5)[warePackage\\_Transferring](#page-66-5) to [kProcessing](#page-66-6) or [kProcessing](#page-66-6) to [kActivat-](#page-66-10)

dSoftware Integrator shall ensure that only one [Adaptive Application](#page-6-13) is using the

For example, the integrator may restrict the access of Vehicle Driver Interface from [V-UCM](#page-6-1) by configuring the Identity and Access Management functional cluster accord-

<span id="page-26-2"></span>**[SWS\_VUCM\_CONSTR\_00004] Unsupported safety by Vehicle driver interface**

dIn the case the Vehicle Driver Interface [Adaptive Application](#page-6-13) does not support at least one safety condition contained in the [VehicleConditionCollection](#page-85-3) field, the Vehicle Driver Interface [Adaptive Application](#page-6-13) shall call the method [Repor](#page-87-2)[tUnsupportedSafetyConditions](#page-87-2) with parameter [UnsupportedSafetyCondi](#page-87-3)[tions](#page-87-3) containing all the safety conditions which are not supported by Vehicle Driver

<span id="page-26-1"></span>**[SWS\_VUCM\_01141] V-UCM behavior in case a safety condition is not supported**

dIf the method [ReportUnsupportedSafetyConditions](#page-87-2) is called with parameter [UnsupportedSafetyConditions](#page-87-3) containing at least one safety condition which is not supported by Vehicle Driver Interface Adaptive Application, V-UCM shall set [VUCM-](#page-63-5)

In case there is at least one safety condition unsupported by Vehicle Driver Application Interface and as long as the computed safety conditions are reported to be [Safe](#page-69-4) by Vehicle State Manager [PublishSafetyState](#page-91-2) method, it is not necessary to cancel the on-going campaign. However, in case an OEM or integrator wants to cancel the campaign because of an unsupported safety condition by Vehicle Driver Application

27 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-26-0"></span>**[SWS\_VUCM\_CONSTR\_00003] Exclusive use of Vehicle Driver Interface**

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037](#page-13-1)

<span id="page-26-3"></span>**[SWS\_VUCM\_01118] V-UCM waiting for vehicle driver approval**

*Upstream requirements:* [RS\\_VUCM\\_00038](#page-13-4)

[V-UCM](#page-6-1)'s Vehicle Driver Interface.c

*Upstream requirements:* [RS\\_VUCM\\_00037](#page-13-1)

Interface [Adaptive Application](#page-6-13).c

*Upstream requirements:* [RS\\_VUCM\\_00037](#page-13-1)

[ResolutionType](#page-63-5) to [kUnsupportedSafetyCondition](#page-63-6).c

**by Vehicle Driver Interface**

[ing](#page-66-10).c

ingly.

Management

Interface, Vehicle Driver Application could call [ReportUnsupportedSafetyCondi-](#page-87-2)

d[V-UCM](#page-6-1) shall provide a method [GetSwPackageDescription](#page-88-2) to return the description of each [Software Packages](#page-6-6) that are part of current campaign and that are

dAt [GetSwClusterInfo](#page-88-3) method call via [VehicleDriverApplicationInter](#page-84-2)[face](#page-84-2) interface, [UCM Master](#page-6-1) shall return the descriptions of all [Software Clusters](#page-6-4)

[Vehicle State Manager](#page-6-8) is collecting states from the several vehicle [ECU](#page-6-7)s and informs [V-UCM](#page-6-1) when the safety state computed based on the safety policy referred in the [Vehicle Package](#page-6-5) is changing. If the safety policy is not met, the [V-UCM](#page-6-1) can for

• Inform vehicle driver that the safety conditions are not met to continue the update

• Based on vehicle package configuration, pause the update until policy is met or

<span id="page-27-4"></span>**[SWS\_VUCM\_01139] [V-UCM](#page-6-1) configured behavior when vehicle safety is not met**

dWhen a safety condition is not met, [V-UCM](#page-6-1) shall wait in case [violatedSafetyCon](#page-101-2)[ditionBehavior](#page-101-2) is set to [waitForVehicleSafeState](#page-101-3) or cancel the campaign

d[V-UCM](#page-6-1) shall set the [VehicleConditionCollection](#page-91-3) field taking the value from [safetyCondition](#page-101-1) attribute for each [VehicleRolloutStep](#page-101-0) of the [VehiclePack-](#page-100-0)

28 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

when [violatedSafetyConditionBehavior](#page-101-2) is set to [cancelCampaign](#page-101-4).c

<span id="page-27-3"></span>**[SWS\_VUCM\_01109] [V-UCM](#page-6-1) provides a safety interface**

which are aggregated from all the [UCM](#page-6-10) Subordinates and all Flashing Adapters.c

<span id="page-27-1"></span>**[SWS\_VUCM\_01120] Provide [Software Packages](#page-6-6) general information**

<span id="page-27-2"></span>**[SWS\_VUCM\_01135] Get Software Clusters descriptions from a vehicle**

[tions](#page-87-2) and perform cancellation of campaign.

contained in [Vehicle Package](#page-6-5).c

*Status:* OBSOLETE

<span id="page-27-0"></span>**7.7.3 Vehicle State Manager**

cancel campaign

*Upstream requirements:* [RS\\_VUCM\\_00037](#page-13-1)

*Upstream requirements:* [RS\\_VUCM\\_00037](#page-13-1)

instance:

[age](#page-100-0).c

*Upstream requirements:* [RS\\_VUCM\\_00033,](#page-12-4) [RS\\_VUCM\\_00038](#page-13-4)

*Upstream requirements:* [RS\\_VUCM\\_00033,](#page-12-4) [RS\\_VUCM\\_00038](#page-13-4)

Management

[Vehicle State Manager](#page-6-8) Adaptive Application can inform any vehicle state

d[Vehicle State Manager](#page-6-8) Adaptive Application shall call [PublishSafetyState](#page-91-2)

d[Vehicle State Manager](#page-6-8) Adaptive Application shall call [PublishSafetyState](#page-91-2) method provided by [V-UCM](#page-6-1) when at least one state subelement of the field [Vehicle-](#page-91-3)

dDuring an on-going campaign and after a [V-UCM](#page-6-1) reboot, [V-UCM](#page-6-1) shall set the field SafetyConditions and wait to receive a [PublishSafetyState](#page-91-2) method call from [Ve](#page-6-8)[hicle State Manager](#page-6-8) Adaptive Application for [V-UCM](#page-6-1) to resume the on-going cam-

Integrator ensures that setting of any value of SafetyConditions field (including same values) will actually be delivered to [Vehicle State Manager](#page-6-8) Adaptive application

dOn transition to [kVehicleChecking](#page-66-11) state provided by [CampaignState](#page-90-3) from [VehicleStateManagerInterface](#page-90-2), [Vehicle State Manager](#page-6-8) shall first perform

[Vehicle State Manager](#page-6-8) could be responsible for performing post-activation checks, interfacing with an application performing such checks, confirming backend

d[V-UCM](#page-6-1) shall return [ApplicationError](#page-6-14) [kOperationNotPermitted](#page-93-11) if [Vehi](#page-92-6)[cleCheck](#page-92-6) method is called in another [V-UCM](#page-6-1) state than [kVehicleChecking](#page-66-11).c

29 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

changes by calling [PublishSafetyState](#page-91-2) method.

<span id="page-28-1"></span>**[SWS\_VUCM\_CONSTR\_00005] Safety state change** *Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037](#page-13-1)

method provided by [V-UCM](#page-6-1) when the safety state is changing.c

<span id="page-28-4"></span>**[SWS\_VUCM\_CONSTR\_00019] Safety handling after reboot**

in order to trigger its [PublishSafetyState](#page-91-2) method call.

checks to assess the post-activation state of the vehicle.c

is still reachable and further updates are still possible.

<span id="page-28-0"></span>**[SWS\_VUCM\_01272] [VehicleCheck](#page-92-6) call not permitted**

<span id="page-28-3"></span>**[SWS\_VUCM\_CONSTR\_00015] Trigger on [kVehicleChecking](#page-66-11) state**

<span id="page-28-2"></span>**[SWS\_VUCM\_CONSTR\_00009] Safety condition change** *Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037](#page-13-1)

[ConditionCollection](#page-91-3) has been changed.c

*Upstream requirements:* [RS\\_VUCM\\_00037](#page-13-1)

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

paign.c

Management

<span id="page-29-1"></span>**[SWS\_VUCM\_CONSTR\_00006] Exclusive use of Vehicle State Manager**

dSystem Integrator shall ensure that [Vehicle State Manager](#page-6-8) is the exclusive user

For example, the integrator may restrict the access to [Vehicle State Manager](#page-6-8) in

d[V-UCM](#page-6-1) shall apply the [safetyCondition](#page-101-1) of the last [VehicleRolloutStep](#page-101-0) to [VehicleConditionCollection](#page-91-3) field during the ECUs activations as configured in

<span id="page-29-4"></span>**[SWS\_VUCM\_CONSTR\_00007] Unsupported safety conditions by Vehicle State**

dIn the case the requested [VehicleConditionCollection](#page-91-3) field is not referring to an existing safety condition implemented by [Vehicle State Manager](#page-6-8), the [Vehi](#page-6-8)[cle State Manager](#page-6-8) shall call [VehicleStateManagerInterface](#page-90-2) service interface [PublishSafetyState](#page-91-2) method with parameter [safetyStates](#page-91-4) containing at

<span id="page-29-3"></span>**[SWS\_VUCM\_01278] [V-UCM](#page-6-1) behaviour in case a safety condition is not sup-**

dIf there is at least one safety state returned by [PublishSafetyState](#page-91-2) method which equals to 'NotSupported', [V-UCM](#page-6-1) shall cancel the campaign and set [VUCMResolu-](#page-63-5)

For the methods [GetCampaignHistory](#page-87-4), [GetSwClusterInfo](#page-88-3), [V-UCM](#page-6-1) can collect information from several UCMs that are available. [V-UCM](#page-6-1) is not responsible of waking

Flashing Adapter is an application that is used in the case [V-UCM](#page-6-1) is updating a [AU-](#page-6-15)[TOSAR Classic Platform](#page-6-15) or any platform that can be flashed using diagnostic. It contains OEM specific diagnostic sequences and communicates via ara::com with the [V-UCM](#page-6-1) and the [AUTOSAR Adaptive Platform](#page-6-2), and uses an implementation of

30 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

configuring the Identity and Access Management functional cluster accordingly.

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037](#page-13-1)

<span id="page-29-2"></span>**[SWS\_VUCM\_01275] Safety conditions during activation** *Upstream requirements:* [RS\\_VUCM\\_00043,](#page-14-1) [RS\\_VUCM\\_00037](#page-13-1)

of the [PublishSafetyState](#page-91-2) method.c

*Upstream requirements:* [RS\\_VUCM\\_00037](#page-13-1)

least one value equal to 'NotSupported'.c

**ported by [Vehicle State Manager](#page-6-8)** *Upstream requirements:* [RS\\_VUCM\\_00037](#page-13-1)

up any potentially sleeping UCMs.

<span id="page-29-0"></span>**7.7.4 Flashing Adapter**

[tionType](#page-63-5) to [kUnsupportedSafetyCondition](#page-63-6).c

the [VehiclePackage](#page-100-0)c

**Manager**

Management

diagnostic protocol data unit application programming interface ([D-PDU API](#page-6-16)) to com-

Flashing Adapter contains the needed logic to put the [AUTOSAR Classic Platform](#page-6-15) [ECU](#page-6-7)s into the right update mode in order to avoid any timeout issues during update.

The data transfer from Flashing Adapter to the target [ECU](#page-6-7) via diagnostic communication can be subject to interruptions if communication on a higher priority protocol occurs, e.g. OBD services. In that case the Flashing Adapter can use a project specific strategy to detect the interruption, retry the transfer from the beginning, and decide

dFlashing Adapter shall provide the same ara::com service interface as [UCM](#page-6-10) ([SWS\_-

Artifacts handled Receives Software Packages Receives Vehicle Packages and Soft-

31 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

UCM API (Service) Package Management Vehicle Package Management

municate with Classic ECUs over the Vehicle Bus.

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

<span id="page-30-0"></span>**7.7.5 UCM Diagnostic Application**

**Client**

Purpose Update standalone ECU/Machine with-

Flow Diagnostic Tool -> Diagnostic Manager

Instance One instance per standalone Adaptive ECU/Machine

out involvement of V-UCM

-> Diagnostic App -> UCM

on Adaptive ECU, if needed)

Implemented by ECU Vendor and/or OEM OEM

UCM\_00131] of [\[5\]](#page-7-7)).c

ECUs/Machines being updated

whether to notify or not the client about the transfer interruption.

<span id="page-30-1"></span>**[SWS\_VUCM\_CONSTR\_00011] Flashing Adapter provided interface**

**Diagnostic Application as UCM**

Adaptive only (incl. Classic Machines

Management

AUTOSAR AP R24-11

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

32 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

• Figures "Architecture overview for diagnostic use case", "Sequence diagram showing the update process", "Sequence diagram showing the data transmission", "Sequence diagram showing the package process-

**Client**

[\[6\]](#page-7-8)

[\[3\]](#page-7-5)

References

Management

AUTOSAR AP R24-11

**Diagnostic Application as V-UCM**

mission" in [\[5\]](#page-7-7)

• Figure [7.1,](#page-16-0) Figure [7.2](#page-35-1) in this document, Figure "Sequence diagram showing the data trans-

The interface provided by the [AUTOSAR Adaptive Platform](#page-6-2) in order to update non AUTOSAR Platform complies with the subset of ISO 22900-2:2017 ([D-PDU API](#page-6-16)) requirements. As this standard's coverage is wide, it is allowed to implement a reduced

The implementation of the [D-PDU API](#page-6-16) is processing binary data from the Flashing Adapter and do all of the required session, transport and network layer handling to send and receive the data on the physical vehicle bus with respect to the underlying protocols. The reason of using ISO 22900-2:2017 is to ensure that the specific Flashing Adapter from any vehicle or tool manufacturer can operate on a common software interface and can easily exchange [MVCI](#page-6-17) (Modular Vehicle Communication Interface)

In the case the targeted ECU by an update does not have the capability to switch between current and new [Software Cluster](#page-6-4), the vehicle package campaign should foresee to download not only the new version but also the currently installed version of the Software Cluster to be updated in order to make possible a rollback from the new version to the old version of the [Software Cluster](#page-6-4). The location to store the current [Software Package](#page-6-6) could be the Flashing Adapter but ultimately it has to be

As an implementation example, the pdu api source code and the communication pa-

<span id="page-32-2"></span>**[SWS\_VUCM\_01122] Supported physical layers by [D-PDU API](#page-6-16) implementation**

dISO\_11898\_2\_DWCAN (Dual Wire CAN), ISO\_11898\_3\_DWFTCAN (Dual Wire CAN Fault tolerant), SAE\_J2411\_SWCAN (Single Wire CAN) and IEEE\_802\_3(Ethernet) physical layers shall be supported if their respective physical vehicle bus is available

<span id="page-32-3"></span>**[SWS\_VUCM\_01123] Supported application layers by [D-PDU API](#page-6-16) implementa-**

dISO\_15765\_3 (Unified diagnostic services, UDS on CAN, ISO withdrawn UDS), ISO\_14229\_3 (Unified diagnostic services on CAN implementation, UDSonCAN) and

33 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

available to Flashing Adapter in order to flash it in case of a rollback.

API that is needed to update for instance a [AUTOSAR Classic Platform](#page-6-15).

<span id="page-32-0"></span>**7.7.6 Non Adaptive Platform update**

protocol module implementations.

rameters can be at appendix [F.](#page-116-0)

inside the ECUc

**tion**

<span id="page-32-1"></span>**7.7.6.1 D-PDU API implementation support**

All other physical layers present in D-PDU API are optional.

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

Management

ISO\_14229\_5 (Unified diagnostic services on Internet Protocol implementation, UD-SonIP) application layers shall be supported if their respective application layer is avail-

dISO UDS on CAN with Application layer ISO\_15765\_3, ISO UDS on CAN with Application layer ISO\_14229\_3 (UDSonCAN) and ISO UDS on DoIP with Application layer

These protocols are present in 'Table B.2 - Standard protocol combination list' of ISO

Dynamic Link Libraries for Windows operating system are not required. The Windows installation process out of ISO 22900-2:2017(E) chapter 8.7.2 is not applicable to the

A [D-PDU API](#page-6-16) implementation can be split at OSI-Layer 4 into a [D-PDU API](#page-6-16) imple-

The [D-PDU API](#page-6-16) implementation does not use the [D-PDU API](#page-6-16) root description file (RDF) as only one [D-PDU API](#page-6-16) implementation is required for [UCM](#page-6-10) within an [AUTOSAR](#page-6-2)

The only instance of the [D-PDU API](#page-6-16) within a [Software Cluster](#page-6-4) can be statically

The [D-PDU API](#page-6-16) implementation does not have to implement a protocol description

The Flashing Adapter can operate the [D-PDU API](#page-6-16) without using symbolic names and IDs during runtime. If the use case excludes frequent changes to the [MDF](#page-6-19)s, simple Flashing Adapter can even hardcode (e.g. in a header file) all necessary IDs and

[D-PDU API](#page-6-16) implementation does not need to be compatible to SAE J2534-1 and RP

34 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[AUTOSAR Adaptive Platform](#page-6-2) which is using POSIX Operating System.

mentation on OSI-Layer 5 and the [VCI](#page-6-18)-Module on OSI-Layers 3 and 4.

The supported protocol module types are fixed in the [UCM](#page-6-10) use case.

operate the [D-PDU API](#page-6-16) without symbolic names.

The Adaptive Platform does not need any migration path.

<span id="page-33-1"></span>**[SWS\_VUCM\_01124] Supported protocols by [D-PDU API](#page-6-16) implementation**

All other application layers present in [D-PDU API](#page-6-16) are optional.

ISO\_14229\_5 (UDSonIP) protocols shall be supported.c

able inside the ECU.c

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

<span id="page-33-0"></span>**7.7.6.2 Not required D-PDU API concepts**

All other protocols are optional.

22900-2:2017(E).

[Adaptive Platform](#page-6-2).

file.

1210a.

linked with the Flashing Adapter.

Management

[D-PDU API](#page-6-16) implementation does not need to implement the IOCTL filter data struc-

PDULockResource() and PDUUnlockResource() are used to lock and unlock exclusive access to a ComLogicalLink in case of parallel usage of the [D-PDU API](#page-6-16) implementation by multiple applications on the same physical communication link. Flashing of a Classic ECU always requires some exclusive access and should be handled in the

The [D-PDU API](#page-6-16) implementation does not have to implement the parameter

dThe call of PDUIoCtl(PDU\_IOCTL\_RESET) shall return the error code PDU\_ERR\_ID\_NOT\_SUPPORTED, if PDU\_IOCTL\_RESET is not implemented.c

<span id="page-34-2"></span>**[SWS\_VUCM\_01132] PDUIoCtl(PDU\_IOCTL\_START\_MSG\_FILTER), PDUIoCtl(PDU\_IOCTL\_CLEAR\_MSG\_FILTER), PDUIoCtl(**

dThe call of PDUIoCtl() with any of the parameters PDU\_IOCTL\_START\_MSG, PDU\_IOCTL\_CLEAR\_MSG\_FILTER, PDU\_IOCTL\_SEND\_BREAK shall return the er-

The parameters PDU\_IOCTL\_START\_MSG, PDU\_IOCTL\_CLEAR\_MSG\_FILTER and PDU\_IOCTL\_CLEAR\_MSG\_FILTER are intended for the PassThru-Mode for comprimitives and therefore an implementation is not required for the Flashing Adapter.

The IOCTL command PDU\_IOCTL\_SEND\_BREAK is used to send a break signal on the ComLogicalLink. A break signal can only be sent on certain physical layers (e.g. SAE J1850 VPW physical links and UART physical links) which are not supported by

The [D-PDU API](#page-6-16) implementation of the [AUTOSAR Adap](#page-6-2)[tive Platform](#page-6-2) does not have to implement the returned codes PDU\_ERR\_CABLE\_UNKNOWN, PDU\_ERR\_RSC\_LOCKED, PDU\_ERR\_RSC\_NOT\_LOCKED, PDU\_ERR\_API\_SW\_OUT\_OF\_DATE and

There is no cable attached to the ECU and therefore no cable detection return code

35 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

ture.

[UCM](#page-6-10).

<span id="page-34-0"></span>**7.7.6.3 Not required D-PDU API functions**

[AUTOSAR Adaptive Platform](#page-6-2) itself.

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

**PDU\_IOCTL\_STOP\_MSG\_FILTER)**

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

ror code PDU\_ERR\_ID\_NOT\_SUPPORTED.c

PDU\_ERR\_MODULE\_FW\_OUT\_OF\_DATE.

PDU\_ERR\_CABLE\_UNKNOWN could occur.

<span id="page-34-1"></span>**[SWS\_VUCM\_01131] PDUIoCtl(PDU\_IOCTL\_RESET)**

PDU\_IOCTL\_RESET

Management

Locking is not required for the Flashing Adapter, therefore PDU\_ERR\_RSC\_LOCKED

Adaptive AUTOSAR Machine

Vehicle State Manager

DoIP

UCM

UCM Master

UDS on DoIP

**Figure 7.2: Classic platform update with [V-UCM](#page-6-1) and diagnostic tool**

The Diagnostic Manager connects the Diagnostic tool to the Adaptive Platform. The diagnostic application is acting like an [OTA Client](#page-6-12) and uses the [V-UCM](#page-6-1) services to

Note that this approach allows to update through Diagnostic Tool not only Classic ECU,

36 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

There is no separation of [D-PDU API](#page-6-16)-Software with the [MVCI](#page-6-17) protocol module firmware required in the [AUTOSAR Adap](#page-6-2)[tive Platform](#page-6-2), so PDU\_ERR\_API\_SW\_OUT\_OF\_DATE and

PDU\_ERR\_MODULE\_FW\_OUT\_OF\_DATE return codes could not occur.

<span id="page-35-0"></span>**7.7.6.4 Classic platform update with V-UCM and diagnostic tool**

Garage tester

Driver Interface

VCI Module 2 Ethernet

> Classic AUTOSAR

Flashing Adapter

ISO 22900-2 (D-PDU API)

UDS on CAN

VCI Module 1 CAN

> <span id="page-35-1"></span>Classic AUTOSAR

push [Vehicle Packages](#page-6-5) and [Software Packages](#page-6-6).

but also Adaptive or Proprietary/Legacy Machines.

Updating Classic from diagnostic tester

Communication medium

Communication channel Ethernet or CAN/DoCAN Bus

Vehicle

and PDU\_ERR\_RSC\_NOT\_LOCKED return code could not occur.

Management

AUTOSAR AP R24-11

Concept paper yyyy-nn-dd 11

Diagnostic Application is acting like an OTA Client

Diagnostic application

> Diagnostic Manager

Classic AUTOSAR (ECU instance)

Non AUTOSAR

[V-UCM](#page-6-1) supports a mechanism to provide the state of an update campaign typically to [OTA Client](#page-6-12), [Vehicle Driver Application](#page-6-20) and [Vehicle State Manager](#page-6-8).

37 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-36-0"></span>**7.8 Status reporting**

Management

Transfer finished

Approve() [approvalRequired[process]==True && All ProcessingState==kReady] /ApprovalRequired := False

SOFTWAREPACKAGE\_TRANSFERRING

ApprovalRequired set False [All CurrentStatus == kPreparing & not(InvalidPackageManifest | LackResources | FailedDependency)]

do / DistributeSoftwarePackages

PROCESSING do / ProcessingSoftwarePackages

All Packages processed successfully [All ProcessingStates == kProcessed & approvalRequired [activate]==True] /ApprovalRequired := True

> transferData (),transferExit(), TransferStart

Update start

TRANSFERRING Campaign

| LackResources | FailedDependency | NonRecoverableFailure]

transferData ()

UPDATING

NonRecoverableFailure, cancelCampaign()

[(Start Proc. first SWP || A ll SWPs transferred) & ApprovalRequired [process]==False & All ProcessingState==kReady]

All Packages processed successfully [All ProcessingStates == kProcessed & approvalRequired [activate]==False]

> Approve() [approvalRequired [activate]==True] /ApprovalRequired := False

<span id="page-37-0"></span>**Figure 7.3: Campaign State Machine ([CampaignState](#page-85-4) field)**

38 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

VEHICLEPACKAGE\_TRANSFERRING

[InvalidPackageManifest False

do / VehiclePackageReceiving

start

Campaign aborted

All SWPs transferred [approvalRequired [process]==True] /ApprovalRequired := True

cancelCampaign(), NonRecoverableFailure [InvalidPackageManifest]

cancelCampaign(), UCMMaster.deleteTransfer ()

CANCELLING

transferVehiclePackage () /ApprovalRequired: =False

do / Cancelling

[All CurrentStatus==kPreparing]

[SyncingDone]

ROLLINGBACK\_FAILED

[Any CurrentStatus == kRollingBackFailed]

> Campaign failed

ActivationFailure, cancelCampaign ()

stm DOC\_V-UCM\_StM\_CampaignState

SYNCING do / ComputeUpdates

IDLE

[All CurrentStatus == kPreparing]

SwPackageInventory (), GetSwClusterInfo()

> Campaign successful

VehicleCheck (True)

ACTIVATING

VEHICLE\_CHECKING do / VehicleSanityCheck

VehicleCheck (False), cancelCampaign()

All CurrentStatus == Activated

do / UCM.Activate()

All CurrentStatus == Activated

Management

transferData (),transferExit (), TransferStart

AUTOSAR AP R24-11

Successful VP check /ApprovalRequired := approvalRequired [transfer]

Approve() /ApprovalRequired :=

transferExit() /Check vehicle package integrity, available resources and dependencies

IDLE

[All CurrentStatus==kPreparing]

SwPackageInventory (), GetSwClusterInfo()

SYNCING do / ComputeUpdates

<span id="page-38-1"></span>do / Cancelling

<span id="page-38-0"></span>**[SWS\_VUCM\_01201] Sequential orchestration of campaigns**

d[V-UCM](#page-6-1) shall orchestrate at most a single campaign at any one time.c

[Any CurrentStatus == kRollingBackFailed]

*Upstream requirements:* [RS\\_VUCM\\_00043](#page-14-1)

stm DOC\_V-UCM\_StM\_TransferState

ROLLINGBACK\_FAILED

more details)

[All CurrentStatus == kPreparing]

Management

AUTOSAR AP R24-11

TRANSFERRING

Transfer finished

UPDATING

Update

start Campaign

Campaign start

Campaign aborted

Campaign failed

successful CANCELLING

**Figure 7.4: Campaign State Machine for OTA Client ([TransferState](#page-74-4) field)**

Diagrams [7.3](#page-37-0) and [7.4](#page-38-1) do not include behaviour after reset ([\[SWS\\_VUCM\\_01205\]](#page-15-5) for

39 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

transferVehiclePackage () /ApprovalRequired: =False

[SyncingDone]

<span id="page-39-4"></span>**[SWS\_VUCM\_01265] TransferState field** *Upstream requirements:* [RS\\_VUCM\\_00042](#page-13-0)

**VPM::CampaignStateType VPM::TransferState**

[kRollingBackFailed](#page-66-12) [kRollingBackFailed](#page-67-8)

[V-UCM](#page-6-1) shall provide the state of a campaign over the [Transfer-](#page-74-4)[State](#page-74-4) field of the [V-UCM](#page-6-1)'s [VehiclePackageManagement](#page-73-2) ser-

d[V-UCM](#page-6-1) shall provide the state of a campaign over the [CampaignState](#page-85-4) field of the [V-](#page-6-1) [-UCM](#page-6-1) [VehicleDriverApplicationInterface](#page-84-2) and [VehicleStateManagerIn-](#page-90-2)

There is an overview of the campaign state machine in Fig. [7.3](#page-37-0) detailing V-UCM cam-

<span id="page-39-2"></span>**[SWS\_VUCM\_01207] Trigger on [kSoftwarePackage\\_Transferring](#page-66-5) state**

dOn transition to [kSoftwarePackage\\_Transferring](#page-66-5) state and if all [UCM](#page-6-10)s part of the campaign are in kPreparing state, [V-UCM](#page-6-1) shall start or resume transferring (

40 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[kCancelling](#page-66-7) [kCancelling](#page-67-9)

vice interface following this above table

<span id="page-39-3"></span>**[SWS\_VUCM\_01203] CampaignState field** *Upstream requirements:* [RS\\_VUCM\\_00042](#page-13-0)

[kIdle](#page-66-8) [kIdle](#page-67-5) [kSyncing](#page-66-9) [kSyncing](#page-67-6) [kVehiclePackageTransferring](#page-66-4) [kTransferring](#page-67-4) [kSoftwarePackage\\_Transferring](#page-66-5) [kTransferring](#page-67-4) [kProcessing](#page-66-6) [kUpdating](#page-67-7) [kActivating](#page-66-10) [kUpdating](#page-67-7) [kVehicleChecking](#page-66-11) [kUpdating](#page-67-7)

d

c

[terface](#page-90-2).c

<span id="page-39-0"></span>**7.8.1 States**

paign states and transitions.

<span id="page-39-1"></span>**[SWS\_VUCM\_01204] Initial state**

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1) d[V-UCM](#page-6-1) shall have [kIdle](#page-66-8) default state.c

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00043](#page-14-1)

Management

TransferStart and TransferData as well as TransferExit if no streaming required) the software packages to the [UCM](#page-6-10)s according to the campaign orchestration.c

dOn transition to [kProcessing](#page-66-6) state, [V-UCM](#page-6-1) shall call ProcessSwPackage method to [UCM](#page-6-10)s to start or resume processing the software packages ready for processing

<span id="page-40-0"></span>**[SWS\_VUCM\_00210] Transferring of software packages on [kProcessing](#page-66-6) state**

dIf [V-UCM](#page-6-1) is in [kProcessing](#page-66-6) state, [V-UCM](#page-6-1) shall transfer [Software Packages](#page-6-6) to

dOn transition to [kActivating](#page-66-10) state, [V-UCM](#page-6-1) shall ask [UCM](#page-6-10)s to activate the software with Activate method call according to the campaign orchestration as configured in

dIf [V-UCM](#page-6-1) is in [kVehicleChecking](#page-66-11) state and receives the method [VehicleCheck](#page-92-6) call with parameter [vehicleCheckResolution](#page-92-7)=True, [V-UCM](#page-6-1) shall secondly commit

dOn transition to [kCancelling](#page-66-7) state, [V-UCM](#page-6-1) shall rollback (Rollback) the activated or being verified [Software Clusters](#page-6-4), and revert the processed packages (Re-

dIf [V-UCM](#page-6-1) is in [kCancelling](#page-66-7) state and the rollback of software on all [UCM](#page-6-10)s is successful (successful Rollback and transition from kRollingBack to kRolledBack), [V-UCM](#page-6-1) shall secondly commit (Finish) the software on all [UCM](#page-6-10)s part of the campaign.c

41 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-40-1"></span>**[SWS\_VUCM\_01209] Trigger on [kProcessing](#page-66-6) state** *Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00043](#page-14-1)

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00043](#page-14-1)

the [UCM](#page-6-10)s according to the campaign orchestration.c

<span id="page-40-2"></span>**[SWS\_VUCM\_01212] Trigger on [kActivating](#page-66-10) state** *Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00043](#page-14-1)

<span id="page-40-3"></span>**[SWS\_VUCM\_01214] Final action on [kVehicleChecking](#page-66-11) state**

vertProcessedSwPackages) of the [UCM](#page-6-10)s part of the campaign.c

<span id="page-40-5"></span>**[SWS\_VUCM\_01216] Final action on [kCancelling](#page-66-7) state**

(Finish) the software on all [UCM](#page-6-10)s part of the campaign.c

<span id="page-40-4"></span>**[SWS\_VUCM\_01215] Trigger on [kCancelling](#page-66-7) state**

according to the campaign orchestration.c

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

the [VehiclePackage](#page-100-0).c

Management

d[V-UCM](#page-6-1) shall subscribe to the CurrentStatus field, in order to follow the current

dIf [V-UCM](#page-6-1) is in [kIdle](#page-66-8) state for [CampaignState](#page-85-4) field, [V-UCM](#page-6-1) shall enter the [kSync](#page-66-9)[ing](#page-66-9) state for [CampaignState](#page-85-4) on a request to [GetSwClusterInfo](#page-77-2) or [SwPack-](#page-79-3)

dIf [V-UCM](#page-6-1) is in [kSyncing](#page-66-9) state for [CampaignState](#page-85-4) field, [V-UCM](#page-6-1) shall enter the [kIdle](#page-66-8) state on completion of [GetSwClusterInfo](#page-77-2) or [SwPackageInventory](#page-79-3).c

<span id="page-41-4"></span>**[SWS\_VUCM\_01220] Transition from [kIdle](#page-66-8) state to [kVehiclePackageTrans-](#page-66-4)**

dIf [V-UCM](#page-6-1) is in [kIdle](#page-66-8) state for [CampaignState](#page-85-4) field, [V-UCM](#page-6-1) shall enter the [kVe](#page-66-4)[hiclePackageTransferring](#page-66-4) state on successful completion of [TransferVehi-](#page-82-2)

<span id="page-41-5"></span>**[SWS\_VUCM\_01221] Transition from [kVehiclePackageTransferring](#page-66-4) state**

dIf [V-UCM](#page-6-1) is in [kVehiclePackageTransferring](#page-66-4) state for [CampaignState](#page-85-4) field, [V-UCM](#page-6-1) shall enter the [kCancelling](#page-66-7) state for [CampaignState](#page-85-4) on unsuccessful completion of [TransferExit](#page-81-1) ([Vehicle Package](#page-6-5)) or successful completion of [Delete-](#page-76-2)

<span id="page-41-6"></span>**[SWS\_VUCM\_01222] Transition from [kVehiclePackageTransferring](#page-66-4) state to**

dIf [V-UCM](#page-6-1) is in [kVehiclePackageTransferring](#page-66-4) state, [V-UCM](#page-6-1) shall enter the [kSoftwarePackage\\_Transferring](#page-66-5) state on successful completion of [Transfer-](#page-81-1)

42 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[Transfer](#page-76-2) ([Vehicle Package](#page-6-5)) or non recoverable error of [TransferData](#page-79-2).c

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037,](#page-13-1) [RS\\_VUCM\\_00038](#page-13-4)

<span id="page-41-1"></span>**[SWS\_VUCM\_01218] Transition from [kIdle](#page-66-8) state to [kSyncing](#page-66-9) state**

<span id="page-41-3"></span>**[SWS\_VUCM\_01219] Transition from [kSyncing](#page-66-9) state to [kIdle](#page-66-8) state**

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00033](#page-12-4)

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00039](#page-13-3)

**[kSoftwarePackage\\_Transferring](#page-66-5) state**

[Exit](#page-81-1) ([Vehicle Package](#page-6-5)).c

<span id="page-41-2"></span>**[SWS\_VUCM\_01217] Monitoring of [UCM](#page-6-10)s** *Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

campaign from the state of the [UCM](#page-6-10)s.c

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

<span id="page-41-0"></span>**7.8.2 States Transitions**

[ageInventory](#page-79-3).c

**[ferring](#page-66-4)**

[clePackage](#page-82-2).c

Management

<span id="page-42-0"></span>**[SWS\_VUCM\_01227] Transition from [kSoftwarePackage\\_Transferring](#page-66-5) state**

dIf [V-UCM](#page-6-1) is in [kSoftwarePackage\\_Transferring](#page-66-5) state for [CampaignState](#page-85-4), [V-UCM](#page-6-1) shall enter the [kCancelling](#page-66-7) state for [CampaignState](#page-85-4) on successful cancellation request ([CancelCampaign](#page-75-3)) or if there is a non recoverable transfer failure from

<span id="page-42-1"></span>**[SWS\_VUCM\_01228] Transition from [kSoftwarePackage\\_Transferring](#page-66-5) state**

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037,](#page-13-1) [RS\\_VUCM\\_00038,](#page-13-4) [RS\\_VUCM\\_-](#page-14-1)

dWhen [V-UCM](#page-6-1) is in [kSoftwarePackage\\_Transferring](#page-66-5) state for [CampaignState](#page-85-4), if all [Software Packages](#page-6-6) are ready for processing, all Software Packages from all [UCM](#page-6-10)s are at state kTransferred or at least one [Software Package](#page-6-6) started being processed by ProcessSwPackage call to one [UCM](#page-6-10) according to the campaign orches-

dIn the case there is transition from [kSoftwarePackage\\_Transferring](#page-66-5) state to [kProcessing](#page-66-6) state, the SafetyConditions for [kProcessing](#page-66-6) state shall apply even

It is integrator's responsibility to make sure in this use case that safety conditions for

<span id="page-42-3"></span>**[SWS\_VUCM\_01234] Transition from [kProcessing](#page-66-6) state to [kActivating](#page-66-10) state**

dIf [V-UCM](#page-6-1) is in [kProcessing](#page-66-6) state and all software packages of the campaign have been successfully (successful ProcessSwPackage) processed and all [UCM](#page-6-10)s part to the campaign are in the kPreparing state, [V-UCM](#page-6-1) shall enter the [kActivating](#page-66-10)

<span id="page-42-4"></span>**[SWS\_VUCM\_01236] Transition from [kProcessing](#page-66-6) state to [kCancelling](#page-66-7) state**

dIf [V-UCM](#page-6-1) is in [kProcessing](#page-66-6) state for [CampaignState](#page-85-4), [V-UCM](#page-6-1) shall enter the [kCan](#page-66-7)[celling](#page-66-7) state for [CampaignState](#page-85-4) on successful cancellation request ([CancelCam-](#page-75-3)

43 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[paign](#page-75-3)) or in case of non recoverable processing failure of one of the [UCM](#page-6-10)s.c

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037,](#page-13-1) [RS\\_VUCM\\_00038](#page-13-4)

tration, [V-UCM](#page-6-1) shall enter the [kProcessing](#page-66-6) state for [CampaignState](#page-85-4).c

<span id="page-42-2"></span>**[SWS\_VUCM\_01229] SafetyConditions while processing stream**

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037](#page-13-1)

though there are [Software Packages](#page-6-6) transferring.c

Processing will also cover safety approach of transferring.

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

**to [kCancelling](#page-66-7) state**

one of the [UCM](#page-6-10)s.c

state.c

**to [kProcessing](#page-66-6) state**

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

[00043](#page-14-1)

Management

<span id="page-43-0"></span>**[SWS\_VUCM\_01239] Transition from [kActivating](#page-66-10) state to [kCancelling](#page-66-7) state**

dIf [V-UCM](#page-6-1) is in [kActivating](#page-66-10) state for [CampaignState](#page-85-4), [V-UCM](#page-6-1) shall enter the [kCan](#page-66-7)[celling](#page-66-7) state for [CampaignState](#page-85-4) if any [UCM](#page-6-10)s part of the campaign unsuccessfully (unsuccessful Activate and transition from kVerifying to kRollingBack) com-

<span id="page-43-1"></span>**[SWS\_VUCM\_01240] Transition from [kActivating](#page-66-10) state to [kVehicleChecking](#page-66-11)**

dIf [V-UCM](#page-6-1) is in [kActivating](#page-66-10) state, [V-UCM](#page-6-1) shall enter the [kVehicleChecking](#page-66-11) state if all [UCM](#page-6-10)s part of the campaign successfully (successful Activate and transition from

<span id="page-43-2"></span>**[SWS\_VUCM\_01241] Transition from [kVehicleChecking](#page-66-11) state to [kCancelling](#page-66-7)**

dIf [V-UCM](#page-6-1) is in [kVehicleChecking](#page-66-11) state for [CampaignState](#page-85-4), and receives the method [VehicleCheck](#page-92-6) call with parameter [vehicleCheckResolution](#page-92-7)=False, [V-](#page-6-1)

<span id="page-43-3"></span>**[SWS\_VUCM\_01242] Transition from [kVehicleChecking](#page-66-11) stateto [kIdle](#page-66-8) state**

dIf [V-UCM](#page-6-1) is in [kVehicleChecking](#page-66-11) state for [CampaignState](#page-85-4) and all [UCM](#page-6-10)s part of the campaign transitioned from kCleaningUp to kPreparing, [V-UCM](#page-6-1) shall enter the

<span id="page-43-5"></span>**[SWS\_VUCM\_01282] Transition from [kVehicleChecking](#page-66-11) state to [kIdle](#page-66-8) state**

d[V-UCM](#page-6-1) shall remove locally stored Software Packages used during the current cam-

Transitioning from [kVehicleChecking](#page-66-11) state to [kIdle](#page-66-8) state means the campaign was successful, therefore stored Software Packages are not needed anymore and would anyway infringe downgrade protection as required by [SWS\_UCM\_00103].

<span id="page-43-4"></span>**[SWS\_VUCM\_01276] Transition from [kRollingBackFailed](#page-66-12) state to [kIdle](#page-66-8) state**

dIf [V-UCM](#page-6-1) is in [kRollingBackFailed](#page-66-12) state for [CampaignState](#page-85-4) field, [V-UCM](#page-6-1) shall enter the [kIdle](#page-66-8) state when all [UCM](#page-6-10) CurrentStatus fields have the update state (

44 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

*Upstream requirements:* [RS\\_VUCM\\_00043](#page-14-1)

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

UpdateStateType) set to kPreparing.c

[kIdle](#page-66-8) state for [CampaignState](#page-85-4).c

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037](#page-13-1)

kVerifying to kActivated) completed activation.c

[-UCM](#page-6-1) shall enter the [kCancelling](#page-66-7) state for [CampaignState](#page-85-4).c

pleted activation.c

**state**

**state**

paign.c

Management

<span id="page-44-4"></span>**[SWS\_VUCM\_01277] Transition from [kCancelling](#page-66-7) state to [kRollingBack-](#page-66-12)**

dIf [V-UCM](#page-6-1) is in [kCancelling](#page-66-7) state for [CampaignState](#page-85-4) field, [V-UCM](#page-6-1) shall enter the [kRollingBackFailed](#page-66-12) state when at least one [UCM](#page-6-10) CurrentStatus field transitions

dIf [V-UCM](#page-6-1) is in [kCancelling](#page-66-7) state for [CampaignState](#page-85-4) and all [UCM](#page-6-10)s part of the campaign transitioned from kCleaningUp to kPreparing, [V-UCM](#page-6-1) shall enter the

dIn case a [UCM](#page-6-10) is not reachable by [V-UCM](#page-6-1) during an update campaign (from [kVehi](#page-66-4)[clePackageTransferring](#page-66-4), [kSoftwarePackage\\_Transferring](#page-66-5), [kProcess](#page-66-6)[ing](#page-66-6), [kActivating](#page-66-10), [kVehicleChecking](#page-66-11)), [V-UCM](#page-6-1) shall transit to [kCancelling](#page-66-7)

[CancelCampaign](#page-75-3) method could be used at garage to unlock a blocked update. Details on action by [V-UCM](#page-6-1), like cleaning up the several [UCM](#page-6-10)s, changing [AUTOSAR Adap-](#page-6-2)

In case an update campaign was cancelled, a new update campaign could use again the already transferred [Software Packages](#page-6-6). [V-UCM](#page-6-1) could list transferred [Soft-](#page-6-6)

<span id="page-44-2"></span>**[SWS\_VUCM\_01244] Cancellation of an update campaign shall be possible**

dMethod [CancelCampaign](#page-75-3) from [V-UCM](#page-6-1) shall trigger a campaign cancel from [kVehiclePackageTransferring](#page-66-4), [kSoftwarePackage\\_Transferring](#page-66-5), [kPro](#page-66-6)[cessing](#page-66-6), [kActivating](#page-66-10), [kVehicleChecking](#page-66-11) states by transitioning to state [kCan-](#page-66-7)

45 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-44-1"></span>**[SWS\_VUCM\_01243] Transition from [kCancelling](#page-66-7) state to [kIdle](#page-66-8) state**

<span id="page-44-3"></span>**[SWS\_VUCM\_01246] Unreachable UCM during update campaign**

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037](#page-13-1)

[tive Platform](#page-6-2) states, etc. are implementation specific.

[ware Packages](#page-6-6) by calling the [UCM](#page-6-10)s with GetSwPackages.

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037](#page-13-1)

**[Failed](#page-66-12) state**

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

[kIdle](#page-66-8) state for [CampaignState](#page-85-4).c

state for [CampaignState](#page-85-4).c

[celling](#page-66-7).c

<span id="page-44-0"></span>**7.9 Campaign cancelling**

to kRollingBackFailed.c

Management

<span id="page-45-1"></span>**[SWS\_VUCM\_01270] New campaign disabling**

<span id="page-45-2"></span>**[SWS\_VUCM\_01271] New campaign enabling**

<span id="page-45-5"></span>**[SWS\_VUCM\_01280] Maximum campaign duration**

d[V-UCM](#page-6-1) shall remain in [kIdle](#page-66-8) or [kSyncing](#page-66-9) when a [CancelCampaign](#page-75-3) method has been called with [disableCampaign](#page-75-4) parameter set to True. The [V-UCM](#page-6-1) remains in this state (even across multiple power-down/reboot cycles) until [CancelCampaign](#page-75-3)

dMethod [AllowCampaign](#page-76-3) from [V-UCM](#page-6-1) shall reallow new campaign after a [Cancel-](#page-75-3)

d[V-UCM](#page-6-1) shall cancel the campaign when the campaign duration (time from when [V-](#page-6-1) [-UCM](#page-6-1) transitions to [kTransfer](#page-65-4), considering only the active or powered Machine time and excluding time waiting for driver approvals) exceeds [maximumDurationOfCam-](#page-100-1)

Time counter starts after [TransferVehiclePackage](#page-82-2) method call and have to be

d[CancelCampaign](#page-75-3) shall raise the error [ApplicationError](#page-6-14) [kCancelFailed](#page-93-12) in

d[CancelCampaign](#page-75-3) shall raise the error [ApplicationError](#page-6-14) [kOperationNotPer-](#page-93-11)

After campaign is finished (finish method has been sent to all [UCM](#page-6-10)s), [V-UCM](#page-6-1) should report to [Backend](#page-6-3) server status of the vehicle, with for instance updated information

46 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-45-4"></span>**[SWS\_VUCM\_01274] [CancelCampaign](#page-75-3) [kOperationNotPermitted](#page-93-11) error**

[mitted](#page-93-11) in case the [V-UCM](#page-6-1) states are at [kIdle](#page-67-5), [kSyncing](#page-67-6) or [kCancelling](#page-67-9).c

method is invoked again with the [disableCampaign](#page-75-4) parameter set with falsec

[Campaign](#page-75-3) method was called with [disableCampaign](#page-75-4) parameter set.c

persisted in order to resume after shutdown and restart of Machine.

<span id="page-45-3"></span>**[SWS\_VUCM\_01273] [CancelCampaign](#page-75-3) [kCancelFailed](#page-93-12) error**

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

*Upstream requirements:* [RS\\_VUCM\\_00043](#page-14-1)

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

<span id="page-45-0"></span>**7.10 Campaign Reporting**

of [Software Clusters](#page-6-4) present in vehicle.

case cancelling of a campaign fails.c

[paign](#page-100-1)c

Management

<span id="page-46-0"></span>**[SWS\_VUCM\_01247] Method to read History Report**

<span id="page-46-1"></span>**[SWS\_VUCM\_01248] Content of History Report**

d[V-UCM](#page-6-1) shall provide a method [GetCampaignHistory](#page-77-3) to retrieve all actions that have been performed by [V-UCM](#page-6-1) when exiting state [kUpdating](#page-67-7) from a specific time

d[V-UCM](#page-6-1) shall save the point in time when [TransferVehiclePackage](#page-82-2) method is called and the point in time when [kIdle](#page-66-8) state is entered from any state except [kSync](#page-66-9)[ing](#page-66-9) based on [timeBaseResource](#page-100-2) and the campaign result in [CampaignHistory-](#page-61-2)

The elements of [UCMHistoryVectorType](#page-66-13) [\[SWS\\_VUCM\\_00254\]](#page-66-2) are not sorted.

dIf all [approvalRequired](#page-100-3) values are false in the campaign when [V-UCM](#page-6-1) is recording campaign history, [V-UCM](#page-6-1) shall unset [driverNotified](#page-62-4) attribute otherwise set it.c

d[V-UCM](#page-6-1) shall record persistently into history the error [kUCMNotAvailableOn-](#page-63-4)[TheNetwork](#page-63-4) in case one of the UCM subordinate involved in the current campaign

d[V-UCM](#page-6-1) shall record persistently the error [kVehicleStateManagerCommunica](#page-63-7)[tionError](#page-63-7) into history in case the communication with [Vehicle State Manager](#page-6-8)

d[V-UCM](#page-6-1) shall record persistently the error [kVehicleDriverInterfaceCommuni](#page-63-8)[cationError](#page-63-8) into history in case the communication with Vehicle Driver Interface is

47 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-46-5"></span>**[SWS\_VUCM\_01279] Keep history of Driver notification during campaign**

<span id="page-46-2"></span>**[SWS\_VUCM\_01266] Subordinate Not Available On The Network**

<span id="page-46-3"></span>**[SWS\_VUCM\_01267] Vehicle State Manager Communication Error**

<span id="page-46-4"></span>**[SWS\_VUCM\_01268] Vehicle Driver Interface Communication Error**

*Upstream requirements:* [RS\\_VUCM\\_00034](#page-12-3)

*Upstream requirements:* [RS\\_VUCM\\_00034](#page-12-3)

*Upstream requirements:* [RS\\_VUCM\\_00034](#page-12-3)

*Upstream requirements:* [RS\\_VUCM\\_00034](#page-12-3)

stops offering its [Service](#page-6-11) Interface.c

*Upstream requirements:* [RS\\_VUCM\\_00034](#page-12-3)

*Upstream requirements:* [RS\\_VUCM\\_00034](#page-12-3)

is not possible.c

no longer possible.c

window.c

[Type](#page-61-2)c

Management

<span id="page-47-1"></span>**[SWS\_VUCM\_01269] Campaign cancellation history**

*Upstream requirements:* [RS\\_VUCM\\_00034,](#page-12-3) [RS\\_VUCM\\_00035](#page-12-1)

<span id="page-47-2"></span>**[SWS\_VUCM\_01283] Errors returned by UCM during campaign**

dIf [CancelCampaign](#page-75-3) method is called, [V-UCM](#page-6-1) shall record persistently the error

dWhile [V-UCM](#page-6-1) being in a campaign, if UCM returns one of the following nonrecoverable errors: [kMemoryInsufficient](#page-93-1), [kTransferFailed](#page-93-13), [kDataInsuf](#page-93-14)[ficient](#page-93-14), [kPackageFormatUnsupported](#page-93-15), [kAuthenticationFailed](#page-93-10), [kPack](#page-93-5)[ageManifestInvalid](#page-93-5), [kPackageVersionIncompatible](#page-93-16), [kPackageIncon](#page-93-17)[sistent](#page-93-17), [kOldVersion](#page-93-18), [kDependencyMissing](#page-93-19), kPersistencyAllocation-Failed, [kUpdateSessionRejected](#page-93-9), [kPrepareUpdateFailed](#page-93-20), [kVerifica](#page-93-21)[tionFailed](#page-93-21), [kSoftwareClusterMissing](#page-93-22), [kDeltaIncompatible](#page-93-23), [kCheck](#page-93-24)[sumDescriptionInvalid](#page-93-24), [kSwclRemovalDenied](#page-93-25), [V-UCM](#page-6-1) shall cancel the campaign and persistently report the error in history UCMStepErrorType.returnedError.c

[V-UCM](#page-6-1) behavior is not specified for any other error coming from UCM not listed in above requirement: the [V-UCM](#page-6-1) could recover, cancel the campaign or do something

• PUBLIC 公開

*Upstream requirements:* [RS\\_VUCM\\_00034](#page-12-3)

<span id="page-47-0"></span>**7.11 Content of Vehicle Package**

Vehicle Package

Signed ARXML file

Software Package **manifest** A

Software Package **manifest** B

OEM authentication tag

Vehicle Package manifest

**Figure 7.5: Vehicle package overview**

A [Vehicle Package](#page-6-5) is typically assembled by an OEM [Backend](#page-6-3). A [Vehicle](#page-6-5) [Package](#page-6-5) has to be modelled as a so-called [VehiclePackage](#page-100-0) which describes the content of the [Vehicle Package](#page-6-5). It contains a collection of [Software Pack](#page-6-6)[age](#page-6-6) [Manifest](#page-6-21)s extracted from [Backend](#page-6-3) packages stored in the [Backend](#page-6-3) database.

48 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[kCampaignCancelled](#page-63-9) into history.c

else.

Software Package A Signed container

SoftwareCluster A

Signed container Executables Data Manifests

Software Package Manifest

Authentication tag

Software Cluster Manifest

Authentication tag

Management

AUTOSAR AP R24-11

Software Package B Signed container

SoftwareCluster B

Signed container Executables Data Manifests

Software Package Manifest

Authentication tag

Software Cluster Manifest

Authentication tag

These [Software Package](#page-6-6)s have to be modelled as a so-called [SoftwarePack](#page-97-0)[age](#page-97-0) which describes the content of the [Software Package](#page-6-6). A [Vehicle Package](#page-6-5) contains only one [Vehicle Package](#page-6-5) [Manifest](#page-6-21). Several archive file formats could be used for the [Vehicle Package](#page-6-5) or [Software Package](#page-6-6) like .zip, gz, bz2, etc. [UCM](#page-6-10) and [V-UCM](#page-6-1) could implement several extraction algorithm compatible with several archiving formats and identify the right format to apply by analysing the file header.

It is possible that within an update campaign, several [Machine](#page-6-22) or [ECU](#page-6-7)s need to be updated/installed/removed by groups. Some [Software Clusters](#page-6-4) could require reboot of [Machine](#page-6-22) or [ECU](#page-6-7), some just a restart of [Adaptive Application](#page-6-13) or nothing (waiting passively for next reboot) to get activated. To optimize a campaign or fulfil dependencies, it could be required to activate [Software Clusters](#page-6-4) one after the other or several at once. To support all possible campaigns, the [Vehicle Pack](#page-6-5)[age](#page-6-5) includes a model describing this coordination. It also contains a way to identify the several involved [UCM](#page-6-10)s for packages distribution within the vehicle and potentially

You can find below for information purpose a description of the information that must

• Repository: uri, repository or diagnostic address, for history, tracking and security

• Vehicle Driver notifications: it might be needed to ask vehicle driver if [V-UCM](#page-6-1) can start transferring [Software Packages](#page-6-6), processing it and activating it but also

• Safety policy: safety policy index to be used as argument to subscribe a field to vehicle safety manager. With this field, [V-UCM](#page-6-1) will be informed at any time of

• Campaign orchestration: You can refer to [\[7\]](#page-7-9) for more details. This campaign model allows to group activation of several [UCM](#page-6-10)s and group [Software Pack-](#page-6-6)

dThe [Vehicle Package](#page-6-5) shall be successfully authenticated by the [V-UCM](#page-6-1) using [CryptoServiceCertificate](#page-95-2) at [TransferData](#page-79-2) or [TransferExit](#page-81-1) call before any transfer of the [Software Packages](#page-6-6), otherwise raise [ApplicationError](#page-6-14) [kOp-](#page-93-11)

49 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

inform him of the necessary safety requirements if applicable.

overwriting default [V-UCM](#page-6-1) for this specific campaign.

be contained in Vehicle Package manifest:

• Vehicle description: vehicle description

campaign if vehicle safety is met or not.

[ages](#page-6-6) processing and transferring.

[erationNotPermitted](#page-93-11).c

• [V-UCM](#page-6-1) identifiers list: defines backup [V-UCM](#page-6-1)s

<span id="page-48-0"></span>**[SWS\_VUCM\_01301] [Vehicle Package](#page-6-5) authentication** *Upstream requirements:* [RS\\_VUCM\\_00039,](#page-13-3) [RS\\_VUCM\\_00043](#page-14-1)

purposes

Management

If [Vehicle Package](#page-6-5) is not yet authenticated, [V-UCM](#page-6-1) does not accept any transfer of [Software Packages](#page-6-6) that are not confirmed to be part of Campaign for security

dIn case [Vehicle Package](#page-6-5) authentication fails at [TransferExit](#page-81-1) call, [V-UCM](#page-6-1) shall

d[V-UCM](#page-6-1) shall check dependencies based on [Vehicle Package](#page-6-5) [Manifest](#page-6-21), [Soft](#page-6-6)[ware Packages](#page-6-6) [Manifest](#page-6-21)s and information on already installed [Software Clus](#page-6-4)[ters](#page-6-4) and their dependencies retrieved from [UCM](#page-6-10)s using Package Manager service interface method GetSwClusterManifestInfo before a transfer of [Software](#page-6-6)

The vehicle dependency tree could be resolved by the backend after calling

d[V-UCM](#page-6-1) shall compute [SoftwareCluster](#page-96-0) dependency check comparing only Ma-

For [SoftwareCluster](#page-96-0) dependency check [SWS\_UCM\_00319] or [Vehicle Pack](#page-6-5)[age](#page-6-5) compatibility against [V-UCM](#page-6-1) [\[SWS\\_VUCM\\_01308\]](#page-50-6), PatchVersion and additional

The [Vehicle Package](#page-6-5) contains a [Vehicle Package](#page-6-5) manifest and [Software](#page-6-6) [Packages](#page-6-6) manifests of ARXML format in order to have interoperability between ven-

dWhen the [V-UCM](#page-6-1) receives a [Vehicle Package](#page-6-5) whose [Vehicle Package](#page-6-5) manifest and [Software Package](#page-6-6) manifests formats are not ARXML, then the [V-UCM](#page-6-1) shall return [ApplicationError](#page-6-14) [kPackageManifestInvalid](#page-93-5) from either [Transfer-](#page-79-2)[Data](#page-79-2) or [TransferExit](#page-81-1) method call and transition from [kVehiclePackageTrans-](#page-66-4)

50 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

labels of [StrongRevisionLabelString](#page-98-1) are not considered.

<span id="page-49-2"></span>**[SWS\_VUCM\_01305] [Vehicle Package](#page-6-5) format**

[ferring](#page-66-4) or [kTransferring](#page-67-4) to [kIdle](#page-66-8)c

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00043](#page-14-1)

<span id="page-49-3"></span>**[SWS\_VUCM\_01302] [Vehicle Package](#page-6-5) authentication failure**

<span id="page-49-1"></span>**[SWS\_VUCM\_01303] Dependencies between [Software Clusters](#page-6-4)**

*Upstream requirements:* [RS\\_VUCM\\_00039,](#page-13-3) [RS\\_VUCM\\_00043](#page-14-1)

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00043](#page-14-1)

<span id="page-49-0"></span>**[SWS\_VUCM\_01311] Semantic versionning**

*Upstream requirements:* [RS\\_VUCM\\_00033](#page-12-4)

jorVersion and MinorVersion.c

raise the [ApplicationError](#page-6-14) [kAuthenticationFailed](#page-93-10).c

purpose.

[Packages](#page-6-6).c

dors.

[GetSwClusterInfo](#page-77-2).

Management

<span id="page-50-5"></span>**[SWS\_VUCM\_01307] [Vehicle Package](#page-6-5) format not supported**

<span id="page-50-4"></span>**[SWS\_VUCM\_01306] [TransferExit](#page-81-1) Invalid package manifest**

*Upstream requirements:* [RS\\_VUCM\\_00039,](#page-13-3) [RS\\_VUCM\\_00043](#page-14-1)

[valid](#page-93-5) upon reception of an invalid manifest.c

sion of V-UCM expressed by [version](#page-99-4) attribute.c

<span id="page-50-0"></span>**7.12 Vehicle update security and confidentiality**

<span id="page-50-3"></span>**[SWS\_VUCM\_CONSTR\_00013] Confidential information protection**

*Upstream requirements:* [RS\\_VUCM\\_00043](#page-14-1)

use private or confidential information.

*Upstream requirements:* [RS\\_VUCM\\_00033](#page-12-4)

fore should be protected for confidentiality.

This functional cluster does not define any security events.

confidentiality protection.c

<span id="page-50-1"></span>**7.13 Reporting**

<span id="page-50-2"></span>**7.13.1 Security Events**

d[V-UCM](#page-6-1) shall return [ApplicationError](#page-6-14) [kPackageFormatUnsupported](#page-93-15) from [TransferData](#page-79-2) or [TransferExit](#page-81-1) methods call in the case the [Vehicle Package](#page-6-5)

d[TransferExit](#page-81-1) shall raise the error [ApplicationError](#page-6-14) [kPackageManifestIn-](#page-93-5)

<span id="page-50-6"></span>**[SWS\_VUCM\_01308] Check Vehicle Package version compatibility against V-**

dAt [TransferExit](#page-81-1) call, [V-UCM](#page-6-1) shall raise [ApplicationError](#page-6-14) [kPackageVer](#page-93-16)[sionIncompatible](#page-93-16) if the version for the [Vehicle Package](#page-6-5) transferred expressed by [minimumSupportedUcmMasterVersion](#page-100-4) attribute is higher than the current ver-

The methods [GetSwClusterInfo](#page-77-2), [SwPackageInventory](#page-79-3) and GetHistory could

dThe [VehiclePackageManagement](#page-73-2) and [VehicleDriverApplicationInter](#page-84-2)[face](#page-84-2) interfaces shall only be called over secure communication channel providing

The [GetSwClusterInfo](#page-77-2), [SwPackageInventory](#page-79-3), [GetCampaignHistory](#page-77-3) and [GetSwPackages](#page-78-2) methods are using data that could identify vehicle user and there-

51 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_VUCM\\_00043](#page-14-1)

format is not supported.c

**UCM version**

Management

During an update campaign [V-UCM](#page-6-1) interacts with multiple applications and [UCM](#page-6-10)'s. There are multiple events based on the response during the interaction as part of the update campaign. Therefore, it is important to provide a way to trace update campaign events within the [V-UCM](#page-6-1). The following trace points are introduced to be able to do

dWhenever [V-UCM](#page-6-1) starts receiving a [Software Package](#page-6-6) (see [\[SWS\\_VUCM\\_01177\]](#page-66-3)

dWhenever [V-UCM](#page-6-1) aborts the campaign due to failure or explicit cancel campaign request (see [\[SWS\\_VUCM\\_00181\]](#page-73-0), [\[SWS\\_VUCM\\_01244\]](#page-44-2) ), [V-UCM](#page-6-1) shall log a DltMes-

<span id="page-51-4"></span>**[SWS\_VUCM\_01314][Software Package](#page-6-6) transfer - log start of [Software Pack-](#page-6-6)**

dWhenever [V-UCM](#page-6-1) finishes processing of [Vehicle Package](#page-6-5) and starts transfer of [Software Package](#page-6-6)s to [UCM](#page-6-10) (see [\[SWS\\_VUCM\\_01177\]](#page-66-3)), [V-UCM](#page-6-1) shall log a DltMes-

<span id="page-51-5"></span>**[SWS\_VUCM\_01315] [Software Package](#page-6-6) transfer - log end of [Software Pack-](#page-6-6)**

dWhenever [V-UCM](#page-6-1) finishes transfer of [Software Package](#page-6-6)s to [UCM](#page-6-10) (see [\[SWS\\_VUCM\\_00181\]](#page-73-0) ), [V-UCM](#page-6-1) shall log a DltMessage of type SoftwarePackageTrans-

<span id="page-51-6"></span>**[SWS\_VUCM\_01316] [Vehicle Package](#page-6-5) transfer failure - log failure during trans-**

dWhenever [V-UCM](#page-6-1) detects failure in transfer of [Vehicle Package](#page-6-5) (see [\[SWS\\_VUCM\\_00181\]](#page-73-0)), [V-UCM](#page-6-1) shall log a DltMessage of type VehiclePackage-

52 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-51-0"></span>**7.13.2 Log Messages**

<span id="page-51-1"></span>**7.13.2.1 Standardized Logging**

*Upstream requirements:* [RS\\_VUCM\\_00047](#page-14-2)

*Upstream requirements:* [RS\\_VUCM\\_00047](#page-14-2)

*Upstream requirements:* [RS\\_VUCM\\_00047](#page-14-2)

*Upstream requirements:* [RS\\_VUCM\\_00047](#page-14-2)

*Upstream requirements:* [RS\\_VUCM\\_00047](#page-14-2)

sage of type SoftwarePackageTransferStarted.c

sage of type CampaignAborted.c

**[age](#page-6-6) transfer**

**[age](#page-6-6) transfer**

ferFinished.c

TransferFailed.c

**fer of [Vehicle Package](#page-6-5)**

analysis of important events during an update campaign.

), [V-UCM](#page-6-1) shall log a DltMessage of type CampaignStarted.c

<span id="page-51-2"></span>**[SWS\_VUCM\_01312] Campaign start - log start of update campaign**

<span id="page-51-3"></span>**[SWS\_VUCM\_01313] Campaign abort - log abort of update campaign**

Management

<span id="page-52-1"></span>**[SWS\_VUCM\_01317] [Software Package](#page-6-6) transfer failure - log failure during**

dWhenever [V-UCM](#page-6-1) detects failure in transfer of [Software Package](#page-6-6) (see [\[SWS\\_VUCM\\_00181\]](#page-73-0)), [V-UCM](#page-6-1) shall log a DltMessage of type SoftwarePackageTrans-

dWhenever [V-UCM](#page-6-1) starts the update process by requesting package processing to [UCM](#page-6-10) (see [\[SWS\\_VUCM\\_00181\]](#page-73-0)), [V-UCM](#page-6-1) shall log a DltMessage of type UpdateStarted.c

dWhenever update campaign fails (see [\[SWS\\_VUCM\\_00252\]](#page-62-2)), [V-UCM](#page-6-1) shall log a

dWhenever update campaign is successful (see [\[SWS\\_VUCM\\_00252\]](#page-62-2)), [V-UCM](#page-6-1) shall

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

53 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Campaign associated with vehicle package predefined text

TransferId TransferId uint8 [16] NoUnit

<span id="page-52-2"></span>**[SWS\_VUCM\_01318] Start of update - log start of update process**

<span id="page-52-3"></span>**[SWS\_VUCM\_01319] Campaign result - log failure of update campaign**

<span id="page-52-4"></span>**[SWS\_VUCM\_01320] Campaign result - log success of update campaign**

**transfer of [Software Package](#page-6-6)**

ferFailed.c

*Upstream requirements:* [RS\\_VUCM\\_00047](#page-14-2)

*Upstream requirements:* [RS\\_VUCM\\_00047](#page-14-2)

*Upstream requirements:* [RS\\_VUCM\\_00047](#page-14-2)

DltMessage of type CampaignFailed.c

*Upstream requirements:* [RS\\_VUCM\\_00047](#page-14-2)

*Upstream requirements:* [RS\\_VUCM\\_00047](#page-14-2)

DLT\_LOG\_INFO

*Status:* DRAFT

*Dlt-Message* CampaignAborted

*MessageId* 0x8000d001

*MessageType*

Campaign AssociatedWith VehiclePackage

*Info*

c

d

log a DltMessage of type CampaignSuccessful.c

<span id="page-52-0"></span>**[SWS\_VUCM\_01025] LogMessage CampaignAborted**

*Description* Message that is sent by V-UCM if the ongoing campaign is aborted.

IsAborted is aborted predefined text

Management

<span id="page-53-1"></span>**[SWS\_VUCM\_01031] LogMessage CampaignFailed**

<span id="page-53-0"></span>**[SWS\_VUCM\_01024] LogMessage CampaignStarted**

*Description* Message that is sent by V-UCM after the failure of campaign associated with vehicle package.

Campaign associated with vehicle package predefined text

failed with campaign result predefined text

*Description* Message that is sent by V-UCM after starting the campaign by receiving vehicle package.

Campaign associated with vehicle package predefined text

TransferId TransferId uint8 [16] NoUnit

HasStarted has started predefined text

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

54 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

Vehicle package shortname uint8 [encoding UTF-8] NoUnit

UCM Master resolution type uint8 [encoding UTF-8] NoUnit

*Status:* DRAFT

*Dlt-Message* CampaignFailed

*Status:* DRAFT

*Dlt-Message* CampaignStarted

*MessageId* 0x8000d000

*MessageType*

Campaign AssociatedWith VehiclePackage

*Info*

c

*Upstream requirements:* [RS\\_VUCM\\_00047](#page-14-2)

DLT\_LOG\_INFO

*MessageId* 0x8000d007

*MessageType*

VehiclePackage ShortName

Campaign AssociatedWith VehiclePackage

FailedWith CampaignResult

UCMMaster ResolutionType

c

d

*Info*

d

*Upstream requirements:* [RS\\_VUCM\\_00047](#page-14-2)

DLT\_LOG\_ERROR

Management

<span id="page-54-1"></span>**[SWS\_VUCM\_01032] LogMessage CampaignSuccessful**

*Description* Message that is sent by V-UCM after success of campaign associated with vehicle package.

Campaign associated with vehicle package predefined text

successful with campaign result predefined text

<span id="page-54-0"></span>**[SWS\_VUCM\_01029] LogMessage SoftwarePackageTransferFailed**

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

Vehicle package shortname uint8 [encoding UTF-8] NoUnit

UCM Master resolution type uint8 [encoding UTF-8] NoUnit

*Description* Message that is sent by V-UCM after failure in transferring of software package (failure in TransferData/

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

Software package shortname uint8 [encoding UTF-8] NoUnit

Transfer of software package predefined text

failed with application error code predefined text

ErrorCode Error Code uint8 [encoding UTF-8] NoUnit

55 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Status:* DRAFT

*Dlt-Message* CampaignSuccessful

*Status:* DRAFT

*MessageId* 0x8000d005

*MessageType*

SoftwarePackage ShortName

TransferOf SoftwarePackage

FailedWith ApplicationError

Code

c

*Info*

*Upstream requirements:* [RS\\_VUCM\\_00047](#page-14-2)

*Dlt-Message* SoftwarePackageTransferFailed

TransferExit).

DLT\_LOG\_ERROR

*MessageId* 0x8000d008

*MessageType*

VehiclePackage ShortName

SuccessfulWith CampaignResult

UCMMaster ResolutionType

c

d

Campaign AssociatedWith VehiclePackage

*Info*

d

*Upstream requirements:* [RS\\_VUCM\\_00047](#page-14-2)

DLT\_LOG\_INFO

Management

<span id="page-55-1"></span>**[SWS\_VUCM\_01027] LogMessage SoftwarePackageTransferFinished**

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

transferred to UCM predefined text

<span id="page-55-0"></span>**[SWS\_VUCM\_01026] LogMessage SoftwarePackageTransferStarted**

VehiclePackage Vehicle package predefined text

is processed and transfer of software packages

*Description* Message that is sent by V-UCM after it processes vehicle package and starts transferring software

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

56 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Vehicle package shortname uint8 [encoding UTF-8] NoUnit

predefined text

Software package shortname uint8 [encoding UTF-8] NoUnit

UCM module instantiation identifier uint8 [encoding UTF-8] NoUnit

*Description* Message that is sent by V-UCM after transferring software package.

SoftwarePackage Software package predefined text

*Status:* DRAFT

*MessageId* 0x8000d003

*Status:* DRAFT

*MessageId* 0x8000d002

*MessageType*

VehiclePackage ShortName

IsProcessedAnd TransferOf Software PackagesStarted

*Info*

c

*Upstream requirements:* [RS\\_VUCM\\_00047](#page-14-2)

*Dlt-Message* SoftwarePackageTransferStarted

packages to UCM.

DLT\_LOG\_INFO

started

*MessageType*

SoftwarePackage ShortName

TransferredTo UCM

UcmModule Instantiation Identifier

c

d

*Info*

d

*Upstream requirements:* [RS\\_VUCM\\_00047](#page-14-2)

*Dlt-Message* SoftwarePackageTransferFinished

DLT\_LOG\_INFO

Management

<span id="page-56-2"></span>**[SWS\_VUCM\_01030] LogMessage UpdateStarted**

*Description* Message that is sent by V-UCM after requesting package processing to UCM.

StartedForUCM started for UCM predefined text

<span id="page-56-1"></span>**[SWS\_VUCM\_01028] LogMessage VehiclePackageTransferFailed**

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Description* Message that is sent by V-UCM after failure in transferring of vehicle (failure in TransferData/Transfer

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

Transfer of vehicle package with transferid predefined text

TransferId TransferId uint8 [16] NoUnit

failed with application error code predefined text

ErrorCode Error Code uint8 [encoding UTF-8] NoUnit

57 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Software package shortname uint8 [encoding UTF-8] NoUnit

UCM module instantiation identifier uint8 [encoding UTF-8] NoUnit

Update of software package predefined text

*Status:* DRAFT

*Dlt-Message* UpdateStarted

*MessageId* 0x8000d006

*Status:* DRAFT

*Upstream requirements:* [RS\\_VUCM\\_00047](#page-14-2)

DLT\_LOG\_ERROR

*Dlt-Message* VehiclePackageTransferFailed

Exit).

*MessageId* 0x8000d004

<span id="page-56-0"></span>**7.13.3 Violation Messages**

No violation messages applicable to [V-UCM](#page-6-1)

*MessageType*

TransferOf VehiclePackage WithTransferId

FailedWith ApplicationError

Code

c

*Info*

*MessageType*

SoftwarePackage ShortName

*Info*

UpdateOf SoftwarePackage

UcmModule Instantiation Identifier

c

d

d

*Upstream requirements:* [RS\\_VUCM\\_00047](#page-14-2)

DLT\_LOG\_INFO

Management

58 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-57-0"></span>**7.13.4 Production Errors**

No production errors applicable to [V-UCM](#page-6-1)

Management

59 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-58-0"></span>**8 API specification**

There are no APIs defined in this release.

Management

«interface» Vehicle::ECU::Machine::AUTOSAR Adaptive Platform::VUCM::VPM:: VehiclePackageManagement

+ GetCampaignHistory(unsigned long, unsigned long): CampaignHistoryVectorType

+ SwPackageInventory(SwNameVersionVectorType): SwNameVersionVectorType + TransferData(TransferIdType, ByteVectorType, unsigned long): void

SWS\_VUCM\_00307

SWS\_VUCM\_00308

«dataType» VehicleUCMInfo + ucmsInfoVector: UCMIdentifiersAndVersionsType + vehicleUCMVersion: StrongRevisionLabelString requirements

«dataType» UCMIdentifiersAndVersionsType + idAndVersion: UCMIdentifierAndVersionType [1..n] requirements

+ TransferStart(SwClusterNameType, TransferIdType\*, unsigned int\*): void + TransferVehiclePackage(unsigned long, TransferIdType\*, unsigned int\*): void requirements

+ CampaignState: CampaignStateProgressInfoType + RequestedPackage: SwNameVersionType + TransferState: TransferStateType

+ GetSwClusterInfo(): SwClusterInfoVectorType + GetSwPackages(): SwPackageInfoVectorType + GetVehicleUCMInfo(): VehicleUCMInfo

«use»

+ TransferExit(TransferIdType): void

OTA Client

+ VehicleConditionCollection: VehicleConditionCollectionType

<span id="page-59-0"></span>**9 Service Interfaces**

<span id="page-59-1"></span>**9.1 Type definitions**

kIdle = 0x00

 kUpdating = 0x03 kCancelling = 0x04

SWS\_VUCM\_01178

SWS\_UCM\_00176

SWS\_VUCM\_01022

SWS\_VUCM\_00177

Tables are generated out of 'arxml' folder content.

This chapter lists all types provided by the [V-UCM](#page-6-1).

view of V-UCM types and service interfaces.

«enumeration» TransferStateType literals

 kVehiclePackageTransferring = 0x01 kSoftwarePackageTransferring = 0x02

requirements

«dataType» SwNameVersionVectorType + swNameVersionVectorType: SwNameVersionType [1..n] requirements

> «dataType» SwNameVersionType + name: SwClusterNameType + version: StrongRevisionLabelString requirements

«dataType» CampaignStateProgressInfoType + campaignState: CampaignStateType + estimatedDuration: uint32 + progress: uint8

requirements

This chapter lists all provided and required service interfaces of the [V-UCM](#page-6-1).

The following figures are informative and only meant to support reader having global

+ AllowCampaign(): void + CancelCampaign(bool): void + DeleteTransfer(TransferIdType): void

SWS\_VUCM\_00181

«service» VUCM

VSM

VPM

VehiclePackageManagement

VDI

SWS\_UCM\_00309

«dataType» UCMIdentifierAndVersionType + id: UCMIdentifierType + version: StrongRevisionLabelString requirements

(from UCM API)

**Figure 9.1: V-UCM Vehicle Package Management Service Interface**

60 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Management

«dataType» CampaignHistoryType + campaignResult: CampaignResultType + historyVector: UCMHistoryVectorType requirements

«dataType» CampaignHistoryVectorType + campaignHistory: CampaignHistoryType [1..n] requirements

> «enumeration» VUCMResolutionType literals

«dataType» VUCMResolutionVectorType + UcmMasterResolution: VUCMResolutionType requirements

requirements

«dataType» VehiclePackageDescriptionType + estimatedDurationOfCampaign: unint64

 kInvalidVehiclePackageManifest = 0x02 kUCMNotAvailableOnTheNetwork = 0x03 kVehicleStateManagerCommunicationError = 0x04 kVehicleDriverInterfaceCommunicationError = 0x05

> + purposeOfUpdate: String + swPackageDesc: SwPackageDescType requirements

SWS\_VUCM\_01140

«dataType» CampaignResultType + campaignResolution: VUCMResolutionVectorType

requirements

+ campaignResolutionTime: uint64 + campaignStartTime: uint64 + driverNotified: bool

+ UCMStepError: UCMStepErrorType

SWS\_VUCM\_00304

SWS\_VUCM\_00252

 kCampaignCancelled = 0x06 kUnsupportedSafetyCondition = 0x07 kRollingBackFailed = 0x08

 kSuccess = 0x00 kUCMError = 0x01

SWS\_VUCM\_00256

SWS\_VUCM\_00251

SWS\_VUCM\_00296

«dataType» UCMHistoryVectorType + history: UCMHistoryType [1..n] requirements SWS\_VUCM\_00254

«dataType» UCMHistoryType + UCMHistory: HistoryVectorType + UCMid: UCMIdentifierType requirements SWS\_VUCM\_00290

«enumeration» CampaignStateType literals

 kVehiclePackageTransferring = 0x02 kSoftwarePackageTransferring = 0x03

requirements

+ CampaignState: CampaignStateProgressInfoType + VehicleConditionCollection: VehicleConditionCollectionType

+ GetSwClusterInfo(): SwClusterInfoVectorType + GetSwPackageDescription(): SwPackageDescVectorType + GetVehiclePackageDescription(): VehiclePackageDescriptionType + ReportUnsupportedSafetyConditions(VehicleConditionCollectionType): void requirements

«dataType» SwPackageDescVectorType + swPackageDescription: SwPackageDescType [1..n] requirements

«enumeration» SoftwarePackageStepType literals kTransfer = 0x00 kProcess = 0x01 kActivate = 0x02 requirements SWS\_VUCM\_00255

«dataType» SwPackageDescType

+ swDesc: SwNameVersionType + typeApproval: String requirements SWS\_VUCM\_00268

> «enumeration» UCM API::ResultType literals

 kActivatedAndRolledBack = 0x01 kVerificationFailed = 0x02 requirements

kActivated = 0x00

SWS\_UCM\_00133

+ duration: unit32 + license: String + packageAction: ActionType + releaseNotes: String + size: uint64

SWS\_VUCM\_00269

«interface» VehicleDriverApplicationInterface

«service» VUCM

VSM

VPM

Vehicle Driver Interface

«use»

ara:: com

VDI VehicleDriverApplicationInterface

> «dataType» UCMStepErrorType

«dataType» UCMStepErrorVectorType + UCMStepError: UCMStepErrorType requirements

SWS\_VUCM\_00291

«dataType» HistoryType

+ version: StrongRevisionLabelString requirements

(from UCM API)

«dataType» HistoryVectorType + history: HistoryType [1..n] requirements SWS\_UCM\_00135

(from UCM API)

+ softwarePackageStep: SoftwarePackageStepType

requirements

**Figure 9.2: V-UCM Vehicle Driver Application Interface**

61 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

+ returnedError: uint8

SWS\_UCM\_00134

+ action: ActionType + failureError: uint64 + name: SwClusterNameType + resolution: ResultType + time: uint64

«enumeration» UCM API::ActionType literals kUpdate = 0x00 kInstall = 0x01 kRemove = 0x02 kUpdateConfiguration = 0x03 requirements SWS\_UCM\_00132

SWS\_VUCM\_00253

+ UCMid: UCMIdentifierType

+ GetCampaignHistory(unsigned long, unsigned long): CampaignHistoryVectorType

 kIdle = 0x00 kSyncing = 0x01

 kProcessing = 0x04 kActivating = 0x05 kVehicleChecking = 0x06 kCancelling = 0x07

SWS\_VUCM\_01177

+ ApprovalRequired: bool

+ AllowCampaign(): void + Approve(): void + CancelCampaign(bool): void

SWS\_VUCM\_00182

Management

«dataType» VehicleConditionType + condition: SafetyConditionType + safetyState: SafetyStateType requirements

«dataType» VehicleConditionCollectionType + vehicleConditionCollection: VehicleConditionType [1..n] requirements

SWS\_VUCM\_01310

«service» VUCM

**Figure 9.3: V-UCM Vehicle State Manager Interface**

<span id="page-61-1"></span>**[SWS\_VUCM\_00251] Definition of ImplementationDataType CampaignHistory**

<span id="page-61-2"></span>historyVector [UCMHistoryVectorType](#page-66-13)

62 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

repository UriString

VSM

VehicleStateManagerInterface

«primitive» SafetyConditionType requirements SWS\_VUCM\_01114

VPM

SWS\_VUCM\_01309

VDI

«enumeration» CampaignStateType literals

+ CampaignState: CampaignStateType

Vehicle State Manager

«use»

+ VehicleCheck(bool): void

«interface» Vehicle::ECU::Machine::AUTOSAR Adaptive Platform::VUCM: :VSM::VehicleStateManagerInterface

+ VehicleConditionCollection: VehicleConditionCollectionType + PublishSafetyState(VehicleConditionCollectionType): void

requirements

 kVehiclePackageTransferring = 0x02 kSoftwarePackageTransferring = 0x03

requirements

<span id="page-61-0"></span>**9.1.1 CampaignHistoryType**

*Upstream requirements:* [RS\\_VUCM\\_00034](#page-12-3)

*Name* CampaignHistoryType

*Description* Campaign history

*Sub-elements* campaignResult [CampaignResultType](#page-62-5)

*Namespace* ara::vucm *Kind* STRUCTURE

*Derived from* -

 kIdle = 0x00 kSyncing = 0x01

SWS\_VUCM\_00183

 kProcessing = 0x04 kActivating = 0x05 kVehicleChecking = 0x06 kCancelling = 0x07

SWS\_VUCM\_01177

**Type**

d

c

Management

AUTOSAR AP R24-11

«enumeration» SafetyStateType literals Safe = 0x00 NotSafe = 0x01 NotSupported = 0x02 requirements SWS\_VUCM\_01138

<span id="page-62-3"></span>**[SWS\_VUCM\_00296] Definition of ImplementationDataType CampaignHistory**

<span id="page-62-2"></span>**[SWS\_VUCM\_00252] Definition of ImplementationDataType CampaignResult**

<span id="page-62-5"></span>UCMStepError [UCMStepErrorVectorType](#page-64-5)

BaseResourceMapping.timeBaseResource

*Description* Campaign Resolution. UCM gets time from Time Sync Functional Cluster via UcmToTime

63 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

campaignStartTime uint64\_t campaignResolutionTime uint64\_t

<span id="page-62-0"></span>**9.1.2 CampaignHistoryVectorType**

*Upstream requirements:* [RS\\_VUCM\\_00034](#page-12-3)

*Namespace* ara::vucm

*Derived from* -

<span id="page-62-1"></span>**9.1.3 CampaignResultType**

*Upstream requirements:* [RS\\_VUCM\\_00034](#page-12-3)

*Name* CampaignResultType

*Sub-elements* campaignResolution [VUCMResolutionVectorType](#page-63-10)

<span id="page-62-4"></span>driverNotified bool

*Namespace* ara::vucm *Kind* STRUCTURE

*Derived from* -

<span id="page-62-6"></span>*Name* CampaignHistoryVectorType

*Kind* VECTOR <[CampaignHistoryType](#page-61-2)>

*Description* Represents a list of Campaign history

**VectorType**

d

c

**Type**

d

c

Management

<span id="page-63-3"></span>**[SWS\_VUCM\_00304] Definition of ImplementationDataType VUCMResolution**

<span id="page-63-2"></span>**[SWS\_VUCM\_00256] Definition of ImplementationDataType VUCMResolution**

<span id="page-63-5"></span>0x02 Vehicle Package manifest is invalid

<span id="page-63-7"></span>0x04 Communication error with Vehicle State Manager

<span id="page-63-9"></span><span id="page-63-8"></span><span id="page-63-6"></span>0x05 Communication error with Vehicle Driver Interface

0x03 UCM subordinate not reachable

kUnsupportedSafetyCondition 0x07 Safety condition not supported by Vehicle Driver Interface Adaptive Application kRollingBackFailed 0x08 One UCM failed to revert changes introduced with processed packages.

64 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-63-0"></span>**9.1.4 VUCMResolutionVectorType**

*Upstream requirements:* [RS\\_VUCM\\_00034](#page-12-3)

*Namespace* ara::vucm

<span id="page-63-1"></span>**9.1.5 VUCMResolutionType**

*Derived from* -

<span id="page-63-10"></span>*Name* VUCMResolutionVectorType

*Description* Vector of V-UCM errors

*Upstream requirements:* [RS\\_VUCM\\_00034](#page-12-3)

*Name* VUCMResolutionType

*Kind* TYPE\_REFERENCE

*Description* Campaign resolution

*Range / Symbol Limit Description*

kUCMError 0x01 UCM error

kSuccess 0x00 Successful campaign

kCampaignCancelled 0x06 Campaign was cancelled

*Namespace* ara::vucm

*Derived from* uint8\_t

kInvalidVehiclePackage

kUCMNotAvailableOnThe

kVehicleStateManager CommunicationError

kVehicleDriverInterface CommunicationError

Manifest

<span id="page-63-4"></span>Network

c

*Kind* VECTOR <[VUCMResolutionType](#page-63-5)>

**VectorType**

d

c

**Type**

d

Management

<span id="page-64-3"></span>**[SWS\_VUCM\_00291] Definition of ImplementationDataType UCMStepErrorVector**

<span id="page-64-2"></span>**[SWS\_VUCM\_00253] Definition of ImplementationDataType UCMStepErrorType**

<span id="page-64-4"></span>softwarePackageStep [SoftwarePackageStepType](#page-65-5)

65 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

returnedError uint8\_t

<span id="page-64-0"></span>**9.1.6 UCMStepErrorVectorType**

*Upstream requirements:* [RS\\_VUCM\\_00034](#page-12-3)

<span id="page-64-5"></span>*Name* UCMStepErrorVectorType

*Description* Vector of UCM's errors

*Upstream requirements:* [RS\\_VUCM\\_00034](#page-12-3)

*Name* UCMStepErrorType

*Sub-elements* ucmId UCMIdentifierType

*Namespace* ara::vucm *Kind* STRUCTURE

*Description* UCM Error

*Derived from* -

*Kind* VECTOR <[UCMStepErrorType](#page-64-4)>

*Namespace* ara::vucm

*Derived from* -

<span id="page-64-1"></span>**9.1.7 UCMStepErrorType**

**Type**

d

c

d

c

Management

<span id="page-65-2"></span>**[SWS\_VUCM\_00255] Definition of ImplementationDataType SoftwarePackage**

<span id="page-65-3"></span>**[SWS\_VUCM\_00290] Definition of ImplementationDataType UCMHistoryType**

<span id="page-65-6"></span>historyVector HistoryVectorType

66 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-65-0"></span>**9.1.8 SoftwarePackageStepType**

*Upstream requirements:* [RS\\_VUCM\\_00034](#page-12-3)

*Kind* TYPE\_REFERENCE

*Upstream requirements:* [RS\\_VUCM\\_00034](#page-12-3)

*Name* UCMHistoryType *Namespace* ara::vucm *Kind* STRUCTURE

*Description* History of an UCM

*Sub-elements* ucmId UCMIdentifierType

*Namespace* ara::vucm

*Derived from* uint8\_t

<span id="page-65-1"></span>**9.1.9 UCMHistoryType**

*Derived from* -

<span id="page-65-5"></span>*Name* SoftwarePackageStepType

*Range / Symbol Limit Description*

*Description* UCM Software Package step at which error occurred

<span id="page-65-4"></span>kTransfer 0x00 Software Package transfer kProcess 0x01 Software Package processing kActivate 0x02 Software Cluster activation

**StepType**

d

c

d

c

Management

<span id="page-66-2"></span>**[SWS\_VUCM\_00254] Definition of ImplementationDataType UCMHistoryVector**

<span id="page-66-3"></span>**[SWS\_VUCM\_01177] Definition of ImplementationDataType CampaignStateType**

<span id="page-66-8"></span>kIdle 0x00 V-UCM is ready to start a software update campaign.

kVehiclePackageTransferring 0x02 A vehicle package is being transferred to V-UCM.

<span id="page-66-9"></span>kSyncing 0x01 V-UCM is providing the list of installed SWCLs (GetSwClusterInfo) or

<span id="page-66-6"></span>kProcessing 0x04 The processing of software packages on UCM subordinates is

<span id="page-66-7"></span>kCancelling 0x07 V-UCM is rolling-back the activated SWCLs on the UCM subordinates.

67 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-66-11"></span><span id="page-66-10"></span>kActivating 0x05 The activation of SWCLs on UCM subordinates is ongoing. kVehicleChecking 0x06 V-UCM is performing post-activation checks (OEM specific).

<span id="page-66-12"></span>kRollingBackFailed 0x08 One UCM failed to revert changes introduced with processed packages.

<span id="page-66-14"></span>computing the list of SWCLs to install (SwPackageInventory).

ongoing. The transferring of software packages may still occur.

<span id="page-66-4"></span>0x03 V-UCM is transferring software packages to the UCM subordinates.

<span id="page-66-0"></span>**9.1.10 UCMHistoryVectorType**

*Upstream requirements:* [RS\\_VUCM\\_00034](#page-12-3)

<span id="page-66-13"></span>*Name* UCMHistoryVectorType

*Kind* VECTOR <[UCMHistoryType](#page-65-6)>

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00042](#page-13-0)

*Description* Vector of UCM sub histories

*Namespace* ara::vucm

*Derived from* -

<span id="page-66-1"></span>**9.1.11 CampaignStateType**

*Name* CampaignStateType

*Kind* TYPE\_REFERENCE

*Description* Represents the status of Campaign. *Range / Symbol Limit Description*

*Namespace* ara::vucm

*Derived from* uint8\_t

<span id="page-66-5"></span>kSoftwarePackage\_ Transferring

**Type**

d

c

d

c

Management

<span id="page-67-2"></span>**[SWS\_VUCM\_01022] Definition of ImplementationDataType CampaignState**

<span id="page-67-0"></span>**9.1.12 CampaignStateProgressInfoType**

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00042](#page-13-0)

*Name* CampaignStateProgressInfoType

*Sub-elements* campaignState [CampaignStateType](#page-66-14)

<span id="page-67-11"></span>progress uint8\_t

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00042](#page-13-0)

*Description* Represents the state of an update from OTA Client perspective.

<span id="page-67-5"></span>kIdle 0x00 V-UCM is ready to start a software update campaign.

<span id="page-67-7"></span><span id="page-67-4"></span>kTransferring 0x02 Vehicle or Software Packages are being transferred. kUpdating 0x03 Software Clusters are being updated in the vehicle.

<span id="page-67-6"></span>kSyncing 0x01 V-UCM is providing the list of installed SWCLs (GetSwClusterInfo) or

<span id="page-67-9"></span><span id="page-67-8"></span>kCancelling 0x04 An error occurred, campaign is being cancelled, reverting changes. kRollingBackFailed 0x05 One UCM failed to revert changes introduced with processed packages.

68 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-67-10"></span>computing the list of SWCLs to install (SwPackageInventory).

estimatedDuration uint32\_t

state of the V-UCM state machine.

*Description* Provides state and progress information of the work done in current campaign. The

<span id="page-67-3"></span>**[SWS\_VUCM\_01178] Definition of ImplementationDataType TransferStateType**

progress is set to a value representing the progress between 0% and 100% (0x00 ... 0x64). The estimatedDuration is set in seconds, where 0 determines that no estimation is available if the progress in not equal to 100%. The campaignState is set to the current

*Namespace* ara::vucm *Kind* STRUCTURE

*Derived from* -

<span id="page-67-1"></span>**9.1.13 TransferStateType**

*Name* TransferStateType

*Kind* TYPE\_REFERENCE

*Range / Symbol Limit Description*

*Namespace* ara::vucm

*Derived from* uint8\_t

**ProgressInfoType**

d

c

d

c

Management

<span id="page-68-2"></span>**[SWS\_VUCM\_01114] Definition of ImplementationDataType SafetyConditionType**

<span id="page-68-3"></span>**[SWS\_VUCM\_01309] Definition of ImplementationDataType VehicleCondition**

69 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-68-0"></span>**9.1.14 SafetyConditionType**

d

c

d

c

**CollectionType**

*Upstream requirements:* [RS\\_VUCM\\_00037](#page-13-1)

<span id="page-68-4"></span>*Name* SafetyConditionType

*Description* The type of the Safety Conditions.

<span id="page-68-1"></span>**9.1.15 VehicleConditionCollectionType**

*Upstream requirements:* [RS\\_VUCM\\_00037](#page-13-1)

*Namespace* ara::vucm

*Derived from* -

<span id="page-68-5"></span>*Name* VehicleConditionCollectionType

*Kind* VECTOR <[VehicleConditionType](#page-69-5)>

*Description* Represents a dynamic size array of vehicle safety conditions.

*Namespace* ara::vucm *Kind* STRING *Derived from* -

Management

<span id="page-69-3"></span>**[SWS\_VUCM\_01310] Definition of ImplementationDataType VehicleCondition**

<span id="page-69-2"></span>**[SWS\_VUCM\_01138] Definition of ImplementationDataType SafetyStateType**

70 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-69-0"></span>**9.1.16 VehicleConditionType**

*Upstream requirements:* [RS\\_VUCM\\_00037](#page-13-1)

*Name* VehicleConditionType

*Upstream requirements:* [RS\\_VUCM\\_00037](#page-13-1)

<span id="page-69-6"></span>*Name* SafetyStateType *Namespace* ara::vucm

*Derived from* uint8\_t

*Kind* TYPE\_REFERENCE

<span id="page-69-4"></span>*Description* Represents the vehicle safety state. *Range / Symbol Limit Description* Safe 0x00 Safe Safety State. NotSafe 0x01 Not safe Safety State. NotSupported 0x02 Unsupported Safety State.

*Sub-elements* condition [SafetyConditionType](#page-68-4)

*Description* Safety state of one safety condition.

<span id="page-69-5"></span>state [SafetyStateType](#page-69-6)

*Namespace* ara::vucm *Kind* STRUCTURE

*Derived from* -

<span id="page-69-1"></span>**9.1.17 SafetyStateType**

**Type**

d

c

d

c

Management

<span id="page-70-3"></span>**[SWS\_VUCM\_00177] Definition of ImplementationDataType SwNameVersionVec-**

<span id="page-70-0"></span>**9.1.18 SwNameVersionVectorType**

*Upstream requirements:* [RS\\_VUCM\\_00037](#page-13-1)

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

*Name* VehicleUCMInfo *Namespace* ara::vucm *Kind* STRUCTURE

*Namespace* ara::vucm

*Derived from* -

<span id="page-70-1"></span>**9.1.19 VehicleUCMInfo**

*Derived from* -

<span id="page-70-5"></span>*Name* SwNameVersionVectorType

*Kind* VECTOR <SwNameVersionType>

*Description* Represents a dynamic size array of Software Name and Version

*Sub-elements* vehicleUCMVersion StrongRevisionLabelString

<span id="page-70-2"></span>**[SWS\_VUCM\_00307] Definition of ImplementationDataType VehicleUCMInfo**

<span id="page-70-4"></span>ucmsInfoVector [UCMIdentifiersAndVersionsType](#page-71-4)

71 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Description* Represents version information of Vehicle UCM and a dynamic size array of UCM

subordinates Identifer and Version.

**torType**

d

c

d

c

Management

<span id="page-71-3"></span>**[SWS\_VUCM\_00308] Definition of ImplementationDataType UCMIdentifiersAnd**

*Description* Represents a vector of UCM Module Instantiation numbers and versions of UCMs.

<span id="page-71-2"></span>**[SWS\_VUCM\_00268] Definition of ImplementationDataType SwPackageDesc**

*Description* Contains general information related to SoftwarePackage that can be used by Human

72 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-71-0"></span>**9.1.20 UCMIdentifiersAndVersionsType**

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

*Namespace* ara::vucm

<span id="page-71-1"></span>**9.1.21 SwPackageDescType**

*Upstream requirements:* [RS\\_VUCM\\_00033](#page-12-4)

*Name* SwPackageDescType

*Sub-elements* swDesc SwNameVersionType

<span id="page-71-5"></span>packageAction ActionType

duration uint32\_t typeApproval StringType license StringType releaseNotes StringType

size uint64\_t

Interface.

*Namespace* ara::vucm *Kind* STRUCTURE

*Derived from* -

*Derived from* -

*Name* UCMIdentifiersAndVersionsType

*Kind* VECTOR <UCMIdentifierAndVersionType>

**VersionsType**

d

c

**Type**

d

c

<span id="page-71-4"></span>Management

<span id="page-72-4"></span>**[SWS\_VUCM\_00269] Definition of ImplementationDataType SwPackageDescVec-**

<span id="page-72-5"></span>**[SWS\_VUCM\_01140] Definition of ImplementationDataType VehiclePackageDe-**

<span id="page-72-0"></span>**9.1.22 SwPackageDescVectorType**

*Upstream requirements:* [RS\\_VUCM\\_00033](#page-12-4)

*Namespace* ara::vucm

*Derived from* -

<span id="page-72-6"></span>*Name* SwPackageDescVectorType

<span id="page-72-1"></span>**9.1.23 VehiclePackageDescriptionType**

*Upstream requirements:* [RS\\_VUCM\\_00033](#page-12-4)

<span id="page-72-2"></span>**9.2 Provided Service Interfaces**

<span id="page-72-3"></span>**9.2.1 Vehicle Package Management**

*Namespace* ara::vucm *Kind* STRUCTURE

*Derived from* -

*Name* VehiclePackageDescriptionType

*Sub-elements* estimatedDurationOfCampaign uint64\_t

Interface.

<span id="page-72-7"></span>purposeOfUpdate StringType

swPackageDesc [SwPackageDescVectorType](#page-72-6)

*Description* Contains the general information from the Vehicle Package that can be used by Human

This chapter lists all provided service interfaces of the [V-UCM](#page-6-1) to OTA Client Adaptive

73 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Kind* VECTOR <[SwPackageDescType](#page-71-5)>

*Description* Represents a dynamic size array of SwPackageDescType.

**torType**

d

c

d

c

Application.

Port

**scriptionType**

Management

<span id="page-73-1"></span>**[SWS\_VUCM\_00178] Definition of Port VehiclePackageManagement provided by**

*Kind* ProvidedPort *Interface* [VehiclePackageManagement](#page-73-2) *Description* Provide services like receiving and dispatching packages, provide history and status of update

<span id="page-73-0"></span>**[SWS\_VUCM\_00181] Definition of ServiceInterface VehiclePackageManagement** *Upstream requirements:* [RS\\_VUCM\\_00033,](#page-12-4) [RS\\_VUCM\\_00034,](#page-12-3) [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_-](#page-13-3) [00039,](#page-13-3) [RS\\_VUCM\\_00042,](#page-13-0) [RS\\_VUCM\\_00043](#page-14-1)

74 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

**functional cluster VUCM**

d

c

d

c

*Variation*

Service Interface

*Upstream requirements:* [RS\\_VUCM\\_00035](#page-12-1)

campaigns, generally used by OTA Client.

*Name* VehiclePackageManagement

*Name* VehiclePackageManagement

<span id="page-73-2"></span>• [CampaignState](#page-74-5) • [RequestedPackage](#page-74-3)

• [AllowCampaign](#page-76-3) • [DeleteTransfer](#page-76-2) • [GetCampaignHistory](#page-77-3) • [GetSwClusterInfo](#page-77-2) • [GetSwPackages](#page-78-2) • [GetVehicleUCMInfo](#page-78-3) • [SwPackageInventory](#page-79-3)

• [TransferData](#page-79-2) • [TransferExit](#page-81-1) • [TransferStart](#page-82-3)

• [TransferVehiclePackage](#page-82-2)

• [VehicleConditionCollection](#page-75-2)

*Namespace* ara::vucm *Version* 1.0

*Fields* • [TransferState](#page-74-4)

*Methods* • [CancelCampaign](#page-75-3)

Management

<span id="page-74-0"></span>**[SWS\_VUCM\_01156] Definition of Field VehiclePackageManagement.Transfer**

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00036,](#page-13-2) [RS\\_VUCM\\_00042,](#page-13-0) [RS\\_VUCM\\_-](#page-14-1)

<span id="page-74-1"></span>**[SWS\_VUCM\_01157] Definition of Field VehiclePackageManagement.Campaign**

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00036,](#page-13-2) [RS\\_VUCM\\_00042,](#page-13-0) [RS\\_VUCM\\_-](#page-14-1)

<span id="page-74-2"></span>**[SWS\_VUCM\_01158] Definition of Field VehiclePackageManagement.Requested**

*Description* Software Package to be transferred to V-UCM, containing Software Package name and version as

5

75 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-74-4"></span>[00043](#page-14-1)

[VehiclePackageManagement](#page-73-2)

<span id="page-74-5"></span>[00043](#page-14-1)

[VehiclePackageManagement](#page-73-2)

*Description* The current status of Campaign from an OTA Client perspective.

**State**

*Field* TransferState

*Field* CampaignState

*Version* 1.0

*HasGetter* true *HasNotifier* true *HasSetter* false

*Enclosing Service Interface*

**Package**

c

d

*Description* The current status of Campaign.

*Type* [CampaignStateProgressInfoType](#page-67-11)

*Upstream requirements:* [RS\\_VUCM\\_00043](#page-14-1)

<span id="page-74-3"></span>defined in Vehicle Package.

*Field* RequestedPackage

*Version* 1.0

*Type* [TransferStateType](#page-67-10)

*Version* 1.0

*HasGetter* true *HasNotifier* true *HasSetter* false

*Enclosing Service Interface*

c

d

**State**

d

Management

4

<span id="page-75-1"></span>**[SWS\_VUCM\_01159] Definition of Field VehiclePackageManagement.Vehicle**

<span id="page-75-0"></span>**[SWS\_VUCM\_01160] Definition of Method VehiclePackageManagement.Cancel**

The operation is not supported in the current context.

5

76 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037,](#page-13-1) [RS\\_VUCM\\_00043](#page-14-1)

*Description* This method aborts an ongoing campaign processing of a Vehicle Package.

Cancel failed.

*Description* To forbid new campaign

*Type* SwNameVersionType

[VehiclePackageManagement](#page-73-2)

*Upstream requirements:* [RS\\_VUCM\\_00038,](#page-13-4) [RS\\_VUCM\\_00043](#page-14-1)

*Description* A set of safety conditions along with their corresponding states.

<span id="page-75-2"></span>[VehiclePackageManagement](#page-73-2)

*HasGetter* true *HasNotifier* true *HasSetter* false

**ConditionCollection**

*Version* 1.0

*HasGetter* true *HasNotifier* true *HasSetter* false

*Enclosing Service Interface*

**Campaign**

*Parameter*

*Application Errors*

*Application*

*Method* CancelCampaign

<span id="page-75-4"></span><span id="page-75-3"></span>disableCampaign

*Variation*

[kOpera](#page-93-11)[tionNotPer](#page-93-11)[mitted](#page-93-11)

*Errors* [kCancelFailed](#page-93-12)

*Type* bool

*Direction* IN

*Version* 1.0 *FireAndForget* false

c

d

*Field* VehicleConditionCollection

*Type* [VehicleConditionCollectionType](#page-68-5)

*Enclosing Service Interface*

c

d

Management

4

<span id="page-76-0"></span>**[SWS\_VUCM\_01161] Definition of Method VehiclePackageManagement.Allow**

<span id="page-76-1"></span>**[SWS\_VUCM\_01162] Definition of Method VehiclePackageManagement.Delete**

*Description* Transfer ID of the currently running request.

The Transfer ID is invalid.

The operation is not supported in the current context.

77 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037,](#page-13-1) [RS\\_VUCM\\_00043](#page-14-1)

[VehiclePackageManagement](#page-73-2)

<span id="page-76-3"></span>[VehiclePackageManagement](#page-73-2)

*Enclosing Service Interface*

**Campaign**

*Enclosing Service Interface*

**Transfer**

*Parameter*

*Application Errors*

*Application Errors*

*Enclosing Service Interface*

c

*Method* AllowCampaign

*Method* DeleteTransfer

<span id="page-76-2"></span>id

*Variation*

[kOpera](#page-93-11)[tionNotPer](#page-93-11)[mitted](#page-93-11)

*Direction* IN

[VehiclePackageManagement](#page-73-2)

[kTransferId-](#page-93-26)[Invalid](#page-93-26)

*Version* 1.0 *FireAndForget* false

*Version* 1.0 *FireAndForget* false

*Description* To allow a new campaign to start

*Upstream requirements:* [RS\\_VUCM\\_00043](#page-14-1)

*Description* Delete a transferred Software or Vehicle Package.

*Type* TransferIdType

c

d

c

d

Management

<span id="page-77-1"></span>**[SWS\_VUCM\_01167] Definition of Method VehiclePackageManagement.GetCam-**

*Description* The history of all actions that have been performed by V-UCM.

UCM subordinate not available on the network

<span id="page-77-0"></span>**[SWS\_VUCM\_01168] Definition of Method VehiclePackageManagement.GetSw**

*Description* This method returns the information of the Software Clusters present in the Adaptive Platform,

*Description* List of installed SoftwareClusters that are in state kPresent.

5

78 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-77-2"></span>aggregated from UCM Subordinates or Flashing Adapters.

*Type* SwClusterInfoVectorType

*Description* Getter method to retrieve all actions that have been performed by V-UCM.

*Description* Earliest timestamp (inclusive)

*Description* Latest timestamp (exclusive)

*Type* [CampaignHistoryVectorType](#page-62-6)

*Type* uint64\_t

*Type* uint64\_t

*Direction* IN

*Direction* IN campaignHistory

*Direction* OUT

[VehiclePackageManagement](#page-73-2)

**paignHistory**

*Version* 1.0 *FireAndForget* false

*Parameter*

*Parameter*

*Parameter*

*Application Errors*

*Enclosing Service Interface*

**ClusterInfo**

c

d

d

*Upstream requirements:* [RS\\_VUCM\\_00034](#page-12-3)

<span id="page-77-3"></span>timestampGE

*Variation*

*Variation*

*Variation*

[kUCMNo](#page-93-6)[tAvail](#page-93-6)[ableOn-](#page-93-6)[TheNetwork](#page-93-6)

*Upstream requirements:* [RS\\_VUCM\\_00033](#page-12-4)

*Method* GetSwClusterInfo

swInfo

*Version* 1.0 *FireAndForget* false

*Parameter*

timestampLT

*Method* GetCampaignHistory

Management

4

UCM subordinate not available on the network

<span id="page-78-0"></span>**[SWS\_VUCM\_01169] Definition of Method VehiclePackageManagement.GetSw**

*Description* This method returns the Software Packages that are part of current campaign handled by V-UCM.

UCM subordinate not available on the network

<span id="page-78-1"></span>**[SWS\_VUCM\_01170] Definition of Method VehiclePackageManagement.GetVehi-**

*Description* This method returns Vehicle UCM version and list of UCM Indentifiers and Versions.

<span id="page-78-3"></span>*Description* version of available Vehicle UCM and UCM subordinates. 5

79 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Variation*

[kUCMNo](#page-93-6)[tAvail](#page-93-6)[ableOn-](#page-93-6)[TheNetwork](#page-93-6)

*Application Errors*

*Enclosing Service Interface*

**Packages**

*Parameter*

*Application Errors*

*Enclosing Service Interface*

**cleUCMInfo**

*Version* 1.0 *FireAndForget* false

c

d

*Method* GetSwPackages

<span id="page-78-2"></span>packages

*Variation*

[kUCMNo](#page-93-6)[tAvail](#page-93-6)[ableOn-](#page-93-6)[TheNetwork](#page-93-6)

*Upstream requirements:* [RS\\_VUCM\\_00033](#page-12-4)

*Method* GetVehicleUCMInfo

*Parameter* vehicleUCMInfo

*Direction* OUT

[VehiclePackageManagement](#page-73-2)

*Version* 1.0 *FireAndForget* false

c

d

*Direction* OUT

[VehiclePackageManagement](#page-73-2)

*Upstream requirements:* [RS\\_VUCM\\_00033,](#page-12-4) [RS\\_VUCM\\_00042](#page-13-0)

*Description* List of Software Packages. *Type* SwPackageInfoVectorType Management

4

<span id="page-79-0"></span>**[SWS\_VUCM\_01171] Definition of Method VehiclePackageManagement.SwPack-**

*Description* List of available Software Packages in Backend corresponding to VIN.

UCM subordinate not available on the network

<span id="page-79-1"></span>**[SWS\_VUCM\_01163] Definition of Method VehiclePackageManagement.Transfer**

<span id="page-79-2"></span>5

80 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Type* [VehicleUCMInfo](#page-70-4)

*Variation*

*Upstream requirements:* [RS\\_VUCM\\_00033](#page-12-4)

<span id="page-79-3"></span>availableSoftwarePackages

*Direction* IN requiredSoftwarePackages

*Direction* OUT

[VehiclePackageManagement](#page-73-2)

*Description* Block-wise transfer of a Software or Vehicle Package to V-UCM.

*Type* [SwNameVersionVectorType](#page-70-5)

*Type* [SwNameVersionVectorType](#page-70-5)

*Description* List of Software Packages to be sent to V-UCM.

*Method* SwPackageInventory

*Variation*

*Variation*

[kUCMNo](#page-93-6)[tAvail](#page-93-6)[ableOn-](#page-93-6)[TheNetwork](#page-93-6)

*Upstream requirements:* [RS\\_VUCM\\_00043](#page-14-1)

*Method* TransferData

*Version* 1.0

*Enclosing Service Interface*

**ageInventory**

*Description*

*Parameter*

*Parameter*

*Application Errors*

*Enclosing Service Interface*

c

d

**Data**

*Version* 1.0 *FireAndForget* false

c

d

*Direction* OUT

[VehiclePackageManagement](#page-73-2)

Management

4

The operation is not supported in the current context.

The size of the block exceeds the provided block size from TransferStart or Transfer

The size of the Software or Vehicle Package exceeds the provided size in Transfer

The Vehicle Package or Software Package archiving format is not supported.

The version of the Software or Vehicle Package to be processed is not compatible

The same block number is received twice.

Insufficient memory to perform operation.

Consistency check for transferred block failed.

UCM cannot persist transferred block.

Package authentication failed.

Package integrity check failed.

[kOldVersion](#page-93-18) Software Package version is too old.

Package manifest could not be read.

with the current version of UCM or V-UCM.

81 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Description* Data block of the Software or Vehicle Package.

*Description* Block counter value of the current block.

The Transfer ID is invalid.

VehiclePackage.

Start.

*FireAndForget* false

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

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Application Errors*

*Enclosing Service Interface*

c

id

*Variation*

*Variation*

*Variation*

[kOpera](#page-93-11)[tionNotPer](#page-93-11)[mitted](#page-93-11)

[rect](#page-93-27)

[kBlock-](#page-93-4)[SizeIncor](#page-93-4)[rect](#page-93-4)

[kTransferId-](#page-93-26)[Invalid](#page-93-26)

[kBlockIncor-](#page-93-27)

[kSizeIncor](#page-93-28)[rect](#page-93-28)

[kMemoryIn](#page-93-1)[sufficient](#page-93-1)

[kTransfer-](#page-93-13)[Failed](#page-93-13)

[kBlockIncon](#page-93-7)[sistent](#page-93-7)

[kPackageFor](#page-93-15)[matUnsup](#page-93-15)[ported](#page-93-15)

[kAuthentica](#page-93-10)[tionFailed](#page-93-10)

[kPackageMan](#page-93-5)[ifestInvalid](#page-93-5)

[kPackageVer](#page-93-16)[sionIncom](#page-93-16)[patible](#page-93-16)

[kPackageIn](#page-93-17)[consistent](#page-93-17)

[VehiclePackageManagement](#page-73-2)

blockCounter

data

*Description* Transfer ID. *Type* TransferIdType

*Type* ByteVectorType

*Direction* IN

*Direction* IN

*Direction* IN

*Type* uint64\_t

Management

<span id="page-81-0"></span>**[SWS\_VUCM\_01164] Definition of Method VehiclePackageManagement.Transfer**

The operation is not supported in the current context.

data size provided with TransferStart call.

with the current version of UCM or V-UCM.

82 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Activation is not allowed because dependencies are missing.

Package manifest could not be read.

TransferExit has been called but total transferred data size does not match expected

The Vehicle Package or Software Package archiving format is not supported.

The version of the Software or Vehicle Package to be processed is not compatible

**Exit**

d

*Upstream requirements:* [RS\\_VUCM\\_00043](#page-14-1)

*Description* Finish the transfer of a Software or Vehicle Package to V-UCM.

*Type* TransferIdType

*Description* Transfer ID of the currently running request.

The Transfer ID is invalid.

Package authentication failed.

Package integrity check failed.

[kOldVersion](#page-93-18) Software Package version is too old.

*Method* TransferExit

<span id="page-81-1"></span>id

*Variation*

[kOpera](#page-93-11)[tionNotPer](#page-93-11)[mitted](#page-93-11)

[kTransferId-](#page-93-26)[Invalid](#page-93-26)

[kDataInsuf](#page-93-14)[ficient](#page-93-14)

[kAuthentica](#page-93-10)[tionFailed](#page-93-10)

[kPackageFor](#page-93-15)[matUnsup](#page-93-15)[ported](#page-93-15)

[kPackageIn](#page-93-17)[consistent](#page-93-17)

[kPackageVer](#page-93-16)[sionIncom](#page-93-16)[patible](#page-93-16)

[kPackageMan](#page-93-5)[ifestInvalid](#page-93-5)

[VehiclePackageManagement](#page-73-2)

[kDependen](#page-93-19)[cyMissing](#page-93-19)

*Direction* IN

*Version* 1.0 *FireAndForget* false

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

*Enclosing Service Interface*

c

Management

<span id="page-82-0"></span>**[SWS\_VUCM\_01165] Definition of Method VehiclePackageManagement.Transfer**

*Description* Start the transfer of a Software Package. The name of the Software Package to be transferred to V-UCM

*Description* Size of the blocks to be received with TransferData method.

Insufficient memory to perform operation.

<span id="page-82-1"></span>**[SWS\_VUCM\_01166] Definition of Method VehiclePackageManagement.Transfer**

*Description* Start the transfer of a Vehicle Package. The size of the Vehicle Package to be transferred to V-UCM must

5

83 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

ProcessSwPackage, DeleteTransfer. This call starts a new campaign.

<span id="page-82-2"></span>be provided. V-UCM will generate a Transfer ID for subsequent calls to TransferData, TransferExit,

The Software Package name does not correspond to the RequestedPackage field

Vehicle Package and its contained Software Package Manifests.

<span id="page-82-3"></span>must be provided. V-UCM will generate a Transfer ID for subsequent calls to TransferData, TransferExit, DeleteTransfer. Size of Software Package to be used to transfer to UCM subordinate is available in the

*Description* Software Package Short Name of the Software Package to be transferred.

**Start**

d

*Upstream requirements:* [RS\\_VUCM\\_00043](#page-14-1)

softwarePackageName

*Direction* IN

*Direction* OUT

*Direction* OUT

*Type* uint32\_t

[VehiclePackageManagement](#page-73-2)

value.

*Variation*

*Variation*

blockSize

*Variation*

[kPackageUn](#page-93-3)[expected](#page-93-3)

[kMemoryIn](#page-93-1)[sufficient](#page-93-1)

*Upstream requirements:* [RS\\_VUCM\\_00043](#page-14-1)

*Method* TransferVehiclePackage

id

*Type* SwPackageNameType

*Description* Return TransferId. *Type* TransferIdType

*Method* TransferStart

*Version* 1.0 *FireAndForget* false

*Parameter*

*Parameter*

*Parameter*

*Application Errors*

*Application Errors*

*Enclosing Service Interface*

**VehiclePackage**

*Version* 1.0 *FireAndForget* false

c

d

Management

4

*Description* Size (in bytes) of the Vehicle Package to be transferred.

*Description* Size of the blocks to be received with TransferData method.

Insufficient memory to perform operation.

This chapter lists all provided service interfaces of the [V-UCM](#page-6-1) to the Vehicle Driver

<span id="page-83-1"></span>**[SWS\_VUCM\_00180] Definition of Port VehicleDriverApplicationInterface pro-**

*Kind* ProvidedPort *Interface* [VehicleDriverApplicationInter-](#page-84-2)

84 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Description* To be used by Vehicle Driver Interface Adaptive Application in order to interact with human user.

[face](#page-84-2)

New campaigns are disabled, calling AllowCampaign will enable new campaigns.

Campaign has already started.

size

id

*Parameter*

*Parameter*

*Parameter*

*Application Errors*

*Application Errors*

*Application Errors*

*Enclosing Service Interface*

Adaptive Application.

c

Port

d

c

*Variation*

*Variation*

*Variation*

blockSize

*Variation*

[kBusyWith-](#page-93-2)[Campaign](#page-93-2)

[kMemoryIn](#page-93-1)[sufficient](#page-93-1)

[kNewCam](#page-93-29)[paignDis](#page-93-29)[abled](#page-93-29)

*Type* uint64\_t

*Description* Return TransferId. *Type* TransferIdType

*Direction* IN

*Direction* OUT

*Direction* OUT

*Type* uint32\_t

[VehiclePackageManagement](#page-73-2)

<span id="page-83-0"></span>**9.2.2 Vehicle Driver Application Interface**

*Upstream requirements:* [RS\\_VUCM\\_00038,](#page-13-4) [RS\\_VUCM\\_00043](#page-14-1)

**vided by functional cluster VUCM**

*Name* VehicleDriverApplicationInterface

Management

<span id="page-84-0"></span>**[SWS\_VUCM\_00182] Definition of ServiceInterface VehicleDriverApplicationIn-**

*Upstream requirements:* [RS\\_VUCM\\_00033,](#page-12-4) [RS\\_VUCM\\_00034,](#page-12-3) [RS\\_VUCM\\_00038,](#page-13-4) [RS\\_VUCM\\_-](#page-14-1)

<span id="page-84-1"></span>**[SWS\_VUCM\_01142] Definition of Field VehicleDriverApplicationInter-**

*Description* Flag to inform Adaptive Application if approval from Vehicle Driver is required at current state based on

85 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-84-2"></span>[00043](#page-14-1)

• [VehicleConditionCollection](#page-85-3)

• [ReportUnsupportedSafetyConditions](#page-87-2)

*Name* VehicleDriverApplicationInterface

• [CampaignState](#page-85-4)

• [AllowCampaign](#page-86-3)

• [GetCampaignHistory](#page-87-4) • [GetSwClusterInfo](#page-88-3)

• [GetSwPackageDescription](#page-88-2) • [GetVehiclePackageDescription](#page-89-3)

*Upstream requirements:* [RS\\_VUCM\\_00038,](#page-13-4) [RS\\_VUCM\\_00043](#page-14-1)

[VehicleDriverApplicationInterface](#page-84-2)

<span id="page-84-3"></span>Vehicle Package Manifest.

• [Approve](#page-86-2)

*Fields* • [ApprovalRequired](#page-84-3)

*Methods* • [CancelCampaign](#page-85-5)

**face.ApprovalRequired**

*Field* ApprovalRequired

*Version* 1.0 *Type* bool *HasGetter* true *HasNotifier* true *HasSetter* false

*Enclosing Service Interface*

c

Service Interface

*Namespace* ara::vucm *Version* 1.0

**terface**

d

c

d

Management

<span id="page-85-0"></span>**[SWS\_VUCM\_01143] Definition of Field VehicleDriverApplicationInter-**

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00036,](#page-13-2) [RS\\_VUCM\\_00042,](#page-13-0) [RS\\_VUCM\\_-](#page-14-1)

<span id="page-85-2"></span>**[SWS\_VUCM\_01144] Definition of Field VehicleDriverApplicationInter-**

<span id="page-85-1"></span>**[SWS\_VUCM\_01145] Definition of Method VehicleDriverApplicationInter-**

<span id="page-85-5"></span>5

86 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037,](#page-13-1) [RS\\_VUCM\\_00043](#page-14-1)

*Description* This method aborts an ongoing campaign processing of a Vehicle Package.

**face.CampaignState**

*Field* CampaignState

*Version* 1.0

*HasGetter* true *HasNotifier* true *HasSetter* false

*Version* 1.0

*HasGetter* true *HasNotifier* true *HasSetter* false

**face.CancelCampaign**

*Method* CancelCampaign

*Version* 1.0 *FireAndForget* false

*Enclosing Service Interface*

c

d

*Enclosing Service Interface*

c

d

*Description* The current status of Campaign.

**face.VehicleConditionCollection**

*Field* VehicleConditionCollection

*Type* [VehicleConditionCollectionType](#page-68-5)

*Type* [CampaignStateProgressInfoType](#page-67-11)

d

<span id="page-85-4"></span>[00043](#page-14-1)

[VehicleDriverApplicationInterface](#page-84-2)

*Upstream requirements:* [RS\\_VUCM\\_00038,](#page-13-4) [RS\\_VUCM\\_00043](#page-14-1)

*Description* A set of safety conditions along with its corresponding states.

<span id="page-85-3"></span>[VehicleDriverApplicationInterface](#page-84-2)

Management

4

The operation is not supported in the current context.

<span id="page-86-0"></span>**[SWS\_VUCM\_01146] Definition of Method VehicleDriverApplicationInter-**

<span id="page-86-1"></span>**[SWS\_VUCM\_01147] Definition of Method VehicleDriverApplicationInter-**

87 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037,](#page-13-1) [RS\\_VUCM\\_00043](#page-14-1)

disableCampaign

*Variation*

[kOpera](#page-93-11)[tionNotPer](#page-93-11)[mitted](#page-93-11)

*Errors* [kCancelFailed](#page-93-12)

**face.AllowCampaign**

*Method* AllowCampaign

*Version* 1.0 *FireAndForget* false

*Enclosing Service Interface*

**face.Approve**

*Method* Approve

*Version* 1.0 *FireAndForget* false

*Enclosing Service Interface*

*Description* To allow a new campaign to start

*Parameter*

*Application Errors*

*Application*

*Enclosing Service Interface*

c

d

c

d

c

*Type* bool

*Direction* IN

*Description* To forbid new campaign

Cancel failed.

[VehicleDriverApplicationInterface](#page-84-2)

<span id="page-86-3"></span>[VehicleDriverApplicationInterface](#page-84-2)

*Upstream requirements:* [RS\\_VUCM\\_00038,](#page-13-4) [RS\\_VUCM\\_00043](#page-14-1)

<span id="page-86-2"></span>[VehicleDriverApplicationInterface](#page-84-2)

*Description* Called by Adaptive Application to inform V-UCM of the driver's notification approval

Management

<span id="page-87-1"></span>**[SWS\_VUCM\_01148] Definition of Method VehicleDriverApplicationInter-**

<span id="page-87-0"></span>**[SWS\_VUCM\_01149] Definition of Method VehicleDriverApplicationInterface.Get**

*Description* The history of all actions that have been performed by V-UCM.

5

88 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

**face.ReportUnsupportedSafetyConditions**

*Method* ReportUnsupportedSafetyConditions

*Variation*

<span id="page-87-3"></span><span id="page-87-2"></span>UnsupportedSafetyConditions

[VehicleDriverApplicationInterface](#page-84-2)

*Description* Getter method to retrieve all actions that have been performed by V-UCM.

*Description* Earliest timestamp (inclusive)

*Description* Latest timestamp (exclusive)

*Type* [CampaignHistoryVectorType](#page-62-6)

*Type* uint64\_t

*Type* uint64\_t

*Direction* IN

*Direction* IN

*Direction* OUT

*Direction* IN

*Upstream requirements:* [RS\\_VUCM\\_00034](#page-12-3)

<span id="page-87-4"></span>timestampGE

*Variation*

*Variation*

history

*Variation*

timestampLT

*Method* GetCampaignHistory

d

*Version* 1.0 *FireAndForget* false

**CampaignHistory**

*Version* 1.0 *FireAndForget* false

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Enclosing Service Interface*

c

d

*Upstream requirements:* [RS\\_VUCM\\_00038,](#page-13-4) [RS\\_VUCM\\_00043](#page-14-1)

*Description* Called by Adaptive Application to inform V-UCM on all unsupported safety conditions

*Description* The list of all unsupported safety conditions *Type* [VehicleConditionCollectionType](#page-68-5)

Management

4

<span id="page-88-0"></span>**[SWS\_VUCM\_01150] Definition of Method VehicleDriverApplicationInterface.Get**

*Description* This method returns the information of the Software Clusters present in the Adaptive Platform,

*Description* List of installed SoftwareClusters that are in state kPresent.

UCM subordinate not available on the network

<span id="page-88-1"></span>**[SWS\_VUCM\_01151] Definition of Method VehicleDriverApplicationInterface.Get**

*Description* This method returns the general information of the Software Packages that are part of current campaign

5

89 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

<span id="page-88-3"></span>aggregated from UCM Subordinates or Flashing Adapters.

*Type* SwClusterInfoVectorType

[VehicleDriverApplicationInterface](#page-84-2)

*Description* List of Software Packages.

*Type* [SwPackageDescVectorType](#page-72-6)

UCM subordinate not available on the network

*Application Errors*

*Enclosing Service Interface*

**SwClusterInfo**

*Version* 1.0 *FireAndForget* false

*Parameter*

*Application Errors*

*Enclosing Service Interface*

c

d

c

d

[kUCMNo](#page-93-6)[tAvail](#page-93-6)[ableOn-](#page-93-6)[TheNetwork](#page-93-6)

*Upstream requirements:* [RS\\_VUCM\\_00033](#page-12-4)

*Method* GetSwClusterInfo

swInfo

*Variation*

[kUCMNo](#page-93-6)[tAvail](#page-93-6)[ableOn-](#page-93-6)[TheNetwork](#page-93-6)

*Upstream requirements:* [RS\\_VUCM\\_00033](#page-12-4)

<span id="page-88-2"></span>handled by V-UCM.

*Method* GetSwPackageDescription

packages

**SwPackageDescription**

*Version* 1.0 *FireAndForget* false

*Parameter*

*Direction* OUT

[VehicleDriverApplicationInterface](#page-84-2)

Management

4

<span id="page-89-1"></span>**[SWS\_VUCM\_01152] Definition of Method VehicleDriverApplicationInterface.Get**

*Description* This method returns the Vehicle Package relevant for communication with user according to UN ECE

This chapter lists all provided service interfaces of the [V-UCM](#page-6-1) to the Vehicle State

<span id="page-89-2"></span>**[SWS\_VUCM\_00179] Definition of Port VehicleStateManagerInterface provided**

*Kind* ProvidedPort *Interface* [VehicleStateManagerInterface](#page-90-2)

90 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Description* To receive the vehicle safety states from Vehicle State Manager Adaptive Application.

*Variation*

**VehiclePackageDescription**

*Upstream requirements:* [RS\\_VUCM\\_00033](#page-12-4)

vehiclePackageDescription

*Direction* OUT

*Description* Vehicle Package metadata.

[VehicleDriverApplicationInterface](#page-84-2)

*Upstream requirements:* [RS\\_VUCM\\_00037,](#page-13-1) [RS\\_VUCM\\_00043](#page-14-1)

*Type* [VehiclePackageDescriptionType](#page-72-7)

*Method* GetVehiclePackageDescription

*Variation*

<span id="page-89-0"></span>**9.2.3 Vehicle State Manager**

Manager Adaptive Application.

**by functional cluster VUCM**

*Name* VehicleStateManagerInterface

<span id="page-89-3"></span>156.

*Version* 1.0 *FireAndForget* false

*Parameter*

*Enclosing Service Interface*

c

Port

d

*Variation*

*Enclosing Service Interface*

c

d

*Direction* OUT

[VehicleDriverApplicationInterface](#page-84-2)

Management

<span id="page-90-0"></span>**[SWS\_VUCM\_00183] Definition of ServiceInterface VehicleStateManagerInter-**

<span id="page-90-1"></span>**[SWS\_VUCM\_01172] Definition of Field VehicleStateManagerInterface.Campaign**

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00036,](#page-13-2) [RS\\_VUCM\\_00042,](#page-13-0) [RS\\_VUCM\\_-](#page-14-1)

91 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00037](#page-13-1)

<span id="page-90-2"></span>• [VehicleConditionCollection](#page-91-3)

<span id="page-90-3"></span>[00043](#page-14-1)

[VehicleStateManagerInterface](#page-90-2)

*Name* VehicleStateManagerInterface

*Namespace* ara::vucm *Version* 1.0

*Fields* • [CampaignState](#page-90-3)

*Field* CampaignState

*Type* [CampaignStateType](#page-66-14)

*Version* 1.0

*HasGetter* true *HasNotifier* true *HasSetter* false

*Enclosing Service Interface*

c

*Description* The current status of Campaign.

*Methods* • [PublishSafetyState](#page-91-2)

• [VehicleCheck](#page-92-6)

c

**face**

d

c

d

**State**

Service Interface

Management

<span id="page-91-1"></span>**[SWS\_VUCM\_01173] Definition of Field VehicleStateManagerInterface.Vehicle**

*Description* A set of safety conditions, for which values are available in the Vehicle Package, to be computed by the Vehicle State Manager Adaptive Application, along with its corresponding computed state.

<span id="page-91-0"></span>**[SWS\_VUCM\_01174] Definition of Method VehicleStateManagerInterface.Publish**

*Description* Safety conditions computed by the Vehicle State Manager Adaptive Application.

92 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Description* Method called by Vehicle State Manager Adaptive Application when safety state is changed

*Type* [VehicleConditionCollectionType](#page-68-5)

*Upstream requirements:* [RS\\_VUCM\\_00038,](#page-13-4) [RS\\_VUCM\\_00043](#page-14-1)

<span id="page-91-3"></span>[VehicleStateManagerInterface](#page-90-2)

*Upstream requirements:* [RS\\_VUCM\\_00037,](#page-13-1) [RS\\_VUCM\\_00043](#page-14-1)

**ConditionCollection**

*Version* 1.0

*HasGetter* true *HasNotifier* true *HasSetter* false

*Enclosing Service Interface*

**SafetyState**

*Version* 1.0 *FireAndForget* false

*Parameter*

*Enclosing Service Interface*

c

*Method* PublishSafetyState

<span id="page-91-4"></span><span id="page-91-2"></span>safetyStates

*Variation*

*Direction* IN

[VehicleStateManagerInterface](#page-90-2)

c

d

*Field* VehicleConditionCollection

*Type* [VehicleConditionCollectionType](#page-68-5)

d

Management

<span id="page-92-5"></span>**[SWS\_VUCM\_01179] Definition of Method VehicleStateManagerInterface.Vehicle**

*Description* Method for Vehicle State Manager to inform V-UCM of vehicle check resolution

*Description* Vehicle check resolution. True if check succeeded.

<span id="page-92-4"></span>**[SWS\_VUCM\_01021] Definition of Port PackageManagement required by func-**

*Description* Provides for the Adaptive Platform Machine services like receiving, processing and activating Software

93 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Packages. Also providing update history, status and Software Package and Software Cluster information.

*Upstream requirements:* [RS\\_VUCM\\_00035,](#page-12-1) [RS\\_VUCM\\_00036,](#page-13-2) [RS\\_VUCM\\_00043](#page-14-1)

*Kind* RequiredPort *Interface* PackageManagement

**Check**

d

*Upstream requirements:* [RS\\_VUCM\\_00037](#page-13-1)

<span id="page-92-7"></span><span id="page-92-6"></span>vehicleCheckResolution

*Type* bool

[VehicleStateManagerInterface](#page-90-2)

*Direction* IN

*Variation*

<span id="page-92-0"></span>**9.3 Required Interface**

*Name* PackageManagement

<span id="page-92-1"></span>**9.4 Application Errors**

<span id="page-92-3"></span>**9.4.1.1 UCMErrorDomain**

<span id="page-92-2"></span>**9.4.1 Application Error Domain**

This section lists all application errors of the [V-UCM](#page-6-1).

**tional cluster VUCM**

*Method* VehicleCheck

*Version* 1.0 *FireAndForget* false

*Parameter*

*Enclosing Service Interface*

c

d

c

*Variation*

Management

<span id="page-93-0"></span>**[SWS\_VUCM\_00136] Definition of Application Error Domain of functional cluster**

kBlockSizeIncorrect 30 The size of the block exceeds the provided block size from Transfer

kDataInsufficient 6 TransferExit has been called but total transferred data size does not

kDependencyMissing 21 Activation is not allowed because dependencies are missing.

kOperationNotPermitted 5 The operation is not supported in the current context.

kPackageUnexpected 32 The Software Package name does not correspond to the

kNewCampaignDisabled 31 New campaigns are disabled, calling AllowCampaign will enable new campaigns.

kPackageFormatUnsupported 40 The Vehicle Package or Software Package archiving format is not supported.

kPackageVersionIncompatible 24 The version of the Software or Vehicle Package to be processed is

kProcessSwPackageCanceled 22 The processing operation has been interrupted by a Cancel() call. kProcessedSoftwarePackageInconsistent 23 The processed Software Package integrity check has failed. kServiceBusy 12 Another processing is already ongoing and therefore the current

kSizeIncorrect 3 The size of the Software or Vehicle Package exceeds the provided

kUpdateSessionRejected 33 Start of an update session was rejected by State Management

94 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

kSoftwareClusterMissing 37 The Software Cluster is not present in the Machine. kSwclRemovalDenied 39 Attempt to remove PLATFORM\_CORE Software Cluster.

kUCMNotAvailableOnTheNetwork 42 UCM subordinate not available on the network

kVerificationFailed 36 State Management returned verification failure

<span id="page-93-26"></span><span id="page-93-25"></span><span id="page-93-22"></span><span id="page-93-21"></span><span id="page-93-13"></span><span id="page-93-9"></span><span id="page-93-6"></span>size in TransferStart.

<span id="page-93-27"></span><span id="page-93-12"></span><span id="page-93-10"></span><span id="page-93-7"></span><span id="page-93-4"></span><span id="page-93-2"></span>Start or TransferVehiclePackage.

<span id="page-93-17"></span><span id="page-93-16"></span><span id="page-93-15"></span><span id="page-93-11"></span><span id="page-93-5"></span><span id="page-93-3"></span>RequestedPackage field value.

<span id="page-93-28"></span><span id="page-93-8"></span>processing request has to be rejected.

<span id="page-93-29"></span><span id="page-93-24"></span><span id="page-93-23"></span><span id="page-93-19"></span><span id="page-93-18"></span><span id="page-93-14"></span><span id="page-93-1"></span>match expected data size provided with TransferStart call.

<span id="page-93-20"></span>not compatible with the current version of UCM or V-UCM.

*Upstream requirements:* [RS\\_VUCM\\_00039,](#page-13-3) [RS\\_VUCM\\_00043](#page-14-1)

kAuthenticationFailed 8 Package authentication failed.

kBusyWithCampaign 34 Campaign has already started.

kChecksumDescriptionInvalid 35 Checksum attribute not recognised.

kDeltaIncompatible 29 Delta package dependency check failed.

kMemoryInsufficient 1 Insufficient memory to perform operation.

kNotAbleToRevertPackages 15 RevertProcessedSwPackages failed. kOldVersion 9 Software Package version is too old.

kPackageInconsistent 7 Package integrity check failed. kPackageManifestInvalid 13 Package manifest could not be read.

kPrepareUpdateFailed 19 Error during update preparation step.

kTransferFailed 38 UCM cannot persist transferred block.

kTransferIdInvalid 4 The Transfer ID is invalid.

kBlockInconsistent 25 Consistency check for transferred block failed. kBlockIncorrect 2 The same block number is received twice.

*Name Code Description*

kCancelFailed 16 Cancel failed.

**VUCM**

d

c

Management

The configuration structure of Vehicle Update And Configuration Management is described in [\[7\]](#page-7-9) by Platform Module Development / Update and Configuration Management. This chapter defines default values and semantic constraints for this configura-

This section defines semantic constraints for the configuration elements of Vehicle Up-

95 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

This section defines the default values for attributes defined in [\[7\]](#page-7-9).

<span id="page-94-0"></span>**10 Configuration**

<span id="page-94-1"></span>**10.1 Default Values**

<span id="page-94-2"></span>**10.2 Semantic Constraints**

date and Configuration Management defined in [\[7\]](#page-7-9).

tion model.

Management

<span id="page-95-2"></span>0..1 attr This attribute represents a description of the family of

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

<span id="page-95-0"></span>**A Mentioned Manifest Elements**

Chapter is generated.

*Class* **CryptoServiceCertificate**

*Aggregated by* ARPackage.element

format CryptoCertificateFormat Enum

*Class Referrable* (abstract)

*Base ARObject*

[CryptoService](#page-95-2) [Certificate](#page-95-2)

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

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-95-3)*, *UploadableDesignElement*, *UploadablePackageElement*

PositiveInteger 0..1 attr This attribute represents the ability to define the

<span id="page-95-3"></span>**Table A.1: CryptoServiceCertificate**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-95-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

5

96 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

<span id="page-96-0"></span>**Table A.2: Referrable**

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

97 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

enclosing SoftwareCluster.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-95-3)*, *UploadableDeploymentElement*, *UploadablePackageElement*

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

<span id="page-97-0"></span>**Table A.3: SoftwareCluster**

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

configuration time, out of the context of an AUTOSAR

0..1 attr This attribute governs the action to be taken after the

information for the enclosing SoftwareCluster.

*Class* **SoftwareCluster**

SoftwareCluster DiagnosticDeployment

SoftwareCluster InstallationBehavior

AdaptiveModule Instantiation

[CryptoService](#page-95-2) [Certificate](#page-95-2)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

*Attribute Type Mult. Kind Note*

ActivationActionEnum

**Tags:** atp.recommendedPackage=SoftwarePackages

*Note* This meta-class represents the ability to formalize the content of a software package.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-95-3)*, *UploadableDeploymentElement*, *UploadablePackageElement*

artifactLocator ArtifactLocator 0..1 aggr This attribute identifies the software package at

5

98 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

model.

version [StrongRevisionLabel](#page-98-1) [String](#page-98-1)

*Class* **SoftwarePackage**

*Aggregated by* ARPackage.element

activationAction SoftwarePackage

actionType SoftwarePackageAction TypeEnum

Props

Enum

diagnostic Deployment Props

installation Behavior

module Instantiation

vendor Signature Management

4

packagerId PositiveInteger 0..1 attr This attribute identifies Id of the organization that provides

softwareCluster [SoftwareCluster](#page-96-0) 0..1 ref This reference identifies the SoftwareCluster that belongs

<span id="page-98-1"></span>**Table A.4: SoftwarePackage**

*Note* This primitive represents a revision label which identifies an object under version control. It represents a

xml.xsd.pattern=(0|[1-9]\d\*)\.(0|[1-9]\d\*)\.(0|[1-9]\d\*)(-((0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-z A-Z-]\*)(\.(0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-zA-Z-]\*))\*))?(\+([0-9a-zA-Z-]+(\.[0-9a-zA-Z-]+)\*))?

<span id="page-98-0"></span>**Table A.5: StrongRevisionLabelString**

5

99 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.customType=STRONG-REVISION-LABEL-STRING

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Ucm

*Subclasses* UcmMasterModuleInstantiation, UcmSubordinateModuleInstantiation

*Aggregated by AtpClassifier*.atpFeature, Machine.moduleInstantiation *Attribute Type Mult. Kind Note*

*MultilanguageReferrable*, *NonOsModuleInstantiation*, *[Referrable](#page-95-3)*

*Note* This meta-class represents the ability to define the target-configuration of a UCM instantiation. *Base ARObject*, *AdaptiveModuleInstantiation*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*,

PositiveInteger 0..1 attr This size represents the size of the compressed Software Package.

TimeValue 0..1 attr This attribute provides an estimation about how long the

RevisionLabelString 0..1 attr This attribute identifies the minimum supported version of

Documentation 0..1 ref The referenced Documentation is supposed to provide a

PositiveInteger 0..1 attr This attribute gives an indication about the storage that

pattern which requires three integer numbers separated by a dot, representing from left to right Major Version, MinorVersion, PatchVersion and additional labels for pre-release version and build metadata. Legal patterns are for example: 1.0.0-alpha+001 1.0.0+20130313144700 1.0.0-beta+exp.sha.5114f85

packager's signature.

0..1 attr This attribute identifies the version of the included

can be used as a delta update

the UCM for this SoftwarePackage.

the packager generating the SoftwarePackage.

to the SoftwarePackage. The nature of this relation is actually more like an aggregation than a reference. But the relation is still modelled as a reference because two

0..1 ref This reference identifies the certificate that represents the

description of the purpose of the update.

ARElements cannot aggregate each other.

has to be available on the target.

SoftwareCluster for which the enclosing SoftwarePackage

operation of the SoftwarePackage is going to take for its transfer, processing and activation when updated standalone (not within an update campaign)

*Class* **SoftwarePackage**

[String](#page-98-1)

[StrongRevisionLabel](#page-98-1)

[CryptoService](#page-95-2) [Certificate](#page-95-2)

*Primitive* **StrongRevisionLabelString**

**Tags:**

xml.xsd.type=string

*Class UcmModuleInstantiation* (abstract)

compressed Software PackageSize

deltaPackage Applicable Version

estimated DurationOf Operation

minimum SupportedUcm Version

packager Signature

purposeOf Update

uncompressed SoftwareCluster

Size

Management

bytes) used in the UCM implementation.

0..1 attr This attribute defines the software version of the UCM on

version of the UCM is utilized.

Note that the definition of the version is required if the ability of the SoftwarePackage to require a minimum

UCM module instantiation shall attempt a retry.

be carried out in the context of the respective UCM.

this platform.

4

<span id="page-99-1"></span>**Table A.6: UcmModuleInstantiation**

identifier String 0..1 attr This represents the identification of a UCM.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Ucm

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-95-3)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-95-3)*

*Attribute Type Mult. Kind Note*

*Aggregated by* [VehicleRolloutStep.](#page-101-0)[ucmProcessing](#page-101-5)

*Class* **UcmToTimeBaseResourceMapping**

*Attribute Type Mult. Kind Note*

*Note* This meta-class describes the configuration of the retry strategy for a sub-class of UcmModule

*Aggregated by* UcmMasterModuleInstantiation.blockInconsistent, UcmMasterModuleInstantiation.serviceBusy, Ucm

Instantiation.prepareUpdate, UcmSubordinateModuleInstantiation.verifyUpdate

<span id="page-99-0"></span>**Table A.7: UcmRetryStrategy**

*Note* This meta-class represents one rollout step in which software packages are processed on a specific Ucm.

ucm UcmDescription 0..1 ref This reference identifies the UCM for which the rollout

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Ucm

**Tags:** atp.recommendedPackage=FCInteractions

*Note* This meta-class maps the UCM Module Instantiation to the TimeSync Module Instantiation.

**Table A.8: UcmStep**

5

100 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

MasterModuleInstantiation.ucmNotAvailableOnTheNetwork, UcmMasterModuleInstantiation.update SessionRejected, UcmSubordinateModuleInstantiation.prepareRollback, UcmSubordinateModule

PositiveInteger 0..1 attr This attribute defines the maximum number of time the

TimeValue 0..1 attr This attribute defines the time (in seconds) between two retry attempts.

SoftwarePackageStep \* aggr This aggregation represents the sequence of activities to

step applies.

maxBlockSize PositiveInteger 0..1 attr This attribute denotes the maximum block size (unit:

*Class UcmModuleInstantiation* (abstract)

<span id="page-99-4"></span>version [StrongRevisionLabel](#page-98-1) [String](#page-98-1)

*Class* **UcmRetryStrategy**

<span id="page-99-2"></span>maximum NumberOf Retries

<span id="page-99-3"></span>retryInterval Time

software PackageStep (ordered)

*Class* **UcmStep**

Implementation.

Management

4

*Base ARElement*, *ARObject*, *CollectableElement*, *FunctionalClusterInteractsWithFunctionalClusterMapping*,

ucm [UcmModuleInstantiation](#page-98-0) 0..1 ref This reference identifies the relevant UcmModule

<span id="page-100-6"></span>**Table A.9: UcmToTimeBaseResourceMapping**

*Note* This meta-class provides the ability to configure a notification of the vehicle driver with respect to the

<span id="page-100-0"></span>**Table A.10: VehicleDriverNotification**

*Note* This meta-class represents the ability to define a vehicle package for executing an update campaign.

repository UriString 0..1 attr This attribute identifies the repository where the Vehicle

5

101 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-95-3)*, *UploadableDeploymentElement*, *UploadablePackageElement*

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-95-3)*, *UploadableDeployment*

TimeBaseResource 0..1 ref This reference identifies the relevant TimeBaseResource.

Instantiation.

Boolean 0..1 attr This attribute controls whether approval is required for the driver notification.

TimeValue 0..1 attr This attribute provides an estimation about how long the

<span id="page-100-1"></span>TimeValue 0..1 attr Maximum time allowed for the campaign to be active until

<span id="page-100-4"></span>RevisionLabelString 0..1 attr This attribute identifies the minimum supported version of

packager's signature.

Package is stored.

0..1 attr This attribute is used to configure the notification state.

\* aggr This aggregation provides the ability to configure the necessary driver notifications.

campaign based on the VehiclePackage is going to take.

UCM Master automatically cancels the campaign.

the UCM Master for this VehiclePackage.

0..1 ref This reference identifies the certificate that represents the

*Class* **UcmToTimeBaseResourceMapping**

*Aggregated by* ARPackage.element

*Class* **VehicleDriverNotification**

*Aggregated by* [VehiclePackage.](#page-100-0)[driverNotification](#page-100-5)

NotificationEnum

*Base ARObject*

notificationState VehicleDriver

*Class* **VehiclePackage**

*Aggregated by* ARPackage.element

<span id="page-100-5"></span>[VehicleDriver](#page-100-6) [Notification](#page-100-6)

[CryptoService](#page-95-2) [Certificate](#page-95-2)

<span id="page-100-2"></span>timeBase Resource

<span id="page-100-3"></span>approval Required

driver Notification

estimated DurationOf Campaign

maximum DurationOf Campaign

minimum SupportedUcm MasterVersion

packager Signature *Element*, *UploadablePackageElement*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

**Tags:** atp.recommendedPackage=VehiclePackages

*Attribute Type Mult. Kind Note*

update of vehicle software.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

Management

considered in the context of the VehiclePackage.

take over the master role if the master goes down.

(e.g.: close the driver window) that need to be fulfilled before the rollout step can proceed and need to be maintained while the campaign's rolloutQualification is

4

<span id="page-101-6"></span>[VehicleRolloutStep](#page-101-0) \* aggr This represents the rollout qualification.

UcmDescription \* ref This reference lists the fallback order of Ucms that can

Documentation 0..1 ref This reference identifies the vehicle description.

ucm UcmDescription \* aggr This aggregation represents the UcmDescriptions to be

<span id="page-101-0"></span>**Table A.11: VehiclePackage**

*Note* This meta-class represents the ability to define a rollout-condition for a vehicle update campaign.

<span id="page-101-1"></span>safetyCondition String \* attr This attribute represents a list of textual safety conditions

ucmProcessing [UcmStep](#page-99-0) \* aggr This aggregation collects the UcmProcessingSteps that

**Table A.12: VehicleRolloutStep**

*Note* This enumeration provides formal options for the configuration of the reaction to a violated safety

cancelCampaign This enumerator supports the ability to cancel the update campaign in response to a violated safety

**Table A.13: ViolatedSafetyConditionBehaviorEnum**

102 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

This enumerator supports the ability to wait for the vehicle to acquire a safe state in response to a

executed.

<span id="page-101-7"></span>make up the rollout step.

0..1 attr This attribute provides options for the configuration of the reaction to a violated safety condition.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-95-3)*

*Attribute Type Mult. Kind Note*

<span id="page-101-5"></span>[ViolatedSafetyCondition](#page-101-7) [BehaviorEnum](#page-101-7)

*Enumeration* **ViolatedSafetyConditionBehaviorEnum**

*Aggregated by* [VehicleRolloutStep.](#page-101-0)[violatedSafetyConditionBehavior](#page-101-2)

violated safety condition.

condition.

<span id="page-101-4"></span>condition.

*Literal Description*

waitForVehicleSafe

<span id="page-101-3"></span>State

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=0

*Class* **VehiclePackage**

*Class* **VehicleRolloutStep**

*Aggregated by* [VehiclePackage.](#page-100-0)[rolloutQualification](#page-101-6)

rollout Qualification (ordered)

ucmMaster Fallback (ordered)

<span id="page-101-2"></span>violatedSafety Condition Behavior

vehicle Description Management

<span id="page-102-0"></span>**B Platform Extension API (normative)**

The focus of the APIs in this section are for OEM-specific platform extensions. The abstraction of the interfaces is lower which could lead to a higher machine dependency.

103 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Management

<span id="page-103-0"></span>**C Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapters [8](#page-58-0) and [9\)](#page-59-0) can also be

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

104 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

provider. Additional interfaces, parameters and return values can be added.

<span id="page-103-1"></span>**C.1 Overview**

<span id="page-103-2"></span>**C.2 Interface Tables**

might depend e.g. on the used Operating System.

used for interaction between Functional Clusters.

Management

<span id="page-104-0"></span>**D Packages distribution within vehicle detailed**

<span id="page-104-1"></span>**D.1 Collect information of present Software Clusters in vehicle**

From a regular basis, [V-UCM](#page-6-1) and [UCM](#page-6-10) can collect information of present [Software](#page-6-4) [Clusters](#page-6-4) from the other [AUTOSAR Adaptive Platform](#page-6-2)s of the vehicle in order to be used later when communicating with [Backend](#page-6-3) and then determine if there are new

Adaptive platform A Adaptive platform B

GetSwClusterInfo()

:SwClusterInfoVector

**Figure D.1: Collect information of Software Clusters present in vehicle from several AU-**

In order to find out if there is a new update available from [Backend](#page-6-3) or the need to install or remove a [Software Cluster](#page-6-4), vehicle and [Backend](#page-6-3) have to share their current status and either [Backend](#page-6-3) or vehicle have to compute what [UCM Master](#page-6-1) actions are

[Backend](#page-6-3) will have the possibility to push a package into the vehicle when communi-

Communication trial between [Backend](#page-6-3) and [V-UCM](#page-6-1) can be done on driver's request or

Case where vehicle is computing the difference between [Software Cluster](#page-6-4)s ver-

105 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

sions that are present in vehicle and the ones available in [Backend](#page-6-3).

V-UCM UCM 1

**sequence examples**

actions (update, remove, install) required.

**TOSAR Adaptive Platforms**

needed.

from a scheduler.

<span id="page-104-2"></span>**D.2 Action computation**

cation is established, for instance for security purpose.

<span id="page-104-3"></span>**D.2.1 Pull package from Backend into vehicle**

Management

 \$

%& & #

' 

- 

 

##
 

loop

 

 

 

 - 

 

 - 

 

:

:

SwPackageInventory (SwNameVersionVector)

:

:

(Size)

:

:

transferData(transferId, block, blockCounter)

> transferExit (transferId)

TransferState=kIdle

SwNameVersionVector

TransferState=kIdle

TransferVehiclePackage

:transferId

TransferState=Transferring

transferDataReturn

transferExitReturn

<span id="page-105-0"></span>**D.2.2 Push package from backend into vehicle**

 

 

  !"

Adaptive Platform A Adaptive Platform B

opt Optional

:

GetSwClusterInfo

SwClusterInfoVector

MergeSwClusterInfoVectors

SwClusterInfoVector

GetSwClusterInfo

:

()

()

()

ComputeUpdates

ComputeDependencies

()

**Figure D.2: Pull package from backend**

Case where [Backend](#page-6-3) is computing the difference between [Software Cluster](#page-6-4)s ver-

106 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

sions that are present in vehicle and the ones available in [Backend](#page-6-3).

()

OTA Client V-UCM UCM 1 UCM 2

 

Management

AUTOSAR AP R24-11

Adaptive Platform C

OTA Client V-UCM UCM 1 UCM 2

-

 

()

:

 

GetSwClusterInfo

SwClusterInfoVector

-

MergeSwClusterInfoVectors

--

ComputeDependencies

**Figure D.3: Push package from backend**

107 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

()

 

 

 -

 

()

:

GetSwClusterInfo

SwClusterInfoVector

opt Optionnal

()

loop

()

:

transferExit (transferId)

:

:

(Size)

:

:

()

TransferState=kIdle GetSwClusterInfo

transferData(transferId, block, blockCounter)

transferExitReturn

transferDataReturn

:transferId

TransferState=kTransferring transferVehiclePackage

BackendComputeUpdatesAndDependencies

SwClusterInfoVector

Management

Adaptive Platform A Adpative platform B Adaptive platform C

ParseSWCLPackageManisfests(): ((UCM Slave1 Id, SWCLPackageBSize),( UCM slave2 Id, SWCLPackageBSize))

> : SwClusterInfo

()

GetSwClusterInfo

<span id="page-107-0"></span>**D.3 Packages transfer from backend into targeted UCM**

opt Driver notification

subscribe

:

()

()

:

transferExit (transferId)

transferDataReturn

transferExitReturn

TransferState=kIdle

:transferId

TransferVehiclePackage

:

:

:

(Size)

transferData(transferId, block, blockCounter)

:TransferState = Transferring

CampaignState.campaignState=kVehiclePackage\_Transferring

CampaignState.campaignState=kVehiclePackage\_Transferring

ApprovalRequired==True

GetSwClusterDescription

(VehicleConditionCollection)

CampaignState.campaignState=kSoftwarePackage\_Transferring

Approve ()

SwPackageDescVectorType

GetSwPackageDescription

: SwClusterInfo

CampaignState.campaignState=kVehiclePackage\_Transferring

:

loop transfer blocks

:

:

:

OTA Client Driver HMI V-UCM Vehicle State Manager UCM 1 UCM 2

opt Vehicle Safety condition

PublishSafetyState (VehicleConditionCollection)

Manifest()

WaitApproval ()

**Figure D.4: Stream packages blocks from backend into targeted UCM**

108 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

(VehicleConditionCollection)

ManifestAuthentication (Signature)

TemporaryStoreVehiclePackageManifest

subcribe

()

: SwClusterInfo

Get Metadata from Vehicle Package

()

GetSwClusterInfo

Management

Adaptive Platform A Adpative platform B Adaptive platform C

OTA Client Driver HMI V-UCM Vehicle State Manager UCM 1 UCM 2

CampaignState.campaignState=kSoftwarePackage\_Transferring

:

:

blockCounter)

transferExit (transferId1)

transferData(transferId1, block,

: transferId1

TransferStart (SWCLPackageASize)

transferExitReturn

transferExitReturn

()

**Figure D.5: Stream packages blocks from backend into targeted UCM**

109 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

transferExit (TransferId2)

transferData(transferId2, Block,

: transferId2

TransferStart (SWCLPackageBSize)

transferDataReturn

BlockCounter) :

transferDataReturn

par Transfers

loop Streaming of package A

BlockCounter)

:

:

transferData(transferId1, block,

:RequestedPackage == SWCLPackageAName

> TransferStart (SWCLPackageAName)

:

SafetyState=True

:transferId

:

transferExit (transferId1)

transferDataReturn

TransferExitReturn

CampaignState.campaignState=kSoftwarePackage\_Transferring

loop Streaming of package B

BlockCounter)

:RequestedPackage == SWCLPackageBName

> TransferStart (SWCLPackageBName)

> > :

:

:

:

transferData(transferId2, Block,

transferExit (transferId2)

: transferId2

TransferState=kUpdating

transferExitReturn

transferDataReturn

CampaignState.campaignState=kProcessing

:

Management

AUTOSAR AP R24-11

 -

 

PackageAuthentication (PackageSignature)

CheckVersion (Version, PreviousVersion)

CheckAvailableMemory

()

- 

checkAvailableMemory

()

 

-

PackageAuthentication (PackageSignature)

ConsistencyCheck (Checksum)

 
-

Driver HMI V-UCM Vehicle State Manager UCM 1 UCM 2

ParseVehiclePackageManifest(): CampaignOrchestration,

Subscribe (CurrentStatus) :All ProcessingState=kReady|

<span id="page-109-0"></span>**D.4 Package processing**

:CampaignState.campaignState = SoftwarePackage\_Transferring

opt Vehicle driver notification for processing

CampaignState.campaignState=kSoftwarePackage\_Transferring

ApprovalRequired==True

Approve ()

opt Vehicle safety state

VehicleConditionCollection

VehicleConditionCollection

:

:

CampaignState.campaignState=kProcessing

Wait for Safe conditions()

subscribe

WaitApproval ()

Dependencies

PublishSafetyState (VehicleConditionCollection)

PublishSafetyState (VehicleConditionCollection)

**Figure D.6: Packages processing by UCMs**

110 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

(VehicleConditionCollection)

CheckVehicleSWCLDependencies (VehiclePackageDependencies)

kProcessing

:

:

:

Management

ParseActionFromManifest

PackageIntegrityCheck

ManifestConsistencyCheck

()

()

()

Driver HMI V-UCM Vehicle State Manager UCM 1 UCM 2

GetSwPackages(SwInfoName2): SwClusterInfoVectorType

**Figure D.7: Packages processing by UCMs**

111 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

ProcessSwPackageReturn

ProcessSwPackage(transferId2): ProcessSwPackageReturnType

par Processes packages

:CampaignState.campaignState =

kProcessing

opt Check on-going processing

GetSwPackages(): SwClusterInfoVectorType

ProcessSwPackage(transferId1): ProcessSwPackageReturnType

:

opt Check on-going processing

:

CampaignState.campaignState=kActivating

Management

AUTOSAR AP R24-11

ParseActionFromManifest

ManifestConsistencyCheck

CheckSWCLAvailableMemory (SWCLPayloadSize)

PackageIntegrityCheck

()

()

()

CheckSWCLAvailableMemory (SWCLPayloadSize)

-

startNewSWCLIfNeeded

stopOldSWCLIfNeeded

DefineActivationMethod (Manifest or ActionMethod)

()

()

swapPartitionAndSyncThem

DefineActivationMethod (Manifest or ActionMethod)

()

 

CheckPackageDependencies (SWCLDependencies)

> 

CheckPackageDependencies (SWCLDependencies)

 

 

 

<span id="page-111-0"></span>**D.5 Package activation**

opt Optional Action

:

:

()

:

CampaignState.campaignState=kActivating

ApprovalRequired=True

CampaignState.campaignState=Processing

Approve ()

CampaignState.campaignState=kProcessing

Driver HMI V-UCM Vehicle State Manager UCM 1 UCM 2

opt Check Vehicle Safety conditions before/during activation

(VehicleConditionCollection)

: VehicleConditionCollection

> Subscribe (CurrentStatus)

: READY

Activate (ActivationMethod)

:CurrentStatus = kActivating

:0

:CurrentStatus = kVerifying

:CurrentStatus = kActivated

**Figure D.8: Packages activation by UCMs**

112 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

: VehicleState

:CurrentStatus = kVerifying

:CurrentStatus = kActivated

:CurrentStatus = kActivating

Subscribe (CurrentStatus)

Activate (ActivationMethod)

ProcessingState=kProcessed

Wait for Safe Vehicle()

:0

par Activations could be performed in parallel

PublishSafetyState(All states

safe)

subscribe

WaitApproval ()

:All

Management

Driver HMI V-UCM Vehicle State Manager UCM 1 UCM 2

:CurrentStatus.UpdateState =

:CurrentStatus.UpdateState =

**Figure D.9: Packages activation by UCMs**

kPreparing

kCleaningUp

Finish ()

:CurrentStatus.UpdateState =

:CurrentStatus = kRollingBack

:CurrentStatus = kVerifying

:CurrentStatus = kCleaningUp

**Figure D.10: Packages rollback by UCMs**

113 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

:CurrentStatus = kRolledBack

> Finish ()

RollBack ()

Activate

(CampaignOrchestration)

:CurrentStatus = kActivating

Subscribe (CurrentStatus)

:kReady

:CurrentStatus.UpdateState =

VehicleChecks ()

> Finish ()

kPreparing

OTA Client Vehicle State Manager Driver HMI V-UCM UCM 1

CampaignState.campaignState=kActivating

kCleaningUp

CampaignState=Vehicle\_Checking

VehicleCheck(VehicleCheckResolution

:

:

<span id="page-112-0"></span>**D.6 Package rollback**

alt

[UCM verify failing]

[VSM agregated verify failing]

:

:

TransferState=kIdle

CampaignState.campaignState=kIdle

CampaignState.campaignState=kCancelling

:

TransferState=kCancelling

:

VehicleCheck (False)

:

CampaignState.campaignState=kIdle

:

== True)

CampaignState.campaignState=Vehicle\_Checking

Management

AUTOSAR AP R24-11

CheckPackageDependencies (SWCLDependencies)

DefineActivationMethod (Manifest or ActionMethod)

OTA Client Driver HMI V-UCM UCM 1 UCM 2

CampaignState.campaignState=kIdle

opt

opt Optional Action

:

timeTo)

:

GetCampaignHistory(timeForm,

CampaignHistoryType

getCampaignHistory(timeFrom,

CampaignHistoryType

timeTo)

:

par Checking UCM slaves states

CampaignJudgement

CampaignAggregation

: IDLE

GetHistoryReturnType

GetHistory(timeStampGE, timeStampLT)

:

Subscribe (CurrentStatus)

GetHistoryReturnType

()

**Figure D.11: Campaign reporting to backend**

114 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

()

opt Check UCM state

Subscribe (CurrentStatus)

GetHistory(timeStampGE, timeStampLT)

: IDLE

:

<span id="page-113-0"></span>**D.7 Campaign reporting**

Management

<span id="page-114-0"></span>**E Security Analysis of Installation and Update**

on the selected topics:

<span id="page-114-1"></span>**E.1 Securing Vehicle Package**

authentication is done at TransferExit.

<span id="page-114-2"></span>**E.2 Securing Calls to V-UCM**

communication, is additionally required.

This chapter presents a summary for the security analysis of the V-UCM. Some of the threats could not be addressed by specifying AUTOSAR requirements. The main reason for not specifying the countermeasures is to allow vendors to flexibly decide on the solution that fits their setup. Here we aim to raise awareness and provide advice

V-UCM is following update campaign contained in the Vehicle Packages it receives. Therefore, integrity and authenticity of Vehicle Package are critical to protect system integrity. It shall be ensured that the Vehicle Package is neither illegitimately altered nor issued by unauthorized parties. This can be achieved by applying cryptographic techniques such as digital signatures. The period that a Vehicle Package resides in V-UCM before the campaign being completed shall not be neglected. It provides a window of opportunity for an attacker to tamper with the Vehicle Package after the

Information disclosure is another security threat category that might be applicable to a Vehicle Package. If it contains sensitive information, such as intellectual properties or cryptographic keys, require confidentiality protection in addition to integrity and au-

Another aspect of protecting a Vehicle Package is its freshness. An attacker may try to manipulate the system by downgrading the software via replaying an authentic but older Software Package. In this regard, the platform shall ensure that only newer packages (i.e. packages that contain newer version of installed SWCL) can be installed.

V-UCM provides a very critical functionality in the vehicle that allows modifying applications and platform components. In that sense, it is critical to prevent unauthorized access to V-UCM, meaning only legitimate callers should be allowed to reach the V-UCM service interfaces. This is primarily enforced in the communication layer supported by the Identity and Access Management. Additionally, the calls to the V-UCM interfaces shall be protected against altering, e.g. changing API arguments. When the service and client reside on the same machine, the security relies on the integrity of the operating system and the platform. In case, the service and the client are running on different machines, a secure communication, assuring authenticity and integrity of

Moreover, some API methods of the V-UCM interfaces returns sensitive information about the platform. This subset (for instance GetSwClusterInfo, GetCampaingHistory,

115 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

thenticity when being persisted or transmitted over a communication channel.

Management

GetSwPackages, SwPackageInventory) shall be protected against information disclo-

Multiple scenarios can be envisioned where an attacker targets suppressing the calls to V-UCM. The attack could block the calls to or the response from V-UCM. In both cases the caller of the service may assume that V-UCM is not responding and retries its request. This would lead to undesired overhead on the system. For such scenarios, it is recommended that both V-UCM and the Adaptive Applications interacting with V-UCM consider reporting security events when same calls repeatedly received at V-UCM or calls repeatedly fail at the caller side. This information could potentially be

According to the current specification, the available resources for transferring a Vehicle Package is only checked when TransferStart is called but not reserved. This means, while the transfer is ongoing, the system storage can be exhausted by other processes using the same storage media. In this regard, a solution could be to reserve the necessary resources for the Vehicle Package transfer or processing from the beginning to

116 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

sure and should only be reachable over a channel that provides confidentiality.

picked up by Intrusion Detection Systems or Anomaly Detection Systems.

<span id="page-115-0"></span>**E.3 Suppressing Call to V-UCM**

<span id="page-115-1"></span>**E.4 Resource Starvation**

prevent attacks aiming at such scenarios.

Management

<span id="page-116-0"></span>**F Demonstrator Examples**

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

117 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

118 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

119 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

120 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

PDU\_ERR\_EVT\_TX\_ERROR = 0x00000101, /\* CLL/CoP Error: Error encountered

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

121 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

PDU\_ERR\_EVT\_LOST\_COMM\_TO\_VCI = 0x00000106, /\* Module Error:

been lost.\*/

Communication to a MVCI protocol module has

Tester Present

is incorrect (e.g. wrong

of the received protocol frame

frame number, missing FC). \*/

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

checksum error). \*/

in receiving a message

encountered in transmitting a Tester

receiving an expected response to a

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

122 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

123 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

124 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

125 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

126 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

'0' are don't care bits.\*/

response identifiers.\*/

mask is applied.\*/

Data.\*/

 UNUM32 ResponseType; /\* 0 = positive response; 1 = negative response.\*/ UNUM32 AcceptanceId; /\* ID assigned by application to be returned in PDU\_RESULT\_DATA, which indicates which expected

UNUM32 NumMaskPatternBytes; /\* number of bytes in the Mask Data and

UNUM8\* pMaskData; /\* Pointer to Mask Data. Bits set to a '1' are care

UNUM8\* pPatternData; /\* Pointer to Pattern Data. Bytes to compare after

UNUM32 NumUniqueRespIds; /\* Number of items in the following array of

UNUM32\* pUniqueRespIds; /\* Array containing unique response identifiers

responses with a unique response identifier

in this array are considered, when trying to

UNUM32 Time; /\* Cycle time in ms for cyclic send operation or delay

127 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

them to this expected response. \*/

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

{

{

Management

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

128 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

129 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

130 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

131 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

132 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

133 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

134 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

135 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

136 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

137 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

138 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

139 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

140 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

141 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

142 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

143 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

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

<span id="page-143-0"></span>**G Change history of AUTOSAR traceable items**

links in the document.

**TOSAR Release R23-11**

**Number Heading**

[\[SWS\\_VUCM\\_00178\]](#page-73-1)

[\[SWS\\_VUCM\\_00179\]](#page-89-2)

[\[SWS\\_VUCM\\_00180\]](#page-83-1)

<span id="page-143-2"></span>**G.1.1 Added Specification Items in R23-11**

VUCM

cluster VUCM

cluster VUCM

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-143-1"></span>**G.1 Traceable item history of this document according to AU-**

Definition of Port VehiclePackageManagement provided by functional cluster

Definition of Port VehicleStateManagerInterface provided by functional

Definition of Port VehicleDriverApplicationInterface provided by functional

[\[SWS\\_VUCM\\_00136\]](#page-93-0) Definition of Application Error Domain of functional cluster VUCM [\[SWS\\_VUCM\\_00177\]](#page-70-3) Definition of ImplementationDataType SwNameVersionVectorType

[\[SWS\\_VUCM\\_00181\]](#page-73-0) Definition of ServiceInterface VehiclePackageManagement [\[SWS\\_VUCM\\_00182\]](#page-84-0) Definition of ServiceInterface VehicleDriverApplicationInterface [\[SWS\\_VUCM\\_00183\]](#page-90-0) Definition of ServiceInterface VehicleStateManagerInterface [\[SWS\\_VUCM\\_00210\]](#page-40-0) Transferring of software packages on [kProcessing](#page-66-6) state [\[SWS\\_VUCM\\_00251\]](#page-61-1) Definition of ImplementationDataType CampaignHistoryType [\[SWS\\_VUCM\\_00252\]](#page-62-2) Definition of ImplementationDataType CampaignResultType [\[SWS\\_VUCM\\_00253\]](#page-64-2) Definition of ImplementationDataType UCMStepErrorType [\[SWS\\_VUCM\\_00254\]](#page-66-2) Definition of ImplementationDataType UCMHistoryVectorType [\[SWS\\_VUCM\\_00255\]](#page-65-2) Definition of ImplementationDataType SoftwarePackageStepType [\[SWS\\_VUCM\\_00256\]](#page-63-2) Definition of ImplementationDataType UCMMasterResolutionType

[\[SWS\\_VUCM\\_00268\]](#page-71-2) Definition of ImplementationDataType SwPackageDescType

[\[SWS\\_VUCM\\_00290\]](#page-65-3) Definition of ImplementationDataType UCMHistoryType

[\[SWS\\_VUCM\\_00307\]](#page-70-2) Definition of ImplementationDataType VehicleUCMInfo

[\[SWS\\_VUCM\\_00297\]](#page-21-1) Retry Strategy for ServiceBusy

[\[SWS\\_VUCM\\_00298\]](#page-21-2) Retry Strategy for UpdateSessionRejected

[\[SWS\\_VUCM\\_00269\]](#page-72-4) Definition of ImplementationDataType SwPackageDescVectorType

[\[SWS\\_VUCM\\_00291\]](#page-64-3) Definition of ImplementationDataType UCMStepErrorVectorType [\[SWS\\_VUCM\\_00296\]](#page-62-3) Definition of ImplementationDataType CampaignHistoryVectorType

[\[SWS\\_VUCM\\_00304\]](#page-63-3) Definition of ImplementationDataType UCMMasterResolutionVectorType

[\[SWS\\_VUCM\\_00308\]](#page-71-3) Definition of ImplementationDataType UCMIdentifiersAndVersionsType 5

144 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Management

4

[\[SWS\\_VUCM\\_01021\]](#page-92-4) Definition of Port PackageManagement required by functional cluster VUCM

PDUIoCtl(PDU\_IOCTL\_START\_MSG\_FILTER), PDUIoCtl(

PDU\_IOCTL\_CLEAR\_MSG\_FILTER), PDUIoCtl(

5

145 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[\[SWS\\_VUCM\\_01101\]](#page-23-0) Provide information of installed [Software Clusters](#page-6-4) in vehicle [\[SWS\\_VUCM\\_01103\]](#page-23-1) Inform [Backend](#page-6-3) of needed [Software Packages](#page-6-6) for an update

[\[SWS\\_VUCM\\_01114\]](#page-68-2) Definition of ImplementationDataType SafetyConditionType

[\[SWS\\_VUCM\\_01117\]](#page-25-1) V-UCM [VehicleConditionCollection](#page-85-3) field

[\[SWS\\_VUCM\\_01120\]](#page-27-1) Provide [Software Packages](#page-6-6) general information

[\[SWS\\_VUCM\\_01124\]](#page-33-1) Supported protocols by [D-PDU API](#page-6-16) implementation

[\[SWS\\_VUCM\\_01135\]](#page-27-2) Get Software Clusters descriptions from a vehicle [\[SWS\\_VUCM\\_01138\]](#page-69-2) Definition of ImplementationDataType SafetyStateType [\[SWS\\_VUCM\\_01139\]](#page-27-4) [V-UCM](#page-6-1) configured behavior when vehicle safety is not met [\[SWS\\_VUCM\\_01177\]](#page-66-3) Definition of ImplementationDataType CampaignStateType [\[SWS\\_VUCM\\_01178\]](#page-67-3) Definition of ImplementationDataType TransferStateType

[\[SWS\\_VUCM\\_01207\]](#page-39-2) Trigger on [kSoftwarePackage\\_Transferring](#page-66-5) state

[\[SWS\\_VUCM\\_01201\]](#page-38-0) Sequential orchestration of campaigns

[\[SWS\\_VUCM\\_01205\]](#page-15-5) [V-UCM](#page-6-1) internal state persistency

[\[SWS\\_VUCM\\_01209\]](#page-40-1) Trigger on [kProcessing](#page-66-6) state

[\[SWS\\_VUCM\\_01203\]](#page-39-3) CampaignState field

[\[SWS\\_VUCM\\_01204\]](#page-39-1) Initial state

[\[SWS\\_VUCM\\_01122\]](#page-32-2) Supported physical layers by [D-PDU API](#page-6-16) implementation [\[SWS\\_VUCM\\_01123\]](#page-32-3) Supported application layers by [D-PDU API](#page-6-16) implementation

PDU\_IOCTL\_STOP\_MSG\_FILTER)

**Number Heading**

[\[SWS\\_VUCM\\_01003\]](#page-17-2) [V-UCM](#page-6-1) checks states of [UCM](#page-6-10)s

[\[SWS\\_VUCM\\_01016\]](#page-19-3) Invalid Package Manifest [\[SWS\\_VUCM\\_01017\]](#page-19-4) RequestedPackage field

[\[SWS\\_VUCM\\_01019\]](#page-15-6) [V-UCM](#page-6-1) initialization

[\[SWS\\_VUCM\\_01005\]](#page-18-3) [V-UCM](#page-6-1) is discovering [UCM](#page-6-10)s in vehicle

[\[SWS\\_VUCM\\_01013\]](#page-19-0) Too big block size received by [V-UCM](#page-6-1) [\[SWS\\_VUCM\\_01014\]](#page-19-5) Packages transferring sequence [\[SWS\\_VUCM\\_01015\]](#page-19-2) Invalid Vehicle Package manifest

[\[SWS\\_VUCM\\_01020\]](#page-21-3) Retry Strategy for BlockInconsistent

[\[SWS\\_VUCM\\_01105\]](#page-25-2) Interaction of [V-UCM](#page-6-1) with Vehicle Driver [\[SWS\\_VUCM\\_01109\]](#page-27-3) [V-UCM](#page-6-1) provides a safety interface

[\[SWS\\_VUCM\\_01118\]](#page-26-3) V-UCM waiting for vehicle driver approval [\[SWS\\_VUCM\\_01119\]](#page-24-0) Report information of [Software Packages](#page-6-6)

[\[SWS\\_VUCM\\_01131\]](#page-34-1) PDUIoCtl(PDU\_IOCTL\_RESET)

[\[SWS\\_VUCM\\_01132\]](#page-34-2)

[\[SWS\\_VUCM\\_01011\]](#page-18-2) [TransferVehiclePackage](#page-82-2) InsufficientMemory

[\[SWS\\_VUCM\\_01018\]](#page-19-1) [TransferVehiclePackage](#page-82-2) [kBusyWithCampaign](#page-93-2)

Management

4

Transition from [kIdle](#page-66-8) state to [kVehiclePackageTransferring](#page-66-4) and

Transition from [kVehiclePackageTransferring](#page-66-4) state and

Transition from [kVehiclePackageTransferring](#page-66-4) state to

Transition from [kSoftwarePackage\\_Transferring](#page-66-5) state and

Transition from [kSoftwarePackage\\_Transferring](#page-66-5) state and [kTransferring](#page-67-4) state to [kProcessing](#page-66-6) state and [kUpdating](#page-67-7) state

Transition from [kProcessing](#page-66-6) state and [kUpdating](#page-67-7) state to [kCancelling](#page-66-7)

Transition from [kActivating](#page-66-10) state and [kUpdating](#page-67-7) state to [kCancelling](#page-66-7)

Transition from [kVehicleChecking](#page-66-11) state and [kUpdating](#page-67-7) state to [kIdle](#page-66-8)

Transition from [kVehicleChecking](#page-66-11) state and [kUpdating](#page-67-7) state to

[kTransferring](#page-67-4) state to [kCancelling](#page-66-7) state

[kSoftwarePackage\\_Transferring](#page-66-5) state

[kTransferring](#page-67-4) state to [kCancelling](#page-66-7) state

[\[SWS\\_VUCM\\_01234\]](#page-42-3) Transition from [kProcessing](#page-66-6) state to [kActivating](#page-66-10) state

[\[SWS\\_VUCM\\_01240\]](#page-43-1) Transition from [kActivating](#page-66-10) state to [kVehicleChecking](#page-66-11) state

5

146 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

**Number Heading**

[\[SWS\\_VUCM\\_01220\]](#page-41-4)

[\[SWS\\_VUCM\\_01221\]](#page-41-5)

[\[SWS\\_VUCM\\_01222\]](#page-41-6)

[\[SWS\\_VUCM\\_01227\]](#page-42-0)

[\[SWS\\_VUCM\\_01228\]](#page-42-1)

[\[SWS\\_VUCM\\_01236\]](#page-42-4)

[\[SWS\\_VUCM\\_01239\]](#page-43-0)

[\[SWS\\_VUCM\\_01241\]](#page-43-2)

[\[SWS\\_VUCM\\_01242\]](#page-43-3)

[\[SWS\\_VUCM\\_01212\]](#page-40-2) Trigger on [kActivating](#page-66-10) state

[\[SWS\\_VUCM\\_01215\]](#page-40-4) Trigger on [kCancelling](#page-66-7) state [\[SWS\\_VUCM\\_01216\]](#page-40-5) Final action on [kCancelling](#page-66-7) state

[\[SWS\\_VUCM\\_01217\]](#page-41-2) Monitoring of [UCM](#page-6-10)s

[\[SWS\\_VUCM\\_01214\]](#page-40-3) Final action on [kVehicleChecking](#page-66-11) state

[\[SWS\\_VUCM\\_01218\]](#page-41-1) Transition from [kIdle](#page-66-8) state to [kSyncing](#page-66-9) state [\[SWS\\_VUCM\\_01219\]](#page-41-3) Transition from [kSyncing](#page-66-9) state to [kIdle](#page-66-8) state

[kTransferring](#page-67-4) states

[\[SWS\\_VUCM\\_01229\]](#page-42-2) SafetyConditions while processing stream

[kCancelling](#page-66-7) state

[\[SWS\\_VUCM\\_01246\]](#page-44-3) Unreachable UCM during update campaign

[\[SWS\\_VUCM\\_01266\]](#page-46-2) Subordinate Not Available On The Network [\[SWS\\_VUCM\\_01267\]](#page-46-3) Vehicle State Manager Communication Error [\[SWS\\_VUCM\\_01268\]](#page-46-4) Vehicle Driver Interface Communication Error

[\[SWS\\_VUCM\\_01243\]](#page-44-1) Transition from [kCancelling](#page-66-7) state to [kIdle](#page-66-8) state [\[SWS\\_VUCM\\_01244\]](#page-44-2) Cancellation of an update campaign shall be possible

state

state

state

[\[SWS\\_VUCM\\_01247\]](#page-46-0) Method to read History Report [\[SWS\\_VUCM\\_01248\]](#page-46-1) Content of History Report

[\[SWS\\_VUCM\\_01269\]](#page-47-1) Campaign cancellation history

[\[SWS\\_VUCM\\_01272\]](#page-28-0) [VehicleCheck](#page-92-6) call not permitted

[\[SWS\\_VUCM\\_01270\]](#page-45-1) New campaign disabling [\[SWS\\_VUCM\\_01271\]](#page-45-2) New campaign enabling

[\[SWS\\_VUCM\\_01265\]](#page-39-4) TransferState field

Management

4

**Number Heading**

[\[SWS\\_VUCM\\_01278\]](#page-29-3)

none

none

[\[SWS\\_VUCM\\_01273\]](#page-45-3) [CancelCampaign](#page-75-3) [kCancelFailed](#page-93-12) error

[State Manager](#page-6-8)

[\[SWS\\_VUCM\\_01302\]](#page-49-3) [Vehicle Package](#page-6-5) authentication failure [\[SWS\\_VUCM\\_01303\]](#page-49-1) Dependencies between [Software Clusters](#page-6-4)

[\[SWS\\_VUCM\\_01306\]](#page-50-4) [TransferExit](#page-81-1) Invalid package manifest [\[SWS\\_VUCM\\_01307\]](#page-50-5) [Vehicle Package](#page-6-5) format not supported

[\[SWS\\_VUCM\\_01279\]](#page-46-5) Keep history of Driver notification during campaign

[\[SWS\\_VUCM\\_01275\]](#page-29-2) Safety conditions during activation

[\[SWS\\_VUCM\\_01280\]](#page-45-5) Maximum campaign duration

[\[SWS\\_VUCM\\_01305\]](#page-49-2) [Vehicle Package](#page-6-5) format

[\[SWS\\_VUCM\\_01311\]](#page-49-0) Semantic versionning

<span id="page-146-0"></span>**G.1.2 Changed Specification Items in R23-11**

<span id="page-146-1"></span>**G.1.3 Deleted Specification Items in R23-11**

[\[SWS\\_VUCM\\_01301\]](#page-48-0) [Vehicle Package](#page-6-5) authentication

[\[SWS\\_VUCM\\_01274\]](#page-45-4) [CancelCampaign](#page-75-3) [kOperationNotPermitted](#page-93-11) error

[\[SWS\\_VUCM\\_01276\]](#page-43-4) Transition from [kRollingBackFailed](#page-66-12) state to [kIdle](#page-66-8) state

[\[SWS\\_VUCM\\_01277\]](#page-44-4) Transition from [kCancelling](#page-66-7) state to [kRollingBackFailed](#page-66-12) state

[\[SWS\\_VUCM\\_01308\]](#page-50-6) Check Vehicle Package version compatibility against V-UCM version [\[SWS\\_VUCM\\_01309\]](#page-68-3) Definition of ImplementationDataType VehicleConditionCollectionType

**Table G.1: Added Specification Items in R23-11**

147 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[\[SWS\\_VUCM\\_01310\]](#page-69-3) Definition of ImplementationDataType VehicleConditionType

[V-UCM](#page-6-1) behaviour in case a safety condition is not supported by [Vehicle](#page-6-8)

Management

<span id="page-147-0"></span>**G.1.4 Added Constraints in R23-11**

**Number Heading**

<span id="page-147-1"></span>**G.1.5 Changed Constraints in R23-11**

<span id="page-147-2"></span>**G.1.6 Deleted Constraints in R23-11**

**TOSAR Release R24-11**

**Number Heading**

[\[SWS\\_VUCM\\_01023\]](#page-17-3) UcmStep order

<span id="page-147-4"></span>**G.2.1 Added Specification Items in R24-11**

[\[SWS\\_VUCM\\_01024\]](#page-53-0) LogMessage CampaignStarted [\[SWS\\_VUCM\\_01025\]](#page-52-0) LogMessage CampaignAborted

[\[SWS\\_VUCM\\_01026\]](#page-55-0) LogMessage SoftwarePackageTransferStarted

none

none

[\[SWS\\_VUCM\\_CONSTR\\_00005\]](#page-28-1) Safety state change

[\[SWS\\_VUCM\\_CONSTR\\_00009\]](#page-28-2) Safety condition change

[\[SWS\\_VUCM\\_CONSTR\\_00003\]](#page-26-0) Exclusive use of Vehicle Driver Interface

[\[SWS\\_VUCM\\_CONSTR\\_00006\]](#page-29-1) Exclusive use of Vehicle State Manager

[\[SWS\\_VUCM\\_CONSTR\\_00011\]](#page-30-1) Flashing Adapter provided interface [\[SWS\\_VUCM\\_CONSTR\\_00013\]](#page-50-3) Confidential information protection [\[SWS\\_VUCM\\_CONSTR\\_00015\]](#page-28-3) Trigger on [kVehicleChecking](#page-66-11) state [\[SWS\\_VUCM\\_CONSTR\\_00016\]](#page-24-3) OTA Client use of RequestedPackage field [\[SWS\\_VUCM\\_CONSTR\\_00017\]](#page-25-3) Interaction of [V-UCM](#page-6-1) with Vehicle Driver

[\[SWS\\_VUCM\\_CONSTR\\_00018\]](#page-17-1) V-UCM uniqueness in vehicle

[\[SWS\\_VUCM\\_CONSTR\\_00004\]](#page-26-2) Unsupported safety by Vehicle driver interface

[\[SWS\\_VUCM\\_CONSTR\\_00007\]](#page-29-4) Unsupported safety conditions by Vehicle State Manager

**Table G.2: Added Constraints in R23-11**

<span id="page-147-3"></span>**G.2 Traceable item history of this document according to AU-**

[\[SWS\\_VUCM\\_01022\]](#page-67-2) Definition of ImplementationDataType CampaignStateProgressInfoType

5

148 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Management

4

[\[SWS\\_VUCM\\_01027\]](#page-55-1) LogMessage SoftwarePackageTransferFinished [\[SWS\\_VUCM\\_01028\]](#page-56-1) LogMessage VehiclePackageTransferFailed [\[SWS\\_VUCM\\_01029\]](#page-54-0) LogMessage SoftwarePackageTransferFailed

[\[SWS\\_VUCM\\_01033\]](#page-20-1) Unreachable UCM during Packages transferring sequence

[\[SWS\\_VUCM\\_01140\]](#page-72-5) Definition of ImplementationDataType VehiclePackageDescriptionType

[\[SWS\\_VUCM\\_01142\]](#page-84-1) Definition of Field VehicleDriverApplicationInterface.ApprovalRequired [\[SWS\\_VUCM\\_01143\]](#page-85-0) Definition of Field VehicleDriverApplicationInterface.CampaignState

[\[SWS\\_VUCM\\_01145\]](#page-85-1) Definition of Method VehicleDriverApplicationInterface.CancelCampaign [\[SWS\\_VUCM\\_01146\]](#page-86-0) Definition of Method VehicleDriverApplicationInterface.AllowCampaign

[\[SWS\\_VUCM\\_01149\]](#page-87-0) Definition of Method VehicleDriverApplicationInterface.GetCampaignHistory [\[SWS\\_VUCM\\_01150\]](#page-88-0) Definition of Method VehicleDriverApplicationInterface.GetSwClusterInfo

[\[SWS\\_VUCM\\_01159\]](#page-75-1) Definition of Field VehiclePackageManagement.VehicleConditionCollection

[\[SWS\\_VUCM\\_01166\]](#page-82-1) Definition of Method VehiclePackageManagement.TransferVehiclePackage [\[SWS\\_VUCM\\_01167\]](#page-77-1) Definition of Method VehiclePackageManagement.GetCampaignHistory [\[SWS\\_VUCM\\_01168\]](#page-77-0) Definition of Method VehiclePackageManagement.GetSwClusterInfo [\[SWS\\_VUCM\\_01169\]](#page-78-0) Definition of Method VehiclePackageManagement.GetSwPackages

5

149 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[\[SWS\\_VUCM\\_01160\]](#page-75-0) Definition of Method VehiclePackageManagement.CancelCampaign [\[SWS\\_VUCM\\_01161\]](#page-76-0) Definition of Method VehiclePackageManagement.AllowCampaign [\[SWS\\_VUCM\\_01162\]](#page-76-1) Definition of Method VehiclePackageManagement.DeleteTransfer [\[SWS\\_VUCM\\_01163\]](#page-79-1) Definition of Method VehiclePackageManagement.TransferData [\[SWS\\_VUCM\\_01164\]](#page-81-0) Definition of Method VehiclePackageManagement.TransferExit [\[SWS\\_VUCM\\_01165\]](#page-82-0) Definition of Method VehiclePackageManagement.TransferStart

[\[SWS\\_VUCM\\_01147\]](#page-86-1) Definition of Method VehicleDriverApplicationInterface.Approve

[\[SWS\\_VUCM\\_01156\]](#page-74-0) Definition of Field VehiclePackageManagement.TransferState [\[SWS\\_VUCM\\_01157\]](#page-74-1) Definition of Field VehiclePackageManagement.CampaignState [\[SWS\\_VUCM\\_01158\]](#page-74-2) Definition of Field VehiclePackageManagement.RequestedPackage

V-UCM behavior in case a safety condition is not supported by Vehicle Driver

Definition of Field VehicleDriverApplicationInterface.VehicleCondition

Definition of Method VehicleDriverApplicationInterface.ReportUnsupported

Definition of Method VehicleDriverApplicationInterface.GetSwPackage

Definition of Method VehicleDriverApplicationInterface.GetVehiclePackage

[\[SWS\\_VUCM\\_01030\]](#page-56-2) LogMessage UpdateStarted [\[SWS\\_VUCM\\_01031\]](#page-53-1) LogMessage CampaignFailed [\[SWS\\_VUCM\\_01032\]](#page-54-1) LogMessage CampaignSuccessful

[\[SWS\\_VUCM\\_01034\]](#page-21-0) Retry Strategy for Transfer methods

Interface

Collection

SafetyConditions

Description

Description

**Number Heading**

[\[SWS\\_VUCM\\_01141\]](#page-26-1)

[\[SWS\\_VUCM\\_01144\]](#page-85-2)

[\[SWS\\_VUCM\\_01148\]](#page-87-1)

[\[SWS\\_VUCM\\_01151\]](#page-88-1)

[\[SWS\\_VUCM\\_01152\]](#page-89-1)

Management

4

[\[SWS\\_VUCM\\_01173\]](#page-91-1) Definition of Field VehicleStateManagerInterface.VehicleConditionCollection [\[SWS\\_VUCM\\_01174\]](#page-91-0) Definition of Method VehicleStateManagerInterface.PublishSafetyState

[\[SWS\\_VUCM\\_01170\]](#page-78-1) Definition of Method VehiclePackageManagement.GetVehicleUCMInfo [\[SWS\\_VUCM\\_01171\]](#page-79-0) Definition of Method VehiclePackageManagement.SwPackageInventory

[\[SWS\\_VUCM\\_01172\]](#page-90-1) Definition of Field VehicleStateManagerInterface.CampaignState

[\[SWS\\_VUCM\\_01179\]](#page-92-5) Definition of Method VehicleStateManagerInterface.VehicleCheck

[\[SWS\\_VUCM\\_01314\]](#page-51-4) [Software Package](#page-6-6) transfer - log start of [Software Package](#page-6-6) transfer [\[SWS\\_VUCM\\_01315\]](#page-51-5) [Software Package](#page-6-6) transfer - log end of [Software Package](#page-6-6) transfer

**Table G.3: Added Specification Items in R24-11**

[\[SWS\\_VUCM\\_00136\]](#page-93-0) Definition of Application Error Domain of functional cluster VUCM

[\[SWS\\_VUCM\\_00304\]](#page-63-3) Definition of ImplementationDataType VUCMResolutionVectorType

5

150 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[\[SWS\\_VUCM\\_00181\]](#page-73-0) Definition of ServiceInterface VehiclePackageManagement [\[SWS\\_VUCM\\_00182\]](#page-84-0) Definition of ServiceInterface VehicleDriverApplicationInterface [\[SWS\\_VUCM\\_00183\]](#page-90-0) Definition of ServiceInterface VehicleStateManagerInterface [\[SWS\\_VUCM\\_00252\]](#page-62-2) Definition of ImplementationDataType CampaignResultType [\[SWS\\_VUCM\\_00256\]](#page-63-2) Definition of ImplementationDataType VUCMResolutionType [\[SWS\\_VUCM\\_00268\]](#page-71-2) Definition of ImplementationDataType SwPackageDescType

[Vehicle Package](#page-6-5) transfer failure - log failure during transfer of [Vehicle](#page-6-5)

[Software Package](#page-6-6) transfer failure - log failure during transfer of

[\[SWS\\_VUCM\\_01282\]](#page-43-5) Transition from [kVehicleChecking](#page-66-11) state to [kIdle](#page-66-8) state

**Number Heading**

[\[SWS\\_VUCM\\_01316\]](#page-51-6)

[\[SWS\\_VUCM\\_01317\]](#page-52-1)

[\[SWS\\_VUCM\\_01175\]](#page-24-1) Software Package deletion

[\[SWS\\_VUCM\\_01176\]](#page-24-2) Software Package authentication failure

[\[SWS\\_VUCM\\_01180\]](#page-25-4) DeleteTranfer OperationNotPermited error

[\[SWS\\_VUCM\\_01283\]](#page-47-2) Errors returned by UCM during campaign [\[SWS\\_VUCM\\_01312\]](#page-51-2) Campaign start - log start of update campaign [\[SWS\\_VUCM\\_01313\]](#page-51-3) Campaign abort - log abort of update campaign

[Package](#page-6-5)

<span id="page-149-0"></span>**G.2.2 Changed Specification Items in R24-11**

[\[SWS\\_VUCM\\_01003\]](#page-17-2) [V-UCM](#page-6-1) checks states of [UCM](#page-6-10)s

**Number Heading**

[Software Package](#page-6-6) [\[SWS\\_VUCM\\_01318\]](#page-52-2) Start of update - log start of update process [\[SWS\\_VUCM\\_01319\]](#page-52-3) Campaign result - log failure of update campaign [\[SWS\\_VUCM\\_01320\]](#page-52-4) Campaign result - log success of update campaign Management

4

[\[SWS\\_VUCM\\_01018\]](#page-19-1) [TransferVehiclePackage](#page-82-2) [kBusyWithCampaign](#page-93-2)

[\[SWS\\_VUCM\\_01207\]](#page-39-2) Trigger on [kSoftwarePackage\\_Transferring](#page-66-5) state

[\[SWS\\_VUCM\\_01221\]](#page-41-5) Transition from [kVehiclePackageTransferring](#page-66-4) state

[\[SWS\\_VUCM\\_01234\]](#page-42-3) Transition from [kProcessing](#page-66-6) state to [kActivating](#page-66-10) state [\[SWS\\_VUCM\\_01236\]](#page-42-4) Transition from [kProcessing](#page-66-6) state to [kCancelling](#page-66-7) state [\[SWS\\_VUCM\\_01239\]](#page-43-0) Transition from [kActivating](#page-66-10) state to [kCancelling](#page-66-7) state

[\[SWS\\_VUCM\\_01242\]](#page-43-3) Transition from [kVehicleChecking](#page-66-11) stateto [kIdle](#page-66-8) state

[\[SWS\\_VUCM\\_01276\]](#page-43-4) Transition from [kRollingBackFailed](#page-66-12) state to [kIdle](#page-66-8) state

[\[SWS\\_VUCM\\_01277\]](#page-44-4) Transition from [kCancelling](#page-66-7) state to [kRollingBackFailed](#page-66-12) state

[\[SWS\\_VUCM\\_01308\]](#page-50-6) Check Vehicle Package version compatibility against V-UCM version

**Table G.4: Changed Specification Items in R24-11**

151 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

[V-UCM](#page-6-1) behaviour in case a safety condition is not supported by [Vehicle](#page-6-8)

[\[SWS\\_VUCM\\_01243\]](#page-44-1) Transition from [kCancelling](#page-66-7) state to [kIdle](#page-66-8) state [\[SWS\\_VUCM\\_01244\]](#page-44-2) Cancellation of an update campaign shall be possible

[\[SWS\\_VUCM\\_01246\]](#page-44-3) Unreachable UCM during update campaign

[\[SWS\\_VUCM\\_01266\]](#page-46-2) Subordinate Not Available On The Network

[State Manager](#page-6-8)

[\[SWS\\_VUCM\\_01307\]](#page-50-5) [Vehicle Package](#page-6-5) format not supported

[\[SWS\\_VUCM\\_01265\]](#page-39-4) TransferState field

[\[SWS\\_VUCM\\_01270\]](#page-45-1) New campaign disabling

[\[SWS\\_VUCM\\_01305\]](#page-49-2) [Vehicle Package](#page-6-5) format

<span id="page-150-0"></span>**G.2.3 Deleted Specification Items in R24-11**

[\[SWS\\_VUCM\\_01241\]](#page-43-2) Transition from [kVehicleChecking](#page-66-11) state to [kCancelling](#page-66-7) state

[\[SWS\\_VUCM\\_01220\]](#page-41-4) Transition from [kIdle](#page-66-8) state to [kVehiclePackageTransferring](#page-66-4)

Transition from [kSoftwarePackage\\_Transferring](#page-66-5) state to

Transition from [kSoftwarePackage\\_Transferring](#page-66-5) state to

[\[SWS\\_VUCM\\_01118\]](#page-26-3) V-UCM waiting for vehicle driver approval

[\[SWS\\_VUCM\\_01218\]](#page-41-1) Transition from [kIdle](#page-66-8) state to [kSyncing](#page-66-9) state [\[SWS\\_VUCM\\_01219\]](#page-41-3) Transition from [kSyncing](#page-66-9) state to [kIdle](#page-66-8) state

[kCancelling](#page-66-7) state

[kProcessing](#page-66-6) state

**Number Heading**

[\[SWS\\_VUCM\\_01227\]](#page-42-0)

[\[SWS\\_VUCM\\_01228\]](#page-42-1)

[\[SWS\\_VUCM\\_01278\]](#page-29-3)

none

Management

<span id="page-151-0"></span>**G.2.4 Added Constraints in R24-11**

**Number Heading**

<span id="page-151-1"></span>**G.2.5 Changed Constraints in R24-11**

**Number Heading**

<span id="page-151-2"></span>**G.2.6 Deleted Constraints in R24-11**

none

[\[SWS\\_VUCM\\_CONSTR\\_00019\]](#page-28-4) Safety handling after reboot

[\[SWS\\_VUCM\\_CONSTR\\_00017\]](#page-25-3) Interaction of [V-UCM](#page-6-1) with Vehicle Driver

**Table G.5: Added Constraints in R24-11**

**Table G.6: Changed Constraints in R24-11**

152 of 152 Document ID 1090: AUTOSAR\_AP\_SWS\_VehicleUpdateAndConfigurationManagement

Management