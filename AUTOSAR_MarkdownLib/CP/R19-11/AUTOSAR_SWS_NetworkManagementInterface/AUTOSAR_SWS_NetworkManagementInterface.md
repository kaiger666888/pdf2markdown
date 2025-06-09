Management Interface

• Minor changes

architecture

Final to published

• Header File Cleanup

• Removed LinNM from the

• Removed obsolete elements

• minor corrections / clarifications /

• Add functionality for synchronizing

ComMChannels to each other in

• minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

channel A and channel B • removed dependencies of

respect to NMVariants

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

editorial changes; For details please refer to the ChangeDocumentation

added

• Multicore Distribution support (draft)

• Changed Document Status from

**Document Title** Specification of Network

**Document Change History**

— AUTOSAR CONFIDENTIAL —

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

1 of 105

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 228

• "'Coordination algorithm"' and

• Make the CarWakeup feature

• Debugging support marked as

• Corrections on the requirement

• Clarification at use of callback versus

• Rework of wakeup and abortion of

• Rework of coordination of nested

• Correct multiplicity and dependency

RemoteSleepIndication feature • Corrections on MainFunction and

• Formal correction on REQ Tags

• Removed chapter(s) on change

delay timer for Coordination

Services for Coordinator Synchonization Algorithm

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

• Merged and corrected calculation of

• Correction of parametrization and

• Moved Nm\_Passive\_Mode\_Enabled Parameter back to global container

of configuration parameter

coordinated shutdown

available

obsolete

tracing

callout

• Editorial changes

• Editorial changes

sub-busses

• Corrections on

• Editorial changes

documentation

Algorithm

• Introduction J1939Nm

coordinated shutdown

• Remove DEM usage

"'Coordinated shutdown"' redefined

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2 of 105

2013-03-15 4.1.1 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Managment

Administration

— AUTOSAR CONFIDENTIAL —

• NmMultipleChannelsEnabled

• Added Mandatory Interfaces

• move NmPassiveMode

channel configuration • Removed Nm\_ReturnType

NmCarWakup-Feature • Added support of coordinated shutdown of nested sub-busses

• Release check added

• ChannelID harmonized in

NM from specification • NM Coordinator functionality

• Legal disclaimer revised

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

provided by ComM to Chapter 8.6.1

• Enabled form global configuration to

• Fixed some min and max values of FloatPAramDef configuration

• DET Error Code for false Pointer

• Nm-State-changes in Userdata via

• Remove explicit support for OSEK

reworked (chapter 7.2 and 7.2.4) • Debugging functionality added • Link time configuration variant

removed

parameters • Added support of

added

NmIf

COM-Stack

introduced

Administration Legal disclaimer revised

Administration Initial release

— AUTOSAR CONFIDENTIAL —

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

3 of 105

Administration

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

4 of 105

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements traceability](#page-15-0) 16

[7 Functional specification](#page-35-0) 36

[7.1 Base functionality](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.2 NM Coordinator functionality](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.2.1 Applicability of the NM Coordinator functionality](#page-36-0) . . . . . . . 37 [7.2.2 Keeping coordinated busses alive](#page-37-0) . . . . . . . . . . . . . . . 38 [7.2.3 Shutdown of coordinated busses](#page-38-0) . . . . . . . . . . . . . . . . 39 [7.2.4 Coordination of nested sub-busses](#page-40-0) . . . . . . . . . . . . . . 41 [7.2.5 Calculation of shutdown timers](#page-44-0) . . . . . . . . . . . . . . . . . 45 [7.2.6 Synchronization Use Case 1 - Synchronous command](#page-44-1) . . . 45 [7.2.7 Synchronization Use Case 2 - Synchronous initiation](#page-45-0) . . . . 46 [7.2.8 Synchronization Use Case 3 - Synchronous network sleep](#page-45-1) . 46 [7.2.8.1 Examples](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . 47

[7.3 Wakeup and abortion of the coordinated shutdown](#page-48-0) . . . . . . . . . . . 49 [7.3.1 External network wakeup](#page-48-1) . . . . . . . . . . . . . . . . . . . . 49 [7.3.2 Coordinated wakeup](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . 49 [7.3.3 Abortion of the coordinated shutdown](#page-48-3) . . . . . . . . . . . . . 49 [7.4 Prerequisites of bus specific Network Management modules](#page-50-0) . . . . . . 51 [7.4.1 Prerequisites for basic functionality](#page-51-0) . . . . . . . . . . . . . . 52 [7.4.2 Prerequisites for NM Coordinator functionality](#page-52-0) . . . . . . . . 53 [7.4.3 Configuration of global parameters for bus specific networks](#page-54-0) 55

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

[5.1 Interfaces to modules](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.1 ComM, CanNm, J1939Nm, FrNm, UdpNm, generic bus spe-](#page-13-0)

[5.1.2 Error handling modules](#page-13-1) . . . . . . . . . . . . . . . . . . . . . 14 [5.1.3 BSW Scheduler](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2 File structure](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.2.1 Code file structure](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.2.2 Header file structure](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . 15

[cific NM layers and CDD](#page-13-0) . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Specific limitations of the current release](#page-10-2) . . . . . . . . . . . . . . . . . 11 [4.3 Applicability to automotive domains](#page-11-0) . . . . . . . . . . . . . . . . . . . . 12

**Table of Contents**

5 of 105

[7.5 NM\\_BUSNM\\_LOCALNM](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.6 Multicore Distribution](#page-54-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.7 Additional Functionality](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.7.1 Nm\\_CarWakeUpIndication](#page-55-1) . . . . . . . . . . . . . . . . . . . 56 [7.7.2 Nm\\_StateChangeNotification](#page-55-2) . . . . . . . . . . . . . . . . . . 56 [7.8 Error classification](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.8.1 Development Errors](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . 57 [7.8.2 Runtime Errors](#page-56-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.8.3 Transient Faults](#page-56-3) . . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.8.4 Production Errors](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . 58 [7.8.5 Extended Production Errors](#page-57-1) . . . . . . . . . . . . . . . . . . . 58 [7.9 Error detection](#page-57-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [7.10 Error notification](#page-57-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58

[8 API specification](#page-58-0) 59

[8.1 Imported types](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [8.2 Type definitions](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [8.2.1 Nm\\_ModeType](#page-58-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [8.2.2 Nm\\_StateType](#page-58-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [8.2.3 Nm\\_BusNmType](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.2.4 Nm\\_ConfigType](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.3 Function definitions](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.3.1 Standard services provided by NM Interface](#page-60-1) . . . . . . . . . 61 [8.3.1.1 Nm\\_Init](#page-60-2) . . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.3.1.2 Nm\\_PassiveStartUp](#page-61-0) . . . . . . . . . . . . . . . . . . 62 [8.3.1.3 Nm\\_NetworkRequest](#page-61-1) . . . . . . . . . . . . . . . . . 62 [8.3.1.4 Nm\\_NetworkRelease](#page-62-0) . . . . . . . . . . . . . . . . . . 63 [8.3.2 Communication control services provided by NM Interface](#page-63-0) . 64 [8.3.2.1 Nm\\_DisableCommunication](#page-63-1) . . . . . . . . . . . . . . 64 [8.3.2.2 Nm\\_EnableCommunication](#page-64-0) . . . . . . . . . . . . . . 65 [8.3.3 Extra services provided by NM Interface](#page-64-1) . . . . . . . . . . . . 65 [8.3.3.1 Nm\\_SetUserData](#page-65-0) . . . . . . . . . . . . . . . . . . . . 66 [8.3.3.2 Nm\\_GetUserData](#page-65-1) . . . . . . . . . . . . . . . . . . . 66 [8.3.3.3 Nm\\_GetPduData](#page-66-0) . . . . . . . . . . . . . . . . . . . . 67 [8.3.3.4 Nm\\_RepeatMessageRequest](#page-67-0) . . . . . . . . . . . . . 68 [8.3.3.5 Nm\\_GetNodeIdentifier](#page-68-0) . . . . . . . . . . . . . . . . . 69 [8.3.3.6 Nm\\_GetLocalNodeIdentifier](#page-68-1) . . . . . . . . . . . . . . 69 [8.3.3.7 Nm\\_CheckRemoteSleepIndication](#page-69-0) . . . . . . . . . . 70 [8.3.3.8 Nm\\_GetState](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . 71 [8.3.3.9 Nm\\_GetVersionInfo](#page-70-1) . . . . . . . . . . . . . . . . . . . 71

[8.4 Call-back notifications](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.4.1 Standard Call-back notifications](#page-71-1) . . . . . . . . . . . . . . . . 72 [8.4.1.1 Nm\\_NetworkStartIndication](#page-71-2) . . . . . . . . . . . . . . 72 [8.4.1.2 Nm\\_NetworkMode](#page-72-0) . . . . . . . . . . . . . . . . . . . 73 [8.4.1.3 Nm\\_BusSleepMode](#page-72-1) . . . . . . . . . . . . . . . . . . 73 [8.4.1.4 Nm\\_PrepareBusSleepMode](#page-73-0) . . . . . . . . . . . . . . 74

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

6 of 105

[8.4.1.5 NM\\_SynchronizeMode](#page-74-0) . . . . . . . . . . . . . . . . . 75 [8.4.1.6 Nm\\_RemoteSleepIndication](#page-74-1) . . . . . . . . . . . . . . 75 [8.4.1.7 Nm\\_RemoteSleepCancellation](#page-75-0) . . . . . . . . . . . . 76 [8.4.1.8 Nm\\_SynchronizationPoint](#page-75-1) . . . . . . . . . . . . . . . 76 [8.4.1.9 Nm\\_CoordReadyToSleepIndication](#page-76-0) . . . . . . . . . . 77 [8.4.1.10 Nm\\_CoordReadyToSleepCancellation](#page-76-1) . . . . . . . . 77 [8.4.2 Extra Call-back notifications](#page-77-0) . . . . . . . . . . . . . . . . . . 78 [8.4.2.1 Nm\\_PduRxIndication](#page-77-1) . . . . . . . . . . . . . . . . . . 78 [8.4.2.2 Nm\\_StateChangeNotification](#page-78-0) . . . . . . . . . . . . . 79 [8.4.2.3 Nm\\_RepeatMessageIndication](#page-79-0) . . . . . . . . . . . . 80 [8.4.2.4 Nm\\_TxTimeoutException](#page-79-1) . . . . . . . . . . . . . . . 80 [8.4.2.5 Nm\\_CarWakeUpIndication](#page-80-0) . . . . . . . . . . . . . . . 81

[8.5 Scheduled functions](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.5.1 Nm\\_MainFunction](#page-80-2) . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.6 Expected interfaces](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.6.1 Mandatory Interfaces](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . 82 [8.6.2 Optional Interfaces](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . 83 [8.6.3 Configurable Interfaces](#page-82-1) . . . . . . . . . . . . . . . . . . . . . 83 [8.6.3.1 NmCarWakeUpCallout](#page-82-2) . . . . . . . . . . . . . . . . . 83

[8.7 Version Check](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84

[9.1 Basic functionality](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [9.2 Seq of NM Coordinator functionality](#page-84-2) . . . . . . . . . . . . . . . . . . . . 85

[10.1 How to read this chapter](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [10.2 Configuration parameters](#page-86-2) . . . . . . . . . . . . . . . . . . . . . . . . . 87 [10.2.1 Nm](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [10.3 Global configurable parameters](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . 88 [10.3.1 NmGlobalConfig](#page-87-2) . . . . . . . . . . . . . . . . . . . . . . . . . 88 [10.3.2 NmGlobalConstants](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . 90 [10.3.3 NmGlobalProperties](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . 91 [10.3.4 NmGlobalFeatures](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . 92 [10.4 Channel configurable parameters](#page-96-0) . . . . . . . . . . . . . . . . . . . . . 97 [10.4.1 NmChannelConfig](#page-96-1) . . . . . . . . . . . . . . . . . . . . . . . . 97 [10.4.2 NmBusType](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 102 [10.4.3 NmGenericBusNmConfig](#page-102-0) . . . . . . . . . . . . . . . . . . . . 103 [10.4.4 NmStandardBusNmConfig](#page-103-0) . . . . . . . . . . . . . . . . . . . 104 [10.5 Published Information](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 104

[9 Sequence diagrams](#page-84-0) 85

[10 Configuration specification](#page-86-0) 87

[A Not applicable requirements](#page-104-0) 105

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

7 of 105

<span id="page-7-0"></span>**1 Introduction and functional overview**

**Management Interface** module.

also referred to as Basic functionality.

referred to as *NM Coordinator functionality*.

tionality and NM Coordinator functionality.

direct OSEK NM.

8 of 105

This document describes the concept, interfaces and configuration of the **Network**

The **Network Management Interface** is an adaptation layer between the AUTOSAR Communication Manager and the AUTOSAR bus specific network management modules (e.g. CAN Network Management and FlexRay Network Management). This is

Additionally, this document describes the interoperability between several networks connected to the same (coordinator) ECU that run AUTOSAR [NM](#page-8-1), where "interoperability" means that these networks can be put to sleep synchronously. This is also

Support of the *NM Coordinator functionality* is optional. A **Network Management Interface** implementation can either support only Basic functionality or both Basic func-

The **Network Management Interface** is constructed to support generic lower layer modules that follow a fixed set of requirement for bus specific NM modules. This will allow third parties to offer support for OEM specific or legacy NM protocols such as

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

CanIf CAN Interface module

<span id="page-8-1"></span>NM Network Management

**Terms: Definition:**

CC Communication controller

CanNm CAN Network Management module

ComM Communication Manager module EcuM ECU State Manager module DEM Diagnostic Event Manager module

OEM Original Equipment Manufacturer CBV Control Bit Vector in NM-message

**Abbreviation / Acronym: Description:**

sary].

9 of 105

The glossary below includes acronyms and abbreviations and terms relevant to the Network Management Interface module that are not included in the [\[1,](#page-9-3) AUTOSAR glos-

Nm Generic Network Management Interface module, this ist the abre-

Bus-Sleep Mode Network mode where all interconnected communication controllers are in the sleep mode.

<span id="page-8-6"></span><span id="page-8-3"></span>NM-Cluster Set of NM nodes coordinated with the use of the NM algorithm. NM-Coordinator A functionality of the Nm which allows coordination of network sleep for multiple NM Channels. NM-Message Packet of information exchanged for purposes of the NM algo-

NM-Timeout Timeout in the NM algorithm that initiates transition into Bus-

NM User Data Supplementary application specific piece of data that is attached

Node Identifier Node address information exchanged for purposes of the NM al-

Bus Physical communication medium to which a NM node/ecu is con-

<span id="page-8-4"></span>network Entity of all NM nodes/ecus which are connected to the same

<span id="page-8-7"></span>Coordinated shutdown Shutdown of two or more busses in a way that their shutdown is

<span id="page-8-2"></span>Coordination algorithm Initiation of coordinated shutdown in case all conditions are met.

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

Node Identifier List List of Node Identifiers recognized by the NM algorithm.

<span id="page-8-5"></span>channel Logical bus to which the NM node/ecu is connected to.

finished coinciding.

to every NM message sent on the bus.

<span id="page-8-8"></span>NM-Channel Logical channel associated with the NM-cluster

Sleep Mode.

gorithm.

nected to.

bus.

rithm.

viation used for this module throughout this specification

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-1"></span>**3.1 Input documents**

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

<span id="page-9-12"></span>[10] Guide to BSW Distribution

<span id="page-9-2"></span>**3.2 Related specification**

10 of 105

<span id="page-9-10"></span>[8] Requirements on Network Management AUTOSAR\_SRS\_NetworkManagement

<span id="page-9-11"></span>[9] Specification of Communication Manager AUTOSAR\_SWS\_COMManager

AUTOSAR\_EXP\_BSWDistributionGuide

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-9-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

General], which is also valid for the Generic Network Management Interface.

quired specification for the Generic Network Management Interface.

<span id="page-9-4"></span>[2] General Specification of Basic Software Modules

<span id="page-9-5"></span>[3] Specification of CAN Network Management AUTOSAR\_SWS\_CANNetworkManagement

<span id="page-9-7"></span>[5] Specification of UDP Network Management AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-9-6"></span>[4] Specification of FlexRay Network Management AUTOSAR\_SWS\_FlexRayNetworkManagement

<span id="page-9-8"></span>[6] Specification of Network Management for SAE J1939 AUTOSAR\_SWS\_SAEJ1939NetworkManagement

<span id="page-9-9"></span>[7] General Requirements on Basic Software Modules

<span id="page-9-3"></span>[1] Glossary

<span id="page-10-0"></span>**4 Constraints and assumptions**

1. The Generic Network Management Interface can only be applied to communication systems that support broadcast communication and 'bus-sleep mode'.

2. There is only one instance of the Generic Network Management Interface layer for all NM-Clusters. This instance manages all channels where a NM is used.

3. The Generic Network Management Interface shall only include the common

4. The Generic Network Management Interface shall only include the common

modes, definitions and return values of different bus specific NM layers.

modes, definitions and return values of different bus specific NM layers.

«module» :Nm

> «m... FrNm

<span id="page-10-3"></span>«m... FrIf

**Figure 4.1: Nm stack modules**

The following limitations reflect desired functionality that has yet not been implemented

Also; explicit support for OSEK NM has been completely removed from this specification as of AUTOSAR Release 4.0. OSEK NM can still be supported by extending the CanNm or by introducing a Complex Driver (CDD) on BusNm level as a generic BusNm. Supporting the OSEK NM through a CDD is not specified by AUTOSAR.

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

«m... CanNm «module» :ComM

> «module» UdpNm

> «module» SoAd

Figure [4.1](#page-10-3) shows a typical example of the AUTOSAR NM stack.

«mod... J1939Nm

<span id="page-10-2"></span>**4.2 Specific limitations of the current release**

• No support of a back-up coordinator ECU (fault tolerance).

or agreed upon, but might be added for future releases:

«module» CanIf

<span id="page-10-1"></span>**4.1 Limitations**

11 of 105

<span id="page-11-0"></span>**4.3 Applicability to automotive domains**

domain under limitations provided above.

12 of 105

The AUTOSAR NM Interface is generic and provides flexible configuration; it is independent of the underlying communication system and can be applied to any automotive

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-12-0"></span>**5 Dependencies to other modules**

Nm\_MainFunction Nm\_Extra\_Cbk

«optional»

«optional»

Figure [5.1](#page-12-2) shows the interfaces provided to and required from other modules in the

«module» EcuM

«optional»

«module» Nm

«realize»

«optional» «realize»

«realize»

Nm\_Init Nm Nm\_Extra

BswM\_Nm\_CarWakeUpIndication <NmCarWakeUpCallout>

«module» ComM

«mandatory»

«realize»

ComM\_Nm

«mandatory»

«realize»

Nm\_Types

«realize»

«optional»

Nm\_PrepareBusSleepMode

«realize»

«mandatory»

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

Nm\_Cbk

<BusNm>

«realize»

1..\*

UdpNm\_PassiveStartUp

«optional»

«optional»

J1939Nm\_PassiveStartUp

CanNm\_PassiveStartUp

FrNm\_PassiveStartUp

<BusNm>

«realize» «optional»

«mandatory»

<span id="page-12-2"></span>**Figure 5.1: Nm's interfaces to other modules**

— AUTOSAR CONFIDENTIAL —

«optional»

«realize»

Nm\_SynchronizationPoint

«mandatory»

<span id="page-12-1"></span>**5.1 Interfaces to modules**

«module» BswM

«optional» «realize»

Nm\_ComControl

«realize»

AUTOSAR BSW.

Nm\_SynchronizeMode

«realize»

«module» SchM

13 of 105

«configurable»

«realize»

AUTOSAR CP R19-11

«module» Det

Det\_ReportError

«optional»

«realize»

«configurable»

Com\_SendSignal

«optional»

«realize»

«module» Com

<span id="page-13-0"></span>**5.1.1 ComM, CanNm, J1939Nm, FrNm, UdpNm, generic bus specific NM layers**

The Generic Network Management Interface module (**Nm**) provides services to the Communication Manager (**ComM**) and uses services of the bus specific Network Man-

For Buses which do not need to provide Network Management Information on the bus like for example a LIN-bus the Bus-Type can be configured as "local Nm". With respect to callbacks, the **Nm** provides notification callbacks to the bus specific Network Management modules and calls the notification callbacks provided by the **ComM**.

In addition to the official AUTOSAR NM-modules above, Nm also support generic bus specific NM layers (**<BusNm>**). Any component which implements the required provided interfaces and uses the provided callback functions of Nm can be used as a bus

**Rationale:** Nm is specified to support generic bus specific NM layers by adding generic lower layer modules as Complex Drivers. As such, Nm does not explicitly use the services by the official AUTOSAR bus-NM modules (CanNm, FrNm and UdpNm), but rather the services of the generic <BusNm>. The AUTOSAR bus-NMs are then explic-

The optional CarWakeUp-Functionality needs a Complex Driver which Coordinates Ba-

Nm reports development errors to the Default Error Tracer according to

In case of the NM Coordinator functionality and depending on the configuration, the Nm will need cyclic invocation of it's main scheduling function in order to evaluate and

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

specific NM. See [section](#page-50-0) [7.4](#page-50-0) for the prerequisites for a generic bus specific NM.

itly supported since they implement the interfaces of <BusNm>.

sic Software Mode Management.

<span id="page-13-1"></span>**5.1.2 Error handling modules**

detect when timers have expired.

[\[SWS\\_Nm\\_00232\]](#page-56-4).

14 of 105

<span id="page-13-2"></span>**5.1.3 BSW Scheduler**

**and CDD**

• CAN Network Management ([\[3,](#page-9-5) **CanNm**])

• FlexRay Network Management ([\[4,](#page-9-6) **FrNm**])

• Ethernet Network Management ([\[5,](#page-9-7) **UdpNm**]).

• J1939 Network Management ([\[6,](#page-9-8) **J1939Nm**]).

agement modules:

<span id="page-14-3"></span>**[SWS\_Nm\_00247]** dThe code file structure shall not be defined within this specification completely. At this point it shall be pointed out that the code-file structure shall include

<span id="page-14-5"></span>**[SWS\_Nm\_00124]** dThe following header files shall be included by the Nm Interface

c*[\(SRS\\_BSW\\_00348,](#page-19-1) [SRS\\_BSW\\_00353,](#page-20-0) [SRS\\_BSW\\_00357,](#page-20-1) [SRS\\_BSW\\_00381,](#page-21-0)*

<span id="page-14-4"></span>**[SWS\_Nm\_00243]** dThe Nm Interface shall optionally include the header file of Default Error Tracer (depending on the pre-processor switch NmDevErrorDetect, see

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

• ComM\_Nm.h (for Communication Manager callback functions)

• BswM\_Nm.h (If the BswM is used for CarWakeup-functionalitiy)

**Note:** Platform\_Types.h (for platform specific types) and Compiler.h (for compiler specific language extensions) are indirectly included via AUTOSAR standard

c*[\(SRS\\_BSW\\_00159,](#page-16-0) [SRS\\_BSW\\_00345,](#page-19-0) [SRS\\_BSW\\_00419\)](#page-24-0)*

• Std\_Types.h (for AUTOSAR standard types )

• Det.h for service of the Default Error Tracer.

c*[\(SRS\\_BSW\\_00171,](#page-16-1) [SRS\\_BSW\\_00301,](#page-17-0) [SRS\\_BSW\\_00384\)](#page-21-1)*

*[SRS\\_BSW\\_00384,](#page-21-1) [SRS\\_BSW\\_00412\)](#page-24-1)*

<span id="page-14-0"></span>**5.2 File structure**

<span id="page-14-1"></span>**5.2.1 Code file structure**

the following files named:

<span id="page-14-2"></span>**5.2.2 Header file structure**

module:

types.

ECUC\_Nm\_00203).

15 of 105

<span id="page-15-0"></span>**6 Requirements traceability**

<span id="page-15-2"></span>**[SRS\_BSW\_00003]** All software modules

<span id="page-15-3"></span>**[SRS\_BSW\_00004]** All Basic SW Modules

<span id="page-15-4"></span>**[SRS\_BSW\_00005]** Modules of the µC

<span id="page-15-5"></span>**[SRS\_BSW\_00006]** The source code of

<span id="page-15-6"></span>**[SRS\_BSW\_00007]** All Basic SW Modules

<span id="page-15-7"></span>**[SRS\_BSW\_00009]** All Basic SW Modules

<span id="page-15-8"></span>**[SRS\_BSW\_00010]** The memory

<span id="page-15-1"></span>**[SRS\_BSW\_00101]** The Basic Software

16 of 105

**Requirement Description Satisfied by**

shall perform a pre-processor check of the versions of all imported include files

Abstraction Layer (MCAL) may not have hard coded horizontal

software modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler dependent.

written in C language shall conform to the MISRA C 2012 Standard.

shall be documented according to a common standard.

consumption of all Basic SW Modules shall be documented

Module shall be able to initialize variables and hardware in a separate initialization

<span id="page-15-9"></span>**[SRS\_BSW\_00158]** No description [\[SWS\\_Nm\\_00999\]](#page-104-1)

for a defined configuration for all supported platforms.

function

interfaces

shall provide version and identification information

to the fulfillment of these.

The following tables references the requirements specified in [\[7\]](#page-9-9) as well as [\[8\]](#page-9-10) and links

[\[SWS\\_Nm\\_00044\]](#page-70-2)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00151\]](#page-70-3)

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_Nm\\_00030\]](#page-60-3) [\[SWS\\_Nm\\_00127\]](#page-60-4) [\[SWS\\_Nm\\_00128\]](#page-61-2) [\[SWS\\_Nm\\_00129\]](#page-62-1) [\[SWS\\_Nm\\_00131\]](#page-62-2) [\[SWS\\_Nm\\_00133\]](#page-63-2) [\[SWS\\_Nm\\_00135\]](#page-64-2) [\[SWS\\_Nm\\_00137\]](#page-65-2) [\[SWS\\_Nm\\_00139\]](#page-66-1) [\[SWS\\_Nm\\_00141\]](#page-67-1) [\[SWS\\_Nm\\_00143\]](#page-67-2) [\[SWS\\_Nm\\_00145\]](#page-68-2) [\[SWS\\_Nm\\_00147\]](#page-69-1) [\[SWS\\_Nm\\_00149\]](#page-69-2)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

[\[SWS\\_Nm\\_00247\]](#page-14-3)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00243\]](#page-14-4)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

— AUTOSAR CONFIDENTIAL —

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

<span id="page-16-0"></span>**[SRS\_BSW\_00159]** All modules of the

<span id="page-16-2"></span>**[SRS\_BSW\_00160]** Configuration files of

<span id="page-16-3"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic

<span id="page-16-4"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic

<span id="page-16-5"></span>**[SRS\_BSW\_00164]** The Implementation of

<span id="page-16-6"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic

<span id="page-16-7"></span>**[SRS\_BSW\_00168]** SW components shall

<span id="page-16-8"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW

<span id="page-16-1"></span>**[SRS\_BSW\_00171]** Optional functionality

17 of 105

[\[SWS\\_Nm\\_00117\]](#page-58-5) [\[SWS\\_Nm\\_00243\]](#page-14-4)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

— AUTOSAR CONFIDENTIAL —

**Requirement Description Satisfied by**

in the system

name

Software Modules shall be identified by an unambiguous

Software Modules shall only import the necessary information

Software Modules shall only export information needed by

Software Modules shall use the following data types instead of native C data types

Software Modules shall be compiler and platform independent

naming convention

Software Modules shall not define global data in their header files, but in the C file

Software Modules shall indicate all global data with read-only purposes by explicitly assigning the const

keyword

convention

reentrant

other modules

convention

strategy that is built inside the Basic Software Modules shall be compatible with the strategy used

<span id="page-17-1"></span>**[SRS\_BSW\_00172]** The scheduling

<span id="page-17-2"></span>**[SRS\_BSW\_00300]** All AUTOSAR Basic

<span id="page-17-0"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic

<span id="page-17-3"></span>**[SRS\_BSW\_00302]** All AUTOSAR Basic

<span id="page-17-4"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic

<span id="page-17-5"></span>**[SRS\_BSW\_00305]** Data types naming

<span id="page-17-6"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic

<span id="page-17-7"></span>**[SRS\_BSW\_00307]** Global variables

<span id="page-17-8"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic

<span id="page-17-9"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic

<span id="page-17-11"></span>**[SRS\_BSW\_00312]** Shared code shall be

<span id="page-17-10"></span>**[SRS\_BSW\_00310]** API naming

18 of 105

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00233\]](#page-57-4)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00232\]](#page-56-4)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00091\]](#page-35-3)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00028\]](#page-71-3)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

— AUTOSAR CONFIDENTIAL —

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

Modules shall provide an XML file that contains the meta

or not

data

<span id="page-18-4"></span>**[SRS\_BSW\_00314]** All internal driver

<span id="page-18-5"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic

<span id="page-18-6"></span>**[SRS\_BSW\_00321]** The version numbers

<span id="page-18-2"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic

<span id="page-18-7"></span>**[SRS\_BSW\_00325]** The runtime of

<span id="page-18-1"></span>**[SRS\_BSW\_00327]** Error values naming

<span id="page-18-8"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic

<span id="page-18-0"></span>**[SRS\_BSW\_00330]** It shall be allowed to

<span id="page-18-9"></span>**[SRS\_BSW\_00331]** All Basic Software

<span id="page-18-3"></span>**[SRS\_BSW\_00333]** For each callback

<span id="page-18-10"></span>**[SRS\_BSW\_00334]** All Basic Software

19 of 105

file

rules

validity

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00232\]](#page-56-4)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00030\]](#page-60-3)

[\[SWS\\_Nm\\_00247\]](#page-14-3)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00124\]](#page-14-5)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

— AUTOSAR CONFIDENTIAL —

**Requirement Description Satisfied by**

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

<span id="page-19-4"></span>**[SRS\_BSW\_00335]** Status values naming

<span id="page-19-5"></span>**[SRS\_BSW\_00336]** Basic SW module

<span id="page-19-2"></span>**[SRS\_BSW\_00337]** Classification of

<span id="page-19-8"></span>**[SRS\_BSW\_00342]** It shall be possible to

<span id="page-19-9"></span>**[SRS\_BSW\_00343]** The unit of time for

<span id="page-19-3"></span>**[SRS\_BSW\_00344]** BSW Modules shall

<span id="page-19-0"></span>**[SRS\_BSW\_00345]** BSW Modules shall

<span id="page-19-10"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic

<span id="page-19-11"></span>**[SRS\_BSW\_00347]** A Naming seperation

<span id="page-19-1"></span>**[SRS\_BSW\_00348]** All AUTOSAR

20 of 105

files

be in place

header file

<span id="page-19-6"></span>**[SRS\_BSW\_00339]** Reporting of

<span id="page-19-7"></span>**[SRS\_BSW\_00341]** Module

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00124\]](#page-14-5)

[\[SWS\\_Nm\\_00124\]](#page-14-5)

[\[SWS\\_Nm\\_00030\]](#page-60-3)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00233\]](#page-57-4)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_Nm\\_00112\]](#page-77-2) [\[SWS\\_Nm\\_00114\]](#page-78-1) [\[SWS\\_Nm\\_00154\]](#page-71-4) [\[SWS\\_Nm\\_00156\]](#page-72-2) [\[SWS\\_Nm\\_00159\]](#page-73-1) [\[SWS\\_Nm\\_00162\]](#page-72-3) [\[SWS\\_Nm\\_00192\]](#page-74-2) [\[SWS\\_Nm\\_00193\]](#page-75-2) [\[SWS\\_Nm\\_00194\]](#page-75-3) [\[SWS\\_Nm\\_00230\]](#page-79-2) [\[SWS\\_Nm\\_00234\]](#page-79-3) [\[SWS\\_Nm\\_00250\]](#page-80-3) [\[SWS\\_Nm\\_00254\]](#page-76-2) [\[SWS\\_Nm\\_00272\]](#page-76-3)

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

standardized

header

API

keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword

Software Modules shall not return specific development error codes via the

<span id="page-20-5"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic

<span id="page-20-6"></span>**[SRS\_BSW\_00351]** Encapsulation of

<span id="page-20-0"></span>**[SRS\_BSW\_00353]** All integer type

<span id="page-20-1"></span>**[SRS\_BSW\_00357]** For success/failure of

<span id="page-20-3"></span>**[SRS\_BSW\_00358]** The return type of

<span id="page-20-4"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic

<span id="page-20-7"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic

<span id="page-20-8"></span>**[SRS\_BSW\_00361]** All mappings of not

<span id="page-20-2"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic

21 of 105

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00020\]](#page-80-4)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00232\]](#page-56-4)

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_Nm\\_00124\]](#page-14-5) [\[SWS\\_Nm\\_00243\]](#page-14-4)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Requirement Description Satisfied by**

function pointers as API parameter is forbidden for all AUTOSAR Basic Software Modules

function of each AUTOSAR Basic Software Module shall be named according the defined convention

Modules shall provide a readable module vendor identification

Modules shall report wake-up reasons

Module can return a module specific types

provide a boolean

parameters being stored in memory shall be placed into separate c-files

<span id="page-21-0"></span>**[SRS\_BSW\_00381]** No description [\[SWS\\_Nm\\_00124\]](#page-14-5)

Module specifications shall specify which other configuration files from other modules they use at least in the description

Module specifications shall specify at least in the description which other modules they

shall provide a module identifier in the header file and in the module XML description file.

type

<span id="page-21-4"></span>**[SRS\_BSW\_00371]** The passing of

<span id="page-21-3"></span>**[SRS\_BSW\_00373]** The main processing

<span id="page-21-5"></span>**[SRS\_BSW\_00374]** All Basic Software

<span id="page-21-6"></span>**[SRS\_BSW\_00375]** Basic Software

<span id="page-21-7"></span>**[SRS\_BSW\_00377]** A Basic Software

<span id="page-21-8"></span>**[SRS\_BSW\_00378]** AUTOSAR shall

<span id="page-21-10"></span>**[SRS\_BSW\_00380]** Configuration

<span id="page-21-11"></span>**[SRS\_BSW\_00383]** The Basic Software

<span id="page-21-1"></span>**[SRS\_BSW\_00384]** The Basic Software

<span id="page-21-2"></span>**[SRS\_BSW\_00385]** List possible error

22 of 105

require

notifications

<span id="page-21-9"></span>**[SRS\_BSW\_00379]** All software modules

[\[SWS\\_Nm\\_00232\]](#page-56-4) [\[SWS\\_Nm\\_00233\]](#page-57-4)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

— AUTOSAR CONFIDENTIAL —

**Requirement Description Satisfied by**

used to group configuration parameters that are defined for the same

object

names

a type

a range

parameters

shall list all configuration parameter dependencies

the module

the configuration for detecting an error

shall be unique within

Module specifications shall specify the scope of the configuration

Module specifications

Module specifications shall specify the supported

configuration classes for changing values and multiplicities for each parameter/ container

parameters in pre-compile time are

fixed before compilation starts

configuration is achieved on object code basis in the stage after compiling and before linking

<span id="page-22-0"></span>**[SRS\_BSW\_00386]** The BSW shall specify

<span id="page-22-1"></span>**[SRS\_BSW\_00388]** Containers shall be

<span id="page-22-2"></span>**[SRS\_BSW\_00389]** Containers shall have

<span id="page-22-4"></span>**[SRS\_BSW\_00392]** Parameters shall have

<span id="page-22-5"></span>**[SRS\_BSW\_00393]** Parameters shall have

<span id="page-22-6"></span>**[SRS\_BSW\_00394]** The Basic Software

<span id="page-22-7"></span>**[SRS\_BSW\_00395]** The Basic Software

<span id="page-22-10"></span>**[SRS\_BSW\_00396]** The Basic Software

<span id="page-22-8"></span>**[SRS\_BSW\_00397]** The configuration

<span id="page-22-9"></span>**[SRS\_BSW\_00398]** The link-time

23 of 105

<span id="page-22-3"></span>**[SRS\_BSW\_00390]** Parameter content

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00030\]](#page-60-3)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00044\]](#page-70-2)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

— AUTOSAR CONFIDENTIAL —

**Requirement Description Satisfied by**

be located in a

the code

separate segment and shall be loaded after

selected from multiple sets of parameters after code has been loaded and started

multiple instances of

configuration parameters shall be

provide version information

Module specifications shall specify for each parameter/container whether it supports different values or multiplicity in different configuration sets

support post-build configuration

support multiple configuration sets

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

shall provide a function to read out

Software Modules configuration parameters shall be named according to a specific naming rule

the version information of a dedicated module implementation

available

<span id="page-23-2"></span>**[SRS\_BSW\_00399]** Parameter-sets shall

<span id="page-23-3"></span>**[SRS\_BSW\_00400]** Parameter shall be

<span id="page-23-4"></span>**[SRS\_BSW\_00401]** Documentation of

<span id="page-23-5"></span>**[SRS\_BSW\_00402]** Each module shall

<span id="page-23-6"></span>**[SRS\_BSW\_00403]** The Basic Software

<span id="page-23-7"></span>**[SRS\_BSW\_00404]** BSW Modules shall

<span id="page-23-0"></span>**[SRS\_BSW\_00405]** BSW Modules shall

<span id="page-23-8"></span>**[SRS\_BSW\_00406]** A static status variable

<span id="page-23-1"></span>**[SRS\_BSW\_00407]** Each BSW module

<span id="page-23-9"></span>**[SRS\_BSW\_00408]** All AUTOSAR Basic

24 of 105

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00283\]](#page-60-5)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00247\]](#page-14-3)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_Nm\\_00030\]](#page-60-3) [\[SWS\\_Nm\\_00282\]](#page-59-2)

[\[SWS\\_Nm\\_00127\]](#page-60-4) [\[SWS\\_Nm\\_00128\]](#page-61-2) [\[SWS\\_Nm\\_00129\]](#page-62-1) [\[SWS\\_Nm\\_00131\]](#page-62-2) [\[SWS\\_Nm\\_00133\]](#page-63-2) [\[SWS\\_Nm\\_00135\]](#page-64-2) [\[SWS\\_Nm\\_00137\]](#page-65-2) [\[SWS\\_Nm\\_00139\]](#page-66-1) [\[SWS\\_Nm\\_00141\]](#page-67-1) [\[SWS\\_Nm\\_00143\]](#page-67-2) [\[SWS\\_Nm\\_00145\]](#page-68-2) [\[SWS\\_Nm\\_00147\]](#page-69-1) [\[SWS\\_Nm\\_00149\]](#page-69-2) [\[SWS\\_Nm\\_00151\]](#page-70-3)

**Requirement Description Satisfied by**

error ID symbols are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration

shall have defined

Software Modules shall apply a naming rule for enabling/ disabling the

existence of the API

<span id="page-24-1"></span>**[SRS\_BSW\_00412]** No description [\[SWS\\_Nm\\_00124\]](#page-14-5)

accessing of the instances of BSW modules shall be done

have a pointer to a configuration structure as single parameter

provided exclusively for one module shall be separated into a dedicated header file

part of the SW-C shall report error events only after the DEM is fully operational.

configuration parameter is implemented as "const" it should be placed into a separate

c-file

modules to be initialized shall be configurable

values

<span id="page-24-4"></span>**[SRS\_BSW\_00409]** All production code

<span id="page-24-5"></span>**[SRS\_BSW\_00410]** Compiler switches

<span id="page-24-6"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic

<span id="page-24-7"></span>**[SRS\_BSW\_00413]** An index-based

<span id="page-24-2"></span>**[SRS\_BSW\_00414]** Init functions shall

<span id="page-24-8"></span>**[SRS\_BSW\_00415]** Interfaces which are

<span id="page-24-3"></span>**[SRS\_BSW\_00416]** The sequence of

<span id="page-24-9"></span>**[SRS\_BSW\_00417]** Software which is not

<span id="page-24-0"></span>**[SRS\_BSW\_00419]** If a pre-compile time

25 of 105

[\[SWS\\_Nm\\_00118\]](#page-80-5) [\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00118\]](#page-80-5)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

— AUTOSAR CONFIDENTIAL —

**Requirement Description Satisfied by**

error status

information is done within the DEM

AUTOSAR interfaces shall be describable with the means of the SW-C Template

processing functions shall not be allowed to enter a wait state

description template shall provide means to model the defined trigger conditions of schedulable objects

ensure data

defined and documented in the BSW module description template

state if its main processing function(s) has to be executed in a specific order or

sequence

restricted

path

separate main processing functions for read/receive and write/transmit data

functions are only allowed to be called from task bodies provided by the BSW

Scheduler

consistency of data which is shared between BSW modules

<span id="page-25-2"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of

<span id="page-25-3"></span>**[SRS\_BSW\_00423]** BSW modules with

<span id="page-25-0"></span>**[SRS\_BSW\_00424]** BSW module main

<span id="page-25-1"></span>**[SRS\_BSW\_00425]** The BSW module

<span id="page-25-4"></span>**[SRS\_BSW\_00426]** BSW Modules shall

<span id="page-25-5"></span>**[SRS\_BSW\_00427]** ISR functions shall be

<span id="page-25-6"></span>**[SRS\_BSW\_00428]** A BSW module shall

<span id="page-25-7"></span>**[SRS\_BSW\_00429]** Access to OS is

<span id="page-25-9"></span>**[SRS\_BSW\_00433]** Main processing

26 of 105

<span id="page-25-8"></span>**[SRS\_BSW\_00432]** Modules should have

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00121\]](#page-80-6)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

— AUTOSAR CONFIDENTIAL —

**Requirement Description Satisfied by**

shall provide the possibility to define RAM segments which are not to be initialized

during startup

structure

shall be defined in a

to handle interrupts

type, macro and

file structure of BSW

Implementing Autosar

contain requirements from Other Modules

un-initialized module

shall be protected if concurrent access to these registers occur

runtime errors

be harmonized

interface without a parameter of category DATA\_REFERENCE shall be available.

shall return immediately

used by Autosar Application Software shall return a Std\_ ReturnType

invocation by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call

<span id="page-26-1"></span>**[SRS\_BSW\_00437]** Memory mapping

<span id="page-26-2"></span>**[SRS\_BSW\_00438]** Configuration data

<span id="page-26-3"></span>**[SRS\_BSW\_00439]** Enable BSW modules

<span id="page-26-4"></span>**[SRS\_BSW\_00440]** The callback function

API

function

Modules

Service

<span id="page-26-5"></span>**[SRS\_BSW\_00441]** Naming convention for

<span id="page-26-6"></span>**[SRS\_BSW\_00447]** Standardizing Include

<span id="page-26-7"></span>**[SRS\_BSW\_00448]** Module SWS shall not

<span id="page-26-8"></span>**[SRS\_BSW\_00449]** BSW Service APIs

<span id="page-26-0"></span>**[SRS\_BSW\_00450]** A Main function of a

<span id="page-26-9"></span>**[SRS\_BSW\_00451]** Hardware registers

<span id="page-26-10"></span>**[SRS\_BSW\_00452]** Classification of

<span id="page-26-12"></span>**[SRS\_BSW\_00454]** An alternative

27 of 105

<span id="page-26-11"></span>**[SRS\_BSW\_00453]** BSW Modules shall

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_Nm\\_00484\]](#page-54-3) [\[SWS\\_Nm\\_00485\]](#page-55-3) [\[SWS\\_Nm\\_00486\]](#page-55-4) [\[SWS\\_Nm\\_00999\]](#page-104-1)

**Requirement Description Satisfied by**

Modules

SW

defined in order to harmonize BSW

Application software components shall be invoked by the Basis

production errors

concurrently execute a service offered by a BSW module in different partitions

<span id="page-27-4"></span>**[SRS\_BSW\_00460]** Reentrancy Levels [\[SWS\\_Nm\\_00999\]](#page-104-1)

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

detection

number

generic modules shall satisfy all interfaces requested by the generic module

<span id="page-27-1"></span>**[SRS\_BSW\_00456]** A Header file shall be

<span id="page-27-2"></span>**[SRS\_BSW\_00457]** Callback functions of

<span id="page-27-3"></span>**[SRS\_BSW\_00458]** Classification of

<span id="page-27-0"></span>**[SRS\_BSW\_00459]** It shall be possible to

<span id="page-27-5"></span>**[SRS\_BSW\_00461]** Modules called by

<span id="page-27-6"></span>**[SRS\_BSW\_00462]** All Standardized

<span id="page-27-7"></span>**[SRS\_BSW\_00463]** Naming convention of

<span id="page-27-8"></span>**[SRS\_BSW\_00464]** File names shall be

<span id="page-27-9"></span>**[SRS\_BSW\_00465]** It shall not be allowed

<span id="page-27-10"></span>**[SRS\_BSW\_00466]** Classification of

<span id="page-27-11"></span>**[SRS\_BSW\_00467]** The init / deinit

<span id="page-27-12"></span>**[SRS\_BSW\_00469]** Fault detection and

<span id="page-27-13"></span>**[SRS\_BSW\_00470]** Execution frequency

28 of 105

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00292\]](#page-36-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00044\]](#page-70-2)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00051\]](#page-36-2) [\[SWS\\_Nm\\_00172\]](#page-38-1) [\[SWS\\_Nm\\_00274\]](#page-58-6) [\[SWS\\_Nm\\_00276\]](#page-59-3)

[\[SWS\\_Nm\\_00167\]](#page-36-3) [\[SWS\\_Nm\\_00168\]](#page-36-4)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Requirement Description Satisfied by**

dead-locks on detection of

production errors - the ability to heal from previously detected production errors

production errors with the same root cause.

request from external

shall follow a naming

set selection errors shall follow a naming

Informationfunction shall follow a naming

bus traffic with NM not being initialized

applicable to different

services to coordinate

independently of each

— AUTOSAR CONFIDENTIAL —

shutdown of NM-clusters

other

transient faults

interfaces of AUTOSAR BSW modules shall be specified in C90

functions

devices

rule

rule

rule

types of communication systems which are in the scope of Autosar and support a bus sleep mode.

<span id="page-28-5"></span>**[SRS\_BSW\_00471]** Do not cause

<span id="page-28-6"></span>**[SRS\_BSW\_00472]** Avoid detection of two

<span id="page-28-7"></span>**[SRS\_BSW\_00473]** Classification of

<span id="page-28-8"></span>**[SRS\_BSW\_00477]** The functional

<span id="page-28-0"></span>**[SRS\_BSW\_00478]** Timing limits of main

<span id="page-28-9"></span>**[SRS\_BSW\_00479]** Interfaces for handling

<span id="page-28-10"></span>**[SRS\_BSW\_00480]** NullPointer Errors

<span id="page-28-11"></span>**[SRS\_BSW\_00481]** Invalid configuration

<span id="page-28-4"></span>**[SRS\_Nm\_00043]** NM shall not prohibit

<span id="page-28-1"></span>**[SRS\_Nm\_00044]** The NM shall be

<span id="page-28-2"></span>**[SRS\_Nm\_00045]** NM has to provide

29 of 105

<span id="page-28-3"></span>**[SRS\_BSW\_00482]** Get Version

[\[SWS\\_Nm\\_00031\]](#page-61-3) [\[SWS\\_Nm\\_00032\]](#page-61-4)

[\[SWS\\_Nm\\_00032\]](#page-61-4) [\[SWS\\_Nm\\_00034\]](#page-64-3)

[\[SWS\\_Nm\\_00043\]](#page-70-4) [\[SWS\\_Nm\\_00114\]](#page-78-1)

[\[SWS\\_Nm\\_00031\]](#page-61-3) [\[SWS\\_Nm\\_00032\]](#page-61-4) [\[SWS\\_Nm\\_00046\]](#page-62-3) [\[SWS\\_Nm\\_00156\]](#page-72-2) [\[SWS\\_Nm\\_00158\]](#page-72-4) [\[SWS\\_Nm\\_00159\]](#page-73-1) [\[SWS\\_Nm\\_00161\]](#page-73-2) [\[SWS\\_Nm\\_00162\]](#page-72-3) [\[SWS\\_Nm\\_00163\]](#page-73-3) [\[SWS\\_Nm\\_00249\]](#page-55-5)

[\[SWS\\_Nm\\_00192\]](#page-74-2) [\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00171\]](#page-38-2)

[\[SWS\\_Nm\\_00046\]](#page-62-3)

[\[SWS\\_Nm\\_00275\]](#page-58-7)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

— AUTOSAR CONFIDENTIAL —

**Requirement Description Satisfied by**

in Time.

trigger the startup of all Nodes at any Point

service to request to keep the bus awake and a service to cancel this request.

communication controller into sleep mode if there is no bus communication

the current state of

application when NM state changes occur.

signal to the application that all other ECUs are ready

is or become bus unavailable shall have

deterministic time from the point where all nodes agree to go to bus sleep to the point where bus is switched off.

communication system error handling for errors that have impact on the NM

an upper limit for the bus load generated by

behavior.

NM itself.

by NM shall be predictable.

a deterministic Behavior

to sleep.

<span id="page-29-3"></span>**[SRS\_Nm\_00046]** It shall be possible to

<span id="page-29-0"></span>**[SRS\_Nm\_00047]** NM shall provide a

<span id="page-29-4"></span>**[SRS\_Nm\_00048]** NM shall put the

<span id="page-29-2"></span>**[SRS\_Nm\_00050]** The NM shall provide

<span id="page-29-5"></span>**[SRS\_Nm\_00052]** The NM interface shall

<span id="page-29-6"></span>**[SRS\_Nm\_00053]** NM on a node which

<span id="page-29-7"></span>**[SRS\_Nm\_00054]** There shall be a

<span id="page-29-8"></span>**[SRS\_Nm\_00137]** NM shall perform

<span id="page-29-9"></span>**[SRS\_Nm\_00142]** NM shall guarantee

<span id="page-29-10"></span>**[SRS\_Nm\_00143]** The bus load caused

30 of 105

<span id="page-29-1"></span>**[SRS\_Nm\_00051]** NM shall inform

NM

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00284\]](#page-39-1)

[\[SWS\\_Nm\\_00290\]](#page-69-3)

[\[SWS\\_Nm\\_00031\]](#page-61-3)

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_Nm\\_00175\]](#page-39-0) [\[SWS\\_Nm\\_00281\]](#page-43-0)

[\[SWS\\_Nm\\_00055\]](#page-36-5) [\[SWS\\_Nm\\_00130\]](#page-62-4) [\[SWS\\_Nm\\_00132\]](#page-62-5) [\[SWS\\_Nm\\_00134\]](#page-63-3) [\[SWS\\_Nm\\_00136\]](#page-64-4) [\[SWS\\_Nm\\_00138\]](#page-65-3) [\[SWS\\_Nm\\_00140\]](#page-66-2) [\[SWS\\_Nm\\_00150\]](#page-70-5) [\[SWS\\_Nm\\_00164\]](#page-78-2) [\[SWS\\_Nm\\_00165\]](#page-78-3) [\[SWS\\_Nm\\_00166\]](#page-82-3) [\[SWS\\_Nm\\_00241\]](#page-65-4) [\[SWS\\_Nm\\_00251\]](#page-80-7) [\[SWS\\_Nm\\_00255\]](#page-76-4) [\[SWS\\_Nm\\_00273\]](#page-77-3) [\[SWS\\_Nm\\_00277\]](#page-74-3) [\[SWS\\_Nm\\_00278\]](#page-75-4) [\[SWS\\_Nm\\_00279\]](#page-81-2) [\[SWS\\_Nm\\_00286\]](#page-63-4) [\[SWS\\_Nm\\_00287\]](#page-64-5) [\[SWS\\_Nm\\_00288\]](#page-65-5) [\[SWS\\_Nm\\_00289\]](#page-67-3)

[\[SWS\\_Nm\\_00038\]](#page-67-4) [\[SWS\\_Nm\\_00230\]](#page-79-2)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Requirement Description Satisfied by**

ECUs

communication clusters of up to 64

configured node, NM shall tolerate a loss of a predefined number of NM messages

a time jitter of NM messages in one or

shall be processor independent.

implementation shall be split-up into a communication system independent and communication system dependent

more ECUs

<span id="page-30-4"></span>**[SRS\_Nm\_00144]** NM shall support

<span id="page-30-5"></span>**[SRS\_Nm\_00145]** On a properly

<span id="page-30-6"></span>**[SRS\_Nm\_00146]** The NM shall tolerate

<span id="page-30-7"></span>**[SRS\_Nm\_00147]** The NM algorithm

<span id="page-30-8"></span>**[SRS\_Nm\_00148]** The specification and

parts

be configurable.

Management shall be statically configurable at pre-compile time

the Network

Management algorithm shall allow any node to integrate into an already running NM cluster

Management shall optionally provide a possibility to detect present nodes

<span id="page-30-1"></span>**[SRS\_Nm\_00149]** The timing of NM shall

<span id="page-30-0"></span>**[SRS\_Nm\_00150]** Specific functions of

<span id="page-30-2"></span>**[SRS\_Nm\_00151]** The Network

<span id="page-30-3"></span>**[SRS\_Nm\_00153]** The Network

31 of 105

[\[SWS\\_Nm\\_00006\]](#page-35-4) [\[SWS\\_Nm\\_00012\]](#page-35-5)

[\[SWS\\_Nm\\_00035\]](#page-65-6) [\[SWS\\_Nm\\_00250\]](#page-80-3) [\[SWS\\_Nm\\_00252\]](#page-55-6) [\[SWS\\_Nm\\_00285\]](#page-55-7)

[\[SWS\\_Nm\\_00036\]](#page-65-7) [\[SWS\\_Nm\\_00291\]](#page-82-4)

[\[SWS\\_Nm\\_00193\]](#page-75-2) [\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00168\]](#page-36-4) [\[SWS\\_Nm\\_00228\]](#page-37-1)

[\[SWS\\_Nm\\_00033\]](#page-63-5) [\[SWS\\_Nm\\_00034\]](#page-64-3)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

[\[SWS\\_Nm\\_00276\]](#page-59-3)

[\[SWS\\_Nm\\_00039\]](#page-68-3)

[\[SWS\\_Nm\\_00037\]](#page-66-3)

[\[SWS\\_Nm\\_00040\]](#page-68-4)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

**Requirement Description Satisfied by**

from the

user data

data

<span id="page-31-5"></span>**[SRS\_Nm\_02506]** The NM API shall give

<span id="page-31-7"></span>**[SRS\_Nm\_02508]** Every node shall have

<span id="page-31-8"></span>**[SRS\_Nm\_02509]** The NM interface shall

<span id="page-31-9"></span>**[SRS\_Nm\_02510]** For CAN NM it shall

<span id="page-31-1"></span>**[SRS\_Nm\_02511]** It shall be possible to

<span id="page-31-3"></span>**[SRS\_Nm\_02512]** The NM shall give the

32 of 105

Management API shall be independent

communication bus

optionally give the possibility to send

optionally give the possibility to get user

optionally set the local node identifier to the NM-message

the possibility to read the source node identifier of the sender

associated with it a node identifier that is

unique in the NM-cluster

signal to the application that at least one other ECUs is not ready to sleep

anymore.

be optionally possible to immediately transmit the confirmation

configure the Network Management of a node in Cluster Shutdown

possibility to enable or disable the network management related communication configured for an active NM node

— AUTOSAR CONFIDENTIAL —

<span id="page-31-0"></span>**[SRS\_Nm\_00154]** The Network

<span id="page-31-2"></span>**[SRS\_Nm\_02503]** The NM API shall

<span id="page-31-4"></span>**[SRS\_Nm\_02504]** The NM API shall

<span id="page-31-6"></span>**[SRS\_Nm\_02505]** The NM shall

[\[SWS\\_Nm\\_00006\]](#page-35-4) [\[SWS\\_Nm\\_00012\]](#page-35-5) [\[SWS\\_Nm\\_00031\]](#page-61-3) [\[SWS\\_Nm\\_00032\]](#page-61-4) [\[SWS\\_Nm\\_00033\]](#page-63-5) [\[SWS\\_Nm\\_00042\]](#page-69-4) [\[SWS\\_Nm\\_00154\]](#page-71-4) [\[SWS\\_Nm\\_00155\]](#page-72-5)

[\[SWS\\_Nm\\_00001\]](#page-36-6) [\[SWS\\_Nm\\_00002\]](#page-37-2) [\[SWS\\_Nm\\_00003\]](#page-37-3) [\[SWS\\_Nm\\_00168\]](#page-36-4)

[\[SWS\\_Nm\\_00051\]](#page-36-2) [\[SWS\\_Nm\\_00119\]](#page-81-3) [\[SWS\\_Nm\\_00166\]](#page-82-3) [\[SWS\\_Nm\\_00276\]](#page-59-3)

[\[SWS\\_Nm\\_00169\]](#page-36-7) [\[SWS\\_Nm\\_00171\]](#page-38-2) [\[SWS\\_Nm\\_00174\]](#page-39-3) [\[SWS\\_Nm\\_00175\]](#page-39-0) [\[SWS\\_Nm\\_00176\]](#page-39-4) [\[SWS\\_Nm\\_00177\]](#page-40-1) [\[SWS\\_Nm\\_00194\]](#page-75-3) [\[SWS\\_Nm\\_00284\]](#page-39-1)

[\[SWS\\_Nm\\_00173\]](#page-39-2)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

— AUTOSAR CONFIDENTIAL —

**Requirement Description Satisfied by**

mode.

Clusters

functionality which enables upper layers to control the sleep

group networks into NM Coordination

generic possibility to run other NMs than the AUTOSAR-NMs

functionality including Bus synchronization

instances shall support the NM Coordinator

on demand

support Partial Networking on CAN, FlexRay and Ethernet

able to distinguish between NM Messages

Vector shall contain a PNI (Partial Network Information) bit.

evaluate the PNI bit in the NM message

calculate the status of the external partial network requests ERA

communicate EIRA and ERA requests to the upper layers using

virtual PDUs

the PNI bit for requesting Partial Network functionality

calculate the combined partial network request status EIRA

<span id="page-32-0"></span>**[SRS\_Nm\_02513]** NM shall provide

<span id="page-32-1"></span>**[SRS\_Nm\_02514]** It shall be possible to

<span id="page-32-2"></span>**[SRS\_Nm\_02515]** NM shall offer a

<span id="page-32-3"></span>**[SRS\_Nm\_02516]** All AUTOSAR NM

<span id="page-32-4"></span>**[SRS\_Nm\_02517]** <Bus>Nm shall

<span id="page-32-5"></span>**[SRS\_Nm\_02518]** <Bus>Nm shall be

<span id="page-32-6"></span>**[SRS\_Nm\_02519]** The NM Control Bit

<span id="page-32-7"></span>**[SRS\_Nm\_02520]** <Bus>Nm shall

<span id="page-32-9"></span>**[SRS\_Nm\_02522]** <Bus>Nm shall

<span id="page-32-10"></span>**[SRS\_Nm\_02523]** <Bus>Nm shall

<span id="page-32-11"></span>**[SRS\_Nm\_02524]** <Bus>Nm shall

33 of 105

<span id="page-32-8"></span>**[SRS\_Nm\_02521]** <Bus>Nm shall set

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

[\[SWS\\_Nm\\_00999\]](#page-104-1)

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_Nm\\_00254\]](#page-76-2) [\[SWS\\_Nm\\_00256\]](#page-36-8) [\[SWS\\_Nm\\_00257\]](#page-41-0) [\[SWS\\_Nm\\_00259\]](#page-42-0) [\[SWS\\_Nm\\_00261\]](#page-42-1) [\[SWS\\_Nm\\_00262\]](#page-43-1) [\[SWS\\_Nm\\_00267\]](#page-43-2) [\[SWS\\_Nm\\_00271\]](#page-42-2) [\[SWS\\_Nm\\_00272\]](#page-76-3) [\[SWS\\_Nm\\_00280\]](#page-41-1)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Requirement Description Satisfied by**

channel-specific configuration for ERA

support a global configuration for EIRA over all channels

implement a filter algorithm dropping all NM messages that are not relevant for the

a service which allows for spontaneous sending of NM messages.

used, the ECU shall secure that the first message on the bus is the wakeup frame.

channel-specific TX

possibility to initiate clear and check wake-up flags in the

communication is requested, CanSm shall enable pass mode on the CanIf TX

the possibility to initiate clear and check wake-up flags in the transceiver

a validPN shutdown

Nested Sub-Buses

sequence

support

ECU

<span id="page-33-4"></span>**[SRS\_Nm\_02528]** CanNm shall provide

<span id="page-33-5"></span>**[SRS\_Nm\_02529]** If partial networking is

<span id="page-33-6"></span>**[SRS\_Nm\_02530]** CanIf shall provide an

<span id="page-33-7"></span>**[SRS\_Nm\_02531]** CanIf shall provide the

<span id="page-33-8"></span>**[SRS\_Nm\_02532]** When full

optional

transceiver

filter

filter

<span id="page-33-9"></span>**[SRS\_Nm\_02533]** CanSm shall provide

<span id="page-33-10"></span>**[SRS\_Nm\_02534]** CanSm shall support

<span id="page-33-0"></span>**[SRS\_Nm\_02535]** NM coordination on

34 of 105

<span id="page-33-1"></span>**[SRS\_Nm\_02525]** <Bus>Nm shall

<span id="page-33-2"></span>**[SRS\_Nm\_02526]** <Bus>Nm shall

<span id="page-33-3"></span>**[SRS\_Nm\_02527]** CanNm shall

[\[SWS\\_Nm\\_00031\]](#page-61-3) [\[SWS\\_Nm\\_00119\]](#page-81-3)

[\[SWS\\_Nm\\_00181\]](#page-49-0) [\[SWS\\_Nm\\_00182\]](#page-49-1) [\[SWS\\_Nm\\_00183\]](#page-49-2) [\[SWS\\_Nm\\_00185\]](#page-49-3) [\[SWS\\_Nm\\_00235\]](#page-50-1) [\[SWS\\_Nm\\_00236\]](#page-50-2)

[\[SWS\\_Nm\\_00245\]](#page-48-4)

[\[SWS\\_Nm\\_00267\]](#page-43-2)

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Requirement Description Satisfied by**

interface which triggers the transition to the Network Mode without keeping the network awake

shall be able to abort the coordinated shutdown

<span id="page-34-1"></span>**[SRS\_Nm\_02536]** NM shall provide an

<span id="page-34-0"></span>**[SRS\_Nm\_02537]** The NM Coordinator

35 of 105

<span id="page-35-0"></span>**7 Functional specification**

ules, AUTOSAR NM on an ECU.

down one ore more busses.

<span id="page-35-1"></span>**7.1 Base functionality**

by the Nm is bus independent.

partly using macros.c*[\(SRS\\_BSW\\_00330\)](#page-18-0)*

<span id="page-35-2"></span>**7.2 NM Coordinator functionality**

of the busses that the ECU is connected to.

achieve different levels of synchronization of the shutdown.

module (ComM).

36 of 105

The NM Interface functionality consists of two parts:

• The *Base functionality* necessary to run, together with the bus specific NM mod-

• The *NM Coordinator functionality* used by gateway ECUs to synchronously shut

The Generic Network Management Interface module (Nm) shall act as a busindependent adaptation layer between the bus-specific Network Management modules (such as CanNm, J1939Nm, FrNm and UdpNm) and the Communication Manager

**Note:** The Nm does not provide interface functions beyond those specified in this document. The Nm will provide an interface to the ComM, that does not contain specific knowledge about the type of the underlying busses, and that nevertheless is sufficient to accomplish the necessary network management functions. The algorithm handled

**Note:** It is also required that other service layer modules access network management functions exclusively via Nm and that no bypasses to bus specific NM functions exist

<span id="page-35-4"></span>**[SWS\_Nm\_00006]** dThe Nm shall convert generic function calls from the ComM to bus specific functions of the bus specific NM layer.c*[\(SRS\\_Nm\\_00154,](#page-31-0) [SRS\\_Nm\\_02513\)](#page-32-0)*

<span id="page-35-5"></span>**[SWS\_Nm\_00012]** dThe Nm shall convert callback functions called by the bus specific NM layers to generic callbacks to the ComM.c*[\(SRS\\_Nm\\_00154,](#page-31-0) [SRS\\_Nm\\_02513\)](#page-32-0)*

<span id="page-35-3"></span>**[SWS\_Nm\_00091]** dThe Base functionality of Nm may be implemented completely or

*NM Coordinator functionality* is a functionality of **Nm** that uses a [coordination al](#page-8-2)[gorithm](#page-8-2) to coordinate the shutdown of [NM](#page-8-1) on all, or one or more independent subsets

Dependent on configuration, the [coordination algorithm](#page-8-2) can be configured to

An ECU using an [NM](#page-8-1) that actively performs the *NM Coordinator functionality* is commonly referred to as an [NM Coordinator](#page-8-3). However, in this specification this term is

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

synonymous with the *NM Coordinator functionality* when used in requirements.

**Note:** Consider that certain bus types have different nomenclature on the terms [Net-](#page-8-4)

**[SWS\_Nm\_00292]** dIf the *NM Coordinator functionality* is configured, the configuration parameter [NmCycletimeMainFunction](#page-90-1) shall be configured with the cycle time of the rate at which two successive calls to the **Nm**'s main function (see [\[SWS\\_Nm\\_00118\]](#page-80-5))

**Note:** The [NM Coordinator](#page-8-3) may use this to calculate the timeout status of internal

<span id="page-36-6"></span>**[SWS\_Nm\_00001]** dThe [coordination algorithm](#page-8-2) shall be able to handle a topology where several coordinated busses are connected to one [NM Coordinator](#page-8-3).c

**[SWS\_Nm\_00256]** dThe [NM-Coordinator](#page-8-3) shall support two or more NM-

<span id="page-36-2"></span>**[SWS\_Nm\_00051]** dThe [NM Coordinator](#page-8-3) shall be able to coordinate busses running the official AUTOSAR bus specific NMs as well as all other generic bus [NM](#page-8-1)s implementing the required functionality, callbacks and interfaces.c*[\(SRS\\_Nm\\_00044,](#page-28-1)*

**Note:** The required functionality, callbacks and interfaces are specified in [subsection](#page-52-0) [7.4.2.](#page-52-0) Coordinator Support for **J1939Nm** is not needed as the **J1939Nm** does not

**[SWS\_Nm\_00055]** dThe NM Interface configuration shall provide the parameter [Nm-](#page-93-0)[CoordinatorSupportEnabled](#page-93-0) to define if the support of the *NM Coordinator func-*

<span id="page-36-3"></span>**[SWS\_Nm\_00167]** dIt shall be possible to configure multiple NM coordination clusters

<span id="page-36-4"></span>**[SWS\_Nm\_00168]** dEach bus shall belong to zero or one NM coordination cluster.c

**Rationale:** The configuration parameter [NmCoordClusterIndex](#page-98-0) is used for specifying to which coordination cluster a bus belongs. If this parameter is undefined for a

**[SWS\_Nm\_00169]** dShutdown shall only be coordinated on the presently awake networks of a coordination cluster. Networks that are already in "bus-sleep mode" shall

**Rationale:** The [NM Coordinator](#page-8-3) does not require all busses in a coordination cluster to be awake, working with subsets of the coordination cluster resp. partial networks, to perform [coordinated shutdown](#page-8-7). It always monitors the shutdown initiation con-

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-36-7"></span>channel, the corresponding bus does not belong to an NM coordination cluster.

Coordinators connected to the same [NM Cluster](#page-8-6).c*[\(SRS\\_Nm\\_02535\)](#page-33-0)*

<span id="page-36-0"></span>**7.2.1 Applicability of the NM Coordinator functionality**

<span id="page-36-1"></span>[work](#page-8-4), [Channel](#page-8-5), Cluster.

timers.

<span id="page-36-8"></span>*[\(SRS\\_Nm\\_02514\)](#page-32-1)*

*[SRS\\_Nm\\_02515\)](#page-32-2)*

37 of 105

<span id="page-36-5"></span>support shutdown handling.

*tionality* is present or not.c*[\(SRS\\_Nm\\_00150\)](#page-30-0)*

that shall be coordinated independently.c*[\(SRS\\_Nm\\_00045\)](#page-28-2)*

*[\(SRS\\_Nm\\_00045,](#page-28-2) [SRS\\_Nm\\_02511,](#page-31-1) [SRS\\_Nm\\_02514\)](#page-32-1)*

still be monitored but not coordinated.c*[\(SRS\\_Nm\\_02516\)](#page-32-3)*

are made.c*[\(SRS\\_BSW\\_00478\)](#page-28-0)*

ditions and when these are met, it performs a coordinated shutdown of all the presently

**Note:** It is outside the scope of the **Nm** to provide synchronized wakeup for coordinated busses. It is up to the application (-> vehicle mode management) to wake up the

<span id="page-37-2"></span>**[SWS\_Nm\_00002]** dAs long as the node implementing the [NM Coordinator](#page-8-3) is not ready to go to sleep on at least one of the busses in a coordination cluster (i.e. that it has actively requested the network), the [NM Coordinator](#page-8-3) shall ensure that the network is requested on all currently active busses in that coordination cluster.c*[\(SRS\\_-](#page-32-1)*

<span id="page-37-3"></span>**[SWS\_Nm\_00003]** dAs long as at least one bus in the coordination cluster is not ready to sleep (i.e. because another node than the [NM Coordinator](#page-8-3) is requesting that bus), the [NM Coordinator](#page-8-3) shall still ensure that the network is requested on all currently active busses in that coordination cluster even if the local ECU itself is ready to go to

**Rationale:** The **bus specific NM**s will indicate to **Nm** if the bus is ready to go to sleep or not by calling the callbacks [Nm\\_RemoteSleepIndication](#page-74-4) and [Nm\\_Re](#page-75-5)[moteSleepCancellation](#page-75-5). The local ECU will indicate if it is ready to go to sleep or not on a network using the API functions [Nm\\_NetworkRelease](#page-62-6) and [Nm\\_NetworkRe-](#page-61-5)

**Rationale:** The **Nm** requests the network on a bus by calling the bus specific NM

Since all AUTOSAR bus specific [NM](#page-8-1)s are built on the principle that one AUTOSAR node can keep the bus alive as long as it keeps the network requested, the [NM](#page-8-3) [Coordinator](#page-8-3) will keep all busses of the coordination cluster awake by requesting

The two requirements [\[SWS\\_Nm\\_00002\]](#page-37-2) and [\[SWS\\_Nm\\_00003\]](#page-37-3) above can be summarized as follows: as long as at least one node (including the node implementing the [NM Coordinator](#page-8-3)) keeps any of the busses in the coordination cluster awake, the [NM](#page-8-3)

**[SWS\_Nm\_00228]** dIf a bus of a coordination cluster has the parameter [NmChannel-](#page-97-0)[SleepMaster](#page-97-0) set to TRUE, the [NM Coordinator](#page-8-3) shall consider that bus ready to sleep at all times and shall not await an invocation of [Nm\\_RemoteSleepIndication](#page-74-4)

**Rationale:** This property shall be set for all **bus specific NM**s where the sleep of the bus can be absolutely decided by the local node only and that no other nodes of that bus can oppose that decision. An example of such a network is LIN where the local

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-37-1"></span>[Coordinator](#page-8-3) shall keep all busses of that coordination cluster awake.

from that bus before starting shutdown of that network.c*[\(SRS\\_Nm\\_02511\)](#page-31-1)*

sleep on all busses of that coordination cluster.c*[\(SRS\\_Nm\\_02514\)](#page-32-1)*

awake buses in the coordination cluster.

<span id="page-37-0"></span>**7.2.2 Keeping coordinated busses alive**

function <BusNm>\_NetworkRequest.

the network for the **bus specific NM**s.

*[Nm\\_02514\)](#page-32-1)*

[quest](#page-61-5).

38 of 105

required resp. all channels if one channel wake up occurs.

AUTOSAR ECU will always be the LIN bus master and can always solely decide when

The level of synchronization achievable is dependent on the configuration. See [sub](#page-44-0)[section](#page-44-0) [7.2.5,](#page-44-0) [Figure](#page-38-3) [7.1](#page-38-3) shows an overview of the [coordination algorithm](#page-8-2). As described in Section 7.2.1, the [coordination algorithm](#page-8-2) and [coordinated](#page-8-7)

Coordinated shutdown

start all shutdown delay timers

all timers expired?

No

Yes

**Figure 7.1: Overview of the coordination algorithm with the coordinated shutdown as**

**Note:** There is no limitation where the actions performed by the [coordination al-](#page-8-2)

This can be done either by the Nm main function ( NmMainFunction ) or module

**[SWS\_Nm\_00171]** dWhen all networks of a coordination cluster are either ready to go to sleep or already in "bus-sleep mode" the [NM Coordinator](#page-8-3) shall start the [coordinated shutdown](#page-8-7) on all awake networks. The [NM Coordinator](#page-8-3) shall evaluate continuously if the [coordinated shutdown](#page-8-7) can be started.c*[\(SRS\\_Nm\\_00047,](#page-29-0)*

**Rationale:** Evaluation of shutdown conditions can be also done in other API calls then the main function. The evaluation can be segmented then to check only the specific conditions affected by the API calls there, hence it is not necessary to re-evaluate all

**[SWS\_Nm\_00172]** dIf the configuration parameter [NmSynchronizingNetwork](#page-99-0) is TRUE for any of the busses in a coordination cluster, the coordination shutdown shall be delayed until a network that is configured as synchronizing network for this coordination

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-38-1"></span>conditions in every main processing period and every API call.

cluster invoked [Nm\\_SynchronizationPoint](#page-75-6).c*[\(SRS\\_Nm\\_00044\)](#page-28-1)*

[shutdown](#page-8-7) shall be applied independently per NM coordination cluster.

wait vor valid synchronization indication (optional step)

Wait for all Networks to go to sleep and calling Nm\_BusSleepMode

the network shall go to sleep.

all networks and node itself ready for sleep?

No

Start

<span id="page-38-3"></span>End

[gorithm](#page-8-2) shall take place.

<span id="page-38-2"></span>indication / callbacks.

*[SRS\\_Nm\\_02516\)](#page-32-3)*

39 of 105

**part of it**

<span id="page-38-0"></span>**7.2.3 Shutdown of coordinated busses**

Yes

AUTOSAR CP R19-11

wait for next timer to expire

Call BusNm\_RequestBusSynchronization followed by BusNm\_NetworkRelease of Network related to timer

**[SWS\_Nm\_00293]** dIf on a coordinated network the coordinator detects a mode change to NM\_MODE\_SYNCHRONIZE,NM\_MODE\_PREPARE\_BUS\_SLEEP or NM\_BUS\_- SLEEP AND the coordinated cluster this network belongs to has not started the shutdown process AND if there is no internal network mode request for that channel by ComM, the coordinator shall treat this network as remote sleep and shall call <BusNm> \_NetworkRelease for this network. If additionally for this network the configuration parameter [NmSynchronizingNetwork](#page-99-0) is TRUE then the coordinator shall not wait for

**Rationale:** If one or more of the networks in the NM coordination clusters is cyclic (such as FlexRay), a higher level of synchronized shutdown will be achieved if the algorithm is synchronized with one of the included cyclic networks. If configured so, the shutdown timers for all coordinated networks will not be started until the synchronizing

**Rationale:** Although only one network per NM coordination cluster should be configured to indicate synchronization points, this will allow the *NM Coordinator functionality* to filter out all synchronization indications except those that is originate from the network that is configured to be the synchronizing network of each coordination cluster.

<span id="page-39-2"></span>**[SWS\_Nm\_00173]** dIf not all conditions to start the [coordinated shutdown](#page-8-7) have been met, or if the [coordinated shutdown](#page-8-7) has already been started (but not aborted), calls to [Nm\\_SynchronizationPoint](#page-75-6) shall be ignored.c*[\(SRS\\_Nm\\_02514\)](#page-32-1)*

**Rationale:** In some cases, non-synchronizing networks can take longer time to go to sleep. If this happens, the [coordinated shutdown](#page-8-7) will be started based on one synchronization indication, but as the synchronizing network will not be released directly it will continue to invoke (several) more synchronization indications which can

**[SWS\_Nm\_00174]** dIf the configuration parameter [NmSynchronizingNetwork](#page-99-0) is FALSE for all of the presently awake busses in a coordination cluster, the timers shall be started after all shutdown conditions have been met, without waiting for a call to [Nm\\_SynchronizationPoint](#page-75-6)(). (see also [\[SWS\\_Nm\\_00172\]](#page-38-1)).c*[\(SRS\\_Nm\\_02516\)](#page-32-3)*

<span id="page-39-0"></span>**[SWS\_Nm\_00175]** dWhen the [coordinated shutdown](#page-8-7) is started, a shutdown delay timer shall be activated for each currently awake channel in the coordination cluster. Each timer shall be set to [NmGlobalCoordinatorTime](#page-94-0). In case NmBusType is not set to NM\_BUSNM\_LOCALNM additionally the shutdown time of the specific channel **TSHUTDOWN\_CHANNEL** shall be subtracted.c*[\(SRS\\_Nm\\_00149,](#page-30-1) [SRS\\_Nm\\_02516\)](#page-32-3)*

<span id="page-39-1"></span>**[SWS\_Nm\_00284]** dIf the [NmGlobalCoordinatorTime](#page-94-0) is zero the shutdown delay

**Note:** The **TSHUTDOWN\_CHANNEL** can be calculated as described in [subsection](#page-44-0)

FrNm: Ready Sleep Time, e.g.: (FrNmReadySleepCnt+1) \* FrNmRepetitionCycle \*

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

timer of all channels shall also be zero.c*[\(SRS\\_Nm\\_00149,](#page-30-1) [SRS\\_Nm\\_02516\)](#page-32-3)*

[Nm\\_SynchronizationPoint](#page-75-6) on this network.c*()*

network has called the [Nm\\_SynchronizationPoint](#page-75-6).

<span id="page-39-3"></span>safely be ignored.

[7.2.5](#page-44-0) or with following formulas:

"Duration of one Flexray Cycle"

40 of 105

CanNm: Ready Sleep Time + Prepare BusSleep Time

<span id="page-39-4"></span>GenericNm: NmGenericBusNmShutdownTime

**[SWS\_Nm\_00176]** dWhen a shutdown timer expires for a network, **Nm** shall in case BusNmType is not set to NM\_BUSNM\_LOCALNM release the network by calling the <BusNm>\_RequestBusSynchronization followed by <BusNm>\_NetworkRelease. In case BusNmType is set to NM\_BUSNM\_LOCALNM **Nm** shall inform ComM

**Note:** In the AUTOSAR Classic Platform, CanNm\_PassiveStartUp, J1939Nm\_PassiveStartUp, FrNm\_PassiveStartUp and UdpNm\_PassiveStartUp have been specified as the predefined interfaces corresponding to

**[SWS\_Nm\_00177]** d**Nm** shall keep track of all networks that have been released but have not yet reported "bus-sleep mode". If the shutdown is aborted, these networks

Definition: When all networks have been released and all networks are in "bus-sleep

To support the coordination of nested sub-busses the Nm-Coordinators need be configured to build up a coordination hierarchy. The top most [NM Coordinator](#page-8-3) has only actively coordinated channels ([NmActiveCoordinator](#page-96-2) == TRUE) per coordination cluster. This [NM Coordinator](#page-8-3) has to initiate the [coordinated shutdown](#page-8-7) for all other coordinators. An nested [NM Coordinator](#page-8-3) receive his shutdown indication information from his passively configured channel ([NmActiveCoordinator](#page-96-2) == FALSE) and provides this information to following NM Coordinators via his actively coordinated

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

about shutdown by calling ComM\_Nm\_BusSleepMode().c*[\(SRS\\_Nm\\_02516\)](#page-32-3)*

shall still be considered active networks.c*[\(SRS\\_Nm\\_02516\)](#page-32-3)*

mode", the [coordinated shutdown](#page-8-7) is completed.

<span id="page-40-0"></span>**7.2.4 Coordination of nested sub-busses**

channels ( [NmActiveCoordinator](#page-96-2) == TRUE).

The [Figure](#page-41-2) [7.2](#page-41-2) will explain this as an example.

41 of 105

<span id="page-40-1"></span><BusNm>\_PassiveStartUp.

**Note:** See Section [subsection](#page-48-3) [7.3.3.](#page-48-3)

<span id="page-41-2"></span>**Figure 7.2: Use Case Nested Gateways**

The exemplary topology shown in [Figure](#page-41-2) [7.2](#page-41-2) has the following coordination approach. GW 1 have configured the channel onto Network 1 and Network 2 as actively coordinating channels. Where GW 2 is configured with Network 2 connection as passively coordinated channel, but with actively coordinated channel on Network 3. GW 3 than needs to be configured on Network 3 as passively coordinated channel but as actively

**[SWS\_Nm\_00280]** dThe functionality of coordinating nested sub busses shall be available if the [NmCoordinatorSyncSupport](#page-93-1) parameter is set to TRUE.c*[\(SRS\\_Nm\\_-](#page-33-0)*

**Note:** All requirements within this chapter are valid "per Nm Coordination Clus-

The [NmActiveCoordinator](#page-96-2) parameter indicates, if an [NM Coordinator](#page-8-3) behaves

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

( Actively coordinated channel ) [[NmActiveCoordinator](#page-96-2) = TRUE]

<span id="page-41-0"></span>( Passively coordinated channel ) [[NmActiveCoordinator](#page-96-2) = FALSE].

<span id="page-41-1"></span>coordinated channel for his connection to the Network 4.

*[02535\)](#page-33-0)*

42 of 105

ter" (see [\[SWS\\_Nm\\_00167\]](#page-36-3)).

on this channel in actively manner

or behave in a passively manner

**[SWS\_Nm\_00257]** dOn its passively coordinated channels a [NM-Coordinator](#page-8-3) shall send Nm messages only if the node has a network management request pending or a connected network which is coordinated actively by that [NM Coordinator](#page-8-3) is not

**Rationale:** This prevents that 2 [NM Coordinator](#page-8-3)s at the same channel, send NM messages when they are ready to sleep and therefore keep the bus awake. Without this mechanism it would not be possible to detect if there is at least one other node

**[SWS\_Nm\_00259]** dThe [NM Coordinator](#page-8-3) shall set the *NMcoordinatorSleepReady* bit in the NM message via <BusNm>\_SetSleepReadyBit to the value 1 at his actively

all nodes of the NM Coordination cluster are ready to sleep (RemoteSleepIndi-

IF [NmSynchronizingNetwork](#page-99-0) is enabled a [Nm\\_SynchronizationPoint](#page-75-6)() call

If all channels of this NM Coordination cluster are configured as [NmActiveCo-](#page-96-2)

**Note:** for Position of Coordinator Bits in CBV see according **<BusNm>** specifications.

**Rationale:** Nodes which contain passively coordinated channels do not need a synchronization point as they are synchronized by the sleep ready bit of their active

**Note:** Nodes which contain a passively coordinated channel will set the bit according

**[SWS\_Nm\_00261]** dIf [Nm\\_CoordReadyToSleepIndication](#page-76-5) is received on a passively coordinated channel the NmCoordinator shall set the *NMCoordinatorSleep-Ready* bit to SET (1) via API call to <BusNm>\_SetSleepReadyBit on all actively

**[SWS\_Nm\_00271]** dIf [Nm\\_CoordReadyToSleepCancellation](#page-77-4) is received on a passively coordinated channel the NmCoordinator shall set the *NMCoordinatorSleep-Ready* bit to UNSET (0) via API call to <BusNm>\_SetSleepReadyBit on all actively

**Note:** On its passively coordinated channel a [NM Coordinator](#page-8-3) would not set the *Sleep Ready* bit ever (via **<busNm>** function call) but forward a received status change

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Note:** This applies to the top most coordinator (no passively coordinated channel).

If the NmBusType is not configured to NM\_BUSNM\_LOCALNM.c*[\(SRS\\_Nm\\_02535\)](#page-33-0)*

ready to sleep.c*[\(SRS\\_Nm\\_02535\)](#page-33-0)*

has been received on the corresponding channel

<span id="page-42-1"></span>to the requirement in [\[SWS\\_Nm\\_00261\]](#page-42-1).

<span id="page-42-2"></span>coordinated channels.c*[\(SRS\\_Nm\\_02535\)](#page-33-0)*

coordinated channels.c*[\(SRS\\_Nm\\_02535\)](#page-33-0)*

of *Sleep ready* bit onto its actively coordinated channels.

<span id="page-42-0"></span>active.

IF

cation) AND

AND

coordinated channels,

[ordinator](#page-96-2) == TRUE. AND

coordinator already.

43 of 105

**Note:** On its actively coordinated channel(s) a [NM Coordinator](#page-8-3) a call of [Nm\\_Coor](#page-76-5)[dReadyToSleepIndication](#page-76-5) and [Nm\\_CoordReadyToSleepCancellation](#page-77-4)is not

**[SWS\_Nm\_00262]** dThe [NM Coordinator](#page-8-3) shall start [coordinated shutdown](#page-8-7) af-

<span id="page-43-0"></span>**[SWS\_Nm\_00281]** d[NmGlobalCoordinatorTime](#page-94-0) shall be set at least to the maxi-

<span id="page-43-3"></span>**Figure 7.3: Shutdown with Nm\_GlobalCoordinatorTime**

<span id="page-43-2"></span>**[SWS\_Nm\_00267]** d[NM Coordinator](#page-8-3) shall set the *NMCoordinatorSleepReady* bit to UNSET (0) via API call to <BusNm>\_SetSleepReadyBit on all actively coordinated channels if the [coordinated shutdown](#page-8-7) has been aborted for any reason.c*[\(SRS\\_-](#page-33-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Note:** Details about aborted shutdown can be found in [subsection](#page-48-3) [7.3.3.](#page-48-3)

*[Nm\\_02535,](#page-33-0) [SRS\\_Nm\\_02537\)](#page-34-0)*

44 of 105

ter the *Sleep Ready* Bit with SET status has been requested.c*[\(SRS\\_Nm\\_02535\)](#page-33-0)*

mum time needed to shut down all Networks coordinated.c*[\(SRS\\_Nm\\_00149\)](#page-30-1)*

**Note:**This includes all nested connections.(for example see [Figure](#page-43-3) [7.3\)](#page-43-3)

<span id="page-43-1"></span>expected.

The [coordination algorithm](#page-8-2) is quite flexible since the level of synchronization achievable depends on the configuration of switches and timers. Depending on which event or point in time that is the goal to synchronize on, the configuration shall be done differently. This Chapter contains guide on how to achieve three different levels of synchronization. It is up to the configuration to follow these guidelines or to achieve a separate order of synchronization by choosing his/her own particular configuration.

Therefore, this Section will not contain any requirement, only recommendations.

chronization that is achievable considering these circumstances.

<span id="page-44-1"></span>**7.2.6 Synchronization Use Case 1 - Synchronous command**

that the networks will not enter "bus-sleep mode" at the same time.

Note that absolute synchronization will never be possible to achieve. The jitter factors that determine the preciseness of the synchronization involve the processing period of the **Nm**, the exactness of the timers and the busload for non-deterministic busses. Correctly configured, the Use Cases described below will give the best possible syn-

Previous version of the [NM Coordinator](#page-8-3) included the possibility for the coordinator algorithm to delay the start of the [coordinated shutdown](#page-8-7) "a number of rounds". This specific delay has been removed but a similar behavior can still be obtained by increasing all shutdown timers (configuration parameter [NmGlobalCoordinator-](#page-94-0)[Time](#page-94-0)). Special care must be taken when cyclic networks (such as FlexRay) are used when this increased delay time should be quantified to the synchronization indication

This Use Case focuses on how to synchronize the point in time where the different

This results in the fastest possible total shutdown of all networks, but with the downside

**Rationale:** One example of this Use Case is when several CAN networks shall be kept alive as long as any CAN-node is requesting one of the networks; but when all nodes are ready to go to sleep it does not matter if "bus-sleep mode" is entered at the same

Since the Use Case does not consider any cyclic behavior of the networks, the synchronization parameter [NmSynchronizingNetwork](#page-99-0) shall be set to FALSE for all networks and no **bus specific NM** shall be configured to invoke the [Nm\\_Synchronization-](#page-75-6)

To achieve the fastest possible shutdown, the shutdown timer parameter [NmGlobal-](#page-94-0)

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-44-0"></span>**7.2.5 Calculation of shutdown timers**

periodicity of those networks.

networks are released.

[Point](#page-75-6) callback.

45 of 105

time for the different networks.

[CoordinatorTime](#page-94-0) needs to be set to 0.0.

<span id="page-45-0"></span>**7.2.7 Synchronization Use Case 2 - Synchronous initiation**

networks shall still be put to sleep as fast as possible.

[CoordinatorTime](#page-94-0) needs to be set to 0.0.

as synchronized as possible.

the shutdown shall be initiated.

46 of 105

be initiated.

This Use Case is an extension of Use Case 1, but here consideration is taken to the fact that for some networks the request to release the network will only be acted upon at specific points in time. This Use Case will command a simultaneous shutdown like in Use Case 1, but will wait until a point in time suitable for the synchronizing network.

**Rationale:** One example of this Use Case is when one FlexRay network and several CAN networks where the time when all networks are active shall be maximized, but the

Since this Use Case shall consider the cyclic behavior of a selected network, one of the networks shall have its synchronization parameter [NmSynchronizingNetwork](#page-99-0) set to TRUE while the other networks shall have this parameter set to FALSE. The synchronizing network's **bus specific NM** shall also be configured to invoke the [Nm\\_-](#page-75-6) [SynchronizationPoint](#page-75-6) callback at suitable points in time where the shutdown shall

To achieve the fastest possible shutdown, the shutdown timer parameter [NmGlobal-](#page-94-0)

This Use Case will focus on synchronizing the point in time where the different networks enters "bus-sleep mode". It will wait for indication from a synchronizing network, and then delay the network releases of all networks based on timing values so that the transition from "network mode" (or "prepare bus-sleep mode") into "bus-sleep mode" is

**Rationale:** One example of this Use Case is when one FlexRay network and several

Since this Use Case shall consider the cyclic behavior of a selected network, of the networks - preferably the cyclic one - shall have its synchronization parameter [NmSyn](#page-99-0)[chronizingNetwork](#page-99-0) set to TRUE while the other networks shall have this parameter set to FALSE. The synchronizing network's **bus specific NM** shall also be configured to invoke the [Nm\\_SynchronizationPoint](#page-75-6) callback at suitable points in time where

To calculate the shutdown timer **TSHUTDOWN\_CHANNEL** of each network, specific

For all networks, **TSHUTDOWN\_CHANNEL** must be calculated, this is the minimum time it will take the network to enter "bus-sleep mode". For non-cyclic networks (such as CAN), the time shall be measured from the point in time when the network is released until it enters "bus-sleep mode". For cyclic networks (such as FlexRay) the time shall also include the full range from the synchronization indication made just before

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-45-1"></span>**7.2.8 Synchronization Use Case 3 - Synchronous network sleep**

CAN networks shall stop communicating at the same time.

knowledge of each networks timing behavior must be obtained.

the network is released. For Generic **BusNms** the time is given by the configuration

For the synchronizing network, **TSYNCHRONIZATION\_INDICATION** must be determined. This is the time between any two consecutive calls made by that **bus specific**

The [NmGlobalCoordinatorTime](#page-94-0) shall be the total time that is needed for the [co](#page-8-2)[ordination algorithm](#page-8-2). This includes the shutdown time of nested sub-busses. Start with setting [NmGlobalCoordinatorTime](#page-94-0) to the same value as **TSHUT-DOWN\_CHANNEL** for the synchronizing network. If the **TSHUTDOWN\_CHANNEL** for any other network is greater than [NmGlobalCoordinatorTime](#page-94-0), extend [NmGlob](#page-94-0)[alCoordinatorTime](#page-94-0) with **TSYNCHRONIZATION\_INDICATION** repeatedly until [Nm-](#page-94-0)[GlobalCoordinatorTime](#page-94-0) is equal to, or larger than any **TSHUTDOWN\_CHANNEL**.

The shutdown delay timer for each network shall be calculated as [NmGlobalCoordi-](#page-94-0)

For the cyclic networks this parameter must then be increased slightly in order to make sure that the network release will occur between to synchronization indications, slightly after Nm\_SynchronizationIndication (would) have been called. The amount of time to extend the timer depends on the implementation and configuration of the **bus specific NM** but should be far smaller than **TSYNCHRONIZATION\_INDICATION**.

In the first case ( [Figure](#page-47-0) [7.4\)](#page-47-0), the synchronizing network holds the largest **TSHUT-DOWN\_CHANNEL**, which will therefore equal the [NmGlobalCoordinatorTime](#page-94-0). For the synchronizing network, the shutdown delay timer will be [NmGlobalCoordina](#page-94-0)[torTime](#page-94-0) - **TSHUTDOWN\_CHANNEL**, which is zero, but then a small amount of time is added to make sure that the Nm will wait to release the network between the two

For the Non-cyclic network, the shutdown delay timer will simply be [NmGlobalCoor-](#page-94-0)

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

parameter [NmGenericBusNmShutdownTime](#page-102-1).

[natorTime](#page-94-0) - **TSHUTDOWN\_CHANNEL** for that network.

**NM** to [Nm\\_SynchronizationPoint](#page-75-6).

<span id="page-46-0"></span>**7.2.8.1 Examples**

synchronization points.

47 of 105

[dinatorTime](#page-94-0) - **TSHUTDOWN\_CHANNEL**.

<span id="page-47-0"></span>**Figure 7.4: Timing example one**

In the second case ( [Figure](#page-47-1) [7.5\)](#page-47-1), the non-cyclic network takes very long time to shut down and therefore holds the largest **TSHUTDOWN\_CHANNEL**. The [NmGlobalCoordinatorTime](#page-94-0) has now been obtained by taking the synchronizing network's (slightly shorter) **TSHUTDOWN\_CHANNEL** adding **TSYNCHRONIZA-**

For the synchronizing network, the shutdown timer will be [NmGlobalCoordinator-](#page-94-0)[Time](#page-94-0) - **TSHUTDOWN\_CHANNEL**, with a small amount of time added to make sure that the **Nm** will wait to release the network between the two synchronization points. For the Non-cyclic network, the shutdown timer will simply be [NmGlobalCoordina-](#page-94-0)

<span id="page-47-1"></span>**Figure 7.5: Timing example two**

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**TION\_INDICATION** once to this value.

[torTime](#page-94-0) - **TSHUTDOWN\_CHANNEL**.

48 of 105

<span id="page-48-0"></span>**7.3 Wakeup and abortion of the coordinated shutdown**

warded by Nm to the corresponding interface of the bus specific NM.

<span id="page-48-4"></span>wake-up validation and the respective communication needs.

by the NM coordinator.c*[\(SRS\\_Nm\\_02536\)](#page-34-1)*

<span id="page-48-3"></span>**7.3.3 Abortion of the coordinated shutdown**

[NetworkRequest](#page-61-5).

not.

49 of 105

<span id="page-48-2"></span>**7.3.2 Coordinated wakeup**

by the COM Manager (**ComM**).

<span id="page-48-1"></span>**7.3.1 External network wakeup**

Nm is not responsible for normal wakeup of the node or the networks this will be done

For both *Basic functionality* and *NM Coordination functionality*, **Nm** will forward wakeup indications from the networks (indicated by the bus specific NMs calling the callback [Nm\\_NetworkStartIndication](#page-71-5)) to the **ComM** by calling ComM\_Nm\_Network-StartIndication(). **ComM** will then call [Nm\\_PassiveStartUp](#page-61-6), which will be for-

Processing of wake-up events for channels in bus-sleep (related to transceiver and controller state) will be handled by **EcuM** and **ComM**. No interaction of the **Nm** apply here. **Nm** will get the network request from **ComM** as statet above, depending on the

**[SWS\_Nm\_00245]** dIf the **ComM** calls [Nm\\_PassiveStartUp](#page-61-6)() for a network that is part of a coordinated cluster of networks, the **Nm** coordinator functionality shall treat this call as if the **ComM** had called [Nm\\_NetworkRequest](#page-61-5)(). In case BusNmType is not set to NM\_BUSNM\_LOCALNM the **Nm** shall forward a call of <BusNm>\_NetworkRequest to the lower layer and accordingly, the network shall be counted as requested

**Note:** In other words: Calls of [Nm\\_PassiveStartUp](#page-61-6) for networks that are part of a cluster of coordinated networks shall be "translated" to / handled as calls of [Nm\\_-](#page-61-5)

Depending on the configuration, **ComM** can start multiple networks based on the indication from one network. It is recommended to configure the **ComM** to automatically start all network of a NM Coordination Cluster if one of the networks indicates network start, but this is not always necessary. Since the wakeup of network is outside the scope of **Nm**, this is independent of if the *NM Coordination functionality* is used or

If the *NM Coordination functionality* is activated and [coordinated shutdown](#page-8-7) has been initiated on an NM Coordination Cluster, dependent on the coordinator algorithm configuration it might take time before each included bus is actually released. If any node on one of the coordinated buses changes its state and starts requesting

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

the network before all networks are released, race conditions can occur in the [coor-](#page-8-2)

1. A node on a network that has not yet been released and is still in 'network mode' starts requesting the network again. This will be detected by the **bus specific NM**

2. A node on a network that has already been released and has indicated "prepare bus-sleep mode" but not "bus-sleep mode" starts requesting the network again. This will be detected by the **bus specific NM** that will automatically change state to

3. The **ComM** requests the network on any of the networks in the NM Coordination

4. The coordinator which actively coordinates this network sends Nm message with cleared Ready-Sleep Bit. This will be detected by the Bus spec NM (only on passively coordinated channels) and forwarded to the NM by calling [Nm\\_Coor-](#page-77-4)

The generic approach is to abort the shutdown and start requesting the networks again. However, networks that have already gone into "bus-sleep mode" shall not be automat-

<span id="page-49-0"></span>**[SWS\_Nm\_00181]** dThe [coordinated shutdown](#page-8-7) shall be aborted if any network in

• or the **ComM** request one of the networks with [Nm\\_NetworkRequest](#page-61-5)or [Nm\\_-](#page-61-6)

**Note:** [Nm\\_NetworkStartIndication](#page-71-5) is not a trigger to abort the [coordinated](#page-8-7)

<span id="page-49-1"></span>**[SWS\_Nm\_00182]** dIf the [coordinated shutdown](#page-8-7) is aborted, [NM Coordinator](#page-8-3) shall call ComM\_Nm\_RestartIndication for all networks that already indicated "bus

**Rationale:** Since **Nm** cannot take decision to wake networks on its own, this must be

**[SWS\_Nm\_00183]** dIf the [coordinated shutdown](#page-8-7) is aborted, [NM Coordinator](#page-8-3) shall in case BusNmType is not set NM\_BUSNM\_LOCALNM request the network from the **<busNm's>** for the networks that have not indicated "bus sleep". In case BusNmType is set to NM\_BUSNM\_LOCALNM **Nm** shall inform **ComM** about network startup by calling

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

which will inform **Nm** by calling [Nm\\_RemoteSleepCancellation](#page-75-5).

"network mode" and inform **Nm** by calling [Nm\\_NetworkMode](#page-72-6).

ically woken up; this must be requested explicitly by **ComM**.

• indicates [Nm\\_RemoteSleepCancellation](#page-75-5) or

• indicates [Nm\\_CoordReadyToSleepCancellation](#page-77-4)

[dination algorithm](#page-8-2). This can happen in four ways:

Cluster.

[dReadyToSleepCancellation](#page-77-4).

that NM Coordination Cluster,

[PassiveStartUp](#page-61-6).

sleep".c*[\(SRS\\_Nm\\_02537\)](#page-34-0)*

c*[\(SRS\\_Nm\\_02537\)](#page-34-0)*

50 of 105

• indicates [Nm\\_NetworkMode](#page-72-6) or

[shutdown](#page-8-7), as this is handled by the upper layer.

<span id="page-49-3"></span>ComM\_Nm\_NetworkMode().c*[\(SRS\\_Nm\\_02537\)](#page-34-0)*

<span id="page-49-2"></span>decided by **ComM** just as in the (external) wakeup case.

**[SWS\_Nm\_00185]** dIf the [coordination algorithm](#page-8-2) has been aborted, all conditions that guard the initiation of the [coordinated shutdown](#page-8-7) shall be evaluated

**Rationale:** When a [coordinated shutdown](#page-8-7) has been aborted, in most cases there are now networks in that NM Coordination Cluster that do not longer indicate that network sleep is possible, and thus the [NM Coordinator](#page-8-3) must keep all presently non-sleeping networks awake. There can be cases where none of the conditions have been changed, which will only lead to a re-initiation of the [coordinated shutdown](#page-8-7).

<span id="page-50-1"></span>**[SWS\_Nm\_00235]** dIf a [coordinated shutdown](#page-8-7) has been aborted and **Nm** receives E\_NOT\_OK on a <BusNm>\_NetworkRequest, that network shall not be considered awake when the conditions for initiating a coordinated shutdown are evaluated

**Rationale:** Any **<BusNm>** that needs to be re-requested during an aborted [coordinated shutdown](#page-8-7) have previously been released, both by **ComM** and by **Nm**. It is the responsibility of the **<BusNm>** to inform the **ComM** (through **Nm**) that the network really has been released and therefore the **ComM** will have knowledge of the network state even though the error response on [Nm\\_NetworkRequest](#page-61-5) never reached

**[SWS\_Nm\_00236]** dIf a [coordinated shutdown](#page-8-7) has been initiated and **Nm** receives E\_NOT\_OK on a <BusNm>\_NetworkRelease, the shutdown shall be immediately aborted. For all networks that have not entered "bus-sleep mode", **Nm** shall request the networks. This includes the network that indicated an error for <BusNm> \_NetworkRelease. As soon as this has been done, the conditions for initiating coordinated shutdown can be evaluated again. This applies also to networks that were not actively participating in the current coordinated shutdown.c*[\(SRS\\_Nm\\_02537\)](#page-34-0)*

**Rationale:** If a network cannot be released, it shall immediately be requested again to synchronize the states between the [NM Coordinator](#page-8-3) in the **Nm** and the **<BusNm>**. The [coordinated shutdown](#page-8-7) will eventually be initiated again as long as the problem with the **<BusNm>** persists. It is up to the **<BusNm>** to report any problems directly to the **DEM** and/or Default Error Tracer so the [NM Coordinator](#page-8-3) shall only try to release

<span id="page-50-0"></span>**7.4 Prerequisites of bus specific Network Management modules**

This chapter gives an overview of the API calls that are used for the *Basic functionality* and the *NM Coordination functionality* as well as information on the expected behavior

For specific requirements of the interfaces and the configuration parameters for en-

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

again.c*[\(SRS\\_Nm\\_02537\)](#page-34-0)*

again.c*[\(SRS\\_Nm\\_02537\)](#page-34-0)*

<span id="page-50-2"></span>the **ComM** directly.

the networks until it is successful.

of the **bus specific NM** for both functionalities.

abling/disabling the API's, refer to chapter 8.

51 of 105

<span id="page-51-0"></span>**7.4.1 Prerequisites for basic functionality**

to the corresponding callback of the upper layer.

• [Nm\\_NetworkRequest](#page-61-5) - [\[SWS\\_Nm\\_00032\]](#page-61-4)

• [Nm\\_NetworkRelease](#page-62-6) - [\[SWS\\_Nm\\_00046\]](#page-62-3)

• [Nm\\_PassiveStartUp](#page-61-6) - [\[SWS\\_Nm\\_00031\]](#page-61-3)

• [Nm\\_NetworkMode](#page-72-6) - [\[SWS\\_Nm\\_00156\]](#page-72-2)

• [Nm\\_BusSleepMode](#page-73-4) - [\[SWS\\_Nm\\_00162\]](#page-72-3)

for the *basic functionality*.

PassiveStartUp.

The **Nm** only acts as a forwarding layer between the **ComM** and the **bus specific NM**

All API calls made from the upper layer shall be forwarded to the corresponding API call of the lower layer. All callbacks of **Nm** invoked by the lower layer shall be forwarded

**Note:** This implies that the **bus specific NM** provides the corresponding functions <BusNm>\_NetworkRequest, <BusNm>\_NetworkRelease and <BusNm>\_-

**Note:** This implies that the **ComM** provides the corresponding callback functions ComM\_Nm\_NetworkStartIndication, ComM\_Nm\_NetworkMode, ComM\_Nm\_Bus-

The **Nm** provides a number of API calls to the upper layers that are not used by **ComM**. These are provided for OEM specific extensions of the NM stack and are not required by any AUTOSAR module. They shall be forwarded to the corresponding API calls

The *Basic functionality* provides the following API calls to any OEM extension of an

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

The *Basic functionality* provides the following API calls to the ComM:

The *Basic functionality* forwards the following API callbacks to the **ComM**:

• [Nm\\_NetworkStartIndication](#page-71-5) - [\[SWS\\_Nm\\_00154\]](#page-71-4)

• [Nm\\_PrepareBusSleepMode](#page-73-5) - [\[SWS\\_Nm\\_00159\]](#page-73-1)

• [Nm\\_DisableCommunication](#page-63-6) - [\[SWS\\_Nm\\_00033\]](#page-63-5)

• [Nm\\_EnableCommunication](#page-64-6) - [\[SWS\\_Nm\\_00034\]](#page-64-3)

• [Nm\\_RepeatMessageRequest](#page-67-5) - [\[SWS\\_Nm\\_00038\]](#page-67-4)

• [Nm\\_GetNodeIdentifier](#page-68-5) - [\[SWS\\_Nm\\_00039\]](#page-68-3)

• [Nm\\_SetUserData](#page-65-8) - [\[SWS\\_Nm\\_00035\]](#page-65-6)

• [Nm\\_GetUserData](#page-66-4) - [\[SWS\\_Nm\\_00036\]](#page-65-7)

• [Nm\\_GetPduData](#page-66-5) - [\[SWS\\_Nm\\_00037\]](#page-66-3)

SleepMode and ComM\_Nm\_PrepareBusSleepMode.

provided by the **bus specific NM**s.

upper layer:

52 of 105

• [Nm\\_GetLocalNodeIdentifier](#page-68-6) - [\[SWS\\_Nm\\_00040\]](#page-68-4)

<span id="page-52-0"></span>**7.4.2 Prerequisites for NM Coordinator functionality**

• <BusNm>\_NetworkRequest - [\[SWS\\_Nm\\_00119\]](#page-81-3)

• <BusNm>\_NetworkRelease - [\[SWS\\_Nm\\_00119\]](#page-81-3)

• <BusNm>\_RequestBusSynchronization - [\[SWS\\_Nm\\_00119\]](#page-81-3)

• <BusNm>\_CheckRemoteSleepIndication - [\[SWS\\_Nm\\_00119\]](#page-81-3)

*tionality* of the Nm module must provide the API <BusNm>\_NetworkRequest.

where the corresponding **BusNm** is configured as passive is invalid.

• [Nm\\_NetworkStartIndication](#page-71-5) - [\[SWS\\_Nm\\_00154\]](#page-71-4)

• [Nm\\_PrepareBusSleepMode](#page-73-5) - [\[SWS\\_Nm\\_00159\]](#page-73-1)

• [Nm\\_GetState](#page-70-6) - [\[SWS\\_Nm\\_00043\]](#page-70-4)

functions.

**specific NM**:

implementation.

be invoked by the **bus specific NM**:

• [Nm\\_NetworkMode](#page-72-6) - [\[SWS\\_Nm\\_00156\]](#page-72-2)

• [Nm\\_BusSleepMode](#page-73-4) - [\[SWS\\_Nm\\_00162\]](#page-72-3)

tion.

53 of 105

• [Nm\\_CheckRemoteSleepIndication](#page-69-5) - [\[SWS\\_Nm\\_00042\]](#page-69-4)

**Note:** This implies that the **bus specific NM** optionally provides the corresponding

The [coordination algorithm](#page-8-2) makes use of the following interfaces of the **bus**

**Note:** All NM networks configured to be part of a coordinated cluster of the *NM coordinator functionality* must have the corresponding Bus NM configured to be able to actively send out NM messages (e.g. CANNM\_PASSIVE\_MODE\_ENABLED = false). As a result of this configuration restriction, all **BusNm** used by the *coordinator func-*

**Note:** Any configuration where a network is part of a coordinated cluster of networks

**Note:** The <BusNm>\_RequestBusSynchronization is called by **Nm** immediately before <BusNm>\_NetworkRelease in order to allow non-synchronous networks to synchronize before the network is released. For some networks, this call has no meaning. The **bus specific NM** shall still provide this interface in order to support the generality of the *NM Coordinator functionality*, but can choose to provide an empty

**Rationale:** The <BusNm>\_CheckRemoteSleepIndication is never explicitly mentioned in the [coordination algorithm](#page-8-2). Its use is dependent on the implementa-

The [coordination algorithm](#page-8-2) requires that the following callbacks of the **Nm** can

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

• [Nm\\_SynchronizeMode](#page-74-5) - [\[SWS\\_Nm\\_91002\]](#page-74-6)

shutdown (see Chapter 7.3.3).

**Nm**. (See [\[SWS\\_Nm\\_00192\]](#page-74-2)).

in the respective bus specific NM.

changes in the [NM](#page-8-1) voting will occur.

nizing networks.

54 of 105

• [Nm\\_RemoteSleepIndication](#page-74-4) - [\[SWS\\_Nm\\_00192\]](#page-74-2)

• [Nm\\_SynchronizationPoint](#page-75-6) - [\[SWS\\_Nm\\_00194\]](#page-75-3)

API call <BusNm>\_CheckRemoteSleepIndication.

[cellation](#page-75-5) of **Nm**. (See [\[SWS\\_Nm\\_00193\]](#page-75-2)).

• [Nm\\_RemoteSleepCancellation](#page-75-5) - [\[SWS\\_Nm\\_00193\]](#page-75-2)

**Note:** The [Nm\\_NetworkStartIndication](#page-71-5), [Nm\\_NetworkMode](#page-72-6), [Nm\\_BusSleep-](#page-73-4)[Mode](#page-73-4) and [Nm\\_PrepareBusSleepMode](#page-73-5) are used by the [coordination algo](#page-8-2)[rithm](#page-8-2) to keep track of the status of the different networks and to handle aborted

**Note:** The [Nm\\_RemoteSleepIndication](#page-74-4) and [Nm\\_RemoteSleepCancellation](#page-75-5) are used by the [coordination algorithm](#page-8-2) to determine when all conditions for initiating the [coordinated shutdown](#page-8-7) are met. The indication will be called by the **bus specific NM** when it detects that all other nodes on the network (except for itself) is ready to go to "bus-sleep mode". Some implementations will also make use of the

**Note:** A **bus specific NM** which is included in a coordination cluster must monitor its bus to identify when all other nodes on the network is ready to go to sleep. When this occurs, the **bus specific NM** shall call the callback [Nm\\_RemoteSleepIndication](#page-74-4) of

**Note:** After a **bus specific NM** which is included in a coordination cluster has signaled to **Nm** that all other nodes on the network is ready to go to sleep (See [\[SWS\\_Nm\\_00192\]](#page-74-2)), it must continue monitoring its bus to identify if any node starts requesting the network again, implying that the bus is no longer ready to go to sleep. When this occurs, the **bus specific NM** shall call the callback [Nm\\_RemoteSleepCan-](#page-75-5)

**Note:** The Remote Sleep Indication and Cancellation functionality is further specified

**Rationale:** The [Nm\\_SynchronizationPoint](#page-75-6) shall be called by the **bus specific NM** in order to inform the [coordination algorithm](#page-8-2) of a suitable point in time to initiate the [coordinated shutdown](#page-8-7). For cyclic networks this is typically at cycle boundaries. For non-cyclic networks this must be defined by other means. Each *NM Coordination Cluster* can be configured to make use of synchronization indications or not (See [\[SWS\\_Nm\\_00172\]](#page-38-1)), and if they are used, the coordination algorithm filters indications and only acts on indications from networks that are configured as synchro-

**Note:** Please note for implementation of <bus>Nm: Cyclic networks invoke the [Nm\\_-](#page-75-6) [SynchronizationPoint](#page-75-6) repeatedly when no other nodes request the network. The invocation is typically made at boundaries in the **bus specific NM** protocol when

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

It is assumed that any call to <BusNm>\_ReleaseNetwork made between two of these [Nm\\_SynchronizationPoint](#page-75-6) will be acted upon at the same point in time as the next

**Rationale:** The synchronization indication shall start when [Nm\\_RemoteSleepIndi](#page-74-4)[cation](#page-74-4) has been notified and continue until either the network has been released ( <BusNm>\_NetworkRelease) or the Nm\_RemoteSleepCanncellation is called.

**Note:**: For the use case of coordinating Flexray-channel A + B if there is no other Network inside the [NM Cluster](#page-8-6), hence,if an [NM Coordinator](#page-8-3) contains only one [NM Channel](#page-8-8), the [NmActiveCoordinator](#page-96-2) for this [NmChannelConfig](#page-96-3) needs to be set to TRUE and the [NmChannelSleepMaster](#page-97-0) needs be set to FALSE to allow the channel to coordinate itself . Note: The Value of "[NmSynchronizingNetwork](#page-99-0)" is only relevant if this network is in the same coordination cluster with other networks.

The **Nm**'s configuration contains parameters that regulate support of optional features found in the **bus specific NM**s. Since **Nm** is only a pass-through interface layer regarding features that are not used by the *NM Coordinator functionality*, enabling these in **Nm**'s configuration will in many cases only enable the pass-through of the controlling

Many of the parameters defined for NM are used only as a source for global configuration of all bus specific NM modules. Corresponding parameters of the bus specific

**[SWS\_Nm\_00483]** dIf BusNmType is NM\_BUSNM\_LOCALNM and **ComM** requests Nm\_- PassiveStartUp() or Nm\_NetworkRequest() then **Nm** shall inform **ComM** about

Rationale : Buses of type NM\_LOCAL\_NM which are coordinated do not have a network management message but are synchronized e.g. by a master - slave concept like LIN). These Bus-Types are always directly started on request by **ComM** but the shutdown

In its role as central module dealing with different network types the Nm interaction spans across partitions in case the Com-Stack is distributed and so shall provide required multi-core features to ensure a clean architecture and keep the network depen-

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-54-0"></span>**7.4.3 Configuration of global parameters for bus specific networks**

API functions and the callback indications from the bus specific layers.

NMs are derived from these parameters.

<span id="page-54-1"></span>**7.5 NM\_BUSNM\_LOCALNM**

will be done by coordinator algorithm.c*()*

<span id="page-54-2"></span>**7.6 Multicore Distribution**

55 of 105

start of network by calling ComM\_Nm\_NetworkMode().

<span id="page-54-3"></span>dent clusters free of multi-partition (multi-core) addons.

[Nm\\_SynchronizationPoint](#page-75-6) would have been invoked.

**[SWS\_Nm\_00484]**{DRAFT} dThe Nm module shall apply appropriate mechanisms to allow calls of its APIs from other partitions than its main function, e.g. by providing a

<span id="page-55-3"></span>**[SWS\_Nm\_00485]**{DRAFT} dNm shall interact with <Bus>Nm (i.e. call <Bus>Nm APIs) only in the partition, where the respective <Bus>Nm module is assigned to.c

<span id="page-55-4"></span>**[SWS\_Nm\_00486]**{DRAFT} dThe Nm kernel shall be assigned to the same partition as ComM kernel in order to keep the interaction between these two modules on an

**Note:** Even though the basic software (and the Com-Stack in particular) is distributed across several partitions, ComM [\[9\]](#page-9-11) and Nm Masters should reside in the same partition in order to keep mode interfaces between the two modules simple (for further information see chapter Master/Satellite-approach in [\[10,](#page-9-12) Guide to BSW Distribution]).

<span id="page-55-6"></span>**[SWS\_Nm\_00252]** dIf the <bus>Nm calls [Nm\\_CarWakeUpIndication](#page-80-8) and [NmCar-](#page-92-0)[WakeUpCallout](#page-92-0) is defined, the NM Interface shall call the callout function defined by [NmCarWakeUpCallout](#page-92-0) with nmNetworkHandle as parameter.c*[\(SRS\\_Nm\\_02503\)](#page-31-2)*

<span id="page-55-7"></span>**[SWS\_Nm\_00285]** dIf the <bus>Nm calls [Nm\\_CarWakeUpIndication](#page-80-8) and [Nm-](#page-92-0)[CarWakeUpCallout](#page-92-0) is not defined, the NM Interface shall call the function BswM\_Nm\_CarWakeUpIndication with nmNetworkHandle as parameter.c*[\(SRS\\_Nm\\_-](#page-31-2)*

**Note:** The application, called by [NmCarWakeUpCallout](#page-92-0), is responsible to manage the Car Wake Up (CWU) request and distribute the Request to other Nm channels by setting the CWU bit in its own Nm message. This application drops the CWU request

**Note:** The callout is declared as specified within SWS\_BSW\_00039 and

<span id="page-55-5"></span>**[SWS\_Nm\_00249]** dWhen [NmStateReportEnabled](#page-98-1) is set to TRUE, [Nm\\_StateChangeNotification](#page-78-4) shall call Com\_SendSignal(uint8, Com\_SignalIdType, const void\*) with [NmStateReportSignalRef](#page-100-0) as Com\_SignalIdType. [NmStateReportSignalRef](#page-100-0) points to a 6 bit signal, called Network Management State (NMS). The NMS needs to be configuered in **Com**. The

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

Nm satellite.c*[\(SRS\\_BSW\\_00459\)](#page-27-0)*

intra-partition basis.c*[\(SRS\\_BSW\\_00459\)](#page-27-0)*

<span id="page-55-0"></span>**7.7 Additional Functionality**

<span id="page-55-1"></span>**7.7.1 Nm\_CarWakeUpIndication**

if the request is not repeated within a specific time.

<span id="page-55-2"></span>**7.7.2 Nm\_StateChangeNotification**

*[\(SRS\\_BSW\\_00459\)](#page-27-0)*

*[02503\)](#page-31-2)*

56 of 105

SWS\_BSW\_00135.

(transition from BusSleepMode)

(transition from RepeatMessage)

(transition from ReadySleep)

(transition from ReadySleep)

(transition from NormalOperation)

Development NM\_E\_UNINIT 0x00

CHANNEL

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

Development NM\_E\_INVALID\_-

(transition from

PrepareBusSleepMode)

NMS shall be set to the value according to Table [7.1](#page-56-5)

*[BSW\\_00337,](#page-19-2) [SRS\\_BSW\\_00385,](#page-21-2) [SRS\\_BSW\\_00386\)](#page-22-0)*

This module does not specify any runtime errors.

This module does not specify any transient faults.

**Bit Value Name Description**

0 1 NM\_RM\_BSM NM in state RepeatMessage

1 2 NM\_RM\_PBSM NM in state RepeatMessage

2 4 NM\_NO\_RM NM in state NormalOperation

3 8 NM\_NO\_RS NM in state NormalOperation

4 16 NM\_RM\_RS NM in state RepeatMessage

5 32 NM\_RM\_NO NM in state RepeatMessage

**Table 7.1: Network Management States**

<span id="page-56-4"></span>**[SWS\_Nm\_00232]** dThe **Nm** shall be able to detect the following errors and exceptions depending on its configuration according to Table [7.2.](#page-56-6)c*[\(SRS\\_BSW\\_00327,](#page-18-1) [SRS\\_-](#page-19-2)*

<span id="page-56-6"></span>**Type of error Relevance Related error code Value**

API service called with a NULL pointer Development NM\_E\_PARAM\_POINTER 0x02

**Table 7.2: Supported Development Errors**

— AUTOSAR CONFIDENTIAL —

<span id="page-56-5"></span>c*[\(SRS\\_Nm\\_00051\)](#page-29-1)*

<span id="page-56-0"></span>**7.8 Error classification**

<span id="page-56-1"></span>**7.8.1 Development Errors**

API service used without Nm interface

API Service called with wrong parameter

initialization

but not with NULL-pointer

<span id="page-56-2"></span>**7.8.2 Runtime Errors**

<span id="page-56-3"></span>**7.8.3 Transient Faults**

57 of 105

AUTOSAR CP R19-11

[hex]

0x01

<span id="page-57-0"></span>**7.8.4 Production Errors**

<span id="page-57-2"></span>**7.9 Error detection**

<span id="page-57-3"></span>**7.10 Error notification**

SWS\_BSW\_00212.

58 of 105

<span id="page-57-1"></span>**7.8.5 Extended Production Errors**

This module does not specify any production errors.

This module does not specify any extended production errors.

*[\(SRS\\_BSW\\_00323,](#page-18-2) [SRS\\_BSW\\_00369,](#page-20-2) [SRS\\_BSW\\_00386\)](#page-22-0)*

For details refer to the chapter 7.3 "Error Detection" in [\[2,](#page-9-4) SWS\_BSWGeneral].

<span id="page-57-4"></span>**[SWS\_Nm\_00233]** dIf the pre-processor switch [NmDevErrorDetect](#page-91-1) is set to TRUE, all function calls containing a NetworkHandleType parameter shall raise the error NM\_- E\_INVALID\_CHANNEL if the network parameter is not a configured network handle.c

**Note:** The handling of NULL-pointers is specified within [\[2,](#page-9-4) SWS\_BSW General], see

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-58-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed.

Std\_Types.h Std\_VersionInfoType

NM\_MODE\_BUS\_SLEEP – Bus-Sleep Mode

NM\_MODE\_NETWORK – Network Mode

— AUTOSAR CONFIDENTIAL —

– Prepare-Bus Sleep Mode

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

– Synchronize Mode

*Module Header File Imported Type* Com Com.h Com\_SignalIdType ComStack\_Types ComStack\_Types.h NetworkHandleType Std\_Types.h Std\_ReturnType Std

NM\_MODE\_PREPARE\_

*Description* Operational modes of the network management.

BUS\_SLEEP

NM\_MODE\_ SYNCHRONIZE

<span id="page-58-1"></span>**8.1 Imported types**

<span id="page-58-5"></span>**[SWS\_Nm\_00117]** d

c*[\(SRS\\_BSW\\_00301\)](#page-17-0)*

<span id="page-58-2"></span>**8.2 Type definitions**

*Name* Nm\_ModeType *Kind* Enumeration

*Available via* NmStack\_types.h

<span id="page-58-3"></span>**8.2.1 Nm\_ModeType**

<span id="page-58-6"></span>**[SWS\_Nm\_00274]** d

c*[\(SRS\\_Nm\\_00044\)](#page-28-1)*

<span id="page-58-4"></span>**8.2.2 Nm\_StateType**

<span id="page-58-7"></span>**[SWS\_Nm\_00275]** d

59 of 105

*Range*

NM\_STATE\_UNINIT 0x00 Uninitialized State NM\_STATE\_BUS\_SLEEP 0x01 Bus-Sleep State

NM\_STATE\_OFFLINE 0x07 Offline State

NM\_BUSNM\_CANNM – CAN NM type NM\_BUSNM\_FRNM – FR NM type NM\_BUSNM\_UDPNM – UDP NM type NM\_BUSNM\_GENERICNM – Generic NM type

NM\_BUSNM\_LOCALNM – Local NM Type

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

0x02 Prepare-Bus State

0x03 Ready Sleep State

0x04 Normal Operation State

0x05 Repeat Message State

0x06 Synchronize State

NM\_BUSNM\_UNDEF – NM type undefined; it shall be defined as FFh NM\_BUSNM\_J1939NM – SAE J1939 NM type (address claiming)

*Name* Nm\_StateType *Kind* Enumeration

*Available via* NmStack\_types.h

c*[\(SRS\\_Nm\\_00050\)](#page-29-2)*

<span id="page-59-0"></span>**8.2.3 Nm\_BusNmType**

*Name* Nm\_BusNmType *Kind* Enumeration

*Description* BusNm Type *Available via* NmStack\_types.h

<span id="page-59-1"></span>**8.2.4 Nm\_ConfigType**

<span id="page-59-2"></span>**[SWS\_Nm\_00282]** d

60 of 105

<span id="page-59-3"></span>**[SWS\_Nm\_00276]** d

*Range*

*Range*

NM\_STATE\_PREPARE\_

NM\_STATE\_READY\_

NM\_STATE\_NORMAL\_

NM\_STATE\_REPEAT\_

*Description* States of the network management state machine.

c*[\(SRS\\_Nm\\_00044,](#page-28-1) [SRS\\_Nm\\_00154,](#page-31-0) [SRS\\_Nm\\_02515\)](#page-32-2)*

BUS\_SLEEP

OPERATION

MESSAGE

NM\_STATE\_ SYNCHRONIZE

SLEEP

*Name* Nm\_ConfigType *Kind* Structure

<span id="page-60-0"></span>**8.3 Function definitions**

*Available via* Nm.h

c*[\(SRS\\_BSW\\_00414\)](#page-24-2)*

<span id="page-60-2"></span>**8.3.1.1 Nm\_Init**

<span id="page-60-3"></span>**[SWS\_Nm\_00030]** d

*Service Name* Nm\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

be set NULL\_PTR value.

<span id="page-60-4"></span>*[SRS\\_BSW\\_00414\)](#page-24-2)*

<span id="page-60-5"></span>*[00416\)](#page-24-3)*

61 of 105

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Nm\_Init **(**

**)**

*Description* Initializes the NM Interface.

NULL\_PTR value.c*[\(SRS\\_BSW\\_00414\)](#page-24-2)*

*Elements*

implementation specific *Type* –

<span id="page-60-1"></span>**8.3.1 Standard services provided by NM Interface**

<span id="page-60-6"></span>const Nm\_ConfigType**\*** ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

c*[\(SRS\\_BSW\\_00101,](#page-15-1) [SRS\\_BSW\\_00344,](#page-19-3) [SRS\\_BSW\\_00358,](#page-20-3) [SRS\\_BSW\\_00405,](#page-23-0)*

**[SWS\_Nm\_00127]** dCaveats of [Nm\\_Init](#page-60-6): This service function has to be called after the initialization of the respective bus interface.c*[\(SRS\\_BSW\\_00101,](#page-15-1) [SRS\\_BSW\\_-](#page-24-3)*

**[SWS\_Nm\_00283]** dThe Configuration pointer ConfigPtr shall always have a

**Note:** The Configuration pointer ConfigPtr is currently not used and shall therefore

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*Comment* – *Description* Configuration data structure of the Nm module.

E\_NOT\_OK: Passive start of network management has failed

NetworkHandle does not exist (development only) Module not yet initialized (development only)

NM\_BUSNM\_LOCALNM (e.g. CanNm\_PassiveStartUp function is called for NM\_BUSNM\_

<span id="page-61-0"></span>**8.3.1.2 Nm\_PassiveStartUp**

*Service Name* Nm\_PassiveStartUp

**)**

*Syntax* Std\_ReturnType Nm\_PassiveStartUp **(**

*Return value* Std\_ReturnType E\_OK: No error

CANNM).

<span id="page-61-6"></span>NetworkHandleType NetworkHandle

*Description* This function calls the <BusNm>\_PassiveStartUp function in case NmBusType is not set to

c*[\(SRS\\_Nm\\_00046,](#page-29-3) [SRS\\_Nm\\_00051,](#page-29-1) [SRS\\_Nm\\_00151,](#page-30-2) [SRS\\_Nm\\_02513,](#page-32-0) [SRS\\_Nm\\_-](#page-34-1)*

**[SWS\_Nm\_00128]** dCaveats of [Nm\\_PassiveStartUp](#page-61-6): The **<BusNm>** and the **Nm**

5

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

itself are initialized correctly.c*[\(SRS\\_BSW\\_00101,](#page-15-1) [SRS\\_BSW\\_00416\)](#page-24-3)*

<span id="page-61-5"></span>NetworkHandleType NetworkHandle

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

<span id="page-61-3"></span>**[SWS\_Nm\_00031]** d

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* Nm.h

<span id="page-61-1"></span>**8.3.1.3 Nm\_NetworkRequest**

*Service Name* Nm\_NetworkRequest

**)**

*Syntax* Std\_ReturnType Nm\_NetworkRequest **(**

<span id="page-61-4"></span>**[SWS\_Nm\_00032]** d

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

62 of 105

*Sync/Async* Asynchronous

<span id="page-61-2"></span>*[02536\)](#page-34-1)*

*Sync/Async* Asynchronous

E\_NOT\_OK: Requesting of bus communication has failed NetworkHandle does not exist (development only) Module not yet initialized (development only)

E\_NOT\_OK: Releasing of bus communication has failed NetworkHandle does not exist (development only) Module not yet initialized (development only)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

not set to NM\_BUSNM\_LOCALNM (e.g. CanNm\_NetworkRelease function is called if channel

called if channel is configured as CAN) function in case NmBusType is not set to NM\_BUSNM\_

4

*Description* This function calls the <BusNm>\_NetworkRequest (e.g. CanNm\_NetworkRequest function is

<span id="page-62-1"></span>**[SWS\_Nm\_00129]** dCaveats of [Nm\\_NetworkRequest](#page-61-5): The **<BusNm>** and the **Nm**

<span id="page-62-4"></span>**[SWS\_Nm\_00130]** dIf [Nm\\_NetworkRequest](#page-61-5) is called with a network handle where NmPassiveModeEnabled is set to TRUE it shall not execute any functionality and return with E\_NOT\_OK. If NmDevErrorDetect is set to TRUE then it shall raise the

c*[\(SRS\\_Nm\\_00046,](#page-29-3) [SRS\\_Nm\\_00047,](#page-29-0) [SRS\\_Nm\\_00051,](#page-29-1) [SRS\\_Nm\\_02513\)](#page-32-0)*

<span id="page-62-6"></span>NetworkHandleType NetworkHandle

*Description* This function calls the <BusNm>\_NetworkRelease bus specific function in case NmBusType is

**[SWS\_Nm\_00131]** dCaveats of [Nm\\_NetworkRelease](#page-62-6): The **<BusNm>** and the **Nm**

<span id="page-62-5"></span>**[SWS\_Nm\_00132]** dIf [Nm\\_NetworkRelease](#page-62-6) is called with a network handle where NmPassiveModeEnabled is set to TRUE it shall not execute any functionality and

— AUTOSAR CONFIDENTIAL —

itself are initialized correctly.c*[\(SRS\\_BSW\\_00101,](#page-15-1) [SRS\\_BSW\\_00416\)](#page-24-3)*

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

itself are initialized correctly.c*[\(SRS\\_BSW\\_00101,](#page-15-1) [SRS\\_BSW\\_00416\)](#page-24-3)*

error NM\_E\_INVALID\_CHANNEL in this case.c*[\(SRS\\_Nm\\_00150\)](#page-30-0)*

*Return value* Std\_ReturnType E\_OK: No error

LOCALNM.

*Available via* Nm.h

<span id="page-62-0"></span>**8.3.1.4 Nm\_NetworkRelease**

*Service Name* Nm\_NetworkRelease

**)**

*Syntax* Std\_ReturnType Nm\_NetworkRelease **(**

*Return value* Std\_ReturnType E\_OK: No error

is configured as CAN).

<span id="page-62-3"></span>**[SWS\_Nm\_00046]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* Nm.h

63 of 105

<span id="page-62-2"></span>c*[\(SRS\\_Nm\\_00048,](#page-29-4) [SRS\\_Nm\\_00051\)](#page-29-1)*

*Sync/Async* Asynchronous

E\_NOT\_OK: Disabling of NM PDU transmission ability has failed.

NetworkHandle does not exist (development only) Module not yet initialized (development only)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

shall be called in case NmBusType is not set to NM\_BUSNM\_LOCALNM (e.g. CanNm\_Disable

return with E\_NOT\_OK. If [NmDevErrorDetect](#page-91-1) is set to TRUE then it shall raise the

The following services are provided by NM Interface to allow the Diagnostic Communi-

**Note:** To run the [coordination algorithm](#page-8-2) correctly, it has to be ensured that NM PDU transmission ability is enabled before the ECU is shut down. If <BusNm> \_NetworkRelease is called while NM PDU transmission ability is disabled, the ECU will shut down after NM PDU transmission ability has been re-enabled again. Therefore the ECU can also shut down in case of race conditions (e.g. diagnostic session left shortly before enabling communication) or a wrong usage of communication control.

error NM\_E\_INVALID\_CHANNEL in this case.c*[\(SRS\\_Nm\\_00150\)](#page-30-0)*

<span id="page-63-0"></span>**8.3.2 Communication control services provided by NM Interface**

cation Manager (**DCM**) to control the transmission of NM Messages.

<span id="page-63-1"></span>**8.3.2.1 Nm\_DisableCommunication**

*Service Name* Nm\_DisableCommunication

**)**

*Syntax* Std\_ReturnType Nm\_DisableCommunication **(**

*Return value* Std\_ReturnType E\_OK: No error

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

<span id="page-63-6"></span>NetworkHandleType NetworkHandle

*Description* Disables the NM PDU transmission ability. For that purpose <BusNm>\_DisableCommunication

Communication function is called if channel is configured as CAN).

<span id="page-63-2"></span>**[SWS\_Nm\_00133]** dCaveats of [Nm\\_DisableCommunication](#page-63-6): The **<BusNm>** and

**[SWS\_Nm\_00134]** dConfiguration of [Nm\\_DisableCommunication](#page-63-6): This function is

<span id="page-63-4"></span>**[SWS\_Nm\_00286]** dIf [Nm\\_DisableCommunication](#page-63-6) is called with a network handle where NmPassiveModeEnabled is set to TRUE it shall not execute any functionality

— AUTOSAR CONFIDENTIAL —

<span id="page-63-3"></span>the **Nm** itself are initialized correctly.c*[\(SRS\\_BSW\\_00101,](#page-15-1) [SRS\\_BSW\\_00416\)](#page-24-3)*

only available if [NmComControlEnabled](#page-93-2) is set to TRUE.c*[\(SRS\\_Nm\\_00150\)](#page-30-0)*

<span id="page-63-5"></span>**[SWS\_Nm\_00033]** d

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* Nm.h

64 of 105

c*[\(SRS\\_Nm\\_02513,](#page-32-0) [SRS\\_Nm\\_02512\)](#page-31-3)*

*Sync/Async* Asynchronous

E\_NOT\_OK: Enabling of NM PDU transmission ability has failed.

NetworkHandle does not exist (development only) Module not yet initialized (development only)

shall be called in case NmBusType is not set to NM\_BUSNM\_LOCALNM. (e.g. CanNm\_Enable

and return with E\_NOT\_OK. If [NmDevErrorDetect](#page-91-1) is set to TRUE then it shall raise

the error NM\_E\_INVALID\_CHANNEL in this case.c*[\(SRS\\_Nm\\_00150\)](#page-30-0)*

<span id="page-64-6"></span>NetworkHandleType NetworkHandle

*Description* Enables the NM PDU transmission ability. For that purpose <BusNm>\_EnableCommunication

Communication function is called if channel is configured as CAN).

<span id="page-64-2"></span>**[SWS\_Nm\_00135]** dCaveats of [Nm\\_EnableCommunication](#page-64-6): The **<BusNm>** and the

<span id="page-64-4"></span>**[SWS\_Nm\_00136]** dConfiguration of [Nm\\_EnableCommunication](#page-64-6): This function is

<span id="page-64-5"></span>**[SWS\_Nm\_00287]** dIf [Nm\\_EnableCommunication](#page-64-6) is called with a network handle where NmPassiveModeEnabled is set to TRUE it shall not execute any functionality and return with E\_NOT\_OK. If [NmDevErrorDetect](#page-91-1) is set to TRUE then it shall raise

The following services are provided by NM Interface for OEM specific extensions of the

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Nm** itself are initialized correctly.c*[\(SRS\\_BSW\\_00101,](#page-15-1) [SRS\\_BSW\\_00416\)](#page-24-3)*

the error NM\_E\_INVALID\_CHANNEL in this case.c*[\(SRS\\_Nm\\_00150\)](#page-30-0)*

<span id="page-64-1"></span>**8.3.3 Extra services provided by NM Interface**

NM stack and are not required by any AUTOSAR module.

only available if [NmComControlEnabled](#page-93-2) is set to TRUE.c*[\(SRS\\_Nm\\_00150\)](#page-30-0)*

<span id="page-64-0"></span>**8.3.2.2 Nm\_EnableCommunication**

*Service Name* Nm\_EnableCommunication

**)**

*Syntax* Std\_ReturnType Nm\_EnableCommunication **(**

*Return value* Std\_ReturnType E\_OK: No error

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

<span id="page-64-3"></span>**[SWS\_Nm\_00034]** d

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* Nm.h

65 of 105

c*[\(SRS\\_Nm\\_00047,](#page-29-0) [SRS\\_Nm\\_02512\)](#page-31-3)*

*Sync/Async* Asynchronous

<span id="page-65-0"></span>**8.3.3.1 Nm\_SetUserData**

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* Nm.h

<span id="page-65-1"></span>**8.3.3.2 Nm\_GetUserData**

<span id="page-65-7"></span>**[SWS\_Nm\_00036]** d

66 of 105

c*[\(SRS\\_Nm\\_02503\)](#page-31-2)*

*Sync/Async* Synchronous

*Service Name* Nm\_SetUserData

*Syntax* Std\_ReturnType Nm\_SetUserData **(**

*Return value* Std\_ReturnType E\_OK: No error

**)**

<span id="page-65-8"></span>NetworkHandleType NetworkHandle, const uint8**\*** nmUserDataPtr

nmUserDataPtr User data for the next transmitted NM message

*Description* Set user data for NM messages transmitted next on the bus. For that purpose <BusNm>\_Set

Nm\_SetUserData function is called if channel is configured as CAN).

<span id="page-65-2"></span>**[SWS\_Nm\_00137]** dCaveats of [Nm\\_SetUserData](#page-65-8): The **<BusNm>** and the **Nm** itself

<span id="page-65-3"></span>**[SWS\_Nm\_00138]** dConfiguration of [Nm\\_SetUserData](#page-65-8): This function is only avail-

<span id="page-65-5"></span>**[SWS\_Nm\_00288]** dIf [Nm\\_SetUserData](#page-65-8) is called with a network handle where Nm-PassiveModeEnabled is set to TRUE it shall not execute any functionality and return with E\_NOT\_OK. If [NmDevErrorDetect](#page-91-1) is set to TRUE then it shall raise the error

<span id="page-65-4"></span>**[SWS\_Nm\_00241]** dConfiguration of [Nm\\_SetUserData](#page-65-8): If NmComUserDataSupport is TRUE the API [Nm\\_SetUserData](#page-65-8) shall not be available.c*[\(SRS\\_Nm\\_00150\)](#page-30-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

E\_NOT\_OK: Setting of user data has failed NetworkHandle does not exist (development only) Module not yet initialized (development only)

UserData shall be called in case NmBusType is not set to NM\_BUSNM\_LOCALNM. (e.g. Can

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

are initialized correctly.c*[\(SRS\\_BSW\\_00101,](#page-15-1) [SRS\\_BSW\\_00416\)](#page-24-3)*

able if [NmUserDataEnabled](#page-95-0) is set to TRUE.c*[\(SRS\\_Nm\\_00150\)](#page-30-0)*

NM\_E\_INVALID\_CHANNEL in this case.c*[\(SRS\\_Nm\\_00150\)](#page-30-0)*

<span id="page-65-6"></span>**[SWS\_Nm\_00035]** d

*Service Name* Nm\_GetUserData

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Available via* Nm.h

<span id="page-66-0"></span>**8.3.3.3 Nm\_GetPduData**

*Service ID [hex]* 0x08

*Parameters (inout)* None

67 of 105

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Nm\_GetPduData

*Syntax* Std\_ReturnType Nm\_GetPduData **(**

**)**

uint8**\*** nmPduData

*Parameters (in)* NetworkHandle Identification of the NM-channel

*Parameters (out)* nmPduData Pointer where NM PDU shall be copied to.

5

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-66-3"></span>**[SWS\_Nm\_00037]** d

c*[\(SRS\\_Nm\\_02504\)](#page-31-4)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType Nm\_GetUserData **(**

*Return value* Std\_ReturnType E\_OK: No error

**)**

<span id="page-66-4"></span>NetworkHandleType NetworkHandle,

*Parameters (out)* nmUserDataPtr Pointer where user data out of the last successfully received NM

*Description* Get user data out of the last successfully received NM message. For that purpose <BusNm>\_

<span id="page-66-1"></span>**[SWS\_Nm\_00139]** dCaveats of [Nm\\_GetUserData](#page-66-4): The **<BusNm>** and the **Nm** itself

<span id="page-66-2"></span>**[SWS\_Nm\_00140]** dConfiguration of [Nm\\_GetUserData](#page-66-4): This function is only avail-

CanNm\_GetUserData function is called if channel is configured as CAN).

message shall be copied to

GetUserData shall be called in case NmBusType is not set to NM\_BUSNM\_LOCALNM. (e.g.

E\_NOT\_OK: Getting of user data has failed NetworkHandle does not exist (development only) Module not yet initialized (development only)

uint8**\*** nmUserDataPtr

*Parameters (in)* NetworkHandle Identification of the NM-channel

are initialized correctly.c*[\(SRS\\_BSW\\_00101,](#page-15-1) [SRS\\_BSW\\_00416\)](#page-24-3)*

able if [NmUserDataEnabled](#page-95-0) is set to TRUE.c*[\(SRS\\_Nm\\_00150\)](#page-30-0)*

<span id="page-66-5"></span>NetworkHandleType NetworkHandle,

E\_NOT\_OK: Setting of Repeat Message Request Bit has failed

NetworkHandle does not exist (development only) Module not yet initialized (development only)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

purpose <BusNm>\_RepeatMessageRequest shall be called in case NmBusType is not set to NM\_BUSNM\_LOCALNM. (e.g. CanNm\_RepeatMessageRequest function is called if channel is configured as CAN). This will force all nodes on the bus to transmit NM messages so that they

E\_NOT\_OK: Getting of NM PDU data has failed NetworkHandle does not exist (development only) Module not yet initialized (development only)

Nm>\_GetPduData shall be called in case NmBusType is not set to NM\_BUSNM\_LOCALNM.

4

*Description* Get the whole PDU data out of the most recently received NM message. For that purpose <Bus

<span id="page-67-1"></span>**[SWS\_Nm\_00141]** dCaveats of [Nm\\_GetPduData](#page-66-5): The **<BusNm>** and the **Nm** itself

(e.g. CanNm\_GetPduData function is called if channel is configured as CAN).

*Return value* Std\_ReturnType E\_OK: No error

are initialized correctly.c*[\(SRS\\_BSW\\_00101,](#page-15-1) [SRS\\_BSW\\_00416\)](#page-24-3)*

*Syntax* Std\_ReturnType Nm\_RepeatMessageRequest **(**

*Return value* Std\_ReturnType E\_OK: No error

can be identified.

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

<span id="page-67-5"></span>NetworkHandleType NetworkHandle

*Description* Set Repeat Message Request Bit for NM messages transmitted next on the bus. For that

<span id="page-67-2"></span>**[SWS\_Nm\_00143]** dCaveats of [Nm\\_RepeatMessageRequest](#page-67-5): The **<BusNm>** and

<span id="page-67-3"></span>**[SWS\_Nm\_00289]** dIf [Nm\\_RepeatMessageRequest](#page-67-5) is called with a network handle where NmPassiveModeEnabled is set to TRUE it shall not execute any functionality and return with E\_NOT\_OK. If [NmDevErrorDetect](#page-91-1) is set to TRUE then it shall raise

— AUTOSAR CONFIDENTIAL —

the **Nm** itself are initialized correctly.c*[\(SRS\\_BSW\\_00101,](#page-15-1) [SRS\\_BSW\\_00416\)](#page-24-3)*

the error NM\_E\_INVALID\_CHANNEL in this case.c*[\(SRS\\_Nm\\_00150\)](#page-30-0)*

*Available via* Nm.h

<span id="page-67-0"></span>**8.3.3.4 Nm\_RepeatMessageRequest**

*Service Name* Nm\_RepeatMessageRequest

**)**

c*[\(SRS\\_Nm\\_02506\)](#page-31-5)*

<span id="page-67-4"></span>**[SWS\_Nm\_00038]** d

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* Nm.h

c*[\(SRS\\_Nm\\_00153\)](#page-30-3)*

68 of 105

*Sync/Async* Asynchronous

E\_NOT\_OK: Getting of the node identifier out of the last received

NetworkHandle does not exist (development only) Module not yet initialized (development only)

<span id="page-68-0"></span>**8.3.3.5 Nm\_GetNodeIdentifier**

*Service Name* Nm\_GetNodeIdentifier

**)**

*Syntax* Std\_ReturnType Nm\_GetNodeIdentifier **(**

*Return value* Std\_ReturnType E\_OK: No error

uint8**\*** nmNodeIdPtr

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

<span id="page-68-5"></span>NetworkHandleType NetworkHandle,

*Parameters (out)* nmNodeIdPtr Pointer where node identifier out of the last successfully received

*Description* Get node identifier out of the last successfully received NM-message. The function <BusNm>\_

<span id="page-68-2"></span>**[SWS\_Nm\_00145]** dCaveats of [Nm\\_GetNodeIdentifier](#page-68-5): The **<BusNm>** and the

**Nm** itself are initialized correctly.c*[\(SRS\\_BSW\\_00101,](#page-15-1) [SRS\\_BSW\\_00416\)](#page-24-3)*

<span id="page-68-6"></span>NetworkHandleType NetworkHandle,

*Parameters (out)* nmNodeIdPtr Pointer where node identifier of the local node shall be copied to 5

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

NM-message shall be copied to

GetNodeIdentifier shall be called in case NmBusType is not set to NM\_BUSNM\_LOCALNM. (e.g. CanNm\_GetNodeIdentifier function is called if channel is configured as CAN).

NM-message has failed

<span id="page-68-3"></span>**[SWS\_Nm\_00039]** d

*Service ID [hex]* 0x0a

*Parameters (inout)* None

*Available via* Nm.h

<span id="page-68-1"></span>**8.3.3.6 Nm\_GetLocalNodeIdentifier**

*Service Name* Nm\_GetLocalNodeIdentifier

**)**

*Syntax* Std\_ReturnType Nm\_GetLocalNodeIdentifier **(**

uint8**\*** nmNodeIdPtr

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* NetworkHandle Identification of the NM-channel

c*[\(SRS\\_Nm\\_02505\)](#page-31-6)*

<span id="page-68-4"></span>**[SWS\_Nm\_00040]** d

*Service ID [hex]* 0x0b

*Parameters (inout)* None

69 of 105

*Sync/Async* Synchronous

*Sync/Async* Synchronous

E\_NOT\_OK: Getting of the node identifier of the local node has

E\_NOT\_OK: Checking of remote sleep indication bits has failed

NetworkHandle does not exist (development only) Module not yet initialized (development only)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

SleepIndication shall be called in case NmBusType is not set to NM\_BUSNM\_LOCALNM. (e.g. CanNm\_CheckRemoteSleepIndication function is called if channel is configured as CAN).

NetworkHandle does not exist (development only) Module not yet initialized (development only)

Identifier shall be called in case NmBusType is not set to NM\_BUSNM\_LOCALNM. (e.g. Can

Nm\_GetLocalNodeIdentifier function is called if channel is configured as CAN).

4

failed

*Description* Get node identifier configured for the local node. For that purpose <BusNm>\_GetLocalNode

<span id="page-69-1"></span>**[SWS\_Nm\_00147]** dCaveats of Nm\_GetLoclaNodeIdentifier: The **<BusNm>** and the **Nm** itself are initialized correctly.c*[\(SRS\\_BSW\\_00101,](#page-15-1) [SRS\\_BSW\\_00416\)](#page-24-3)*

*Return value* Std\_ReturnType E\_OK: No error

<span id="page-69-0"></span>**8.3.3.7 Nm\_CheckRemoteSleepIndication**

*Service Name* Nm\_CheckRemoteSleepIndication

**)**

*Syntax* Std\_ReturnType Nm\_CheckRemoteSleepIndication **(**

*Reentrancy* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in)* nmNetworkHandle Identification of the NM-channel

*Return value* Std\_ReturnType E\_OK: No error

<span id="page-69-5"></span>NetworkHandleType nmNetworkHandle, boolean**\*** nmRemoteSleepIndPtr

*Parameters (out)* nmRemoteSleepIndPtr Pointer where check result of remote sleep indication shall be copied to

*Description* Check if remote sleep indication takes place or not. For that purpose <BusNm>\_CheckRemote

<span id="page-69-2"></span>**[SWS\_Nm\_00149]** dCaveats of [Nm\\_CheckRemoteSleepIndication](#page-69-5): The **<BusNm>** and the **Nm** itself are initialized correctly.c*[\(SRS\\_BSW\\_00101,](#page-15-1) [SRS\\_-](#page-24-3)*

**[SWS\_Nm\_00290]** dIf [Nm\\_CheckRemoteSleepIndication](#page-69-5) is called with a network handle where NmPassiveModeEnabled is set to TRUE it shall not execute any func-

— AUTOSAR CONFIDENTIAL —

*Available via* Nm.h

c*[\(SRS\\_Nm\\_02508\)](#page-31-7)*

<span id="page-69-4"></span>**[SWS\_Nm\_00042]** d

*Service ID [hex]* 0x0d

*Parameters (inout)* None

*Available via* Nm.h

c*[\(SRS\\_Nm\\_02513\)](#page-32-0)*

<span id="page-69-3"></span>*[BSW\\_00416\)](#page-24-3)*

70 of 105

*Sync/Async* Synchronous

tionality and return with E\_NOT\_OK. If [NmDevErrorDetect](#page-91-1) is set to TRUE then it shall

<span id="page-70-5"></span>**[SWS\_Nm\_00150]** dConfiguration of [Nm\\_CheckRemoteSleepIndication](#page-69-5): This function is only available if [NmRemoteSleepIndEnabled](#page-95-1) is set to TRUE.c*[\(SRS\\_Nm\\_-](#page-30-0)*

raise the error NM\_E\_INVALID\_CHANNEL in this case.c*[\(SRS\\_Nm\\_00150\)](#page-30-0)*

<span id="page-70-6"></span>NetworkHandleType nmNetworkHandle,

to

*Description* Returns the state of the network management. The function <BusNm>\_GetState shall be

<span id="page-70-3"></span>**[SWS\_Nm\_00151]** dCaveats of [Nm\\_GetState](#page-70-6): The **<BusNm>** and the **Nm** itself are

— AUTOSAR CONFIDENTIAL —

function is called if channel is configured as CAN).

nmStatePtr Pointer where state of the network management shall be copied

E\_NOT\_OK: Getting of NM state has failed NetworkHandle does not exist (development only) Module not yet initialized (development only)

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

nmModePtr Pointer to the location where the mode of the network management shall be copied to

called in case NmBusType is not set to NM\_BUSNM\_LOCALNM. (e.g. CanNm\_GetState

Nm\_StateType**\*** nmStatePtr, Nm\_ModeType**\*** nmModePtr

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

*Return value* Std\_ReturnType E\_OK: No error

initialized correctly.c*[\(SRS\\_BSW\\_00101,](#page-15-1) [SRS\\_BSW\\_00416\)](#page-24-3)*

*[00150\)](#page-30-0)*

<span id="page-70-0"></span>**8.3.3.8 Nm\_GetState**

*Service Name* Nm\_GetState

*Service ID [hex]* 0x0e

*Parameters (inout)* None

*Available via* Nm.h

<span id="page-70-1"></span>**8.3.3.9 Nm\_GetVersionInfo**

c*[\(SRS\\_Nm\\_00050\)](#page-29-2)*

<span id="page-70-2"></span>**[SWS\_Nm\_00044]** d

71 of 105

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType Nm\_GetState **(**

**)**

<span id="page-70-4"></span>**[SWS\_Nm\_00043]** d

*Service Name* Nm\_GetVersionInfo

*Service ID [hex]* 0x0f

*Return value* None

*Available via* Nm.h

<span id="page-71-0"></span>**8.4 Call-back notifications**

task or in interrupt context.c*[\(SRS\\_BSW\\_00333\)](#page-18-3)*

<span id="page-71-1"></span>**8.4.1 Standard Call-back notifications**

<span id="page-71-2"></span>**8.4.1.1 Nm\_NetworkStartIndication**

*Service Name* Nm\_NetworkStartIndication

**)**

*Syntax* void Nm\_NetworkStartIndication **(**

<span id="page-71-4"></span>**[SWS\_Nm\_00154]** d

*Service ID [hex]* 0x11

*Parameters (inout)* None

72 of 105

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void Nm\_GetVersionInfo **(**

**)**

Std\_VersionInfoType**\*** nmVerInfoPtr

*Description* This service returns the version information of this module.

c*[\(SRS\\_BSW\\_00003,](#page-15-2) [SRS\\_BSW\\_00407,](#page-23-1) [SRS\\_BSW\\_00482\)](#page-28-3)*

*Parameters (out)* nmVerInfoPtr Pointer to where to store the version information of this module.

Callback notifications are called by the lower layer's bus-specific Network Management modules. For the Base functionality of Nm ( [section](#page-35-1) [7.1\)](#page-35-1) the call-backs shall be forwarded to the upper layer's ComM. For the NM Coordinator functionality of Nm ( [section](#page-35-2) [7.2\)](#page-35-2) the call-backs will provide indications used to control the NM Coordinator.

<span id="page-71-3"></span>**[SWS\_Nm\_00028]** dAll callbacks of the Nm shall assume that they can run either in

<span id="page-71-5"></span>NetworkHandleType nmNetworkHandle

5

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

4

*Description* Notification that a NM-message has been received in the Bus-Sleep Mode, what indicates that some nodes in the network have already entered the Network Mode.

<span id="page-72-5"></span>**[SWS\_Nm\_00155]** dThe indication through callback function [Nm\\_Network-](#page-71-5)[StartIndication](#page-71-5): shall be forwarded to **ComM** by calling the ComM\_Nm\_-

<span id="page-72-6"></span>NetworkHandleType nmNetworkHandle

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

*Description* Notification that the network management has entered Network Mode.

<span id="page-72-4"></span>**[SWS\_Nm\_00158]** dThe indication through callback function [Nm\\_NetworkMode](#page-72-6): shall be forwarded to **ComM** by calling the ComM\_Nm\_NetworkMode.c*[\(SRS\\_Nm\\_00051\)](#page-29-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*Parameters (out)* None *Return value* None

*Available via* Nm.h

<span id="page-72-0"></span>**8.4.1.2 Nm\_NetworkMode**

*Service Name* Nm\_NetworkMode

*Syntax* void Nm\_NetworkMode **(**

c*[\(SRS\\_BSW\\_00359,](#page-20-4) [SRS\\_Nm\\_00051\)](#page-29-1)*

**)**

<span id="page-72-2"></span>**[SWS\_Nm\_00156]** d

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

<span id="page-72-1"></span>**8.4.1.3 Nm\_BusSleepMode**

<span id="page-72-3"></span>**[SWS\_Nm\_00162]** d

73 of 105

*Sync/Async* Asynchronous *Reentrancy* Reentrant

c*[\(SRS\\_BSW\\_00359,](#page-20-4) [SRS\\_Nm\\_02513\)](#page-32-0)*

NetworkStartIndication.c*[\(SRS\\_Nm\\_02513\)](#page-32-0)*

*Service Name* Nm\_BusSleepMode

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

<span id="page-73-1"></span>**[SWS\_Nm\_00159]** d

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

Mode.c*[\(SRS\\_Nm\\_00051\)](#page-29-1)*

74 of 105

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*[00051\)](#page-29-1)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* void Nm\_BusSleepMode **(**

**)**

c*[\(SRS\\_BSW\\_00359,](#page-20-4) [SRS\\_Nm\\_00051\)](#page-29-1)*

<span id="page-73-0"></span>**8.4.1.4 Nm\_PrepareBusSleepMode**

*Service Name* Nm\_PrepareBusSleepMode

**)**

c*[\(SRS\\_BSW\\_00359,](#page-20-4) [SRS\\_Nm\\_00051\)](#page-29-1)*

*Syntax* void Nm\_PrepareBusSleepMode **(**

<span id="page-73-4"></span>NetworkHandleType nmNetworkHandle

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

*Description* Notification that the network management has entered Bus-Sleep Mode.

<span id="page-73-3"></span>**[SWS\_Nm\_00163]** dThe indication through callback function [Nm\\_BusSleepMode](#page-73-4): shall be forwarded to **ComM** by calling the ComM\_Nm\_BusSleepMode.c*[\(SRS\\_Nm\\_-](#page-29-1)*

<span id="page-73-5"></span>NetworkHandleType nmNetworkHandle

*Description* Notification that the network management has entered Prepare Bus-Sleep Mode.

<span id="page-73-2"></span>**[SWS\_Nm\_00161]** dThe indication through callback function [Nm\\_PrepareBus-](#page-73-5)[SleepMode](#page-73-5): shall be forwarded to **ComM** by calling ComM\_Nm\_PrepareBusSleep-

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

<span id="page-74-0"></span>**8.4.1.5 NM\_SynchronizeMode**

*Service Name* Nm\_SynchronizeMode

*Syntax* void Nm\_SynchronizeMode **(**

*Reentrancy* Reentrant but not for the same channel

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

*Description* Notification that the network management has entered Synchronize Mode.

<span id="page-74-4"></span>NetworkHandleType nmNetworkHandle

*Description* Notification that the network management has detected that all other nodes on the network are

<span id="page-74-3"></span>**[SWS\_Nm\_00277]** dConfiguration of [Nm\\_RemoteSleepIndication](#page-74-4): This function is only available if [NmRemoteSleepIndEnabled](#page-95-1) is set to TRUE.c*[\(SRS\\_Nm\\_00150\)](#page-30-0)*

The notification that all other nodes on the network are ready to enter Bus-Sleep Mode

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

ready to enter Bus-Sleep Mode.

is only needed for internal purposes of the NM Coordinator.

**)**

<span id="page-74-5"></span>NetworkHandleType nmNetworkHandle

<span id="page-74-6"></span>**[SWS\_Nm\_91002]** d

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

<span id="page-74-2"></span>**[SWS\_Nm\_00192]** d

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

75 of 105

c*[\(SRS\\_BSW\\_00359,](#page-20-4) [SRS\\_Nm\\_00052\)](#page-29-5)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-74-1"></span>**8.4.1.6 Nm\_RemoteSleepIndication**

*Service Name* Nm\_RemoteSleepIndication

**)**

*Syntax* void Nm\_RemoteSleepIndication **(**

c*()*

*Sync/Async* Asynchronous

**Note:** When *NM Coordinator functionality* is disabled [Nm\\_RemoteSleepIndication](#page-74-4)

<span id="page-75-5"></span>NetworkHandleType nmNetworkHandle

*Description* Notification that the network management has detected that not all other nodes on the network

<span id="page-75-4"></span>**[SWS\_Nm\_00278]** dConfiguration of [Nm\\_RemoteSleepCancellation](#page-75-5): This function is only available if [NmRemoteSleepIndEnabled](#page-95-1) is set to TRUE.c*[\(SRS\\_Nm\\_-](#page-30-0)*

The notification that not all other nodes on the network are longer ready to enter Bus-

**Note:** When *NM Coordinator functionality* is disabled [Nm\\_RemoteSleepCancella-](#page-75-5)

can be an empty function.

<span id="page-75-2"></span>**[SWS\_Nm\_00193]** d

*Service ID [hex]* 0x18

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

*[00150\)](#page-30-0)*

c*[\(SRS\\_BSW\\_00359,](#page-20-4) [SRS\\_Nm\\_02509\)](#page-31-8)*

[tion](#page-75-5) can be an empty function.

<span id="page-75-3"></span>**[SWS\_Nm\_00194]** d

*Service ID [hex]* 0x19

76 of 105

<span id="page-75-1"></span>**8.4.1.8 Nm\_SynchronizationPoint**

*Service Name* Nm\_SynchronizationPoint

**)**

*Syntax* void Nm\_SynchronizationPoint **(**

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-75-0"></span>**8.4.1.7 Nm\_RemoteSleepCancellation**

*Service Name* Nm\_RemoteSleepCancellation

**)**

*Syntax* void Nm\_RemoteSleepCancellation **(**

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

are longer ready to enter Bus-Sleep Mode.

Sleep Mode is only needed for internal purposes of the NM Coordinator.

NetworkHandleType nmNetworkHandle

<span id="page-75-6"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

4

*Description* Notification to the NM Coordinator functionality that this is a suitable point in time to initiate the

The notification that this is a suitable point in time to initiate the [coordinated shut-](#page-8-7)

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

coordinated shutdown on.

[down](#page-8-7) is only needed for internal purposes of the NM Coordinator.

<span id="page-76-5"></span>NetworkHandleType nmChannelHandle

*Description* Sets an indication, when the NM Coordinator Sleep Ready bit in the Control Bit Vector is set

**[SWS\_Nm\_00255]** dConfiguration of [Nm\\_CoordReadyToSleepIndication](#page-76-5): Op-

If [NmCoordinatorSyncSupport](#page-93-1) is set to TRUE , the Nm shall provide the API [Nm\\_-](#page-76-5)

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

<span id="page-76-2"></span>**[SWS\_Nm\_00254]** d

*Service ID [hex]* 0x1e

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

<span id="page-76-3"></span>**[SWS\_Nm\_00272]** d

tional

77 of 105

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_BSW\\_00359,](#page-20-4) [SRS\\_Nm\\_02516\)](#page-32-3)*

<span id="page-76-0"></span>**8.4.1.9 Nm\_CoordReadyToSleepIndication**

*Service Name* Nm\_CoordReadyToSleepIndication

**)**

<span id="page-76-4"></span>c*[\(SRS\\_BSW\\_00359,](#page-20-4) [SRS\\_Nm\\_02535\)](#page-33-0)*

*Syntax* void Nm\_CoordReadyToSleepIndication **(**

*Parameters (in)* nmChannelHandle Identification of the NM-channel

[CoordReadyToSleepIndication](#page-76-5).c*[\(SRS\\_Nm\\_00150\)](#page-30-0)*

<span id="page-76-1"></span>**8.4.1.10 Nm\_CoordReadyToSleepCancellation**

*Service Name* Nm\_CoordReadyToSleepCancellation

back to 0.

c*[\(SRS\\_BSW\\_00359,](#page-20-4) [SRS\\_Nm\\_02535\)](#page-33-0)*

<span id="page-77-0"></span>**8.4.2 Extra Call-back notifications**

**)**

*Service ID [hex]* 0x1f

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

have no specific usage.

<span id="page-77-2"></span>**[SWS\_Nm\_00112]** d

*Service ID [hex]* 0x15

78 of 105

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-77-1"></span>**8.4.2.1 Nm\_PduRxIndication**

*Service Name* Nm\_PduRxIndication

*Syntax* void Nm\_PduRxIndication **(**

**)**

tional

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Nm\_CoordReadyToSleepCancellation **(**

*Parameters (in)* nmChannelHandle Identification of the NM-channel

[CoordReadyToSleepCancellation](#page-77-4).c*[\(SRS\\_Nm\\_00150\)](#page-30-0)*

<span id="page-77-4"></span>NetworkHandleType nmChannelHandle

*Description* Cancels an indication, when the NM Coordinator Sleep Ready bit in the Control Bit Vector is set

<span id="page-77-3"></span>**[SWS\_Nm\_00273]** dConfiguration of [Nm\\_CoordReadyToSleepCancellation](#page-77-4): Op-

If [NmCoordinatorSyncSupport](#page-93-1) is set to TRUE , the Nm shall provide the API [Nm\\_-](#page-77-4)

The following call-back notifications are provided by NM Interface for OEM specific extensions of bus specific NM components and are not required by any AUTOSAR module. In the context of the Basic functionality and NM Coordinator functionality they

<span id="page-77-5"></span>NetworkHandleType nmNetworkHandle

5

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

4

The notification that an NM message has been received is only needed for OEM

<span id="page-78-2"></span>**[SWS\_Nm\_00164]** dConfiguration of [Nm\\_PduRxIndication](#page-77-5): This function is only

available if [NmPduRxIndicationEnabled](#page-94-1) is set to TRUE.c*[\(SRS\\_Nm\\_00150\)](#page-30-0)*

<span id="page-78-4"></span>NetworkHandleType nmNetworkHandle, Nm\_StateType nmPreviousState, Nm\_StateType nmCurrentState

*Description* Notification that the state of the lower layer <BusNm> has changed.

nmNetworkHandle Identification of the NM-channel nmPreviousState Previous state of the NM-channel

nmCurrentState Current (new) state of the NM-channel

The notification that the state of the bus-specific NM has changed is only needed for

<span id="page-78-3"></span>**[SWS\_Nm\_00165]** dConfiguration of [Nm\\_StateChangeNotification](#page-78-4): This function is only available if [NmStateChangeIndEnabled](#page-95-2) is set to TRUE.c*[\(SRS\\_Nm\\_-](#page-30-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

c*[\(SRS\\_BSW\\_00359\)](#page-20-4)*

<span id="page-78-1"></span>**[SWS\_Nm\_00114]** d

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

c*[\(SRS\\_BSW\\_00359,](#page-20-4) [SRS\\_Nm\\_00050\)](#page-29-2)*

OEM specific extensions of the NM Coordinator.

*Parameters (in)*

*[00150\)](#page-30-0)*

79 of 105

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Description* Notification that a NM message has been received.

specific extensions of the *NM Coordinator*.

<span id="page-78-0"></span>**8.4.2.2 Nm\_StateChangeNotification**

*Service Name* Nm\_StateChangeNotification

**)**

*Syntax* void Nm\_StateChangeNotification **(**

<span id="page-79-0"></span>**8.4.2.3 Nm\_RepeatMessageIndication**

*Service Name* Nm\_RepeatMessageIndication

**)**

received.

c*[\(SRS\\_BSW\\_00359,](#page-20-4) [SRS\\_Nm\\_00153\)](#page-30-3)*

<span id="page-79-1"></span>**8.4.2.4 Nm\_TxTimeoutException**

*Service Name* Nm\_TxTimeoutException

*Syntax* void Nm\_TxTimeoutException **(**

**)**

*Parameters (in)* nmNetworkHandle –

*Syntax* void Nm\_RepeatMessageIndication **(**

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

NetworkHandleType nmNetworkHandle

*Description* Service to indicate that an NM message with set Repeat Message Request Bit has been

The notification that an NM message with the set Repeat Message Bit has been re-

ceived is only needed for OEM specific extensions of the NM Coordinator.

NetworkHandleType nmNetworkHandle

The notification that an attempt to send an NM message failed is only needed for OEM

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*Description* Service to indicate that an attempt to send an NM message failed.

<span id="page-79-2"></span>**[SWS\_Nm\_00230]** d

*Service ID [hex]* 0x1a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

<span id="page-79-3"></span>**[SWS\_Nm\_00234]** d

*Service ID [hex]* 0x1b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

specific extensions of the Nm.

c*[\(SRS\\_BSW\\_00359\)](#page-20-4)*

80 of 105

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-80-0"></span>**8.4.2.5 Nm\_CarWakeUpIndication**

*Service Name* Nm\_CarWakeUpIndication

<span id="page-80-7"></span>c*[\(SRS\\_BSW\\_00359,](#page-20-4) [SRS\\_Nm\\_02503\)](#page-31-2)*

[UpIndication](#page-80-8).c*[\(SRS\\_Nm\\_00150\)](#page-30-0)*

<span id="page-80-1"></span>**8.5 Scheduled functions**

*[BSW\\_00450\)](#page-26-0)*

<span id="page-80-2"></span>**8.5.1 Nm\_MainFunction**

<span id="page-80-5"></span>**[SWS\_Nm\_00118]** d

81 of 105

*NM Coordinator functionality*.c*[\(SRS\\_BSW\\_00373\)](#page-21-3)*

**)**

*Syntax* void Nm\_CarWakeUpIndication **(**

<span id="page-80-8"></span>NetworkHandleType nmChannelHandle

*Description* This function is called by a <Bus>Nm to indicate reception of a CWU request.

**[SWS\_Nm\_00251]** dConfiguration of [Nm\\_CarWakeUpIndication](#page-80-8): Optional

<span id="page-80-4"></span>only needed to implement the NM Coordinator functionality (Chapter 7.2).

If [NmCarWakeUpRxEnabled](#page-92-1) is TRUE, The Nm shall provide the API [Nm\\_CarWake-](#page-80-8)

Since the Base functionality (Chapter 7.1) does not contain any logic that needs to be invoked outside the scope of call from the upper or lower layer, the main function is

**[SWS\_Nm\_00020]** dA scheduled main function shall only contain logic related to the

<span id="page-80-6"></span>**[SWS\_Nm\_00121]** dIn case the main function is called before the Nm has been initialized, the main function shall immediately return without yielding an error.c*[\(SRS\\_-](#page-26-0)*

**Rationale**: In case the NM Coordinator functionality is not used and/or disabled, calling

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

the main function shall not yield in an error, but nothing should be performed.

*Parameters (in)* nmChannelHandle Identification of the NM-channel

<span id="page-80-3"></span>**[SWS\_Nm\_00250]** d

*Service ID [hex]* 0x1d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Nm.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

entered Bus-Sleep Mode. This callback function should perform a transition of the hardware and

the Bus Sleep Mode, what indicates that some nodes in the network have already entered the

entered Prepare Bus-Sleep Mode. Reentrancy: Reentrant (but not for the same NM-Channel)

busses, AND not all coordinated busses have indicated bus sleep state, AND on at least on one of the coordinated busses NM is restarted, THEN the NM Interface shall call the callback function ComM\_ Nm\_RestartIndication with the nmNetworkHandle of the channels which have already indicated bus

transceiver to bus-sleep mode.

entered Network Mode.

Network Mode.

sleep state.

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*Service Name* Nm\_MainFunction

*Service ID [hex]* 0x10

*Available via* SchM\_Nm.h

<span id="page-81-0"></span>**8.6 Expected interfaces**

<span id="page-81-1"></span>**8.6.1 Mandatory Interfaces**

c*[\(SRS\\_Nm\\_02515,](#page-32-2) [SRS\\_Nm\\_02536\)](#page-34-1)*

82 of 105

<span id="page-81-3"></span>**[SWS\_Nm\_00119]** d

*Syntax* void Nm\_MainFunction **(**

c*[\(SRS\\_BSW\\_00424,](#page-25-0) [SRS\\_BSW\\_00425\)](#page-25-1)*

<span id="page-81-4"></span>void **)**

[MainFunction](#page-81-4) API shall be available.c*[\(SRS\\_Nm\\_00150\)](#page-30-0)*

This chapter lists all interfaces required from other modules.

This chapter lists all interfaces required from other modules.

*API Function Header File Description*

*Description* This function implements the processes of the NM Interface, which need a fix cyclic scheduling.

<span id="page-81-2"></span>**[SWS\_Nm\_00279]** dIf [NmCoordinatorSupportEnabled](#page-93-0) is set to TRUE, the [Nm\\_-](#page-81-4)

ComM\_Nm\_BusSleepMode ComM\_Nm.h Notification that the network management has

ComM\_Nm\_NetworkMode ComM\_Nm.h Notification that the network management has

ComM\_Nm\_PrepareBusSleepMode ComM\_Nm.h Notification that the network management has

ComM\_Nm\_RestartIndication ComM\_Nm.h If NmIf has started to shut down the coordinated

— AUTOSAR CONFIDENTIAL —

ComM\_Nm\_NetworkStartIndication ComM\_Nm.h Indication that a NM-message has been received in

triggers the transition from Bus-Sleep Mode or Prepare Bus Sleep Mode to the Network Mode in

Caveats: CanNm is initialized correctly.

object identified by SignalId with the signal referenced by the SignalDataPtr parameter.

from Bus-Sleep Mode to the Network Mode without

the transition from Bus-Sleep Mode or Prepare Bus Sleep Mode to the Network Mode in Repeat

Caveats: UdpNm is initialized correctly.

Repeat Message State.

requesting the network.

Message State.

This chapter defines all interfaces that are required to fulfill an optional functionality of

BswM\_Nm\_CarWakeUpIndication BswM\_Nm.h Function called by Nm to indicate a CarWakeup. CanNm\_PassiveStartUp CanNm.h Passive startup of the AUTOSAR CAN NM. It

Com\_SendSignal Com.h The service Com\_SendSignal updates the signal

FrNm\_PassiveStartUp FrNm.h Initiates the Passive Startup of the FlexRay NM. J1939Nm\_PassiveStartUp J1939Nm.h Passive startup of the NM. It triggers the transition

UdpNm\_PassiveStartUp UdpNm.h Passive startup of the AUTOSAR UdpNm. It triggers

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of these kind of inter-

NetworkHandleType nmNetworkHandle

5

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

<span id="page-82-0"></span>**8.6.2 Optional Interfaces**

c*[\(SRS\\_Nm\\_00150,](#page-30-0) [SRS\\_Nm\\_02515\)](#page-32-2)*

faces are not fixed because they are configurable.

<span id="page-82-1"></span>**8.6.3 Configurable Interfaces**

<span id="page-82-2"></span>**8.6.3.1 NmCarWakeUpCallout**

*Service Name* <NmCarWakeUpCallout>

*Syntax* void <NmCarWakeUpCallout> **(**

**)**

<span id="page-82-4"></span>**[SWS\_Nm\_00291]** d

83 of 105

<span id="page-82-3"></span>the module.

**[SWS\_Nm\_00166]** d

4

For details refer to the chapter 5.1.8 "Version Check" in [\[2,](#page-9-4) SWS\_BSWGeneral].

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

*Description* Callout function to be called by Nm\_CarWakeUpIndication()

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_Nm\\_02504\)](#page-31-4)*

84 of 105

<span id="page-83-0"></span>**8.7 Version Check**

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Available via* Nm\_Externals.h

The role of the *Basic functionality* of the **Nm** is to act as a dispatcher of functions between the ComM and the Bus Specific NM modules. Therefore, no sequence diagram

Figure shows the sequence diagram for the shutdown of network of the *NM*

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

<span id="page-84-0"></span>**9 Sequence diagrams**

<span id="page-84-2"></span>**9.2 Seq of NM Coordinator functionality**

<span id="page-84-1"></span>**9.1 Basic functionality**

*Coordinator* functionality.

is provided.

85 of 105

«module» CanNm

Network Mode Normal Operation

Repetition cycle boundary()

Repetition cycle boundary()

Last repetition cycle finished()

Prepare Bus-Sleep Mode

Bus-Sleep Mode

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

Network Mode Ready Sleep

> Timer expires ()

> Timer expires ()

«module» FrNm

Network Mode Normal Operation

Network Mode Ready Sleep

Bus Sleep Mode

CanNm\_RequestBusSynchronization(Std\_ReturnType,

FrSM\_RequestComMode(ComM\_ModeType,

CanNm\_NetworkRelease(Std\_ReturnType,

Nm\_PrepareBusSleepMode(NetworkHandleType)

Nm\_BusSleepMode(NetworkHandleType)

**Figure 9.1: Nm Coordination**

— AUTOSAR CONFIDENTIAL —

CanSM\_RequestComMode(Std\_ReturnType, NetworkHandleType, ComM\_ModeType)

CanSM\_RequestComMode(Std\_ReturnType, NetworkHandleType, ComM\_ModeType)

NetworkHandleType)

()

Shutdown timer expires

FrNm\_NetworkRelease(Std\_ReturnType,

Start shutdown timers()

Nm\_RemoteSleepIndication (NetworkHandleType)

FrNm\_RequestBusSynchronization(Std\_ReturnType,

Nm\_BusSleepMode(NetworkHandleType)

Shutdown timer expires

NetworkHandleType)

NetworkHandleType)

()

NetworkHandleType)

NetworkHandleType)

Nm\_SynchronizationPoint (NetworkHandleType)

Nm\_RemoteSleepIndication (NetworkHandleType)

«module» ComM

 

Nm\_NetworkRelease(Std\_ReturnType,

 

par synchronous NM shutdown

[FlexRay]

-

 

 - 

NetworkHandleType)

[CAN]

ComM\_Nm\_BusSleepMode (NetworkHandleType)

ComM\_Nm\_PrepareBusSleepMode

(NetworkHandleType)

ComM\_Nm\_BusSleepMode (NetworkHandleType)

86 of 105

«module» Nm

AUTOSAR CP R19-11

«module» FrSm

«module» CanSM

<span id="page-86-0"></span>**10 Configuration specification**

[10.5](#page-103-1) specifies published information of the Nm.

<span id="page-86-1"></span>**10.1 How to read this chapter**

<span id="page-86-2"></span>**10.2 Configuration parameters**

SWS\_BSWGeneral]

87 of 105

The following chapter contains tables of all configuration parameters and switches used to determine the functional units of the Generic Network Management Interface.

In general, this chapter defines configuration parameters and their clustering into containers. [section](#page-86-1) [10.1](#page-86-1) describes fundamentals. [section](#page-86-2) [10.2,](#page-86-2) [section](#page-87-1) [10.3](#page-87-1) and [section](#page-96-0) [10.4](#page-96-0) specifies the structure (containers) and the parameters of the Nm. The [section](#page-103-1)

> CanNm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrNm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

UdpNm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939Nm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

+module

**Figure 10.1: Network Management Overview**

For details refer to the [\[2,](#page-9-4) chapter 10.1 "Introduction to configuration specification" in

The following Chapters summarize all configuration parameters for the Nm. The de-

Note that the behavior and configuration of Nm is closely dependent on the behavior

— AUTOSAR CONFIDENTIAL —

tailed meanings of most parameters are described in [chapter](#page-35-0) [7](#page-35-0) and [chapter](#page-58-0) [8.](#page-58-0)

and configuration of the different bus specific NM modules used.

+module

+module

+module

The default values of configuration parameters are denoted as bold.

AUTOSARParameterDefinition: EcucDefinitionCollection

of the bus channel(s). The channel parameter shall be harmonized within the whole communication stack.

> NmGlobalConstants: EcucParamConfContainerDef

> NmGlobalProperties: EcucParamConfContainerDef

> NmGlobalFeatures: EcucParamConfContainerDef

NmEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

<span id="page-87-0"></span>**10.2.1 Nm**

**Support**

**Variants**

**Post-Build Variant**

**Supported Config**

**Included Containers**

**Module SWS Item** ECUC\_Nm\_00243

Nm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

**Module Description** The Generic Network Management Interface module

VARIANT-LINK-TIME, VARIANT-PRE-COMPILE

parameters of the Nm Interface.

+subContainer

+subContainer

+subContainer

+reference

<span id="page-87-3"></span>Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

[NmChannelConfig](#page-96-3) 1..\* This container contains the configuration (parameters)

NmGlobalConfig: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

NmChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Figure 10.2: Nm configuration container overview**

— AUTOSAR CONFIDENTIAL —

[NmGlobalConfig](#page-87-3) 1 This container contains all global configuration

<span id="page-87-4"></span>false

**Container Name Multiplicity Scope / Dependency**

+container

+container

<span id="page-87-1"></span>**10.3 Global configurable parameters**

**SWS Item** [ECUC\_Nm\_00196] **Container Name** NmGlobalConfig

<span id="page-87-2"></span>**10.3.1 NmGlobalConfig**

**Parent Container** [Nm](#page-87-4)

88 of 105

**Module Name** Nm

**Description** This container contains all global configuration parameters of the Nm

**Description** Reference to EcucPartition, where Nm module is assigned to.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

Interface.

**Name** NmEcucPartitionRef [ECUC\_Nm\_00245]

atp.Status=draft

**Tags:**

false

false

**Container Name Multiplicity Scope / Dependency**

**Type** Reference to EcucPartition

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

**Scope / Dependency** scope: local

[NmGlobalConstants](#page-89-1) 1 [NmGlobalFeatures](#page-91-2) 1 [NmGlobalProperties](#page-90-2) 1

**Multiplicity**

**Multiplicity**

**Value**

**Class**

89 of 105

**Parent Container** [NmGlobalConfig](#page-87-3)

min = 1 max = 255

NmGlobalConstants: EcucParamConfContainerDef

+subContainer +parameter

NmGlobalProperties: EcucParamConfContainerDef

NmGlobalFeatures: EcucParamConfContainerDef

<span id="page-89-1"></span>**Figure 10.3: NmGlobalConfig overview**

— AUTOSAR CONFIDENTIAL —

+subContainer +parameter

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

+parameter

NmVersionInfoApi: EcucBooleanParamDef defaultValue = false

NmCycletimeMainFunction: EcucFloatParamDef

NmDevErrorDetect: EcucBooleanParamDef defaultValue = false

NmUserDataEnabled: EcucBooleanParamDef

NmComControlEnabled: EcucBooleanParamDef

NmStateChangeIndEnabled: EcucBooleanParamDef

NmCarWakeUpRxEnabled: EcucBooleanParamDef defaultValue = false

NmCarWakeUpCallout: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

NmCoordinatorSyncSupport: EcucBooleanParamDef

NmPduRxIndicationEnabled: EcucBooleanParamDef

NmNumberOfChannels: EcucIntegerParamDef

NmGlobalConfig: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

NmRemoteSleepIndEnabled: EcucBooleanParamDef

NmCoordinatorSupportEnabled: EcucBooleanParamDef defaultValue = false

+parameter

+subContainer

+parameter

+parameter

+parameter

NmBusSynchronizationEnabled: EcucBooleanParamDef

NmGlobalCoordinatorTime: EcucFloatParamDef

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-89-0"></span>**10.3.2 NmGlobalConstants**

**Configuration Parameters**

**Description**

90 of 105

**SWS Item** [ECUC\_Nm\_00198] **Container Name** NmGlobalConstants **Parent Container** [NmGlobalConfig](#page-87-3)

**Name** NmNumberOfChannels [ECUC\_Nm\_00201]

**Description** Number of NM channels allowed within one ECU.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** NmCycletimeMainFunction [ECUC\_Nm\_00205]

<span id="page-90-2"></span><span id="page-90-1"></span>Interface in seconds.

**Description** The period between successive calls to the Main Function of the NM

**Post-build time** –

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Parent Container** [NmGlobalConstants](#page-89-1)

**Type** EcucIntegerParamDef

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Description**

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

91 of 105

<span id="page-90-0"></span>**10.3.3 NmGlobalProperties**

**Configuration Parameters**

**Multiplicity** 0..1

**Range** ]0 .. INF[

**SWS Item** [ECUC\_Nm\_00199] **Container Name** NmGlobalProperties **Parent Container** [NmGlobalConfig](#page-87-3)

**Parent Container** [NmGlobalProperties](#page-90-2)

**Type** EcucFloatParamDef

false

false

**Value**

**Class**

**Range** 1 .. 255

**Scope / Dependency** scope: local

dependency: If NmCoordinatorSupportEnabled is set to TRUE, then

the NmCycletimeMainFunction shall be configured.

<span id="page-91-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

<span id="page-91-2"></span>Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Link time** – **Post-build time** –

**Description** Pre-processor switch for enabling Version Info API support.

**Link time** – **Post-build time** –

**Description** Switches the development error detection and notification on or off.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Description**

92 of 105

<span id="page-91-0"></span>**10.3.4 NmGlobalFeatures**

**Configuration Parameters**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Nm\_00200] **Container Name** NmGlobalFeatures **Parent Container** [NmGlobalConfig](#page-87-3)

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [NmGlobalProperties](#page-90-2)

**Type** EcucBooleanParamDef

false

**Parent Container** [NmGlobalProperties](#page-90-2)

**Type** EcucBooleanParamDef

false

**Name** NmVersionInfoApi [ECUC\_Nm\_00204]

**Name** NmDevErrorDetect [ECUC\_Nm\_00203]

**Name** NmBusSynchronizationEnabled [ECUC\_Nm\_00208]

**Description** Pre-processor switch for enabling bus synchronization support of the

**Pre-compile time** X All Variants

<span id="page-92-0"></span>dependency: This parameter must be enabled if NmCoordinatorSupportEnabled is enabled.

**Description** Name of the callout function to be called if Nm\_CarWakeUpIndication()

BswM\_Nm\_CarWakeUpIndication.

**Post-build time** –

**Post-build time** –

**Description** Enables or disables CWU detection. FALSE - CarWakeUp not

supported TRUE - CarWakeUp supported

— AUTOSAR CONFIDENTIAL —

**Name** NmCarWakeUpRxEnabled [ECUC\_Nm\_00235]

is called. If this parameter is not configured, the Nm will call

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-92-1"></span>dependency: only available if NmCarWakeUpRxEnabled == TRUE

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Link time** – **Post-build time** –

<BusNm>s. This feature is required for NM Coordinator nodes only.

**Parent Container** [NmGlobalFeatures](#page-91-2)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value**

93 of 105

**Default Value** false

**Parent Container** [NmGlobalFeatures](#page-91-2)

**Type** EcucBooleanParamDef

false

**Parent Container** [NmGlobalFeatures](#page-91-2)

**Type** EcucFunctionNameDef

false

false

false

**Name** NmCarWakeUpCallout [ECUC\_Nm\_00234]

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

<span id="page-93-2"></span>**Post-build time** –

<span id="page-93-0"></span>**Link time** – **Post-build time** –

**Name** NmCoordinatorSupportEnabled [ECUC\_Nm\_00206]

**Description** Pre-processor switch for enabling NM Coordinator support.

**Link time** – **Post-build time** –

**Name** NmCoordinatorSyncSupport [ECUC\_Nm\_00240]

**Description** Enables/disables the coordinator synchronisation support.

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

<span id="page-93-1"></span>NmPassiveModeEnabled set to FALSE.

**Description** Pre-processor switch for enabling the Communication Control support.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only valid if at least one NM channel exists which has

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Link time** X VARIANT-LINK-TIME

**Name** NmComControlEnabled [ECUC\_Nm\_00210]

**Value Configuration**

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parent Container** [NmGlobalFeatures](#page-91-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

94 of 105

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [NmGlobalFeatures](#page-91-2)

**Type** EcucBooleanParamDef

false

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [NmGlobalFeatures](#page-91-2)

**Type** EcucBooleanParamDef

false

**Class**

dependency: NmCoordinatorSyncSupport shall only be valid if

and coordinated NM-Cluster. Note:This includes nested connections.

<span id="page-94-0"></span>NmCoordinatorSupportEnabled is TRUE.

**Description** This parameter defines the maximum shutdown time of a connected

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-94-1"></span>NmCoordinatorSupportEnabled is TRUE.

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

dependency: NmGlobalCoordinatorTime shall only be valid if

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** NmPduRxIndicationEnabled [ECUC\_Nm\_00214]

**Description** Pre-processor switch for enabling the PDU Rx Indication.

**Link time** – **Post-build time** –

**Name** NmGlobalCoordinatorTime [ECUC\_Nm\_00237]

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

95 of 105

**Parent Container** [NmGlobalFeatures](#page-91-2)

**Type** EcucBooleanParamDef

false

**Parent Container** [NmGlobalFeatures](#page-91-2)

**Type** EcucFloatParamDef

false

false

<span id="page-95-1"></span>This feature is required for a Gateway or Nm Coordinator functionality.

Note that this feature should not be used if all NM channels have

dependency: If NmCoordinatorSupportEnabled == TRUE then

**Name** NmRemoteSleepIndEnabled [ECUC\_Nm\_00207]

Passive Mode enabled.

**Description** Pre-processor switch for enabling Remote Sleep Indication support.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** NmStateChangeIndEnabled [ECUC\_Nm\_00215]

change notification.

<span id="page-95-2"></span>NmRemoteSleepIndEnabled = TRUE

**Description** Pre-processor switch for enabling the Network Management state

<span id="page-95-0"></span>**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Parent Container** [NmGlobalFeatures](#page-91-2)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Parent Container** [NmGlobalFeatures](#page-91-2)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parent Container** [NmGlobalFeatures](#page-91-2)

**Type** EcucBooleanParamDef

false

false

**Name** NmUserDataEnabled [ECUC\_Nm\_00211]

**Description** Pre-processor switch for enabling User Data support.

**Link time** – **Post-build time** –

false

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

96 of 105

**Value Configuration**

**Value**

**Class**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**No Included Containers**

<span id="page-96-1"></span>**10.4.1 NmChannelConfig**

**Parent Container** [Nm](#page-87-4)

**Configuration Parameters**

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

97 of 105

<span id="page-96-0"></span>**10.4 Channel configurable parameters**

**Description** This container contains the configuration (parameters) of the bus

**Description** This parameter indicates whether a NM channel - part of a Nm

Coordination cluster - will be coordinated actively

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

this channel belongs to a Coordination cluster (see

— AUTOSAR CONFIDENTIAL —

ECUC\_Nm\_00221). Value cannot be set to FALSE in case BusNmType is set to NM\_BUSNM\_LOCALNM (i.e. no passive

dependency: If the NmCoordinatorSyncSupport is set to true this feature is available. Only one channel per Coordination cluster can have NmActiveCoordinator = FALSE. This parameter is mandatory if

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

coordination for this type).

<span id="page-96-2"></span>whole communication stack.

**Name** NmActiveCoordinator [ECUC\_Nm\_00236]

FALSE).

false

false

<span id="page-96-3"></span>channel(s). The channel parameter shall be harmonized within the

(NmActiveCoordinator = TRUE) or passively (NmActiveCoordinator =

**SWS Item** [ECUC\_Nm\_00197] **Container Name** NmChannelConfig

**Parent Container** [NmChannelConfig](#page-96-3)

**Type** EcucBooleanParamDef

<span id="page-97-0"></span>be absolutely decided by the local node only and that no other nodes

If this parameter is set to TRUE, the Nm shall assume that the channel

Nm\_RemoteSleepIndication or Nm\_RemoteSleepCancellation will be

If this parameter is set to FALSE, the Nm shall not assume that the

**Name** NmChannelSleepMaster [ECUC\_Nm\_00227]

can oppose that decision.

Nm\_RemoteSleepCancellation.

**Post-build time** –

**Description** This parameter indicates whether on a NM channel user data is

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

<Bus>NmComUserDataSupport

— AUTOSAR CONFIDENTIAL —

accessed via Com signals or by SetUserData API.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: NmComUserDataSupport shall be equal to

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

this parameter is not valid.

**Name** NmComUserDataSupport [ECUC\_Nm\_00241]

**Description** This parameter shall be set to indicate if the sleep of this network can

is always ready to go to sleep and that no calls to

made from the <BusNm> representing this channel.

network is ready to sleep until a call has been made to

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: If the parameter NmCoordClusterIndex is not defined,

**Link time** X VARIANT-LINK-TIME

**Parent Container** [NmChannelConfig](#page-96-3)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Parent Container** [NmChannelConfig](#page-96-3)

**Type** EcucBooleanParamDef

false

false

**Multiplicity** 0..1

**Default Value** false

**Scope / Dependency** scope: local

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

98 of 105

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Name** NmCoordClusterIndex [ECUC\_Nm\_00221]

**Description** If this parameter is undefined for a channel, the corresponding bus

**Post-build time** –

**Post-build time** –

**Description** This parameter indicates whether a NM channel is active,e.g. can

**Name** NmPassiveModeEnabled [ECUC\_Nm\_00242]

**Name** NmStateReportEnabled [ECUC\_Nm\_00231]

<span id="page-98-0"></span>does not belong to an NM coordination cluster.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

request communication and keep the bus awake, or passive, e.g. can

NmPassiveModeEnabled = FALSE; NmPassiveModeEnabled shall be

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

dependency: If NmCoordClusterIndex is defined than NmPassiveModeEnabled has to be FALSE for this channel.

just be woken up and kept awake by other ECUs.

**Pre-compile time** X All Variants

dependency: if ComMNmVariant == FULL then

<span id="page-98-1"></span>equal to <Bus>NmPassiveModeEnabled

**Description** Specifies if the NMS shall be set for the corresponding network. false: No NMS shall be set true: The NMS shall be set

— AUTOSAR CONFIDENTIAL —

**Link time** – **Post-build time** –

**Parent Container** [NmChannelConfig](#page-96-3)

**Type** EcucIntegerParamDef

false

false

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: local

**Parent Container** [NmChannelConfig](#page-96-3)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Parent Container** [NmChannelConfig](#page-96-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default Value**

99 of 105

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [NmChannelConfig](#page-96-3)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Parent Container** [NmChannelConfig](#page-96-3)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

100 of 105

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

false

**Pre-compile time** X All Variants

dependency: only available if NmStatChangeIndEnabled and

for the NM coordination cluster which it belongs to. The network is expected to call Nm\_SynchronizationPoint() at regular intervals.

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: If the parameter NmCoordClusterIndex is not defined, this parameter is not valid. Only one network can be configured as synchronizing network (NmSynchronizingNetwork = TRUE) per coordination cluster (same NmCoordClusterIndex value per channel).

NmActiveCoordinator is true for all networks which have the same

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

NmSynchronizingNetwork can only be set to true if

<span id="page-99-0"></span>NmComUserDataSupport are configured to TRUE.

**Description** If this parameter is true, then this network is a synchronizing network

**Post-build time** –

NmCoordClusterIndex.

**Name** NmComMChannelRef [ECUC\_Nm\_00217]

**Type** Symbolic name reference to ComMChannel

false

**Description** Reference to the corresponding ComM Channel.

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Link time** – **Post-build time** –

**Name** NmSynchronizingNetwork [ECUC\_Nm\_00223]

**Value**

**Class**

**Name** NmStateReportSignalRef [ECUC\_Nm\_00232]

**Type** Symbolic name reference to ComSignal

false

false

**Container Name Multiplicity Scope / Dependency**

**Description** Reference to the signal for setting the NMS by calling

<span id="page-100-0"></span>Com\_SendSignal for the respective channel.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

dependency: Signal must be configured in COM. Only available if

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

NmStateReportEnabled == true

**Parent Container** [NmChannelConfig](#page-96-3)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

**Scope / Dependency** scope: local

[NmBusType](#page-101-1) 1

**Multiplicity**

**Multiplicity**

**Value**

**Class**

101 of 105

+destination

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

NmComMChannelRef: EcucReferenceDef requiresSymbolicNameValue = true

NmCoordClusterIndex: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 255

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

NmSynchronizingNetwork: EcucBooleanParamDef

NmActiveCoordinator: EcucBooleanParamDef

NmChannelSleepMaster: EcucBooleanParamDef

NmComUserDataSupport: EcucBooleanParamDef

NmGenericBusNmConfig: EcucParamConfContainerDef

+choice

NmGenericBusNmPrefix: EcucStringParamDef

+parameter

NmStateReportEnabled: EcucBooleanParamDef

NmStateReportSignalRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+parameter

+reference

**SWS Item** [ECUC\_Nm\_00218]

**Container Name** NmBusType **Parent Container** [NmChannelConfig](#page-96-3)

<span id="page-101-0"></span>**10.4.2 NmBusType**

**Configuration Parameters**

**Description**

102 of 105

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

NmChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

AUTOSAR CP R19-11

NmStandardBusType: EcucEnumerationParamDef

ComSignal: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

NmStandardBusNmConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

+parameter

NmPassiveModeEnabled: EcucBooleanParamDef

NmBusType: EcucChoiceContainerDef

+parameter

NmGenericBusNmShutdownTime: EcucFloatParamDef

<span id="page-101-1"></span>+destination

min = 0 max = INF

**Figure 10.4: NmChannelConfig overview**

— AUTOSAR CONFIDENTIAL —

+parameter

**Container Choices**

[NmStandardBusNm](#page-103-2)

[Config](#page-103-2)

**Description**

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

[NmGenericBusNmConfig](#page-102-2) 0..1

<span id="page-102-0"></span>**10.4.3 NmGenericBusNmConfig**

**Parent Container** [NmBusType](#page-101-1)

**Configuration Parameters**

**Multiplicity** 1

**SWS Item** [ECUC\_Nm\_00225] **Container Name** NmGenericBusNmConfig

**Parent Container** [NmGenericBusNmConfig](#page-102-2)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

103 of 105

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Parent Container** [NmGenericBusNmConfig](#page-102-2)

false

**Type** EcucFloatParamDef

false

**Container Name Multiplicity Scope / Dependency**

<span id="page-102-2"></span>0..1

**Name** NmGenericBusNmPrefix [ECUC\_Nm\_00219]

**Description** The prefix which identifies the generic <BusNm>. This will be used to

"\_" character in the API call name.

<span id="page-102-1"></span>**Post-build time** –

**Description** This parameter shall be used to calculate shutdown delay time.

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Name** NmGenericBusNmShutdownTime [ECUC\_Nm\_00239]

determine the API name to be called by Nm for the provided interfaces of the <BusNm>. This string will used for the module prefix before the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**No Included Containers**

**Description**

<span id="page-103-0"></span>**10.4.4 NmStandardBusNmConfig**

**Parent Container** [NmBusType](#page-101-1)

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: local

<span id="page-103-1"></span>**10.5 Published Information**

**Value**

**Class**

104 of 105

**SWS Item** [ECUC\_Nm\_00226]

**Container Name** NmStandardBusNmConfig

**Parent Container** [NmStandardBusNmConfig](#page-103-2)

**Type** EcucEnumerationParamDef

**Name** NmStandardBusType [ECUC\_Nm\_00220]

**Range** NM\_BUSNM\_CANNM CAN bus

false

**Description** Identifies the bus type of the channel for standard AUTOSAR

**Post-build time** –

defined (i.e channel is coordinated).

For details refer to the chapter 10.3 "Published Information" in [\[2,](#page-9-4) SWS\_BSWGeneral].

— AUTOSAR CONFIDENTIAL —

NM\_BUSNM\_FRNM FlexRay bus

NM\_BUSNM\_J1939NM J1939 bus (address claiming) NM\_BUSNM\_LOCALNM Local Bus (e.g. LIN bus) NM\_BUSNM\_UDPNM Ethernet bus (using UDP)

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: Configuring value to NM\_BUSNM\_LOCALNM is only allowed if NmCoordClusterIndex for the corresponding channel is

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface

**Link time** X VARIANT-LINK-TIME

<span id="page-103-2"></span><BusNm>s and is used to determine which set of API calls to be called by Nm for the <BusNm>s. Note: The Ethernet bus' NM is UdpNm !

<span id="page-104-0"></span>**A Not applicable requirements**

*[BSW\\_00481\)](#page-28-11)*

105 of 105

<span id="page-104-1"></span>**[SWS\_Nm\_00999] Not applicable requirements** dThese requirements are not applicable to this specification.c*[\(SRS\\_Nm\\_00043,](#page-28-4) [SRS\\_Nm\\_00052,](#page-29-5) [SRS\\_Nm\\_-](#page-29-6) [00053,](#page-29-6) [SRS\\_Nm\\_00054,](#page-29-7) [SRS\\_Nm\\_00137,](#page-29-8) [SRS\\_Nm\\_00142,](#page-29-9) [SRS\\_Nm\\_00143,](#page-29-10) [SRS\\_Nm\\_00144,](#page-30-4) [SRS\\_Nm\\_00145,](#page-30-5) [SRS\\_Nm\\_00146,](#page-30-6) [SRS\\_Nm\\_00147,](#page-30-7) [SRS\\_Nm\\_-](#page-30-8) [00148,](#page-30-8) [SRS\\_Nm\\_02509,](#page-31-8) [SRS\\_Nm\\_02510,](#page-31-9) [SRS\\_Nm\\_02517,](#page-32-4) [SRS\\_Nm\\_02518,](#page-32-5) [SRS\\_Nm\\_02519,](#page-32-6) [SRS\\_Nm\\_02520,](#page-32-7) [SRS\\_Nm\\_02521,](#page-32-8) [SRS\\_Nm\\_02522,](#page-32-9) [SRS\\_Nm\\_-](#page-32-10) [02523,](#page-32-10) [SRS\\_Nm\\_02524,](#page-32-11) [SRS\\_Nm\\_02525,](#page-33-1) [SRS\\_Nm\\_02526,](#page-33-2) [SRS\\_Nm\\_02527,](#page-33-3) [SRS\\_Nm\\_02528,](#page-33-4) [SRS\\_Nm\\_02529,](#page-33-5) [SRS\\_Nm\\_02530,](#page-33-6) [SRS\\_Nm\\_02531,](#page-33-7) [SRS\\_Nm\\_-](#page-33-8) [02532,](#page-33-8) [SRS\\_Nm\\_02533,](#page-33-9) [SRS\\_Nm\\_02534,](#page-33-10) [SRS\\_BSW\\_00004,](#page-15-3) [SRS\\_BSW\\_00005,](#page-15-4) [SRS\\_BSW\\_00006,](#page-15-5) [SRS\\_BSW\\_00007,](#page-15-6) [SRS\\_BSW\\_00009,](#page-15-7) [SRS\\_BSW\\_00010,](#page-15-8) [SRS\\_-](#page-15-9) [BSW\\_00158,](#page-15-9) [SRS\\_BSW\\_00160,](#page-16-2) [SRS\\_BSW\\_00161,](#page-16-3) [SRS\\_BSW\\_00162,](#page-16-4) [SRS\\_-](#page-16-5) [BSW\\_00164,](#page-16-5) [SRS\\_BSW\\_00167,](#page-16-6) [SRS\\_BSW\\_00168,](#page-16-7) [SRS\\_BSW\\_00170,](#page-16-8) [SRS\\_-](#page-17-1) [BSW\\_00172,](#page-17-1) [SRS\\_BSW\\_00300,](#page-17-2) [SRS\\_BSW\\_00302,](#page-17-3) [SRS\\_BSW\\_00304,](#page-17-4) [SRS\\_-](#page-17-5) [BSW\\_00305,](#page-17-5) [SRS\\_BSW\\_00306,](#page-17-6) [SRS\\_BSW\\_00307,](#page-17-7) [SRS\\_BSW\\_00308,](#page-17-8) [SRS\\_-](#page-17-9) [BSW\\_00309,](#page-17-9) [SRS\\_BSW\\_00310,](#page-17-10) [SRS\\_BSW\\_00312,](#page-17-11) [SRS\\_BSW\\_00314,](#page-18-4) [SRS\\_-](#page-18-5) [BSW\\_00318,](#page-18-5) [SRS\\_BSW\\_00321,](#page-18-6) [SRS\\_BSW\\_00325,](#page-18-7) [SRS\\_BSW\\_00328,](#page-18-8) [SRS\\_-](#page-18-9) [BSW\\_00331,](#page-18-9) [SRS\\_BSW\\_00334,](#page-18-10) [SRS\\_BSW\\_00335,](#page-19-4) [SRS\\_BSW\\_00336,](#page-19-5) [SRS\\_-](#page-19-6) [BSW\\_00339,](#page-19-6) [SRS\\_BSW\\_00341,](#page-19-7) [SRS\\_BSW\\_00342,](#page-19-8) [SRS\\_BSW\\_00343,](#page-19-9) [SRS\\_-](#page-19-10) [BSW\\_00346,](#page-19-10) [SRS\\_BSW\\_00347,](#page-19-11) [SRS\\_BSW\\_00350,](#page-20-5) [SRS\\_BSW\\_00351,](#page-20-6) [SRS\\_-](#page-20-7) [BSW\\_00360,](#page-20-7) [SRS\\_BSW\\_00361,](#page-20-8) [SRS\\_BSW\\_00371,](#page-21-4) [SRS\\_BSW\\_00374,](#page-21-5) [SRS\\_-](#page-21-6) [BSW\\_00375,](#page-21-6) [SRS\\_BSW\\_00377,](#page-21-7) [SRS\\_BSW\\_00378,](#page-21-8) [SRS\\_BSW\\_00379,](#page-21-9) [SRS\\_-](#page-21-10) [BSW\\_00380,](#page-21-10) [SRS\\_BSW\\_00383,](#page-21-11) [SRS\\_BSW\\_00388,](#page-22-1) [SRS\\_BSW\\_00389,](#page-22-2) [SRS\\_-](#page-22-3) [BSW\\_00390,](#page-22-3) [SRS\\_BSW\\_00392,](#page-22-4) [SRS\\_BSW\\_00393,](#page-22-5) [SRS\\_BSW\\_00394,](#page-22-6) [SRS\\_-](#page-22-7) [BSW\\_00395,](#page-22-7) [SRS\\_BSW\\_00397,](#page-22-8) [SRS\\_BSW\\_00398,](#page-22-9) [SRS\\_BSW\\_00399,](#page-23-2) [SRS\\_-](#page-23-3) [BSW\\_00400,](#page-23-3) [SRS\\_BSW\\_00401,](#page-23-4) [SRS\\_BSW\\_00402,](#page-23-5) [SRS\\_BSW\\_00403,](#page-23-6) [SRS\\_-](#page-23-7) [BSW\\_00404,](#page-23-7) [SRS\\_BSW\\_00406,](#page-23-8) [SRS\\_BSW\\_00408,](#page-23-9) [SRS\\_BSW\\_00409,](#page-24-4) [SRS\\_-](#page-24-5) [BSW\\_00410,](#page-24-5) [SRS\\_BSW\\_00411,](#page-24-6) [SRS\\_BSW\\_00413,](#page-24-7) [SRS\\_BSW\\_00415,](#page-24-8) [SRS\\_-](#page-24-3) [BSW\\_00416,](#page-24-3) [SRS\\_BSW\\_00417,](#page-24-9) [SRS\\_BSW\\_00422,](#page-25-2) [SRS\\_BSW\\_00423,](#page-25-3) [SRS\\_-](#page-25-0) [BSW\\_00424,](#page-25-0) [SRS\\_BSW\\_00426,](#page-25-4) [SRS\\_BSW\\_00427,](#page-25-5) [SRS\\_BSW\\_00428,](#page-25-6) [SRS\\_-](#page-25-7) [BSW\\_00429,](#page-25-7) [SRS\\_BSW\\_00432,](#page-25-8) [SRS\\_BSW\\_00433,](#page-25-9) [SRS\\_BSW\\_00437,](#page-26-1) [SRS\\_-](#page-26-2) [BSW\\_00438,](#page-26-2) [SRS\\_BSW\\_00439,](#page-26-3) [SRS\\_BSW\\_00440,](#page-26-4) [SRS\\_BSW\\_00441,](#page-26-5) [SRS\\_-](#page-26-6) [BSW\\_00447,](#page-26-6) [SRS\\_BSW\\_00448,](#page-26-7) [SRS\\_BSW\\_00449,](#page-26-8) [SRS\\_BSW\\_00451,](#page-26-9) [SRS\\_-](#page-26-10) [BSW\\_00452,](#page-26-10) [SRS\\_BSW\\_00453,](#page-26-11) [SRS\\_BSW\\_00454,](#page-26-12) [SRS\\_BSW\\_00456,](#page-27-1) [SRS\\_-](#page-27-2) [BSW\\_00457,](#page-27-2) [SRS\\_BSW\\_00458,](#page-27-3) [SRS\\_BSW\\_00459,](#page-27-0) [SRS\\_BSW\\_00460,](#page-27-4) [SRS\\_-](#page-27-5) [BSW\\_00461,](#page-27-5) [SRS\\_BSW\\_00462,](#page-27-6) [SRS\\_BSW\\_00463,](#page-27-7) [SRS\\_BSW\\_00464,](#page-27-8) [SRS\\_-](#page-27-9) [BSW\\_00465,](#page-27-9) [SRS\\_BSW\\_00466,](#page-27-10) [SRS\\_BSW\\_00467,](#page-27-11) [SRS\\_BSW\\_00469,](#page-27-12) [SRS\\_-](#page-27-13) [BSW\\_00470,](#page-27-13) [SRS\\_BSW\\_00471,](#page-28-5) [SRS\\_BSW\\_00472,](#page-28-6) [SRS\\_BSW\\_00473,](#page-28-7) [SRS\\_-](#page-22-10) [BSW\\_00396,](#page-22-10) [SRS\\_BSW\\_00477,](#page-28-8) [SRS\\_BSW\\_00479,](#page-28-9) [SRS\\_BSW\\_00480,](#page-28-10) [SRS\\_-](#page-28-11)*

— AUTOSAR CONFIDENTIAL —

Document ID 228: AUTOSAR\_SWS\_NetworkManagementInterface