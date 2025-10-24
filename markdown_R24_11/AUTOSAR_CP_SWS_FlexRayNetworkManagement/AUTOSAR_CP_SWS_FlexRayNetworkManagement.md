• Changed lower layer to LSduR

• Changes to Partial Networking

parameters

shutdown.

RS\_Nm

5

1 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

• Minor corrections

• Traceability changes

• Changed occurrences of

FrNmPassiveModeEnabled.

• Changes to Synchronized PNC

• Uptrace from SRS\_Nm changed to

• Fixed include file for callback functions

• Note added under [\[SWS\\_FrNm\\_00492\]](#page-26-0)

FRNM\_PASSIVE\_MODE\_ENABLED to

• Removed all HandleId configuration

<span id="page-0-0"></span>**Document Title** Specification of FlexRay Network

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 28

Management

• Chapter 7.12 Error detection removed

• [\[SWS\\_FrNm\\_00056\]](#page-61-0), [\[SWS\\_FrNm\\_00057\]](#page-61-1),

shutdown added.

Chapter 8.6.2 to 8.6.3

• No Content Changes

published

added as input document.

• Removed CBV configuration

• Removed obsolete elements

• Node Detetcion Configuration per

• FrNmActiveWakeupBitEnabled

dependency updated

• Minor corrections with respect to Default

Synchronization

channel

5

2 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

Error Tracer

• Header File Cleanup

• Chapter 7.13 Error notification removed.

[\[SWS\\_FrNm\\_00051\]](#page-61-2) moved to Chapter

• Specification for synchronized PNC

• Configurable interfaces moved from

• PRS\_NetworkManagementProtocol

• Introduced Reliable TxConfirmation

• Multiple function instance updated to use shortname instead of Ids

• Added new Nm notification call for

• Changed Document Status from Final to

4

8.

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

• Clarification on initiatlization of FrNm

• Introduction of Reliable TX Confirmation

• Clarification on FrNmNumberOfClusters

• Clarity on scheduling of MainFunction

• Debugging support marked as obsolete

• Harmonize description of identical API's

• Const usage consistent in specifications

parameters in FrNm were updated with

• Revised configuration parameter related

• Revised Passive Startup requirements

• Corrections for Partial Networking

• Modification in State Chart

more clarifications

to Partial Networking

• Timing dependencies between

• Changes in Header file structure

• Fix file inclusion in Chapter [5](#page-16-0)

• Removed chapter(s) on change

• Fix Mandatory Interfaces

• Editorial changes

documentation

5

3 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

• Correction in Initialization sequence

• Correction of Partial Networking

• API Harmonizations

• Minor corrections

• Minor corrections

aggregation algorithm

• Clarification on

• Update in TriggerTransmit

FrNmPassiveModeEnabled

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

• Fix potential deadlock in repeat

• Fixes in the NM coordinator algorithm

• Formal changes to improve traceability

• Support of CarWakeup in NM user data

• Update [\[SWS\\_FrNm\\_00235\]](#page-62-0), FRNM254

5

• Modified [SWS\_FrNm\_00074],

[\[SWS\\_FrNm\\_00021\]](#page-58-0), [SWS\_FrNm\_00272], [SWS\_FrNm\_00074], [\[SWS\\_FrNm\\_00135\]](#page-24-0), [SWS\_Nm\_00192], [SWS\_FrNm\_00154], [SWS\_FrNm\_00155], [SWS\_FrNm\_00324], [SWS\_FrNm\_03829], [SWS\_FrNm\_00394], [\[SWS\\_FrNm\\_00181\]](#page-42-0), [\[SWS\\_FrNm\\_00229\]](#page-43-0), [SWS\_FrNm\_00066],

• Support of a coordinated shutdown if more than one gateway coordinator is

connected to the same network

• Extension for Partial Network

• Added [SWS\_FrNm\_00066], [\[SWS\\_FrNm\\_00220\]](#page-17-0), [SWS\_FrNm\_00395], [\[SWS\\_FrNm\\_00387\]](#page-74-0), [\[SWS\\_FrNm\\_00388\]](#page-74-1), [\[SWS\\_FrNm\\_00389\]](#page-75-0), [\[SWS\\_FrNm\\_00390\]](#page-75-1), [\[SWS\\_FrNm\\_00391\]](#page-75-2), [\[SWS\\_FrNm\\_00392\]](#page-75-3)

message state

• Clarification regarding FrNmReadySleepCnt and FrNmRepetitionCycle

• Improve PostBuild support

4

Administration

Administration

Administration

5

4 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

4

• Improved configurable handling of bus faults to support a smooth transition to sleep or a resynchronisation of the network to ensure its coherency.

• Multiple variants of network coordination support dual channel and complex

• Relaxed timing constraints of the FrNm

• Incorporation of core partner change

• Updated chapter [8,](#page-61-3) [10](#page-92-0) after changes in

• FlexRay NM machine has been

• Support of Hardware NM Vector of

• Separation of NM vote and data

• FlexRay NM State machine is now

• Document meta information extended

• Small layout adaptations made

• Added [SWS\_FRNM\_00311]

(transmission of NM vote and data can be done with different update intervals)

synchronised to FlexRay communication

[\[SWS\\_FrNm\\_00359\]](#page-73-0), [\[SWS\\_FrNm\\_00106\]](#page-23-0), [\[SWS\\_FrNm\\_00035\]](#page-58-1), [\[SWS\\_FrNm\\_00257\]](#page-83-0)

FlexRay networks

• Legal disclaimer revised

• Legal disclaimer revised

• Layout adaptations

requests for R3.0

BSW UML model

cycle

5

5 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

reworked completely

communication controller

main function

4

2010-02-02 3.1.4 AUTOSAR

2009-02-04 3.1.2 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-07-24 2.1.16 AUTOSAR

Administration

Administration

Administration

Administration

Administration

• FlexRay NM machine has been

• Support of Hardware NM Vector of

• Separation of NM vote and data

• FlexRay NM State machine is now

(transmission of NM vote and data can be done with different update intervals)

synchronised to FlexRay communication

reworked completely

cycle

Administration • Initial Release

6 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

communication controller

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

• Release Notes added

4

2007-01-24 2.1.15 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

7 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-11-0) 12

[2 Acronyms and Abbreviations](#page-12-0) 13

[3 Related documentation](#page-14-0) 15

[4 Constraints and assumptions](#page-15-0) 16

[5 Dependencies to other modules](#page-16-0) 17

[6 Requirements Tracing](#page-18-0) 19

[7 Functional specification](#page-21-0) 22

[7.1 Coordination algorithm](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2 Operational modes](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.1 Bus-Sleep Mode](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.2 Synchronize Mode](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.3 Network Mode](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.3.1 Repeat Message State](#page-26-1) . . . . . . . . . . . . . . . . . 27 [7.2.3.2 Normal Operation State](#page-27-0) . . . . . . . . . . . . . . . . 28 [7.2.3.3 Ready Sleep State](#page-28-0) . . . . . . . . . . . . . . . . . . . 29

[7.3 Network states](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.4 UML State Chart Diagram](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.5 Initialization and Startup](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.6 Communication](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.6.1 General requirements](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . 32 [7.6.2 FlexRay NM-PDU format](#page-33-0) . . . . . . . . . . . . . . . . . . . . 34 [7.6.2.1 FlexRay NM-Data PDU format](#page-33-1) . . . . . . . . . . . . 34 [7.6.2.2 FlexRay NM-Vote PDU format](#page-36-0) . . . . . . . . . . . . . 37 [7.6.2.3 Combination of NM-PDUs](#page-36-1) . . . . . . . . . . . . . . . 37 [7.6.3 FlexRay NM-PDU transmission](#page-37-0) . . . . . . . . . . . . . . . . . 38 [7.6.4 FlexRay NM-PDU reception](#page-37-1) . . . . . . . . . . . . . . . . . . . 38 [7.6.5 Functional requirements on FrNm API](#page-37-2) . . . . . . . . . . . . . 38 [7.7 Execution](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.7.1 FlexRay NM-Main Function structure](#page-39-0) . . . . . . . . . . . . . 40 [7.7.2 FlexRay NM-MainFunction execution](#page-40-0) . . . . . . . . . . . . . 41 [7.8 Additional Features](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.8.1 Cluster size](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.8.2 Detection of Remote Sleep Indication \(optional\)](#page-42-3) . . . . . . . 43

8 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

[3.1 Input documents & related standards and norms](#page-14-1) . . . . . . . . . . . . 15 [3.2 Related specification](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[4.1 Limitations](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.2 Applicability to car domains](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . 16

[5.1 File structure](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.1.1 Code file structure](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . 18

**Contents**

[7.8.3 Detection of Nodes \(optional\)](#page-43-1) . . . . . . . . . . . . . . . . . . 44 [7.8.4 User data \(optional\)](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . 45 [7.8.5 Passive Node Configuration \(optional\)](#page-45-0) . . . . . . . . . . . . . 46 [7.8.6 NM PDU Rx Indication \(optional\)](#page-46-0) . . . . . . . . . . . . . . . . 47 [7.8.7 State change notification \(optional\)](#page-46-1) . . . . . . . . . . . . . . . 47 [7.8.8 Dual FlexRay Channel PDU support \(optional\)](#page-46-2) . . . . . . . . 47 [7.8.9 Car Wakeup \(optional\)](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . 48 [7.8.9.1 Rx Path](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.8.9.2 Tx Path](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.8.10 Coordinated Bus Shutdown \(optional\)](#page-49-0) . . . . . . . . . . . . . 50 [7.8.11 Extension for Partial Network \(optional\)](#page-50-0) . . . . . . . . . . . . 51 [7.8.11.1 RX-Path](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.8.11.2 TX-Path](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . 54

[7.8.11.3 Handling of Internal Requested Partial Network Clus-](#page-54-0)

[7.9 Schedule details](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.9.1 FlexRay NM Cycle requirements](#page-56-0) . . . . . . . . . . . . . . . . 57 [7.9.2 NM-Message scheduled requirements](#page-57-0) . . . . . . . . . . . . . 58 [7.10 Transmission Error Handling](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . . . 59 [7.11 Error Classification](#page-58-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [7.11.1 Development Errors](#page-58-4) . . . . . . . . . . . . . . . . . . . . . . . 59 [7.11.2 Runtime Errors](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [7.11.3 Production Errors](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . 60 [7.11.4 Extended Production Errors](#page-59-2) . . . . . . . . . . . . . . . . . . . 60 [7.12 Version check](#page-59-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [7.13 Send ActiveWakeupBit in CBV](#page-59-4) . . . . . . . . . . . . . . . . . . . . . . . 60 [7.14 Security Events](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61

[8 API specification](#page-61-3) 62

[8.1 Imported types](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.2 Type definitions](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.2.1 Generic NM Type Definitions](#page-62-3) . . . . . . . . . . . . . . . . . . 63 [8.2.2 FlexRay NM specific Type Definitions](#page-62-4) . . . . . . . . . . . . . 63 [8.2.2.1 FrNm\\_ConfigType](#page-62-5) . . . . . . . . . . . . . . . . . . . 63

[8.3 Function definitions](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [8.3.1 FrNm\\_Init](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [8.3.2 FrNm\\_PassiveStartUp](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . 65 [8.3.3 FrNm\\_NetworkRequest](#page-64-1) . . . . . . . . . . . . . . . . . . . . . 65 [8.3.4 FrNm\\_NetworkRelease](#page-65-0) . . . . . . . . . . . . . . . . . . . . . 66 [8.3.5 FrNm\\_SetUserData](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . 67 [8.3.6 FrNm\\_GetUserData](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . 67 [8.3.7 FrNm\\_GetPduData](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . 68 [8.3.8 FrNm\\_RepeatMessageRequest](#page-68-0) . . . . . . . . . . . . . . . . 69 [8.3.9 FrNm\\_GetNodeIdentifier](#page-68-1) . . . . . . . . . . . . . . . . . . . . 69 [8.3.10 FrNm\\_GetLocalNodeIdentifier](#page-69-0) . . . . . . . . . . . . . . . . . 70 [8.3.11 FrNm\\_RequestBusSynchronization](#page-70-0) . . . . . . . . . . . . . . 71

9 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

[ters](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55

[8.3.12 FrNm\\_CheckRemoteSleepIndication](#page-71-0) . . . . . . . . . . . . . . 72 [8.3.13 FrNm\\_GetState](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . 73 [8.3.14 FrNm\\_GetVersionInfo](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . 73 [8.3.15 FrNm\\_StartupError](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . 74 [8.3.16 FrNm\\_Transmit](#page-73-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.3.17 FrNm\\_EnableCommunication](#page-74-2) . . . . . . . . . . . . . . . . . . 75 [8.3.18 FrNm\\_DisableCommunication](#page-75-4) . . . . . . . . . . . . . . . . . 76 [8.3.19 FrNm\\_SetSleepReadyBit](#page-76-0) . . . . . . . . . . . . . . . . . . . . 77 [8.3.20 FrNm\\_PnLearningRequest](#page-76-1) . . . . . . . . . . . . . . . . . . . 77 [8.3.21 FrNm\\_ActivateTxPnShutdownMsg](#page-77-0) . . . . . . . . . . . . . . . 78 [8.3.22 FrNm\\_DeactivateTxPnShutdownMsg](#page-78-0) . . . . . . . . . . . . . 79 [8.4 Callback notifications](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.4.1 FrNm\\_RxIndication](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . 80 [8.4.2 FrNm\\_TriggerTransmit](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . 81 [8.4.3 FrNm\\_TxConfirmation](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . 82 [8.5 Scheduled functions](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.5.1 FrNm\\_MainFunction\\_<FrNmChannel.ShortName>](#page-81-2) . . . . . . 82 [8.6 Expected interfaces](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [8.6.1 Mandatory interfaces](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . 83 [8.6.2 Optional interfaces](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.6.3 Configurable interfaces](#page-85-0) . . . . . . . . . . . . . . . . . . . . . 86 [8.6.3.1 NetworkStartIndication](#page-85-1) . . . . . . . . . . . . . . . . . 86 [8.6.3.2 PduRxIndication](#page-86-0) . . . . . . . . . . . . . . . . . . . . 87 [8.6.3.3 RemoteSleepCancellation](#page-86-1) . . . . . . . . . . . . . . . 87 [8.6.3.4 RemoteSleepIndication](#page-87-0) . . . . . . . . . . . . . . . . 88 [8.6.3.5 TransmissionTimeoutException](#page-87-1) . . . . . . . . . . . . 88

[8.7 Service Interfaces](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89

[9.1 Use Case 01 - Initialization](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . . . 90 [9.2 Use Case 02 - Passive Startup](#page-89-2) . . . . . . . . . . . . . . . . . . . . . . 90 [9.3 Use Case 03 - Passive Startup with a Network Request](#page-90-0) . . . . . . . . 91 [9.4 Use Case 04 - Normal Operation](#page-90-1) . . . . . . . . . . . . . . . . . . . . . 91 [9.5 Use Case 05 - Shutdown](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 92

[9 Sequence diagrams](#page-89-0) 90

[10 Configuration specification](#page-92-0) 93

10 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

[10.1 How to read this chapter](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [10.2 Containers and configuration parameters](#page-92-2) . . . . . . . . . . . . . . . . . 93 [10.2.1 FrNm](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [10.3 Global configurable parameters](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . 94 [10.3.1 FrNmGlobalConfig](#page-93-2) . . . . . . . . . . . . . . . . . . . . . . . . 94 [10.3.2 FrNmGlobalFeatures](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . 96 [10.3.3 FrNmGlobalProperties](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . 101 [10.4 Channel configurable parameters](#page-103-0) . . . . . . . . . . . . . . . . . . . . . 104 [10.4.1 FrNmChannelConfig](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . 106 [10.4.2 FrNmChannel](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [10.4.3 FrNmChannelTiming](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . 108

[10.4.4 FrNmChannelIdentifiers](#page-111-0) . . . . . . . . . . . . . . . . . . . . . 112 [10.4.5 FrNmRxPdu](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [10.4.6 FrNmTxPdu](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [10.4.7 FrNmUserDataTxPdu](#page-125-0) . . . . . . . . . . . . . . . . . . . . . . 126 [10.5 Published parameters](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [10.6 Configuration constraints](#page-126-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [10.7 Examples](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [10.7.1 Example of Bus-Schedule with NM-Vote PDUs](#page-127-1) . . . . . . . . 128 [10.7.2 Example of Bus Schedule with NM-Data PDUs](#page-128-0) . . . . . . . . 129

[A Not applicable requirements](#page-130-0) 131

[B Change history of AUTOSAR traceable items](#page-132-0) 133

11 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

[lease R24-11](#page-132-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [B.1.1 Added Specification Items in R24-11](#page-132-2) . . . . . . . . . . . . . . 133 [B.1.2 Changed Specification Items in R24-11](#page-132-3) . . . . . . . . . . . . 133 [B.1.3 Deleted Specification Items in R24-11](#page-132-4) . . . . . . . . . . . . . 133

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-132-1)

<span id="page-11-0"></span>**1 Introduction and functional overview**

TOSAR Basic Software module FlexRay Network Management (FrNm).

the transition between normal operation and bus-sleep mode of the network.

This specification describes the functionality, API and the configuration for the AU-

The AUTOSAR FlexRay Network Management is a hardware independent protocol that can only be used on FlexRay (for limitations see [4.1\)](#page-15-1). Its main purpose is to coordinate

In addition to the core functionality optional features are provided e.g. to implement a service to detect all present nodes or to detect if all other nodes are ready to sleep.

12 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-12-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-14-3) AUTOSAR glossary].

CC Communication Controller NM Network Management WCET Worst Case Execution Time

SRS Software requirements specification SWS Software working specification API Application program interface Com Communication module OS Operating system SchM Schedule Manager PDU Protocol data unit CPU Central processing unit PNL Partial Network Learning

FrIf Abbreviation for the FlexRay Interface

ECU Electronic control unit ComM Communication manager FrSm FlexRay State Manager

HW Hardware

**Term: Definition:**

FrNm Abbreviation for the Network Management on FlexRay NmIf Abbreviation for the generic Network Management

sleep mode.

NM-Network Instance of the FlexRay NM to handle one physical FlexRay Bus.

Sleep Mode is entered.

NM Message Packet of information exchanged for purposes of the NM algorithm.

least once.

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to the FrNm module

DET Default Error Tracer. AUTOSAR Module for detection and reporting of errors

LSduR Module that transfers L-SDUs from one module to another module. The L-SDU

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

Bus-Sleep Mode Network mode where all interconnected communication controllers are in the

Network requested NM network is requested if FrNm\_NetworkRequest has been called and neither

Network released NM network is released if FrNm\_NetworkRelease has been called and network has not been requested afterwards Repeat Message Request active A Repeat Message Request is active if FrNm\_RepeatMessageRequest has been

NM Data Cycle Number of FlexRay cycles necessary for all nodes to be able to send NM Data at

5

13 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

Router module can be utilized for internal routing purposes.

FlexRay bus channels. This is equivalent to one NM-Cluster

Caution: The FlexRay Bus contains two FlexRay channels which cannot be handled independent of the other. Therefore the NM-Network covers both

the network has been released nor Bus Sleep Mode has been entered afterwards

called or a NM PDU with Repeat Message Request bit set has been received in Network Mode. It is not active anymore if Repeat Message State is left or Bus

during development.

has to be a multiple of the NM Voting Cycle. Used to improve the reliability of the

coordinated on all assigned channels. This ECU has the PNC gateway functionality enabled. The top-level PNC coordinator triggers for those PNCs a synchronized PNC shutdown, if no other ECU in the network requests them and

functionality enabled. The intermediate PNC coordinator forwards a

passively coordinated, if the synchronized PNC shutdown is enabled.

network. It processes PN shutdown message as usual NM messages.

which are indicated for a synchronized shutdown set to '1'.

passively coordinated on at least one channel. This ECU has the PNC gateway

synchronized PNC shutdown to active coordinated channels for PNCs which are

synchronized PNC shutdown across the PN topology. A PN shutdown message is as NM message which has PNSR bit in the control bit vector and all PNCs

4 NM Repetition Cycle Number of FlexRay cycles where no change of voting behavior is possible. Value

NM Timeout Timeout in the NM algorithm that initiates transition into Bus-Sleep Mode. NM User Data Supplementary application specific data that is sent independent of the NM Vote

NM Voting Cycle Number of FlexRay cycles necessary for all nodes to vote at least once. NM-Vote Information transmitted using the FlexRay Bus indicating the vote of a ECU to

NM-Vector FlexRay NM Vector is the aggregated data available when the FlexRay CC

ClusterAwakeVote At least one Node other than itself votes for keeping the cluster awake. Positive NM-Vote in static segment NM-Vote PDU reception or transmission with Voting Bit set to '1'

Negative NM-Vote In dynamic segment: NM-Vote PDU is neither received nor transmitted Top-level PNC coordinator An ECU acts as top-level PNC coordinator for those PNCs which are actively

Intermediate PNC coordinator An ECU acts as intermediate PNC coordinator for those PNCs which are

PNC leaf node A PNC leaf node is an ECU that acts not as a PNC coordinator at all in the

PN shutdown message A top-level PNC coordinator transmit PN shutdown messages to indicate a

**Table 2.2: Definitions used in the scope of this Document**

14 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

Negative NM-Vote in static segment NM-Vote PDU reception or transmission with Voting Bit set '0'

optional NM Hardware Vector Service is used.

if the synchronized PNC shutdown is enabled.

keep the bus awake

voting. NM Slot Slot reserved for purposes of network management.

on the bus.

NM-Data Data related to NM transmitted using the FlexRay Bus.

NM-Cluster Obsolete, equivalent to NM-Network

Positive NM-Vote in dynamic segment NM-Vote PDU received or transmitted

CBV Control bit vector

<span id="page-14-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-14-7"></span>[5] Specification of ECU State Manager

<http://www.flexray.com/>

<span id="page-14-10"></span>[8] System Template

<span id="page-14-8"></span>[6] Specification of FlexRay State Manager

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_SWS\_FlexRayInterface

AUTOSAR\_CP\_EXP\_ModeManagementGuide

AUTOSAR\_CP\_SWS\_NetworkManagementInterface

General], which is also valid for FlexRay Network Management.

quired specification for FlexRay Network Management.

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-14-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

15 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-14-14"></span>[12] Specification of Network Management Interface

<span id="page-14-11"></span>[9] Specification of FlexRay Interface

<span id="page-14-12"></span>[10] Specification of Operating System AUTOSAR\_CP\_SWS\_OS

<span id="page-14-13"></span>[11] Guide to Mode Management

<span id="page-14-2"></span>**3.2 Related specification**

<span id="page-14-4"></span>[2] General Specification of Basic Software Modules

<span id="page-14-5"></span>[3] Requirements on AUTOSAR Network Management

<span id="page-14-6"></span>[4] General Requirements on Basic Software Modules

AUTOSAR\_FO\_RS\_NetworkManagement

AUTOSAR\_CP\_SWS\_ECUStateManager

AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-14-9"></span>[7] FlexRay Communications System Protocol Specification V2.1

<span id="page-14-3"></span>[1] Glossary

<span id="page-14-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-15-0"></span>**4 Constraints and assumptions**

Interface within the same ECU.

1. FlexRay NM can be applied to FlexRay communication systems that support bus sleep mode and that are implemented with appropriate wakeup mechanisms.

2. One instance of FlexRay NM can be applied to only one instance of FlexRay

3. One instance of FlexRay NM can be applied to only one FlexRay NM-Cluster in one FlexRay network. One FlexRay NM-Cluster can have only one instance of

4. FlexRay NM can be applied to both FlexRay channels of the same FlexRay Bus

Figure [4.1](#page-15-3) presents an AUTOSAR NM stack within an example ECU belonging to a

:FrNm :FrNm

«module» LSduR

<span id="page-15-2"></span>**4.2 Applicability to car domains**

used, under limitations provided above.

<span id="page-15-3"></span>:FrIf :FrIf

**Figure 4.1: AUTOSAR NM Stack on FlexRay**

AUTOSAR NM can be applied to any car domain, wherever FlexRay technology is

16 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

«module» Nm

<span id="page-15-1"></span>**4.1 Limitations**

FlexRay NM.

FlexRay NM-clusters.

at the same time.

«module» PduR

«derived\_generic\_interface» PduR\_<User:Lo>TriggerTransmit

«realize»

«derived\_generic\_interface» PduR\_FrNmTriggerTransmit

«optional»

«interface»

«realize»

«use»

LSduR\_FrNm.h LSduR\_FrNm.h

«manifest»

<span id="page-16-0"></span>**5 Dependencies to other modules**

FrNm

«realize»

and uses services of FlexRay Interface

«manifest»

tional modules (like the DET).

[\[SWS\\_FrNm\\_00220\]](#page-17-0).

«manifest»

FrNm.c

FrNm.h

FlexRay NM provides services to the Generic Network Management Interface (NmIf)

«module» FrNm

<span id="page-16-1"></span>«module» LSduR

**Figure 5.1: NM Overview**

Note: In addition to the modules depicted in Figure [5.1,](#page-16-1) FlexRay Nm uses some addi-

The FlexRay NM uses OS objects and/or related OS services according to

17 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

«module» Nm

Nm\_Cbk

«realize»

«optional»

«int... LSduR

«use»

«realize»

AUTOSAR CP R24-11

«derived\_generic\_interface» PduR\_<User:Lo>TxConfirmation

«realize»

«derived\_generic\_interface» PduR\_FrNmTxConfirmation

«optional»

<span id="page-17-0"></span>**[SWS\_FrNm\_00220]**

<span id="page-17-1"></span>**5.1 File structure**

<span id="page-17-2"></span>**5.1.1 Code file structure**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00429](#page-19-0)

PduR FlexRay NM uses services of the PDU Router LSduR FlexRay NM uses services of the L-SDU Router. FrIf FlexRay NM uses services of the FlexRay Interface.

hardware.

Nm FlexRay NM provides services to the Generic Network Management Interface (NmIf)

Det The FlexRay Network Management informs the Default Error Tracer on development errors EcuM EcuM gets wake up event information from FlexRay Network Management if supported by

RTE The FlexRay Network Management main function may be scheduled by the by the RTE.

For details refer to the chapter 5.1.6 "Code file structure" in SWS\_BSWGeneral.

18 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**Module: Dependencies:**

[\[SWS\\_FrNm\\_00034\]](#page-61-4)

[\[SWS\\_FrNm\\_00168\]](#page-23-2)

[\[SWS\\_FrNm\\_00101\]](#page-22-0)

[\[SWS\\_FrNm\\_00104\]](#page-72-2)

[\[SWS\\_FrNm\\_00106\]](#page-23-0)

[\[SWS\\_FrNm\\_00181\]](#page-42-0)

[\[SWS\\_FrNm\\_00101\]](#page-22-0)

[\[SWS\\_FrNm\\_00035\]](#page-58-1)

[\[SWS\\_FrNm\\_00179\]](#page-42-4)

[\[SWS\\_FrNm\\_00036\]](#page-105-2)

[\[SWS\\_FrNm\\_00494\]](#page-38-1)

[\[SWS\\_FrNm\\_00034\]](#page-61-4)

[\[SWS\\_FrNm\\_00043\]](#page-66-2)

[\[SWS\\_FrNm\\_00044\]](#page-67-1)

[\[SWS\\_FrNm\\_00222\]](#page-34-0)

[\[SWS\\_FrNm\\_00047\]](#page-69-1)

[\[SWS\\_FrNm\\_00037\]](#page-37-3)

[\[SWS\\_FrNm\\_00077\]](#page-44-1) [\[SWS\\_FrNm\\_00179\]](#page-42-4) [\[SWS\\_FrNm\\_00180\]](#page-42-5) [\[SWS\\_FrNm\\_00187\]](#page-45-1)

[\[SWS\\_FrNm\\_00491\]](#page-26-2) [\[SWS\\_FrNm\\_00493\]](#page-27-1)

The following tables reference the requirements specified in [\[3\]](#page-14-5) and [\[4\]](#page-14-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

no bus communication

state changes occur.

ready to sleep.

bus is switched off.

clusters of up to 64 ECUs

coordinate shutdown of Nm-clusters independently of each other

startup of all Nodes at any Point in

controller into sleep mode if there is

application that all other ECUs are

from the point where all nodes agree to go to bus sleep to the point where

system error handling for errors that have impact on the Nm behavior.

Management shall be configurable

optionally provide a possibility to

detect present nodes

be independent from the communication bus

possibility to send user data

possibility to get user data

node identifier to the Nm-message

to read the source node identifier of

identifier associated with it that is unique in the Nm-cluster.

5

19 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-18-0"></span>**6 Requirements Tracing**

<span id="page-18-12"></span>**[RS\_Nm\_00045]** Nm shall provide services to

<span id="page-18-3"></span>**[RS\_Nm\_00046]** It shall be possible to trigger the

Time

<span id="page-18-1"></span>**[RS\_Nm\_00048]** Nm shall put the communication

<span id="page-18-17"></span>**[RS\_Nm\_00050]** The Nm shall provide the current state of Nm

<span id="page-18-4"></span>**[RS\_Nm\_00051]** Nm shall inform application when Nm

<span id="page-18-10"></span>**[RS\_Nm\_00052]** The Nm interface shall signal to the

<span id="page-18-2"></span>**[RS\_Nm\_00054]** There shall be a deterministic time

<span id="page-18-11"></span>**[RS\_Nm\_00137]** Nm shall perform communication

<span id="page-18-9"></span>**[RS\_Nm\_00144]** Nm shall support communication

<span id="page-18-8"></span>**[RS\_Nm\_00150]** Specific features of the Network

<span id="page-18-5"></span>**[RS\_Nm\_00153]** The Network Management shall

<span id="page-18-13"></span>**[RS\_Nm\_00154]** The Network Management API shall

<span id="page-18-14"></span>**[RS\_Nm\_02503]** The Nm API shall optionally give the

<span id="page-18-15"></span>**[RS\_Nm\_02504]** The Nm API shall optionally give the

<span id="page-18-6"></span>**[RS\_Nm\_02505]** The Nm shall optionally set the local

<span id="page-18-16"></span>**[RS\_Nm\_02506]** The Nm API shall give the possibility

<span id="page-18-7"></span>**[RS\_Nm\_02508]** Every node shall have a node

the sender

configurable.

<span id="page-18-18"></span>**[RS\_Nm\_00149]** The timing of Nm shall be

[\[SWS\\_FrNm\\_00387\]](#page-74-0) [\[SWS\\_FrNm\\_00390\]](#page-75-1)

[\[SWS\\_FrNm\\_00055\]](#page-35-0) [\[SWS\\_FrNm\\_00404\]](#page-50-1) [\[SWS\\_FrNm\\_00405\]](#page-50-2) [\[SWS\\_FrNm\\_00407\]](#page-51-1) [\[SWS\\_FrNm\\_00409\]](#page-53-1) [\[SWS\\_FrNm\\_00452\]](#page-53-2)

[\[SWS\\_FrNm\\_00504\]](#page-52-0) [\[SWS\\_FrNm\\_00540\]](#page-53-3)

[\[SWS\\_FrNm\\_00055\]](#page-35-0) [\[SWS\\_FrNm\\_00504\]](#page-52-0)

[\[SWS\\_FrNm\\_00562\]](#page-53-4) [\[SWS\\_FrNm\\_00563\]](#page-53-5)

[\[SWS\\_FrNm\\_00568\]](#page-77-1) [\[SWS\\_FrNm\\_00569\]](#page-78-1) [\[SWS\\_FrNm\\_00570\]](#page-78-2) [\[SWS\\_FrNm\\_00572\]](#page-78-3) [\[SWS\\_FrNm\\_91006\]](#page-77-2) [\[SWS\\_FrNm\\_91007\]](#page-78-4)

[\[SWS\\_FrNm\\_00056\]](#page-61-0) [\[SWS\\_FrNm\\_00057\]](#page-61-1)

[\[SWS\\_FrNm\\_00545\]](#page-31-3) [\[SWS\\_FrNm\\_00546\]](#page-31-4)

[\[SWS\\_FrNm\\_00185\]](#page-71-1)

[\[SWS\\_FrNm\\_00187\]](#page-45-1)

[\[SWS\\_FrNm\\_00537\]](#page-51-2)

[\[SWS\\_FrNm\\_00565\]](#page-54-1)

[\[SWS\\_FrNm\\_00404\]](#page-50-1)

[\[SWS\\_FrNm\\_00055\]](#page-35-0)

[\[SWS\\_FrNm\\_00565\]](#page-54-1)

[\[SWS\\_FrNm\\_00564\]](#page-54-2)

[\[SWS\\_FrNm\\_00028\]](#page-63-2)

[\[SWS\\_FrNm\\_00020\]](#page-92-3)

[\[SWS\\_FrNm\\_00021\]](#page-58-0)

4

**Requirement Description Satisfied by**

application that at least one ECU is not ready to sleep anymore.

Network Management of a node so that it does not contribute to the cluster shutdown decision.

enable or disable the network management related communication configured for an active Nm node

contain a PNI (Partial Network

not relevant for the ECU

PN shutdown message

and evaluate the need for synchronized PNC shutdown in the role of a top-level PNC coordinator or intermediate PNC coordinator

Networking on FlexRay

synchronized PNC shutdown

synchronized PNC shutdown as

able to initialize variables and hardware in a separate initialization

Software shall support a tool based

strictly separate error and status

<span id="page-19-11"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_FrNm\\_00021\]](#page-58-0)

Modules shall not return specific development error codes via the API

<span id="page-19-0"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_FrNm\\_00220\]](#page-17-0)

<span id="page-19-1"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_FrNm\\_00071\]](#page-30-2) [\[SWS\\_FrNm\\_00544\]](#page-31-2)

5

20 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

dropping all Nm messages that are

contain a PN shutdown request bit.

Networking on CAN

Information) bit.

<span id="page-19-15"></span>**[RS\_Nm\_02509]** The Nm interface shall signal to the

<span id="page-19-5"></span>**[RS\_Nm\_02511]** It shall be possible to configure the

<span id="page-19-16"></span>**[RS\_Nm\_02512]** The Nm shall give the possibility to

<span id="page-19-2"></span>**[RS\_Nm\_02517]** CanNm shall support Partial

<span id="page-19-10"></span>**[RS\_Nm\_02519]** The Nm Control Bit Vector shall

<span id="page-19-4"></span>**[RS\_Nm\_02540]** The Nm Control Bit Vector shall

<span id="page-19-7"></span>**[RS\_Nm\_02544]** Nm shall forward the indication of a

<span id="page-19-3"></span>**[RS\_Nm\_02548]** <Bus>Nm shall be able to propagate

(optional)

<span id="page-19-17"></span>**[RS\_Nm\_02572]** <Bus>Nm shall transmit requests for

NM-PDU

<span id="page-19-14"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-19-18"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-19-12"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-19-13"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

configuration

information

<span id="page-19-9"></span>**[RS\_Nm\_02550]** FrNm shall support Partial

<span id="page-19-8"></span>**[RS\_Nm\_02571]** Nm shall handle requests for

<span id="page-19-6"></span>**[RS\_Nm\_02527]** Nm shall implement a filter algorithm

[\[SWS\\_FrNm\\_00255\]](#page-81-3) [\[SWS\\_FrNm\\_00449\]](#page-82-2)

4

**Table 6.1: Requirements Tracing**

21 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**Requirement Description Satisfied by**

processing functions for read/receive and write/transmit data path

<span id="page-20-0"></span>**[SRS\_BSW\_00432]** Modules should have separate main

The AUTOSAR FlexRay NM is based on a decentralized direct network management strategy, which means that every network node individually performs self-sufficient NM activities based only on the NM-messages that are received or transmitted within the

The AUTOSAR FlexRay NM coordination algorithm is based on periodic NM-Vote messages received by all nodes in the cluster. Reception of an NM-Vote message indicates that the sending node wants to keep the NM-cluster awake. If any node is ready to enter the Bus-Sleep Mode, it stops sending NM-messages, but as long as NMmessages from other nodes are received, it postpones transition into the Bus-Sleep Mode. Ultimately, if a designated timer elapses as a result of prolonged absence of

NM-messages, then the node initiates transition into the Bus-Sleep Mode.

FlexRay Network Management is responsible for the following functionalities:

If any node in the NM-cluster requires bus-communication, then it can "wake-up"[1](#page-21-2)

NM-cluster from the Bus-Sleep Mode by transmitting NM-Vote messages. For additional details concerning the wakeup procedure, please refer to the Mode Management

• Notification of the Generic Network Management Interface (NmIf) regarding

A special case is the possibility to configure the FrNm of a node as "passive". Such a "passive node" will listen to the NM-messages on the FlexRay Bus (to determine whether to stay awake or to go to sleep), but will not send any NM-messages itself. Thus such a node will follow the decisions the network global consensus but will not influence it. A more detailed description of the requirements of passive nodes can be

The main concept of the AUTOSAR FlexRay NM coordination algorithm can be defined

<span id="page-21-3"></span>**[SWS\_FrNm\_00100]** dEvery network node shall transmit periodic NM-Vote messages

<span id="page-21-2"></span><sup>1</sup>The "wake-up" of the NM-cluster shall not be confused with "wake-up" of the FlexRay cluster, which is not part of the wake-up procedure of the FlexRay NM, as the FlexRay NM requires an already started

22 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-21-0"></span>**7 Functional specification**

• Periodic Update of FlexRay NM-PDU's

• Encoding and Decoding of FlexRay NM-PDU's

changes of the FlexRay NM state machine

to indicate if the node requires bus-communication.c

• Transmission Error Handling for FlexRay NM-PDU's

<span id="page-21-1"></span>**7.1 Coordination algorithm**

communication system.

(see [\[5\]](#page-14-7), [\[6\]](#page-14-8)).

found in chapter [7.8.5.](#page-45-0)

FlexRay cluster.

by the following key-requirements:

AUTOSAR CP R24-11

the

<span id="page-22-0"></span>**[SWS\_FrNm\_00101]**

timers or counters.c

*Upstream requirements:* [RS\\_Nm\\_00048,](#page-18-1) [RS\\_Nm\\_00054](#page-18-2)

cycle containing a positive NM vote.c

dIf bus communication is released the FlexRay NM module shall perform the transition into the Bus-Sleep Mode at the end of the [FrNmReadySleepCnt](#page-108-0) + 1 repetition cycle without any positive NM vote. The absolute time until transition to Bus-Sleep is therefore given with the formula ([FrNmReadySleepCnt](#page-108-0) +1) \* [FrNmRepetitionCycle](#page-110-0) \* 'Duration of one FlexRay Cycle' and it starts at the completion of the last repetition

Example: [FrNmReadySleepCnt](#page-108-0) = 3; Repetition Cycle = 4 FlexRay Cycle; FlexRay

**Figure 7.1: Transition To BusSleep**

**[SWS\_FrNm\_00102]** dThe AUTOSAR FlexRay NM state machine shall contain states, transitions and triggers required by the AUTOSAR FlexRay NM coordination algorithm

**[SWS\_FrNm\_00103]** dTransitions in the AUTOSAR FlexRay NM state machine shall be triggered by calls to selected interface functions or by the expiration of internal

23 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

as seen from the point of view of one single node in the NM-cluster.c

Cycle = 5 msec: Ready Sleep Time = (3+1)\* 4\* 5 msec = 80 msec.

dThe FrNm module shall synchronize state changes in the FlexRay NM state machine

Rationale: The FlexRay NM algorithm is based on the fact that all ECUs, which participate in the FlexRay NM, are synchronized to a global time (based on periodic repetition of its communication scheme, the so called Cycle - see [\[7\]](#page-14-9)). To prevent asymmetric behavior of the ECUs (e.g., only a subset of the ECUs changes to sleep mode, while the remaining subset stays awake) the FlexRay NM aligns the state changes to a NM Repetition Cycle, which is aligned to a basic FlexRay communication cycle, to guarantee a

Note: Section [7.7.2](#page-40-0) describes on how the implementation will fulfill

**[SWS\_FrNm\_00225]** dThe FrNm module's implementer shall realize the FlexRay NM coordination algorithm processor independent, which means the FlexRay NM coordination algorithm shall not rely on any processor specific hardware support and thus shall be realizable on any processor architecture that is in the scope of AUTOSAR.c

In this chapter, the operational modes of the AUTOSAR FlexRay NM coordination algorithm are described in detail. Figure [7.2](#page-30-3) shows the detailed UML state chart of the

**[SWS\_FrNm\_00105]** dThe AUTOSAR FrNm shall consist of three operational modes:

dChanges in the AUTOSAR FrNm operational modes shall be notified by the FrNm module to the Generic NM Interface module by calling callback function Nm\_State-

24 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

synchronous behavior of the NM state machines on all ECUs in the NM cluster.

<span id="page-23-2"></span>**[SWS\_FrNm\_00168]**

[\[SWS\\_FrNm\\_00168\]](#page-23-2).

<span id="page-23-1"></span>**7.2 Operational modes**

• Bus-Sleep Mode

• Network Mode

<span id="page-23-0"></span>**[SWS\_FrNm\_00106]**

ChangeNotification.c

• Synchronize Mode

*Upstream requirements:* [RS\\_Nm\\_00051](#page-18-4)

FlexRay NM.

c

*Upstream requirements:* [RS\\_Nm\\_00046](#page-18-3)

with the FlexRay periodic Schedule.c

The Bus Sleep Mode is the default mode after the initialization of the FrNm State Machine, where it remains unless the NM is started (either with a passive startup request

In the Bus Sleep Mode, the communication controller can be switched into the sleep mode where wakeup detection mechanisms are activated and power consumption is reduced to a minimal level. The corresponding functionality (shut down of FlexRay, power down of the CPU) will be implemented in other modules. The FlexRay NM will

**[SWS\_FrNm\_00134]** dWhen Bus-Sleep Mode is entered, the FlexRay NM shall notify the Generic Network Management Interface by calling Nm\_StateChangeNotification, except when the Bus-Sleep Mode is entered by default during initialization.c

Note: The FlexRay NM will notify the ComM via the Generic NM Interface (macro

<span id="page-24-0"></span>**[SWS\_FrNm\_00135]** dWhen Bus-Sleep Mode is entered, except by default at initialization, the FrNm module shall notify the upper layer by calling the call-back function

<span id="page-24-3"></span>**[SWS\_FrNm\_00137]** dWhen the FrNm module enters the Bus-Sleep Mode, the mod-

<span id="page-24-2"></span>**[SWS\_FrNm\_00175]** dWhen the FrNm module successfully receives a positive Nm vote, and is currently in the Bus-Sleep Mode, it shall notify the ComM via the NmIf

Rationale: [\[SWS\\_FrNm\\_00175\]](#page-24-2) is required to avoid race conditions and state inconsistency between Network Management and Mode Management. NM-message reception handling in Bus-Sleep Mode is dependent on the current state of the ECU shutdown/s-

Note: The FlexRay NM will notify the ComM via the Generic NM Interface (macro

**[SWS\_FrNm\_00316]** dBusSleep Mode shall be left and the Synchronize Mode shall

**[SWS\_FrNm\_00317]** dBusSleep Mode shall be left and the Synchronize Mode shall

25 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

ule shall deactivate the transmission of both NM-Data and NM-Vote.c

be entered if Generic NM Interface calls [FrNm\\_NetworkRequest](#page-64-2).c

be entered if Generic NM Interface calls [FrNm\\_PassiveStartUp](#page-64-3).c

or with a network request) or when the power of the CPU is switched off.

<span id="page-24-1"></span>**7.2.1 Bus-Sleep Mode**

Nm\_BusSleepMode.c

tartup process.

adaptation layer).

only indicate the readiness of Sleep Mode.

adaptation layer). This notification is an optional interface.

module by calling Nm\_NetworkStartIndication.c

In the Synchronize Mode, the FrNm state machine waits to be synchronized to the FrNm Repetition Cycle. This is necessary as the FlexRay NM is dependent on state

**[SWS\_FrNm\_00143]** dThe FrNm module shall leave the Synchronize Mode and enter

**[SWS\_FrNm\_00308]** dWhen the FrNm module enters the Synchronize mode, it shall deactivate the transmission of NM-Data and deactivate the transmission of the NM-

**[SWS\_FrNm\_00340]** dIf FlexRay NM is in Synchronize state and FlexRay NM receives the indication [FrNm\\_StartupError](#page-73-3) and if the network is requested, then FlexRay NM

**[SWS\_FrNm\_00376]** dIf FlexRay NM is in Synchronize state and FlexRay NM receives the indication [FrNm\\_StartupError](#page-73-3) and if the network is released, then FlexRay NM

**[SWS\_FrNm\_00475]** dWhen the FrNm module has entered Synchronize Mode, it shall

**[SWS\_FrNm\_00107]** dThe Network Mode of the FrNm module shall consist of three

**[SWS\_FrNm\_00115]** dThe FrNm module shall synchronize all state changes into and within the Network Mode with the boundary between two NM Repetition Cycles.c

Rationale: The FlexRay NM defines a number of FlexRay cycles as NM Repetition Cycle to improve the reliability of the NM vote transmission. Within a NM Repetition Cycle, the NM is not allowed to change the NM-vote. For details see chapter [7.9.](#page-55-0)

26 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

notify the Generic NM Interface module by calling Nm\_SynchronizeMode.c

the Network Mode at the first boundary between two NM Repetition Cycles.c

<span id="page-25-0"></span>**7.2.2 Synchronize Mode**

shall remain in Synchronize state.c

<span id="page-25-1"></span>**7.2.3 Network Mode**

• Repeat Message State

• Normal Operation State

• Ready Sleep State

internal states:

c

shall perform a transition to Bus Sleep State.c

Vote.c

changes being synchronized across the NM Cluster.

**[SWS\_FrNm\_00108]** dOn entering the Network Mode state, the FlexRay Network

**[SWS\_FrNm\_00110]** dWhen the FrNm module has entered the Network Mode, it shall

**[SWS\_FrNm\_00307]** dThe FrNm module shall immediately leave the Network mode

dIf function [FrNm\\_PnLearningRequest](#page-76-2) is called on a channel where [FrNmDynam](#page-115-0)[icPncToChannelMappingEnabled](#page-115-0) is set to TRUE and FrNm is in the Network Mode the FrNm module shall set the Repeat Message Bit and the Partial Network Learning Bit in the CBV to 1 on this channel and change to or restart the Repeat Message State

<span id="page-26-0"></span>**[SWS\_FrNm\_00492]** dIf the bits Partial Network Learning and Repeat Message Requests both are received on a channel where [FrNmDynamicPncToChannelMappin](#page-115-0)[gEnabled](#page-115-0) is set to TRUE and FrNm is in the Network Mode the FrNm module shall set the Partial Network Learning Bit in the CBV to 1 on this channel and change to or

Note: Restart in [\[SWS\\_FrNm\\_00491\]](#page-26-2) or [\[SWS\\_FrNm\\_00492\]](#page-26-0) means that FrNm is already in Repeat Message State and then a complete re-entry of the Repeat Message

For nodes that are not configured as passive, the Repeat Message State ensures that any transition from the Bus-Sleep to the Network Mode becomes visible to the other nodes on the network. Additionally, it ensures that any node stays active for a minimum amount of time. Optionally it can be used for detection of present nodes (see

**[SWS\_FrNm\_00116]** dWhen the FrNm module enters the Repeat Message State, it shall activate the transmission of NM-Data if the node is configured for NM-Data transmissions and the node shall vote to keep the cluster awake if the node is configured to

27 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

restart the Repeat Message State at the end of a NM Repetition Cycle.c

Management shall first enter the internal sub-state Repeat message state.c

notify the Generic NM Interface module by calling Nm\_NetworkMode.c

when the function [FrNm\\_Init](#page-63-3) is called.c

*Upstream requirements:* [RS\\_Nm\\_00153](#page-18-5)

at the end of a NM Repetition Cycle.c

State has to be performed once.

<span id="page-26-1"></span>**7.2.3.1 Repeat Message State**

explanation in chapter [7.8.3\)](#page-43-1).

allow voting.c

<span id="page-26-2"></span>**[SWS\_FrNm\_00491]**

**[SWS\_FrNm\_00117]** dWhen the FrNm module enters the Repeat Message State, it shall start the NM Repeat Message Timer (time is configurable by parameter [FrNm-](#page-109-0)

<span id="page-27-2"></span>**[SWS\_FrNm\_00120]** dThe FrNm module shall leave the Repeat Message State if the NM Repeat Message Timer is expired. During this transition it shall clear the Repeat

Note: This transition takes place at a repetition cycle boundary as [FrNmRepeatMes-](#page-109-0)

**[SWS\_FrNm\_00121]** dWhen the FlexRay NM module leaves the Repeat Message State (see [\[SWS\\_FrNm\\_00120\]](#page-27-2)), it shall enter the Normal Operation State if the net-

**[SWS\_FrNm\_00122]** dWhen the FlexRay NM module leaves the Repeat Message State (see [\[SWS\\_FrNm\\_00120\]](#page-27-2)) it shall enter the Ready Sleep State if the network

**[SWS\_FrNm\_00384]** dIf FlexRay NM is in Repeat Message State and global time could not be retrieved, then FlexRay NM shall perform a transition to Synchronize

dIf [FrNmDynamicPncToChannelMappingEnabled](#page-115-0) is set to TRUE FrNm shall clear

The Normal Operation State ensures that any node can keep the NM-cluster awake as

Note: This State will not be reached if the node is configured as "passive node" [\[SWS\\_FrNm\\_00187\]](#page-45-1). For such a node, it is up to the implementation to optimize this

**[SWS\_FrNm\_00123]** dWhen the FrNm module enters the Normal Operation State, it shall activate the transmission of NM-Data and the Node shall vote to keep the cluster

28 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

the Partial Network Learning Bit when leaving the Repeat Message State.c

[sageTime](#page-109-0) is an integer multiple of one repetition cycle.

[RepeatMessageTime](#page-109-0)).c

Message Request Bit.c

work is requested.c

<span id="page-27-1"></span>**[SWS\_FrNm\_00493]**

*Upstream requirements:* [RS\\_Nm\\_00153](#page-18-5)

<span id="page-27-0"></span>**7.2.3.2 Normal Operation State**

long as the network is requested.

awake (send "positive" NM-Votes).c

state and remove the code corresponding to this state.

is released.c

state.c

**[SWS\_FrNm\_00124]** dIf [FrNmNodeDetectionEnabled](#page-116-0) is set to TRUE the FlexRay NM module shall leave the Normal Operation State and enter the Repeat Message State at the end of a NM Repetition Cycle when a Repeat Message Request is active. During this transition it shall set the Repeat Message Request Bit if the Repeat

**[SWS\_FrNm\_00125]** dThe FlexRay NM module shall leave the Normal Operation State and enter the Ready Sleep State if no Repeat Message Request is active and

**[SWS\_FrNm\_00342]** dIf FlexRay NM is in Normal Operation state and FlexRay NM cannot retrieve global time, then FlexRay NM shall perform a transition to Synchronize

The Ready Sleep State ensures that any node in the NM-cluster waits to transition to

**[SWS\_FrNm\_00126]** dWhen the FrNm module enters the Ready Sleep State, it shall

Note: If passive mode is disabled, in some cases NM PDUs have to be transmitted in Ready Sleep State to grant a synchronized shutdown in the network, e.g. re-

<span id="page-28-1"></span>**[SWS\_FrNm\_00129]** dThe FlexRay NM module shall leave the Ready Sleep State (and the Network Mode) and enter the Bus-Sleep Mode at the end of the [FrNm-](#page-108-0)

**[SWS\_FrNm\_00130]** dIf [FrNmNodeDetectionEnabled](#page-116-0) is set to TRUE the FlexRay NM module shall leave the Ready Sleep State and enter the Repeat Message State at the end of a NM Repetition Cycle when a Repeat Message Request is active and Ready Sleep Time has not expired. During this transition it shall set the Repeat Message Request Bit if the Repeat Message Request is active due to a call of [FrNm\\_Re-](#page-68-2)

**[SWS\_FrNm\_00131]** dThe FlexRay NM module shall leave the Ready Sleep State and enter the Normal Operation State at the end of a NM Repetition Cycle if Ready Sleep Time has not expired and no Repeat Message Request is active and the network has

29 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

[ReadySleepCnt](#page-108-0) +1 NM Repetition Cycle without any positive NM-Votes.c

the Bus-Sleep Mode as long as any other node keeps the NM-cluster awake.

deactivate the transmission of NM-Data and shall transmit negative NM-Votes.c

Message Request is active due to a call of [FrNm\\_RepeatMessageRequest](#page-68-2).c

the network has been released and if a Repetition Cycle is completed.c

state.c

<span id="page-28-0"></span>**7.2.3.3 Ready Sleep State**

transmission of PN shutdown messages

[peatMessageRequest](#page-68-2).c

been requested.c

Note: A local request to keep the network awake (i.e., Network Request) will be ignored in the Ready Sleep State in the last Repetition Cycle where sleep shall be entered due

**[SWS\_FrNm\_00444]** dIf FlexRay NM is in Ready Sleep state, the configuration parameter [FrNmCycleCounterEmulation](#page-96-0) is set to FALSE, global time cannot be retrieved and network is requested again then FlexRay NM shall perform a transition to Synchro-

**[SWS\_FrNm\_00338]** dIf FlexRay NM is in Ready Sleep state, the configuration parameter [FrNmCycleCounterEmulation](#page-96-0) is set to FALSE, network is still not requested and on reception of [FrNm\\_StartupError](#page-73-3) the FlexRay NM shall perform a transition

<span id="page-29-1"></span>**[SWS\_FrNm\_00378]** dIf FlexRay NM enters Ready Sleep state and the configuration parameter [FrNmCycleCounterEmulation](#page-96-0) is set to TRUE, the FlexRay NM shall provide a mechanism that detects the repetition cycle end independently from the global

Note: [\[SWS\\_FrNm\\_00378\]](#page-29-1) could be fulfilled e.g. by a timer or counter which duration fits to one repetition cycle. As long as global time can be retrieved this timer or counter

**[SWS\_FrNm\_00379]** dIf FlexRay NM is in Ready Sleep state, the configuration parameter [FrNmCycleCounterEmulation](#page-96-0) is set to TRUE and the FlexRay Global Time could not be retrieved, every time the emulated repetition cycle end is reached, the FlexRay NM shall count this as one NM Repetition Cycle without any positive vote. If FlexRay NM counted [FrNmReadySleepCnt](#page-108-0) plus one NM Repetition Cycles without any positive NM-Vote the FlexRay NM shall perform a transition to Bus Sleep state.c

Network states (i.e., 'requested' and 'released') are two additional "states of the AU-TOSAR FlexRay NM state machine" that exist in parallel to the state machine described

Network states distinguish between whether the software components need to communicate on the bus (the network state is then 'requested') or not (the network state is then 'released'). Note that if the network is released an ECU may still communicate

This network states reflect the demand of an upper layer (e.g., ComM) on keeping the

30 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

because at least one other ECU still requests the network.

bus awake (network requested) or not (network released).

to [\[SWS\\_FrNm\\_00129\]](#page-28-1).

nize state.c

time.c

to Bus Sleep state.c

could be synchronized to the exact timing.

<span id="page-29-0"></span>**7.3 Network states**

in chapter [7.4.](#page-30-0)

Bus Sleep Mode

[FrNm\_Init OR (FrNm\_NetworkRequested == FALSE AND FrNm\_StartUp\_Error Indication)]

FrNm\_NetworkRequest() /FrNm\_NetworkRequest=TRUE

<span id="page-30-0"></span>**7.4 UML State Chart Diagram**

Synchronize

TRUE

Repetition Cycle completed

Uninit

Nm\_NetworkRequest() /FrNm\_NetworkRequest =

Repeat Message

Repetition Cycle completed [FrNm\_RepeatMessage = TRUE]

Retrieve global time fails

Start RepeateMessage Timer

Normal Operation

Repetition Cycle completed [FrNm\_NetworkRequest = TRUE AND FrNm\_RepeatMessage =

Start

FrNm\_NetworkRelease() /FrNm\_NetworkRequest =

FALSE

entry / entry

-

-

 

 -

 -

 -

 

 -

 -

 -

Notify "Sychronize Mode"

entry / entry

/Notify "Network Mode" FrNm\_RepeatMessage = TRUE

FALSE]

Retrieve global time fails

> RepeatMessagDetected /FrNm\_RepeatMessage =

<span id="page-30-1"></span>**7.5 Initialization and Startup**

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-19-1)

TRUE

<span id="page-30-2"></span>**[SWS\_FrNm\_00071]**

called.

The figure shows an UML state diagram with respect to the API specification.

FrNm\_Init()

FrNm\_Init()

TRUE

Network Mode

Retrieve global time fails

 -

 -

FrNm\_PassiveStartUp()

 - 

[FrNmCycleCounterEmulation == FALSE AND Network is requested]

> Repetition Cycle completed [FrNm\_ReadySleepCnt>0 AND FrNm\_RepeatMessage=TRUE]

Repetition Cycle completed [FrNm\_NetworkRequest=FALSE AND FrNm\_RepeatMessage=FALSE] /FrNm\_ReadySleepCnt = StartValue

-

FrNm\_NetworkRequest() /FrNm\_NetworkRequest =

-

-

**Figure 7.2: UML State Chart**

Note: The FrNm module's environment shall initialize the FrNm module after the corresponding FlexRay Interface is initialized and before any other FlexRay NM service is

31 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

RepeatMessageTimer expired /FrNm\_RepeatMessage =

dThe FrNm module shall store the initialization status in a private variable.c

<span id="page-30-3"></span>FALSE

Repetition Cycle completed [FrNm\_ReaySleepCnt>0 AND FrNm\_NetworkRequest=TRUE AND FrNM\_RepeatMessage=FALSE ]

entry / entry

FrNm\_NetworkRequest = FALSE FrNm\_RepeatMessage = FALSE

 

AUTOSAR CP R24-11

Terminate

Power Off

> -

- 

FrNm\_NetworkRelease() /FrNm\_NetworkRequest =

FALSE

 -

  - -

 -

 

 

Ready Sleep

 - -

 -!

-

ClusterAwakeVote detected /FrNm\_ReadySleepCnt = StartValue

FrNm\_Init()

 - -

 

Repetition Cycle completed

Repetition Cycle completed [FrNm\_NetworkRequest=FALSE AND FrNm\_RepeatMessage=FALSE AND FrNm\_ReadSleepCnt>0] /FrNm\_ReadySleepCnt = FrNm\_ReadySleepCnt - 1

[FrNm\_ReadySleepCnt < 1]

/Nm\_BusSleepMode

**[SWS\_FrNm\_00136]** dFlexRay NM shall set the flag [FrNm\\_NetworkRequest](#page-64-2) to

dDuring initialization the FrNm module shall set each byte of the user data to 0xFF.c

dDuring initialization the FrNm module shall set the Control Bit Vector to 0x00.c

dDuring initialization and if [FrNmPnEnabled](#page-117-0) is TRUE, the FrNm module shall set each

Note: FrNm do not support re-transmission of PN shutdown messages (as it is supported e.g. on CanNm), since NM messages on FlexRay are transmitted with a short period. At initialization, the control bit vector is set to 0x00, which includes the PNSR bit (PNSR bit set to '0' == transmission of PN shutdown message deactivated). The setting of the PNSR bit is controlled with [FrNm\\_ActivateTxPnShutdownMsg](#page-77-3) and [FrNm\\_-](#page-78-5) [DeactivateTxPnShutdownMsg](#page-78-5). No additional requirements as e.g. on CanNm are

Using NM-Messages, FlexRay NM provides mechanisms for information exchange to coordinate shutdown. These messages are sent according to the schedule configured

The FrIf shall be configured for every node to receive all NM vote messages that are

Note: FlexRay supports an automatic aggregation of Network Management data called Network Management Vector (see chapter 9.3.3.4 Network management service, page

The FlexRay Controller calculates this NM-Vector by exchanging the NM-Vector in selected network management enabled frames within the static segment of the commu-

32 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

within each ECU and coordinated across the NM Cluster.

FALSE after initialization and enter into bus sleep mode.c

<span id="page-31-2"></span>**[SWS\_FrNm\_00544]**

<span id="page-31-3"></span>**[SWS\_FrNm\_00545]**

<span id="page-31-4"></span>**[SWS\_FrNm\_00546]**

needed.

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-19-1)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-19-1)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-19-1)

byte of the PNC bit vector to 0x00.c

<span id="page-31-0"></span>**7.6 Communication**

<span id="page-31-1"></span>**7.6.1 General requirements**

not aggregated by the FlexRay controller.

209, of the FlexRay protocol specification [\[7\]](#page-14-9)).

nication cycle. Every node may be configured to send one NM-Vector in one of its

The FlexRay communication controller will maintain an aggregated network management vector throughout each communication cycle by applying a bit-wise OR between each received Network Management Vectors (regardless of whether the frame is sub-

This method is a powerful way to receive the NM-Vector from nodes on the network without involving the CPU, but requires at least one send-slot for every node (partici-

<span id="page-32-0"></span>**[SWS\_FrNm\_00058]** dThe FlexRay NM decisions shall be influenced by every re-

**[SWS\_FrNm\_00205]** dA FlexRay NM Message shall only contain NM-Vote, NM-Data

<span id="page-32-1"></span>**[SWS\_FrNm\_00147]** dThe FrNm module shall be able to separately transmit NM Data

Rationale: The voting algorithm of FlexRay is kept independent of the transmission of the NM data as the FlexRay Protocol provides a HW support for sending and receiving NM votes (see [\[7\]](#page-14-9)). To use this feature and to increase the update rate of NM-Votes (compared to the update rate of the NM-Data), the transmission of NM-Data and NM-

**[SWS\_FrNm\_00160]** dIt shall be configurable with the configuration parameter [FrNm-](#page-117-1)[PduScheduleVariant](#page-117-1) which NM-message transmission format (NM-Data, NM-Vote

Rationale: The FrNm module must be capable of receiving and processing the NMmessages which are on the FlexRay bus ([\[SWS\\_FrNm\\_00058\]](#page-32-0)). To optimize the resource need of the NM it must be configurable which formats are supported by the NM,

**[SWS\_FrNm\_00148]** dEvery FlexRay NM node shall be capable of sending the NM-Vote (in the either the static or the dynamic segment) of the FlexRay bus schedule if

Note: The FrIf configuration is responsible for the actual FlexRay schedule configuration. This requirement is to require that the FrNm will support such a configuration.

33 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

and the combined NM-Data/Vote format) are recognized by the FrNm module.c

in order to avoid the overhead of "unused" formats.

the node is not configured as "Passive".c

ceived NM-Vote and every NM-Vote aggregated by the FlexRay controller.c

pating in the Network Management) in the static segment.

transmission slots.

or both.c

and NM Vote.c

Vote may be separated.

scribed to a receive buffer).

**[SWS\_FrNm\_00169]** dIn every FlexRay NM node it shall be independently configurable through the configuration parameter [FrNmHwVoteEnable](#page-98-0) to use the FlexRay NM HW support for reception of NM-Votes that are transmitted in the static segment.c

**[SWS\_FrNm\_00151]** dEvery FlexRay NM node shall be capable of sending the NM-

Note: The FrIf and FrDv configuration is responsible for the actual FlexRay schedule configuration. This requirement requires that the FrNm support such a configuration.

Although it is possible to use multiple FlexRay slots to transmit NM-Data, only one slot should be used in order to limit the number of FlexRay buffers needed for the reception

**[SWS\_FrNm\_00335]** dWhen NM-Vector hardware service from the FlexRay CC is used, then FrIf\_GetNmVector will be used to retrieve the aggregated NM-Vector.c

Rationale: The FlexRay NM must be able to go to Bus Sleep state after synchronization

As specified in [\[SWS\\_FrNm\\_00147\]](#page-32-1) the FlexRay NM is capable of sending NM-Vote and NM-Data independently. Therefore several corresponding PDU formats exist for the NM-Vote and for the NM-Data. To also support an associated transmission of NM-Vote and NM-Data in the static segment the NM-Data PDU contains an optional Voting

The figure below shows the format of the Network Management PDU for example with 8 byte PDU length where the control bit vector is locacted at the first byte, the source node identifier is located in the second byte, user data is used and partial networt is enabled. The user data range is located between the system bytes and the PNC bit

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

5

34 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

Data in either a static slot or in a dynamic slot.c

of the NM-Data from different nodes.

<span id="page-33-0"></span>**7.6.2 FlexRay NM-PDU format**

<span id="page-33-1"></span>**7.6.2.1 FlexRay NM-Data PDU format**

**Byte 7** PNC bit vector - byte 3 **Byte 6** PNC bit vector - byte 2 **Byte 5** PNC bit vector - byte 1 **Byte 4** PNC bit vector - byte 0

is lost.

Bit.

vector.

4

**Table 7.1: FlexRay NM-Data PDU Format**

• In FrNm the control bit vector is mandatory and therefore not configurable.

the "global" ECUC module (see Ecu Configuration specification).

• The NM-PDU length is defined by the PduLength parameter [EcuC003\_Conf] in

dThe support of the Source Node Identifier by the FrNm module shall be configurable at pre-compile time by the configuration parameter [FrNmSourceNodeIdentifier-](#page-118-0)

Note: Setting the [FrNmSourceNodeIdentifierEnabled](#page-118-0) to FALSE means that in the NM PDU no space is occupied by the source node identifier. Hence one more byte

**[SWS\_FrNm\_00531]** dThe remaining bytes not assigned to Nm System Bytes or PNC

Note: According to [\[8\]](#page-14-10) ([TPS\_SYST\_03069], [TPS\_SYST\_03070], [TPS\_SYST\_- 03071], [TPS\_SYST\_03072]) the use and location of user data is configurable. If user data are used, the user data are placed within the PduLenght of the NM-PDU and do not overlap with the range of system bytes or PNC bit vector. If partial network functionaliy is enabled ([FrNmPnEnabled](#page-117-0) is set to TRUE) and user data are used, the user data range is exclusively located either between the system bytes and the PNC bit vector or between the PNC bit vector and the end of the NM-PDU. The length of user data

• If the user data range resides between the system bytes and the PNC bit vector, then the length of the user data range is determined by the difference of the PNC

• If the user data range resides between the PNC bit vector and the end of the NM-PDU, then the length of the user data range is determined by the difference of the NM-PDU length and the position/index of the last byte of the PNC bit vector

35 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**Byte 3** User data 1 **Byte 2** User data 0

<span id="page-34-0"></span>**[SWS\_FrNm\_00222]**

[Enabled](#page-118-0).c

Note:

**Byte 1** Source Node Identifier

**Byte 0** Set to "0" Control Bit Vector

*Upstream requirements:* [RS\\_Nm\\_02505](#page-18-6)

is available for user data or PNC bit vector

bit vector shall be available for User Data.c

range shall be calculated according the following restrictions:

bit vector offset and the length of the system bytes.

(defined by PNC bit offset + PNC bit vector length)

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

Reserved PN

Shutdown Request Bit

RptMsgRequest

If partial network functionaliy is disabled ([FrNmPnEnabled](#page-117-0) is set to FALSE) and user data are used, the user data range is determined by the difference of NM-PDU length

The NM-Data PDU Control Bit Vector of the FrNm module format is described in

Active Wakeup Bit

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

• 0: NM message does not contain synchronized Partial Network shutdown

• 1: NM message does contain synchronized Partial Network shutdown re-

• 1: NM cluster is ready to sleep (All nodes of the NM cluster are ready to

36 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

NM Coordinator Sleep Ready

and the length of the system bytes.

<span id="page-35-1"></span>**[SWS\_FrNm\_00156] Control Bit Vector Format** d

Partial Network Learning Bit

Note: Bit 1 and 2 were used in R3.2 as NM Coordinator ID (Low Bit)

*Upstream requirements:* [RS\\_Nm\\_02517,](#page-19-2) [RS\\_Nm\\_02548,](#page-19-3) [RS\\_Nm\\_02540](#page-19-4)

dThe Control Bit Vector of the FrNm module shall consist of:

• 0: Repeat Message State not requested

**Bit 0** Repeat Message Request Bit (RptMsgRequest):

• 1: Repeat Message State requested

**Bit 1** PN Shutdown Request Bit (PNSR):

**Bit 3** NM Coordinator Sleep Ready Bit:

**Bit 5** Partial Network Learning Bit (PNL):

quest for at least one PNC

• 0: NM cluster is not ready to sleep

• 0: Node has not woken up the network

• 1: Node has woken up the network

request

sleep)

**Bit 4** Active Wakeup Bit:

Network Information Bit

[\[SWS\\_FrNm\\_00156\]](#page-35-1).

**Byte** Reserved Partial

<span id="page-35-0"></span>**[SWS\_FrNm\_00055]**

c

• 0: PNC learning is not requested

• 0: Disabled / Reserved for future usage.

• 0: NM message contains no Partial Network request information

**[SWS\_FrNm\_00161]** dThe FrNm module shall set the reserved bit(s) of the Control Bit

The NM-Vote PDU format of the FrNm module is decribed in [\[SWS\\_FrNm\\_00215\]](#page-36-2).

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**[SWS\_FrNm\_00216]** dThe NM-Vote PDU format of the FrNm module shall contain a

Note: In case of transmitting the NM-Vote (combined or separately) in the dynamic segment the vote bit is not needed as the presence of the NM PDU at all is sufficient.

When the NM-Vote and NM-Data are combined within one PDU (see chapter [7.9\)](#page-55-0) the content of the NM-Vote will be combined with the content of the Control Bit Vector

37 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

Therefore within the dynamic segment it is not necessary to set the vote bit.

• 1: NM message contains Partial Network request information

• 1: PNC learning is requested

**Bit 6** Partial Network Information Bit (PNI):

**Bit 2, 7** are reserved for future extensions

<span id="page-36-0"></span>**7.6.2.2 FlexRay NM-Vote PDU format**

**Byte 0** Vote Set to "0"

<span id="page-36-2"></span>**[SWS\_FrNm\_00215] NM-Vote PDU Format** d

Voting Bit (Vote) with the following meaning:

• 0: vote against keeping awake

• 1: vote for keeping awake

<span id="page-36-1"></span>**7.6.2.3 Combination of NM-PDUs**

c

c

c

Vector to 0b.c

(CBV) Byte of the NM-Data as shown in Table [7.2](#page-0-0) below. The following requirements

Active Wakeup Bit

Active Wakeup Bit

**Table 7.2: Combined NM-Vote and NM-Data CBV Format**

**[SWS\_FrNm\_00162]** dThe FrNm module shall combine the NM-Vote PDU Format with the Control Bit Vector Format of the NM-Data PDU in case the FrNm module shall

For the FlexRay NM-PDU transmission both decoupled or immediate buffer access can

The FlexRay Reception Indication is used to indicate reception of FlexRay NM-PDU

dThe set of the Source Node Identifier shall be configurable using the configuration

38 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

NM Coordinator Sleep Ready

NM Coordinator Sleep Ready

specify this combination.

Set to "0" Partial

Vote Set to "0"

Vote Partial

<span id="page-37-0"></span>**7.6.3 FlexRay NM-PDU transmission**

<span id="page-37-1"></span>**7.6.4 FlexRay NM-PDU reception**

*Upstream requirements:* [RS\\_Nm\\_02508](#page-18-7)

<span id="page-37-3"></span>**[SWS\_FrNm\_00037]**

parameter [FrNmNodeId](#page-116-1).c

Network Information Bit

Network Information Bit

Partial Network Learning Bit

Partial Network Learning Bit

transmit the NM-Vote in the same PDU as the NM-Data.c

be used. For more details see FlexRay Interface SWS [\[9\]](#page-14-11).

receptions. For more details see FlexRay Interface SWS [\[9\]](#page-14-11).

The following requirements define the available FlexRay NM functions.

<span id="page-37-2"></span>**7.6.5 Functional requirements on FrNm API**

NM-Data PDU - CBV

**+** NM-Vote PDU

**=**

Combined CBV and Vote

AUTOSAR CP R24-11

gRequest

gRequest

Res Res RptMs-

Res Res RptMs-

dIf [FrNmRepeatMsgIndEnabled](#page-118-1) is set to TRUE and the Repeat Message Request bit set to 1 is received FrNm module shall call the callout function Nm\_RepeatMessageIndication only the first time until Repeat Message State has been left again. In case the Partial Network Learning Bit is also received with value 1 and [FrNmDynam](#page-115-0)[icPncToChannelMappingEnabled](#page-115-0) is set to TRUE the parameter pnLearningBitSet

Note: When Repeat Message Bit is received NM will enter or restart Repeat Message State, but the bits will still be received as requestor will send until he leaves Repeat Message State to be fault-tolerant regarding possible loss of messages. State Change

The FlexRay NM State machine and hence the invocation of the FlexRay NM MainFunction has to be synchronized with the FlexRay communication schedule ([\[SWS\\_FrNm\\_00168\]](#page-23-2)). FlexRay NM decisions and state changes have to be aligned to the FlexRay communication cycle. To guarantee synchronized state changes and decisions of the FrNm, the FlexRay NM MainFunction ([FrNm\\_MainFunction\\_-](#page-81-4) [<FrNmChannel.ShortName>](#page-81-4)) has to be executed within a specific time window as shown in Figure [7.3.](#page-39-1) The borders of this window are defined on one side by the availability of all NM-Votes (and availability of the repeat message bit if node detection is enabled) of the actual cycle and on the other side by the last point in time where the

As the relative time for a FlexRay cycle may vary due to the FlexRay clock rate correction, and the FlexRay NM algorithm is dependent on the synchronisation to the FlexRay network, it is not recommended to use a CPU time service. Instead this can (for example) be achieved by using an AUTOSAR OS Schedule Table which is synchronized to

39 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

shall be set to TRUE in this function call, otherwise to FALSE.c

and callout are only needed once the first time the node received it.

own NM-Vote (of the next cycle) has to be sent.

<span id="page-38-1"></span>**[SWS\_FrNm\_00494]**

<span id="page-38-0"></span>**7.7 Execution**

the global (FlexRay) time.

*Upstream requirements:* [RS\\_Nm\\_00153](#page-18-5)

FlexRay Cycle N+1

Frame with other NM-PDU (RX) Frame without NM-PDU

Frame with own NM-PDU (TX) FlexRay Nm Main Function

<span id="page-39-1"></span>**Figure 7.3: FlexRay NM Mainfunction Execution**

Note: The time duration denoted as FrIf RX-Time is the time duration between the end of transmission of the FlexRay frame till the call to [FrNm\\_RxIndication](#page-79-2) by the FlexRay Interface (FrIf) via the L-SDU Router (LSduR). The time duration denoted as FrIf TX-Time is the time duration between the FrNm's call to FrIf\_Transmit via the L-SDU Router (LSduR) till the start of the transmission of the corresponding frame.

The FlexRay NM MainFunction will hold the "automated" functionality of the FlexRay NM - as there is the periodic transmission of NM-Messages, the processing of received NM-Messages and the periodic processing of the FlexRay NM state machine (at the

<span id="page-39-2"></span>**[SWS\_FrNm\_00010]** dThe FrNm module shall call LSduR\_FrNmTransmit, which results in a call of the FlexRay Interface function FrIf\_Transmit, to transmit NM-Vote

Note: The FlexRay Interface module calls LSduR\_FrIfTxConfirmation, which in turn calls the FrNm module function [FrNm\\_TxConfirmation](#page-81-5) with E\_OK, when a NMmessage is successfully transmitted and a transmit confirmation is supported and con-

Note: The FlexRay Interface module calls LSduR\_FrIfRxIndication, which in turn calls the FrNm module function [FrNm\\_RxIndication](#page-79-2), when a NM-message is received. It is up to the implementation as to how the FrNm module is to handle the

40 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

and NM-Data if the transmission of cyclic NM-messages is started.c

FrNm MainFunction activation window

FlexRay Cycle N

<span id="page-39-0"></span>**7.7.1 FlexRay NM-Main Function structure**

boundary between two NM-Repetition Cycles).

figured within the FlexRay Interface.

FrIf RX-Time

Point in time where all NM-PDUs of the actual cycle are available AUTOSAR CP R24-11

Point in time where the own NM-PDU must be provided

FrIf TX-Time

t

) should execute the FlexRay NM

data from the NM-message. It can be immediately processed (to reduce the memory consumption), or it can be stored to be available to be processed (to reduce computing

**[SWS\_FrNm\_00375]** dThe FrNm module shall retrieve the current FlexRay communi-

Note: The FlexRay NM module integrator shall define a schedule to activate the

MainFunction ([FrNm\\_MainFunction\\_<FrNmChannel.ShortName>](#page-81-4)) at least once a FlexRay communication cycle, synchronous to the FlexRay global time when FlexRay global time is available within the time window depicted in Figure [7.3.](#page-39-1) The execution of the FlexRay NM MainFunction should not cross a FlexRay cycle boundary. The FlexRay NM MainFunction should be executed periodically even when FlexRay global time is no longer available. The periodicity of FlexRay NM MainFunction is configurable in the SchM configuration which has to correspond to the value of the [FrNmMainFunc-](#page-108-1)

Rationale: This is necessary because FlexRay NM state changes may influence whether the NM-Vote PDU should be transmitted in the subsequent cycle. Since state changes are influenced by the aggregated NM vote in a given cycle and the state change subsequently influences the NM-Vote, the FlexRay NM MainFunction must execute in a time window bounded by the cycle end and the transmission slot for the

Note: The AUTOSAR OS [\[10\]](#page-14-12) provides the method of Schedule Tables which can be synchronized with a Global Time. These could be used to fulfill the FlexRay NM execution requirements. The AUTOSAR FlexRay NM shall try to use the second absolute timer whenever possible as race conditions might occur between the FlexRay NM access to the first absolute timer and the FlexRay Interface Job List execution function

**[SWS\_FrNm\_00356]** dThe state machine guards, transitions, conditions, and actions should be evaluated at most once in each execution of the [FrNm\\_MainFunction\\_-](#page-81-4)

**[SWS\_FrNm\_00311]** dFlexRay NM module shall provide a configuration parameter named [FrNmMainAcrossFrCycle](#page-101-0) to select adapt the behavior of the FlexRay NM

41 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

MainFunction to the point in time the FlexRay NM MainFunction is executed.c

FlexRay NM MainFunction synchronously to the FlexRay communication cycle.

cation cycle via the API FrIf\_GetGlobalTime().c

<span id="page-40-0"></span>**7.7.2 FlexRay NM-MainFunction execution**

Note: The FrNm module's environment (SchM[2](#page-40-1)

[tionPeriod](#page-108-1) configuration parameter.

NM-Vote PDU ([\[SWS\\_FrNm\\_00168\]](#page-23-2)).

access to the first absolute timer.

[<FrNmChannel.ShortName>](#page-81-4).c

<span id="page-40-1"></span><sup>2</sup>part of the RTE module

time).

**Figure 7.4: Example NM PDU containing PNC bit vector**

Note: If the FlexRay NM Vector is only available at the end of a FlexRay cycle then evaluation takes place in the following FlexRay cycle. - This depends on the configuration

**[SWS\_FrNm\_00467]** dThe evaluation of the condition RepetitionCycleCompleted and thus the generation of the RepetitionCycleCompleted event shall be subject to the fol-

1. If [FrNmMainAcrossFrCycle](#page-101-0) is set to FALSE, then a RepetitionCycleCompleted event shall be generated in the last FlexRay communication cycle of the repetition

2. If [FrNmMainAcrossFrCycle](#page-101-0) is set to TRUE, then a RepetitionCycleCompleted event shall be generated if a repetition cycle boundary has been crossed since the previous call of the FlexRay NM MainFunction execution before any vote is

Example for case 1: If the votes are scheduled in cycles 1 and 2, and the repetition cycle period is 4 FlexRay communication cycles, then the RepetitionCycleCompleted

Example for case 2: If the votes are scheduled in cycles 1 and 2, and the repetition cycle period is 4 FlexRay communication cycles, then the RepetitionCycleCompleted

Note: CycleNumber stands for the FlexRay communication cycle number whose value is anywhere between 0 and 63 as integers. RepetitionCycleLength is the number of communication cycles within one NM Repetition Cycle. FlexRay "CycleEnd" Event is the event generated at the boundary of two consecutive FlexRay communication

42 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

event can be generated (once only) any time during cycle 3, 7, 11, 15, etc..

can be generated (once only) any time during cycle 0, 4, 8, 12, 16, etc.

and implementation of the FlexRay communication controller hardware.

cycle after we receive all the votes.

lowing rules:

c

cycles.

transmitted.

<span id="page-42-1"></span>**7.8 Additional Features**

*Upstream requirements:* [RS\\_Nm\\_00150,](#page-18-8) [RS\\_Nm\\_00144](#page-18-9)

configured for the AUTOSAR FlexRay NM coordination algorithm.

<span id="page-42-3"></span>**7.8.2 Detection of Remote Sleep Indication (optional)**

dThe AUTOSAR FlexRay NM algorithm shall support up to 64 nodes per NM-Cluster.c

Note: The AUTOSAR FlexRay NM algorithm can support an arbitrary number of nodes per NM-cluster (even more than the maximum of 64 nodes per FlexRay cluster). This upper limit is only a matter of configuration, since the upper limit is not fixed and depends on the trade off between response time, fault-tolerance and resulting bus load

The "Remote Sleep Indication" signals a situation where a node detects that all other nodes are ready to sleep, but the node where the indication occurs is still keeping the

dThe detection of remote sleep indication by the FrNm module shall be configurable at pre-compile time by the configuration parameter [FrNmRemoteSleepIndicatio-](#page-99-0)

Note: If a node is configured as Passive [\[SWS\\_FrNm\\_00187\]](#page-45-1), then the remote sleep indication shall not be used because the node cannot vote so it is incapable of being the only node keeping the NM Cluster awake. Consequently the remote sleep indication

dIf no NM-messages with an indication to keep the bus awake are received in the Normal Operation State for a configurable amount of time determined by the [FrNm-](#page-109-1)[RemoteSleepIndTime](#page-109-1), then the NM shall notify the Generic NM Interface module that all other nodes in the cluster are ready to sleep (the 'Remote Sleep Indication') by

**[SWS\_FrNm\_00186]** dThe FrNm module shall reject a check of Remote Sleep Indication ([FrNm\\_CheckRemoteSleepIndication](#page-71-2)) when not in Network Mode. The

43 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-42-2"></span>**7.8.1 Cluster size**

<span id="page-42-4"></span>**[SWS\_FrNm\_00179]**

bus awake.

[nEnabled](#page-99-0).c

<span id="page-42-5"></span>**[SWS\_FrNm\_00180]**

simply cannot occur.

<span id="page-42-0"></span>**[SWS\_FrNm\_00181]**

*Upstream requirements:* [RS\\_Nm\\_00150](#page-18-8)

*Upstream requirements:* [RS\\_Nm\\_00052](#page-18-10)

calling Nm\_RemoteSleepIndication.c

function [FrNm\\_CheckRemoteSleepIndication](#page-71-2) shall immediately return the value

<span id="page-43-0"></span>**[SWS\_FrNm\_00229]** dIf a Remote Sleep Indication has been previously detected by the FrNm module and if an NM-message with an indication to keep the bus awake is received in the Normal Operation State or Ready Sleep State, then the NM shall notify the Generic NM Interface module that some nodes in the cluster are not ready to sleep anymore (Remote Sleep Cancellation) by calling Nm\_RemoteSleepCancellation. The Remote Sleep cancellation needs to be provided as soon as a vote is received to

Note: Specifically, this should not be delayed until the end of the repetition cycle bound-

**[SWS\_FrNm\_00230]** dIf Remote Sleep Indication has been previously detected and the FrNm enters the Repeat Message State from the Normal Operation State or from the Ready Sleep State, then the NM shall notify the Generic NM Interface module that some nodes in the cluster are not ready to sleep anymore (the 'Remote Sleep

Note: In case of [FrNmRemoteSleepIndTime](#page-109-1) = [FrNmRepetitionCycle](#page-110-0) it is possible that NM calls RemoteSleepIndication() and RemoteSleepCancellation() within one Repetition Cycle. This does not affect any external behavior since NM does not change NM Mode. Therefore, the [FrNmRemoteSleepIndTime](#page-109-1) should be greater than one

**[SWS\_FrNm\_00322]** dIn order to support the NM Coordination algorithm in the NmIf module, an indication Nm\_SynchronizationPoint provided to the NmIf module only at the repetition cycle boundaries, when the FrNm module is in Network Mode, and when the configuration parameter [FrNmSynchronizationPointEnabled](#page-119-0) is set to

**[SWS\_FrNm\_00323]** d[FrNmSynchronizationPointEnabled](#page-119-0) is allowed to be set

Nodes that have the Node Detection Feature enabled will send Identification Data (NM-Data PDU) on the bus (see chapter [7.6.2\)](#page-33-0) if in the Repeat Message State (see chapter [7.2.3.1\)](#page-26-1) or in the Normal Operation State. These data can be received by other nodes

44 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

to true only when [FrNmRemoteSleepIndicationEnabled](#page-99-0) is set to TRUE.c

Cancellation') by calling Nm\_RemoteSleepCancellation.c

[FrNmRepetitionCycle](#page-110-0)to ensure that all possible votes are regarded.

E\_NOT\_OK when not in Network Mode and shall not execute any functionality.c

keep the network awake.c

ary.

TRUE.c

<span id="page-43-1"></span>**7.8.3 Detection of Nodes (optional)**

using the [FrNm\\_GetNodeIdentifier](#page-68-3) function.

A node can identify (detect) nodes on the FlexRay Bus by repeatedly calling the previ-

To ensure that all nodes (that are configured to do so) will send their Identification Data, the [FrNm\\_RepeatMessageRequest](#page-68-2) can be used to bring all nodes to the Repeat

dThe support for user data in the FrNm module shall be configurable at pre-compile

**[SWS\_FrNm\_00447]** dWhen [FrNm\\_SetUserData](#page-66-3) is called the FrNm module shall set the Network Management user data for the Network Management PDUs transmited

**[SWS\_FrNm\_00448]** dWhen [FrNm\\_GetUserData](#page-66-4) is called FrNm module shall return the Network Management user data of the most recently received Network Manage-

Alternatively to the usage of the FrNm APIs to set and get user data, FrNm may use

**[SWS\_FrNm\_00446]** dIf [FrNmComUserDataSupport](#page-96-1) is enabled the API [FrNm\\_Se-](#page-66-3)

**[SWS\_FrNm\_00364]** dIf [FrNmComUserDataSupport](#page-96-1) is set to TRUE and NM-PDU is not configured for triggered transmission in FrIf (FrIfImmediate = TRUE) the FrNm shall collect the NM User Data from the referenced NM I-PDU by calling "PduR\_FrNmTriggerTransmit" and combine the user data with the further NM bytes each time before it requests the transmission of the corresponding NM message.c

**[SWS\_FrNm\_00450]** dWhen PduR\_FrNmTriggerTransmit() returns E\_NOT\_OK, the

Note: The transmission of outdated NM data can be avoided by not stopping the IPdu

45 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

FrNm shall use the last transmitted value for NmUserData.c

in COM used for NmUserData transmission.

time by the configuration parameter [FrNmUserDataEnabled](#page-100-1).c

ously mentioned function.

<span id="page-44-0"></span>**7.8.4 User data (optional)**

*Upstream requirements:* [RS\\_Nm\\_00150](#page-18-8)

the COM to retrieve its user data.

[tUserData](#page-66-3) shall not be available.c

<span id="page-44-1"></span>**[SWS\_FrNm\_00077]**

next on the bus.c

ment PDU.c

Message State.

<span id="page-45-2"></span>**[SWS\_FrNm\_00365]** dIf [FrNmComUserDataSupport](#page-96-1) is set to TRUE, the FrNm shall call PduR\_FrNmTxConfirmation within the message transmission confirmation function [FrNm\\_TxConfirmation](#page-81-5) called by the LSduR and with the result passed

**[SWS\_FrNm\_00366]** dIf [FrNmComUserDataSupport](#page-96-1) is set to TRUE the FrNm implementation shall provide an API [FrNm\\_Transmit](#page-73-4). [FrNm\\_Transmit](#page-73-4) shall be an empty function returning E\_OK at any time as an additional asynchronous message

Hint: NM user data is handled by a SW-C like a "normal signal". User data consistency is guaranteed even if more than one SWC send user data. Relocation of a SW-C / VFB

Hint: SW-C sends a signal containing user data, RTE propagates signal to COM, COM have to be configured that all user data signals of a channel are aggregated in one IPDU. Send type of that IPDU have to be configured "NONE" (-> COM never sends

Note: Missing abstraction of user data content and structure (length and structure of

Nodes that are configured as a "Passive" Mode shall participate in the cluster NM only in a passive way–unable to transmit any NM vote or NM data. Such nodes can only receive NM-Votes, but can not transmit votes that keep the cluster awake. Such a passive node can never change to the Normal Operation State (in the State Machine). It is a configuration error if the ComM calls the Nm\_NetworkRequest for such a node.

dThe Passive Mode Configuration shall be configurable at pre-compile time by the

**[SWS\_FrNm\_00188]** dIf Passive Mode Configuration is enabled [\[SWS\\_FrNm\\_00187\]](#page-45-1), then the FrNm module shall not use the Remote Sleep Indication options

Note: Configuration parameter [FrNmRemoteSleepIndicationEnabled](#page-99-0) shall be

46 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

by LSduR.c

concept supported.

NM user data is OEM specific

<span id="page-45-1"></span>**[SWS\_FrNm\_00187]**

[\[SWS\\_FrNm\\_00180\]](#page-42-5).c

set to false.

this signal)

transmission is not possible on FlexRay.c

Note: does not define a receive path for NM User Data.

<span id="page-45-0"></span>**7.8.5 Passive Node Configuration (optional)**

*Upstream requirements:* [RS\\_Nm\\_00150,](#page-18-8) [RS\\_Nm\\_02511](#page-19-5)

configuration parameter [FrNmPassiveModeEnabled](#page-98-1).c

Upper layers could use the optional PDU Rx Indication to detect NM activity (reception of a NM-Vote, NM-Data, or combined NM-Data and Vote PDU) on the FlexRay bus. However, since many NM PDUs could be received, especially when using the static

<span id="page-46-3"></span>**[SWS\_FrNm\_00189]** dThe NM PDU Reception indication shall be configurable at precompile time by the configuration parameter [FrNmPduRxIndicationEnabled](#page-98-2).c

**[SWS\_FrNm\_00190]** dIf NM PDU Reception indication is enabled [\[SWS\\_FrNm\\_00189\]](#page-46-3), then the FrNm module shall call the function Nm\_PduRxIndi-

<span id="page-46-4"></span>**[SWS\_FrNm\_00191]** dThe inclusion of the optional state change notification service shall be configurable at pre-compile time by the configuration parameter [FrNmState-](#page-99-1)

**[SWS\_FrNm\_00192]** dIf the optional state change notification service is enabled [\[SWS\\_FrNm\\_00191\]](#page-46-4), then the FrNm module shall notify all state changes except when entering Bus Sleep Mode during initialization to the NmIf module by calling Nm\_Stat-

As described in more detail in [7.9,](#page-55-0) the FlexRay NM shall support the transmission and reception of PDU on both FlexRay channels (A and B). For the static segment this feature is supported by the FrIf, where for the dynamic segment this feature must be provided by the FlexRay NM itself, by sending (and receiving) two PDUs (one for FlexRay channel A and one for FlexRay channel B). The following requirements describe the

**[SWS\_FrNm\_00231]** dThe dual FlexRay channel PDU support of the FlexRay NM shall be statically configurable at pre-compile time by the configuration parameter

47 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

segment for PDU transmission, it is not recommended to use this service.

<span id="page-46-0"></span>**7.8.6 NM PDU Rx Indication (optional)**

cation at the successful reception of an NM-PDU.c

<span id="page-46-2"></span>**7.8.8 Dual FlexRay Channel PDU support (optional)**

<span id="page-46-1"></span>**7.8.7 State change notification (optional)**

[ChangeIndicationEnabled](#page-99-1).c

eChangeNotification.c

required functionality.

[FrNmDualChannelPduEnable](#page-97-0).c

**[SWS\_FrNm\_00357]** dVote changes for all nodes except one in a FlexRay cluster in certain dual-FlexRay channel topologies[3](#page-47-2) shall be forbidden in the next-to-last repetition cycle before the Ready Sleep Counter expires, i.e., the NM votes transmitted by the Single-FlexRay channel nodes will be identical in both the last repetition cycle and the next-to-last repetition cycle if the Ready Sleep Counter were to expire. This shall be statically configurable at pre-compile time by the configuration parameter [FrNmVot-](#page-100-2)

Rationale: One of the challenges with extending the current strategy to dual-FlexRay channel configurations is that votes transmitted by single-FlexRay channel nodes are not visible to single-FlexRay channel nodes on the opposite FlexRay channel. Avoidable race conditions might arise due to an inherent delay in forwarding the vote by the dual-FlexRay channel node for topologies where certain nodes are connected to only a single FlexRay channel and certain other nodes are connected to the other FlexRay channel. However, it can be readily mitigated with a slight modification where vote changes by nodes voting only on a single FlexRay channel are forbidden to change their vote in the next-to-last repetition cycle before the possible expiration of the Ready

**[SWS\_FrNm\_00402]** dThe position of the CWU bit in NM messages shall be defined

**[SWS\_FrNm\_00410]** dIf FrNmCwuRxEnabled is TRUE, [FrNmCarWakeUpFilterEn](#page-114-0)[abled](#page-114-0) is FALSE and NM PDU is received where the car wakeup bit is '1', FrNm shall call Nm\_CarWakeUpIndication and perform the standard Rx indication handling.c

**[SWS\_FrNm\_00411]** dIf [FrNm\\_GetPduData](#page-67-2) is called in the context of Nm\_CarWake-UpIndication, FrNm shall return the PDU data of the PDU that causes the call of

Note: This is required to enable the ECU to identify detail about the sender of the car

<span id="page-47-2"></span><sup>3</sup>The challenging topology to manage effectively is the topology that has nodes attached only to

48 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

Channel A, nodes attached only to Channel B, and nodes that are dual-channel.

by [FrNmCarWakeUpBytePosition](#page-113-0) and [FrNmCarWakeUpBitPosition](#page-113-1).c

[ingNextToLastRepetitionCycleDisable](#page-100-2).c

Sleep Counter.

<span id="page-47-1"></span>**7.8.9.1 Rx Path**

wakeup request.

<span id="page-47-0"></span>**7.8.9 Car Wakeup (optional)**

Nm\_CarWakeUpIndication.c

**[SWS\_FrNm\_00412]** dIf FrNmCwuRxEnabled is TRUE, [FrNmCarWakeUpFilterEn](#page-114-0)[abled](#page-114-0) is TRUE and a Nm PDU is received where the car wakeup bit is '1' and the received Node ID is equal to FrNmCarWakeUpFilterNodeId the FrNm module shall call Nm\_CarWakeUpIndication and perform the standard Rx Indication handling.c

Note: The car wakeup filter is necessary to realize sub gateways that only consider the

The transmission of the car wakeup bit shall be handled by the application using the

49 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

car wakeup of the central Gateway to avoid wrong wakeups.

NM user data mechanism provided by the FrNm module.

<span id="page-48-0"></span>**7.8.9.2 Tx Path**

FrNmCarWakeUpFilterNodeId

[false]

[false]

[false]

== received Node ID

[true]

[true]

FrNm\_RxIndication

FrNmCwuRxEnabled

CWU bit in NM message == 1

FrNmCarWakeUpFilterEnabled

call

<span id="page-49-0"></span>**7.8.10 Coordinated Bus Shutdown (optional)**

described in the Nm module.

Nm\_CarWakeUpIndication()

[false]

[true]

[true]

Standard RX indication handling

end

**Figure 7.5: CarWakeUp indication handling**

When having more than one coordinator connected to the same bus a special bit in the CBV, the NmCoordinatorSleepReady bit is used to indicate that the main coordinator requests to start shutdown sequence. The main functionality of the algorithm is

50 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

copy data to internal buffer

**[SWS\_FrNm\_00396]** dIf FrNm has entered Network Mode or called Nm\_CoordReadyToSleepCancellation before it shall notify the Nm by calling Nm\_CoordReadyToSleepIndication on the first reception of a NM message with the with

**[SWS\_FrNm\_00451]** dIf FrNm called Nm\_CoordReadyToSleepIndication and is still in Network Mode it shall notify the NmIf by calling Nm\_CoordReadyToSleepCancellation on the first reception of a NM Message with the NmCoordinatorSleep-Ready bit (See CBV) set to 0. The Nm\_CoordReadyToSleepCancellation shall

**[SWS\_FrNm\_00398]** dThe NMcoordinatorSleepReady bit in the Control Bit Vector

**[SWS\_FrNm\_00397]** dThe API [FrNm\\_SetSleepReadyBit\(\)](#page-76-3) and the feature "Coordinated Bus Shutdown" shall only be available if [FrNmCoordinatorSyncSupport](#page-96-2) is

To reduce the power consumption of communication domains, it shall be possible to switch off the communication stack of ECUs during active bus communication. To control the shutdown and wakeup of these ECUs (cluster) in a standardized way, the AUTOSAR Network Management shall be used. Thus the AUTOSAR FrNm must be

An overview regarding the partial network cluster functionality can be found in docu-

dThe FrNm extensions for partial networking are enabled with the configuration switch

dFrNm shall be able to distinguish between a NM PDU which contains a PNC bit vector and a NM PDU which does not contain a PNC bit vector. This is indicated by the Partial Network Information Bit (PNI) in the CBV of the NM PDU. Meaning of the PNI bit:

51 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

Note: It is not possible to switch of only one ECU in a FlexRay cluster.

the NmCoordinatorSleepReady bit (see CBV) set to 1.c

shall be set via the API FrNm\_SetSleepReadyBit.c

<span id="page-50-0"></span>**7.8.11 Extension for Partial Network (optional)**

only be called in Network Mode.c

extended by the following Features.

<span id="page-50-2"></span>**[SWS\_FrNm\_00405]**

[FrNmPnEnabled](#page-117-0).c

<span id="page-50-1"></span>**[SWS\_FrNm\_00404]**

ment Guide to Mode Management [\[11\]](#page-14-13).

*Upstream requirements:* [RS\\_Nm\\_02517](#page-19-2)

*Upstream requirements:* [RS\\_Nm\\_02517,](#page-19-2) [RS\\_Nm\\_02527](#page-19-6)

• 0 == NM PDU contains no PNC bit vector

set to TRUE.c

• 1 == NM PDU contains a PNC bit vector

Note: Each bit in PNC bit vector represents on particular PNC. The meaning of PNC

**[SWS\_FrNm\_00406]** dIf [FrNmPnEnabled](#page-117-0) is FALSE, FrNm shall perform the standard

dIf [FrNmPnEnabled](#page-117-0) is TRUE and the PNI bit in the NM PDU provided by [FrNm\\_-](#page-79-2) [RxIndication](#page-79-2)() has the value 0, FrNm shall perform the standard FrNm RxIndication

dIf [FrNmPnEnabled](#page-117-0) is TRUE the PNI bit in the received NM-PDU is set to 1 and one

• [FrNmSynchronizedPncShutdownEnabled](#page-119-1) is set to TRUE and the PNSR bit

then the FrNm module shall extract the PNC bit vector from the received NM-PDU according to the partial network configuration (NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NM-channel) and forward the PNC bit

Note: The PNSR bit shall be evaluated only if [FrNmSynchronizedPncShutdownEn-](#page-119-1)

Note: For FlexRay all Nm message are relevant independent of the content of a received PNC bit vector, because a single Nm Node cannot shutdown independent of the bus. Therefore the output value of "RelevantPncRequestDetectedPtr" (see func-

52 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

• [FrNmSynchronizedPncShutdownEnabled](#page-119-1) is set to FALSE

FrNm RxIndication and the partial networking extensions shall be disabled.c

c

bit is as follow:

<span id="page-51-0"></span>**7.8.11.1 RX-Path**

<span id="page-51-1"></span>**[SWS\_FrNm\_00407]**

<span id="page-51-2"></span>**[SWS\_FrNm\_00537]**

is set to 0

[abled](#page-119-1) is set to TRUE.

• 0 == PNC is released

• 1 == PNC is requested

*Upstream requirements:* [RS\\_Nm\\_02517](#page-19-2)

*Upstream requirements:* [RS\\_Nm\\_02517](#page-19-2)

of the following pre-conditions is valid:

and omitting the extensions for partial networking.c

vector by calling Nm\_PncBitVectorRxIndication.c

tion call of Nm\_PncBitVectorRxIndication) has to be ignored

• Please note: control bit vector is mandatory and resides always in byte 0

Byte 2 and Byte 3 of the NM PDU contain user data and Byte 4 to Byte 7 of the NM

For this example four NmPnFilterMaskBytes shall be defined. The values of the PN

• NmPnFilterMaskByteIndex = 0 with NmPnFilterMaskByteValue = 0x01

• NmPnFilterMaskByteIndex = 1 with NmPnFilterMaskByteValue = 0x97

• NmPnFilterMaskByteIndex = 2 with NmPnFilterMaskByteValue = 0x00

• NmPnFilterMaskByteIndex = 3 with NmPnFilterMaskByteValue = 0x00

Note: The offset for the PNC bit vector is derived from the Nm module (NmPncBitVectorOffset). The PNC bit vector length is derived from the Nm module per NM-channel (NmPncBitVectorLength). The PN filter mask (NmPnFilter-MaskByteIndex and NmPnFilterMaskByteValue) located and used in the Nm

dIf [FrNmSynchronizedPncShutdownEnabled](#page-119-1) is TRUE, the PNI bit in the received NM-PDU is 1, the PNSR bit in the received NM-PDU is 1 and the corresponding ComMChannel configured via [FrNmComMNetworkHandleRef](#page-120-0) is actively coordinated (ComMPncGatewayType set to COMM\_GATEWAY\_TYPE\_ACTIVE), then the FrNm module shall report the runtime error [FRNM\\_E\\_INVALID\\_PN\\_SYNC\\_SHUTDOWN\\_REQUEST](#page-59-5) to the Default Error Tracer, ignore the PNSR bit and handle the PDU as usual NM

Note: The handling should support the robustness of the PN regarding a synchronized

53 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**Byte 0 Byte 1 Byte 2 Byte 3 Byte 4 Byte 5 Byte 6 Byte 7**

0x40 0x00 0xFF 0xFF 0x12 0x8E 0x80 0x01

• [FrNmSourceNodeIdentifierEnabled](#page-118-0) = TRUE (reside in byte 1)

Example:

module.

PDU.c

<span id="page-52-0"></span>**[SWS\_FrNm\_00504]**

• NmPncBitVectorOffset = 4

• NmPncBitVectorLength = 4

PDU contain the PNC bit vector:

• Calculated length of user data range = 2

CBV NID User Data PNC bit vector

*Upstream requirements:* [RS\\_Nm\\_02544,](#page-19-7) [RS\\_Nm\\_02548](#page-19-3)

shutdown handling when the NM of an ECU is malfunctioning.

filter mask are used according to the partial network design e.g:

dIf [FrNmSynchronizedPncShutdownEnabled](#page-119-1) is TRUE, the PNI bit in the received NM-PDU is set to 1 and the PNSR bit is set to 1, FrNm module shall extract the PNC bit vector from the received NM-PDU according to the partial network configuration ( NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NMchannel) and forward the PNC bit vector by calling Nm\_ForwardSynchronizedPnc-

Note: PNSR Bit set to 1 is only possible if a synchronized PNC shutdown is requested. A synchronized PNC shutdown should be handled across the PN topology. Therefore, it is assumed that either all coordinators have the synchronized PNC shutdown enabled or all coordinators have the synchronized PNC shutdown disabled. A mixture of both

dIf [FrNmPnEnabled](#page-117-0) is TRUE, FrNm shall set the value of the PNI bit to 1 in transmitted

Note: If partial networking is used on the ECU, this ECU always has to send Partial

dIf [FrNmPnEnabled](#page-117-0) is FALSE, FrNm shall set the value of the PNI bit to 0 in transmit-

dIf FrNmGlobalPnSupport is set to TRUE, the FrNm module shall store the latest PNC bit vector per NM-channel everytime the PNC bit vector has been fetched from the Nm

dIf FrNmGlobalPnSupport is set to TRUE, a NM-PDU has been transmitted on a NM-Channel and [FrNm\\_TxConfirmation](#page-81-5) is called with result E\_OK for this NM-PDU,

54 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

would lead to an unsynchronized PNC shutdown, which has to be avoided.

<span id="page-53-3"></span>**[SWS\_FrNm\_00540]**

Shutdown.c

<span id="page-53-0"></span>**7.8.11.2 TX-Path**

<span id="page-53-1"></span>**[SWS\_FrNm\_00409]**

<span id="page-53-2"></span>**[SWS\_FrNm\_00452]**

<span id="page-53-4"></span>**[SWS\_FrNm\_00562]**

<span id="page-53-5"></span>**[SWS\_FrNm\_00563]**

ted NM PDUs.c

NM PDUs.c

*Upstream requirements:* [RS\\_Nm\\_02517](#page-19-2)

Network Information in its NM user data.

*Upstream requirements:* [RS\\_Nm\\_02517](#page-19-2)

*Upstream requirements:* [RS\\_Nm\\_02571](#page-19-8)

*Upstream requirements:* [RS\\_Nm\\_02571](#page-19-8)

modul via call of Nm\_PncBitVectorTxIndication.c

*Upstream requirements:* [RS\\_Nm\\_02544](#page-19-7)

then the FrNm shall forward the confirmation to Nm by calling Nm\_PncBitVectorTx-Confirmation with the stored PNC bit vector (see [\[SWS\\_FrNm\\_00562\]](#page-53-4)) for this NM-

Note: The confirmation towards the Nm is always performed, independent of the reason for transmission of a NM-PDU (e.g. NM-PDU transmitted with the current re-

dIf FrNmGlobalPnSupport is set to TRUE, a NM-PDU has been transmitted on a NM-Channel and [FrNm\\_TxConfirmation](#page-81-5) is called with result E\_NOT\_OK or the transmission request for this NM-PDU was not accepted (LSduR\_FrNmTransmit returned E\_NOT\_OK) for this NM-PDU, then the FrNm module shall forward the confirmation to Nm by calling Nm\_PncBitVectorTxConfirmation with the stored PNC bit vector

Note: The call of Nm\_PncBitVectorTxConfirmation with E\_NOT\_OK is used by the Nm module to perform the synchronized PNC shutdown handling if configured.

dIf [FrNmPnEnabled](#page-117-0) is TRUE and a NM-PDU has to be transmitted (either as NM-PDU with requested PNCs or as PN shutdown message), the FrNm module shall additionally fetch the PNC bit vector by calling Nm\_PncBitVectorTxIndication and copy the PNC bit vector with respect to NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NM-channel to the NM-PDU before requesting the

• The transmission of a NM-PDU has to consider user data if the usage of user

• PNC bit vector is always fetched up front to a transmission request independent if immediate transmission in FrIf (FrIfImmediate) is set to TRUE or FALSE. This should ensure to re-start the PN reset timer of the affected PNC in the Nm on a

All internal PNC requests are maintained by ComM. ComM forwards the aggregated internal PNC requests per channel as PNC bit vector to NmIf. This PNC bit vector

55 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

data is configured. Please refer to [7.8.4](#page-44-0) User data (optional).

<span id="page-54-0"></span>**7.8.11.3 Handling of Internal Requested Partial Network Clusters**

(see [\[SWS\\_FrNm\\_00562\]](#page-53-4)) for this NM-Channel with result set to E\_NOT\_OK.c

quested PNCs or NM-PDU transmitted as PN shutdown message).

channel with result set to E\_OKc

*Upstream requirements:* [RS\\_Nm\\_02571](#page-19-8)

*Upstream requirements:* [RS\\_Nm\\_02550,](#page-19-9) [RS\\_Nm\\_02519](#page-19-10)

<span id="page-54-2"></span>**[SWS\_FrNm\_00564]**

<span id="page-54-1"></span>**[SWS\_FrNm\_00565]**

Note:

transmission of the NM-PDU.c

transmission request.

carries the so-called "Internal Request Array". The FrNm has to retrieve the latest IRA from NmIf every time an NM-PDU is transmitted. NmIf provides the IRA information to FrNm and updates the PNC reset timer (each time a relevant PNC is transmitted, the

Note: For all configured NM-channel where [FrNmPnEnabled](#page-117-0) is set TRUE, the FrNm will call Nm\_PncBitVectorTxIndication(<NM-channel>, <buffer

nal PNC requests>) (see [\[SWS\\_FrNm\\_00565\]](#page-54-1), [\[SWS\\_FrNm\\_00569\]](#page-78-1) and [\[SWS\\_FrNm\\_00572\]](#page-78-3)) to indicate the transmission and to retrieve the current internal PNC requests as PNC bit vector with respect to the configured NmPncBitVector-Length. The FrNm will copy received internal PNC requests to the PNC bit vector

The following sections describe requirements for the scheduling of NM PDUs on the

As mentioned in chapter [7.6,](#page-31-0) the FlexRay NM is configurable to transmit the NM-Vote and NM-Data in different PDUs. Therefore the FlexRay NM offers seven possibilities for the transmission of NM-messages. They are enumerated below and summarized

1. NM-Vote and NM Data transmitted within one PDU in static segment. The NM-

2. NM-Vote and NM-Data transmitted within one PDU in dynamic segment. The

3. NM-Vote and NM-Data are transmitted in the static segment in separate PDUs. This alternative is not recommended - Alternative 1 should be used instead.

5. NM-Vote is transmitted in dynamic and NM-Data is transmitted in static segment. This alternative is not recommended - Possibility 2 or 6 should be used instead.

6. NM-Vote and NM-Data are transmitted in dynamic segment in separate PDUs.

5

56 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

PDU Type NM-Vote 3 and 4 5 and 6

7. NM-Vote and a copy of the CBV are transmitted in the static segment (using the FlexRay NM Vector support) and NM-Data is transmitted in the dynamic segment

FlexRay Segment

Static Dynamic

4. NM-Vote transmitted in static and NM-Data transmitted in dynamic segment.

presence (or non-presence) of the PDU corresponds to the NM-Vote

FlexRay bus - for both dynamic segment and static segment.

Vote has to be realized as separate bit within the PDU.

to store the unfiltered PNC bit vector of aggregated inter-

PNC reset timer is re-started).

bytes of the NM-PDU.

<span id="page-55-0"></span>**7.9 Schedule details**

in the subsequent table.

(see chapter [7.6.2.3\)](#page-36-1).

4

**Table 7.3: Summary of FlexRay PDU schedule alternatives**

Note: If the NM-Vote is transmitted in the static segment of the FlexRay schedule

Although every node can be configured independently to one of the above seven op-

In addition to the above PDU transmission alternatives FlexRay offers two physical channels where data can be transmitted. Frames can be transmitted on FlexRay Channel A, FlexRay Channel B or on both FlexRay Channels. For the dynamic segment a transmission on both FlexRay channels requires two transmission- and receive-buffers as the FlexRay Protocol does not support shared transmission on FlexRay channel A and B in dynamic slots. In this special case the FlexRay NM can be configured to

**[SWS\_FrNm\_00234]** dIn the case when a combined NM-Vote and CBV is transmitted in static and dynamic segment, the FrNm module shall use the combined NM-Vote and

This section defines the schedule specific requirements that are required for a reliable

**[SWS\_FrNm\_00193]** dThe FrNm module's integrator shall define the FlexRay NM Voting Cycle ([FrNmVotingCycle](#page-111-1) configuration parameter) as the number of cycles

Note: The value of the NM-Voting Cycle is typically determined by the number of cycles needed to transmit the votes of all nodes. For example, if only one slot in the dynamic segment is used, then the 3 nodes transmitting in the dynamic segment would require that the Voting Cycle is set to 4 - see also [\[SWS\\_FrNm\\_00195\]](#page-57-1), [\[SWS\\_FrNm\\_00196\]](#page-57-2)

**[SWS\_FrNm\_00194]** dThe FrNm module's integrator shall define the FlexRay NM Data Cycle ([FrNmDataCycle](#page-107-1) configuration parameter) as the number of cycles needed to

57 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

(alternative 1, 3, 4 and 7), the usage of the HW NM-Vector support is possible.

tions it is beneficial to choose a "common" transmission alternative.

Combined NM-Vote and

CBV

support a double transmit and receive (see [7.8.8\)](#page-46-2).

<span id="page-56-0"></span>**7.9.1 FlexRay NM Cycle requirements**

transmission of FlexRay NM-messages.

and Figure [10.9.](#page-128-1)

CBV in the static part for the evaluation of the NM-Vote.c

needed to transmit–at least once–the NM-Vote of every node.c

transmit the NM-Data of every node at least once.c

NM-Data 3 and 5 4,6 and 7 NM-Vote and NM-Data 1 2

7 -

Note: The value of the NM-Data Cycle is typically determined by the number of cycles needed to transmit the NM-Data of all nodes using the dynamic segment. For example, if only one slot in the dynamic segment is used and 5 nodes transmit their NM-Data in the dynamic segment, then the NM-Data Cycle is set to 8 - see also

<span id="page-57-1"></span>**[SWS\_FrNm\_00195]** dThe FlexRay NM schedule specific cycle configuration parameters [FrNmVotingCycle](#page-111-1), [FrNmDataCycle](#page-107-1) and [FrNmRepetitionCycle](#page-110-0) shall have

Rationale: The restriction of the configuration values to the mentioned values is because FlexRay Cycle Multiplexing is used, which are only defined for these values.

<span id="page-57-2"></span>**[SWS\_FrNm\_00196]** dThe FlexRay NM Repetition Cycle ([FrNmRepetitionCycle](#page-110-0) configuration parameter) shall be an integer multiple (including 1) of the NM Voting

Rationale: To improve the reliability of FlexRay NM, a number of repetitions of the NM Voting Cycle can be used. This will increase the chance that a "keep-awake" vote is

There are no scheduling requirements for the FlexRay NM messages. Anyhow, it is highly recommended for frames containing NM information that are sent in the dynamic segment of the FlexRay Schedule to choose the first slots in the dynamic segment and to contain only NM information (NM-Vote and/or NM-Data) for the following reasons:

• Bandwidth (if no NM-messages are sent then less bandwidth is consumed)

• Predictability (it is guaranteed that the first slot is transmitted in each cycle)

• Flexibility (different nodes can transmit in the same slot but using different cycles)

• Determinism (transmission in the first slot always occurs at the same point in time

58 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

a value chosen from among the values 1, 2, 4, 8, 16, 32 or 64.c

not missed (e.g., due to a transmission error) – See Figure [10.9.](#page-128-1)

<span id="page-57-0"></span>**7.9.2 NM-Message scheduled requirements**

in reference to the communication cycle start).

[\[SWS\\_FrNm\\_00195\]](#page-57-1) and Figure [10.10.](#page-129-0)

Cycle ([FrNmVotingCycle](#page-111-1)).c

<span id="page-58-2"></span>**7.10 Transmission Error Handling**

dIf [FrNm\\_TxConfirmation](#page-81-5) is called with result E\_NOT\_OK then FrNm shall call the

Note: NM-message transmissions are expected to be sent whenever the API LSduR\_-

Note: The phrase "NM cluster" must not be confused with the meaning of "FlexRay channel". The former is a logical unit, where the second is a physical bus interfaces line. FlexRay offers two channels per Communication controller, which are NOT inde-

Section "Error Handling" of the document [\[2\]](#page-14-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-58-0"></span>**[SWS\_FrNm\_00021] Definiton of development errors in module FrNm**

*Type of error Related error code Error value* API service used without module initialization FRNM\_E\_UNINIT 0x01 API service called with invalid channel handle FRNM\_E\_INVALID\_CHANNEL 0x02 API service called with Invalid pointer FRNM\_E\_PARAM\_POINTER 0x03

59 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-58-6"></span><span id="page-58-5"></span>FRNM\_E\_PDU\_ID\_INVALID 0x04

FRNM\_E\_INIT\_FAILED 0x05

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-19-11) [SRS\\_BSW\\_00331](#page-19-12)

pendent, and can therefore not be seen as independent "NM clusters".

*Upstream requirements:* [RS\\_Nm\\_00137](#page-18-11)

function Nm\_TxTimeoutException.c

<span id="page-58-1"></span>**[SWS\_FrNm\_00035]**

FrNmTransmit is called.

<span id="page-58-3"></span>**7.11 Error Classification**

the respective subsections below.

<span id="page-58-4"></span>**7.11.1 Development Errors**

API service called with invalid PDU ID as input

FrNm initialization has failed, e.g. selected

configuration set doesn't exist

BSW modules.

d

c

parameter

<span id="page-59-0"></span>**7.11.2 Runtime Errors**

c

A NM message with PN Shutdown Request Bit was received on a channel that is actively coordinated by the ComM PNC Gateway

<span id="page-59-1"></span>**7.11.3 Production Errors**

<span id="page-59-3"></span>**7.12 Version check**

leaves the "Network Mode".

upBit in the CBV.c

in the CBV.c

There are no production errors.

<span id="page-59-2"></span>**7.11.4 Extended Production Errors**

There are no extended production errors.

<span id="page-59-4"></span>**7.13 Send ActiveWakeupBit in CBV**

**[SWS\_FrNm\_91002] Definiton of runtime errors in module FrNm** d

*Type of error Related error code Error value*

<span id="page-59-5"></span>REQUEST

For details refer to the chapter 5.1.8 "Version Check" in SWS\_BSWGeneral.

To identify the ECU that awakes the Network, the FrNm shall send an information with every NM message whehter the ECU is responsible for the communication start or has been woken up by the communication. This information is pending until the ECU

**[SWS\_FrNm\_00297]** dIf the FrNm performs a state change from Synchronize Mode to Network Mode and the previous state change from state Bus Sleep Mode to Synchronize was caused by a call of [FrNm\\_NetworkRequest\(\)](#page-64-2) (due to an active wakeup) and [FrNmActiveWakeupBitEnabled](#page-112-0) is TRUE, the FrNm shall set the ActiveWake-

**[SWS\_FrNm\_00298]** dIf the FrNm module leaves the Network Mode and [FrNmAc](#page-112-0)[tiveWakeupBitEnabled](#page-112-0) is TRUE, the FrNm module shall clear the ActiveWakeupBit

60 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

FRNM\_E\_INVALID\_PN\_SYNC\_SHUTDOWN\_

AUTOSAR CP R24-11

0x20

<span id="page-60-0"></span>**7.14 Security Events**

The module does not report security events.

61 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

FlexRay NM API consists of services that are FlexRay specific and can be called as

Note: The phrase "NM cluster" must not be confused with the meaning of "FlexRay channel". The former is a logical unit, where the second is a physical bus interface line. FlexRay offers two channels per Communication controller and these FlexRay channels are NOT independent, and can therefore should not confused with an inde-

dDevelopment errors shall not be returned by API functions. In case of a development

dProduction errors shall not be returned by API functions. In case of a production error

<span id="page-61-2"></span>**[SWS\_FrNm\_00051]** dIf DET is enabled and the FlexRay NM API service is called with an invalid handle, then the corresponding function shall report [FRNM\\_E\\_INVALID\\_-](#page-58-5)

Note: The network handle is invalid if it is different from allowed configured values.

**[SWS\_FrNm\_00543]** dWhen a Null pointer has been passed to a FrNm service, the called function shall not be executed and it shall return E\_NOT\_OK to the calling function if applicable. If development error detection is enabled ([FrNmDevErrorDetect](#page-101-1) is set to TRUE) the corresponding error [FRNM\\_E\\_PARAM\\_POINTER](#page-58-6) shall be reported to

62 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

error the corresponding API function shall return E\_NOT\_OK, if applicable.c

the corresponding API function shall return E\_NOT\_OK, when applicable.c

[CHANNEL](#page-58-5) error to the Default Error Tracer and it shall return E\_NOT\_OK.c

<span id="page-61-3"></span>**8 API specification**

*Upstream requirements:* [RS\\_Nm\\_00045,](#page-18-12) [RS\\_Nm\\_00154](#page-18-13)

dEach service other than [FrNm\\_Init](#page-63-3) refers to one NM cluster only.c

required.

<span id="page-61-4"></span>**[SWS\_FrNm\_00034]**

pendent "NM cluster".

<span id="page-61-0"></span>**[SWS\_FrNm\_00056]**

<span id="page-61-1"></span>**[SWS\_FrNm\_00057]**

DET.c

*Upstream requirements:* [SRS\\_BSW\\_00369](#page-19-13)

*Upstream requirements:* [SRS\\_BSW\\_00369](#page-19-13)

<span id="page-62-1"></span>**8.1 Imported types**

<span id="page-62-2"></span>**8.2 Type definitions**

<span id="page-62-5"></span>**8.2.2.1 FrNm\_ConfigType**

<span id="page-62-6"></span>*Name* FrNm\_ConfigType

*Kind* Structure

*Available via* FrNm.h

<span id="page-62-3"></span>**8.2.1 Generic NM Type Definitions**

<span id="page-62-4"></span>**8.2.2 FlexRay NM specific Type Definitions**

*Description* Contains configuration parameters.

For [FrNm\\_ConfigType](#page-62-6) see chapter [10.4.](#page-103-0)

Comtype

c

c

In this chapter all types included from the following files are listed.

*Module Header File Imported Type*

Nm NmStack\_types.h Nm\_ModeType

Std Std\_Types.h Std\_ReturnType

<span id="page-62-0"></span>**[SWS\_FrNm\_00235] Definition of imported datatypes of module FrNm** d

ComStack\_Types.h NetworkHandleType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

NmStack\_types.h Nm\_StateType

Network Management Interface [\[12\]](#page-14-14) in chapter 8.2 Type definitions.

**[SWS\_FrNm\_00454] Definition of datatype FrNm\_ConfigType** d

Std\_Types.h Std\_VersionInfoType

The FlexRay NM will use the type definitions as specified in Specification of Generic

63 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-63-0"></span>**8.3 Function definitions**

*Service Name* FrNm\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrNm.h

<span id="page-63-2"></span>**[SWS\_FrNm\_00028]**

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void FrNm\_Init (

)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-19-14)

[\[SWS\\_FrNm\\_00100\]](#page-21-3), [\[SWS\\_FrNm\\_00137\]](#page-24-3)).c

[Init](#page-63-3) shall set the User Data bytes to FFh.c

by values retrieved from Com.

**[SWS\_FrNm\_00236] Definition of API function FrNm\_Init** d

<span id="page-63-3"></span>[const FrNm\\_ConfigType\\*](#page-62-6) nmConfigPtr

*Parameters (in)* nmConfigPtr Pointer to the selected configuration set.

*Description* Initializes the FlexRay NM and its internal state machine.

dThe function [FrNm\\_Init](#page-63-3) shall initialize the FrNm module.c

**[SWS\_FrNm\_00030]** dThe function [FrNm\\_Init](#page-63-3) shall deactivate the periodic transmission of NM-Vote and NM-Data after the initialization of the FrNm module (see

**[SWS\_FrNm\_00042]** dAfter the initialization of the FrNm module, the function [FrNm\\_-](#page-63-3)

**[SWS\_FrNm\_00045]** dWithin the initialization of the FrNm module the function [FrNm\\_-](#page-63-3)

Note: Please note that in case [FrNmComUserDataSupport](#page-96-1) is enabled the initial values are for fail-safe only. They are overwritten before first transmission of NM message

64 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

[Init](#page-63-3) shall set the Reserved Bytes in the NM-Data and NM-Vote PDU to 0.c

<span id="page-63-1"></span>**8.3.1 FrNm\_Init**

E\_NOT\_OK: Start of network management has failed

<span id="page-64-0"></span>**8.3.2 FrNm\_PassiveStartUp**

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrNm.h

Startup of the FlexRay NM.c

<span id="page-64-1"></span>**8.3.3 FrNm\_NetworkRequest**

*Service ID [hex]* 0x02

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service Name* FrNm\_NetworkRequest

)

Synchronize State).c

c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service Name* FrNm\_PassiveStartUp

)

*Syntax* Std\_ReturnType FrNm\_PassiveStartUp (

*Return value* Std\_ReturnType E\_OK: No error

*Description* Initiates the Passive Startup of the FlexRay NM.

and shall return E\_NOT\_OK (see [\[SWS\\_FrNm\\_00138\]](#page-64-4)).c

*Syntax* Std\_ReturnType FrNm\_NetworkRequest (

*Parameters (in)* NetworkHandle Identification of the NM-channel

**[SWS\_FrNm\_00237] Definition of API function FrNm\_PassiveStartUp** d

<span id="page-64-3"></span>NetworkHandleType NetworkHandle

**[SWS\_FrNm\_00258]** dThe function [FrNm\\_PassiveStartUp](#page-64-3) shall initiate the Passive

<span id="page-64-4"></span>**[SWS\_FrNm\_00138]** dThe function [FrNm\\_PassiveStartUp](#page-64-3) shall trigger the transition from Bus-Sleep Mode to the Network Mode in Repeat Message State (via the

**[SWS\_FrNm\_00260]** dIf the current state is not Bus-Sleep Mode, the function [FrNm\\_-](#page-64-3) [PassiveStartUp](#page-64-3) shall have no effect on the operation mode of the FrNm module

**[SWS\_FrNm\_00238] Definition of API function FrNm\_NetworkRequest** d

<span id="page-64-2"></span>NetworkHandleType NetworkHandle

5

65 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

E\_NOT\_OK: Requesting of bus communication has failed

E\_NOT\_OK: Releasing of bus communication has failed

4

*Description* This function requests the network because the ECU needs to communicate on the bus.

**[SWS\_FrNm\_00261]** dThe function [FrNm\\_NetworkRequest](#page-64-2) shall be only available

Network state shall be changed to 'requested'.

if the configuration parameter [FrNmPassiveModeEnabled](#page-98-1) is set to OFF.c

**[SWS\_FrNm\_00239] Definition of API function FrNm\_NetworkRelease** d

<span id="page-65-1"></span>NetworkHandleType NetworkHandle

Network state shall be changed to 'released'.

if the configuration parameter [FrNmPassiveModeEnabled](#page-98-1) is set to OFF.c

*Description* This function releases the network because the ECU doesn't have to communicate on the bus.

**[SWS\_FrNm\_00262]** dThe function [FrNm\\_NetworkRelease](#page-65-1) shall be only available

66 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

*Parameters (in)* NetworkHandle Identification of the NM-channel

*Return value* Std\_ReturnType E\_OK: No error

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrNm.h

<span id="page-65-0"></span>**8.3.4 FrNm\_NetworkRelease**

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrNm.h

c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service Name* FrNm\_NetworkRelease

)

*Syntax* Std\_ReturnType FrNm\_NetworkRelease (

*Return value* Std\_ReturnType E\_OK: No error

*Parameters (in)* NetworkHandle Identification of the NM-channel

c

<span id="page-66-0"></span>**8.3.5 FrNm\_SetUserData**

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrNm.h

*Upstream requirements:* [RS\\_Nm\\_02503](#page-18-14)

[tUserData](#page-66-3) shall set the user data.c

<span id="page-66-2"></span>**[SWS\_FrNm\_00043]**

[\[SWS\\_FrNm\\_00077\]](#page-44-1)).c

<span id="page-66-1"></span>**8.3.6 FrNm\_GetUserData**

*Service ID [hex]* 0x07

*Sync/Async* Synchronous

*Service Name* FrNm\_GetUserData

)

*Syntax* Std\_ReturnType FrNm\_GetUserData (

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* FrNm\_SetUserData

)

*Syntax* Std\_ReturnType FrNm\_SetUserData (

*Return value* Std\_ReturnType E\_OK: No error

**[SWS\_FrNm\_00240] Definition of API function FrNm\_SetUserData** d

<span id="page-66-3"></span>NetworkHandleType NetworkHandle, const uint8\* nmUserDataPtr

nmUserDataPtr User data for the next transmitted NM message

dIf user data handling is enabled for the FrNm module, then the function [FrNm\\_Se-](#page-66-3)

**[SWS\_FrNm\_00263]** dThe function [FrNm\\_SetUserData](#page-66-3) shall be only available if the configuration parameter [FrNmUserDataEnabled](#page-100-1) is set as ON (see

**[SWS\_FrNm\_00241] Definition of API function FrNm\_GetUserData** d

<span id="page-66-4"></span>NetworkHandleType NetworkHandle,

5

67 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

uint8\* nmUserDataPtr

E\_NOT\_OK: Setting of user data has failed

*Parameters (in)* NetworkHandle Identification of the NM-channel

*Description* This function sets user data for NM-Data transmitted next on the bus.

successfully received NM message shall be copied.

E\_NOT\_OK: Getting of NM PDU Data has failed or is not

configured for this network handle.

E\_NOT\_OK: Getting of user data has failed

4

dIf user data handling is enabled for the FrNm module, then the function [FrNm\\_Ge-](#page-66-4)

**[SWS\_FrNm\_00264]** dThe function [FrNm\\_GetUserData](#page-66-4) shall be only available if the configuration parameter [FrNmUserDataEnabled](#page-100-1) is set as ON (see

[tUserData](#page-66-4) shall provide the user data from the last received NM-Data PDU.c

**[SWS\_FrNm\_00242] Definition of API function FrNm\_GetPduData** d

<span id="page-67-2"></span>NetworkHandleType NetworkHandle,

*Parameters (out)* nmUserDataPtr Pointer to the location where the user data from the last

*Description* This function gets user data from the last successfully received NM message.

*Parameters (in)* NetworkHandle Identification of the NM-channel

*Return value* Std\_ReturnType E\_OK: No error

*Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* FrNm.h

*Upstream requirements:* [RS\\_Nm\\_02504](#page-18-15)

<span id="page-67-1"></span>**[SWS\_FrNm\_00044]**

[\[SWS\\_FrNm\\_00077\]](#page-44-1)).c

<span id="page-67-0"></span>**8.3.7 FrNm\_GetPduData**

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Description* Gets PDU data.

*Available via* FrNm.h

c

*Service Name* FrNm\_GetPduData

*Syntax* Std\_ReturnType FrNm\_GetPduData (

*Return value* Std\_ReturnType E\_OK: No error

)

uint8\* nmPduData

*Parameters (in)* NetworkHandle Identification of the NM-channel

*Parameters (out)* nmPduData Pointer where NM PDU shall be copied to.

68 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

c

E\_NOT\_OK: Setting of Repeat Message Request Bit has failed or

is not configured for this network handle.

**[SWS\_FrNm\_00243] Definition of API function FrNm\_RepeatMessageRequest** d

<span id="page-68-0"></span>**8.3.8 FrNm\_RepeatMessageRequest**

*Service Name* FrNm\_RepeatMessageRequest

)

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrNm.h

<span id="page-68-1"></span>**8.3.9 FrNm\_GetNodeIdentifier**

*Service ID [hex]* 0x0a

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* FrNm\_GetNodeIdentifier

)

c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType FrNm\_RepeatMessageRequest (

*Parameters (in)* NetworkHandle Identification of the NM-channel

*Return value* Std\_ReturnType E\_OK: No error

ality shall be executed and E\_NOT\_OK shall be returned.c

*Syntax* Std\_ReturnType FrNm\_GetNodeIdentifier (

uint8\* nmNodeIdPtr

*Parameters (in)* NetworkHandle Identification of the NM-channel

*Return value* Std\_ReturnType E\_OK: No error

<span id="page-68-2"></span>NetworkHandleType NetworkHandle

*Description* This function causes a Repeat Message Request to be transmitted next on the bus.

**[SWS\_FrNm\_00244] Definition of API function FrNm\_GetNodeIdentifier** d

<span id="page-68-3"></span>NetworkHandleType NetworkHandle,

*Parameters (out)* nmNodeIdPtr Pointer to the location where the node identifier from the last

handle. 5

69 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

successfully received NM-message shall be copied.

E\_NOT\_OK: Getting of the node identifier out of the last received NM-message has failed or is not configured for this network

**[SWS\_FrNm\_00226]** dIf the FlexRay NM module's environment is calling the function [FrNm\\_RepeatMessageRequest](#page-68-2) in "Bus Sleep Mode" or "Synchronize" no function-

4

dThe function [FrNm\\_GetNodeIdentifier](#page-68-3) shall provide the node identifier from the most recently received NM-message if [FrNmSourceNodeIdentifierEnabled](#page-118-0) is

**[SWS\_FrNm\_00245] Definition of API function FrNm\_GetLocalNodeIdentifier** d

*Parameters (out)* nmNodeIdPtr Pointer the location where the node identifier of the local node

**[SWS\_FrNm\_00046]** dThe function [FrNm\\_GetLocalNodeIdentifier](#page-69-2) shall provide the node identifier configured for the local host node ([FrNmNodeId](#page-116-1)) if [FrNm-](#page-118-0)

70 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

shall be copied.

E\_NOT\_OK: Getting of the node identifier of the local node has

failed or is not configured for this network handle.

<span id="page-69-2"></span>NetworkHandleType NetworkHandle,

*Description* This function gets the node identifier from the last successfully received NM-message.

*Available via* FrNm.h

*Upstream requirements:* [RS\\_Nm\\_02506](#page-18-16)

<span id="page-69-0"></span>**8.3.10 FrNm\_GetLocalNodeIdentifier**

*Service Name* FrNm\_GetLocalNodeIdentifier

)

*Service ID [hex]* 0x0b

*Parameters (inout)* None

*Available via* FrNm.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType FrNm\_GetLocalNodeIdentifier (

uint8\* nmNodeIdPtr

*Parameters (in)* NetworkHandle Identification of the NM-channel

*Description* This function gets the node identifier configured for the local node.

*Return value* Std\_ReturnType E\_OK: No error

[SourceNodeIdentifierEnabled](#page-118-0) is set to TRUE.c

<span id="page-69-1"></span>**[SWS\_FrNm\_00047]**

set to TRUE.c

c

<span id="page-70-0"></span>**8.3.11 FrNm\_RequestBusSynchronization**

*Service Name* FrNm\_RequestBusSynchronization

)

*Service ID [hex]* 0xc0

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrNm.h

this function shall remain available.

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType FrNm\_RequestBusSynchronization (

*Parameters (in)* NetworkHandle Identification of the NM-Cluster

*Return value* Std\_ReturnType E\_OK: No error

<span id="page-70-1"></span>NetworkHandleType NetworkHandle

*Description* This function has no functionality - the service is provided only to be compatible to future extensions and to be compatible to the CAN-NM interface.

**[SWS\_FrNm\_00174]** dThe FrNm module shall support the function [FrNm\\_Request-](#page-70-1)

Rationale: As the FlexRay Bus is a synchronous bus, the FrNm cannot influence the bus synchronization. This functionality is handled by the FlexRay Controller and FlexRay Driver. Since this function might be used in future extensions (e.g., Gateways)

**[SWS\_FrNm\_00269]** dThe function [FrNm\\_RequestBusSynchronization](#page-70-1) shall be only available if the configuration parameter [FrNmBusSynchronizationEnabled](#page-95-1) is

71 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

[BusSynchronization](#page-70-1) by returning E\_OK without executing any functionality.c

**tion** d

c

set as ON.c

**[SWS\_FrNm\_00246] Definition of API function FrNm\_RequestBusSynchroniza-**

E\_NOT\_OK: Function failed

E\_NOT\_OK: Checking of remote sleep indication bits has failed

<span id="page-71-0"></span>**8.3.12 FrNm\_CheckRemoteSleepIndication**

*Service Name* FrNm\_CheckRemoteSleepIndication

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

Sleep Indication has already been detected or not).c

)

*Service ID [hex]* 0x0d

*Parameters (inout)* None

*Available via* FrNm.h

[moteSleepIndication](#page-71-2).c

*Upstream requirements:* [RS\\_Nm\\_02509](#page-19-15)

<span id="page-71-1"></span>**[SWS\_FrNm\_00185]**

[abled](#page-99-0) is set as ON.c

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType FrNm\_CheckRemoteSleepIndication (

*Parameters (in)* NetworkHandle Identification of the NM-channel

*Description* This function checks if remote sleep indication has taken place or not.

<span id="page-71-2"></span>NetworkHandleType NetworkHandle, boolean\* nmRemoteSleepIndPtr

**tion** d

c

**[SWS\_FrNm\_00247] Definition of API function FrNm\_CheckRemoteSleepIndica-**

*Parameters (out)* nmRemoteSleepIndPtr Pointer to the location where the check result of remote sleep

**[SWS\_FrNm\_00270]** dThe FrNm module and the NmIf module shall be initialized correctly before the FrNm module's environment is calling the function [FrNm\\_CheckRe-](#page-71-2)

dThe FlexRay NM function [FrNm\\_CheckRemoteSleepIndication](#page-71-2) shall provide the information about current status of Remote Sleep Indication (i.e., whether a Remote

**[SWS\_FrNm\_00271]** dThe function [FrNm\\_CheckRemoteSleepIndication](#page-71-2) shall be only available if the configuration parameter [FrNmRemoteSleepIndicationEn-](#page-99-0)

72 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

indication shall be copied.

<span id="page-72-0"></span>**8.3.13 FrNm\_GetState**

*Service ID [hex]* 0x0e

*Parameters (inout)* None

*Available via* FrNm.h

*Upstream requirements:* [RS\\_Nm\\_00050](#page-18-17)

<span id="page-72-2"></span>**[SWS\_FrNm\_00104]**

mode should be ensured.

*Service ID [hex]* 0x0f

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-72-1"></span>**8.3.14 FrNm\_GetVersionInfo**

*Service Name* FrNm\_GetVersionInfo

*Syntax* void FrNm\_GetVersionInfo (

)

*Parameters (out)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* FrNm\_GetState

*Syntax* Std\_ReturnType FrNm\_GetState (

*Return value* Std\_ReturnType E\_OK: No error

state and the current mode of the NM state machine.c

)

**[SWS\_FrNm\_00248] Definition of API function FrNm\_GetState** d

*Parameters (in)* NetworkHandle Identification of the NM-channel

*Description* This function returns the state and the mode of the network management.

dThe function [FrNm\\_GetState](#page-72-3) shall provide consistent information about the current

Note: Consistency between the provided values and the current values of the state and

**[SWS\_FrNm\_00249] Definition of API function FrNm\_GetVersionInfo** d

Std\_VersionInfoType\* NmVerInfoPtr

5

73 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-72-3"></span>NetworkHandleType NetworkHandle, Nm\_StateType\* nmStatePtr, Nm\_ModeType\* nmModePtr

nmStatePtr Pointer to the location where the state of the network management shall be copied.

nmModePtr Pointer to the location where the mode of the network management shall be copied.

E\_NOT\_OK: Getting of NM state has failed

4

module shall be copied.

*Parameters (out)* NmVerInfoPtr Pointer to the location where the version information of this

**[SWS\_FrNm\_00393] Definition of API function FrNm\_StartupError** d

<span id="page-73-3"></span>NetworkHandleType NetworkHandle

*Description* This function is called by the FrSM when synchronization of the FlexRay cluster could not be

*Parameters (in)* NetworkHandle Identification of the NM-channel

<span id="page-73-0"></span>**[SWS\_FrNm\_00359] Definition of API function FrNm\_Transmit** d

const PduInfoType\* PduInfoPtr

5

74 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-73-4"></span>PduIdType TxPduId,

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Available via* FrNm.h

<span id="page-73-1"></span>**8.3.15 FrNm\_StartupError**

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrNm.h

<span id="page-73-2"></span>**8.3.16 FrNm\_Transmit**

*Service ID [hex]* 0x49

*Sync/Async* Synchronous

*Service Name* FrNm\_Transmit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* FrNm\_StartupError

*Syntax* void FrNm\_StartupError (

)

achieved.

*Syntax* Std\_ReturnType FrNm\_Transmit (

)

c

c

*Description* Returns the version information.

4

Note: The FlexRay NM shall realize a Transmit function only if the node is configured as an active node, i.e., only if [FrNmPassiveModeEnabled](#page-98-1) (configuration parameter)

<span id="page-74-0"></span>**[SWS\_FrNm\_00387] Definition of API function FrNm\_EnableCommunication**

<span id="page-74-3"></span>NetworkHandleType nmChannelHandle

*Description* Enable the NM PDU transmission ability due to a ISO14229 Communication Control (28hex)

<span id="page-74-1"></span>**[SWS\_FrNm\_00388]** dThe service [FrNm\\_EnableCommunication](#page-74-3) shall return E\_-

75 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

E\_NOT\_OK: Enabling of NM PDU transmission ability has failed

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrNm.h

c

d

c

is set as OFF

*Description* Requests transmission of a PDU.

<span id="page-74-2"></span>**8.3.17 FrNm\_EnableCommunication**

*Upstream requirements:* [RS\\_Nm\\_02512](#page-19-16)

*Service Name* FrNm\_EnableCommunication

)

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrNm.h

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType FrNm\_EnableCommunication (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Reentrancy* Reentrant (but not for the same NM-channel)

*Return value* Std\_ReturnType E\_OK: No error

NOT\_OK, if the current mode is not Network Mode.c

service

E\_NOT\_OK: Disabling of NM PDU transmission ability has failed

<span id="page-75-0"></span>**[SWS\_FrNm\_00389]** dIf the module operates in passive mode ([FrNmPassiveMod](#page-98-1)[eEnabled](#page-98-1)), then the service [FrNm\\_EnableCommunication](#page-74-3) shall have no effects

<span id="page-75-1"></span>**[SWS\_FrNm\_00390] Definition of API function FrNm\_DisableCommunication**

*Description* Disable the NM PDU transmission ability due to a ISO14229 Communication Control (28hex)

<span id="page-75-2"></span>**[SWS\_FrNm\_00391]** dThe service [FrNm\\_DisableCommunication](#page-75-5) shall return E\_-

<span id="page-75-3"></span>**[SWS\_FrNm\_00392]** dIf the module operates in passive mode ([FrNmPassiveMod](#page-98-1)[eEnabled](#page-98-1)), then the service [FrNm\\_DisableCommunication](#page-75-5) shall have no effect

76 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-75-5"></span>NetworkHandleType nmChannelHandle

and directly return E\_NOT\_OK.c

<span id="page-75-4"></span>**8.3.18 FrNm\_DisableCommunication**

*Upstream requirements:* [RS\\_Nm\\_02512](#page-19-16)

*Service Name* FrNm\_DisableCommunication

)

*Reentrancy* Reentrant (but not for the same NM-channel)

*Return value* Std\_ReturnType E\_OK: No error

service

NOT\_OK if the current mode is not Network Mode.c

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrNm.h

and directly return E\_NOT\_OK.c

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType FrNm\_DisableCommunication (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

d

c

E\_NOT\_OK: Writing of remote sleep indication bit has failed

E\_NOT\_OK: PN Learning Request has failed or is not configured

for this network handle.

5

77 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-76-0"></span>**8.3.19 FrNm\_SetSleepReadyBit**

*Service Name* FrNm\_SetSleepReadyBit

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrNm.h

*Status:* DRAFT

*Service ID [hex]* 0xf1

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-76-1"></span>**8.3.20 FrNm\_PnLearningRequest**

*Service Name* FrNm\_PnLearningRequest (draft)

)

*Syntax* Std\_ReturnType FrNm\_PnLearningRequest (

*Return value* Std\_ReturnType E\_OK: No error

*Parameters (in)* NetworkHandle Identification of the NM-channel

c

d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType FrNm\_SetSleepReadyBit (

*Return value* Std\_ReturnType E\_OK: No error

**[SWS\_FrNm\_91001] Definition of API function FrNm\_SetSleepReadyBit** d

<span id="page-76-3"></span>NetworkHandleType nmChannelHandle,

nmSleepReadyBit Value written to ReadySleep Bit in CBV

boolean nmSleepReadyBit

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Set the NM Coordinator Sleep Ready bit in the Control Bit Vector

**[SWS\_FrNm\_91005] Definition of API function FrNm\_PnLearningRequest**

<span id="page-76-2"></span>NetworkHandleType NetworkHandle

4

needed for the optional Dynamic PNC-to-channel-mapping feature.

**[SWS\_FrNm\_00495]** dIf the function [FrNm\\_PnLearningRequest](#page-76-2) is called in Synchronize Mode or Bus Sleep Mode no functionality shall be executed and E\_NOT\_OK

**[SWS\_FrNm\_00496]** dThe function [FrNm\\_PnLearningRequest](#page-76-2) shall only be avail-

<span id="page-77-2"></span>**[SWS\_FrNm\_91006] Definition of API function FrNm\_ActivateTxPnShutdownMsg**

able if [FrNmDynamicPncToChannelMappingSupport](#page-97-1) is set to TRUE.c

transmitted next on the bus. This will force all nodes to enter the PNC Learning Phase. This is

*Description* Set Repeat Message Request Bit and Partial Network Learning Bit for NM messages

**Tags:** atp.Status=draft

<span id="page-77-0"></span>**8.3.21 FrNm\_ActivateTxPnShutdownMsg**

*Service Name* FrNm\_ActivateTxPnShutdownMsg

)

*Service ID [hex]* 0xf4

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrNm.h

*Upstream requirements:* [RS\\_Nm\\_02572](#page-19-17)

<span id="page-77-1"></span>**[SWS\_FrNm\_00568]**

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType FrNm\_ActivateTxPnShutdownMsg (

*Return value* Std\_ReturnType E\_OK:Request has been accepted.

tation shall provide the API [FrNm\\_ActivateTxPnShutdownMsg](#page-77-3).c

<span id="page-77-3"></span>NetworkHandleType nmChannelHandle

*Reentrancy* Reentrant for different nmChannelHandle. Non reentrant for the same nmChannelHandle. *Parameters (in)* nmChannelHandle Identifier of the NM-Channel where the PNC shutdown process is started.

*Description* NM indicate to activate the transmission of PN shutdown messages on the given NM-Channel.

dIf [FrNmSynchronizedPncShutdownEnabled](#page-119-1) is set to TRUE the FrNm implemen-

78 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

E\_NOT\_OK: Request has not been accepted.

This results in transmission of a NM-PDU with PNSR bit set to 1 (PN shutdown message).

*Upstream requirements:* [RS\\_Nm\\_02572](#page-19-17)

*Available via* FrNm.h

shall be returned.c

c

d

c

dIf [FrNmSynchronizedPncShutdownEnabled](#page-119-1) is set to TRUE and [FrNm\\_Acti](#page-77-3)[vateTxPnShutdownMsg](#page-77-3) is called with a valid NM-Channel (nmChannelHandle), then the FrNm module shall set the PNSR bit in the CBV to 1 on the given NM-channel and

<span id="page-78-4"></span>**[SWS\_FrNm\_91007] Definition of API function FrNm\_DeactivateTxPnShutdown**

<span id="page-78-1"></span>**[SWS\_FrNm\_00569]**

return with E\_OK.c

**Msg**

d

c

*Upstream requirements:* [RS\\_Nm\\_02572](#page-19-17)

*Upstream requirements:* [RS\\_Nm\\_02572](#page-19-17)

<span id="page-78-0"></span>**8.3.22 FrNm\_DeactivateTxPnShutdownMsg**

*Service Name* FrNm\_DeactivateTxPnShutdownMsg

)

*Service ID [hex]* 0xf5

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrNm.h

*Upstream requirements:* [RS\\_Nm\\_02572](#page-19-17)

*Upstream requirements:* [RS\\_Nm\\_02572](#page-19-17)

<span id="page-78-2"></span>**[SWS\_FrNm\_00570]**

<span id="page-78-3"></span>**[SWS\_FrNm\_00572]**

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType FrNm\_DeactivateTxPnShutdownMsg (

*Return value* Std\_ReturnType E\_OK:Request has been accepted.

tation shall provide the API [FrNm\\_DeactivateTxPnShutdownMsg](#page-78-5).c

<span id="page-78-5"></span>NetworkHandleType nmChannelHandle

*Reentrancy* Reentrant for different nmChannelHandle. Non reentrant for the same nmChannelHandle. *Parameters (in)* nmChannelHandle Identifier of the NM-Channel where the PNC shutdown process is stopped.

*Description* NM indicate to deactive the transmission of PN shutdown messages on the given NM-Channel. This result in transmission of a usual NM-PDUs with PNSR bit set to 0.

dIf [FrNmSynchronizedPncShutdownEnabled](#page-119-1) is set to TRUE the FrNm implemen-

dIf [FrNmSynchronizedPncShutdownEnabled](#page-119-1) is set to TRUE and [FrNm\\_Deacti](#page-78-5)[vateTxPnShutdownMsg](#page-78-5) is called with a valid NM-Channel (nmChannelHandle), then

79 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

E\_NOT\_OK: Request has not been accepted.

the FrNm module shall set PNSR bit in the CBV to 0 on the given NM-channel and

<span id="page-79-3"></span>**[SWS\_FrNm\_00251] Definition of callback function FrNm\_RxIndication** d

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

and store it locally associated with the received FlexRay NM PDU ID.c

**[SWS\_FrNm\_00013]** dThe function [FrNm\\_RxIndication](#page-79-2) shall handle the data from an NM-message–this means that the function shall copy the received FlexRay NM PDU

<span id="page-79-4"></span>**[SWS\_FrNm\_00276]** dThe FrIf module, the LSduR module, and the FrNm module must be initialized correctly before the FrNm module's environment calls the function

The function [FrNm\\_RxIndication](#page-79-2) might be called by the FrNm module's environ-

80 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

return with E\_OK.c

<span id="page-79-0"></span>**8.4 Callback notifications**

*Service Name* FrNm\_RxIndication

*Syntax* void FrNm\_RxIndication (

)

<span id="page-79-2"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

<span id="page-79-1"></span>**8.4.1 FrNm\_RxIndication**

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrNm.h

[FrNm\\_RxIndication](#page-79-2).c

ment in an interrupt context.

c

*Sync/Async* Synchronous

This is a list of functions provided for other modules.

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

<span id="page-80-2"></span>**[SWS\_FrNm\_00252] Definition of callback function FrNm\_TriggerTransmit** d

<span id="page-80-0"></span>**8.4.2 FrNm\_TriggerTransmit**

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* FrNm.h

user data range of the NM-PDU.c

[FrNm\\_TriggerTransmit](#page-80-1).c

an interrupt context.

c

FALSE).

*Sync/Async* Synchronous

*Service Name* FrNm\_TriggerTransmit

<span id="page-80-1"></span>)

*Syntax* Std\_ReturnType FrNm\_TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

Note: The PNC bit vector is not updated within the call of [FrNm\\_TriggerTrans](#page-80-1)[mit](#page-80-1) but upfront of each NM message transmission request (see [\[SWS\\_FrNm\\_00565\]](#page-54-1)). This ensure a common handling independent of FrIfImmediate setting (TRUE or

**[SWS\_FrNm\_00549]** dIf [FrNm\\_TriggerTransmit](#page-80-1) is called and [FrNmComUser-](#page-96-1)[DataSupport](#page-96-1) is enabled, the FrNm shall collect the NM User Data from the referenced NM I-PDU by calling PduR\_FrNmTriggerTransmit and copy the data to the

<span id="page-80-3"></span>**[SWS\_FrNm\_00277]** dThe FrIf module, the LSduR module, and the FrNm module shall be initialized correctly before the FrNm module's environment calls the function

Note: The function [FrNm\\_TriggerTransmit](#page-80-1) might be called by the FrIf via LSduR in

81 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

<span id="page-81-6"></span>**[SWS\_FrNm\_00460] Definition of callback function FrNm\_TxConfirmation** d

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

<span id="page-81-3"></span>**[SWS\_FrNm\_00255] Definition of scheduled function FrNm\_MainFunction\_<Fr**

82 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-81-0"></span>**8.4.3 FrNm\_TxConfirmation**

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrNm.h

<span id="page-81-1"></span>**8.5 Scheduled functions**

**NmChannel.ShortName>**

*Service ID [hex]* 0xf0

*Available via* SchM\_FrNm.h

*Upstream requirements:* [SRS\\_BSW\\_00432](#page-20-0)

*Description* Main function of FlexRay NM.

c

d

c

*Sync/Async* Synchronous

*Service Name* FrNm\_TxConfirmation

*Syntax* void FrNm\_TxConfirmation (

)

<span id="page-81-5"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

<span id="page-81-2"></span>**8.5.1 FrNm\_MainFunction\_<FrNmChannel.ShortName>**

*Service Name* FrNm\_MainFunction\_<FrNmChannel.ShortName>

<span id="page-81-4"></span>void )

*Syntax* void FrNm\_MainFunction\_<FrNmChannel.ShortName> (

This cyclically executed API service of the FlexRay Network Management serves the purposes of maintenance of the FrNm State Machine (see [7.4\)](#page-30-0). Please refer to chapter

This API service of the FlexRay Network Management is called cyclically from a task

Since the duration of a FlexRay Cycle may be different for two different Clusters, the calling period of this API service shall be configurable independently for each Cluster

**[SWS\_FrNm\_00283]** dThere shall be one dedicated FlexRay NM Main Function for

where <FrNmChannel.ShortName> is the Short Name of the corresponding FlexRay

dIt shall be possible to perform an independent processing of transmission- and

**[SWS\_FrNm\_00344]** dThe Service ID of [FrNm\\_MainFunction\\_<FrNmChannel.-](#page-81-4)

Note: This section defines all interfaces, which are required to fulfill the core function-

83 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

reception-handling inside the main function according to [\[SRS\\_BSW\\_00432\]](#page-20-0).c

In this chapter all interfaces required from other modules are listed.

[7.2.](#page-23-1)

body provided by the BSW Scheduler.

each NM cluster. The API names are therefore:

*Upstream requirements:* [SRS\\_BSW\\_00432](#page-20-0)

[ShortName>](#page-81-4) shall be 0xf0 + NetworkHandle.c

<span id="page-82-0"></span>**8.6 Expected interfaces**

<span id="page-82-1"></span>**8.6.1 Mandatory interfaces**

ality of the module.

[FrNm\\_MainFunction\\_<FrNmChannel.ShortName>\(\)](#page-81-4)

at system configuration time.

NM channel.c

<span id="page-82-2"></span>**[SWS\_FrNm\_00449]**

Important Note: FrIf\_GetGlobalTime may be called

GlobalTime().

within an exclusive area.

entered Bus-Sleep Mode.

entered Network Mode.

message failed.

entered Synchronize Mode.

reception of a CWU request.

to 0.

Nm.h Notification that the network management has

topology.

Sleep Ready bit in the Control Bit Vector is set back

received a PN shutdown message on a particular NM-channel. This is used to grant a nearly synchronized PNC shutdown across the entire PN

Ready bit in the Control Bit Vector is set

<span id="page-83-2"></span>**[SWS\_FrNm\_00256] Definition of mandatory interfaces required by module FrNm**

FrIf\_GetGlobalTime FrIf.h Wraps the FlexRay Driver API function Fr\_Get

Nm\_BusSleepMode Nm.h Notification that the network management has

Nm\_NetworkMode Nm.h Notification that the network management has

Nm\_SynchronizeMode Nm.h Notification that the network management has

Nm\_TxTimeoutException Nm.h Service to indicate that an attempt to send an NM

Note: The Generic NM Interface is currently seen as thin adaptation layer (e.g. imple-

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-83-0"></span>**[SWS\_FrNm\_00257] Definition of optional interfaces requested by module FrNm**

Nm\_CarWakeUpIndication Nm.h This function is called by a <Bus>Nm to indicate

Nm\_CoordReadyToSleepCancellation Nm.h Cancels an indication, when the NM Coordinator

Nm\_CoordReadyToSleepIndication Nm.h Sets an indication, when the NM Coordinator Sleep

5

84 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

mented as c-macros) which will be used to interface to the ComM. See [\[12\]](#page-14-14).

Det\_ReportError Det.h Service to report development errors. FrIf\_GetNmVector FrIf.h Derives the FlexRay NM Vector.

*API Function Header File Description*

LSduR\_FrNmTransmit (draft) LsduR\_FrNm.h Requests transmission of a PDU.

*API Function Header File Description*

d

c

d

<span id="page-83-1"></span>**8.6.2 Optional interfaces**

Nm\_ForwardSynchronizedPnc

Shutdown

of the module.

Network Mode.

given NM-Channel.

within the Nm message.

in the Bus-Sleep Mode, what indicates that some nodes in the network have already entered the

has received a NM message on a particular NM-channel that contain a PNC bit vector. This is used to aggregate the external PNC requests. The function evaluate if a relevant PNC request (PNC bit set to '1') is available in the given PNC bit vector. If a relevant PNC request is available (PNC bit passes the PNC bit vector filter), then the RelevantPnc RequestDetectedPtr refers to a boolean with value set to TRUE. Otherwise refer to booelan with value set to FALSE. RelevantPncRequestDetectedPtr is evaluated by the callee <Bus>Nm module to qualify the further processing of the received NM-PDU.

the transmission for the given PNC bit vector on the

aggregated internal PNC requests for transmission

detected that not all other nodes on the network are

detected that all other nodes on the network are

Repeat Message Re- quest Bit has been received. This is needed for node detection and the Dynamic

module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->Sdu Length. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->Sdu Length. If not, it returns E\_NOT\_OK without

confirms the transmission of a PDU, or the failure to

longer ready to enter Bus-Sleep Mode.

ready to enter Bus-Sleep Mode.

PNC-to-channel-mapping feature.

this is a suitable point in time to initiate the

<Bus>Nm has changed.

coordinated shutdown on.

changing PduInfoPtr.

transmit a PDU.

4

Nm\_NetworkStartIndication Nm.h Notification that a NM-message has been received

Nm\_PduRxIndication Nm.h Notification that a NM message has been received. Nm\_PncBitVectorRxIndication Nm.h Indication that a bus specific network management

Nm\_PncBitVectorTxConfirmation Nm.h Function called by <Bus>Nms to confirm the state of

Nm\_PncBitVectorTxIndication Nm.h Function called by <Bus>Nms to request the

Nm\_RemoteSleepCancellation Nm.h Notification that the network management has

Nm\_RemoteSleepIndication Nm.h Notification that the network management has

Nm\_RepeatMessageIndication Nm.h Service to indicate that an NM message with set

Nm\_SynchronizationPoint Nm.h Notification to the NM Coordinator functionality that

PduR\_FrNmTriggerTransmit PduR\_FrNm.h Within this API, the upper layer module (called

PduR\_FrNmTxConfirmation PduR\_FrNm.h The lower layer communication interface module

The usage of certain external APIs by FlexRay network Manangement is defined by

85 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

• FrIf\_GetNmVector Configured by configuration parameter FrIfGetNmVec-

c

configuration:

torSupport

Nm\_StateChangeNotification Nm.h Notification that the state of the lower layer

*API Function Header File Description*

• Nm\_PduRxIndication Configured if [FrNmPduRxIndicationEnabled](#page-98-2) is

• Nm\_RemoteSleepCancellation Configured by [FrNmRemoteSleepIndica-](#page-99-0)

• Nm\_RemoteSleepIndication Configured by [FrNmRemoteSleepIndica-](#page-99-0)

• Nm\_StateChangeNotification Configured by [FrNmStateChangeIndica-](#page-99-1)

• Nm\_SynchronizationPoint Configured by [FrNmSynchronization-](#page-119-0)

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

**[SWS\_FrNm\_00470] Definition of configurable interface <Nm\_NetworkStartIndi-**

NetworkHandleType nmNetworkHandle

*Reentrancy* Reentrant for different FrNm Clusters. Non reentrant for the same FrNm Cluster

*Description* This API service of an upper layer Nm is called by the FlexRay Network Management to

86 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

indicate to this upper layer BSW module that a NM-message was successfully received and the

*Parameters (in)* nmNetworkHandle Identification of the NM-Cluster

FrNm is in the Bus-Sleep Mode.

configured (see [\[ECUC\\_FrNm\\_00046\]](#page-98-3))

[tionEnabled](#page-99-0) (see [\[ECUC\\_FrNm\\_00044\]](#page-99-2))

[tionEnabled](#page-99-0) (see [\[ECUC\\_FrNm\\_00044\]](#page-99-2))

[tionEnabled](#page-99-1) (see [\[ECUC\\_FrNm\\_00047\]](#page-99-3))

[PointEnabled](#page-119-0) (see [\[ECUC\\_FrNm\\_00021\]](#page-119-2))

<span id="page-85-0"></span>**8.6.3 Configurable interfaces**

<span id="page-85-1"></span>**8.6.3.1 NetworkStartIndication**

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* <none>

**cation>** d

c

are not fixed because they are configurable.

*Service Name* <Nm\_NetworkStartIndication>

)

*Syntax* void <Nm\_NetworkStartIndication> (

**[SWS\_FrNm\_00471] Definition of configurable interface <Nm\_PduRxIndication>**

*Description* This API service of an upper NM is called by the FlexRay Network Management to indicate to

**[SWS\_FrNm\_00472] Definition of configurable interface <UL\_RemoteSleepCan-**

NetworkHandleType nmNetworkHandle

*Reentrancy* Reentrant for different FrNm Clusters. Non reentrant for the same FrNm Cluster

*Description* This API service of an upper layer BSW module <UL> (e.g. ComM) is called by the FlexRay

and the Remote Sleep indication has been previously detected .

87 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

Network Management to indicate to this upper layer BSW module that the "Remote Sleep" has been cancelled as an NM-message with an indication to keep the bus awake has been received

this upper layer BSW module Nm that a NM-message was successfully received (see

This function is only available on the definition of \_PDU\_RX\_INDICATION\_ENABLED

NetworkHandleType nmNetworkHandle

*Reentrancy* Reentrant for different FrNm Clusters. Non reentrant for the same FrNm Cluster

*Parameters (in)* nmNetworkHandle Identification of the NM-Cluster

<span id="page-86-0"></span>**8.6.3.2 PduRxIndication**

*Service Name* <Nm\_PduRxIndication>

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* <none>

<span id="page-86-1"></span>**8.6.3.3 RemoteSleepCancellation**

*Service Name* <UL\_RemoteSleepCancellation>

)

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* <none>

*Syntax* void <UL\_RemoteSleepCancellation> (

*Parameters (in)* nmNetworkHandle Identification of the NM-Cluster

*Syntax* void <Nm\_PduRxIndication> (

FRNM190)

)

d

c

c

**cellation>** d

**[SWS\_FrNm\_00473] Definition of configurable interface <UL\_RemoteSleepIndi-**

NetworkHandleType nmNetworkHandle

*Reentrancy* Reentrant for different FrNm Clusters. Non reentrant for the same FrNm Cluster

*Description* This API service of an upper layer BSW module <UL> (e.g. ComM) is called by the FlexRay

<span id="page-87-2"></span>**[SWS\_FrNm\_00474] Definition of configurable interface <UL\_TransmissionTime-**

NetworkHandleType nmNetworkHandle

*Reentrancy* Reentrant for different FrNm Clusters. Non reentrant for the same FrNm Cluster

*Description* This API service of an upper layer BSW module <UL> is called by the FlexRay Network

88 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

Management when FrIf calls FrNm\_TxConfirmation via LSduR with result E\_NOT\_OK to indicate to this upper layer BSW module that NM-message could not be transmitted

Network Management to indicate to this upper layer BSW module that all other nodes in the cluster are ready to sleep (the 'Remote Sleep Indication'), as no NM-messages with an indication to keep the bus awake are received in the Normal Operation State for a configurable amount of time determined by the FRNM\_REMOTE\_SLEEP\_IND\_TIME (configuration

*Parameters (in)* nmNetworkHandle Identification of the NM-Cluster

<span id="page-87-0"></span>**8.6.3.4 RemoteSleepIndication**

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* <none>

**outException>** d

*Service Name* <UL\_RemoteSleepIndication>

)

*Syntax* void <UL\_RemoteSleepIndication> (

parameter).

<span id="page-87-1"></span>**8.6.3.5 TransmissionTimeoutException**

*Service Name* <UL\_TransmissionTimeoutException>

successfully.

)

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* <none>

*Syntax* void <UL\_TransmissionTimeoutException> (

*Parameters (in)* nmNetworkHandle Identification of the NM-Cluster

**cation>** d

c

c

89 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-88-0"></span>**8.7 Service Interfaces**

No service interfaces provided.

«module» FrNm

Bus Sleep Mode

«module» FrNm

Bus Sleep Mode

Network Released

Network Requested

Synchronize Mode

> Network Mode

Normal Operation State

Repeat Message State

<span id="page-89-0"></span>**9 Sequence diagrams**

work Management.

<span id="page-89-1"></span>**9.1 Use Case 01 - Initialization**

«module» EcuM

<span id="page-89-2"></span>**9.2 Use Case 02 - Passive Startup**

«module» Nm

Sequence in Figure [9.2](#page-89-4) shows the normal passive startup.

Sequence in Figure [9.1](#page-89-3) FrNm Init Sequence shows how to initialize the FlexRay Net-

FrNm\_Init() FrNm\_Init(nmConfigPtr)

<span id="page-89-3"></span>**Figure 9.1: FrNm Init Sequence**

Nm\_StateChangeNotification()

<span id="page-89-4"></span>**Figure 9.2: FrNm passive startup sequence**

90 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

Nm\_StateChangeNotification()

FrNm\_PassiveStartUp(NetworkHandle)

FrNm\_PassiveStartUp()

Nm\_StateChangeNotification(nmNetworkHandle, nmPreviousState, nmCurrentState)

Nm\_StateChangeNotification(nmNetworkHandle, nmPreviousState, nmCurrentState)

«module» FrNm

Bus Sleep Mode

Network Released

Synchronize Mode

> Network Mode

Repeat Message State

Network Requested

Normal Operation State

<span id="page-90-0"></span>**9.3 Use Case 03 - Passive Startup with a Network Request**

Network Mode has been reached.

-- 

 -

<span id="page-90-2"></span> 

<span id="page-90-1"></span>**9.4 Use Case 04 - Normal Operation**

«module» Nm

Sequence in Figure [9.3](#page-90-2) shows a passive startup where a network is requested before

FrNm\_NetworkRequest()

Nm\_StateChangeNotification()

FrNm\_NetworkRequest(NetworkHandle)

Nm\_StateChangeNotification(nmNetworkHandle, nmPreviousState, nmCurrentState)

**Figure 9.3: FrNm passive startup with a "active" network request sequence**

91 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

Sequence in Figure [9.4](#page-91-1) shows how to request and release the network

Nm\_StateChangeNotification()

Nm\_StateChangeNotification(nmNetworkHandle, nmPreviousState, nmCurrentState)

FrNm\_PassiveStartUp(NetworkHandle)

FrNm\_PassiveStartUp()

«module» FrNm

Bus Sleep Mode

Synchronize Mode

> Network Mode

Normal Operation State

Repeat Message State

<span id="page-91-1"></span>Nm\_StateChangeNotification()

<span id="page-91-2"></span>Nm\_StateChangeNotification()

Nm\_StateChangeNotification(nmNetworkHandle, nmPreviousState, nmCurrentState)

**Figure 9.5: FrNm Shutdown**

92 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**Figure 9.4: FrNm normal operation sequence**

FrNm\_NetworkRelease()

Nm\_StateChangeNotification(nmNetworkHandle, nmPreviousState, nmCurrentState)

FrNm\_NetworkRelease(NetworkHandle)

Nm\_StateChangeNotification(nmNetworkHandle, nmPreviousState, nmCurrentState)

Nm\_StateChangeNotification()

Nm\_StateChangeNotification()

FrNm\_NetworkRequest()

Nm\_StateChangeNotification(nmNetworkHandle, nmPreviousState, nmCurrentState)

FrNm\_NetworkRequest(NetworkHandle)

Network Requested

«module» FrNm

> Network Mode

Repeat Message State

Bus Sleep Mode

Network Released

Network Requested

Network Requested

«module» Nm

<span id="page-91-0"></span>**9.5 Use Case 05 - Shutdown**

«module» Nm

Sequence in Figure [9.5](#page-91-2) shows a normal shutdown sequence.

AUTOSAR CP R24-11

Network Released

<span id="page-92-0"></span>**10 Configuration specification**

*Upstream requirements:* [SRS\\_BSW\\_00159](#page-19-18)

<span id="page-92-1"></span>**10.1 How to read this chapter**

<span id="page-92-3"></span>**[SWS\_FrNm\_00020]**

code of the module.c

SWS\_BSWGeneral.

FrNm.

default values of configuration parameters are denoted as bold.

The following chapter contains tables of all configuration parameters and switches used to determine the functional units of the AUTOSAR Generic Network Management. The

dBoth static and runtime configuration parameters shall be located outside the source

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-92-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-92-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

93 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

intend to leave Chapter [10.1](#page-92-1) in the specification to guarantee comprehension.

Chapter [10.5](#page-126-0) specifies published information of the module FrNm.

<span id="page-92-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-21-0) and Chapter [8.](#page-61-3)

FrNmGlobalProperties: EcucParamConfContainerDef

FrNmGlobalFeatures: EcucParamConfContainerDef

+subContainer

+subContainer

FrNmChannel: EcucParamConfContainerDef upperMultiplicity = \*

+subContainer

+subContainer

lowerMultiplicity = 1 +subContainer

**Figure 10.1: Configuration Parameters**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[FrNmChannelConfig](#page-105-3) 1 This container contains the configuration parameters for all Flex

[FrNmGlobalConfig](#page-94-0) 1 This container contains all global configuration parameters for

**[ECUC\_FrNm\_00001] Definition of EcucParamConfContainerDef FrNmGlobal**

94 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-93-3"></span>Ray NM channels.

the FrNm module.

FrNm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-93-0"></span>**10.2.1 FrNm**

**Included Containers**

c

**Config** d

FrNmGlobalConfig: EcucParamConfContainerDef

FrNmChannelConfig: EcucParamConfContainerDef

**[ECUC\_FrNm\_00083] Definition of EcucModuleDef FrNm** d

**Container Name Multiplicity Scope / Dependency**

+container

**Module Name** FrNm

**Post-Build Variant Support** true

<span id="page-93-2"></span>**10.3.1 FrNmGlobalConfig**

**Description** The Flexray Nm module

<span id="page-93-1"></span>**10.3 Global configurable parameters**

+container

AUTOSAR CP R24-11

FrNmChannelIdentifiers: EcucParamConfContainerDef

FrNmChannelTiming: EcucParamConfContainerDef

FrNmDevErrorDetect: EcucBooleanParamDef defaultValue = false

FrNmVersionInfoApi: EcucBooleanParamDef defaultValue = false

FrNmMainAcrossFrCycle: EcucBooleanParamDef

FrNmUserDataEnabled: EcucBooleanParamDef

FrNmRemoteSleepIndicationEnabled: EcucBooleanParamDef

> FrNmHwVoteEnable: EcucBooleanParamDef

FrNmCoordinatorSyncSupport: EcucBooleanParamDef

FrNmVotingNextToLastRepetitionCycleDisable: EcucBooleanParamDef

FrNmDynamicPncToChannelMappingSupport: EcucBooleanParamDef

FrNmPassiveModeEnabled: EcucBooleanParamDef

**Container Name** FrNmGlobalConfig

**Container Name Multiplicity Scope / Dependency**

+subContainer

+subContainer

**Description** This container contains all global configuration parameters for the FrNm module.

[FrNmGlobalFeatures](#page-95-2) 1 This container contains module features related to the FlexRay

[FrNmGlobalProperties](#page-100-3) 1 This container contains module properties related to the FlexRay

FrNmGlobalProperties: EcucParamConfContainerDef

FrNmGlobalFeatures: EcucParamConfContainerDef

+parameter +parameter

**Figure 10.2: Global Configuration Parameters**

95 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-94-0"></span>NM functionality.

NM functionality.

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

**Parent Container** [FrNm](#page-93-3)

FrNmGlobalConfig: EcucParamConfContainerDef

FrNmPduRxIndicationEnabled: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

FrNmComUserDataSupport: EcucBooleanParamDef

FrNmStateChangeIndicationEnabled: EcucBooleanParamDef

FrNmBusSynchronizationEnabled: EcucBooleanParamDef

FrNmDualChannelPduEnable: EcucBooleanParamDef

FrNmCycleCounterEmulation: EcucBooleanParamDef

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**[ECUC\_FrNm\_00004] Definition of EcucParamConfContainerDef FrNmGlobal**

**Description** This container contains module features related to the FlexRay NM functionality.

<span id="page-95-3"></span>**[ECUC\_FrNm\_00048] Definition of EcucBooleanParamDef FrNmBusSynchro-**

<span id="page-95-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

96 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**Parameter Name Multiplicity ECUC ID**

[FrNmBusSynchronizationEnabled](#page-95-1) 1 [\[ECUC\\_FrNm\\_00048\]](#page-95-3) [FrNmComUserDataSupport](#page-96-1) 1 [\[ECUC\\_FrNm\\_00054\]](#page-96-3) [FrNmCoordinatorSyncSupport](#page-96-2) 1 [\[ECUC\\_FrNm\\_00081\]](#page-96-4) [FrNmCycleCounterEmulation](#page-96-0) 1 [\[ECUC\\_FrNm\\_00060\]](#page-96-5) [FrNmDualChannelPduEnable](#page-97-0) 1 [\[ECUC\\_FrNm\\_00049\]](#page-97-2) [FrNmDynamicPncToChannelMappingSupport](#page-97-1) 1 [\[ECUC\\_FrNm\\_00090\]](#page-97-3) [FrNmHwVoteEnable](#page-98-0) 1 [\[ECUC\\_FrNm\\_00050\]](#page-98-4) [FrNmPassiveModeEnabled](#page-98-1) 1 [\[ECUC\\_FrNm\\_00043\]](#page-98-5) [FrNmPduRxIndicationEnabled](#page-98-2) 1 [\[ECUC\\_FrNm\\_00046\]](#page-98-3) [FrNmRemoteSleepIndicationEnabled](#page-99-0) 1 [\[ECUC\\_FrNm\\_00044\]](#page-99-2) [FrNmStateChangeIndicationEnabled](#page-99-1) 1 [\[ECUC\\_FrNm\\_00047\]](#page-99-3) [FrNmUserDataEnabled](#page-100-1) 1 [\[ECUC\\_FrNm\\_00039\]](#page-100-4) [FrNmVotingNextToLastRepetitionCycleDisable](#page-100-2) 1 [\[ECUC\\_FrNm\\_00073\]](#page-100-5)

<span id="page-95-0"></span>**10.3.2 FrNmGlobalFeatures**

<span id="page-95-2"></span>**Container Name** FrNmGlobalFeatures **Parent Container** [FrNmGlobalConfig](#page-94-0)

**Features** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**nizationEnabled** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** FrNmBusSynchronizationEnabled

**Description** Pre-processor switch for enabling the bus synchronization.

**Parent Container** [FrNmGlobalFeatures](#page-95-2)

**Type** EcucBooleanParamDef

c

c

<span id="page-96-3"></span>**[ECUC\_FrNm\_00054] Definition of EcucBooleanParamDef FrNmComUserData**

**Description** Preprocessor switch for enabling the Tx path of Com User Data. Use case: Setting of

**Link time** –

**Post-build time** –

<span id="page-96-4"></span>**[ECUC\_FrNm\_00081] Definition of EcucBooleanParamDef FrNmCoordinator**

**Pre-compile time** X All Variants

dependency: FrNmCoordinatorSyncSupport has to be set to FALSE if FrNmPassive

**Link time** –

**Post-build time** –

<span id="page-96-5"></span>**[ECUC\_FrNm\_00060] Definition of EcucBooleanParamDef FrNmCycleCounter**

<span id="page-96-0"></span>5

97 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

ModeEnabled is set to TRUE.

**Description** Pre-processor switch for enabling the cycle counter emulation.

**Pre-compile time** X All Variants

dependency: FrNmComUserDataSupport shall be set to FALSE, if all bytes of the NM PDU are used for NM System Bytes and for the PNC bit vector and no space is left for

<span id="page-96-1"></span>NMUserData via SWC.

<span id="page-96-2"></span>user data.

**Description** Enables/disables the coordinator synchronization support.

**Parameter Name** FrNmCoordinatorSyncSupport

**Parent Container** [FrNmGlobalFeatures](#page-95-2)

**Type** EcucBooleanParamDef

**Parameter Name** FrNmCycleCounterEmulation

**Parent Container** [FrNmGlobalFeatures](#page-95-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Support** d

c

c

**Emulation** d

**Parameter Name** FrNmComUserDataSupport **Parent Container** [FrNmGlobalFeatures](#page-95-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**SyncSupport** d

4

<span id="page-97-2"></span>**[ECUC\_FrNm\_00049] Definition of EcucBooleanParamDef FrNmDualChannelPdu**

**Pre-compile time** X All Variants

**Description** Pre-processor switch for enabling the support of dual channel transmission and

**Link time** –

**Post-build time** –

<span id="page-97-3"></span>**[ECUC\_FrNm\_00090] Definition of EcucBooleanParamDef FrNmDynamicPncTo**

**Description** Precompile time switch to enable the dynamic PNC-to-channel-mapping handling.

**Link time** –

**Post-build time** –

98 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-97-1"></span>False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic PNC-to-channel-mapping is enabled

**Pre-compile time** X All Variants

dependency: FrNmDynamicPncToChannelMappingSupport == TRUE only allowed if Fr NmPnEnabled == true for at least one FrNm Channel and FrNmPassiveModeEnabled

<span id="page-97-0"></span>reception of NM messages.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**ChannelMappingSupport** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [FrNmGlobalFeatures](#page-95-2)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** FrNmDualChannelPduEnable **Parent Container** [FrNmGlobalFeatures](#page-95-2)

**Type** EcucBooleanParamDef

**Parameter Name** FrNmDynamicPncToChannelMappingSupport

== FALSE

**Value Configuration Class**

c

c

c

**Enable** d

<span id="page-98-4"></span>**[ECUC\_FrNm\_00050] Definition of EcucBooleanParamDef FrNmHwVoteEnable** d

**Description** Pre-processor switch for enabling the processing of FlexRay Hardware aggregated

**Link time** –

**Post-build time** –

**Description** Pre-processor switch for enabling Passive Node Configuration support.

**Link time** –

**Post-build time** –

<span id="page-98-3"></span>**[ECUC\_FrNm\_00046] Definition of EcucBooleanParamDef FrNmPduRxIndication**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-98-2"></span>5

99 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-98-5"></span>**[ECUC\_FrNm\_00043] Definition of EcucBooleanParamDef FrNmPassiveModeEn-**

<span id="page-98-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-98-0"></span>NM-Votes. This switch enables/disables the optional API FrIf\_GetNmVector.

**Parameter Name** FrNmHwVoteEnable **Parent Container** [FrNmGlobalFeatures](#page-95-2)

**Type** EcucBooleanParamDef

**Parameter Name** FrNmPassiveModeEnabled **Parent Container** [FrNmGlobalFeatures](#page-95-2)

**Type** EcucBooleanParamDef

**Parameter Name** FrNmPduRxIndicationEnabled

**Description** Pre-processor switch for enabling PDU reception indication.

**Parent Container** [FrNmGlobalFeatures](#page-95-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Enabled** d

**abled** d

<span id="page-99-0"></span>4

<span id="page-99-2"></span>**[ECUC\_FrNm\_00044] Definition of EcucBooleanParamDef FrNmRemoteSleepIn-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-99-3"></span>**[ECUC\_FrNm\_00047] Definition of EcucBooleanParamDef FrNmStateChangeIn-**

<span id="page-99-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

100 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

calculationFormula = If (FrNmPassiveModeEnabled == True) then Equal(False) else

**Scope / Dependency** scope: local

**Parameter Name** FrNmRemoteSleepIndicationEnabled

**Parameter Name** FrNmStateChangeIndicationEnabled

**Description** Pre-processor switch for enabling state change indication.

**Parent Container** [FrNmGlobalFeatures](#page-95-2)

**Type** EcucBooleanParamDef

**Description** Pre-processor switch for enabling remote sleep indication.

Equal(False or True)

**Parent Container** [FrNmGlobalFeatures](#page-95-2)

**Type** EcucBooleanParamDef

c

c

c

**dicationEnabled** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**dicationEnabled** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-100-4"></span>**[ECUC\_FrNm\_00039] Definition of EcucBooleanParamDef FrNmUserDataEn-**

<span id="page-100-1"></span>**Pre-compile time** X All Variants

dependency: FrNmUserDataEnabled shall be set to FALSE, if all bytes of the NM PDU are used for NM System Bytes and for the PNC bit vector and no space is left for user

**Link time** –

**Post-build time** –

<span id="page-100-5"></span>**[ECUC\_FrNm\_00073] Definition of EcucBooleanParamDef FrNmVotingNextTo**

**Description** Pre-processor switch for disabling vote changes in the last two repetition cycles before

**Pre-compile time** X All Variants

<span id="page-100-2"></span>the Ready Sleep Counter expires.

**Link time** –

<span id="page-100-3"></span>**Post-build time** –

**[ECUC\_FrNm\_00003] Definition of EcucParamConfContainerDef FrNmGlobal**

**Description** This container contains module properties related to the FlexRay NM functionality.

101 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**abled** d

c

c

**Properties** d

**Configuration Parameters**

**Parameter Name** FrNmUserDataEnabled **Parent Container** [FrNmGlobalFeatures](#page-95-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**LastRepetitionCycleDisable** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-100-0"></span>**10.3.3 FrNmGlobalProperties**

**Container Name** FrNmGlobalProperties **Parent Container** [FrNmGlobalConfig](#page-94-0)

**Value Configuration Class**

**Parent Container** [FrNmGlobalFeatures](#page-95-2)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Description** Pre-processor switch for enabling user data support.

data.

**Parameter Name** FrNmVotingNextToLastRepetitionCycleDisable

**Included Parameters**

**No Included Containers**

**Parameter Name** FrNmDevErrorDetect **Parent Container** [FrNmGlobalProperties](#page-100-3)

**Type** EcucBooleanParamDef

**Parameter Name** FrNmMainAcrossFrCycle **Parent Container** [FrNmGlobalProperties](#page-100-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

d

c

**Cycle** d

**Parameter Name Multiplicity ECUC ID**

[FrNmDevErrorDetect](#page-101-1) 1 [\[ECUC\\_FrNm\\_00036\]](#page-101-2) [FrNmMainAcrossFrCycle](#page-101-0) 1 [\[ECUC\\_FrNm\\_00038\]](#page-101-3) [FrNmVersionInfoApi](#page-102-0) 1 [\[ECUC\\_FrNm\\_00037\]](#page-102-1)

**Description** Switches the development error detection and notification on or off.

<span id="page-101-2"></span>**[ECUC\_FrNm\_00036] Definition of EcucBooleanParamDef FrNmDevErrorDetect**

<span id="page-101-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** If the FlexRay NM MainFunction is executed completely within the FlexRay

**Post-build time** –

5

102 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-101-3"></span>**[ECUC\_FrNm\_00038] Definition of EcucBooleanParamDef FrNmMainAcrossFr**

FrNmMainAcrossFrCycle shall be configured to FALSE.

<span id="page-101-0"></span>communication cycle where the last NM vote of the current vote cycle is received, the

communication cycle subsequent to the one where the last NM vote of the current vote

VARIANT-POST-BUILD

If the FlexRay NM MainFunction is executed completely within the FlexRay

cycle is received, the FrNmMainAcrossFrCycle shall be configured to TRUE.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X All Variants

<span id="page-102-0"></span>4

<span id="page-102-1"></span>**[ECUC\_FrNm\_00037] Definition of EcucBooleanParamDef FrNmVersionInfoApi** d

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

103 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**Description** Pre-processor switch for enabling version info API support.

**Scope / Dependency** scope: local

**Parameter Name** FrNmVersionInfoApi **Parent Container** [FrNmGlobalProperties](#page-100-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

+literal

+literal

+literal

+parameter

+reference

+reference

+literal

+literal

+literal

+literal

<span id="page-103-0"></span>**10.4 Channel configurable parameters**

FrNmPduScheduleVariant: EcucEnumerationParamDef

FrNmActiveWakeupBitEnabled: EcucBooleanParamDef

FrNmDynamicPncToChannelMappingEnabled: EcucBooleanParamDef

FrNmSourceNodeIdentifierEnabled: EcucBooleanParamDef

**Figure 10.3: Channel Configurable Parameters - part 1**

104 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

FrNmSynchronizedPncShutdownEnabled: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

FrNmChannelIdentifiers: EcucParamConfContainerDef

+subContainer

upperMultiplicity = \* lowerMultiplicity = 1

FrNmChannel: EcucParamConfContainerDef

AUTOSAR CP R24-11

FRNM\_PDU\_SCHEDULE\_VARIANT\_1: EcucEnumerationLiteralDef

FRNM\_PDU\_SCHEDULE\_VARIANT\_2: EcucEnumerationLiteralDef

FRNM\_PDU\_SCHEDULE\_VARIANT\_3: EcucEnumerationLiteralDef

FRNM\_PDU\_SCHEDULE\_VARIANT\_4: EcucEnumerationLiteralDef

FRNM\_PDU\_SCHEDULE\_VARIANT\_7: EcucEnumerationLiteralDef

FRNM\_PDU\_SCHEDULE\_VARIANT\_5: EcucEnumerationLiteralDef

FRNM\_PDU\_SCHEDULE\_VARIANT\_6: EcucEnumerationLiteralDef

FrNmNodeId: EcucIntegerParamDef

FrNmRepeatMsgIndEnabled: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

FrNmNodeDetectionEnabled: EcucBooleanParamDef

+parameter

+parameter

+parameter

FrNmChannelHandle: EcucReferenceDef requiresSymbolicNameValue = true FrNmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

FrNmSynchronizationPointEnabled: EcucBooleanParamDef

min = 0 max = 255

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

+reference

+parameter

+reference

+parameter

FrNmTxPduRef: EcucReferenceDef

FrNmTxPduContainsVote: EcucBooleanParamDef

FrNmTxPduContainsData: EcucBooleanParamDef

FrNmTxConfirmationPduId: EcucIntegerParamDef

FrNmRxPduId: EcucIntegerParamDef

FrNmRxPduRef: EcucReferenceDef

FrNmRxPduContainsVote: EcucBooleanParamDef

FrNmRxPduContainsData: EcucBooleanParamDef

> FrNmCarWakeUpBytePosition: EcucIntegerParamDef

FrNmCarWakeUpFilterEnabled: EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

FrNmTxUserDataPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

> min = 2 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

FrNmTxUserDataPduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 65535 withAuto = true symbolicNameValue = true

FrNmChannel: EcucParamConfContainerDef

FrNmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 4

FrNmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FrNmUserDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> FrNmCarWakeUpRxEnabled: EcucBooleanParamDef

FrNmCarWakeUpBitPosition: EcucIntegerParamDef

FrNmCarWakeUpFilterNodeId: EcucIntegerParamDef

**Figure 10.4: Channel Configurable Parameters - part 2**

105 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+subContainer

+subContainer

+subContainer

+parameter

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

upperMultiplicity = \* lowerMultiplicity = 1

FrNmChannelIdentifiers: EcucParamConfContainerDef

+subContainer

dThe following runtime configurable parameters shall be configurable for each channel

**[ECUC\_FrNm\_00002] Definition of EcucParamConfContainerDef FrNmChannel**

**Description** This container contains the configuration parameters for all FlexRay NM channels.

[FrNmChannel](#page-105-4) 1..\* This container contains the configuration parameters for a Flex

**[ECUC\_FrNm\_00006] Definition of EcucParamConfContainerDef FrNmChannel** d

<span id="page-105-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE,

VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Description** This container contains the configuration parameters for a FlexRay NM Channel.

**Link time** –

**Post-build time** –

106 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-105-3"></span>Ray NM Channel.

<span id="page-105-2"></span>**[SWS\_FrNm\_00036]**

separately.c

**Config** d

*Upstream requirements:* [RS\\_Nm\\_00149](#page-18-18)

**Container Name** FrNmChannelConfig

**Container Name Multiplicity Scope / Dependency**

<span id="page-105-0"></span>**10.4.1 FrNmChannelConfig**

**Parent Container** [FrNm](#page-93-3)

**Configuration Parameters**

**No Included Parameters**

<span id="page-105-1"></span>**10.4.2 FrNmChannel**

**Container Name** FrNmChannel **Parent Container** [FrNmChannelConfig](#page-105-3)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Included Containers**

FrNmVotingCycle: EcucEnumerationParamDef

upperMultiplicity = \* lowerMultiplicity = 1

FrNmChannel: EcucParamConfContainerDef

c

**Container Name Multiplicity Scope / Dependency**

FrNmRepetitionCycle: EcucEnumerationParamDef

FrNmMainFunctionPeriod: EcucFloatParamDef max = INF min = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

[FrNmChannelIdentifiers](#page-111-2) 1 This container contains instance specific identifiers related to the

[FrNmChannelTiming](#page-107-2) 1 This container contains instance-specific timing related to the

respective FlexRay Channel.

respective FlexRay Channel.

FrNmChannelTiming: EcucParamConfContainerDef

FRNM\_CYCLE\_VALUE\_1: EcucEnumerationLiteralDef

FRNM\_CYCLE\_VALUE\_2: EcucEnumerationLiteralDef

+literal +literal

FRNM\_CYCLE\_VALUE\_4: EcucEnumerationLiteralDef

FRNM\_CYCLE\_VALUE\_8: EcucEnumerationLiteralDef

+literal +literal

+literal

**Figure 10.5: FrNm Channel Parameters**

107 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

+literal

+literal +literal

+literal

+literal

+literal

+literal

+literal

+literal +literal

+parameter

+subContainer

+parameter

FRNM\_CYCLE\_VALUE\_16: EcucEnumerationLiteralDef +literal

+literal

+literal

+literal

+literal

+literal

FRNM\_CYCLE\_VALUE\_32: EcucEnumerationLiteralDef

FRNM\_CYCLE\_VALUE\_64: EcucEnumerationLiteralDef AUTOSAR CP R24-11

FrNmReadySleepCnt: EcucIntegerParamDef

FrNmRepeatMessageTime: EcucFloatParamDef

FrNmVoteInhibitionEnabled: EcucBooleanParamDef

FrNmDataCycle: EcucEnumerationParamDef

FrNmRemoteSleepIndTime: EcucFloatParamDef

min = 0 max = 65535

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 65.535

min = 0 max = 65.535

**[ECUC\_FrNm\_00008] Definition of EcucParamConfContainerDef FrNmChannel**

**Description** This container contains instance-specific timing related to the respective FlexRay

<span id="page-107-3"></span>**[ECUC\_FrNm\_00031] Definition of EcucEnumerationParamDef FrNmDataCycle** d

**Description** Number of FlexRay Schedule Cycles needed to transmit the NM Data of all ECUs on

FRNM\_CYCLE\_VALUE\_1 – FRNM\_CYCLE\_VALUE\_16 – FRNM\_CYCLE\_VALUE\_2 – FRNM\_CYCLE\_VALUE\_32 – FRNM\_CYCLE\_VALUE\_4 – FRNM\_CYCLE\_VALUE\_64 –

FRNM\_CYCLE\_VALUE\_8 –

**Post-build time** –

5

108 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-107-1"></span>the FlexRay bus

<span id="page-107-0"></span>**10.4.3 FrNmChannelTiming**

**Container Name** FrNmChannelTiming **Parent Container** [FrNmChannel](#page-105-4)

<span id="page-107-2"></span>Channel.

**Parameter Name Multiplicity ECUC ID**

[FrNmDataCycle](#page-107-1) 1 [\[ECUC\\_FrNm\\_00031\]](#page-107-3) [FrNmMainFunctionPeriod](#page-108-1) 1 [\[ECUC\\_FrNm\\_00035\]](#page-108-2) [FrNmReadySleepCnt](#page-108-0) 1 [\[ECUC\\_FrNm\\_00051\]](#page-108-3) [FrNmRemoteSleepIndTime](#page-109-1) 1 [\[ECUC\\_FrNm\\_00029\]](#page-109-2) [FrNmRepeatMessageTime](#page-109-0) 1 [\[ECUC\\_FrNm\\_00030\]](#page-109-3) [FrNmRepetitionCycle](#page-110-0) 1 [\[ECUC\\_FrNm\\_00033\]](#page-110-1) [FrNmVoteInhibitionEnabled](#page-110-2) 1 [\[ECUC\\_FrNm\\_00053\]](#page-110-3) [FrNmVotingCycle](#page-111-1) 1 [\[ECUC\\_FrNm\\_00032\]](#page-111-3)

**Timing** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** FrNmDataCycle **Parent Container** [FrNmChannelTiming](#page-107-2)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration Class**

c

**Range**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

<span id="page-108-2"></span>**[ECUC\_FrNm\_00035] Definition of EcucFloatParamDef FrNmMainFunctionPeriod**

**Description** This parameter defines the processing cycle of the main function of FrNm module in

**Post-build time** –

<span id="page-108-3"></span>**[ECUC\_FrNm\_00051] Definition of EcucIntegerParamDef FrNmReadySleepCnt** d

**Description** FrNm switches to bus sleep mode at the end of the FrNmReadySleepCnt+1 repetition

**Post-build time** –

dependency: Condition: FrNmReadySleepCnt >= 1

109 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-108-0"></span>cycle without any NM vote. E.g. on a value of "1", the NM-State Machine will leave the Ready Sleep State after two NM Repetition Cycles with no "keep awake" votes.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrNmReadySleepCnt **Parent Container** [FrNmChannelTiming](#page-107-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** FrNmMainFunctionPeriod **Parent Container** [FrNmChannelTiming](#page-107-2)

**Type** EcucFloatParamDef

<span id="page-108-1"></span>seconds.

c

d

c

c

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-109-2"></span>**[ECUC\_FrNm\_00029] Definition of EcucFloatParamDef FrNmRemoteSleepInd**

**Description** Timeout for Remote Sleep Indication. It defines the time in seconds how long it shall

**Post-build time** –

<span id="page-109-3"></span>**[ECUC\_FrNm\_00030] Definition of EcucFloatParamDef FrNmRepeatMessage**

**Description** Timeout for Repeat Message State. Defines the time in seconds how long the NM shall

<span id="page-109-0"></span>stay in the Repeat Message State.

**Post-build time** –

110 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

RemoteSleepIndTime = 0

<span id="page-109-1"></span>take to recognize that all other nodes are ready to sleep.

The value "0" denotes that no Remote Sleep Indication functionality is configured.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: Condition: FrNmRemoteSleepIndTime >= FrNmRepetitionCycle or FrNm

The value "0" denotes that no Repeat Message State is configured, which means that Repeat Message State is transient and implies that it is left immediately after entry and consequently no startup stability is guaranteed and no node detection procedure is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: Timing value shall be an integer multiple of the time for one repetition

**Time** d

c

c

**Time** d

**Parameter Name** FrNmRemoteSleepIndTime **Parent Container** [FrNmChannelTiming](#page-107-2)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** FrNmRepeatMessageTime **Parent Container** [FrNmChannelTiming](#page-107-2)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

possible.

cycle.

**Value Configuration Class**

VARIANT-POST-BUILD

<span id="page-110-1"></span>**[ECUC\_FrNm\_00033] Definition of EcucEnumerationParamDef FrNmRepetition**

**Description** Number of Flexray Schedule Cycles used to repeat the transmission of the Nm vote of

FRNM\_CYCLE\_VALUE\_1 – FRNM\_CYCLE\_VALUE\_16 – FRNM\_CYCLE\_VALUE\_2 – FRNM\_CYCLE\_VALUE\_32 – FRNM\_CYCLE\_VALUE\_4 – FRNM\_CYCLE\_VALUE\_64 –

FRNM\_CYCLE\_VALUE\_8 –

**Post-build time** –

<span id="page-110-3"></span>**[ECUC\_FrNm\_00053] Definition of EcucBooleanParamDef FrNmVoteInhibition**

**Description** Pre-processor switch for enabling the inhibition of vote changes from the next-to-last

**Link time** –

**Post-build time** –

111 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**Pre-compile time** X All Variants

[1,2,4,8,16,32,64]

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: Condition: FrNmRepetitionCycle = n \* FrNmVotingCycle; n =

<span id="page-110-2"></span>repetition cycle to the last repetition cycle before the Ready Sleep Counter expires.

<span id="page-110-0"></span>all ECUs on the Flexray Bus.

**Cycle** d

**Range**

c

c

**Enabled** d

**Parameter Name** FrNmRepetitionCycle **Parent Container** [FrNmChannelTiming](#page-107-2)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** FrNmVoteInhibitionEnabled **Parent Container** [FrNmChannelTiming](#page-107-2)

**Type** EcucBooleanParamDef

**Value Configuration Class**

VARIANT-POST-BUILD

<span id="page-111-3"></span>**[ECUC\_FrNm\_00032] Definition of EcucEnumerationParamDef FrNmVotingCycle**

**Description** Number of FlexRay Schedule Cycles needed to transmit the Nm vote of all ECUs on

FRNM\_CYCLE\_VALUE\_1 – FRNM\_CYCLE\_VALUE\_16 – FRNM\_CYCLE\_VALUE\_2 – FRNM\_CYCLE\_VALUE\_32 – FRNM\_CYCLE\_VALUE\_4 – FRNM\_CYCLE\_VALUE\_64 –

FRNM\_CYCLE\_VALUE\_8 –

**Post-build time** –

**[ECUC\_FrNm\_00007] Definition of EcucParamConfContainerDef FrNmChannel**

**Description** This container contains instance specific identifiers related to the respective FlexRay

5

112 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-111-1"></span>the FlexRay Bus.

d

**Range**

c

**Identifiers** d

**Configuration Parameters**

**Included Parameters**

**Parameter Name** FrNmVotingCycle **Parent Container** [FrNmChannelTiming](#page-107-2)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-111-0"></span>**10.4.4 FrNmChannelIdentifiers**

**Container Name** FrNmChannelIdentifiers

<span id="page-111-2"></span>Channel.

**Parameter Name Multiplicity ECUC ID**

[FrNmActiveWakeupBitEnabled](#page-112-0) 0..1 [\[ECUC\\_FrNm\\_00082\]](#page-112-1) [FrNmCarWakeUpBitPosition](#page-113-1) 0..1 [\[ECUC\\_FrNm\\_00076\]](#page-113-2) [FrNmCarWakeUpBytePosition](#page-113-0) 0..1 [\[ECUC\\_FrNm\\_00075\]](#page-113-3) [FrNmCarWakeUpFilterEnabled](#page-114-0) 0..1 [\[ECUC\\_FrNm\\_00077\]](#page-114-1) [FrNmCarWakeUpFilterNodeId](#page-114-2) 0..1 [\[ECUC\\_FrNm\\_00078\]](#page-114-3) [FrNmCarWakeUpRxEnabled](#page-115-1) 1 [\[ECUC\\_FrNm\\_00074\]](#page-115-2) [FrNmDynamicPncToChannelMappingEnabled](#page-115-0) 0..1 [\[ECUC\\_FrNm\\_00092\]](#page-115-3)

**Parent Container** [FrNmChannel](#page-105-4)

**Value Configuration Class**

This container is only available if FrNmComUserDataSupport is

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** FrNmActiveWakeupBitEnabled **Parent Container** [FrNmChannelIdentifiers](#page-111-2)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

[FrNmNodeDetectionEnabled](#page-116-0) 1 [\[ECUC\\_FrNm\\_00086\]](#page-116-2) [FrNmNodeId](#page-116-1) 1 [\[ECUC\\_FrNm\\_00017\]](#page-116-3) [FrNmPduScheduleVariant](#page-117-1) 1 [\[ECUC\\_FrNm\\_00022\]](#page-117-2) [FrNmPnEnabled](#page-117-0) 1 [\[ECUC\\_FrNm\\_00072\]](#page-117-3) [FrNmRepeatMsgIndEnabled](#page-118-1) 1 [\[ECUC\\_FrNm\\_00091\]](#page-118-2) [FrNmSourceNodeIdentifierEnabled](#page-118-0) 1 [\[ECUC\\_FrNm\\_00085\]](#page-118-3) [FrNmSynchronizationPointEnabled](#page-119-0) 1 [\[ECUC\\_FrNm\\_00021\]](#page-119-2) [FrNmSynchronizedPncShutdownEnabled](#page-119-1) 0..1 [\[ECUC\\_FrNm\\_00094\]](#page-119-3) [FrNmChannelHandle](#page-120-1) 1 [\[ECUC\\_FrNm\\_00013\]](#page-120-2) [FrNmComMNetworkHandleRef](#page-120-0) 1 [\[ECUC\\_FrNm\\_00014\]](#page-120-3)

[FrNmRxPdu](#page-121-1) 1..\* This container describes the FlexRay NM RX PDU:s. [FrNmTxPdu](#page-123-1) 0..4 This container describes the FlexRay NM TX PDU:s.

[FrNmUserDataTxPdu](#page-125-1) 0..1 This optional container is used to configure the UserNm PDU.

<span id="page-112-0"></span>enabled.

<span id="page-112-1"></span>**[ECUC\_FrNm\_00082] Definition of EcucBooleanParamDef FrNmActiveWakeup**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Description** Enables/Disables the handling of the Active Wakeup Bit in the FrNm module.

**Post-build time** –

**Post-build time** –

113 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**Included Parameters**

**Included Containers**

**BitEnabled** d

c

c

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-113-2"></span>**[ECUC\_FrNm\_00076] Definition of EcucIntegerParamDef FrNmCarWakeUpBitPo-**

<span id="page-113-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-113-0"></span>dependency: only available if FrNmCarWakeUpRxEnabled == TRUE

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: only available if FrNmCarWakeUpRxEnabled == TRUE

**Description** Specifies the Bit position of the CWU within the NM-Message.

**Post-build time** –

**Post-build time** –

**Description** Specifies the Byte position of the CWU within the NM-Message.

**Post-build time** –

**Post-build time** –

114 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-113-3"></span>**[ECUC\_FrNm\_00075] Definition of EcucIntegerParamDef FrNmCarWakeUpByte**

**sition** d

**Parameter Name** FrNmCarWakeUpBitPosition **Parent Container** [FrNmChannelIdentifiers](#page-111-2)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** 2 .. 7 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** FrNmCarWakeUpBytePosition **Parent Container** [FrNmChannelIdentifiers](#page-111-2)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Position** d

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-114-0"></span>node identifier FrNmCarWakeUpFilterNodeId is considered as CWU request. FALSE -

CWU Filtering is not supported TRUE - CWU Filtering is supported

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: only available if FrNmCarWakeUpRxEnabled == TRUE

<span id="page-114-2"></span>within the NM message with source node identifier FrNmCarWakeUpFilterNodeId is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-114-1"></span>**[ECUC\_FrNm\_00077] Definition of EcucBooleanParamDef FrNmCarWakeUpFilter**

**Description** If CWU filtering is supported, only the CWU bit within the NM message with source

**Post-build time** –

**Post-build time** –

<span id="page-114-3"></span>**[ECUC\_FrNm\_00078] Definition of EcucIntegerParamDef FrNmCarWakeUpFilter**

**Description** Source node identifier for CWU filtering. If CWU filtering is supported, only the CWU bit

considered as CWU request.

**Post-build time** –

**Post-build time** –

5

115 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**Enabled** d

**Parameter Name** FrNmCarWakeUpFilterEnabled **Parent Container** [FrNmChannelIdentifiers](#page-111-2)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Parameter Name** FrNmCarWakeUpFilterNodeId **Parent Container** [FrNmChannelIdentifiers](#page-111-2)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**NodeId** d

<span id="page-115-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

<span id="page-115-2"></span>**[ECUC\_FrNm\_00074] Definition of EcucBooleanParamDef FrNmCarWakeUpRx**

**Description** Enables or disables support of CarWakeUp bit evaluation in received NM messages.

**Post-build time** –

**Parameter Name** FrNmDynamicPncToChannelMappingEnabled

**Parent Container** [FrNmChannelIdentifiers](#page-111-2)

**Type** EcucBooleanParamDef

<span id="page-115-3"></span>**[ECUC\_FrNm\_00092] Definition of EcucBooleanParamDef FrNmDynamicPncTo**

**Description** Channel-specific parameter to enable the dynamic PNC-to-channel-mapping feature.

PNC-to-channel-mapping is enabled

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

116 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**Tags:** atp.Status=draft

False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: only available if FrNmCarWakeUpRxEnabled == TRUE

<span id="page-115-1"></span>FALSE - CarWakeUp not supported TRUE - CarWakeUp supported

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**ChannelMappingEnabled**

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

*Status:* DRAFT

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** FrNmCarWakeUpRxEnabled **Parent Container** [FrNmChannelIdentifiers](#page-111-2)

**Type** EcucBooleanParamDef

c

c

d

**Enabled** d

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

<span id="page-116-2"></span>**[ECUC\_FrNm\_00086] Definition of EcucBooleanParamDef FrNmNodeDetection**

**Description** This parameter is used to enable or disable node detection support for a FrNm

**Post-build time** –

<span id="page-116-3"></span>**[ECUC\_FrNm\_00017] Definition of EcucIntegerParamDef FrNmNodeId** d

each NM node within one NM cluster.

**Description** NM node identifier configured for the respective FlexRay Channel.

**Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrNmNodeId

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrNmChannelIdentifiers](#page-111-2)

**Type** EcucIntegerParamDef

**Value Configuration Class**

c

c

c

**Enabled** d

TRUE

<span id="page-116-0"></span>Channel.

**Parameter Name** FrNmNodeDetectionEnabled **Parent Container** [FrNmChannelIdentifiers](#page-111-2)

**Type** EcucBooleanParamDef

**Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: FrNmSourceNodeIdentifierEnabled needs to be TRUE to use this feature for the corresponding FrNm Channel. calculationFormula = If (FrNmPassiveMode Enabled == False)then Equal(NmNodeDetectionEnabled) else Equal(False)

<span id="page-116-1"></span>It is used for identifying the respective NM node in the NM-cluster. It must be unique for

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

117 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

dependency: Shall only be TRUE if FrNmDynamicPncToChannelMappingSupport is

NM-Vote and NM-Data in static segment (one

NM-Vote and NM-Data in static segment

NM-Vote in static segment and NM-Data in

NM-Vote in dynamic segment and NM-Data in

NM-Vote and NM-Data in dynamic segment

VARIANT-POST-BUILD

and NM-Data in dynamic segment

Combined NM-Vote and CBV in static segment

NM-Vote and NM-Data in dynamic segment (one

Option 1 NM-Vote and NM-Data in static segment (one PDU) Option 2 NM-Vote and NM-Data in dynamic segment (one PDU) Option 3 NM-Vote and NM-Data in static segment (separate PDU) Option 4 NM-Vote in static segment and NM-Data in dynamic segment Option 5 NM-Vote in dynamic segment and NM-Data in static segment Option 6 NM-Vote and NM-Data in dynamic segment (separate PDU) Option 7 Combined

PDU)

PDU)

(separate PDU)

dynamic segment

static segment

(separate PDU)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-117-0"></span>false: Partial networking Range not supported true: Partial networking supported

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

118 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

NM-Vote and CBV in static segment and NM-Data in dynamic segment

<span id="page-117-2"></span>**[ECUC\_FrNm\_00022] Definition of EcucEnumerationParamDef FrNmPduSched-**

**Description** This parameter defines the PDU scheduling variant that should be used for this

FRNM\_PDU\_SCHEDULE\_

FRNM\_PDU\_SCHEDULE\_

FRNM\_PDU\_SCHEDULE\_

FRNM\_PDU\_SCHEDULE\_

FRNM\_PDU\_SCHEDULE\_

FRNM\_PDU\_SCHEDULE\_

FRNM\_PDU\_SCHEDULE\_

**Post-build time** –

<span id="page-117-3"></span>**[ECUC\_FrNm\_00072] Definition of EcucBooleanParamDef FrNmPnEnabled** d

VARIANT\_1

VARIANT\_2

VARIANT\_3

VARIANT\_4

VARIANT\_5

VARIANT\_6

VARIANT\_7

**Description** Enables or disables support of partial networking.

**uleVariant** d

**Range**

c

**Parameter Name** FrNmPduScheduleVariant **Parent Container** [FrNmChannelIdentifiers](#page-111-2)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrNmPnEnabled **Parent Container** [FrNmChannelIdentifiers](#page-111-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Value Configuration Class**

<span id="page-117-1"></span>channel.

dependency: If FrNmPnEnabled == TRUE then FrNmComUserDataSupport = TRUE

4

<span id="page-118-2"></span>**[ECUC\_FrNm\_00091] Definition of EcucBooleanParamDef FrNmRepeatMsgInd**

**Description** Enable/disable the notification that a RepeatMessageRequest bit has been received.

**Post-build time** –

PncToChannelMappingEnabled == TRUE.

<span id="page-118-3"></span>**[ECUC\_FrNm\_00085] Definition of EcucBooleanParamDef FrNmSourceNode**

**Description** This parameter is used to enable or disable SourceNodeIdentifier support for a FrNm

**Post-build time** –

119 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: FrNmRepeatMsgIndEnabled = FALSE if FrNmPassiveModeEnabled == TRUE or (FrNmNodeDetectionEnabled == FALSE && FrNmDynamicPncToChannel MappingEnabled == FALSE). FrNmRepeatMsgIndEnabled = TRUE if FrNmDynamic

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-118-1"></span>**Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**Parameter Name** FrNmRepeatMsgIndEnabled **Parent Container** [FrNmChannelIdentifiers](#page-111-2)

**Type** EcucBooleanParamDef

**Parameter Name** FrNmSourceNodeIdentifierEnabled

<span id="page-118-0"></span>Channel.

**Parent Container** [FrNmChannelIdentifiers](#page-111-2)

**Type** EcucBooleanParamDef

c

d

c

c

**Enabled**

*Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**IdentifierEnabled** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-119-1"></span>VARIANT-POST-BUILD

<span id="page-119-2"></span>**[ECUC\_FrNm\_00021] Definition of EcucBooleanParamDef FrNmSynchronization**

**Description** This parameter defines if this channel shall provide the synchronization point indication

**Post-build time** –

<span id="page-119-3"></span>**[ECUC\_FrNm\_00094] Definition of EcucBooleanParamDef FrNmSynchronized**

**Description** Specifies if FrNm handle PN shutdown messages to support a synchronized PNC

FALSE: synchronized PNC shutdown is disabled TRUE: synchronized PNC shutdown is enabled.

**Post-build time** –

**Post-build time** –

120 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

== TRUE

functionality is enabled and therefore ERA calculation is used.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: Only available if FrNmPnEnabled == TRUE and NmPnEraCalcEnabled

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

shutdown across a PN topology. This is only used for ECUs in the role of a top-level PNC coordinator or intermediate PNC coordinator. Thus, the PNC gateway

**PointEnabled** d

**Parameter Name** FrNmSynchronizationPointEnabled

**Parameter Name** FrNmSynchronizedPncShutdownEnabled

**Parent Container** [FrNmChannelIdentifiers](#page-111-2)

**Type** EcucBooleanParamDef

<span id="page-119-0"></span>to the NM Interface.

**Parent Container** [FrNmChannelIdentifiers](#page-111-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**PncShutdownEnabled** d

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

<span id="page-120-1"></span>The FrNmChannelHandle shall be encoded in the FrNmRxPduId parameter which is

passed to FrNm\_RxIndication() function called by the LSduR.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-120-0"></span>provides access to the unique channel index value in ComMChannelId.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: It must be unique for each NM instance within one ECU.

121 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-120-3"></span>**[ECUC\_FrNm\_00014] Definition of EcucReferenceDef FrNmComMNetworkHan-**

**Description** This reference points to the unique channel defined by the ComMChannel and

<span id="page-120-2"></span>**[ECUC\_FrNm\_00013] Definition of EcucReferenceDef FrNmChannelHandle** d

**Description** Channel identifier configured for the respective instance of the NM.

**Parameter Name** FrNmChannelHandle **Parent Container** [FrNmChannelIdentifiers](#page-111-2)

**Type** Symbolic name reference to FrIfCluster

**Parameter Name** FrNmComMNetworkHandleRef **Parent Container** [FrNmChannelIdentifiers](#page-111-2)

**Type** Symbolic name reference to ComMChannel

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

c

c

**dleRef** d

+destination

+destination

+destination

+destination

+destination

FrNmTxPduRef: EcucReferenceDef

FrNmRxPduRef: EcucReferenceDef

+reference

<span id="page-121-1"></span>**Figure 10.6: FrNm References**

**[ECUC\_FrNm\_00010] Definition of EcucParamConfContainerDef FrNmRxPdu** d

122 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

+reference

FrNmTxUserDataPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

FrNmChannelIdentifiers: EcucParamConfContainerDef

<span id="page-121-0"></span>**10.4.5 FrNmRxPdu**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** FrNmRxPdu

**Parent Container** [FrNmChannelIdentifiers](#page-111-2)

**Description** This container describes the FlexRay NM RX PDU:s.

**Parameter Name Multiplicity ECUC ID**

[FrNmRxPduContainsData](#page-122-0) 1 [\[ECUC\\_FrNm\\_00027\]](#page-122-1) [FrNmRxPduContainsVote](#page-122-2) 1 [\[ECUC\\_FrNm\\_00026\]](#page-122-3) [FrNmRxPduId](#page-122-4) 1 [\[ECUC\\_FrNm\\_00025\]](#page-122-5) [FrNmRxPduRef](#page-123-2) 1 [\[ECUC\\_FrNm\\_00012\]](#page-123-3)

FrNmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 4

FrNmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FrNmUserDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +reference

FrNmChannelHandle: EcucReferenceDef requiresSymbolicNameValue = true

FrNmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference

+reference

+subContainer

+subContainer

AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

FrIfCluster: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

<span id="page-122-1"></span>**[ECUC\_FrNm\_00027] Definition of EcucBooleanParamDef FrNmRxPduContains**

<span id="page-122-3"></span>**[ECUC\_FrNm\_00026] Definition of EcucBooleanParamDef FrNmRxPduContains**

**Description** This parameter defines if the PDU contains NM Vote information.

<span id="page-122-5"></span>**[ECUC\_FrNm\_00025] Definition of EcucIntegerParamDef FrNmRxPduId** d

**Description** PDU identifier configured for the respective FlexRay Channel.

received in a separate PDU. ImplementationType: PduIdType

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

5

123 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-122-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-122-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-122-4"></span>It is used for referring to the FlexRay Interface receive function. It must be consistent with the value configured in the FlexRay Interface. This ID is used for the combined reception of NM Vote and NM Data or for the reception of the NM Vote if NM Data is

**Data** d

c

c

**Vote** d

**Parameter Name** FrNmRxPduContainsData

**Type** EcucBooleanParamDef

**Parameter Name** FrNmRxPduContainsVote

**Type** EcucBooleanParamDef

**Description** This parameter defines if the PDU contains NM Data.

**Parent Container** [FrNmRxPdu](#page-121-1)

**Scope / Dependency** scope: local

**Parent Container** [FrNmRxPdu](#page-121-1)

**Scope / Dependency** scope: local

**Parameter Name** FrNmRxPduId **Parent Container** [FrNmRxPdu](#page-121-1)

**Multiplicity** 1

**Default value** –

**Range** 0 .. 65535

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

<span id="page-123-3"></span>**[ECUC\_FrNm\_00012] Definition of EcucReferenceDef FrNmRxPduRef** d

**Description** The reference to a PDU in the global PDU structure described in the AUTOSAR ECU

**[ECUC\_FrNm\_00009] Definition of EcucParamConfContainerDef FrNmTxPdu** d

124 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-123-2"></span>Configuration Specification. This reference will be used by the LSduR module to derive

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-123-1"></span>**Post-build time** X VARIANT-POST-BUILD

withAuto = true

the PDU Id.

**Pre-compile time** X All Variants

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrNmRxPduRef **Parent Container** [FrNmRxPdu](#page-121-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Container Name** FrNmTxPdu

**Parent Container** [FrNmChannelIdentifiers](#page-111-2)

**Description** This container describes the FlexRay NM TX PDU:s.

**Parameter Name Multiplicity ECUC ID**

[FrNmTxConfirmationPduId](#page-124-0) 1 [\[ECUC\\_FrNm\\_00018\]](#page-124-1) [FrNmTxPduContainsData](#page-124-2) 1 [\[ECUC\\_FrNm\\_00024\]](#page-124-3) [FrNmTxPduContainsVote](#page-124-4) 1 [\[ECUC\\_FrNm\\_00023\]](#page-124-5) [FrNmTxPduRef](#page-125-2) 1 [\[ECUC\\_FrNm\\_00011\]](#page-125-3)

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

<span id="page-123-0"></span>**10.4.6 FrNmTxPdu**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Value Configuration Class**

c

c

<span id="page-124-1"></span>**[ECUC\_FrNm\_00018] Definition of EcucIntegerParamDef FrNmTxConfirmation**

**Description** Handle Id used by the Lower Layer when calling FrNm\_TriggerTransmit() or FrNm\_Tx

**Pre-compile time** X All Variants

**PduId** d

c

c

**Vote** d

**Data** d

**Parameter Name** FrNmTxConfirmationPduId

<span id="page-124-0"></span>Confirmation().

<span id="page-124-2"></span>withAuto = true

**Description** This parameted defines if the PDU contains NM Data.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-124-3"></span>**[ECUC\_FrNm\_00024] Definition of EcucBooleanParamDef FrNmTxPduContains**

<span id="page-124-5"></span>**[ECUC\_FrNm\_00023] Definition of EcucBooleanParamDef FrNmTxPduContains**

<span id="page-124-4"></span>5

125 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**Description** This parameted defines if the PDU contains NM Vote information.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [FrNmTxPdu](#page-123-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [FrNmTxPdu](#page-123-1)

**Scope / Dependency** scope: local

**Parent Container** [FrNmTxPdu](#page-123-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Parameter Name** FrNmTxPduContainsData

**Type** EcucBooleanParamDef

**Parameter Name** FrNmTxPduContainsVote

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

4

<span id="page-125-3"></span>**[ECUC\_FrNm\_00011] Definition of EcucReferenceDef FrNmTxPduRef** d

by the LSduR module.

**Description** The reference to a PDU in the global PDU structure described in the AUTOSAR ECU

**[ECUC\_FrNm\_00055] Definition of EcucParamConfContainerDef FrNmUserData**

**Description** This optional container is used to configure the UserNm PDU. This container is only available if FrNmComUserDataSupport is enabled.

126 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**Parameter Name Multiplicity ECUC ID**

[FrNmTxUserDataPduId](#page-126-2) 1 [\[ECUC\\_FrNm\\_00056\]](#page-126-3) [FrNmTxUserDataPduRef](#page-126-4) 1 [\[ECUC\\_FrNm\\_00057\]](#page-126-5)

**Value Configuration Class**

c

c

**TxPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Scope / Dependency** scope: local

**Parameter Name** FrNmTxPduRef **Parent Container** [FrNmTxPdu](#page-123-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-125-0"></span>**10.4.7 FrNmUserDataTxPdu**

**Container Name** FrNmUserDataTxPdu **Parent Container** [FrNmChannelIdentifiers](#page-111-2)

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-125-2"></span>Configuration Specification. This reference is used to derive the PDU Id that is defined

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-125-1"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-126-3"></span>**[ECUC\_FrNm\_00056] Definition of EcucIntegerParamDef FrNmTxUserDataPduId**

<span id="page-126-2"></span>**Pre-compile time** X All Variants

**Description** This parameter defines the Handle ID of the NM User Data I-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Reference to the NM User Data I-PDU in the global PDU collection.

For details refer to the chapter 10.3 "Published Information" in [\[2\]](#page-14-4).

<span id="page-126-5"></span>**[ECUC\_FrNm\_00057] Definition of EcucReferenceDef FrNmTxUserDataPduRef** d

**[SWS\_FrNm\_00069]** dThe following configuration constraints are conditionally recom-

127 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-126-4"></span>withAuto = true

d

c

c

**Parameter Name** FrNmTxUserDataPduId **Parent Container** [FrNmUserDataTxPdu](#page-125-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** FrNmTxUserDataPduRef **Parent Container** [FrNmUserDataTxPdu](#page-125-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-126-0"></span>**10.5 Published parameters**

<span id="page-126-1"></span>**10.6 Configuration constraints**

mended for FlexRay NM:

• NM\_REPEAT\_MESSAGE\_TIME = 0 (conditions: (1) startup of all applications is completed as soon as the FlexRay communication is started and (2) node

• [FrNmReadySleepCnt](#page-108-0) = 0 (condition: bus communication is always shut down at the end of the NM Repetition Cycle in all nodes within the same FlexRay NM-

The following examples require FlexRay knowledge that is not described in the examples (e.g. the definition of a minislot). The FlexRay Communications System Specifi-

Assume an example network of five nodes with the respective IDs of 1, 2, 3, 4 and 5

Node 1 Node 2 Node 3 Node 4 Node 5

<span id="page-127-2"></span>**Figure 10.7: Example of five Node Network**

The FlexRay Schedule allots 5 slots in the static segment and 6 (mini)slots in the dynamic segment as shown in Figure [10.8.](#page-127-3) To keep the example simple the nodes are assigned static numerically equivalent to the node numbers, e.g., Node 1 is sending in

Frame Header Frame Payload (Data) Frame Trailer (CRC)

<span id="page-127-3"></span>**Figure 10.8: Example of Bus Schedule**

128 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

Slot 1 Slot 2 Slot 3 Slot 4 Slot 5 Minislot

Static Segment Dynamic Segment

1 2 3 4 5 6

detection is not required in the FlexRay NM-cluster)

cluster, even in presence of race conditions)

cations, V2.1 [\[7\]](#page-14-9) contain the necessary information.

<span id="page-127-1"></span>**10.7.1 Example of Bus-Schedule with NM-Vote PDUs**

static Slot 1, Node2 is sending in static slot 2 and so on.

c

<span id="page-127-0"></span>**10.7 Examples**

as shown in Figure [10.7.](#page-127-2)

Dynamic Segment

NM vote of dyn. Seg.

1

3

4

1

3

4

1

Voting Cycle

Repetition Cycle

Node 2 and 5 transmit their NM-Vote in the static segment, while the three remaining nodes 1, 3 and 4 transmit their NM-Vote in the dynamic segment as shown in Figure

NM vote of one cycle

**Figure 10.9: Example of NM-Vote in dynamic and static segment**

As three dynamic voters exist, the Voting Cycle will be 4 and is repeated, therefore, every four cycles (cycle 0-1-2-3 and 4-5-6-7 and so on). Notice that no NM-Vote will be

In this example the Repetition Cycle is set to 2, which is twice the Voting cycle. There-

This example uses the same setup as in the previous example [\(10.7.1\)](#page-127-1) - five nodes (Figure [10.7\)](#page-127-2), 5 slot in the static segment and 6 slots in the dynamic segment (Figure

129 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

transmitted in last cycle of the Voting Cycle as all nodes have already voted.

Vote of Node #

Frame Payload (Data)

5

5

5

5

5

5

5

5

5

Static Segment

NM votes of static segment

Frame Header

<span id="page-128-1"></span>Frame Trailer (CRC)

<span id="page-128-0"></span>**10.7.2 Example of Bus Schedule with NM-Data PDUs**

[10.9.](#page-128-1)

#0

Cycle

[10.8\)](#page-127-3).

2

fore every node will sent his vote twice.

2

2

2

2

2

2

2

2

#1

#2

#3

#4

#5

#6

#7

#8

1

Frame Trailer (CRC)

5

5

5

5

5

5

5

5

5

4

3 D:4

1

3

4

1

Dynamic Segment

D:2

D:3

D:1

D:5

D:2

Data Cycle

Five Node need to send their NM-Data, which leads to a Data Cycle of "8", as only 1,2,4,8,16,32 and 64 are allowed due the restriction of the FlexRay Cycle multiplexing

Figure [10.10](#page-129-0) shows that Node 1 will send its NM-Data in cycle 2, 10 and so on. Node

305

As the Data Cycle is "8", all nodes will send their NM-Data only every 8 cycles.

Static Segment

(see [\[SWS\\_FrNm\\_00195\]](#page-57-1)).

#0

Cycle

2

Frame Header

#

D:# NM-Vote of Node #

NM-Data of Node #

**Figure 10.10: Example of Bus Schedule with NM-Data**

130 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

<span id="page-129-0"></span>Frame Payload (Data)

2

2

2

2

2

2

2

2

#1

#2

#3

#4

#5

#6

#7

#8

2, 3, 4 and 5 will behave in a similar way.

<span id="page-130-0"></span>**A Not applicable requirements**

*Upstream requirements:* RS\_Nm\_00044, RS\_Nm\_00145, RS\_Nm\_00146

*Upstream requirements:* SRS\_BSW\_00168, SRS\_BSW\_00423

FrNm has no interdepencies to SW Components.c

FrNm does not share any data with other BSW.c

module description template is not part of the FrNm SWS.c

*Upstream requirements:* SRS\_BSW\_00426

*Upstream requirements:* SRS\_BSW\_00427

*Upstream requirements:* SRS\_BSW\_00336

*Upstream requirements:* SRS\_BSW\_00417

FrNm does not report any DEM errors.c

FrNm does not have any shutdown functionality.c

no requirement against FrNm SWS or only against ECUC elements.c

dThis specification item references requirements that are not applicable, because it is

dThis specification item references requirements that are not applicable, because FrNm does not implement any interrupts, is not a driver or MCAL abstraction layer

dThis specification item references requirements that are not applicable, because

dThis specification item references requirements that are not applicable, because

dThis specification item references requirements that are not applicable, because BSW

dThis specification item references requirements that are not applicable, because

dThis specification item references requirements that are not applicable, because

131 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**[SWS\_FrNm\_NA\_00000]**

**[SWS\_FrNm\_NA\_00001]**

**[SWS\_FrNm\_NA\_00002]**

**[SWS\_FrNm\_NA\_00003]**

**[SWS\_FrNm\_NA\_00004]**

**[SWS\_FrNm\_NA\_00005]**

**[SWS\_FrNm\_NA\_00006]**

or has any direct access to OS.c

*Upstream requirements:* SRS\_BSW\_00375

dThe following requirements are not applicable to this specification, because they are either general BSW requirements, which apply to all BSW modules and not only espe-

132 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement

**[SWS\_FrNm\_NA\_00007]**

*Upstream requirements:* SRS\_BSW\_00433

cially to the FrNm module or they are not applicable at all.c

<span id="page-132-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

none

**TOSAR Release R24-11**

<span id="page-132-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-132-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-132-4"></span>**B.1.3 Deleted Specification Items in R24-11**

[\[SWS\\_FrNm\\_00460\]](#page-81-6) [\[SWS\\_FrNm\\_00474\]](#page-87-2) [\[SWS\\_FrNm\\_00564\]](#page-54-2)

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-132-1"></span>**B.1 Traceable item history of this document according to AU-**

[\[SWS\\_FrNm\\_00010\]](#page-39-2) [\[SWS\\_FrNm\\_00220\]](#page-17-0) [\[SWS\\_FrNm\\_00251\]](#page-79-3) [\[SWS\\_FrNm\\_00252\]](#page-80-2) [\[SWS\\_FrNm\\_00256\]](#page-83-2) [\[SWS\\_FrNm\\_00276\]](#page-79-4) [\[SWS\\_FrNm\\_00277\]](#page-80-3) [\[SWS\\_FrNm\\_00365\]](#page-45-2)

133 of 133 Document ID 28: AUTOSAR\_CP\_SWS\_FlexRayNetworkManagement