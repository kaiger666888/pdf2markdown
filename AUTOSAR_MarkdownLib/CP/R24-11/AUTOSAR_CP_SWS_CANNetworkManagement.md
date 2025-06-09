• adapted interaction with lower layer to

• Improvements and harmonization

• Fixes for Partial Networking and PNC

• Fixes for Partial Networking extensions

• Partial Networking extensions introduced

• Changed Document Status from Final to

**Document Title** Specification of CAN Network

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 13

Management

**Document Change History**

LSduR

• Editorial changes

• Editorial changes

• Improved traceability

• Rework of Partial Networking

• Harmonizing error sections

• Clarification for CAN FD usage

• Extended Wait Bus Sleep Handling

Shutdown

published

5

1 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

• Header File Cleanup

• Removed obsolete elements

• Fixed documentation structure

• Node Detection Configuration per

• Improved post-build parameter support

• Transmission of additional NM message on NM Coordinator Ready Sleep Bit

• Introduction of Reliable TX Confirmation

• Clarification NM message transmission

• Clarification of configuration

• Clarification NM timers while communication is disabled

• Removed obsolete configuration

• Const usage in APIs reworked

• Rewording and improving Partial Networking Algorithm Requirements

• Remote Sleep Indication Timeout

• Network Release handling during communication control clarified

• Fixed Message Cycle Time Offset

• Corrected Active Wakeup Handling

• Removed chapter(s) on change

handling corrected

Handling

• Editorial changes

documentation

5

2 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

• Partial Network Handling Improvements

• Runtime Errors introduced

• API Harmonizations

and dependencies

4

channel

change

start

dependencies

parameters

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

• Partial Network Handling corrected

• Start-up Handling from Prepare-Bus

• Immediate Transmission of NM-PDUs

• Support of a coordinated shutdown with

• Changed Signature of RxIndication and

• Nm User Data accessible through PduR

• Changed PDU handle ID exchange with

• No more instance specific CanNm

• Merge CAN NM and Generic NM

• Small layout adaptations made

• Document meta information extended

• Post build and link-time configuration

• Configurable NMPDU format introduced

• Coordinator Support improved

• Support for Partial Networking

multiple connected gateways

• Support for Car Wakeup

Sleep clarified

TriggerTransmit

• Faster NM wakeup

MainFunction() APIs

• Legal disclaimer revised

• Legal disclaimer revised

variant introduced

• Passive mode introduced

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

• Release Notes added

CanIf

4

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Administration • Initial Release

3 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-12-0) 13

[5 Dependencies to other modules](#page-13-0) 14

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-20-0) 21

5 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[7.1 Coordination algorithm](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2 Operational Modes](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.1 Network Mode](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.1.1 Repeat Message State](#page-23-0) . . . . . . . . . . . . . . . . . 24 [7.2.1.2 Normal Operation State](#page-24-0) . . . . . . . . . . . . . . . . 25 [7.2.1.3 Ready Sleep State](#page-25-0) . . . . . . . . . . . . . . . . . . . 26 [7.2.2 Prepare Bus-Sleep Mode](#page-26-0) . . . . . . . . . . . . . . . . . . . . 27 [7.2.3 Bus-Sleep Mode](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.3 Network states](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.4 Initialization](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.5 Execution](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.5.1 Processor architecture](#page-31-1) . . . . . . . . . . . . . . . . . . . . . 32 [7.5.2 Timing parameters](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.6 Network Management PDU Structure](#page-31-3) . . . . . . . . . . . . . . . . . . . 32 [7.7 Communication Scheduling](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.7.1 Transmission](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.7.2 Reception](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.8 Bus Load Reduction Mechanism](#page-37-1) . . . . . . . . . . . . . . . . . . . . . 38 [7.9 Additional features](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.9.1 Detection of Remote Sleep Indication](#page-39-1) . . . . . . . . . . . . . 40 [7.9.2 User Data](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.9.2.1 COM User Data](#page-40-1) . . . . . . . . . . . . . . . . . . . . . 41 [7.9.3 Passive Mode](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.9.4 Network Management PDU Rx Indication](#page-41-1) . . . . . . . . . . . 42

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Related specification](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Applicability to car domains](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13

[5.1 File Structure](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.1 Code File Structure](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.2 Header File Structure](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . 14 [5.2 Protocol layer dependencies](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . 15

**Contents**

[7.9.5 State change notification](#page-42-0) . . . . . . . . . . . . . . . . . . . . 43 [7.9.6 Communication Control](#page-42-1) . . . . . . . . . . . . . . . . . . . . . 43 [7.9.7 Coordinator Synchronization Support](#page-43-0) . . . . . . . . . . . . . 44 [7.10 Car Wakeup](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.10.1 Rx Path](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.10.2 Tx Path](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.11 Partial Networking](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.11.1 Rx Handling of NM PDUs](#page-45-0) . . . . . . . . . . . . . . . . . . . . 46 [7.11.2 Tx Handling of NM PDUs](#page-47-0) . . . . . . . . . . . . . . . . . . . . 48 [7.11.3 Handling of Internal Requested Partial Network Clusters](#page-49-0) . . 50

[7.11.4 Spontaneous Transmission of NM PDUs via](#page-50-0) CanNm\_Net-

[7.12 Transmission Error Handling](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.13 Functional requirements on CanNm API](#page-51-0) . . . . . . . . . . . . . . . . . 52 [7.14 Error Classification](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.14.1 Development Errors](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . 53 [7.14.2 Runtime Errors](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.14.3 Transient Faults](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.14.4 Production Errors](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.14.5 Extended Production Errors](#page-53-2) . . . . . . . . . . . . . . . . . . . 54 [7.15 Scheduling of the main function](#page-53-3) . . . . . . . . . . . . . . . . . . . . . . 54 [7.16 Application notes](#page-53-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.16.1 Wakeup notification](#page-53-5) . . . . . . . . . . . . . . . . . . . . . . . 54 [7.16.2 Coordination of coupled networks](#page-54-0) . . . . . . . . . . . . . . . 55 [7.17 Summary of CanNm Timing Requirements](#page-54-1) . . . . . . . . . . . . . . . . 55 [7.18 UML State chart diagram](#page-54-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 55

[8 API specification](#page-56-0) 57

[8.1 Imported types](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [8.2 Type definitions](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 8.2.1 [CanNm\\_ConfigType](#page-57-2) . . . . . . . . . . . . . . . . . . . . . . 58

[8.3 Function definitions](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 8.3.1 [CanNm\\_Init](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 8.3.2 [CanNm\\_DeInit](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . 60 8.3.3 [CanNm\\_PassiveStartUp](#page-60-0) . . . . . . . . . . . . . . . . . . . 61 8.3.4 [CanNm\\_NetworkRequest](#page-60-1) . . . . . . . . . . . . . . . . . . . 61 8.3.5 [CanNm\\_NetworkRelease](#page-61-0) . . . . . . . . . . . . . . . . . . . 62 8.3.6 [CanNm\\_DisableCommunication](#page-62-0) . . . . . . . . . . . . . . 63 8.3.7 [CanNm\\_EnableCommunication](#page-63-0) . . . . . . . . . . . . . . . 64 8.3.8 [CanNm\\_SetUserData](#page-64-0) . . . . . . . . . . . . . . . . . . . . . 65 8.3.9 [CanNm\\_GetUserData](#page-65-0) . . . . . . . . . . . . . . . . . . . . . 66 8.3.10 [CanNm\\_Transmit](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . 67 8.3.11 [CanNm\\_GetNodeIdentifier](#page-67-0) . . . . . . . . . . . . . . . . . 68 8.3.12 [CanNm\\_GetLocalNodeIdentifier](#page-68-0) . . . . . . . . . . . . . 69 8.3.13 [CanNm\\_RepeatMessageRequest](#page-69-0) . . . . . . . . . . . . . . 70 8.3.14 [CanNm\\_GetPduData](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . 70

6 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[workRequest](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 51

8.3.15 [CanNm\\_GetState](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . 71 8.3.16 [CanNm\\_GetVersionInfo](#page-71-0) . . . . . . . . . . . . . . . . . . . 72 8.3.17 [CanNm\\_RequestBusSynchronization](#page-72-0) . . . . . . . . . . 73 8.3.18 [CanNm\\_CheckRemoteSleepIndication](#page-73-0) . . . . . . . . . . 74 8.3.19 [CanNm\\_SetSleepReadyBit](#page-74-0) . . . . . . . . . . . . . . . . . 75 8.3.20 [CanNm\\_PnLearningRequest](#page-75-0) . . . . . . . . . . . . . . . . . 76 8.3.21 [CanNm\\_ActivateTxPnShutdownMsg](#page-76-0) . . . . . . . . . . . . 77 8.3.22 [CanNm\\_DeactivateTxPnShutdownMsg](#page-77-0) . . . . . . . . . . 78

[8.4 Callback notifications](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 8.4.1 [CanNm\\_TxConfirmation](#page-78-0) . . . . . . . . . . . . . . . . . . . 79 8.4.2 [CanNm\\_RxIndication](#page-79-0) . . . . . . . . . . . . . . . . . . . . 80 8.4.3 [CanNm\\_ConfirmPnAvailability](#page-80-0) . . . . . . . . . . . . . 81 8.4.4 [CanNm\\_TriggerTransmit](#page-80-1) . . . . . . . . . . . . . . . . . . 81

[8.5 Scheduled functions](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 8.5.1 [CanNm\\_MainFunction](#page-82-0) . . . . . . . . . . . . . . . . . . . . 83

[8.6 Expected interfaces](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [8.6.1 Mandatory interfaces](#page-82-2) . . . . . . . . . . . . . . . . . . . . . . 83 [8.6.2 Optional interfaces](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.6.3 Configurable interfaces](#page-84-0) . . . . . . . . . . . . . . . . . . . . . 85 [8.6.4 Job End Notification](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . 85 [8.7 Service Interfaces](#page-84-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85

[9 Sequence diagrams](#page-85-0) 86

[10 Configuration specification](#page-87-0) 88

[A Examples](#page-121-0) 122

[B Change history of AUTOSAR traceable items](#page-124-0) 125

7 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-124-1)

[A.1 Example of periodic transmission mode with bus load reduction](#page-121-1) . . . . 122 [A.2 Example timing behavior for Network Management PDUs](#page-121-2) . . . . . . . 122

[lease R24-11](#page-124-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [B.1.1 Added Specification Items in R24-11](#page-124-2) . . . . . . . . . . . . . . 125 [B.1.2 Changed Specification Items in R24-11](#page-124-3) . . . . . . . . . . . . 125

[10.1 How to read this chapter](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [10.2 Containers and configuration parameters](#page-87-2) . . . . . . . . . . . . . . . . . 88 10.2.1 [CanNm](#page-87-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 10.2.2 [CanNmGlobalConfig](#page-89-0) . . . . . . . . . . . . . . . . . . . . . 90 10.2.3 [CanNmChannelConfig](#page-97-0) . . . . . . . . . . . . . . . . . . . . 98 10.2.4 [CanNmRxPdu](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [10.2.5 CanNmTxPdu](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [10.2.6 CanNmUserDataTxPdu](#page-119-0) . . . . . . . . . . . . . . . . . . . . . 120 [10.3 Published Information](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 121

[9.1 CanNm Transmission](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [9.2 CanNm Reception](#page-85-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [9.3 Nm Coordination](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87

[B.1.3 Deleted Specification Items in R24-11](#page-124-4) . . . . . . . . . . . . . 125

[C Not applicable requirements](#page-125-0) 126

8 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

(for limitations refer to [Section](#page-12-1) [4.1\)](#page-12-1). Its main purpose

<span id="page-8-0"></span>**1 Introduction and functional overview**

can only be used on CAN [1](#page-8-1)

[\[2,](#page-10-3) SWS Network Management Interface].

network.

This document describes the concept, core functionality, configurable features, interfaces and configuration issues of the AUTOSAR CAN Network Management (CanNm).

The AUTOSAR CAN Network Management is a hardware independent protocol that

is to coordinate the transition between normal operation and bus-sleep mode of the

In addition to the core functionality configurable features are provided e.g. to implement a service to detect all present nodes or to detect if all other nodes are ready to sleep.

For a general understanding of the AUTOSAR Network Management functionality please refer to [\[1,](#page-10-2) Specification of the AUTOSAR Network Management Protocol] and

<span id="page-8-1"></span><sup>1</sup>This includes all in AUTOSAR specified CAN protocols like CAN 2.0, CAN FD or TT CAN.

9 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

transmission has been disabled by the service

Control Bit Vector of a received Network Management PDU.

which are actively coordinated on all assigned channels. This ECU has the PNC gateway functionality enabled. The top-level PNC coordinator triggers for those PNCs a synchronized PNC shutdown, if no other ECU in the network requests them and if the synchronized PNC shutdown is

PNCs which are passively coordinated on at least one channel. This ECU has the PNC gateway functionality enabled. The intermediate PNC coordinator forwards a synchronized PNC shutdown to active coordinated channels

coordinator at all in the network. It processes PN shutdown

messages to indicate a synchronized PNC shutdown across the PN topology. A PN shutdown message is as NM message which has PNSR bit in the control bit vector and all PNCs which are indicated for a synchronized shutdown set

confirmed by the bus and no timeout handling is required. This mechanism can be used on bus systems where the bus traffic is designed in a way that every transmit will always be

for PNCs which are passively coordinated, if the synchronized PNC shutdown is enabled.

message as usual NM messages.

[CanNm\\_DisableCommunication](#page-62-1).

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

ule that are not included in the [\[3,](#page-10-4) AUTOSAR glossary].

CBV Control Bit Vector CWU Car Wakeup

ERA External Request Array

LSduR Linklayer SDU Router NM Network Management PNC Partial Network Cluster PNI Partial Network Information PNL Partial Network Learning SNI Source Node Identifier

Term Description:

CanIf Abbreviation for the CAN Interface

EIRA External and Internal Request Array

CanNm Abbreviation for CAN Network Management

PDU transmission ability is disabled This means that the Network Management PDU

Repeat Message Request Bit Indication [CanNm\\_RxIndication](#page-79-1) finds the RptMsgRequest set in the

Top-level PNC coordinator An ECU acts as top-level PNC coordinator for those PNCs

Intermediate PNC coordinator An ECU acts as intermediate PNC coordinator for those

PNC leaf node A PNC leaf node is an ECU that acts not as a PNC

PN shutdown message A top-level PNC coordinator transmit PN shutdown

Immediate Transmission Confirmation Every NM PDU transmission request is directly seen as

10 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

enabled.

to '1'.

sent on the bus.

Acronym/abbreviation: Description:

The glossary below includes acronyms and abbreviations relevant to the CanNm mod-

<span id="page-10-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_LSduRouter

AUTOSAR\_CP\_SWS\_CANInterface

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-10-7"></span>[6] Specification of CAN Interface

<span id="page-10-11"></span>[10] System Template

<span id="page-10-4"></span>[3] Glossary

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-10-2"></span>[1] Specification of the AUTOSAR Network Management Protocol

AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

AUTOSAR\_CP\_SWS\_NetworkManagementInterface

<span id="page-10-3"></span>[2] Specification of Network Management Interface

<span id="page-10-5"></span>[4] General Specification of Basic Software Modules

<span id="page-10-8"></span>[7] General Requirements on Basic Software Modules

<span id="page-10-9"></span>[8] Requirements on AUTOSAR Network Management

AUTOSAR\_FO\_RS\_NetworkManagement

<span id="page-10-10"></span>[9] Specification of Communication Manager AUTOSAR\_CP\_SWS\_COMManager

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_TPS\_ECUConfiguration

AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-10-15"></span>[14] Specification of Communication Stack Types

AUTOSAR\_CP\_SWS\_StandardTypes

AUTOSAR\_CP\_EXP\_ModeManagementGuide

AUTOSAR\_CP\_SWS\_CommunicationStackTypes

11 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-10-12"></span>[11] Specification of ECU Configuration

<span id="page-10-14"></span>[13] Specification of CAN State Manager

<span id="page-10-16"></span>[15] Specification of Standard Types

<span id="page-10-13"></span>[12] Guide to Mode Management

<span id="page-10-6"></span>[5] Specification of Linklayer Sdu Routing Module

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-10-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

12 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

General], which is also valid for CAN Network Management.

quired specification for CAN Network Management.

<span id="page-11-0"></span>**3.2 Related specification**

<span id="page-12-0"></span>**4 Constraints and assumptions**

3. CanNm is only applicable for CAN [1](#page-12-3) systems.

ECU that contains at least one CanNm cluster.

<span id="page-12-2"></span>**4.2 Applicability to car domains**

above.

1. One channel of CanNm is associated with only one network management cluster in one network. One network management cluster can have only one channel of

2. One channel of CanNm is associated with only one network within the same ECU.

The [Figure](#page-12-4) [4.1](#page-12-4) presents an AUTOSAR Network Management stack within an example

«module» :CanNm

«module» LSduR

<span id="page-12-4"></span>«module» :CanIf

**Figure 4.1: AUTOSAR NM Stack on CAN**

The CanNm module can be applied to any car domain under limitations provided

<span id="page-12-3"></span><sup>1</sup>This includes all in AUTOSAR specified CAN protocols like CAN 2.0, CAN FD or TT CAN.

13 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

«module» :Nm

<span id="page-12-1"></span>**4.1 Limitations**

CanNm in one node.

«derived\_generic\_interface» PduR\_CanNmRxIndication

«optional»

<span id="page-13-0"></span>**5 Dependencies to other modules**

vices to the Network Management Interface (Nm [\[2\]](#page-10-3)).

CanNm\_Transmit «derived\_generic\_interface»

PduR\_CanNmTriggerTransmit

«optional»

«derived\_generic\_interface»

«realize»

«derived\_generic\_interface» LSduR\_CanNmTransmit

«optional»

<span id="page-13-1"></span>**5.1 File Structure**

<span id="page-13-2"></span>**5.1.1 Code File Structure**

<span id="page-13-3"></span>**5.1.2 Header File Structure**

dComStack\_Types.h shall be included.

• Std\_Types.h (for AUTOSAR standard types )

• Platform\_Types.h (for platform specific types)

<span id="page-13-4"></span>**[SWS\_CanNm\_00305]**

c

CAN Network Management (CanNm) mainly uses services of Linklayer SDU Router (LSduR [\[5\]](#page-10-6)) to address a lower layer (e.g CAN Interface: CanIf [\[6\]](#page-10-7)) and provides ser-

> «derived\_generic\_interface» PduR\_CanNmTxConfirmation

> > «optional»

«module» CanNm

**Figure 5.1: Dependencies to other modules**

«realize» «realize» «optional»

Please refer to the chapter 5.1.6 Code file structure in SWS\_BSWGeneral [\[4\]](#page-10-5).

Please refer to the chapter 5.1.7 Header file structure in SWS\_BSWGeneral [\[4\]](#page-10-5).

*Upstream requirements:* [SRS\\_BSW\\_00348,](#page-17-0) [SRS\\_BSW\\_00353,](#page-17-1) [SRS\\_BSW\\_00301](#page-17-2)

Note: The following header files are indirectly included by ComStack\_Types.h

14 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

CanNm\_Types Nm\_PrepareBusSleepMode Nm\_CarWakeUpIndication

«mandatory»

«mandatory» «mandatory»

Nm\_NetworkStartIndication CanNm Nm\_Types

AUTOSAR CP R24-11

Det\_ReportError

«optional»

<span id="page-14-1"></span>**[SWS\_CanNm\_00308]**

<span id="page-14-2"></span>**[SWS\_CanNm\_00309]**

<span id="page-14-3"></span>**[SWS\_CanNm\_00312]**

<span id="page-14-4"></span>**[SWS\_CanNm\_00326]**

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-17-2)

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-17-2)

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-17-2)

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-17-2)

<span id="page-14-0"></span>**5.2 Protocol layer dependencies**

of the AUTOSAR Network Management Protocol].

dDet.h shall be included for interfacing the Default Error Tracer.c

dLSduR\_CanNm.h shall be included for interfacing the LSduR.c

dPduR\_CanNm.h shall be included if COM user data support is enabled.c

The CAN Network Management is based on the protocol mentioned in [\[1,](#page-10-2) Specification

15 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

dNmStack\_Types.h shall be included for common network management types.c

[\[SWS\\_CanNm\\_00104\]](#page-29-2) [\[SWS\\_CanNm\\_00105\]](#page-29-3)

[\[SWS\\_CanNm\\_00103\]](#page-23-1) [\[SWS\\_CanNm\\_00104\]](#page-29-2) [\[SWS\\_CanNm\\_00105\]](#page-29-3) [\[SWS\\_CanNm\\_00106\]](#page-23-2) [\[SWS\\_CanNm\\_00110\]](#page-25-1) [\[SWS\\_CanNm\\_00118\]](#page-24-1)

[\[SWS\\_CanNm\\_00097\]](#page-21-2) [\[SWS\\_CanNm\\_00114\]](#page-26-1) [\[SWS\\_CanNm\\_00126\]](#page-28-0) [\[SWS\\_CanNm\\_00166\]](#page-42-2)

[\[SWS\\_CanNm\\_00150\]](#page-39-2) [\[SWS\\_CanNm\\_00153\]](#page-73-1)

[\[SWS\\_CanNm\\_00064\]](#page-50-2) [\[SWS\\_CanNm\\_00065\]](#page-51-1) [\[SWS\\_CanNm\\_00066\]](#page-51-2) [\[SWS\\_CanNm\\_00193\]](#page-23-3) [\[SWS\\_CanNm\\_00194\]](#page-24-2) [\[SWS\\_CanNm\\_00446\]](#page-51-3)

[\[SWS\\_CanNm\\_00052\]](#page-38-0) [\[SWS\\_CanNm\\_00069\]](#page-38-1) [\[SWS\\_CanNm\\_00071\]](#page-34-2) [\[SWS\\_CanNm\\_00156\]](#page-38-2)

[\[SWS\\_CanNm\\_00099\]](#page-22-0) [\[SWS\\_CanNm\\_00124\]](#page-27-1)

[\[SWS\\_CanNm\\_00014\]](#page-51-4) [\[SWS\\_CanNm\\_00111\]](#page-26-3) [\[SWS\\_CanNm\\_00112\]](#page-26-4) [\[SWS\\_CanNm\\_00113\]](#page-26-5) [\[SWS\\_CanNm\\_00119\]](#page-24-3) [\[SWS\\_CanNm\\_00120\]](#page-25-2)

[\[SWS\\_CanNm\\_00013\]](#page-33-0) [\[SWS\\_CanNm\\_00159\]](#page-40-2) [\[SWS\\_CanNm\\_00328\]](#page-40-3) [\[SWS\\_CanNm\\_00351\]](#page-81-1)

[\[SWS\\_CanNm\\_00129\]](#page-29-4)

[\[SWS\\_CanNm\\_00091\]](#page-21-1)

[\[SWS\\_CanNm\\_00088\]](#page-26-2)

[\[SWS\\_CanNm\\_00157\]](#page-38-3)

[\[SWS\\_CanNm\\_00088\]](#page-26-2)

[\[SWS\\_CanNm\\_00127\]](#page-28-1)

[\[SWS\\_CanNm\\_00121\]](#page-25-3)

[\[SWS\\_CanNm\\_00510\]](#page-81-2)

[\[SWS\\_CanNm\\_00160\]](#page-40-4)

[\[SWS\\_CanNm\\_00074\]](#page-32-0)

[\[SWS\\_CanNm\\_00132\]](#page-67-1)

[\[SWS\\_CanNm\\_00133\]](#page-68-1)

The following tables reference the requirements specified in [\[7\]](#page-10-8), and [\[8\]](#page-10-9), and links to the fulfillment of these. Requirements that are not fulfilled by this document are linked

<span id="page-15-0"></span>**6 Requirements Tracing**

<span id="page-15-10"></span>**[RS\_Nm\_00045]** Nm shall provide services to

<span id="page-15-9"></span>**[RS\_Nm\_00046]** It shall be possible to trigger the

Time

<span id="page-15-1"></span>**[RS\_Nm\_00050]** The Nm shall provide the current state of Nm

<span id="page-15-5"></span>**[RS\_Nm\_00047]** Nm shall provide a service to request

<span id="page-15-2"></span>**[RS\_Nm\_00051]** Nm shall inform application when Nm

<span id="page-15-14"></span>**[RS\_Nm\_00052]** The Nm interface shall signal to the

<span id="page-15-7"></span>**[RS\_Nm\_00054]** There shall be a deterministic time

<span id="page-15-4"></span>**[RS\_Nm\_00137]** Nm shall perform communication

<span id="page-15-13"></span>**[RS\_Nm\_00142]** Nm shall provide a mechanism to

<span id="page-15-8"></span>**[RS\_Nm\_00149]** The timing of Nm shall be

to [\[SWS\\_CanNm\\_NA\\_00000\]](#page-125-1) to [\[SWS\\_CanNm\\_NA\\_00008\]](#page-126-0).

coordinate shutdown of Nm-clusters independently of each other

startup of all Nodes at any Point in

to keep the bus awake and a service

application that all other ECUs are

from the point where all nodes agree to go to bus sleep to the point where

system error handling for errors that have impact on the Nm behavior.

shall allow any node to integrate into an already running Nm cluster

optionally provide a possibility to

possibility to send user data

possibility to get user data

node identifier to the Nm-message

to read the source node identifier of

identifier associated with it that is unique in the Nm-cluster.

5

16 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

detect present nodes

**Requirement Description Satisfied by**

to cancel this request.

state changes occur.

ready to sleep.

bus is switched off.

limit its bus load.

configurable.

<span id="page-15-3"></span>**[RS\_Nm\_00151]** The Network Management algorithm

<span id="page-15-12"></span>**[RS\_Nm\_02503]** The Nm API shall optionally give the

<span id="page-15-15"></span>**[RS\_Nm\_02504]** The Nm API shall optionally give the

<span id="page-15-11"></span>**[RS\_Nm\_02505]** The Nm shall optionally set the local

<span id="page-15-16"></span>**[RS\_Nm\_02506]** The Nm API shall give the possibility

<span id="page-15-17"></span>**[RS\_Nm\_02508]** Every node shall have a node

the sender

<span id="page-15-6"></span>**[RS\_Nm\_00153]** The Network Management shall

[\[SWS\\_CanNm\\_00151\]](#page-39-3) [\[SWS\\_CanNm\\_00152\]](#page-39-4)

[\[SWS\\_CanNm\\_00170\]](#page-42-3) [\[SWS\\_CanNm\\_00173\]](#page-42-4) [\[SWS\\_CanNm\\_00176\]](#page-63-1) [\[SWS\\_CanNm\\_00178\]](#page-42-5)

[\[SWS\\_CanNm\\_00104\]](#page-29-2) [\[SWS\\_CanNm\\_00105\]](#page-29-3)

[\[SWS\\_CanNm\\_00130\]](#page-72-1) [\[SWS\\_CanNm\\_00187\]](#page-73-2) [\[SWS\\_CanNm\\_00226\]](#page-72-2) [\[SWS\\_CanNm\\_00280\]](#page-72-3)

[\[SWS\\_CanNm\\_00409\]](#page-45-1) [\[SWS\\_CanNm\\_00410\]](#page-45-2) [\[SWS\\_CanNm\\_00411\]](#page-45-3) [\[SWS\\_CanNm\\_00413\]](#page-47-1) [\[SWS\\_CanNm\\_00414\]](#page-47-2) [\[SWS\\_CanNm\\_00444\]](#page-50-3) [\[SWS\\_CanNm\\_00502\]](#page-45-4) [\[SWS\\_CanNm\\_00503\]](#page-46-0) [\[SWS\\_CanNm\\_00511\]](#page-30-0) [\[SWS\\_CanNm\\_00518\]](#page-48-0)

[\[SWS\\_CanNm\\_00413\]](#page-47-1) [\[SWS\\_CanNm\\_00414\]](#page-47-2) [\[SWS\\_CanNm\\_00511\]](#page-30-0) [\[SWS\\_CanNm\\_00518\]](#page-48-0)

[\[SWS\\_CanNm\\_00333\]](#page-66-1) [\[SWS\\_CanNm\\_00410\]](#page-45-2) [\[SWS\\_CanNm\\_00411\]](#page-45-3) [\[SWS\\_CanNm\\_00502\]](#page-45-4)

[\[SWS\\_CanNm\\_00074\]](#page-32-0) [\[SWS\\_CanNm\\_00075\]](#page-32-1)

[\[SWS\\_CanNm\\_00380\]](#page-22-1) [\[SWS\\_CanNm\\_00381\]](#page-22-2)

[\[SWS\\_CanNm\\_00503\]](#page-46-0)

[\[SWS\\_CanNm\\_00444\]](#page-50-3)

[\[SWS\\_CanNm\\_00128\]](#page-28-2)

[\[SWS\\_CanNm\\_00519\]](#page-49-1)

[\[SWS\\_CanNm\\_00501\]](#page-32-2)

[\[SWS\\_CanNm\\_00521\]](#page-76-1)

[\[SWS\\_CanNm\\_00461\]](#page-47-3)

[\[SWS\\_CanNm\\_00519\]](#page-49-1)

[\[SWS\\_CanNm\\_00153\]](#page-73-1)

[\[SWS\\_CanNm\\_00161\]](#page-41-2)

4

**Requirement Description Satisfied by**

application that at least one ECU is not ready to sleep anymore.

Network Management of a node so that it does not contribute to the cluster shutdown decision.

enable or disable the network management related communication configured for an active Nm node

support the Nm Coordinator functionality including Bus synchronization on demand

contain a PNI (Partial Network

not relevant for the ECU

dropping all Nm messages that are

allows for instantaneous sending of

contain a PN shutdown request bit.

start-up without requesting the

coordinator shall set the PN shutdown request bit if a least one

PN shutdown message

and evaluate the need for synchronized PNC shutdown in the role of a top-level PNC coordinator or intermediate PNC coordinator

and evaluate the need for Partial Networking Learning (optional)

5

17 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

Networking on CAN

Information) bit.

Nm messages.

enables upper layers to control the

<span id="page-16-6"></span>**[RS\_Nm\_02509]** The Nm interface shall signal to the

<span id="page-16-7"></span>**[RS\_Nm\_02511]** It shall be possible to configure the

<span id="page-16-8"></span>**[RS\_Nm\_02512]** The Nm shall give the possibility to

<span id="page-16-2"></span>**[RS\_Nm\_02513]** Nm shall provide functionality which

<span id="page-16-14"></span>**[RS\_Nm\_02516]** All AUTOSAR Nm instances shall

<span id="page-16-3"></span>**[RS\_Nm\_02517]** CanNm shall support Partial

<span id="page-16-4"></span>**[RS\_Nm\_02519]** The Nm Control Bit Vector shall

<span id="page-16-9"></span>**[RS\_Nm\_02527]** Nm shall implement a filter algorithm

<span id="page-16-13"></span>**[RS\_Nm\_02528]** Nm shall provide a service which

<span id="page-16-1"></span>**[RS\_Nm\_02536]** Nm shall provide functionality to

<span id="page-16-11"></span>**[RS\_Nm\_02540]** The Nm Control Bit Vector shall

network.

<span id="page-16-5"></span>**[RS\_Nm\_02541]** Nm shall define a common layout of Nm messages.

<span id="page-16-15"></span>**[RS\_Nm\_02542]** The <Bus>Nm of the top-level PNC

<span id="page-16-10"></span>**[RS\_Nm\_02544]** Nm shall forward the indication of a

<span id="page-16-0"></span>**[RS\_Nm\_02547]** <Bus>Nm shall be able to propagate

<span id="page-16-12"></span>**[RS\_Nm\_02548]** <Bus>Nm shall be able to propagate

(optional)

PNC is released

sleep mode.

[\[SWS\\_CanNm\\_00111\]](#page-26-3) [\[SWS\\_CanNm\\_00112\]](#page-26-4) [\[SWS\\_CanNm\\_00113\]](#page-26-5) [\[SWS\\_CanNm\\_00119\]](#page-24-3) [\[SWS\\_CanNm\\_00120\]](#page-25-2) [\[SWS\\_CanNm\\_00121\]](#page-25-3)

[\[SWS\\_CanNm\\_00515\]](#page-48-1) [\[SWS\\_CanNm\\_00516\]](#page-48-2)

[\[SWS\\_CanNm\\_00513\]](#page-36-0) [\[SWS\\_CanNm\\_00519\]](#page-49-1) [\[SWS\\_CanNm\\_00520\]](#page-76-2) [\[SWS\\_CanNm\\_00521\]](#page-76-1) [\[SWS\\_CanNm\\_00522\]](#page-77-2) [\[SWS\\_CanNm\\_00523\]](#page-77-3) [\[SWS\\_CanNm\\_91005\]](#page-76-3) [\[SWS\\_CanNm\\_91006\]](#page-77-4)

[\[SWS\\_CanNm\\_00305\]](#page-13-4) [\[SWS\\_CanNm\\_00308\]](#page-14-1) [\[SWS\\_CanNm\\_00309\]](#page-14-2) [\[SWS\\_CanNm\\_00312\]](#page-14-3)

[\[SWS\\_CanNm\\_00213\]](#page-60-3) [\[SWS\\_CanNm\\_00214\]](#page-61-1) [\[SWS\\_CanNm\\_00215\]](#page-62-2) [\[SWS\\_CanNm\\_00216\]](#page-63-2) [\[SWS\\_CanNm\\_00217\]](#page-64-1) [\[SWS\\_CanNm\\_00218\]](#page-65-1) [\[SWS\\_CanNm\\_00219\]](#page-67-2) [\[SWS\\_CanNm\\_00220\]](#page-68-2) [\[SWS\\_CanNm\\_00221\]](#page-69-2) [\[SWS\\_CanNm\\_00222\]](#page-69-3) [\[SWS\\_CanNm\\_00223\]](#page-70-1) [\[SWS\\_CanNm\\_00224\]](#page-71-1) [\[SWS\\_CanNm\\_00226\]](#page-72-2) [\[SWS\\_CanNm\\_00227\]](#page-73-3) [\[SWS\\_CanNm\\_00228\]](#page-78-1) [\[SWS\\_CanNm\\_00231\]](#page-79-2) [\[SWS\\_CanNm\\_00331\]](#page-66-2) [\[SWS\\_CanNm\\_00338\]](#page-74-1) [\[SWS\\_CanNm\\_91001\]](#page-80-2) [\[SWS\\_CanNm\\_91002\]](#page-59-1) [\[SWS\\_CanNm\\_91004\]](#page-75-1) [\[SWS\\_CanNm\\_91005\]](#page-76-3)

[\[SWS\\_CanNm\\_00192\]](#page-56-2) [\[SWS\\_CanNm\\_00195\]](#page-56-3) [\[SWS\\_CanNm\\_00352\]](#page-59-2) [\[SWS\\_CanNm\\_00507\]](#page-56-4)

[\[SWS\\_CanNm\\_00502\]](#page-45-4)

[\[SWS\\_CanNm\\_00517\]](#page-48-3)

[\[SWS\\_CanNm\\_00514\]](#page-36-1)

[\[SWS\\_CanNm\\_00326\]](#page-14-4)

[\[SWS\\_CanNm\\_91006\]](#page-77-4)

[\[SWS\\_CanNm\\_00244\]](#page-56-1)

[\[SWS\\_CanNm\\_91002\]](#page-59-1)

[\[SWS\\_CanNm\\_00305\]](#page-13-4)

[\[SWS\\_CanNm\\_00305\]](#page-13-4)

[\[SWS\\_CanNm\\_00208\]](#page-58-2)

[\[SWS\\_CanNm\\_00352\]](#page-59-2)

4

<span id="page-17-12"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_CanNm\\_00208\]](#page-58-2) [\[SWS\\_CanNm\\_00211\]](#page-60-2)

**Requirement Description Satisfied by**

Request (optional)

using dedicated APIs

and indicate Repeat Message

synchronized PNC shutdown

retransmission of NM-PDUs

Modules shall only import the necessary information

Modules shall check passed API

constants shall be placed and organized in a standard type header

Modules shall allow the enabling/ disabling of detection and reporting of

and compiler specific scope shall be placed and organized in a single type

implemented by AUTOSAR Basic Software Modules shall be void

Modules shall not return specific development error codes via the API

<span id="page-17-9"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_CanNm\\_00317\]](#page-53-6)

<span id="page-17-8"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_CanNm\\_00316\]](#page-52-3) [\[SWS\\_CanNm\\_00317\]](#page-53-6)

5

18 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

parameters for validity

development errors.

synchronized PNC shutdown as

and ERA requests to the upper layers

<span id="page-17-3"></span>**[RS\_Nm\_02549]** Nm shall offer interfaces to Request

<span id="page-17-6"></span>**[RS\_Nm\_02565]** <Bus>Nm shall communicate EIRA

<span id="page-17-4"></span>**[RS\_Nm\_02572]** <Bus>Nm shall transmit requests for

NM-PDU

<span id="page-17-7"></span>**[RS\_Nm\_02571]** Nm shall handle requests for

<span id="page-17-5"></span>**[RS\_Nm\_02573]** <Bus>Nm shall handle

<span id="page-17-2"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-17-11"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-17-14"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-17-0"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-17-1"></span>**[SRS\_BSW\_00353]** All integer type definitions of target

header

<span id="page-17-13"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-17-15"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-17-10"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

[\[SWS\\_CanNm\\_00211\]](#page-60-2) [\[SWS\\_CanNm\\_00213\]](#page-60-3) [\[SWS\\_CanNm\\_00214\]](#page-61-1) [\[SWS\\_CanNm\\_00215\]](#page-62-2) [\[SWS\\_CanNm\\_00216\]](#page-63-2) [\[SWS\\_CanNm\\_00217\]](#page-64-1) [\[SWS\\_CanNm\\_00218\]](#page-65-1) [\[SWS\\_CanNm\\_00219\]](#page-67-2) [\[SWS\\_CanNm\\_00220\]](#page-68-2) [\[SWS\\_CanNm\\_00221\]](#page-69-2) [\[SWS\\_CanNm\\_00222\]](#page-69-3) [\[SWS\\_CanNm\\_00223\]](#page-70-1) [\[SWS\\_CanNm\\_00224\]](#page-71-1) [\[SWS\\_CanNm\\_00227\]](#page-73-3) [\[SWS\\_CanNm\\_00228\]](#page-78-1) [\[SWS\\_CanNm\\_00231\]](#page-79-2) [\[SWS\\_CanNm\\_00234\]](#page-82-3) [\[SWS\\_CanNm\\_00331\]](#page-66-2) [\[SWS\\_CanNm\\_00338\]](#page-74-1) [\[SWS\\_CanNm\\_00344\]](#page-80-3) [\[SWS\\_CanNm\\_91001\]](#page-80-2) [\[SWS\\_CanNm\\_91004\]](#page-75-1) [\[SWS\\_CanNm\\_91005\]](#page-76-3) [\[SWS\\_CanNm\\_91006\]](#page-77-4)

[\[SWS\\_CanNm\\_00213\]](#page-60-3) [\[SWS\\_CanNm\\_00214\]](#page-61-1) [\[SWS\\_CanNm\\_00215\]](#page-62-2) [\[SWS\\_CanNm\\_00216\]](#page-63-2) [\[SWS\\_CanNm\\_00217\]](#page-64-1) [\[SWS\\_CanNm\\_00218\]](#page-65-1) [\[SWS\\_CanNm\\_00219\]](#page-67-2) [\[SWS\\_CanNm\\_00220\]](#page-68-2) [\[SWS\\_CanNm\\_00221\]](#page-69-2) [\[SWS\\_CanNm\\_00222\]](#page-69-3) [\[SWS\\_CanNm\\_00223\]](#page-70-1) [\[SWS\\_CanNm\\_00224\]](#page-71-1) [\[SWS\\_CanNm\\_00226\]](#page-72-2) [\[SWS\\_CanNm\\_00227\]](#page-73-3) [\[SWS\\_CanNm\\_00228\]](#page-78-1) [\[SWS\\_CanNm\\_00231\]](#page-79-2) [\[SWS\\_CanNm\\_00331\]](#page-66-2) [\[SWS\\_CanNm\\_00338\]](#page-74-1) [\[SWS\\_CanNm\\_91001\]](#page-80-2) [\[SWS\\_CanNm\\_91002\]](#page-59-1) [\[SWS\\_CanNm\\_91004\]](#page-75-1) [\[SWS\\_CanNm\\_91005\]](#page-76-3)

[\[SWS\\_CanNm\\_00211\]](#page-60-2) [\[SWS\\_CanNm\\_00213\]](#page-60-3) [\[SWS\\_CanNm\\_00214\]](#page-61-1) [\[SWS\\_CanNm\\_00215\]](#page-62-2) [\[SWS\\_CanNm\\_00216\]](#page-63-2) [\[SWS\\_CanNm\\_00217\]](#page-64-1) [\[SWS\\_CanNm\\_00218\]](#page-65-1) [\[SWS\\_CanNm\\_00219\]](#page-67-2) [\[SWS\\_CanNm\\_00220\]](#page-68-2) [\[SWS\\_CanNm\\_00221\]](#page-69-2) [\[SWS\\_CanNm\\_00222\]](#page-69-3) [\[SWS\\_CanNm\\_00223\]](#page-70-1) [\[SWS\\_CanNm\\_00226\]](#page-72-2) [\[SWS\\_CanNm\\_00227\]](#page-73-3) [\[SWS\\_CanNm\\_00331\]](#page-66-2) [\[SWS\\_CanNm\\_00338\]](#page-74-1) [\[SWS\\_CanNm\\_91004\]](#page-75-1) [\[SWS\\_CanNm\\_91005\]](#page-76-3)

[\[SWS\\_CanNm\\_00035\]](#page-37-2) [\[SWS\\_CanNm\\_00091\]](#page-21-1) [\[SWS\\_CanNm\\_00132\]](#page-67-1) [\[SWS\\_CanNm\\_00133\]](#page-68-1) [\[SWS\\_CanNm\\_00138\]](#page-70-2) [\[SWS\\_CanNm\\_00153\]](#page-73-1) [\[SWS\\_CanNm\\_00159\]](#page-40-2) [\[SWS\\_CanNm\\_00160\]](#page-40-4) [\[SWS\\_CanNm\\_00333\]](#page-66-1) [\[SWS\\_CanNm\\_00351\]](#page-81-1)

[\[SWS\\_CanNm\\_00211\]](#page-60-2) [\[SWS\\_CanNm\\_00213\]](#page-60-3) [\[SWS\\_CanNm\\_00214\]](#page-61-1) [\[SWS\\_CanNm\\_00215\]](#page-62-2) [\[SWS\\_CanNm\\_00216\]](#page-63-2) [\[SWS\\_CanNm\\_00217\]](#page-64-1) [\[SWS\\_CanNm\\_00218\]](#page-65-1) [\[SWS\\_CanNm\\_00219\]](#page-67-2) [\[SWS\\_CanNm\\_00220\]](#page-68-2) [\[SWS\\_CanNm\\_00221\]](#page-69-2) [\[SWS\\_CanNm\\_00222\]](#page-69-3) [\[SWS\\_CanNm\\_00223\]](#page-70-1) [\[SWS\\_CanNm\\_00226\]](#page-72-2) [\[SWS\\_CanNm\\_00227\]](#page-73-3) [\[SWS\\_CanNm\\_00228\]](#page-78-1) [\[SWS\\_CanNm\\_00231\]](#page-79-2) [\[SWS\\_CanNm\\_00331\]](#page-66-2) [\[SWS\\_CanNm\\_00338\]](#page-74-1) [\[SWS\\_CanNm\\_91001\]](#page-80-2) [\[SWS\\_CanNm\\_91004\]](#page-75-1) [\[SWS\\_CanNm\\_91005\]](#page-76-3) [\[SWS\\_CanNm\\_91006\]](#page-77-4)

[\[SWS\\_CanNm\\_91006\]](#page-77-4)

[\[SWS\\_CanNm\\_91006\]](#page-77-4)

[\[SWS\\_CanNm\\_00316\]](#page-52-3)

[\[SWS\\_CanNm\\_00316\]](#page-52-3)

[\[SWS\\_CanNm\\_00224\]](#page-71-1)

[\[SWS\\_CanNm\\_00510\]](#page-81-2)

4

<span id="page-18-3"></span>**[SRS\_BSW\_00460]** Reentrancy Levels [\[SWS\\_CanNm\\_00208\]](#page-58-2) [\[SWS\\_CanNm\\_00211\]](#page-60-2)

**Requirement Description Satisfied by**

execute a service offered by a BSW module in different partitions

shall satisfy all interfaces requested

errors shall follow a naming rule

types shall be passed as a value.

5

19 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

by the generic module

<span id="page-18-6"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

<span id="page-18-4"></span>**[SRS\_BSW\_00461]** Modules called by generic modules

<span id="page-18-1"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule

<span id="page-18-2"></span>**[SRS\_BSW\_00481]** Invalid configuration set selection

<span id="page-18-0"></span>**[SRS\_BSW\_00483]** BSW Modules shall handle buffer

<span id="page-18-7"></span>**[SRS\_BSW\_00482]** Get version information function shall

<span id="page-18-5"></span>**[SRS\_BSW\_00484]** Input parameters of scalar and enum

follow a naming rule

alignments internally

[\[SWS\\_CanNm\\_00208\]](#page-58-2) [\[SWS\\_CanNm\\_00231\]](#page-79-2)

[\[SWS\\_CanNm\\_00331\]](#page-66-2)

[\[SWS\\_CanNm\\_00217\]](#page-64-1)

[\[SWS\\_CanNm\\_00316\]](#page-52-3)

4

**Table 6.1: Requirements Tracing**

Details about the SRS Requirements can be found in AUTOSAR General Requirements on Basic Software Modules [\[7\]](#page-10-8) and Requirements on AUTOSAR Network Man-

20 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**Requirement Description Satisfied by**

constant structure

follow a naming rule

shall be passed as a reference to a

be passed as a reference to the constant array base type

<span id="page-19-1"></span>**[SRS\_BSW\_00485]** Input parameters of structure type

<span id="page-19-2"></span>**[SRS\_BSW\_00486]** Input parameters of array type shall

<span id="page-19-0"></span>**[SRS\_BSW\_00487]** Errors for module initialization shall

agement [\[8\]](#page-10-9).

<span id="page-20-0"></span>**7 Functional specification**

The AUTOSAR CanNm is based on decentralized direct network management strategy, which means that every network node performs activities self-sufficient depending on the Network Management PDUs only that are received or transmitted within the

The AUTOSAR CanNm algorithm is based on periodic Network Management PDUs, which are received by all nodes in the cluster via broadcast transmission. Reception of Network Management PDUs indicates that sending nodes want to keep the network management cluster awake. If any node is ready to go to the Bus-Sleep Mode, it stops sending Network Management PDUs, but as long as Network Management PDUs from other nodes are received, it postpones transition to the Bus-Sleep Mode. Finally, if a dedicated timer elapses because no Network Management PDUs are received any-

If any node in the network management cluster requires bus-communication, it can wake-up the network management cluster from the Bus-Sleep Mode by transmitting Network Management PDUs. For more details concerning wakeup procedure itself

The overall state machine of the AUTOSAR CanNm algorithm can be defined as fol-

**[SWS\_CanNm\_00089]** dThe AUTOSAR CanNm state machine shall contain states, transitions and triggers required for the AUTOSAR CanNm algorithm seen from point

Note: An UML state chart of the AUTOSAR CanNm state machine from point of view of one single node in the network management cluster can be found in detail in the API

In the following chapter operational modes of the AUTOSAR CanNm algorithm are

**[SWS\_CanNm\_00092]** dThe AUTOSAR CanNm shall contain three operational modes

21 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

Note: State transitions have to be performed latest within the next main function.

more, every node initiates transition to the Bus-Sleep Mode.

of view of one single node in the network management cluster.c

please refer to the AUTOSAR SWS ComM [\[9\]](#page-10-10).

<span id="page-20-1"></span>**7.1 Coordination algorithm**

communication system.

specification chapter 8).

described in detail.

• Network Mode

<span id="page-20-2"></span>**7.2 Operational Modes**

visible at the module's interface:

lows:

**[SWS\_CanNm\_00093]** dChanges of the AUTOSAR CanNm operational modes shall

dWhen [CanNm\\_GetState](#page-70-3) is called CanNm shall return the current NM state and

**[SWS\_CanNm\_00094]** dThe Network Mode shall consist of three internal states:

<span id="page-21-4"></span>**[SWS\_CanNm\_00314]** dWhen the Network Mode is entered from Bus-Sleep, by de-

<span id="page-21-3"></span>**[SWS\_CanNm\_00315]** dWhen the Network Mode is entered from Prepare Bus-Sleep

<span id="page-21-5"></span>**[SWS\_CanNm\_00096]** dWhen the Network Mode is entered, the CanNm module shall

dWhen the Network Mode is entered, CanNm shall notify the upper layer of the new

22 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

current operational mode by calling the callback function [Nm\\_NetworkMode](#page-82-4).c

Mode, by default, the CanNm module shall enter the Repeat Message State.c

fault, the CanNm module shall enter the Repeat Message State.c

be notified to the upper layer by means of callback functions.c

*Upstream requirements:* [RS\\_Nm\\_00050,](#page-15-1) [SRS\\_BSW\\_00483](#page-18-0)

• Prepare Bus-Sleep Mode

• Bus-Sleep Mode

<span id="page-21-1"></span>**[SWS\_CanNm\_00091]**

<span id="page-21-0"></span>**7.2.1 Network Mode**

• Repeat Message State

• Normal Operation State

• Ready Sleep State

start the NM-Timeout Timer.c

*Upstream requirements:* [RS\\_Nm\\_00051](#page-15-2)

<span id="page-21-2"></span>**[SWS\_CanNm\_00097]**

c

mode.c

c

<span id="page-22-3"></span>**[SWS\_CanNm\_00098]** dAt successful reception of a Network Management PDU (call of [CanNm\\_RxIndication](#page-79-1)) in the Network Mode, the CanNm module shall restart the

dAt successful transmission of a Network Management PDU (call of [CanNm\\_TxCon](#page-78-2)[firmation](#page-78-2) with [E\\_OK](#page-57-3)) in the Network Mode, the CanNm module shall restart the

Note: If [CanNmImmediateTxconfEnabled](#page-94-0) is enabled it is assumed that each Network Management PDU transmission request results in a successful Network Manage-

<span id="page-22-4"></span>**[SWS\_CanNm\_00206]** dThe CanNm module shall reset the NM-Timeout Timer every

**[SWS\_CanNm\_00147]** dIf [CanNm\\_PassiveStartUp](#page-60-4) is called in the Network Mode,

dIf function [CanNm\\_PnLearningRequest](#page-75-2) is called on a channel where [CanNmDy](#page-106-0)[namicPncToChannelMappingEnabled](#page-106-0) is set to TRUE and CanNm is in the Network Mode the CanNm module shall set the Repeat Message Bit and the Partial Network Learning Bit in the CBV to 1 on this channel and change to or restart the Repeat

dIf the bits Partial Network Learning and Repeat Message Request both are received with value 1 on a channel where [CanNmDynamicPncToChannelMappingEnabled](#page-106-0) is set to TRUE and CanNm is in the Network Mode, then CanNm shall set the Partial Network Learning Bit in the CBV to 1 on this channel and change to or restart the

Note: Restart in [\[SWS\\_CanNm\\_00380\]](#page-22-1) or [\[SWS\\_CanNm\\_00381\]](#page-22-2) means that CanNm is already in Repeat Message State and then a complete re-entry of the Repeat Mes-

23 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

the CanNm module shall not execute this service and shall return [E\\_NOT\\_OK](#page-57-4).c

NM-Timeout Timer if PDU transmission ability is enabled.c

<span id="page-22-0"></span>**[SWS\_CanNm\_00099]**

NM-Timeout Timer.c

ment PDU transmission.

<span id="page-22-1"></span>**[SWS\_CanNm\_00380]**

Message State.c

<span id="page-22-2"></span>**[SWS\_CanNm\_00381]**

Repeat Message State.c

time it is started or restarted.c

*Upstream requirements:* [RS\\_Nm\\_02547](#page-16-0)

*Upstream requirements:* [RS\\_Nm\\_02547](#page-16-0)

sage State has to be performed once.

*Upstream requirements:* [RS\\_Nm\\_00151](#page-15-3)

For nodes that are not in passive mode (refer to [Section](#page-41-0) [7.9.3\)](#page-41-0) the Repeat Message State ensures, that any transition from Bus-Sleep or Prepare Bus-Sleep to the Network Mode becomes visible to the other nodes on the network. Additionally, it ensures that any node stays active for a minimum amount of time. It can be used for detection of

**[SWS\_CanNm\_00100]** dWhen the Repeat Message State is entered the CanNm module shall (re-)start transmission of Network Management PDUs unless passive mode

<span id="page-23-4"></span>**[SWS\_CanNm\_00101]** dWhen the NM-Timeout Timer expires in the Repeat Message

dWhen the NM-Timeout Timer expires in the Repeat Message State the CanNm mod-

**[SWS\_CanNm\_00102]** dThe network management state machine shall stay in the Repeat Message State for a configurable amount of time determined by the [CanNmRe](#page-113-0)[peatMessageTime](#page-113-0) (configuration parameter); after that time the CanNm module shall

dWhen Repeat Message State is left and if the network has been requested (see [\[SWS\\_CanNm\\_00104\]](#page-29-2)), the CanNm module shall enter the Normal Operation State.c

dWhen Repeat Message State is left and if the network has been released (see

**[SWS\_CanNm\_00107]** dIf [CanNmNodeDetectionEnabled](#page-109-0) is set to TRUE CanNm

**[SWS\_CanNm\_00137]** dIf the service [CanNm\\_RepeatMessageRequest](#page-69-4) is called in Repeat Message State, Prepare Bus-Sleep Mode or Bus-Sleep Mode, the CanNm

24 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[\[SWS\\_CanNm\\_00105\]](#page-29-3)), the CanNm module shall enter the Ready Sleep State.c

shall clear the Repeat Message Bit when leaving the Repeat Message State.c

module shall not execute the service and return [E\\_NOT\\_OK](#page-57-4).c

State, the CanNm module shall (re-)start the NM-Timeout Timer.c

ule shall report [CANNM\\_E\\_NETWORK\\_TIMEOUT](#page-52-4) to the DET.c

<span id="page-23-0"></span>**7.2.1.1 Repeat Message State**

is enabled and/or communication is disabled.c

present nodes.

<span id="page-23-3"></span>**[SWS\_CanNm\_00193]**

<span id="page-23-1"></span>**[SWS\_CanNm\_00103]**

<span id="page-23-2"></span>**[SWS\_CanNm\_00106]**

*Upstream requirements:* [RS\\_Nm\\_00137](#page-15-4)

leave the Repeat Message State.c

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-5)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-5)

**[SWS\_CanNm\_00382]** dIf [CanNmDynamicPncToChannelMappingEnabled](#page-106-0) is set to TRUE CanNm shall clear the Partial Network Learning Bit when leaving the Repeat

The Normal Operation State ensures that any node can keep the network management

**[SWS\_CanNm\_00116]** dWhen the Normal Operation State is entered from Ready Sleep State, the CanNm module shall start transmission of Network Management

Note: If passive mode is enabled or the Network Management PDU transmission ability

<span id="page-24-4"></span>**[SWS\_CanNm\_00117]** dWhen the NM-Timeout Timer expires in the Normal Operation

dWhen the NM-Timeout Timer expires in the Normal Operation State the CanNm mod-

dWhen the network is released and the current state is Normal Operation State, the CanNm module shall enter the Ready Sleep state (refer to [\[SWS\\_CanNm\\_00105\]](#page-29-3)).c

dIf [CanNmNodeDetectionEnabled](#page-109-0) is set to TRUE and Repeat Message Request Bit is received in the Normal Operation State, the CanNm module shall enter the Repeat

25 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

has been disabled no NM PDUs are transmitted, therefore no action is required.

State, the CanNm module shall (re-)start the NM-Timeout Timer.c

ule shall report [CANNM\\_E\\_NETWORK\\_TIMEOUT](#page-52-4) to the DET.c

*Upstream requirements:* [RS\\_Nm\\_00153,](#page-15-6) [RS\\_Nm\\_02549](#page-17-3)

Message State.c

PDUs.c

<span id="page-24-2"></span>**[SWS\_CanNm\_00194]**

<span id="page-24-1"></span>**[SWS\_CanNm\_00118]**

<span id="page-24-3"></span>**[SWS\_CanNm\_00119]**

Message State.c

*Upstream requirements:* [RS\\_Nm\\_00137](#page-15-4)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-5)

<span id="page-24-0"></span>**7.2.1.2 Normal Operation State**

cluster awake as long as the network is requested.

<span id="page-25-2"></span>**[SWS\_CanNm\_00120]**

<span id="page-25-3"></span>**[SWS\_CanNm\_00121]**

*Upstream requirements:* [RS\\_Nm\\_00153,](#page-15-6) [RS\\_Nm\\_02549](#page-17-3)

*Upstream requirements:* [RS\\_Nm\\_00153,](#page-15-6) [RS\\_Nm\\_02549](#page-17-3)

shall enter the Repeat Message State.c

shall set the Repeat Message Bit.c

the network management cluster awake.

transmission of PN shutdown messages.

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-5)

<span id="page-25-0"></span>**7.2.1.3 Ready Sleep State**

Network Management PDUs.c

<span id="page-25-1"></span>**[SWS\_CanNm\_00110]**

required.

dIf [CanNmNodeDetectionEnabled](#page-109-0) is set to TRUE and function [CanNm\\_Re](#page-69-4)[peatMessageRequest](#page-69-4) is called in the Normal Operation State, the CanNm module

dIf [CanNmNodeDetectionEnabled](#page-109-0) is set to TRUE and function [CanNm\\_Re](#page-69-4)[peatMessageRequest](#page-69-4) is called in the Normal Operation State the CanNm module

The Ready Sleep State ensures that any node in the network management cluster waits with transition to the Prepare Bus-Sleep Mode as long as any other node keeps

**[SWS\_CanNm\_00108]** dWhen the Ready Sleep State is entered from Repeat Message State or Normal Operation State, the CanNm module shall stop transmission of

Note: If passive mode is enabled no NM PDUs are transmitted, therefore no action is

Note: If passive mode is disabled in some cases NM PDUs have to be transmitted in Ready Sleep State to grant a synchronized shutdown in the network, e.g. re-

<span id="page-25-4"></span>**[SWS\_CanNm\_00109]** dWhen the NM-Timeout Timer expires in the Ready Sleep

dWhen the network is requested and the current state is the Ready Sleep State, the CanNm module shall enter Normal Operation State (refer to [\[SWS\\_CanNm\\_00104\]](#page-29-2)).c

26 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

State, the CanNm module shall enter the Prepare Bus-Sleep Mode.c

<span id="page-26-3"></span>**[SWS\_CanNm\_00111]**

<span id="page-26-4"></span>**[SWS\_CanNm\_00112]**

<span id="page-26-5"></span>**[SWS\_CanNm\_00113]**

the Repeat Message Bit.c

Bus-Sleep Mode.

<span id="page-26-1"></span>**[SWS\_CanNm\_00114]**

<span id="page-26-2"></span>**[SWS\_CanNm\_00088]**

work Management Protocol]).c

enter the Repeat Message State.c

<span id="page-26-0"></span>**7.2.2 Prepare Bus-Sleep Mode**

*Upstream requirements:* [RS\\_Nm\\_00051](#page-15-2)

layer by calling [Nm\\_PrepareBusSleepMode](#page-82-5).c

*Upstream requirements:* [RS\\_Nm\\_00054,](#page-15-7) [RS\\_Nm\\_00149](#page-15-8)

Message State.c

*Upstream requirements:* [RS\\_Nm\\_00153,](#page-15-6) [RS\\_Nm\\_02549](#page-17-3)

*Upstream requirements:* [RS\\_Nm\\_00153,](#page-15-6) [RS\\_Nm\\_02549](#page-17-3)

*Upstream requirements:* [RS\\_Nm\\_00153,](#page-15-6) [RS\\_Nm\\_02549](#page-17-3)

dIf [CanNmNodeDetectionEnabled](#page-109-0) is set to TRUE and Repeat Message Request Bit is received in the Ready Sleep State, the CanNm module shall enter the Repeat

dIf [CanNmNodeDetectionEnabled](#page-109-0) is set to TRUE and function [CanNm\\_Re](#page-69-4)[peatMessageRequest](#page-69-4) is called in the Ready Sleep State, the CanNm module shall

dIf [CanNmNodeDetectionEnabled](#page-109-0) is set to TRUE and function [CanNm\\_Re](#page-69-4)[peatMessageRequest](#page-69-4) is called in Ready Sleep State the CanNm module shall set

The purpose of the Prepare Bus-Sleep Mode is to ensure that all nodes have time to stop their network activity before the Bus-Sleep Mode is entered. In Prepare Bus-Sleep Mode the bus activity is calmed down (i.e. queued messages are transmitted in order to make all Tx-buffers empty) and finally there is no activity on the bus in the Prepare

dWhen Prepare Bus-Sleep Mode is entered, the CanNm module shall notify the upper

dThe parameter [CanNmStayInPbsEnabled](#page-114-0) shall match parameter NmStayInPbsEnabled from the PRS\_Nm\_00506 specification ([\[1,](#page-10-2) Specification of the AUTOSAR Net-

Note: PRS\_Nm\_00506 implicitly contains that if [CanNmStayInPbsEnabled](#page-114-0) is enabled CanNm will never be left due to a timeout, i.e. CanNm will stay in Prepare Bus-Sleep Mode until either ECU goes to Power Off or any restart reason applies.

27 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

dAt successful reception of a Network Management PDU in the Prepare Bus-Sleep Mode, the CanNm Module shall enter the Network Mode; by default the CanNm Module

**[SWS\_CanNm\_00123]** dWhen the network is requested in the Prepare Bus-Sleep Mode, the CanNm module shall enter the Network Mode; by default the CanNm Mod-

**[SWS\_CanNm\_00122]** dWhen the network has been requested (see [\[SWS\\_CanNm\\_00104\]](#page-29-2)) in the Prepare Bus-Sleep Mode and the CanNm module has entered Network Mode and if [CanNmImmediateRestartEnabled](#page-94-1) (configuration parameter) is set to TRUE, the CanNm module shall transmit a Network Management

Rationale: Other nodes in the cluster are still in Prepare Bus-Sleep Mode; in the exceptional situation described above transition into the Bus-Sleep Mode shall be avoided

Caused by the transmission offset for Network Management PDUs in CanNm, the transmission of the first Network Management PDU in Repeat Message State can be delayed significantly. In order to avoid a delayed re-start of the network the transmis-

Note: If [CanNmImmediateRestartEnabled](#page-94-1) is set to TRUE and a wake-up line is used, a burst of Network Management PDUs occurs if all network nodes get a network

The purpose of the Bus-Sleep Mode is to reduce power consumption in the node when no messages are to be exchanged. The communication controller is switched into the sleep mode, respective wakeup mechanisms are activated and finally power consump-

If [CanNmStayInPbsEnabled](#page-114-0) is disabled and a configurable amount of time determined by the [CanNmTimeoutTime](#page-115-0) + [CanNmWaitBusSleepTime](#page-116-0) (both configuration parameters) is identically configured for all nodes in the network management cluster, all nodes in the network management cluster that are coordinated with use of the AU-TOSAR NM algorithm perform the transition into the Bus-Sleep Mode at approximately

Note: The parameters [CanNmTimeoutTime](#page-115-0) and [CanNmWaitBusSleepTime](#page-116-0) should have the same values within all network nodes of the network management cluster.

28 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

shall enter the Repeat Message State (refer to [\[SWS\\_CanNm\\_00315\]](#page-21-3)).c

ule shall enter the Repeat Message State (refer to [\[SWS\\_CanNm\\_00315\]](#page-21-3)).c

and bus-communication shall be restored as fast as possible.

tion is reduced to the adequate level in the Bus-Sleep Mode.

sion of a Network Management PDU can be requested immediately.

<span id="page-27-1"></span>**[SWS\_CanNm\_00124]**

PDU.c

*Upstream requirements:* [RS\\_Nm\\_00151](#page-15-3)

request in Prepare Bus-Sleep Mode.

<span id="page-27-0"></span>**7.2.3 Bus-Sleep Mode**

the same time.

Depending on the specific implementation, transition into the Bus-Sleep Mode takes place exactly or approximately at the same time; time jitter for this transition depends

• Network Management PDU waiting time in the Tx-queue (if transmission confir-

In the best case only oscillator's drift should be taken into account for a configurable amount of time determined by the value [CanNmTimeoutTime](#page-115-0) + [CanNmWaitBus-](#page-116-0)

dWhen Bus-Sleep Mode is entered, except by default at initialization, the CanNm module shall notify the upper layer by calling the callback function [Nm\\_BusSleepMode](#page-82-6).c

dWhen the CanNm module successfully receives a Network Management PDU (call of [CanNm\\_RxIndication](#page-79-1)) in the Bus-Sleep Mode, the CanNm module shall notify the

Rationale: To avoid race conditions and state inconsistencies between Network and Mode Management, CanNm will not automatically perform the transition from Bus-Sleep Mode to Network Mode. CanNm will only inform the upper layers which have to make the wake-up decision. Network Management PDU reception in Bus-Sleep Mode must be handled depending on the current state of the ECU shutdown/startup process.

**[SWS\_CanNm\_00336]** dWhen the CanNm module successfully receives a Network Management PDU (call of [CanNm\\_RxIndication](#page-79-1)) in the Bus-Sleep Mode, the

dIf [CanNm\\_PassiveStartUp](#page-60-4) is called in the Bus-Sleep Mode or Prepare Bus-Sleep Mode, the CanNm module shall enter the Network Mode; by default the CanNm module shall enter the Repeat Message State (refer to [\[SWS\\_CanNm\\_00314\]](#page-21-4) and

29 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

CanNm module shall report the error [CANNM\\_E\\_NET\\_START\\_IND](#page-52-5) to the DET.c

upper layer by calling the callback function [Nm\\_NetworkStartIndication](#page-82-7).c

• NM-task cycle time (if tasks are not synchronized with a global time),

on the following factors:

<span id="page-28-0"></span>**[SWS\_CanNm\_00126]**

<span id="page-28-1"></span>**[SWS\_CanNm\_00127]**

<span id="page-28-2"></span>**[SWS\_CanNm\_00128]**

[\[SWS\\_CanNm\\_00315\]](#page-21-3)).c

*Upstream requirements:* [RS\\_Nm\\_02536](#page-16-1)

• internal clock precision (oscillator's drift),

[SleepTime](#page-116-0) (both configuration parameters).

*Upstream requirements:* [RS\\_Nm\\_00051](#page-15-2)

*Upstream requirements:* [RS\\_Nm\\_00151](#page-15-3)

mation is made immediately after transmit request).

Note: In the Prepare Bus-Sleep Mode and Bus-Sleep Mode is assumed that the net-

dWhen the network is requested in Bus-Sleep Mode, the CanNm module shall enter the Network Mode; by default the CanNm module shall enter the Repeat Message

Network states (i.e. 'requested' and 'released') are two additional states of the AU-TOSAR CanNm state machine that exist in parallel to the state machine. Network states denote, whether the software components need to communicate on the bus (the network state is then 'requested'); or whether the software components don't have to communicate on the bus (the bus network state is then 'released'); note that if the network is released an ECU may still communicate because some other ECU still request

dThe function call [CanNm\\_NetworkRequest](#page-60-5) shall request the network. I.e. the

dThe function call [CanNm\\_NetworkRelease](#page-61-2) shall release the network. I.e. the

**[SWS\_CanNm\_00141]** dIf the initialization of the CanNm module ([CanNm\\_Init](#page-58-3)) is successful, the CanNm module shall set the Network Management State to Bus-Sleep

Note: The CanNm module should be initialized after LSduR and the according lower layer (e.g. CanIf) are initialized and before any other network management service is

30 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

work is released, unless bus communication is explicitly requested.

State (refer to [\[SWS\\_CanNm\\_00314\]](#page-21-4) and [\[SWS\\_CanNm\\_00104\]](#page-29-2)).c

*Upstream requirements:* [RS\\_Nm\\_00045,](#page-15-10) [RS\\_Nm\\_00047,](#page-15-5) [RS\\_Nm\\_02513](#page-16-2)

*Upstream requirements:* [RS\\_Nm\\_00045,](#page-15-10) [RS\\_Nm\\_00047,](#page-15-5) [RS\\_Nm\\_02513](#page-16-2)

CanNm module shall change network state to 'requested'.c

CanNm module shall change network state to 'released'.c

<span id="page-29-4"></span>**[SWS\_CanNm\_00129]**

<span id="page-29-0"></span>**7.3 Network states**

the network.

<span id="page-29-2"></span>**[SWS\_CanNm\_00104]**

<span id="page-29-3"></span>**[SWS\_CanNm\_00105]**

<span id="page-29-1"></span>**7.4 Initialization**

Mode.c

called.

*Upstream requirements:* [RS\\_Nm\\_00046](#page-15-9)

**[SWS\_CanNm\_00143]** dWhen initialized, by default, the CanNm module shall set the

**[SWS\_CanNm\_00144]** dWhen initialized, by default, the CanNm module shall enter

**[SWS\_CanNm\_00060]** dThe function [CanNm\\_Init](#page-58-3) shall select the active configuration set by means of a configuration pointer parameter being passed (see [CanNm\\_-](#page-58-3)

<span id="page-30-2"></span>**[SWS\_CanNm\_00061]** dIf [CanNmGlobalPnSupport](#page-93-0) is set to TRUE and CanNm is initialized (call of [CanNm\\_Init](#page-58-3)) then CanNm shall stop the NM Message Tx Timeout

**[SWS\_CanNm\_00023]** dDuring initialization the CanNm module shall deactivate the

**[SWS\_CanNm\_00033]** dAfter initialization the CanNm module shall stop the transmis-

Note: If [CanNmPassiveModeEnabled](#page-95-0) is set to TRUE the CanNm Message Cycle is not needed, because no Network Management PDUs are transmitted by such nodes.

**[SWS\_CanNm\_00025]** dDuring initialization the CanNm module shall set each byte of

<span id="page-30-1"></span>**[SWS\_CanNm\_00085]** dDuring initialization the CanNm module shall set the Control

**[SWS\_CanNm\_00500]** dDuring initialization and if [CanNmPnEnabled](#page-112-0) is TRUE, the

dIf [CanNmSynchronizedPncShutdownEnabled](#page-115-1) is set to TRUE, the CanNm module shall consider transmission of PN shutdown message as inactive after initialization .c

31 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

CanNm module shall set each byte of the PNC bit vector to 0x00.c

*Upstream requirements:* [RS\\_Nm\\_02517,](#page-16-3) [RS\\_Nm\\_02519](#page-16-4)

sion of Network Management PDUs by stopping the Message Cycle Timer.c

network state to 'released'c

the Bus-Sleep Mode.c

bus load reduction.c

the user data to 0xFF.c

Bit Vector to 0x00.c

<span id="page-30-0"></span>**[SWS\_CanNm\_00511]**

[Init](#page-58-3)).c

Timer.c

**[SWS\_CanNm\_00146]** dThe AUTOSAR CanNm algorithm shall be processor independent, which means; it shall not rely on any processor specific hardware support and thus shall be realizable on any processor architecture that is in the scope of AU-

**[SWS\_CanNm\_00246]** dThe configuration parameter [CanNmTimeoutTime](#page-115-0) shall de-

**[SWS\_CanNm\_00247]** dThe configuration parameter [CanNmRepeatMessageTime](#page-113-0) shall determine the AUTOSAR CanNm timing parameter Repeat Message Time.c

**[SWS\_CanNm\_00248]** dThe configuration parameter [CanNmWaitBusSleepTime](#page-116-0)

**[SWS\_CanNm\_00249]** dThe configuration parameter [CanNmRemoteSleepIndTime](#page-113-1) shall determine the AUTOSAR CanNm timing parameter Remote Sleep Indication

The figure below shows the format of the Network Management PDU for an example with 8 bytes where Source Node Identifier (SNI) is located in the first byte and the Control Bit Vector (CBV) at the second byte, user data is used and partial network is enabled. User data range is located between the system bytes and the PNC bit vector:

5

32 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0

shall determine the AUTOSAR CanNm timing parameter Wait Bus-Sleep Time.c

termine the AUTOSAR CanNm timing parameter NM-Timeout Time.c

<span id="page-31-3"></span>**7.6 Network Management PDU Structure**

<span id="page-31-0"></span>**7.5 Execution**

TOSAR.c

Time.c

<span id="page-31-1"></span>**7.5.1 Processor architecture**

<span id="page-31-2"></span>**7.5.2 Timing parameters**

Byte 7 PNC bit vector – byte 3 Byte 6 PNC bit vector – byte 2 Byte 5 PNC bit vector – byte 1 Byte 4 PNC bit vector – byte 0

Byte 3 User data 1 Byte 2 User data 0

4

**Table 7.1: Network Management PDU Format Example**

dThe location of the Source Node Identifier shall be configurable by means of [CanNm-](#page-111-0)

Note: Setting the [CanNmPduNidPosition](#page-111-0) to off means that in the NM PDU no space is occupied by the Source Node Identifier. Hence one more byte is available for user

dThe location of the Control Bit Vector shall be configurable by means of [CanNmP-](#page-111-1)

• Setting the [CanNmPduCbvPosition](#page-111-1) to off means that in the NM PDU no space

• The location of the PNC bit vector is configurable by means of NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NM-channel. The location of the PNC bit vector is placed after the system bytes (CBV and

dThe remaining bytes not assigned to Nm System Bytes or PNC bit vector shall be

Note: According to [\[10\]](#page-10-11) ([TPS\_SYST\_03069], [TPS\_SYST\_03070], [TPS\_SYST\_- 03071], and [TPS\_SYST\_03072]) the use and location of user data is configurable. If user data is used, the user data is placed within the PduLength of the NM-PDU and does not overlap with the range of system bytes or PNC bit vector. If partial network functionaliy is enabled ([CanNmPnEnabled](#page-112-0) is set to TRUE) and user data is used, the user data range is exclusively located either between the system bytes and the PNC

33 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

is occupied by the CBV. Hence one more byte is available for user data.

Byte 1 Control Bit Vector (CBV) Byte 0 Source Node Identifier (SNI)

<span id="page-32-0"></span>**[SWS\_CanNm\_00074]**

data or PNC bit vector.

<span id="page-32-1"></span>**[SWS\_CanNm\_00075]**

<span id="page-32-2"></span>**[SWS\_CanNm\_00501]**

available for User Data.c

*Upstream requirements:* [RS\\_Nm\\_02541](#page-16-5)

Note:

*Upstream requirements:* [RS\\_Nm\\_02505,](#page-15-11) [RS\\_Nm\\_02541](#page-16-5)

[PduNidPosition](#page-111-0) to Byte 0, Byte 1, or off.c

*Upstream requirements:* [RS\\_Nm\\_02541](#page-16-5)

[duCbvPosition](#page-111-1) to Byte 0, Byte 1, or off.c

SNI) and within the PduLength of the NM-PDU.

Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0

bit vector or between the PNC bit vector and the end of the NM-PDU. The length of

• If the user data range resides between the system bytes and the PNC bit vector, then the length of the user data range is determined by the difference of the PNC

• If the user data range resides between the PNC bit vector and the end of the NM-PDU, then the length of the user data range is determined by the difference of the NM-PDU length and the position/index of the last byte of the PNC bit vector

If partial network functionaliy is disabled ([CanNmPnEnabled](#page-112-0) is set to FALSE) and user data is used, the user data range is determined by the difference of NM-PDU length

Note: The length of the Network Management PDU is defined by the PduLength parameter in the "global" EcuC module ([ECUC\_EcuC\_00003], see Specification of

Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0

NM Coordinator Sleep Ready Bit Reserved PN

Shutdown Request Bit

Repeat Message Request

Active Wakeup Bit

**Table 7.2: Network Management PDU – Control Bit Vector (CBV)**

Note: The CBV is initialized with 0x00 during initialization (also refer to

dThe CanNm module shall set the Source Node Identifier with the configuration pa-

**[SWS\_CanNm\_00401]** dIf the CanNm performs a state change from Bus Sleep Mode or Prepare Bus Sleep Mode to Network Mode due to a call to [CanNm\\_NetworkRe](#page-60-5)[quest](#page-60-5) (i.e. due to an active wakeup) and [CanNmActiveWakeupBitEnabled](#page-102-0) is

**[SWS\_CanNm\_00402]** dIf the CanNm module leaves the Network Mode and [Can-](#page-102-0)[NmActiveWakeupBitEnabled](#page-102-0) is TRUE, the CanNm module shall clear the Active

34 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

user data range has to be calculated according to the following restrictions:

bit vector offset and the length of the system bytes.

(defined by PNC bit offset + PNC bit vector length)

The figure below describes the format of the Control Bit Vector:

Partial Network Learning Bit

Note: Bits 1 and 2 were used in R3.2 as NM Coordinator ID (Low Bit)

rameter [CanNmNodeId](#page-110-0) unless [CanNmPduNidPosition](#page-111-0) is set to off.c

TRUE, the CanNm shall set the ActiveWakeupBit in the CBV.c

and the length of the system bytes.

Network Information Bit

ECU Configuration [\[11\]](#page-10-12)).

CBV Reserved Partial

[\[SWS\\_CanNm\\_00085\]](#page-30-1)).

<span id="page-33-0"></span>**[SWS\_CanNm\_00013]**

WakeupBit in the CBV.c

*Upstream requirements:* [RS\\_Nm\\_02503](#page-15-12)

<span id="page-34-0"></span>**7.7 Communication Scheduling**

The Network Management PDUs transmission ability is configurable by means of [CanNmPassiveModeEnabled](#page-95-0) (refer also to [Section](#page-41-0) [7.9.3\)](#page-41-0). The transmission mechanisms described in this chapter are only relevant if [CanNmPassiveModeEnabled](#page-95-0) is

Also the Network Management PDU transmission ability can be enabled and disabled by communication control service (refer to [Section](#page-42-1) [7.9.6\)](#page-42-1). The transmission mechanisms described in this chapter are only relevant if the Network Management PDU

**[SWS\_CanNm\_00237]** dThe CanNm module shall provide the periodic transmission mode. In this transmission mode the CanNm module shall send Network Management

**[SWS\_CanNm\_00238]** dThe CanNm module shall optionally provide the periodic transmission mode with bus load reduction. In this transmission mode the CanNm

The periodic transmission mode is used in "Repeat Message State" and "Normal Operation State". Periodic transmission mode with bus load reduction is only available in

Note: The periodic transmission mode is used in the "Repeat Message State" and

The periodic transmission mode with bus load reduction is only used, in the "Normal

dThe immediate transmission confirmation mechanism shall be configurable by means

Note: The immediate transmission confirmation mechanism is used for systems which

Rationale: If the bus access is completely regulated through an offline system design tool, the actual transmit confirmation to inform the Nm about a successful transmission can be regarded as redundant. Since the maximum arbitration time is known it is acceptable to immediately raise the confirmation at the transmission request time.

35 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

don't want to use the actual confirmation from the lower layer (e.g. CanIf).

"Normal Operation State" if the bus load reduction mechanism is disabled.

Operation State" if the bus load reduction mechanism is enabled.

module shall transmit Network Management PDUs due to a specific algorithm.c

<span id="page-34-1"></span>**7.7.1 Transmission**

transmission ability is enabled.

PDUs periodically.c

"Normal Operation State"

<span id="page-34-2"></span>**[SWS\_CanNm\_00071]**

*Upstream requirements:* [RS\\_Nm\\_00142](#page-15-13)

of the [CanNmImmediateTxconfEnabled](#page-94-0).c

FALSE.

Moreover, implementation of superfluous actual transmission confirmation in such a system only for one NM message would mean a significant performance loss regarding the execution time of the overall CAN Interface/Driver layer making the calculated time

<span id="page-35-2"></span>**[SWS\_CanNm\_00005]** dIf the Repeat Message State is not entered via [CanNm\\_Net](#page-60-5)[workRequest](#page-60-5) OR [CanNmImmediateNmTransmissions](#page-107-0) is zero the transmission of NM PDU shall be delayed by [CanNmMsgCycleOffset](#page-107-1) after entering the repeat mes-

<span id="page-35-0"></span>**[SWS\_CanNm\_00334]** dWhen entering the Repeat Message State from Bus Sleep Mode or Prepare Bus Sleep Mode because of [CanNm\\_NetworkRequest\(\)](#page-60-5) (active wakeup) and if [CanNmImmediateNmTransmissions](#page-107-0) is greater zero, the NM PDUs shall be transmitted using [CanNmImmediateNmCycleTime](#page-106-1) as cycle time. The transmission of the first NM PDU shall be triggered as soon as possible. After the transmission the Message Cycle Timer shall be reloaded with [CanNmImmediateNmCycle-](#page-106-1)

**[SWS\_CanNm\_00006]** dIf Normal Operation State is entered from Ready Sleep State

<span id="page-35-1"></span>**[SWS\_CanNm\_00454]** dIf [CanNmPnHandleMultipleNetworkRequests](#page-112-1) is set to TRUE [CanNm\\_NetworkRequest](#page-60-5) shall trigger a state transition from Network Mode to Repeat Message state. If PDU transmission ability is enabled the NM PDUs shall be transmitted using [CanNmImmediateNmCycleTime](#page-106-1) as cycle time. The transmission of the first NM PDU shall be triggered as soon as possible. After the transmission the Message Cycle Timer shall be reloaded with [CanNmImmediateNmCycleTime](#page-106-1). The

Note: [CanNmImmediateNmTransmissions](#page-107-0) has to be greater zero in this case due

<span id="page-35-3"></span>**[SWS\_CanNm\_00335]** dIf NM PDUs shall be transmitted with [CanNmImmediateNm-](#page-106-1)[CycleTime](#page-106-1) (See [\[SWS\\_CanNm\\_00334\]](#page-35-0) and [\[SWS\\_CanNm\\_00454\]](#page-35-1)), CanNm shall ensure that [CanNmImmediateNmTransmissions](#page-107-0) (including first immediate transmission) with this timing are requested succesfully. If a transmission request to the lower layer (e.g. CanIf) fails ([E\\_NOT\\_OK](#page-57-4) is returned), CanNm shall retry the transmission request in the next main function. Afterwards CanNm shall continue transmitting

Note: While transmitting NM PDUs using the [CanNmImmediateNmCycleTime](#page-106-1) no other Nm PDUs shall be transmitted (i.e. the [CanNmMsgCycleTime](#page-108-0) transmission cy-

36 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[Time](#page-106-1). The [CanNmMsgCycleOffset](#page-107-1) shall not be applied in this case.c

the transmission of NM PDUs shall be started immediately.c

[CanNmMsgCycleOffset](#page-107-1) shall not be applied in this case.c

NM PDUs using the [CanNmMsgCycleTime](#page-108-0).c

to [\[ECUC\\_CanNm\\_00056\]](#page-107-2).

cle is stopped).

schedule inefficient.

sage state.c

<span id="page-36-2"></span>**[SWS\_CanNm\_00512]** dIf transmission of Network Management PDUs has been started, the CanNm Message Cycle Timer expires and when [CanNmSynchronizedP](#page-115-1)[ncShutdownEnabled](#page-115-1) is set to either FALSE or if set to TRUE and additionally the transmission of PN shutdown messages is inactive, then the CanNm module shall

dIf transmission of Network Management PDUs has been started, the CanNm Message Cycle Timer expires and when [CanNmSynchronizedPncShutdownEnabled](#page-115-1) is set to TRUE and the transmission of PN shutdown messages is active, the transmission of this NM PDU shall be postponed to the next [CanNm\\_MainFunction](#page-82-8) call.c

• NM-PDU transmitted as PN Shutdown message has to be sent immediately and therefore processing of cylic NM-PDUs transmitted with [CanNmMsgCycleTime](#page-108-0) have to be delayed. In rare cases this could lead to a delay of more than one

• The NM timing has to consider that an NM message transmitted with [CanN](#page-108-0)[mMsgCycleTime](#page-108-0) may be delayed for more than one main function cycle time. Therefore, the following condition has to be fulfilled to tolerate multiple delays of

(NmPnResetTime – [CanNmMsgCycleTime](#page-108-0)) > n \* [CanNmMainFunctionPe](#page-95-1)[riod](#page-95-1), where n denotes the number of tolerated delays before the PnResetTime

dIf the CanNm module has requested a transmission of a NM-PDU, [CanNmSynchro](#page-115-1)[nizedPncShutdownEnabled](#page-115-1) is set to TRUE, the transmission of PN shutdown messages is active, [CanNm\\_TxConfirmation](#page-78-2) is called with result [E\\_NOT\\_OK](#page-57-4) or the transmission request for this NM-PDU was not accepted ([LSduR\\_CanNmTransmit](#page-83-1) returned [E\\_NOT\\_OK](#page-57-4)), then the CanNm module shall perform a retransmission of a

• CanNm has to perform a retry transmission handling for a NM-PDU in the context of the main function calls, if the transmission of PN shutdown messages is active and if the transmission of this NM-PDU was not accepted or was not confirmed by the lower layer. The retry transmission requests should cover error cases, where

37 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

transmit a Network Management PDU by calling [LSduR\\_CanNmTransmit](#page-83-1).c

<span id="page-36-0"></span>**[SWS\_CanNm\_00513]**

Note:

Note:

*Upstream requirements:* [RS\\_Nm\\_02572](#page-17-4)

main function cycle time.

those NM Messages:

*Upstream requirements:* [RS\\_Nm\\_02573](#page-17-5)

<span id="page-36-1"></span>**[SWS\_CanNm\_00514]**

expires, if no NM message is received.

NM-PDU for this NM-Channel in the next main function call.c

the lower layer cannot transmit the Nm messages.

• The dependency to a pending transmission confirmation indicated by the lower layer, should support reliable communication, e.g. ensure PN shutdown message was transmitted on the bus or avoid transmissions of outdated PN shutdown mes-

<span id="page-37-3"></span>**[SWS\_CanNm\_00040]** dIf the CanNm Message Cycle Timer expires the CanNm mod-

<span id="page-37-4"></span>**[SWS\_CanNm\_00051]** dIf transmission of Network Management PDUs has been

If a NM PDU has been successfully received, the lower layer (e.g. CanIf) will inform

dOn the call of the callback function [CanNm\\_RxIndication](#page-79-1), the CanNm module shall copy the data of the Network Management PDU referenced in the function parameter

The transmission period of Network Management PDUs is usually determined by the timing parameter [CanNmMsgCycleTime](#page-108-0). This parameter has to be equal for all NM nodes which belong to a network management cluster. Without any action this would lead to a bus load which depends on the amount of members of the network management cluster. Even if bursts are prevented through a node specific timing parameter called [CanNmMsgCycleOffset](#page-107-1) a mechanism is necessary which reduces the bus

1. If a Network Management PDU is received the CanNm Message Cycle Timer is reloaded with the node specific timing parameter [CanNmMsgReducedTime](#page-108-1).

The node specific time [CanNmMsgReducedTime](#page-108-1) should be greater than 0.5 \*

38 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

load independently of the size of the network management cluster.

In order to achieve that the following two aspects have to be considered:

[CanNmMsgCycleTime](#page-108-0) and less than [CanNmMsgCycleTime](#page-108-0).

sages, if for example queueing in the lower layer is configured.

stopped the CanNm module shall cancel the Message Cycle Timer.c

ule shall restart with [CanNmMsgCycleTime](#page-108-0).c

CanNm via the function call [CanNm\\_RxIndication](#page-79-1).

*Upstream requirements:* [SRS\\_BSW\\_00483](#page-18-0)

<span id="page-37-1"></span>**7.8 Bus Load Reduction Mechanism**

<span id="page-37-0"></span>**7.7.2 Reception**

<span id="page-37-2"></span>**[SWS\_CanNm\_00035]**

to an internal buffer.c

2. If a Network Management PDU is been transmitted the CanNm Message Cycle Timer is reloaded with the network management cluster specific timing parameter

Only the two nodes with the smallest [CanNmMsgReducedTime](#page-108-1) time transmit alternating Network Management PDUs on the network. If one of the nodes stops transmission, the node with the next smallest [CanNmMsgReducedTime](#page-108-1) time will start to transmit Network Management PDUs. If there is only one node on the network that requires bus communication, one Network Management PDU per [CanNmMsgCycle-](#page-108-0)

The algorithm ensures that the bus load is limited to a maximum two Network Manage-

dThe bus load reduction mechanism shall be statically configurable by means of the

dWhen the Repeat Message State is entered from Bus-Sleep Mode, Prepare Bus-Sleep Mode, Normal Operation or Ready Sleep State the CanNm module shall deacti-

dWhen the Normal Operation State is entered from Repeat Message State or Ready Sleep State and [CanNmBusLoadReductionEnabled](#page-90-0) is TRUE the CanNm module

dIf the bus load reduction mechanism is globally enabled ([CanNmBusLoadReductio](#page-90-0)[nEnabled](#page-90-0) is TRUE), for a particular network activated, PDU transmission ability is enabled and the function [CanNm\\_RxIndication](#page-79-1) is called for this network, the CanNm module shall restart the CanNm Message Cycle Timer with the node specific time

39 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[CanNmMsgCycleTime](#page-108-0).

This leads to the following behavior:

ment PDUs per [CanNmMsgCycleTime](#page-108-0).

An example can be found in [Appendix](#page-121-0) [A.](#page-121-0)

*Upstream requirements:* [RS\\_Nm\\_00142](#page-15-13)

*Upstream requirements:* [RS\\_Nm\\_00142](#page-15-13)

*Upstream requirements:* [RS\\_Nm\\_00142](#page-15-13)

shall activate the busload reduction.c

*Upstream requirements:* [RS\\_Nm\\_00142](#page-15-13)

[CanNmBusLoadReductionEnabled](#page-90-0) parameter.c

[Time](#page-108-0) is transmitted.

<span id="page-38-0"></span>**[SWS\_CanNm\_00052]**

<span id="page-38-2"></span>**[SWS\_CanNm\_00156]**

vate the busload reduction.c

<span id="page-38-3"></span>**[SWS\_CanNm\_00157]**

<span id="page-38-1"></span>**[SWS\_CanNm\_00069]**

[CanNmMsgReducedTime](#page-108-1).c

<span id="page-39-0"></span>**7.9 Additional features**

eter).c

<span id="page-39-2"></span>**[SWS\_CanNm\_00150]**

<span id="page-39-3"></span>**[SWS\_CanNm\_00151]**

<span id="page-39-4"></span>**[SWS\_CanNm\_00152]**

Cancellation').

[NOT\\_OK](#page-57-4).c

*Upstream requirements:* [RS\\_Nm\\_00052](#page-15-14)

*Upstream requirements:* [RS\\_Nm\\_02509](#page-16-6)

*Upstream requirements:* [RS\\_Nm\\_02509](#page-16-6)

back function [Nm\\_RemoteSleepIndication](#page-83-2).c

<span id="page-39-1"></span>**7.9.1 Detection of Remote Sleep Indication**

node in Normal Operation State will still keep the bus awake.

The "Remote Sleep Indication" denotes a situation, where a node in Normal Operations States finds all other nodes in the cluster are ready to sleep (in Ready-Seep State). The

**[SWS\_CanNm\_00149]** dDetection of remote sleep indication shall be statically configurable with use of the [CanNmRemoteSleepIndEnabled](#page-96-0) switch (configuration param-

dIf the CanNm module receives no Network Management PDUs in the Normal Operation State for a configurable amount of time determined by [CanNmRe](#page-113-1)[moteSleepIndTime](#page-113-1) (configuration parameter), the CanNm module shall call the call-

With a call of [Nm\\_RemoteSleepIndication](#page-83-2) CanNm notifies the module Nm that all

dIf Remote Sleep Indication has been previously detected and if a Network Management PDU is received in the Normal Operation State or Ready Sleep State again, the module CanNm shall call the callback function [Nm\\_RemoteSleepCancellation](#page-83-3).c

dIf Remote Sleep Indication has been previously detected and if Repeat Message State is entered from Normal Operation State or Ready Sleep State, the module CanNm shall

With a call of [Nm\\_RemoteSleepCancellation](#page-83-3) CanNm notifies the module Nm that some nodes in the cluster are not ready to sleep anymore (the so-called 'Remote Sleep

**[SWS\_CanNm\_00154]** dWhen the service [CanNm\\_CheckRemoteSleepIndica](#page-73-4)[tion](#page-73-4) is called and the state is Bus-Sleep Mode, Prepare Bus-Sleep Mode or Repeat Message State the CanNm module shall not execute the service and shall return [E\\_-](#page-57-4)

40 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

call the callback function [Nm\\_RemoteSleepCancellation](#page-83-3).c

nodes in the cluster are ready to sleep (the so-called 'Remote Sleep Indication').

NM user data in CanNm can be accessed for transmission in two ways: Either by writing data within the API [CanNm\\_SetUserData](#page-64-2) ([CanNmUserDataEnabled](#page-97-1) needs to be TRUE) or by writing according Com signals ([CanNmComUserDataSupport](#page-92-0) needs

Reading NM user data from received CanNm messages is only possible with the APIs [CanNm\\_GetUserData](#page-65-2) or [CanNm\\_GetPduData](#page-69-5) ([CanNmUserDataEnabled](#page-97-1) needs to

dWhen [CanNm\\_SetUserData](#page-64-2) is called the CanNm module shall set the Network Management user data for the Network Management PDUs transmitted next on the bus.c

dWhen [CanNm\\_GetUserData](#page-65-2) is called CanNm module shall return the Network Man-

Note: If user data is configured it will be sent for sure in Repeat Message State. In Normal Operation State it depends on the configuration of busload reduction whether

Alternatively to the usage of the CanNm APIs to set and get user data, CanNm may

**[SWS\_CanNm\_00327]** dIf [CanNmComUserDataSupport](#page-92-0) is enabled the API

dIf [CanNmComUserDataSupport](#page-92-0) is enabled and NM-PDU is not configured for triggered transmission in the lower layer (e.g. CanIf: CanIfTxPduTriggerTransmit set to FALSE) CanNm shall collect the NM User Data from the referenced NM I-PDU by calling [PduR\\_CanNmTriggerTransmit](#page-83-4) and combine the user data with the further NM bytes each time before it requests the transmission of the corresponding NM PDU.c

41 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

agement user data of the most recently received Network Management PDU.c

user data is sent. In Ready Sleep State user data will not be sent.

to be TRUE). In second case the first option is not available.

*Upstream requirements:* [RS\\_Nm\\_02503,](#page-15-12) [SRS\\_BSW\\_00483](#page-18-0)

*Upstream requirements:* [RS\\_Nm\\_02504,](#page-15-15) [SRS\\_BSW\\_00483](#page-18-0)

<span id="page-40-0"></span>**7.9.2 User Data**

be TRUE).

<span id="page-40-2"></span>**[SWS\_CanNm\_00159]**

<span id="page-40-4"></span>**[SWS\_CanNm\_00160]**

<span id="page-40-1"></span>**7.9.2.1 COM User Data**

<span id="page-40-3"></span>**[SWS\_CanNm\_00328]**

use the COM to retrieve its user data.

*Upstream requirements:* [RS\\_Nm\\_02503](#page-15-12)

[CanNm\\_SetUserData](#page-64-2) shall not be available.c

Note: In case of triggered transmission no data is needed at the transmission request, just the length is needed. The data will be collected within [CanNm\\_TriggerTrans-](#page-80-4)

**[SWS\_CanNm\_00450]** dIf [CanNmComUserDataSupport](#page-92-0) is enabled and [PduR\\_Can-](#page-83-4)[NmTriggerTransmit](#page-83-4) returns [E\\_NOT\\_OK](#page-57-4), the NM shall use the last transmitted value

Note: The transmission of outdated NM data can be avoided by not stopping the IPdu

**[SWS\_CanNm\_00329]** dIf [CanNmComUserDataSupport](#page-92-0) is enabled and [CanNm\\_-](#page-78-2) [TxConfirmation](#page-78-2) is called CanNm shall forward the transmission confirmation result

**[SWS\_CanNm\_00332]** dIf [CanNmComUserDataSupport](#page-92-0) is enabled and the number of available user data bytes does not match to the length of the referenced I-PDU an

In the Passive Mode the node is only receiving Network Management PDUs but not

dPassive Mode shall be statically configurable with use of the [CanNmPassiveMod-](#page-95-0)

Note: Passive Mode has to be either enabled or disabled for all NM networks within

**[SWS\_CanNm\_00037]** dOn the call of the callback function [CanNm\\_RxIndication](#page-79-1), the CanNm module shall call the Nm callback function [Nm\\_PduRxIndication](#page-83-6), if and only if [CanNmPduRxIndicationEnabled](#page-95-2) (configuration parameter) is set to TRUE.c

42 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[mit](#page-80-4).

for NmUserData.c

<span id="page-41-0"></span>**7.9.3 Passive Mode**

<span id="page-41-2"></span>**[SWS\_CanNm\_00161]**

one ECU.

in COM used for NmUserData transmission.

error shall be reported at generation time.c

transmitting any Network Management PDUs.

[eEnabled](#page-95-0) switch (configuration parameter).c

<span id="page-41-1"></span>**7.9.4 Network Management PDU Rx Indication**

*Upstream requirements:* [RS\\_Nm\\_02511](#page-16-7)

to PduR by calling [PduR\\_CanNmTxConfirmation](#page-83-5).c

<span id="page-42-0"></span>**7.9.5 State change notification**

*Upstream requirements:* [RS\\_Nm\\_00051](#page-15-2)

<span id="page-42-1"></span>**7.9.6 Communication Control**

[CanNmComControlEnabled](#page-91-0).

*Upstream requirements:* [RS\\_Nm\\_02512](#page-16-8)

*Upstream requirements:* [RS\\_Nm\\_02512](#page-16-8)

*Upstream requirements:* [RS\\_Nm\\_02512](#page-16-8)

of Network Management PDUs.c

disable the Network Management PDU transmission ability.c

disabled, the CanNm module shall stop the NM-Timeout Timer.c

<span id="page-42-3"></span>**[SWS\_CanNm\_00170]**

<span id="page-42-4"></span>**[SWS\_CanNm\_00173]**

<span id="page-42-5"></span>**[SWS\_CanNm\_00178]**

dAll changes of the AUTOSAR CanNm states shall be notified to the upper layer by calling [Nm\\_StateChangeNotification](#page-83-7) if the callback [Nm\\_StateChangeNoti](#page-83-7)[fication](#page-83-7) is enabled (configuration parameter [CanNmStateChangeIndEnabled](#page-96-1) is

Note: Communication Control is statically configurable by the configuration parameter

dIf the service [CanNm\\_DisableCommunication](#page-62-1) is called the CanNm module shall

Note: This behavior shall also be applied in Repeat Message State. Communication

dWhen the Network Management PDU transmission ability is disabled, the CanNm module shall stop the CanNm Message Cycle Timer in order to stop the transmission

<span id="page-42-6"></span>**[SWS\_CanNm\_00174]** dWhen the Network Management PDU transmission ability is

<span id="page-42-7"></span>**[SWS\_CanNm\_00175]** dWhen the Network Management PDU transmission ability is

dWhen the Network Management PDU transmission ability is enabled, the transmis-

43 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

disabled, the CanNm module shall stop the Remote Sleep Indication Detection.c

sion of NM PDUs shall be started latest within the next NM main function.c

Control feature does not influence the duration of the Repeat Message State.

<span id="page-42-2"></span>**[SWS\_CanNm\_00166]**

TRUE).c

<span id="page-43-2"></span>**[SWS\_CanNm\_00179]** dWhen the Network Management PDU transmission ability is

<span id="page-43-3"></span>**[SWS\_CanNm\_00180]** dIf [CanNmRemoteSleepIndEnabled](#page-96-0) is TRUE and the Network Management PDU transmission ability is enabled, the CanNm module shall re-

**[SWS\_CanNm\_00181]** dThe service [CanNm\\_RequestBusSynchronization](#page-72-4) shall return [E\\_NOT\\_OK](#page-57-4) if the Network Management PDU transmission ability is disabled.c

When having more than one coordinator connected to the same bus a special bit in the CBV, the NmCoordinatorSleepReady bit is used to indicate that the main coordinator requests to start shutdown sequence. The main functionality of the algorithm is

**[SWS\_CanNm\_00341]** dIf [CanNmCoordinatorSyncSupport](#page-92-1) is set to TRUE and CanNm has entered Network Mode or called [Nm\\_CoordReadyToSleepCancella](#page-83-8)[tion](#page-83-8) before it shall notify the Nm by calling [Nm\\_CoordReadyToSleepIndication](#page-83-9) on the first reception of a NM PDU with the NmCoordinatorSleepReady bit (see CBV)

**[SWS\_CanNm\_00348]** dIf [CanNmCoordinatorSyncSupport](#page-92-1) is set to TRUE and CanNm called [Nm\\_CoordReadyToSleepIndication](#page-83-9) and is still in Network Mode it shall notify the Nm by calling [Nm\\_CoordReadyToSleepCancellation](#page-83-8) on the first reception of a NM PDU with the NmCoordinatorSleepReady bit (see CBV) set to 0.c

**[SWS\_CanNm\_00342]** dIf [CanNmCoordinatorSyncSupport](#page-92-1) is set to TRUE and the API [CanNm\\_SetSleepReadyBit](#page-74-2) is called CanNm shall set the "NM Coordinator Sleep ready Bit" to the passed value and trigger a single Network Management PDU.c

**[SWS\_CanNm\_00405]** dThe position of the Car Wakeup bit in the NM-PDU is defined by the configuration parameters [CanNmCarWakeUpBytePosition](#page-104-0) and [CanNmCar-](#page-103-0)

44 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

enabled, the CanNm module shall restart the NM-Timeout Timer.c

start the Remote Sleep Indication Detection.c

<span id="page-43-0"></span>**7.9.7 Coordinator Synchronization Support**

described in the Nm module.

<span id="page-43-1"></span>**7.10 Car Wakeup**

[WakeUpBitPosition](#page-103-0).c

set to 1.c

**[SWS\_CanNm\_00406]** dIf the Car Wakeup bit within any received NM-PDU is 1, [CanNmCarWakeUpRxEnabled](#page-105-0) is TRUE, and [CanNmCarWakeUpFilterEnabled](#page-104-1) is FALSE CanNm shall call [Nm\\_CarWakeUpIndication](#page-83-10) and perform the standard Rx

**[SWS\_CanNm\_00407]** dIf [CanNm\\_GetPduData](#page-69-5) is called in the context of [Nm\\_-](#page-83-10) [CarWakeUpIndication](#page-83-10) and if [CanNmNodeDetectionEnabled](#page-109-0) or [CanNmUser-](#page-97-1)[DataEnabled](#page-97-1) or [CanNmNodeIdEnabled](#page-110-1) is set to TRUE CanNm shall return the PDU

Note: This is required to enable the ECU to identify detail about the sender of the Car

**[SWS\_CanNm\_00408]** dIf [CanNmCarWakeUpFilterEnabled](#page-104-1) is TRUE, the Car Wakeup bit within any received NM-PDU is 1, [CanNmCarWakeUpRxEnabled](#page-105-0) is TRUE and the Node ID in the received NM-PDU is equal to [CanNmCarWakeUpFilterN](#page-105-1)[odeId](#page-105-1) the CanNm module shall call [Nm\\_CarWakeUpIndication](#page-83-10) and perform the

Note: The Car Wakeup filter is necessary to realize sub gateways that only consider

The transmission of the Car Wakeup bit shall be handled by the application using the

An overview regarding the partial network cluster functionality can be found in docu-

45 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

data of the PDU that causes the call of [Nm\\_CarWakeUpIndication](#page-83-10).c

the Car Wakeup of the central Gateway to avoid wrong wakeups.

NM user data mechanism provided by the CanNm module.

<span id="page-44-0"></span>**7.10.1 Rx Path**

indication handling.c

Wakeup request.

<span id="page-44-1"></span>**7.10.2 Tx Path**

standard Rx Indication handling.c

<span id="page-44-2"></span>**7.11 Partial Networking**

ment Guide to Mode Management [\[12\]](#page-10-13).

<span id="page-45-0"></span>**7.11.1 Rx Handling of NM PDUs**

*Upstream requirements:* [RS\\_Nm\\_02517](#page-16-3)

*Upstream requirements:* [RS\\_Nm\\_02517,](#page-16-3) [RS\\_Nm\\_02527](#page-16-9)

*Upstream requirements:* [RS\\_Nm\\_02517,](#page-16-3) [RS\\_Nm\\_02527](#page-16-9)

and one of the following pre-conditions is valid:

vector by calling [Nm\\_PncBitVectorRxIndication](#page-83-11).c

*Upstream requirements:* [RS\\_Nm\\_02517,](#page-16-3) [RS\\_Nm\\_02527,](#page-16-9) [RS\\_Nm\\_02565](#page-17-6)

• [CanNmSynchronizedPncShutdownEnabled](#page-115-1) is set to FALSE

dIf the [CanNmPnEnabled](#page-112-0) is FALSE, the CanNm shall not drop NM PDUs from further

dIf [CanNmPnEnabled](#page-112-0) is TRUE, the PNI bit in the received NM-PDU is 0 and [CanN](#page-102-1)[mAllNmMessagesKeepAwake](#page-102-1) is TRUE, the CanNm module shall not drop NM PDUs from further Rx Indication handling omitting the extensions for partial networking.c

Note: This is required to enable the Gateway to stay awake on any kind of NM-PDU.

dIf [CanNmPnEnabled](#page-112-0) is TRUE, the PNI bit in the received NM-PDU is 0 and [CanN](#page-102-1)[mAllNmMessagesKeepAwake](#page-102-1) is FALSE, the CanNm module shall ignore the received

dIf CanNmPnEnabled is set to TRUE, the PNI bit in the received NM-PDU is set to 1

• [CanNmSynchronizedPncShutdownEnabled](#page-115-1) is set to TRUE and the PNSR bit

then the CanNm module shall extract the PNC bit vector from the received NM-PDU according to the partial network configuration (NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NM-channel) and forward the PNC bit

Note: The PNSR bit shall be evaluated only if [CanNmSynchronizedPncShutdow-](#page-115-1)

46 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

Rx Indication handling and the partial networking extensions shall be disabled.c

<span id="page-45-1"></span>**[SWS\_CanNm\_00409]**

<span id="page-45-2"></span>**[SWS\_CanNm\_00410]**

<span id="page-45-3"></span>**[SWS\_CanNm\_00411]**

<span id="page-45-4"></span>**[SWS\_CanNm\_00502]**

is set to 0

[nEnabled](#page-115-1) is set to TRUE.

NM-PDU.c

<span id="page-46-0"></span>**[SWS\_CanNm\_00503]**

following conditions:

c

Note:

Example:

*Upstream requirements:* [RS\\_Nm\\_02517,](#page-16-3) [RS\\_Nm\\_02527](#page-16-9)

awake on any kind of NM-PDU.

the remaining network.

• [CanNmPduCbvPosition](#page-111-1) = 0

• [CanNmPduNidPosition](#page-111-0) = 1

• NmPncBitVectorOffset = 4

• NmPncBitVectorLength = 4

• Calculated length of user data range = 2

Byte 2 and Byte 3 of the NM PDU contain user data and

CBV NID User Data PNC bit vector

Byte 4 to Byte 7 of the NM PDU contain the PNC bit vector:

• [CanNmAllNmMessagesKeepAwake](#page-102-1) is set to TRUE OR

• [CanNm\\_ConfirmPnAvailability](#page-80-5) has not been called yet OR

• the output value of RelevantPncRequestDetectedPtr is set to TRUE

dIf [CanNmPnEnabled](#page-112-0) is set to TRUE and [Nm\\_PncBitVectorRxIndication](#page-83-11) was called, a received NM PDU shall only be considered for further processing under the

• [CanNmAllNmMessagesKeepAwake](#page-102-1) is required to enable a gateway to stay

• If PN availability was not confirmed by CanSM, all PNC requests are considered as relevant and therefore the Nm restarts the NM-Timeout Timer when receiving a NM-PDU. This is required to allow a malfunctioning partial network depending hardware (e.g. PN capable CAN transceiver) to shut down synchronously with

• As consequence of [\[SWS\\_CanNm\\_00503\]](#page-46-0), a NM PDU is not considered for further processing if not all messages shall keep the ECU awake and the PN avail-

ability was confirmed but no relevant PNC bit vector was detected.

Byte 0 Byte 1 Byte 2 Byte 3 Byte 4 Byte 5 Byte 6 Byte 7

0x40 0x00 0xFF 0xFF 0x12 0x8E 0x80 0x01

**Table 7.3: Example NM PDU containing relevant PNC bit vector**

47 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

dIf [CanNmSynchronizedPncShutdownEnabled](#page-115-1) is set to TRUE, when a NM PDU is received where PNI bit and PNSR bit are 1 and the corresponding ComM-Channel configured via [CanNmComMNetworkHandleRef](#page-116-1) is actively coordinated (ComMPncGatewayType set to COMM\_GATEWAY\_TYPE\_ACTIVE), CanNm module shall report the runtime error [CANNM\\_E\\_INVALID\\_PN\\_SYNC\\_SHUTDOWN\\_REQUEST](#page-52-6) to

Note: The handling should support the robustness of the PN regarding a synchronized

**[SWS\_CanNm\_00504]** dIf [CanNmSynchronizedPncShutdownEnabled](#page-115-1) is TRUE, the PNI bit in the received NM-PDU is set to 1 and the PNSR bit is set to 1, CanNm module shall extract the PNC bit vector from the received NM-PDU according to the partial network configuration (NmPncBitVectorOffset and NmPncBitVector-Length of the corresponding NM-channel) and forward the PNC bit vector by calling

Note: PNSR Bit set to 1 is only possible if a synchronized PNC shutdown is requested. A synchronized PNC shutdown should be handled across the PN topology. Therefore, it is assumed that either all coordinators have the synchronized PNC shutdown enabled or all coordinators have the synchronized PNC shutdown disabled. A mixture of both

dIf [CanNmPnEnabled](#page-112-0) is TRUE the CanNm module shall set the value of the transmit-

dIf [CanNmPnEnabled](#page-112-0) is FALSE the CanNm module shall set the value of the transmit-

48 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

Note: The usage of the CBV is mandatory in case Partial Networking is used.

would lead to an unsynchronized PNC shutdown, which has to be avoided.

DET, ignore the PNSR bit and handle the PDU as usual NM PDU.c

shutdown handling, if the NM of an ECU is malfunction.

[Nm\\_ForwardSynchronizedPncShutdown](#page-83-12).c

*Upstream requirements:* [RS\\_Nm\\_02517,](#page-16-3) [RS\\_Nm\\_02519](#page-16-4)

*Upstream requirements:* [RS\\_Nm\\_02517,](#page-16-3) [RS\\_Nm\\_02519](#page-16-4)

<span id="page-47-0"></span>**7.11.2 Tx Handling of NM PDUs**

<span id="page-47-1"></span>**[SWS\_CanNm\_00413]**

<span id="page-47-2"></span>**[SWS\_CanNm\_00414]**

ted PNI bit always to 0.c

ted PNI bit to 1.c

<span id="page-47-3"></span>**[SWS\_CanNm\_00461]**

*Upstream requirements:* [RS\\_Nm\\_02544](#page-16-10)

dIf [CanNmGlobalPnSupport](#page-93-0) is set to TRUE, the CanNm module shall store the latest PNC bit vector per NM-channel everytime the PNC bit vector has been fetched from

dIf [CanNmGlobalPnSupport](#page-93-0) is set to TRUE, a NM-PDU has been transmitted on a NM-Channel and [CanNm\\_TxConfirmation](#page-78-2) is called with result [E\\_OK](#page-57-3) for this NM-PDU, then the CanNm shall forward the confirmation to Nm by calling [Nm\\_PncBitVec](#page-83-14)[torTxConfirmation](#page-83-14) with the stored PNC bit vector (see [\[SWS\\_CanNm\\_00515\]](#page-48-1)) for

Note: The confirmation towards the Nm is always performed, independent of the reason for transmission of a NM-PDU (e.g. cyclic NM-PDU transmitted with [CanNmMsg-](#page-108-0)

dIf [CanNmGlobalPnSupport](#page-93-0) is set to TRUE, a NM-PDU has been transmitted on a NM-Channel and [CanNm\\_TxConfirmation](#page-78-2) is called with result [E\\_NOT\\_OK](#page-57-4) or the transmission request for this NM-PDU was not accepted ([LSduR\\_CanNmTransmit](#page-83-1) returned [E\\_NOT\\_OK](#page-57-4)) for this NM-PDU, then the CanNm module shall forward the confirmation to Nm by calling [Nm\\_PncBitVectorTxConfirmation](#page-83-14) with the stored PNC bit vector (see [\[SWS\\_CanNm\\_00515\]](#page-48-1)) for this NM-Channel with result set to [E\\_NOT\\_-](#page-57-4)

Note: The call of [Nm\\_PncBitVectorTxConfirmation](#page-83-14) with [E\\_NOT\\_OK](#page-57-4) is used by the Nm module to perform the synchronized PNC shutdown handling if PNC shutdown

dIf [CanNmPnEnabled](#page-112-0) is TRUE and a NM-PDU has to be transmitted (either as cylic NM-PDU transmitted with [CanNmMsgCycleTime](#page-108-0) (see [\[SWS\\_CanNm\\_00512\]](#page-36-2)) or as PN shutdown message), the CanNm module shall additionally fetch the PNC bit vector by calling [Nm\\_PncBitVectorTxIndication](#page-83-13) and copy the PNC bit vector with respect to NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NM-channel to the NM-PDU before requesting the transmission of the NM-PDU.c

49 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

the Nm modul via call of [Nm\\_PncBitVectorTxIndication](#page-83-13).c

[CycleTime](#page-108-0) or NM-PDU transmitted as PN shutdown message).

<span id="page-48-1"></span>**[SWS\_CanNm\_00515]**

<span id="page-48-2"></span>**[SWS\_CanNm\_00516]**

<span id="page-48-3"></span>**[SWS\_CanNm\_00517]**

handling is configured.

<span id="page-48-0"></span>**[SWS\_CanNm\_00518]**

*Upstream requirements:* [RS\\_Nm\\_02517,](#page-16-3) [RS\\_Nm\\_02519](#page-16-4)

[OK](#page-57-4).c

Note:

*Upstream requirements:* [RS\\_Nm\\_02571](#page-17-7)

*Upstream requirements:* [RS\\_Nm\\_02571](#page-17-7)

this NM-channel with result set to [E\\_OK](#page-57-3).c

*Upstream requirements:* [RS\\_Nm\\_02571](#page-17-7)

• The transmission of a NM-PDU has to consider user data if the usage of user

• PNC bit vector is always fetched up front to a transmission request independent if NM-PDU is configured for triggered transmission or not in the lower layer (e.g. CanIf: CanIfTxPduTriggerTransmit set to TRUE or FALSE). This should ensure to re-start the PN reset timer of the affected PNC in the Nm on a trans-

dIf [CanNmSynchronizedPncShutdownEnabled](#page-115-1) is set to TRUE, the transmission of PN shutdown messages is active for this NM-Channel and no transmission confirmation of a previous call to transmit a NM-PDU as PN shutdown message on this NM-Channel is pending, then the CanNm module shall request in the next main function call a transmission of a NM-PDU as PN shutdown message by calling [LSduR\\_CanN-](#page-83-1)

Note: Transmission of PNC shutdown message is processed with higher priority, due to [\[SWS\\_CanNm\\_00513\]](#page-36-0). Cyclic NM messages are not transmitted in the same main function as the synchronized PNC shutdown message. They are delayed to the next mainfunction cycle as long as synchronized PNC shutdown requests are pending.

All internal PNC requests are maintained by ComM. ComM forwards the aggregated internal PNC requests per channel as PNC bit vector to Nm. This PNC bit vector carries the so-called "Internal Request Array". The CanNm has to retrieve the latest IRA from Nm every time an NM PDU is transmitted. Nm provides the IRA information to CanNm and updates the PNC reset timer (each time a relevant PNC is transmitted, the PNC

Note: For all configured NM-channel where [CanNmPnEnabled](#page-112-0) is set TRUE, the CanNm will call [Nm\\_PncBitVectorTxIndication\(<NM-channel>, < buffer](#page-83-13)

[nal PNC requests>\)](#page-83-13) (see [\[SWS\\_CanNm\\_00518\]](#page-48-0), [\[SWS\\_CanNm\\_00521\]](#page-76-1) and [\[SWS\\_CanNm\\_00523\]](#page-77-3)) to indicate the transmission and to retrieve the current internal PNC requests as PNC bit vector with respect to the configured NmPncBitVector-Length. The CanNm will copy received internal PNC requests to the PNC bit vector

50 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[to store the unfiltered PNC bit vector of aggregated inter-](#page-83-13)

data is configured. Please refer to [Section](#page-40-0) [7.9.2](#page-40-0) User Data.

*Upstream requirements:* [RS\\_Nm\\_02540,](#page-16-11) [RS\\_Nm\\_02548,](#page-16-12) [RS\\_Nm\\_02572](#page-17-4)

<span id="page-49-0"></span>**7.11.3 Handling of Internal Requested Partial Network Clusters**

mission request.

<span id="page-49-1"></span>**[SWS\_CanNm\_00519]**

reset timer is re-started).

bytes of the NM-PDU.

[mTransmit](#page-83-1).c

<span id="page-50-0"></span>**7.11.4 Spontaneous Transmission of NM PDUs via [CanNm\\_NetworkRequest](#page-60-5)**

dIf [CanNm\\_NetworkRequest](#page-60-5) is called, [CanNmPnHandleMultipleNetworkRe](#page-112-1)[quests](#page-112-1) is TRUE and CanNm is in Ready Sleep State, Normal Operation State or Repeat Message State, CanNm shall change to or restart the Repeat Message State.c

Note: If [CanNmPnHandleMultipleNetworkRequests](#page-112-1) is set to TRUE the CanNm

Note: The PNC Control Module (e.g. ComM) is responsible to call [CanNm\\_Net-](#page-60-5)

Depending on configuration the CanNm will evaluate the confirmation function that a Network Management PDU has been successfully transmitted or not. CanNm will monitor these confirmations and alarm the upper layers if a transmission confirmation is received with result [E\\_NOT\\_OK](#page-57-4) or not received within a specific amount of time. Timeout Monitoring is required for Partial Networking to ensure that the first message gets acknowledged when all ECUs on the network use Partial Network transceivers. Otherwise CanSM is informed and will restart CAN Driver (see also SWS CanSM [\[13\]](#page-10-14)).

**[SWS\_CanNm\_00073]** dIf [CanNmPassiveModeEnabled](#page-95-0) is set to TRUE or [CanNmImmediateTxconfEnabled](#page-94-0) is set to TRUE CanNm shall not perform transmission error handling and omit the requirements [\[SWS\\_CanNm\\_00061\]](#page-30-2), [\[SWS\\_CanNm\\_00064\]](#page-50-2), [\[SWS\\_CanNm\\_00065\]](#page-51-1), [\[SWS\\_CanNm\\_00066\]](#page-51-2) and

Rationale: Transmission error handling makes only sense if a node is allowed to transmit Network Management PDUs and the real confirmation from the lower layer (e.g.

dIf [CanNmGlobalPnSupport](#page-93-0) is set to TRUE and [CanNmMsgTimeoutTime](#page-109-1) is defined and CanNm requests the transmission of a NM PDU (call of [LSduR\\_CanNmTransmit](#page-83-1)) then CanNm shall start the NM Message Tx Timeout Timer with [CanNmMsgTimeout-](#page-109-1)

51 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-50-3"></span>**[SWS\_CanNm\_00444]**

[\[SWS\\_CanNm\\_00446\]](#page-51-3).c

CanIf) is evaluated.

[Time](#page-109-1).c

<span id="page-50-2"></span>**[SWS\_CanNm\_00064]**

*Upstream requirements:* [RS\\_Nm\\_00137](#page-15-4)

*Upstream requirements:* [RS\\_Nm\\_02517,](#page-16-3) [RS\\_Nm\\_02528](#page-16-13)

feature 'Immediate Transmission' is mandatory.

[workRequest](#page-60-5) if the PNC request bits changes.

<span id="page-50-1"></span>**7.12 Transmission Error Handling**

dIf [CanNmGlobalPnSupport](#page-93-0) is set to TRUE and [CanNmMsgTimeoutTime](#page-109-1) is defined and [CanNm\\_TxConfirmation](#page-78-2) is called then CanNm shall stop the NM Message Tx

dIf [CanNm\\_TxConfirmation](#page-78-2) is called with result [E\\_NOT\\_OK](#page-57-4) or if [CanNmGlobalPn-](#page-93-0)[Support](#page-93-0) is set to TRUE and NM Message Tx Timeout Timer has expired then CanNm

dIf [CanNmGlobalPnSupport](#page-93-0) is set to TRUE and NM Message Tx Timeout Timer has

dIf [CanNmRepeatMsgIndEnabled](#page-114-1) is set to TRUE and the Repeat Message Request bit is received CanNm module shall call the callout function [Nm\\_RepeatMes](#page-83-17)[sageIndication](#page-83-17) only the first time until Repeat Message State has been left again. In case the Partial Network Learning Bit is also received with value 1 and [CanNmDy](#page-106-0)[namicPncToChannelMappingEnabled](#page-106-0) is set to TRUE the parameter pnLearningBit

Note: When Repeat Message Bit is received NM will enter or restart Repeat Message State, but the bits will still be received as requestor will send until he leaves Repeat Message State to be fault-tolerant regarding possible loss of messages. State Change

**[SWS\_CanNm\_00086]** dIf [CanNmUserDataEnabled](#page-97-1) is enabled but no user data bytes are available, the CanNm module shall raise an error during configuration or

52 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

expired then CanNm shall call the function [CanSM\\_TxTimeoutException](#page-83-16).c

<span id="page-51-1"></span>**[SWS\_CanNm\_00065]**

<span id="page-51-2"></span>**[SWS\_CanNm\_00066]**

<span id="page-51-3"></span>**[SWS\_CanNm\_00446]**

<span id="page-51-4"></span>**[SWS\_CanNm\_00014]**

compilation time.c

Timeout Timer.c

*Upstream requirements:* [RS\\_Nm\\_00137](#page-15-4)

*Upstream requirements:* [RS\\_Nm\\_00137](#page-15-4)

*Upstream requirements:* [RS\\_Nm\\_00137](#page-15-4)

*Upstream requirements:* [RS\\_Nm\\_00153](#page-15-6)

shall call the function [Nm\\_TxTimeoutException](#page-83-15).c

<span id="page-51-0"></span>**7.13 Functional requirements on CanNm API**

Set shall be set to TRUE in this function call, otherwise to FALSE.c

and callout are only needed once the first time the node received it.

Section "Error Handling" of the document [\[4\]](#page-10-5) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-52-3"></span>**[SWS\_CanNm\_00316] Definiton of development errors in module CanNm**

*Upstream requirements:* [SRS\\_BSW\\_00385,](#page-17-8) [SRS\\_BSW\\_00480,](#page-18-1) [SRS\\_BSW\\_00481,](#page-18-2) [SRS\\_BSW\\_-](#page-19-0)

*Type of error Related error code Error value* API service used without module initialization CANNM\_E\_UNINIT 0x01 API service called with wrong channel handle CANNM\_E\_INVALID\_CHANNEL 0x02 API service called with wrong PDU-ID CANNM\_E\_INVALID\_PDUID 0x03

Null pointer has been passed as an argument CANNM\_E\_PARAM\_POINTER 0x12

53 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

CANNM\_E\_INIT\_FAILED 0x05

CANNM\_E\_NOT\_IN\_BUS\_SLEEP 0x13

<span id="page-52-0"></span>**7.14 Error Classification**

the respective subsections below.

[00487](#page-19-0)

<span id="page-52-10"></span><span id="page-52-9"></span><span id="page-52-8"></span><span id="page-52-7"></span><span id="page-52-1"></span>**7.14.1 Development Errors**

CanNm initialization has failed, e.g. selected

DeInit API service called when not all CAN

configuration set doesn't exist.

networks are in Bus Sleep mode

<span id="page-52-6"></span><span id="page-52-5"></span><span id="page-52-4"></span><span id="page-52-2"></span>**7.14.2 Runtime Errors**

BSW modules.

d

c

CANNM\_E\_NETWORK\_TIMEOUT 0x11

CANNM\_E\_INVALID\_PN\_SYNC\_SHUTDOWN\_

<span id="page-53-6"></span>**[SWS\_CanNm\_00317] Definiton of runtime errors in module CanNm**

*Type of error Related error code Error value* Reception of NM PDUs in Bus-Sleep Mode. CANNM\_E\_NET\_START\_IND 0x04

REQUEST

For details refer to the chapter 8.5 "Scheduled functions" in SWS\_BSWGeneral [\[4\]](#page-10-5).

Wakeup notification is defined in detail in the ECU State Manager specification.

54 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

*Upstream requirements:* [SRS\\_BSW\\_00385,](#page-17-8) [SRS\\_BSW\\_00452](#page-17-9)

NM-Timeout Timer has abnormally expired outside of the Ready Sleep State; it may happen: (1) because of Bus-Off state,(2)if some ECU requests bus communication or node detection shortly before the NM-Timeout Timer expires so that a Network Management PDU can not be transmitted in time; this race condition applies to

A NM message with PN Shutdown Request Bit was received on a channel that is actively coordinated by the ComM PNC Gateway.

<span id="page-53-0"></span>**7.14.3 Transient Faults**

There are no transient faults.

<span id="page-53-1"></span>**7.14.4 Production Errors**

There are no production errors.

<span id="page-53-4"></span>**7.16 Application notes**

<span id="page-53-5"></span>**7.16.1 Wakeup notification**

<span id="page-53-2"></span>**7.14.5 Extended Production Errors**

There are no extended production errors.

<span id="page-53-3"></span>**7.15 Scheduling of the main function**

event-triggered systems

d

c

AUTOSAR CP R24-11

0x20

[\[SWS\\_CanNm\\_00098\]](#page-22-3) [\[SWS\\_CanNm\\_00099\]](#page-22-0) [\[SWS\\_CanNm\\_00101\]](#page-23-4) [\[SWS\\_CanNm\\_00109\]](#page-25-4) [\[SWS\\_CanNm\\_00117\]](#page-24-4) [\[SWS\\_CanNm\\_00174\]](#page-42-6) [\[SWS\\_CanNm\\_00179\]](#page-43-2) [\[SWS\\_CanNm\\_00193\]](#page-23-3) [\[SWS\\_CanNm\\_00194\]](#page-24-2) [\[SWS\\_CanNm\\_00206\]](#page-22-4)

[\[SWS\\_CanNm\\_00051\]](#page-37-4) [\[SWS\\_CanNm\\_00061\]](#page-30-2) [\[SWS\\_CanNm\\_00069\]](#page-38-1) [\[SWS\\_CanNm\\_00173\]](#page-42-4) [\[SWS\\_CanNm\\_00178\]](#page-42-5) [\[SWS\\_CanNm\\_00512\]](#page-36-2)

[\[SWS\\_CanNm\\_00066\]](#page-51-2)

<span id="page-54-0"></span>**7.16.2 Coordination of coupled networks**

Nm\_SynchronizationPoint is not supported.

<span id="page-54-1"></span>**7.17 Summary of CanNm Timing Requirements**

section does not require any specific way of implementation

Type of timing Requirements

<span id="page-54-2"></span>**7.18 UML State chart diagram**

transitions in blue.

ration parameter).c

**[SWS\_CanNm\_00185]** dSupport of bus synchronization on demand shall be statically configurable with use of the [CanNmBusSynchronizationEnabled](#page-91-1) switch (configu-

Note: Since the shutdown of CanNm can be done at any time, the call of the API

This section gives a summary of the CanNm timing requirements. Please note that this chapter is a summary only and does not replace or act as requirement. Moreover this

Nm timeout related [\[SWS\\_CanNm\\_00061\]](#page-30-2) [\[SWS\\_CanNm\\_00096\]](#page-21-5)

Tx confirmation timeout related [\[SWS\\_CanNm\\_00064\]](#page-50-2) [\[SWS\\_CanNm\\_00065\]](#page-51-1)

NmPdu transmission related [\[SWS\\_CanNm\\_00005\]](#page-35-2) [\[SWS\\_CanNm\\_00040\]](#page-37-3)

Remote sleep indication related [\[SWS\\_CanNm\\_00175\]](#page-42-7) [\[SWS\\_CanNm\\_00180\]](#page-43-3)

The following figure shows an UML state diagram with respect to the API specification. Mode change related transitions are denoted in green, error handling related transitions in red and optional node detection / Dynamic PNC-to-channel-mapping related

55 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

Ready Sleep State

Tx Timeout Timer has

/Nm\_TxTimeoutException();

expired

[CanNmPnHandleMultipleNetworkRequests ==

CanNm\_NetworkRequest(); / Start NM-Timeout Timer; Start Repeat Message Timer; Nm\_NetworkMode();

CanNm\_NetworkRequest()

/Start Repeat Message Timer

TRUE]

Repeat Message Bit received || CanNm\_RepeatMessageRequest(); /Start Repeat Message Timer;

Network Mode

/ Start NM-Timeout Timer; Start Repeat Message Timer; Nm\_NetworkMode();

Bus-Sleep Mode Prepare Bus-Sleep Mode

Wait Bus-Sleep Timer has

/ Nm\_BusSleepMode();

expired

Network Mode

CanNm\_PassiveStartUp(); CanNm\_NetworkRequest();

CanNm\_RxIndication();

[Network Released]

PowerOff

Repeat Message State

Repeat Message Timer has expired;

entry / Stop Bus Load Reduction

Repeat Message Bit Received || CanNm\_RepeatMessageRequest(); /Start Repeat Message Timer;

Partial Network Learning + Repeat Message Bit Received || CanNm\_PnLearningRequest; /Start Repeat Message Timer;

CanNm\_TxConfirmation(Result: E\_OK); / Start NM-Timeout Timer;

Tx Timeout Timer has

/Nm\_TxTimeoutException();

expired

Repeat Message

CanNm\_NetworkRequest();

FALSE]

[Network Requested]

[CanNmPnHandleMultipleNetworkRequests ==

CanNm\_NetworkRelease();

**Figure 7.1: CanNm Algorithm**

56 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

Normal Operation State

entry / Start Bus Load Reduction

NM-Timeout Timer has

/Start NM-Timeout Timer;

expired

CanNm\_RxIndication(); / Start NM-Timeout Timer;

CanNm\_RxIndication(); /Nm\_NetworkStartIndication();

> NM-Timeout Timer has expired / Start NM-Timeout Timer;

PowerOn

PowerOff CanNm\_DeInit()

CanNm\_Init() /Initialization of CanNm

CanNm\_PassiveStartup();

AUTOSAR CP R24-11

NM-Timeout Timer has expired / Start Wait Bus-Sleep Timer; Nm\_PrepareBusSleepMode();

**[SWS\_CanNm\_00189]** dThe CanNm module shall not return development errors by API functions; in case of a development error, the execution of the respective API

**[SWS\_CanNm\_00190]** dThe CanNm module shall not return production errors by API functions; in case of a production error, the execution of the respective API function

dWhen a CanNm service with an invalid network handle is called, the called function shall not be executed and it shall return [E\\_NOT\\_OK](#page-57-4) to the calling function if applicable. If development error detection is enabled ([CanNmDevErrorDetect](#page-93-1) is set to TRUE) the corresponding error [CANNM\\_E\\_INVALID\\_CHANNEL](#page-52-7) shall be reported to DET.c

Note: The network handle is invalid if it is different from allowed configured values.

dWhen a Null pointer has been passed to a CanNm service, the called function shall not be executed and it shall return [E\\_NOT\\_OK](#page-57-4) to the calling function if applicable. If development error detection is enabled ([CanNmDevErrorDetect](#page-93-1) is set to TRUE) the

dWhen a CanNm service with an invalid PDU ID is called, the called function shall not be executed and it shall return [E\\_NOT\\_OK](#page-57-4) to the calling function if applicable. If development error detection is enabled ([CanNmDevErrorDetect](#page-93-1) is set to TRUE) the

dThe CanNm module shall reject the execution of a service called with an invalid pa-

57 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

corresponding error [CANNM\\_E\\_PARAM\\_POINTER](#page-52-8) shall be reported to DET.c

corresponding error [CANNM\\_E\\_INVALID\\_PDUID](#page-52-9) shall be reported to DET.c

function shall be aborted and [E\\_NOT\\_OK](#page-57-4) shall be returned, if applicable.c

shall be aborted and [E\\_NOT\\_OK](#page-57-4) shall be returned, if applicable.c

<span id="page-56-0"></span>**8 API specification**

<span id="page-56-2"></span>**[SWS\_CanNm\_00192]**

<span id="page-56-4"></span>**[SWS\_CanNm\_00507]**

<span id="page-56-3"></span>**[SWS\_CanNm\_00195]**

<span id="page-56-1"></span>**[SWS\_CanNm\_00244]**

*Upstream requirements:* [SRS\\_BSW\\_00350](#page-17-10)

*Upstream requirements:* [SRS\\_BSW\\_00350](#page-17-10)

*Upstream requirements:* [SRS\\_BSW\\_00350](#page-17-10)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-17-11)

rameter and shall inform the DET.c

AUTOSAR CanNm API consists of services, which are CAN specific and can be called whenever they are required; each service apart from [CanNm\\_Init](#page-58-3) refers to one NM

<span id="page-57-10"></span><span id="page-57-9"></span><span id="page-57-8"></span><span id="page-57-7"></span><span id="page-57-6"></span><span id="page-57-5"></span>In this chapter all types included from the following modules are listed:

*Module Header File Imported Type*

Nm NmStack\_types.h [Nm\\_ModeType](#page-57-9)

Std Std\_Types.h [Std\\_ReturnType](#page-57-11)

<span id="page-57-13"></span>implementation specific *Type* –

*Comment* –

<span id="page-57-12"></span><span id="page-57-11"></span><span id="page-57-4"></span><span id="page-57-3"></span>**[SWS\_CanNm\_00245] Definition of imported datatypes of module CanNm** d

ComStack\_Types.h [NetworkHandleType](#page-57-5)

ComStack\_Types.h [PduIdType](#page-57-6) ComStack\_Types.h [PduInfoType](#page-57-7)

ComStack\_Types.h [PduLengthType](#page-57-8)

NmStack\_types.h [Nm\\_StateType](#page-57-10)

**[SWS\_CanNm\_00447] Definition of datatype CanNm\_ConfigType** d

Std\_Types.h [Std\\_VersionInfoType](#page-57-12)

For further details of these types refer to the according specifications [\[14\]](#page-10-15), [\[2\]](#page-10-3) and [\[15\]](#page-10-16).

*Description* This type shall contain at least all parameters that are post-build able according to chapter 10. 5

58 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

channel only.

Comtype

c

<span id="page-57-0"></span>**8.1 Imported types**

<span id="page-57-1"></span>**8.2 Type definitions**

<span id="page-57-2"></span>**8.2.1 [CanNm\\_ConfigType](#page-57-13)**

*Kind* Structure

*Elements*

*Name* CanNm\_ConfigType

4

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00358,](#page-17-13) [SRS\\_BSW\\_-](#page-19-1)

<span id="page-58-3"></span>[const CanNm\\_ConfigType\\*](#page-57-13) cannmConfigPtr

<span id="page-58-4"></span>**[SWS\_CanNm\_00253]** dCaveats of [CanNm\\_Init](#page-58-3): The function [CanNm\\_Init](#page-58-3) has to be called after initialization of the the LSduR and the according lower layer module (e.g.

59 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

*Parameters (in)* cannmConfigPtr Pointer to a selected configuration structure

<span id="page-58-2"></span>**[SWS\_CanNm\_00208] Definition of API function CanNm\_Init**

[00485](#page-19-1)

*Available via* CanNm.h

<span id="page-58-0"></span>**8.3 Function definitions**

*Service Name* CanNm\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanNm.h

*Syntax* void CanNm\_Init (

)

*Description* Initialize the CanNm module.

<span id="page-58-1"></span>**8.3.1 [CanNm\\_Init](#page-58-3)**

c

d

c

CanIf).c

<span id="page-59-0"></span>**8.3.2 [CanNm\\_DeInit](#page-59-3)**

*Service Name* CanNm\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x10

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanNm.h

*Syntax* void CanNm\_DeInit (

<span id="page-59-3"></span>void )

*Description* De-initializes the CanNm module.

*Upstream requirements:* [SRS\\_BSW\\_00369,](#page-17-15) [SRS\\_BSW\\_00350](#page-17-10)

d

c

00233].

the Bus Sleep mode.

<span id="page-59-2"></span>**[SWS\_CanNm\_00352]**

networks are in Bus Sleep mode.c

<span id="page-59-1"></span>**[SWS\_CanNm\_91002] Definition of API function CanNm\_DeInit**

*Upstream requirements:* [SRS\\_BSW\\_00336,](#page-17-14) [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460](#page-18-3)

Note: General behavior and constraints on de-initialization functions are specified by [SWS\_BSW\_00152], [SWS\_BSW\_00072], [SWS\_BSW\_00232], and [SWS\_BSW\_-

Caveat: Caller of the [CanNm\\_DeInit](#page-59-3) function has to ensure all CAN networks are in

dIf development error detection for the CanNm module is enabled: The function [CanNm\\_DeInit](#page-59-3) shall raise the error [CANNM\\_E\\_NOT\\_IN\\_BUS\\_SLEEP](#page-52-10) if not all CAN

60 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

E\_NOT\_OK: Passive startup of network management has failed

<span id="page-60-0"></span>**8.3.3 [CanNm\\_PassiveStartUp](#page-60-4)**

*Service Name* CanNm\_PassiveStartUp

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

<span id="page-60-1"></span>**8.3.4 [CanNm\\_NetworkRequest](#page-60-5)**

*Service Name* CanNm\_NetworkRequest

*Service ID [hex]* 0x02

*Sync/Async* Asynchronous

)

is initialized correctly.c

*Sync/Async* Asynchronous

)

d

c

d

<span id="page-60-2"></span>**[SWS\_CanNm\_00211] Definition of API function CanNm\_PassiveStartUp**

<span id="page-60-4"></span>[NetworkHandleType](#page-57-5) nmChannelHandle

*Description* Passive startup of the AUTOSAR CAN NM. It triggers the transition from Bus-Sleep Mode or

**[SWS\_CanNm\_00254]** dCaveats of [CanNm\\_PassiveStartUp](#page-60-4): The CanNm module

<span id="page-60-3"></span>**[SWS\_CanNm\_00213] Definition of API function CanNm\_NetworkRequest**

<span id="page-60-5"></span>[NetworkHandleType](#page-57-5) nmChannelHandle

[00484,](#page-18-5) [SRS\\_BSW\\_00459](#page-18-6)

*Syntax* [Std\\_ReturnType](#page-57-11) CanNm\_NetworkRequest (

*Reentrancy* Reentrant (but not for the same NM-channel)

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00461,](#page-18-4) [SRS\\_BSW\\_-](#page-18-5)

5

61 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

Prepare Bus Sleep Mode to the Network Mode in Repeat Message State.

[00484,](#page-18-5) [SRS\\_BSW\\_00459](#page-18-6)

*Syntax* [Std\\_ReturnType](#page-57-11) CanNm\_PassiveStartUp (

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* [Std\\_ReturnType](#page-57-11) E\_OK: No error

*Parameters (in)* nmChannelHandle Identification of the NM-channel

Caveats: CanNm is initialized correctly.

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00461,](#page-18-4) [SRS\\_BSW\\_-](#page-18-5)

E\_NOT\_OK: Requesting of network has failed

4

**[SWS\_CanNm\_00255]** dThe function [CanNm\\_NetworkRequest](#page-60-5) shall change the

**[SWS\_CanNm\_00256]** dCaveats of [CanNm\\_NetworkRequest](#page-60-5): The CanNm module

**[SWS\_CanNm\_00257]** dConfiguration of [CanNm\\_NetworkRequest](#page-60-5): Optional (Only

<span id="page-61-1"></span>**[SWS\_CanNm\_00214] Definition of API function CanNm\_NetworkRelease**

<span id="page-61-2"></span>[NetworkHandleType](#page-57-5) nmChannelHandle

[00484,](#page-18-5) [SRS\\_BSW\\_00459](#page-18-6)

*Syntax* [Std\\_ReturnType](#page-57-11) CanNm\_NetworkRelease (

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* [Std\\_ReturnType](#page-57-11) E\_OK: No error

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Release the network, since ECU doesn't have to communicate on the bus.

5

62 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00461,](#page-18-4) [SRS\\_BSW\\_-](#page-18-5)

E\_NOT\_OK: Releasing of network has failed

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Request the network, since ECU needs to communicate on the bus.

available if [CanNmPassiveModeEnabled](#page-95-0) is not defined).c

*Return value* [Std\\_ReturnType](#page-57-11) E\_OK: No error

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

Network state to 'requested'.c

<span id="page-61-0"></span>**8.3.5 [CanNm\\_NetworkRelease](#page-61-2)**

*Service Name* CanNm\_NetworkRelease

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous

)

is initialized correctly.c

c

()

d

E\_NOT\_OK: Disabling of NM PDU transmission ability has failed

4

**[SWS\_CanNm\_00259]** dCaveats of [CanNm\\_NetworkRelease](#page-61-2): The CanNm module

**[SWS\_CanNm\_00260]** dConfiguration of [CanNm\\_NetworkRelease](#page-61-2): Optional (Only

<span id="page-62-2"></span>**[SWS\_CanNm\_00215] Definition of API function CanNm\_DisableCommunication** *Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00461,](#page-18-4) [SRS\\_BSW\\_-](#page-18-5)

available if [CanNmPassiveModeEnabled](#page-95-0) is not defined)c

[00484,](#page-18-5) [SRS\\_BSW\\_00459](#page-18-6)

<span id="page-62-1"></span>[NetworkHandleType](#page-57-5) nmChannelHandle

*Description* Disable the NM PDU transmission ability due to a ISO14229 Communication Control (28hex)

**[SWS\_CanNm\_00261]** dCaveats of [CanNm\\_DisableCommunication](#page-62-1): The CanNm

**[SWS\_CanNm\_00262]** dConfiguration of [CanNm\\_DisableCommunication](#page-62-1): Op-

**[SWS\_CanNm\_00172]** dThe service [CanNm\\_DisableCommunication](#page-62-1) shall return

63 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

tional (Only available if [CanNmComControlEnabled](#page-91-0) is set to TRUE)c

*Syntax* [Std\\_ReturnType](#page-57-11) CanNm\_DisableCommunication (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

<span id="page-62-0"></span>**8.3.6 [CanNm\\_DisableCommunication](#page-62-1)**

*Service Name* CanNm\_DisableCommunication

)

*Reentrancy* Reentrant (but not for the same NM-channel)

*Return value* [Std\\_ReturnType](#page-57-11) E\_OK: No error

[E\\_NOT\\_OK](#page-57-4), if the current mode is not Network Mode.c

service

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

module is initialized correctly.c

*Sync/Async* Asynchronous

*Available via* CanNm.h

is initialized correctly.c

c

d

c

E\_NOT\_OK: Enabling of NM PDU transmission ability has failed

<span id="page-63-0"></span>**8.3.7 [CanNm\\_EnableCommunication](#page-63-3)**

*Service Name* CanNm\_EnableCommunication

)

*Reentrancy* Reentrant (but not for the same NM-channel)

*Return value* [Std\\_ReturnType](#page-57-11) E\_OK: No error

[E\\_NOT\\_OK](#page-57-4), if the current mode is not Network Mode.c

(Only available if [CanNmComControlEnabled](#page-91-0) is set to TRUE).c

service

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

module is initialized correctly.c

*Upstream requirements:* [RS\\_Nm\\_02512](#page-16-8)

<span id="page-63-1"></span>**[SWS\_CanNm\_00176]**

*Sync/Async* Asynchronous

d

c

abled.c

<span id="page-63-2"></span>**[SWS\_CanNm\_00216] Definition of API function CanNm\_EnableCommunication** *Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00461,](#page-18-4) [SRS\\_BSW\\_-](#page-18-5)

[00484,](#page-18-5) [SRS\\_BSW\\_00459](#page-18-6)

<span id="page-63-3"></span>[NetworkHandleType](#page-57-5) nmChannelHandle

*Description* Enable the NM PDU transmission ability due to a ISO14229 Communication Control (28hex)

dThe service [CanNm\\_EnableCommunication](#page-63-3) shall enable the Network Management PDU transmission ability if the Network Management PDU transmission ability is dis-

**[SWS\_CanNm\_00177]** dThe service [CanNm\\_EnableCommunication](#page-63-3) shall return

**[SWS\_CanNm\_00295]** dThe service [CanNm\\_EnableCommunication](#page-63-3) shall return

**[SWS\_CanNm\_00263]** dCaveats of [CanNm\\_EnableCommunication](#page-63-3): The CanNm

**[SWS\_CanNm\_00264]** dConfiguration of [CanNm\\_EnableCommunication](#page-63-3): Optional

64 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[E\\_NOT\\_OK](#page-57-4) if the Network Management PDU transmission ability is enabled.c

*Syntax* [Std\\_ReturnType](#page-57-11) CanNm\_EnableCommunication (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

<span id="page-64-0"></span>**8.3.8 [CanNm\\_SetUserData](#page-64-2)**

*Service Name* CanNm\_SetUserData

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

initialized correctly.c

is not defined)c

*Sync/Async* Synchronous

)

*Syntax* [Std\\_ReturnType](#page-57-11) CanNm\_SetUserData (

*Reentrancy* Reentrant (but not for the same NM-channel)

*Return value* [Std\\_ReturnType](#page-57-11) E\_OK: No error

*Description* Set user data for NM PDUs transmitted next on the bus.

d

c

<span id="page-64-1"></span>**[SWS\_CanNm\_00217] Definition of API function CanNm\_SetUserData**

<span id="page-64-2"></span>[NetworkHandleType](#page-57-5) nmChannelHandle,

const uint8\* nmUserDataPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00461,](#page-18-4) [SRS\\_BSW\\_-](#page-18-5) [00484,](#page-18-5) [SRS\\_BSW\\_00486,](#page-19-2) [SRS\\_BSW\\_00459](#page-18-6)

nmUserDataPtr Pointer where the user data for the next transmitted NM PDU

E\_NOT\_OK: Setting of user data has failed

shall be copied from

**[SWS\_CanNm\_00265]** dCaveats of [CanNm\\_SetUserData](#page-64-2): The CanNm module is

**[SWS\_CanNm\_00266]** dConfiguration of [CanNm\\_SetUserData](#page-64-2): Optional (Only available if [CanNmUserDataEnabled](#page-97-1) is set to TRUE and [CanNmPassiveModeEnabled](#page-95-0)

65 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-65-0"></span>**8.3.9 [CanNm\\_GetUserData](#page-65-2)**

*Service Name* CanNm\_GetUserData

*Service ID [hex]* 0x05

*Parameters (inout)* None

*Available via* CanNm.h

initialized correctly.c

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* [Std\\_ReturnType](#page-57-11) CanNm\_GetUserData (

*Return value* [Std\\_ReturnType](#page-57-11) E\_OK: No error

able if [CanNmUserDataEnabled](#page-97-1) is set to TRUE).c

d

c

<span id="page-65-1"></span>**[SWS\_CanNm\_00218] Definition of API function CanNm\_GetUserData**

<span id="page-65-2"></span>[NetworkHandleType](#page-57-5) nmChannelHandle,

*Parameters (out)* nmUserDataPtr Pointer where user data out of the most recently received NM

**[SWS\_CanNm\_00267]** dCaveats of [CanNm\\_GetUserData](#page-65-2): The CanNm module is

**[SWS\_CanNm\_00268]** dConfiguration of [CanNm\\_GetUserData](#page-65-2): Optional (Only avail-

66 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

PDU shall be copied to

E\_NOT\_OK: Getting of user data has failed

[00484,](#page-18-5) [SRS\\_BSW\\_00459](#page-18-6)

uint8\* nmUserDataPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Get user data out of the most recently received NM PDU.

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00461,](#page-18-4) [SRS\\_BSW\\_-](#page-18-5)

<span id="page-66-0"></span>**8.3.10 [CanNm\\_Transmit](#page-66-3)**

*Service Name* CanNm\_Transmit

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

<span id="page-66-1"></span>**[SWS\_CanNm\_00333]**

*Sync/Async* Synchronous

*Syntax* [Std\\_ReturnType](#page-57-11) CanNm\_Transmit (

)

*Description* Requests transmission of a PDU.

*Upstream requirements:* [RS\\_Nm\\_02527,](#page-16-9) [SRS\\_BSW\\_00483](#page-18-0)

<span id="page-66-3"></span>[PduIdType](#page-57-6) TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

d

c

vector).

<span id="page-66-2"></span>**[SWS\_CanNm\_00331] Definition of API function CanNm\_Transmit**

[const PduInfoType\\*](#page-57-7) PduInfoPtr

*Return value* [Std\\_ReturnType](#page-57-11) E\_OK: Transmit request has been accepted.

an additional transmission of the NM PDU with the current user data.c

**[SWS\_CanNm\_00330]** dIf [CanNmComUserDataSupport](#page-92-0) or [CanNmGlobalPnSup](#page-93-0)[port](#page-93-0) is enabled the CanNm implementation shall provide an API [CanNm\\_Transmit](#page-66-3).c

dIf [CanNmComUserDataSupport](#page-92-0) is enabled and if CanNm is in RepeatMessage state or NormalOperation state and if [CanNm\\_Transmit\(\)](#page-66-3) is called CanNm shall request

Note: The call of [CanNm\\_Transmit](#page-66-3) request to transmit a NM PDU between the periodic transmissions with the current data (e.g., system bytes, user data and PNC bit

67 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00461,](#page-18-4) [SRS\\_BSW\\_-](#page-18-5) [00484,](#page-18-5) [SRS\\_BSW\\_00485,](#page-19-1) [SRS\\_BSW\\_00459](#page-18-6)

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

<span id="page-67-0"></span>**8.3.11 [CanNm\\_GetNodeIdentifier](#page-67-3)**

*Service Name* CanNm\_GetNodeIdentifier

)

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Available via* CanNm.h

module is initialized correctly.c

<span id="page-67-1"></span>**[SWS\_CanNm\_00132]**

set to TRUE.c

*Sync/Async* Synchronous *Reentrancy* Reentrant

d

c

<span id="page-67-2"></span>**[SWS\_CanNm\_00219] Definition of API function CanNm\_GetNodeIdentifier**

<span id="page-67-3"></span>[NetworkHandleType](#page-57-5) nmChannelHandle,

*Parameters (out)* nmNodeIdPtr Pointer where node identifier out of the most recently received

handle.

dThe service call [CanNm\\_GetNodeIdentifier](#page-67-3) shall provide the node identifier out of the most recently received Network Management PDU if [CanNmNodeIdEnabled](#page-110-1) is

**[SWS\_CanNm\_00269]** dCaveats of [CanNm\\_GetNodeIdentifier](#page-67-3): The CanNm

68 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

NM PDU shall be copied to

E\_NOT\_OK: Getting of the node identifier out of the most recently received NM PDU has failed or is not configured for this network

[00484,](#page-18-5) [SRS\\_BSW\\_00459](#page-18-6)

*Syntax* [Std\\_ReturnType](#page-57-11) CanNm\_GetNodeIdentifier (

uint8\* nmNodeIdPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Get node identifier out of the most recently received NM PDU.

*Return value* [Std\\_ReturnType](#page-57-11) E\_OK: No error

*Upstream requirements:* [RS\\_Nm\\_02506,](#page-15-16) [SRS\\_BSW\\_00483](#page-18-0)

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00461,](#page-18-4) [SRS\\_BSW\\_-](#page-18-5)

E\_NOT\_OK: Getting of the node identifier of the local node has

failed or is not configured for this network handle.

<span id="page-68-0"></span>**8.3.12 [CanNm\\_GetLocalNodeIdentifier](#page-68-3)**

*Service Name* CanNm\_GetLocalNodeIdentifier

)

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Available via* CanNm.h

CanNm module is initialized correctly.c

<span id="page-68-1"></span>**[SWS\_CanNm\_00133]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

d

c

<span id="page-68-2"></span>**[SWS\_CanNm\_00220] Definition of API function CanNm\_GetLocalNodeIdentifier** *Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00461,](#page-18-4) [SRS\\_BSW\\_-](#page-18-5)

*Parameters (out)* nmNodeIdPtr Pointer where node identifier of the local node shall be copied to

dThe service call [CanNm\\_GetLocalNodeIdentifier](#page-68-3) shall provide the node identifier configured for the local host node if [CanNmNodeIdEnabled](#page-110-1) is set to TRUE.c

**[SWS\_CanNm\_00271]** dCaveats of [CanNm\\_GetLocalNodeIdentifier](#page-68-3): The

69 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[00484,](#page-18-5) [SRS\\_BSW\\_00459](#page-18-6)

<span id="page-68-3"></span>[NetworkHandleType](#page-57-5) nmChannelHandle,

*Syntax* [Std\\_ReturnType](#page-57-11) CanNm\_GetLocalNodeIdentifier (

uint8\* nmNodeIdPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Return value* [Std\\_ReturnType](#page-57-11) E\_OK: No error

*Description* Get node identifier configured for the local node.

*Upstream requirements:* [RS\\_Nm\\_02508,](#page-15-17) [SRS\\_BSW\\_00483](#page-18-0)

E\_NOT\_OK: Setting of Repeat Message Request Bit has failed or

is not configured for this network handle.

<span id="page-69-0"></span>**8.3.13 [CanNm\\_RepeatMessageRequest](#page-69-4)**

*Service Name* CanNm\_RepeatMessageRequest

)

*Reentrancy* Reentrant (but not for the same NM-channel)

*Return value* [Std\\_ReturnType](#page-57-11) E\_OK: No error

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

module is initialized correctly.c

<span id="page-69-1"></span>**8.3.14 [CanNm\\_GetPduData](#page-69-5)**

*Service Name* CanNm\_GetPduData

*Service ID [hex]* 0x0a

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* [Std\\_ReturnType](#page-57-11) CanNm\_GetPduData (

*Sync/Async* Asynchronous

**quest**

d

c

d

<span id="page-69-2"></span>**[SWS\_CanNm\_00221] Definition of API function CanNm\_RepeatMessageRe-**

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00461,](#page-18-4) [SRS\\_BSW\\_-](#page-18-5)

[00484,](#page-18-5) [SRS\\_BSW\\_00459](#page-18-6)

<span id="page-69-4"></span>[NetworkHandleType](#page-57-5) nmChannelHandle

*Description* Set Repeat Message Request Bit for NM PDUs transmitted next on the bus.

<span id="page-69-3"></span>**[SWS\_CanNm\_00222] Definition of API function CanNm\_GetPduData**

<span id="page-69-5"></span>[NetworkHandleType](#page-57-5) nmChannelHandle,

[00484,](#page-18-5) [SRS\\_BSW\\_00459](#page-18-6)

uint8\* nmPduDataPtr

**[SWS\_CanNm\_00273]** dCaveats of [CanNm\\_RepeatMessageRequest](#page-69-4): The CanNm

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00461,](#page-18-4) [SRS\\_BSW\\_-](#page-18-5)

5

70 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

*Syntax* [Std\\_ReturnType](#page-57-11) CanNm\_RepeatMessageRequest (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

E\_NOT\_OK: Getting of NM PDU Data has failed or is not

configured for this network handle.

4

**[SWS\_CanNm\_00275]** dCaveats of [CanNm\\_GetPduData](#page-69-5): The CanNm module is ini-

dThe service call [CanNm\\_GetPduData](#page-69-5) shall provide whole PDU data (Node ID, Control Bit Vector and User Data) of the most recently received Network Management PDU if [CanNmNodeDetectionEnabled](#page-109-0) or [CanNmUserDataEnabled](#page-97-1) or [CanNmNodeI-](#page-110-1)

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00461,](#page-18-4) [SRS\\_BSW\\_-](#page-18-5)

*Parameters (out)* nmStatePtr Pointer where state of the network management shall be copied to 5

71 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Return value* [Std\\_ReturnType](#page-57-11) E\_OK: No error

*Parameters (out)* nmPduDataPtr Pointer where NM PDU shall be copied to

*Description* Get the whole PDU data out of the most recently received NM PDU.

<span id="page-70-1"></span>**[SWS\_CanNm\_00223] Definition of API function CanNm\_GetState**

<span id="page-70-3"></span>[NetworkHandleType](#page-57-5) nmChannelHandle,

[00484,](#page-18-5) [SRS\\_BSW\\_00459](#page-18-6)

[Nm\\_StateType\\*](#page-57-10) nmStatePtr, [Nm\\_ModeType\\*](#page-57-9) nmModePtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Parameters (inout)* None

*Available via* CanNm.h

tialized correctly.c

<span id="page-70-2"></span>**[SWS\_CanNm\_00138]**

[dEnabled](#page-110-1) is set to TRUE.c

<span id="page-70-0"></span>**8.3.15 [CanNm\\_GetState](#page-70-3)**

*Service Name* CanNm\_GetState

*Service ID [hex]* 0x0b

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [Std\\_ReturnType](#page-57-11) CanNm\_GetState (

)

*Upstream requirements:* [SRS\\_BSW\\_00483](#page-18-0)

c

d

4

**[SWS\_CanNm\_00277]** dCaveats of [CanNm\\_GetState](#page-70-3): The CanNm module is initial-

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00482,](#page-18-7) [SRS\\_BSW\\_-](#page-18-6)

*Parameters (out)* versioninfo Pointer to where to store the version information of this module

72 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-71-1"></span>**[SWS\_CanNm\_00224] Definition of API function CanNm\_GetVersionInfo**

<span id="page-71-2"></span>[Std\\_VersionInfoType\\*](#page-57-12) versioninfo

*Description* This service returns the version information of this module.

*Return value* [Std\\_ReturnType](#page-57-11) E\_OK: No error

[00459](#page-18-6)

*Syntax* void CanNm\_GetVersionInfo (

)

*Available via* CanNm.h

<span id="page-71-0"></span>**8.3.16 [CanNm\\_GetVersionInfo](#page-71-2)**

*Service Name* CanNm\_GetVersionInfo

*Service ID [hex]* 0xf1

*Return value* None

*Available via* CanNm.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

c

d

c

ized correctly.c

*Description* Returns the state and the mode of the network management.

copied to

nmModePtr Pointer where the mode of the network management shall be

E\_NOT\_OK: Getting of NM state has failed

E\_NOT\_OK: Requesting of bus synchronization has failed

<span id="page-72-0"></span>**8.3.17 [CanNm\\_RequestBusSynchronization](#page-72-4)**

*Service Name* CanNm\_RequestBusSynchronization

)

*Description* Request bus synchronization.

CanNm module is initialized correctly.c

*Upstream requirements:* [RS\\_Nm\\_02516](#page-16-14)

*Upstream requirements:* [RS\\_Nm\\_02516](#page-16-14)

*Service ID [hex]* 0xc0

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

<span id="page-72-3"></span>**[SWS\_CanNm\_00280]**

[eEnabled](#page-95-0) is not defined.c

parameter) is not defined.c

<span id="page-72-1"></span>**[SWS\_CanNm\_00130]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**nization**

d

c

<span id="page-72-2"></span>**[SWS\_CanNm\_00226] Definition of API function CanNm\_RequestBusSynchro-**

*Upstream requirements:* [RS\\_Nm\\_02516,](#page-16-14) [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_-](#page-18-4)

**[SWS\_CanNm\_00279]** dCaveats of [CanNm\\_RequestBusSynchronization](#page-72-4): The

dConfiguration of [CanNm\\_RequestBusSynchronization](#page-72-4): Optional (Only available if [CanNmBusSynchronizationEnabled](#page-91-1) is set to TRUE) and [CanNmPassiveMod-](#page-95-0)

dThe service call [CanNm\\_RequestBusSynchronization](#page-72-4) shall trigger transmission of a single Network Management PDU if [CanNmPassiveModeEnabled](#page-95-0) (configuration

Rationale: This service is typically used for supporting the NM gateway extensions.

73 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[00461,](#page-18-4) [SRS\\_BSW\\_00484](#page-18-5)

*Syntax* [Std\\_ReturnType](#page-57-11) CanNm\_RequestBusSynchronization (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Return value* [Std\\_ReturnType](#page-57-11) E\_OK: No error

<span id="page-72-4"></span>[NetworkHandleType](#page-57-5) nmChannelHandle

E\_NOT\_OK: Checking of remote sleep indication bits has failed

dIf [CanNm\\_RequestBusSynchronization](#page-72-4) is called in Bus-Sleep Mode and Prepare Bus-Sleep Mode the CanNm module shall not execute the service and shall return [E\\_-](#page-57-4)

<span id="page-73-3"></span>**[SWS\_CanNm\_00227] Definition of API function CanNm\_CheckRemoteSleepIn-**

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00461,](#page-18-4) [SRS\\_BSW\\_-](#page-18-5)

[00484,](#page-18-5) [SRS\\_BSW\\_00459](#page-18-6)

*Syntax* [Std\\_ReturnType](#page-57-11) CanNm\_CheckRemoteSleepIndication (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Upstream requirements:* [RS\\_Nm\\_00052,](#page-15-14) [RS\\_Nm\\_02509,](#page-16-6) [SRS\\_BSW\\_00483](#page-18-0)

*Return value* [Std\\_ReturnType](#page-57-11) E\_OK: No error

*Description* Check if remote sleep indication takes place or not.

<span id="page-73-4"></span>[NetworkHandleType](#page-57-5) nmChannelHandle, boolean\* nmRemoteSleepIndPtr

*Parameters (out)* nmRemoteSleepIndPtr Pointer where check result of remote sleep indication shall be copied to

dService call [CanNm\\_CheckRemoteSleepIndication](#page-73-4) shall provide the information

**[SWS\_CanNm\_00281]** dCaveats of [CanNm\\_CheckRemoteSleepIndication](#page-73-4): The

**[SWS\_CanNm\_00282]** dConfiguration of [CanNm\\_CheckRemoteSleepIndication](#page-73-4):

74 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

Optional (Only available if [CanNmRemoteSleepIndEnabled](#page-96-0) is set to TRUE).c

about current status of Remote Sleep Indication (i.e. already detected or not).c

<span id="page-73-2"></span>**[SWS\_CanNm\_00187]**

[NOT\\_OK](#page-57-4).c

**dication**

d

c

*Upstream requirements:* [RS\\_Nm\\_02516](#page-16-14)

<span id="page-73-0"></span>**8.3.18 [CanNm\\_CheckRemoteSleepIndication](#page-73-4)**

*Service Name* CanNm\_CheckRemoteSleepIndication

)

*Service ID [hex]* 0xd0

*Parameters (inout)* None

*Available via* CanNm.h

CanNm module is initialized correctly.c

<span id="page-73-1"></span>**[SWS\_CanNm\_00153]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

E\_NOT\_OK: Writing of remote sleep indication bit has failed

<span id="page-74-0"></span>**8.3.19 [CanNm\\_SetSleepReadyBit](#page-74-2)**

*Service Name* CanNm\_SetSleepReadyBit

)

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

ule is initialized correctly.c

*Sync/Async* Synchronous

d

c

<span id="page-74-1"></span>**[SWS\_CanNm\_00338] Definition of API function CanNm\_SetSleepReadyBit**

<span id="page-74-2"></span>[NetworkHandleType](#page-57-5) nmChannelHandle,

[00484,](#page-18-5) [SRS\\_BSW\\_00459](#page-18-6)

boolean nmSleepReadyBit

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Set the NM Coordinator Sleep Ready bit in the Control Bit Vector

*Syntax* [Std\\_ReturnType](#page-57-11) CanNm\_SetSleepReadyBit (

*Reentrancy* Reentrant (but not for the same NM-channel)

*Return value* [Std\\_ReturnType](#page-57-11) E\_OK: No error

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00461,](#page-18-4) [SRS\\_BSW\\_-](#page-18-5)

nmSleepReadyBit Value written to ReadySleep Bit in CBV

**[SWS\_CanNm\_00339]** dCaveats of [CanNm\\_SetSleepReadyBit](#page-74-2): The CanNm mod-

**[SWS\_CanNm\_00340]** dConfiguration of [CanNm\\_SetSleepReadyBit](#page-74-2): Optional

75 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

(Only available if [CanNmCoordinatorSyncSupport](#page-92-1) is set to TRUE).c

E\_NOT\_OK: PN Learning Requesthas failed or is not configured

for this network handle.

transmitted next on the bus. This will force all nodes to enter the PNC Learning Phase. This is

<span id="page-75-0"></span>**8.3.20 [CanNm\\_PnLearningRequest](#page-75-2)**

*Service Name* CanNm\_PnLearningRequest

)

*Service ID [hex]* 0xf2

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

[NOT\\_OK](#page-57-4) shall be returned.c

*Sync/Async* Asynchronous

d

c

<span id="page-75-1"></span>**[SWS\_CanNm\_91004] Definition of API function CanNm\_PnLearningRequest** *Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00461,](#page-18-4) [SRS\\_BSW\\_-](#page-18-5)

[00484,](#page-18-5) [SRS\\_BSW\\_00459](#page-18-6)

<span id="page-75-2"></span>[NetworkHandleType](#page-57-5) nmChannelHandle

*Description* Set Repeat Message Request Bit and Partial Network Learning Bit for NM messages

needed for the optional Dynamic PNC-to-channel-mapping feature.

**[SWS\_CanNm\_00384]** dIf the function [CanNm\\_PnLearningRequest](#page-75-2) is called in Prepare Bus-Sleep Mode or Bus Sleep Mode no functionality shall be executed and [E\\_-](#page-57-4)

**[SWS\_CanNm\_00385]** dThe function [CanNm\\_PnLearningRequest](#page-75-2) shall only be

76 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

available if [CanNmDynamicPncToChannelMappingSupport](#page-93-2) is set to TRUE.c

*Syntax* [Std\\_ReturnType](#page-57-11) CanNm\_PnLearningRequest (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Reentrancy* Reentrant (but not for the same NM-channel)

*Return value* [Std\\_ReturnType](#page-57-11) E\_OK: No error

<span id="page-76-0"></span>**8.3.21 [CanNm\\_ActivateTxPnShutdownMsg](#page-76-4)**

*Service Name* CanNm\_ActivateTxPnShutdownMsg

)

*Service ID [hex]* 0xf4

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

*Upstream requirements:* [RS\\_Nm\\_02572](#page-17-4)

*Upstream requirements:* [RS\\_Nm\\_02542,](#page-16-15) [RS\\_Nm\\_02572](#page-17-4)

<span id="page-76-2"></span>**[SWS\_CanNm\_00520]**

<span id="page-76-1"></span>**[SWS\_CanNm\_00521]**

*Sync/Async* Synchronous

*Syntax* [Std\\_ReturnType](#page-57-11) CanNm\_ActivateTxPnShutdownMsg (

*Return value* [Std\\_ReturnType](#page-57-11) E\_OK:Request has been accepted.

<span id="page-76-4"></span>[NetworkHandleType](#page-57-5) nmChannelHandle

*Reentrancy* Reentrant for different nmChannelHandle. Non reentrant for the same nmChannelHandle. *Parameters (in)* nmChannelHandle Identifier of the NM-Channel where the PNC shutdown process is started.

*Description* NM indicate to activate the transmission of PN shutdown messages on the given NM-Channel.

dIf [CanNmSynchronizedPncShutdownEnabled](#page-115-1) is set to TRUE the CanNm imple-

dIf [CanNmSynchronizedPncShutdownEnabled](#page-115-1) is set to TRUE and [CanNm\\_Acti](#page-76-4)[vateTxPnShutdownMsg](#page-76-4) is called with a valid NM-Channel ([nmChannelHandle](#page-76-5)), then the CanNm module shall consider the PN shutdown message transmission as active on the given NM-channel, set PNSR bit in the CBV to 1 and return with [E\\_OK](#page-57-3).c

77 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

mentation shall provide the API [CanNm\\_ActivateTxPnShutdownMsg](#page-76-4).c

<span id="page-76-5"></span>E\_NOT\_OK: Request has not been accepted.

This results in transmission of a NM-PDU with PNSR bit set to 1 (PN shutdown message).

**Msg**

d

c

<span id="page-76-3"></span>**[SWS\_CanNm\_91005] Definition of API function CanNm\_ActivateTxPnShutdown**

*Upstream requirements:* [RS\\_Nm\\_02572,](#page-17-4) [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_-](#page-18-4) [00461,](#page-18-4) [SRS\\_BSW\\_00484,](#page-18-5) [SRS\\_BSW\\_00459](#page-18-6)

<span id="page-77-0"></span>**8.3.22 [CanNm\\_DeactivateTxPnShutdownMsg](#page-77-5)**

*Service Name* CanNm\_DeactivateTxPnShutdownMsg

)

*Service ID [hex]* 0xf5

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

*Upstream requirements:* [RS\\_Nm\\_02572](#page-17-4)

*Upstream requirements:* [RS\\_Nm\\_02572](#page-17-4)

<span id="page-77-1"></span>**8.4 Callback notifications**

This is a list of functions provided for other modules.

<span id="page-77-2"></span>**[SWS\_CanNm\_00522]**

<span id="page-77-3"></span>**[SWS\_CanNm\_00523]**

*Sync/Async* Synchronous

*Syntax* [Std\\_ReturnType](#page-57-11) CanNm\_DeactivateTxPnShutdownMsg (

*Return value* [Std\\_ReturnType](#page-57-11) E\_OK:Request has been accepted.

<span id="page-77-5"></span>[NetworkHandleType](#page-57-5) nmChannelHandle

*Reentrancy* Reentrant for different nmChannelHandle. Non reentrant for the same nmChannelHandle. *Parameters (in)* nmChannelHandle Identifier of the NM-Channel where the PNC shutdown process is stopped.

*Description* NM indicate to deactive the transmission of PN shutdown messages on the given NM-Channel. This result in transmission of a usual NM-PDUs with PNSR bit set to 0.

dIf [CanNmSynchronizedPncShutdownEnabled](#page-115-1) is set to TRUE the CanNm imple-

dIf [CanNmSynchronizedPncShutdownEnabled](#page-115-1) is set to TRUE and [CanNm\\_Deac](#page-77-5)[tivateTxPnShutdownMsg](#page-77-5) is called with a valid NM-Channel ([nmChannelHandle](#page-77-6)), then the CanNm module shall consider the PN shutdown message transmission as inactive on the given NM-channel, set PNSR bit in the CBV to 0 and return with [E\\_OK](#page-57-3).c

78 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

mentation shall provide the API [CanNm\\_DeactivateTxPnShutdownMsg](#page-77-5).c

<span id="page-77-6"></span>E\_NOT\_OK: Request has not been accepted.

**downMsg**

d

c

<span id="page-77-4"></span>**[SWS\_CanNm\_91006] Definition of API function CanNm\_DeactivateTxPnShut-**

*Upstream requirements:* [RS\\_Nm\\_02572,](#page-17-4) [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_-](#page-18-4) [00461,](#page-18-4) [SRS\\_BSW\\_00484,](#page-18-5) [SRS\\_BSW\\_00459](#page-18-6)

<span id="page-78-0"></span>**8.4.1 [CanNm\\_TxConfirmation](#page-78-2)**

*Service Name* CanNm\_TxConfirmation

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanNm.h

*Sync/Async* Synchronous

d

c

c

are set to FALSE).c

[00459](#page-18-6)

<span id="page-78-2"></span>[PduIdType](#page-57-6) TxPduId, [Std\\_ReturnType](#page-57-11) result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

**[SWS\_CanNm\_00283]** dCaveats of [CanNm\\_TxConfirmation](#page-78-2):

• The CanNm module is initialized correctly.

*Syntax* void CanNm\_TxConfirmation (

)

<span id="page-78-1"></span>**[SWS\_CanNm\_00228] Definition of callback function CanNm\_TxConfirmation** *Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00484,](#page-18-5) [SRS\\_BSW\\_-](#page-18-6)

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

• The call context is either on interrupt level (interrupt mode) or on task level (polling mode). This callback service is re-entrant for multiple CAN controller usage.

**[SWS\_CanNm\_00284]** dConfiguration of [CanNm\\_TxConfirmation](#page-78-2): Optional (Only available if [CanNmPassiveModeEnabled](#page-95-0) and [CanNmImmediateTxconfEnabled](#page-94-0)

79 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-79-0"></span>**8.4.2 [CanNm\\_RxIndication](#page-79-1)**

*Service Name* CanNm\_RxIndication

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanNm.h

controller usage.

*Sync/Async* Synchronous

*Syntax* void CanNm\_RxIndication (

)

d

c

c

the CAN Driver.

<span id="page-79-2"></span>**[SWS\_CanNm\_00231] Definition of callback function CanNm\_RxIndication**

[00485,](#page-19-1) [SRS\\_BSW\\_00459](#page-18-6)

[const PduInfoType\\*](#page-57-7) PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

Note: The callback function [CanNm\\_RxIndication](#page-79-1) called by the CAN Interface and implemented by the CanNm module. It is called in case of a receive indication event of

• Until this service returns the CAN Interface will not access canSduPtr. The can SduPtr is only valid and can be used by upper layers until the indication returns. CAN Interface guarantees that the number of configured bytes for this [CanNm-](#page-117-1)[RxPduId](#page-117-1) is valid. The call context is either on interrupt level (interrupt mode) or on task level (polling mode). This callback service is re-entrant for multiple CAN

80 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-79-1"></span>[PduIdType](#page-57-6) RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

**[SWS\_CanNm\_00285]** dCaveats of [CanNm\\_RxIndication](#page-79-1):

• The CanNm module is initialized correctly.

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00484,](#page-18-5) [SRS\\_BSW\\_-](#page-19-1)

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

<span id="page-80-0"></span>**8.4.3 [CanNm\\_ConfirmPnAvailability](#page-80-5)**

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-18-6)

*Service Name* CanNm\_ConfirmPnAvailability

)

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanNm.h

CanNm module is initialized correctly.c

<span id="page-80-1"></span>**8.4.4 [CanNm\\_TriggerTransmit](#page-80-4)**

*Service Name* CanNm\_TriggerTransmit

*Service ID [hex]* 0x41

*Sync/Async* Synchronous

)

<span id="page-80-4"></span>[00459](#page-18-6)

*Syntax* [Std\\_ReturnType](#page-57-11) CanNm\_TriggerTransmit ( [PduIdType](#page-57-6) TxPduId, [PduInfoType\\*](#page-57-7) PduInfoPtr

*Sync/Async* Synchronous

*Syntax* void CanNm\_ConfirmPnAvailability (

*Reentrancy* Reentrant (but not for the same NM-channel)

*Parameters (in)* nmChannelHandle Identification of the NM-channel

d

c

d

<span id="page-80-3"></span>**[SWS\_CanNm\_00344] Definition of API function CanNm\_ConfirmPnAvailability**

<span id="page-80-5"></span>[NetworkHandleType](#page-57-5) nmChannelHandle

*Description* Enables the PN filter functionality on the indicated NM channel. Availability: The API is only

**[SWS\_CanNm\_00345]** dCaveats of [CanNm\\_ConfirmPnAvailability](#page-80-5): The

**[SWS\_CanNm\_00346]** dConfiguration of [CanNm\\_ConfirmPnAvailability](#page-80-5): Op-

<span id="page-80-2"></span>**[SWS\_CanNm\_91001] Definition of callback function CanNm\_TriggerTransmit** *Upstream requirements:* [SRS\\_BSW\\_00310,](#page-17-12) [SRS\\_BSW\\_00460,](#page-18-3) [SRS\\_BSW\\_00484,](#page-18-5) [SRS\\_BSW\\_-](#page-18-6)

5

81 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

available if CanNmGlobalPnSupport is TRUE.

tional (Only available if [CanNmGlobalPnSupport](#page-93-0) is set to TRUE).c

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

4

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* [Std\\_ReturnType](#page-57-11) E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

Note: The PNC bit vector is not updated within the call of [CanNm\\_TriggerTransmit](#page-80-4) but upfront of each NM message transmission request (see [\[SWS\\_CanNm\\_00518\]](#page-48-0)). This ensures a common handling independent if the NM-PDU is configured for triggered transmission or not in the lower layer (e.g. CanIf: CanIfTxPduTriggerTrans-

dIf [CanNm\\_TriggerTransmit](#page-80-4) is called and [CanNmComUserDataSupport](#page-92-0) is enabled, CanNm shall collect the NM User Data from the referenced NM I-PDU by calling [PduR\\_CanNmTriggerTransmit](#page-83-4) and copy the data to the user data range of the NM-

dThe function [CanNm\\_TriggerTransmit](#page-80-4) shall copy the NM PDU data of the accord-

Note: The function [CanNm\\_TriggerTransmit](#page-80-4) might be called by the lower layer (e.g.

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

82 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (out)* None

*Available via* CanNm.h

mit set to TRUE or FALSE).

*Upstream requirements:* [RS\\_Nm\\_02503,](#page-15-12) [SRS\\_BSW\\_00483](#page-18-0)

*Upstream requirements:* [RS\\_Nm\\_02503,](#page-15-12) [SRS\\_BSW\\_00483](#page-18-0)

<span id="page-81-2"></span>**[SWS\_CanNm\_00510]**

<span id="page-81-1"></span>**[SWS\_CanNm\_00351]**

ing NM PDU requested by TxPduIdc

CanIf) in an interrupt context.

<span id="page-81-0"></span>**8.5 Scheduled functions**

c

PDU.c

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

been configured then this callout shall be called.

in the Bus-Sleep Mode, what indicates that some nodes in the network have already entered the

entered Bus-Sleep Mode.

entered Network Mode.

Network Mode.

<span id="page-82-3"></span>**[SWS\_CanNm\_00234] Definition of scheduled function CanNm\_MainFunction**

*Description* Main function of the CanNm which processes the algorithm describes in that document.

Note that as requirement [SWS\_BSW\_00037] specifies, [CanNm\\_MainFunction](#page-82-8) will

Note: This section defines all interfaces, which are required to fulfill the core function-

**[SWS\_CanNm\_00324] Definition of mandatory interfaces required by module**

[Det\\_ReportRuntimeError](#page-82-9) Det.h Service to report runtime errors. If a callout has

[Nm\\_BusSleepMode](#page-82-6) Nm.h Notification that the network management has

[Nm\\_NetworkMode](#page-82-4) Nm.h Notification that the network management has

[Nm\\_NetworkStartIndication](#page-82-7) Nm.h Notification that a NM-message has been received

5

83 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

return without executing any functionality if the module is not initialized.

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

<span id="page-82-0"></span>**8.5.1 [CanNm\\_MainFunction](#page-82-8)**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-18-6)

<span id="page-82-8"></span>*Service Name* CanNm\_MainFunction

*Available via* SchM\_CanNm.h

<span id="page-82-1"></span>**8.6 Expected interfaces**

<span id="page-82-2"></span>**8.6.1 Mandatory interfaces**

<span id="page-82-9"></span><span id="page-82-7"></span><span id="page-82-6"></span><span id="page-82-5"></span><span id="page-82-4"></span>ality of the module.

**CanNm** d

*Service ID [hex]* 0x13

*Syntax* void CanNm\_MainFunction ( void )

entered Prepare Bus-Sleep Mode.

the CanNm has detected for the affected partial CAN network a tx timeout exception, which shall be recovered within the respective network state

Sleep Ready bit in the Control Bit Vector is set back

received a PN shutdown message on a particular NM-channel. This is used to grant a nearly synchronized PNC shutdown across the entire PN

has received a NM message on a particular NM-channel that contain a PNC bit vector. This is used to aggregate the external PNC requests. The function evaluate if a relevant PNC request (PNC bit set to '1') is available in the given PNC bit vector. If a relevant PNC request is available (PNC bit passes the PNC bit vector filter), then the RelevantPnc RequestDetectedPtr refers to a boolean with value set to TRUE. Otherwise refer to booelan with value set to FALSE. RelevantPncRequestDetectedPtr is evaluated by the callee <Bus>Nm module to qualify the further processing of the received NM-PDU.

Ready bit in the Control Bit Vector is set

machine of the CanSM module.

reception of a CWU request.

to 0.

Nm.h Notification that the network management has

topology.

4

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-83-20"></span>**[SWS\_CanNm\_00325] Definition of optional interfaces requested by module Can**

[CanSM\\_TxTimeoutException](#page-83-16) CanSM\_CanIf.h This function shall notify the CanSM module, that

[Nm\\_CarWakeUpIndication](#page-83-10) Nm.h This function is called by a <Bus>Nm to indicate

[Nm\\_CoordReadyToSleepCancellation](#page-83-8) Nm.h Cancels an indication, when the NM Coordinator

[Nm\\_CoordReadyToSleepIndication](#page-83-9) Nm.h Sets an indication, when the NM Coordinator Sleep

[Nm\\_PduRxIndication](#page-83-6) Nm.h Notification that a NM message has been received. [Nm\\_PncBitVectorRxIndication](#page-83-11) Nm.h Indication that a bus specific network management

5

84 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[Det\\_ReportError](#page-83-18) Det.h Service to report development errors. [LSduR\\_CanNmTransmit](#page-83-1) (draft) LSduR\_CanNm.h Requests transmission of a PDU.

[Nm\\_PrepareBusSleepMode](#page-82-5) Nm.h Notification that the network management has

*API Function Header File Description*

*API Function Header File Description*

c

<span id="page-83-0"></span>**8.6.2 Optional interfaces**

[Nm\\_ForwardSynchronizedPnc](#page-83-12)

[Shutdown](#page-83-12)

<span id="page-83-19"></span><span id="page-83-18"></span><span id="page-83-17"></span><span id="page-83-16"></span><span id="page-83-15"></span><span id="page-83-14"></span><span id="page-83-13"></span><span id="page-83-12"></span><span id="page-83-11"></span><span id="page-83-10"></span><span id="page-83-9"></span><span id="page-83-8"></span><span id="page-83-7"></span><span id="page-83-6"></span><span id="page-83-5"></span><span id="page-83-4"></span><span id="page-83-3"></span><span id="page-83-2"></span><span id="page-83-1"></span>of the module.

**Nm** d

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

communication interface module.

<Bus>Nm has changed.

message failed.

changing PduInfoPtr.

transmit a PDU.

given NM-Channel.

within the Nm message.

4

[Nm\\_PncBitVectorTxConfirmation](#page-83-14) Nm.h Function called by <Bus>Nms to confirm the state of

[Nm\\_PncBitVectorTxIndication](#page-83-13) Nm.h Function called by <Bus>Nms to request the

[Nm\\_RemoteSleepCancellation](#page-83-3) Nm.h Notification that the network management has

[Nm\\_RemoteSleepIndication](#page-83-2) Nm.h Notification that the network management has

[Nm\\_RepeatMessageIndication](#page-83-17) Nm.h Service to indicate that an NM message with set

[Nm\\_TxTimeoutException](#page-83-15) Nm.h Service to indicate that an attempt to send an NM

[PduR\\_CanNmRxIndication](#page-83-19) PduR\_CanNm.h Indication of a received PDU from a lower layer

[PduR\\_CanNmTriggerTransmit](#page-83-4) PduR\_CanNm.h Within this API, the upper layer module (called

[PduR\\_CanNmTxConfirmation](#page-83-5) PduR\_CanNm.h The lower layer communication interface module

85 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

c

<span id="page-84-0"></span>**8.6.3 Configurable interfaces**

<span id="page-84-1"></span>**8.6.4 Job End Notification**

<span id="page-84-2"></span>**8.7 Service Interfaces**

CanNm does not provide any configurable interfaces.

CanNm does not provide any job end notifications.

CanNm does not provide any service interfaces.

[Nm\\_StateChangeNotification](#page-83-7) Nm.h Notification that the state of the lower layer

*API Function Header File Description*

CanIf\_Transmit()

LSduR\_CanIfTxConfirmation()

«module» LSduR

<span id="page-85-0"></span>**9 Sequence diagrams**

<span id="page-85-1"></span>**9.1 CanNm Transmission**

loop Repeated for every Transmission

opt CANNM\_BUS\_LOAD\_REDUCTION\_ENABLED = ON

StartTimer(CANNM\_MSG\_REDUCED\_TIME)

StartTimer(CANNM\_MSG\_TIMEOUT\_TIME)

 

  !"

StartTimer(CANNM\_MSG\_CYCLE\_TIME)

TimerExpired()

StopTimer()

StartTimer(CANNM\_MSG\_TIMEOUT\_TIME)

CanNm\_TxConfirmation(E\_OK)

Message Cycle Timer

CanNm\_RxIndication()

**Figure 9.2: CanNm Reception**

86 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

CanNm\_RxIndication(PduIdType, PduInfoType\*)

**Figure 9.1: CanNm Transmission**

Message Timeout Timer

«module» LSduR

LSduR\_CanNmTransmit()

  !"

<span id="page-85-2"></span>**9.2 CanNm Reception**

«module» CanNm

loop Repeated for every Reception

Message Cycle Timer

Message Timeout Timer

«module» CanNm

-- 

 -

-

-- 

-

 - AUTOSAR CP R24-11

«module» CanIf

> «module» CanIf

LSduR\_CanIfRxIndication()

«module» CanNm

Network Mode Normal Operation

Repetition cycle boundary()

Last repetition cycle finished()

Repetition cycle boundary()

Prepare Bus-Sleep Mode

Bus-Sleep Mode

Network Mode Ready Sleep

> Timer expires ()

> Timer expires ()

«module» FrNm

Network Mode Normal Operation

Nm\_RemoteSleepIndication(NetworkHandleType)

Network Mode Ready Sleep

Bus Sleep Mode

CanNm\_RequestBusSynchronization(Std\_ReturnType,

FrSM\_RequestComMode(ComM\_ModeType,

CanNm\_NetworkRelease(Std\_ReturnType,

CanSM\_RequestComMode(Std\_ReturnType, NetworkHandleType,

Nm\_PrepareBusSleepMode(NetworkHandleType)

CanSM\_RequestComMode(Std\_ReturnType, NetworkHandleType,

**Figure 9.3: Nm Coordination**

87 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

Nm\_BusSleepMode(NetworkHandleType)

Nm\_BusSleepMode(NetworkHandleType)

FrNm\_RequestBusSynchronization(Std\_ReturnType,

NetworkHandleType)

NetworkHandleType)

ComM\_ModeType)

ComM\_ModeType)

Shutdown timer expires()

NetworkHandleType)

<span id="page-86-0"></span>**9.3 Nm Coordination**

«module» Nm

Nm\_SynchronizationPoint(NetworkHandleType)

FrNm\_NetworkRelease(Std\_ReturnType,

Shutdown timer expires()

Nm\_RemoteSleepIndication(NetworkHandleType)

Start shutdown timers()

NetworkHandleType)

NetworkHandleType)

«module» ComM

 

Nm\_NetworkRelease(Std\_ReturnType,

 

 

par synchronous NM shutdown

ComM\_Nm\_BusSleepMode (NetworkHandleType)

[FlexRay]

-

-

 

 

NetworkHandleType)

[CAN]

ComM\_Nm\_PrepareBusSleepMode (NetworkHandleType)

ComM\_Nm\_BusSleepMode (NetworkHandleType)

AUTOSAR CP R24-11

«module» FrSM

«module» CanSM

<span id="page-87-0"></span>**10 Configuration specification**

<span id="page-87-1"></span>**10.1 How to read this chapter**

and the AUTOSAR configuration meta model in detail.

of the parameters describe [Chapter](#page-20-0) [7](#page-20-0) and [Chapter](#page-56-0) [8.](#page-56-0)

the respective channels of the CanNm.

<span id="page-87-3"></span>**10.2.1 [CanNm](#page-88-0)**

CanNm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-87-2"></span>**10.2 Containers and configuration parameters**

SWS\_BSWGeneral [\[4\]](#page-10-5).

CanNm.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification [Section](#page-87-1) [10.1](#page-87-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

[Section](#page-87-2) [10.2](#page-87-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

Additionally it is highly recommended to read the document Specification of ECU Configuration [\[11\]](#page-10-12). This document describes the AUTOSAR configuration methodology

The following chapters summarize all configuration parameters. The detailed meanings

The configuration parameters as defined in this chapter are used to create a data model for an AUTOSAR tool chain. The realization in the code is implementation specific.

The configuration parameters are divided in parameters which are used to enable features, parameters which affect all channels of the CanNm and parameters which affect

> CanNmGlobalConfig: +container EcucParamConfContainerDef +subContainer

**Figure 10.1: CanNm top level configuration overview**

88 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**[ECUC\_CanNm\_00087] Definition of EcucModuleDef CanNm** d

intend to leave [Section](#page-87-1) [10.1](#page-87-1) in the specification to guarantee comprehension.

[Section](#page-120-0) [10.3](#page-120-0) specifies published information of the module CanNm.

AUTOSAR CP R24-11

CanNmChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

<span id="page-88-0"></span>CanNm. The parameters and the parameters of the sub containers shall be mapped to the C data type CanNm\_Config Type (for parameters where it is possible) which is passed to the

**Module Name** CanNm

**Post-Build Variant Support** true

**Included Containers**

c

**Description** Configuration Parameters for the Can Nm module.

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[CanNmGlobalConfig](#page-90-1) 1 This container contains the global configuration parameter of the

89 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

CanNm\_Init function.

CanNmDevErrorDetect: EcucBooleanParamDef

CanNmVersionInfoApi: EcucBooleanParamDef

CanNmUserDataEnabled: EcucBooleanParamDef

CanNmRemoteSleepIndEnabled: EcucBooleanParamDef

CanNmBusSynchronizationEnabled: EcucBooleanParamDef

> CanNmGlobalPnSupport: EcucBooleanParamDef

defaultValue = false

CanNmBusLoadReductionEnabled: EcucBooleanParamDef

CanNmPassiveModeEnabled: EcucBooleanParamDef

CanNmPduRxIndicationEnabled: EcucBooleanParamDef

CanNmStateChangeIndEnabled: EcucBooleanParamDef

CanNmComControlEnabled: EcucBooleanParamDef

CanNmImmediateRestartEnabled: EcucBooleanParamDef

CanNmImmediateTxconfEnabled: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

+parameter

**Config** d

CanNmComUserDataSupport: EcucBooleanParamDef

CanNmChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanNmDynamicPncToChannelMappingSupport: EcucBooleanParamDef

**Figure 10.2: Parameters of CanNm global configuration [CanNmGlobalConfig](#page-90-1)**

**[ECUC\_CanNm\_00001] Definition of EcucParamConfContainerDef CanNmGlobal**

90 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

defaultValue = false

defaultValue = false

<span id="page-89-0"></span>**10.2.2 [CanNmGlobalConfig](#page-90-1)**

CanNmGlobalConfig: EcucParamConfContainerDef AUTOSAR CP R24-11

CanNmMainFunctionPeriod: EcucFloatParamDef max = INF min = 0

CanNmCoordinatorSyncSupport: EcucBooleanParamDef

+parameter

+parameter

<span id="page-90-1"></span>parameters and the parameters of the sub containers shall be mapped to the C data type CanNm\_ConfigType (for parameters where it is possible) which is passed to the

**Container Name** CanNmGlobalConfig

**Description** This container contains the global configuration parameter of the CanNm. The

[CanNmBusLoadReductionEnabled](#page-90-0) 1 [\[ECUC\\_CanNm\\_00040\]](#page-90-2) [CanNmBusSynchronizationEnabled](#page-91-1) 1 [\[ECUC\\_CanNm\\_00006\]](#page-91-2) [CanNmComControlEnabled](#page-91-0) 1 [\[ECUC\\_CanNm\\_00013\]](#page-91-3) [CanNmComUserDataSupport](#page-92-0) 1 [\[ECUC\\_CanNm\\_00044\]](#page-92-2) [CanNmCoordinatorSyncSupport](#page-92-1) 1 [\[ECUC\\_CanNm\\_00080\]](#page-92-3) [CanNmDevErrorDetect](#page-93-1) 1 [\[ECUC\\_CanNm\\_00002\]](#page-93-3) [CanNmDynamicPncToChannelMappingSupport](#page-93-2) 1 [\[ECUC\\_CanNm\\_00094\]](#page-93-4) [CanNmGlobalPnSupport](#page-93-0) 1 [\[ECUC\\_CanNm\\_00086\]](#page-93-5) [CanNmImmediateRestartEnabled](#page-94-1) 1 [\[ECUC\\_CanNm\\_00009\]](#page-94-2) [CanNmImmediateTxconfEnabled](#page-94-0) 1 [\[ECUC\\_CanNm\\_00041\]](#page-94-3) [CanNmMainFunctionPeriod](#page-95-1) 1 [\[ECUC\\_CanNm\\_00032\]](#page-95-3) [CanNmPassiveModeEnabled](#page-95-0) 1 [\[ECUC\\_CanNm\\_00010\]](#page-95-4) [CanNmPduRxIndicationEnabled](#page-95-2) 1 [\[ECUC\\_CanNm\\_00011\]](#page-95-5) [CanNmRemoteSleepIndEnabled](#page-96-0) 1 [\[ECUC\\_CanNm\\_00055\]](#page-96-2) [CanNmStateChangeIndEnabled](#page-96-1) 1 [\[ECUC\\_CanNm\\_00012\]](#page-96-3) [CanNmUserDataEnabled](#page-97-1) 1 [\[ECUC\\_CanNm\\_00004\]](#page-97-2) [CanNmVersionInfoApi](#page-97-3) 1 [\[ECUC\\_CanNm\\_00003\]](#page-97-4)

CanNm\_Init function.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** CanNmBusLoadReductionEnabled

**Description** Pre-processor switch for enabling busload reduction support.

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

5

91 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**Parent Container** [CanNmGlobalConfig](#page-90-1)

**Type** EcucBooleanParamDef

[CanNmChannelConfig](#page-100-0) 1..\* This container contains the channel specific configuration

<span id="page-90-2"></span>**[ECUC\_CanNm\_00040] Definition of EcucBooleanParamDef CanNmBusLoadRe-**

<span id="page-90-0"></span>parameter of the CanNm.

**Parent Container** [CanNm](#page-88-0)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**ductionEnabled** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

c

4

Enabled == true or CanNmGlobalPnSupport == true

<span id="page-91-2"></span>**[ECUC\_CanNm\_00006] Definition of EcucBooleanParamDef CanNmBusSynchro-**

**Description** Pre-processor switch for enabling bus synchronization support. This feature is required

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

<span id="page-91-0"></span>Equal(NmBusSynchronizationEnabled) else Equal(False)

**Pre-compile time** X All Variants

<span id="page-91-3"></span>**[ECUC\_CanNm\_00013] Definition of EcucBooleanParamDef CanNmComControl**

**Description** Pre-processor switch for enabling the Communication Control support.

**Link time** –

**Post-build time** –

92 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

Enabled) else Equal(False)

dependency: calculationFormula = If (CanNmPassiveModeEnabled == False) then

dependency: If (CanNmPassiveModeEnabled == False) then Equal(NmComControl

<span id="page-91-1"></span>for gateway nodes only.

dependency: CanNmBusLoadReductionEnabled = false if CanNmPassiveMode

**Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** CanNmBusSynchronizationEnabled

**Parent Container** [CanNmGlobalConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Parameter Name** CanNmComControlEnabled **Parent Container** [CanNmGlobalConfig](#page-90-1)

**Type** EcucBooleanParamDef

c

c

c

**Enabled** d

**nizationEnabled** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

<span id="page-92-2"></span>**[ECUC\_CanNm\_00044] Definition of EcucBooleanParamDef CanNmComUser**

**Description** Preprocessor switch for enabling the Tx path of Com User Data. Use case: Setting of

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

<span id="page-92-1"></span>data, then CanNmComUserDataSupport shall be set to False.

<span id="page-92-3"></span>**[ECUC\_CanNm\_00080] Definition of EcucBooleanParamDef CanNmCoordinator**

**Pre-compile time** X All Variants

dependency: CanNmCoordinatorSyncSupport has to be set to FALSE if CanNm

**Link time** –

**Post-build time** –

PassiveModeEnabled is set to TRUE.

93 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

dependency: If CanNmPassiveModeEnabled == True OR if all bytes of the NM PDU are used for NM System Bytes and for the PNC bit vector and no space is left for user

<span id="page-92-0"></span>NMUserData via SWC.

**DataSupport** d

**Parameter Name** CanNmComUserDataSupport

**Parent Container** [CanNmGlobalConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Parameter Name** CanNmCoordinatorSyncSupport

**Description** Enables/disables the coordinator synchronization support.

**Parent Container** [CanNmGlobalConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**SyncSupport** d

c

c

<span id="page-93-3"></span>**[ECUC\_CanNm\_00002] Definition of EcucBooleanParamDef CanNmDevErrorDe-**

<span id="page-93-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Parameter Name** CanNmDynamicPncToChannelMappingSupport

<span id="page-93-4"></span>**[ECUC\_CanNm\_00094] Definition of EcucBooleanParamDef CanNmDynamicPnc**

**Description** Precompile time switch to enable the dynamic PNC-to-channel-mapping handling.

PNC-to-channel-mapping is enabled

**Link time** –

**Post-build time** –

<span id="page-93-5"></span>**[ECUC\_CanNm\_00086] Definition of EcucBooleanParamDef CanNmGlobalPn**

<span id="page-93-0"></span>5

94 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**Description** Pre-processor switch for enabling partial networking support globally.

<span id="page-93-2"></span>False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic

dependency: CanNmDynamicPncToChannelMappingSupport == TRUE only allowed if CanNmGlobalPnSupport == TRUE and CanNmPassiveModeEnabled == FALSE

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**tect** d

c

c

**Support** d

**Parameter Name** CanNmDevErrorDetect **Parent Container** [CanNmGlobalConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**ToChannelMappingSupport** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Parent Container** [CanNmGlobalConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Parameter Name** CanNmGlobalPnSupport **Parent Container** [CanNmGlobalConfig](#page-90-1)

4

<span id="page-94-2"></span>**[ECUC\_CanNm\_00009] Definition of EcucBooleanParamDef CanNmImmediate**

**Description** Pre-processor switch for enabling the immediate transmission of a NM PDU upon

**Link time** –

**Post-build time** –

<span id="page-94-3"></span>**[ECUC\_CanNm\_00041] Definition of EcucBooleanParamDef CanNmImmediate**

**Pre-compile time** X All Variants

dependency: CanNmImmediateTxconfEnabled shall not be enabled if CanNmPasive

**Link time** –

**Post-build time** –

95 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

ModeEnabled is enabled.

<span id="page-94-1"></span>bus-communication request in Prepare-Bus-Sleep mode.

**Pre-compile time** X All Variants

<span id="page-94-0"></span>dependency: Must not be defined if CanNmPassiveModeEnabled==true

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Parameter Name** CanNmImmediateRestartEnabled

**Parameter Name** CanNmImmediateTxconfEnabled

**Description** Enable/disable the immediate tx confirmation.

**Parent Container** [CanNmGlobalConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Parent Container** [CanNmGlobalConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**RestartEnabled** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**TxconfEnabled** d

c

c

c

<span id="page-95-0"></span>VARIANT-POST-BUILD

<span id="page-95-3"></span>**[ECUC\_CanNm\_00032] Definition of EcucFloatParamDef CanNmMainFunction**

**Post-build time** –

**Description** Pre-processor switch for enabling support of the Passive Mode.

<span id="page-95-4"></span>**[ECUC\_CanNm\_00010] Definition of EcucBooleanParamDef CanNmPassive**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-95-5"></span>**[ECUC\_CanNm\_00011] Definition of EcucBooleanParamDef CanNmPduRxIndi-**

<span id="page-95-2"></span>5

96 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-95-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Period** d

c

c

**Parameter Name** CanNmMainFunctionPeriod **Parent Container** [CanNmGlobalConfig](#page-90-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**ModeEnabled** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**cationEnabled** d

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanNmPassiveModeEnabled **Parent Container** [CanNmGlobalConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Parameter Name** CanNmPduRxIndicationEnabled

**Description** Pre-processor switch for enabling the PDU Rx Indication.

**Value Configuration Class Pre-compile time** X All Variants

**Parent Container** [CanNmGlobalConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Description** Call cycle in seconds of CanNm\_MainFunction.

4

<span id="page-96-2"></span>**[ECUC\_CanNm\_00055] Definition of EcucBooleanParamDef CanNmRemote**

**Description** Pre-processor switch for enabling remote sleep indication support. This feature is

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

<span id="page-96-1"></span>Equal(NmRemoteSleepIndEnabled) else Equal(False)

<span id="page-96-3"></span>**[ECUC\_CanNm\_00012] Definition of EcucBooleanParamDef CanNmStateChange**

**Pre-compile time** X All Variants

dependency: calculationFormula = Equal(NmStateChangeIdEnabled)

**Description** Pre-processor switch for enabling the CAN NM state change notification.

**Link time** –

**Post-build time** –

97 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

dependency: calculationFormula = If (CanNmPassiveModeEnabled == False) then

<span id="page-96-0"></span>required for gateway nodes only.

dependency: calculationFormula = Equal(NmPduRxIndicationEnabled)

**Link time** – **Post-build time** –

**Scope / Dependency** scope: ECU

**Parameter Name** CanNmRemoteSleepIndEnabled

**Parameter Name** CanNmStateChangeIndEnabled

**Parent Container** [CanNmGlobalConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Parent Container** [CanNmGlobalConfig](#page-90-1)

**Type** EcucBooleanParamDef

c

c

c

**IndEnabled** d

**SleepIndEnabled** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-97-2"></span>**[ECUC\_CanNm\_00004] Definition of EcucBooleanParamDef CanNmUserDataEn-**

<span id="page-97-1"></span>**Pre-compile time** X All Variants

dependency: CanNmUserDataEnabled shall be set to FALSE, if all bytes of the NM PDU are used for NM System Bytes and for the PNC bit vector and no space is left for user data. Otherwise the parameter shall be set according the following formular:

**Link time** –

**Post-build time** –

<span id="page-97-3"></span>calculationFormula =Equal(NmUserDataEnabled).

<span id="page-97-4"></span>**[ECUC\_CanNm\_00003] Definition of EcucBooleanParamDef CanNmVersionInfo**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[SWS\_CanNm\_00202]** dThe container [CanNmChannelConfig](#page-100-0) specifies configuration parameter that shall be located in a data structure of type [CanNm\\_ConfigType](#page-57-13).c

**[SWS\_CanNm\_00203]** dRuntime configurable parameters listed below shall be con-

98 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

figurable for each network management cluster separately.c

**Description** Pre-processor switch for enabling version info API support.

**abled** d

c

c

**Api** d

**Parameter Name** CanNmUserDataEnabled **Parent Container** [CanNmGlobalConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** CanNmVersionInfoApi **Parent Container** [CanNmGlobalConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-97-0"></span>**10.2.3 [CanNmChannelConfig](#page-100-0)**

**Value Configuration Class**

**Description** Pre-processor switch for enabling user data support.

CanNmCarWakeUpRxEnabled: EcucBooleanParamDef defaultValue = false

CanNmCarWakeUpBitPosition: EcucIntegerParamDef

CanNmCarWakeUpBytePosition: EcucIntegerParamDef

max = 7 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+literal

+literal

+literal

+literal

+literal

+parameter

+literal

+parameter

+parameter

CANNM\_PDU\_OFF: EcucEnumerationLiteralDef

CanNmCarWakeUpFilterEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CANNM\_PDU\_BYTE\_0: EcucEnumerationLiteralDef

CANNM\_PDU\_OFF: EcucEnumerationLiteralDef

CANNM\_PDU\_BYTE\_1: EcucEnumerationLiteralDef

CANNM\_PDU\_BYTE\_0: EcucEnumerationLiteralDef CANNM\_PDU\_BYTE\_1: EcucEnumerationLiteralDef

CanNmChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> CanNmMsgCycleTime: EcucFloatParamDef

CanNmPduNidPosition: EcucEnumerationParamDef

CanNmPduCbvPosition: EcucEnumerationParamDef

CanNmBusLoadReductionActive: EcucBooleanParamDef

> CanNmTimeoutTime: EcucFloatParamDef

CanNmWaitBusSleepTime: EcucFloatParamDef

CanNmRepeatMessageTime: EcucFloatParamDef

CanNmRemoteSleepIndTime: EcucFloatParamDef

max = 65.535 min = 0.002

+parameter

+parameter

+parameter

min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

max = 65.535 min = 0

min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

> CanNmMsgCycleOffset: EcucFloatParamDef

**Figure 10.3: CanNm Channel Configuration [CanNmChannelConfig](#page-100-0) Overview (1)**

99 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

CanNmCarWakeUpFilterNodeId: EcucIntegerParamDef

max = 65.535 min = 0

max = 255 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

max = 65.535 min = 0.001

min = 0.0010 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

+reference

+parameter

CanNmTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

CanNmImmediateNmCycleTime: EcucFloatParamDef

CanNmRxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

> CanNmStayInPbsEnabled: EcucBooleanParamDef

CanNmSynchronizedPncShutdownEnabled: EcucBooleanParamDef

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

> defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

max = 255 min = 0

+parameter

+parameter

+parameter

+destination

CanNmNodeId: EcucIntegerParamDef

CanNmActiveWakeupBitEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

CanNmChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> CanNmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CanNmImmediateNmTransmissions: EcucIntegerParamDef

min = 0 max = 255

CanNmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanNmNodeDetectionEnabled: EcucBooleanParamDef

CanNmRepeatMsgIndEnabled: EcucBooleanParamDef

CanNmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

CanNmNodeIdEnabled: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

max = 65.535 min = 0.001

min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

+subContainer

+subContainer

+parameter

CanNmMsgReducedTime: EcucFloatParamDef

CanNmMsgTimeoutTime: EcucFloatParamDef

**Figure 10.4: CanNm Channel Configuration [CanNmChannelConfig](#page-100-0) Overview (2)**

100 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

CanNmDynamicPncToChannelMappingEnabled: EcucBooleanParamDef

+destination

+destination

VARIANT-LINK-TIME, VARIANT-POST-BUILD

CanNmTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

CanNmTxConfirmationPduId: EcucIntegerParamDef

+reference +destination

CanNmRxPduId: EcucIntegerParamDef

CanNmTxUserDataPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 CanNmTxUserDataPduId: EcucIntegerParamDef

> ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

CanNmRxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+reference

+parameter

+parameter

**Figure 10.5: CanNm Channel Configuration [CanNmChannelConfig](#page-100-0) Overview (3) –**

**[ECUC\_CanNm\_00017] Definition of EcucParamConfContainerDef CanNmChan-**

**Description** This container contains the channel specific configuration parameter of the CanNm.

**Link time** –

**Post-build time** –

[CanNmActiveWakeupBitEnabled](#page-102-0) 0..1 [\[ECUC\\_CanNm\\_00084\]](#page-102-2) [CanNmAllNmMessagesKeepAwake](#page-102-1) 0..1 [\[ECUC\\_CanNm\\_00068\]](#page-102-3) [CanNmBusLoadReductionActive](#page-103-1) 1 [\[ECUC\\_CanNm\\_00042\]](#page-103-2)

5

101 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**Parameter Name Multiplicity ECUC ID**

+reference

min = 0 max = 65535 withAuto = true symbolicNameValue = true

<span id="page-100-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE,

+destination

CanNmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CanNmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanNmUserDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+reference

**Container Name** CanNmChannelConfig **Parent Container** [CanNmGlobalConfig](#page-90-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

+subContainer

CanNmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

CanNmChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**nelConfig** d

AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

4

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[CanNmRxPdu](#page-117-2) 1..\* This container is used to configure the Rx PDU properties that

[CanNmUserDataTxPdu](#page-119-1) 0..1 This optional container is used to configure the UserNm PDU.

[CanNmTxPdu](#page-118-1) 0..1 This container contains the CanNmTxConfirmationPduId and the

102 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

is enabled.

CanNmTxPduRef.

are used for the CanNm Channel.

This container is only available if CanNmComUserDataSupport

[CanNmCarWakeUpBitPosition](#page-103-0) 0..1 [\[ECUC\\_CanNm\\_00075\]](#page-103-3) [CanNmCarWakeUpBytePosition](#page-104-0) 0..1 [\[ECUC\\_CanNm\\_00076\]](#page-104-2) [CanNmCarWakeUpFilterEnabled](#page-104-1) 0..1 [\[ECUC\\_CanNm\\_00077\]](#page-104-3) [CanNmCarWakeUpFilterNodeId](#page-105-1) 0..1 [\[ECUC\\_CanNm\\_00078\]](#page-105-2) [CanNmCarWakeUpRxEnabled](#page-105-0) 1 [\[ECUC\\_CanNm\\_00074\]](#page-105-3) [CanNmDynamicPncToChannelMappingEnabled](#page-106-0) 0..1 [\[ECUC\\_CanNm\\_00093\]](#page-106-2) [CanNmImmediateNmCycleTime](#page-106-1) 0..1 [\[ECUC\\_CanNm\\_00057\]](#page-106-3) [CanNmImmediateNmTransmissions](#page-107-0) 1 [\[ECUC\\_CanNm\\_00056\]](#page-107-2) [CanNmMsgCycleOffset](#page-107-1) 1 [\[ECUC\\_CanNm\\_00029\]](#page-107-3) [CanNmMsgCycleTime](#page-108-0) 1 [\[ECUC\\_CanNm\\_00028\]](#page-108-2) [CanNmMsgReducedTime](#page-108-1) 1 [\[ECUC\\_CanNm\\_00043\]](#page-108-3) [CanNmMsgTimeoutTime](#page-109-1) 0..1 [\[ECUC\\_CanNm\\_00030\]](#page-109-2) [CanNmNodeDetectionEnabled](#page-109-0) 1 [\[ECUC\\_CanNm\\_00088\]](#page-109-3) [CanNmNodeId](#page-110-0) 1 [\[ECUC\\_CanNm\\_00031\]](#page-110-2) [CanNmNodeIdEnabled](#page-110-1) 1 [\[ECUC\\_CanNm\\_00090\]](#page-110-3) [CanNmPduCbvPosition](#page-111-1) 1 [\[ECUC\\_CanNm\\_00026\]](#page-111-2) [CanNmPduNidPosition](#page-111-0) 1 [\[ECUC\\_CanNm\\_00025\]](#page-111-3) [CanNmPnEnabled](#page-112-0) 0..1 [\[ECUC\\_CanNm\\_00066\]](#page-112-2) [CanNmPnHandleMultipleNetworkRequests](#page-112-1) 0..1 [\[ECUC\\_CanNm\\_00073\]](#page-112-3) [CanNmRemoteSleepIndTime](#page-113-1) 0..1 [\[ECUC\\_CanNm\\_00023\]](#page-113-2) [CanNmRepeatMessageTime](#page-113-0) 1 [\[ECUC\\_CanNm\\_00022\]](#page-113-3) [CanNmRepeatMsgIndEnabled](#page-114-1) 1 [\[ECUC\\_CanNm\\_00089\]](#page-114-2) [CanNmStayInPbsEnabled](#page-114-0) 1 [\[ECUC\\_CanNm\\_00092\]](#page-114-3) [CanNmSynchronizedPncShutdownEnabled](#page-115-1) 0..1 [\[ECUC\\_CanNm\\_00097\]](#page-115-2) [CanNmTimeoutTime](#page-115-0) 1 [\[ECUC\\_CanNm\\_00020\]](#page-115-3) [CanNmWaitBusSleepTime](#page-116-0) 0..1 [\[ECUC\\_CanNm\\_00021\]](#page-116-2) [CanNmComMNetworkHandleRef](#page-116-1) 1 [\[ECUC\\_CanNm\\_00018\]](#page-116-3)

**Included Parameters**

**Included Containers**

c

<span id="page-102-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-102-2"></span>**[ECUC\_CanNm\_00084] Definition of EcucBooleanParamDef CanNmActive**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: This parameter is only valid if CanNmPassiveModeEnabled is False.

<span id="page-102-1"></span>false: Only NM PDUs with a PNI bit = true and containing a PN request for this ECU triggers the standard RX indication handling true: Every NM PDU triggers the standard

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Description** Enables/Disables the handling of the Active Wakeup Bit in the CanNm module.

**Post-build time** –

**Post-build time** –

<span id="page-102-3"></span>**[ECUC\_CanNm\_00068] Definition of EcucBooleanParamDef CanNmAllNmMes-**

**WakeupBitEnabled** d

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanNmAllNmMessagesKeepAwake

**Description** Specifies if CanNm drops irrelevant NM PDUs.

RX indication handling

**Post-build time** –

**Post-build time** –

5

103 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**sagesKeepAwake** d

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Parameter Name** CanNmActiveWakeupBitEnabled

**Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucBooleanParamDef

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

dependency: only valid if NmPnEiraCalcEnabled == true or NmPnEraCalcEnabled ==

4

<span id="page-103-2"></span>**[ECUC\_CanNm\_00042] Definition of EcucBooleanParamDef CanNmBusLoadRe-**

**Description** This parameter defines if bus load reduction for the respective NM channel is active or

**Post-build time** –

<span id="page-103-3"></span>**[ECUC\_CanNm\_00075] Definition of EcucIntegerParamDef CanNmCarWakeUp**

**Post-build time** –

**Post-build time** –

5

104 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-103-0"></span>Enabled == false

**Description** Specifies the Bit position of the CWU within the NM PDU.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: CanNmBusLoadReductionActive = false if CanNmBusLoadReduction

**Scope / Dependency** scope: local

c

c

**BitPosition** d

**ductionActive** d

true

**Parameter Name** CanNmBusLoadReductionActive

<span id="page-103-1"></span>not.

**Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucBooleanParamDef

**Parameter Name** CanNmCarWakeUpBitPosition **Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-104-0"></span>4

<span id="page-104-2"></span>**[ECUC\_CanNm\_00076] Definition of EcucIntegerParamDef CanNmCarWakeUp**

dependency: only available if CanNmCarWakeUpRxEnabled == TRUE

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

WakeupBytePosition >= number of enabled system bytes (CBV, NID)

dependency: only available if CanNmCarWakeUpRxEnabled == TRUE CanNmCar

<span id="page-104-1"></span>identifier CanNmCarWakeUpFilterNodeId is considered as CWU request. FALSE -

CWU filtering is not supported TRUE - CWU filtering is supported

**Link time** X VARIANT-LINK-TIME,

**Scope / Dependency** scope: local

**Parameter Name** CanNmCarWakeUpBytePosition

**Description** Specifies the Byte position of the CWU within the NM PDU.

**Post-build time** –

**Post-build time** –

<span id="page-104-3"></span>**[ECUC\_CanNm\_00077] Definition of EcucBooleanParamDef CanNmCarWakeUp**

**Description** If CWU filtering is supported, only the CWU bit within the NM PDU with source node

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

105 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanNmCarWakeUpFilterEnabled

**Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**FilterEnabled** d

c

c

**BytePosition** d

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

<span id="page-105-2"></span>**[ECUC\_CanNm\_00078] Definition of EcucIntegerParamDef CanNmCarWakeUp**

**Description** Source node identifier for CWU filtering. If CWU filtering is supported, only the CWU bit

considered as CWU request.

**Post-build time** –

**Post-build time** –

<span id="page-105-3"></span>**[ECUC\_CanNm\_00074] Definition of EcucBooleanParamDef CanNmCarWakeUp**

**Description** Enables or disables support of CarWakeUp bit evaluation in received NM PDUs.

<span id="page-105-0"></span>5

106 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: only available if CanNmCarWakeUpRxEnabled == TRUE

<span id="page-105-1"></span>within the NM PDU with source node identifier CanNmCarWakeUpFilterNodeId is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: only available if CanNmCarWakeUpFilterEnabled == TRUE

FALSE - CarWakeUp not supported TRUE - CarWakeUp supported

**Post-build time** –

**Post-build time** –

**Value Configuration Class**

**FilterNodeId** d

c

**Scope / Dependency** scope: local

**Parameter Name** CanNmCarWakeUpFilterNodeId

**Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**RxEnabled** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanNmCarWakeUpRxEnabled

**Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false

<span id="page-106-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

<span id="page-106-2"></span>**[ECUC\_CanNm\_00093] Definition of EcucBooleanParamDef CanNmDynamicPnc**

**Description** Channel-specific parameter to enable the dynamic PNC-to-channel-mapping feature.

PNC-to-channel-mapping is enabled

**Post-build time** –

<span id="page-106-3"></span>**[ECUC\_CanNm\_00057] Definition of EcucFloatParamDef CanNmImmediateNm**

**Description** Defines the immediate NM PDU cycle time in seconds which is used for CanNm

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-106-1"></span>ImmediateNmTransmissions NM PDU transmissions.

5

107 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**Link time** X VARIANT-LINK-TIME,

False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: Shall only be TRUE if CanNmDynamicPncToChannelMappingSupport is

**Post-build time** –

**Parameter Name** CanNmDynamicPncToChannelMappingEnabled

TRUE

**Parameter Name** CanNmImmediateNmCycleTime

**Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**ToChannelMappingEnabled** d

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucBooleanParamDef

**Value Configuration Class**

c

c

**CycleTime** d

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

<span id="page-107-2"></span>**[ECUC\_CanNm\_00056] Definition of EcucIntegerParamDef CanNmImmediateNm**

**Description** Defines the number of immediate NM PDUs which shall be transmitted. If the value is

is defined by CanNmImmediateNmCycleTime.

**Post-build time** –

<span id="page-107-3"></span>**[ECUC\_CanNm\_00029] Definition of EcucFloatParamDef CanNmMsgCycleOffset**

**Description** Time offset in the periodic transmission node. It determines the start delay of the transmission. Specified in seconds.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

108 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-107-1"></span>ImmediateNmTransmissions > 0

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: This parameter is only valid if CanNmImmediateNmTransmissions is

<span id="page-107-0"></span>zero no immediate NM PDUs are transmitted. The cycle time of immeditate NM PDUs

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: If CanNmImmediateRestartEnabled = true then CanNmImmediateNm Transmissions = 0 If CanNmPnHandleMultipleNetworkRequests == True" then "CanNm

**Post-build time** –

**Post-build time** –

greater one.

**Parameter Name** CanNmImmediateNmTransmissions

**Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Transmissions** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanNmMsgCycleOffset **Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

c

c

d

**Scope / Dependency** scope: local

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

<span id="page-108-2"></span>**[ECUC\_CanNm\_00028] Definition of EcucFloatParamDef CanNmMsgCycleTime**

the "periodic transmission mode without bus load reduction".

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: This parameter is only valid if CanNmPassiveModeEnabled is False.

**Description** Period of a NM PDU in seconds. It determines the periodic rate in the "periodic

**Post-build time** –

<span id="page-108-3"></span>**[ECUC\_CanNm\_00043] Definition of EcucFloatParamDef CanNmMsgReduced**

**Description** Node specific bus cycle time in the periodic transmission mode with bus load reduction.

**Post-build time** –

5

109 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-108-1"></span>Specified in seconds.

**Post-build time** –

CanNmPassiveModeEnabled is False.

**Scope / Dependency** scope: local

**Parameter Name** CanNmMsgCycleTime **Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parameter Name** CanNmMsgReducedTime **Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

**Value Configuration Class**

c

d

c

**Time** d

**Link time** X VARIANT-LINK-TIME,

dependency: Parameter value < CanNmMsgCycleTime This parameter is only valid if

<span id="page-108-0"></span>transmission mode with bus load reduction" and is the basis for transmit scheduling in

VARIANT-POST-BUILD

VARIANT-POST-BUILD

dependency: 0,5 \* CanNmMsgCycleTime <= CanNmMsgReducedTime < CanNmMsg CycleTime This parameter is only valid if CanNmBusLoadReductionEnabled == True and CanNmBusLoadReductionActive == True and CanNmPassiveModeEnabled ==

<span id="page-109-1"></span>NM-PDU is transmitted successfully within this Transmission Timeout Time and

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: CanNmMsgTimeoutTime < CanNmMsgCycleTime This parameter is only valid if CanNmPassiveModeEnabled and CanNmImmediateTxConfEnabled are set to

4

False Otherwise this parameter is notused.

<span id="page-109-2"></span>**[ECUC\_CanNm\_00030] Definition of EcucFloatParamDef CanNmMsgTimeout**

**Description** When using Partial Network and this timeout is defined then CanNm monitors that a

provides an error notification otherwise.

**Post-build time** –

**Post-build time** –

FALSE and CanNmPnEnabled is set to TRUE.

<span id="page-109-3"></span>**[ECUC\_CanNm\_00088] Definition of EcucBooleanParamDef CanNmNodeDetec-**

**Scope / Dependency** scope: local

**Parameter Name** CanNmMsgTimeoutTime **Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanNmNodeDetectionEnabled **Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucBooleanParamDef

**Description** Precompile time switch to enable the node detection feature.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-109-0"></span>5

110 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**tionEnabled** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

c

**Time** d

VARIANT-POST-BUILD

4

**Post-build time** –

<span id="page-110-2"></span>**[ECUC\_CanNm\_00031] Definition of EcucIntegerParamDef CanNmNodeId** d

**Scope / Dependency** scope: ECU

**Parameter Name** CanNmNodeId **Parent Container** [CanNmChannelConfig](#page-100-0) **Description** Node identifier of local node.

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanNmNodeIdEnabled **Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

c

c

c

**abled** d

**Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-110-3"></span>**[ECUC\_CanNm\_00090] Definition of EcucBooleanParamDef CanNmNodeIdEn-**

**Description** Pre-processor switch for enabling the source node identifier.

**Post-build time** –

<span id="page-110-1"></span>dependency: This parameter is only valid if CanNmNodeIdEnabled == True

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: calculationFormula = Equal(NmNodeIdEnabled)

111 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

VARIANT-POST-BUILD

<span id="page-110-0"></span>ModeEnabled == True then CanNmNodeDetection = False

dependency: Only valid if CanNmNodeIdEnabled is set to TRUE If CanNmPassive

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-111-1"></span>The value of the parameter represents the location of the Control Bit Vector in the NM PDU (CanNmPduByte0 means byte 0, CanNmPduByte1 means byte 1, CanNmPduOff

<span id="page-111-2"></span>**[ECUC\_CanNm\_00026] Definition of EcucEnumerationParamDef CanNmPduCbv**

means source node identifier is not part of the NM PDU)

ImplementationType: CanNm\_PduPositionType

**Post-build time** –

<span id="page-111-3"></span>**[ECUC\_CanNm\_00025] Definition of EcucEnumerationParamDef CanNmPduNid**

ImplementationType: CanNm\_PduPositionType

**Post-build time** –

5

112 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

CANNM\_PDU\_BYTE\_0 Byte 0 is used CANNM\_PDU\_BYTE\_1 Byte 1 is used

CANNM\_PDU\_OFF Node Identification is not used

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

CANNM\_PDU\_BYTE0

**Description** Defines the position of the source node identifier within the NM PDU.

CANNM\_PDU\_BYTE\_0 Byte 0 is used CANNM\_PDU\_BYTE\_1 Byte 1 is used

CANNM\_PDU\_OFF Control Bit Vector is not used

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: CanNmPduNidPosition; If CanNmNodeDetectionEnabled == true then CanNmPduCbvPosition != CANNM\_PDU\_OFF if(CanNmPduCbvPosition != CANNM\_ PDU\_OFF && CanNmPduNidPosition != CANNM\_PDU\_OFF) then CanNmPduCbv Position != CanNmPduNidPosition if(CanNmPduCbvPosition != CANNM\_PDU\_OFF && CanNmPduNidPosition == CANNM\_PDU\_OFF) then CanNmPduCbvPosition =

<span id="page-111-0"></span>The value of the parameter represents the location of the source node identifier in the NM PDU (CANNM\_PDU\_BYTE\_0 means byte 0, CANNM\_PDU\_BYTE\_1 means byte 1, CANNM\_PDU\_OFF means source node identifier is not part of the NM PDU)

**Description** Defines the position of the control bit vector within the NM PDU.

**Position** d

**Range**

c

**Position** d

**Range**

**Parameter Name** CanNmPduCbvPosition **Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** CanNmPduNidPosition **Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

dependency: CanNmPduCbvPosition; If CanNmNodeIdEnabled == true then CanNm PduNidPosition != CANNM\_PDU\_OFF if(CanNmPduNidPosition != CANNM\_PDU\_ OFF && CanNmPduCbvPosition != CANNM\_PDU\_OFF) then CanNmPduNidPosition != CanNmPduCbvPosition if(CanNmPduNidPosition != CANNM\_PDU\_OFF && CanNm PduCbvPosition == CANNM\_PDU\_OFF) then CanNmPduNidPosition = CANNM\_

<span id="page-112-0"></span>false: Partial networking Range not supported true: Partial networking supported

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-112-1"></span>VARIANT-POST-BUILD

dependency: only valid if CanNmGlobalPnSupport == true

<span id="page-112-3"></span>**[ECUC\_CanNm\_00073] Definition of EcucBooleanParamDef CanNmPnHandle**

**Description** Specifies if CanNm performs an additional transition from Network Mode to Repeat Message State (true) or not (false).

**Post-build time** –

5

113 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

4

<span id="page-112-2"></span>**[ECUC\_CanNm\_00066] Definition of EcucBooleanParamDef CanNmPnEnabled** d

PDU\_BYTE0

**Description** Enables or disables support of partial networking.

**Parameter Name** CanNmPnHandleMultipleNetworkRequests

**Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: ECU

**Parameter Name** CanNmPnEnabled **Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**MultipleNetworkRequests** d

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

dependency: only valid if CanNmGlobalPnSupport == true

<span id="page-113-2"></span>**[ECUC\_CanNm\_00023] Definition of EcucFloatParamDef CanNmRemoteSleep**

**Description** Timeout for Remote Sleep Indication. It defines the time in seconds how long it shall

**Post-build time** –

<span id="page-113-3"></span>**[ECUC\_CanNm\_00022] Definition of EcucFloatParamDef CanNmRepeatMessage**

**Description** Timeout for Repeat Message State. It defines the time in seconds how long the NM shall stay in the Repeat Message State.

**Post-build time** –

5

114 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-113-1"></span>take to recognize that all other nodes are ready to sleep.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-113-0"></span>SleepIndTime is only required if CanNmRemoteSleepIndEnabled = true

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: CanNmRemoteSleepIndTime >= CanNmMsgCycleTime CanNmRemote

**Post-build time** –

**Value Configuration Class**

c

c

**Time** d

**IndTime** d

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** CanNmRepeatMessageTime **Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Value Configuration Class**

**Parameter Name** CanNmRemoteSleepIndTime **Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-114-1"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

guaranteed and no node detection procedure is possible.

<span id="page-114-2"></span>**[ECUC\_CanNm\_00089] Definition of EcucBooleanParamDef CanNmRepeatMsg**

**Description** Enable/disable the notification that a RepeatMessageRequest bit has been received.

**Post-build time** –

NmDynamicPncToChannelMappingEnabled == TRUE.

<span id="page-114-3"></span>**[ECUC\_CanNm\_00092] Definition of EcucBooleanParamDef CanNmStayInPbs**

**Description** If this parameter is disabled Prepare Bus-Sleep Mode is left after CanNmWaitBusSleep

5

115 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

powered off or any restart reason applies.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: CanNmRepeatMsgIndEnabled = FALSE if CanNmPassiveModeEnabled == TRUE or (CanNmNodeDetectionEnabled == FALSE && CanNmDynamicPncTo ChannelMappingEnabled == FALSE). CanNmRepeatMsgIndEnabled = TRUE if Can

<span id="page-114-0"></span>Time. If this parameter is enabled Prepare Bus-Sleep Mode can only be left if ECU is

**Link time** X VARIANT-LINK-TIME,

dependency: CanNmRepeatMessageTime = n \* CanNmMsgCycleTime; CanNm RepeatMessageTime > CanNmImmediateNmTransmissions \* CanNmImmediateNm CycleTime Typically it should be equal to: n \* CanNmMsgCycleTime, where n denotes the number of NM PDUs that are normally sent in the Repeat Message State. The value of n decremented by one determines the amount of lost NM PDUs that can be tolerated by the node detection procedure. The value 0 denotes that no Repeat Message State is configured. It means that Repeat Message State is transient what implicates that it is left immediately after entrance and in result no start-up stability is

**Scope / Dependency** scope: local

**Parameter Name** CanNmRepeatMsgIndEnabled **Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucBooleanParamDef

**Parameter Name** CanNmStayInPbsEnabled **Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucBooleanParamDef

c

c

**Enabled** d

**IndEnabled** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

<span id="page-115-1"></span>4

<span id="page-115-2"></span>**[ECUC\_CanNm\_00097] Definition of EcucBooleanParamDef CanNmSynchro-**

**Description** Specifies if CanNm handle PN shutdown messages to support a synchronized PNC

FALSE: synchronized PNC shutdown is disabled TRUE: synchronized PNC shutdown is enabled

**Post-build time** –

**Post-build time** –

<span id="page-115-3"></span>**[ECUC\_CanNm\_00020] Definition of EcucFloatParamDef CanNmTimeoutTime** d

**Description** If NM is in Ready Sleep State it denotes the time in seconds how long after the last NM

5

116 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

== TRUE.

functionality is enabled and therefore ERA calculation is used.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: Only available if CanNmPnEnabled == TRUE and NmPnEraCalcEnabled

<span id="page-115-0"></span>PDU transmission or reception state transition into the Prepare Bus-Sleep Mode is initiated. If NM is in Repeat Message or Normal Operation state and no NM PDU can

be transmitted or received within this time, a run-time error is raised.

shutdown across a PN topology. This is only used for ECUs in the role of a top-level PNC coordinator or intermediate PNC coordinator. Thus, the PNC gateway

**Post-build time** –

**Scope / Dependency** scope: local

**nizedPncShutdownEnabled** d

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanNmTimeoutTime **Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucFloatParamDef **Range** [0.002 .. 65.535]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucBooleanParamDef

**Parameter Name** CanNmSynchronizedPncShutdownEnabled

c

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

<span id="page-116-2"></span>**[ECUC\_CanNm\_00021] Definition of EcucFloatParamDef CanNmWaitBusSleep**

**Description** Timeout for bus calm down phase. It denotes the time in seconds how long the NM

**Post-build time** –

<span id="page-116-3"></span>**[ECUC\_CanNm\_00018] Definition of EcucReferenceDef CanNmComMNetwork**

**Description** This reference points to the unique channel defined by the ComMChannel and

**Post-build time** –

117 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

shall be mandatory.

**Parameter Name** CanNmComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**Parent Container** [CanNmChannelConfig](#page-100-0)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Post-build time** –

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** CanNmWaitBusSleepTime **Parent Container** [CanNmChannelConfig](#page-100-0)

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

take place.

c

c

c

**HandleRef** d

**Time** d

**Link time** X VARIANT-LINK-TIME,

nodes in the cluster. It shall be greater than CanNmMsgCycleTime.

dependency: CanNmTimeoutTime > CanNmMsgCycleTime It shall be equal for all

<span id="page-116-0"></span>shall stay in the Prepare Bus-Sleep Mode before transition into Bus-Sleep Mode shall

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-116-1"></span>provides access to the unique channel index value in ComMChannelId.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: It shall be equal for all nodes in the cluster. It shall be long enough to make all Tx-buffer empty. In case CanNmStayInPbsEnabled is disabled this parameter

**[ECUC\_CanNm\_00038] Definition of EcucParamConfContainerDef CanNmRxPdu**

**Description** This container is used to configure the Rx PDU properties that are used for the CanNm

<span id="page-117-0"></span>**10.2.4 [CanNmRxPdu](#page-117-2)**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Container Name** CanNmRxPdu **Parent Container** [CanNmChannelConfig](#page-100-0)

**Parameter Name** CanNmRxPduId **Parent Container** [CanNmRxPdu](#page-117-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** CanNmRxPduRef **Parent Container** [CanNmRxPdu](#page-117-2)

**Type** Reference to Pdu

**Multiplicity** 1

<span id="page-117-2"></span>Channel.

**Parameter Name Multiplicity ECUC ID**

<span id="page-117-1"></span>this CanNm channel.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-117-5"></span>**[ECUC\_CanNm\_00039] Definition of EcucReferenceDef CanNmRxPduRef** d

<span id="page-117-4"></span>5

118 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**Description** Reference to the global PDU that is used by this CanNm channel.

[CanNmRxPduId](#page-117-1) 1 [\[ECUC\\_CanNm\\_00054\]](#page-117-3) [CanNmRxPduRef](#page-117-4) 1 [\[ECUC\\_CanNm\\_00039\]](#page-117-5)

<span id="page-117-3"></span>**[ECUC\_CanNm\_00054] Definition of EcucIntegerParamDef CanNmRxPduId** d

**Description** This parameter defines the Rx PDU ID of the CanIf L-PDU range that is associated with

**Pre-compile time** X All Variants

d

c

c

4

**[ECUC\_CanNm\_00036] Definition of EcucParamConfContainerDef CanNmTxPdu**

**Description** This container contains the CanNmTxConfirmationPduId and the CanNmTxPduRef.

<span id="page-118-3"></span>**[ECUC\_CanNm\_00048] Definition of EcucIntegerParamDef CanNmTxConfirma-**

**Description** Handle Id to be used by the Lower Layer to confirm the transmission of the CanNmTx

**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

<span id="page-118-2"></span>Pdu to the LowerLayer.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

119 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[CanNmTxConfirmationPduId](#page-118-2) 1 [\[ECUC\\_CanNm\\_00048\]](#page-118-3) [CanNmTxPduRef](#page-119-2) 1 [\[ECUC\\_CanNm\\_00037\]](#page-119-3)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-118-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** CanNmTxPdu **Parent Container** [CanNmChannelConfig](#page-100-0)

**Parameter Name** CanNmTxConfirmationPduId

**Parent Container** [CanNmTxPdu](#page-118-1)

**Range** 0 .. 65535

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

<span id="page-118-0"></span>**10.2.5 CanNmTxPdu**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**tionPduId** d

c

d

c

4

<span id="page-119-3"></span>**[ECUC\_CanNm\_00037] Definition of EcucReferenceDef CanNmTxPduRef** d

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-119-1"></span>**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_CanNm\_00045] Definition of EcucParamConfContainerDef CanNmUser**

**Description** This optional container is used to configure the UserNm PDU. This container is only available if CanNmComUserDataSupport is enabled.

120 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**Parameter Name Multiplicity ECUC ID**

[CanNmTxUserDataPduId](#page-120-1) 1 [\[ECUC\\_CanNm\\_00047\]](#page-120-2) [CanNmTxUserDataPduRef](#page-120-3) 1 [\[ECUC\\_CanNm\\_00046\]](#page-120-4)

<span id="page-119-2"></span>withAuto = true

**Description** The reference to the common PDU structure.

**Scope / Dependency** scope: ECU

**Parameter Name** CanNmTxPduRef **Parent Container** [CanNmTxPdu](#page-118-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-119-0"></span>**10.2.6 CanNmUserDataTxPdu**

**Container Name** CanNmUserDataTxPdu **Parent Container** [CanNmChannelConfig](#page-100-0)

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

c

c

**DataTxPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-120-2"></span>**[ECUC\_CanNm\_00047] Definition of EcucIntegerParamDef CanNmTxUserData**

<span id="page-120-1"></span>**Pre-compile time** X All Variants

**Description** This parameter defines the Handle ID of the NM User Data I-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Reference to the NM User Data I-PDU in the global PDU collection.

<span id="page-120-4"></span>**[ECUC\_CanNm\_00046] Definition of EcucReferenceDef CanNmTxUserDataPdu**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral [\[4\]](#page-10-5).

121 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-120-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

withAuto = true

**PduId** d

c

c

**Ref** d

**Parameter Name** CanNmTxUserDataPduId **Parent Container** [CanNmUserDataTxPdu](#page-119-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** CanNmTxUserDataPduRef **Parent Container** [CanNmUserDataTxPdu](#page-119-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-120-0"></span>**10.3 Published Information**

<span id="page-121-1"></span>**A.1 Example of periodic transmission mode with bus load reduc-**

Three nodes are connected to the bus and are in "normal operation" state. The nodes (Node 1 and Node 2) with the smallest [CanNmMsgReducedTime](#page-108-1) are sending alternating their Network Management PDUs. After a while node 1 goes into "ready sleep" state. Now node 2 and node 3 are sending alternating Network Management PDU. After a while also node 2 goes into "ready sleep" state. Since node 3 is the last node

**Figure A.1: Example for Bus Load Reduction**

Assume an example network of three nodes 1, 2, 3 (see also [Figure](#page-122-0) [A.2\)](#page-122-0). Nodes specific cycle offsets are equal respectively to t1 < t2 < t3 < T. NM cycle time is equal

Network Management PDUs sent on the bus within the Repeat Message State are presented in the [Figure](#page-123-0) [A.4,](#page-123-0) and within the Normal Operation / Ready Sleep State in

122 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[Figure](#page-123-1) [A.5.](#page-123-1) Each dot in [Figure](#page-123-1) [A.5](#page-123-1) denotes restart of the NM-Timeout Timer.

<span id="page-121-2"></span>**A.2 Example timing behavior for Network Management PDUs**

on the bus only node 3 is sending messages with [CanNmMsgCycleTime](#page-108-0).

<span id="page-121-0"></span>**A Examples**

**tion**

to T (see [Figure](#page-122-1) [A.3\)](#page-122-1).

<span id="page-122-0"></span>**Figure A.2: Example for 3 ECUs connected to a network**

<span id="page-122-1"></span>**Figure A.3: Example for NM Transmission Start of different ECUs**

123 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-123-0"></span>**Figure A.4: Example for NM Transmission Handling of multiple ECUs**

<span id="page-123-1"></span>**Figure A.5: Example for NM Timeout Handling**

124 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-124-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

**TOSAR Release R24-11**

<span id="page-124-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-124-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-124-4"></span>**B.1.3 Deleted Specification Items in R24-11**

**Number Heading**

[\[SWS\\_CanNm\\_-](#page-50-2)

[\[SWS\\_CanNm\\_-](#page-58-4)

[\[SWS\\_CanNm\\_-](#page-14-3)

[\[SWS\\_CanNm\\_-](#page-83-20)

[\[SWS\\_CanNm\\_-](#page-40-3)

[\[SWS\\_CanNm\\_-](#page-35-3)

[\[SWS\\_CanNm\\_-](#page-36-2)

[\[SWS\\_CanNm\\_-](#page-36-1)

[\[SWS\\_CanNm\\_-](#page-48-3)

[\[SWS\\_CanNm\\_-](#page-49-1)

[00064\]](#page-50-2)

[00253\]](#page-58-4)

[00312\]](#page-14-3)

[00325\]](#page-83-20)

[00328\]](#page-40-3)

[00335\]](#page-35-3)

[00512\]](#page-36-2)

[00514\]](#page-36-1)

[00517\]](#page-48-3)

[00519\]](#page-49-1)

none

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-124-1"></span>**B.1 Traceable item history of this document according to AU-**

Definition of optional interfaces requested by module CanNm

**Table B.1: Changed Specification Items in R24-11**

125 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-125-0"></span>**C Not applicable requirements**

CanNm has no interdepencies to SW Components.c

*Upstream requirements:* SRS\_BSW\_00170, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_- 00449, SRS\_BSW\_00454, SRS\_BSW\_00457 dThis specification item references requirements that are not applicable, because

*Upstream requirements:* SRS\_BSW\_00375, SRS\_BSW\_00424, SRS\_BSW\_00429, SRS\_BSW\_-

dThis specification item references requirements that are not applicable, because CanNm does not implement any interrupts, is not a driver or MCAL abstraction layer or

*Upstream requirements:* SRS\_BSW\_00488, SRS\_BSW\_00489, SRS\_BSW\_00490, SRS\_BSW\_- 00491, SRS\_BSW\_00492, SRS\_BSW\_00493 dThis specification item references requirements that are not applicable, because

dThis specification item references requirements that are not applicable, because BSW

dThis specification item references requirements that are not applicable, because

dThis specification item references requirements that are not applicable, because

126 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

00314, SRS\_BSW\_00479

00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_-

<span id="page-125-1"></span>**[SWS\_CanNm\_NA\_00000]**

**[SWS\_CanNm\_NA\_00001]**

has any direct access to OS.c

**[SWS\_CanNm\_NA\_00002]**

**[SWS\_CanNm\_NA\_00003]**

**[SWS\_CanNm\_NA\_00004]**

**[SWS\_CanNm\_NA\_00005]**

*Upstream requirements:* SRS\_BSW\_00426

*Upstream requirements:* SRS\_BSW\_00432

CanNm does not share any data with other BSW.c

CanNm does not propagate data through different layers.c

CanNm does not report any security events.c

*Upstream requirements:* SRS\_BSW\_00425, SRS\_BSW\_00427

module description template is not part of the CanNm SWS.c

*Upstream requirements:* SRS\_BSW\_00417, SRS\_BSW\_00386, SRS\_BSW\_00458, SRS\_BSW\_-

dThis specification item references requirements that are not applicable, because

*Upstream requirements:* SRS\_BSW\_00160, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_-

dThis specification item references requirements that are not applicable, because it is

dThis specification item references requirements that are not applicable, because

127 of 127 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

SRS\_BSW\_00472

RS\_Nm\_02567

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-18-6) SRS\_BSW\_00494

CanNm does not have any service functionality.c

no requirement against CanNm SWS or only against ECUC elements.c

00466, SRS\_BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_00471,

00341, SRS\_BSW\_00416, SRS\_BSW\_00312, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00343, SRS\_BSW\_00345, SRS\_BSW\_- 00351, SRS\_BSW\_00357, SRS\_BSW\_00377, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_- 00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00399, SRS\_BSW\_- 00401, SRS\_BSW\_00402, SRS\_BSW\_00406, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00448, SRS\_BSW\_00453, SRS\_- BSW\_00456, SRS\_BSW\_00462, SRS\_BSW\_00478, RS\_Nm\_00043, RS\_Nm\_00044, RS\_Nm\_00048, RS\_Nm\_00145, RS\_Nm\_00146, RS\_Nm\_00150, RS\_Nm\_00154, RS\_Nm\_02514, RS\_Nm\_02515, RS\_Nm\_02535, RS\_Nm\_02537, RS\_Nm\_02574, RS\_Nm\_00144, RS\_Nm\_00152, RS\_Nm\_02546, RS\_Nm\_02550, RS\_Nm\_02561, RS\_Nm\_02562, RS\_Nm\_02563, RS\_Nm\_02564, RS\_Nm\_02566,

**[SWS\_CanNm\_NA\_00007]**

<span id="page-126-0"></span>**[SWS\_CanNm\_NA\_00008]**

**[SWS\_CanNm\_NA\_00009]**

CanNm does not report any DEM errorsc