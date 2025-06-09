**Document Title** Specification of CAN Network

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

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

• Editorial changes

• Improved traceability

• Rework of Partial Networking

• Harmonizing error sections

• Clarification for CAN FD usage

• Extended Wait Bus Sleep Handling

Shutdown

published

channel

5

1 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

• Header File Cleanup

• Removed obsolete elements

• Fixed documentation structure

• Runtime Errors introduced

• Node Detection Configuration per

• Improvements and harmonization

• Fixes for Partial Networking and PNC

• Fixes for Partial Networking extensions

• Partial Networking extensions introduced

• Changed Document Status from Final to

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

• Coordinator Support improved

• Partial Network Handling corrected

• Start-up Handling from Prepare-Bus

handling corrected

Handling

• Editorial changes

documentation

Sleep clarified

• Partial Network Handling Improvements

• API Harmonizations

and dependencies

change

start

dependencies

parameters

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

5

2 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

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

• Support for Partial Networking

multiple connected gateways

• Support for Car Wakeup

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

Administration • Initial Release

3 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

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

4 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-14-0) 15

[7 Functional specification](#page-17-0) 18

5 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[7.1 Coordination algorithm](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2 Operational Modes](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.1 Network Mode](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.1.1 Repeat Message State](#page-19-0) . . . . . . . . . . . . . . . . . 20 [7.2.1.2 Normal Operation State](#page-20-0) . . . . . . . . . . . . . . . . 21 [7.2.1.3 Ready Sleep State](#page-21-0) . . . . . . . . . . . . . . . . . . . 22 [7.2.2 Prepare Bus-Sleep Mode](#page-21-1) . . . . . . . . . . . . . . . . . . . . 22 [7.2.3 Bus-Sleep Mode](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3 Network states](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.4 Initialization](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.5 Execution](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.5.1 Processor architecture](#page-25-1) . . . . . . . . . . . . . . . . . . . . . 26 [7.5.2 Timing parameters](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.6 Network Management PDU Structure](#page-25-3) . . . . . . . . . . . . . . . . . . . 26 [7.7 Communication Scheduling](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.7.1 Transmission](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.7.2 Reception](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.8 Bus Load Reduction Mechanism](#page-31-0) . . . . . . . . . . . . . . . . . . . . . 32 [7.9 Additional features](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.9.1 Detection of Remote Sleep Indication](#page-32-1) . . . . . . . . . . . . . 33 [7.9.2 User Data](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.9.2.1 COM User Data](#page-33-0) . . . . . . . . . . . . . . . . . . . . . 34 [7.9.3 Passive Mode](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.9.4 Network Management PDU Rx Indication](#page-34-1) . . . . . . . . . . . 35

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 File Structure](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.1 Code File Structure](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.2 Header File Structure](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 Protocol layer dependencies](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

[7.9.5 State change notification](#page-34-2) . . . . . . . . . . . . . . . . . . . . 35 [7.9.6 Communication Control](#page-34-3) . . . . . . . . . . . . . . . . . . . . . 35 [7.9.7 Coordinator Synchronization Support](#page-35-0) . . . . . . . . . . . . . 36 [7.10 Car Wakeup](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.10.1 Rx Path](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.10.2 Tx Path](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.11 Partial Networking](#page-36-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.11.1 Rx Handling of NM PDUs](#page-37-0) . . . . . . . . . . . . . . . . . . . . 38 [7.11.2 Tx Handling of NM PDUs](#page-39-0) . . . . . . . . . . . . . . . . . . . . 40 [7.11.3 Handling of Internal Requested Partial Network Clusters](#page-40-0) . . 41

[7.11.4 Spontaneous Transmission of NM PDUs via](#page-40-1) CanNm\_Net-

[7.12 Transmission Error Handling](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.13 Functional requirements on CanNm API](#page-42-0) . . . . . . . . . . . . . . . . . 43 [7.14 Error Classification](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.14.1 Development Errors](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . . 43 [7.14.2 Runtime Errors](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.14.3 Transient Faults](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.14.4 Production Errors](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.14.5 Extended Production Errors](#page-43-3) . . . . . . . . . . . . . . . . . . . 44 [7.15 Scheduling of the main function](#page-43-4) . . . . . . . . . . . . . . . . . . . . . . 44 [7.16 Application notes](#page-43-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.16.1 Wakeup notification](#page-43-6) . . . . . . . . . . . . . . . . . . . . . . . 44 [7.16.2 Coordination of coupled networks](#page-44-0) . . . . . . . . . . . . . . . 45 [7.17 Summary of CanNm Timing Requirements](#page-44-1) . . . . . . . . . . . . . . . . 45 [7.18 UML State chart diagram](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 45

[8 API specification](#page-46-0) 47

[8.1 Imported types](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.2 Type definitions](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 8.2.1 [CanNm\\_ConfigType](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . 48

[8.3 Function definitions](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 8.3.1 [CanNm\\_Init](#page-47-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 8.3.2 [CanNm\\_DeInit](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . 49 8.3.3 [CanNm\\_PassiveStartUp](#page-49-0) . . . . . . . . . . . . . . . . . . . 50 8.3.4 [CanNm\\_NetworkRequest](#page-49-1) . . . . . . . . . . . . . . . . . . . 50 8.3.5 [CanNm\\_NetworkRelease](#page-50-0) . . . . . . . . . . . . . . . . . . . 51 8.3.6 [CanNm\\_DisableCommunication](#page-50-1) . . . . . . . . . . . . . . 51 8.3.7 [CanNm\\_EnableCommunication](#page-51-0) . . . . . . . . . . . . . . . 52 8.3.8 [CanNm\\_SetUserData](#page-52-0) . . . . . . . . . . . . . . . . . . . . . 53 8.3.9 [CanNm\\_GetUserData](#page-53-0) . . . . . . . . . . . . . . . . . . . . . 54 8.3.10 [CanNm\\_Transmit](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . 54 8.3.11 [CanNm\\_GetNodeIdentifier](#page-54-0) . . . . . . . . . . . . . . . . . 55 8.3.12 [CanNm\\_GetLocalNodeIdentifier](#page-55-0) . . . . . . . . . . . . . 56 8.3.13 [CanNm\\_RepeatMessageRequest](#page-55-1) . . . . . . . . . . . . . . 56 8.3.14 [CanNm\\_GetPduData](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . 57

6 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[workRequest](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 41

8.3.15 [CanNm\\_GetState](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . 58 8.3.16 [CanNm\\_GetVersionInfo](#page-57-1) . . . . . . . . . . . . . . . . . . . 58 8.3.17 [CanNm\\_RequestBusSynchronization](#page-58-0) . . . . . . . . . . 59 8.3.18 [CanNm\\_CheckRemoteSleepIndication](#page-59-0) . . . . . . . . . . 60 8.3.19 [CanNm\\_SetSleepReadyBit](#page-59-1) . . . . . . . . . . . . . . . . . 60 8.3.20 [CanNm\\_PnLearningRequest](#page-60-0) . . . . . . . . . . . . . . . . . 61 8.3.21 [CanNm\\_ActivateTxPnShutdownMsg](#page-61-0) . . . . . . . . . . . . 62 8.3.22 [CanNm\\_DeactivateTxPnShutdownMsg](#page-61-1) . . . . . . . . . . 62

[8.4 Callback notifications](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 8.4.1 [CanNm\\_TxConfirmation](#page-62-1) . . . . . . . . . . . . . . . . . . . 63 8.4.2 [CanNm\\_RxIndication](#page-63-0) . . . . . . . . . . . . . . . . . . . . 64 8.4.3 [CanNm\\_ConfirmPnAvailability](#page-64-0) . . . . . . . . . . . . . 65 8.4.4 [CanNm\\_TriggerTransmit](#page-64-1) . . . . . . . . . . . . . . . . . . 65

[8.5 Scheduled functions](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 8.5.1 [CanNm\\_MainFunction](#page-65-1) . . . . . . . . . . . . . . . . . . . . 66

[8.6 Expected interfaces](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [8.6.1 Mandatory interfaces](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . 67 [8.6.2 Optional interfaces](#page-66-2) . . . . . . . . . . . . . . . . . . . . . . . . 67 [8.6.3 Configurable interfaces](#page-68-0) . . . . . . . . . . . . . . . . . . . . . 69 [8.6.4 Job End Notification](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . 69 [8.7 Service Interfaces](#page-68-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69

[9 Sequence diagrams](#page-69-0) 70

[10 Configuration specification](#page-71-0) 72

[A Examples](#page-98-0) 99

[B Not applicable requirements](#page-101-0) 102

7 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[A.1 Example of periodic transmission mode with bus load reduction](#page-98-1) . . . . 99 [A.2 Example timing behavior for Network Management PDUs](#page-98-2) . . . . . . . 99

[10.1 How to read this chapter](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [10.2 Containers and configuration parameters](#page-71-2) . . . . . . . . . . . . . . . . . 72 10.2.1 [CanNm](#page-71-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 10.2.2 [CanNmGlobalConfig](#page-73-0) . . . . . . . . . . . . . . . . . . . . . 74 10.2.3 [CanNmChannelConfig](#page-79-0) . . . . . . . . . . . . . . . . . . . . 80 10.2.4 [CanNmRxPdu](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [10.2.5 CanNmTxPdu](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [10.2.6 CanNmUserDataTxPdu](#page-97-0) . . . . . . . . . . . . . . . . . . . . . 98 [10.3 Published Information](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 98

[9.1 CanNm Transmission](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [9.2 CanNm Reception](#page-69-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [9.3 Nm Coordination](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71

(for limitations refer to [section](#page-11-1) [4.1\)](#page-11-1). Its main purpose

<span id="page-7-0"></span>**1 Introduction and functional overview**

can only be used on CAN [1](#page-7-1)

Management Interface].

network.

This document describes the concept, core functionality, configurable features, interfaces and configuration issues of the AUTOSAR CAN Network Management (CanNm).

The AUTOSAR CAN Network Management is a hardware independent protocol that

is to coordinate the transition between normal operation and bus-sleep mode of the

In addition to the core functionality configurable features are provided e.g. to implement a service to detect all present nodes or to detect if all other nodes are ready to sleep.

The CAN Network Management (CanNm) function provides an adaptation between Network Management Interface (Nm) and CAN Interface (CanIf) module. For a general understanding of the AUTOSAR Network Management functionality please refer to [\[1,](#page-9-3) Specification of the AUTOSAR Network Management Protocol] and [\[2,](#page-9-4) SWS Network

<span id="page-7-1"></span><sup>1</sup>This includes all in AUTOSAR specified CAN protocols like CAN 2.0, CAN FD or TT CAN.

8 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

transmission has been disabled by the service

only one top-level coordinator is supported.

Control Bit Vector of a received Network Management PDU.

which are actively coordinated on all assigned channels. This ECU has the PNC gateway functionality enabled. The top-level PNC coordinator triggers for those PNCs a synchronized PNC shutdown, if no other ECU in the network requests them and if the synchronized PNC shutdown is enabled. Note: For different PNCs it is possible to have different top-level PNC coordinators. But for the same PNC

PNCs which are passively coordinated on at least one channel. This ECU has the PNC gateway functionality enabled. The intermediate PNC coordinator forwards a synchronized PNC shutdown to active coordinated channels

coordinator at all in the network. It processes PN shutdown

messages to indicate a synchronized PNC shutdown across the PN topology. A PN shutdown message is as NM message which has PNSR bit in the control bit vector and all PNCs which are indicated for a synchronized shutdown set

confirmed by the bus and no timeout handling is required. This mechanism can be used on bus systems where the bus traffic is designed in a way that every transmit will always be

for PNCs which are passively coordinated, if the synchronized PNC shutdown is enabled.

message as usual NM messages.

[CanNm\\_DisableCommunication](#page-50-2).

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

ule that are not included in the [\[3,](#page-9-5) AUTOSAR glossary].

CBV Control Bit Vector CWU Car Wakeup

ERA External Request Array

NM Network Management PNC Partial Network Cluster PNI Partial Network Information PNL Partial Network Learning SNI Source Node Identifier

Term Description:

CanIf Abbreviation for the CAN Interface

EIRA External and Internal Request Array

CanNm Abbreviation for CAN Network Management

PDU transmission ability is disabled This means that the Network Management PDU

Repeat Message Request Bit Indication [CanNm\\_RxIndication](#page-63-1) finds the RptMsgRequest set in the

Top-level PNC coordinator An ECU acts as top-level PNC coordinator for those PNCs

Intermediate PNC coordinator An ECU acts as intermediate PNC coordinator for those

PNC leaf node A PNC leaf node is an ECU that acts not as a PNC

PN shutdown message A top-level PNC coordinator transmit PN shutdown

Immediate Transmission Confirmation Every NM PDU transmission request is directly seen as

9 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

to '1'.

sent on the bus.

Acronym/abbreviation: Description:

The glossary below includes acronyms and abbreviations relevant to the CanNm mod-

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-9-7"></span>[5] Specification of CAN Interface

<span id="page-9-11"></span>[9] System Template

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_CANInterface

AUTOSAR\_CP\_SRS\_BSWGeneral

<span id="page-9-5"></span>[3] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-3"></span>[1] Specification of the AUTOSAR Network Management Protocol

AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

AUTOSAR\_CP\_SWS\_NetworkManagementInterface

<span id="page-9-4"></span>[2] Specification of Network Management Interface

<span id="page-9-6"></span>[4] General Specification of Basic Software Modules

<span id="page-9-8"></span>[6] General Requirements on Basic Software Modules

<span id="page-9-9"></span>[7] Requirements on AUTOSAR Network Management

AUTOSAR\_FO\_RS\_NetworkManagement

<span id="page-9-10"></span>[8] Specification of Communication Manager AUTOSAR\_CP\_SWS\_COMManager

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_TPS\_ECUConfiguration

AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-9-15"></span>[13] Specification of Communication Stack Types

AUTOSAR\_CP\_SWS\_StandardTypes

AUTOSAR\_CP\_EXP\_ModeManagementGuide

AUTOSAR\_CP\_SWS\_CommunicationStackTypes

General], which is also valid for CAN Network Management.

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-9-6) SWS BSW

10 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-9-12"></span>[10] Specification of ECU Configuration

<span id="page-9-14"></span>[12] Specification of CAN State Manager

<span id="page-9-16"></span>[14] Specification of Standard Types

<span id="page-9-2"></span>**3.2 Related specification**

<span id="page-9-13"></span>[11] Guide to Mode Management

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

quired specification for CAN Network Management.

<span id="page-11-0"></span>**4 Constraints and assumptions**

3. CanNm is only applicable for CAN [1](#page-11-3) systems.

ECU that contains at least one CanNm cluster.

<span id="page-11-2"></span>**4.2 Applicability to car domains**

above.

1. One channel of CanNm is associated with only one network management cluster in one network. One network management cluster can have only one channel of

2. One channel of CanNm is associated with only one network within the same ECU.

The [Figure](#page-11-4) [4.1](#page-11-4) presents an AUTOSAR Network Management stack within an example

«module» :CanNm

<span id="page-11-4"></span>«module» :CanIf

**Figure 4.1: AUTOSAR NM Stack on CAN**

The CanNm module can be applied to any car domain under limitations provided

<span id="page-11-3"></span><sup>1</sup>This includes all in AUTOSAR specified CAN protocols like CAN 2.0, CAN FD or TT CAN.

12 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

«module» :Nm

<span id="page-11-1"></span>**4.1 Limitations**

CanNm in one node.

«derived\_generic\_interface» PduR\_CanNmRxIndication

«optional»

<span id="page-12-0"></span>**5 Dependencies to other modules**

CanNm\_Transmit «derived\_generic\_interface»

PduR\_CanNmTriggerTransmit

«optional»

CanIf\_Transmit

<span id="page-12-1"></span>**5.1 File Structure**

<span id="page-12-2"></span>**5.1.1 Code File Structure**

<span id="page-12-3"></span>**5.1.2 Header File Structure**

Tracer.c*[\(SRS\\_BSW\\_00301\)](#page-16-2)*

*[BSW\\_00301\)](#page-16-2)*

management types.c*[\(SRS\\_BSW\\_00301\)](#page-16-2)*

«realize»

«derived\_generic\_interface»

CAN Network Management (CanNm) mainly uses services of CAN Interface (CanIf [\[5\]](#page-9-7))

«derived\_generic\_interface» PduR\_CanNmTxConfirmation

> «module» CanNm

**Figure 5.1: Dependencies to other modules**

«derived\_generic\_interface» CanNm\_Types Nm\_PrepareBusSleepMode Nm\_CarWakeUpIndication

«optional»

«realize» «mandatory» «optional»

and provides services to the Network Management Interface (Nm [\[2\]](#page-9-4)).

Nm\_NetworkStartIndication CanNm Nm\_Types

«optional» «realize» «mandatory» «mandatory»

Please refer to the chapter 5.1.6 Code file structure in SWS\_BSWGeneral [\[4\]](#page-9-6).

Please refer to the chapter 5.1.7 Header file structure in SWS\_BSWGeneral [\[4\]](#page-9-6).

Note: The following header files are indirectly included by ComStack\_Types.h

<span id="page-12-5"></span>**[SWS\_CanNm\_00308]** dDet.h shall be included for interfacing the Default Error

<span id="page-12-6"></span>**[SWS\_CanNm\_00309]** dNmStack\_Types.h shall be included for common network

<span id="page-12-7"></span>**[SWS\_CanNm\_00312]** dCanIf.h shall be included for interfacing the CanIf.c*[\(SRS\\_-](#page-16-2)*

13 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-12-4"></span>**[SWS\_CanNm\_00305]** dComStack\_Types.h shall be included.

• Std\_Types.h (for AUTOSAR standard types )

• Platform\_Types.h (for platform specific types)

c*[\(SRS\\_BSW\\_00348,](#page-16-0) [SRS\\_BSW\\_00353,](#page-16-1) [SRS\\_BSW\\_00301\)](#page-16-2)*

AUTOSAR CP R23-11

Det\_ReportError

«optional»

<span id="page-13-1"></span>**[SWS\_CanNm\_00326]** dPduR\_CanNm.h shall be included if COM user data support

The CAN Network Management is based on the protocol mentioned in [\[1,](#page-9-3) Specification

14 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

is enabled.c*[\(SRS\\_BSW\\_00301\)](#page-16-2)*

<span id="page-13-0"></span>**5.2 Protocol layer dependencies**

of the AUTOSAR Network Management Protocol].

[\[SWS\\_CanNm\\_00104\]](#page-24-2) [\[SWS\\_CanNm\\_00105\]](#page-24-3)

[\[SWS\\_CanNm\\_00103\]](#page-19-1) [\[SWS\\_CanNm\\_00104\]](#page-24-2) [\[SWS\\_CanNm\\_00105\]](#page-24-3) [\[SWS\\_CanNm\\_00106\]](#page-19-2) [\[SWS\\_CanNm\\_00110\]](#page-21-2) [\[SWS\\_CanNm\\_00118\]](#page-20-1)

[\[SWS\\_CanNm\\_00097\]](#page-18-2) [\[SWS\\_CanNm\\_00114\]](#page-21-3) [\[SWS\\_CanNm\\_00126\]](#page-23-1) [\[SWS\\_CanNm\\_00166\]](#page-34-4)

[\[SWS\\_CanNm\\_00150\]](#page-32-3) [\[SWS\\_CanNm\\_00153\]](#page-59-2)

[\[SWS\\_CanNm\\_00064\]](#page-41-1) [\[SWS\\_CanNm\\_00065\]](#page-41-2) [\[SWS\\_CanNm\\_00066\]](#page-41-3) [\[SWS\\_CanNm\\_00193\]](#page-19-3) [\[SWS\\_CanNm\\_00194\]](#page-20-2) [\[SWS\\_CanNm\\_00446\]](#page-41-4)

[\[SWS\\_CanNm\\_00052\]](#page-31-1) [\[SWS\\_CanNm\\_00069\]](#page-31-2) [\[SWS\\_CanNm\\_00071\]](#page-28-0) [\[SWS\\_CanNm\\_00156\]](#page-31-3)

[\[SWS\\_CanNm\\_00099\]](#page-18-3) [\[SWS\\_CanNm\\_00124\]](#page-22-1)

[\[SWS\\_CanNm\\_00014\]](#page-42-3) [\[SWS\\_CanNm\\_00111\]](#page-21-5) [\[SWS\\_CanNm\\_00112\]](#page-21-6) [\[SWS\\_CanNm\\_00113\]](#page-21-7) [\[SWS\\_CanNm\\_00119\]](#page-20-3) [\[SWS\\_CanNm\\_00120\]](#page-20-4)

[\[SWS\\_CanNm\\_00013\]](#page-27-2) [\[SWS\\_CanNm\\_00159\]](#page-33-1) [\[SWS\\_CanNm\\_00328\]](#page-33-2) [\[SWS\\_CanNm\\_00351\]](#page-65-2)

[\[SWS\\_CanNm\\_00129\]](#page-23-0)

[\[SWS\\_CanNm\\_00091\]](#page-18-1)

[\[SWS\\_CanNm\\_00088\]](#page-21-4)

[\[SWS\\_CanNm\\_00157\]](#page-31-4)

[\[SWS\\_CanNm\\_00088\]](#page-21-4)

[\[SWS\\_CanNm\\_00127\]](#page-23-2)

[\[SWS\\_CanNm\\_00121\]](#page-20-5)

[\[SWS\\_CanNm\\_00510\]](#page-65-3)

[\[SWS\\_CanNm\\_00160\]](#page-33-3)

[\[SWS\\_CanNm\\_00074\]](#page-26-0)

[\[SWS\\_CanNm\\_00132\]](#page-54-1)

[\[SWS\\_CanNm\\_00133\]](#page-55-2)

The following tables reference the requirements specified in [\[6\]](#page-9-8), and [\[7\]](#page-9-9), and links to the fulfillment of these. Requirements that are not fulfilled by this document are linked

<span id="page-14-0"></span>**6 Requirements Tracing**

<span id="page-14-10"></span>**[RS\_Nm\_00045]** Nm shall provide services to

<span id="page-14-9"></span>**[RS\_Nm\_00046]** It shall be possible to trigger the

Time

<span id="page-14-1"></span>**[RS\_Nm\_00050]** The Nm shall provide the current state of Nm

<span id="page-14-5"></span>**[RS\_Nm\_00047]** Nm shall provide a service to request

<span id="page-14-2"></span>**[RS\_Nm\_00051]** Nm shall inform application when Nm

<span id="page-14-14"></span>**[RS\_Nm\_00052]** The Nm interface shall signal to the

<span id="page-14-7"></span>**[RS\_Nm\_00054]** There shall be a deterministic time

<span id="page-14-4"></span>**[RS\_Nm\_00137]** Nm shall perform communication

<span id="page-14-13"></span>**[RS\_Nm\_00142]** Nm shall provide a mechanism to

<span id="page-14-8"></span>**[RS\_Nm\_00149]** The timing of Nm shall be

to [\[SWS\\_CanNm\\_NA\\_00000\]](#page-101-1) to [\[SWS\\_CanNm\\_NA\\_00008\]](#page-101-2).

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

15 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

detect present nodes

**Requirement Description Satisfied by**

to cancel this request.

state changes occur.

ready to sleep.

bus is switched off.

limit its bus load.

configurable.

<span id="page-14-3"></span>**[RS\_Nm\_00151]** The Network Management algorithm

<span id="page-14-12"></span>**[RS\_Nm\_02503]** The Nm API shall optionally give the

<span id="page-14-15"></span>**[RS\_Nm\_02504]** The Nm API shall optionally give the

<span id="page-14-11"></span>**[RS\_Nm\_02505]** The Nm shall optionally set the local

<span id="page-14-16"></span>**[RS\_Nm\_02506]** The Nm API shall give the possibility

<span id="page-14-17"></span>**[RS\_Nm\_02508]** Every node shall have a node

the sender

<span id="page-14-6"></span>**[RS\_Nm\_00153]** The Network Management shall

[\[SWS\\_CanNm\\_00151\]](#page-32-4) [\[SWS\\_CanNm\\_00152\]](#page-32-5)

[\[SWS\\_CanNm\\_00170\]](#page-34-6) [\[SWS\\_CanNm\\_00173\]](#page-34-7) [\[SWS\\_CanNm\\_00176\]](#page-51-1) [\[SWS\\_CanNm\\_00178\]](#page-35-1)

[\[SWS\\_CanNm\\_00104\]](#page-24-2) [\[SWS\\_CanNm\\_00105\]](#page-24-3)

[\[SWS\\_CanNm\\_00130\]](#page-58-1) [\[SWS\\_CanNm\\_00187\]](#page-58-2) [\[SWS\\_CanNm\\_00226\]](#page-58-3) [\[SWS\\_CanNm\\_00280\]](#page-58-4)

[\[SWS\\_CanNm\\_00409\]](#page-37-1) [\[SWS\\_CanNm\\_00410\]](#page-37-2) [\[SWS\\_CanNm\\_00411\]](#page-37-3) [\[SWS\\_CanNm\\_00413\]](#page-39-1) [\[SWS\\_CanNm\\_00414\]](#page-39-2) [\[SWS\\_CanNm\\_00444\]](#page-40-2) [\[SWS\\_CanNm\\_00502\]](#page-37-4) [\[SWS\\_CanNm\\_00503\]](#page-37-5) [\[SWS\\_CanNm\\_00511\]](#page-25-4) [\[SWS\\_CanNm\\_00518\]](#page-39-3)

[\[SWS\\_CanNm\\_00413\]](#page-39-1) [\[SWS\\_CanNm\\_00414\]](#page-39-2) [\[SWS\\_CanNm\\_00511\]](#page-25-4) [\[SWS\\_CanNm\\_00518\]](#page-39-3)

[\[SWS\\_CanNm\\_00333\]](#page-54-2) [\[SWS\\_CanNm\\_00410\]](#page-37-2) [\[SWS\\_CanNm\\_00411\]](#page-37-3) [\[SWS\\_CanNm\\_00502\]](#page-37-4)

[\[SWS\\_CanNm\\_00074\]](#page-26-0) [\[SWS\\_CanNm\\_00075\]](#page-26-1)

[\[SWS\\_CanNm\\_00380\]](#page-19-4) [\[SWS\\_CanNm\\_00381\]](#page-19-5)

[\[SWS\\_CanNm\\_00503\]](#page-37-5)

[\[SWS\\_CanNm\\_00444\]](#page-40-2)

[\[SWS\\_CanNm\\_00128\]](#page-23-3)

[\[SWS\\_CanNm\\_00519\]](#page-40-3)

[\[SWS\\_CanNm\\_00501\]](#page-26-2)

[\[SWS\\_CanNm\\_00521\]](#page-61-2)

[\[SWS\\_CanNm\\_00461\]](#page-38-0)

[\[SWS\\_CanNm\\_00519\]](#page-40-3)

[\[SWS\\_CanNm\\_00153\]](#page-59-2)

[\[SWS\\_CanNm\\_00161\]](#page-34-5)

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

16 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

Networking on CAN

Information) bit.

Nm messages.

enables upper layers to control the

<span id="page-15-6"></span>**[RS\_Nm\_02509]** The Nm interface shall signal to the

<span id="page-15-7"></span>**[RS\_Nm\_02511]** It shall be possible to configure the

<span id="page-15-8"></span>**[RS\_Nm\_02512]** The Nm shall give the possibility to

<span id="page-15-2"></span>**[RS\_Nm\_02513]** Nm shall provide functionality which

<span id="page-15-14"></span>**[RS\_Nm\_02516]** All AUTOSAR Nm instances shall

<span id="page-15-3"></span>**[RS\_Nm\_02517]** CanNm shall support Partial

<span id="page-15-4"></span>**[RS\_Nm\_02519]** The Nm Control Bit Vector shall

<span id="page-15-9"></span>**[RS\_Nm\_02527]** Nm shall implement a filter algorithm

<span id="page-15-13"></span>**[RS\_Nm\_02528]** Nm shall provide a service which

<span id="page-15-1"></span>**[RS\_Nm\_02536]** Nm shall provide functionality to

<span id="page-15-11"></span>**[RS\_Nm\_02540]** The Nm Control Bit Vector shall

network.

<span id="page-15-5"></span>**[RS\_Nm\_02541]** Nm shall define a common layout of Nm messages.

<span id="page-15-15"></span>**[RS\_Nm\_02542]** The <Bus>Nm of the top-level PNC

<span id="page-15-10"></span>**[RS\_Nm\_02544]** Nm shall forward the indication of a

<span id="page-15-0"></span>**[RS\_Nm\_02547]** <Bus>Nm shall be able to propagate

<span id="page-15-12"></span>**[RS\_Nm\_02548]** <Bus>Nm shall be able to propagate

(optional)

PNC is released

sleep mode.

[\[SWS\\_CanNm\\_00111\]](#page-21-5) [\[SWS\\_CanNm\\_00112\]](#page-21-6) [\[SWS\\_CanNm\\_00113\]](#page-21-7) [\[SWS\\_CanNm\\_00119\]](#page-20-3) [\[SWS\\_CanNm\\_00120\]](#page-20-4) [\[SWS\\_CanNm\\_00121\]](#page-20-5)

[\[SWS\\_CanNm\\_00515\]](#page-39-4) [\[SWS\\_CanNm\\_00516\]](#page-39-5)

[\[SWS\\_CanNm\\_00513\]](#page-29-0) [\[SWS\\_CanNm\\_00519\]](#page-40-3) [\[SWS\\_CanNm\\_00520\]](#page-61-3) [\[SWS\\_CanNm\\_00521\]](#page-61-2) [\[SWS\\_CanNm\\_00522\]](#page-62-2) [\[SWS\\_CanNm\\_00523\]](#page-62-3) [\[SWS\\_CanNm\\_91005\]](#page-61-4) [\[SWS\\_CanNm\\_91006\]](#page-61-5)

[\[SWS\\_CanNm\\_00305\]](#page-12-4) [\[SWS\\_CanNm\\_00308\]](#page-12-5) [\[SWS\\_CanNm\\_00309\]](#page-12-6) [\[SWS\\_CanNm\\_00312\]](#page-12-7)

[\[SWS\\_CanNm\\_00192\]](#page-46-3) [\[SWS\\_CanNm\\_00195\]](#page-46-4) [\[SWS\\_CanNm\\_00352\]](#page-48-2) [\[SWS\\_CanNm\\_00507\]](#page-46-5)

[\[SWS\\_CanNm\\_00035\]](#page-30-2) [\[SWS\\_CanNm\\_00091\]](#page-18-1) [\[SWS\\_CanNm\\_00132\]](#page-54-1) [\[SWS\\_CanNm\\_00133\]](#page-55-2) [\[SWS\\_CanNm\\_00138\]](#page-56-1) [\[SWS\\_CanNm\\_00153\]](#page-59-2) [\[SWS\\_CanNm\\_00159\]](#page-33-1) [\[SWS\\_CanNm\\_00160\]](#page-33-3) [\[SWS\\_CanNm\\_00333\]](#page-54-2) [\[SWS\\_CanNm\\_00351\]](#page-65-2)

[\[SWS\\_CanNm\\_00502\]](#page-37-4)

[\[SWS\\_CanNm\\_00517\]](#page-39-6)

[\[SWS\\_CanNm\\_00514\]](#page-30-1)

[\[SWS\\_CanNm\\_00326\]](#page-13-1)

[\[SWS\\_CanNm\\_00244\]](#page-46-2)

[\[SWS\\_CanNm\\_91002\]](#page-48-1)

[\[SWS\\_CanNm\\_00305\]](#page-12-4)

[\[SWS\\_CanNm\\_00305\]](#page-12-4)

[\[SWS\\_CanNm\\_00352\]](#page-48-2)

[\[SWS\\_CanNm\\_00510\]](#page-65-3)

**Table 6.1: RequirementsTracing**

Details about the SRS Requirements can be found in AUTOSAR General Requirements on Basic Software Modules [\[6\]](#page-9-8) and Requirements on AUTOSAR Network Man-

17 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

4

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

Modules shall not return specific development error codes via the API

parameters for validity

development errors.

alignments internally

synchronized PNC shutdown as

and ERA requests to the upper layers

<span id="page-16-4"></span>**[RS\_Nm\_02549]** Nm shall offer interfaces to Request

<span id="page-16-7"></span>**[RS\_Nm\_02565]** <Bus>Nm shall communicate EIRA

<span id="page-16-5"></span>**[RS\_Nm\_02572]** <Bus>Nm shall transmit requests for

NM-PDU

<span id="page-16-8"></span>**[RS\_Nm\_02571]** Nm shall handle requests for

<span id="page-16-6"></span>**[RS\_Nm\_02573]** <Bus>Nm shall handle

<span id="page-16-2"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-16-10"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-16-11"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-16-0"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-16-1"></span>**[SRS\_BSW\_00353]** All integer type definitions of target

header

<span id="page-16-3"></span>**[SRS\_BSW\_00483]** BSW Modules shall handle buffer

<span id="page-16-12"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

agement [\[7\]](#page-9-9).

<span id="page-16-9"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-17-0"></span>**7 Functional specification**

The AUTOSAR CanNm is based on decentralized direct network management strategy, which means that every network node performs activities self-sufficient depending on the Network Management PDUs only that are received or transmitted within the

The AUTOSAR CanNm algorithm is based on periodic Network Management PDUs, which are received by all nodes in the cluster via broadcast transmission. Reception of Network Management PDUs indicates that sending nodes want to keep the network management cluster awake. If any node is ready to go to the Bus-Sleep Mode, it stops sending Network Management PDUs, but as long as Network Management PDUs from other nodes are received, it postpones transition to the Bus-Sleep Mode. Finally, if a dedicated timer elapses because no Network Management PDUs are received any-

If any node in the network management cluster requires bus-communication, it can wake-up the network management cluster from the Bus-Sleep Mode by transmitting Network Management PDUs. For more details concerning wakeup procedure itself

The overall state machine of the AUTOSAR CanNm algorithm can be defined as fol-

**[SWS\_CanNm\_00089]** dThe AUTOSAR CanNm state machine shall contain states, transitions and triggers required for the AUTOSAR CanNm algorithm seen from point

Note: An UML state chart of the AUTOSAR CanNm state machine from point of view of one single node in the network management cluster can be found in detail in the API

In the following chapter operational modes of the AUTOSAR CanNm algorithm are

**[SWS\_CanNm\_00092]** dThe AUTOSAR CanNm shall contain three operational modes

18 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

Note: State transitions have to be performed latest within the next main function.

more, every node initiates transition to the Bus-Sleep Mode.

of view of one single node in the network management cluster.c*()*

please refer to the AUTOSAR SWS ComM [\[8\]](#page-9-10).

<span id="page-17-1"></span>**7.1 Coordination algorithm**

communication system.

specification chapter 8).

described in detail.

• Network Mode

• Bus-Sleep Mode

<span id="page-17-2"></span>**7.2 Operational Modes**

visible at the module's interface:

• Prepare Bus-Sleep Mode

lows:

**[SWS\_CanNm\_00093]** dChanges of the AUTOSAR CanNm operational modes shall

<span id="page-18-1"></span>**[SWS\_CanNm\_00091]** dWhen [CanNm\\_GetState](#page-57-2) is called CanNm shall return the

**[SWS\_CanNm\_00094]** dThe Network Mode shall consist of three internal states:

<span id="page-18-5"></span>**[SWS\_CanNm\_00314]** dWhen the Network Mode is entered from Bus-Sleep, by de-

<span id="page-18-4"></span>**[SWS\_CanNm\_00315]** dWhen the Network Mode is entered from Prepare Bus-Sleep

<span id="page-18-6"></span>**[SWS\_CanNm\_00096]** dWhen the Network Mode is entered, the CanNm module shall

<span id="page-18-2"></span>**[SWS\_CanNm\_00097]** dWhen the Network Mode is entered, CanNm shall notify the upper layer of the new current operational mode by calling the callback function [Nm\\_-](#page-66-3)

<span id="page-18-7"></span>**[SWS\_CanNm\_00098]** dAt successful reception of a Network Management PDU (call of [CanNm\\_RxIndication](#page-63-1)) in the Network Mode, the CanNm module shall restart the

<span id="page-18-3"></span>**[SWS\_CanNm\_00099]** dAt successful transmission of a Network Management PDU (call of [CanNm\\_TxConfirmation](#page-62-4) with [E\\_OK](#page-46-6)) in the Network Mode, the CanNm mod-

Note: If [CanNmImmediateTxconfEnabled](#page-77-0) is enabled it is assumed that each Network Management PDU transmission request results in a successful Network Manage-

<span id="page-18-8"></span>**[SWS\_CanNm\_00206]** dThe CanNm module shall reset the NM-Timeout Timer every

**[SWS\_CanNm\_00147]** dIf [CanNm\\_PassiveStartUp](#page-49-2) is called in the Network Mode,

19 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

the CanNm module shall not execute this service and shall return [E\\_NOT\\_OK](#page-46-7).c*()*

Mode, by default, the CanNm module shall enter the Repeat Message State.c*()*

be notified to the upper layer by means of callback functions.c*()*

current NM state and mode.c*[\(RS\\_Nm\\_00050,](#page-14-1) [SRS\\_BSW\\_00483\)](#page-16-3)*

fault, the CanNm module shall enter the Repeat Message State.c*()*

NM-Timeout Timer if PDU transmission ability is enabled.c*()*

ule shall restart the NM-Timeout Timer.c*[\(RS\\_Nm\\_00151\)](#page-14-3)*

c*()*

c*()*

<span id="page-18-0"></span>**7.2.1 Network Mode**

• Repeat Message State

• Normal Operation State

• Ready Sleep State

start the NM-Timeout Timer.c*()*

[NetworkMode](#page-66-3).c*[\(RS\\_Nm\\_00051\)](#page-14-2)*

ment PDU transmission.

time it is started or restarted.c*()*

<span id="page-19-4"></span>**[SWS\_CanNm\_00380]** dIf function [CanNm\\_PnLearningRequest](#page-60-1) is called on a channel where [CanNmDynamicPncToChannelMappingEnabled](#page-86-0) is set to TRUE and CanNm is in the Network Mode the CanNm module shall set the Repeat Message Bit and the Partial Network Learning Bit in the CBV to 1 on this channel and change to

<span id="page-19-5"></span>**[SWS\_CanNm\_00381]** dIf the bits Partial Network Learning and Repeat Message Request both are received with value 1 on a channel where [CanNmDynamicPnc-](#page-86-0)[ToChannelMappingEnabled](#page-86-0) is set to TRUE and CanNm is in the Network Mode, then CanNm shall set the Partial Network Learning Bit in the CBV to 1 on this channel

Note: Restart in [\[SWS\\_CanNm\\_00380\]](#page-19-4) or [\[SWS\\_CanNm\\_00381\]](#page-19-5) means that CanNm is already in Repeat Message State and then a complete re-entry of the Repeat Mes-

For nodes that are not in passive mode (refer to [subsection](#page-34-0) [7.9.3\)](#page-34-0) the Repeat Message State ensures, that any transition from Bus-Sleep or Prepare Bus-Sleep to the Network Mode becomes visible to the other nodes on the network. Additionally, it ensures that any node stays active for a minimum amount of time. It can be used for detection of

**[SWS\_CanNm\_00100]** dWhen the Repeat Message State is entered the CanNm module shall (re-)start transmission of Network Management PDUs unless passive mode

<span id="page-19-6"></span>**[SWS\_CanNm\_00101]** dWhen the NM-Timeout Timer expires in the Repeat Message

<span id="page-19-3"></span>**[SWS\_CanNm\_00193]** dWhen the NM-Timeout Timer expires in the Repeat Message State the CanNm module shall report [CANNM\\_E\\_NETWORK\\_TIMEOUT](#page-43-7) to the DET.c

**[SWS\_CanNm\_00102]** dThe network management state machine shall stay in the Repeat Message State for a configurable amount of time determined by the [CanNmRe](#page-92-0)[peatMessageTime](#page-92-0) (configuration parameter); after that time the CanNm module shall

<span id="page-19-1"></span>**[SWS\_CanNm\_00103]** dWhen Repeat Message State is left and if the network has been requested (see [\[SWS\\_CanNm\\_00104\]](#page-24-2)), the CanNm module shall enter the Nor-

<span id="page-19-2"></span>**[SWS\_CanNm\_00106]** dWhen Repeat Message State is left and if the network has been released (see [\[SWS\\_CanNm\\_00105\]](#page-24-3)), the CanNm module shall enter the Ready

20 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

State, the CanNm module shall (re-)start the NM-Timeout Timer.c*()*

and change to or restart the Repeat Message State.c*[\(RS\\_Nm\\_02547\)](#page-15-0)*

or restart the Repeat Message State.c*[\(RS\\_Nm\\_02547\)](#page-15-0)*

sage State has to be performed once.

is enabled and/or communication is disabled.c*()*

leave the Repeat Message State.c*()*

mal Operation State.c*[\(RS\\_Nm\\_00047\)](#page-14-5)*

Sleep State.c*[\(RS\\_Nm\\_00047\)](#page-14-5)*

<span id="page-19-0"></span>**7.2.1.1 Repeat Message State**

present nodes.

*[\(RS\\_Nm\\_00137\)](#page-14-4)*

**[SWS\_CanNm\_00107]** dIf [CanNmNodeDetectionEnabled](#page-89-0) is set to TRUE CanNm

**[SWS\_CanNm\_00137]** dIf the service [CanNm\\_RepeatMessageRequest](#page-55-3) is called in Repeat Message State, Prepare Bus-Sleep Mode or Bus-Sleep Mode, the CanNm

**[SWS\_CanNm\_00382]** dIf [CanNmDynamicPncToChannelMappingEnabled](#page-86-0) is set to TRUE CanNm shall clear the Partial Network Learning Bit when leaving the Repeat

The Normal Operation State ensures that any node can keep the network management

**[SWS\_CanNm\_00116]** dWhen the Normal Operation State is entered from Ready Sleep State, the CanNm module shall start transmission of Network Management

Note: If passive mode is enabled or the Network Management PDU transmission ability

<span id="page-20-6"></span>**[SWS\_CanNm\_00117]** dWhen the NM-Timeout Timer expires in the Normal Operation

<span id="page-20-2"></span>**[SWS\_CanNm\_00194]** dWhen the NM-Timeout Timer expires in the Normal Operation State the CanNm module shall report [CANNM\\_E\\_NETWORK\\_TIMEOUT](#page-43-7) to the DET.c

<span id="page-20-1"></span>**[SWS\_CanNm\_00118]** dWhen the network is released and the current state is Normal Operation State, the CanNm module shall enter the Ready Sleep state (refer to

<span id="page-20-3"></span>**[SWS\_CanNm\_00119]** dIf [CanNmNodeDetectionEnabled](#page-89-0) is set to TRUE and Repeat Message Request Bit is received in the Normal Operation State, the CanNm mod-

<span id="page-20-4"></span>**[SWS\_CanNm\_00120]** dIf [CanNmNodeDetectionEnabled](#page-89-0) is set to TRUE and function [CanNm\\_RepeatMessageRequest](#page-55-3) is called in the Normal Operation State, the CanNm module shall enter the Repeat Message State.c*[\(RS\\_Nm\\_00153,](#page-14-6) [RS\\_Nm\\_-](#page-16-4)*

<span id="page-20-5"></span>**[SWS\_CanNm\_00121]** dIf [CanNmNodeDetectionEnabled](#page-89-0) is set to TRUE and function [CanNm\\_RepeatMessageRequest](#page-55-3) is called in the Normal Operation State the CanNm module shall set the Repeat Message Bit.c*[\(RS\\_Nm\\_00153,](#page-14-6) [RS\\_Nm\\_02549\)](#page-16-4)*

21 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

ule shall enter the Repeat Message State.c*[\(RS\\_Nm\\_00153,](#page-14-6) [RS\\_Nm\\_02549\)](#page-16-4)*

has been disabled no NM PDUs are transmitted, therefore no action is required.

State, the CanNm module shall (re-)start the NM-Timeout Timer.c*()*

shall clear the Repeat Message Bit when leaving the Repeat Message State.c*()*

module shall not execute the service and return [E\\_NOT\\_OK](#page-46-7).c*()*

Message State.c*()*

PDUs.c*()*

*[\(RS\\_Nm\\_00137\)](#page-14-4)*

*[02549\)](#page-16-4)*

<span id="page-20-0"></span>**7.2.1.2 Normal Operation State**

cluster awake as long as the network is requested.

[\[SWS\\_CanNm\\_00105\]](#page-24-3)).c*[\(RS\\_Nm\\_00047\)](#page-14-5)*

The Ready Sleep State ensures that any node in the network management cluster waits with transition to the Prepare Bus-Sleep Mode as long as any other node keeps

**[SWS\_CanNm\_00108]** dWhen the Ready Sleep State is entered from Repeat Message State or Normal Operation State, the CanNm module shall stop transmission of

Note: If passive mode is enabled no NM PDUs are transmitted, therefore no action is

Note: If passive mode is disabled in some cases NM PDUs have to be transmitted in Ready Sleep State to grant a synchronized shutdown in the network, e.g. re-

<span id="page-21-8"></span>**[SWS\_CanNm\_00109]** dWhen the NM-Timeout Timer expires in the Ready Sleep

<span id="page-21-2"></span>**[SWS\_CanNm\_00110]** dWhen the network is requested and the current state is the Ready Sleep State, the CanNm module shall enter Normal Operation State (refer to

<span id="page-21-5"></span>**[SWS\_CanNm\_00111]** dIf [CanNmNodeDetectionEnabled](#page-89-0) is set to TRUE and Repeat Message Request Bit is received in the Ready Sleep State, the CanNm module

<span id="page-21-6"></span>**[SWS\_CanNm\_00112]** dIf [CanNmNodeDetectionEnabled](#page-89-0) is set to TRUE and function [CanNm\\_RepeatMessageRequest](#page-55-3) is called in the Ready Sleep State, the CanNm module shall enter the Repeat Message State.c*[\(RS\\_Nm\\_00153,](#page-14-6) [RS\\_Nm\\_02549\)](#page-16-4)*

<span id="page-21-7"></span>**[SWS\_CanNm\_00113]** dIf [CanNmNodeDetectionEnabled](#page-89-0) is set to TRUE and function [CanNm\\_RepeatMessageRequest](#page-55-3) is called in Ready Sleep State the CanNm

The purpose of the Prepare Bus-Sleep Mode is to ensure that all nodes have time to stop their network activity before the Bus-Sleep Mode is entered. In Prepare Bus-Sleep Mode the bus activity is calmed down (i.e. queued messages are transmitted in order to make all Tx-buffers empty) and finally there is no activity on the bus in the Prepare

<span id="page-21-3"></span>**[SWS\_CanNm\_00114]** dWhen Prepare Bus-Sleep Mode is entered, the CanNm module shall notify the upper layer by calling [Nm\\_PrepareBusSleepMode](#page-66-4).c*[\(RS\\_Nm\\_-](#page-14-2)*

<span id="page-21-4"></span>**[SWS\_CanNm\_00088]** dThe parameter [CanNmStayInPbsEnabled](#page-93-0) shall match parameter NmStayInPbsEnabled from the PRS\_Nm\_00506 specification ([\[1,](#page-9-3) Specifica-

22 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

State, the CanNm module shall enter the Prepare Bus-Sleep Mode.c*()*

shall enter the Repeat Message State.c*[\(RS\\_Nm\\_00153,](#page-14-6) [RS\\_Nm\\_02549\)](#page-16-4)*

module shall set the Repeat Message Bit.c*[\(RS\\_Nm\\_00153,](#page-14-6) [RS\\_Nm\\_02549\)](#page-16-4)*

<span id="page-21-0"></span>**7.2.1.3 Ready Sleep State**

Network Management PDUs.c*()*

required.

the network management cluster awake.

transmission of PN shutdown messages.

[\[SWS\\_CanNm\\_00104\]](#page-24-2)).c*[\(RS\\_Nm\\_00047\)](#page-14-5)*

<span id="page-21-1"></span>**7.2.2 Prepare Bus-Sleep Mode**

Bus-Sleep Mode.

*[00051\)](#page-14-2)*

tion of the AUTOSAR Network Management Protocol]).c*[\(RS\\_Nm\\_00054,](#page-14-7) [RS\\_Nm\\_-](#page-14-8)*

Note: PRS\_Nm\_00506 implicitly contains that if [CanNmStayInPbsEnabled](#page-93-0) is enabled CanNm will never be left due to a timeout, i.e. CanNm will stay in Prepare Bus-Sleep Mode until either ECU goes to Power Off or any restart reason applies.

<span id="page-22-1"></span>**[SWS\_CanNm\_00124]** dAt successful reception of a Network Management PDU in the Prepare Bus-Sleep Mode, the CanNm Module shall enter the Network Mode; by default the CanNm Module shall enter the Repeat Message State (refer to

**[SWS\_CanNm\_00123]** dWhen the network is requested in the Prepare Bus-Sleep Mode, the CanNm module shall enter the Network Mode; by default the CanNm Mod-

**[SWS\_CanNm\_00122]** dWhen the network has been requested (see [\[SWS\\_CanNm\\_00104\]](#page-24-2)) in the Prepare Bus-Sleep Mode and the CanNm module has entered Network Mode and if [CanNmImmediateRestartEnabled](#page-76-0) (configuration parameter) is set to TRUE, the CanNm module shall transmit a Network Management

Rationale: Other nodes in the cluster are still in Prepare Bus-Sleep Mode; in the exceptional situation described above transition into the Bus-Sleep Mode shall be avoided

Caused by the transmission offset for Network Management PDUs in CanNm, the transmission of the first Network Management PDU in Repeat Message State can be delayed significantly. In order to avoid a delayed re-start of the network the transmis-

Note: If [CanNmImmediateRestartEnabled](#page-76-0) is set to TRUE and a wake-up line is used, a burst of Network Management PDUs occurs if all network nodes get a network

The purpose of the Bus-Sleep Mode is to reduce power consumption in the node when no messages are to be exchanged. The communication controller is switched into the sleep mode, respective wakeup mechanisms are activated and finally power consump-

If [CanNmStayInPbsEnabled](#page-93-0) is disabled and a configurable amount of time determined by the [CanNmTimeoutTime](#page-94-0) + [CanNmWaitBusSleepTime](#page-94-1) (both configuration parameters) is identically configured for all nodes in the network management cluster, all nodes in the network management cluster that are coordinated with use of the AU-TOSAR NM algorithm perform the transition into the Bus-Sleep Mode at approximately

23 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

ule shall enter the Repeat Message State (refer to [\[SWS\\_CanNm\\_00315\]](#page-18-4)).c*()*

and bus-communication shall be restored as fast as possible.

tion is reduced to the adequate level in the Bus-Sleep Mode.

sion of a Network Management PDU can be requested immediately.

*[00149\)](#page-14-8)*

PDU.c*()*

[\[SWS\\_CanNm\\_00315\]](#page-18-4)).c*[\(RS\\_Nm\\_00151\)](#page-14-3)*

request in Prepare Bus-Sleep Mode.

<span id="page-22-0"></span>**7.2.3 Bus-Sleep Mode**

the same time.

Note: The parameters [CanNmTimeoutTime](#page-94-0) and [CanNmWaitBusSleepTime](#page-94-1) should have the same values within all network nodes of the network management cluster.

Depending on the specific implementation, transition into the Bus-Sleep Mode takes place exactly or approximately at the same time; time jitter for this transition depends

• Network Management PDU waiting time in the Tx-queue (if transmission confir-

In the best case only oscillator's drift should be taken into account for a configurable amount of time determined by the value [CanNmTimeoutTime](#page-94-0) + [CanNmWaitBus-](#page-94-1)

<span id="page-23-1"></span>**[SWS\_CanNm\_00126]** dWhen Bus-Sleep Mode is entered, except by default at initialization, the CanNm module shall notify the upper layer by calling the callback function

<span id="page-23-2"></span>**[SWS\_CanNm\_00127]** dWhen the CanNm module successfully receives a Network Management PDU (call of [CanNm\\_RxIndication](#page-63-1)) in the Bus-Sleep Mode, the CanNm module shall notify the upper layer by calling the callback function [Nm\\_Net-](#page-66-6)

Rationale: To avoid race conditions and state inconsistencies between Network and Mode Management, CanNm will not automatically perform the transition from Bus-Sleep Mode to Network Mode. CanNm will only inform the upper layers which have to make the wake-up decision. Network Management PDU reception in Bus-Sleep Mode must be handled depending on the current state of the ECU shutdown/startup process.

**[SWS\_CanNm\_00336]** dWhen the CanNm module successfully receives a Network Management PDU (call of [CanNm\\_RxIndication](#page-63-1)) in the Bus-Sleep Mode, the

<span id="page-23-3"></span>**[SWS\_CanNm\_00128]** dIf [CanNm\\_PassiveStartUp](#page-49-2) is called in the Bus-Sleep Mode or Prepare Bus-Sleep Mode, the CanNm module shall enter the Network Mode; by default the CanNm module shall enter the Repeat Message State (refer to

Note: In the Prepare Bus-Sleep Mode and Bus-Sleep Mode is assumed that the net-

<span id="page-23-0"></span>**[SWS\_CanNm\_00129]** dWhen the network is requested in Bus-Sleep Mode, the CanNm module shall enter the Network Mode; by default the CanNm module shall enter the Repeat Message State (refer to [\[SWS\\_CanNm\\_00314\]](#page-18-5) and

24 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

CanNm module shall report the error [CANNM\\_E\\_NET\\_START\\_IND](#page-43-8) to the DET.c*()*

[\[SWS\\_CanNm\\_00314\]](#page-18-5) and [\[SWS\\_CanNm\\_00315\]](#page-18-4)).c*[\(RS\\_Nm\\_02536\)](#page-15-1)*

work is released, unless bus communication is explicitly requested.

• NM-task cycle time (if tasks are not synchronized with a global time),

on the following factors:

• internal clock precision (oscillator's drift),

[SleepTime](#page-94-1) (both configuration parameters).

[workStartIndication](#page-66-6).c*[\(RS\\_Nm\\_00151\)](#page-14-3)*

[\[SWS\\_CanNm\\_00104\]](#page-24-2)).c*[\(RS\\_Nm\\_00046\)](#page-14-9)*

[Nm\\_BusSleepMode](#page-66-5).c*[\(RS\\_Nm\\_00051\)](#page-14-2)*

mation is made immediately after transmit request).

Network states (i.e. 'requested' and 'released') are two additional states of the AU-TOSAR CanNm state machine that exist in parallel to the state machine. Network states denote, whether the software components need to communicate on the bus (the network state is then 'requested'); or whether the software components don't have to communicate on the bus (the bus network state is then 'released'); note that if the network is released an ECU may still communicate because some other ECU still request

<span id="page-24-2"></span>**[SWS\_CanNm\_00104]** dThe function call [CanNm\\_NetworkRequest](#page-49-3) shall request the network. I.e. the CanNm module shall change network state to 'requested'.c*[\(RS\\_Nm\\_-](#page-14-10)*

<span id="page-24-3"></span>**[SWS\_CanNm\_00105]** dThe function call [CanNm\\_NetworkRelease](#page-50-3) shall release the network. I.e. the CanNm module shall change network state to 'released'.c*[\(RS\\_Nm\\_-](#page-14-10)*

**[SWS\_CanNm\_00141]** dIf the initialization of the CanNm module ([CanNm\\_Init](#page-47-4)) is successful, the CanNm module shall set the Network Management State to Bus-Sleep

Note: The CanNm module should be initialized after CanIf is initialized and before any

**[SWS\_CanNm\_00143]** dWhen initialized, by default, the CanNm module shall set the

**[SWS\_CanNm\_00144]** dWhen initialized, by default, the CanNm module shall enter

**[SWS\_CanNm\_00060]** dThe function [CanNm\\_Init](#page-47-4) shall select the active configuration set by means of a configuration pointer parameter being passed (see [CanNm\\_-](#page-47-4)

<span id="page-24-4"></span>**[SWS\_CanNm\_00061]** dIf [CanNmGlobalPnSupport](#page-76-1) is set to TRUE and CanNm is initialized (call of [CanNm\\_Init](#page-47-4)) then CanNm shall stop the NM Message Tx Timeout

**[SWS\_CanNm\_00023]** dDuring initialization the CanNm module shall deactivate the

**[SWS\_CanNm\_00033]** dAfter initialization the CanNm module shall stop the transmis-

Note: If [CanNmPassiveModeEnabled](#page-77-1) is set to TRUE the CanNm Message Cycle is not needed, because no Network Management PDUs are transmitted by such nodes.

25 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

sion of Network Management PDUs by stopping the Message Cycle Timer.c*()*

<span id="page-24-0"></span>**7.3 Network states**

*[00045,](#page-14-10) [RS\\_Nm\\_00047,](#page-14-5) [RS\\_Nm\\_02513\)](#page-15-2)*

*[00045,](#page-14-10) [RS\\_Nm\\_00047,](#page-14-5) [RS\\_Nm\\_02513\)](#page-15-2)*

other network management service is called.

the network.

<span id="page-24-1"></span>**7.4 Initialization**

network state to 'released'c*()*

the Bus-Sleep Mode.c*()*

bus load reduction.c*()*

Mode.c*()*

[Init](#page-47-4)).c*()*

Timer.c*()*

**[SWS\_CanNm\_00025]** dDuring initialization the CanNm module shall set each byte of

<span id="page-25-5"></span>**[SWS\_CanNm\_00085]** dDuring initialization the CanNm module shall set the Control

**[SWS\_CanNm\_00500]** dDuring initialization and if [CanNmPnEnabled](#page-91-0) is TRUE, the

<span id="page-25-4"></span>**[SWS\_CanNm\_00511]** dIf [CanNmSynchronizedPncShutdownEnabled](#page-93-1) is set to TRUE, the CanNm module shall consider transmission of PN shutdown message as

**[SWS\_CanNm\_00146]** dThe AUTOSAR CanNm algorithm shall be processor independent, which means; it shall not rely on any processor specific hardware support and thus shall be realizable on any processor architecture that is in the scope of AU-

**[SWS\_CanNm\_00246]** dThe configuration parameter [CanNmTimeoutTime](#page-94-0) shall de-

**[SWS\_CanNm\_00247]** dThe configuration parameter [CanNmRepeatMessageTime](#page-92-0) shall determine the AUTOSAR CanNm timing parameter Repeat Message Time.c*()*

**[SWS\_CanNm\_00248]** dThe configuration parameter [CanNmWaitBusSleepTime](#page-94-1) shall determine the AUTOSAR CanNm timing parameter Wait Bus-Sleep Time.c*()*

**[SWS\_CanNm\_00249]** dThe configuration parameter [CanNmRemoteSleepIndTime](#page-92-1) shall determine the AUTOSAR CanNm timing parameter Remote Sleep Indication

The figure below shows the format of the Network Management PDU for an example with 8 bytes where Source Node Identifier (SNI) is located in the first byte and the Control Bit Vector (CBV) at the second byte, user data is used and partial network is enabled. User data range is located between the system bytes and the PNC bit vector:

26 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

termine the AUTOSAR CanNm timing parameter NM-Timeout Time.c*()*

<span id="page-25-3"></span>**7.6 Network Management PDU Structure**

CanNm module shall set each byte of the PNC bit vector to 0x00.c*()*

inactive after initialization .c*[\(RS\\_Nm\\_02517,](#page-15-3) [RS\\_Nm\\_02519\)](#page-15-4)*

the user data to 0xFF.c*()*

Bit Vector to 0x00.c*()*

<span id="page-25-0"></span>**7.5 Execution**

TOSAR.c*()*

Time.c*()*

<span id="page-25-1"></span>**7.5.1 Processor architecture**

<span id="page-25-2"></span>**7.5.2 Timing parameters**

Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0

**Table 7.1: Network Management PDU Format Example**

<span id="page-26-0"></span>**[SWS\_CanNm\_00074]** dThe location of the Source Node Identifier shall be configurable by means of [CanNmPduNidPosition](#page-90-0) to Byte 0, Byte 1, or off.c*[\(RS\\_Nm\\_-](#page-14-11)*

Note: Setting the [CanNmPduNidPosition](#page-90-0) to off means that in the NM PDU no space is occupied by the Source Node Identifier. Hence one more byte is available for user

<span id="page-26-1"></span>**[SWS\_CanNm\_00075]** dThe location of the Control Bit Vector shall be configurable by

• Setting the [CanNmPduCbvPosition](#page-90-1) to off means that in the NM PDU no space

• The location of the PNC bit vector is configurable by means of NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NM-channel. The location of the PNC bit vector is placed after the system bytes (CBV and

<span id="page-26-2"></span>**[SWS\_CanNm\_00501]** dThe remaining bytes not assigned to Nm System Bytes or

Note: According to [\[9\]](#page-9-11) ([TPS\_SYST\_03069], [TPS\_SYST\_03070], [TPS\_SYST\_- 03071], and [TPS\_SYST\_03072]) the use and location of user data is configurable. If user data is used, the user data is placed within the PduLength of the NM-PDU and does not overlap with the range of system bytes or PNC bit vector. If partial network functionaliy is enabled ([CanNmPnEnabled](#page-91-0) is set to TRUE) and user data is used, the user data range is exclusively located either between the system bytes and the PNC bit vector or between the PNC bit vector and the end of the NM-PDU. The length of

• If the user data range resides between the system bytes and the PNC bit vector, then the length of the user data range is determined by the difference of the PNC

• If the user data range resides between the PNC bit vector and the end of the NM-PDU, then the length of the user data range is determined by the difference

27 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

user data range has to be calculated according to the following restrictions:

is occupied by the CBV. Hence one more byte is available for user data.

means of [CanNmPduCbvPosition](#page-90-1) to Byte 0, Byte 1, or off.c*[\(RS\\_Nm\\_02541\)](#page-15-5)*

SNI) and within the PduLength of the NM-PDU.

PNC bit vector shall be available for User Data.c*[\(RS\\_Nm\\_02541\)](#page-15-5)*

bit vector offset and the length of the system bytes.

Byte 7 PNC bit vector – byte 3 Byte 6 PNC bit vector – byte 2 Byte 5 PNC bit vector – byte 1 Byte 4 PNC bit vector – byte 0

Byte 1 Control Bit Vector (CBV) Byte 0 Source Node Identifier (SNI)

*[02505,](#page-14-11) [RS\\_Nm\\_02541\)](#page-15-5)*

data or PNC bit vector.

Note:

Byte 3 User data 1 Byte 2 User data 0

Reserved PN

Shutdown Request Bit

Repeat Message Request

of the NM-PDU length and the position/index of the last byte of the PNC bit vector

If partial network functionaliy is disabled ([CanNmPnEnabled](#page-91-0) is set to FALSE) and user data is used, the user data range is determined by the difference of NM-PDU length

Note: The length of the Network Management PDU is defined by the PduLength parameter in the "global" EcuC module ([ECUC\_EcuC\_00003], see Specification of

Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0

NM Coordinator Sleep Ready Bit

Active Wakeup Bit

**Table 7.2: Network Management PDU – Control Bit Vector (CBV)**

Note: The CBV is initialized with 0x00 during initialization (also refer to

<span id="page-27-2"></span>**[SWS\_CanNm\_00013]** dThe CanNm module shall set the Source Node Identifier with the configuration parameter [CanNmNodeId](#page-89-1) unless [CanNmPduNidPosition](#page-90-0) is set to

**[SWS\_CanNm\_00401]** dIf the CanNm performs a state change from Bus Sleep Mode or Prepare Bus Sleep Mode to Network Mode due to a call to [CanNm\\_NetworkRe](#page-49-3)[quest](#page-49-3) (i.e. due to an active wakeup) and [CanNmActiveWakeupBitEnabled](#page-82-0) is

**[SWS\_CanNm\_00402]** dIf the CanNm module leaves the Network Mode and [Can-](#page-82-0)[NmActiveWakeupBitEnabled](#page-82-0) is TRUE, the CanNm module shall clear the Active

The Network Management PDUs transmission ability is configurable by means of [Can-](#page-77-1)[NmPassiveModeEnabled](#page-77-1) (refer also to [subsection](#page-34-0) [7.9.3\)](#page-34-0). The transmission mechanisms described in this chapter are only relevant if [CanNmPassiveModeEnabled](#page-77-1) is

28 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

(defined by PNC bit offset + PNC bit vector length)

The figure below describes the format of the Control Bit Vector:

Partial Network Learning Bit

Note: Bits 1 and 2 were used in R3.2 as NM Coordinator ID (Low Bit)

TRUE, the CanNm shall set the ActiveWakeupBit in the CBV.c*()*

and the length of the system bytes.

Network Information Bit

ECU Configuration [\[10\]](#page-9-12)).

CBV Reserved Partial

[\[SWS\\_CanNm\\_00085\]](#page-25-5)).

off.c*[\(RS\\_Nm\\_02503\)](#page-14-12)*

WakeupBit in the CBV.c*()*

<span id="page-27-1"></span>**7.7.1 Transmission**

FALSE.

<span id="page-27-0"></span>**7.7 Communication Scheduling**

Also the Network Management PDU transmission ability can be enabled and disabled by communication control service (refer to [subsection](#page-34-3) [7.9.6\)](#page-34-3). The transmission mechanisms described in this chapter are only relevant if the Network Management PDU

**[SWS\_CanNm\_00237]** dThe CanNm module shall provide the periodic transmission mode. In this transmission mode the CanNm module shall send Network Management

**[SWS\_CanNm\_00238]** dThe CanNm module shall optionally provide the periodic transmission mode with bus load reduction. In this transmission mode the CanNm module shall transmit Network Management PDUs due to a specific algorithm.c*()*

The periodic transmission mode is used in "Repeat Message State" and "Normal Operation State". Periodic transmission mode with bus load reduction is only available in

Note: The periodic transmission mode is used in the "Repeat Message State" and

The periodic transmission mode with bus load reduction is only used, in the "Normal

<span id="page-28-0"></span>**[SWS\_CanNm\_00071]** dThe immediate transmission confirmation mechanism shall be configurable by means of the [CanNmImmediateTxconfEnabled](#page-77-0).c*[\(RS\\_Nm\\_-](#page-14-13)*

Note: The immediate transmission confirmation mechanism is used for systems which

Rationale: If the bus access is completely regulated through an offline system design tool, the actual transmit confirmation to inform the Nm about a successful transmission can be regarded as redundant. Since the maximum arbitration time is known it is acceptable to immediately raise the confirmation at the transmission request time.

Moreover, implementation of superfluous actual transmission confirmation in such a system only for one NM message would mean a significant performance loss regarding the execution time of the overall CAN Interface/Driver layer making the calculated time

<span id="page-28-2"></span>**[SWS\_CanNm\_00005]** dIf the Repeat Message State is not entered via [CanNm\\_Net](#page-49-3)[workRequest](#page-49-3) OR [CanNmImmediateNmTransmissions](#page-87-0) is zero the transmission of NM PDU shall be delayed by [CanNmMsgCycleOffset](#page-87-1) after entering the repeat mes-

<span id="page-28-1"></span>**[SWS\_CanNm\_00334]** dWhen entering the Repeat Message State from Bus Sleep Mode or Prepare Bus Sleep Mode because of [CanNm\\_NetworkRequest\(\)](#page-49-3) (active wakeup) and if [CanNmImmediateNmTransmissions](#page-87-0) is greater zero, the NM PDUs shall be transmitted using [CanNmImmediateNmCycleTime](#page-86-1) as cycle time. The transmission of the first NM PDU shall be triggered as soon as possible. After the transmis-

29 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

"Normal Operation State" if the bus load reduction mechanism is disabled.

Operation State" if the bus load reduction mechanism is enabled.

don't want to use the actual confirmation from the CanIf.

transmission ability is enabled.

PDUs periodically.c*()*

"Normal Operation State"

*[00142\)](#page-14-13)*

schedule inefficient.

sage state.c*()*

sion the Message Cycle Timer shall be reloaded with [CanNmImmediateNmCycle-](#page-86-1)

**[SWS\_CanNm\_00006]** dIf Normal Operation State is entered from Ready Sleep State

<span id="page-29-1"></span>**[SWS\_CanNm\_00454]** dIf [CanNmPnHandleMultipleNetworkRequests](#page-91-1) is set to TRUE [CanNm\\_NetworkRequest](#page-49-3) shall trigger a state transition from Network Mode to Repeat Message state. If PDU transmission ability is enabled the NM PDUs shall be transmitted using [CanNmImmediateNmCycleTime](#page-86-1) as cycle time. The transmission of the first NM PDU shall be triggered as soon as possible. After the transmission the Message Cycle Timer shall be reloaded with [CanNmImmediateNmCycleTime](#page-86-1). The

Note: [CanNmImmediateNmTransmissions](#page-87-0) has to be greater zero in this case due

**[SWS\_CanNm\_00335]** dIf NM PDUs shall be transmitted with [CanNmImmediateNm-](#page-86-1)[CycleTime](#page-86-1) (See [\[SWS\\_CanNm\\_00334\]](#page-28-1) and [\[SWS\\_CanNm\\_00454\]](#page-29-1)), CanNm shall ensure that [CanNmImmediateNmTransmissions](#page-87-0) (including first immediate transmission) with this timing are requested succesfully. If a transmission request to CanIf fails ([E\\_NOT\\_OK](#page-46-7) is returned), CanNm shall retry the transmission request in the next

Afterwards CanNm shall continue transmitting NM PDUs using the [CanNmMsgCycle-](#page-87-3)

Note: While transmitting NM PDUs using the [CanNmImmediateNmCycleTime](#page-86-1) no other Nm PDUs shall be transmitted (i.e. the [CanNmMsgCycleTime](#page-87-3) transmission cy-

<span id="page-29-2"></span>**[SWS\_CanNm\_00512]** dIf transmission of Network Management PDUs has been started, the CanNm Message Cycle Timer expires and when [CanNmSynchronizedP](#page-93-1)[ncShutdownEnabled](#page-93-1) is set to either FALSE or if set to TRUE and additionally the transmission of PN shutdown messages is inactive, then the CanNm module shall

Note: If the function call of [CanIf\\_Transmit](#page-66-7) fails the Transmission Error handling

<span id="page-29-0"></span>**[SWS\_CanNm\_00513]** dIf transmission of Network Management PDUs has been started, the CanNm Message Cycle Timer expires and when [CanNmSynchronizedP](#page-93-1)[ncShutdownEnabled](#page-93-1) is set to TRUE and the transmission of PN shutdown messages is active, the transmission of this NM PDU shall be postponed to the next [CanNm\\_-](#page-65-4)

• NM-PDU transmitted as PN Shutdown message has to be sent immediately and therefore processing of cylic NM-PDUs transmitted with [CanNmMsgCycleTime](#page-87-3)

30 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

transmit a Network Management PDU by calling [CanIf\\_Transmit](#page-66-7).c*()*

described in [section](#page-41-0) [7.12](#page-41-0) informs the CanNm module.

[MainFunction](#page-65-4) call.c*[\(RS\\_Nm\\_02572\)](#page-16-5)*

[Time](#page-86-1). The [CanNmMsgCycleOffset](#page-87-1) shall not be applied in this case.c*()*

the transmission of NM PDUs shall be started immediately.c*()*

[CanNmMsgCycleOffset](#page-87-1) shall not be applied in this case.c*()*

to [\[ECUC\\_CanNm\\_00056\]](#page-87-2).

main function.

cle is stopped).

[Time](#page-87-3).c*()*

Note:

have to be delayed. In rare cases this could lead to a delay of more than one

• The NM timing has to consider that an NM message transmitted with [CanN](#page-87-3)[mMsgCycleTime](#page-87-3) may be delayed for more than one main function cycle time. Therefore, the following condition has to be fulfilled to tolerate multiple delays of

(NmPnResetTime – [CanNmMsgCycleTime](#page-87-3)) > n \* [CanNmMainFunctionPe](#page-77-2)[riod](#page-77-2), where n denotes the number of tolerated delays before the PnResetTime

<span id="page-30-1"></span>**[SWS\_CanNm\_00514]** dIf the CanNm module has requested a transmission of a NM-PDU, [CanNmSynchronizedPncShutdownEnabled](#page-93-1) is set to TRUE, the transmission of PN shutdown messages is active, [CanNm\\_TxConfirmation](#page-62-4) is called with result [E\\_NOT\\_OK](#page-46-7) or the transmission request for this NM-PDU was not accepted ([CanIf\\_-](#page-66-7) [Transmit](#page-66-7) returned [E\\_NOT\\_OK](#page-46-7)), then the CanNm module shall perform a retransmission of a NM-PDU for this NM-Channel in the next main function call.c*[\(RS\\_Nm\\_02573\)](#page-16-6)*

• CanNm has to perform a retry transmission handling for a NM-PDU in the context of the main function calls, if the transmission of PN shutdown messages is active and if the transmission of this NM-PDU was not accepted or was not confirmed by the lower layer. The retry transmission requests should cover error cases, where

• The dependency to a pending transmission confirmation indicated by the lower layer, should support reliable communication, e.g. ensure PN shutdown message was transmitted on the bus or avoid transmissions of outdated PN shutdown mes-

<span id="page-30-3"></span>**[SWS\_CanNm\_00040]** dIf the CanNm Message Cycle Timer expires the CanNm mod-

<span id="page-30-4"></span>**[SWS\_CanNm\_00051]** dIf transmission of Network Management PDUs has been

If a NM PDU has been successfully received, the CanIf module will call the callback

<span id="page-30-2"></span>**[SWS\_CanNm\_00035]** dOn the call of the callback function [CanNm\\_RxIndication](#page-63-1), the CanNm module shall copy the data of the Network Management PDU referenced

31 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

main function cycle time.

those NM Messages:

Note:

<span id="page-30-0"></span>**7.7.2 Reception**

function [CanNm\\_RxIndication](#page-63-1).

expires, if no NM message is received.

the lower layer cannot transmit the Nm messages.

ule shall restart with [CanNmMsgCycleTime](#page-87-3).c*()*

sages, if for example queueing in the lower layer is configured.

stopped the CanNm module shall cancel the Message Cycle Timer.c*()*

in the function parameter to an internal buffer.c*[\(SRS\\_BSW\\_00483\)](#page-16-3)*

<span id="page-31-0"></span>**7.8 Bus Load Reduction Mechanism**

[CanNmMsgCycleTime](#page-87-3).

This leads to the following behavior:

ment PDUs per [CanNmMsgCycleTime](#page-87-3).

An example can be found in [Appendix](#page-98-0) [A.](#page-98-0)

[Time](#page-87-3) is transmitted.

*[00142\)](#page-14-13)*

The transmission period of Network Management PDUs is usually determined by the timing parameter [CanNmMsgCycleTime](#page-87-3). This parameter has to be equal for all NM nodes which belong to a network management cluster. Without any action this would lead to a bus load which depends on the amount of members of the network management cluster. Even if bursts are prevented through a node specific timing parameter called [CanNmMsgCycleOffset](#page-87-1) a mechanism is necessary which reduces the bus

1. If a Network Management PDU is received the CanNm Message Cycle Timer is reloaded with the node specific timing parameter [CanNmMsgReducedTime](#page-88-0).

The node specific time [CanNmMsgReducedTime](#page-88-0) should be greater than 0.5 \*

2. If a Network Management PDU is been transmitted the CanNm Message Cycle Timer is reloaded with the network management cluster specific timing parameter

Only the two nodes with the smallest [CanNmMsgReducedTime](#page-88-0) time transmit alternating Network Management PDUs on the network. If one of the nodes stops transmission, the node with the next smallest [CanNmMsgReducedTime](#page-88-0) time will start to transmit Network Management PDUs. If there is only one node on the network that requires bus communication, one Network Management PDU per [CanNmMsgCycle-](#page-87-3)

The algorithm ensures that the bus load is limited to a maximum two Network Manage-

<span id="page-31-1"></span>**[SWS\_CanNm\_00052]** dThe bus load reduction mechanism shall be statically configurable by means of the [CanNmBusLoadReductionEnabled](#page-74-0) parameter.c*[\(RS\\_Nm\\_-](#page-14-13)*

<span id="page-31-3"></span>**[SWS\_CanNm\_00156]** dWhen the Repeat Message State is entered from Bus-Sleep Mode, Prepare Bus-Sleep Mode, Normal Operation or Ready Sleep State the CanNm

<span id="page-31-4"></span>**[SWS\_CanNm\_00157]** dWhen the Normal Operation State is entered from Repeat Message State or Ready Sleep State and [CanNmBusLoadReductionEnabled](#page-74-0) is TRUE the CanNm module shall activate the busload reduction.c*[\(RS\\_Nm\\_00142\)](#page-14-13)*

<span id="page-31-2"></span>**[SWS\_CanNm\_00069]** dIf the bus load reduction mechanism is globally enabled ([Can-](#page-74-0)[NmBusLoadReductionEnabled](#page-74-0) is TRUE), for a particular network activated, PDU transmission ability is enabled and the function [CanNm\\_RxIndication](#page-63-1) is called for

32 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

module shall deactivate the busload reduction.c*[\(RS\\_Nm\\_00142\)](#page-14-13)*

load independently of the size of the network management cluster.

In order to achieve that the following two aspects have to be considered:

[CanNmMsgCycleTime](#page-87-3) and less than [CanNmMsgCycleTime](#page-87-3).

this network, the CanNm module shall restart the CanNm Message Cycle Timer with

The "Remote Sleep Indication" denotes a situation, where a node in Normal Operations States finds all other nodes in the cluster are ready to sleep (in Ready-Seep State). The

**[SWS\_CanNm\_00149]** dDetection of remote sleep indication shall be statically configurable with use of the [CanNmRemoteSleepIndEnabled](#page-78-0) switch (configuration param-

<span id="page-32-3"></span>**[SWS\_CanNm\_00150]** dIf the CanNm module receives no Network Management PDUs in the Normal Operation State for a configurable amount of time determined by [CanNmRemoteSleepIndTime](#page-92-1) (configuration parameter), the CanNm module shall

With a call of [Nm\\_RemoteSleepIndication](#page-66-8) CanNm notifies the module Nm that all

<span id="page-32-4"></span>**[SWS\_CanNm\_00151]** dIf Remote Sleep Indication has been previously detected and if a Network Management PDU is received in the Normal Operation State or Ready Sleep State again, the module CanNm shall call the callback function [Nm\\_-](#page-66-9)

<span id="page-32-5"></span>**[SWS\_CanNm\_00152]** dIf Remote Sleep Indication has been previously detected and if Repeat Message State is entered from Normal Operation State or Ready Sleep State, the module CanNm shall call the callback function [Nm\\_RemoteSleepCancel-](#page-66-9)

With a call of [Nm\\_RemoteSleepCancellation](#page-66-9) CanNm notifies the module Nm that some nodes in the cluster are not ready to sleep anymore (the so-called 'Remote Sleep

**[SWS\_CanNm\_00154]** dWhen the service [CanNm\\_CheckRemoteSleepIndica](#page-59-3)[tion](#page-59-3) is called and the state is Bus-Sleep Mode, Prepare Bus-Sleep Mode or Repeat Message State the CanNm module shall not execute the service and shall return [E\\_-](#page-46-7)

NM user data in CanNm can be accessed for transmission in two ways: Either by writing data within the API [CanNm\\_SetUserData](#page-52-1) ([CanNmUserDataEnabled](#page-78-1) needs to

33 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

nodes in the cluster are ready to sleep (the so-called 'Remote Sleep Indication').

call the callback function [Nm\\_RemoteSleepIndication](#page-66-8).c*[\(RS\\_Nm\\_00052\)](#page-14-14)*

the node specific time [CanNmMsgReducedTime](#page-88-0).c*[\(RS\\_Nm\\_00142\)](#page-14-13)*

node in Normal Operation State will still keep the bus awake.

<span id="page-32-0"></span>**7.9 Additional features**

eter).c*()*

<span id="page-32-1"></span>**7.9.1 Detection of Remote Sleep Indication**

[RemoteSleepCancellation](#page-66-9).c*[\(RS\\_Nm\\_02509\)](#page-15-6)*

[lation](#page-66-9).c*[\(RS\\_Nm\\_02509\)](#page-15-6)*

Cancellation').

[NOT\\_OK](#page-46-7).c*()*

<span id="page-32-2"></span>**7.9.2 User Data**

be TRUE) or by writing according Com signals ([CanNmComUserDataSupport](#page-75-0) needs

Reading NM user data from received CanNm messages is only possible with the APIs [CanNm\\_GetUserData](#page-53-2) or [CanNm\\_GetPduData](#page-56-2) ([CanNmUserDataEnabled](#page-78-1) needs to

<span id="page-33-1"></span>**[SWS\_CanNm\_00159]** dWhen [CanNm\\_SetUserData](#page-52-1) is called the CanNm module shall set the Network Management user data for the Network Management PDUs

<span id="page-33-3"></span>**[SWS\_CanNm\_00160]** dWhen [CanNm\\_GetUserData](#page-53-2) is called CanNm module shall return the Network Management user data of the most recently received Network Man-

Note: If user data is configured it will be sent for sure in Repeat Message State. In Normal Operation State it depends on the configuration of busload reduction whether

Alternatively to the usage of the CanNm APIs to set and get user data, CanNm may

**[SWS\_CanNm\_00327]** dIf [CanNmComUserDataSupport](#page-75-0) is enabled the API

<span id="page-33-2"></span>**[SWS\_CanNm\_00328]** dIf [CanNmComUserDataSupport](#page-75-0) is enabled and NM-PDU is not configured for triggered transmission in CanIf (CanIfTxPduTriggerTransmit set to FALSE) CanNm shall collect the NM User Data from the referenced NM I-PDU by calling [PduR\\_CanNmTriggerTransmit](#page-66-10) and combine the user data with the further NM bytes each time before it requests the transmission of the corresponding NM PDU.c

Note: In case of triggered transmission no data is needed at the transmission request, just the length is needed. The data will be collected within [CanNm\\_TriggerTrans-](#page-64-2)

**[SWS\_CanNm\_00450]** dIf [CanNmComUserDataSupport](#page-75-0) is enabled and [PduR\\_Can-](#page-66-10)[NmTriggerTransmit](#page-66-10) returns [E\\_NOT\\_OK](#page-46-7), the NM shall use the last transmitted value

Note: The transmission of outdated NM data can be avoided by not stopping the IPdu

**[SWS\_CanNm\_00329]** dIf [CanNmComUserDataSupport](#page-75-0) is enabled and [CanNm\\_Tx-](#page-62-4)[Confirmation](#page-62-4) is called CanNm shall forward the transmission confirmation result to

34 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

to be TRUE). In second case the first option is not available.

transmitted next on the bus.c*[\(RS\\_Nm\\_02503,](#page-14-12) [SRS\\_BSW\\_00483\)](#page-16-3)*

user data is sent. In Ready Sleep State user data will not be sent.

agement PDU.c*[\(RS\\_Nm\\_02504,](#page-14-15) [SRS\\_BSW\\_00483\)](#page-16-3)*

be TRUE).

<span id="page-33-0"></span>**7.9.2.1 COM User Data**

*[\(RS\\_Nm\\_02503\)](#page-14-12)*

for NmUserData.c*()*

[mit](#page-64-2).

use the COM to retrieve its user data.

[CanNm\\_SetUserData](#page-52-1) shall not be available.c*()*

in COM used for NmUserData transmission.

PduR by calling [PduR\\_CanNmTxConfirmation](#page-66-11).c*()*

**[SWS\_CanNm\_00332]** dIf [CanNmComUserDataSupport](#page-75-0) is enabled and the number of available user data bytes does not match to the length of the referenced I-PDU an

In the Passive Mode the node is only receiving Network Management PDUs but not

<span id="page-34-5"></span>**[SWS\_CanNm\_00161]** dPassive Mode shall be statically configurable with use of the [CanNmPassiveModeEnabled](#page-77-1) switch (configuration parameter).c*[\(RS\\_Nm\\_02511\)](#page-15-7)*

Note: Passive Mode has to be either enabled or disabled for all NM networks within

**[SWS\_CanNm\_00037]** dOn the call of the callback function [CanNm\\_RxIndication](#page-63-1), the CanNm module shall call the Nm callback function [Nm\\_PduRxIndication](#page-66-12), if and only if [CanNmPduRxIndicationEnabled](#page-78-2) (configuration parameter) is set to TRUE.c

<span id="page-34-4"></span>**[SWS\_CanNm\_00166]** dAll changes of the AUTOSAR CanNm states shall be notified to the upper layer by calling [Nm\\_StateChangeNotification](#page-66-13) if the callback [Nm\\_StateChangeNotification](#page-66-13) is enabled (configuration parameter [CanNmStat-](#page-78-3)

Note: Communication Control is statically configurable by the configuration parameter

<span id="page-34-6"></span>**[SWS\_CanNm\_00170]** dIf the service [CanNm\\_DisableCommunication](#page-50-2) is called the CanNm module shall disable the Network Management PDU transmission ability.c

Note: This behavior shall also be applied in Repeat Message State. Communication

<span id="page-34-7"></span>**[SWS\_CanNm\_00173]** dWhen the Network Management PDU transmission ability is disabled, the CanNm module shall stop the CanNm Message Cycle Timer in order to

35 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

Control feature does not influence the duration of the Repeat Message State.

stop the transmission of Network Management PDUs.c*[\(RS\\_Nm\\_02512\)](#page-15-8)*

error shall be reported at generation time.c*()*

transmitting any Network Management PDUs.

<span id="page-34-1"></span>**7.9.4 Network Management PDU Rx Indication**

[eChangeIndEnabled](#page-78-3) is TRUE).c*[\(RS\\_Nm\\_00051\)](#page-14-2)*

<span id="page-34-2"></span>**7.9.5 State change notification**

<span id="page-34-3"></span>**7.9.6 Communication Control**

[CanNmComControlEnabled](#page-74-1).

*[\(RS\\_Nm\\_02512\)](#page-15-8)*

<span id="page-34-0"></span>**7.9.3 Passive Mode**

one ECU.

*()*

<span id="page-35-2"></span>**[SWS\_CanNm\_00174]** dWhen the Network Management PDU transmission ability is

<span id="page-35-4"></span>**[SWS\_CanNm\_00175]** dWhen the Network Management PDU transmission ability is disabled, the CanNm module shall stop the Remote Sleep Indication Detection.c*()*

<span id="page-35-1"></span>**[SWS\_CanNm\_00178]** dWhen the Network Management PDU transmission ability is enabled, the transmission of NM PDUs shall be started latest within the next NM main

<span id="page-35-3"></span>**[SWS\_CanNm\_00179]** dWhen the Network Management PDU transmission ability is

<span id="page-35-5"></span>**[SWS\_CanNm\_00180]** dIf [CanNmRemoteSleepIndEnabled](#page-78-0) is TRUE and the Network Management PDU transmission ability is enabled, the CanNm module shall re-

**[SWS\_CanNm\_00181]** dThe service [CanNm\\_RequestBusSynchronization](#page-58-5) shall return [E\\_NOT\\_OK](#page-46-7) if the Network Management PDU transmission ability is disabled.c*()*

When having more than one coordinator connected to the same bus a special bit in the CBV, the NmCoordinatorSleepReady bit is used to indicate that the main coordinator requests to start shutdown sequence. The main functionality of the algorithm is

**[SWS\_CanNm\_00341]** dIf [CanNmCoordinatorSyncSupport](#page-75-1) is set to TRUE and CanNm has entered Network Mode or called [Nm\\_CoordReadyToSleepCancella](#page-66-14)[tion](#page-66-14) before it shall notify the Nm by calling [Nm\\_CoordReadyToSleepIndication](#page-66-15) on the first reception of a NM PDU with the NmCoordinatorSleepReady bit (see CBV)

**[SWS\_CanNm\_00348]** dIf [CanNmCoordinatorSyncSupport](#page-75-1) is set to TRUE and CanNm called [Nm\\_CoordReadyToSleepIndication](#page-66-15) and is still in Network Mode it shall notify the Nm by calling [Nm\\_CoordReadyToSleepCancellation](#page-66-14) on the first reception of a NM PDU with the NmCoordinatorSleepReady bit (see CBV) set to 0.c*()*

**[SWS\_CanNm\_00342]** dIf [CanNmCoordinatorSyncSupport](#page-75-1) is set to TRUE and the API [CanNm\\_SetSleepReadyBit](#page-59-4) is called CanNm shall set the "NM Coordinator Sleep ready Bit" to the passed value and trigger a single Network Management

36 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

disabled, the CanNm module shall stop the NM-Timeout Timer.c*()*

enabled, the CanNm module shall restart the NM-Timeout Timer.c*()*

start the Remote Sleep Indication Detection.c*()*

<span id="page-35-0"></span>**7.9.7 Coordinator Synchronization Support**

function.c*[\(RS\\_Nm\\_02512\)](#page-15-8)*

described in the Nm module.

set to 1.c*()*

PDU.c*()*

**[SWS\_CanNm\_00405]** dThe position of the Car Wakeup bit in the NM-PDU is defined by the configuration parameters [CanNmCarWakeUpBytePosition](#page-84-0) and [CanNmCar-](#page-84-1)

**[SWS\_CanNm\_00406]** dIf the Car Wakeup bit within any received NM-PDU is 1, [CanNmCarWakeUpRxEnabled](#page-85-0) is TRUE, and [CanNmCarWakeUpFilterEnabled](#page-85-1) is FALSE CanNm shall call [Nm\\_CarWakeUpIndication](#page-66-16) and perform the standard Rx

**[SWS\_CanNm\_00407]** dIf [CanNm\\_GetPduData](#page-56-2) is called in the context of [Nm\\_-](#page-66-16) [CarWakeUpIndication](#page-66-16) and if [CanNmNodeDetectionEnabled](#page-89-0) or [CanNmUser-](#page-78-1)[DataEnabled](#page-78-1) or [CanNmNodeIdEnabled](#page-89-2) is set to TRUE CanNm shall return the PDU

Note: This is required to enable the ECU to identify detail about the sender of the Car

**[SWS\_CanNm\_00408]** dIf [CanNmCarWakeUpFilterEnabled](#page-85-1) is TRUE, the Car Wakeup bit within any received NM-PDU is 1, [CanNmCarWakeUpRxEnabled](#page-85-0) is TRUE and the Node ID in the received NM-PDU is equal to [CanNmCarWakeUpFilterN](#page-85-2)[odeId](#page-85-2) the CanNm module shall call [Nm\\_CarWakeUpIndication](#page-66-16) and perform the

Note: The Car Wakeup filter is necessary to realize sub gateways that only consider

The transmission of the Car Wakeup bit shall be handled by the application using the

An overview regarding the partial network cluster functionality can be found in docu-

37 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

data of the PDU that causes the call of [Nm\\_CarWakeUpIndication](#page-66-16).c*()*

the Car Wakeup of the central Gateway to avoid wrong wakeups.

NM user data mechanism provided by the CanNm module.

<span id="page-36-0"></span>**7.10 Car Wakeup**

[WakeUpBitPosition](#page-84-1).c*()*

<span id="page-36-1"></span>**7.10.1 Rx Path**

indication handling.c*()*

Wakeup request.

<span id="page-36-2"></span>**7.10.2 Tx Path**

standard Rx Indication handling.c*()*

<span id="page-36-3"></span>**7.11 Partial Networking**

ment Guide to Mode Management [\[11\]](#page-9-13).

<span id="page-37-1"></span>**[SWS\_CanNm\_00409]** dIf the [CanNmPnEnabled](#page-91-0) is FALSE, the CanNm shall not drop NM PDUs from further Rx Indication handling and the partial networking extensions

<span id="page-37-2"></span>**[SWS\_CanNm\_00410]** dIf [CanNmPnEnabled](#page-91-0) is TRUE, the PNI bit in the received NM-PDU is 0 and [CanNmAllNmMessagesKeepAwake](#page-83-0) is TRUE, the CanNm module shall not drop NM PDUs from further Rx Indication handling omitting the extensions for par-

Note: This is required to enable the Gateway to stay awake on any kind of NM-PDU.

<span id="page-37-3"></span>**[SWS\_CanNm\_00411]** dIf [CanNmPnEnabled](#page-91-0) is TRUE, the PNI bit in the received NM-PDU is 0 and [CanNmAllNmMessagesKeepAwake](#page-83-0) is FALSE, the CanNm module shall

<span id="page-37-4"></span>**[SWS\_CanNm\_00502]** dIf CanNmPnEnabled is set to TRUE, the PNI bit in the re-

• [CanNmSynchronizedPncShutdownEnabled](#page-93-1) is set to TRUE and the PNSR bit

then the CanNm module shall extract the PNC bit vector from the received NM-PDU according to the partial network configuration (NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NM-channel) and forward the PNC bit vector by calling [Nm\\_PncBitVectorRxIndication](#page-66-17).c*[\(RS\\_Nm\\_02517,](#page-15-3) [RS\\_Nm\\_-](#page-15-9)*

Note: The PNSR bit shall be evaluated only if [CanNmSynchronizedPncShutdow-](#page-93-1)

<span id="page-37-5"></span>**[SWS\_CanNm\_00503]** dIf [CanNmPnEnabled](#page-91-0) is set to TRUE and [Nm\\_PncBitVec](#page-66-17)[torRxIndication](#page-66-17) was called, a received NM PDU shall only be considered for fur-

• [CanNmAllNmMessagesKeepAwake](#page-83-0) is required to enable a gateway to stay

• If PN availability was not confirmed by CanSM, all PNC requests are considered as relevant and therefore the Nm restarts the NM-Timeout Timer when receiving

38 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-37-0"></span>**7.11.1 Rx Handling of NM PDUs**

shall be disabled.c*[\(RS\\_Nm\\_02517\)](#page-15-3)*

is set to 0

*[02527,](#page-15-9) [RS\\_Nm\\_02565\)](#page-16-7)*

[nEnabled](#page-93-1) is set to TRUE.

ther processing under the following conditions:

c*[\(RS\\_Nm\\_02517,](#page-15-3) [RS\\_Nm\\_02527\)](#page-15-9)*

awake on any kind of NM-PDU.

Note:

• [CanNmAllNmMessagesKeepAwake](#page-83-0) is set to TRUE OR

• [CanNm\\_ConfirmPnAvailability](#page-64-3) has not been called yet OR

• the output value of RelevantPncRequestDetectedPtr is set to TRUE

tial networking.c*[\(RS\\_Nm\\_02517,](#page-15-3) [RS\\_Nm\\_02527\)](#page-15-9)*

ignore the received NM-PDU.c*[\(RS\\_Nm\\_02517,](#page-15-3) [RS\\_Nm\\_02527\)](#page-15-9)*

ceived NM-PDU is set to 1 and one of the following pre-conditions is valid:

• [CanNmSynchronizedPncShutdownEnabled](#page-93-1) is set to FALSE

a NM-PDU. This is required to allow a malfunctioning partial network depending hardware (e.g. PN capable CAN transceiver) to shut down synchronously with

• As consequence of [\[SWS\\_CanNm\\_00503\]](#page-37-5), a NM PDU is not considered for further processing if not all messages shall keep the ECU awake and the PN avail-

ability was confirmed but no relevant PNC bit vector was detected.

Byte 0 Byte 1 Byte 2 Byte 3 Byte 4 Byte 5 Byte 6 Byte 7

0x40 0x00 0xFF 0xFF 0x12 0x8E 0x80 0x01

**Table 7.3: Example NM PDU containing relevant PNC bit vector**

<span id="page-38-0"></span>**[SWS\_CanNm\_00461]** dIf [CanNmSynchronizedPncShutdownEnabled](#page-93-1) is set to TRUE, when a NM PDU is received where PNI bit and PNSR bit are 1 and the corresponding ComMChannel configured via [CanNmComMNetworkHandleRef](#page-94-2) is actively coordinated (ComMPncGatewayType set to COMM\_GATEWAY\_TYPE\_ACTIVE), CanNm module shall report the runtime error [CANNM\\_E\\_INVALID\\_PN\\_SYNC\\_SHUT-](#page-43-9)[DOWN\\_REQUEST](#page-43-9) to DET, ignore the PNSR bit and handle the PDU as usual NM PDU.c

Note: The handling should support the robustness of the PN regarding a synchronized

**[SWS\_CanNm\_00504]** dIf [CanNmSynchronizedPncShutdownEnabled](#page-93-1) is TRUE, the PNI bit in the received NM-PDU is set to 1 and the PNSR bit is set to 1, CanNm module shall extract the PNC bit vector from the received NM-PDU according to the partial network configuration (NmPncBitVectorOffset and NmPncBitVector-Length of the corresponding NM-channel) and forward the PNC bit vector by calling

Note: PNSR Bit set to 1 is only possible if a synchronized PNC shutdown is requested. A synchronized PNC shutdown should be handled across the PN topology. Therefore, it is assumed that either all coordinators have the synchronized PNC shutdown enabled

39 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

the remaining network.

• [CanNmPduCbvPosition](#page-90-1) = 0

• [CanNmPduNidPosition](#page-90-0) = 1

• NmPncBitVectorOffset = 4

• NmPncBitVectorLength = 4

• Calculated length of user data range = 2

Byte 2 and Byte 3 of the NM PDU contain user data and

CBV NID User Data PNC bit vector

shutdown handling, if the NM of an ECU is malfunction.

[Nm\\_ForwardSynchronizedPncShutdown](#page-66-18).c*()*

Byte 4 to Byte 7 of the NM PDU contain the PNC bit vector:

Example:

*[\(RS\\_Nm\\_02544\)](#page-15-10)*

or all coordinators have the synchronized PNC shutdown disabled. A mixture of both

<span id="page-39-1"></span>**[SWS\_CanNm\_00413]** dIf [CanNmPnEnabled](#page-91-0) is TRUE the CanNm module shall set

<span id="page-39-2"></span>**[SWS\_CanNm\_00414]** dIf [CanNmPnEnabled](#page-91-0) is FALSE the CanNm module shall set the value of the transmitted PNI bit always to 0.c*[\(RS\\_Nm\\_02517,](#page-15-3) [RS\\_Nm\\_02519\)](#page-15-4)*

<span id="page-39-4"></span>**[SWS\_CanNm\_00515]** dIf [CanNmGlobalPnSupport](#page-76-1) is set to TRUE, the CanNm module shall store the latest PNC bit vector per NM-channel everytime the PNC bit vector has been fetched from the Nm modul via call of [Nm\\_PncBitVectorTxIndi-](#page-66-19)

<span id="page-39-5"></span>**[SWS\_CanNm\_00516]** dIf [CanNmGlobalPnSupport](#page-76-1) is set to TRUE, a NM-PDU has been transmitted on a NM-Channel and [CanNm\\_TxConfirmation](#page-62-4) is called with result [E\\_OK](#page-46-6) for this NM-PDU, then the CanNm shall forward the confirmation to Nm by calling [Nm\\_PncBitVectorTxConfirmation](#page-66-20) with the stored PNC bit vector (see [\[SWS\\_CanNm\\_00515\]](#page-39-4)) for this NM-channel with result set to [E\\_OK](#page-46-6).c*[\(RS\\_Nm\\_02571\)](#page-16-8)*

Note: The confirmation towards the Nm is always performed, independent of the reason for transmission of a NM-PDU (e.g. cyclic NM-PDU transmitted with [CanNmMsg-](#page-87-3)

<span id="page-39-6"></span>**[SWS\_CanNm\_00517]** dIf [CanNmGlobalPnSupport](#page-76-1) is set to TRUE, a NM-PDU has been transmitted on a NM-Channel and [CanNm\\_TxConfirmation](#page-62-4) is called with result [E\\_NOT\\_OK](#page-46-7) or the transmission request for this NM-PDU was not accepted ([CanIf\\_-](#page-66-7) [Transmit](#page-66-7) returned [E\\_NOT\\_OK](#page-46-7)) for this NM-PDU, then the CanNm module shall forward the confirmation to Nm by calling [Nm\\_PncBitVectorTxConfirmation](#page-66-20) with the stored PNC bit vector (see [\[SWS\\_CanNm\\_00515\]](#page-39-4)) for this NM-Channel with result set

Note: The call of [Nm\\_PncBitVectorTxConfirmation](#page-66-20) with [E\\_NOT\\_OK](#page-46-7) is used by the Nm module to perform the synchronized PNC shutdown handling if PNC shutdown

<span id="page-39-3"></span>**[SWS\_CanNm\_00518]** dIf [CanNmPnEnabled](#page-91-0) is TRUE and a NM-PDU has to be transmitted (either as cylic NM-PDU transmitted with [CanNmMsgCycleTime](#page-87-3) (see [\[SWS\\_CanNm\\_00512\]](#page-29-2)) or as PN shutdown message), the CanNm module shall additionally fetch the PNC bit vector by calling [Nm\\_PncBitVectorTxIndication](#page-66-19) and copy the PNC bit vector with respect to NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NM-channel to the NM-PDU before re-

40 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

questing the transmission of the NM-PDU.c*[\(RS\\_Nm\\_02517,](#page-15-3) [RS\\_Nm\\_02519\)](#page-15-4)*

[CycleTime](#page-87-3) or NM-PDU transmitted as PN shutdown message).

would lead to an unsynchronized PNC shutdown, which has to be avoided.

the value of the transmitted PNI bit to 1.c*[\(RS\\_Nm\\_02517,](#page-15-3) [RS\\_Nm\\_02519\)](#page-15-4)*

Note: The usage of the CBV is mandatory in case Partial Networking is used.

<span id="page-39-0"></span>**7.11.2 Tx Handling of NM PDUs**

[cation](#page-66-19).c*[\(RS\\_Nm\\_02571\)](#page-16-8)*

to [E\\_NOT\\_OK](#page-46-7).c*[\(RS\\_Nm\\_02571\)](#page-16-8)*

handling is configured.

Note:

• The transmission of a NM-PDU has to consider user data if the usage of user

• PNC bit vector is always fetched up front to a transmission request independent if CanIfTxPduTriggerTransmit is set to TRUE or FALSE. This should ensure to re-start the PN reset timer of the affected PNC in the Nm on a transmission

<span id="page-40-3"></span>**[SWS\_CanNm\_00519]** dIf [CanNmSynchronizedPncShutdownEnabled](#page-93-1) is set to TRUE, the transmission of PN shutdown messages is active for this NM-Channel and no transmission confirmation of a previous call to transmit a NM-PDU as PN shutdown message on this NM-Channel is pending, then the CanNm module shall request in the next main function call a transmission of a NM-PDU as PN shutdown message by

Note: Transmission of PNC shutdown message is processed with higher priority, due to [\[SWS\\_CanNm\\_00513\]](#page-29-0). Cyclic NM messages are not transmitted in the same main function as the synchronized PNC shutdown message. They are delayed to the next mainfunction cycle as long as synchronized PNC shutdown requests are pending.

All internal PNC requests are maintained by ComM. ComM forwards the aggregated internal PNC requests per channel as PNC bit vector to Nm. This PNC bit vector carries the so-called "Internal Request Array". The CanNm has to retrieve the latest IRA from Nm every time an NM PDU is transmitted. Nm provides the IRA information to CanNm and updates the PNC reset timer (each time a relevant PNC is transmitted, the PNC

Note: For all configured NM-channel where [CanNmPnEnabled](#page-91-0) is set TRUE, the CanNm will call [Nm\\_PncBitVectorTxIndication\(<NM-channel>, < buffer](#page-66-19)

[nal PNC requests>\)](#page-66-19) (see [\[SWS\\_CanNm\\_00518\]](#page-39-3), [\[SWS\\_CanNm\\_00521\]](#page-61-2) and [\[SWS\\_CanNm\\_00523\]](#page-62-3)) to indicate the transmission and to retrieve the current internal PNC requests as PNC bit vector with respect to the configured NmPncBitVector-Length. The CanNm will copy received internal PNC requests to the PNC bit vector

<span id="page-40-1"></span>**7.11.4 Spontaneous Transmission of NM PDUs via [CanNm\\_NetworkRequest](#page-49-3)**

Repeat Message State.c*[\(RS\\_Nm\\_02517,](#page-15-3) [RS\\_Nm\\_02528\)](#page-15-13)*

<span id="page-40-2"></span>**[SWS\_CanNm\_00444]** dIf [CanNm\\_NetworkRequest](#page-49-3) is called, [CanNmPnHandle-](#page-91-1)[MultipleNetworkRequests](#page-91-1) is TRUE and CanNm is in Ready Sleep State, Normal Operation State or Repeat Message State, CanNm shall change to or restart the

41 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[to store the unfiltered PNC bit vector of aggregated inter-](#page-66-19)

calling [CanIf\\_Transmit](#page-66-7).c*[\(RS\\_Nm\\_02540,](#page-15-11) [RS\\_Nm\\_02548,](#page-15-12) [RS\\_Nm\\_02572\)](#page-16-5)*

<span id="page-40-0"></span>**7.11.3 Handling of Internal Requested Partial Network Clusters**

data is configured. Please refer to [subsection](#page-32-2) [7.9.2](#page-32-2) User Data.

request.

reset timer is re-started).

bytes of the NM-PDU.

Note: If [CanNmPnHandleMultipleNetworkRequests](#page-91-1) is set to TRUE the CanNm

Note: The PNC Control Module (e.g. ComM) is responsible to call [CanNm\\_Net-](#page-49-3)

Depending on configuration the CanNm will evaluate the confirmation function that a Network Management PDU has been successfully transmitted or not. CanNm will monitor these confirmations and alarm the upper layers if a transmission confirmation is received with result [E\\_NOT\\_OK](#page-46-7) or not received within a specific amount of time. Timeout Monitoring is required for Partial Networking to ensure that the first message gets acknowledged when all ECUs on the network use Partial Network transceivers. Otherwise CanSM is informed and will restart CAN Driver (see also SWS CanSM [\[12\]](#page-9-14)).

**[SWS\_CanNm\_00073]** dIf [CanNmPassiveModeEnabled](#page-77-1) is set to TRUE or [CanNmImmediateTxconfEnabled](#page-77-0) is set to TRUE CanNm shall not perform transmission error handling and omit the requirements [\[SWS\\_CanNm\\_00061\]](#page-24-4), [\[SWS\\_CanNm\\_00064\]](#page-41-1), [\[SWS\\_CanNm\\_00065\]](#page-41-2), [\[SWS\\_CanNm\\_00066\]](#page-41-3) and

Rationale: Transmission error handling makes only sense if a node is allowed to transmit Network Management PDUs and the real confirmation from the CanIf is evaluated.

<span id="page-41-1"></span>**[SWS\_CanNm\_00064]** dIf [CanNmGlobalPnSupport](#page-76-1) is set to TRUE and [CanNmMsg-](#page-88-1)[TimeoutTime](#page-88-1) is defined and CanNm requests the transmission of a NM PDU (call of [CanIf\\_Transmit](#page-66-7)) then CanNm shall start the NM Message Tx Timeout Timer with

<span id="page-41-2"></span>**[SWS\_CanNm\_00065]** dIf [CanNmGlobalPnSupport](#page-76-1) is set to TRUE and [CanNmMs](#page-88-1)[gTimeoutTime](#page-88-1) is defined and [CanNm\\_TxConfirmation](#page-62-4) is called then CanNm shall

<span id="page-41-3"></span>**[SWS\_CanNm\_00066]** dIf [CanNm\\_TxConfirmation](#page-62-4) is called with result [E\\_NOT\\_OK](#page-46-7) or if [CanNmGlobalPnSupport](#page-76-1) is set to TRUE and NM Message Tx Timeout Timer has expired then CanNm shall call the function [Nm\\_TxTimeoutException](#page-66-21).c*[\(RS\\_-](#page-14-4)*

<span id="page-41-4"></span>**[SWS\_CanNm\_00446]** dIf [CanNmGlobalPnSupport](#page-76-1) is set to TRUE and NM Message Tx Timeout Timer has expired then CanNm shall call the function [CanSM\\_Tx-](#page-66-22)

42 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

feature 'Immediate Transmission' is mandatory.

[workRequest](#page-49-3) if the PNC request bits changes.

<span id="page-41-0"></span>**7.12 Transmission Error Handling**

[CanNmMsgTimeoutTime](#page-88-1).c*[\(RS\\_Nm\\_00137\)](#page-14-4)*

[TimeoutException](#page-66-22).c*[\(RS\\_Nm\\_00137\)](#page-14-4)*

stop the NM Message Tx Timeout Timer.c*[\(RS\\_Nm\\_00137\)](#page-14-4)*

[\[SWS\\_CanNm\\_00446\]](#page-41-4).c*()*

*[Nm\\_00137\)](#page-14-4)*

<span id="page-42-0"></span>**7.13 Functional requirements on CanNm API**

and callout are only needed once the first time the node received it.

*[\(RS\\_Nm\\_00153\)](#page-14-6)*

compilation time.c*()*

BSW modules.

<span id="page-42-1"></span>**7.14 Error Classification**

the respective subsections below.

<span id="page-42-7"></span><span id="page-42-6"></span><span id="page-42-5"></span><span id="page-42-4"></span><span id="page-42-2"></span>**7.14.1 Development Errors**

CanNm initialization has failed, e.g. selected

DeInit API service called when not all CAN

configuration set doesn't exist.

networks are in Bus Sleep mode

c*()*

<span id="page-42-3"></span>**[SWS\_CanNm\_00014]** dIf [CanNmRepeatMsgIndEnabled](#page-92-2) is set to TRUE and the Repeat Message Request bit is received CanNm module shall call the callout function [Nm\\_RepeatMessageIndication](#page-66-23) only the first time until Repeat Message State has been left again. In case the Partial Network Learning Bit is also received with value 1 and [CanNmDynamicPncToChannelMappingEnabled](#page-86-0) is set to TRUE the parameter pnLearningBitSet shall be set to TRUE in this function call, otherwise to FALSE.c

Note: When Repeat Message Bit is received NM will enter or restart Repeat Message State, but the bits will still be received as requestor will send until he leaves Repeat Message State to be fault-tolerant regarding possible loss of messages. State Change

**[SWS\_CanNm\_00086]** dIf [CanNmUserDataEnabled](#page-78-1) is enabled but no user data bytes are available, the CanNm module shall raise an error during configuration or

Section "Error Handling" of the document [\[4\]](#page-9-6) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

**[SWS\_CanNm\_00316] Definiton of development errors in module CanNm** d

Null pointer has been passed as an argument CANNM\_E\_PARAM\_POINTER 0x12

43 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

*Type of error Related error code Error value* API service used without module initialization CANNM\_E\_UNINIT 0x01 API service called with wrong channel handle CANNM\_E\_INVALID\_CHANNEL 0x02 API service called with wrong PDU-ID CANNM\_E\_INVALID\_PDUID 0x03

CANNM\_E\_INIT\_FAILED 0x05

CANNM\_E\_NOT\_IN\_BUS\_SLEEP 0x13

CANNM\_E\_NETWORK\_TIMEOUT 0x11

CANNM\_E\_INVALID\_PN\_SYNC\_SHUTDOWN\_

<span id="page-43-9"></span><span id="page-43-8"></span><span id="page-43-7"></span><span id="page-43-0"></span>**7.14.2 Runtime Errors**

NM-Timeout Timer has abnormally expired outside of the Ready Sleep State; it may happen: (1) because of Bus-Off state,(2)if some ECU requests bus communication or node detection shortly before the NM-Timeout Timer expires so that a Network Management PDU can not be transmitted in time; this race condition applies to

A NM message with PN Shutdown Request Bit was received on a channel that is actively coordinated by the ComM PNC Gateway.

<span id="page-43-1"></span>**7.14.3 Transient Faults**

There are no transient faults.

<span id="page-43-2"></span>**7.14.4 Production Errors**

There are no production errors.

<span id="page-43-5"></span>**7.16 Application notes**

<span id="page-43-6"></span>**7.16.1 Wakeup notification**

<span id="page-43-3"></span>**7.14.5 Extended Production Errors**

There are no extended production errors.

<span id="page-43-4"></span>**7.15 Scheduling of the main function**

event-triggered systems

c*()*

**[SWS\_CanNm\_00317] Definiton of runtime errors in module CanNm** d

*Type of error Related error code Error value* Reception of NM PDUs in Bus-Sleep Mode. CANNM\_E\_NET\_START\_IND 0x04

REQUEST

For details refer to the chapter 8.5 "Scheduled functions" in SWS\_BSWGeneral [\[4\]](#page-9-6).

Wakeup notification is defined in detail in the ECU State Manager specification.

44 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

AUTOSAR CP R23-11

0x20

[\[SWS\\_CanNm\\_00098\]](#page-18-7) [\[SWS\\_CanNm\\_00099\]](#page-18-3) [\[SWS\\_CanNm\\_00101\]](#page-19-6) [\[SWS\\_CanNm\\_00109\]](#page-21-8) [\[SWS\\_CanNm\\_00117\]](#page-20-6) [\[SWS\\_CanNm\\_00174\]](#page-35-2) [\[SWS\\_CanNm\\_00179\]](#page-35-3) [\[SWS\\_CanNm\\_00193\]](#page-19-3) [\[SWS\\_CanNm\\_00194\]](#page-20-2) [\[SWS\\_CanNm\\_00206\]](#page-18-8)

[\[SWS\\_CanNm\\_00051\]](#page-30-4) [\[SWS\\_CanNm\\_00061\]](#page-24-4) [\[SWS\\_CanNm\\_00069\]](#page-31-2) [\[SWS\\_CanNm\\_00173\]](#page-34-7) [\[SWS\\_CanNm\\_00178\]](#page-35-1) [\[SWS\\_CanNm\\_00512\]](#page-29-2)

[\[SWS\\_CanNm\\_00066\]](#page-41-3)

<span id="page-44-0"></span>**7.16.2 Coordination of coupled networks**

[Nm\\_SynchronizationPoint](#page-66-24) is not supported.

<span id="page-44-1"></span>**7.17 Summary of CanNm Timing Requirements**

section does not require any specific way of implementation

Type of timing Requirements

<span id="page-44-2"></span>**7.18 UML State chart diagram**

transitions in blue.

ration parameter).c*()*

**[SWS\_CanNm\_00185]** dSupport of bus synchronization on demand shall be statically configurable with use of the [CanNmBusSynchronizationEnabled](#page-74-2) switch (configu-

Note: Since the shutdown of CanNm can be done at any time, the call of the API

This section gives a summary of the CanNm timing requirements. Please note that this chapter is a summary only and does not replace or act as requirement. Moreover this

Nm timeout related [\[SWS\\_CanNm\\_00061\]](#page-24-4) [\[SWS\\_CanNm\\_00096\]](#page-18-6)

Tx confirmation timeout related [\[SWS\\_CanNm\\_00064\]](#page-41-1) [\[SWS\\_CanNm\\_00065\]](#page-41-2)

NmPdu transmission related [\[SWS\\_CanNm\\_00005\]](#page-28-2) [\[SWS\\_CanNm\\_00040\]](#page-30-3)

Remote sleep indication related [\[SWS\\_CanNm\\_00175\]](#page-35-4) [\[SWS\\_CanNm\\_00180\]](#page-35-5)

The following figure shows an UML state diagram with respect to the API specification. Mode change related transitions are denoted in green, error handling related transitions in red and optional node detection / Dynamic PNC-to-channel-mapping related

45 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

Ready Sleep State

Repeat Message Bit received || CanNm\_RepeatMessageRequest(); /Start Repeat Message Timer;

expired

Network Mode

/ Start NM-Timeout Timer; Start Repeat Message Timer; Nm\_NetworkMode();

Bus-Sleep Mode Prepare Bus-Sleep Mode

Wait Bus-Sleep Timer has

/ Nm\_BusSleepMode();

expired

CanNm\_RxIndication();

CanNm\_NetworkRequest(); / Start NM-Timeout Timer; Start Repeat Message Timer; Nm\_NetworkMode();

CanNm\_NetworkRequest()

/Start Repeat Message Timer

TRUE]

[CanNmPnHandleMultipleNetworkRequests ==

Tx Timeout Timer has

/Nm\_TxTimeoutException();

CanNm\_PassiveStartUp();

Network Mode

PowerOff

PowerOff

Partial Network Learning + Repeat Message Bit Received || CanNm\_PnLearningRequest; /Start Repeat Message Timer;

Repeat Message State

Repeat Message Timer has expired;

entry / Stop Bus Load Reduction

Repeat Message

CanNm\_NetworkRequest();

FALSE]

[CanNmPnHandleMultipleNetworkRequests ==

CanNm\_NetworkRelease();

**Figure 7.1: CanNm Algorithm**

46 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[Network Requested] [Network Released]

Normal Operation State

expired

Repeat Message Bit Received || CanNm\_RepeatMessageRequest(); /Start Repeat Message Timer;

CanNm\_PassiveStartup();

CanNm\_NetworkRequest(); CanNm\_RxIndication();

CanNm\_TxConfirmation(Result: E\_OK); / Start NM-Timeout Timer;

Tx Timeout Timer has

/Nm\_TxTimeoutException();

entry / Start Bus Load Reduction

NM-Timeout Timer has

expired / Start NM-Timeout Timer;

NM-Timeout Timer has expired / Start NM-Timeout Timer;

PowerOn

CanNm\_DeInit()

/Nm\_NetworkStartIndication();

CanNm\_RxIndication(); / Start NM-Timeout Timer;

CanNm\_Init() /Initialization of CanNm

AUTOSAR CP R23-11

NM-Timeout Timer has expired / Start Wait Bus-Sleep Timer; Nm\_PrepareBusSleepMode();

**[SWS\_CanNm\_00189]** dThe CanNm module shall not return development errors by API functions; in case of a development error, the execution of the respective API

**[SWS\_CanNm\_00190]** dThe CanNm module shall not return production errors by API functions; in case of a production error, the execution of the respective API function

<span id="page-46-3"></span>**[SWS\_CanNm\_00192]** dWhen a CanNm service with an invalid network handle is called, the called function shall not be executed and it shall return [E\\_NOT\\_OK](#page-46-7) to the calling function if applicable. If development error detection is enabled ([CanNmDevEr](#page-75-2)[rorDetect](#page-75-2) is set to TRUE) the corresponding error [CANNM\\_E\\_INVALID\\_CHANNEL](#page-42-4)

Note: The network handle is invalid if it is different from allowed configured values.

<span id="page-46-5"></span>**[SWS\_CanNm\_00507]** dWhen a Null pointer has been passed to a CanNm service, the called function shall not be executed and it shall return [E\\_NOT\\_OK](#page-46-7) to the calling function if applicable. If development error detection is enabled ([CanNmDevErrorDe](#page-75-2)[tect](#page-75-2) is set to TRUE) the corresponding error [CANNM\\_E\\_PARAM\\_POINTER](#page-42-5) shall be

<span id="page-46-4"></span>**[SWS\_CanNm\_00195]** dWhen a CanNm service with an invalid PDU ID is called, the called function shall not be executed and it shall return [E\\_NOT\\_OK](#page-46-7) to the calling function if applicable. If development error detection is enabled ([CanNmDevErrorDetect](#page-75-2) is set to TRUE) the corresponding error [CANNM\\_E\\_INVALID\\_PDUID](#page-42-6) shall be reported to

<span id="page-46-2"></span>**[SWS\_CanNm\_00244]** dThe CanNm module shall reject the execution of a service

AUTOSAR CanNm API consists of services, which are CAN specific and can be called whenever they are required; each service apart from [CanNm\\_Init](#page-47-4) refers to one NM

47 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

called with an invalid parameter and shall inform the DET.c*[\(SRS\\_BSW\\_00323\)](#page-16-10)*

<span id="page-46-15"></span><span id="page-46-14"></span><span id="page-46-13"></span><span id="page-46-12"></span><span id="page-46-11"></span><span id="page-46-10"></span><span id="page-46-9"></span><span id="page-46-8"></span><span id="page-46-7"></span><span id="page-46-6"></span>In this chapter all types included from the following modules are listed:

function shall be aborted and [E\\_NOT\\_OK](#page-46-7) shall be returned, if applicable.c*()*

shall be aborted and [E\\_NOT\\_OK](#page-46-7) shall be returned, if applicable.c*()*

shall be reported to DET.c*[\(SRS\\_BSW\\_00350\)](#page-16-9)*

reported to DET.c*[\(SRS\\_BSW\\_00350\)](#page-16-9)*

DET.c*[\(SRS\\_BSW\\_00350\)](#page-16-9)*

<span id="page-46-1"></span>**8.1 Imported types**

channel only.

<span id="page-46-0"></span>**8 API specification**

**[SWS\_CanNm\_00245] Definition of imported datatypes of module CanNm** d

ComStack\_Types.h [NetworkHandleType](#page-46-8)

ComStack\_Types.h [PduIdType](#page-46-9) ComStack\_Types.h [PduInfoType](#page-46-10)

ComStack\_Types.h [PduLengthType](#page-46-11)

NmStack\_types.h [Nm\\_StateType](#page-46-13)

**[SWS\_CanNm\_00447] Definition of datatype CanNm\_ConfigType** d

Std\_Types.h [Std\\_VersionInfoType](#page-46-15)

For further details of these types refer to the according specifications [\[13\]](#page-9-15), [\[2\]](#page-9-4) and [\[14\]](#page-9-16).

*Description* This type shall contain at least all parameters that are post-build able according to chapter 10.

<span id="page-47-4"></span>[const CanNm\\_ConfigType\\*](#page-47-5) cannmConfigPtr

5

48 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

*Module Header File Imported Type*

Nm NmStack\_types.h [Nm\\_ModeType](#page-46-12)

Std Std\_Types.h [Std\\_ReturnType](#page-46-14)

<span id="page-47-5"></span>implementation specific *Type* –

*Comment* –

**[SWS\_CanNm\_00208] Definition of API function CanNm\_Init** d

ComStack\_Types

<span id="page-47-0"></span>**8.2 Type definitions**

<span id="page-47-1"></span>**8.2.1 [CanNm\\_ConfigType](#page-47-5)**

*Kind* Structure

*Available via* CanNm.h

<span id="page-47-2"></span>**8.3 Function definitions**

*Service Name* CanNm\_Init

*Sync/Async* Synchronous

*Service ID [hex]* 0x00

*Syntax* void CanNm\_Init (

)

<span id="page-47-3"></span>**8.3.1 [CanNm\\_Init](#page-47-4)**

*Elements*

c*()*

*Name* CanNm\_ConfigType

c*()*

4

**[SWS\_CanNm\_00253]** dCaveats of [CanNm\\_Init](#page-47-4): The function [CanNm\\_Init](#page-47-4) has to

Note: General behavior and constraints on de-initialization functions are specified by [SWS\_BSW\_00152], [SWS\_BSW\_00072], [SWS\_BSW\_00232], and [SWS\_BSW\_-

Caveat: Caller of the [CanNm\\_DeInit](#page-48-3) function has to ensure all CAN networks are in

<span id="page-48-2"></span>**[SWS\_CanNm\_00352]** dIf development error detection for the CanNm module is enabled: The function [CanNm\\_DeInit](#page-48-3) shall raise the error [CANNM\\_E\\_NOT\\_IN\\_BUS\\_-](#page-42-7) [SLEEP](#page-42-7) if not all CAN networks are in Bus Sleep mode.c*[\(SRS\\_BSW\\_00369,](#page-16-12) [SRS\\_-](#page-16-9)*

49 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

*Parameters (in)* cannmConfigPtr Pointer to a selected configuration structure

<span id="page-48-1"></span>**[SWS\_CanNm\_91002] Definition of API function CanNm\_DeInit** d

*Reentrancy* Non Reentrant

*Description* Initialize the CanNm module.

be called after initialization of the CanIf.c*()*

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanNm.h

<span id="page-48-0"></span>**8.3.2 [CanNm\\_DeInit](#page-48-3)**

*Service ID [hex]* 0x10

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanNm.h

c*[\(SRS\\_BSW\\_00336\)](#page-16-11)*

the Bus Sleep mode.

*[BSW\\_00350\)](#page-16-9)*

00233].

*Service Name* CanNm\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void CanNm\_DeInit (

<span id="page-48-3"></span>void )

*Description* De-initializes the CanNm module.

c*()*

[E\\_NOT\\_OK](#page-46-7): Passive startup of network management has failed

[E\\_NOT\\_OK](#page-46-7): Requesting of network has failed

<span id="page-49-0"></span>**8.3.3 [CanNm\\_PassiveStartUp](#page-49-2)**

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

<span id="page-49-1"></span>**8.3.4 [CanNm\\_NetworkRequest](#page-49-3)**

*Service Name* CanNm\_NetworkRequest

)

*Syntax* [Std\\_ReturnType](#page-46-14) CanNm\_NetworkRequest (

*Reentrancy* Reentrant (but not for the same NM-channel)

*Return value* [Std\\_ReturnType](#page-46-14) [E\\_OK](#page-46-6): No error

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Request the network, since ECU needs to communicate on the bus.

**[SWS\_CanNm\_00255]** dThe function [CanNm\\_NetworkRequest](#page-49-3) shall change the

50 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

is initialized correctly.c*()*

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

Network state to 'requested'.c*()*

c*()* ()

*Sync/Async* Asynchronous

c*()*

*Sync/Async* Asynchronous

*Service Name* CanNm\_PassiveStartUp

)

*Syntax* [Std\\_ReturnType](#page-46-14) CanNm\_PassiveStartUp (

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* [Std\\_ReturnType](#page-46-14) [E\\_OK](#page-46-6): No error

*Parameters (in)* nmChannelHandle Identification of the NM-channel

Caveats: CanNm is initialized correctly.

**[SWS\_CanNm\_00211] Definition of API function CanNm\_PassiveStartUp** d

<span id="page-49-2"></span>[NetworkHandleType](#page-46-8) nmChannelHandle

*Description* Passive startup of the AUTOSAR CAN NM. It triggers the transition from Bus-Sleep Mode or

**[SWS\_CanNm\_00254]** dCaveats of [CanNm\\_PassiveStartUp](#page-49-2): The CanNm module

**[SWS\_CanNm\_00213] Definition of API function CanNm\_NetworkRequest** d

<span id="page-49-3"></span>[NetworkHandleType](#page-46-8) nmChannelHandle

Prepare Bus Sleep Mode to the Network Mode in Repeat Message State.

[E\\_NOT\\_OK](#page-46-7): Releasing of network has failed

**[SWS\_CanNm\_00256]** dCaveats of [CanNm\\_NetworkRequest](#page-49-3): The CanNm module

**[SWS\_CanNm\_00257]** dConfiguration of [CanNm\\_NetworkRequest](#page-49-3): Optional (Only

**[SWS\_CanNm\_00214] Definition of API function CanNm\_NetworkRelease** d

<span id="page-50-3"></span>[NetworkHandleType](#page-46-8) nmChannelHandle

available if [CanNmPassiveModeEnabled](#page-77-1) is not defined).c*()*

*Syntax* [Std\\_ReturnType](#page-46-14) CanNm\_NetworkRelease (

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* [Std\\_ReturnType](#page-46-14) [E\\_OK](#page-46-6): No error

*Parameters (in)* nmChannelHandle Identification of the NM-channel

available if [CanNmPassiveModeEnabled](#page-77-1) is not defined)c*()*

*Syntax* [Std\\_ReturnType](#page-46-14) CanNm\_DisableCommunication (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

<span id="page-50-1"></span>**8.3.6 [CanNm\\_DisableCommunication](#page-50-2)**

*Service Name* CanNm\_DisableCommunication

)

*Reentrancy* Reentrant (but not for the same NM-channel)

*Description* Release the network, since ECU doesn't have to communicate on the bus.

**[SWS\_CanNm\_00259]** dCaveats of [CanNm\\_NetworkRelease](#page-50-3): The CanNm module

**[SWS\_CanNm\_00260]** dConfiguration of [CanNm\\_NetworkRelease](#page-50-3): Optional (Only

**[SWS\_CanNm\_00215] Definition of API function CanNm\_DisableCommunication**

<span id="page-50-2"></span>5

51 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[NetworkHandleType](#page-46-8) nmChannelHandle

is initialized correctly.c*()*

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

is initialized correctly.c*()*

*Service ID [hex]* 0x0c

*Sync/Async* Asynchronous

c*()*

d

*Sync/Async* Asynchronous

<span id="page-50-0"></span>**8.3.5 [CanNm\\_NetworkRelease](#page-50-3)**

*Service Name* CanNm\_NetworkRelease

)

[E\\_NOT\\_OK](#page-46-7): Disabling of NM PDU transmission ability has failed

[E\\_NOT\\_OK](#page-46-7): Enabling of NM PDU transmission ability has failed

4

*Description* Disable the NM PDU transmission ability due to a ISO14229 Communication Control (28hex)

**[SWS\_CanNm\_00261]** dCaveats of [CanNm\\_DisableCommunication](#page-50-2): The CanNm

**[SWS\_CanNm\_00262]** dConfiguration of [CanNm\\_DisableCommunication](#page-50-2): Op-

**[SWS\_CanNm\_00172]** dThe service [CanNm\\_DisableCommunication](#page-50-2) shall return

**[SWS\_CanNm\_00216] Definition of API function CanNm\_EnableCommunication**

*Description* Enable the NM PDU transmission ability due to a ISO14229 Communication Control (28hex)

<span id="page-51-1"></span>**[SWS\_CanNm\_00176]** dThe service [CanNm\\_EnableCommunication](#page-51-2) shall enable the Network Management PDU transmission ability if the Network Management PDU

**[SWS\_CanNm\_00177]** dThe service [CanNm\\_EnableCommunication](#page-51-2) shall return

52 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[E\\_NOT\\_OK](#page-46-7) if the Network Management PDU transmission ability is enabled.c*()*

<span id="page-51-2"></span>[NetworkHandleType](#page-46-8) nmChannelHandle

tional (Only available if [CanNmComControlEnabled](#page-74-1) is set to TRUE)c*()*

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

module is initialized correctly.c*()*

c*()*

d

c*()*

*Return value* [Std\\_ReturnType](#page-46-14) [E\\_OK](#page-46-6): No error

[E\\_NOT\\_OK](#page-46-7), if the current mode is not Network Mode.c*()*

*Syntax* [Std\\_ReturnType](#page-46-14) CanNm\_EnableCommunication (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

<span id="page-51-0"></span>**8.3.7 [CanNm\\_EnableCommunication](#page-51-2)**

*Service Name* CanNm\_EnableCommunication

)

*Reentrancy* Reentrant (but not for the same NM-channel)

*Return value* [Std\\_ReturnType](#page-46-14) [E\\_OK](#page-46-6): No error

service

transmission ability is disabled.c*[\(RS\\_Nm\\_02512\)](#page-15-8)*

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

*Sync/Async* Asynchronous

service

**[SWS\_CanNm\_00295]** dThe service [CanNm\\_EnableCommunication](#page-51-2) shall return

**[SWS\_CanNm\_00263]** dCaveats of [CanNm\\_EnableCommunication](#page-51-2): The CanNm

**[SWS\_CanNm\_00264]** dConfiguration of [CanNm\\_EnableCommunication](#page-51-2): Optional

[E\\_NOT\\_OK](#page-46-7), if the current mode is not Network Mode.c*()*

*Syntax* [Std\\_ReturnType](#page-46-14) CanNm\_SetUserData (

*Reentrancy* Reentrant (but not for the same NM-channel)

*Return value* [Std\\_ReturnType](#page-46-14) [E\\_OK](#page-46-6): No error

*Description* Set user data for NM PDUs transmitted next on the bus.

(Only available if [CanNmComControlEnabled](#page-74-1) is set to TRUE).c*()*

**[SWS\_CanNm\_00217] Definition of API function CanNm\_SetUserData** d

<span id="page-52-1"></span>[NetworkHandleType](#page-46-8) nmChannelHandle,

nmUserDataPtr Pointer where the user data for the next transmitted NM PDU

[E\\_NOT\\_OK](#page-46-7): Setting of user data has failed

shall be copied from

**[SWS\_CanNm\_00265]** dCaveats of [CanNm\\_SetUserData](#page-52-1): The CanNm module is

**[SWS\_CanNm\_00266]** dConfiguration of [CanNm\\_SetUserData](#page-52-1): Optional (Only available if [CanNmUserDataEnabled](#page-78-1) is set to TRUE and [CanNmPassiveModeEnabled](#page-77-1)

53 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

const uint8\* nmUserDataPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

module is initialized correctly.c*()*

<span id="page-52-0"></span>**8.3.8 [CanNm\\_SetUserData](#page-52-1)**

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

initialized correctly.c*()*

is not defined)c*()*

c*()*

*Sync/Async* Synchronous

*Service Name* CanNm\_SetUserData

)

<span id="page-53-0"></span>**8.3.9 [CanNm\\_GetUserData](#page-53-2)**

*Service ID [hex]* 0x05

*Parameters (inout)* None

*Available via* CanNm.h

<span id="page-53-1"></span>**8.3.10 [CanNm\\_Transmit](#page-53-3)**

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

c*()*

*Sync/Async* Synchronous

*Service Name* CanNm\_Transmit

initialized correctly.c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* CanNm\_GetUserData

)

*Syntax* [Std\\_ReturnType](#page-46-14) CanNm\_GetUserData (

*Return value* [Std\\_ReturnType](#page-46-14) [E\\_OK](#page-46-6): No error

able if [CanNmUserDataEnabled](#page-78-1) is set to TRUE).c*()*

*Syntax* [Std\\_ReturnType](#page-46-14) CanNm\_Transmit (

)

*Description* Requests transmission of a PDU.

<span id="page-53-3"></span>[PduIdType](#page-46-9) TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

uint8\* nmUserDataPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Get user data out of the most recently received NM PDU.

**[SWS\_CanNm\_00218] Definition of API function CanNm\_GetUserData** d

<span id="page-53-2"></span>[NetworkHandleType](#page-46-8) nmChannelHandle,

*Parameters (out)* nmUserDataPtr Pointer where user data out of the most recently received NM

**[SWS\_CanNm\_00267]** dCaveats of [CanNm\\_GetUserData](#page-53-2): The CanNm module is

**[SWS\_CanNm\_00268]** dConfiguration of [CanNm\\_GetUserData](#page-53-2): Optional (Only avail-

**[SWS\_CanNm\_00331] Definition of API function CanNm\_Transmit** d

[const PduInfoType\\*](#page-46-10) PduInfoPtr

*Return value* [Std\\_ReturnType](#page-46-14) [E\\_OK](#page-46-6): Transmit request has been accepted.

54 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

PDU shall be copied to

[E\\_NOT\\_OK](#page-46-7): Getting of user data has failed

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

[E\\_NOT\\_OK](#page-46-7): Transmit request has not been accepted.

**[SWS\_CanNm\_00330]** dIf [CanNmComUserDataSupport](#page-75-0) or [CanNmGlobalPnSup](#page-76-1)[port](#page-76-1) is enabled the CanNm implementation shall provide an API [CanNm\\_Transmit](#page-53-3).c

<span id="page-54-2"></span>**[SWS\_CanNm\_00333]** dIf [CanNmComUserDataSupport](#page-75-0) is enabled and if CanNm is in RepeatMessage state or NormalOperation state and if [CanNm\\_Transmit\(\)](#page-53-3) is called CanNm shall request an additional transmission of the NM PDU with the current

Note: The call of [CanNm\\_Transmit](#page-53-3) request to transmit a NM PDU between the periodic transmissions with the current data (e.g., system bytes, user data and PNC bit

**[SWS\_CanNm\_00219] Definition of API function CanNm\_GetNodeIdentifier** d

*Parameters (out)* nmNodeIdPtr Pointer where node identifier out of the most recently received

handle.

<span id="page-54-1"></span>**[SWS\_CanNm\_00132]** dThe service call [CanNm\\_GetNodeIdentifier](#page-54-3) shall provide the node identifier out of the most recently received Network Management PDU if

**[SWS\_CanNm\_00269]** dCaveats of [CanNm\\_GetNodeIdentifier](#page-54-3): The CanNm

55 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[CanNmNodeIdEnabled](#page-89-2) is set to TRUE.c*[\(RS\\_Nm\\_02506,](#page-14-16) [SRS\\_BSW\\_00483\)](#page-16-3)*

NM PDU shall be copied to

[E\\_NOT\\_OK](#page-46-7): Getting of the node identifier out of the most recently received NM PDU has failed or is not configured for this network

<span id="page-54-3"></span>[NetworkHandleType](#page-46-8) nmChannelHandle,

user data.c*[\(RS\\_Nm\\_02527,](#page-15-9) [SRS\\_BSW\\_00483\)](#page-16-3)*

<span id="page-54-0"></span>**8.3.11 [CanNm\\_GetNodeIdentifier](#page-54-3)**

*Service Name* CanNm\_GetNodeIdentifier

)

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Available via* CanNm.h

module is initialized correctly.c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [Std\\_ReturnType](#page-46-14) CanNm\_GetNodeIdentifier (

uint8\* nmNodeIdPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Get node identifier out of the most recently received NM PDU.

*Return value* [Std\\_ReturnType](#page-46-14) [E\\_OK](#page-46-6): No error

*()*

vector).

[E\\_NOT\\_OK](#page-46-7): Getting of the node identifier of the local node has

failed or is not configured for this network handle.

<span id="page-55-0"></span>**8.3.12 [CanNm\\_GetLocalNodeIdentifier](#page-55-4)**

*Service Name* CanNm\_GetLocalNodeIdentifier

)

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Available via* CanNm.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [Std\\_ReturnType](#page-46-14) CanNm\_GetLocalNodeIdentifier (

uint8\* nmNodeIdPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Return value* [Std\\_ReturnType](#page-46-14) [E\\_OK](#page-46-6): No error

*Description* Get node identifier configured for the local node.

is set to TRUE.c*[\(RS\\_Nm\\_02508,](#page-14-17) [SRS\\_BSW\\_00483\)](#page-16-3)*

CanNm module is initialized correctly.c*()*

<span id="page-55-1"></span>**8.3.13 [CanNm\\_RepeatMessageRequest](#page-55-3)**

*Service Name* CanNm\_RepeatMessageRequest

)

*Reentrancy* Reentrant (but not for the same NM-channel)

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous

*Syntax* [Std\\_ReturnType](#page-46-14) CanNm\_RepeatMessageRequest (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

d

c*()*

**quest** d

**[SWS\_CanNm\_00220] Definition of API function CanNm\_GetLocalNodeIdentifier**

*Parameters (out)* nmNodeIdPtr Pointer where node identifier of the local node shall be copied to

<span id="page-55-2"></span>**[SWS\_CanNm\_00133]** dThe service call [CanNm\\_GetLocalNodeIdentifier](#page-55-4) shall provide the node identifier configured for the local host node if [CanNmNodeIdEnabled](#page-89-2)

**[SWS\_CanNm\_00271]** dCaveats of [CanNm\\_GetLocalNodeIdentifier](#page-55-4): The

**[SWS\_CanNm\_00221] Definition of API function CanNm\_RepeatMessageRe-**

5

56 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-55-3"></span>[NetworkHandleType](#page-46-8) nmChannelHandle

<span id="page-55-4"></span>[NetworkHandleType](#page-46-8) nmChannelHandle,

[E\\_NOT\\_OK](#page-46-7): Setting of Repeat Message Request Bit has failed or

[E\\_NOT\\_OK](#page-46-7): Getting of NM PDU Data has failed or is not

configured for this network handle.

is not configured for this network handle.

4

**[SWS\_CanNm\_00273]** dCaveats of [CanNm\\_RepeatMessageRequest](#page-55-3): The CanNm

*Description* Set Repeat Message Request Bit for NM PDUs transmitted next on the bus.

**[SWS\_CanNm\_00222] Definition of API function CanNm\_GetPduData** d

<span id="page-56-2"></span>[NetworkHandleType](#page-46-8) nmChannelHandle,

*Return value* [Std\\_ReturnType](#page-46-14) [E\\_OK](#page-46-6): No error

*Available via* CanNm.h

module is initialized correctly.c*()*

<span id="page-56-0"></span>**8.3.14 [CanNm\\_GetPduData](#page-56-2)**

*Service ID [hex]* 0x0a

*Parameters (inout)* None

*Available via* CanNm.h

tialized correctly.c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* CanNm\_GetPduData

)

*Syntax* [Std\\_ReturnType](#page-46-14) CanNm\_GetPduData (

*Return value* [Std\\_ReturnType](#page-46-14) [E\\_OK](#page-46-6): No error

uint8\* nmPduDataPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Parameters (out)* nmPduDataPtr Pointer where NM PDU shall be copied to

*Description* Get the whole PDU data out of the most recently received NM PDU.

**[SWS\_CanNm\_00275]** dCaveats of [CanNm\\_GetPduData](#page-56-2): The CanNm module is ini-

<span id="page-56-1"></span>**[SWS\_CanNm\_00138]** dThe service call [CanNm\\_GetPduData](#page-56-2) shall provide whole PDU data (Node ID, Control Bit Vector and User Data) of the most recently received Network Management PDU if [CanNmNodeDetectionEnabled](#page-89-0) or [CanN](#page-78-1)[mUserDataEnabled](#page-78-1) or [CanNmNodeIdEnabled](#page-89-2) is set to TRUE.c*[\(SRS\\_BSW\\_00483\)](#page-16-3)*

57 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

c*()*

c*()*

<span id="page-57-0"></span>**8.3.15 [CanNm\\_GetState](#page-57-2)**

*Service ID [hex]* 0x0b

*Parameters (inout)* None

*Available via* CanNm.h

<span id="page-57-1"></span>**8.3.16 [CanNm\\_GetVersionInfo](#page-57-3)**

*Service Name* CanNm\_GetVersionInfo

*Service ID [hex]* 0xf1

*Return value* None

*Available via* CanNm.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void CanNm\_GetVersionInfo (

)

*Parameters (out)*

ized correctly.c*()*

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* CanNm\_GetState

*Syntax* [Std\\_ReturnType](#page-46-14) CanNm\_GetState (

*Return value* [Std\\_ReturnType](#page-46-14) [E\\_OK](#page-46-6): No error

)

**[SWS\_CanNm\_00223] Definition of API function CanNm\_GetState** d

[Nm\\_StateType\\*](#page-46-13) nmStatePtr, [Nm\\_ModeType\\*](#page-46-12) nmModePtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Returns the state and the mode of the network management.

<span id="page-57-2"></span>[NetworkHandleType](#page-46-8) nmChannelHandle,

to

copied to

**[SWS\_CanNm\_00277]** dCaveats of [CanNm\\_GetState](#page-57-2): The CanNm module is initial-

**[SWS\_CanNm\_00224] Definition of API function CanNm\_GetVersionInfo** d

*Parameters (out)* versioninfo Pointer to where to store the version information of this module

58 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-57-3"></span>[Std\\_VersionInfoType\\*](#page-46-15) versioninfo

*Description* This service returns the version information of this module.

nmStatePtr Pointer where state of the network management shall be copied

[E\\_NOT\\_OK](#page-46-7): Getting of NM state has failed

nmModePtr Pointer where the mode of the network management shall be

[E\\_NOT\\_OK](#page-46-7): Requesting of bus synchronization has failed

<span id="page-58-0"></span>**8.3.17 [CanNm\\_RequestBusSynchronization](#page-58-5)**

*Service Name* CanNm\_RequestBusSynchronization

)

*Description* Request bus synchronization.

CanNm module is initialized correctly.c*()*

*Service ID [hex]* 0xc0

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

c*[\(RS\\_Nm\\_02516\)](#page-15-14)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* [Std\\_ReturnType](#page-46-14) CanNm\_RequestBusSynchronization (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

and [CanNmPassiveModeEnabled](#page-77-1) is not defined.c*[\(RS\\_Nm\\_02516\)](#page-15-14)*

[ModeEnabled](#page-77-1) (configuration parameter) is not defined.c*[\(RS\\_Nm\\_02516\)](#page-15-14)*

*Return value* [Std\\_ReturnType](#page-46-14) [E\\_OK](#page-46-6): No error

service and shall return [E\\_NOT\\_OK](#page-46-7).c*[\(RS\\_Nm\\_02516\)](#page-15-14)*

<span id="page-58-5"></span>[NetworkHandleType](#page-46-8) nmChannelHandle

**nization** d

<span id="page-58-3"></span>**[SWS\_CanNm\_00226] Definition of API function CanNm\_RequestBusSynchro-**

**[SWS\_CanNm\_00279]** dCaveats of [CanNm\\_RequestBusSynchronization](#page-58-5): The

<span id="page-58-4"></span>**[SWS\_CanNm\_00280]** dConfiguration of [CanNm\\_RequestBusSynchronization](#page-58-5): Optional (Only available if [CanNmBusSynchronizationEnabled](#page-74-2) is set to TRUE)

<span id="page-58-1"></span>**[SWS\_CanNm\_00130]** dThe service call [CanNm\\_RequestBusSynchronization](#page-58-5) shall trigger transmission of a single Network Management PDU if [CanNmPassive-](#page-77-1)

Rationale: This service is typically used for supporting the NM gateway extensions.

<span id="page-58-2"></span>**[SWS\_CanNm\_00187]** dIf [CanNm\\_RequestBusSynchronization](#page-58-5) is called in Bus-Sleep Mode and Prepare Bus-Sleep Mode the CanNm module shall not execute the

59 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[E\\_NOT\\_OK](#page-46-7): Checking of remote sleep indication bits has failed

<span id="page-59-0"></span>**8.3.18 [CanNm\\_CheckRemoteSleepIndication](#page-59-3)**

*Service Name* CanNm\_CheckRemoteSleepIndication

)

*Service ID [hex]* 0xd0

*Parameters (inout)* None

*Available via* CanNm.h

CanNm module is initialized correctly.c*()*

<span id="page-59-1"></span>**8.3.19 [CanNm\\_SetSleepReadyBit](#page-59-4)**

*Service Name* CanNm\_SetSleepReadyBit

)

*Service ID [hex]* 0x17

*Parameters (inout)* None

*Sync/Async* Synchronous

*Syntax* [Std\\_ReturnType](#page-46-14) CanNm\_SetSleepReadyBit (

*Reentrancy* Reentrant (but not for the same NM-channel)

boolean nmSleepReadyBit

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [Std\\_ReturnType](#page-46-14) CanNm\_CheckRemoteSleepIndication (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Return value* [Std\\_ReturnType](#page-46-14) [E\\_OK](#page-46-6): No error

*Description* Check if remote sleep indication takes place or not.

<span id="page-59-3"></span>[NetworkHandleType](#page-46-8) nmChannelHandle, boolean\* nmRemoteSleepIndPtr

*Parameters (out)* nmRemoteSleepIndPtr Pointer where check result of remote sleep indication shall be copied to

<span id="page-59-2"></span>**[SWS\_CanNm\_00153]** dService call [CanNm\\_CheckRemoteSleepIndication](#page-59-3) shall provide the information about current status of Remote Sleep Indication (i.e. already

**[SWS\_CanNm\_00281]** dCaveats of [CanNm\\_CheckRemoteSleepIndication](#page-59-3): The

**[SWS\_CanNm\_00282]** dConfiguration of [CanNm\\_CheckRemoteSleepIndication](#page-59-3):

Optional (Only available if [CanNmRemoteSleepIndEnabled](#page-78-0) is set to TRUE).c*()*

**[SWS\_CanNm\_00338] Definition of API function CanNm\_SetSleepReadyBit** d

nmSleepReadyBit Value written to ReadySleep Bit in CBV

5

60 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-59-4"></span>[NetworkHandleType](#page-46-8) nmChannelHandle,

detected or not).c*[\(RS\\_Nm\\_00052,](#page-14-14) [RS\\_Nm\\_02509,](#page-15-6) [SRS\\_BSW\\_00483\)](#page-16-3)*

**dication** d

c*()*

**[SWS\_CanNm\_00227] Definition of API function CanNm\_CheckRemoteSleepIn-**

[E\\_NOT\\_OK](#page-46-7): Writing of remote sleep indication bit has failed

[E\\_NOT\\_OK](#page-46-7): PN Learning Requesthas failed or is not configured

4

**[SWS\_CanNm\_00339]** dCaveats of [CanNm\\_SetSleepReadyBit](#page-59-4): The CanNm mod-

**[SWS\_CanNm\_00340]** dConfiguration of [CanNm\\_SetSleepReadyBit](#page-59-4): Optional

**[SWS\_CanNm\_91004] Definition of API function CanNm\_PnLearningRequest** d

for this network handle.

transmitted next on the bus. This will force all nodes to enter the PNC Learning Phase. This is

<span id="page-60-1"></span>[NetworkHandleType](#page-46-8) nmChannelHandle

*Description* Set Repeat Message Request Bit and Partial Network Learning Bit for NM messages

needed for the optional Dynamic PNC-to-channel-mapping feature.

**[SWS\_CanNm\_00384]** dIf the function [CanNm\\_PnLearningRequest](#page-60-1) is called in Prepare Bus-Sleep Mode or Bus Sleep Mode no functionality shall be executed and [E\\_-](#page-46-7)

**[SWS\_CanNm\_00385]** dThe function [CanNm\\_PnLearningRequest](#page-60-1) shall only be available if [CanNmDynamicPncToChannelMappingSupport](#page-76-2) is set to TRUE.c*()*

61 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

(Only available if [CanNmCoordinatorSyncSupport](#page-75-1) is set to TRUE).c*()*

*Parameters (out)* None

*Available via* CanNm.h

ule is initialized correctly.c*()*

*Service ID [hex]* 0xf2

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

[NOT\\_OK](#page-46-7) shall be returned.c*()*

c*()*

*Sync/Async* Asynchronous

<span id="page-60-0"></span>**8.3.20 [CanNm\\_PnLearningRequest](#page-60-1)**

*Service Name* CanNm\_PnLearningRequest

)

*Syntax* [Std\\_ReturnType](#page-46-14) CanNm\_PnLearningRequest (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Reentrancy* Reentrant (but not for the same NM-channel)

*Return value* [Std\\_ReturnType](#page-46-14) [E\\_OK](#page-46-6): No error

c*()*

*Return value* [Std\\_ReturnType](#page-46-14) [E\\_OK](#page-46-6): No error

*Description* Set the NM Coordinator Sleep Ready bit in the Control Bit Vector

<span id="page-61-0"></span>**8.3.21 [CanNm\\_ActivateTxPnShutdownMsg](#page-61-6)**

*Service Name* CanNm\_ActivateTxPnShutdownMsg

)

*Service ID [hex]* 0xf4

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

[ShutdownMsg](#page-61-6).c*[\(RS\\_Nm\\_02572\)](#page-16-5)*

c*[\(RS\\_Nm\\_02572\)](#page-16-5)*

**downMsg** d

*Service ID [hex]* 0xf5

*Sync/Async* Synchronous

*Sync/Async* Synchronous

*Syntax* [Std\\_ReturnType](#page-46-14) CanNm\_ActivateTxPnShutdownMsg (

*Return value* [Std\\_ReturnType](#page-46-14) [E\\_OK](#page-46-6):Request has been accepted.

and return with [E\\_OK](#page-46-6).c*[\(RS\\_Nm\\_02542,](#page-15-15) [RS\\_Nm\\_02572\)](#page-16-5)*

<span id="page-61-1"></span>**8.3.22 [CanNm\\_DeactivateTxPnShutdownMsg](#page-61-8)**

*Service Name* CanNm\_DeactivateTxPnShutdownMsg

)

*Syntax* [Std\\_ReturnType](#page-46-14) CanNm\_DeactivateTxPnShutdownMsg (

<span id="page-61-9"></span><span id="page-61-8"></span>[NetworkHandleType](#page-46-8) nmChannelHandle

*Reentrancy* Reentrant for different nmChannelHandle. Non reentrant for the same nmChannelHandle. *Parameters (in)* nmChannelHandle Identifier of the NM-Channel where the PNC shutdown process is stopped. 5

62 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-61-6"></span>[NetworkHandleType](#page-46-8) nmChannelHandle

*Reentrancy* Reentrant for different nmChannelHandle. Non reentrant for the same nmChannelHandle. *Parameters (in)* nmChannelHandle Identifier of the NM-Channel where the PNC shutdown process is started.

*Description* NM indicate to activate the transmission of PN shutdown messages on the given NM-Channel.

<span id="page-61-3"></span>**[SWS\_CanNm\_00520]** dIf [CanNmSynchronizedPncShutdownEnabled](#page-93-1) is set to TRUE the CanNm implementation shall provide the API [CanNm\\_ActivateTxPn-](#page-61-6)

<span id="page-61-2"></span>**[SWS\_CanNm\_00521]** dIf [CanNmSynchronizedPncShutdownEnabled](#page-93-1) is set to TRUE and [CanNm\\_ActivateTxPnShutdownMsg](#page-61-6) is called with a valid NM-Channel [\(](#page-61-7) [nmChannelHandle](#page-61-7)), then the CanNm module shall consider the PN shutdown message transmission as active on the given NM-channel, set PNSR bit in the CBV to 1

<span id="page-61-5"></span>**[SWS\_CanNm\_91006] Definition of API function CanNm\_DeactivateTxPnShut-**

<span id="page-61-7"></span>[E\\_NOT\\_OK](#page-46-7): Request has not been accepted.

This results in transmission of a NM-PDU with PNSR bit set to 1 (PN shutdown message).

**Msg** d

<span id="page-61-4"></span>**[SWS\_CanNm\_91005] Definition of API function CanNm\_ActivateTxPnShutdown**

[E\\_NOT\\_OK](#page-46-7): Request has not been accepted.

4

*Description* NM indicate to deactive the transmission of PN shutdown messages on the given NM-Channel. This result in transmission of a usual NM-PDUs with PNSR bit set to 0.

<span id="page-62-2"></span>**[SWS\_CanNm\_00522]** dIf [CanNmSynchronizedPncShutdownEnabled](#page-93-1) is set to TRUE the CanNm implementation shall provide the API [CanNm\\_DeactivateTxP-](#page-61-8)

<span id="page-62-3"></span>**[SWS\_CanNm\_00523]** dIf [CanNmSynchronizedPncShutdownEnabled](#page-93-1) is set to TRUE and [CanNm\\_DeactivateTxPnShutdownMsg](#page-61-8) is called with a valid NM-Channel ([nmChannelHandle](#page-61-9)), then the CanNm module shall consider the PN shutdown message transmission as inactive on the given NM-channel, set PNSR bit in the

**[SWS\_CanNm\_00228] Definition of callback function CanNm\_TxConfirmation** d

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

63 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

*Return value* [Std\\_ReturnType](#page-46-14) [E\\_OK](#page-46-6):Request has been accepted.

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanNm.h

[nShutdownMsg](#page-61-8).c*[\(RS\\_Nm\\_02572\)](#page-16-5)*

<span id="page-62-0"></span>**8.4 Callback notifications**

<span id="page-62-1"></span>**8.4.1 [CanNm\\_TxConfirmation](#page-62-4)**

*Service Name* CanNm\_TxConfirmation

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanNm.h

c*()*

*Sync/Async* Synchronous

*Syntax* void CanNm\_TxConfirmation (

)

<span id="page-62-4"></span>[PduIdType](#page-46-9) TxPduId, [Std\\_ReturnType](#page-46-14) result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

CBV to 0 and return with [E\\_OK](#page-46-6).c*[\(RS\\_Nm\\_02572\)](#page-16-5)*

This is a list of functions provided for other modules.

c*[\(RS\\_Nm\\_02572\)](#page-16-5)*

**[SWS\_CanNm\_00283]** dCaveats of [CanNm\\_TxConfirmation](#page-62-4):

• The CanNm module is initialized correctly.

c*()*

are set to FALSE).c*()*

<span id="page-63-0"></span>**8.4.2 [CanNm\\_RxIndication](#page-63-1)**

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanNm.h

event of the CAN Driver.

controller usage.

c*()*

*Sync/Async* Synchronous

*Service Name* CanNm\_RxIndication

*Syntax* void CanNm\_RxIndication (

)

<span id="page-63-1"></span>[PduIdType](#page-46-9) RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

**[SWS\_CanNm\_00285]** dCaveats of [CanNm\\_RxIndication](#page-63-1):

• The CanNm module is initialized correctly.

[const PduInfoType\\*](#page-46-10) PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

c*()* Note: The callback function [CanNm\\_RxIndication](#page-63-1) called by the CAN Interface and implemented by the CanNm module. It is called in case of a receive indication

• Until this service returns the CAN Interface will not access canSduPtr. The can SduPtr is only valid and can be used by upper layers until the indication returns. CAN Interface guarantees that the number of configured bytes for this [CanNm-](#page-95-1)[RxPduId](#page-95-1) is valid. The call context is either on interrupt level (interrupt mode) or on task level (polling mode). This callback service is re-entrant for multiple CAN

64 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

• The call context is either on interrupt level (interrupt mode) or on task level (polling mode). This callback service is re-entrant for multiple CAN controller usage.

**[SWS\_CanNm\_00284]** dConfiguration of [CanNm\\_TxConfirmation](#page-62-4): Optional (Only available if [CanNmPassiveModeEnabled](#page-77-1) and [CanNmImmediateTxconfEnabled](#page-77-0)

**[SWS\_CanNm\_00231] Definition of callback function CanNm\_RxIndication** d

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

<span id="page-64-0"></span>**8.4.3 [CanNm\\_ConfirmPnAvailability](#page-64-3)**

*Service Name* CanNm\_ConfirmPnAvailability

)

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanNm.h

CanNm module is initialized correctly.c*()*

<span id="page-64-1"></span>**8.4.4 [CanNm\\_TriggerTransmit](#page-64-2)**

*Service Name* CanNm\_TriggerTransmit

*Service ID [hex]* 0x41

*Parameters (out)* None

*Sync/Async* Synchronous

<span id="page-64-2"></span>)

*Syntax* [Std\\_ReturnType](#page-46-14) CanNm\_TriggerTransmit ( [PduIdType](#page-46-9) TxPduId, [PduInfoType\\*](#page-46-10) PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* [Std\\_ReturnType](#page-46-14) [E\\_OK](#page-46-6): SDU has been copied and SduLength indicates the

data. 5

65 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

data in SduLength.

number of copied bytes.

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

[E\\_NOT\\_OK](#page-46-7): No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

c*()*

*Sync/Async* Synchronous

*Syntax* void CanNm\_ConfirmPnAvailability (

*Reentrancy* Reentrant (but not for the same NM-channel)

*Parameters (in)* nmChannelHandle Identification of the NM-channel

**[SWS\_CanNm\_00344] Definition of API function CanNm\_ConfirmPnAvailability** d

*Description* Enables the PN filter functionality on the indicated NM channel. Availability: The API is only

**[SWS\_CanNm\_00345]** dCaveats of [CanNm\\_ConfirmPnAvailability](#page-64-3): The

**[SWS\_CanNm\_00346]** dConfiguration of [CanNm\\_ConfirmPnAvailability](#page-64-3): Op-

**[SWS\_CanNm\_91001] Definition of callback function CanNm\_TriggerTransmit** d

available if CanNmGlobalPnSupport is TRUE.

tional (Only available if [CanNmGlobalPnSupport](#page-76-1) is set to TRUE).c*()*

<span id="page-64-3"></span>[NetworkHandleType](#page-46-8) nmChannelHandle

4 *Description* Within this API, the upper layer module (called module) shall check whether the available data

Note: The PNC bit vector is not updated within the call of [CanNm\\_TriggerTransmit](#page-64-2) but upfront of each NM message transmission request (see [\[SWS\\_CanNm\\_00518\]](#page-39-3)). This ensures a common handling independent of the CanIfTxPduTriggerTrans-

<span id="page-65-3"></span>**[SWS\_CanNm\_00510]** dIf [CanNm\\_TriggerTransmit](#page-64-2) is called and [CanNmCo](#page-75-0)[mUserDataSupport](#page-75-0) is enabled, CanNm shall collect the NM User Data from the referenced NM I-PDU by calling [PduR\\_CanNmTriggerTransmit](#page-66-10) and copy the data to

<span id="page-65-2"></span>**[SWS\_CanNm\_00351]** dThe function [CanNm\\_TriggerTransmit](#page-64-2) shall copy the NM PDU data of the according NM PDU requested by TxPduIdc*[\(RS\\_Nm\\_02503,](#page-14-12) [SRS\\_-](#page-16-3)*

Note: The function [CanNm\\_TriggerTransmit](#page-64-2) might be called by the CanIf in an

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

**[SWS\_CanNm\_00234] Definition of scheduled function CanNm\_MainFunction** d

*Description* Main function of the CanNm which processes the algorithm describes in that document.

return without executing any functionality if the module is not initialized.

Note that as requirement [SWS\_BSW\_00037] specifies, [CanNm\\_MainFunction](#page-65-4) will

66 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

the user data range of the NM-PDU.c*[\(RS\\_Nm\\_02503,](#page-14-12) [SRS\\_BSW\\_00483\)](#page-16-3)*

*Available via* CanNm.h

mit setting (TRUE or FALSE).

<span id="page-65-0"></span>**8.5 Scheduled functions**

<span id="page-65-1"></span>**8.5.1 [CanNm\\_MainFunction](#page-65-4)**

*Service ID [hex]* 0x13

c*()*

<span id="page-65-4"></span>*Service Name* CanNm\_MainFunction

*Available via* SchM\_CanNm.h

*Syntax* void CanNm\_MainFunction ( void )

c*()*

*[BSW\\_00483\)](#page-16-3)*

interrupt context.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

been configured then this callout shall be called.

in the Bus-Sleep Mode, what indicates that some nodes in the network have already entered the

the CanNm has detected for the affected partial CAN network a tx timeout exception, which shall be recovered within the respective network state

machine of the CanSM module.

reception of a CWU request.

entered Bus-Sleep Mode.

entered Network Mode.

entered Prepare Bus-Sleep Mode.

Network Mode.

<span id="page-66-0"></span>**8.6 Expected interfaces**

<span id="page-66-1"></span>**8.6.1 Mandatory interfaces**

<span id="page-66-2"></span>**8.6.2 Optional interfaces**

<span id="page-66-27"></span><span id="page-66-26"></span><span id="page-66-24"></span><span id="page-66-23"></span><span id="page-66-22"></span><span id="page-66-21"></span><span id="page-66-20"></span><span id="page-66-19"></span><span id="page-66-18"></span><span id="page-66-17"></span><span id="page-66-16"></span><span id="page-66-15"></span><span id="page-66-14"></span><span id="page-66-13"></span><span id="page-66-12"></span><span id="page-66-11"></span><span id="page-66-10"></span><span id="page-66-9"></span><span id="page-66-8"></span><span id="page-66-7"></span>of the module.

<span id="page-66-25"></span><span id="page-66-6"></span><span id="page-66-5"></span><span id="page-66-4"></span><span id="page-66-3"></span>ality of the module.

c*()*

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

Note: This section defines all interfaces, which are required to fulfill the core function-

**[SWS\_CanNm\_00324] Definition of mandatory interfaces in module CanNm** d

[Det\\_ReportRuntimeError](#page-66-25) Det.h Service to report runtime errors. If a callout has

[Nm\\_BusSleepMode](#page-66-5) Nm.h Notification that the network management has

[Nm\\_NetworkMode](#page-66-3) Nm.h Notification that the network management has

[Nm\\_PrepareBusSleepMode](#page-66-4) Nm.h Notification that the network management has

This section defines all interfaces, which are required to fulfill an optional functionality

**[SWS\_CanNm\_00325] Definition of optional interfaces in module CanNm** d

[CanSM\\_TxTimeoutException](#page-66-22) CanSM\_CanIf.h This function shall notify the CanSM module, that

[Nm\\_CarWakeUpIndication](#page-66-16) Nm.h This function is called by a <Bus>Nm to indicate

5

67 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[CanIf\\_Transmit](#page-66-7) CanIf.h Requests transmission of a PDU.

[Det\\_ReportError](#page-66-26) Det.h Service to report development errors.

*API Function Header File Description*

[Nm\\_NetworkStartIndication](#page-66-6) Nm.h Notification that a NM-message has been received

Sleep Ready bit in the Control Bit Vector is set back

received a PN shutdown message on a particular NM-channel. This is used to grant a nearly synchronized PNC shutdown across the entire PN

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

communication interface module.

<Bus>Nm has changed.

message failed.

changing PduInfoPtr.

transmit a PDU.

Ready bit in the Control Bit Vector is set

4

to 0.

Nm.h Notification that the network management has

given NM-Channel.

within the Nm message.

topology.

[Nm\\_CoordReadyToSleepCancellation](#page-66-14) Nm.h Cancels an indication, when the NM Coordinator

[Nm\\_CoordReadyToSleepIndication](#page-66-15) Nm.h Sets an indication, when the NM Coordinator Sleep

[Nm\\_PduRxIndication](#page-66-12) Nm.h Notification that a NM message has been received. [Nm\\_PncBitVectorRxIndication](#page-66-17) Nm.h Indication that a bus specific network management

[Nm\\_PncBitVectorTxConfirmation](#page-66-20) Nm.h Function called by <Bus>Nms to confirm the state of

[Nm\\_PncBitVectorTxIndication](#page-66-19) Nm.h Function called by <Bus>Nms to request the

[Nm\\_RemoteSleepCancellation](#page-66-9) Nm.h Notification that the network management has

[Nm\\_RemoteSleepIndication](#page-66-8) Nm.h Notification that the network management has

[Nm\\_RepeatMessageIndication](#page-66-23) Nm.h Service to indicate that an NM message with set

[Nm\\_TxTimeoutException](#page-66-21) Nm.h Service to indicate that an attempt to send an NM

[PduR\\_CanNmRxIndication](#page-66-27) PduR\_CanNm.h Indication of a received PDU from a lower layer

[PduR\\_CanNmTriggerTransmit](#page-66-10) PduR\_CanNm.h Within this API, the upper layer module (called

[PduR\\_CanNmTxConfirmation](#page-66-11) PduR\_CanNm.h The lower layer communication interface module

68 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[Nm\\_StateChangeNotification](#page-66-13) Nm.h Notification that the state of the lower layer

*API Function Header File Description*

[Nm\\_ForwardSynchronizedPnc](#page-66-18)

[Shutdown](#page-66-18)

c*()*

<span id="page-68-0"></span>**8.6.3 Configurable interfaces**

<span id="page-68-1"></span>**8.6.4 Job End Notification**

<span id="page-68-2"></span>**8.7 Service Interfaces**

CanNm does not provide any configurable interfaces.

CanNm does not provide any job end notifications.

CanNm does not provide any service interfaces.

69 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

Message Timeout Timer

Message Cycle Timer

CanIf\_Transmit()

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

CanNm\_TxConfirmation(PduIdType, E\_OK)

CanNm\_TxConfirmation()

**Figure 9.1: CanNm Transmission**

Message Cycle Timer

CanNm\_RxIndication(PduIdType, PduInfoType\*)

CanNm\_RxIndication

**Figure 9.2: CanNm Reception**

70 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

()

StartTimer(CANNM\_MSG\_TIMEOUT\_TIME)

StartTimer(CANNM\_MSG\_REDUCED\_TIME)

Message Timeout Timer

StartTimer(CANNM\_MSG\_TIMEOUT\_TIME)

StopTimer()

TimerExpired()

StartTimer(CANNM\_MSG\_CYCLE\_TIME)

<span id="page-69-0"></span>**9 Sequence diagrams**

<span id="page-69-1"></span>**9.1 CanNm Transmission**

loop Repeated for every Transmission

 

opt CANNM\_BUS\_LOAD\_REDUCTION\_ENABLED = ON

 

  !"

  !"

<span id="page-69-2"></span>**9.2 CanNm Reception**

loop Repeated for every Reception

«module» CanNm

«module» CanNm

-- 

 -

-- 

 -

-

- AUTOSAR CP R23-11

«module» CanIf

«module» CanIf

«module» CanNm

Network Mode Normal Operation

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

Last repetition cycle finished()

Repetition cycle boundary()

Repetition cycle boundary()

CanNm\_NetworkRelease(Std\_ReturnType,

CanNm\_RequestBusSynchronization(Std\_ReturnType,

FrSM\_RequestComMode(ComM\_ModeType,

CanSM\_RequestComMode(Std\_ReturnType, NetworkHandleType,

**Figure 9.3: Nm Coordination**

71 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

Nm\_BusSleepMode(NetworkHandleType)

CanSM\_RequestComMode(Std\_ReturnType, NetworkHandleType,

Nm\_PrepareBusSleepMode(NetworkHandleType)

NetworkHandleType)

NetworkHandleType)

Shutdown timer expires()

Nm\_BusSleepMode(NetworkHandleType)

NetworkHandleType)

Shutdown timer expires()

Nm\_SynchronizationPoint(NetworkHandleType)

FrNm\_NetworkRelease(Std\_ReturnType,

NetworkHandleType)

NetworkHandleType)

Start shutdown timers()

FrNm\_RequestBusSynchronization(Std\_ReturnType,

Nm\_RemoteSleepIndication(NetworkHandleType)

ComM\_ModeType)

ComM\_ModeType)

<span id="page-70-0"></span>**9.3 Nm Coordination**

«module» Nm

«module» ComM

 

Nm\_NetworkRelease(Std\_ReturnType,

 

 

-

-

[FlexRay]

[CAN]

ComM\_Nm\_BusSleepMode (NetworkHandleType)

ComM\_Nm\_PrepareBusSleepMode (NetworkHandleType)

 

 

NetworkHandleType)

par synchronous NM shutdown

ComM\_Nm\_BusSleepMode (NetworkHandleType)

AUTOSAR CP R23-11

«module» FrSM

«module» CanSM

<span id="page-71-0"></span>**10 Configuration specification**

<span id="page-71-1"></span>**10.1 How to read this chapter**

and the AUTOSAR configuration meta model in detail.

of the parameters describe [chapter](#page-17-0) [7](#page-17-0) and [chapter](#page-46-0) [8.](#page-46-0)

the respective channels of the CanNm.

<span id="page-71-3"></span>**10.2.1 [CanNm](#page-72-0)**

CanNm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-71-2"></span>**10.2 Containers and configuration parameters**

SWS\_BSWGeneral [\[4\]](#page-9-6).

CanNm.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification [section](#page-71-1) [10.1](#page-71-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

[section](#page-71-2) [10.2](#page-71-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

Additionally it is highly recommended to read the document Specification of ECU Configuration [\[10\]](#page-9-12). This document describes the AUTOSAR configuration methodology

The following chapters summarize all configuration parameters. The detailed meanings

The configuration parameters as defined in this chapter are used to create a data model for an AUTOSAR tool chain. The realization in the code is implementation specific.

The configuration parameters are divided in parameters which are used to enable features, parameters which affect all channels of the CanNm and parameters which affect

> CanNmGlobalConfig: +container EcucParamConfContainerDef +subContainer

**Figure 10.1: CanNm top level configuration overview**

72 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

intend to leave [section](#page-71-1) [10.1](#page-71-1) in the specification to guarantee comprehension.

[section](#page-97-1) [10.3](#page-97-1) specifies published information of the module CanNm.

AUTOSAR CP R23-11

CanNmChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

<span id="page-72-0"></span>CanNm. The parameters and the parameters of the sub containers shall be mapped to the C data type CanNm\_Config Type (for parameters where it is possible) which is passed to the

**SWS Item [ECUC\_CanNm\_00087]**

**Description** Configuration Parameters for the Can Nm module.

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[CanNmGlobalConfig](#page-74-3) 1 This container contains the global configuration parameter of the

73 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

CanNm\_Init function.

**Module Name** CanNm

**Post-Build Variant Support** true

**Included Containers**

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

CanNmImmediateRestartEnabled: EcucBooleanParamDef

CanNmImmediateTxconfEnabled: EcucBooleanParamDef

CanNmComUserDataSupport: EcucBooleanParamDef

CanNmComControlEnabled: EcucBooleanParamDef

CanNmChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanNmDynamicPncToChannelMappingSupport: EcucBooleanParamDef

**Figure 10.2: Parameters of CanNm global configuration [CanNmGlobalConfig](#page-74-3)**

74 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

defaultValue = false

defaultValue = false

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

+parameter

<span id="page-73-0"></span>**10.2.2 [CanNmGlobalConfig](#page-74-3)**

CanNmGlobalConfig: EcucParamConfContainerDef AUTOSAR CP R23-11

CanNmMainFunctionPeriod: EcucFloatParamDef max = INF min = 0

CanNmCoordinatorSyncSupport: EcucBooleanParamDef

+parameter

+parameter

<span id="page-74-3"></span>parameters and the parameters of the sub containers shall be mapped to the C data type CanNm\_ConfigType (for parameters where it is possible) which is passed to the

**SWS Item [ECUC\_CanNm\_00001] Container Name** CanNmGlobalConfig

**SWS Item [ECUC\_CanNm\_00040]**

**Parent Container** [CanNmGlobalConfig](#page-74-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanNm\_00006]**

**Parent Container** [CanNmGlobalConfig](#page-74-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanNm\_00013] Parameter Name** CanNmComControlEnabled **Parent Container** [CanNmGlobalConfig](#page-74-3)

**Type** EcucBooleanParamDef

**Parameter Name** CanNmBusSynchronizationEnabled

**Parameter Name** CanNmBusLoadReductionEnabled

**Description** This container contains the global configuration parameter of the CanNm. The

**Pre-compile time** X All Variants

<span id="page-74-2"></span>Enabled == true or CanNmGlobalPnSupport == true

**Description** Pre-processor switch for enabling bus synchronization support. This feature is required

**Link time** –

**Post-build time** –

**Description** Pre-processor switch for enabling the Communication Control support.

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-74-1"></span>Equal(NmBusSynchronizationEnabled) else Equal(False)

5

75 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

dependency: CanNmBusLoadReductionEnabled = false if CanNmPassiveMode

dependency: calculationFormula = If (CanNmPassiveModeEnabled == False) then

**Link time** –

**Post-build time** –

<span id="page-74-0"></span>CanNm\_Init function.

**Description** Pre-processor switch for enabling busload reduction support.

for gateway nodes only.

**Parent Container** [CanNm](#page-72-0)

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-75-0"></span>4

**Description** Preprocessor switch for enabling the Tx path of Com User Data. Use case: Setting of

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

<span id="page-75-1"></span>data, then CanNmComUserDataSupport shall be set to False.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-75-2"></span>PassiveModeEnabled is set to TRUE.

• true: detection and notification is enabled. • false: detection and notification is disabled.

5

76 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**Description** Switches the development error detection and notification on or off.

dependency: If (CanNmPassiveModeEnabled == False) then Equal(NmComControl

dependency: If CanNmPassiveModeEnabled == True OR if all bytes of the NM PDU are used for NM System Bytes and for the PNC bit vector and no space is left for user

dependency: CanNmCoordinatorSyncSupport has to be set to FALSE if CanNm

**Link time** – **Post-build time** –

Enabled) else Equal(False)

NMUserData via SWC.

**Description** Enables/disables the coordinator synchronization support.

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanNm\_00044] Parameter Name** CanNmComUserDataSupport

**Parent Container** [CanNmGlobalConfig](#page-74-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanNm\_00080] Parameter Name** CanNmCoordinatorSyncSupport

**Parent Container** [CanNmGlobalConfig](#page-74-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanNm\_00002] Parameter Name** CanNmDevErrorDetect **Parent Container** [CanNmGlobalConfig](#page-74-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

<span id="page-76-2"></span>4

**Link time** –

**Post-build time** –

**Description** Precompile time switch to enable the dynamic PNC-to-channel-mapping handling.

PNC-to-channel-mapping is enabled

**Link time** –

**Post-build time** –

**Description** Pre-processor switch for enabling partial networking support globally.

**Link time** –

**Post-build time** –

**Description** Pre-processor switch for enabling the immediate transmission of a NM PDU upon

**Link time** –

**Post-build time** –

5

77 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-76-0"></span>bus-communication request in Prepare-Bus-Sleep mode.

**Pre-compile time** X All Variants

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**SWS Item [ECUC\_CanNm\_00094]**

**Parent Container** [CanNmGlobalConfig](#page-74-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanNm\_00086] Parameter Name** CanNmGlobalPnSupport **Parent Container** [CanNmGlobalConfig](#page-74-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanNm\_00009]**

**Parent Container** [CanNmGlobalConfig](#page-74-3)

**Type** EcucBooleanParamDef

**Parameter Name** CanNmImmediateRestartEnabled

**Parameter Name** CanNmDynamicPncToChannelMappingSupport

**Pre-compile time** X All Variants

False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic

<span id="page-76-1"></span>dependency: CanNmDynamicPncToChannelMappingSupport == TRUE only allowed if CanNmGlobalPnSupport == TRUE and CanNmPassiveModeEnabled == FALSE

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-77-0"></span>4

**Pre-compile time** X All Variants

dependency: CanNmImmediateTxconfEnabled shall not be enabled if CanNmPasive

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X All Variants

<span id="page-77-1"></span>VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Post-build time** –

**Link time** –

**Post-build time** –

78 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**Description** Pre-processor switch for enabling support of the Passive Mode.

<span id="page-77-2"></span>ModeEnabled is enabled.

**Description** Call cycle in seconds of CanNm\_MainFunction.

dependency: Must not be defined if CanNmPassiveModeEnabled==true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**SWS Item [ECUC\_CanNm\_00010] Parameter Name** CanNmPassiveModeEnabled **Parent Container** [CanNmGlobalConfig](#page-74-3)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**SWS Item [ECUC\_CanNm\_00041]**

**Parent Container** [CanNmGlobalConfig](#page-74-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanNm\_00032] Parameter Name** CanNmMainFunctionPeriod **Parent Container** [CanNmGlobalConfig](#page-74-3)

**Type** EcucFloatParamDef

**Parameter Name** CanNmImmediateTxconfEnabled

**Description** Enable/disable the immediate tx confirmation.

**SWS Item [ECUC\_CanNm\_00011] Parameter Name** CanNmPduRxIndicationEnabled

**Description** Pre-processor switch for enabling the PDU Rx Indication.

<span id="page-78-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-78-3"></span>Equal(NmRemoteSleepIndEnabled) else Equal(False)

**Pre-compile time** X All Variants

dependency: calculationFormula = Equal(NmStateChangeIdEnabled)

dependency: calculationFormula = If (CanNmPassiveModeEnabled == False) then

<span id="page-78-0"></span>dependency: calculationFormula = Equal(NmPduRxIndicationEnabled)

**Link time** –

**Post-build time** –

**Description** Pre-processor switch for enabling remote sleep indication support. This feature is

**Link time** –

**Post-build time** –

**Description** Pre-processor switch for enabling the CAN NM state change notification.

**Link time** –

**Post-build time** –

<span id="page-78-1"></span>5

79 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

required for gateway nodes only.

**Parent Container** [CanNmGlobalConfig](#page-74-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanNm\_00055] Parameter Name** CanNmRemoteSleepIndEnabled

**Parent Container** [CanNmGlobalConfig](#page-74-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanNm\_00012] Parameter Name** CanNmStateChangeIndEnabled

**Parent Container** [CanNmGlobalConfig](#page-74-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanNm\_00004] Parameter Name** CanNmUserDataEnabled **Parent Container** [CanNmGlobalConfig](#page-74-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

4

**Pre-compile time** X All Variants

dependency: CanNmUserDataEnabled shall be set to FALSE, if all bytes of the NM PDU are used for NM System Bytes and for the PNC bit vector and no space is left for user data. Otherwise the parameter shall be set according the following formular:

**Link time** –

**Post-build time** –

calculationFormula =Equal(NmUserDataEnabled).

**Pre-compile time** X All Variants

parameter of the CanNm.

**Link time** –

**Post-build time** –

[CanNmChannelConfig](#page-82-1) 1..\* This container contains the channel specific configuration

**[SWS\_CanNm\_00202]** dThe container [CanNmChannelConfig](#page-82-1) specifies configuration parameter that shall be located in a data structure of type [CanNm\\_ConfigType](#page-47-5).c

**[SWS\_CanNm\_00203]** dRuntime configurable parameters listed below shall be con-

80 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**Description** Pre-processor switch for enabling user data support.

**Description** Pre-processor switch for enabling version info API support.

**Container Name Multiplicity Scope / Dependency**

figurable for each network management cluster separately.c*()*

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

*()*

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-79-0"></span>**10.2.3 [CanNmChannelConfig](#page-82-1)**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanNm\_00003] Parameter Name** CanNmVersionInfoApi **Parent Container** [CanNmGlobalConfig](#page-74-3)

**Type** EcucBooleanParamDef

CanNmCarWakeUpRxEnabled: EcucBooleanParamDef defaultValue = false

CanNmCarWakeUpBitPosition: EcucIntegerParamDef

CanNmCarWakeUpBytePosition: EcucIntegerParamDef

max = 7 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

CANNM\_PDU\_OFF: EcucEnumerationLiteralDef

CanNmCarWakeUpFilterEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CANNM\_PDU\_BYTE\_0: EcucEnumerationLiteralDef

CANNM\_PDU\_OFF: EcucEnumerationLiteralDef

CANNM\_PDU\_BYTE\_1: EcucEnumerationLiteralDef

CANNM\_PDU\_BYTE\_0: EcucEnumerationLiteralDef CANNM\_PDU\_BYTE\_1: EcucEnumerationLiteralDef

+literal

+literal +literal

+literal

+literal

+parameter

+literal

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

+parameter

+parameter

+parameter

+parameter

CanNmMsgCycleOffset: EcucFloatParamDef

**Figure 10.3: CanNm Channel Configuration [CanNmChannelConfig](#page-82-1) Overview (1)**

81 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

CanNmCarWakeUpFilterNodeId: EcucIntegerParamDef

max = 65.535 min = 0

max = 255 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

max = 65.535 min = 0.001

min = 0.0010 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

CanNmTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

CanNmImmediateNmCycleTime: EcucFloatParamDef

CanNmRxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

> CanNmStayInPbsEnabled: EcucBooleanParamDef

CanNmSynchronizedPncShutdownEnabled: EcucBooleanParamDef

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

> defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

max = 255 min = 0

CanNmNodeId: EcucIntegerParamDef

CanNmActiveWakeupBitEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+destination

+parameter

+parameter

+reference

+parameter

+reference

CanNmChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> CanNmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CanNmImmediateNmTransmissions: EcucIntegerParamDef

min = 0 max = 255

CanNmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanNmNodeDetectionEnabled: EcucBooleanParamDef

CanNmRepeatMsgIndEnabled: EcucBooleanParamDef

CanNmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference

+parameter

+parameter

+subContainer

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

CanNmNodeIdEnabled: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

max = 65.535 min = 0.001

min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

CanNmMsgReducedTime: EcucFloatParamDef

CanNmMsgTimeoutTime: EcucFloatParamDef

**Figure 10.4: CanNm Channel Configuration [CanNmChannelConfig](#page-82-1) Overview (2)**

82 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

CanNmDynamicPncToChannelMappingEnabled: EcucBooleanParamDef

+destination

+destination

+destination

VARIANT-LINK-TIME, VARIANT-POST-BUILD

CanNmTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

CanNmTxConfirmationPduId: EcucIntegerParamDef

> CanNmRxPduId: EcucIntegerParamDef

CanNmTxUserDataPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 CanNmTxUserDataPduId: EcucIntegerParamDef

> ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

CanNmRxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+reference

+reference

+parameter

+parameter

+reference

+parameter

**Figure 10.5: CanNm Channel Configuration [CanNmChannelConfig](#page-82-1) Overview (3) –**

**Description** This container contains the channel specific configuration parameter of the CanNm.

**Link time** –

**Post-build time** –

**Description** Enables/Disables the handling of the Active Wakeup Bit in the CanNm module.

<span id="page-82-0"></span>5

83 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

min = 0 max = 65535 withAuto = true symbolicNameValue = true

**Pre-compile time** X VARIANT-PRE-COMPILE,

<span id="page-82-1"></span>+destination

CanNmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CanNmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

+reference

**SWS Item [ECUC\_CanNm\_00017] Container Name** CanNmChannelConfig **Parent Container** [CanNmGlobalConfig](#page-74-3)

**SWS Item [ECUC\_CanNm\_00084] Parameter Name** CanNmActiveWakeupBitEnabled

**Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucBooleanParamDef

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** false

**Multiplicity Configuration Class**

**Configuration Parameters**

+subContainer

CanNmUserDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> CanNmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

CanNmChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

AUTOSAR CP R23-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

VARIANT-POST-BUILD

<span id="page-83-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Description** This parameter defines if bus load reduction for the respective NM channel is active or

5

84 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: This parameter is only valid if CanNmPassiveModeEnabled is False.

false: Only NM PDUs with a PNI bit = true and containing a PN request for this ECU triggers the standard RX indication handling true: Every NM PDU triggers the standard

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

dependency: only valid if NmPnEiraCalcEnabled == true or NmPnEraCalcEnabled ==

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_CanNm\_00042]**

**Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucBooleanParamDef

**Parameter Name** CanNmBusLoadReductionActive

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanNm\_00068]**

**Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucBooleanParamDef

**Parameter Name** CanNmAllNmMessagesKeepAwake

**Description** Specifies if CanNm drops irrelevant NM PDUs.

true

not.

RX indication handling

**Multiplicity Configuration Class**

**Value Configuration Class**

VARIANT-POST-BUILD

<span id="page-84-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-84-1"></span>4

dependency: CanNmBusLoadReductionActive = false if CanNmBusLoadReduction

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: only available if CanNmCarWakeUpRxEnabled == TRUE

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

WakeupBytePosition >= number of enabled system bytes (CBV, NID)

dependency: only available if CanNmCarWakeUpRxEnabled == TRUE CanNmCar

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

85 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**Description** Specifies the Byte position of the CWU within the NM PDU.

Enabled == false

**Description** Specifies the Bit position of the CWU within the NM PDU.

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanNm\_00076] Parameter Name** CanNmCarWakeUpBytePosition

**Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanNm\_00075] Parameter Name** CanNmCarWakeUpBitPosition **Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucIntegerParamDef

VARIANT-POST-BUILD

<span id="page-85-2"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**SWS Item [ECUC\_CanNm\_00077]**

**Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanNm\_00074] Parameter Name** CanNmCarWakeUpRxEnabled

**Parent Container** [CanNmChannelConfig](#page-82-1)

**SWS Item [ECUC\_CanNm\_00078] Parameter Name** CanNmCarWakeUpFilterNodeId

**Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CanNmCarWakeUpFilterEnabled

**Description** If CWU filtering is supported, only the CWU bit within the NM PDU with source node

**Post-build time** –

**Post-build time** –

**Description** Source node identifier for CWU filtering. If CWU filtering is supported, only the CWU bit

considered as CWU request.

**Post-build time** –

**Post-build time** –

<span id="page-85-0"></span>5

86 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-85-1"></span>identifier CanNmCarWakeUpFilterNodeId is considered as CWU request. FALSE -

CWU filtering is not supported TRUE - CWU filtering is supported

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: only available if CanNmCarWakeUpRxEnabled == TRUE

within the NM PDU with source node identifier CanNmCarWakeUpFilterNodeId is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: only available if CanNmCarWakeUpFilterEnabled == TRUE

<span id="page-86-0"></span>VARIANT-POST-BUILD

<span id="page-86-1"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

FALSE - CarWakeUp not supported TRUE - CarWakeUp supported

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: Shall only be TRUE if CanNmDynamicPncToChannelMappingSupport is

**Description** Enables or disables support of CarWakeUp bit evaluation in received NM PDUs.

**Post-build time** –

**Description** Channel-specific parameter to enable the dynamic PNC-to-channel-mapping feature.

PNC-to-channel-mapping is enabled

**Post-build time** –

**Description** Defines the immediate NM PDU cycle time in seconds which is used for CanNm

**Post-build time** –

**Post-build time** –

5

87 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

ImmediateNmTransmissions NM PDU transmissions.

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanNm\_00093]**

**Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanNm\_00057] Parameter Name** CanNmImmediateNmCycleTime

**Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

**Parameter Name** CanNmDynamicPncToChannelMappingEnabled

TRUE

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-87-0"></span>4

**Description** Defines the number of immediate NM PDUs which shall be transmitted. If the value is

is defined by CanNmImmediateNmCycleTime.

**Post-build time** –

**Description** Time offset in the periodic transmission node. It determines the start delay of the transmission. Specified in seconds.

**Post-build time** –

CanNmPassiveModeEnabled is False.

**Description** Period of a NM PDU in seconds. It determines the periodic rate in the "periodic

<span id="page-87-3"></span>5

88 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

the "periodic transmission mode without bus load reduction".

<span id="page-87-1"></span>ImmediateNmTransmissions > 0

dependency: This parameter is only valid if CanNmImmediateNmTransmissions is

zero no immediate NM PDUs are transmitted. The cycle time of immeditate NM PDUs

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: Parameter value < CanNmMsgCycleTime This parameter is only valid if

transmission mode with bus load reduction" and is the basis for transmit scheduling in

dependency: If CanNmImmediateRestartEnabled = true then CanNmImmediateNm Transmissions = 0 If CanNmPnHandleMultipleNetworkRequests == True" then "CanNm

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanNm\_00028] Parameter Name** CanNmMsgCycleTime **Parent Container** [CanNmChannelConfig](#page-82-1)

**Value Configuration Class**

**SWS Item [ECUC\_CanNm\_00029] Parameter Name** CanNmMsgCycleOffset **Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**SWS Item [ECUC\_CanNm\_00056]**

**Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucIntegerParamDef

**Parameter Name** CanNmImmediateNmTransmissions

<span id="page-87-2"></span>greater one.

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Description** Node specific bus cycle time in the periodic transmission mode with bus load reduction.

**Post-build time** –

<span id="page-88-1"></span>False Otherwise this parameter is notused.

**Description** When using Partial Network and this timeout is defined then CanNm monitors that a

provides an error notification otherwise.

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

89 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

Specified in seconds.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: 0,5 \* CanNmMsgCycleTime <= CanNmMsgReducedTime < CanNmMsg CycleTime This parameter is only valid if CanNmBusLoadReductionEnabled == True and CanNmBusLoadReductionActive == True and CanNmPassiveModeEnabled ==

NM-PDU is transmitted successfully within this Transmission Timeout Time and

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-88-0"></span>dependency: This parameter is only valid if CanNmPassiveModeEnabled is False.

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**SWS Item [ECUC\_CanNm\_00030] Parameter Name** CanNmMsgTimeoutTime **Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanNm\_00043] Parameter Name** CanNmMsgReducedTime **Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

**Value Configuration Class**

<span id="page-89-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

FALSE and CanNmPnEnabled is set to TRUE.

**Post-build time** –

**Post-build time** –

**Description** Precompile time switch to enable the node detection feature.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** CanNmNodeId **Parent Container** [CanNmChannelConfig](#page-82-1) **Description** Node identifier of local node.

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_CanNm\_00090] Parameter Name** CanNmNodeIdEnabled **Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucBooleanParamDef

**Description** Pre-processor switch for enabling the source node identifier.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

90 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**Value Configuration Class**

**SWS Item [ECUC\_CanNm\_00088] Parameter Name** CanNmNodeDetectionEnabled **Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanNm\_00031]**

**Type** EcucIntegerParamDef

**Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-89-2"></span>dependency: This parameter is only valid if CanNmNodeIdEnabled == True

<span id="page-89-1"></span>ModeEnabled == True then CanNmNodeDetection = False

dependency: Only valid if CanNmNodeIdEnabled is set to TRUE If CanNmPassive

dependency: CanNmMsgTimeoutTime < CanNmMsgCycleTime This parameter is only valid if CanNmPassiveModeEnabled and CanNmImmediateTxConfEnabled are set to

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Description** Defines the position of the control bit vector within the NM PDU.

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration Class**

**Range**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanNm\_00025] Parameter Name** CanNmPduNidPosition **Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_CanNm\_00026] Parameter Name** CanNmPduCbvPosition **Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucEnumerationParamDef

**Link time** X VARIANT-LINK-TIME,

The value of the parameter represents the location of the Control Bit Vector in the NM PDU (CanNmPduByte0 means byte 0, CanNmPduByte1 means byte 1, CanNmPduOff

<span id="page-90-1"></span>dependency: calculationFormula = Equal(NmNodeIdEnabled)

means source node identifier is not part of the NM PDU)

ImplementationType: CanNm\_PduPositionType

**Post-build time** –

<span id="page-90-0"></span>CANNM\_PDU\_BYTE0

**Description** Defines the position of the source node identifier within the NM PDU.

ImplementationType: CanNm\_PduPositionType

**Post-build time** –

5

91 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

CANNM\_PDU\_BYTE\_0 Byte 0 is used CANNM\_PDU\_BYTE\_1 Byte 1 is used

CANNM\_PDU\_OFF Node Identification is not used

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

CANNM\_PDU\_BYTE\_0 Byte 0 is used CANNM\_PDU\_BYTE\_1 Byte 1 is used

CANNM\_PDU\_OFF Control Bit Vector is not used

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: CanNmPduNidPosition; If CanNmNodeDetectionEnabled == true then CanNmPduCbvPosition != CANNM\_PDU\_OFF if(CanNmPduCbvPosition != CANNM\_ PDU\_OFF && CanNmPduNidPosition != CANNM\_PDU\_OFF) then CanNmPduCbv Position != CanNmPduNidPosition if(CanNmPduCbvPosition != CANNM\_PDU\_OFF && CanNmPduNidPosition == CANNM\_PDU\_OFF) then CanNmPduCbvPosition =

The value of the parameter represents the location of the source node identifier in the NM PDU (CANNM\_PDU\_BYTE\_0 means byte 0, CANNM\_PDU\_BYTE\_1 means byte 1, CANNM\_PDU\_OFF means source node identifier is not part of the NM PDU)

dependency: CanNmPduCbvPosition; If CanNmNodeIdEnabled == true then CanNm PduNidPosition != CANNM\_PDU\_OFF if(CanNmPduNidPosition != CANNM\_PDU\_ OFF && CanNmPduCbvPosition != CANNM\_PDU\_OFF) then CanNmPduNidPosition != CanNmPduCbvPosition if(CanNmPduNidPosition != CANNM\_PDU\_OFF && CanNm PduCbvPosition == CANNM\_PDU\_OFF) then CanNmPduNidPosition = CANNM\_

false: Partial networking Range not supported true: Partial networking supported

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: only valid if CanNmGlobalPnSupport == true

92 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-91-1"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

dependency: only valid if CanNmGlobalPnSupport == true

**Description** Specifies if CanNm performs an additional transition from Network Mode to Repeat Message State (true) or not (false).

**Post-build time** –

**Post-build time** –

4

<span id="page-91-0"></span>PDU\_BYTE0

**Description** Enables or disables support of partial networking.

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanNm\_00073]**

**Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucBooleanParamDef

**Parameter Name** CanNmPnHandleMultipleNetworkRequests

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanNm\_00066] Parameter Name** CanNmPnEnabled **Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucBooleanParamDef

<span id="page-92-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

**SWS Item [ECUC\_CanNm\_00023] Parameter Name** CanNmRemoteSleepIndTime **Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** –

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanNm\_00089] Parameter Name** CanNmRepeatMsgIndEnabled **Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanNm\_00022] Parameter Name** CanNmRepeatMessageTime **Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Value Configuration Class**

**Description** Timeout for Remote Sleep Indication. It defines the time in seconds how long it shall

**Post-build time** –

**Description** Timeout for Repeat Message State. It defines the time in seconds how long the NM shall stay in the Repeat Message State.

**Post-build time** –

guaranteed and no node detection procedure is possible.

**Description** Enable/disable the notification that a RepeatMessageRequest bit has been received.

<span id="page-92-2"></span>5

93 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-92-1"></span>take to recognize that all other nodes are ready to sleep.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

SleepIndTime is only required if CanNmRemoteSleepIndEnabled = true

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: CanNmRepeatMessageTime = n \* CanNmMsgCycleTime; CanNm RepeatMessageTime > CanNmImmediateNmTransmissions \* CanNmImmediateNm CycleTime Typically it should be equal to: n \* CanNmMsgCycleTime, where n denotes the number of NM PDUs that are normally sent in the Repeat Message State. The value of n decremented by one determines the amount of lost NM PDUs that can be tolerated by the node detection procedure. The value 0 denotes that no Repeat Message State is configured. It means that Repeat Message State is transient what implicates that it is left immediately after entrance and in result no start-up stability is

dependency: CanNmRemoteSleepIndTime >= CanNmMsgCycleTime CanNmRemote

VARIANT-POST-BUILD

<span id="page-93-1"></span>VARIANT-POST-BUILD

4

<span id="page-93-0"></span>NmDynamicPncToChannelMappingEnabled == TRUE.

**Description** If this parameter is disabled Prepare Bus-Sleep Mode is left after CanNmWaitBusSleep

powered off or any restart reason applies.

**Post-build time** –

**Description** Specifies if CanNm handle PN shutdown messages to support a synchronized PNC

FALSE: synchronized PNC shutdown is disabled TRUE: synchronized PNC shutdown is enabled

**Post-build time** –

**Post-build time** –

5

94 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

functionality is enabled and therefore ERA calculation is used.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** –

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: CanNmRepeatMsgIndEnabled = FALSE if CanNmPassiveModeEnabled == TRUE or (CanNmNodeDetectionEnabled == FALSE && CanNmDynamicPncTo ChannelMappingEnabled == FALSE). CanNmRepeatMsgIndEnabled = TRUE if Can

Time. If this parameter is enabled Prepare Bus-Sleep Mode can only be left if ECU is

shutdown across a PN topology. This is only used for ECUs in the role of a top-level PNC coordinator or intermediate PNC coordinator. Thus, the PNC gateway

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanNm\_00092] Parameter Name** CanNmStayInPbsEnabled **Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanNm\_00097]**

**Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucBooleanParamDef

**Parameter Name** CanNmSynchronizedPncShutdownEnabled

**Value Configuration Class**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

dependency: Only available if CanNmPnEnabled == TRUE and NmPnEraCalcEnabled

PDU transmission or reception state transition into the Prepare Bus-Sleep Mode is initiated. If NM is in Repeat Message or Normal Operation state and no NM PDU can

be transmitted or received within this time, a run-time error is raised.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-94-1"></span>nodes in the cluster. It shall be greater than CanNmMsgCycleTime.

dependency: CanNmTimeoutTime > CanNmMsgCycleTime It shall be equal for all

shall stay in the Prepare Bus-Sleep Mode before transition into Bus-Sleep Mode shall

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

provides access to the unique channel index value in ComMChannelId.

dependency: It shall be equal for all nodes in the cluster. It shall be long enough to make all Tx-buffer empty. In case CanNmStayInPbsEnabled is disabled this parameter

<span id="page-94-0"></span>4

**Description** If NM is in Ready Sleep State it denotes the time in seconds how long after the last NM

**Post-build time** –

**Description** Timeout for bus calm down phase. It denotes the time in seconds how long the NM

**Post-build time** –

**Description** This reference points to the unique channel defined by the ComMChannel and

<span id="page-94-2"></span>5

95 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

shall be mandatory.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanNm\_00018]**

**Parent Container** [CanNmChannelConfig](#page-82-1)

**Parameter Name** CanNmComMNetworkHandleRef

**Value Configuration Class**

**SWS Item [ECUC\_CanNm\_00021] Parameter Name** CanNmWaitBusSleepTime **Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

take place.

**Value Configuration Class**

**SWS Item [ECUC\_CanNm\_00020] Parameter Name** CanNmTimeoutTime **Parent Container** [CanNmChannelConfig](#page-82-1)

**Type** EcucFloatParamDef **Range** [0.002 .. 65.535]

== TRUE.

VARIANT-POST-BUILD

This container is only available if CanNmComUserDataSupport

4

**Post-build time** –

[CanNmRxPdu](#page-95-2) 1..\* This container is used to configure the Rx PDU properties that

[CanNmUserDataTxPdu](#page-97-2) 0..1 This optional container is used to configure the UserNm PDU.

[CanNmTxPdu](#page-96-1) 0..1 This container contains the CanNmTxConfirmationPduId and the

**Description** This container is used to configure the Rx PDU properties that are used for the CanNm

**Description** This parameter defines the Rx PDU ID of the CanIf L-PDU range that is associated with

**Pre-compile time** X All Variants

is enabled.

CanNmTxPduRef.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

are used for the CanNm Channel.

**Type** Symbolic name reference to ComMChannel

**Container Name Multiplicity Scope / Dependency**

<span id="page-95-2"></span>Channel.

<span id="page-95-1"></span>this CanNm channel.

withAuto = true

**Description** Reference to the global PDU that is used by this CanNm channel.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

96 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanNm\_00038]**

**SWS Item [ECUC\_CanNm\_00054]**

**Parameter Name** CanNmRxPduId **Parent Container** [CanNmRxPdu](#page-95-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanNm\_00039] Parameter Name** CanNmRxPduRef **Parent Container** [CanNmRxPdu](#page-95-2)

**Container Name** CanNmRxPdu **Parent Container** [CanNmChannelConfig](#page-82-1)

**Value Configuration Class**

**Included Containers**

<span id="page-95-0"></span>**10.2.4 [CanNmRxPdu](#page-95-2)**

**Configuration Parameters**

4

**Description** This container contains the CanNmTxConfirmationPduId and the CanNmTxPduRef.

**Description** Handle Id to be used by the Lower Layer to confirm the transmission of the CanNmTx

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

97 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-96-1"></span>Pdu to the LowerLayer.

withAuto = true

**Description** The reference to the common PDU structure.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

<span id="page-96-0"></span>**10.2.5 CanNmTxPdu**

**Configuration Parameters**

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanNm\_00036]**

**SWS Item [ECUC\_CanNm\_00048] Parameter Name** CanNmTxConfirmationPduId

**Container Name** CanNmTxPdu **Parent Container** [CanNmChannelConfig](#page-82-1)

**Parent Container** [CanNmTxPdu](#page-96-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanNm\_00037] Parameter Name** CanNmTxPduRef **Parent Container** [CanNmTxPdu](#page-96-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanNm\_00046] Parameter Name** CanNmTxUserDataPduRef **Parent Container** [CanNmUserDataTxPdu](#page-97-2)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-97-1"></span>**10.3 Published Information**

<span id="page-97-0"></span>**10.2.6 CanNmUserDataTxPdu**

<span id="page-97-2"></span>**SWS Item [ECUC\_CanNm\_00045] Container Name** CanNmUserDataTxPdu **Parent Container** [CanNmChannelConfig](#page-82-1)

**SWS Item [ECUC\_CanNm\_00047] Parameter Name** CanNmTxUserDataPduId **Parent Container** [CanNmUserDataTxPdu](#page-97-2)

**Description** This optional container is used to configure the UserNm PDU. This container is only available if CanNmComUserDataSupport is enabled.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral [\[4\]](#page-9-6).

98 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

**Description** This parameter defines the Handle ID of the NM User Data I-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Reference to the NM User Data I-PDU in the global PDU collection.

withAuto = true

<span id="page-98-1"></span>**A.1 Example of periodic transmission mode with bus load reduc-**

Three nodes are connected to the bus and are in "normal operation" state. The nodes (Node 1 and Node 2) with the smallest [CanNmMsgReducedTime](#page-88-0) are sending alternating their Network Management PDUs. After a while node 1 goes into "ready sleep" state. Now node 2 and node 3 are sending alternating Network Management PDU. After a while also node 2 goes into "ready sleep" state. Since node 3 is the last node

**Figure A.1: Example for Bus Load Reduction**

Assume an example network of three nodes 1, 2, 3 (see also [Figure](#page-99-0) [A.2\)](#page-99-0). Nodes specific cycle offsets are equal respectively to t1 < t2 < t3 < T. NM cycle time is equal

Network Management PDUs sent on the bus within the Repeat Message State are presented in the [Figure](#page-100-0) [A.4,](#page-100-0) and within the Normal Operation / Ready Sleep State in

99 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

[Figure](#page-100-1) [A.5.](#page-100-1) Each dot in [Figure](#page-100-1) [A.5](#page-100-1) denotes restart of the NM-Timeout Timer.

<span id="page-98-2"></span>**A.2 Example timing behavior for Network Management PDUs**

on the bus only node 3 is sending messages with [CanNmMsgCycleTime](#page-87-3).

<span id="page-98-0"></span>**A Examples**

**tion**

to T (see [Figure](#page-99-1) [A.3\)](#page-99-1).

<span id="page-99-0"></span>**Figure A.2: Example for 3 ECUs connected to a network**

<span id="page-99-1"></span>**Figure A.3: Example for NM Transmission Start of different ECUs**

100 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-100-0"></span>**Figure A.4: Example for NM Transmission Handling of multiple ECUs**

<span id="page-100-1"></span>**Figure A.5: Example for NM Timeout Handling**

101 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-101-0"></span>**B Not applicable requirements**

*BSW\_00347, SRS\_BSW\_00314, SRS\_BSW\_00479)*

SWS.c*(SRS\_BSW\_00425, SRS\_BSW\_00427)*

*BSW\_00454, SRS\_BSW\_00457)*

*00492, SRS\_BSW\_00493)*

*BSW\_00426)*

*(SRS\_BSW\_00432)*

<span id="page-101-1"></span>**[SWS\_CanNm\_NA\_00000]** dThis specification item references requirements that are not applicable, because CanNm has no interdepencies to SW Components.c*(SRS\_- BSW\_00170, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00449, SRS\_-*

**[SWS\_CanNm\_NA\_00001]** dThis specification item references requirements that are not applicable, because CanNm does not implement any interrupts, is not a driver or MCAL abstraction layer or has any direct access to OS.c*(SRS\_BSW\_00375, SRS\_BSW\_00424, SRS\_BSW\_00429, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_- BSW\_00005, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00413, SRS\_-*

**[SWS\_CanNm\_NA\_00002]** dThis specification item references requirements that are not applicable, because CanNm does not report any security events.c*(SRS\_BSW\_- 00488, SRS\_BSW\_00489, SRS\_BSW\_00490, SRS\_BSW\_00491, SRS\_BSW\_-*

**[SWS\_CanNm\_NA\_00003]** dThis specification item references requirements that are not applicable, because BSW module description template is not part of the CanNm

**[SWS\_CanNm\_NA\_00004]** dThis specification item references requirements that are not applicable, because CanNm does not share any data with other BSW.c*(SRS\_-*

**[SWS\_CanNm\_NA\_00005]** dThis specification item references requirements that are not applicable, because CanNm does not propagate data through different layers.c

**[SWS\_CanNm\_NA\_00007]** dThis specification item references requirements that are not applicable, because CanNm does not report any DEM errorsc*(SRS\_BSW\_00417, SRS\_BSW\_00386, SRS\_BSW\_00458, SRS\_BSW\_00466, SRS\_BSW\_00469, SRS\_-*

<span id="page-101-2"></span>**[SWS\_CanNm\_NA\_00008]** dThis specification item references requirements that are not applicable, because it is no requirement against CanNm SWS or only against ECUC elements.c*(SRS\_BSW\_00160, SRS\_BSW\_00172, SRS\_BSW\_00010,*

102 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

*BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_00472, SRS\_BSW\_00473)*

*SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_BSW\_00416, SRS\_BSW\_00312, SRS\_- BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00343, SRS\_BSW\_00345, SRS\_- BSW\_00351, SRS\_BSW\_00357, SRS\_BSW\_00377, SRS\_BSW\_00383, SRS\_- BSW\_00384, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_- BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_- BSW\_00396, SRS\_BSW\_00399, SRS\_BSW\_00401, SRS\_BSW\_00402, SRS\_- BSW\_00406, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00448, SRS\_- BSW\_00453, SRS\_BSW\_00456, SRS\_BSW\_00462, SRS\_BSW\_00478, RS\_Nm\_- 00043, RS\_Nm\_00044, RS\_Nm\_00048, RS\_Nm\_00145, RS\_Nm\_00146, RS\_Nm\_- 00150, RS\_Nm\_00154, RS\_Nm\_02514, RS\_Nm\_02515, RS\_Nm\_02535, RS\_Nm\_- 02537, RS\_Nm\_02574, RS\_Nm\_00144, RS\_Nm\_00152, RS\_Nm\_02546, RS\_Nm\_- 02550, RS\_Nm\_02561, RS\_Nm\_02562, RS\_Nm\_02563, RS\_Nm\_02564, RS\_Nm\_-*

**[SWS\_CanNm\_NA\_00009]** dThis specification item references requirements that are not applicable, because CanNm does not have any service functionality.c*(SRS\_BSW\_-*

103 of 103 Document ID 13: AUTOSAR\_CP\_SWS\_CANNetworkManagement

*02566, RS\_Nm\_02567)*

*00459, SRS\_BSW\_00494)*