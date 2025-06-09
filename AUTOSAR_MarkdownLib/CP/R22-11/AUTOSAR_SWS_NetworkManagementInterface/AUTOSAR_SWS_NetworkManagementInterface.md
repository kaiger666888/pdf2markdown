• Refined Partial Network Cluster

functionality and Partial Network

requirements were change to notes

PNC-to-channel-mapping and PNC

Coordinator functionality when using 10BASE-T1S in combination with

• Multicore Distribution support (draft)

• Changed Document Status from

• Reworked Partial Network

• Caveats that were no real

shutdown functionality • Introduction of Dynamic

Learning algorithm

PLCA media access

change to SwC • Editorial changes

• Minor changes

Final to published

added

1 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

• Support for synchronized PNC

• Added limitation regarding Nm

• Support for passing NM state

Management Interface

**Document Title** Specification of Network

**Document Change History**

handling

• Editorial changes

Cluster handling

• Editorial changes

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 228

• Removed LinNM from the

• Header File Cleanup

• Removed obsolete elements

• minor corrections / clarifications /

• Add functionality for synchronizing

ComMChannels to each other in

• minor corrections / clarifications /

• "'Coordination algorithm"' and

• Make the CarWakeup feature

• Debugging support marked as

• Corrections on the requirement

• Clarification at use of callback versus

• Rework of wakeup and abortion of

• Rework of coordination of nested

available

obsolete

tracing

callout

• Editorial changes

• Editorial changes

sub-busses

2 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

coordinated shutdown

editorial changes; For details please refer to the ChangeDocumentation

"'Coordinated shutdown"' redefined

channel A and channel B • removed dependencies of

respect to NMVariants

editorial changes; For details please refer to the ChangeDocumentation

architecture

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Correct multiplicity and dependency

RemoteSleepIndication feature • Corrections on MainFunction and

• Formal correction on REQ Tags

• Removed chapter(s) on change

delay timer for Coordination

Services for Coordinator Synchonization Algorithm

• NmMultipleChannelsEnabled

• Added Mandatory Interfaces

• move NmPassiveMode

channel configuration • Removed Nm\_ReturnType

NmCarWakup-Feature • Added support of coordinated shutdown of nested sub-busses

• Release check added

• ChannelID harmonized in

• Merged and corrected calculation of

• Correction of parametrization and

• Moved Nm\_Passive\_Mode\_Enabled Parameter back to global container

provided by ComM to Chapter 8.6.1

• Enabled form global configuration to

• Fixed some min and max values of FloatPAramDef configuration

• DET Error Code for false Pointer

• Nm-State-changes in Userdata via

of configuration parameter

coordinated shutdown

• Remove DEM usage

• Corrections on

• Editorial changes

documentation

Algorithm

removed

parameters • Added support of

added

NmIf

3 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

COM-Stack

• Introduction J1939Nm

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

AUTOSAR Release Managment

Administration

Administration

Administration

• Remove explicit support for OSEK

reworked (chapter 7.2 and 7.2.4) • Debugging functionality added • Link time configuration variant

NM from specification • NM Coordinator functionality

• Legal disclaimer revised

introduced

Administration Legal disclaimer revised

Administration Initial release

4 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms and Abbreviations](#page-10-0) 11

[3 Related documentation](#page-12-0) 13

[4 Constraints and assumptions](#page-13-0) 14

[5 Dependencies to other modules](#page-15-0) 16

[6 Requirements traceability](#page-19-0) 20

[7 Functional specification](#page-38-0) 39

[7.1 Base functionality](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.2 NM Coordinator functionality](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.2.1 Applicability of the NM Coordinator functionality](#page-39-1) . . . . . . . 40 [7.2.2 Keeping coordinated busses alive](#page-40-0) . . . . . . . . . . . . . . . 41 [7.2.3 Shutdown of coordinated busses](#page-41-0) . . . . . . . . . . . . . . . . 42 [7.2.4 Coordination of nested sub-busses](#page-43-0) . . . . . . . . . . . . . . 44 [7.2.5 Calculation of shutdown timers](#page-46-0) . . . . . . . . . . . . . . . . . 47 [7.2.6 Synchronization Use Case 1 - Synchronous command](#page-47-0) . . . 48 [7.2.7 Synchronization Use Case 2 - Synchronous initiation](#page-47-1) . . . . 48 [7.2.8 Synchronization Use Case 3 - Synchronous network sleep](#page-48-0) . 49 [7.2.8.1 Examples](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . 50

[7.3 Wakeup and abortion of the coordinated shutdown](#page-50-0) . . . . . . . . . . . 51 [7.3.1 External network wakeup](#page-50-1) . . . . . . . . . . . . . . . . . . . . 51 [7.3.2 Coordinated wakeup](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . 52 [7.3.3 Abortion of the coordinated shutdown](#page-51-1) . . . . . . . . . . . . . 52 [7.4 Partial Network functionality](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.4.1 PNC bit vector filter algorithm](#page-53-1) . . . . . . . . . . . . . . . . . . 54 [7.4.2 Aggregation of PNC requests](#page-55-0) . . . . . . . . . . . . . . . . . . 56

6 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

[5.1 Interfaces to modules](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.1.1 ComM, CanNm, J1939Nm, FrNm, UdpNm, generic bus spe-](#page-17-0)

[5.1.2 Error handling modules](#page-17-1) . . . . . . . . . . . . . . . . . . . . . 18 [5.1.3 BSW Scheduler](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.2 File structure](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.2.1 Code file structure](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.2.2 Header file structure](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . 19

[cific NM layers and CDD](#page-17-0) . . . . . . . . . . . . . . . . . . . . 18

[3.1 Input documents](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.2 Related specification](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Specific limitations of the current release](#page-13-2) . . . . . . . . . . . . . . . . . 14 [4.3 Applicability to automotive domains](#page-14-0) . . . . . . . . . . . . . . . . . . . . 15

**Contents**

[Cluster](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 56

[tionality](#page-68-2) . . . . . . . . . . . . . . . . . . . . . . . . . 69

[7.4.2.1 Aggregation of internal and external Partial Network](#page-55-1)

[7.5.3.2 Prerequisites for synchronized PNC shutdown func-](#page-68-2)

[7.5.4 Configuration of global parameters for bus specific networks](#page-68-3) 69 [7.6 NM\\_BUSNM\\_LOCALNM](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.7 Multicore Distribution](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.8 Additional Functionality](#page-69-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.8.1 Nm\\_CarWakeUpIndication](#page-69-3) . . . . . . . . . . . . . . . . . . . 70 [7.8.2 Nm\\_StateChangeNotification](#page-70-0) . . . . . . . . . . . . . . . . . . 71 [7.9 Error classification](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [7.9.1 Development Errors](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . 72 [7.9.2 Runtime Errors](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [7.9.3 Transient Faults](#page-71-3) . . . . . . . . . . . . . . . . . . . . . . . . . 72 [7.9.4 Production Errors](#page-71-4) . . . . . . . . . . . . . . . . . . . . . . . . 72 [7.9.5 Extended Production Errors](#page-72-0) . . . . . . . . . . . . . . . . . . . 73

[8 API specification](#page-73-0) 74

7 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

[8.1 Imported types](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.2 Type definitions](#page-73-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.2.1 Nm\\_ModeType](#page-73-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.2.2 Nm\\_StateType](#page-73-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.2.3 Nm\\_BusNmType](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . 75 [8.2.4 Nm\\_ConfigType](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . 75 [8.3 Function definitions](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [8.3.1 Standard services provided by NM Interface](#page-75-1) . . . . . . . . . 76 [8.3.1.1 Nm\\_Init](#page-75-2) . . . . . . . . . . . . . . . . . . . . . . . . . 76 [8.3.1.2 Nm\\_PassiveStartUp](#page-75-3) . . . . . . . . . . . . . . . . . . 76 [8.3.1.3 Nm\\_NetworkRequest](#page-76-0) . . . . . . . . . . . . . . . . . 77 [8.3.1.4 Nm\\_NetworkRelease](#page-77-0) . . . . . . . . . . . . . . . . . . 78 [8.3.2 Communication control services provided by NM Interface](#page-78-0) . 79 [8.3.2.1 Nm\\_DisableCommunication](#page-78-1) . . . . . . . . . . . . . . 79 [8.3.2.2 Nm\\_EnableCommunication](#page-79-0) . . . . . . . . . . . . . . 80 [8.3.3 Partial Network services provided by NM Interface](#page-80-0) . . . . . . 81 [8.3.3.1 Nm\\_RequestSynchronizedPncShutdown](#page-80-1) . . . . . . . 81 [8.3.3.2 Nm\\_UpdateIRA](#page-80-2) . . . . . . . . . . . . . . . . . . . . . 81 [8.3.4 Extra services provided by NM Interface](#page-81-0) . . . . . . . . . . . . 82 [8.3.4.1 Nm\\_SetUserData](#page-81-1) . . . . . . . . . . . . . . . . . . . . 82

[7.4.2.2 Aggregation of external Partial Network Cluster](#page-58-0) . . . 59 [7.4.3 EIRA / ERA state and PNC reset timer handling](#page-59-0) . . . . . . . 60 [7.4.4 Synchronized PNC shutdown functionality](#page-61-0) . . . . . . . . . . 62 [7.5 Prerequisites of bus specific Network Management modules](#page-64-0) . . . . . . 65 [7.5.1 Prerequisites for basic functionality](#page-64-1) . . . . . . . . . . . . . . 65 [7.5.2 Prerequisites for NM Coordinator functionality](#page-65-0) . . . . . . . . 66 [7.5.3 Prerequisites of Partial Network functionality](#page-68-0) . . . . . . . . . 69 [7.5.3.1 Prerequisite for aggregation of PNC requests](#page-68-1) . . . . 69

[8.3.4.2 Nm\\_GetUserData](#page-82-0) . . . . . . . . . . . . . . . . . . . 83 [8.3.4.3 Nm\\_GetPduData](#page-83-0) . . . . . . . . . . . . . . . . . . . . 84 [8.3.4.4 Nm\\_RepeatMessageRequest](#page-83-1) . . . . . . . . . . . . . 84 [8.3.4.5 Nm\\_GetNodeIdentifier](#page-84-0) . . . . . . . . . . . . . . . . . 85 [8.3.4.6 Nm\\_GetLocalNodeIdentifier](#page-85-0) . . . . . . . . . . . . . . 86 [8.3.4.7 Nm\\_CheckRemoteSleepIndication](#page-86-0) . . . . . . . . . . 87 [8.3.4.8 Nm\\_GetState](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . 88 [8.3.4.9 Nm\\_GetVersionInfo](#page-87-1) . . . . . . . . . . . . . . . . . . . 88 [8.3.4.10 Nm\\_PnLearningRequest](#page-88-0) . . . . . . . . . . . . . . . . 89

[8.4 Call-back notifications](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [8.4.1 Standard Call-back notifications](#page-89-1) . . . . . . . . . . . . . . . . 90 [8.4.1.1 Nm\\_NetworkStartIndication](#page-89-2) . . . . . . . . . . . . . . 90 [8.4.1.2 Nm\\_NetworkMode](#page-90-0) . . . . . . . . . . . . . . . . . . . 91 [8.4.1.3 Nm\\_BusSleepMode](#page-90-1) . . . . . . . . . . . . . . . . . . 91 [8.4.1.4 Nm\\_PrepareBusSleepMode](#page-91-0) . . . . . . . . . . . . . . 92 [8.4.1.5 NM\\_SynchronizeMode](#page-91-1) . . . . . . . . . . . . . . . . . 92 [8.4.1.6 Nm\\_RemoteSleepIndication](#page-92-0) . . . . . . . . . . . . . . 93 [8.4.1.7 Nm\\_RemoteSleepCancellation](#page-92-1) . . . . . . . . . . . . 93 [8.4.1.8 Nm\\_SynchronizationPoint](#page-93-0) . . . . . . . . . . . . . . . 94 [8.4.1.9 Nm\\_CoordReadyToSleepIndication](#page-93-1) . . . . . . . . . . 94 [8.4.1.10 Nm\\_CoordReadyToSleepCancellation](#page-94-0) . . . . . . . . 95 [8.4.1.11 Nm\\_ForwardSynchronizedPncShutdown](#page-95-0) . . . . . . . 96 [8.4.1.12 Nm\\_PncBitVectorRxIndication](#page-95-1) . . . . . . . . . . . . . 96 [8.4.1.13 Nm\\_PncBitVectorTxIndication](#page-96-0) . . . . . . . . . . . . . 97 [8.4.1.14 Nm\\_PncBitVectorTxConfirmation](#page-96-1) . . . . . . . . . . . 97 [8.4.2 Extra Call-back notifications](#page-97-0) . . . . . . . . . . . . . . . . . . 98 [8.4.2.1 Nm\\_PduRxIndication](#page-97-1) . . . . . . . . . . . . . . . . . . 98 [8.4.2.2 Nm\\_StateChangeNotification](#page-98-0) . . . . . . . . . . . . . 99 [8.4.2.3 Nm\\_RepeatMessageIndication](#page-98-1) . . . . . . . . . . . . 99 [8.4.2.4 Nm\\_TxTimeoutException](#page-99-0) . . . . . . . . . . . . . . . 100 [8.4.2.5 Nm\\_CarWakeUpIndication](#page-100-0) . . . . . . . . . . . . . . . 101

[8.5 Scheduled functions](#page-100-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [8.5.1 Nm\\_MainFunction](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . 102 [8.6 Expected interfaces](#page-101-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 102 [8.6.1 Mandatory Interfaces](#page-101-2) . . . . . . . . . . . . . . . . . . . . . . 102 [8.6.2 Optional Interfaces](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . 103 [8.6.3 Configurable Interfaces](#page-103-0) . . . . . . . . . . . . . . . . . . . . . 104 [8.6.3.1 NmCarWakeUpCallout](#page-103-1) . . . . . . . . . . . . . . . . . 104

[8.7 Version Check](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105

[9.1 Basic functionality](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [9.2 Seq of NM Coordinator functionality](#page-105-2) . . . . . . . . . . . . . . . . . . . . 106 [9.3 Sequence of Partial network functionality](#page-107-0) . . . . . . . . . . . . . . . . . 108

[9 Sequence diagrams](#page-105-0) 106

[10 Configuration specification](#page-112-0) 113

8 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

[10.1 How to read this chapter](#page-112-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 113

[10.2 Configuration parameters](#page-112-2) . . . . . . . . . . . . . . . . . . . . . . . . . 113 [10.2.1 Nm](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [10.3 Global configurable parameters](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . 115 [10.3.1 NmGlobalConfig](#page-114-1) . . . . . . . . . . . . . . . . . . . . . . . . . 115 [10.3.2 NmGlobalConstants](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . 116 [10.3.3 NmGlobalProperties](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . . 117 [10.3.4 NmGlobalFeatures](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . 120 [10.4 Channel configurable parameters](#page-125-0) . . . . . . . . . . . . . . . . . . . . . 127 [10.4.1 NmChannelConfig](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . 127 [10.4.2 NmPnFilterMaskByte](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . 133 [10.4.3 NmBusType](#page-133-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 134 [10.4.4 NmGenericBusNmConfig](#page-133-1) . . . . . . . . . . . . . . . . . . . . 134 [10.4.5 NmStandardBusNmConfig](#page-134-0) . . . . . . . . . . . . . . . . . . . 135 [10.5 Published Information](#page-135-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 136

[A Not applicable requirements](#page-136-0) 137

9 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-9-0"></span>**1 Introduction and functional overview**

Additionally, this document describes the following optional features:

**Management Interface** module.

also referred to as Basic functionality.

*functionality*.

*functionality*.

direct OSEK NM.

This document describes the concept, interfaces and configuration of the **Network**

The **Network Management Interface** is an adaptation layer between the AUTOSAR Communication Manager and the AUTOSAR bus specific network management modules (e.g. CAN Network Management and FlexRay Network Management). This is

• interoperability between several networks connected to the same (coordinator) ECU that run AUTOSAR [NM](#page-10-1), where "interoperability" means that these networks can be put to sleep synchronously. This is also referred to as *NM Coordinator*

• Partial Network Cluster ([PNC](#page-10-2)) handling, including handling of PNC timers and handling of synchronized PNC shutdown requests. If Partial Network is enabled, AUTOSAR NM aggregates all internal PNC requests (notified by [ComM](#page-10-3)), all external PNC requests (notified by the <Bus>Nm's) and manage the PNC timers of each notified PNC. Additionally, if using the synchronized PNC shutdown functionality, AUTOSAR NM collect all synchronized PNC shutdown requests (notified by ComM) and control the PNC shutdown handling. For transmission of PN shutdown messages the AUTOSAR NM indicate the <Bus>Nm to fetch the aggregated PN shutdown requests. On reception of PN shutdown message the AUTOSAR NM acts as an interface layer between <Bus>Nm's and ComM. It forwards requests from <Bus>Nm's to ComM. Handling of PNC timer and handling of synchronized PNC shutdown requests are also referred to as *Partial Network*

Support of the *NM Coordinator functionality* and *Partial Network functionality* are optional. A **Network Management Interface** implementation can either support only

The **Network Management Interface** is constructed to support generic lower layer modules that follow a fixed set of requirement for bus specific NM modules. This will allow third parties to offer support for OEM specific or legacy NM protocols such as

10 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

Basic functionality or one of the following combinations:

• Basic functionality and *NM Coordinator functionality*.

• Basic functionality and *Partial Network functionality*.

<span id="page-10-0"></span>**2 Acronyms and Abbreviations**

CanIf CAN Interface module

<span id="page-10-1"></span>NM Network Management

<span id="page-10-2"></span>PNC Partial network cluster

**Terms: Definition:**

CC Communication controller

CanNm CAN Network Management module

<span id="page-10-3"></span>ComM Communication Manager module EcuM ECU State Manager module DEM Diagnostic Event Manager module

OEM Original Equipment Manufacturer CBV Control Bit Vector in NM-message

**Abbreviation / Acronym: Description:**

sary].

The glossary below includes acronyms and abbreviations and terms relevant to the Network Management Interface module that are not included in the [\[1,](#page-12-3) AUTOSAR glos-

<span id="page-10-10"></span>Nm Generic Network Management Interface module, this ist the abre-

Bus-Sleep Mode Network mode where all interconnected communication controllers are in the sleep mode.

<span id="page-10-8"></span><span id="page-10-5"></span>NM-Cluster Set of NM nodes coordinated with the use of the NM algorithm. NM-Coordinator A functionality of the Nm which allows coordination of network sleep for multiple NM Channels. NM-Message Packet of information exchanged for purposes of the NM algo-

NM-Timeout Timeout in the NM algorithm that initiates transition into Bus-

NM User Data Supplementary application specific piece of data that is attached

Node Identifier Node address information exchanged for purposes of the NM al-

Bus Physical communication medium to which a NM node/ecu is con-

<span id="page-10-6"></span>network Entity of all NM nodes/ecus which are connected to the same

<span id="page-10-9"></span>Coordinated shutdown Shutdown of two or more busses in a way that their shutdown is

<span id="page-10-4"></span>Coordination algorithm Initiation of coordinated shutdown in case all conditions are met.

11 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

Node Identifier List List of Node Identifiers recognized by the NM algorithm.

<span id="page-10-7"></span>channel Logical bus to which the NM node/ecu is connected to.

finished coinciding.

PNC bit vector Represent the Partial Network information in a NM frame PNC bit vector length Represent the length of a Partial Network information in bytes PNC bit One bit which represent a particular Partial Network in the Partial

Network Info Range

to every NM message sent on the bus.

<span id="page-10-11"></span>NM-Channel Logical channel associated with the NM-cluster

Sleep Mode.

gorithm.

nected to.

bus.

rithm.

viation used for this module throughout this specification

Vector of filter mask bytes defined by configuration container(s) NmPnFilterMaskByte per channel to filter relevant PNC requests

An ECU acts as top-level PNC coordinator for those PNCs which are actively coordinated on all assigned channels. This ECU has the PNC gateway functionality enabled. The top-level PNC coordinator triggers for those PNCs a synchronized PNC shutdown, if no other ECU in the network requests them and if the synchronized PNC shutdown is enabled. Note: For different PNCs it is possible to have different top-level PNC coordinators. But for the same PNC only one top-level coordinator is supported.

An ECU acts as intermediate PNC coordinator for those PNCs which are passively coordinated on at least one channel. This ECU has the PNC gateway functionality enabled. The intermediate PNC coordinator forwards a synchronized PNC shutdown to active coordinated channels for PNCs which are passively coordinated, if the synchronized PNC shutdown is enabled

A PNC leaf node is an ECU that act neither as top-level PNC coordinator nor as an intermediate PNC coordinator. It act as an ECU without a PNC gateway in the network and process PN

A top-level PNC coordinator transmits PN shutdown messages to indicate a synchronized PNC shutdown across the PN topology. A PN shutdown message is a NM message which has PNSR bit in the control bit vector and all PNCs which are indicated for a synchronized shutdown set to '1'. An intermediate PNC coordinator which receive a PN shutdown message has to forward the PNC bit vector as PN shutdown message on the

Note: An intermediate PNC coordinators has to forward the PNC bit vector of received PN shutdown message as fast as possible to ensure a nearly synchronized shutdown of the affected PNCs

shutdown message as usual NM messages.

affected channels.

across the PN topology.

12 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

for the PNC timer handling

**Terms: Definition:**

PN filter mask

PNC leaf node

PN shutdown message

Top-level PNC coordinator

Intermediate PNC coordinator

<span id="page-12-0"></span>**3 Related documentation**

<span id="page-12-1"></span>**3.1 Input documents**

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

<span id="page-12-11"></span>[9] Guide to Mode Management

<span id="page-12-13"></span>[11] Guide to BSW Distribution

<span id="page-12-2"></span>**3.2 Related specification**

AUTOSAR\_RS\_NetworkManagement

<span id="page-12-12"></span>[10] Specification of Communication Manager AUTOSAR\_SWS\_COMManager

AUTOSAR\_EXP\_BSWDistributionGuide

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-12-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

13 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

General], which is also valid for the Generic Network Management Interface.

quired specification for the Generic Network Management Interface.

AUTOSAR\_EXP\_ModeManagementGuide

<span id="page-12-4"></span>[2] General Specification of Basic Software Modules

<span id="page-12-5"></span>[3] Specification of CAN Network Management AUTOSAR\_SWS\_CANNetworkManagement

<span id="page-12-7"></span>[5] Specification of UDP Network Management AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-12-6"></span>[4] Specification of FlexRay Network Management AUTOSAR\_SWS\_FlexRayNetworkManagement

<span id="page-12-8"></span>[6] Specification of Network Management for SAE J1939 AUTOSAR\_SWS\_SAEJ1939NetworkManagement

<span id="page-12-9"></span>[7] General Requirements on Basic Software Modules

<span id="page-12-10"></span>[8] Requirements on AUTOSAR Network Management

<span id="page-12-3"></span>[1] Glossary

<span id="page-13-0"></span>**4 Constraints and assumptions**

Coordinator functionality are not supported.

Figure [4.1](#page-13-3) shows a typical example of the AUTOSAR NM stack.

«module» CanIf

<span id="page-13-2"></span>**4.2 Specific limitations of the current release**

• No support of a back-up coordinator ECU (fault tolerance).

or agreed upon, but might be added for future releases:

«mod... J1939Nm

[Enabled](#page-121-0) shall be set to false.

and vice versa is not supported.

1. The Generic Network Management Interface can only be applied to communication systems that support broadcast communication and 'bus-sleep mode'.

2. There is only one instance of the Generic Network Management Interface layer for all NM-Clusters. This instance manages all channels where a NM is used.

3. The Generic Network Management Interface shall only include the common

4. The Generic Network Management Interface shall only include the common

5. If 10BASE-T1S is used in combination with PLCA media access, then Nm

6. NM Coordination functionality in combination with Partial Network functionality

«module» :Nm

> «m... FrNm

<span id="page-13-3"></span>«m... FrIf

**Figure 4.1: Nm stack modules**

The following limitations reflect desired functionality that has yet not been implemented

Also; explicit support for OSEK NM has been completely removed from this specification as of AUTOSAR Release 4.0. OSEK NM can still be supported by extending

14 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

«m... CanNm «module» :ComM

> «module» UdpNm

> «module» SoAd

**Note:** Consequently, the configuration parameter [NmCoordinatorSupport-](#page-121-0)

modes, definitions and return values of different bus specific NM layers.

modes, definitions and return values of different bus specific NM layers.

<span id="page-13-1"></span>**4.1 Limitations**

the CanNm or by introducing a Complex Driver (CDD) on <Bus>Nm level as a generic BusNm. Supporting the OSEK NM through a CDD is not specified by AUTOSAR.

The AUTOSAR NM Interface is generic and provides flexible configuration; it is independent of the underlying communication system and can be applied to any automotive

15 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-14-0"></span>**4.3 Applicability to automotive domains**

domain under limitations provided above.

<span id="page-15-0"></span>**5 Dependencies to other modules**

Figure [5.1](#page-16-0) shows the interfaces provided to and required from other modules in the

16 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-15-1"></span>**5.1 Interfaces to modules**

AUTOSAR BSW.

<span id="page-16-0"></span>**Figure 5.1: Nm's interfaces to other modules**

17 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-17-0"></span>**5.1.1 ComM, CanNm, J1939Nm, FrNm, UdpNm, generic bus specific NM layers**

The Generic Network Management Interface module (**Nm**) provides services to the Communication Manager (**ComM**) and uses services of the bus specific Network Man-

For Buses which do not need to provide Network Management Information on the bus like for example a LIN-bus the Bus-Type can be configured as "local Nm". With respect to callbacks, the **Nm** provides notification callbacks to the bus specific Network Management modules and calls the notification callbacks provided by the **ComM**.

In addition to the official AUTOSAR NM-modules above, Nm also support generic bus specific NM layers (**<Bus>Nm**). Any component which implements the required provided interfaces and uses the provided callback functions of Nm can be used as a bus

**Rationale:** Nm is specified to support generic bus specific NM layers by adding generic lower layer modules as Complex Drivers. As such, Nm does not explicitly use the services by the official AUTOSAR bus-NM modules (CanNm, FrNm and UdpNm), but rather the services of the generic <Bus>Nm. The AUTOSAR bus-NMs are then explic-

The optional CarWakeUp-Functionality needs a Complex Driver which Coordinates Ba-

Nm reports development errors to the Default Error Tracer according to

In case of the NM Coordinator functionality and depending on the configuration, the Nm will need cyclic invocation of it's main scheduling function in order to evaluate and

18 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

specific NM. See [section](#page-64-0) [7.5](#page-64-0) for the prerequisites for a generic bus specific NM.

itly supported since they implement the interfaces of <Bus>Nm.

sic Software Mode Management.

<span id="page-17-1"></span>**5.1.2 Error handling modules**

detect when timers have expired.

[\[SWS\\_Nm\\_00232\]](#page-71-5).

<span id="page-17-2"></span>**5.1.3 BSW Scheduler**

**and CDD**

• CAN Network Management ([\[3,](#page-12-5) **CanNm**])

• FlexRay Network Management ([\[4,](#page-12-6) **FrNm**])

• Ethernet Network Management ([\[5,](#page-12-7) **UdpNm**]).

• J1939 Network Management ([\[6,](#page-12-8) **J1939Nm**]).

agement modules:

<span id="page-18-3"></span>**[SWS\_Nm\_00247]** dThe code file structure shall not be defined within this specification completely. At this point it shall be pointed out that the code-file structure shall include

<span id="page-18-5"></span>**[SWS\_Nm\_00124]** dThe following header files shall be included by the Nm Interface

• ComM\_Nm.h (for Communication Manager callback functions)

• BswM\_Nm.h (If the BswM is used for CarWakeup-functionalitiy)

c*[\(SRS\\_BSW\\_00348,](#page-28-1) [SRS\\_BSW\\_00353,](#page-29-0) [SRS\\_BSW\\_00357,](#page-29-1) [SRS\\_BSW\\_00384\)](#page-30-0)*

<span id="page-18-4"></span>**[SWS\_Nm\_00243]** dThe Nm Interface shall optionally include the header file of Default Error Tracer (depending on the pre-processor switch NmDevErrorDetect, see

19 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Note:** Platform\_Types.h (for platform specific types) is indirectly included via

c*[\(SRS\\_BSW\\_00159,](#page-25-0) [SRS\\_BSW\\_00345,](#page-28-0) [SRS\\_BSW\\_00419\)](#page-33-0)*

• Std\_Types.h (for AUTOSAR standard types )

• Det.h for service of the Default Error Tracer.

c*[\(SRS\\_BSW\\_00171,](#page-25-1) [SRS\\_BSW\\_00301,](#page-26-0) [SRS\\_BSW\\_00384\)](#page-30-0)*

<span id="page-18-0"></span>**5.2 File structure**

<span id="page-18-1"></span>**5.2.1 Code file structure**

the following files named:

<span id="page-18-2"></span>**5.2.2 Header file structure**

AUTOSAR standard types.

module:

ECUC\_Nm\_00203).

<span id="page-19-0"></span>**6 Requirements traceability**

<span id="page-19-9"></span>**[RS\_Nm\_00043]** Nm shall not prohibit

<span id="page-19-1"></span>**[RS\_Nm\_00044]** The Nm shall be

<span id="page-19-2"></span>**[RS\_Nm\_00045]** Nm shall provide

**Requirement Description Satisfied by**

types of communication systems which are in the scope of Autosar and support a bus sleep mode.

bus traffic with Nm not being initialized

applicable to different

services to coordinate

independently of each

trigger the startup of all Nodes at any Point

service to request to keep the bus awake and a service to cancel this request.

communication controller into sleep mode if there is no bus communication

the current state of

application when Nm state changes occur.

shutdown of Nm-clusters

other

in Time

<span id="page-19-6"></span>**[RS\_Nm\_00046]** It shall be possible to

<span id="page-19-3"></span>**[RS\_Nm\_00047]** Nm shall provide a

<span id="page-19-7"></span>**[RS\_Nm\_00048]** Nm shall put the

<span id="page-19-5"></span>**[RS\_Nm\_00050]** The Nm shall provide

<span id="page-19-8"></span>**[RS\_Nm\_00052]** The Nm interface shall

signal to the application that all other ECUs are ready

to sleep.

<span id="page-19-4"></span>**[RS\_Nm\_00051]** Nm shall inform

Nm

to the fulfillment of these.

The following tables references the requirements specified in [\[7\]](#page-12-9) as well as [\[8\]](#page-12-10) and links

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00051\]](#page-39-2) [\[SWS\\_Nm\\_00172\]](#page-42-0) [\[SWS\\_Nm\\_00274\]](#page-73-5) [\[SWS\\_Nm\\_00276\]](#page-74-2)

[\[SWS\\_Nm\\_00167\]](#page-39-3) [\[SWS\\_Nm\\_00168\]](#page-39-4)

[\[SWS\\_Nm\\_00031\]](#page-75-4) [\[SWS\\_Nm\\_00032\]](#page-76-1)

[\[SWS\\_Nm\\_00002\]](#page-40-1) [\[SWS\\_Nm\\_00003\]](#page-40-2) [\[SWS\\_Nm\\_00032\]](#page-76-1) [\[SWS\\_Nm\\_00046\]](#page-77-1)

[\[SWS\\_Nm\\_00043\]](#page-87-2) [\[SWS\\_Nm\\_00114\]](#page-98-2)

[\[SWS\\_Nm\\_00031\]](#page-75-4) [\[SWS\\_Nm\\_00032\]](#page-76-1) [\[SWS\\_Nm\\_00046\]](#page-77-1) [\[SWS\\_Nm\\_00114\]](#page-98-2) [\[SWS\\_Nm\\_00156\]](#page-90-2) [\[SWS\\_Nm\\_00158\]](#page-90-3) [\[SWS\\_Nm\\_00159\]](#page-91-2) [\[SWS\\_Nm\\_00161\]](#page-91-3) [\[SWS\\_Nm\\_00162\]](#page-90-4) [\[SWS\\_Nm\\_00163\]](#page-90-5) [\[SWS\\_Nm\\_00230\]](#page-98-3) [\[SWS\\_Nm\\_00249\]](#page-70-1)

[\[SWS\\_Nm\\_00171\]](#page-41-1)

[\[SWS\\_Nm\\_00046\]](#page-77-1)

[\[SWS\\_Nm\\_00275\]](#page-73-6)

[\[SWS\\_Nm\\_00487\]](#page-70-2)

[\[SWS\\_Nm\\_00192\]](#page-92-2)

20 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

[\[SWS\\_Nm\\_00171\]](#page-41-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00284\]](#page-43-1)

[\[SWS\\_Nm\\_00290\]](#page-86-2)

21 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

[\[SWS\\_Nm\\_00175\]](#page-42-1) [\[SWS\\_Nm\\_00281\]](#page-46-1)

[\[SWS\\_Nm\\_00055\]](#page-39-5) [\[SWS\\_Nm\\_00134\]](#page-78-2) [\[SWS\\_Nm\\_00136\]](#page-79-1) [\[SWS\\_Nm\\_00138\]](#page-81-2) [\[SWS\\_Nm\\_00140\]](#page-82-1) [\[SWS\\_Nm\\_00150\]](#page-86-1) [\[SWS\\_Nm\\_00164\]](#page-97-2) [\[SWS\\_Nm\\_00165\]](#page-98-4) [\[SWS\\_Nm\\_00166\]](#page-102-1) [\[SWS\\_Nm\\_00241\]](#page-82-2) [\[SWS\\_Nm\\_00251\]](#page-100-2) [\[SWS\\_Nm\\_00255\]](#page-94-1) [\[SWS\\_Nm\\_00273\]](#page-94-2) [\[SWS\\_Nm\\_00277\]](#page-92-3) [\[SWS\\_Nm\\_00278\]](#page-93-2) [\[SWS\\_Nm\\_00279\]](#page-101-3)

[\[SWS\\_Nm\\_00031\]](#page-75-4) [\[SWS\\_Nm\\_00032\]](#page-76-1)

**Requirement Description Satisfied by**

deterministic time from the point where all nodes agree to go to bus sleep to the point where bus is switched off.

communication system error handling for errors that have impact on the Nm

mechanism to limit its

configured node, Nm shall tolerate a loss of a predefined number of Nm messages

a time jitter of Nm messages in one or

be configurable.

Management shall be

more ECUs

the Network

configurable

Management algorithm shall allow any node to integrate into an already running Nm cluster

behavior.

bus load.

ECUs

communication clusters of up to 64

<span id="page-20-1"></span>**[RS\_Nm\_00054]** There shall be a

<span id="page-20-4"></span>**[RS\_Nm\_00137]** Nm shall perform

<span id="page-20-5"></span>**[RS\_Nm\_00142]** Nm shall provide a

<span id="page-20-6"></span>**[RS\_Nm\_00144]** Nm shall support

<span id="page-20-7"></span>**[RS\_Nm\_00145]** On a properly

<span id="page-20-8"></span>**[RS\_Nm\_00146]** The Nm shall tolerate

<span id="page-20-2"></span>**[RS\_Nm\_00149]** The timing of Nm shall

<span id="page-20-0"></span>**[RS\_Nm\_00150]** Specific features of

<span id="page-20-3"></span>**[RS\_Nm\_00151]** The Network

[\[SWS\\_Nm\\_00038\]](#page-83-2) [\[SWS\\_Nm\\_00230\]](#page-98-3)

[\[SWS\\_Nm\\_00006\]](#page-38-2) [\[SWS\\_Nm\\_00012\]](#page-38-3)

[\[SWS\\_Nm\\_00035\]](#page-81-3) [\[SWS\\_Nm\\_00250\]](#page-100-3) [\[SWS\\_Nm\\_00252\]](#page-69-4) [\[SWS\\_Nm\\_00285\]](#page-69-5)

[\[SWS\\_Nm\\_00036\]](#page-82-3) [\[SWS\\_Nm\\_00291\]](#page-103-2)

[\[SWS\\_Nm\\_00168\]](#page-39-4) [\[SWS\\_Nm\\_00228\]](#page-41-2)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00276\]](#page-74-2)

[\[SWS\\_Nm\\_00039\]](#page-84-1)

[\[SWS\\_Nm\\_00040\]](#page-85-1)

[\[SWS\\_Nm\\_00193\]](#page-92-4)

**Requirement Description Satisfied by**

parts.

implementation shall be split-up into a communication system independent and communication system dependent

Management shall optionally provide a possibility to detect present nodes

Management API shall be independent

communication bus

optionally give the possibility to send

optionally give the possibility to get user

the possibility to read the source node identifier of the sender

a node identifier associated with it that is unique in the Nm-cluster.

signal to the application that at least one ECU is not ready to sleep anymore.

decision.

configure the Network Management of a node so that it does not contribute to the cluster shutdown

22 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

from the

user data

data

<span id="page-21-5"></span>**[RS\_Nm\_02506]** The Nm API shall give

<span id="page-21-6"></span>**[RS\_Nm\_02508]** Every node shall have

<span id="page-21-7"></span>**[RS\_Nm\_02509]** The Nm interface shall

<span id="page-21-1"></span>**[RS\_Nm\_02511]** It shall be possible to

<span id="page-21-8"></span>**[RS\_Nm\_00152]** The specification and

<span id="page-21-4"></span>**[RS\_Nm\_00153]** The Network

<span id="page-21-0"></span>**[RS\_Nm\_00154]** The Network

<span id="page-21-2"></span>**[RS\_Nm\_02503]** The Nm API shall

<span id="page-21-3"></span>**[RS\_Nm\_02504]** The Nm API shall

[\[SWS\\_Nm\\_00033\]](#page-78-3) [\[SWS\\_Nm\\_00034\]](#page-79-2)

[\[SWS\\_Nm\\_00006\]](#page-38-2) [\[SWS\\_Nm\\_00012\]](#page-38-3) [\[SWS\\_Nm\\_00031\]](#page-75-4) [\[SWS\\_Nm\\_00032\]](#page-76-1) [\[SWS\\_Nm\\_00033\]](#page-78-3) [\[SWS\\_Nm\\_00042\]](#page-86-3) [\[SWS\\_Nm\\_00154\]](#page-89-3) [\[SWS\\_Nm\\_00155\]](#page-89-4)

[\[SWS\\_Nm\\_00001\]](#page-39-6) [\[SWS\\_Nm\\_00168\]](#page-39-4)

[\[SWS\\_Nm\\_00051\]](#page-39-2) [\[SWS\\_Nm\\_00119\]](#page-101-4) [\[SWS\\_Nm\\_00166\]](#page-102-1) [\[SWS\\_Nm\\_00276\]](#page-74-2)

[\[SWS\\_Nm\\_00169\]](#page-40-3) [\[SWS\\_Nm\\_00171\]](#page-41-1) [\[SWS\\_Nm\\_00173\]](#page-42-2) [\[SWS\\_Nm\\_00174\]](#page-42-3) [\[SWS\\_Nm\\_00175\]](#page-42-1) [\[SWS\\_Nm\\_00176\]](#page-43-2) [\[SWS\\_Nm\\_00177\]](#page-43-3) [\[SWS\\_Nm\\_00194\]](#page-93-3)

[\[SWS\\_Nm\\_00302\]](#page-55-2) [\[SWS\\_Nm\\_00308\]](#page-53-2) [\[SWS\\_Nm\\_00310\]](#page-54-0) [\[SWS\\_Nm\\_00311\]](#page-54-1) [\[SWS\\_Nm\\_00312\]](#page-54-2) [\[SWS\\_Nm\\_00313\]](#page-55-3) [\[SWS\\_Nm\\_00317\]](#page-57-0) [\[SWS\\_Nm\\_00318\]](#page-57-1) [\[SWS\\_Nm\\_00319\]](#page-57-2) [\[SWS\\_Nm\\_00320\]](#page-58-1) [\[SWS\\_Nm\\_00321\]](#page-58-2) [\[SWS\\_Nm\\_00322\]](#page-58-3) [\[SWS\\_Nm\\_00323\]](#page-58-4) [\[SWS\\_Nm\\_00324\]](#page-58-5) [\[SWS\\_Nm\\_00325\]](#page-59-1) [\[SWS\\_Nm\\_00326\]](#page-59-2) [\[SWS\\_Nm\\_00327\]](#page-59-3) [\[SWS\\_Nm\\_00328\]](#page-59-4) [\[SWS\\_Nm\\_00329\]](#page-59-5) [\[SWS\\_Nm\\_00330\]](#page-57-3) [\[SWS\\_Nm\\_00331\]](#page-59-6) [\[SWS\\_Nm\\_00533\]](#page-62-0) [\[SWS\\_Nm\\_00534\]](#page-55-4) [\[SWS\\_Nm\\_00535\]](#page-56-0) [\[SWS\\_Nm\\_00536\]](#page-56-1) [\[SWS\\_Nm\\_00537\]](#page-56-2)

[\[SWS\\_Nm\\_CONSTR\\_00001\]](#page-55-5) [\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_CONSTR\\_00001\]](#page-55-5)

[\[SWS\\_Nm\\_00308\]](#page-53-2) [\[SWS\\_Nm\\_00311\]](#page-54-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00312\]](#page-54-2)

23 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

[\[SWS\\_Nm\\_00284\]](#page-43-1)

**Requirement Description Satisfied by**

possibility to enable or disable the network management related communication configured for an active Nm node

functionality which enables upper layers to control the sleep

group networks into *Nm Coordination*

generic possibility to run other Nms than the AUTOSAR-Nms

functionality including Bus synchronization

Partial Networking on

Vector shall contain a PNI (Partial Network Information) bit.

filter algorithm dropping all Nm messages that are not relevant for the ECU

instances shall support the Nm Coordinator

on demand

CAN

mode.

*Clusters*

<span id="page-22-6"></span>**[RS\_Nm\_02512]** The Nm shall give the

<span id="page-22-0"></span>**[RS\_Nm\_02513]** Nm shall provide

<span id="page-22-1"></span>**[RS\_Nm\_02514]** It shall be possible to

<span id="page-22-2"></span>**[RS\_Nm\_02515]** Nm shall offer a

<span id="page-22-3"></span>**[RS\_Nm\_02516]** All AUTOSAR Nm

<span id="page-22-4"></span>**[RS\_Nm\_02517]** CanNm shall support

<span id="page-22-7"></span>**[RS\_Nm\_02519]** The Nm Control Bit

<span id="page-22-5"></span>**[RS\_Nm\_02527]** Nm shall implement a

[\[SWS\\_Nm\\_00254\]](#page-93-4) [\[SWS\\_Nm\\_00256\]](#page-39-7) [\[SWS\\_Nm\\_00257\]](#page-44-0) [\[SWS\\_Nm\\_00259\]](#page-45-0) [\[SWS\\_Nm\\_00261\]](#page-45-1) [\[SWS\\_Nm\\_00262\]](#page-46-2) [\[SWS\\_Nm\\_00267\]](#page-46-3) [\[SWS\\_Nm\\_00271\]](#page-45-2) [\[SWS\\_Nm\\_00272\]](#page-94-3) [\[SWS\\_Nm\\_00280\]](#page-44-1)

[\[SWS\\_Nm\\_00031\]](#page-75-4) [\[SWS\\_Nm\\_00119\]](#page-101-4) [\[SWS\\_Nm\\_00245\]](#page-51-2) [\[SWS\\_Nm\\_00250\]](#page-100-3)

[\[SWS\\_Nm\\_00181\]](#page-52-0) [\[SWS\\_Nm\\_00182\]](#page-52-1) [\[SWS\\_Nm\\_00183\]](#page-52-2) [\[SWS\\_Nm\\_00185\]](#page-52-3) [\[SWS\\_Nm\\_00235\]](#page-52-4) [\[SWS\\_Nm\\_00236\]](#page-53-3)

[\[SWS\\_Nm\\_91006\]](#page-95-2) [\[SWS\\_Nm\\_91007\]](#page-80-3) [\[SWS\\_Nm\\_91008\]](#page-96-2) [\[SWS\\_Nm\\_91009\]](#page-95-3)

[\[SWS\\_Nm\\_00302\]](#page-55-2) [\[SWS\\_Nm\\_00313\]](#page-55-3) [\[SWS\\_Nm\\_00317\]](#page-57-0) [\[SWS\\_Nm\\_00318\]](#page-57-1) [\[SWS\\_Nm\\_00319\]](#page-57-2) [\[SWS\\_Nm\\_00320\]](#page-58-1) [\[SWS\\_Nm\\_00534\]](#page-55-4) [\[SWS\\_Nm\\_00535\]](#page-56-0) [\[SWS\\_Nm\\_00536\]](#page-56-1) [\[SWS\\_Nm\\_00537\]](#page-56-2)

[\[SWS\\_Nm\\_00322\]](#page-58-3) [\[SWS\\_Nm\\_00323\]](#page-58-4) [\[SWS\\_Nm\\_00324\]](#page-58-5) [\[SWS\\_Nm\\_00325\]](#page-59-1) [\[SWS\\_Nm\\_00326\]](#page-59-2) [\[SWS\\_Nm\\_00328\]](#page-59-4)

[\[SWS\\_Nm\\_00321\]](#page-58-2) [\[SWS\\_Nm\\_00327\]](#page-59-3)

[\[SWS\\_Nm\\_00521\]](#page-62-2) [\[SWS\\_Nm\\_00523\]](#page-62-3) [\[SWS\\_Nm\\_00524\]](#page-63-0) [\[SWS\\_Nm\\_00525\]](#page-62-4) [\[SWS\\_Nm\\_00527\]](#page-63-1) [\[SWS\\_Nm\\_00529\]](#page-63-2) [\[SWS\\_Nm\\_00530\]](#page-63-3) [\[SWS\\_Nm\\_00532\]](#page-64-2) [\[SWS\\_Nm\\_00533\]](#page-62-0) [\[SWS\\_Nm\\_91005\]](#page-80-4)

[\[SWS\\_Nm\\_00267\]](#page-46-3)

[\[SWS\\_Nm\\_00305\]](#page-62-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00330\]](#page-57-3)

[\[SWS\\_Nm\\_00329\]](#page-59-5)

24 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Requirement Description Satisfied by**

sub-buses

functionality to start-up without requesting the network.

shall be able to abort the coordinated shutdown

indication of a PN shutdown message

able to propagate and evaluate the need for synchronized PNC shutdown in the role of a top-level PNC coordinator or intermediate PNC coordinator (optional)

Partial Networking on

channel-specific storage of IRA

combined partial network request status EIRA

status of the external partial network requests ERA

communicate EIRA and ERA requests to the upper layers using dedicated APIs

requests for synchronized PNC

shutdown

FlexRay

shall support the coordination of nested

<span id="page-23-0"></span>**[RS\_Nm\_02535]** The Nm coordination

<span id="page-23-2"></span>**[RS\_Nm\_02536]** Nm shall provide

<span id="page-23-1"></span>**[RS\_Nm\_02537]** The Nm Coordinator

<span id="page-23-9"></span>**[RS\_Nm\_02544]** Nm shall forward the

<span id="page-23-8"></span>**[RS\_Nm\_02548]** <Bus>Nm shall be

<span id="page-23-10"></span>**[RS\_Nm\_02550]** FrNm shall support

<span id="page-23-4"></span>**[RS\_Nm\_02562]** Nm shall support

<span id="page-23-3"></span>**[RS\_Nm\_02563]** Nm shall calculate the

<span id="page-23-6"></span>**[RS\_Nm\_02564]** Nm shall calculate the

<span id="page-23-5"></span>**[RS\_Nm\_02565]** <Bus>Nm shall

<span id="page-23-7"></span>**[RS\_Nm\_02571]** Nm shall handle

[\[SWS\\_Nm\\_91005\]](#page-80-4)

[\[SWS\\_Nm\\_91010\]](#page-96-3)

[\[SWS\\_Nm\\_00044\]](#page-87-3)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00030\]](#page-75-5)

25 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Requirement Description Satisfied by**

transmit requests for synchronized PNC shutdown as NM-PDU

confirmation API to

shall provide version and identification information

shall perform a pre-processor check of the versions of all imported include files

Abstraction Layer (MCAL) may not have hard coded horizontal

software modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler dependent.

written in C language shall conform to the MISRA C 2012 Standard.

shall be documented according to a common standard.

consumption of all Basic SW Modules shall be documented

Module shall be able to initialize variables and hardware in a separate initialization

for a defined configuration for all supported platforms.

function

interfaces

indicate the transmission state PNC bit vector

<span id="page-24-1"></span>**[RS\_Nm\_02572]** <Bus>Nm shall

<span id="page-24-3"></span>**[RS\_Nm\_02574]** Nm shall provide a

<span id="page-24-2"></span>**[SRS\_BSW\_00003]** All software modules

<span id="page-24-4"></span>**[SRS\_BSW\_00004]** All Basic SW Modules

<span id="page-24-5"></span>**[SRS\_BSW\_00005]** Modules of the µC

<span id="page-24-6"></span>**[SRS\_BSW\_00006]** The source code of

<span id="page-24-7"></span>**[SRS\_BSW\_00007]** All Basic SW Modules

<span id="page-24-8"></span>**[SRS\_BSW\_00009]** All Basic SW Modules

<span id="page-24-9"></span>**[SRS\_BSW\_00010]** The memory

<span id="page-24-0"></span>**[SRS\_BSW\_00101]** The Basic Software

[\[SWS\\_Nm\\_00247\]](#page-18-3)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00243\]](#page-18-4)

26 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Requirement Description Satisfied by**

a tool based configuration

beings

layers

a hardware abstraction layer

interrupt service routines shall be done by the Operating System, complex drivers or modules

Software Modules shall provide configuration rules and constraints to enable plausibility

be tested by a function defined in a common API in the Basis-SW

Components shall provide information

about their dependency from faults, signal qualities, driver demands

of a Basic-SW

component that is not required in the ECU shall be configurable at pre-compile-time

checks

AUTOSAR Basic Software shall support

AUTOSAR Basic SW module shall be readable for human

Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software

Software shall provide

<span id="page-25-0"></span>**[SRS\_BSW\_00159]** All modules of the

<span id="page-25-2"></span>**[SRS\_BSW\_00160]** Configuration files of

<span id="page-25-3"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic

<span id="page-25-4"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic

<span id="page-25-5"></span>**[SRS\_BSW\_00164]** The Implementation of

<span id="page-25-6"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic

<span id="page-25-7"></span>**[SRS\_BSW\_00168]** SW components shall

<span id="page-25-8"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW

<span id="page-25-1"></span>**[SRS\_BSW\_00171]** Optional functionality

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

27 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

[\[SWS\\_Nm\\_00117\]](#page-73-7) [\[SWS\\_Nm\\_00243\]](#page-18-4)

**Requirement Description Satisfied by**

in the system

name

Software Modules shall be identified by an unambiguous

Software Modules shall only import the necessary information

Software Modules shall only export information needed by

Software Modules shall use only

Software Modules shall be compiler and platform independent

naming convention

Software Modules shall not define global data in their header files, but in the C file

Software Modules shall indicate all global data with read-only purposes by explicitly assigning the const

keyword

convention

reentrant

AUTOSAR data types instead of native C

other modules

data types

convention

strategy that is built inside the Basic Software Modules shall be compatible with the strategy used

<span id="page-26-1"></span>**[SRS\_BSW\_00172]** The scheduling

<span id="page-26-2"></span>**[SRS\_BSW\_00300]** All AUTOSAR Basic

<span id="page-26-0"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic

<span id="page-26-3"></span>**[SRS\_BSW\_00302]** All AUTOSAR Basic

<span id="page-26-4"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic

<span id="page-26-5"></span>**[SRS\_BSW\_00305]** Data types naming

<span id="page-26-6"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic

<span id="page-26-7"></span>**[SRS\_BSW\_00307]** Global variables

<span id="page-26-8"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic

<span id="page-26-9"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic

<span id="page-26-11"></span>**[SRS\_BSW\_00312]** Shared code shall be

<span id="page-26-10"></span>**[SRS\_BSW\_00310]** API naming

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00508\]](#page-80-5)

[\[SWS\\_Nm\\_00232\]](#page-71-5)

[\[SWS\\_Nm\\_00091\]](#page-38-4)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00028\]](#page-89-5)

28 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00488\]](#page-76-2) [\[SWS\\_Nm\\_00489\]](#page-77-2) [\[SWS\\_Nm\\_00490\]](#page-77-3) [\[SWS\\_Nm\\_00491\]](#page-79-3) [\[SWS\\_Nm\\_00492\]](#page-79-4) [\[SWS\\_Nm\\_00493\]](#page-82-4) [\[SWS\\_Nm\\_00494\]](#page-82-5) [\[SWS\\_Nm\\_00495\]](#page-83-3) [\[SWS\\_Nm\\_00496\]](#page-84-2) [\[SWS\\_Nm\\_00497\]](#page-85-2) [\[SWS\\_Nm\\_00498\]](#page-85-3) [\[SWS\\_Nm\\_00499\]](#page-86-4) [\[SWS\\_Nm\\_00500\]](#page-87-4) [\[SWS\\_Nm\\_00505\]](#page-88-1)

**Requirement Description Satisfied by**

modules shall

separate the interrupt frame definition from the service routine

Software Module file shall provide version numbers in the header

of AUTOSAR Basic Software Modules shall be enumerated according specific

Software Modules shall check passed API parameters for

interrupt service routines and functions that are running in interrupt context shall

be kept short

convention

Software Modules shall avoid the duplication of code

use macros instead of functions where source code is used and runtime is critical

Modules shall strictly separate error and status information

function it shall be specified if it is called from interrupt context

or not

<span id="page-27-4"></span>**[SRS\_BSW\_00314]** All internal driver

<span id="page-27-5"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic

<span id="page-27-6"></span>**[SRS\_BSW\_00321]** The version numbers

<span id="page-27-2"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic

<span id="page-27-7"></span>**[SRS\_BSW\_00325]** The runtime of

<span id="page-27-1"></span>**[SRS\_BSW\_00327]** Error values naming

<span id="page-27-8"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic

<span id="page-27-0"></span>**[SRS\_BSW\_00330]** It shall be allowed to

<span id="page-27-9"></span>**[SRS\_BSW\_00331]** All Basic Software

<span id="page-27-3"></span>**[SRS\_BSW\_00333]** For each callback

file

rules

validity

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00030\]](#page-75-5)

[\[SWS\\_Nm\\_00247\]](#page-18-3)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00124\]](#page-18-5)

29 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

[\[SWS\\_Nm\\_00232\]](#page-71-5)

**Requirement Description Satisfied by**

data

convention

shall be able to shutdown

development errors

production relevant

documentation shall contains all needed informations

create an AUTOSAR ECU out of modules provided as source code and modules provided as object code, even mixed

specification and configuration of Basic SW modules shall be preferably in physical

support link-time configuration

support pre-compile configuration

Software Modules shall provide at least a basic set of module

of different instances of BSW drivers shall

standard types and constants shall be placed and organized in a standard type

time unit

error status

Modules shall provide an XML file that contains the meta

<span id="page-28-4"></span>**[SRS\_BSW\_00334]** All Basic Software

<span id="page-28-5"></span>**[SRS\_BSW\_00335]** Status values naming

<span id="page-28-6"></span>**[SRS\_BSW\_00336]** Basic SW module

<span id="page-28-2"></span>**[SRS\_BSW\_00337]** Classification of

<span id="page-28-9"></span>**[SRS\_BSW\_00342]** It shall be possible to

<span id="page-28-10"></span>**[SRS\_BSW\_00343]** The unit of time for

<span id="page-28-3"></span>**[SRS\_BSW\_00344]** BSW Modules shall

<span id="page-28-0"></span>**[SRS\_BSW\_00345]** BSW Modules shall

<span id="page-28-11"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic

<span id="page-28-12"></span>**[SRS\_BSW\_00347]** A Naming seperation

<span id="page-28-1"></span>**[SRS\_BSW\_00348]** All AUTOSAR

files

be in place

header file

<span id="page-28-7"></span>**[SRS\_BSW\_00339]** Reporting of

<span id="page-28-8"></span>**[SRS\_BSW\_00341]** Module

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00124\]](#page-18-5)

[\[SWS\\_Nm\\_00124\]](#page-18-5)

[\[SWS\\_Nm\\_00030\]](#page-75-5)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00508\]](#page-80-5)

[\[SWS\\_Nm\\_00020\]](#page-100-4)

30 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

[\[SWS\\_Nm\\_00112\]](#page-97-3) [\[SWS\\_Nm\\_00114\]](#page-98-2) [\[SWS\\_Nm\\_00154\]](#page-89-3) [\[SWS\\_Nm\\_00156\]](#page-90-2) [\[SWS\\_Nm\\_00159\]](#page-91-2) [\[SWS\\_Nm\\_00162\]](#page-90-4) [\[SWS\\_Nm\\_00192\]](#page-92-2) [\[SWS\\_Nm\\_00193\]](#page-92-4) [\[SWS\\_Nm\\_00194\]](#page-93-3) [\[SWS\\_Nm\\_00230\]](#page-98-3) [\[SWS\\_Nm\\_00234\]](#page-99-1) [\[SWS\\_Nm\\_00250\]](#page-100-3) [\[SWS\\_Nm\\_00254\]](#page-93-4) [\[SWS\\_Nm\\_00272\]](#page-94-3)

[\[SWS\\_Nm\\_00488\]](#page-76-2) [\[SWS\\_Nm\\_00489\]](#page-77-2) [\[SWS\\_Nm\\_00490\]](#page-77-3) [\[SWS\\_Nm\\_00491\]](#page-79-3) [\[SWS\\_Nm\\_00492\]](#page-79-4) [\[SWS\\_Nm\\_00493\]](#page-82-4) [\[SWS\\_Nm\\_00494\]](#page-82-5) [\[SWS\\_Nm\\_00495\]](#page-83-3) [\[SWS\\_Nm\\_00496\]](#page-84-2) [\[SWS\\_Nm\\_00497\]](#page-85-2) [\[SWS\\_Nm\\_00498\]](#page-85-3) [\[SWS\\_Nm\\_00499\]](#page-86-4) [\[SWS\\_Nm\\_00500\]](#page-87-4) [\[SWS\\_Nm\\_00505\]](#page-88-1)

**Requirement Description Satisfied by**

Software Modules shall allow the enabling/disabling of detection and reporting of

development errors.

compiler specific methods to map

definitions of target and compiler specific scope shall be placed and organized in a single type header

an API call a standard return type shall be

objects

defined

possible

init() functions implemented by AUTOSAR Basic Software Modules shall be void

Software Modules callback functions shall avoid return types other than void if

Software Modules callback functions are allowed to have parameters

Software Modules shall not return specific development error codes via the

function of each AUTOSAR Basic Software Module shall be named according the defined convention

<span id="page-29-6"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic

<span id="page-29-7"></span>**[SRS\_BSW\_00351]** Encapsulation of

<span id="page-29-0"></span>**[SRS\_BSW\_00353]** All integer type

<span id="page-29-1"></span>**[SRS\_BSW\_00357]** For success/failure of

<span id="page-29-2"></span>**[SRS\_BSW\_00358]** The return type of

<span id="page-29-4"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic

<span id="page-29-8"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic

<span id="page-29-3"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic

<span id="page-29-5"></span>**[SRS\_BSW\_00373]** The main processing

API

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00232\]](#page-71-5)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

31 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

[\[SWS\\_Nm\\_00124\]](#page-18-5) [\[SWS\\_Nm\\_00243\]](#page-18-4)

[\[SWS\\_Nm\\_00232\]](#page-71-5) [\[SWS\\_Nm\\_00488\]](#page-76-2) [\[SWS\\_Nm\\_00489\]](#page-77-2) [\[SWS\\_Nm\\_00490\]](#page-77-3) [\[SWS\\_Nm\\_00491\]](#page-79-3) [\[SWS\\_Nm\\_00492\]](#page-79-4) [\[SWS\\_Nm\\_00493\]](#page-82-4) [\[SWS\\_Nm\\_00494\]](#page-82-5) [\[SWS\\_Nm\\_00495\]](#page-83-3) [\[SWS\\_Nm\\_00496\]](#page-84-2) [\[SWS\\_Nm\\_00497\]](#page-85-2) [\[SWS\\_Nm\\_00498\]](#page-85-3) [\[SWS\\_Nm\\_00499\]](#page-86-4) [\[SWS\\_Nm\\_00500\]](#page-87-4) [\[SWS\\_Nm\\_00505\]](#page-88-1) [\[SWS\\_Nm\\_00508\]](#page-80-5)

**Requirement Description Satisfied by**

Modules shall provide a readable module vendor identification

Modules shall report wake-up reasons

Module can return a module specific types

provide a boolean

parameters being stored in memory shall be placed into separate c-files

Module specifications shall specify which other configuration files from other modules they use at least in the description

Module specifications shall specify at least in the description which other modules they

the configuration and

shall provide a module identifier in the header file and in the module XML description file.

type

<span id="page-30-3"></span>**[SRS\_BSW\_00374]** All Basic Software

<span id="page-30-4"></span>**[SRS\_BSW\_00375]** Basic Software

<span id="page-30-5"></span>**[SRS\_BSW\_00377]** A Basic Software

<span id="page-30-6"></span>**[SRS\_BSW\_00378]** AUTOSAR shall

<span id="page-30-8"></span>**[SRS\_BSW\_00380]** Configuration

<span id="page-30-9"></span>**[SRS\_BSW\_00383]** The Basic Software

<span id="page-30-0"></span>**[SRS\_BSW\_00384]** The Basic Software

<span id="page-30-1"></span>**[SRS\_BSW\_00385]** List possible error

<span id="page-30-2"></span>**[SRS\_BSW\_00386]** The BSW shall specify

<span id="page-30-10"></span>**[SRS\_BSW\_00388]** Containers shall be

require

notifications

conditions for detecting an error

used to group configuration parameters that are defined for the same

object

<span id="page-30-7"></span>**[SRS\_BSW\_00379]** All software modules

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

**Requirement Description Satisfied by**

the module

shall be unique within

Module specifications shall specify the scope of the configuration

Module specifications

Module specifications shall specify the supported

configuration classes for changing values and multiplicities for each parameter/ container

parameters in pre-compile time are

fixed before compilation starts

configuration is achieved on object code basis in the stage after compiling and before linking

be located in a

the code

separate segment and shall be loaded after

selected from multiple sets of parameters after code has been loaded and started

32 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

names

a type

a range

parameters

shall list all configuration parameter dependencies

<span id="page-31-0"></span>**[SRS\_BSW\_00389]** Containers shall have

<span id="page-31-2"></span>**[SRS\_BSW\_00392]** Parameters shall have

<span id="page-31-3"></span>**[SRS\_BSW\_00393]** Parameters shall have

<span id="page-31-4"></span>**[SRS\_BSW\_00394]** The Basic Software

<span id="page-31-5"></span>**[SRS\_BSW\_00395]** The Basic Software

<span id="page-31-10"></span>**[SRS\_BSW\_00396]** The Basic Software

<span id="page-31-6"></span>**[SRS\_BSW\_00397]** The configuration

<span id="page-31-7"></span>**[SRS\_BSW\_00398]** The link-time

<span id="page-31-8"></span>**[SRS\_BSW\_00399]** Parameter-sets shall

<span id="page-31-9"></span>**[SRS\_BSW\_00400]** Parameter shall be

<span id="page-31-1"></span>**[SRS\_BSW\_00390]** Parameter content

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00030\]](#page-75-5)

[\[SWS\\_Nm\\_00044\]](#page-87-3)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

33 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Requirement Description Satisfied by**

configuration parameters shall be

provide version information

Module specifications shall specify for each parameter/container whether it supports different values or multiplicity in different configuration sets

support post-build configuration

support multiple configuration sets

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

shall provide a function to read out

Software Modules configuration parameters shall be named according to a specific naming rule

error ID symbols are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration

shall have defined

values

the version information of a dedicated module implementation

available

multiple instances of

<span id="page-32-2"></span>**[SRS\_BSW\_00401]** Documentation of

<span id="page-32-3"></span>**[SRS\_BSW\_00402]** Each module shall

<span id="page-32-4"></span>**[SRS\_BSW\_00403]** The Basic Software

<span id="page-32-5"></span>**[SRS\_BSW\_00404]** BSW Modules shall

<span id="page-32-0"></span>**[SRS\_BSW\_00405]** BSW Modules shall

<span id="page-32-6"></span>**[SRS\_BSW\_00406]** A static status variable

<span id="page-32-1"></span>**[SRS\_BSW\_00407]** Each BSW module

<span id="page-32-7"></span>**[SRS\_BSW\_00408]** All AUTOSAR Basic

<span id="page-32-8"></span>**[SRS\_BSW\_00409]** All production code

<span id="page-32-9"></span>**[SRS\_BSW\_00410]** Compiler switches

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00283\]](#page-75-6)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00247\]](#page-18-3)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00118\]](#page-101-5)

34 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

[\[SWS\\_Nm\\_00030\]](#page-75-5) [\[SWS\\_Nm\\_00282\]](#page-74-3)

**Requirement Description Satisfied by**

Software Modules shall apply a naming rule for enabling/ disabling the

existence of the API

accessing of the instances of BSW modules shall be done

have a pointer to a configuration structure as single parameter

provided exclusively for one module shall be separated into a dedicated header file

part of the SW-C shall report error events only after the Dem is fully operational.

modules to be initialized shall be configurable

configuration parameter is implemented as const it should be placed into a separate

c-file

error status

information is done within the Dem

AUTOSAR interfaces shall be describable with the means of the SW-C Template

processing functions shall not be allowed to enter a wait state

<span id="page-33-3"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic

<span id="page-33-4"></span>**[SRS\_BSW\_00413]** An index-based

<span id="page-33-1"></span>**[SRS\_BSW\_00414]** Init functions shall

<span id="page-33-5"></span>**[SRS\_BSW\_00415]** Interfaces which are

<span id="page-33-6"></span>**[SRS\_BSW\_00416]** The sequence of

<span id="page-33-7"></span>**[SRS\_BSW\_00417]** Software which is not

<span id="page-33-0"></span>**[SRS\_BSW\_00419]** If a pre-compile time

<span id="page-33-8"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of

<span id="page-33-9"></span>**[SRS\_BSW\_00423]** BSW modules with

<span id="page-33-2"></span>**[SRS\_BSW\_00424]** BSW module main

[\[SWS\\_Nm\\_00118\]](#page-101-5)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

35 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Requirement Description Satisfied by**

ensure data

defined and documented in the BSW module description template

state if its main processing function(s) has to be executed in a specific order or

sequence

restricted

path

separate main processing functions for read/receive and write/transmit data

functions are only allowed to be called from task bodies provided by the BSW

shall provide the possibility to define RAM segments which are not to be initialized

during startup

structure

shall be defined in a

to handle interrupts

Scheduler

consistency of data which is shared between BSW modules

description template shall provide means to model the defined trigger conditions of schedulable objects

<span id="page-34-0"></span>**[SRS\_BSW\_00425]** The BSW module

<span id="page-34-1"></span>**[SRS\_BSW\_00426]** BSW Modules shall

<span id="page-34-2"></span>**[SRS\_BSW\_00427]** ISR functions shall be

<span id="page-34-3"></span>**[SRS\_BSW\_00428]** A BSW module shall

<span id="page-34-4"></span>**[SRS\_BSW\_00429]** Access to OS is

<span id="page-34-6"></span>**[SRS\_BSW\_00433]** Main processing

<span id="page-34-7"></span>**[SRS\_BSW\_00437]** Memory mapping

<span id="page-34-8"></span>**[SRS\_BSW\_00438]** Configuration data

<span id="page-34-9"></span>**[SRS\_BSW\_00439]** Enable BSW modules

<span id="page-34-5"></span>**[SRS\_BSW\_00432]** Modules should have

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00121\]](#page-100-5)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

36 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Requirement Description Satisfied by**

type, macro and

file structure of BSW

Implementing Autosar

contain requirements from other modules

un-initialized module

shall be protected if concurrent access to these registers occur

runtime errors

be harmonized

interface without a parameter of category DATA\_REFERENCE shall be available.

defined in order to harmonize BSW

Application software components shall be invoked by the Basis

production errors

Modules

SW

shall return immediately

used by Autosar Application Software shall return a Std\_ ReturnType

invocation by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call

<span id="page-35-1"></span>**[SRS\_BSW\_00440]** The callback function

API

function

Modules

Service

<span id="page-35-2"></span>**[SRS\_BSW\_00441]** Naming convention for

<span id="page-35-3"></span>**[SRS\_BSW\_00447]** Standardizing Include

<span id="page-35-4"></span>**[SRS\_BSW\_00448]** Module SWS shall not

<span id="page-35-5"></span>**[SRS\_BSW\_00449]** BSW Service APIs

<span id="page-35-0"></span>**[SRS\_BSW\_00450]** A Main function of a

<span id="page-35-6"></span>**[SRS\_BSW\_00451]** Hardware registers

<span id="page-35-7"></span>**[SRS\_BSW\_00452]** Classification of

<span id="page-35-9"></span>**[SRS\_BSW\_00454]** An alternative

<span id="page-35-8"></span>**[SRS\_BSW\_00453]** BSW Modules shall

<span id="page-35-10"></span>**[SRS\_BSW\_00456]** A Header file shall be

<span id="page-35-11"></span>**[SRS\_BSW\_00457]** Callback functions of

<span id="page-35-12"></span>**[SRS\_BSW\_00458]** Classification of

[\[SWS\\_Nm\\_00484\]](#page-69-6) [\[SWS\\_Nm\\_00485\]](#page-69-7)

[\[SWS\\_Nm\\_00486\]](#page-69-8)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

**Requirement Description Satisfied by**

concurrently execute a service offered by a BSW module in different partitions

<span id="page-36-1"></span>**[SRS\_BSW\_00460]** Reentrancy Levels [\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

generic modules shall satisfy all interfaces requested by the generic module

Autosar Interfaces shall have unique requirement Id /

callout prototypes

considered case sensitive regardless of the filesystem in which

they are used

letters

errors

EcuM

to name any two files so that they only differ by the cases of their

extended production

services shall only be called by BswM or

healing of production errors and extended production errors

of production error

production errors - the ability to heal from previously detected production errors

production errors with the same root cause.

37 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

detection

dead-locks on detection of

number

<span id="page-36-0"></span>**[SRS\_BSW\_00459]** It shall be possible to

<span id="page-36-2"></span>**[SRS\_BSW\_00461]** Modules called by

<span id="page-36-3"></span>**[SRS\_BSW\_00462]** All Standardized

<span id="page-36-4"></span>**[SRS\_BSW\_00463]** Naming convention of

<span id="page-36-5"></span>**[SRS\_BSW\_00464]** File names shall be

<span id="page-36-6"></span>**[SRS\_BSW\_00465]** It shall not be allowed

<span id="page-36-7"></span>**[SRS\_BSW\_00466]** Classification of

<span id="page-36-8"></span>**[SRS\_BSW\_00467]** The init / deinit

<span id="page-36-9"></span>**[SRS\_BSW\_00469]** Fault detection and

<span id="page-36-10"></span>**[SRS\_BSW\_00470]** Execution frequency

<span id="page-36-12"></span>**[SRS\_BSW\_00472]** Avoid detection of two

<span id="page-36-11"></span>**[SRS\_BSW\_00471]** Do not cause

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00292\]](#page-39-8)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_NA\\_00999\]](#page-136-1)

[\[SWS\\_Nm\\_00044\]](#page-87-3)

38 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

[\[SWS\\_Nm\\_00317\]](#page-57-0) [\[SWS\\_Nm\\_00321\]](#page-58-2) [\[SWS\\_Nm\\_00327\]](#page-59-3) [\[SWS\\_Nm\\_91006\]](#page-95-2) [\[SWS\\_Nm\\_91008\]](#page-96-2) [\[SWS\\_Nm\\_91010\]](#page-96-3)

**Requirement Description Satisfied by**

transient faults

interfaces of AUTOSAR BSW modules shall be specified in C99

functions

devices

rule

rule

rule

request from external

shall follow a naming

set selection errors shall follow a naming

information function shall follow a naming

PNC activation requests shall be exchanged with the Network Management via a PNC bit vector

<span id="page-37-3"></span>**[SRS\_BSW\_00473]** Classification of

<span id="page-37-4"></span>**[SRS\_BSW\_00477]** The functional

<span id="page-37-0"></span>**[SRS\_BSW\_00478]** Timing limits of main

<span id="page-37-5"></span>**[SRS\_BSW\_00479]** Interfaces for handling

<span id="page-37-6"></span>**[SRS\_BSW\_00480]** Null pointer errors

<span id="page-37-7"></span>**[SRS\_BSW\_00481]** Invalid configuration

<span id="page-37-2"></span>**[SRS\_BSW\_00482]** Get version

<span id="page-37-1"></span>**[SRS\_ModeMgm\_-**

**09250]**

<span id="page-38-0"></span>**7 Functional specification**

ules, AUTOSAR NM on an ECU.

down one ore more busses.

Network.

<span id="page-38-1"></span>**7.1 Base functionality**

by the Nm is bus independent.

partly using macros.c*[\(SRS\\_BSW\\_00330\)](#page-27-0)*

module (ComM).

The NM Interface functionality consists of three parts:

• The Partial Network functionality is devided in 2 sub parts:

by any ECU which is member of an Partial Network.

• The *Base functionality* necessary to run, together with the bus specific NM mod-

• The *NM Coordinator functionality* used by gateway ECUs to synchronously shut

**–** The handling of PNC requests (filtering, aggregation and monitoring) is used

**–** The PNC timer handling is used by any ECU which is member of an Partial

**–** The *synchronized PNC shutdown functionality* used by PNC gateway ECUs in the role of a top-level PNC coordinator or intermediate PNC coordinator

to synchronously shutdown particular PNCs across the PN topology.

The Generic Network Management Interface module (Nm) shall act as a busindependent adaptation layer between the bus-specific Network Management modules (such as CanNm, J1939Nm, FrNm and UdpNm) and the Communication Manager

**Note:** The Nm does not provide interface functions beyond those specified in this document. The Nm will provide an interface to the ComM, that does not contain specific knowledge about the type of the underlying busses, and that nevertheless is sufficient to accomplish the necessary network management functions. The algorithm handled

**Note:** It is also required that other service layer modules access network management functions exclusively via Nm and that no bypasses to bus specific NM functions exist

<span id="page-38-2"></span>**[SWS\_Nm\_00006]** dThe Nm shall convert generic function calls from the ComM to bus specific functions of the bus specific NM layer.c*[\(RS\\_Nm\\_00154,](#page-21-0) [RS\\_Nm\\_02513\)](#page-22-0)*

<span id="page-38-3"></span>**[SWS\_Nm\_00012]** dThe Nm shall convert callback functions called by the bus specific

<span id="page-38-4"></span>**[SWS\_Nm\_00091]** dThe Base functionality of Nm may be implemented completely or

39 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

NM layers to generic callbacks to the ComM.c*[\(RS\\_Nm\\_00154,](#page-21-0) [RS\\_Nm\\_02513\)](#page-22-0)*

<span id="page-39-0"></span>**7.2 NM Coordinator functionality**

of the busses that the ECU is connected to.

[\[SWS\\_Nm\\_00118\]](#page-101-5)).c*[\(SRS\\_BSW\\_00478\)](#page-37-0)*

[work](#page-10-6), [Channel](#page-10-7), Cluster.

timers.

*[\(RS\\_Nm\\_02514\)](#page-22-1)*

*[Nm\\_02515\)](#page-22-2)*

support shutdown handling.

*tionality* is present or not.c*[\(RS\\_Nm\\_00150\)](#page-20-0)*

that shall be coordinated independently.c*[\(RS\\_Nm\\_00045\)](#page-19-2)*

*[\(RS\\_Nm\\_00045,](#page-19-2) [RS\\_Nm\\_02511,](#page-21-1) [RS\\_Nm\\_02514\)](#page-22-1)*

achieve different levels of synchronization of the shutdown.

<span id="page-39-1"></span>**7.2.1 Applicability of the NM Coordinator functionality**

Coordinators connected to the same [NM Cluster](#page-10-8).c*[\(RS\\_Nm\\_02535\)](#page-23-0)*

*NM Coordinator functionality* is a functionality of **Nm** that uses a [coordination al](#page-10-4)[gorithm](#page-10-4) to coordinate the shutdown of [NM](#page-10-1) on all, or one or more independent subsets

Dependent on configuration, the [coordination algorithm](#page-10-4) can be configured to

An ECU using an [NM](#page-10-1) that actively performs the *NM Coordinator functionality* is commonly referred to as an [NM Coordinator](#page-10-5). However, in this specification this term is

**Note:** Consider that certain bus types have different nomenclature on the terms [Net-](#page-10-6)

<span id="page-39-8"></span>**[SWS\_Nm\_00292]** dIf the *NM Coordinator functionality* is configured, the configuration parameter [NmCycletimeMainFunction](#page-116-1) shall be configured (see

**Note:** The [NM Coordinator](#page-10-5) may use this to calculate the timeout status of internal

<span id="page-39-6"></span>**[SWS\_Nm\_00001]** dThe [coordination algorithm](#page-10-4) shall be able to handle a topology where several coordinated busses are connected to one [NM Coordinator](#page-10-5).c

<span id="page-39-7"></span>**[SWS\_Nm\_00256]** dThe [NM-Coordinator](#page-10-5) shall support two or more NM-

<span id="page-39-2"></span>**[SWS\_Nm\_00051]** dThe [NM Coordinator](#page-10-5) shall be able to coordinate busses running the official AUTOSAR bus specific NMs as well as all other generic bus [NM](#page-10-1)s implementing the required functionality, callbacks and interfaces.c*[\(RS\\_Nm\\_00044,](#page-19-1) [RS\\_-](#page-22-2)*

**Note:** The required functionality, callbacks and interfaces are specified in [subsection](#page-65-0) [7.5.2.](#page-65-0) Coordinator Support for **J1939Nm** is not needed as the **J1939Nm** does not

<span id="page-39-5"></span>**[SWS\_Nm\_00055]** dThe NM Interface configuration shall provide the parameter [Nm-](#page-121-0)[CoordinatorSupportEnabled](#page-121-0) to define if the support of the *NM Coordinator func-*

<span id="page-39-3"></span>**[SWS\_Nm\_00167]** dIt shall be possible to configure multiple NM coordination clusters

<span id="page-39-4"></span>**[SWS\_Nm\_00168]** dEach bus shall belong to zero or one NM coordination cluster.c

40 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

synonymous with the *NM Coordinator functionality* when used in requirements.

**Rationale:** The configuration parameter [NmCoordClusterIndex](#page-128-0) is used for specifying to which coordination cluster a bus belongs. If this parameter is undefined for a

<span id="page-40-3"></span>**[SWS\_Nm\_00169]** dShutdown shall only be coordinated on the presently awake networks of a coordination cluster. Networks that are already in "bus-sleep mode" shall

**Rationale:** The [NM Coordinator](#page-10-5) does not require all busses in a coordination cluster to be awake, working with subsets of the coordination cluster resp. partial networks, to perform [coordinated shutdown](#page-10-9). It always monitors the shutdown initiation conditions and when these are met, it performs a coordinated shutdown of all the presently

**Note:** It is outside the scope of the **Nm** to provide synchronized wakeup for coordinated busses. It is up to the application (-> vehicle mode management) to wake up the

<span id="page-40-1"></span>**[SWS\_Nm\_00002]** dAs long as the node implementing the [NM Coordinator](#page-10-5) is not ready to go to sleep on at least one of the busses in a coordination cluster (i.e. that it has actively requested the network), the [NM Coordinator](#page-10-5) shall ensure that the network is requested on all currently active busses in that coordination cluster.c*[\(RS\\_-](#page-19-3)*

<span id="page-40-2"></span>**[SWS\_Nm\_00003]** dAs long as at least one bus in the coordination cluster is not ready to sleep (i.e. because another node than the [NM Coordinator](#page-10-5) is requesting that bus), the [NM Coordinator](#page-10-5) shall still ensure that the network is requested on all currently active busses in that coordination cluster even if the local ECU itself is ready to go to

**Rationale:** The **bus specific NM**s will indicate to **Nm** if the bus is ready to go to sleep or not by calling the callbacks [Nm\\_RemoteSleepIndication](#page-92-5) and [Nm\\_Re](#page-92-6)[moteSleepCancellation](#page-92-6). The local ECU will indicate if it is ready to go to sleep or not on a network using the API functions [Nm\\_NetworkRelease](#page-77-4) and [Nm\\_NetworkRe-](#page-76-3)

**Rationale:** The **Nm** requests the network on a bus by calling the bus specific NM

Since all AUTOSAR bus specific [NM](#page-10-1)s are built on the principle that one AUTOSAR node can keep the bus alive as long as it keeps the network requested, the [NM](#page-10-5) [Coordinator](#page-10-5) will keep all busses of the coordination cluster awake by requesting

The two requirements [\[SWS\\_Nm\\_00002\]](#page-40-1) and [\[SWS\\_Nm\\_00003\]](#page-40-2) above can be summarized as follows: as long as at least one node (including the node implementing the

41 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

channel, the corresponding bus does not belong to an NM coordination cluster.

still be monitored but not coordinated.c*[\(RS\\_Nm\\_02516\)](#page-22-3)*

required resp. all channels if one channel wake up occurs.

sleep on all busses of that coordination cluster.c*[\(RS\\_Nm\\_00047\)](#page-19-3)*

awake buses in the coordination cluster.

<span id="page-40-0"></span>**7.2.2 Keeping coordinated busses alive**

function <Bus>Nm\_NetworkRequest.

the network for the **bus specific NM**s.

*[Nm\\_00047\)](#page-19-3)*

[quest](#page-76-3).

[NM Coordinator](#page-10-5)) keeps any of the busses in the coordination cluster awake, the [NM](#page-10-5)

<span id="page-41-2"></span>**[SWS\_Nm\_00228]** dIf a bus of a coordination cluster has the parameter [NmChannel-](#page-127-0)[SleepMaster](#page-127-0) set to TRUE, the [NM Coordinator](#page-10-5) shall consider that bus ready to sleep at all times and shall not await an invocation of [Nm\\_RemoteSleepIndication](#page-92-5)

**Rationale:** This property shall be set for all **bus specific NM**s where the sleep of the bus can be absolutely decided by the local node only and that no other nodes of that bus can oppose that decision. An example of such a network is LIN where the local AUTOSAR ECU will always be the LIN bus master and can always solely decide when

The level of synchronization achievable is dependent on the configuration. See [sub](#page-46-0)[section](#page-46-0) [7.2.5,](#page-46-0) [Figure](#page-41-3) [7.1](#page-41-3) shows an overview of the [coordination algorithm](#page-10-4). As described in Section 7.2.1, the [coordination algorithm](#page-10-4) and [coordinated](#page-10-9)

Yes

**Figure 7.1: Overview of the coordination algorithm with the coordinated shutdown as**

**Note:** There is no limitation where the actions performed by the [coordination al-](#page-10-4)

This can be done either by the Nm main function ( NmMainFunction ) or module

<span id="page-41-1"></span>**[SWS\_Nm\_00171]** dWhen all networks of a coordination cluster are either ready to go to sleep or already in "bus-sleep mode" the [NM Coordinator](#page-10-5) shall start the [coordinated shutdown](#page-10-9) on all awake networks. The [NM Coordinator](#page-10-5) shall evaluate continuously if the [coordinated shutdown](#page-10-9) can be started.c*[\(RS\\_Nm\\_00047,](#page-19-3)*

42 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

Coordinated shutdown

wait for next timer to expire

Call <Bus>Nm\_RequestBusSynchronization followed by <Bus>Nm\_NetworkRelease of Network related to timer

start all shutdown delay timers

all timers expired?

No

[Coordinator](#page-10-5) shall keep all busses of that coordination cluster awake.

from that bus before starting shutdown of that network.c*[\(RS\\_Nm\\_02511\)](#page-21-1)*

[shutdown](#page-10-9) shall be applied independently per NM coordination cluster.

wait vor valid synchronization indication (optional step)

Wait for all Networks to go to sleep and calling Nm\_BusSleepMode

the network shall go to sleep.

all networks and node itself ready for sleep?

No

Start

<span id="page-41-3"></span>End

[gorithm](#page-10-4) shall take place.

*[RS\\_Nm\\_02516,](#page-22-3) [RS\\_Nm\\_00054\)](#page-20-1)*

indication / callbacks.

**part of it**

<span id="page-41-0"></span>**7.2.3 Shutdown of coordinated busses**

Yes

**Rationale:** Evaluation of shutdown conditions can be also done in other API calls then the main function. The evaluation can be segmented then to check only the specific conditions affected by the API calls there, hence it is not necessary to re-evaluate all

<span id="page-42-0"></span>**[SWS\_Nm\_00172]** dIf the configuration parameter [NmSynchronizingNetwork](#page-131-0) is TRUE for any of the busses in a coordination cluster, the coordination shutdown shall be delayed until a network that is configured as synchronizing network for this coordination

**[SWS\_Nm\_00293]** dIf on a coordinated network the coordinator detects a mode change to NM\_MODE\_SYNCHRONIZE,NM\_MODE\_PREPARE\_BUS\_SLEEP or NM\_BUS\_- SLEEP AND the coordinated cluster this network belongs to has not started the shutdown process AND if there is no internal network mode request for that channel by ComM, the coordinator shall treat this network as remote sleep and shall call <Bus> Nm\_NetworkRelease for this network. If additionally for this network the configuration parameter [NmSynchronizingNetwork](#page-131-0) is TRUE then the coordinator shall not wait for

**Rationale:** If one or more of the networks in the NM coordination clusters is cyclic (such as FlexRay), a higher level of synchronized shutdown will be achieved if the algorithm is synchronized with one of the included cyclic networks. If configured so, the shutdown timers for all coordinated networks will not be started until the synchronizing

**Rationale:** Although only one network per NM coordination cluster should be configured to indicate synchronization points, this will allow the *NM Coordinator functionality* to filter out all synchronization indications except those that is originate from the network that is configured to be the synchronizing network of each coordination cluster.

<span id="page-42-2"></span>**[SWS\_Nm\_00173]** dIf not all conditions to start the [coordinated shutdown](#page-10-9) have been met, or if the [coordinated shutdown](#page-10-9) has already been started (but not aborted), calls to [Nm\\_SynchronizationPoint](#page-93-5) shall be ignored.c*[\(RS\\_Nm\\_02516\)](#page-22-3)*

**Rationale:** In some cases, non-synchronizing networks can take longer time to go to sleep. If this happens, the [coordinated shutdown](#page-10-9) will be started based on one synchronization indication, but as the synchronizing network will not be released directly it will continue to invoke (several) more synchronization indications which can

<span id="page-42-3"></span>**[SWS\_Nm\_00174]** dIf the configuration parameter [NmSynchronizingNetwork](#page-131-0) is FALSE for all of the presently awake busses in a coordination cluster, the timers shall be started after all shutdown conditions have been met, without waiting for a call to [Nm\\_SynchronizationPoint](#page-93-5)(). (see also [\[SWS\\_Nm\\_00172\]](#page-42-0)).c*[\(RS\\_Nm\\_02516\)](#page-22-3)*

<span id="page-42-1"></span>**[SWS\_Nm\_00175]** dWhen the [coordinated shutdown](#page-10-9) is started, a shutdown delay timer shall be activated for each currently awake channel in the coordination cluster. Each timer shall be set to [NmGlobalCoordinatorTime](#page-122-0). In case NmBusType is not set to NM\_BUSNM\_LOCALNM additionally the shutdown time of the specific channel **TSHUTDOWN\_CHANNEL** shall be subtracted.c*[\(RS\\_Nm\\_00149,](#page-20-2) [RS\\_Nm\\_02516\)](#page-22-3)*

43 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

conditions in every main processing period and every API call.

cluster invoked [Nm\\_SynchronizationPoint](#page-93-5).c*[\(RS\\_Nm\\_00044\)](#page-19-1)*

[Nm\\_SynchronizationPoint](#page-93-5) on this network.c*()*

network has called the [Nm\\_SynchronizationPoint](#page-93-5).

safely be ignored.

<span id="page-43-1"></span>**[SWS\_Nm\_00284]** dIf the [NmGlobalCoordinatorTime](#page-122-0) is zero the shutdown delay

**Note:** The **TSHUTDOWN\_CHANNEL** can be calculated as described in [subsection](#page-46-0)

FrNm: Ready Sleep Time, e.g.: (FrNmReadySleepCnt+1) \* FrNmRepetitionCycle \*

<span id="page-43-2"></span>**[SWS\_Nm\_00176]** dWhen a shutdown timer expires for a network, **Nm** shall in case BusNmType is not set to NM\_BUSNM\_LOCALNM release the network by calling the <Bus>Nm\_RequestBusSynchronization followed by <Bus>Nm\_NetworkRelease. In case BusNmType is set to NM\_BUSNM\_LOCALNM **Nm** shall inform ComM

**Note:** In the AUTOSAR Classic Platform, CanNm\_PassiveStartUp, J1939Nm\_PassiveStartUp, FrNm\_PassiveStartUp and UdpNm\_PassiveStartUp have been specified as the predefined interfaces corresponding to

<span id="page-43-3"></span>**[SWS\_Nm\_00177]** d**Nm** shall keep track of all networks that have been released but have not yet reported "bus-sleep mode". If the shutdown is aborted, these networks

Definition: When all networks have been released and all networks are in "bus-sleep

To support the coordination of nested sub-busses the Nm-Coordinators need be configured to build up a coordination hierarchy. The top most [NM Coordinator](#page-10-5) has only actively coordinated channels ([NmActiveCoordinator](#page-127-1) == TRUE) per coordination cluster. This [NM Coordinator](#page-10-5) has to initiate the [coordinated shutdown](#page-10-9) for all other coordinators. An nested [NM Coordinator](#page-10-5) receive his shutdown indication information from his passively configured channel ([NmActiveCoordinator](#page-127-1) == FALSE) and provides this information to following NM Coordinators via his actively coordinated

44 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

timer of all channels shall also be zero.c*[\(RS\\_Nm\\_00149,](#page-20-2) [RS\\_Nm\\_02516\)](#page-22-3)*

about shutdown by calling ComM\_Nm\_BusSleepMode().c*[\(RS\\_Nm\\_02516\)](#page-22-3)*

CanNm: Ready Sleep Time + Prepare BusSleep Time

shall still be considered active networks.c*[\(RS\\_Nm\\_02516\)](#page-22-3)*

mode", the [coordinated shutdown](#page-10-9) is completed.

<span id="page-43-0"></span>**7.2.4 Coordination of nested sub-busses**

channels ( [NmActiveCoordinator](#page-127-1) == TRUE).

The [Figure](#page-44-2) [7.2](#page-44-2) will explain this as an example.

GenericNm: NmGenericBusNmShutdownTime

[7.2.5](#page-46-0) or with following formulas:

"Duration of one Flexray Cycle"

<Bus>Nm\_PassiveStartUp.

**Note:** See Section [subsection](#page-51-1) [7.3.3.](#page-51-1)

<span id="page-44-2"></span>**Figure 7.2: Use Case Nested Gateways**

The exemplary topology shown in [Figure](#page-44-2) [7.2](#page-44-2) has the following coordination approach. GW 1 have configured the channel onto Network 1 and Network 2 as actively coordinating channels. Where GW 2 is configured with Network 2 connection as passively coordinated channel, but with actively coordinated channel on Network 3. GW 3 than needs to be configured on Network 3 as passively coordinated channel but as actively

<span id="page-44-1"></span>**[SWS\_Nm\_00280]** dThe functionality of coordinating nested sub busses shall be available if the [NmCoordinatorSyncSupport](#page-121-1) parameter is set to TRUE.c*[\(RS\\_Nm\\_02535\)](#page-23-0)*

**Note:** All requirements within this chapter are valid "per Nm Coordination Clus-

The [NmActiveCoordinator](#page-127-1) parameter indicates, if an [NM Coordinator](#page-10-5) behaves

<span id="page-44-0"></span>**[SWS\_Nm\_00257]** dOn its passively coordinated channels a [NM-Coordinator](#page-10-5) shall send Nm messages only if the node has a network management request pending or

45 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

coordinated channel for his connection to the Network 4.

( Actively coordinated channel ) [[NmActiveCoordinator](#page-127-1) = TRUE]

( Passively coordinated channel ) [[NmActiveCoordinator](#page-127-1) = FALSE].

ter" (see [\[SWS\\_Nm\\_00167\]](#page-39-3)).

on this channel in actively manner

or behave in a passively manner

a connected network which is coordinated actively by that [NM Coordinator](#page-10-5) is not

**Rationale:** This prevents that 2 [NM Coordinator](#page-10-5)s at the same channel, send NM messages when they are ready to sleep and therefore keep the bus awake. Without this mechanism it would not be possible to detect if there is at least one other node

<span id="page-45-0"></span>**[SWS\_Nm\_00259]** dThe [NM Coordinator](#page-10-5) shall set the *NMcoordinatorSleepReady* bit in the NM message via <Bus>Nm\_SetSleepReadyBit to the value 1 at his actively

all nodes of the NM Coordination cluster are ready to sleep (RemoteSleepIndi-

IF [NmSynchronizingNetwork](#page-131-0) is enabled a [Nm\\_SynchronizationPoint](#page-93-5)() call

If all channels of this NM Coordination cluster are configured as [NmActiveCo-](#page-127-1)

**Note:** for Position of Coordinator Bits in CBV see according **<Bus>Nm** specifications.

**Rationale:** Nodes which contain passively coordinated channels do not need a synchronization point as they are synchronized by the sleep ready bit of their active

**Note:** Nodes which contain a passively coordinated channel will set the bit according

<span id="page-45-1"></span>**[SWS\_Nm\_00261]** dIf [Nm\\_CoordReadyToSleepIndication](#page-93-6) is received on a passively coordinated channel the NmCoordinator shall set the *NMCoordinatorSleep-Ready* bit to SET (1) via API call to <Bus>Nm\_SetSleepReadyBit on all actively

<span id="page-45-2"></span>**[SWS\_Nm\_00271]** dIf [Nm\\_CoordReadyToSleepCancellation](#page-94-4) is received on a passively coordinated channel the NmCoordinator shall set the *NMCoordinatorSleep-Ready* bit to UNSET (0) via API call to <Bus>Nm\_SetSleepReadyBit on all actively

**Note:** On its passively coordinated channel a [NM Coordinator](#page-10-5) would not set the *Sleep Ready* bit ever (via **<Bus>Nm** function call) but forward a received status change

**Note:** On its actively coordinated channel(s) a [NM Coordinator](#page-10-5) a call of [Nm\\_Coor](#page-93-6)[dReadyToSleepIndication](#page-93-6) and [Nm\\_CoordReadyToSleepCancellation](#page-94-4)is not

46 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Note:** This applies to the top most coordinator (no passively coordinated channel).

If the NmBusType is not configured to NM\_BUSNM\_LOCALNM.c*[\(RS\\_Nm\\_02535\)](#page-23-0)*

ready to sleep.c*[\(RS\\_Nm\\_02535\)](#page-23-0)*

has been received on the corresponding channel

to the requirement in [\[SWS\\_Nm\\_00261\]](#page-45-1).

coordinated channels.c*[\(RS\\_Nm\\_02535\)](#page-23-0)*

coordinated channels.c*[\(RS\\_Nm\\_02535\)](#page-23-0)*

of *Sleep ready* bit onto its actively coordinated channels.

coordinated channels,

[ordinator](#page-127-1) == TRUE. AND

coordinator already.

expected.

active.

IF

cation) AND

AND

<span id="page-46-2"></span>**[SWS\_Nm\_00262]** dThe [NM Coordinator](#page-10-5) shall start [coordinated shutdown](#page-10-9) af-

<span id="page-46-1"></span>**[SWS\_Nm\_00281]** d[NmGlobalCoordinatorTime](#page-122-0) shall be set at least to the maxi-

<span id="page-46-4"></span>**Figure 7.3: Shutdown with Nm\_GlobalCoordinatorTime**

<span id="page-46-3"></span>**[SWS\_Nm\_00267]** d[NM Coordinator](#page-10-5) shall set the *NMCoordinatorSleepReady* bit to UNSET (0) via API call to <Bus>Nm\_SetSleepReadyBit on all actively coordinated channels if the [coordinated shutdown](#page-10-9) has been aborted for any reason.c*[\(RS\\_-](#page-23-0)*

The [coordination algorithm](#page-10-4) is quite flexible since the level of synchronization achievable depends on the configuration of switches and timers. Depending on which event or point in time that is the goal to synchronize on, the configuration shall be done differently. This Chapter contains guide on how to achieve three different levels

47 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Note:** Details about aborted shutdown can be found in [subsection](#page-51-1) [7.3.3.](#page-51-1)

*[Nm\\_02535,](#page-23-0) [RS\\_Nm\\_02537\)](#page-23-1)*

<span id="page-46-0"></span>**7.2.5 Calculation of shutdown timers**

ter the *Sleep Ready* Bit with SET status has been requested.c*[\(RS\\_Nm\\_02535\)](#page-23-0)*

mum time needed to shut down all Networks coordinated.c*[\(RS\\_Nm\\_00149\)](#page-20-2)*

**Note:**This includes all nested connections.(for example see [Figure](#page-46-4) [7.3\)](#page-46-4)

of synchronization. It is up to the configuration to follow these guidelines or to achieve a separate order of synchronization by choosing his/her own particular configuration.

Note that absolute synchronization will never be possible to achieve. The jitter factors that determine the preciseness of the synchronization involve the processing period of the **Nm**, the exactness of the timers and the busload for non-deterministic busses. Correctly configured, the Use Cases described below will give the best possible syn-

Previous version of the [NM Coordinator](#page-10-5) included the possibility for the coordinator algorithm to delay the start of the [coordinated shutdown](#page-10-9) "a number of rounds". This specific delay has been removed but a similar behavior can still be obtained by increasing all shutdown timers (configuration parameter [NmGlobalCoordinator-](#page-122-0)[Time](#page-122-0)). Special care must be taken when cyclic networks (such as FlexRay) are used when this increased delay time should be quantified to the synchronization indication

This Use Case focuses on how to synchronize the point in time where the different

This results in the fastest possible total shutdown of all networks, but with the downside

**Rationale:** One example of this Use Case is when several CAN networks shall be kept alive as long as any CAN-node is requesting one of the networks; but when all nodes are ready to go to sleep it does not matter if "bus-sleep mode" is entered at the same

Since the Use Case does not consider any cyclic behavior of the networks, the synchronization parameter [NmSynchronizingNetwork](#page-131-0) shall be set to FALSE for all networks and no **bus specific NM** shall be configured to invoke the [Nm\\_Synchronization-](#page-93-5)

To achieve the fastest possible shutdown, the shutdown timer parameter [NmGlobal-](#page-122-0)

This Use Case is an extension of Use Case 1, but here consideration is taken to the fact that for some networks the request to release the network will only be acted upon at specific points in time. This Use Case will command a simultaneous shutdown like in Use Case 1, but will wait until a point in time suitable for the synchronizing network.

48 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

Therefore, this Section will not contain any requirement, only recommendations.

chronization that is achievable considering these circumstances.

<span id="page-47-0"></span>**7.2.6 Synchronization Use Case 1 - Synchronous command**

that the networks will not enter "bus-sleep mode" at the same time.

<span id="page-47-1"></span>**7.2.7 Synchronization Use Case 2 - Synchronous initiation**

periodicity of those networks.

networks are released.

[Point](#page-93-5) callback.

time for the different networks.

[CoordinatorTime](#page-122-0) needs to be set to 0.0.

**Rationale:** One example of this Use Case is when one FlexRay network and several CAN networks where the time when all networks are active shall be maximized, but the

Since this Use Case shall consider the cyclic behavior of a selected network, one of the networks shall have its synchronization parameter [NmSynchronizingNetwork](#page-131-0) set to TRUE while the other networks shall have this parameter set to FALSE. The synchronizing network's **bus specific NM** shall also be configured to invoke the [Nm\\_-](#page-93-5) [SynchronizationPoint](#page-93-5) callback at suitable points in time where the shutdown shall

To achieve the fastest possible shutdown, the shutdown timer parameter [NmGlobal-](#page-122-0)

This Use Case will focus on synchronizing the point in time where the different networks enters "bus-sleep mode". It will wait for indication from a synchronizing network, and then delay the network releases of all networks based on timing values so that the transition from "network mode" (or "prepare bus-sleep mode") into "bus-sleep mode" is

**Rationale:** One example of this Use Case is when one FlexRay network and several

Since this Use Case shall consider the cyclic behavior of a selected network, of the networks - preferably the cyclic one - shall have its synchronization parameter [NmSyn](#page-131-0)[chronizingNetwork](#page-131-0) set to TRUE while the other networks shall have this parameter set to FALSE. The synchronizing network's **bus specific NM** shall also be configured to invoke the [Nm\\_SynchronizationPoint](#page-93-5) callback at suitable points in time where

To calculate the shutdown timer **TSHUTDOWN\_CHANNEL** of each network, specific

For all networks, **TSHUTDOWN\_CHANNEL** must be calculated, this is the minimum time it will take the network to enter "bus-sleep mode". For non-cyclic networks (such as CAN), the time shall be measured from the point in time when the network is released until it enters "bus-sleep mode". For cyclic networks (such as FlexRay) the time shall also include the full range from the synchronization indication made just before the network is released. For Generic **BusNms** the time is given by the configuration

For the synchronizing network, **TSYNCHRONIZATION\_INDICATION** must be determined. This is the time between any two consecutive calls made by that **bus specific**

49 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-48-0"></span>**7.2.8 Synchronization Use Case 3 - Synchronous network sleep**

CAN networks shall stop communicating at the same time.

knowledge of each networks timing behavior must be obtained.

parameter [NmGenericBusNmShutdownTime](#page-134-1).

**NM** to [Nm\\_SynchronizationPoint](#page-93-5).

networks shall still be put to sleep as fast as possible.

[CoordinatorTime](#page-122-0) needs to be set to 0.0.

as synchronized as possible.

the shutdown shall be initiated.

be initiated.

The [NmGlobalCoordinatorTime](#page-122-0) shall be the total time that is needed for the [co](#page-10-4)[ordination algorithm](#page-10-4). This includes the shutdown time of nested sub-busses. Start with setting [NmGlobalCoordinatorTime](#page-122-0) to the same value as **TSHUT-DOWN\_CHANNEL** for the synchronizing network. If the **TSHUTDOWN\_CHANNEL** for any other network is greater than [NmGlobalCoordinatorTime](#page-122-0), extend [NmGlob](#page-122-0)[alCoordinatorTime](#page-122-0) with **TSYNCHRONIZATION\_INDICATION** repeatedly until [Nm-](#page-122-0)[GlobalCoordinatorTime](#page-122-0) is equal to, or larger than any **TSHUTDOWN\_CHANNEL**.

The shutdown delay timer for each network shall be calculated as [NmGlobalCoordi-](#page-122-0)

For the cyclic networks this parameter must then be increased slightly in order to make sure that the network release will occur between to synchronization indications, slightly after Nm\_SynchronizationIndication (would) have been called. The amount of time to extend the timer depends on the implementation and configuration of the **bus specific NM** but should be far smaller than **TSYNCHRONIZATION\_INDICATION**.

In the first case ( [Figure](#page-49-1) [7.4\)](#page-49-1), the synchronizing network holds the largest **TSHUT-DOWN\_CHANNEL**, which will therefore equal the [NmGlobalCoordinatorTime](#page-122-0). For the synchronizing network, the shutdown delay timer will be [NmGlobalCoordina](#page-122-0)[torTime](#page-122-0) - **TSHUTDOWN\_CHANNEL**, which is zero, but then a small amount of time is added to make sure that the Nm will wait to release the network between the two

For the Non-cyclic network, the shutdown delay timer will simply be [NmGlobalCoor-](#page-122-0)

<span id="page-49-1"></span>**Figure 7.4: Timing example one**

In the second case ( [Figure](#page-50-2) [7.5\)](#page-50-2), the non-cyclic network takes very long time [t](#page-122-0)o shut down and therefore holds the largest **TSHUTDOWN\_CHANNEL**. The

50 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

[natorTime](#page-122-0) - **TSHUTDOWN\_CHANNEL** for that network.

<span id="page-49-0"></span>**7.2.8.1 Examples**

synchronization points.

[dinatorTime](#page-122-0) - **TSHUTDOWN\_CHANNEL**.

[NmGlobalCoordinatorTime](#page-122-0) has now been obtained by taking the synchronizing network's (slightly shorter) **TSHUTDOWN\_CHANNEL** adding **TSYNCHRONIZA-**

For the synchronizing network, the shutdown timer will be [NmGlobalCoordinator-](#page-122-0)[Time](#page-122-0) - **TSHUTDOWN\_CHANNEL**, with a small amount of time added to make sure that the **Nm** will wait to release the network between the two synchronization points. For the Non-cyclic network, the shutdown timer will simply be [NmGlobalCoordina-](#page-122-0)

<span id="page-50-2"></span>**Figure 7.5: Timing example two**

Nm is not responsible for normal wakeup of the node or the networks this will be done

For both *Basic functionality* and *NM Coordination functionality*, **Nm** will forward wakeup indications from the networks (indicated by the bus specific NMs calling the callback [Nm\\_NetworkStartIndication](#page-89-6)) to the **ComM** by calling ComM\_Nm\_Network-StartIndication(). **ComM** will then call [Nm\\_PassiveStartUp](#page-75-7), which will be for-

Processing of wake-up events for channels in bus-sleep (related to transceiver and controller state) will be handled by **EcuM** and **ComM**. No interaction of the **Nm** apply here. **Nm** will get the network request from **ComM** as statet above, depending on the

51 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-50-0"></span>**7.3 Wakeup and abortion of the coordinated shutdown**

warded by Nm to the corresponding interface of the bus specific NM.

wake-up validation and the respective communication needs.

**TION\_INDICATION** once to this value.

[torTime](#page-122-0) - **TSHUTDOWN\_CHANNEL**.

by the COM Manager (**ComM**).

<span id="page-50-1"></span>**7.3.1 External network wakeup**

<span id="page-51-2"></span>**[SWS\_Nm\_00245]** dIf the **ComM** calls [Nm\\_PassiveStartUp](#page-75-7)() for a network that is part of a coordinated cluster of networks, the **Nm** coordinator functionality shall treat this call as if the **ComM** had called [Nm\\_NetworkRequest](#page-76-3)(). In case BusNmType is not set to NM\_BUSNM\_LOCALNM the **Nm** shall forward a call of <Bus>Nm\_NetworkRequest to the lower layer and accordingly, the network shall be counted as requested

**Note:** In other words: Calls of [Nm\\_PassiveStartUp](#page-75-7) for networks that are part of a cluster of coordinated networks shall be "translated" to / handled as calls of [Nm\\_-](#page-76-3)

Depending on the configuration, **ComM** can start multiple networks based on the indication from one network. It is recommended to configure the **ComM** to automatically start all network of a NM Coordination Cluster if one of the networks indicates network start, but this is not always necessary. Since the wakeup of network is outside the scope of **Nm**, this is independent of if the *NM Coordination functionality* is used or

If the *NM Coordination functionality* is activated and [coordinated shutdown](#page-10-9) has been initiated on an NM Coordination Cluster, dependent on the coordinator algorithm configuration it might take time before each included bus is actually released. If any node on one of the coordinated buses changes its state and starts requesting the network before all networks are released, race conditions can occur in the [coor-](#page-10-4)

1. A node on a network that has not yet been released and is still in 'network mode' starts requesting the network again. This will be detected by the **bus specific NM**

2. A node on a network that has already been released and has indicated "prepare bus-sleep mode" but not "bus-sleep mode" starts requesting the network again. This will be detected by the **bus specific NM** that will automatically change state to

3. The **ComM** requests the network on any of the networks in the NM Coordination

4. The coordinator which actively coordinates this network sends Nm message with cleared Ready-Sleep Bit. This will be detected by the Bus spec NM (only on passively coordinated channels) and forwarded to the NM by calling [Nm\\_Coor-](#page-94-4)

52 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

which will inform **Nm** by calling [Nm\\_RemoteSleepCancellation](#page-92-6).

"network mode" and inform **Nm** by calling [Nm\\_NetworkMode](#page-90-6).

by the NM coordinator.c*[\(RS\\_Nm\\_02536\)](#page-23-2)*

<span id="page-51-1"></span>**7.3.3 Abortion of the coordinated shutdown**

[dination algorithm](#page-10-4). This can happen in four ways:

[NetworkRequest](#page-76-3).

not.

Cluster.

[dReadyToSleepCancellation](#page-94-4).

<span id="page-51-0"></span>**7.3.2 Coordinated wakeup**

The generic approach is to abort the shutdown and start requesting the networks again. However, networks that have already gone into "bus-sleep mode" shall not be automat-

<span id="page-52-0"></span>**[SWS\_Nm\_00181]** dThe [coordinated shutdown](#page-10-9) shall be aborted if any network in

• or the **ComM** request one of the networks with [Nm\\_NetworkRequest](#page-76-3)or [Nm\\_-](#page-75-7)

**Note:** [Nm\\_NetworkStartIndication](#page-89-6) is not a trigger to abort the [coordinated](#page-10-9)

<span id="page-52-1"></span>**[SWS\_Nm\_00182]** dIf the [coordinated shutdown](#page-10-9) is aborted, [NM Coordinator](#page-10-5) shall call ComM\_Nm\_RestartIndication for all networks that already indicated "bus

**Rationale:** Since **Nm** cannot take decision to wake networks on its own, this must be

<span id="page-52-2"></span>**[SWS\_Nm\_00183]** dIf the [coordinated shutdown](#page-10-9) is aborted, [NM Coordinator](#page-10-5) shall in case BusNmType is not set NM\_BUSNM\_LOCALNM request the network from the **<Bus>Nm**'s for the networks that have not indicated "bus sleep". In case BusNmType is set to NM\_BUSNM\_LOCALNM **Nm** shall inform **ComM** about network startup by calling

<span id="page-52-3"></span>**[SWS\_Nm\_00185]** dIf the [coordination algorithm](#page-10-4) has been aborted, all conditions that guard the initiation of the [coordinated shutdown](#page-10-9) shall be evaluated

**Rationale:** When a [coordinated shutdown](#page-10-9) has been aborted, in most cases there are now networks in that NM Coordination Cluster that do not longer indicate that network sleep is possible, and thus the [NM Coordinator](#page-10-5) must keep all presently non-sleeping networks awake. There can be cases where none of the conditions have been changed, which will only lead to a re-initiation of the [coordinated shutdown](#page-10-9).

<span id="page-52-4"></span>**[SWS\_Nm\_00235]** dIf a [coordinated shutdown](#page-10-9) has been aborted and **Nm** receives E\_NOT\_OK on a <Bus>Nm\_NetworkRequest, that network shall not be considered awake when the conditions for initiating a coordinated shutdown are evaluated

**Rationale:** Any **<Bus>Nm** that needs to be re-requested during an aborted [coordinated shutdown](#page-10-9) have previously been released, both by **ComM** and by **Nm**.

53 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

ically woken up; this must be requested explicitly by **ComM**.

• indicates [Nm\\_RemoteSleepCancellation](#page-92-6) or

• indicates [Nm\\_CoordReadyToSleepCancellation](#page-94-4)

that NM Coordination Cluster,

[PassiveStartUp](#page-75-7).

c*[\(RS\\_Nm\\_02537\)](#page-23-1)*

sleep".c*[\(RS\\_Nm\\_02537\)](#page-23-1)*

again.c*[\(RS\\_Nm\\_02537\)](#page-23-1)*

again.c*[\(RS\\_Nm\\_02537\)](#page-23-1)*

• indicates [Nm\\_NetworkMode](#page-90-6) or

[shutdown](#page-10-9), as this is handled by the upper layer.

ComM\_Nm\_NetworkMode().c*[\(RS\\_Nm\\_02537\)](#page-23-1)*

decided by **ComM** just as in the (external) wakeup case.

It is the responsibility of the **<Bus>Nm** to inform the **ComM** (through **Nm**) that the network really has been released and therefore the **ComM** will have knowledge of the network state even though the error response on [Nm\\_NetworkRequest](#page-76-3) never reached

<span id="page-53-3"></span>**[SWS\_Nm\_00236]** dIf a [coordinated shutdown](#page-10-9) has been initiated and **Nm** receives E\_NOT\_OK on a <Bus>Nm\_NetworkRelease, the shutdown shall be immediately aborted. For all networks that have not entered "bus-sleep mode", **Nm** shall request the networks. This includes the network that indicated an error for <Bus> Nm\_NetworkRelease. As soon as this has been done, the conditions for initiating coordinated shutdown can be evaluated again. This applies also to networks that were

not actively participating in the current coordinated shutdown.c*[\(RS\\_Nm\\_02537\)](#page-23-1)*

**Rationale:** If a network cannot be released, it shall immediately be requested again to synchronize the states between the [NM Coordinator](#page-10-5) in the **Nm** and the **<Bus>Nm**. The [coordinated shutdown](#page-10-9) will eventually be initiated again as long as the problem with the **<Bus>Nm** persists. It is up to the **<Bus>Nm** to report any problems directly to the **DEM** and/or Default Error Tracer so the [NM Coordinator](#page-10-5) shall only try to release

An overview regarding the partial network cluster functionality can be found in docu-

The intention of the PNC bit vector filter algorithm is to include all PNC requests that are relevant for the ECU for the PNC handling and to exclude all received PNC requests that are not relevant for the ECU. Additionally the filter algorithm is used to qualify relevant PNC request for transmission. PNC requests which are qualified to be

In order to distinguish between PNC requests that are relevant for the ECU and PNC requests that are not relevant, the [Nm](#page-10-10) evaluates the PNC bit vector received by the **<Bus>Nm** (passive PNC requests, initiated remotely by another ECU in the network) and it evaluates the PNC bit vector transmitted by **ComM** (active request, initiated

PNCs are statically configured. One PNC denotes the participation of an ECU to a

<span id="page-53-2"></span>**[SWS\_Nm\_00308]** dThe PNC bit vector filter algorithm shall evaluate the bytes of the given PNC bit vector in the context of [Nm\\_PncBitVectorRxIndication](#page-95-4).c

54 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

by a local application). Every bit of the PNC bit vector represents one PNC.

the **ComM** directly.

the networks until it is successful.

<span id="page-53-0"></span>**7.4 Partial Network functionality**

ment Guide to Mode Management [\[9\]](#page-12-11)

<span id="page-53-1"></span>**7.4.1 PNC bit vector filter algorithm**

specific partial network cluster (PNC).

*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_02527\)](#page-22-5)*

relevant (re-)start the corresponding PNC timer.

<span id="page-54-0"></span>**[SWS\_Nm\_00310]** dEvery bit (PNC bit) of the PNC bit vector represents one Partial Network Cluster (PNC). If the PNC bit is set to 1 the Partial Network Cluster is requested. If the bit is set to 0 there is no request for this PNC.c*[\(RS\\_Nm\\_02517\)](#page-22-4)*

<span id="page-54-1"></span>**[SWS\_Nm\_00311]** dThe PNC bit vector filter algorithm shall compare (bitwise AND) the received PNC bit vector with the PN filter mask to detect if a relevant PNC is requested or not. Each PNC bit of the PN filter mask shall have the following

• 0: The PNC request is irrelevant for the ECU. The communication stack of the

• 1: The PNC request is relevant for the ECU. The communication stack of the

Note: If <Bus>NmAllNmMessagesKeepAwake> is enabled, ECU might still be kept

<span id="page-54-2"></span>**[SWS\_Nm\_00312]** dIf [Nm\\_PncBitVectorRxIndication](#page-95-4) is called, [NmPnEiraCal](#page-117-0)[cEnabled](#page-117-0) or [NmPnEraCalcEnabled](#page-130-0) is set to TRUE and at least one PNC bit is detected as relevant PNC request according to [\[SWS\\_Nm\\_00311\]](#page-54-1) in the given PNC bit vector, the OUT parameter RelevantPncRequestDetectedPtr shall be set to TRUE. Otherwise the value of RelevantPncRequestDetectedPtr shall be set to

Note: The value of RelevantPncRequestDetectedPtr is used by the caller **<Bus>Nm** to qualify if the received NMPDU shall be considered for further Rx Indi-

**Example:** The given PNC bit vector has a length of 2 bytes ([NmPncBitVector-](#page-129-0)

PNC bit vector

**Table 7.1: Example of PNC bit vector**

• [NmPnFilterMaskByteIndex](#page-132-2) = 0 with [NmPnFilterMaskByteValue](#page-132-3) = 0x01

• [NmPnFilterMaskByteIndex](#page-132-2) = 1 with [NmPnFilterMaskByteValue](#page-132-3) = 0x97

**Resulting in**

quest)

**PNC bit vector**

0x01 (Byte 0) 0x12 (NM PDU Byte 4) 0x00 (no relevant PNC re-

55 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Byte 0 Byte 1**

0x12 0x8E

For this example two [NmPnFilterMaskByte](#page-132-1)s would be defined, e.g

The filter algorithm actions and result would then be:

**Filter Mask Value (Byte) Compared to received**

ECU is not kept awake if this bit is set in a received PNC bit vector.

ECU is kept awake if this bit is set in a received PNC bit vector.

meaning:

cation handling.

[Length](#page-129-0)):

c*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_02527\)](#page-22-5)*

alive, even if no relevant PNC request was received.

FALSE.c*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_02527\)](#page-22-5)*

quest)

0x97 (Byte 1) 0x8E (NM PDU Byte 5) 0x86 (relevant PNC re-

**Table 7.2: Example PN Filter Algorithm**

As one byte contains relevant information, the value of the boolean parameter Rele-

<span id="page-55-5"></span>**[SWS\_Nm\_CONSTR\_00001]** dThe length of all configured [NmPnFilterMaskByte](#page-132-1)s shall have the same length (in bytes) as the [NmPncBitVectorLength](#page-129-0) of the corresponding NM-channel. A configuration tool shall reject a configuration as invalid (error), if the length of the configured [NmPnFilterMaskByte](#page-132-1)s differ from the configured [NmPncBitVectorLength](#page-129-0) of the corresponding NM-channel.c*[\(RS\\_Nm\\_02517,](#page-22-4)*

<span id="page-55-2"></span>**[SWS\_Nm\_00302]** dIf [NmPnEiraCalcEnabled](#page-117-0) is set to TRUE, then Nm shall provide the possibility to store external and internal requested PNCs combined over all NMchannels where [NmPnEnabled](#page-130-1) is set to TRUE. At initialization the values of all PNCs

• and a PNC bit vector is received via [Nm\\_PncBitVectorRxIndica](#page-95-4)[tion](#page-95-4)(<Nm-channel>, <PNC bit vector of external PNC requests>) or [Nm\\_ForwardSynchronizedPncShutdown](#page-95-5)(<NM-channel>, <PNC bit vec-

within EIRA shall be set to 0 (PNC released).c*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_02563\)](#page-23-3)*

• and the requested PNCs are set to 1 within the configured PN filter mask

then [Nm](#page-10-10) shall store the request information (value 1) for these PNCs as "PNC re-

• and a transmission of a PNC bit vector is indicated via [Nm\\_PncBitVec](#page-96-4)[torTxIndication](#page-96-4)(<NM-channel>, <buffer to provide the unfiltered PNC bit

• and no requests for a synchronized PNC shutdown are pending on the given

56 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-55-1"></span>**7.4.2.1 Aggregation of internal and external Partial Network Cluster**

vantPncRequestDetectedPtr is set to TRUE.

<span id="page-55-0"></span>**7.4.2 Aggregation of PNC requests**

• [NmPnEiraCalcEnabled](#page-117-0) is TRUE

quested".c*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_02563\)](#page-23-3)*

• [NmPnEiraCalcEnabled](#page-117-0) is set to TRUE

vector of aggregated internal PNC requests >)

tor PNCs indicated for a synchronized shutdown>)

• and PNCs are requested within this message (bits set to 1)

*[RS\\_Nm\\_02527\)](#page-22-5)*

<span id="page-55-3"></span>**[SWS\_Nm\_00313]** dIf

<span id="page-55-4"></span>**[SWS\_Nm\_00534]** dIf

NM-channel

• and PNCs are requested within the stored unfiltered PNC bit vector (bits set

• and the requested PNCs of the stored unfiltered PNC bit vector for internal

then [Nm](#page-10-10) shall store the request information (value 1) for these PNCs as "PNC re-

<span id="page-56-0"></span>**[SWS\_Nm\_00535]** dIf [NmPnEiraCalcEnabled](#page-117-0) is TRUE, [Nm\\_PncBitVec](#page-96-4)[torTxIndication](#page-96-4)(<NM-channel>, PncBitVectorPtr <buffer to provide the unfiltered PNC bit vector>) is called and no requests for synchronized PNC shutdown are pending on the given NM-channel, then Nm shall copy the unfiltered PNC bit vector for internal PNC requests of the given NM-channel to the buffer indicated by

• and requests for a synchronized PNC shutdown are pending on the given NM-

• and a transmission of a PNC bit vector is indicated via [Nm\\_PncBitVec](#page-96-4)[torTxIndication](#page-96-4)(<NM-channel>, <buffer to provide the PNC bit vector of

• and PNCs are requested for a synchronized PNC shutdown within the PNC bit

• and the aggregated synchronized PNC requests of the PNC bit vector are

then Nm shall store the request information (value 1) for these PNCs as "PNC re-

<span id="page-56-2"></span>**[SWS\_Nm\_00537]** dIf [NmPnEiraCalcEnabled](#page-117-0) is set to TRUE, [Nm\\_PncBitVec](#page-96-4)[torTxIndication](#page-96-4)(NetworkHandle <NM-channel>, PncBitVectorPtr <buffer to provide the aggregated synchronized PNC requests as bit vector>) is called and requests for synchronized PNC shutdown are pending on the given NM-channel, then Nm shall

• set all according bits to 1 that relate to a PNC requested for synchronized PNC

Note: The Nm module has to aggregate all PNCs which were indicated for a synchronized PNC shutdown and transfer the pncId's to a byte array (PNC bit vector).

57 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

PNC requests are set to 1 within the configured PN filter mask

quested".c*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_02563\)](#page-23-3)*

PncBitVectorPtr.c*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_02563\)](#page-23-3)*

the aggregated synchronized PNC requests >),

set to 1 within the configured PN filter mask,

set the buffer indicated by PncBitVectorPtr as follows :

quested".c*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_02563\)](#page-23-3)*

shutdown of the given NM-channel

• set all other bits to 0

c*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_02563\)](#page-23-3)*

• [NmPnEiraCalcEnabled](#page-117-0) is set to TRUE

to 1)

<span id="page-56-1"></span>**[SWS\_Nm\_00536]** dIf

channel

vector (bits set to 1)

Each bit (PNC bit) of the PNC bit vector represent a particular PNC. The byteIndex and bitindex within the PNC bit vector of PNC bit can be determined as

<span id="page-57-3"></span>**[SWS\_Nm\_00330]** dFor all configured NM-channel where [NmPartialNetworkSup](#page-122-1)[portEnabled](#page-122-1) is set TRUE, Nm shall provide the possibility to store external and internal requested PNCs combined over all NM-channels where [NmPnEnabled](#page-130-1) is set to TRUE. At initialization the values of all PNCs within EIRA shall be set to 0 (PNC

<span id="page-57-0"></span>**[SWS\_Nm\_00317]** dIf [Nm\\_UpdateIRA](#page-80-6)(<NM-channel>, <PncBitVector of aggregated internal PNC requests>) is called, the [Nm](#page-10-10) shall store the received unfilterred PncBitVector per given NM-channel. Therefore, the [Nm](#page-10-10) module shall copy the amount of bytes with respect of the configured length (see [NmPncBitVectorLength](#page-129-0)) of the given NM-

Note: [Nm](#page-10-10) stores unfilterred internal PNC requests in order to support the possibility of requesting a PNC on a specific channel even if the PNC is not assigned to the channel.

<span id="page-57-1"></span>**[SWS\_Nm\_00318]** dIf [NmPnEiraCalcEnabled](#page-117-0) is TRUE, then [Nm](#page-10-10) shall provide a possibility to monitor each relevant PNC in the context of Nm\_Mainfunction. The monitoring shall consider the PNC state, if the PNC is still externally or internally requested

Note: This means, only one timer is required to handle one PNC on multiple connected physical channels. For example: only 8 EIRA reset timers are required to handle the requests of a Gateway with 6 physical channels and 8 partial network clusters. This is possible because the switch of PNC related PDU-Groups is done global for the ECU

<span id="page-57-2"></span>**[SWS\_Nm\_00319]** dIf [NmPnEiraCalcEnabled](#page-117-0) is TRUE and every time a PNC is stored as "PNC requested" (see [\[SWS\\_Nm\\_00313\]](#page-55-3)), then the monitoring for this PNC shall be restarted with respect to [NmPnResetTime](#page-118-0) in the context of Nm\_Mainfunc-

Note: [NmPnResetTime](#page-118-0) has to be configured to a value greater than <Bus>NmMsgCycleTime. If [NmPnResetTime](#page-118-0) is configured to a value smaller than <Bus>NmMsgCycleTime and only one ECU requests the PNC, the request state toggles in the EIRA, because the request state reset before the requesting ECU is able to transmit the PNC

Note: [NmPnResetTime](#page-118-0) has to be configured to a value smaller than <Bus>NmTimeoutTime to avoid that the timer elapses after **<Bus>Nm** already changed to a state where it is expected that application communication is disabled (e.g. change to Prepare

58 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

on at least one of the relevant NM-channels.c*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_02563\)](#page-23-3)*

Channel.c*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_02563,](#page-23-3) [SRS\\_ModeMgm\\_09250\)](#page-37-1)*

follows:

• byteIndex = (PncId div 8)

• bitIndex = (PncId mod 8)

released).c*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_02562\)](#page-23-4)*

and independent of the physical channel.

tion.c*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_02563\)](#page-23-3)*

bit vector within the next NM message.

Bus Sleep (**UdpNm**, **CanNm**) or Bus Sleep (**FrNm**)).

<span id="page-58-1"></span>**[SWS\_Nm\_00320]** dIf [NmPnEiraCalcEnabled](#page-117-0) is TRUE and a PNC is not requested again within [NmPnResetTime](#page-118-0) the corresponding stored value for this PNC shall be set to PNC released (value 0) in the context of Nm\_Mainfunction.c*[\(RS\\_Nm\\_02517,](#page-22-4)*

<span id="page-58-2"></span>**[SWS\_Nm\_00321]** dIf [NmPnEiraCalcEnabled](#page-117-0) is TRUE and the stored value for a PNC is set to PNC requested or back to PNC released (see [\[SWS\\_Nm\\_00313\]](#page-55-3) and [\[SWS\\_Nm\\_00320\]](#page-58-1)), then [Nm](#page-10-10) shall forward the changed state of EIRA to [ComM](#page-10-3) by calling ComM\_Nm\_UpdateEIRA(<PncBitVector of EIRA>)).c*[\(RS\\_Nm\\_02517,](#page-22-4)*

Note: If a PN shutdown message is received (PNSR is set to 1), no special handling is needed, because the according PNC state machines need to stay in COMM\_PNC\_READY\_SLEEP. Only the ERA PDU is handled in a different way (see

<span id="page-58-3"></span>**[SWS\_Nm\_00322]** dIf [NmPnEraCalcEnabled](#page-130-0) is TRUE, then [Nm](#page-10-10) shall provide the possibility to store relevant external PNCs request per channel. At initialization the values

• and a PNC bit vector is received via Nm\_PncBitVectorRxIndication(<NM-

of all PNCs shall be set to 0 (PNC released).c*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_02564\)](#page-23-6)*

• and the requested PNCs are set to 1 within the configured PN filter mask

then [Nm](#page-10-10) shall store the PNC request information (value 1) for these PNCs as "PNC

<span id="page-58-5"></span>**[SWS\_Nm\_00324]** dIf [NmPnEraCalcEnabled](#page-130-0) is TRUE, then [Nm](#page-10-10) shall provide a possibility to monitor each relevant PNC per channel in the context of Nm\_Mainfunction. The monitoring shall consider the PNC state, if the PNC is still externally requested on

Note: This means, a separate timer is required to handle one PNC on multiple physical channels. For example: 48 ERA PNC reset timers are required to handle the external PNC requests of a PNC gateway with 6 physical channels and 8 partial network clusters. It is not possible to combine the PNC reset timer as it is possible for EIRA PNC timers, because the external PNC request mustn't be mirrored back to the bus / network from where the PNC request was received. Thus, it is required to detect the

59 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*[RS\\_Nm\\_02563\)](#page-23-3)*

[\[SWS\\_Nm\\_00305\]](#page-62-1))

<span id="page-58-4"></span>**[SWS\_Nm\_00323]** dIf

*[RS\\_Nm\\_02565,](#page-23-5) [SRS\\_ModeMgm\\_09250\)](#page-37-1)*

• [NmPnEraCalcEnabled](#page-130-0) is TRUE

<span id="page-58-0"></span>**7.4.2.2 Aggregation of external Partial Network Cluster**

channel>, <PncBitVector of external PNC requests>)

requested" per given channel.c*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_02564\)](#page-23-6)*

the corresponding NM-channels.c*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_02564\)](#page-23-6)*

physical channel that is the source of the PNC request.

• and PNCs are requested within this message (bits set to 1)

<span id="page-59-1"></span>**[SWS\_Nm\_00325]** dIf [NmPnEraCalcEnabled](#page-130-0) is TRUE, then every time a PNC is stored as "PNC requested" (see [\[SWS\\_Nm\\_00323\]](#page-58-4)), the monitoring for this PNC shall be restarted with respect to [NmPnResetTime](#page-118-0) in the context of Nm\_Mainfunction.c

Note: [NmPnResetTime](#page-118-0) has to be configured to a value greater than <Bus>NmMsgCycleTime. If [NmPnResetTime](#page-118-0) is configured to a value smaller than <Bus>NmMsgCycleTime and only one ECU requests the PNC, the request state toggles in the EIRA because the request state is rested before the requesting ECU is able to transmit the

Note: [NmPnResetTime](#page-118-0) has to be configured to a value smaller than <Bus>NmTimeoutTime to avoid that the timer elapses after **<Bus>Nm** already changed to a state where it is expected that application communication is disabled (e.g. change to Prepare

<span id="page-59-2"></span>**[SWS\_Nm\_00326]** dIf [NmPnEraCalcEnabled](#page-130-0) is TRUE and a PNC is not requested again within [NmPnResetTime](#page-118-0) the corresponding stored value for this PN shall be set

<span id="page-59-3"></span>**[SWS\_Nm\_00327]** dIf [NmPnEraCalcEnabled](#page-130-0) is TRUE and the stored value for a PNC is set to PNC requested or back to PNC released (see [\[SWS\\_Nm\\_00323\]](#page-58-4) and [\[SWS\\_Nm\\_00326\]](#page-59-2)), then [Nm](#page-10-10) shall forward the changed state of ERA of the affected NM-channel to [ComM](#page-10-3) by calling ComM\_Nm\_UpdateERA(<ComMChannel>, <PncBitVector of ERA>).c*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_02565,](#page-23-5) [SRS\\_ModeMgm\\_-](#page-37-1)*

<span id="page-59-6"></span>**[SWS\_Nm\_00331]** dIf [NmPnEiraCalcEnabled](#page-117-0) is TRUE and [NmPnEraCalcEn](#page-130-0)[abled](#page-130-0) is TRUE , the PNC status information has to be stored separately for both, the EIRA and ERA information (compare [\[SWS\\_Nm\\_00302\]](#page-55-2) and [\[SWS\\_Nm\\_00322\]](#page-58-3)).c

PNC reset timers for ERA and EIRA are handeled in the context of Nm\_Mainfunction. PNC reset timers are used for the monitoring of PNC requests. Based on the current available PNC requests and the current state of the corresponding PNC reset timers, particular actions have to be performed (e.g. re-start PNC timer, set requested PNC to

<span id="page-59-4"></span>**[SWS\_Nm\_00328]** dIf [NmPartialNetworkSupportEnabled](#page-122-1) is set to TRUE, then all PNC reset timers shall be stopped at initialization.c*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_-](#page-23-6)*

<span id="page-59-5"></span>**[SWS\_Nm\_00329]** dIf [NmPartialNetworkSupportEnabled](#page-122-1) is set to TRUE, then the evaluation of the PNC states in combination with PNC reset timers shall consider

60 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_02564\)](#page-23-6)*

*[09250\)](#page-37-1)*

*[\(RS\\_Nm\\_02517\)](#page-22-4)*

PNC released)

at least the following order:

• Update PNC reset timers

*[02564\)](#page-23-6)*

PNC bit vector within the next NM message.

Bus Sleep (**UdpNm**, **CanNm**) or Bus Sleep (**FrNm**)).

to PNC released (value 0).c*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_02564\)](#page-23-6)*

<span id="page-59-0"></span>**7.4.3 EIRA / ERA state and PNC reset timer handling**

• Perform actions based on the current state of PNC reset timer and PNC requests

The monitoring of PNC requests and the PNC reset timer handling is kept as implementation specific. The following section shows an example, how the EIRA / ERA evaluation and PNC reset timer could be handeled in the main function of [Nm](#page-10-10). This is descriped to support the understanding of the overall mechanism of the PNC handling

• if a PNC reset timer is started, the PNC reset timer is loaded with NmPnReset-

• a running PNC reset timer is decremented in each call of the main function, until

At initialization the PNC reset timers are in state "stopped" and the EIRA / ERA PNC bit vectors are set value '0' (PNC released). The PNC reset timers are started if a relevant PNC (PNC that pass the PN filter mask) is received where the value is set to '1' (e.g. [\[SWS\\_Nm\\_00325\]](#page-59-1)). In each main function all PNC timers are decremented as first step. Afterwards the current PNC requests are evaluated in combination with the state of the according PNC reset timer. Particiular actions are performed based on the evaluation result. As final step the EIRA / ERA PNC bit vectors are erased (set to '0'). This is needed to refresh the current state of PNC requests until the next main function call and to detect changes from PNC requested to PNC released and vice versa. (Please note: EIRA is always updated if a PNC bit vector with relevant PNC requests is received or if a PNC bit vector with relevant PNC requests is transmitted. ERA is always updated if a PNC bit vector with relevant PNC request of the according channel is received.) Based on this example EIRA and ERA is used to store a snapshot of PNC requests between 2 main function calls. In each main function call PNC requests conveyed from the EIRA / ERA storage to either PNC reset timer

[Table](#page-60-0) [7.3](#page-60-0) shows the evaluation details of the example. Column "EIRA / ERA PNC state" and "PNC reset timer state" is the input and column "Evalution result" is the output of

61 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-60-0"></span>the evaluation. The output describes which action has to be performed.

**EIRA / ERA PNC state) PNC reset timer state Evaluation result**

Example: The following example is based on the following assumptions:

• each PNC reset timer has 3 states(stopped, elasped, running)

**–** One ERA as PNC bit vector exists per channel

• Evaluate the PNC states

c*[\(RS\\_Nm\\_02517,](#page-22-4) [RS\\_Nm\\_02564\)](#page-23-6)*

in [Nm](#page-10-10).

Time

it reaches value '0'

and/or as change to [ComM](#page-10-3).

• PNC gateway functionality is enabled:

**–** One EIRA as PNC bit vector exist

state change

state change

state change

the main function)

set PNC reset timer state to "running" and inform [ComM](#page-10-3) regarding the PNC

set PNC reset timer state to "running" and inform [ComM](#page-10-3) regarding the PNC

"stopped" and inform [ComM](#page-10-3) regarding the PNC

time of the PNC reset timer was already decrement as very first action in

PNC requested Stopped Start PNC reset timer,

PNC requested Elapsed Restart PNC reset timer,

PNC requested Running Restart PNC reset timer

PNC released Elapsed Set PNC reset timer to

PNC released Running Do nothing (Please note:

**Table 7.3: Example for EIRA / ERA PNC state handling in combination with PNC reset**

The synchronized PNC shutdown is a functionality which is a cooperation of **ComM**, **Nm** and **<Bus>Nm** to ensure a synchronized PNC shutdown at almost the same point in time across the whole PN topology. A synchronized PNC shutdown is handled by ECUs in role of a top-level PNC coordinator or intermediate PNC coordinator and where the PNC gateway is enabled. If **ComM** of an ECU in the role of a toplevel PNC coordinator detects that a PNC is released, the **ComM** requests a synchronized PNC shutdown by calling [Nm\\_RequestSynchronizedPncShutdown](#page-80-7) per ComMChannel and ComMPnc. The Nm module store all requests and handle them in the context of the Nm\_Mainfunction. The Nm module indicate the affected **<Bus>Nms** regarding an activated PNC shutdown process. The **<Bus>Nms** call the Nm module to provide the aggregated requests for a synchronized PNC shutdown as PNC bit vector per given NM-channel. The **<Bus>Nms** use the provided PNC bit vector to assemble a NM-PDU as PN shutdown message and transmit this NM message on the according NM channel. If a PN shutdown message is received by an ECU in the role of an intermediate PNC coordinator, the **<Bus>Nm**s extract the PNC bit vector from the received PN shutdown message and forward the information by calling the callback function **Nm\_ForwardSynchronizedPncShutdown**. The callback function will immediately forward the indication to **ComM** by calling ComM\_Nm\_ForwardSynchronizedPncShutdown. **ComM** will immediately request a synchronized PNC shutdown of all actively PNC coordinated (coordinated by a PNC

62 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

PNC released Stopped Do nothing

<span id="page-61-0"></span>**7.4.4 Synchronized PNC shutdown functionality**

**timer state.**

gateway) ComMChannels. The requests for a synchronized PNC shutdown are forwarded to Nm module per NM-channel and handled in the same way as described in

If a PNC leaf node receives a top-level PNC coordinator Nm frame, then it will handle the frame as a usual NM message (update the local PNC bit vector and reset PN

<span id="page-62-0"></span>**[SWS\_Nm\_00533]** dIf [NmPartialNetworkSupportEnabled](#page-122-1) is set to TRUE, then PNC shutdown handling shall be considered as deactivated at initialization.c*[\(RS\\_Nm\\_-](#page-22-4)*

<span id="page-62-2"></span>**[SWS\_Nm\_00521]** dIf function [Nm\\_RequestSynchronizedPncShutdown](#page-80-7) is called, [NmSynchronizedPncShutdownEnabled](#page-123-0) is set to TRUE and [NmStandardBusType](#page-134-2) of the given NM-channel is set to a type other than [NM\\_BUSNM\\_LOCALNM](#page-134-3), the Nm module shall store the given PNC (PncId) per given NM-channel (NetworkHandle)

<span id="page-62-1"></span>**[SWS\_Nm\_00305]** dIf the reception of PN shutdown message via callback function [Nm\\_ForwardSynchronizedPncShutdown](#page-95-5) is indicated, then [Nm](#page-10-10) shall stop the ERA related monitoring of external PNC requests of the PNCs (see [\[SWS\\_Nm\\_00324\]](#page-58-5))) which are indicated for an PNC shutdown (PNC bit set to '1') in the given PNC bit vector, set the corresponding ERA bits to '0' in the ERA of the indicated NM-channel and forward the indication to [ComM](#page-10-3) with the corresponding ComMChannel by calling ComM\_Nm\_ForwardSynchronizedPncShutdown(<ComMChannel>,

• The PNC bit vector of a received PN shutdown message shall be used to release the PNCs for a synchronized shutdown. Explicitly clear the affected ERA bits of the indication NM-channel, stop the ERA monitoring for the indicated PNCs of the indicated NM-channel and pass the indication for a synchronized PNC shutdown to the [ComM](#page-10-3) module. The synchronized PNC shutdown has to be handled

as fast as possible. Therefore, the [ComM](#page-10-3) module is informed immediately.

• Stopping the ERA related monitoring should not result in a call of ComM\_UpdateERA. [ComM](#page-10-3) ensure a proper handling of the [ComM](#page-10-3) internal ERA bits within the context of ComM\_Nm\_ForwardSynchronizedPncShutdown. This should support an unambiguous handling of the PNC state machine for a syn-

<span id="page-62-4"></span>**[SWS\_Nm\_00525]** dIf [NmPnShutdownMessageRetransmissionDuration](#page-118-1) is configured and [Nm\\_RequestSynchronizedPncShutdown](#page-80-7) is called (refer to [\[SWS\\_Nm\\_00523\]](#page-62-3)), then the corresponding retransmission timer for PN shutdown messages shall be started with [NmPnShutdownMessageRetransmissionDura-](#page-118-1)

<span id="page-62-3"></span>**[SWS\_Nm\_00523]** dIf [NmSynchronizedPncShutdownEnabled](#page-123-0) is set to TRUE, requests for synchronized PNC shutdown are pending and PNC shutdown handling has

63 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

as a pending request for a synchronized PNC shutdown.c*[\(RS\\_Nm\\_02571\)](#page-23-7)*

the previous section.

*[02517,](#page-22-4) [RS\\_Nm\\_02571\)](#page-23-7)*

<PncBitVector>).c*[\(RS\\_Nm\\_02548\)](#page-23-8)*

chronized PNC shutdown

[tion](#page-118-1) on all affected NM-channels.c*[\(RS\\_Nm\\_02571\)](#page-23-7)*

reset time).

Note:

been deactived, then Nm shall activate the PNC shutdown handling by calling <Bus>

<span id="page-63-0"></span>**[SWS\_Nm\_00524]** dIf [NmSynchronizedPncShutdownEnabled](#page-123-0) is set to TRUE, no requests for synchronized PNC shutdown are pending, PNC shutdown handling has been activated, then Nm shall deactivate the PNC shutdown handling by calling <Bus>

<span id="page-63-1"></span>**[SWS\_Nm\_00527]** dIf [NmSynchronizedPncShutdownEnabled](#page-123-0) is set to TRUE, PNC shutdown handling has been activated (refer to [\[SWS\\_Nm\\_00523\]](#page-62-3)) and [Nm\\_-](#page-96-5) [PncBitVectorTxConfirmation](#page-96-5) is called with E\_OK, then the Nm module shall consider those PNC IDs, stored as pending request for a synchronized PNC shutdown of the given NM-channel, as completed which were indicated by the given PNC bit vector (PNC bit set '1') and remove them from storage. Additionally, if [NmPn-](#page-118-1)[ShutdownMessageRetransmissionDuration](#page-118-1) is configured, then the Nm module shall cancel the retransmission timer for PN shutdown messages of the affected NM-

• Nm has to ensure that new request for a synchronized PNC shutdown (indicated via [Nm\\_RequestSynchronizedPncShutdown](#page-80-7)) are not lost, during an ongoing

• The <Bus>Nm has to handle the re-transmission of the NM-PDU as PN shutdown message as long as [Nm\\_PncBitVectorTxConfirmation](#page-96-5) is called with **E\_NOT\_OK** or the re-transmission timer for PN shutdown messages is running.

<span id="page-63-2"></span>**[SWS\_Nm\_00529]** dIf [NmSynchronizedPncShutdownEnabled](#page-123-0) is set to TRUE and the Nm module has stored PNC IDs as pending request for a synchronized PNC shutdown, then Nm shall remove those PNC IDs from storage which are either externally

• Nm shall check on reception of an PNC bit vector via call of [Nm\\_-](#page-95-4) [PncBitVectorRxIndication](#page-95-4), if externally requested PNCs are received.

• Nm shall check on update of an PNC bit vector via call of [Nm\\_UpdateIRA](#page-80-6), if

<span id="page-63-3"></span>**[SWS\_Nm\_00530]** dIf [NmSynchronizedPncShutdownEnabled](#page-123-0) is set to TRUE, [NmPnShutdownMessageRetransmissionDuration](#page-118-1) is not configured, the corresponding <Bus>Nm module of this NM-channel has indicated transmission request via call of [Nm\\_PncBitVectorTxIndication](#page-96-4) and [Nm\\_PncBitVectorTxConfir](#page-96-5)[mation](#page-96-5) is called with result **E\_NOT\_OK** (transmission of the given PNC bit vector failed), then the Nm shall remove the PNC IDs stored as pending request for a synchronized PNC shutdown of the corresponding NM-channel and report the runtime error NM\_E\_TRANSMISSION\_OF\_PN\_SHUTDOWN\_MESSAGE\_FAILED to **DET**.c*[\(RS\\_-](#page-23-7)*

64 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

Nm\_ActivateTxPnShutdownMsg.c*[\(RS\\_Nm\\_02571\)](#page-23-7)*

Nm\_DeactivateTxPnShutdownMsg.c*[\(RS\\_Nm\\_02571\)](#page-23-7)*

channel.c*[\(RS\\_Nm\\_02571\)](#page-23-7)*

PNC shutdown process.

or internally requested again:

c*[\(RS\\_Nm\\_02571\)](#page-23-7)*

*[Nm\\_02571\)](#page-23-7)*

internal PNC requests are available .

Note:

<span id="page-64-2"></span>**[SWS\_Nm\_00532]** dIf [NmSynchronizedPncShutdownEnabled](#page-123-0) is set to TRUE and a retransmission timer for a PN shutdown message (see [NmP](#page-118-1)[nShutdownMessageRetransmissionDuration](#page-118-1)) expires, then Nm shall remove the pending request for a synchronized PNC shutdown of the corresponding NM-channel from the storage and report the runtime error NM\_E\_TRANSMISSION\_OF\_PN\_SHUTDOWN\_MESSAGE\_FAILED to **DET**.c*[\(RS\\_-](#page-23-7)*

Note: If a retransmission timer for PN shutdown messages is configured and the NM message was not transmitted successfully ([Nm\\_PncBitVectorTxConfirmation](#page-96-5) is called with result **E\_NOT\_OK**), then the duration of PNC shutdown process continue. In the worst case the PN shutdown process coincide with a post poned NM message transmitted with **<Bus>NmMsgCycleTime**. But in any case, if the capability to transmitted NM messages is not re-covered within the PN reset time (EIRA), the PNCs will shutdown not synchronized, which might lead to timeout errors on application level.

<span id="page-64-0"></span>**7.5 Prerequisites of bus specific Network Management modules**

This chapter gives an overview of the API calls that are used for the *Basic functionality*, the *NM Coordination functionality* and *synchronized PNC shutdown functionality* as well as information on the expected behavior of the **bus specific NM** for both function-

For specific requirements of the interfaces and the configuration parameters for en-

The **Nm** only acts as a forwarding layer between the **ComM** and the **bus specific NM**

All API calls made from the upper layer shall be forwarded to the corresponding API call of the lower layer. All callbacks of **Nm** invoked by the lower layer shall be forwarded

**Note:** This implies that the **bus specific NM** provides the corresponding functions <Bus>Nm\_NetworkRequest, <Bus>Nm\_NetworkRelease and <Bus>Nm\_-

65 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

The *Basic functionality* provides the following API calls to the ComM:

The *Basic functionality* forwards the following API callbacks to the **ComM**:

*[Nm\\_02571\)](#page-23-7)*

alities.

abling/disabling the API's, refer to chapter 8.

<span id="page-64-1"></span>**7.5.1 Prerequisites for basic functionality**

to the corresponding callback of the upper layer.

• [Nm\\_NetworkRequest](#page-76-3) - [\[SWS\\_Nm\\_00032\]](#page-76-1)

• [Nm\\_NetworkRelease](#page-77-4) - [\[SWS\\_Nm\\_00046\]](#page-77-1)

• [Nm\\_PassiveStartUp](#page-75-7) - [\[SWS\\_Nm\\_00031\]](#page-75-4)

for the *basic functionality*.

PassiveStartUp.

• [Nm\\_NetworkStartIndication](#page-89-6) - [\[SWS\\_Nm\\_00154\]](#page-89-3)

• [Nm\\_PrepareBusSleepMode](#page-91-4) - [\[SWS\\_Nm\\_00159\]](#page-91-2)

• [Nm\\_DisableCommunication](#page-78-4) - [\[SWS\\_Nm\\_00033\]](#page-78-3)

• [Nm\\_EnableCommunication](#page-79-5) - [\[SWS\\_Nm\\_00034\]](#page-79-2)

• [Nm\\_RepeatMessageRequest](#page-83-6) - [\[SWS\\_Nm\\_00038\]](#page-83-2)

• [Nm\\_GetLocalNodeIdentifier](#page-85-4) - [\[SWS\\_Nm\\_00040\]](#page-85-1)

• [Nm\\_CheckRemoteSleepIndication](#page-86-5) - [\[SWS\\_Nm\\_00042\]](#page-86-3)

• [Nm\\_GetNodeIdentifier](#page-84-3) - [\[SWS\\_Nm\\_00039\]](#page-84-1)

<span id="page-65-0"></span>**7.5.2 Prerequisites for NM Coordinator functionality**

• <Bus>Nm\_NetworkRequest - [\[SWS\\_Nm\\_00119\]](#page-101-4)

• <Bus>Nm\_NetworkRelease - [\[SWS\\_Nm\\_00119\]](#page-101-4)

• <Bus>Nm\_RequestBusSynchronization - [\[SWS\\_Nm\\_00166\]](#page-102-1)

• [Nm\\_SetUserData](#page-81-4) - [\[SWS\\_Nm\\_00035\]](#page-81-3)

• [Nm\\_GetUserData](#page-82-6) - [\[SWS\\_Nm\\_00036\]](#page-82-3)

• [Nm\\_GetPduData](#page-83-4) - [\[SWS\\_Nm\\_00037\]](#page-83-5)

• [Nm\\_GetState](#page-87-5) - [\[SWS\\_Nm\\_00043\]](#page-87-2)

SleepMode and ComM\_Nm\_PrepareBusSleepMode.

provided by the **bus specific NM**s.

upper layer:

functions.

**specific NM**:

**Note:** This implies that the **ComM** provides the corresponding callback functions ComM\_Nm\_NetworkStartIndication, ComM\_Nm\_NetworkMode, ComM\_Nm\_Bus-

The **Nm** provides a number of API calls to the upper layers that are not used by **ComM**. These are provided for OEM specific extensions of the NM stack and are not required by any AUTOSAR module. They shall be forwarded to the corresponding API calls

The *Basic functionality* provides the following API calls to any OEM extension of an

**Note:** This implies that the **bus specific NM** optionally provides the corresponding

The [coordination algorithm](#page-10-4) makes use of the following interfaces of the **bus**

66 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

• [Nm\\_NetworkMode](#page-90-6) - [\[SWS\\_Nm\\_00156\]](#page-90-2)

• [Nm\\_BusSleepMode](#page-90-7) - [\[SWS\\_Nm\\_00162\]](#page-90-4)

• <Bus>Nm\_CheckRemoteSleepIndication - [\[SWS\\_Nm\\_00166\]](#page-102-1)

*tionality* of the Nm module must provide the API <Bus>Nm\_NetworkRequest.

where the corresponding **<Bus>Nm** is configured as passive is invalid.

• [Nm\\_NetworkStartIndication](#page-89-6) - [\[SWS\\_Nm\\_00154\]](#page-89-3)

• [Nm\\_PrepareBusSleepMode](#page-91-4) - [\[SWS\\_Nm\\_00159\]](#page-91-2)

• [Nm\\_RemoteSleepIndication](#page-92-5) - [\[SWS\\_Nm\\_00192\]](#page-92-2)

• [Nm\\_SynchronizationPoint](#page-93-5) - [\[SWS\\_Nm\\_00194\]](#page-93-3)

API call <Bus>Nm\_CheckRemoteSleepIndication.

• [Nm\\_RemoteSleepCancellation](#page-92-6) - [\[SWS\\_Nm\\_00193\]](#page-92-4)

• [Nm\\_SynchronizeMode](#page-91-5) - [\[SWS\\_Nm\\_91002\]](#page-91-6)

implementation.

be invoked by the **bus specific NM**:

shutdown (see Chapter 7.3.3).

• [Nm\\_NetworkMode](#page-90-6) - [\[SWS\\_Nm\\_00156\]](#page-90-2)

• [Nm\\_BusSleepMode](#page-90-7) - [\[SWS\\_Nm\\_00162\]](#page-90-4)

tion.

**Note:** All NM networks configured to be part of a coordinated cluster of the *NM coordinator functionality* must have the corresponding Bus NM configured to be able to actively send out NM messages (e.g. CANNM\_PASSIVE\_MODE\_ENABLED = false). As a result of this configuration restriction, all **<Bus>Nm** used by the *coordinator func-*

**Note:** Any configuration where a network is part of a coordinated cluster of networks

**Note:** The <Bus>Nm\_RequestBusSynchronization is called by **Nm** immediately before <Bus>Nm\_NetworkRelease in order to allow non-synchronous networks to synchronize before the network is released. For some networks, this call has no meaning. The **bus specific NM** shall still provide this interface in order to support the generality of the *NM Coordinator functionality*, but can choose to provide an empty

**Rationale:** The <Bus>Nm\_CheckRemoteSleepIndication is never explicitly mentioned in the [coordination algorithm](#page-10-4). Its use is dependent on the implementa-

The [coordination algorithm](#page-10-4) requires that the following callbacks of the **Nm** can

**Note:** The [Nm\\_NetworkStartIndication](#page-89-6), [Nm\\_NetworkMode](#page-90-6), [Nm\\_BusSleep-](#page-90-7)[Mode](#page-90-7) and [Nm\\_PrepareBusSleepMode](#page-91-4) are used by the [coordination algo](#page-10-4)[rithm](#page-10-4) to keep track of the status of the different networks and to handle aborted

**Note:** The [Nm\\_RemoteSleepIndication](#page-92-5) and [Nm\\_RemoteSleepCancellation](#page-92-6) are used by the [coordination algorithm](#page-10-4) to determine when all conditions for initiating the [coordinated shutdown](#page-10-9) are met. The indication will be called by the **bus specific NM** when it detects that all other nodes on the network (except for itself) is ready to go to "bus-sleep mode". Some implementations will also make use of the

67 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Note:** A **bus specific NM** which is included in a coordination cluster must monitor its bus to identify when all other nodes on the network is ready to go to sleep. When this occurs, the **bus specific NM** shall call the callback [Nm\\_RemoteSleepIndication](#page-92-5) of

**Note:** After a **bus specific NM** which is included in a coordination cluster has signaled to **Nm** that all other nodes on the network is ready to go to sleep (See [\[SWS\\_Nm\\_00192\]](#page-92-2)), it must continue monitoring its bus to identify if any node starts requesting the network again, implying that the bus is no longer ready to go to sleep. When this occurs, the **bus specific NM** shall call the callback [Nm\\_RemoteSleepCan-](#page-92-6)

**Note:** The Remote Sleep Indication and Cancellation functionality is further specified

**Rationale:** The [Nm\\_SynchronizationPoint](#page-93-5) shall be called by the **bus specific NM** in order to inform the [coordination algorithm](#page-10-4) of a suitable point in time to initiate the [coordinated shutdown](#page-10-9). For cyclic networks this is typically at cycle boundaries. For non-cyclic networks this must be defined by other means. Each *NM Coordination Cluster* can be configured to make use of synchronization indications or not (See [\[SWS\\_Nm\\_00172\]](#page-42-0)), and if they are used, the coordination algorithm filters indications and only acts on indications from networks that are configured as synchro-

**Note:** Please note for implementation of <bus>Nm: Cyclic networks invoke the [Nm\\_-](#page-93-5) [SynchronizationPoint](#page-93-5) repeatedly when no other nodes request the network. The invocation is typically made at boundaries in the **bus specific NM** protocol when

It is assumed that any call to <Bus>Nm\_ReleaseNetwork made between two of these [Nm\\_SynchronizationPoint](#page-93-5) will be acted upon at the same point in time as the next

**Rationale:** The synchronization indication shall start when [Nm\\_RemoteSleepIndi](#page-92-5)[cation](#page-92-5) has been notified and continue until either the network has been released ( <Bus>Nm\_NetworkRelease) or the Nm\_RemoteSleepCanncellation is called.

**Note:**: For the use case of coordinating Flexray-channel A + B if there is no other Network inside the [NM Cluster](#page-10-8), hence,if an [NM Coordinator](#page-10-5) contains only one [NM Channel](#page-10-11), the [NmActiveCoordinator](#page-127-1) for this [NmChannelConfig](#page-127-2) needs to be set to TRUE and the [NmChannelSleepMaster](#page-127-0) needs be set to FALSE to allow the channel to coordinate itself . Note: The Value of "[NmSynchronizingNetwork](#page-131-0)" is only relevant if this network is in the same coordination cluster with other networks.

68 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Nm**. (See [\[SWS\\_Nm\\_00192\]](#page-92-2)).

in the respective bus specific NM.

changes in the [NM](#page-10-1) voting will occur.

[Nm\\_SynchronizationPoint](#page-93-5) would have been invoked.

nizing networks.

[cellation](#page-92-6) of **Nm**. (See [\[SWS\\_Nm\\_00193\]](#page-92-4)).

<span id="page-68-0"></span>**7.5.3 Prerequisites of Partial Network functionality**

Nm can be invoked by the bus specific NM:

• [Nm\\_PncBitVectorRxIndication](#page-95-4)

• [Nm\\_PncBitVectorTxIndication](#page-96-4)

[\[SWS\\_Nm\\_00166\]](#page-102-1)[\[SWS\\_Nm\\_00521\]](#page-62-2)

the Nm can be invoked by the bus specific NM:

NMs are derived from these parameters.

by the ComM:

• [Nm\\_UpdateIRA](#page-80-6)

the bus specific NM:

by the ComM:

<span id="page-68-1"></span>**7.5.3.1 Prerequisite for aggregation of PNC requests**

The aggregation of PNC requests, requires that the following callback function of the

The aggregation of PNC requests functionality provides the following API, to be called

The synchronized PNC shutdown functionality makes use of the following interface of

The synchronized PNC shutdown functionality requires that the following callback of

The synchronized PNC shutdown functionality provides the following API, to be called

The **Nm**'s configuration contains parameters that regulate support of optional features found in the **bus specific NM**s. Since **Nm** is only a pass-through interface layer regarding features that are not used by the *NM Coordinator functionality*, enabling these in **Nm**'s configuration will in many cases only enable the pass-through of the controlling

Many of the parameters defined for NM are used only as a source for global configuration of all bus specific NM modules. Corresponding parameters of the bus specific

69 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

• <Bus>Nm\_RequestSynchronizedPncShutdown -

<span id="page-68-2"></span>**7.5.3.2 Prerequisites for synchronized PNC shutdown functionality**

• [Nm\\_ForwardSynchronizedPncShutdown](#page-95-5) - [\[SWS\\_Nm\\_91007\]](#page-80-3)

• [Nm\\_RequestSynchronizedPncShutdown](#page-80-7) - [\[SWS\\_Nm\\_91005\]](#page-80-4)

<span id="page-68-3"></span>**7.5.4 Configuration of global parameters for bus specific networks**

API functions and the callback indications from the bus specific layers.

**[SWS\_Nm\_00483]** dIf BusNmType is NM\_BUSNM\_LOCALNM and **ComM** requests Nm\_- PassiveStartUp() or Nm\_NetworkRequest() then **Nm** shall inform **ComM** about

Rationale : Buses of type NM\_LOCAL\_NM which are coordinated do not have a network management message but are synchronized e.g. by a master - slave concept like LIN). These Bus-Types are always directly started on request by **ComM** but the shutdown

In its role as central module dealing with different network types the Nm interaction spans across partitions in case the Com-Stack is distributed and so shall provide required multi-core features to ensure a clean architecture and keep the network depen-

<span id="page-69-6"></span>**[SWS\_Nm\_00484]** dThe Nm module shall apply appropriate mechanisms to allow calls of its APIs from other partitions than its main function, e.g. by providing a Nm satellite.c

<span id="page-69-7"></span>**[SWS\_Nm\_00485]** dNm shall interact with <Bus>Nm (i.e. call <Bus>Nm APIs) only in the partition, where the respective <Bus>Nm module is assigned to.c*[\(SRS\\_BSW\\_-](#page-36-0)*

<span id="page-69-8"></span>**[SWS\_Nm\_00486]** dThe Nm kernel shall be assigned to the same partition as ComM kernel in order to keep the interaction between these two modules on an intra-partition

**Note:** Even though the basic software (and the Com-Stack in particular) is distributed across several partitions, ComM [\[10\]](#page-12-12) and Nm Masters should reside in the same partition in order to keep mode interfaces between the two modules simple (for further information see chapter Master/Satellite-approach in [\[11,](#page-12-13) Guide to BSW Distribution]).

<span id="page-69-4"></span>**[SWS\_Nm\_00252]** dIf the <bus>Nm calls [Nm\\_CarWakeUpIndication](#page-100-6) and [NmCar-](#page-120-0)[WakeUpCallout](#page-120-0) is defined, the NM Interface shall call the callout function defined by [NmCarWakeUpCallout](#page-120-0) with nmNetworkHandle as parameter.c*[\(RS\\_Nm\\_02503\)](#page-21-2)*

<span id="page-69-5"></span>**[SWS\_Nm\_00285]** dIf the <bus>Nm calls [Nm\\_CarWakeUpIndication](#page-100-6) and [Nm-](#page-120-0)[CarWakeUpCallout](#page-120-0) is not defined, the NM Interface shall call the function

70 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-69-0"></span>**7.6 NM\_BUSNM\_LOCALNM**

will be done by coordinator algorithm.c*()*

<span id="page-69-1"></span>**7.7 Multicore Distribution**

*[\(SRS\\_BSW\\_00459\)](#page-36-0)*

basis.c*[\(SRS\\_BSW\\_00459\)](#page-36-0)*

<span id="page-69-2"></span>**7.8 Additional Functionality**

<span id="page-69-3"></span>**7.8.1 Nm\_CarWakeUpIndication**

*[00459\)](#page-36-0)*

start of network by calling ComM\_Nm\_NetworkMode().

dent clusters free of multi-partition (multi-core) addons.

(transition from BusSleepMode)

(transition from RepeatMessage)

(transition from ReadySleep)

(transition from ReadySleep)

(transition from NormalOperation)

(transition from

PrepareBusSleepMode)

BswM\_Nm\_CarWakeUpIndication with nmNetworkHandle as parameter.c*[\(RS\\_Nm\\_-](#page-21-2)*

**Note:** The application, called by [NmCarWakeUpCallout](#page-120-0), is responsible to manage the Car Wake Up (CWU) request and distribute the Request to other Nm channels by setting the CWU bit in its own Nm message. This application drops the CWU request

**Note:** The callout is declared as specified within SWS\_BSW\_00039 and

<span id="page-70-1"></span>**[SWS\_Nm\_00249]** dIf [NmStateReportEnabled](#page-130-2) is set to TRUE and [NmStateRe](#page-131-1)[portSignalRef](#page-131-1) is configured, when one of the state transitions mentioned in Table [7.4](#page-70-3) occur, [Nm\\_StateChangeNotification](#page-98-5) shall call Com\_SendSignal(uint8, Com\_SignalIdType, const void\*) for the signal referenced by [NmStateRe-](#page-131-1)

**Note:** The transmitted signal has to be at least a 6 bit signal in Com that should be

<span id="page-70-2"></span>**[SWS\_Nm\_00487]** dWhen [Nm\\_StateChangeNotification](#page-98-5) is called to report a change of the Nm state, Nm shall call BswM\_Nm\_StateChangeNotification()

0 1 NM\_RM\_BSM NM in state RepeatMessage

1 2 NM\_RM\_PBSM NM in state RepeatMessage

2 4 NM\_NO\_RM NM in state NormalOperation

3 8 NM\_NO\_RS NM in state NormalOperation

4 16 NM\_RM\_RS NM in state RepeatMessage

5 32 NM\_RM\_NO NM in state RepeatMessage

**Table 7.4: Network Management States**

**[SWS\_Nm\_00501]** dIf [NmDynamicPncToChannelMappingEnabled](#page-128-1) is set to TRUE and [Nm\\_StateChangeNotification](#page-98-5) is called, then ComM\_Nm\_RepeatMessageLeftIndication() shall be called when [nmPre](#page-98-6)[viousState](#page-98-6) is set to [NM\\_STATE\\_REPEAT\\_MESSAGE](#page-74-4) and [nmCurrentState](#page-98-7) is

71 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

[portSignalRef](#page-131-1) with the value according to Table [7.4](#page-70-3)c*[\(RS\\_Nm\\_00051\)](#page-19-4)*

**Bit Value Name Description**

if the request is not repeated within a specific time.

<span id="page-70-3"></span>with the reported current state.c*[\(RS\\_Nm\\_00051\)](#page-19-4)*

different from [NM\\_STATE\\_REPEAT\\_MESSAGE](#page-74-4).c*()*

<span id="page-70-0"></span>**7.8.2 Nm\_StateChangeNotification**

*[02503\)](#page-21-2)*

SWS\_BSW\_00135.

part of the NM message.

NM\_E\_INVALID\_CHANNEL 0x01

NM\_E\_TRANSMISSION\_OF\_PN\_SHUTDOWN\_

Section 7.2 "Error Handling" of the document [\[2,](#page-12-4) SWS\_BSW General] describes the error handling of the Basic Software in detail. Above all, it constitutes a classification

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value* API service used without Nm interface initialization NM\_E\_UNINIT 0x00

API service called with a NULL pointer NM\_E\_PARAM\_POINTER 0x02

c*[\(SRS\\_BSW\\_00327,](#page-27-1) [SRS\\_BSW\\_00337,](#page-28-2) [SRS\\_BSW\\_00385,](#page-30-1) [SRS\\_BSW\\_00386\)](#page-30-2)*

*Type of error Related error code Error value*

MESSAGE\_FAILED

72 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

scheme consisting of five error types which may occur in BSW modules.

<span id="page-71-0"></span>**7.9 Error classification**

the respective subsections below.

API Service called with wrong parameter but not

Retransmission timer for a PN shutdown message has expired, because a PN shutdown message could not be transmitted on the network within the

configured duration of re-transmission.

<span id="page-71-3"></span>**7.9.3 Transient Faults**

There are no transient faults.

<span id="page-71-4"></span>**7.9.4 Production Errors**

There are no production errors.

<span id="page-71-1"></span>**7.9.1 Development Errors**

<span id="page-71-5"></span>**[SWS\_Nm\_00232]** d

<span id="page-71-2"></span>**7.9.2 Runtime Errors**

**[SWS\_Nm\_91011]** d

c*()*

with NULL-pointer

AUTOSAR CP R22-11

0x10

73 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-72-0"></span>**7.9.5 Extended Production Errors**

There are no extended production errors.

<span id="page-73-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed.

ComStack\_Types.h PNCHandleType

Std\_Types.h Std\_VersionInfoType

<span id="page-73-9"></span>NM\_MODE\_BUS\_SLEEP – Bus-Sleep Mode

NM\_MODE\_NETWORK – Network Mode

<span id="page-73-8"></span>NM\_STATE\_BUS\_SLEEP 0x01 Bus-Sleep State 5

74 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

– Prepare-Bus Sleep Mode

– Synchronize Mode

*Module Header File Imported Type* Com Com.h Com\_SignalIdType ComStack\_Types ComStack\_Types.h NetworkHandleType

Std Std\_Types.h Std\_ReturnType

NM\_MODE\_PREPARE\_

*Description* Operational modes of the network management.

*Range* NM\_STATE\_UNINIT 0x00 Uninitialized State

BUS\_SLEEP

NM\_MODE\_ SYNCHRONIZE

<span id="page-73-1"></span>**8.1 Imported types**

<span id="page-73-7"></span>**[SWS\_Nm\_00117]** d

c*[\(SRS\\_BSW\\_00301\)](#page-26-0)*

<span id="page-73-2"></span>**8.2 Type definitions**

*Name* Nm\_ModeType *Kind* Enumeration

*Available via* NmStack\_types.h

<span id="page-73-3"></span>**8.2.1 Nm\_ModeType**

<span id="page-73-5"></span>**[SWS\_Nm\_00274]** d

c*[\(RS\\_Nm\\_00044\)](#page-19-1)*

<span id="page-73-4"></span>**8.2.2 Nm\_StateType**

<span id="page-73-6"></span>**[SWS\_Nm\_00275]** d

*Name* Nm\_StateType *Kind* Enumeration

*Range*

4

NM\_STATE\_OFFLINE 0x07 Offline State

NM\_BUSNM\_CANNM – CAN NM type NM\_BUSNM\_FRNM – FR NM type NM\_BUSNM\_UDPNM – UDP NM type NM\_BUSNM\_GENERICNM – Generic NM type

NM\_BUSNM\_LOCALNM – Local NM Type

75 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

0x02 Prepare-Bus State

0x03 Ready Sleep State

0x04 Normal Operation State

0x05 Repeat Message State

0x06 Synchronize State

NM\_BUSNM\_UNDEF – NM type undefined; it shall be defined as FFh NM\_BUSNM\_J1939NM – SAE J1939 NM type (address claiming)

NM\_STATE\_PREPARE\_

NM\_STATE\_READY\_

NM\_STATE\_NORMAL\_

NM\_STATE\_REPEAT\_

*Description* States of the network management state machine.

c*[\(RS\\_Nm\\_00044,](#page-19-1) [RS\\_Nm\\_00154,](#page-21-0) [RS\\_Nm\\_02515\)](#page-22-2)*

<span id="page-74-5"></span>implementation specific *Type* –

*Comment* – *Description* Configuration data structure of the Nm module.

BUS\_SLEEP

OPERATION

<span id="page-74-4"></span>MESSAGE

*Available via* NmStack\_types.h

*Name* Nm\_BusNmType *Kind* Enumeration

*Description* BusNm Type *Available via* NmStack\_types.h

<span id="page-74-1"></span>**8.2.4 Nm\_ConfigType**

*Available via* Nm.h

c*[\(SRS\\_BSW\\_00414\)](#page-33-1)*

*Name* Nm\_ConfigType *Kind* Structure

<span id="page-74-3"></span>**[SWS\_Nm\_00282]** d

*Elements*

c*[\(RS\\_Nm\\_00050\)](#page-19-5)*

<span id="page-74-0"></span>**8.2.3 Nm\_BusNmType**

<span id="page-74-2"></span>**[SWS\_Nm\_00276]** d

*Range*

NM\_STATE\_ SYNCHRONIZE

SLEEP

<span id="page-75-0"></span>**8.3 Function definitions**

<span id="page-75-2"></span>**8.3.1.1 Nm\_Init**

<span id="page-75-5"></span>**[SWS\_Nm\_00030]** d

*Service Name* Nm\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

of the respective bus interface.

<span id="page-75-3"></span>**8.3.1.2 Nm\_PassiveStartUp**

*Service Name* Nm\_PassiveStartUp

)

*Syntax* Std\_ReturnType Nm\_PassiveStartUp (

<span id="page-75-7"></span>NetworkHandleType NetworkHandle

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

be set NULL\_PTR value.

<span id="page-75-4"></span>**[SWS\_Nm\_00031]** d

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Sync/Async* Asynchronous

*[SRS\\_BSW\\_00414\)](#page-33-1)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Nm\_Init (

)

*Description* Initializes the NM Interface.

NULL\_PTR value.c*[\(SRS\\_BSW\\_00414\)](#page-33-1)*

<span id="page-75-1"></span>**8.3.1 Standard services provided by NM Interface**

<span id="page-75-8"></span>[const Nm\\_ConfigType\\*](#page-74-5) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

c*[\(SRS\\_BSW\\_00101,](#page-24-0) [SRS\\_BSW\\_00344,](#page-28-3) [SRS\\_BSW\\_00358,](#page-29-2) [SRS\\_BSW\\_00405,](#page-32-0)*

**Note:** Caveats of [Nm\\_Init](#page-75-8): This service function has to be called after the initialization

<span id="page-75-6"></span>**[SWS\_Nm\_00283]** dThe Configuration pointer ConfigPtr shall always have a

**Note:** The Configuration pointer ConfigPtr is currently not used and shall therefore

<span id="page-75-9"></span>5

76 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

E\_NOT\_OK: Passive start of network management has failed

E\_NOT\_OK: Requesting of bus communication has failed NetworkHandle does not exist (development only) Module not yet initialized (development only)

called if channel is configured as CAN) function in case NmBusType is not set to NM\_BUSNM\_

NetworkHandle does not exist (development only) Module not yet initialized (development only)

NM\_BUSNM\_LOCALNM (e.g. CanNm\_PassiveStartUp function is called for NM\_BUSNM\_

4

*Description* This function calls the <Bus>Nm\_PassiveStartUp function in case NmBusType is not set to

c*[\(RS\\_Nm\\_00046,](#page-19-6) [RS\\_Nm\\_00051,](#page-19-4) [RS\\_Nm\\_00151,](#page-20-3) [RS\\_Nm\\_02513,](#page-22-0) [RS\\_Nm\\_02536\)](#page-23-2)*

**Note:** Caveats of [Nm\\_PassiveStartUp](#page-75-7): The **<Bus>Nm** and the **Nm** itself are initial-

<span id="page-76-2"></span>**[SWS\_Nm\_00488]** dIf the pre-processor switch [NmDevErrorDetect](#page-117-1) is set to TRUE, the function [Nm\\_PassiveStartUp](#page-75-7) shall raise the error NM\_E\_INVALID\_CHANNEL if the parameter [NetworkHandle](#page-75-9) is not a configured network handle.c*[\(SRS\\_BSW\\_-](#page-27-2)*

*Parameters (out)* None

*Available via* Nm.h

ized correctly.

*Return value* Std\_ReturnType E\_OK: No error

CANNM).

*[00323,](#page-27-2) [SRS\\_BSW\\_00369,](#page-29-3) [SRS\\_BSW\\_00386\)](#page-30-2)*

*Syntax* Std\_ReturnType Nm\_NetworkRequest (

*Return value* Std\_ReturnType E\_OK: No error

LOCALNM.

<span id="page-76-3"></span>NetworkHandleType NetworkHandle

*Description* This function calls the <Bus>Nm\_NetworkRequest (e.g. CanNm\_NetworkRequest function is

c*[\(RS\\_Nm\\_00046,](#page-19-6) [RS\\_Nm\\_00047,](#page-19-3) [RS\\_Nm\\_00051,](#page-19-4) [RS\\_Nm\\_02513,](#page-22-0) [RS\\_Nm\\_00151\)](#page-20-3)*

**Note:** Caveats of [Nm\\_NetworkRequest](#page-76-3): The **<Bus>Nm** and the **Nm** itself are initial-

**[SWS\_Nm\_00130]** dIf [Nm\\_NetworkRequest](#page-76-3) is called with a network handle where NmPassiveModeEnabled is set to TRUE it shall not execute any functionality and

77 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

<span id="page-76-0"></span>**8.3.1.3 Nm\_NetworkRequest**

*Service Name* Nm\_NetworkRequest

<span id="page-76-4"></span>)

<span id="page-76-1"></span>**[SWS\_Nm\_00032]** d

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* Nm.h

ized correctly.

*Sync/Async* Asynchronous

E\_NOT\_OK: Releasing of bus communication has failed NetworkHandle does not exist (development only) Module not yet initialized (development only)

not set to NM\_BUSNM\_LOCALNM (e.g. CanNm\_NetworkRelease function is called if channel

return with E\_NOT\_OK. If NmDevErrorDetect is set to TRUE then it shall raise the

<span id="page-77-2"></span>**[SWS\_Nm\_00489]** dIf the pre-processor switch [NmDevErrorDetect](#page-117-1) is set to TRUE, the function [Nm\\_NetworkRequest](#page-76-3) shall raise the error NM\_E\_INVALID\_CHANNEL if the parameter [NetworkHandle](#page-76-4) is not a configured network handle.c*[\(SRS\\_BSW\\_-](#page-27-2)*

error NM\_E\_INVALID\_CHANNEL in this case.c*()*

*[00323,](#page-27-2) [SRS\\_BSW\\_00369,](#page-29-3) [SRS\\_BSW\\_00386\)](#page-30-2)*

*Syntax* Std\_ReturnType Nm\_NetworkRelease (

*Return value* Std\_ReturnType E\_OK: No error

is configured as CAN).

c*[\(RS\\_Nm\\_00047,](#page-19-3) [RS\\_Nm\\_00048,](#page-19-7) [RS\\_Nm\\_00051\)](#page-19-4)*

error NM\_E\_INVALID\_CHANNEL in this case.c*()*

*[00323,](#page-27-2) [SRS\\_BSW\\_00369,](#page-29-3) [SRS\\_BSW\\_00386\)](#page-30-2)*

<span id="page-77-4"></span>NetworkHandleType NetworkHandle

*Description* This function calls the <Bus>Nm\_NetworkRelease bus specific function in case NmBusType is

**Note:** Caveats of [Nm\\_NetworkRelease](#page-77-4): The **<Bus>Nm** and the **Nm** itself are initial-

**[SWS\_Nm\_00132]** dIf [Nm\\_NetworkRelease](#page-77-4) is called with a network handle where NmPassiveModeEnabled is set to TRUE it shall not execute any functionality and return with E\_NOT\_OK. If [NmDevErrorDetect](#page-117-1) is set to TRUE then it shall raise the

<span id="page-77-3"></span>**[SWS\_Nm\_00490]** dIf the pre-processor switch [NmDevErrorDetect](#page-117-1) is set to TRUE, the function [Nm\\_NetworkRelease](#page-77-4) shall raise the error NM\_E\_INVALID\_CHANNEL if the parameter [NetworkHandle](#page-77-5) is not a configured network handle.c*[\(SRS\\_BSW\\_-](#page-27-2)*

78 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

<span id="page-77-0"></span>**8.3.1.4 Nm\_NetworkRelease**

*Service Name* Nm\_NetworkRelease

<span id="page-77-5"></span>)

<span id="page-77-1"></span>**[SWS\_Nm\_00046]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* Nm.h

ized correctly.

*Sync/Async* Asynchronous

E\_NOT\_OK: Disabling of NM PDU transmission ability has failed.

NetworkHandle does not exist (development only) Module not yet initialized (development only)

shall be called in case NmBusType is not set to NM\_BUSNM\_LOCALNM (e.g. CanNm\_Disable

<span id="page-78-0"></span>**8.3.2 Communication control services provided by NM Interface**

cation Manager (**DCM**) to control the transmission of NM Messages.

<span id="page-78-1"></span>**8.3.2.1 Nm\_DisableCommunication**

*Service Name* Nm\_DisableCommunication

<span id="page-78-5"></span>)

*Syntax* Std\_ReturnType Nm\_DisableCommunication (

*Return value* Std\_ReturnType E\_OK: No error

the error NM\_E\_INVALID\_CHANNEL in this case.c*()*

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

<span id="page-78-4"></span>NetworkHandleType NetworkHandle

*Description* Disables the NM PDU transmission ability. For that purpose <Bus>Nm\_DisableCommunication

Communication function is called if channel is configured as CAN).

**Note:** Caveats of [Nm\\_DisableCommunication](#page-78-4): The **<Bus>Nm** and the **Nm** itself

<span id="page-78-2"></span>**[SWS\_Nm\_00134]** dConfiguration of [Nm\\_DisableCommunication](#page-78-4): This function is

**[SWS\_Nm\_00286]** dIf [Nm\\_DisableCommunication](#page-78-4) is called with a network handle where NmPassiveModeEnabled is set to TRUE it shall not execute any functionality and return with E\_NOT\_OK. If [NmDevErrorDetect](#page-117-1) is set to TRUE then it shall raise

79 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

only available if [NmComControlEnabled](#page-120-1) is set to TRUE.c*[\(RS\\_Nm\\_00150\)](#page-20-0)*

<span id="page-78-3"></span>**[SWS\_Nm\_00033]** d

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* Nm.h

are initialized correctly.

c*[\(RS\\_Nm\\_02513,](#page-22-0) [RS\\_Nm\\_02512\)](#page-22-6)*

*Sync/Async* Asynchronous

The following services are provided by NM Interface to allow the Diagnostic Communi-

**Note:** To run the [coordination algorithm](#page-10-4) correctly, it has to be ensured that NM PDU transmission ability is enabled before the ECU is shut down. If <Bus>Nm\_- NetworkRelease is called while NM PDU transmission ability is disabled, the ECU will shut down after NM PDU transmission ability has been re-enabled again. Therefore the ECU can also shut down in case of race conditions (e.g. diagnostic session left shortly before enabling communication) or a wrong usage of communication control.

E\_NOT\_OK: Enabling of NM PDU transmission ability has failed.

NetworkHandle does not exist (development only) Module not yet initialized (development only)

shall be called in case NmBusType is not set to NM\_BUSNM\_LOCALNM. (e.g. CanNm\_Enable

<span id="page-79-3"></span>**[SWS\_Nm\_00491]** dIf the pre-processor switch [NmDevErrorDetect](#page-117-1) is set to TRUE, the function [Nm\\_DisableCommunication](#page-78-4) shall raise the error NM\_E\_INVALID\_- CHANNEL if the parameter [NetworkHandle](#page-78-5) is not a configured network handle.c

*[\(SRS\\_BSW\\_00323,](#page-27-2) [SRS\\_BSW\\_00369,](#page-29-3) [SRS\\_BSW\\_00386\)](#page-30-2)*

*Syntax* Std\_ReturnType Nm\_EnableCommunication (

*Return value* Std\_ReturnType E\_OK: No error

the error NM\_E\_INVALID\_CHANNEL in this case.c*()*

*[\(SRS\\_BSW\\_00323,](#page-27-2) [SRS\\_BSW\\_00369,](#page-29-3) [SRS\\_BSW\\_00386\)](#page-30-2)*

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

<span id="page-79-5"></span>NetworkHandleType NetworkHandle

*Description* Enables the NM PDU transmission ability. For that purpose <Bus>Nm\_EnableCommunication

Communication function is called if channel is configured as CAN).

**Note:** Caveats of [Nm\\_EnableCommunication](#page-79-5): The **<Bus>Nm** and the **Nm** itself are

<span id="page-79-1"></span>**[SWS\_Nm\_00136]** dConfiguration of [Nm\\_EnableCommunication](#page-79-5): This function is

**[SWS\_Nm\_00287]** dIf [Nm\\_EnableCommunication](#page-79-5) is called with a network handle where NmPassiveModeEnabled is set to TRUE it shall not execute any functionality and return with E\_NOT\_OK. If [NmDevErrorDetect](#page-117-1) is set to TRUE then it shall raise

<span id="page-79-4"></span>**[SWS\_Nm\_00492]** dIf the pre-processor switch [NmDevErrorDetect](#page-117-1) is set to TRUE, the function [Nm\\_EnableCommunication](#page-79-5) shall raise the error NM\_E\_INVALID\_- CHANNEL if the parameter [NetworkHandle](#page-79-6) is not a configured network handle.c

80 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

only available if [NmComControlEnabled](#page-120-1) is set to TRUE.c*[\(RS\\_Nm\\_00150\)](#page-20-0)*

<span id="page-79-0"></span>**8.3.2.2 Nm\_EnableCommunication**

*Service Name* Nm\_EnableCommunication

<span id="page-79-6"></span>)

<span id="page-79-2"></span>**[SWS\_Nm\_00034]** d

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* Nm.h

c*[\(RS\\_Nm\\_02512\)](#page-22-6)*

initialized correctly.

*Sync/Async* Asynchronous

<span id="page-80-0"></span>**8.3.3 Partial Network services provided by NM Interface**

*Syntax* Std\_ReturnType Nm\_RequestSynchronizedPncShutdown (

PNCHandleType PncId

*Reentrancy* Non Reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

NetworkHandleType NetworkHandle,

<span id="page-80-8"></span>PncId Identification of the Pnc which is requested for a synchronized

PncId per given NM-Channel. The handling of the synchronized PNC shutdown process is

The function call is only valid if NmStandardBusType is not set to NM\_BUSNM\_LOCALNM as a

failed, e.g.

<Bus>Nm like CanNm is needed to transmit the PNC shutdown requests.

*Description* This function store the request for a synchronized PNC shutdown of a particular PNC given by

<span id="page-80-5"></span>**[SWS\_Nm\_00508]** dIf the pre-processor switch [NmDevErrorDetect](#page-117-1) is set to TRUE, the function [Nm\\_RequestSynchronizedPncShutdown](#page-80-7) shall raise the error NM\_E\_- INVALID\_CHANNEL if the parameter [NetworkHandle](#page-80-8) is not a configured network

mainly done in the context of the Nm\_Mainfunction.

handle.c*[\(SRS\\_BSW\\_00323,](#page-27-2) [SRS\\_BSW\\_00369,](#page-29-3) [SRS\\_BSW\\_00386\)](#page-30-2)*

<span id="page-80-6"></span>NetworkHandleType NetworkHandle, const uint8\* PncBitVectorPtr

5

81 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*Reentrancy* Non Reentrant for the same NetworkHandle, reentrant otherwise

<span id="page-80-7"></span>shutdown across the PNC network topology

E\_NOT\_OK: Request for a synchronized PNC shutdown has

NetworkHandle does not exist (development only) Module not yet initialized (development only)

<span id="page-80-1"></span>**8.3.3.1 Nm\_RequestSynchronizedPncShutdown**

*Service Name* Nm\_RequestSynchronizedPncShutdown

*Return value* Std\_ReturnType E\_OK: No error

)

<span id="page-80-4"></span>**[SWS\_Nm\_91005]** d

*Service ID [hex]* 0x24

*Parameters (inout)* None *Parameters (out)* None

*Available via* Nm.h

<span id="page-80-2"></span>**8.3.3.2 Nm\_UpdateIRA**

*Service ID [hex]* 0x26

*Sync/Async* Synchronous

*Service Name* Nm\_UpdateIRA

*Syntax* void Nm\_UpdateIRA (

)

<span id="page-80-3"></span>**[SWS\_Nm\_91007]** d

c*[\(RS\\_Nm\\_02572,](#page-24-1) [RS\\_Nm\\_02571\)](#page-23-7)*

*Sync/Async* Synchronous

4

*Description* Indication by ComM of internal PNC requests. This is used to aggregate the internal PNC

The following services are provided by NM Interface for OEM specific extensions of the

<span id="page-81-5"></span>nmUserDataPtr User data for the next transmitted NM message

*Description* Set user data for NM messages transmitted next on the bus. For that purpose <Bus>Nm\_Set

Nm\_SetUserData function is called if channel is configured as CAN).

**Note:** Caveats of [Nm\\_SetUserData](#page-81-4): The **<Bus>Nm** and the **Nm** itself are initialized

<span id="page-81-2"></span>**[SWS\_Nm\_00138]** dConfiguration of [Nm\\_SetUserData](#page-81-4): This function is only avail-

82 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

E\_NOT\_OK: Setting of user data has failed NetworkHandle does not exist (development only) Module not yet initialized (development only)

UserData shall be called in case NmBusType is not set to NM\_BUSNM\_LOCALNM. (e.g. Can

<span id="page-81-4"></span>NetworkHandleType NetworkHandle, const uint8\* nmUserDataPtr

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

able if [NmUserDataEnabled](#page-124-0) is set to TRUE.c*[\(RS\\_Nm\\_00150\)](#page-20-0)*

PncBitVectorPtr Pointer to the bit vector with all PNC bits set to "1" of internal requested PNCs (IRA)

*Parameters (in)* NetworkHandle Identification of the NM-channel

requests.

<span id="page-81-0"></span>**8.3.4 Extra services provided by NM Interface**

*Syntax* Std\_ReturnType Nm\_SetUserData (

*Return value* Std\_ReturnType E\_OK: No error

)

NM stack and are not required by any AUTOSAR module.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

<span id="page-81-1"></span>**8.3.4.1 Nm\_SetUserData**

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* Nm.h

c*[\(RS\\_Nm\\_02503\)](#page-21-2)*

correctly.

*Sync/Async* Synchronous

*Service Name* Nm\_SetUserData

<span id="page-81-3"></span>**[SWS\_Nm\_00035]** d

c*[\(RS\\_Nm\\_02544\)](#page-23-9)*

**[SWS\_Nm\_00288]** dIf [Nm\\_SetUserData](#page-81-4) is called with a network handle where Nm-PassiveModeEnabled is set to TRUE it shall not execute any functionality and return with E\_NOT\_OK. If [NmDevErrorDetect](#page-117-1) is set to TRUE then it shall raise the error

<span id="page-82-2"></span>**[SWS\_Nm\_00241]** dConfiguration of [Nm\\_SetUserData](#page-81-4): If NmComUserDataSupport is TRUE the API [Nm\\_SetUserData](#page-81-4) shall not be available.c*[\(RS\\_Nm\\_00150\)](#page-20-0)*

<span id="page-82-4"></span>**[SWS\_Nm\_00493]** dIf the pre-processor switch [NmDevErrorDetect](#page-117-1) is set to TRUE, the function [Nm\\_SetUserData](#page-81-4) shall raise the error NM\_E\_INVALID\_CHANNEL if the parameter [NetworkHandle](#page-81-5) is not a configured network handle.c*[\(SRS\\_BSW\\_00323,](#page-27-2)*

<span id="page-82-6"></span>NetworkHandleType NetworkHandle,

*Parameters (out)* nmUserDataPtr Pointer where user data out of the last successfully received NM

*Description* Get user data out of the last successfully received NM message. For that purpose <Bus>Nm\_

**Note:** Caveats of [Nm\\_GetUserData](#page-82-6): The **<Bus>Nm** and the **Nm** itself are initialized

<span id="page-82-1"></span>**[SWS\_Nm\_00140]** dConfiguration of [Nm\\_GetUserData](#page-82-6): This function is only avail-

<span id="page-82-5"></span>**[SWS\_Nm\_00494]** dIf the pre-processor switch [NmDevErrorDetect](#page-117-1) is set to TRUE, the function [Nm\\_GetUserData](#page-82-6) shall raise the error NM\_E\_INVALID\_CHANNEL if the parameter [NetworkHandle](#page-82-7) is not a configured network handle.c*[\(SRS\\_BSW\\_00323,](#page-27-2)*

83 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

CanNm\_GetUserData function is called if channel is configured as CAN).

<span id="page-82-7"></span>message shall be copied to

GetUserData shall be called in case NmBusType is not set to NM\_BUSNM\_LOCALNM. (e.g.

E\_NOT\_OK: Getting of user data has failed NetworkHandle does not exist (development only) Module not yet initialized (development only)

uint8\* nmUserDataPtr

*Parameters (in)* NetworkHandle Identification of the NM-channel

able if [NmUserDataEnabled](#page-124-0) is set to TRUE.c*[\(RS\\_Nm\\_00150\)](#page-20-0)*

NM\_E\_INVALID\_CHANNEL in this case.c*()*

*[SRS\\_BSW\\_00369,](#page-29-3) [SRS\\_BSW\\_00386\)](#page-30-2)*

<span id="page-82-0"></span>**8.3.4.2 Nm\_GetUserData**

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Available via* Nm.h

*[SRS\\_BSW\\_00369,](#page-29-3) [SRS\\_BSW\\_00386\)](#page-30-2)*

c*[\(RS\\_Nm\\_02504\)](#page-21-3)*

correctly.

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Nm\_GetUserData

*Syntax* Std\_ReturnType Nm\_GetUserData (

*Return value* Std\_ReturnType E\_OK: No error

)

<span id="page-82-3"></span>**[SWS\_Nm\_00036]** d

E\_NOT\_OK: Getting of NM PDU data has failed NetworkHandle does not exist (development only) Module not yet initialized (development only)

Nm>\_GetPduData shall be called in case NmBusType is not set to NM\_BUSNM\_LOCALNM.

<span id="page-83-0"></span>**8.3.4.3 Nm\_GetPduData**

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Available via* Nm.h

<span id="page-83-2"></span>**[SWS\_Nm\_00038]** d

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous

*[SRS\\_BSW\\_00369,](#page-29-3) [SRS\\_BSW\\_00386\)](#page-30-2)*

<span id="page-83-1"></span>**8.3.4.4 Nm\_RepeatMessageRequest**

*Service Name* Nm\_RepeatMessageRequest

)

*Syntax* Std\_ReturnType Nm\_RepeatMessageRequest (

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

<span id="page-83-6"></span>NetworkHandleType NetworkHandle

<span id="page-83-8"></span>5

84 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

c*()*

correctly.

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Nm\_GetPduData

*Syntax* Std\_ReturnType Nm\_GetPduData (

*Return value* Std\_ReturnType E\_OK: No error

<span id="page-83-7"></span>)

uint8\* nmPduData

*Parameters (in)* NetworkHandle Identification of the NM-channel

*Parameters (out)* nmPduData Pointer where NM PDU shall be copied to.

*Description* Get the whole PDU data out of the most recently received NM message. For that purpose <Bus

**Note:** Caveats of [Nm\\_GetPduData](#page-83-4): The **<Bus>Nm** and the **Nm** itself are initialized

<span id="page-83-3"></span>**[SWS\_Nm\_00495]** dIf the pre-processor switch [NmDevErrorDetect](#page-117-1) is set to TRUE, the function [Nm\\_GetPduData](#page-83-4) shall raise the error NM\_E\_INVALID\_CHANNEL if the parameter [NetworkHandle](#page-83-7) is not a configured network handle.c*[\(SRS\\_BSW\\_00323,](#page-27-2)*

(e.g. CanNm\_GetPduData function is called if channel is configured as CAN).

<span id="page-83-4"></span>NetworkHandleType NetworkHandle,

<span id="page-83-5"></span>**[SWS\_Nm\_00037]** d

E\_NOT\_OK: Setting of Repeat Message Request Bit has failed

NetworkHandle does not exist (development only) Module not yet initialized (development only)

purpose <Bus>Nm\_RepeatMessageRequest shall be called in case NmBusType is not set to NM\_BUSNM\_LOCALNM. (e.g. CanNm\_RepeatMessageRequest function is called if channel is configured as CAN). This will force all nodes on the bus to transmit NM messages so that they

4

*Description* Set Repeat Message Request Bit for NM messages transmitted next on the bus. For that

**Note:** Caveats of [Nm\\_RepeatMessageRequest](#page-83-6): The **<Bus>Nm** and the **Nm** itself

**[SWS\_Nm\_00289]** dIf [Nm\\_RepeatMessageRequest](#page-83-6) is called with a network handle where NmPassiveModeEnabled is set to TRUE it shall not execute any functionality and return with E\_NOT\_OK. If [NmDevErrorDetect](#page-117-1) is set to TRUE then it shall raise

<span id="page-84-2"></span>**[SWS\_Nm\_00496]** dIf the pre-processor switch [NmDevErrorDetect](#page-117-1) is set to TRUE, the function [Nm\\_RepeatMessageRequest](#page-83-6) shall raise the error NM\_E\_INVALID\_- CHANNEL if the parameter [NetworkHandle](#page-83-8) is not a configured network handle.c

*Return value* Std\_ReturnType E\_OK: No error

can be identified.

the error NM\_E\_INVALID\_CHANNEL in this case.c*()*

*[\(SRS\\_BSW\\_00323,](#page-27-2) [SRS\\_BSW\\_00369,](#page-29-3) [SRS\\_BSW\\_00386\)](#page-30-2)*

*Syntax* Std\_ReturnType Nm\_GetNodeIdentifier (

*Return value* Std\_ReturnType E\_OK: No error

uint8\* nmNodeIdPtr

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

<span id="page-84-3"></span>NetworkHandleType NetworkHandle,

*Parameters (out)* nmNodeIdPtr Pointer where node identifier out of the last successfully received

5

85 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-84-4"></span>NM-message shall be copied to

NM-message has failed

E\_NOT\_OK: Getting of the node identifier out of the last received

NetworkHandle does not exist (development only) Module not yet initialized (development only)

*Available via* Nm.h

c*[\(RS\\_Nm\\_00153\)](#page-21-4)*

are initialized correctly.

<span id="page-84-0"></span>**8.3.4.5 Nm\_GetNodeIdentifier**

*Service Name* Nm\_GetNodeIdentifier

)

<span id="page-84-1"></span>**[SWS\_Nm\_00039]** d

*Service ID [hex]* 0x0a

*Parameters (inout)* None

*Sync/Async* Synchronous

E\_NOT\_OK: Getting of the node identifier of the local node has

NetworkHandle does not exist (development only) Module not yet initialized (development only)

Identifier shall be called in case NmBusType is not set to NM\_BUSNM\_LOCALNM. (e.g. Can

Nm\_GetLocalNodeIdentifier function is called if channel is configured as CAN).

4 *Description* Get node identifier out of the last successfully received NM-message. The function <Bus>Nm\_

**Note:** Caveats of [Nm\\_GetNodeIdentifier](#page-84-3): The **<Bus>Nm** and the **Nm** itself are

<span id="page-85-2"></span>**[SWS\_Nm\_00497]** dIf the pre-processor switch [NmDevErrorDetect](#page-117-1) is set to TRUE, the function [Nm\\_GetNodeIdentifier](#page-84-3) shall raise the error NM\_E\_INVALID\_CHAN-NEL if the parameter [NetworkHandle](#page-84-4) is not a configured network handle.c*[\(SRS\\_-](#page-27-2)*

*[BSW\\_00323,](#page-27-2) [SRS\\_BSW\\_00369,](#page-29-3) [SRS\\_BSW\\_00386\)](#page-30-2)*

*Syntax* Std\_ReturnType Nm\_GetLocalNodeIdentifier (

uint8\* nmNodeIdPtr

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

*Return value* Std\_ReturnType E\_OK: No error

*[\(SRS\\_BSW\\_00323,](#page-27-2) [SRS\\_BSW\\_00369,](#page-29-3) [SRS\\_BSW\\_00386\)](#page-30-2)*

<span id="page-85-4"></span>NetworkHandleType NetworkHandle,

*Parameters (out)* nmNodeIdPtr Pointer where node identifier of the local node shall be copied to

failed

*Description* Get node identifier configured for the local node. For that purpose <Bus>Nm\_GetLocalNode

**Note:** Caveats of [Nm\\_GetLocalNodeIdentifier](#page-85-4): The **<Bus>Nm** and the **Nm** itself

<span id="page-85-3"></span>**[SWS\_Nm\_00498]** dIf the pre-processor switch [NmDevErrorDetect](#page-117-1) is set to TRUE, the function [Nm\\_GetLocalNodeIdentifier](#page-85-4) shall raise the error NM\_E\_INVALID\_- CHANNEL if the parameter [NetworkHandle](#page-85-5) is not a configured network handle.c

86 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-85-0"></span>**8.3.4.6 Nm\_GetLocalNodeIdentifier**

*Service Name* Nm\_GetLocalNodeIdentifier

<span id="page-85-5"></span>)

*Available via* Nm.h

c*[\(RS\\_Nm\\_02506\)](#page-21-5)*

initialized correctly.

<span id="page-85-1"></span>**[SWS\_Nm\_00040]** d

*Service ID [hex]* 0x0b

*Parameters (inout)* None

*Available via* Nm.h

c*[\(RS\\_Nm\\_02508\)](#page-21-6)*

are initialized correctly.

*Sync/Async* Synchronous

GetNodeIdentifier shall be called in case NmBusType is not set to NM\_BUSNM\_LOCALNM. (e.g. CanNm\_GetNodeIdentifier function is called if channel is configured as CAN).

<span id="page-86-6"></span>E\_NOT\_OK: Checking of remote sleep indication bits has failed

NetworkHandle does not exist (development only) Module not yet initialized (development only)

SleepIndication shall be called in case NmBusType is not set to NM\_BUSNM\_LOCALNM. (e.g. CanNm\_CheckRemoteSleepIndication function is called if channel is configured as CAN).

<span id="page-86-0"></span>**8.3.4.7 Nm\_CheckRemoteSleepIndication**

*Service Name* Nm\_CheckRemoteSleepIndication

)

*Syntax* Std\_ReturnType Nm\_CheckRemoteSleepIndication (

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* nmNetworkHandle Identification of the NM-channel

*Return value* Std\_ReturnType E\_OK: No error

<span id="page-86-5"></span>NetworkHandleType nmNetworkHandle, boolean\* nmRemoteSleepIndPtr

*Parameters (out)* nmRemoteSleepIndPtr Pointer where check result of remote sleep indication shall be copied to

*Description* Check if remote sleep indication takes place or not. For that purpose <Bus>Nm\_CheckRemote

**Note:** Caveats of [Nm\\_CheckRemoteSleepIndication](#page-86-5): The **<Bus>Nm** and the **Nm**

<span id="page-86-2"></span>**[SWS\_Nm\_00290]** dIf [Nm\\_CheckRemoteSleepIndication](#page-86-5) is called with a network handle where NmPassiveModeEnabled is set to TRUE it shall not execute any functionality and return with E\_NOT\_OK. If [NmDevErrorDetect](#page-117-1) is set to TRUE then it shall

<span id="page-86-1"></span>**[SWS\_Nm\_00150]** dConfiguration of [Nm\\_CheckRemoteSleepIndication](#page-86-5): This function is only available if [NmRemoteSleepIndEnabled](#page-123-1) is set to TRUE.c*[\(RS\\_Nm\\_-](#page-20-0)*

<span id="page-86-4"></span>**[SWS\_Nm\_00499]** dIf the pre-processor switch [NmDevErrorDetect](#page-117-1) is set to TRUE, the function [Nm\\_CheckRemoteSleepIndication](#page-86-5) shall raise the error NM\_E\_IN-VALID\_CHANNEL if the parameter [nmNetworkHandle](#page-86-6) is not a configured network

87 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

raise the error NM\_E\_INVALID\_CHANNEL in this case.c*[\(RS\\_Nm\\_00150\)](#page-20-0)*

handle.c*[\(SRS\\_BSW\\_00323,](#page-27-2) [SRS\\_BSW\\_00369,](#page-29-3) [SRS\\_BSW\\_00386\)](#page-30-2)*

<span id="page-86-3"></span>**[SWS\_Nm\_00042]** d

*Service ID [hex]* 0x0d

*Parameters (inout)* None

*Available via* Nm.h

itself are initialized correctly.

c*[\(RS\\_Nm\\_02513\)](#page-22-0)*

*[00150\)](#page-20-0)*

*Sync/Async* Synchronous

<span id="page-87-0"></span>**8.3.4.8 Nm\_GetState**

*Service Name* Nm\_GetState

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x0e

*Parameters (inout)* None

*Available via* Nm.h

*[SRS\\_BSW\\_00369,](#page-29-3) [SRS\\_BSW\\_00386\)](#page-30-2)*

<span id="page-87-1"></span>**8.3.4.9 Nm\_GetVersionInfo**

*Service Name* Nm\_GetVersionInfo

*Syntax* void Nm\_GetVersionInfo (

)

<span id="page-87-3"></span>**[SWS\_Nm\_00044]** d

*Service ID [hex]* 0x0f

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

c*[\(RS\\_Nm\\_00050\)](#page-19-5)*

rectly.

*Parameters (out)*

*Syntax* Std\_ReturnType Nm\_GetState (

)

<span id="page-87-5"></span>NetworkHandleType nmNetworkHandle,

<span id="page-87-6"></span>to

*Description* Returns the state of the network management. The function <Bus>Nm\_GetState shall be

**Note:** Caveats of [Nm\\_GetState](#page-87-5): The **<Bus>Nm** and the **Nm** itself are initialized cor-

<span id="page-87-4"></span>**[SWS\_Nm\_00500]** dIf the pre-processor switch [NmDevErrorDetect](#page-117-1) is set to TRUE, the function [Nm\\_GetState](#page-87-5) shall raise the error NM\_E\_INVALID\_CHANNEL if the parameter [nmNetworkHandle](#page-87-6) is not a configured network handle.c*[\(SRS\\_BSW\\_00323,](#page-27-2)*

function is called if channel is configured as CAN).

Std\_VersionInfoType\* nmVerInfoPtr

5

88 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

nmStatePtr Pointer where state of the network management shall be copied

E\_NOT\_OK: Getting of NM state has failed NetworkHandle does not exist (development only) Module not yet initialized (development only)

nmModePtr Pointer to the location where the mode of the network management shall be copied to

called in case NmBusType is not set to NM\_BUSNM\_LOCALNM. (e.g. CanNm\_GetState

[Nm\\_StateType\\*](#page-73-8) nmStatePtr, [Nm\\_ModeType\\*](#page-73-9) nmModePtr

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

*Return value* Std\_ReturnType E\_OK: No error

<span id="page-87-2"></span>**[SWS\_Nm\_00043]** d

E\_NOT\_OK: PN Learning Request has failed or is not configured

for the networkHandle

transmitted next on the bus. For that purpose <Bus>Nm\_PnLearningRequest shall be called (e.g. CanNm\_PnLearningRequest function if channel is configured as CAN). This will force all nodes to enter the PNC Learning Phase and re-enter Repeat Message Stat. This is needed for

4

*Parameters (out)* nmVerInfoPtr Pointer to where to store the version information of this module.

*Description* This service returns the version information of this module.

c*[\(SRS\\_BSW\\_00003,](#page-24-2) [SRS\\_BSW\\_00407,](#page-32-1) [SRS\\_BSW\\_00482\)](#page-37-2)*

*Syntax* Std\_ReturnType Nm\_PnLearningRequest (

*Return value* Std\_ReturnType E\_OK: No error

[icPncToChannelMappingSupport](#page-121-2) is set to TRUE.c*()*

*[BSW\\_00323,](#page-27-2) [SRS\\_BSW\\_00369,](#page-29-3) [SRS\\_BSW\\_00386\)](#page-30-2)*

<span id="page-88-2"></span>NetworkHandleType NetworkHandle

*Description* Set Repeat Message Request Bit and Partial Network Learning Bit for NM messages

the optional Dynamic PNC-to-channel-mapping feature.

**Note:** Caveats of [Nm\\_PnLearningRequest](#page-88-2): The <Bus>Nm and the Nm itself are

**[SWS\_Nm\_00502]** d[Nm\\_PnLearningRequest](#page-88-2) shall only be available if [NmDynam-](#page-121-2)

**[SWS\_Nm\_00503]** dIf [Nm\\_PnLearningRequest](#page-88-2) is called with a network handle for a bus system where [NmDynamicPncToChannelMappingEnabled](#page-128-1) is set to FALSE Nm shall not execute any functionality and return with E\_NOT\_OK. If [NmDevErrorDetect](#page-117-1) is set to TRUE then it shall raise the error NM\_E\_INVALID\_CHANNEL in this case.c*()*

<span id="page-88-1"></span>**[SWS\_Nm\_00505]** dIf the pre-processor switch [NmDevErrorDetect](#page-117-1) is set to TRUE, the function [Nm\\_PnLearningRequest](#page-88-2) shall raise the error NM\_E\_INVALID\_CHAN-NEL if the parameter [NetworkHandle](#page-88-3) is not a configured network handle.c*[\(SRS\\_-](#page-27-2)*

89 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*Reentrancy* Non Reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

*Parameters (inout)* None

*Return value* None

*Available via* Nm.h

**[SWS\_Nm\_91003]** d

*Service ID [hex]* 0x22

*Parameters (inout)* None *Parameters (out)* None

*Available via* Nm.h

initialized correctly.

c*()*

*Sync/Async* Asynchronous

<span id="page-88-0"></span>**8.3.4.10 Nm\_PnLearningRequest**

*Service Name* Nm\_PnLearningRequest

<span id="page-88-3"></span>)

Callback notifications are called by the lower layer's bus-specific Network Management modules. For the Base functionality of Nm ( [section](#page-38-1) [7.1\)](#page-38-1) the call-backs shall be forwarded to the upper layer's ComM. For the NM Coordinator functionality of Nm ( [section](#page-39-0) [7.2\)](#page-39-0) the call-backs will provide indications used to control the NM Coordinator

<span id="page-89-5"></span>**[SWS\_Nm\_00028]** dAll callbacks of the Nm shall assume that they can run either in

<span id="page-89-6"></span>NetworkHandleType nmNetworkHandle

*Description* Notification that a NM-message has been received in the Bus-Sleep Mode, what indicates that some nodes in the network have already entered the Network Mode.

<span id="page-89-4"></span>**[SWS\_Nm\_00155]** dThe indication through callback function [Nm\\_Network-](#page-89-6)[StartIndication](#page-89-6): shall be forwarded to **ComM** by calling the ComM\_Nm\_-

90 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

and the optional Dynamic PNC-to-channel-mapping feature.

task or in interrupt context.c*[\(SRS\\_BSW\\_00333\)](#page-27-3)*

<span id="page-89-1"></span>**8.4.1 Standard Call-back notifications**

<span id="page-89-2"></span>**8.4.1.1 Nm\_NetworkStartIndication**

*Service Name* Nm\_NetworkStartIndication

)

*Syntax* void Nm\_NetworkStartIndication (

<span id="page-89-3"></span>**[SWS\_Nm\_00154]** d

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

c*[\(SRS\\_BSW\\_00359,](#page-29-4) [RS\\_Nm\\_02513\)](#page-22-0)*

NetworkStartIndication.c*[\(RS\\_Nm\\_02513\)](#page-22-0)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-89-0"></span>**8.4 Call-back notifications**

<span id="page-90-0"></span>**8.4.1.2 Nm\_NetworkMode**

*Service Name* Nm\_NetworkMode

*Syntax* void Nm\_NetworkMode (

)

<span id="page-90-6"></span>NetworkHandleType nmNetworkHandle

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

*Description* Notification that the network management has entered Network Mode.

<span id="page-90-3"></span>**[SWS\_Nm\_00158]** dThe indication through callback function [Nm\\_NetworkMode](#page-90-6): shall be forwarded to **ComM** by calling the ComM\_Nm\_NetworkMode.c*[\(RS\\_Nm\\_00051\)](#page-19-4)*

<span id="page-90-7"></span>NetworkHandleType nmNetworkHandle

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

*Description* Notification that the network management has entered Bus-Sleep Mode.

<span id="page-90-5"></span>**[SWS\_Nm\_00163]** dThe indication through callback function [Nm\\_BusSleepMode](#page-90-7): shall be forwarded to **ComM** by calling the ComM\_Nm\_BusSleepMode.c*[\(RS\\_Nm\\_-](#page-19-4)*

91 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-90-2"></span>**[SWS\_Nm\_00156]** d

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

<span id="page-90-1"></span>**8.4.1.3 Nm\_BusSleepMode**

*Service Name* Nm\_BusSleepMode

*Syntax* void Nm\_BusSleepMode (

)

<span id="page-90-4"></span>**[SWS\_Nm\_00162]** d

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

*[00051\)](#page-19-4)*

c*[\(SRS\\_BSW\\_00359,](#page-29-4) [RS\\_Nm\\_00051\)](#page-19-4)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

c*[\(SRS\\_BSW\\_00359,](#page-29-4) [RS\\_Nm\\_00051\)](#page-19-4)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-91-0"></span>**8.4.1.4 Nm\_PrepareBusSleepMode**

*Service Name* Nm\_PrepareBusSleepMode

)

*Syntax* void Nm\_PrepareBusSleepMode (

<span id="page-91-4"></span>NetworkHandleType nmNetworkHandle

*Description* Notification that the network management has entered Prepare Bus-Sleep Mode.

<span id="page-91-5"></span>NetworkHandleType nmNetworkHandle

<span id="page-91-3"></span>**[SWS\_Nm\_00161]** dThe indication through callback function [Nm\\_PrepareBus-](#page-91-4)[SleepMode](#page-91-4): shall be forwarded to **ComM** by calling ComM\_Nm\_PrepareBusSleep-

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

<span id="page-91-2"></span>**[SWS\_Nm\_00159]** d

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

Mode.c*[\(RS\\_Nm\\_00051\)](#page-19-4)*

<span id="page-91-6"></span>**[SWS\_Nm\_91002]** d

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

c*()*

*Sync/Async* Asynchronous

c*[\(SRS\\_BSW\\_00359,](#page-29-4) [RS\\_Nm\\_00051\)](#page-19-4)*

<span id="page-91-1"></span>**8.4.1.5 NM\_SynchronizeMode**

*Service Name* Nm\_SynchronizeMode

*Syntax* void Nm\_SynchronizeMode (

*Reentrancy* Reentrant but not for the same channel

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

*Description* Notification that the network management has entered Synchronize Mode.

92 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

)

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-92-0"></span>**8.4.1.6 Nm\_RemoteSleepIndication**

*Service Name* Nm\_RemoteSleepIndication

)

*Syntax* void Nm\_RemoteSleepIndication (

<span id="page-92-5"></span>NetworkHandleType nmNetworkHandle

*Description* Notification that the network management has detected that all other nodes on the network are

<span id="page-92-3"></span>**[SWS\_Nm\_00277]** dConfiguration of [Nm\\_RemoteSleepIndication](#page-92-5): This function is

The notification that all other nodes on the network are ready to enter Bus-Sleep Mode

**Note:** When *NM Coordinator functionality* is disabled [Nm\\_RemoteSleepIndication](#page-92-5)

only available if [NmRemoteSleepIndEnabled](#page-123-1) is set to TRUE.c*[\(RS\\_Nm\\_00150\)](#page-20-0)*

<span id="page-92-6"></span>NetworkHandleType nmNetworkHandle

*Description* Notification that the network management has detected that not all other nodes on the network

93 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

ready to enter Bus-Sleep Mode.

is only needed for internal purposes of the NM Coordinator.

<span id="page-92-2"></span>**[SWS\_Nm\_00192]** d

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

can be an empty function.

<span id="page-92-4"></span>**[SWS\_Nm\_00193]** d

*Service ID [hex]* 0x18

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

c*[\(SRS\\_BSW\\_00359,](#page-29-4) [RS\\_Nm\\_02509\)](#page-21-7)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

c*[\(SRS\\_BSW\\_00359,](#page-29-4) [RS\\_Nm\\_00052\)](#page-19-8)*

<span id="page-92-1"></span>**8.4.1.7 Nm\_RemoteSleepCancellation**

*Service Name* Nm\_RemoteSleepCancellation

)

*Syntax* void Nm\_RemoteSleepCancellation (

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

are longer ready to enter Bus-Sleep Mode.

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-93-2"></span>**[SWS\_Nm\_00278]** dConfiguration of [Nm\\_RemoteSleepCancellation](#page-92-6): This function is only available if [NmRemoteSleepIndEnabled](#page-123-1) is set to TRUE.c*[\(RS\\_Nm\\_00150\)](#page-20-0)*

The notification that not all other nodes on the network are longer ready to enter Bus-

**Note:** When *NM Coordinator functionality* is disabled [Nm\\_RemoteSleepCancella-](#page-92-6)

Sleep Mode is only needed for internal purposes of the NM Coordinator.

<span id="page-93-5"></span>NetworkHandleType nmNetworkHandle

*Description* Notification to the NM Coordinator functionality that this is a suitable point in time to initiate the

The notification that this is a suitable point in time to initiate the [coordinated shut-](#page-10-9)

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

coordinated shutdown on.

[down](#page-10-9) is only needed for internal purposes of the NM Coordinator.

<span id="page-93-6"></span>NetworkHandleType nmChannelHandle

5

94 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

[tion](#page-92-6) can be an empty function.

<span id="page-93-3"></span>**[SWS\_Nm\_00194]** d

*Service ID [hex]* 0x19

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

<span id="page-93-4"></span>**[SWS\_Nm\_00254]** d

*Service ID [hex]* 0x1e

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_BSW\\_00359,](#page-29-4) [RS\\_Nm\\_02516\)](#page-22-3)*

<span id="page-93-1"></span>**8.4.1.9 Nm\_CoordReadyToSleepIndication**

*Service Name* Nm\_CoordReadyToSleepIndication

)

*Syntax* void Nm\_CoordReadyToSleepIndication (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-93-0"></span>**8.4.1.8 Nm\_SynchronizationPoint**

*Service Name* Nm\_SynchronizationPoint

)

*Syntax* void Nm\_SynchronizationPoint (

4

<span id="page-94-1"></span>**[SWS\_Nm\_00255]** dConfiguration of [Nm\\_CoordReadyToSleepIndication](#page-93-6): Op-

If [NmCoordinatorSyncSupport](#page-121-1) is set to TRUE , the Nm shall provide the API [Nm\\_-](#page-93-6)

*Description* Sets an indication, when the NM Coordinator Sleep Ready bit in the Control Bit Vector is set

*Return value* None

*Available via* Nm.h

<span id="page-94-3"></span>**[SWS\_Nm\_00272]** d

*Service ID [hex]* 0x1f

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

tional

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

tional

c*[\(SRS\\_BSW\\_00359,](#page-29-4) [RS\\_Nm\\_02535\)](#page-23-0)*

[CoordReadyToSleepIndication](#page-93-6).c*[\(RS\\_Nm\\_00150\)](#page-20-0)*

*Syntax* void Nm\_CoordReadyToSleepCancellation (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

<span id="page-94-4"></span>NetworkHandleType nmChannelHandle

*Description* Cancels an indication, when the NM Coordinator Sleep Ready bit in the Control Bit Vector is set

<span id="page-94-2"></span>**[SWS\_Nm\_00273]** dConfiguration of [Nm\\_CoordReadyToSleepCancellation](#page-94-4): Op-

If [NmCoordinatorSyncSupport](#page-121-1) is set to TRUE , the Nm shall provide the API [Nm\\_-](#page-94-4)

95 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-94-0"></span>**8.4.1.10 Nm\_CoordReadyToSleepCancellation**

*Service Name* Nm\_CoordReadyToSleepCancellation

back to 0.

[CoordReadyToSleepCancellation](#page-94-4).c*[\(RS\\_Nm\\_00150\)](#page-20-0)*

c*[\(SRS\\_BSW\\_00359,](#page-29-4) [RS\\_Nm\\_02535\)](#page-23-0)*

)

<span id="page-95-0"></span>**8.4.1.11 Nm\_ForwardSynchronizedPncShutdown**

*Syntax* void Nm\_ForwardSynchronizedPncShutdown (

entire PN topology.

*Reentrancy* Non Reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

NetworkHandleType NetworkHandle, const uint8\* PncBitVectorPtr

*Description* Notification that the network management has received a PN shutdown message on a

<span id="page-95-4"></span>NetworkHandleType NetworkHandle, const uint8\* PncBitVectorPtr,

*Reentrancy* Non Reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

boolean\* RelevantPncRequestDetectedPtr

PncBitVectorPtr Pointer to the bit vector with all PNC bits set to "1" which are

particular NM-channel. This is used to grant a nearly synchronized PNC shutdown across the

PncBitVectorPtr Pointer to the bit vector with all PNC bits set to "1" of external

request is available in the given PncBitVector

Pointer to a boolean variable which indicates, if a relevant PNC

requested PNCs

5

96 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-95-5"></span>indicated for a synchronized PNC shutdown

*Service Name* Nm\_ForwardSynchronizedPncShutdown

)

<span id="page-95-1"></span>**8.4.1.12 Nm\_PncBitVectorRxIndication**

*Service Name* Nm\_PncBitVectorRxIndication

)

*Syntax* void Nm\_PncBitVectorRxIndication (

<span id="page-95-3"></span>**[SWS\_Nm\_91009]** d

*Service ID [hex]* 0x28

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

c*[\(RS\\_Nm\\_02544\)](#page-23-9)*

<span id="page-95-2"></span>**[SWS\_Nm\_91006]** d

*Service ID [hex]* 0x25

*Parameters (inout)* None

*Return value* None

*Sync/Async* Synchronous

*Parameters (out)* RelevantPncRequest

DetectedPtr

*Sync/Async* Synchronous

4 *Description* Indication that a bus specific network management has received a NM message on a particular

*Available via* Nm.h

<span id="page-96-2"></span>**[SWS\_Nm\_91008]** d

*Service ID [hex]* 0x27

*Parameters (inout)* None

*Return value* None

*Available via* Nm.h

<span id="page-96-3"></span>**[SWS\_Nm\_91010]** d

*Service ID [hex]* 0x29

*Sync/Async* Synchronous

*Sync/Async* Synchronous

c*[\(RS\\_Nm\\_02544,](#page-23-9) [SRS\\_ModeMgm\\_09250\)](#page-37-1)*

<span id="page-96-0"></span>**8.4.1.13 Nm\_PncBitVectorTxIndication**

*Service Name* Nm\_PncBitVectorTxIndication

)

c*[\(RS\\_Nm\\_02544,](#page-23-9) [SRS\\_ModeMgm\\_09250\)](#page-37-1)*

<span id="page-96-1"></span>**8.4.1.14 Nm\_PncBitVectorTxConfirmation**

*Service Name* Nm\_PncBitVectorTxConfirmation

)

*Syntax* void Nm\_PncBitVectorTxConfirmation (

*Syntax* void Nm\_PncBitVectorTxIndication (

<span id="page-96-4"></span>NetworkHandleType NetworkHandle,

*Parameters (out)* PncBitVectorPtr Pointer to the bit vector with all PNC bits set to "1" of internal

*Description* Function called by <Bus>Nms to request the aggregated internal PNC requests for

<span id="page-96-5"></span>NetworkHandleType NetworkHandle, const uint8\* PncBitVectorPtr,

5

97 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

Std\_ReturnType result

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

requested PNCs

uint8\* PncBitVectorPtr

*Reentrancy* Non Reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

transmission within the Nm message.

NM-channel that contain a PNC bit vector. This is used to aggregate the external PNC requests. The function evaluate if a relevant PNC request (PNC bit set to '1') is available in the given PNC bit vector. If a relevant PNC request is available (PNC bit passes the PNC bit vector filter), then the RelevantPncRequestDetectedPtr refers to a boolean with value set to TRUE. Otherwise refer to booelan with value set to FALSE. RelevantPncRequestDetectedPtr is evaluated by the

callee <Bus>Nm module to qualify the further processing of the received NM-PDU.

E\_NOT\_OK: The transmission of the PNC bit vector failed

4

*Description* Function called by <Bus>Nms to confirm the state of the transmission for the given PNC bit

The following call-back notifications are provided by NM Interface for OEM specific extensions of bus specific NM components and are not required by any AUTOSAR module. In the context of the Basic functionality and NM Coordinator functionality they

<span id="page-97-4"></span>NetworkHandleType nmNetworkHandle

The notification that an NM message has been received is only needed for OEM

<span id="page-97-2"></span>**[SWS\_Nm\_00164]** dConfiguration of [Nm\\_PduRxIndication](#page-97-4): This function is only

98 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

available if [NmPduRxIndicationEnabled](#page-122-2) is set to TRUE.c*[\(RS\\_Nm\\_00150\)](#page-20-0)*

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

*Description* Notification that a NM message has been received.

vector on the given NM-Channel.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

have no specific usage.

<span id="page-97-3"></span>**[SWS\_Nm\_00112]** d

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

c*[\(SRS\\_BSW\\_00359\)](#page-29-4)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-97-1"></span>**8.4.2.1 Nm\_PduRxIndication**

*Service Name* Nm\_PduRxIndication

*Syntax* void Nm\_PduRxIndication (

)

specific extensions of the *NM Coordinator*.

c*[\(RS\\_Nm\\_02574,](#page-24-3) [SRS\\_ModeMgm\\_09250\)](#page-37-1)*

<span id="page-97-0"></span>**8.4.2 Extra Call-back notifications**

transmission result E\_OK: The PNC bit vector has been transmitted

PncBitVectorPtr Pointer to the PNC bit vector which was considered for

<span id="page-98-0"></span>**8.4.2.2 Nm\_StateChangeNotification**

*Service Name* Nm\_StateChangeNotification

)

*Syntax* void Nm\_StateChangeNotification (

<span id="page-98-5"></span>NetworkHandleType nmNetworkHandle, [Nm\\_StateType](#page-73-8) nmPreviousState, [Nm\\_StateType](#page-73-8) nmCurrentState

*Description* Notification that the state of the lower layer <Bus>Nm has changed.

c*[\(SRS\\_BSW\\_00359,](#page-29-4) [RS\\_Nm\\_00050,](#page-19-5) [RS\\_Nm\\_00051\)](#page-19-4)*

<span id="page-98-1"></span>**8.4.2.3 Nm\_RepeatMessageIndication**

*Service Name* Nm\_RepeatMessageIndication

)

*Syntax* void Nm\_RepeatMessageIndication (

<span id="page-98-6"></span>nmNetworkHandle Identification of the NM-channel nmPreviousState Previous state of the NM-channel

<span id="page-98-7"></span>nmCurrentState Current (new) state of the NM-channel

The notification that the state of the bus-specific NM has changed is only needed for OEM specific extensions and for the optional Dynamic PNC-to-channel-mapping fea-

<span id="page-98-4"></span>**[SWS\_Nm\_00165]** dConfiguration of [Nm\\_StateChangeNotification](#page-98-5): This function is only available if [NmStateChangeIndEnabled](#page-123-2) is set to TRUE.c*[\(RS\\_Nm\\_-](#page-20-0)*

<span id="page-98-8"></span>NetworkHandleType nmNetworkHandle,

pnLearningBitSet TRUE if also the Partial Network Learning Bit was received,

<span id="page-98-10"></span><span id="page-98-9"></span>FALSE otherwise

5

99 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

boolean pnLearningBitSet

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

<span id="page-98-2"></span>**[SWS\_Nm\_00114]** d

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

*Parameters (in)*

ture.

*[00150\)](#page-20-0)*

<span id="page-98-3"></span>**[SWS\_Nm\_00230]** d

*Service ID [hex]* 0x1a

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Sync/Async* Asynchronous *Reentrancy* Reentrant

4

The notification that an NM message with the set Repeat Message Bit has been received is only needed for OEM specific extensions and for the optional Dynamic PNC-

**[SWS\_Nm\_00504]** dIf [Nm\\_RepeatMessageIndication](#page-98-8) is called with [pn-](#page-98-9)[LearningBitSet](#page-98-9) set to TRUE and [NmDynamicPncToChannelMappingEn](#page-128-1)[abled](#page-128-1) is set to TRUE for the provided [nmNetworkHandle](#page-98-10) Nm shall call ComM\_Nm\_PncLearningBitIndication with the corresponding network handle.c

NetworkHandleType nmNetworkHandle

The notification that an attempt to send an NM message failed is only needed for OEM

100 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*Description* Service to indicate that an attempt to send an NM message failed.

received. This is needed for node detection and the Dynamic PNC-to-channel-mapping feature.

*Description* Service to indicate that an NM message with set Repeat Message Re- quest Bit has been

*Return value* None

*Available via* Nm.h

to-channel-mapping feature.

<span id="page-99-0"></span>**8.4.2.4 Nm\_TxTimeoutException**

*Service Name* Nm\_TxTimeoutException

*Syntax* void Nm\_TxTimeoutException (

)

*Parameters (in)* nmNetworkHandle –

<span id="page-99-1"></span>**[SWS\_Nm\_00234]** d

*Service ID [hex]* 0x1b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

specific extensions of the Nm.

c*[\(SRS\\_BSW\\_00359\)](#page-29-4)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*()*

c*[\(SRS\\_BSW\\_00359,](#page-29-4) [RS\\_Nm\\_00153,](#page-21-4) [RS\\_Nm\\_00051\)](#page-19-4)*

<span id="page-100-0"></span>**8.4.2.5 Nm\_CarWakeUpIndication**

*Service Name* Nm\_CarWakeUpIndication

)

*Syntax* void Nm\_CarWakeUpIndication (

<span id="page-100-6"></span>NetworkHandleType nmChannelHandle

*Description* This function is called by a <Bus>Nm to indicate reception of a CWU request.

<span id="page-100-2"></span>**[SWS\_Nm\_00251]** dConfiguration of [Nm\\_CarWakeUpIndication](#page-100-6): Optional

only needed to implement the NM Coordinator functionality (Chapter 7.2).

If [NmCarWakeUpRxEnabled](#page-120-2) is TRUE, The Nm shall provide the API [Nm\\_CarWake-](#page-100-6)

Since the Base functionality (Chapter 7.1) does not contain any logic that needs to be invoked outside the scope of call from the upper or lower layer, the main function is

<span id="page-100-4"></span>**[SWS\_Nm\_00020]** dA scheduled main function shall only contain logic related to the

<span id="page-100-5"></span>**[SWS\_Nm\_00121]** dIn case the main function is called before the Nm has been initialized, the main function shall immediately return without yielding an error.c*[\(SRS\\_-](#page-35-0)*

**Rationale**: In case the NM Coordinator functionality is not used and/or disabled, calling

101 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

the main function shall not yield in an error, but nothing should be performed.

*Parameters (in)* nmChannelHandle Identification of the NM-channel

c*[\(SRS\\_BSW\\_00359,](#page-29-4) [RS\\_Nm\\_02503,](#page-21-2) [RS\\_Nm\\_02536\)](#page-23-2)*

*NM Coordinator functionality*.c*[\(SRS\\_BSW\\_00373\)](#page-29-5)*

<span id="page-100-3"></span>**[SWS\_Nm\_00250]** d

*Service ID [hex]* 0x1d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

[UpIndication](#page-100-6).c*[\(RS\\_Nm\\_00150\)](#page-20-0)*

<span id="page-100-1"></span>**8.5 Scheduled functions**

*[BSW\\_00450\)](#page-35-0)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-101-0"></span>**8.5.1 Nm\_MainFunction**

*Service ID [hex]* 0x10

*Available via* SchM\_Nm.h

<span id="page-101-1"></span>**8.6 Expected interfaces**

<span id="page-101-2"></span>**8.6.1 Mandatory Interfaces**

<span id="page-101-4"></span>**[SWS\_Nm\_00119]** d

*Service Name* Nm\_MainFunction

*Syntax* void Nm\_MainFunction (

c*[\(SRS\\_BSW\\_00424,](#page-33-2) [SRS\\_BSW\\_00425\)](#page-34-0)*

<span id="page-101-6"></span>void )

[MainFunction](#page-101-6) API shall be available.c*[\(RS\\_Nm\\_00150\)](#page-20-0)*

This chapter lists all interfaces required from other modules.

This chapter lists all interfaces required from other modules.

*API Function Header File Description*

*Description* This function implements the processes of the NM Interface, which need a fix cyclic scheduling.

<span id="page-101-3"></span>**[SWS\_Nm\_00279]** dIf [NmCoordinatorSupportEnabled](#page-121-0) is set to TRUE, the [Nm\\_-](#page-101-6)

<Bus>Nm\_GetState – Returns the state and the mode of the network

<Bus>Nm\_NetworkRelease – Release the network, since ECU doesn't have to

<Bus>Nm\_PassiveStartUp – Passive startup of the NM. It triggers the transition

ComM\_Nm\_BusSleepMode ComM\_Nm.h Notification that the network management has

ComM\_Nm\_NetworkMode ComM\_Nm.h Notification that the network management has

ComM\_Nm\_NetworkStartIndication ComM\_Nm.h Indication that a NM-message has been received in

5

102 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<Bus>Nm\_NetworkRequest – Request the network, since ECU needs to

management.

communicate on the bus.

communicate on the bus.

requesting the network.

entered Network Mode.

Network Mode.

transceiver to bus-sleep mode.

from Bus-Sleep Mode to the Network Mode without

entered Bus-Sleep Mode. This callback function should perform a transition of the hardware and

the Bus Sleep Mode, what indicates that some nodes in the network have already entered the

<span id="page-101-5"></span>**[SWS\_Nm\_00118]** d

entered Prepare Bus-Sleep Mode. Reentrancy: Reentrant (but not for the same NM-Channel)

busses, AND not all coordinated busses have indicated bus sleep state, AND on at least on one of the coordinated busses NM is restarted, THEN the NM Interface shall call the callback function ComM\_ Nm\_RestartIndication with the nmNetworkHandle of the channels which have already indicated bus

shutdown messages on the given NM-Channel. This results in transmission of a NM-PDU with PNSR bit

shutdown messages on the given NM-Channel. This result in transmission of a usual NM-PDUs with

set to 1 (PN shutdown message).

– Check if remote sleep indication takes place or not.

– NM indicate to deactive the transmission of PN

PNSR bit set to 0.

received NM-message.

transmitted next on the bus.

NM message.

Control Bit Vector

the bus.

– Request bus synchronization.

sleep state.

4

ComM\_Nm\_PrepareBusSleepMode ComM\_Nm.h Notification that the network management has

ComM\_Nm\_RestartIndication ComM\_Nm.h If NmIf has started to shut down the coordinated

This chapter defines all interfaces that are required to fulfill an optional functionality of

<Bus>Nm\_ActivateTxPnShutdownMsg – NM indicate to activate the transmission of PN

<Bus>Nm\_DisableCommunication – Disable the NM PDU transmission ability. <Bus>Nm\_EnableCommunication – Enable the NM PDU transmission ability. <Bus>Nm\_GetLocalNodeIdentifier – Get node identifier configured for the local node. <Bus>Nm\_GetNodeIdentifier – Get node identifier out of the last successfully

<Bus>Nm\_GetPduData – Pointer where NM PDU shall be copied to. <Bus>Nm\_GetUserData – Get user data out of the last successfully received

<Bus>Nm\_RepeatMessageRequest – Request a Repeat Message Request to be

– –

<Bus>Nm\_SetSleepReadyBit – Set the NM Coordinator Sleep Ready bit in the

<Bus>Nm\_SetUserData – Set user data for NM messages transmitted next on

5

103 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*API Function Header File Description*

*API Function Header File Description*

<Bus>Nm\_PnLearningRequest – –

c*[\(RS\\_Nm\\_02515,](#page-22-2) [RS\\_Nm\\_02536\)](#page-23-2)*

<span id="page-102-0"></span>**8.6.2 Optional Interfaces**

the module.

Indication

Msg

<span id="page-102-1"></span>**[SWS\_Nm\_00166]** d

<Bus>Nm\_CheckRemoteSleep

<Bus>Nm\_RequestBus Synchronization

Shutdown

<Bus>Nm\_RequestSynchronizedPnc

<Bus>Nm\_DeactivateTxPnShutdown

object identified by SignalId with the signal referenced by the SignalDataPtr parameter.

receives a PN shutdown message via a <Bus>Nm, then ComM is immediately indicated via ComM\_ Nm\_ForwardSynchronizedPncShutdown to forward the request for a synchronized PNC shutdown of the affected PNCs given by PncBitVectorPtr. Therefore, ComM will immediately release the affected PNC state machines and forward the PNC bit vector to the affected ComM Channels and the corresponding NM channels, respectively. Note: This supports a nearly synchronized PNC shutdown across the PN topology from the top-level PNC coordinator down to

ComM\_Nm.h If an ECU in role of an intermediate PNC coordinator

the subordinated PNC node.

ComM\_Nm.h Notification that the state of all <Bus>Nm has left

PNC Learning Bit has been received.

/ internal PNC request called by Nm.

request per channel called by Nm.

RepeatMessage. This interface is used to indicate by the optional Dynamic PNC-to-channel-mapping feature to indicate that learning phase ends.

4

BswM\_Nm\_CarWakeUpIndication BswM\_Nm.h Function called by Nm to indicate a CarWakeup. Com\_SendSignal Com.h The service Com\_SendSignal updates the signal

ComM\_Nm\_PncLearningBitIndication ComM\_Nm.h Service to indicate that an NM message with set

ComM\_Nm\_UpdateEIRA ComM\_Nm.h Function to indicate the current aggregated external

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of these kind of inter-

ComM\_Nm\_UpdateERA ComM\_Nm.h Function to indicate the current external PNC

Det\_ReportError Det.h Service to report development errors.

NetworkHandleType nmNetworkHandle

5

104 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*API Function Header File Description*

ComM\_Nm\_ForwardSynchronizedPnc

ComM\_Nm\_RepeatMessageLeft

c*[\(RS\\_Nm\\_00150,](#page-20-0) [RS\\_Nm\\_02515\)](#page-22-2)*

<span id="page-103-0"></span>**8.6.3 Configurable Interfaces**

<span id="page-103-1"></span>**8.6.3.1 NmCarWakeUpCallout**

*Service Name* <NmCarWakeUpCallout>

*Syntax* void <NmCarWakeUpCallout> (

)

<span id="page-103-2"></span>**[SWS\_Nm\_00291]** d

*Service ID [hex]* 0x20

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

faces are not fixed because they are configurable.

Shutdown

Indication

4

For details refer to the chapter 5.1.8 "Version Check" in [\[2,](#page-12-4) SWS\_BSWGeneral].

105 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

*Description* Callout function to be called by Nm\_CarWakeUpIndication()

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-104-0"></span>**8.7 Version Check**

c*[\(RS\\_Nm\\_02504\)](#page-21-3)*

*Available via* Nm\_Externals.h

The role of the *Basic functionality* of the **Nm** is to act as a dispatcher of functions between the ComM and the Bus Specific NM modules. Therefore, no sequence diagram

Figure shows the sequence diagram for the shutdown of network of the *NM*

106 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-105-0"></span>**9 Sequence diagrams**

<span id="page-105-2"></span>**9.2 Seq of NM Coordinator functionality**

<span id="page-105-1"></span>**9.1 Basic functionality**

*Coordinator* functionality.

is provided.

«module» CanNm

Network Mode Normal Operation

Prepare Bus-Sleep Mode

Bus-Sleep Mode

Timer expires ()

Timer expires ()

Network Mode Ready Sleep

«module» FrNm

Network Mode Normal Operation

Nm\_RemoteSleepIndication(NetworkHandleType)

Nm\_RemoteSleepIndication(NetworkHandleType)

Start shutdown timers()

Shutdown timer expires()

FrNm\_NetworkRelease(Std\_ReturnType,

Nm\_SynchronizationPoint(NetworkHandleType)

FrNm\_RequestBusSynchronization(Std\_ReturnType,

NetworkHandleType)

NetworkHandleType)

Network Mode Ready Sleep

Repetition cycle boundary()

Last repetition cycle finished()

Repetition cycle boundary()

Bus Sleep Mode

CanNm\_NetworkRelease(Std\_ReturnType,

CanNm\_RequestBusSynchronization(Std\_ReturnType,

FrSM\_RequestComMode(ComM\_ModeType,

Nm\_PrepareBusSleepMode(NetworkHandleType)

CanSM\_RequestComMode(Std\_ReturnType, NetworkHandleType,

**Figure 9.1: Nm Coordination**

107 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

Nm\_BusSleepMode(NetworkHandleType)

CanSM\_RequestComMode(Std\_ReturnType, NetworkHandleType,

NetworkHandleType)

NetworkHandleType)

ComM\_ModeType)

ComM\_ModeType)

Shutdown timer expires()

NetworkHandleType)

Nm\_BusSleepMode(NetworkHandleType)

«module» ComM

 

Nm\_NetworkRelease(Std\_ReturnType,

 

 

-

-

[FlexRay]

[CAN]

ComM\_Nm\_PrepareBusSleepMode (NetworkHandleType)

ComM\_Nm\_BusSleepMode (NetworkHandleType)

 

 

NetworkHandleType)

par synchronous NM shutdown

ComM\_Nm\_BusSleepMode (NetworkHandleType)

«module» Nm

AUTOSAR CP R22-11

«module» FrSm

«module» CanSM

<span id="page-107-0"></span>**9.3 Sequence of Partial network functionality**

via call of UdpNm\_SoAdIfTriggerTransmit

communincation stack

ured in FrIf

of NM PDU

stack:

The following sequence diagram shows the interaction between **Nm** and the **CanIf** module as example. The following deviations has to be considered if using FlexRay

• FrNm has no ECUC parameter similar to CanNmAllNmMessagesKeepAwake

• FrNm needs to check ECUC parameter FrIfImmediate of the NM PDU config-

• If using FrNm, the NM Pdu is always fechted via FrNm\_TriggerTransmit. There is no ECUC parameter similar to CanIfTxPduTriggerTransmit

• The UdpNm module interacts with the SoAd (and NOT with the EthIf). Therefore UdpNm has to call SoAd\_IfTransmit to trigger a transmission of a NM PDU. The SoAd has to call UdpNm\_SoAdIfRxIndication to indicate the reception

• UpdNm needs to the check the ECUC parameter SoAdBswModules/- SoAdIfTriggerTransmit of the SoAd, to determine if the NM PDU is fetched

108 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

The following deviations have to be considered if using an Ethernet communication

**Figure 9.2: Partial Network functionality (part 1)**

109 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Figure 9.3: Partial Network functionality (part 2)**

110 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Figure 9.4: Partial Network functionality (part 3)**

111 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Figure 9.5: Partial Network functionality (part 4)**

112 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-112-0"></span>**10 Configuration specification**

[10.5](#page-135-0) specifies published information of the Nm.

<span id="page-112-1"></span>**10.1 How to read this chapter**

<span id="page-112-2"></span>**10.2 Configuration parameters**

SWS\_BSWGeneral]

The following chapter contains tables of all configuration parameters and switches used to determine the functional units of the Generic Network Management Interface.

In general, this chapter defines configuration parameters and their clustering into containers. [section](#page-112-1) [10.1](#page-112-1) describes fundamentals. [section](#page-112-2) [10.2,](#page-112-2) [section](#page-114-0) [10.3](#page-114-0) and [section](#page-125-0) [10.4](#page-125-0) specifies the structure (containers) and the parameters of the Nm. The [section](#page-135-0)

> CanNm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrNm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

UdpNm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939Nm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

+module

**Figure 10.1: Network Management Overview**

For details refer to the [\[2,](#page-12-4) chapter 10.1 "Introduction to configuration specification" in

The following Chapters summarize all configuration parameters for the Nm. The de-

Note that the behavior and configuration of Nm is closely dependent on the behavior

113 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

tailed meanings of most parameters are described in [chapter](#page-38-0) [7](#page-38-0) and [chapter](#page-73-0) [8.](#page-73-0)

and configuration of the different bus specific NM modules used.

+module

+module

+module

The default values of configuration parameters are denoted as bold.

AUTOSARParameterDefinition: EcucDefinitionCollection

<span id="page-113-1"></span>channel(s). The channel parameter shall be harmonized within

NmGlobalConstants: EcucParamConfContainerDef

NmGlobalProperties: EcucParamConfContainerDef

NmGlobalFeatures: EcucParamConfContainerDef

NmEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

<span id="page-113-0"></span>**10.2.1 Nm**

**Included Containers**

**SWS Item [ECUC\_Nm\_00243]**

**Description** The Generic Network Management Interface module

[NmChannelConfig](#page-127-2) 1..\* This container contains the configuration (parameters) of the bus

[NmGlobalConfig](#page-114-2) 1 This container contains all global configuration parameters of the Nm Interface.

> NmGlobalConfig: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

> NmChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Figure 10.2: Nm configuration container overview**

114 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

the whole communication stack.

+subContainer

+subContainer

+subContainer

+reference

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-PRE-COMPILE

+container

+container

**Container Name Multiplicity Scope / Dependency**

**Module Name** Nm

**Post-Build Variant Support** false

Nm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-114-0"></span>**10.3 Global configurable parameters**

**Description** This container contains all global configuration parameters of the Nm Interface.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

115 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-114-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Reference to EcucPartition, where Nm module is assigned to.

**SWS Item [ECUC\_Nm\_00196] Container Name** NmGlobalConfig

**SWS Item [ECUC\_Nm\_00245] Parameter Name** NmEcucPartitionRef **Parent Container** [NmGlobalConfig](#page-114-2)

**Type** Reference to EcucPartition

**Container Name Multiplicity Scope / Dependency**

<span id="page-114-1"></span>**10.3.1 NmGlobalConfig**

**Parent Container** [Nm](#page-113-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

[NmGlobalConstants](#page-115-1) 1 – [NmGlobalFeatures](#page-119-1) 1 – [NmGlobalProperties](#page-116-2) 1 –

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Configuration Parameters**

<span id="page-115-1"></span>**Figure 10.3: NmGlobalConfig overview**

116 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-115-0"></span>**10.3.2 NmGlobalConstants**

**Description** –

**Configuration Parameters**

**SWS Item [ECUC\_Nm\_00198] Container Name** NmGlobalConstants **Parent Container** [NmGlobalConfig](#page-114-2)

**SWS Item [ECUC\_Nm\_00201] Parameter Name** NmNumberOfChannels **Parent Container** [NmGlobalConstants](#page-115-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-116-0"></span>**10.3.3 NmGlobalProperties**

**Description** –

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Configuration Parameters**

**SWS Item [ECUC\_Nm\_00199] Container Name** NmGlobalProperties **Parent Container** [NmGlobalConfig](#page-114-2)

**SWS Item [ECUC\_Nm\_00205] Parameter Name** NmCycletimeMainFunction **Parent Container** [NmGlobalProperties](#page-116-2)

**Type** EcucFloatParamDef

<span id="page-116-2"></span><span id="page-116-1"></span>seconds.

**Description** Number of NM channels allowed within one ECU.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** The period between successive calls to the Main Function of the NM Interface in

**Post-build time** –

**Post-build time** –

117 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

MainFunction shall be configured.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: If NmCoordinatorSupportEnabled is set to TRUE, then the NmCycletime

**SWS Item [ECUC\_Nm\_00203] Parameter Name** NmDevErrorDetect **Parent Container** [NmGlobalProperties](#page-116-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** 0 .. 63 **Default value** 0

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_Nm\_00251] Parameter Name** NmPnEiraCalcEnabled **Parent Container** [NmGlobalProperties](#page-116-2)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**SWS Item [ECUC\_Nm\_00252] Parameter Name** NmPncBitVectorOffset **Parent Container** [NmGlobalProperties](#page-116-2)

**Type** EcucIntegerParamDef

**Description** Switches the development error detection and notification on or off.

<span id="page-117-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Parameter to configure the offset in bytes of the PNC bit vector that contains the PNC

**Post-build time** –

**Description** Specifies if NmIf calculates the PNC request information for internal and external

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

118 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

true: PN request are calculated false: PN request are not calculated

EiraCalcEnabled to TRUE.

requests (EIRA)

requests, which is transmitted within NM PDU by the corresponding <Bus>Nm.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-117-0"></span>VectorOffset + NmPncBitVectorLength == NM PduLength.

dependency: This parameter is only valid if NmPartialNetworkSupportEnabled is set to TRUE. NmPncBitVectorOffset == Number of <Bus>Nm Sytem Bytes OR NmPncBit

Note: A PNC coordinator (NmPnEraCalcEnabled set to TRUE) has always set NmPn

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

4

**Description** Specifies the runtime of the reset time in seconds. This reset time is valid for the reset

channel. Thus it is a global config parameter.

**Post-build time** –

**Post-build time** –

**Description** Specifies the duration in seconds of the retransmission phase of a PN shutdown

**Post-build time** –

**Post-build time** –

5

119 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-118-1"></span>DataCycle \* FR Cycle Time

**Parameter Name** NmPnShutdownMessageRetransmissionDuration

**Post-build time** –

<span id="page-118-0"></span>shall be set to TRUE.

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** –

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Nm\_00260]**

**Parent Container** [NmGlobalProperties](#page-116-2)

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Nm\_00250] Parameter Name** NmPnResetTime **Parent Container** [NmGlobalProperties](#page-116-2)

**Type** EcucFloatParamDef **Range** [0.001 .. 65535]

**Link time** X VARIANT-LINK-TIME

dependency: This parameter can only be set to TRUE if NmPartialNetworkSupport Enabled is set to TRUE. If NmPnEraCalcEnabled is set to TRUE than this parameter

of PNC requests in the EIRA and in the ERA. The value shall be the same for every

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: This parameter is only valid if NmPartialNetworkSupportEnabled is set to TRUE. NmPnResetTime > <Can|Udp>NmMsgCycleTime NmPnResetTime > FrNm

message. A retransmission shall be performed per affected NM channel, as long as the PN shutdown message could not be successfully sent and the retransmission timer is

running. The value shall be a multiple integral NmMainFunctionPeriod.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: Only valid NmSynchronizedPncShutdownEnabled == TRUE. NmPn

ShutdownMessageRetransmissionDuration <= NmPnResetTime.

**Pre-compile time** X All Variants

**Link time** –

<span id="page-119-1"></span>**Post-build time** –

**Description** Pre-processor switch for enabling bus synchronization support of the <Bus>Nms. This feature is required for NM Coordinator nodes only.

**Link time** –

**Post-build time** –

120 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Pre-compile time** X All Variants

dependency: This parameter must be enabled if NmCoordinatorSupportEnabled is

4

**Description** Pre-processor switch for enabling Version Info API support.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Nm\_00200] Container Name** NmGlobalFeatures **Parent Container** [NmGlobalConfig](#page-114-2)

**SWS Item [ECUC\_Nm\_00208]**

**Parent Container** [NmGlobalFeatures](#page-119-1)

**Type** EcucBooleanParamDef

**Parameter Name** NmBusSynchronizationEnabled

enabled.

<span id="page-119-0"></span>**10.3.4 NmGlobalFeatures**

**Description** –

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Nm\_00204] Parameter Name** NmVersionInfoApi **Parent Container** [NmGlobalProperties](#page-116-2)

**Type** EcucBooleanParamDef

**Description** Name of the callout function to be called if Nm\_CarWakeUpIndication() is called. If this

**Post-build time** –

**Post-build time** –

**Description** Enables or disables CWU detection. FALSE - CarWakeUp not supported TRUE - Car

<span id="page-120-1"></span>**Post-build time** –

**Description** Pre-processor switch for enabling the Communication Control support.

**Link time** –

**Post-build time** –

121 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Pre-compile time** X All Variants

WakeUp supported

<span id="page-120-0"></span>parameter is not configured, the Nm will call BswM\_Nm\_CarWakeUpIndication.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-120-2"></span>dependency: only available if NmCarWakeUpRxEnabled == TRUE

**SWS Item [ECUC\_Nm\_00234] Parameter Name** NmCarWakeUpCallout **Parent Container** [NmGlobalFeatures](#page-119-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Nm\_00210] Parameter Name** NmComControlEnabled **Parent Container** [NmGlobalFeatures](#page-119-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Nm\_00235] Parameter Name** NmCarWakeUpRxEnabled **Parent Container** [NmGlobalFeatures](#page-119-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**SWS Item [ECUC\_Nm\_00206]**

**Parent Container** [NmGlobalFeatures](#page-119-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Nm\_00240] Parameter Name** NmCoordinatorSyncSupport

**Parent Container** [NmGlobalFeatures](#page-119-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Nm\_00246]**

**Parent Container** [NmGlobalFeatures](#page-119-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Parameter Name** NmCoordinatorSupportEnabled

**Description** Pre-processor switch for enabling NM Coordinator support.

<span id="page-121-1"></span>Enabled set to FALSE.

**Description** Enables/disables the coordinator synchronisation support.

<span id="page-121-2"></span>Enabled is TRUE.

**Parameter Name** NmDynamicPncToChannelMappingSupport

<span id="page-121-0"></span>**Pre-compile time** X All Variants

dependency: Only valid if at least one NM channel exists which has NmPassiveMode

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic

**Pre-compile time** X All Variants

dependency: NmCoordinatorSyncSupport shall only be valid if NmCoordinatorSupport

**Link time** –

**Post-build time** –

**Post-build time** –

**Description** Precompile time switch to enable the dynamic PNC-to-channel-mapping handling.

PNC-to-channel-mapping is enabled

**Link time** –

**Post-build time** –

122 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Tags:** atp.Status=draft

**SWS Item [ECUC\_Nm\_00237] Parameter Name** NmGlobalCoordinatorTime **Parent Container** [NmGlobalFeatures](#page-119-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Nm\_00253]**

**Parent Container** [NmGlobalFeatures](#page-119-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Nm\_00214] Parameter Name** NmPduRxIndicationEnabled

**Parent Container** [NmGlobalFeatures](#page-119-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** NmPartialNetworkSupportEnabled

**Description** This parameter defines the maximum shutdown time of a connected and coordinated NM-Cluster. Note:This includes nested connections.

<span id="page-122-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: NmGlobalCoordinatorTime shall only be valid if NmCoordinatorSupport

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: This parameter can only be set to TRUE if NmCoordinatorSupport

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-122-1"></span>Enabled is TRUE.

**Description** Pre-processor switch for enabling the Nm Partial Network support.

**Post-build time** –

**Post-build time** –

<span id="page-122-2"></span>Enabled is set to FALSE.

**Description** Pre-processor switch for enabling the PDU Rx Indication.

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

5

123 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-123-1"></span>4

**Post-build time** –

**Description** Pre-processor switch for enabling Remote Sleep Indication support. This feature is

**Link time** –

**Post-build time** –

**Description** Pre-processor switch for enabling the Network Management state change notification.

**Link time** –

**Post-build time** –

FALSE: synchronized PNC shutdown is disabled TRUE: synchronized PNC shutdown is enabled

**Post-build time** –

5

124 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-123-0"></span>MappingSupport == TRUE

**Description** Enables or disables support of synchronized PNC shutdown.

**Pre-compile time** X All Variants

required for a Gateway or Nm Coordinator functionality.

**Pre-compile time** X All Variants

Note that this feature should not be used if all NM channels have Passive Mode

dependency: If NmCoordinatorSupportEnabled == TRUE then NmRemoteSleepInd

dependency: NmStateChangeIndEnabled = TRUE if NmDynamicPncToChannel

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Nm\_00249]**

**Parent Container** [NmGlobalFeatures](#page-119-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false

**Multiplicity Configuration Class**

**Parameter Name** NmSynchronizedPncShutdownEnabled

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Nm\_00215] Parameter Name** NmStateChangeIndEnabled

**Parent Container** [NmGlobalFeatures](#page-119-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**SWS Item [ECUC\_Nm\_00207]**

**Parent Container** [NmGlobalFeatures](#page-119-1)

**Type** EcucBooleanParamDef

**Parameter Name** NmRemoteSleepIndEnabled

enabled.

<span id="page-123-2"></span>Enabled = TRUE

4

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

125 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-124-0"></span>Enabled is set to TRUE.

**Description** Pre-processor switch for enabling User Data support.

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Nm\_00211] Parameter Name** NmUserDataEnabled **Parent Container** [NmGlobalFeatures](#page-119-1)

**Type** EcucBooleanParamDef

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: This parameter can only be set to TRUE if NmPartialNetworkSupport

<span id="page-125-0"></span>126 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

> defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

> defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

**10.4 Channel configurable parameters**

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

+subContainer

NmComMChannelRef: EcucReferenceDef requiresSymbolicNameValue = true

NmCoordClusterIndex: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 255

lowerMultiplicity = 0 upperMultiplicity = 1

NmSynchronizingNetwork: EcucBooleanParamDef

NmActiveCoordinator: EcucBooleanParamDef

NmChannelSleepMaster: EcucBooleanParamDef

NmComUserDataSupport: EcucBooleanParamDef

NmGenericBusNmConfig: EcucParamConfContainerDef

+choice

EcucBooleanParamDef NmStateReportSignalRef:

+reference

+parameter

+parameter

+parameter

**Figure 10.4: NmChannelConfig overview**

127 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

min = 0 max = INF

+parameter

NmGenericBusNmShutdownTime: EcucFloatParamDef

NmGenericBusNmPrefix: EcucStringParamDef

+parameter

NmStateReportEnabled:

NmPnFilterMaskByte: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 63

NmPncBitVectorLength: EcucIntegerParamDef

min = 0 max = 63 defaultValue = 0

+parameter

+subContainer

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

<span id="page-126-0"></span>**10.4.1 NmChannelConfig**

NmChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

AUTOSAR CP R22-11

NmStandardBusType: EcucEnumerationParamDef

EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

min = 0 max = 62

min = 0 max = 255 defaultValue = 0

NmPnEraCalcEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

NmPnFilterMaskByteIndex: EcucIntegerParamDef

NmPnFilterMaskByteValue: EcucIntegerParamDef

NmStandardBusNmConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

+parameter

NmPassiveModeEnabled: EcucBooleanParamDef

NmDynamicPncToChannelMappingEnabled: EcucBooleanParamDef

NmPnEnabled: EcucBooleanParamDef

NmBusType: EcucChoiceContainerDef

+parameter

+parameter

+parameter

+destination

**SWS Item [ECUC\_Nm\_00197] Container Name** NmChannelConfig

**SWS Item [ECUC\_Nm\_00236] Parameter Name** NmActiveCoordinator **Parent Container** [NmChannelConfig](#page-127-2)

**Type** EcucBooleanParamDef

**Description** This container contains the configuration (parameters) of the bus channel(s). The

**Description** This parameter indicates whether a NM channel - part of a Nm Coordination cluster -

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter shall be set to indicate if the sleep of this network can be absolutely

**Post-build time** –

5

128 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-127-0"></span>BUSNM\_LOCALNM (i.e. no passive coordination for this type).

Coordinator = FALSE).

<span id="page-127-2"></span>channel parameter shall be harmonized within the whole communication stack.

<span id="page-127-1"></span>will be coordinated actively (NmActiveCoordinator = TRUE) or passively (NmActive

dependency: If the NmCoordinatorSyncSupport is set to true this feature is available. Only one channel per Coordination cluster can have NmActiveCoordinator = FALSE. This parameter is mandatory if this channel belongs to a Coordination cluster (see ECUC\_Nm\_00221). Value cannot be set to FALSE in case BusNmType is set to NM\_

decided by the local node only and that no other nodes can oppose that decision. If this parameter is set to TRUE, the Nm shall assume that the channel is always ready to go to sleep and that no calls to Nm\_RemoteSleepIndication or Nm\_RemoteSleep

If this parameter is set to FALSE, the Nm shall not assume that the network is ready to

Cancellation will be made from the <Bus>Nm representing this channel.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

sleep until a call has been made to Nm\_RemoteSleepCancellation.

**Parent Container** [Nm](#page-113-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Nm\_00227] Parameter Name** NmChannelSleepMaster **Parent Container** [NmChannelConfig](#page-127-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Configuration Parameters**

dependency: If the parameter NmCoordClusterIndex is not defined, this parameter is

4

**Description** This parameter indicates whether on a NM channel user data is accessed via Com

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** If this parameter is undefined for a channel, the corresponding bus does not belong to

**Post-build time** –

**Post-build time** –

<span id="page-128-1"></span>5

129 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

be FALSE for this channel.

**Parameter Name** NmDynamicPncToChannelMappingEnabled

an NM coordination cluster.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: NmComUserDataSupport shall be equal to <Bus>NmComUserData

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: If NmCoordClusterIndex is defined than NmPassiveModeEnabled has to

signals or by SetUserData API.

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Nm\_00248]**

**Parent Container** [NmChannelConfig](#page-127-2)

**SWS Item [ECUC\_Nm\_00221] Parameter Name** NmCoordClusterIndex **Parent Container** [NmChannelConfig](#page-127-2)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Nm\_00241] Parameter Name** NmComUserDataSupport **Parent Container** [NmChannelConfig](#page-127-2)

**Type** EcucBooleanParamDef

not valid.

<span id="page-128-0"></span>Support

4 **Description** Channel-specific parameter to enable the dynamic PNC-to-channel-mapping feature.

PNC-to-channel-mapping is enabled

**Post-build time** –

**Description** This parameter indicates whether a NM channel is active,e.g. can request

**Link time** –

**Post-build time** –

**Description** Parameter to configure the length of the PNC bit request information in bytes, which is

**Post-build time** –

130 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-129-0"></span>transmitted within NM PDU by the corresponding <Bus>Nm.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: This parameter is only valid if NmPartialNetworkSupportEnabled is set to

**Pre-compile time** X All Variants

kept awake by other ECUs.

**Tags:** atp.Status=draft

TRUE

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 63 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

TRUE.

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Nm\_00258] Parameter Name** NmPncBitVectorLength **Parent Container** [NmChannelConfig](#page-127-2)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**SWS Item [ECUC\_Nm\_00242] Parameter Name** NmPassiveModeEnabled **Parent Container** [NmChannelConfig](#page-127-2)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Type** EcucBooleanParamDef

False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: Shall only be TRUE if NmDynamicPncToChannelMappingSupport is

communication and keep the bus awake, or passive, e.g. can just be woken up and

dependency: if ComMNmVariant == FULL then NmPassiveModeEnabled = FALSE; NmPassiveModeEnabled shall be equal to <Bus>NmPassiveModeEnabled

**SWS Item [ECUC\_Nm\_00254] Parameter Name** NmPnEnabled **Parent Container** [NmChannelConfig](#page-127-2)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Nm\_00231] Parameter Name** NmStateReportEnabled **Parent Container** [NmChannelConfig](#page-127-2)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Nm\_00259] Parameter Name** NmPnEraCalcEnabled **Parent Container** [NmChannelConfig](#page-127-2)

**Type** EcucBooleanParamDef

<span id="page-130-0"></span>TRUE.

<span id="page-130-2"></span>TRUE.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** If this parameter is true, then this NM channel supports Partial Networking.

**Post-build time** –

**Post-build time** –

**Description** Specifies if NmIf calculates the PN request information for external requests. (ERA)

**Post-build time** –

**Post-build time** –

**Description** Specifies if the NMS shall be set for the corresponding network. false: No NMS shall

**Pre-compile time** X All Variants

be set true: The NMS shall be set

**Link time** –

**Post-build time** –

5

131 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-130-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: This parameter is only valid if NmPartialNetworkSupportEnabled is set to

dependency: This parameter is only valid if NmPartialNetworkSupportEnabled is set to

<span id="page-131-0"></span>4

Support are configured to TRUE.

**Description** If this parameter is true, then this network is a synchronizing network for the NM

SynchronizationPoint() at regular intervals.

**Post-build time** –

**Post-build time** –

**Description** Reference to the signal for setting the NMS by calling Com\_SendSignal for the

**Link time** –

**Post-build time** –

5

132 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Pre-compile time** X All Variants

<span id="page-131-1"></span>respective channel.

**Value Configuration Class Pre-compile time** X All Variants

**Type** Symbolic name reference to ComSignal

dependency: only available if NmStatChangeIndEnabled and NmComUserData

coordination cluster which it belongs to. The network is expected to call Nm\_

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: If the parameter NmCoordClusterIndex is not defined, this parameter is not valid. Only one network can be configured as synchronizing network (Nm SynchronizingNetwork = TRUE) per coordination cluster (same NmCoordClusterIndex value per channel). NmSynchronizingNetwork can only be set to true if NmActive Coordinator is true for all networks which have the same NmCoordClusterIndex.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Nm\_00232] Parameter Name** NmStateReportSignalRef **Parent Container** [NmChannelConfig](#page-127-2)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Nm\_00217] Parameter Name** NmComMChannelRef **Parent Container** [NmChannelConfig](#page-127-2)

**Description** Reference to the corresponding ComM Channel.

**Type** Symbolic name reference to ComMChannel

**Value Configuration Class**

**SWS Item [ECUC\_Nm\_00223] Parameter Name** NmSynchronizingNetwork **Parent Container** [NmChannelConfig](#page-127-2)

**Type** EcucBooleanParamDef

dependency: Signal must be configured in COM. Only available if NmStateReport

<span id="page-132-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

TRUE, NmPnFilterMaskByteIndex < NmPncBitVectorLength.

<span id="page-132-3"></span>5

133 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

dependency: This parameter is only valid if NmPartialNetworkSupportEnabled is set to

4

**Link time** – **Post-build time** –

Enabled == true

[NmPnFilterMaskByte](#page-132-1) 0..63 Information for the filter of the PNC bit vector.

<span id="page-132-2"></span>**Post-build time** –

**Description** Index of the filter mask byte. Specifies the position within the filter mask byte array.

**Post-build time** –

**Container Name Multiplicity Scope / Dependency**

**Description** Information for the filter of the PNC bit vector.

**Scope / Dependency** scope: local

<span id="page-132-0"></span>**10.4.2 NmPnFilterMaskByte**

**Multiplicity Configuration Class**

**Multiplicity** 1

**Multiplicity** 1

**Range** 0 .. 255

**Range** 0 .. 62 **Default value** –

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Nm\_00257] Parameter Name** NmPnFilterMaskByteValue **Parent Container** [NmPnFilterMaskByte](#page-132-1)

**Type** EcucIntegerParamDef

**Description** Parameter to configure the filter mask byte.

**Configuration Parameters**

**Value Configuration Class**

[NmBusType](#page-133-2) 1 –

**SWS Item [ECUC\_Nm\_00255] Container Name** NmPnFilterMaskByte **Parent Container** [NmChannelConfig](#page-127-2)

**SWS Item [ECUC\_Nm\_00256] Parameter Name** NmPnFilterMaskByteIndex **Parent Container** [NmPnFilterMaskByte](#page-132-1)

**Type** EcucIntegerParamDef

**Included Containers**

4

**Post-build time** –

**Description** The prefix which identifies the generic <Bus>Nm. This will be used to determine the

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

134 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-133-3"></span>API name to be called by Nm for the provided interfaces of the <Bus>Nm. This string will used for the module prefix before the "\_" character in the API call name.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: This parameter is only valid if NmPartialNetworkSupportEnabled is set to

**Default value** 0

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Nm\_00218] Choice Container Name** NmBusType **Parent Container** [NmChannelConfig](#page-127-2)

[NmGenericBusNmConfig](#page-133-3) 0..1 – [NmStandardBusNmConfig](#page-134-4) 0..1 –

<span id="page-133-1"></span>**10.4.4 NmGenericBusNmConfig**

**Parent Container** [NmBusType](#page-133-2)

**Description** –

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Configuration Parameters**

**SWS Item [ECUC\_Nm\_00225] Container Name** NmGenericBusNmConfig

**SWS Item [ECUC\_Nm\_00219] Parameter Name** NmGenericBusNmPrefix **Parent Container** [NmGenericBusNmConfig](#page-133-3)

**Type** EcucStringParamDef

<span id="page-133-2"></span>TRUE.

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**No Included Containers**

<span id="page-133-0"></span>**10.4.3 NmBusType**

**Container Choices**

**Description** –

<span id="page-134-1"></span>4

**Post-build time** –

**Post-build time** –

**Description** Identifies the bus type of the channel for standard AUTOSAR <Bus>Nms and is used to

NM\_BUSNM\_CANNM CAN bus NM\_BUSNM\_FRNM FlexRay bus

<span id="page-134-3"></span>5

135 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

Ethernet bus' NM is UdpNm !

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-134-4"></span><span id="page-134-2"></span>determine which set of API calls to be called by Nm for the <Bus>Nms. Note: The

NM\_BUSNM\_J1939NM J1939 bus (address claiming) NM\_BUSNM\_LOCALNM Local Bus (e.g. LIN bus)

**Link time** X VARIANT-LINK-TIME

NM\_BUSNM\_UDPNM Ethernet bus (using UDP)

**Description** This parameter shall be used to calculate shutdown delay time.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-134-0"></span>**10.4.5 NmStandardBusNmConfig**

**Parent Container** [NmBusType](#page-133-2)

**Description** –

**Multiplicity** 1

**Post-Build Variant Value** false

**Range**

**Configuration Parameters**

**SWS Item [ECUC\_Nm\_00226] Container Name** NmStandardBusNmConfig

**SWS Item [ECUC\_Nm\_00220] Parameter Name** NmStandardBusType **Parent Container** [NmStandardBusNmConfig](#page-134-4)

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_Nm\_00239]**

**Type** EcucFloatParamDef

**Parameter Name** NmGenericBusNmShutdownTime **Parent Container** [NmGenericBusNmConfig](#page-133-3)

**Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: Configuring value to NM\_BUSNM\_LOCALNM is only allowed if NmCoord ClusterIndex for the corresponding channel is defined (i.e channel is coordinated).

4

For details refer to the chapter 10.3 "Published Information" in [\[2,](#page-12-4) SWS\_BSWGeneral].

136 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Post-build time** –

**Scope / Dependency** scope: local

<span id="page-135-0"></span>**10.5 Published Information**

**No Included Containers**

<span id="page-136-0"></span>**A Not applicable requirements**

<span id="page-136-1"></span>**[SWS\_Nm\_NA\_00999] Not applicable requirements** dThese requirements are not applicable to this specification.c*[\(RS\\_Nm\\_00043,](#page-19-9) [RS\\_Nm\\_00137,](#page-20-4) [RS\\_Nm\\_-](#page-20-5) [00142,](#page-20-5) [RS\\_Nm\\_00144,](#page-20-6) [RS\\_Nm\\_00145,](#page-20-7) [RS\\_Nm\\_00146,](#page-20-8) [RS\\_Nm\\_00152,](#page-21-8) [RS\\_Nm\\_-](#page-22-4) [02517,](#page-22-4) [RS\\_Nm\\_02550,](#page-23-10) [RS\\_Nm\\_02519,](#page-22-7) [SRS\\_BSW\\_00004,](#page-24-4) [SRS\\_BSW\\_00005,](#page-24-5) [SRS\\_BSW\\_00006,](#page-24-6) [SRS\\_BSW\\_00007,](#page-24-7) [SRS\\_BSW\\_00009,](#page-24-8) [SRS\\_BSW\\_00010,](#page-24-9) [SRS\\_-](#page-25-2) [BSW\\_00160,](#page-25-2) [SRS\\_BSW\\_00161,](#page-25-3) [SRS\\_BSW\\_00162,](#page-25-4) [SRS\\_BSW\\_00164,](#page-25-5) [SRS\\_-](#page-25-6) [BSW\\_00167,](#page-25-6) [SRS\\_BSW\\_00168,](#page-25-7) [SRS\\_BSW\\_00170,](#page-25-8) [SRS\\_BSW\\_00172,](#page-26-1) [SRS\\_-](#page-26-2) [BSW\\_00300,](#page-26-2) [SRS\\_BSW\\_00302,](#page-26-3) [SRS\\_BSW\\_00304,](#page-26-4) [SRS\\_BSW\\_00305,](#page-26-5) [SRS\\_-](#page-26-6) [BSW\\_00306,](#page-26-6) [SRS\\_BSW\\_00307,](#page-26-7) [SRS\\_BSW\\_00308,](#page-26-8) [SRS\\_BSW\\_00309,](#page-26-9) [SRS\\_-](#page-26-10) [BSW\\_00310,](#page-26-10) [SRS\\_BSW\\_00312,](#page-26-11) [SRS\\_BSW\\_00314,](#page-27-4) [SRS\\_BSW\\_00318,](#page-27-5) [SRS\\_-](#page-27-6) [BSW\\_00321,](#page-27-6) [SRS\\_BSW\\_00325,](#page-27-7) [SRS\\_BSW\\_00328,](#page-27-8) [SRS\\_BSW\\_00331,](#page-27-9) [SRS\\_-](#page-28-4) [BSW\\_00334,](#page-28-4) [SRS\\_BSW\\_00335,](#page-28-5) [SRS\\_BSW\\_00336,](#page-28-6) [SRS\\_BSW\\_00339,](#page-28-7) [SRS\\_-](#page-28-8) [BSW\\_00341,](#page-28-8) [SRS\\_BSW\\_00342,](#page-28-9) [SRS\\_BSW\\_00343,](#page-28-10) [SRS\\_BSW\\_00346,](#page-28-11) [SRS\\_-](#page-28-12) [BSW\\_00347,](#page-28-12) [SRS\\_BSW\\_00350,](#page-29-6) [SRS\\_BSW\\_00351,](#page-29-7) [SRS\\_BSW\\_00360,](#page-29-8) [SRS\\_-](#page-30-3) [BSW\\_00374,](#page-30-3) [SRS\\_BSW\\_00375,](#page-30-4) [SRS\\_BSW\\_00377,](#page-30-5) [SRS\\_BSW\\_00378,](#page-30-6) [SRS\\_-](#page-30-7) [BSW\\_00379,](#page-30-7) [SRS\\_BSW\\_00380,](#page-30-8) [SRS\\_BSW\\_00383,](#page-30-9) [SRS\\_BSW\\_00388,](#page-30-10) [SRS\\_-](#page-31-0) [BSW\\_00389,](#page-31-0) [SRS\\_BSW\\_00390,](#page-31-1) [SRS\\_BSW\\_00392,](#page-31-2) [SRS\\_BSW\\_00393,](#page-31-3) [SRS\\_-](#page-31-4) [BSW\\_00394,](#page-31-4) [SRS\\_BSW\\_00395,](#page-31-5) [SRS\\_BSW\\_00397,](#page-31-6) [SRS\\_BSW\\_00398,](#page-31-7) [SRS\\_-](#page-31-8) [BSW\\_00399,](#page-31-8) [SRS\\_BSW\\_00400,](#page-31-9) [SRS\\_BSW\\_00401,](#page-32-2) [SRS\\_BSW\\_00402,](#page-32-3) [SRS\\_-](#page-32-4) [BSW\\_00403,](#page-32-4) [SRS\\_BSW\\_00404,](#page-32-5) [SRS\\_BSW\\_00406,](#page-32-6) [SRS\\_BSW\\_00408,](#page-32-7) [SRS\\_-](#page-32-8) [BSW\\_00409,](#page-32-8) [SRS\\_BSW\\_00410,](#page-32-9) [SRS\\_BSW\\_00411,](#page-33-3) [SRS\\_BSW\\_00413,](#page-33-4) [SRS\\_-](#page-33-5) [BSW\\_00415,](#page-33-5) [SRS\\_BSW\\_00416,](#page-33-6) [SRS\\_BSW\\_00417,](#page-33-7) [SRS\\_BSW\\_00422,](#page-33-8) [SRS\\_-](#page-33-9) [BSW\\_00423,](#page-33-9) [SRS\\_BSW\\_00426,](#page-34-1) [SRS\\_BSW\\_00427,](#page-34-2) [SRS\\_BSW\\_00428,](#page-34-3) [SRS\\_-](#page-34-4) [BSW\\_00429,](#page-34-4) [SRS\\_BSW\\_00432,](#page-34-5) [SRS\\_BSW\\_00433,](#page-34-6) [SRS\\_BSW\\_00437,](#page-34-7) [SRS\\_-](#page-34-8) [BSW\\_00438,](#page-34-8) [SRS\\_BSW\\_00439,](#page-34-9) [SRS\\_BSW\\_00440,](#page-35-1) [SRS\\_BSW\\_00441,](#page-35-2) [SRS\\_-](#page-35-3) [BSW\\_00447,](#page-35-3) [SRS\\_BSW\\_00448,](#page-35-4) [SRS\\_BSW\\_00449,](#page-35-5) [SRS\\_BSW\\_00451,](#page-35-6) [SRS\\_-](#page-35-7) [BSW\\_00452,](#page-35-7) [SRS\\_BSW\\_00453,](#page-35-8) [SRS\\_BSW\\_00454,](#page-35-9) [SRS\\_BSW\\_00456,](#page-35-10) [SRS\\_-](#page-35-11) [BSW\\_00457,](#page-35-11) [SRS\\_BSW\\_00458,](#page-35-12) [SRS\\_BSW\\_00460,](#page-36-1) [SRS\\_BSW\\_00461,](#page-36-2) [SRS\\_-](#page-36-3) [BSW\\_00462,](#page-36-3) [SRS\\_BSW\\_00463,](#page-36-4) [SRS\\_BSW\\_00464,](#page-36-5) [SRS\\_BSW\\_00465,](#page-36-6) [SRS\\_-](#page-36-7) [BSW\\_00466,](#page-36-7) [SRS\\_BSW\\_00467,](#page-36-8) [SRS\\_BSW\\_00469,](#page-36-9) [SRS\\_BSW\\_00470,](#page-36-10) [SRS\\_-](#page-36-11) [BSW\\_00471,](#page-36-11) [SRS\\_BSW\\_00472,](#page-36-12) [SRS\\_BSW\\_00473,](#page-37-3) [SRS\\_BSW\\_00396,](#page-31-10) [SRS\\_-](#page-37-4)*

*[BSW\\_00477,](#page-37-4) [SRS\\_BSW\\_00479,](#page-37-5) [SRS\\_BSW\\_00480,](#page-37-6) [SRS\\_BSW\\_00481\)](#page-37-7)*

137 of 137 Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface