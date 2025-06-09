**Document Title** Specification of UDP Network

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 414

Management

**Document Change History**

• NM harmonization

• Editorial changes

Shutdown

Pnc

• Fixes for Partial Networking and PNC

• Removal of obsolete requirements

• Added handling of internal requested

• Improved synchronized Pnc shutdown

• NM PDU filter algorithm and aggregation of internal and external requested partial networks is now obsolete and replaced

• Bug fixes and editorial changes

• Traceability directly to RS\_Nm

• Updates for CONC 641 VSNM

• Updates for Light CONC 685

• Minor changes

5

1 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

• Changed Document Status from Final to

• Node Detection Configuration per

• Det error handling corrected

• Bug fixes and editorial changes

• Added Trigger Transmit feature

• Car Wakeup support completed

• Revised Error Classification

• Added support for Car Wakeup

• Bug fixes and editorial changes

• Revised Partial Networking

• Extended Production Errors

• Harmonization of API description

• Revised Spontaneous Transmission

• Removed chapter(s) on change

• Immediate TX Transmission corrected

• Det error handling corrected

• Harmonization of API

• Minor corrections

• Header file cleanup

• Minor corrections

• Editorial changes

Requirements

• Editorial Changes

• Editorial Changes

• Editorial changes

documentation

5

2 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

• Minor bug fixes

published

channel

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

• Added support for Partial Networking

• Added updated production errors

• Support coordinated shutdown

• Harmonization of NM Interfaces

• New traceability mechanism

• ComStack Harmonization

• Editorial changes

4

Administration • Initial Release

3 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-14-0) 15

[7 Functional specification](#page-16-0) 17

5 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

[7.1 Coordination algorithm](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2 Operational Modes](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.1 Network Mode](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.1.1 Repeat Message State](#page-18-0) . . . . . . . . . . . . . . . . . . 19 [7.2.1.2 Normal Operation State](#page-19-0) . . . . . . . . . . . . . . . . . 20 [7.2.1.3 Ready Sleep State](#page-19-1) . . . . . . . . . . . . . . . . . . . . 20 [7.2.2 Prepare Bus-Sleep Mode](#page-20-0) . . . . . . . . . . . . . . . . . . . . . 21 [7.2.3 Bus-Sleep Mode](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3 Network states](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.4 Initialization](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5 Execution](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.5.1 Processor architecture](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . 24 [7.5.2 Timing parameters](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.6 Communication Scheduling](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.6.1 NM Message Transmission](#page-24-1) . . . . . . . . . . . . . . . . . . . . 25 [7.6.2 NM Message Reception](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . 27 [7.7 Additional features](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.7.1 Detection of Remote Sleep Indication \(optional\)](#page-27-1) . . . . . . . . 28 [7.7.2 User Data \(optional\)](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.7.3 Passive Mode \(optional\)](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . 29 [7.7.4 State change notification \(optional\)](#page-29-0) . . . . . . . . . . . . . . . . 30 [7.7.5 Communication Control \(optional\)](#page-29-1) . . . . . . . . . . . . . . . . 30 [7.7.6 NM Coordinator synchronization support \(optional\)](#page-30-0) . . . . . . . 31 [7.8 Partial Networking](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.8.1 Rx Handling of NM PDUs](#page-31-0) . . . . . . . . . . . . . . . . . . . . . 32

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 File Structure](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.1 Code File Structure](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 Protocol layer dependencies](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

[7.8.2 Tx Handling of NM PDUs](#page-33-0) . . . . . . . . . . . . . . . . . . . . . 34 [7.8.3 Handling of Internal Requested Partial Network Clusters](#page-34-0) . . . 35

[workRequest](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35

[7.8.4 Spontaneous Transmission of NM-PDUs via UdpNm\\_Net-](#page-34-1)

[7.9 Payload \(PDU\) Structure](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.10 Functional requirements on UdpNm API](#page-36-0) . . . . . . . . . . . . . . . . . . 37 [7.11 Car Wakeup](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.12 Error Classification](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.12.1 Development Errors](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.12.2 Runtime Errors](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.12.3 Transient Faults](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.12.4 Production Errors](#page-38-3) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.12.5 Extended Production Errors](#page-39-0) . . . . . . . . . . . . . . . . . . . . 40 [7.13 Scheduling of the main function](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . 40 [7.14 Application notes](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.14.1 Wakeup notification](#page-39-3) . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.14.2 Coordination of coupled networks](#page-39-4) . . . . . . . . . . . . . . . . 40 [7.15 Version check](#page-39-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.16 Parameter check](#page-39-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.17 Security Events](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41

[8 API specification](#page-41-0) 42

6 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

[8.1 Imported types](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.2 Type definitions](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.2.1 UdpNm\\_ConfigType](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.2.2 UdpNm\\_PduPositionType](#page-42-2) . . . . . . . . . . . . . . . . . . . . . 43 [8.3 Function definitions](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.3.1 UdpNm\\_Init](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.3.2 UdpNm\\_PassiveStartUp](#page-43-2) . . . . . . . . . . . . . . . . . . . . . 44 [8.3.3 UdpNm\\_NetworkRequest](#page-44-0) . . . . . . . . . . . . . . . . . . . . . 45 [8.3.4 UdpNm\\_NetworkRelease](#page-44-1) . . . . . . . . . . . . . . . . . . . . . 45 [8.3.5 UdpNm\\_DisableCommunication](#page-45-0) . . . . . . . . . . . . . . . . . 46 [8.3.6 UdpNm\\_EnableCommunication](#page-46-0) . . . . . . . . . . . . . . . . . 47 [8.3.7 UdpNm\\_SetUserData](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . 48 [8.3.8 UdpNm\\_GetUserData](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . 48 [8.3.9 UdpNm\\_GetNodeIdentifier](#page-48-0) . . . . . . . . . . . . . . . . . . . . 49 [8.3.10 UdpNm\\_GetLocalNodeIdentifier](#page-49-0) . . . . . . . . . . . . . . . . . 50 [8.3.11 UdpNm\\_RepeatMessageRequest](#page-49-1) . . . . . . . . . . . . . . . . 50 [8.3.12 UdpNm\\_GetPduData](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . 51 [8.3.13 UdpNm\\_GetState](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.3.14 UdpNm\\_GetVersionInfo](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . 52 [8.3.15 UdpNm\\_RequestBusSynchronization](#page-52-0) . . . . . . . . . . . . . . 53 [8.3.16 UdpNm\\_CheckRemoteSleepIndication](#page-52-1) . . . . . . . . . . . . . 53 [8.3.17 UdpNm\\_SetSleepReadyBit](#page-53-0) . . . . . . . . . . . . . . . . . . . . 54 [8.3.18 UdpNm\\_Transmit](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.3.19 UdpNm\\_PnLearningRequest](#page-54-1) . . . . . . . . . . . . . . . . . . . 55

[8.3.20 UdpNm\\_ActivateTxPnShutdownMsg](#page-55-0) . . . . . . . . . . . . . . . 56 [8.3.21 UdpNm\\_DeactivateTxPnShutdownMsg](#page-56-0) . . . . . . . . . . . . . 57 [8.3.22 UdpNm\\_RepeatMessageIndication](#page-56-1) . . . . . . . . . . . . . . . 57 [8.4 Callback notifications](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [8.4.1 UdpNm\\_SoAdIfTxConfirmation](#page-57-1) . . . . . . . . . . . . . . . . . . 58 [8.4.2 UdpNm\\_SoAdIfRxIndication](#page-58-0) . . . . . . . . . . . . . . . . . . . 59 [8.4.3 UdpNm\\_SoAdIfTriggerTransmit](#page-58-1) . . . . . . . . . . . . . . . . . . 59 [8.5 Scheduled functions](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.5.1 UdpNm\\_MainFunction\\_<Instance Id>](#page-59-1) . . . . . . . . . . . . . . 60 [8.6 Expected interfaces](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.6.1 Mandatory interfaces](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . 61 [8.6.2 Optional interfaces](#page-60-2) . . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.6.3 Configurable interfaces](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . 63 [8.7 Service Interfaces](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.8 UML State chart diagram](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 63

[9 Sequence diagrams and Transition Tables](#page-64-0) 65

[10 Configuration specification](#page-66-0) 67

[A Not applicable requirements](#page-92-0) 93

[B Change history of AUTOSAR traceable items](#page-93-0) 94

7 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

[lease R23-11](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [B.1.1 Added Specification Items in R23-11](#page-93-2) . . . . . . . . . . . . . . . 94 [B.1.2 Changed Specification Items in R23-11](#page-93-3) . . . . . . . . . . . . . 94 [B.1.3 Deleted Specification Items in R23-11](#page-93-4) . . . . . . . . . . . . . . 94

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-93-1)

[9.1 UdpNmTransmission](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [9.2 UdpNm Reception](#page-64-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65

[10.1 How to read this chapter](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [10.2 Containers and configuration parameters](#page-66-2) . . . . . . . . . . . . . . . . . . 67 [10.2.1 UdpNm](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [10.2.2 UdpNmGlobalConfig](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . 68 [10.2.3 UdpNmChannelConfig](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . 74 [10.2.4 UdpNmRxPdu](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [10.2.5 UdpNmTxPdu](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [10.2.6 UdpNmUserDataTxPdu](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . 91 [10.3 Published Information](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92

<span id="page-7-0"></span>**1 Introduction and functional overview**

operation and bus-sleep mode of the network.

Specification of Network Management Interface].

This document describes the concept, core functionality, optional features, interfaces and configuration issues of the AUTOSAR UDP Network Management (UdpNm). UdpNm is intended to be an optional feature. It is intended to work together with a TCP/IP Stack, independent of the physical layer of the communication system used. The AUTOSAR UDP Network Management is a hardware independent protocol that can be used on TCP/IP based systems (for limitations refer to chapter [4.1](#page-11-1) ["Limitations"](#page-11-1)). Its main purpose is to coordinate the transition between normal

In addition to the core functionality optional features are provided e.g. to implement a service to detect all present nodes or to detect if all other nodes are ready to sleep. The UDP Network Management (UdpNm) function provides an adaptation between Network Management Interface (Nm) and a TCP/IP Stack (TCP/IP). For a general understanding of the AUTOSAR Network Management functionality please refer to [\[1,](#page-10-3)

**Figure 1.1: Extended AUTOSAR Communication Stack.**

8 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

BSW Basic Software CWU Car Wakeup EthIf Ethernet Interface DET Default Error Tracer IP Internet Protocol NM Network Management PDU Protocol Data Unit PNL Partial Network Learning SDU Service Data Unit

ule that are not included in the [\[2,](#page-10-4) AUTOSAR glossary].

API Application Programming Interface

TCP Transmission Control Protocol

UDP User Datagram Protocol PNI Partial Network Information UdpNm UDP Network Management

**Term: Description:**

TCP/IP A family of communication protocols used in computer networks

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

optional service UdpNm\_DisableCommunication.

well as the Control Bit Vector and the Source Node Identifier.

addition to the data (PDU) transmitted by the NM in the payload section.

coordinated on all assigned channels. This ECU has the PNC gateway functionality enabled. The top-level PNC coordinator triggers for those PNCs a synchronized PNC shutdown, if no other ECU in the network requests them and

Note: For different PNCs it is possible to have different top-level PNC

functionality enabled. The intermediate PNC coordinator forwards a

passively coordinated, if the synchronized PNC shutdown is enabled

network. It processes PN shutdown message as usual NM messages.

coordinators. But for the same PNC only one top-level coordinator is supported.

passively coordinated on at least one channel. This ECU has the PNC gateway

synchronized PNC shutdown to active coordinated channels for PNCs which are

PDU transmission ability is disabled This means that the NM message transmission has been disabled by the

NM Packet Refers to an Ethernet Frame containing an IP as well as a UDP header in

Bus-Off state Refers to a situation where no cable is connected to the Ethernet HW. Top-level PNC coordinator An ECU acts as top-level PNC coordinator for those PNCs which are actively

Intermediate PNC coordinator An ECU acts as intermediate PNC coordinator for those PNCs which are

PNC leaf node A PNC leaf node is an ECU that acts not as a PNC coordinator at all in the

5

9 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

Repeat Message Request Bit Indication UdpNm\_SoAdIfRxIndication finds the Repeat Message Bit set in the Control Bit Vector of a received NM message. NM PDU Refers to the payload transmitted in a packet. It contains the NM User Data as

NM Message Most abstract term referring to any single information item transferred within the methodology of the NM algorithm.

if the synchronized PNC shutdown is enabled.

The glossary below includes acronyms and abbreviations relevant to the UdpNm mod-

synchronized PNC shutdown across the PN topology. A PN shutdown message is as NM message which has PNSR bit in the control bit vector and all PNCs

which are indicated for a synchronized shutdown set to '1'.

4 PN shutdown message A top-level PNC coordinator transmit PN shutdown messages to indicate a

**Table 2.2: Terms used in the scope of this Document**

10 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-10-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SRS\_BSWGeneral

<span id="page-10-4"></span>[2] Glossary

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-10-6"></span>[4] Specification of the AUTOSAR Network Management Protocol

AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

<span id="page-10-7"></span>[5] General Requirements on Basic Software Modules

<span id="page-10-8"></span>[6] Requirements on AUTOSAR Network Management

AUTOSAR\_CP\_EXP\_ModeManagementGuide

AUTOSAR\_FO\_RS\_NetworkManagement

<span id="page-10-9"></span>[7] Specification of Communication Manager AUTOSAR\_CP\_SWS\_COMManager

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_SWS\_ECUStateManager

quired specification for UDP Network Management.

General], which is also valid for UDP Network Management.

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-10-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-10-12"></span>[10] Specification of ECU State Manager

<span id="page-10-10"></span>[8] Guide to Mode Management

<span id="page-10-2"></span>**3.2 Related specification**

<span id="page-10-11"></span>[9] System Template

AUTOSAR\_CP\_SWS\_NetworkManagementInterface

<span id="page-10-3"></span>[1] Specification of Network Management Interface

<span id="page-10-5"></span>[3] General Specification of Basic Software Modules

<span id="page-11-0"></span>**4 Constraints and assumptions**

3. UdpNm is only applicable for TCP/IP based systems.

**id AUTOSAR NM Stack over UDP**

**:Nm**

**:UdpNm :UdpNm**

**:SoAd**

<span id="page-11-3"></span>**Figure 4.1: AUTOSAR NM stack within an example ECU belonging to two UDP NM-**

12 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

1. One instance of UdpNm is associated with only one NM-Cluster in one network.

2. One instance of UdpNm is associated with only one network within the same

[Figure](#page-11-3) [4.1](#page-11-3) presents an AUTOSAR NM stack within an example ECU belonging to two

One NM-Cluster can have only one instance of UdpNm in one node.

<span id="page-11-1"></span>**4.1 Limitations**

ECU.

UDP NM-clusters.

**clusters**

N/A

<span id="page-11-2"></span>**4.2 Applicability to car domains**

<span id="page-12-0"></span>**5 Dependencies to other modules**

**id UdpNm**

UdpNm\_\*

SoAd\_\*

<span id="page-12-1"></span>**5.1 File Structure**

<span id="page-12-2"></span>**5.1.1 Code File Structure**

**Nm**

**UdpNm**

**SoAd**

services to the Generic Network Management Interface (Nm).

Nm\_\*

UdpNM\_\*

UDP Network Management (UdpNm) uses services of the TCP/IP Stack and provides

**Figure 5.1: Dependencies on other modules.**

<span id="page-12-3"></span>**[SWS\_UdpNm\_00081]** dThe code file structure shall not be fully defined within this

These files shall contain all link time post build time configurable parameters.c*[\(SRS\\_-](#page-15-0)*

13 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

specification. However, the code file structure shall include the following files:

• UdpNm\_PBcfg.c (for post build time configurable parameters)

• UdpNm\_Lcfg.c (for link time configurable parameters)

*[BSW\\_00419,](#page-15-0) [SRS\\_BSW\\_00346,](#page-15-1) [SRS\\_BSW\\_00308\)](#page-14-1)*

Det\_ReportError

AUTOSAR CP R23-11

**DET**

<span id="page-13-0"></span>**5.2 Protocol layer dependencies**

col].

The Udp Network Management is based on the protocol mentioned in PRS Network-ManagementProtocol [\[4,](#page-10-6) Specification of the AUTOSAR Network Management Proto-

14 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

[\[SWS\\_UdpNm\\_00379\]](#page-26-1) [\[SWS\\_UdpNm\\_00466\]](#page-38-4)

[\[SWS\\_UdpNm\\_00014\]](#page-36-2) [\[SWS\\_UdpNm\\_00111\]](#page-20-1) [\[SWS\\_UdpNm\\_00112\]](#page-20-2) [\[SWS\\_UdpNm\\_00113\]](#page-20-3) [\[SWS\\_UdpNm\\_00119\]](#page-19-2) [\[SWS\\_UdpNm\\_00120\]](#page-19-3) [\[SWS\\_UdpNm\\_00121\]](#page-19-4) [\[SWS\\_UdpNm\\_00468\]](#page-17-1)

[\[SWS\\_UdpNm\\_00315\]](#page-54-2) [\[SWS\\_UdpNm\\_00317\]](#page-28-1) [\[SWS\\_UdpNm\\_00464\]](#page-28-2) [\[SWS\\_UdpNm\\_00495\]](#page-59-2)

[\[SWS\\_UdpNm\\_00178\]](#page-30-2) [\[SWS\\_UdpNm\\_00215\]](#page-45-1)

[\[SWS\\_UdpNm\\_00496\]](#page-23-3) [\[SWS\\_UdpNm\\_00503\]](#page-33-1)

[\[SWS\\_UdpNm\\_00486\]](#page-31-1) [\[SWS\\_UdpNm\\_00496\]](#page-23-3)

[\[SWS\\_UdpNm\\_00473\]](#page-32-0) [\[SWS\\_UdpNm\\_00488\]](#page-32-1)

[\[SWS\\_UdpNm\\_00486\]](#page-31-1) [\[SWS\\_UdpNm\\_00487\]](#page-31-2)

[\[SWS\\_UdpNm\\_00500\]](#page-33-2) [\[SWS\\_UdpNm\\_00501\]](#page-33-3)

[\[SWS\\_UdpNm\\_00498\]](#page-25-0) [\[SWS\\_UdpNm\\_00504\]](#page-34-2) [\[SWS\\_UdpNm\\_00505\]](#page-55-1) [\[SWS\\_UdpNm\\_00506\]](#page-55-2) [\[SWS\\_UdpNm\\_00507\]](#page-56-3) [\[SWS\\_UdpNm\\_00508\]](#page-56-4) [\[SWS\\_UdpNm\\_91009\]](#page-55-3) [\[SWS\\_UdpNm\\_91010\]](#page-56-5)

[\[SWS\\_UdpNm\\_00467\]](#page-38-5)

[\[SWS\\_UdpNm\\_91008\]](#page-56-2)

[\[SWS\\_UdpNm\\_00216\]](#page-46-1)

[\[SWS\\_UdpNm\\_00503\]](#page-33-1)

[\[SWS\\_UdpNm\\_00487\]](#page-31-2)

[\[SWS\\_UdpNm\\_00504\]](#page-34-2)

[\[SWS\\_UdpNm\\_00486\]](#page-31-1)

[\[SWS\\_UdpNm\\_00473\]](#page-32-0)

[\[SWS\\_UdpNm\\_00502\]](#page-33-4)

[\[SWS\\_UdpNm\\_00499\]](#page-26-2)

[\[SWS\\_UdpNm\\_00081\]](#page-12-3)

The following tables reference the requirements specified in [\[5\]](#page-10-7) and [\[6\]](#page-10-8) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

detect present nodes

Networking on CAN

Information) bit.

system error handling for errors that have impact on the Nm behavior.

optionally provide a possibility to

possibility to send user data

enable or disable the network management related communication configured for an active Nm node

contain a PNI (Partial Network

not relevant for the ECU

PN shutdown message

Networking on Ethernet

and evaluate the need for synchronized PNC shutdown in the role of a top-level PNC coordinator or intermediate PNC coordinator

synchronized PNC shutdown

retransmission of NM-PDUs

shall not define global data in their header files, but in the C file

5

15 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

synchronized PNC shutdown as

dropping all Nm messages that are

contain a PN shutdown request bit.

and evaluate the need for Partial Networking Learning (optional)

<span id="page-14-0"></span>**6 Requirements Tracing**

<span id="page-14-7"></span>**[RS\_Nm\_00137]** Nm shall perform communication

<span id="page-14-2"></span>**[RS\_Nm\_00153]** The Network Management shall

<span id="page-14-8"></span>**[RS\_Nm\_02503]** The Nm API shall optionally give the

<span id="page-14-9"></span>**[RS\_Nm\_02512]** The Nm shall give the possibility to

<span id="page-14-3"></span>**[RS\_Nm\_02517]** CanNm shall support Partial

<span id="page-14-4"></span>**[RS\_Nm\_02519]** The Nm Control Bit Vector shall

<span id="page-14-16"></span>**[RS\_Nm\_02540]** The Nm Control Bit Vector shall

<span id="page-14-10"></span>**[RS\_Nm\_02546]** UdpNm shall support Partial

<span id="page-14-13"></span>**[RS\_Nm\_02544]** Nm shall forward the indication of a

<span id="page-14-11"></span>**[RS\_Nm\_02547]** <Bus>Nm shall be able to propagate

<span id="page-14-14"></span>**[RS\_Nm\_02548]** <Bus>Nm shall be able to propagate

(optional)

<span id="page-14-5"></span>**[RS\_Nm\_02572]** <Bus>Nm shall transmit requests for

NM-PDU

<span id="page-14-1"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software Modules

<span id="page-14-15"></span>**[RS\_Nm\_02571]** Nm shall handle requests for

<span id="page-14-6"></span>**[RS\_Nm\_02573]** <Bus>Nm shall handle

<span id="page-14-12"></span>**[RS\_Nm\_02527]** Nm shall implement a filter algorithm

[\[SWS\\_UdpNm\\_00081\]](#page-12-3)

[\[SWS\\_UdpNm\\_91008\]](#page-56-2)

[\[SWS\\_UdpNm\\_00081\]](#page-12-3)

4

**Table 6.1: RequirementsTracing**

16 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Requirement Description Satisfied by**

set of module files

Modules shall provide at least a basic

Modules callback functions shall avoid return types other than void if

parameter is implemented as const it should be placed into a separate

<span id="page-15-1"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software

<span id="page-15-2"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic Software

possible

<span id="page-15-0"></span>**[SRS\_BSW\_00419]** If a pre-compile time configuration

c-file

<span id="page-16-0"></span>**7 Functional specification**

Specification of Communication Manager].

the following two key-requirements:

defined as follows:

[8](#page-41-0) ["API specification"](#page-41-0)

algorithm.

<span id="page-16-2"></span>**7.2 Operational Modes**

visible at the modules interface:

The AUTOSAR UdpNm is based on decentralized direct network management strategy, which means that every network node performs activities self-sufficient depending only on the UDP packets received and/or transmitted within the communication system.

The AUTOSAR UdpNm coordination algorithm is based on periodic NM packets, which are received by all nodes in the cluster via broadcast transmission. Reception of NM packets indicates that sending nodes want to keep the NM-cluster awake. If any node is ready to go to the Bus-Sleep Mode, it stops sending NM packets, but as long as NM packets from other nodes are received, it postpones transition to the Bus-Sleep Mode. Finally, if a dedicated timer elapses because no NM packets are received anymore, every node initiates transition to the Bus-Sleep Mode. If any node in the NM-cluster requires bus-communication, it can keep the NM-cluster awake by transmitting NM packets. For more details concerning the wakeup procedure itself, please refer to [\[7,](#page-10-9)

The main concept of the AUTOSAR UdpNm coordination algorithm can be defined by

<span id="page-16-3"></span>**[SWS\_UdpNm\_00088]** dThe parameter UdpNmStayInPbsEnabled shall match pa-

**Note:** [PRS\_Nm\_00506] implicitly contains that if UdpNmStayInPbsEnabled is enabled UdpNm will never be left due to a timeout, i.e. UdpNm will stay in Prepare Bus-Sleep Mode until either ECU goes to Power Off or any restart reason applies.

The overall state machine of the AUTOSAR UdpNm coordination algorithm can be

**[SWS\_UdpNm\_00089]** dThe AUTOSAR UdpNm state machine shall contain states, transitions and triggers required for the AUTOSAR UdpNm coordination algorithm as

**Note:** A UML state chart of the AUTOSAR UdpNm state machine from the point of view of one single node in the NM cluster can be found in the API specifications chapter

This chapter describes the operational modes of the AUTOSAR UdpNm coordination

**[SWS\_UdpNm\_00092]** dThe AUTOSAR UdpNm shall contain three operational modes

17 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

rameter NmStayInPbsEnabled from the [PRS\_Nm\_00506] specification.c*()*

seen from the point of view of one single node in the NM cluster.c*()*

<span id="page-16-1"></span>**7.1 Coordination algorithm**

**[SWS\_UdpNm\_00093]** dChanges of the AUTOSAR UdpNm operational modes shall

**[SWS\_UdpNm\_00094]** dThe Network Mode shall consist of three internal states:

<span id="page-17-2"></span>**[SWS\_UdpNm\_00095]** dWhen the Network Mode is entered from Bus-Sleep Mode or Prepare Bus-Sleep Mode, by default, the Repeat Message State shall be entered.c*()*

**[SWS\_UdpNm\_00096]** dWhen the Network Mode is entered, the NM-Timeout Timer

**[SWS\_UdpNm\_00097]** dWhen the Network Mode is entered, the UdpNm shall notify

**[SWS\_UdpNm\_00098]** dUpon successful reception of an NM PDU (call of UdpNm\_SoAdIfRxIndication) in Network Mode, the NM-Timeout Timer shall be

**[SWS\_UdpNm\_00099]** dUpon transmission of an NM PDU (call of UdpNm\_SoAdIfTxConfirmation with E\_OK) in the Network Mode, the NM-Timeout

**Note:** As no transmission confirmation is available from the SoAd or the TCP/IP stack it is assumed that each Network Management PDU transmission request results in a

**[SWS\_UdpNm\_00206]** dThe NM-Timeout Timer shall be reset every time it is started

<span id="page-17-1"></span>**[SWS\_UdpNm\_00468]** dIf function UdpNm\_PnLearningRequest is called on a channel where UdpNmDynamicPncToChannelMappingEnabled is set to TRUE and Udp Nm is in the Network Mode the UdpNm module shall set the Repeat Message Bit and the Partial Network Learning Bit in the CBV to 1 on this channel and change to or restart

18 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

be signalled to the upper layer by means of call-back functions.c*()*

• Network Mode

• Bus-Sleep Mode

<span id="page-17-0"></span>**7.2.1 Network Mode**

• Repeat Message State

• Normal Operation State

the upper layer by calling Nm\_NetworkMode.c*()*

successful Network Management PDU transmission.

the Repeat Message State.c*[\(RS\\_Nm\\_00153\)](#page-14-2)*

• Ready Sleep State

Timer shall be restarted.c*()*

shall be started.c*()*

restarted.c*()*

or restarted.c*()*

c*()*

c*()*

• Prepare Bus-Sleep Mode

<span id="page-18-1"></span>**[SWS\_UdpNm\_00469]** dIf the bits Partial Network Learning and Repeat Message Request both are received with value 1 on a channel where UdpNmDynamicPncToChannelMappingEnabled is set to TRUE and UdpNm is in the Network Mode the UdpNm module shall set the Partial Network Learning Bit in the CBV to 1 on this channel and change to or restart the Repeat Message State.c*()*

**Note:** Restart in [\[SWS\\_UdpNm\\_00468\]](#page-17-1) or [\[SWS\\_UdpNm\\_00469\]](#page-18-1) means that UdpNm is already in Repeat Message State and then a complete re-entry of the Repeat Mes-

For nodes that are not in passive mode (refer to chapter [7.7.3](#page-28-0) ["Passive Mode \(op](#page-28-0)[tional\)"](#page-28-0)) the Repeat Message State ensures, that any transition from Bus-Sleep or Prepare Bus-Sleep to the Network Mode becomes visible for the other nodes on the network. Additionally it ensures that any node stays active for a minimum amount of time (UdpNmRepeatMessageTime). Optionally it can be used for detection of present

**[SWS\_UdpNm\_00100]** dWhen the Repeat Message State is entered from Bus-Sleep Mode, Prepare-Bus-Sleep Mode, Normal Operation State or Ready Sleep State trans-

**[SWS\_UdpNm\_00101]** dWhen the NM-Timeout Timer expires in the Repeat Message

**[SWS\_UdpNm\_00102]** dThe NM shall stay in the Repeat Message State for a configurable amount of time determined by the UdpNmRepeatMessageTime (configuration

**[SWS\_UdpNm\_00103]** dWhen Repeat Message State is left, the Normal Operation State shall be entered, if the network has been requested (see

**[SWS\_UdpNm\_00106]** dWhen Repeat Message State is left, the Ready Sleep State shall be entered, if the network has been released (see [\[SWS\\_UdpNm\\_00105\]](#page-22-3)).c*()*

**[SWS\_UdpNm\_00107]** dIf UdpNmNodeDetectionEnabled is set to TRUE UdpNm

<span id="page-18-2"></span>**[SWS\_UdpNm\_00470]** dIf UdpNmDynamicPncToChannelMappingEnabled is set to TRUE UdpNm shall clear the Partial Network Learning Bit when leaving the Repeat

19 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

shall clear the Repeat Message Bit when leaving Repeat Message State.c*()*

mission of NM packets shall be (re-) started unless passive mode is enabled.c*()*

parameter); after that time the Repeat Message State shall be left.c*()*

sage State has to be performed once.

State, the NM-Timeout Timer shall be restarted.c*()*

<span id="page-18-0"></span>**7.2.1.1 Repeat Message State**

[\[SWS\\_UdpNm\\_00104\]](#page-22-2)).c*()*

Message State.c*()*

nodes.

The Normal Operation State ensures that any node can keep the NM-cluster awake as

**[SWS\_UdpNm\_00116]** dWhen the Normal Operation State is entered from Ready Sleep State, transmission of NM PDUs shall be started unless passive mode is en-

**[SWS\_UdpNm\_00117]** dWhen the NM-Timeout Timer expires in the Normal Operation

**[SWS\_UdpNm\_00118]** dWhen the network is released and the current state is Normal Operation State, the Normal Operation State shall be left and the Ready Sleep state

<span id="page-19-2"></span>**[SWS\_UdpNm\_00119]** dIf UdpNmNodeDetectionEnabled is set to TRUE and Repeat Message Request bit is received in the Normal Operation State, UdpNm shall

<span id="page-19-3"></span>**[SWS\_UdpNm\_00120]** dIf UdpNmNodeDetectionEnabled is set to TRUE and function UdpNm\_RepeatMessageRequest is called in the Normal Operation State,

<span id="page-19-4"></span>**[SWS\_UdpNm\_00121]** dIf UdpNmNodeDetectionEnabled is set to TRUE and function UdpNm\_RepeatMessageRequest is called in the Normal Operation State,

The Ready Sleep State ensures that any node in the NM-cluster waits with transition to the Prepare Bus-Sleep Mode as long as any other node keeps the NM-cluster awake.

**[SWS\_UdpNm\_00108]** dWhen the Ready Sleep State is entered from Repeat Message State or Normal Operation State, transmission of NM PDUs shall be stopped.c

**Note:** If passive mode is enabled no NM PDUs are transmited, no action is required. If passive mode is disabled, in some cases NM PDUs have to be transmitted in Ready Sleep State to grant a synchronized shutdown in the network, e.g. re-transmission of

**[SWS\_UdpNm\_00109]** dWhen the NM-Timeout Timer expires in the Ready Sleep State, the Ready Sleep State shall be left and the Prepare Bus-Sleep Mode shall be

**[SWS\_UdpNm\_00110]** dWhen the network is requested and the current state is the Ready Sleep State, the Ready Sleep State shall be left and the Normal Operation

20 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

abled or the NM message transmission ability has been disabled.c*()*

<span id="page-19-0"></span>**7.2.1.2 Normal Operation State**

long as the network functionality is required.

State, the NM-Timeout Timer shall be restarted.c*()*

shall be entered (refer to [\[SWS\\_UdpNm\\_00105\]](#page-22-3)).c*()*

UdpNm shall enter Repeat Message State.c*[\(RS\\_Nm\\_00153\)](#page-14-2)*

UdpNm shall set the Repeat Message Bit.c*[\(RS\\_Nm\\_00153\)](#page-14-2)*

State shall be entered (refer to SWS\_UdpNm\_00104).c*()*

enter Repeat Message State.c*[\(RS\\_Nm\\_00153\)](#page-14-2)*

<span id="page-19-1"></span>**7.2.1.3 Ready Sleep State**

PN shutdown messages.

entered.c*()*

*()*

<span id="page-20-1"></span>**[SWS\_UdpNm\_00111]** dIf UdpNmNodeDetectionEnabled is set to TRUE and Repeat Message Request bit is received in the Ready Sleep State, UdpNm shall enter

<span id="page-20-2"></span>**[SWS\_UdpNm\_00112]** dIf UdpNmNodeDetectionEnabled is set to TRUE and function UdpNm\_RepeatMessageRequest is called in the Ready Sleep State, UdpNm

<span id="page-20-3"></span>**[SWS\_UdpNm\_00113]** dIf UdpNmNodeDetectionEnabled is set to TRUE and function UdpNm\_RepeatMessageRequest is called in the Ready Sleep State, UdpNm

The purpose of the Prepare Bus Sleep state is to ensure that all nodes have time to stop their network activity before the Bus Sleep state is entered. Bus activity is calmed down (i.e. queued messages are transmitted in order to empty all Tx-buffers) and

**[SWS\_UdpNm\_00114]** dWhen Prepare Bus-Sleep Mode is entered, the UdpNm shall

**[SWS\_UdpNm\_00124]** dUpon successful reception of an NM PDU in the Prepare Bus-Sleep Mode, the Prepare Bus-Sleep Mode shall be left and the Network Mode shall be entered; by default the Repeat Message State is entered (refer to

**[SWS\_UdpNm\_00123]** dWhen the network is requested in the Prepare Bus-Sleep Mode, the Prepare Bus-Sleep Mode shall be left and the Network Mode shall be entered; by default the Repeat Message State is entered (refer to

**[SWS\_UdpNm\_00122]** dWhen the network has been requested (see [\[SWS\\_UdpNm\\_00104\]](#page-22-2)) in the Prepare Bus-Sleep Mode and the UdpNm module has entered Network Mode and if UdpNmImmediateRestartEnabled (configuration parameter) is TRUE, the UdpNm module shall transmit a Network Management PDU.c

Rationale: Other nodes in the cluster are still in Prepare Bus-Sleep Mode; in the exceptional situation described above transition into the Bus-Sleep Mode shall be avoided

Caused by the transmission offset for Network Management PDUs in UdpNm, the transmission of the first Network Management PDU in Repeat Message State can be delayed significantly. In order to avoid a delayed re-start of the network the transmis-

21 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

finally there is no activity on the bus in the Prepare Bus-Sleep Mode.

notify the upper layer by calling Nm\_PrepareBusSleepMode.c*()*

and bus-communication shall be restored as fast as possible.

sion of a Network Management PDU can be requested immediately.

Repeat Message State.c*[\(RS\\_Nm\\_00153\)](#page-14-2)*

<span id="page-20-0"></span>**7.2.2 Prepare Bus-Sleep Mode**

[\[SWS\\_UdpNm\\_00095\]](#page-17-2)).c*()*

[\[SWS\\_UdpNm\\_00095\]](#page-17-2))c*()*

*()*

shall enter Repeat Message State.c*[\(RS\\_Nm\\_00153\)](#page-14-2)*

shall set the Repeat Message Bit.c*[\(RS\\_Nm\\_00153\)](#page-14-2)*

**Note:** If UdpNmImmediateRestartEnabled is TRUE and a wake-up line is used, a burst of Network Management PDUs occurs if all network nodes get a network request

The purpose of the Bus-Sleep state is to reduce power consumption in the node, when

The communication controller is switched to sleep mode, respective wakeup mechanisms are activated and finally power consumption is reduced to the adequate level in

If UdpNmStayInPbsEnabled is disabled and configurable amount of time determined by the UdpNmTimeoutTime + UdpNmWaitBusSleepTime (both configuration parameters) is identically configured for all nodes in the network management cluster, all nodes in the network management cluster that are coordinated with use of the AUTOSAR NM algorithm perform the transition into the Bus-Sleep Mode at approxi-

**Note:** The parameters UdpNmTimeoutTime and UdpNmWaitBusSleepTime should have the same values within all network nodes of the NM-cluster. Depending on the specific implementation, transition into the Bus-Sleep Mode takes place approximately at the same time. The time jitter experienced for this transition depends on the following

• NM PDUs waiting time in the Tx-queue (if transmission confirmation is made

For a best case estimation only oscillator drift should be taken into account for a configurable amount of time determined by the value UdpNmTimeoutTime +

**[SWS\_UdpNm\_00126]** dWhen Bus-Sleep Mode is entered, the UdpNm shall notify the upper layer by calling Nm\_BusSleepMode; this shall not be the case if Bus-Sleep

**[SWS\_UdpNm\_00127]** dWhen the UdpNm module receives successfully Network Management PDU in the Bus-Sleep Mode (call of UdpNm\_SoAdIfRxIndication), the UdpNm module shall notify the upper layer by calling the callback function

Rationale: To avoid race conditions and state inconsistencys between Network and Mode Management, UdpNm will not automatically perform the transition from Bus-Sleep Mode to Network Mode. UdpNm will only inform the upper layers which have to

22 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

• NM-task cycle time (if tasks are not synchronized with a global time),

in Prepare Bus-Sleep Mode.

<span id="page-21-0"></span>**7.2.3 Bus-Sleep Mode**

the Bus-Sleep Mode.

mately the same time.

factors:

no messages are to be exchanged.

• internal clock precision (oscillator's drift),

immediately after transmit request).

Mode is entered by default at initialization.c*()*

Nm\_NetworkStartIndication.c*()*

UdpNmWaitBusSleepTime (both configuration parameters).

make the wake-up decision. NM packet reception in Bus-Sleep Mode must be handled

**[SWS\_UdpNm\_00128]** dIf UdpNm\_PassiveStartUp is called in the Bus-Sleep Mode or Prepare Bus Sleep Mode, the UdpNm module shall enter the Network Mode; by default the Repeat Message State is entered (refer to [\[SWS\\_UdpNm\\_00095\]](#page-17-2) and

**Note:** In the Prepare Bus-Sleep Mode and Bus-Sleep Mode is assumed that the net-

**[SWS\_UdpNm\_00129] :** dWhen the network is requested in Bus-Sleep Mode, the Udp Nm module shall enter the Network Mode; by default the UdpNm module shall enter the Repeat Message State (refer to SWS\_UdpNm\_00095 and SWS\_UdpNm\_00104).c

Network states (i.e. 'requested' and 'released') are two additional states of the AUTOSAR UdpNm state machine that exist in parallel to the state machine. Network states denote, whether the software components need to communicate on the bus (the network state is then 'requested'); or whether the software components don't have to communicate on the bus (the bus network state is then 'released'); note that if the network is released an ECU may still communicate because some other ECU still request

<span id="page-22-2"></span>**[SWS\_UdpNm\_00104]** dThe function call UdpNm\_NetworkRequest shall request the

<span id="page-22-3"></span>**[SWS\_UdpNm\_00105]** dThe function call UdpNm\_NetworkRelease shall release the

**[SWS\_UdpNm\_00141]** dAfter successful initialization the Network Management state

**Note:** The UdpNm module should be initialized after SoAd is initialized and before any

**[SWS\_UdpNm\_00143]** dWhen initialized, by default, the UdpNm module shall set the

**[SWS\_UdpNm\_00144]** dWhen initialized, by default, the UdpNm module shall enter

23 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

network. I.e. the UdpNm module shall change network state to 'requested'.c*()*

network. I.e. the UdpNm module shall change network state to 'released'.c*()*

depending on the current state of the ECU shutdown or startup process.

work is released, unless bus communication is explicitly requested.

[\[SWS\\_UdpNm\\_00104\]](#page-22-2)).c*()*

<span id="page-22-0"></span>**7.3 Network states**

the network.

<span id="page-22-1"></span>**7.4 Initialization**

shall be set to BusSleep Mode.c*()*

network state to 'released'.c*()*

the Bus-Sleep Mode.c*()*

other network management service is called.

*()*

**[SWS\_UdpNm\_00060]** dThe function UdpNm\_Init shall select the active configuration set by means of a configuration pointer parameter being passed (see

**[SWS\_UdpNm\_00033]** dAfter initialization the transmission of NM messages shall be

**[SWS\_UdpNm\_00025]** dAfter initialization each byte of the user data bytes shall be

**[SWS\_UdpNm\_00085]** dAfter initialization the Control Bit Vector shall be set to

**[SWS\_UdpNm\_00485]** dDuring initialization and if UdpNmPnEnabled is TRUE, the

<span id="page-23-3"></span>**[SWS\_UdpNm\_00496]** dUdpNmSynchronizedPncShutdownEnabled is set to TRUE, the UdpNm module shall consider transmission of PN shutdown message as inactive

**[SWS\_UdpNm\_00148]** dAll instances of UDP NM on different ECUs in one NM cluster

**[SWS\_UdpNm\_00146]** dThe AUTOSAR UdpNm coordination algorithm shall be processor independent, meaning it shall not rely on any processor specific hardware support and thus shall be realizable on any processor architecture that is within the scope

**[SWS\_UdpNm\_00246]** dThe configuration parameter UdpNmTimeoutTime shall de-

**[SWS\_UdpNm\_00247]** dThe configuration parameter UdpNmRepeatMessageTime shall determine the AUTOSAR UdpNm timing parameter Repeat Message Time.c*()*

**[SWS\_UdpNm\_00248]** dThe configuration parameter UdpNmWaitBusSleepTime shall determine the AUTOSAR UdpNm timing parameter Wait Bus-Sleep Time.c*()*

**[SWS\_UdpNm\_00249]** dThe optional configuration parameter UdpNmRemoteSleepIndTime shall determine the AUTOSAR UdpNm timing

24 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

termine the AUTOSAR UdpNm timing parameter NM-Timeout Time.c*()*

UdpNm module shall set each byte of the PNC bit vector to 0x00.c*()*

after initialization.c*[\(RS\\_Nm\\_02517,](#page-14-3) [RS\\_Nm\\_02519\)](#page-14-4)*

shall use the same UDP receive port.c*()*

<span id="page-23-1"></span>**7.5.1 Processor architecture**

<span id="page-23-2"></span>**7.5.2 Timing parameters**

parameter Remote Sleep Indication Time.c*()*

[\[SWS\\_UdpNm\\_00208\]](#page-43-3)).c*()*

stopped.c*()*

0x00.c*()*

set to 0xFF.c*()*

<span id="page-23-0"></span>**7.5 Execution**

of AUTOSAR.c*()*

<span id="page-24-0"></span>**7.6 Communication Scheduling**

NM message transmission ability is enabled.

UdpNmPassiveModeEnabled is FALSE.

**Note:** The transmission mechanisms described in this chapter are only relevant if the

**[SWS\_UdpNm\_00072]** dThe transmission of NM messages shall be configurable by

**Note:** Passive nodes do not transmit NM messages, i.e. they can not actively influence the shut down decision, but they do receive NM message in order to be able to shut

**Note:** The transmission mechanisms described in this chapter are only relevant if

**[SWS\_UdpNm\_00237]** dThe UdpNm module shall provide the periodic transmission mode. In this transmission mode the UdpNm module shall send Network Management

**Note:** The periodic transmission mode is used in the "Repeat Message State" and

**[SWS\_UdpNm\_00005]** dIf the Repeat Message State is not entered via UdpNm\_NetworkRequest OR UdpNmImmediateNmTransmissions is zero the transmission of NM PDU shall be delayed by UdpNmMsgCycleOffset after entering

**Note:** This requirement covers also the case if Repeat Message State is entered from Network Operation State or Ready Sleep State due to Repeat Message Request or Bit (see [\[SWS\\_UdpNm\\_00111\]](#page-20-1), [\[SWS\\_UdpNm\\_00112\]](#page-20-2), [\[SWS\\_UdpNm\\_00119\]](#page-19-2), [\[SWS\\_UdpNm\\_00120\]](#page-19-3)). This means that in this case the immediate transmission is not used (even if UdpNmImmediateNmTransmissions > 0 and independent from configuration of UdpNmPnHandleMultipleNetworkRequests) i.e. UdpNmMsgCycleOffset will always be applied. This mechanism prevents bursts of

<span id="page-24-2"></span>**[SWS\_UdpNm\_00334]** dWhen entering the Repeat Message State from Bus Sleep Mode or Prepare Bus Sleep Mode because of UdpNm\_NetworkRequest() (active wakeup) and if UdpNmImmediateNmTransmissions is greater zero, the NM PDUs shall be transmitted using UdpNmImmediateNmCycleTime as cycle time. The transmission of the first NM PDU shall be triggered as soon as possible. After the transmission the Message Cycle Timer shall be reloaded with UdpNmImmediateNmCycleTime. The UdpNmMsgCycleOffset shall not be applied

**[SWS\_UdpNm\_00006]** dIf Normal Operation State is entered from Ready Sleep State

25 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

the transmission of NM PDUs shall be started immediately.c*()*

means of UdpNmPassiveModeEnabled (see [\[ECUC\\_UdpNm\\_00010\]](#page-70-0)).c*()*

<span id="page-24-1"></span>**7.6.1 NM Message Transmission**

down synchronously.

PDUs periodically.c*()*

NM messages.

in this case.c*()*

"Normal Operation State".

the repeat message state.c*()*

<span id="page-25-1"></span>**[SWS\_UdpNm\_00454]** dIf UdpNmPnHandleMultipleNetworkRequests is set to TRUE UdpNm\_NetworkRequest shall trigger a state transition from Network Mode to Repeat Message state. If PDU transmission ability is enabled the NM PDUs shall be transmitted using UdpNmImmediateNmCycleTime as cycle time. The transmission of the first NM PDU shall be triggered as soon as possible. After the transmission the Message Cycle Timer shall be reloaded with UdpNmImmediateNmCycleTime. The

**Note:** UdpNmImmediateNmTransmissions has to be greater zero in this case due

**[SWS\_UdpNm\_00330]** dIf NM PDUs shall be transmitted with UdpNmImmediateNmCycleTime (See [\[SWS\\_UdpNm\\_00334\]](#page-24-2) and [\[SWS\\_UdpNm\\_00454\]](#page-25-1)), UdpNm shall ensure that UdpNmImmediateNmTransmissions (including first immediate transmission) with this timing are requested successfully. If a transmission request to SoAd fails (E\_NOT\_OK is returned), UdpNm shall retry the transmission request in the next main function. Afterwards UdpNm shall continue transmitting NM PDUs using the

**Note:** While transmitting NM PDUs using the UdpNmImmediateNmCycleTime no other Nm PDUs shall be transmitted (i.e. the UdpNmMsgCycleTime transmission cycle

<span id="page-25-2"></span>**[SWS\_UdpNm\_00497]** dIf transmission of Network Management PDUs has been started, the UdpNm Message Cycle Timer expires and when UdpNmSynchronizedPncShutdownEnabled is set either to FALSE or if set to TRUE and additionally the transmission of PN shutdown messages is inactive, then the UdpNm module shall transmit a Network Management PDU by calling

<span id="page-25-0"></span>**[SWS\_UdpNm\_00498]** dIf transmission of Network Management PDUs has been started, the UdpNm Message Cycle Timer expires and when UdpNmSynchronizedPncShutdownEnabled is set to TRUE and the transmission of PN shutdown messages is active, the transmission of this NM PDU shall be

• A NM-PDU transmitted as PN shutdown messsage has to be sent immediately and therefore processing of cylic NM-PDUs transmitted with UdpNmMsgCycleTime has to be delayed. In rare cases this could lead to a

• The NM timing has to consider that an NM message transmitted with UdpNmMsgCycleTime may be delayed for more than one main function cycle time. Therefore the following condition has to be fulfilled to tolerate multiple delays of those NM Messages: (NmPnResetTime - UdpNmMsgCycleTime) > n \* UdpNmMainFunctionPeriod, where n denotes the number of tolerated delays

26 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

before the PnResetTime expires, if no NM message is received.

postponed to the next UdpNm\_Mainfunction call.c*[\(RS\\_Nm\\_02572\)](#page-14-5)*

delay of more than one main function cycle time.

UdpNmMsgCycleOffset shall not be applied in this case.c*()*

to [\[ECUC\\_UdpNm\\_00075\]](#page-76-0).

UdpNmMsgCycleTime.c*()*

SoAd\_IfTransmit.c*()*

is stopped).

**Note:**

<span id="page-26-2"></span>**[SWS\_UdpNm\_00499]** dIf the UdpNm module has requested a transmission of a NM-PDU, UdpNmSynchronizedPncShutdownEnabled is set to TRUE, the transmission of PN shutdown messages is active, UdpNm\_TxConfirmation is called with result E\_NOT\_OK or the transmission request for this NM-PDU was not accepted ( SoAd\_IfTransmit returned E\_NOT\_OK), then the UdpNm module shall perform a retransmission of a NM-PDU for this NM-Channel in the next main function call.c*[\(RS\\_-](#page-14-6)*

• UdpNm has to perform a retry transmission handling for a NM-PDU in the context of the main function calls, if the transmission of PN shutdown messages is active and if the transmission of this NM-PDU was not accepted or was not confirmed by the lower layer. The retry transmission requests should cover error cases, where

• The dependency to a pending transmission confirmation indicated by the lower layer, should support reliable communication, e.g. ensure PN shutdown message was transmitted on the bus or avoid transmissions of outdated PN shutdown mes-

**[SWS\_UdpNm\_00040]** dIf the UdpNm Message Cycle Timer expires it shall be

**[SWS\_UdpNm\_00051]** dIf transmission of NM PDUs has been stopped the UdpNm

**[SWS\_UdpNm\_00007]** dIf parameter UdpNmRetryFirstMessageRequest (see [\[ECUC\\_UdpNm\\_00085\]](#page-82-0)) is TRUE and if the first transmit request after transition from Bus Sleep to Repeat Message State is not accepted by SoAd, the message request shall be repeated in the next main function until one transmit request is accepted by

**Note:** This feature can be used in case of partial network wakeup filter to avoid a blocking of all messages in case of passive start-up and first message request is not accepted by SoAd due to EthSM could not enable transmission path fast enough (e.g.

<span id="page-26-1"></span>**[SWS\_UdpNm\_00379]** dIf UdpNm\_SoAdIfTxConfirmation is called with result E\_NOT\_OK, UdpNm shall call the function Nm\_TxTimeoutException.c*[\(RS\\_Nm\\_-](#page-14-7)*

If an NM message has been successfully received, the SoAd will call

27 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

the lower layer cannot transmit the Nm messages.

restarted with UdpNmMsgCycleTime.c*()*

Message Cycle Timer shall be canceled.c*()*

in case of asynchronous transceiver handling).

<span id="page-26-0"></span>**7.6.2 NM Message Reception**

UdpNm\_SoAdIfRxIndication.

sages, if for example queueing in the lower layer is configured.

*[Nm\\_02573\)](#page-14-6)*

**Note:**

SoAd.c*()*

*[00137\)](#page-14-7)*

**[SWS\_UdpNm\_00035]** dUpon a call of UdpNm\_SoAdIfRxIndication, the UdpNm module shall copy the data of the Network Management PDU referenced in the function

**[SWS\_UdpNm\_00037]** dWhen an NM PDU has been received, the Nm function Nm\_PduRxIndication shall be called, if UdpNmPduRXIndicationEnabled (con-

The "Remote Sleep Indication" denotes a situation, where a node in Normal Operation State finds all other nodes in the cluster are ready to sleep. The node still in Normal

**[SWS\_UdpNm\_00149]** dDetection of remote sleep indication shall be statically configurable with use of the UdpNmRemoteSleepIndEnabled switch (configuration param-

**[SWS\_UdpNm\_00150]** dIf no NM PDUs are received in the Normal Operation State for a configurable amount of time determined by the UdpNmRemoteSleepIndTime (configuration parameter), the NM shall notify the Generic Network Management Interface that all other nodes in the cluster are ready to sleep (the so-called 'Remote Sleep

**[SWS\_UdpNm\_00151]** dIf Remote Sleep Indication has been previously detected and if an NM PDU is received in the Normal Operation State or Ready Sleep State again, the NM shall notify the Generic Network Management Interface that some nodes in the cluster are not ready to sleep anymore (the so-called 'Remote Sleep Cancellation') by

**[SWS\_UdpNm\_00152]** dIf Remote Sleep Indication has been previously detected and if Repeat Message State is entered from Normal Operation State or Ready Sleep State, the UdpNm shall notify the Generic Network Management Interface that some nodes in the cluster are not ready to sleep anymore (the so-called 'Remote Sleep Cancellation')

**[SWS\_UdpNm\_00154]** dThe NM shall reject a check of Remote Sleep Indication in Bus-Sleep Mode, Prepare Bus-Sleep Mode and Repeat Message State; the service

**[SWS\_UdpNm\_00158]** dSupport of NM user data shall be statically configurable using

28 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

parameter to an internal buffer.c*()*

figuration parameter) is TRUE.c*()*

<span id="page-27-0"></span>**7.7 Additional features**

eter).c*()*

<span id="page-27-1"></span>**7.7.1 Detection of Remote Sleep Indication (optional)**

Indication') by calling Nm\_RemoteSleepIndication.c*()*

Operation State will still keep the bus awake.

calling Nm\_RemoteSleepCancellation.c*()*

by calling Nm\_RemoteSleepCancellation.c*()*

<span id="page-27-2"></span>**7.7.2 User Data (optional)**

shall not be executed and E\_NOT\_OK shall be returned.c*()*

the UdpNmUserDataEnabled switch (configuration parameter).c*()*

**[SWS\_UdpNm\_00159]** dWhen UdpNm\_SetUserData is called, the NM user data for NM packets transmitted next on the bus shall be set; operation of setting the NM user

**[SWS\_UdpNm\_00160]** dWhen UdpNm\_GetUserData is called, the NM user data contained in the payload of the most recently received NM PDU shall be provided;

**Note:** If NM user data is configured it will be sent for sure in the Repeat Message

**[SWS\_UdpNm\_00312]** dIf UdpNmComUserDataSupport is enabled the API

<span id="page-28-1"></span>**[SWS\_UdpNm\_00317]** dIf UdpNmComUserDataSupport is enabled and NM-PDU is not configured for triggered transmission in SoAd ( SoAdBswModules/SoAdIfTriggerTransmit = FALSE), the UdpNm shall collect the NM User Data from the referenced NM I-PDU by calling PduR\_UdpNmTriggerTransmit and combine the user data with the further NM bytes each time before it requests the transmission of the corresponding NM

**Note:** In case of triggered transmission no data is needed at the transmission request, just the length is needed. The data will be collected within UdpNm\_SoAdIfTriggerTransmit (see chapter [8.4.3](#page-58-1) ["UdpNm\\_SoAdIfTriggerTrans-](#page-58-1)

<span id="page-28-2"></span>**[SWS\_UdpNm\_00464]** dIf UdpNmComUserDataSupport is enabled and if UdpNm is in RepeatMessage state or NormalOperation state and if UdpNm\_Transmit is called, UdpNm shall request an additional transmission of the NM PDU with the current data.c

**Note:** The call of UdpNm\_Transmit request to transmit a NM PDU between the periodic transmissions with the current data (e.g. system bytes, user data and PNC bit

In Passive Mode the node is only receiving NM messages but not transmitting any NM

**[SWS\_UdpNm\_00161]** dPassive Mode shall be statically configurable with use of the

**[SWS\_UdpNm\_00162]** dPassive Mode shall be statically configured consistent for all

**[SWS\_UdpNm\_00163]** dIf Passive Mode is used (configuration parameter

29 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

UdpNmPassiveModeEnabled switch (configuration parameter).c*()*

UdpNmPassiveModeEnabled) the following options must not be used:

operation of providing the NM user data shall guarantee data consistency.c*()*

State. In Ready Sleep State the user data will not be sent.

UdpNm\_SetUserData shall not be available.c*()*

message.c*[\(RS\\_Nm\\_02503\)](#page-14-8)*

<span id="page-28-0"></span>**7.7.3 Passive Mode (optional)**

instances within one ECU.c*()*

[mit"](#page-58-1)).

vector)

messages.

*[\(RS\\_Nm\\_02503\)](#page-14-8)*

data shall guarantee data consistency.c*()*

• Bus Synchronization

• Node Detection

c*()*

• Remote Sleep Indication

<span id="page-29-0"></span>**7.7.4 State change notification (optional)**

UdpNmStateChangeIndEnabled is TRUE).c*()*

shall disable the NM PDU transmission ability.c*()*

as the NM PDU transmission ability is disabled.

wrong usage of communication control.

Timeout Timer shall be stopped.c*()*

<span id="page-29-1"></span>**7.7.5 Communication Control (optional)**

(configuration parameter UdpNmBusSynchronizationEnabled)

(configuration parameter UdpNmRemoteSleepIndEnabled)

(configuration parameter UdpNmNodeDetectionEnabled)

**[SWS\_UdpNm\_00166]** dAll changes of the AUTOSAR UdpNm states shall be notified to the upper layer by calling Nm\_StateChangeNotification if the callback Nm\_StateChangeNotification is enabled (configuration parameter

**[SWS\_UdpNm\_00168]** dCommunication Control shall be statically configurable with

**[SWS\_UdpNm\_00170]** dThe optional service UdpNm\_DisableCommunication

**Note:** The NM coordination algorithm cannot work correctly if NM PDU transmission ability is disabled. Therefore it has to be ensured that the ECU is not shutdown as long

If UdpNm\_NetworkRelease is called and NM PDU transmission ability has been disabled, ECU will shut down. This ensures that ECU can shut down also in case of race conditions (e.g. diagnostic session left shortly before enabling communication) or a

**[SWS\_UdpNm\_00172]** dThe optional service UdpNm\_DisableCommunication

**[SWS\_UdpNm\_00173]** dWhen the Network Management PDU transmission ability is disabled, the UdpNm module shall stop the UdpNm Message Cycle Timer in order to

**[SWS\_UdpNm\_00174]** dWhen the NM PDU transmission ability is disabled, the NM-

**[SWS\_UdpNm\_00175]** dWhen the NM PDU transmission ability is disabled, the de-

30 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

shall return E\_NOT\_OK, if the current mode is not Network Mode.c*()*

tection of Remote Sleep Indication Timer shall be suspended.c*()*

stop the transmission of Network Management PDUs.c*()*

use of the UdpNmComControlEnabled switch (configuration parameter).c*()*

<span id="page-30-2"></span>**[SWS\_UdpNm\_00178]** dWhen the Network Management PDU transmission ability is enabled, the transmission of NM PDUs shall be started latest within the next NM main

**[SWS\_UdpNm\_00179]** dWhen the NM PDU transmission ability is enabled, the NM-

**[SWS\_UdpNm\_00180]** dWhen the NM PDU transmission ability is enabled, the detec-

**[SWS\_UdpNm\_00181]** dThe optional service UdpNm\_RequestBusSynchronization

When having more than one coordinator connected to the same bus a special bit in the CBV, the NmCoordinatorSleepReady bit is used to indicate that the main coordinator requests to start shutdown sequence. The main functionality of the algorithm

**[SWS\_UdpNm\_00320]** dIf the UdpNm called NM\_CoordReadyToSleepIndication and is still in Network Mode it shall notify the Nm by calling Nm\_CoordReadyToSleepCancellation on the first reception of a NM mes-

**[SWS\_UdpNm\_00364]** dIf UdpNm has entered Network mode or called Nm\_CoordReadyToSleepCancellation before it shall notify the NM by calling NM\_CoordReadyToSleepIndication on the first reception of NM message

**[SWS\_UdpNm\_00321]** dIf UdpNmCoodinatorSyncSupport is set to TRUE and the API UdpNm\_SetSleepReadyBit is called UdpNm shall set the "NM Coordinator Sleep Ready Bit" bit to passed value and trigger a single Network Management PDU.c

**[SWS\_UdpNm\_00322]** dThe API UdpNm\_SetSleepReadyBit() and the feature "Coordinated Bus Shutdown" shall only be available if

An overview regarding the partial network cluster functionality can be found in docu-

31 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

function.c*[\(RS\\_Nm\\_02512\)](#page-14-9)*

Timeout Timer shall be restarted.c*()*

is described in the Nm module.

<span id="page-30-1"></span>**7.8 Partial Networking**

ment [\[8,](#page-10-10) Guide to Mode Management].

*()*

tion of Remote Sleep Indication Timer shall be resumed.c*()*

<span id="page-30-0"></span>**7.7.6 NM Coordinator synchronization support (optional)**

shall return E\_NOT\_OK if the NM PDU transmission ability is disabled.c*()*

sage with the NmCoordinatorSleepReady bit (see CBV) set it to 0c*()*

with the NmCoordinatorSleepReady bit (see CBV) set to 1c*()*

UdpNmCoordinatorSyncSupport is set to TRUE.c*()*

**[SWS\_UdpNm\_00328]** dIf the UdpNmPnEnabled is FALSE, the UdpNm shall perform the normal Rx Indication handling and the partial networking extensions shall be dis-

**[SWS\_UdpNm\_00329]** dIf UdpNmPnEnabled is TRUE, the PNI bit in the received NM-PDU is 0 and UdpNmAllNmMessagesKeepAwake is TRUE, the UdpNm module shall perform the normal Rx Indication handling and omitting the extensions for partial net-

**[SWS\_UdpNm\_00462]** dIf UdpNmPnEnabled is TRUE, the PNI bit in the received NM-PDU is 0 and UdpNmAllNmMessagesKeepAwake is FALSE, the UdpNm module shall

<span id="page-31-1"></span>**[SWS\_UdpNm\_00486]** dIf UdpNmPnEnabled is set to TRUE, the PNI bit in the re-

• UdpNmSynchronizedPncShutdownEnabled is set to TRUE and the PNSR bit

then the UdpNm module shall extract the PNC bit vector from the received NM-PDU according to the partial network configuration (NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NM-channel) and forward the PNC bit vector by calling Nm\_PncBitVectorRxIndication.c*[\(RS\\_Nm\\_02546,](#page-14-10) [RS\\_Nm\\_-](#page-14-4)*

**Note:** The PNSR bit shall be evaluated only if

<span id="page-31-2"></span>**[SWS\_UdpNm\_00487]** dIf UdpNmPnEnabled is set to TRUE and Nm\_PncBitVectorRxIndication was called, then a received NM PDU shall

• the output value of RelevantPncRequestDetectedPtr is set to TRUE

• UdpNmAllNmMessagesKeepAwake is required to enable a gateway to stay

• As consequence of [\[SWS\\_UdpNm\\_00487\]](#page-31-2), a NM PDU is not considered for further processing if not all messages shall keep the ECU awake or no relevant PNC

32 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

ceived NM-PDU is set to 1 and one of the following pre-conditions is valid:

• UdpNmSynchronizedPncShutdownEnabled is set to FALSE

UdpNmSynchronizedPncShutdownEnabled is set to TRUE.

• UdpNmAllNmMessagesKeepAwake is set to TRUE OR

only be considered for further processing under the following conditions:

<span id="page-31-0"></span>**7.8.1 Rx Handling of NM PDUs**

ignore the received NM-PDU.c*()*

is set to 0

*[02519,](#page-14-4) [RS\\_Nm\\_02547\)](#page-14-11)*

c*[\(RS\\_Nm\\_02546,](#page-14-10) [RS\\_Nm\\_02527\)](#page-14-12)*

bit has been detected.

awake on any kind of NM-PDU.

**Note:**

Example:

abled.c*()*

working.c*()*

• UdpNmPduCbvPosition = 0

• UdpNmPduNidPosition = 1

• NmPncBitVectorOffset = 4

• NmPncBitVectorLength = 4

in the Nm module.

*[RS\\_Nm\\_02548\)](#page-14-14)*

• Calculated length of user data range = 2

Byte 2 and Byte 3 of the NM PDU contain user data and

CBV NID User Data PNC bit vector

shutdown handling, if the NM of an ECU is malfunction.

Byte 4 to Byte 7 of the NM PDU contain the PNC bit vector:

filter mask are used according to the partial network design e.g:

Byte 0 Byte 1 Byte 2 Byte 3 Byte 4 Byte 5 Byte 6 Byte 7

0x40 0x00 0xFF 0xFF 0x12 0x8E 0x80 0x01 **Table 7.1: Example NM PDU containing PNC bit vector**

For this example four NmPnFilterMaskBytes shall be defined. The values of the PN

• NmPnFilterMaskByteIndex = 0 with NmPnFilterMaskByteValue = 0x01

• NmPnFilterMaskByteIndex = 1 with NmPnFilterMaskByteValue = 0x97

• NmPnFilterMaskByteIndex = 2 with NmPnFilterMaskByteValue = 0x00

• NmPnFilterMaskByteIndex = 3 with NmPnFilterMaskByteValue = 0x00

**Note:** The offset for the PNC bit vector is derived from the Nm module ( NmPncBitVectorOffset). The PNC bit vector length is derived form the Nm module per NM-channel (NmPncBitVectorLength). The PN filter mask ( NmPnFilterMaskByteIndex and NmPnFilterMaskByteValue) located and used

<span id="page-32-0"></span>**[SWS\_UdpNm\_00473]** dIf UdpNmSynchronizedPncShutdownEnabled is TRUE, the PNI bit in the received NM-PDU is 1, the PNSR bit in the received NM-PDU is 1 and the corresponding ComMChannel configured via UdpNmComMNetworkHandleRef where this NM-PDU was received is actively coordinated (ComMPncGatewayType set to COMM\_GATEWAY\_TYPE\_ACTIVE), then the UdpNm module shall report the runtime error UDPNM\_E\_INVALID\_PN\_SYNC\_SHUTDOWN\_REQUEST to the Default Error Tracer, ignore the PNSR bit and handle the PDU as usual NM PDU.c*[\(RS\\_Nm\\_02544,](#page-14-13)*

**Note:** The handling should support the robustness of the PN regarding a synchronized

<span id="page-32-1"></span>**[SWS\_UdpNm\_00488]** dIf UdpNmSynchronizedPncShutdownEnabled is TRUE, the PNI bit in the received NM-PDU is set to 1 and the PNSR bit is set to 1, UdpNm module shall extract the PNC bit vector from the received NM-PDU according to the partial network configuration (NmPncBitVectorOffset and NmPncBitVectorLength

33 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

of the corresponding NM-channel) and forward the PNC bit vector by calling

**Note:** PNSR Bit set to 1 is only possible if a synchronized PNC shutdown is requested. A synchronized PNC shutdown should be handled across the PN topology. Therefore, it is assumed that either all coordinators have the synchronized PNC shutdown enabled or all coordinators have the synchronized PNC shutdown disabled. A mixture of both

**[SWS\_UdpNm\_00332]** dIf UdpNmPnEnabled is TRUE the UdpNm module shall set

**[SWS\_UdpNm\_00333]** dIf UdpNmPnEnabled is FALSE the UdpNm module shall set

<span id="page-33-2"></span>**[SWS\_UdpNm\_00500]** dIf UdpNmGlobalPnSupport is set to TRUE, the UdpNm module shall store the latest PNC bit vector per NM-channel everytime the PNC bit vector has been fetched from the Nm modul via call of Nm\_PncBitVectorTxIndicationc

<span id="page-33-3"></span>**[SWS\_UdpNm\_00501]** dIf UdpNmGlobalPnSupport is set to TRUE, a NM-PDU has been transmitted on a NM-Channel and UdpNm\_TxConfirmation is called with result E\_OK for this NM-PDU, then the UdpNm module shall forward the confirmation to Nm by calling Nm\_PncBitVectorTxConfirmation with the stored PNC bit vector (see [\[SWS\\_UdpNm\\_00500\]](#page-33-2)) for this NM-channel with result set to E\_OK.c*[\(RS\\_Nm\\_02571\)](#page-14-15)*

**Note:** The confirmation towards the Nm is always performed, independent of the reason for transmission of a NM-PDU (e.g. cyclic NM-PDU transmitted with

<span id="page-33-4"></span>**[SWS\_UdpNm\_00502]** dIf UdpNmGlobalPnSupport is set to TRUE, a NM-PDU has been transmitted on a NM-Channel and UdpNm\_TxConfirmation is called with result E\_NOT\_OK or the transmission request for this NM-PDU was not accepted ( SoAd\_IfTransmit returned E\_NOT\_OK) for this NM-PDU, then the UdpNm module shall forward the confirmation to Nm by calling Nm\_PncBitVectorTxConfirmation with the stored PNC bit vector (see [\[SWS\\_UdpNm\\_00500\]](#page-33-2)) for this NM-Channel with

**Note:** The call of Nm\_PncBitVectorTxConfirmation with E\_NOT\_OK is used by the Nm module to perform the synchronized PNC shutdown handling, if PNC shutdown

<span id="page-33-1"></span>**[SWS\_UdpNm\_00503]** dIf UdpNmPnEnabled is TRUE and a NM-PDU has to be transmitted (either as cylic NM-PDU transmitted with UdpNmMsgCycleTime (see [\[SWS\\_UdpNm\\_00497\]](#page-25-2)) or as PN shutdown message), the UdpNm module shall

34 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

UdpNmMsgCycleTime or NM-PDU transmitted as PN shutdown message).

would lead to an unsynchronized PNC shutdown, which has to be avoided.

**Note:** The usage of the CBV is mandatory in case Partial Networking is used.

Nm\_ForwardSynchronizedPncShutdown.c*[\(RS\\_Nm\\_02544\)](#page-14-13)*

<span id="page-33-0"></span>**7.8.2 Tx Handling of NM PDUs**

result set to E\_NOT\_OK.c*[\(RS\\_Nm\\_02571\)](#page-14-15)*

handling is configured.

*[\(RS\\_Nm\\_02571\)](#page-14-15)*

the value of the transmitted PNI bit in the CBV to 1.c*()*

the value of the transmitted PNI bit in the CBV always to 0.c*()*

additionally fetch the PNC bit vector by calling Nm\_PncBitVectorTxIndication and copy the PNC bit vector with respect to NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NM-channel to the NM-PDU before

• The transmission of a NM-PDU has to consider user data if the usage of user

• PNC bit vector is always fetched up front to a transmission request independent if SoAdTxPduTriggerTransmit is set to TRUE or FALSE. This should ensure to re-start the PN reset timer of the affected PNC in the Nm on a transmission

<span id="page-34-2"></span>**[SWS\_UdpNm\_00504]** dIf UdpNmSynchronizedPncShutdownEnabled is set to TRUE, the transmission of PN shutdown messages is active for this NM-Channel and no transmission confirmation of a previous call to transmit a NM-PDU as PN shutdown message on this NM-Channel is pending, then the UdpNm module shall request in the next main function call a transmission of a NM-PDU as PN shutdown message by

All internal PNC requests are maintained by ComM. ComM forwards the aggregated internal PNC requests per channel as PNC bit vector to NmIf. This PNC bit vector carries the so-called "Internal Request Array". The UdpNm has to retrieve the latest IRA from NmIf every time an NM\_PDU is transmitted. NmIf provides the IRA information to UdpNm and updates the PNC reset timer (each time a relevant PNC is transmitted,

**Note:** For all configured NM-channel where UdpNmPnEnabled is set to TRUE, the UdpNm will call Nm\_PncBitVectorTxIndication(<NM-channel>, <buffer to store the unfiltered PNC bit vector of aggregated internal PNC requests>) (see [\[SWS\\_UdpNm\\_00503\]](#page-33-1), [\[SWS\\_UdpNm\\_00506\]](#page-55-2) and [\[SWS\\_UdpNm\\_00508\]](#page-56-4)) to indicate the transmission and to retrieve the current internal PNC requests as PNC bit vector with respect to the configured NmPncBitVectorLength. The UdpNm will copy

received internal PNC requests to the PNC bit vector bytes of the NM-PDU.

<span id="page-34-1"></span>**7.8.4 Spontaneous Transmission of NM-PDUs via UdpNm\_NetworkRequest**

**[SWS\_UdpNm\_00362]** dIf UdpNm\_NetworkRequest is called, UdpNmPnHandleMultipleNetworkRequests is set to TRUE and UdpNm is in Ready Sleep State, Normal Operation State or Repeat Message State, UdpNm shall

35 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

requesting the transmission of the NM-PDU.c*[\(RS\\_Nm\\_02517,](#page-14-3) [RS\\_Nm\\_02519\)](#page-14-4)*

data is configured. Please refer to [7.7.2](#page-27-2) ["User Data \(optional\)"](#page-27-2).

calling SoAd\_IfTransmit.c*[\(RS\\_Nm\\_02540,](#page-14-16) [RS\\_Nm\\_02572\)](#page-14-5)*

<span id="page-34-0"></span>**7.8.3 Handling of Internal Requested Partial Network Clusters**

**Note:**

request.

the PNC reset timer is re-started).

change to or restart the Repeat Message State.c*()*

**Note:** If UdpNmPnHandleMultipleNetworkRequests is set to TRUE the UdpNm

**Note:** The PNC Control Module (e.g. ComM) is responsible to call UdpNm\_Network

The figure below shows an example for n bytes PDU length where the source node identifier is located in the first byte, the control bit vector in the second byte, user data is used and partial network is enabled. User data range is located between the system

**Table 7.2: Example of NM packet payload (NM PDU)**

The length of the Network Management PDU (NM PDU) is defined by the PduLength parameter in the "global" ECUC module ([EcuC003\_Conf], see Ecu Configuration

<span id="page-35-1"></span>**[SWS\_UdpNm\_00074]** dThe location of the source node identifier shall be config-

<span id="page-35-2"></span>**[SWS\_UdpNm\_00075]** dThe location of the control Bit vector shall be configurable by

**Note:** The location of the PNC bit vector is configurable by means of NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NMchannel. The location of the PNC bit vector is placed after the system bytes (control bit

**[SWS\_UdpNm\_00491]** dThe remaining bytes not assigned to Nm System Bytes or

**Note:** According to [\[9,](#page-10-11) System Template] (TPS\_SYST\_03069, TPS\_SYST\_03070, TPS\_SYST\_03071, TPS\_SYST\_03072) the use and location of user data is config-

36 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

urable by means of UdpNmPduNidPosition to Byte 0, Byte 1, or off.c*()*

vector and source node identifier) and within the PduLenght of the NM-PDU.

means of UdpNmPduCbvPosition to Byte 0, Byte 1, or off.c*()*

PNC bit vector shall be available for User Data.c*()*

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

feature 'Immediate Transmission' is mandatory.

Request if the PNC bits change.

bytes and the PNC bit vector:

**Byte 2** User data 0 **Byte 3** User data 1

**Byte i+2** User data i

**Byte i+3** PNC bit vector - byte 0 **Byte i+4** PNC bit vector - byte 1

**Byte n** PNC bit vector - byte j

**Byte 4** ...

**...** ...

specification).

**Note:**

**Byte 0** Source Node Identifier (default) **Byte 1** Control Bit Vector (default)

<span id="page-35-0"></span>**7.9 Payload (PDU) Structure**

urable. If user data are used, the user data are placed within the PduLenght of the NM-PDU and do not overlap with the range of system bytes or PNC bit vector. If partial network functionaliy is enabled (UdpNmPnEnabled is set to TRUE) and user data are used, the user data range is exclusively located either between the system bytes and the PNC bit vector or between the PNC bit vector and the end of the NM-PDU. The

• If the user data range resides between the system bytes and the PNC bit vector, then the length of the user data range is determined by the difference of the PNC

• If the user data range resides between the PNC bit vector and the end of the NM-PDU, then the length of the user data range is determined by the difference of the NM-PDU length and the position/index of the last byte of the PNC bit vector

If partial network functionaliy is disabled (UdpNmPnEnabled is set to FALSE) and user data are used, the user data range is determined by the difference of NM-PDU length

<span id="page-36-3"></span>**[SWS\_UdpNm\_00013]** dThe source node identifier shall be set with the configuration

**[SWS\_UdpNm\_00366]** dIf the UdpNm performs a state change from BusSleep state or PrepareBusSleep state to NetworkMode due to a call to UdpNm\_NetworkRequest() (i.e. due to an active wakeup) and UdpNmActiveWakeupBitEnabled is TRUE, the

**[SWS\_UdpNm\_00367]** dIf the UdpNm module leaves the NetworkMode and UdpNmActiveWakeupBitEnabled is TRUE, the UdpNm module shall clear the Active

<span id="page-36-2"></span>**[SWS\_UdpNm\_00014]** dIf UdpNmRepeatMsgIndEnabled is set to TRUE and the Repeat Message Request bit set to 1 is received UdpNm module shall call the callback function Nm\_RepeatMessageIndication. In case the Partial Network Learning Bit is also received and UdpNmDynamicPncToChannelMappingEnabled is set to TRUE the parameter pnLearningBitSet in this function call shall be set to TRUE, otherwise to

**[SWS\_UdpNm\_00373]** dThe position of the Car Wakeup bit in the NM-PDU is defined by the configuration parameters UdpNmCarWakeUpBytePosition and

37 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

parameter UDPNM\_NODE\_ID unless UdpNmPduNidPosition is set to off.c*()*

length of user data range shall be calculated according the following restrictions:

bit vector offset and the length of the system bytes.

(defined by PNC bit offset + PNC bit vector length)

UdpNm shall set the ActiveWakeupBit in the CBV.c*()*

<span id="page-36-0"></span>**7.10 Functional requirements on UdpNm API**

and the length of the system bytes.

WakeupBit in the CBV.c*()*

FALSE.c*[\(RS\\_Nm\\_00153\)](#page-14-2)*

<span id="page-36-1"></span>**7.11 Car Wakeup**

UdpNmCarWakeUpBitPosition.c*()*

**[SWS\_UdpNm\_00374]** dIf the Car Wakeup bit within any received NM-PDU is 1, UdpNmCarWakeUpRxEnabled is TRUE, and UdpNmCarWakeUpFilterEnabled is FALSE UdpNm shall call Nm\_CarWakeUpIndication and perform the standard Rx

**[SWS\_UdpNm\_00375]** dIf UdpNm\_GetPduData is called in the context of Nm\_CarWakeUpIndication and if UdpNmNodeDetectionEnabled or UdpNmUserDataEnabled or UdpNmNodeIdEnabled is set to TRUE, UdpNm shall return the PDU data of the PDU that causes the call of Nm\_CarWakeUpIndication.c

**Note:** This is required to enable ECU to identify detail about the sender of the Car

**[SWS\_UdpNm\_00376]** dIf UdpNmCarWakeUpFilterEnabled is TRUE, the Car Wakeup bit within any received NM-PDU is 1, UdpNmCarWakeUpRxEnabled is TRUE and the Node ID in the received NM-PDU is equal to UdpNmCarWakeUpFilterNodeId the UdpNm module shall call Nm\_CarWakeUpIndication and perform the standard Rx Indication handlingc

**Note:** The Car Wakeup filter is necessary to realize sub gateways that only consider

This section describes how the UdpNm module has to manage the error classes that

The general requirements document of AUTOSAR [\[5,](#page-10-7) General Requirements on Basic Software Modules] specifies that all basic software modules must distinguish (accord-

• **Development errors:** these errors should be detected and fixed during the development phase. In most cases, these errors are software errors. The detection errors that should only occur during development can be switched off for produc-

• **Production errors:** these errors are hardware errors and software exceptions that cannot be avoided and are expected to occur in the production (i.e. series)

38 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

tion code (by static configuration, namely preprocessor switches).

code. This kind of error is commonly known as a run-time error.

the Car Wakeup of the central Gateway to avoid wrong wakeups

may occur during the life cycle of this basic software.

ing to the product life cycle) two error types:

indication handling.c*()*

Wakeup request

<span id="page-37-0"></span>**7.12 Error Classification**

*()*

*()*

UDPNM\_E\_INIT\_FAILED 0x04

UDPNM\_E\_NETWORK\_TIMEOUT 0x11

UDPNM\_E\_INVALID\_PN\_SYNC\_SHUTDOWN\_

<span id="page-38-0"></span>**7.12.1 Development Errors**

UdpNm initialization has failed, e.g. selected

configuration set doesn't exist

<span id="page-38-1"></span>**7.12.2 Runtime Errors**

Normal Operation state)

NM-Timeout timer has expired outside Ready Sleep State (either in Repeat Message state or in

A NM message with PN Shutdown Request Bit was received on a channel that is actively coordinated by the ComM PNC Gateway.

to the Default Error Tracer.c*[\(RS\\_Nm\\_00137\)](#page-14-7)*

the Default Error Tracer.c*[\(RS\\_Nm\\_00137\)](#page-14-7)*

<span id="page-38-2"></span>**7.12.3 Transient Faults**

There are no transient faults.

<span id="page-38-3"></span>**7.12.4 Production Errors**

There are no production errors.

c*()*

c*()*

applicable.c*()*

**[SWS\_UdpNm\_00018] Definiton of development errors in module UdpNm** d

Null pointer has been passed as an argument UDPNM\_E\_PARAM\_POINTER 0x12

**[SWS\_UdpNm\_00465] Definiton of runtime errors in module UdpNm** d

*Type of error Related error code Error value*

REQUEST

<span id="page-38-4"></span>**[SWS\_UdpNm\_00466]** dWhen the NM-Timeout Timer expires in the Repeat Message State, the UdpNm module shall report the runtime error UDPNM\_E\_NETWORK\_TIMEOUT

<span id="page-38-5"></span>**[SWS\_UdpNm\_00467]** dWhen the NM-Timeout Timer expires in the Normal Operation State, the UdpNm module shall report runtime error UDPNM\_E\_NETWORK\_TIMEOUT to

39 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**[SWS\_UdpNm\_00189]** dDevelopment errors shall not be returned by API functions; in case of a development error, the respective API function will return E\_NOT\_OK, if

*Type of error Related error code Error value* API service used without module initialization UDPNM\_E\_UNINIT 0x01 API service called with wrong channel handle UDPNM\_E\_INVALID\_CHANNEL 0x02 API service called with wrong PDU ID. UDPNM\_E\_INVALID\_PDUID 0x03

AUTOSAR CP R23-11

0x20

<span id="page-39-0"></span>**7.12.5 Extended Production Errors**

<span id="page-39-2"></span>**7.14 Application notes**

<span id="page-39-3"></span>**7.14.1 Wakeup notification**

ration parameter).c*()*

<span id="page-39-5"></span>**7.15 Version check**

<span id="page-39-6"></span>**7.16 Parameter check**

Specification of ECU State Manager].

<span id="page-39-4"></span>**7.14.2 Coordination of coupled networks**

Nm\_SynchronizationPoint is not supported.

There are no extended production errors.

<span id="page-39-1"></span>**7.13 Scheduling of the main function**

For details refer to the chapter 8.5 "Scheduled functions" in SWS\_BSWGeneral.

Wakeup notification is defined in detail in the ECU State Manager specification [\[10,](#page-10-12)

**[SWS\_UdpNm\_00185]** dSupport of bus synchronization on demand shall be statically configurable with use of the UdpNmBusSynchronizationEnabled switch (configu-

**Note:** Since the shutdown of UdpNm can be done at any time, the call of the API

**[SWS\_UdpNm\_00196]** dIf detection of development errors is enabled by UDPNM\_DEV\_ERROR\_DETECT (configuration parameter), validity checks for all

**[SWS\_UdpNm\_00197]** dParameter type checking shall be performed at compile time; if types do not match, the compilation process shall be stopped and respective compilation warnings or errors shall be returned as far as supported by the compiler.c*()*

**[SWS\_UdpNm\_00198]** dParameter value check (for parameters of the constant value) shall be performed at configuration time; if the value is invalid, the configuration process

40 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

For details refer to the chapter 5.1.8 "Version Check" in SWS\_BSWGeneral.

input parameters shall be performed for each UDP NM API service call.c*()*

shall be stopped and the respective configuration error shall be reported.c*()*

**[SWS\_UdpNm\_00199]** dParameter value check (for parameters of the variable value) shall be performed at execution time; if the value is invalid, execution of a service shall

41 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

be denied and the respective development error shall be reported.c*()*

<span id="page-40-0"></span>**7.17 Security Events**

The module does not report security events.

**[SWS\_UdpNm\_00244]** dThe UdpNm module shall reject the execution of a service

AUTOSAR UdpNm API consists of services, which are UDP specific and can be called whenever they are required; each service apart from UdpNm\_Init refers to one NM

**[SWS\_UdpNm\_00190]** dProduction errors shall not be returned by API functions; in case of a production error, the respective API function will return E\_NOT\_OK, if appli-

**[SWS\_UdpNm\_00192]** dWhen NM API service with an invalid network handle is called, the called function shall not be executed, but instead of that it shall report UDPNM\_E\_INVALID\_CHANNEL to the Default Error Tracer (if development error de-

tection is enabled) otherwise it shall return E\_NOT\_OK to the calling functionc*()*

**Note:** The network handle is invalid if it is different from allowed configured values.

**[SWS\_UdpNm\_00492]** dWhen a Null pointer has been passed to a Udp Nm service, the called function shall not be executed and it shall return E\_NOT\_OK to the calling function if applicable. If development error detection is enabled (UdpNmDevErrorDetect is set to TRUE) the corresponding error

**[SWS\_UdpNm\_00463]** dWhen UdpNm Callback Notifications with an invalid Pdu ID are called, the called function shall not be executed and E\_NOT\_OK shall be returned if possible. If Development Error Detection is enabled then additionally UdpNm shall

**[SWS\_UdpNm\_00314]** dIf UdpNmComUserDataSupport is enabled and the UdpNm User Data length does not match with the length of the referenced I-PDU an error shall

**Note:** NULL Pointer checking is specified within BSW General [\[3,](#page-10-5) General Specifica-

42 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

called with an invalid parameter and shall inform the DET.c*()*

UDPNM\_E\_PARAM\_POINTER shall be reported to DET.c*()*

The following types of Std\_Types.h are imported:

be reported at generation time.c*()*

tion of Basic Software Modules].

<span id="page-41-1"></span>**8.1 Imported types**

boolean

uint8

uint16

uint32

report UDPNM\_E\_INVALID\_PDUID to the Default Error Tracer.c*()*

<span id="page-41-0"></span>**8 API specification**

channel only.

cable.c*()*

<span id="page-42-4"></span>**[SWS\_UdpNm\_91011] Definition of imported datatypes of module UdpNm** d

ComStack\_Types.h NetworkHandleType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

NmStack\_types.h Nm\_StateType

**[SWS\_UdpNm\_00308] Definition of datatype UdpNm\_ConfigType** d

**[SWS\_UdpNm\_00304] Definition of datatype UdpNm\_PduPositionType** d

*Description* Used to define the position of the control bit vector within the NM PACKET.

UDPNM\_PDU\_BYTE\_0 0x00 Byte 0 is used UDPNM\_PDU\_BYTE\_1 0x01 Byte 1 is used

43 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

UDPNM\_PDU\_OFF 0xFF Node Identification is not used

Std\_Types.h Std\_VersionInfoType

This type shall contain the parameters of the container UdpNm\_GlobalConfig and its

*Comment* This type shall contain the parameters of the container UdpNm\_Global

<span id="page-42-3"></span>Config and its sub containers.

*Module Header File Imported Type*

Nm NmStack\_types.h Nm\_ModeType

Std Std\_Types.h Std\_ReturnType

implementation specific *Type* –

ComStack\_Types

<span id="page-42-0"></span>**8.2 Type definitions**

<span id="page-42-1"></span>**8.2.1 UdpNm\_ConfigType**

*Name* UdpNm\_ConfigType

<span id="page-42-2"></span>**8.2.2 UdpNm\_PduPositionType**

*Name* UdpNm\_PduPositionType

*Kind* Enumeration

*Available via* UdpNm.h

*Kind* Structure

*Available via* UdpNm.h

*Description* –

sub containers.

*Elements*

c*()*

*Range*

c*()*

c*()*

c*()*

<span id="page-43-0"></span>**8.3 Function definitions**

*Service Name* UdpNm\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* UdpNm.h

be used as the instance id.c*()*

<span id="page-43-2"></span>**8.3.2 UdpNm\_PassiveStartUp**

*Service ID [hex]* 0x0e

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous

*Service Name* UdpNm\_PassiveStartUp

)

*Syntax* void UdpNm\_Init (

)

<span id="page-43-3"></span>**[SWS\_UdpNm\_00208] Definition of API function UdpNm\_Init** d

*Parameters (in)* UdpNmConfigPtr Pointer to a selected configuration structure

Configuration: Mandatory

Rationale: the value 0 x 00 is not error value but instance ID

*Syntax* Std\_ReturnType UdpNm\_PassiveStartUp (

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Parameters (in)* nmChannelHandle Identification of the NM-channel

[const UdpNm\\_ConfigType\\*](#page-42-3) UdpNmConfigPtr

*Description* Initialize the complete UdpNm module, i.e. all channels which are activated at configuration

**[SWS\_UdpNm\_00210]** dIf an error has to be indicated to the DET the value 0x00 shall

**[SWS\_UdpNm\_00211] Definition of API function UdpNm\_PassiveStartUp** d

5

44 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

NetworkHandleType nmChannelHandle

time are initialized. A UDP socket shall be set up with the TCP/IP stack. Caveats: This function has to be called after initialization of the TCP/IP stack.

<span id="page-43-1"></span>**8.3.1 UdpNm\_Init**

E\_NOT\_OK: Passive startup of network management has failed

E\_NOT\_OK: Requesting of network has failed

4

*Description* Passive startup of the AUTOSAR UdpNm. It triggers the transition from Bus-Sleep Mode or

**[SWS\_UdpNm\_00147]** dIf UdpNm\_PassiveStartUp is called in the Network Mode,

the UdpNm module shall not execute this service and shall return E\_NOT\_OK.c*()*

**[SWS\_UdpNm\_00213] Definition of API function UdpNm\_NetworkRequest** d

*Description* Request the network, since ECU needs to communicate on the bus. Network state shall be

**[SWS\_UdpNm\_00214] Definition of API function UdpNm\_NetworkRelease** d

5

45 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

NetworkHandleType nmChannelHandle

Configuration: Optional (Only available if UdpNmPassiveModeEnabled == false)

NetworkHandleType nmChannelHandle

Caveats: UdpNm is initialized correctly.

Prepare Bus Sleep Mode to the Network Mode in Repeat Message State.

*Return value* Std\_ReturnType E\_OK: No error

*Available via* UdpNm.h

<span id="page-44-0"></span>**8.3.3 UdpNm\_NetworkRequest**

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* UdpNm.h

<span id="page-44-1"></span>**8.3.4 UdpNm\_NetworkRelease**

*Service ID [hex]* 0x03

*Service Name* UdpNm\_NetworkRelease

)

*Sync/Async* Asynchronous

*Service Name* UdpNm\_NetworkRequest

)

*Syntax* Std\_ReturnType UdpNm\_NetworkRequest (

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

changed to 'requested'

*Syntax* Std\_ReturnType UdpNm\_NetworkRelease (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

Caveats: UdpNm is initialized correctly.

c*()*

c*()*

E\_NOT\_OK: Releasing of network has failed

E\_NOT\_OK: Disabling of NM PDU transmission ability has failed

4

*Description* Release the network, since ECU doesn't have to communicate on the bus. Network state shall

<span id="page-45-1"></span>**[SWS\_UdpNm\_00215] Definition of API function UdpNm\_DisableCommunication**

*Description* Disable the NM PDU transmission ability due to a ISO14229 Communication Control (0x28)

**[SWS\_UdpNm\_00307]** dIf the module operates in passive mode ( UdpNmPassiveModeEnabled) the service UdpNm\_DisableCommunication

46 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

Configuration: Optional (Only available if UdpNmComControlEnabled == true)

NetworkHandleType nmChannelHandle

Configuration: Optional (Only available if UdpNmPassiveModeEnabled == false)

*Sync/Async* Asynchronous

*Parameters (inout)* None *Parameters (out)* None

*Available via* UdpNm.h

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None

*Available via* UdpNm.h

c*[\(RS\\_Nm\\_02512\)](#page-14-9)*

*Sync/Async* Asynchronous

<span id="page-45-0"></span>**8.3.5 UdpNm\_DisableCommunication**

*Service Name* UdpNm\_DisableCommunication

)

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

service

c*()*

d

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

be changed to 'released'.

*Syntax* Std\_ReturnType UdpNm\_DisableCommunication (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

Caveats: UdpNm is initialized correctly.

shall have no effects and shall directly return E\_NOT\_OK.c*()*

Caveats: UdpNm is initialized correctly.

*Parameters (in)* nmChannelHandle Identification of the NM-channel

E\_NOT\_OK: Enabling of NM PDU transmission ability has failed

<span id="page-46-0"></span>**8.3.6 UdpNm\_EnableCommunication**

*Service Name* UdpNm\_EnableCommunication

)

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None

*Available via* UdpNm.h

c*[\(RS\\_Nm\\_02512\)](#page-14-9)*

vice is called.c*()*

*()*

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType UdpNm\_EnableCommunication (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

Caveats: UdpNm is initialized correctly.

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

E\_NOT\_OK, if the current mode is not Network Mode.c*()*

shall have no effects and shall directly return E\_NOT\_OK.c*()*

service

d

<span id="page-46-1"></span>**[SWS\_UdpNm\_00216] Definition of API function UdpNm\_EnableCommunication**

NetworkHandleType nmChannelHandle

*Description* Enable the NM PDU transmission ability due to a ISO14229 Communication Control (0x28)

**[SWS\_UdpNm\_00176]** dThe optional service UdpNm\_EnableCommunication shall enable the NM PDU transmission ability if the NM PDU transmission ability is disabled.c

**[SWS\_UdpNm\_00177]** dThe optional service UdpNm\_EnableCommunication shall return E\_NOT\_OK if the NM PDU transmission ability is already enabled when the ser-

**[SWS\_UdpNm\_00305]** dThe service UdpNm\_EnableCommunication shall return

**[SWS\_UdpNm\_00306]** dIf the module operates in passive mode ( UdpNmPassiveModeEnabled is TRUE) the service UdpNm\_EnableCommunication

47 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

Configuration: Optional (Only available if UdpNmComControlEnabled == true).

<span id="page-47-0"></span>**8.3.7 UdpNm\_SetUserData**

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* UdpNm.h

<span id="page-47-1"></span>**8.3.8 UdpNm\_GetUserData**

*Service ID [hex]* 0x05

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* UdpNm\_GetUserData

)

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* UdpNm\_SetUserData

)

*Syntax* Std\_ReturnType UdpNm\_SetUserData (

*Return value* Std\_ReturnType E\_OK: No error

without error.

ModeEnabled==false).

*Syntax* Std\_ReturnType UdpNm\_GetUserData (

*Return value* Std\_ReturnType E\_OK: No error

uint8\* nmUserDataPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

**[SWS\_UdpNm\_00217] Definition of API function UdpNm\_SetUserData** d

NetworkHandleType nmChannelHandle,

*Description* Set user data for all NM messages transmitted on the bus after this function has returned

**[SWS\_UdpNm\_00218] Definition of API function UdpNm\_GetUserData** d

NetworkHandleType nmChannelHandle,

*Parameters (out)* nmUserDataPtr Pointer where user data out of the most recently received NM

5

48 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

message shall be copied to.

E\_NOT\_OK: Getting of user data has failed

nmUserDataPtr Pointer where the user data for the next transmitted NM message

E\_NOT\_OK: Setting of user data has failed

Configuration: Optional (Only available if UdpNmUserDataEnabled==true and UdpNmPassive

shall be copied from.

const uint8\* nmUserDataPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

Caveats: UdpNm is initialized correctly.

4

**[SWS\_UdpNm\_00219] Definition of API function UdpNm\_GetNodeIdentifier** d

*Parameters (out)* nmNodeIdPtr Pointer where the source node identifier from the most recently

handle.

**[SWS\_UdpNm\_00132]** dThe service call UdpNm\_GetNodeIdentifier shall provide the node identifier out of the most recently received Network Management PDU if

49 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

received NM PDU shall be copied to.

E\_NOT\_OK: Getting of the node identifier out of the most recently received NM PDU has failed or is not configured for this network

NetworkHandleType nmChannelHandle,

Configuration: Optional (Only available if UdpNmUserDataEnabled == true).

*Description* Get user data from the most recently received NM message.

*Syntax* Std\_ReturnType UdpNm\_GetNodeIdentifier (

uint8\* nmNodeIdPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Get node identifier from the most recently received NM PDU.

Caveats: UdpNm is initialized correctly.

*Return value* Std\_ReturnType E\_OK: No error

*Available via* UdpNm.h

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Available via* UdpNm.h

UdpNmNodeIdEnabled is set to TRUE.c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-48-0"></span>**8.3.9 UdpNm\_GetNodeIdentifier**

*Service Name* UdpNm\_GetNodeIdentifier

)

c*()*

c*()*

Caveats: UdpNm is initialized correctly.

E\_NOT\_OK: Getting of the node identifier of the local node has

E\_NOT\_OK: Setting of Repeat Message Request Bit has failed or

is not configured for this network handle.

failed or is not configured for this network handle.

<span id="page-49-0"></span>**8.3.10 UdpNm\_GetLocalNodeIdentifier**

*Service Name* UdpNm\_GetLocalNodeIdentifier

)

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Available via* UdpNm.h

is set to TRUE.c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType UdpNm\_GetLocalNodeIdentifier (

uint8\* nmNodeIdPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

Caveats: UdpNm is initialized correctly.

*Return value* Std\_ReturnType E\_OK: No error

*Description* Get node identifier configured for the local node.

<span id="page-49-1"></span>**8.3.11 UdpNm\_RepeatMessageRequest**

*Service Name* UdpNm\_RepeatMessageRequest

)

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType UdpNm\_RepeatMessageRequest (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

d

c*()*

**quest** d

**[SWS\_UdpNm\_00220] Definition of API function UdpNm\_GetLocalNodeIdentifier**

*Parameters (out)* nmNodeIdPtr Pointer where node identifier of the local node shall be copied to.

**[SWS\_UdpNm\_00133]** dThe service call UdpNm\_GetLocalNodeIdentifier shall provide the node identifier configured for the local host node if UdpNmNodeIdEnabled

**[SWS\_UdpNm\_00221] Definition of API function UdpNm\_RepeatMessageRe-**

5

50 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

NetworkHandleType nmChannelHandle

NetworkHandleType nmChannelHandle,

E\_NOT\_OK: Getting of NM PDU Data has failed or is not

configured for this network handle.

4 *Description* Set Repeat Message Request Bit for all NM messages transmitted on the bus after this function

**[SWS\_UdpNm\_00137]** dIf the service UdpNm\_RepeatMessageRequest is called in Repeat Message State, Prepare Bus-Sleep Mode or Bus-Sleep Mode, the UdpNm

**[SWS\_UdpNm\_00309] Definition of API function UdpNm\_GetPduData** d

NetworkHandleType nmChannelHandle,

has returned without error.

module shall not execute the service and return E\_NOT\_OK.c*()*

uint8\* nmPduDataPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Parameters (out)* nmPduDataPtr Pointer where NM PDU shall be copied to.

*Description* Get the whole PDU data out of the most recently received NM message. Caveats: UdpNm is initialized correctly.

UdpNmUserDataEnabled or UdpNmNodeIdEnabled is set to TRUE.c*()*

**[SWS\_UdpNm\_00138]** dThe service call UdpNm\_GetPduData shall provide whole payload (Source Node ID, Control Bit Vector and User Data) of the most recently received Network Management PDU if UdpNmNodeDetectionEnabled or

51 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

*Available via* UdpNm.h

<span id="page-50-0"></span>**8.3.12 UdpNm\_GetPduData**

*Service ID [hex]* 0x0a

*Parameters (inout)* None

*Available via* UdpNm.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* UdpNm\_GetPduData

)

*Syntax* Std\_ReturnType UdpNm\_GetPduData (

*Return value* Std\_ReturnType E\_OK: No error

c*()*

<span id="page-51-0"></span>**8.3.13 UdpNm\_GetState**

*Service ID [hex]* 0x0b

*Parameters (inout)* None

*Available via* UdpNm.h

<span id="page-51-1"></span>**8.3.14 UdpNm\_GetVersionInfo**

*Service ID [hex]* 0x09

*Return value* None

*Available via* UdpNm.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* UdpNm\_GetVersionInfo

*Syntax* void UdpNm\_GetVersionInfo (

)

*Parameters (out)*

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* UdpNm\_GetState

*Syntax* Std\_ReturnType UdpNm\_GetState (

*Return value* Std\_ReturnType E\_OK: No error

)

**[SWS\_UdpNm\_00310] Definition of API function UdpNm\_GetState** d

Nm\_StateType\* nmStatePtr, Nm\_ModeType\* nmModePtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Returns the state and the mode of the network management. Caveats: UdpNm is initialized correctly.

Configuration: Mandatory

NetworkHandleType nmChannelHandle,

to.

**[SWS\_UdpNm\_00224] Definition of API function UdpNm\_GetVersionInfo** d

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_UdpNm\_00318]** dIf DET is enabled for the UdpNm module, the function UdpNm\_GetVersionInfo shall raise UDPNM\_E\_PARAM\_POINTER, if the argument

52 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

Std\_VersionInfoType\* versioninfo

*Description* This service returns the version information of this module.

versioninfo is a NULL pointer and return without any action.c*()*

copied to.

nmStatePtr Pointer where state of the network management shall be copied

E\_NOT\_OK: Getting of NM state has failed

nmModePtr Pointer where the mode of the network management shall be

E\_NOT\_OK: Requesting of bus synchronization has failed

Configuration: Optional (only available if UdpNmBusSynchronizationEnabled==true and Udp

<span id="page-52-0"></span>**8.3.15 UdpNm\_RequestBusSynchronization**

*Service Name* UdpNm\_RequestBusSynchronization

)

*Description* Request bus synchronization.

service and shall return E\_NOT\_OK.c*()*

<span id="page-52-1"></span>**8.3.16 UdpNm\_CheckRemoteSleepIndication**

*Service Name* UdpNm\_CheckRemoteSleepIndication

*Reentrancy* Reentrant (but not for the same NM-Channel)

)

*Service ID [hex]* 0x11

*Sync/Async* Synchronous

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None

*Available via* UdpNm.h

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType UdpNm\_RequestBusSynchronization (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

Caveats: UdpNm is initialized correctly.

UdpNmPassiveModeEnabled (configuration parameter) is FALSE.c*()*

*Syntax* Std\_ReturnType UdpNm\_CheckRemoteSleepIndication (

NetworkHandleType nmChannelHandle, boolean\* NmRemoteSleepIndPtr

NmPassiveModeEnabled==false).

*Return value* Std\_ReturnType E\_OK: No error

NetworkHandleType nmChannelHandle

**nization** d

c*()*

**dication** d

**[SWS\_UdpNm\_00226] Definition of API function UdpNm\_RequestBusSynchro-**

**[SWS\_UdpNm\_00130]** dThe service call UdpNm\_RequestBusSynchronization shall trigger transmission of a single Network Management PDU if

Rationale: This service is typically used for supporting the NM gateway extensions.

**[SWS\_UdpNm\_00187]** dIf UdpNm\_RequestBusSynchronization is called in Bus-Sleep Mode and Prepare Bus-Sleep Mode the UdpNm module shall not execute the

**[SWS\_UdpNm\_00227] Definition of API function UdpNm\_CheckRemoteSleepIn-**

5

53 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

E\_NOT\_OK: Checking of remote sleep indication bits has failed

E\_NOT\_OK: Writing of remote sleep indication bit has failed

4

*Parameters (out)* NmRemoteSleepIndPtr Pointer where check result of remote sleep indication shall be copied to.

**[SWS\_UdpNm\_00153]** dThe service call UdpNm\_CheckRemoteSleepIndication shall provide the information about current status of Remote Sleep Indication (i.e. al-

**[SWS\_UdpNm\_00324] Definition of API function UdpNm\_SetSleepReadyBit** d

nmSleepReadyBit Value written to ReadySleep Bit in CBV

54 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

NetworkHandleType nmChannelHandle,

Configuration: Optional (only available if UdpNmRemoteSleepIndEnabled == true)

*Parameters (in)* nmChannelHandle Identification of the NM-channel

Caveats: UdpNm is initialized correctly.

*Return value* Std\_ReturnType E\_OK: No error

*Description* Check if remote sleep indication takes place or not.

*Parameters (inout)* None

*Available via* UdpNm.h

ready detected or not).c*()*

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None

*Available via* UdpNm.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-53-0"></span>**8.3.17 UdpNm\_SetSleepReadyBit**

*Service Name* UdpNm\_SetSleepReadyBit

)

*Syntax* Std\_ReturnType UdpNm\_SetSleepReadyBit (

boolean nmSleepReadyBit

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Set the NM Coordinator Sleep Ready bit in the Control Bit Vector

*Return value* Std\_ReturnType E\_OK: No error

c*()*

c*()*

<span id="page-54-0"></span>**8.3.18 UdpNm\_Transmit**

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* UdpNm.h

c*()*

*[02503\)](#page-14-8)*

**quest** d

*Sync/Async* Synchronous

*Service Name* UdpNm\_Transmit

*Syntax* Std\_ReturnType UdpNm\_Transmit (

)

*Description* Requests transmission of a PDU.

<span id="page-54-1"></span>**8.3.19 UdpNm\_PnLearningRequest**

*Service Name* UdpNm\_PnLearningRequest (draft)

)

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType UdpNm\_PnLearningRequest (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Reentrancy* Reentrant (but not for the same NM-channel)

*Return value* Std\_ReturnType E\_OK: No error

PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

**[SWS\_UdpNm\_00313] Definition of API function UdpNm\_Transmit** d

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

<span id="page-54-2"></span>**[SWS\_UdpNm\_00315]** dIf UdpNmComUserDataSupport or UdpNmPnEnabled is enabled the UdpNm implementation shall provide an API UdpNm\_Transmit.c*[\(RS\\_Nm\\_-](#page-14-8)*

**[SWS\_UdpNm\_91004]**{DRAFT} **Definition of API function UdpNm\_PnLearningRe-**

for this network handle.

5

55 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

NetworkHandleType nmChannelHandle

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

E\_NOT\_OK: PN Learning Requesthas failed or is not configured

4

**[SWS\_UdpNm\_00471]** dIf the function UdpNm\_PnLearningRequest is called in "Prepare Bus-Sleep Mode" or "Bus Sleep Mode" no functionality shall be executed

<span id="page-55-4"></span>**[SWS\_UdpNm\_00509]** dThe function UdpNm\_PnLearningRequest shall only be

<span id="page-55-3"></span>**[SWS\_UdpNm\_91009] Definition of API function UdpNm\_ActivateTxPnShutdown**

available if UdpNmDynamicPncToChannelMappingSupport is set to TRUE.c*()*

transmitted next on the bus. This will force all nodes on the bus to enter the PNC Learning Phase. This is needed for the optional Dynamic PNC-to-channel-mapping feature.

*Description* Set Repeat Message Request Bit and Partial Network Learning Bit for NM messages

**Tags:** atp.Status=draft

*Available via* UdpNm.h

and E\_NOT\_OK shall be returned.c*()*

<span id="page-55-0"></span>**8.3.20 UdpNm\_ActivateTxPnShutdownMsg**

*Service Name* UdpNm\_ActivateTxPnShutdownMsg

)

*Service ID [hex]* 0xf4

*Parameters (inout)* None *Parameters (out)* None

*Available via* UdpNm.h

return with E\_OK.c*[\(RS\\_Nm\\_02572\)](#page-14-5)*

c*[\(RS\\_Nm\\_02572\)](#page-14-5)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType UdpNm\_ActivateTxPnShutdownMsg (

*Return value* Std\_ReturnType E\_OK:Request has been accepted.

UdpNm\_ActivateTxPnShutdownMsg.c*[\(RS\\_Nm\\_02572\)](#page-14-5)*

NetworkHandleType nmChannelHandle

*Reentrancy* Reentrant for different nmChannelHandle. Non reentrant for the same nmChannelHandle. *Parameters (in)* nmChannelHandle Identifier of the NM-Channel where the PNC shutdown process is started.

*Description* NM indicate to activate the transmission of PN shutdown messages on the given NM-Channel.

<span id="page-55-1"></span>**[SWS\_UdpNm\_00505]** dIf UdpNmSynchronizedPncShutdownEnabled is set to TRUE the UdpNm implementation shall provide the API

<span id="page-55-2"></span>**[SWS\_UdpNm\_00506]** dIf UdpNmSynchronizedPncShutdownEnabled is set to TRUE and UdpNm\_ActivateTxPnShutdownMsg is called with a valid NM-Channel (nmChannelHandle), then the UdpNm module shall consider the PN shutdown message transmission as active on the given NM-channel, set PNSR bit in the CBV to 1 and

56 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

E\_NOT\_OK: Request has not been accepted.

This results in transmission of a NM-PDU with PNSR bit set to 1 (PN shutdown message).

c*()*

**Msg** d

<span id="page-56-0"></span>**8.3.21 UdpNm\_DeactivateTxPnShutdownMsg**

*Service Name* UdpNm\_DeactivateTxPnShutdownMsg

)

*Syntax* Std\_ReturnType UdpNm\_DeactivateTxPnShutdownMsg (

*Return value* Std\_ReturnType E\_OK:Request has been accepted.

UdpNm\_DeactivateTxPnShutdownMsg.c*[\(RS\\_Nm\\_02572\)](#page-14-5)*

NetworkHandleType nmChannelHandle

*Reentrancy* Reentrant for different nmChannelHandle. Non reentrant for the same nmChannelHandle. *Parameters (in)* nmChannelHandle Identifier of the NM-Channel where the PNC shutdown process is stopped.

*Description* NM indicate to deactive the transmission of PN shutdown messages on the given NM-Channel. This result in transmission of a usual NM-PDUs with PNSR bit set to 0.

<span id="page-56-3"></span>**[SWS\_UdpNm\_00507]** dIf UdpNmSynchronizedPncShutdownEnabled is set to TRUE the UdpNm implementation shall provide the API

<span id="page-56-4"></span>**[SWS\_UdpNm\_00508]** dIf UdpNmSynchronizedPncShutdownEnabled is set to TRUE and UdpNm\_DeactivateTxPnShutdownMsg is called with a valid NM-Channel (nmChannelHandle), then the UdpNm module shall consider the PN shutdown message transmission as inactive on the given NM-channel, set PNSR bit in the CBV to 0

<span id="page-56-2"></span>**[SWS\_UdpNm\_91008] Definition of callback function UdpNm\_RepeatMessage**

5

57 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

NetworkHandleType nmNetworkHandle

E\_NOT\_OK: Request has not been accepted.

**downMsg** d

*Service ID [hex]* 0xf5

*Parameters (inout)* None *Parameters (out)* None

*Available via* UdpNm.h

and return with E\_OK.c*[\(RS\\_Nm\\_02572\)](#page-14-5)*

<span id="page-56-1"></span>**8.3.22 UdpNm\_RepeatMessageIndication**

*Service Name* UdpNm\_RepeatMessageIndication

)

*Service ID [hex]* 0x1a

*Parameters (inout)* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* void UdpNm\_RepeatMessageIndication (

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

c*[\(RS\\_Nm\\_02572\)](#page-14-5)*

**Indication** d

*Sync/Async* Synchronous

<span id="page-56-5"></span>**[SWS\_UdpNm\_91010] Definition of API function UdpNm\_DeactivateTxPnShut-**

4

**[SWS\_UdpNm\_00228] Definition of callback function UdpNm\_SoAdIfTxConfir-**

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

**Note:** The callback function UdpNm\_SoAdIfTxConfirmation is called by the SoAd

**Note:** The callback function UdpNm\_SoAdIfTxConfirmation is either called on interrupt level (interrupt mode) or on task level (Polling Mode) with respect to the context.

The value passed to UdpNm via the API parameter TxPduId shall refer to the NM channel handle, i.e. a mapping from PduId to NM channel handle is not necessary.

**[SWS\_UdpNm\_00316]** dIf UdpNmComUserDataSupport is enabled the UdpNm shall call PduR\_UdpNmTxConfirmation within the message transmission confirmation function UdpNm\_SoAdIfTxConfirmation called by the SoAd and with result passed

58 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

received. This is needed for node detection and PNC dynamic learning.

*Description* Service to indicate that an NM message with set Repeat Message Re- quest Bit has been

*Parameters (out)* None *Return value* None

c*[\(SRS\\_BSW\\_00359,](#page-15-2) [RS\\_Nm\\_00153\)](#page-14-2)*

<span id="page-57-0"></span>**8.4 Callback notifications**

<span id="page-57-1"></span>**8.4.1 UdpNm\_SoAdIfTxConfirmation**

*Service Name* UdpNm\_SoAdIfTxConfirmation

)

and is implemented by the UdpNm module.

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* UdpNm.h

*Sync/Async* Synchronous

*Syntax* void UdpNm\_SoAdIfTxConfirmation (

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

*Available via*

**mation** d

c*()*

by SoAdc*()*

**[SWS\_UdpNm\_00231] Definition of callback function UdpNm\_SoAdIfRxIndica-**

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

<span id="page-58-0"></span>**8.4.2 UdpNm\_SoAdIfRxIndication**

*Service Name* UdpNm\_SoAdIfRxIndication

)

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* UdpNm.h

<span id="page-58-1"></span>**8.4.3 UdpNm\_SoAdIfTriggerTransmit**

*Service Name* UdpNm\_SoAdIfTriggerTransmit

)

*Service ID [hex]* 0x41

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType UdpNm\_SoAdIfTriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Sync/Async* Synchronous

*Syntax* void UdpNm\_SoAdIfRxIndication (

PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

The callback function UdpNm\_SoAdIfRxIndication called by the SoAd and implemented by the UdpNm module. It is called in case of a receive indication event of the

The value passed to UdpNm via the API parameter udpNmRxPduId shall refer to the UdpNm channel handle, i.e. a mapping from PduId to UdpNm channel handle is not

**[SWS\_UdpNm\_91001] Definition of callback function UdpNm\_SoAdIfTrigger**

5

59 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**tion** d

c*()*

SoAd.

necessary.

**Transmit** d

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

4 *Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

**Note:** The PNC bit vector is not updated within the call of UdpNm\_TriggerTransmit but upfront of each NM message transmission request (see [\[SWS\\_UdpNm\\_00503\]](#page-33-1)). This ensure a common handling independent of the SoAdTxPduTriggerTransmit

<span id="page-59-2"></span>**[SWS\_UdpNm\_00495]** dIf UdpNm\_SoAdIfTriggerTransmit is called and UdpNmComUserDataSupport is enabled, UdpNm shall collect the NM User Data from the referenced NM I-PDU by calling PduR\_UdpNmTriggerTransmit and

**[SWS\_UdpNm\_00378]** dThe function UdpNm\_SoAdIfTriggerTransmit shall copy

**Note:** The function UdpNm\_SoAdIfTriggerTransmit might be called by the SoAd

**[SWS\_UdpNm\_00234] Definition of scheduled function UdpNm\_MainFunc-**

5

60 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

copy the data to the user data range of the NM-PDU.c*[\(RS\\_Nm\\_02503\)](#page-14-8)*

the NM PDU data of the according NM PDU requested by TxPduId.c*()*

*Parameters (out)* None

*Available via* UdpNm.h

setting (TRUE or FALSE).

in an interrupt context.

**tion<Instance\_Id>** d

*Service ID [hex]* 0x13

<span id="page-59-0"></span>**8.5 Scheduled functions**

<span id="page-59-1"></span>**8.5.1 UdpNm\_MainFunction\_<Instance Id>**

*Service Name* UdpNm\_MainFunction<Instance\_Id>

void )

*Syntax* void UdpNm\_MainFunction<Instance\_Id> (

c*()*

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

been configured then this callout shall be called.

in the Bus-Sleep Mode, what indicates that some nodes in the network have already entered the

entered Bus-Sleep Mode.

entered Network Mode.

entered Prepare Bus-Sleep Mode.

Network Mode.

4 *Description* Main function of the UdpNm which processes the algorithm describes in that document. E.g.:

This section defines all interfaces, which are required to fulfill the core functionality of

**[SWS\_UdpNm\_91007] Definition of mandatory interfaces in module UdpNm** d

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

Nm\_BusSleepMode Nm.h Notification that the network management has

Nm\_NetworkMode Nm.h Notification that the network management has

Nm\_PrepareBusSleepMode Nm.h Notification that the network management has

This section defines all interfaces, which are required to fulfill an optional functionality

61 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

SoAd\_IfTransmit SoAd.h Requests transmission of a PDU.

Nm\_NetworkStartIndication Nm.h Notification that a NM-message has been received

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

*Available via* SchM\_UdpNm.h

<span id="page-60-0"></span>**8.6 Expected interfaces**

<span id="page-60-1"></span>**8.6.1 Mandatory interfaces**

<span id="page-60-2"></span>**8.6.2 Optional interfaces**

of the module.

the module.

c*()*

c*()*

MainFunction\_1() represents the UdpNm instance for the UDP channel 1

UdpNm\_MainFunction\_0() represents the UdpNm instance for the UDP channel 0 UdpNm\_

Sleep Ready bit in the Control Bit Vector is set back

received a PN shutdown message on a particular NM-channel. This is used to grant a nearly synchronized PNC shutdown across the entire PN

has received a NM message on a particular NM-channel that contain a PNC bit vector. This is used to aggregate the external PNC requests. The function evaluate if a relevant PNC request (PNC bit set to '1') is available in the given PNC bit vector. If a relevant PNC request is available (PNC bit passes the PNC bit vector filter), then the RelevantPnc RequestDetectedPtr refers to a boolean with value set to TRUE. Otherwise refer to booelan with value set to FALSE. RelevantPncRequestDetectedPtr is evaluated by the callee <Bus>Nm module to qualify the further processing of the received NM-PDU.

the transmission for the given PNC bit vector on the

aggregated internal PNC requests for transmission

detected that not all other nodes on the network are

detected that all other nodes on the network are

Repeat Message Re- quest Bit has been received. This is needed for node detection and the Dynamic

longer ready to enter Bus-Sleep Mode.

ready to enter Bus-Sleep Mode.

PNC-to-channel-mapping feature.

communication interface module.

<Bus>Nm has changed.

message failed.

Ready bit in the Control Bit Vector is set

reception of a CWU request.

to 0.

Nm.h Notification that the network management has

given NM-Channel.

within the Nm message.

topology.

<span id="page-61-0"></span>**[SWS\_UdpNm\_91006] Definition of optional interfaces in module UdpNm** d

Nm\_CarWakeUpIndication Nm.h This function is called by a <Bus>Nm to indicate

Nm\_CoordReadyToSleepCancellation Nm.h Cancels an indication, when the NM Coordinator

Nm\_CoordReadyToSleepIndication Nm.h Sets an indication, when the NM Coordinator Sleep

Nm\_PduRxIndication Nm.h Notification that a NM message has been received. Nm\_PncBitVectorRxIndication Nm.h Indication that a bus specific network management

Nm\_PncBitVectorTxConfirmation Nm.h Function called by <Bus>Nms to confirm the state of

Nm\_PncBitVectorTxIndication Nm.h Function called by <Bus>Nms to request the

Nm\_RemoteSleepCancellation Nm.h Notification that the network management has

Nm\_RemoteSleepIndication Nm.h Notification that the network management has

Nm\_RepeatMessageIndication Nm.h Service to indicate that an NM message with set

Nm\_TxTimeoutException Nm.h Service to indicate that an attempt to send an NM

PduR\_UdpNmRxIndication PduR\_UdpNm.h Indication of a received PDU from a lower layer

5

62 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

Nm\_StateChangeNotification Nm.h Notification that the state of the lower layer

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

Nm\_ForwardSynchronizedPnc

Shutdown

module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->Sdu Length. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->Sdu Length. If not, it returns E\_NOT\_OK without

confirms the transmission of a PDU, or the failure to

changing PduInfoPtr.

transmit a PDU.

4

PduR\_UdpNmTriggerTransmit PduR\_UdpNm.h Within this API, the upper layer module (called

PduR\_UdpNmTxConfirmation PduR\_UdpNm.h The lower layer communication interface module

The following figure shows an UML state diagram with respect to the API specification. Mode change related transitions are denoted in green, error handling related transitions

63 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

*API Function Header File Description*

c*()*

Not applicable

Not applicable

<span id="page-62-0"></span>**8.6.3 Configurable interfaces**

<span id="page-62-1"></span>**8.7 Service Interfaces**

<span id="page-62-2"></span>**8.8 UML State chart diagram**

in red and optional node detection related transitions in blue.

UdpNm\_NetworkRequest();

UdpNm\_PassiveStartUp();

UdpNm\_NetworkRequest();

/Start Repeat Message Timer

UdpNm\_SoAdRxIndication();

Network Mode

/Start NM-Timeout Timer; Start Repeat Message Timer; Nm\_NetworkMode();

Network Mode

Wait Bus Sleep Timer has expired /Nm\_BusSleepMode()

UdpNm\_NetworkRequest();

Repeat Message State

Repeat Message Timer has expired

Normal Operation State Ready Sleep State

[UdpNmPnHandleMultipleNetworkRequests

UdpNm\_NetworkRelease();

UdpNm\_NetworkRequest();

**Figure 8.1: State chart diagram.**

64 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

== FALSE]

[Network Requested]

Repeat Message

[Network Released]

Repeat Message Bit Received, UdpNm\_RepeatMessageRequest(); /Start Repeat Message Timer;

[UdpNmPnHandleMultipleNetworkRequests == TRUE]

Bus-Sleep Mode

PowerOff

UdpNm\_PassiveStartUp();

UdpNm\_SoAdTxConfirmation(); /Start NM-Timeout Timer;

Repeat Message Bit Received, UdpNm\_RepeatMessageRequest(); /Start Repeat Message Timer;

NM-Timeout Timer has expired /Start NM-Timeout Timer;

NM-Timeout Timer has expired /Start NM-Timeout Timer;

PowerOff PowerOff

UdpNm\_Init() /Initialization of UdpNm

UdpNm\_SoAdRxIndication(); /Nm\_NetworkStartIndication();

UdpNm\_SoAdRxIndication(); /Start NM-Timeout Timer;

AUTOSAR CP R23-11

Prepare Bus-Sleep Mode

NM-Timeout Timer has expired /Start Wait Bus-Sleep Timer; Nm\_PrepareBusSleepMode();

Message Timeout Timer

<span id="page-64-0"></span>**9 Sequence diagrams and Transition Tables**

StartTimer(UdpNmMsgCycleTime)

TimerExpired()

StartTimer(UdpNmTimeoutTime)

**Figure 9.1: Sequence diagram - PDU transmission.**

65 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

*Call direction Action/Decision Description*

SoAd->UdpNm UdpNm\_SoAdIfRxIndication()

«module» UdpNm: UdpNm Message Cycle Timer

UdpNm\_SoAdIfTxConfirmation(PduIdType, Std\_ReturnType) UdpNm\_SoAdIfTxConfirmation()

SoAd\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

SoAdIf\_Transmit()

<span id="page-64-1"></span>**9.1 UdpNmTransmission**

loop repeated for every transmission

<span id="page-64-2"></span>**9.2 UdpNm Reception**

«module» Nm: Nm

AUTOSAR CP R23-11

«module» SoAd: SoAd

«Module» :SoAd

Message Timeout Timer

Message Cycle Timer

StartTimer(UdpNmTimeoutTime)

UdpNm\_SoAdIfRxIndication()

**Figure 9.2: Sequence diagram - PDU reception.**

66 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

UdpNm\_SoAdIfRxIndication(PduIdType, PduInfoType\*)

«Module» :UdpNm

loop repeated for every transmission

<span id="page-66-0"></span>**10 Configuration specification**

<span id="page-66-1"></span>**10.1 How to read this chapter**

instances of the UdpNm.

the module.c*()*

*()*

ness.

UdpNm.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-66-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter [10.1](#page-66-1) in the specification document to ensure comprehensive-

Chapter [10.2](#page-66-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3\]](#page-10-5).

The configuration parameters as defined in this chapter are used to create a data model for an AUTOSAR tool chain. The realization in the code is implementation specific.

The configuration parameters as defined in this chapter are used to create a data model for an AUTOSAR tool chain. The realization in the code is implementation specific.

The configuration parameters are divided into parameters used to enable features, parameters affecting all instances of the UdpNm and parameters affecting the respective

**[SWS\_UdpNm\_00026]** dAll configuration items shall be located outside the kernel of

**[SWS\_UdpNm\_00202]** dThe container UdpNm\_ChannelConfig specifies configuration parameter that shall be located in a data structure of type UdpNm\_ConfigType.c

**[SWS\_UdpNm\_00203]** dRuntime configurable parameters listed in container UdpNm\_ChannelConfig shall be configurable for each NM-cluster separately.c*()*

67 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

Chapter [10.3](#page-91-0) specifies published information of the module UdpNm.

<span id="page-66-2"></span>**10.2 Containers and configuration parameters**

<span id="page-67-3"></span>UDP NM. The parameters and the parameters of the sub containers shall be mapped to the C data type UdpNm\_Config Type (for parameters where it is possible) which is passed to the

<span id="page-67-0"></span>**10.2.1 UdpNm**

**Included Containers**

**SWS Item [ECUC\_UdpNm\_00088]**

**Description** Configuration of the UdpNm module.

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-PRE-COMPILE

[UdpNmGlobalConfig](#page-67-2) 1 This container contains all global configuration parameters of

**Description** This container contains all global configuration parameters of UDP NM. The

UdpNm\_Init function.

**Description** Pre-processor switch for enabling bus synchronization support.

SynchronizationEnabled.

UdpNm\_Init function.

<span id="page-67-2"></span>parameters and the parameters of the sub containers shall be mapped to the C data type UdpNm\_ConfigType (for parameters where it is possible) which is passed to the

This feature is required for gateway nodes only. It must not be defined if UdpNm PassiveModeEnabled==true. This parameter shall be derived from NmBus

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Pre-processor switch for enabling the Communication Control support.

5

68 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Module Name** UdpNm

**Post-Build Variant Support** true

<span id="page-67-1"></span>**10.2.2 UdpNmGlobalConfig**

**Parent Container** [UdpNm](#page-67-3)

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_UdpNm\_00001] Container Name** UdpNmGlobalConfig

**SWS Item [ECUC\_UdpNm\_00006]**

**Parent Container** [UdpNmGlobalConfig](#page-67-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_UdpNm\_00013] Parameter Name** UdpNmComControlEnabled **Parent Container** [UdpNmGlobalConfig](#page-67-2)

**Parameter Name** UdpNmBusSynchronizationEnabled

4

**Link time** –

**Post-build time** –

Equal(NmComControlEnabled) else Equal(False)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

data, then UdpNmComUserDataSupport shall be set to False .

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

PassiveModeEnabled is set to TRUE.

5

69 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Link time** –

**Post-build time** –

**Description** Enables/disables the coordinator synchronization support.

dependency: calculationFormula = If (UdpNmPassiveModeEnabled == False) then

dependency: If UdpNmPassiveModeEnabled == True OR if all bytes of the NM PDU are used for NM System Bytes and for the PNC bit vector and no space is left for user

dependency: UdpNmCoordinatorSyncSupport has to be set to FALSE if UdpNm

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_UdpNm\_00055] Parameter Name** UdpNmComUserDataSupport

**Description** Enable/disable the user data support.

**Parent Container** [UdpNmGlobalConfig](#page-67-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_UdpNm\_00059] Parameter Name** UdpNmCoordinatorSyncSupport

**Parent Container** [UdpNmGlobalConfig](#page-67-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_UdpNm\_00002] Parameter Name** UdpNmDevErrorDetect **Parent Container** [UdpNmGlobalConfig](#page-67-2)

4

**Pre-compile time** X All Variants

False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic

**Pre-compile time** X All Variants

dependency: UdpNmDynamicPncToChannelMappingSupport == TRUE only allowed if UdpNmPnEnabled == true for at least one UdpNm Channel and UdpNmPassiveMode

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** Precompile time switch to enable the dynamic PNC-to-channel-mapping handling.

PNC-to-channel-mapping is enabled

**Link time** –

**Post-build time** –

**Description** Pre-processor switch for enabling the immediate transmission of a NM PACKET upon bus-communication request in Prepare-Bus-Sleep mode. Must not be defined if UdpNmPassiveModeEnabled== true.

**Link time** –

**Post-build time** –

70 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

Enabled == FALSE

**Description** Switches the development error detection and notification on or off.

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_UdpNm\_00094]**

**Parent Container** [UdpNmGlobalConfig](#page-67-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_UdpNm\_00009]**

**Parent Container** [UdpNmGlobalConfig](#page-67-2)

**Type** EcucBooleanParamDef

**Parameter Name** UdpNmImmediateRestartEnabled

**Parameter Name** UdpNmDynamicPncToChannelMappingSupport

**SWS Item [ECUC\_UdpNm\_00014] Parameter Name** UdpNmNumberOfChannels **Parent Container** [UdpNmGlobalConfig](#page-67-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_UdpNm\_00010] Parameter Name** UdpNmPassiveModeEnabled

**Parent Container** [UdpNmGlobalConfig](#page-67-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_UdpNm\_00011] Parameter Name** UdpNmPduRxIndicationEnabled

**Parent Container** [UdpNmGlobalConfig](#page-67-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_UdpNm\_00005] Parameter Name** UdpNmRemoteSleepIndEnabled

**Parent Container** [UdpNmGlobalConfig](#page-67-2)

**Description** Number of NM channels allowed within one ECU.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

This parameter shall be derived from NmPduRxIndicationEnabled.

**Pre-compile time** X All Variants

**Link time** –

<span id="page-70-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

71 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Description** Pre-processor switch for enabling support of the Passive Mode.

**Description** Pre-processor switch for enabling the PDU Rx Indication.

4

**Pre-compile time** X All Variants

parameter shall be derived from NmStateChangeIndEnabled.

**Pre-compile time** X All Variants

This parameter shall be derived from NmUserDataEnabled.

**Pre-compile time** X All Variants

dependency: UdpNmUserDataEnabled shall be set to FALSE, if all bytes of the NM PDU are used for NM System Bytes and for the PNC bit vector and no space is left for user data. Otherwise the parameter shall be set according the following formular:

**Link time** –

**Post-build time** –

**Description** Pre-processor switch for enabling the UDP NM state change notification. This

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

calculationFormula =Equal(NmUserDataEnabled).

5

72 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

This feature is required for gateway nodes only. It must not be defined if UdpNm PassiveModeEnabled==true. This parameter shall be derived from NmRemoteSleep

**Description** Pre-processor switch for enabling remote sleep indication support.

IndEnabled.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_UdpNm\_00012] Parameter Name** UdpNmStateChangeIndEnabled

**Parent Container** [UdpNmGlobalConfig](#page-67-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_UdpNm\_00004] Parameter Name** UdpNmUserDataEnabled **Parent Container** [UdpNmGlobalConfig](#page-67-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_UdpNm\_00003] Parameter Name** UdpNmVersionInfoApi **Parent Container** [UdpNmGlobalConfig](#page-67-2)

**Description** Pre-processor switch for enabling user data support.

UdpNmVersionInfoApi: EcucBooleanParamDef defaultValue = false

UdpNmRemoteSleepIndEnabled: EcucBooleanParamDef

UdpNmImmediateRestartEnabled: EcucBooleanParamDef

UdpNmPduRxIndicationEnabled: EcucBooleanParamDef

UdpNmComControlEnabled: EcucBooleanParamDef

UdpNmComUserDataSupport: EcucBooleanParamDef

UdpNmDynamicPncToChannelMappingSupport: EcucBooleanParamDef

4

**Pre-compile time** X All Variants

parameters of the UdpNm.

**Link time** –

**Post-build time** –

[UdpNmChannelConfig](#page-73-1) 1..\* This container contains the channel-specific configuration

EcucBooleanParamDef defaultValue = false

UdpNmUserDataEnabled: EcucBooleanParamDef

UdpNmBusSynchronizationEnabled: EcucBooleanParamDef

UdpNmPassiveModeEnabled: EcucBooleanParamDef

UdpNmStateChangeIndEnabled: EcucBooleanParamDef

UdpNmNumberOfChannels: EcucIntegerParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

UdpNmCoordinatorSyncSupport: EcucBooleanParamDef

**Figure 10.1: Diagram: UdpNmGlobalConfig.**

73 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

min = 1 max = 255

**Description** Pre-processor switch for enabling version info API support.

**Container Name Multiplicity Scope / Dependency**

EcucParamConfContainerDef UdpNmDevErrorDetect:

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

UdpNm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

UdpNmGlobalConfig:

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

<span id="page-73-0"></span>**10.2.3 UdpNmChannelConfig**

**Configuration Parameters**

**SWS Item [ECUC\_UdpNm\_00017] Container Name** UdpNmChannelConfig **Parent Container** [UdpNmGlobalConfig](#page-67-2)

**SWS Item [ECUC\_UdpNm\_00074] Parameter Name** UdpNmActiveWakeupBitEnabled

**Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_UdpNm\_00089]**

**Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucBooleanParamDef

**Parameter Name** UdpNmAllNmMessagesKeepAwake

**Description** Specifies if UdpNm drops irrelevant NM PDUs.

true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** This container contains the channel-specific configuration parameters of the UdpNm.

**Description** Enables/Disables the handling of the Active Wakeup Bit in the UdpNm module.

**Post-build time** –

**Post-build time** –

triggers the standard RX indication handling

**Post-build time** –

**Post-build time** –

74 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-73-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: This parameter is only valid if UdpNmPassiveModeEnabled is False.

false: Only NM PDUs with a PNI bit = true and containing a PN request for this ECU

true: Every NM PDU triggers the standard RX indication handling

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: only valid if NmPnEiraCalcEnabled == true or NmPnEraCalcEnabled ==

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: only available if UdpNmCarWakeUpRxEnabled == TRUE

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

WakeupBytePosition >= number of enabled system bytes (CBV, NID)

identifier UdpNmCarWakeUpFilterNodeId is considered as CWU request. FALSE - CWU filtering is not supported TRUE - CWU filtering is supported.

dependency: only available if UdpNmCarWakeUpRxEnabled == TRUE UdpNmCar

**SWS Item [ECUC\_UdpNm\_00087] Parameter Name** UdpNmCarWakeUpBitPosition **Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_UdpNm\_00077]**

**Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucBooleanParamDef

**Parameter Name** UdpNmCarWakeUpFilterEnabled

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_UdpNm\_00086] Parameter Name** UdpNmCarWakeUpBytePosition

**Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Specifies the Bit position of the CWU within the NM PDU.

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Description** If CWU filtering is supported, only the CWU bit within the NM PDU with source node

5

75 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Description** Specifies the Byte position of the CWU within the NM PDU.

4

**Post-build time** –

**Post-build time** –

**Description** Source node identifier for CWU filtering. If CWU filtering is supported, only the CWU bit

considered as CWU request.

**Post-build time** –

**Post-build time** –

**Description** Enables or disables support of CarWakeUp bit evaluation in received NM PDUs.

**Post-build time** –

76 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: only available if UdpNmCarWakeUpRxEnabled == TRUE

within the NM PDU with source node identifier UdpNmCarWakeUpFilterNodeId is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: only available if UdpNmCarWakeUpFilterEnabled == TRUE

FALSE - CarWakeUp not supported. TRUE - CarWakeUp supported.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_UdpNm\_00076] Parameter Name** UdpNmCarWakeUpRxEnabled

**Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_UdpNm\_00078] Parameter Name** UdpNmCarWakeUpFilterNodeId

**Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_UdpNm\_00095]**

**Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_UdpNm\_00079] Parameter Name** UdpNmImmediateNmCycleTime

**Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 255

**SWS Item [ECUC\_UdpNm\_00075]**

**Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucIntegerParamDef

**Parameter Name** UdpNmImmediateNmTransmissions

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**Parameter Name** UdpNmDynamicPncToChannelMappingEnabled

TRUE

**Description** Channel-specific parameter to enable the dynamic PNC-to-channel-mapping feature.

PNC-to-channel-mapping is enabled

**Post-build time** –

**Description** Defines the immediate NM PDU cycle time in seconds which is used for UdpNm

**Post-build time** –

**Post-build time** –

**Description** Defines the number of immediate NM PDUs which shall be transmitted. If the value is

is defined by UdpNmImmediateNmCycleTime.

5

77 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-76-0"></span>greater one.

ImmediateNmTransmissions NM PDU transmissions.

**Tags:** atp.Status=draft

False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: This parameter is only valid if UdpNmImmediateNmTransmissions is

zero no immediate NM PDUs are transmitted. The cycle time of immeditate NM PDUs

dependency: Shall only be TRUE if UdpNmDynamicPncToChannelMappingSupport is

4

**Post-build time** –

ImmediateNmTransmissions > 0

**Description** Call cycle of UdpNm\_MainFunction\_x for the respective instance in [s].

**Post-build time** –

**Description** Time offset in the periodic transmission node. It determines the start delay of the

**Post-build time** –

**Description** Period of a NM-message. It determines the periodic rate and is the basis for transmit

5

78 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

UdpNmPassiveModeEnabled is disabled.

transmission.

< UdpNmMsgCycleTime

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

This parameter is only valid if UdpNmPassiveModeEnabled is disabled.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

scheduling. NmTimeoutTime = n \* UdpNmMsgCycleTime This parameter is only valid if

dependency: If UdpNmImmediateRestartEnabled = true then UdpNmImmediateNm Transmissions = 0 If UdpNmPnHandleMultipleNetworkRequests == True then UdpNm

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_UdpNm\_00028] Parameter Name** UdpNmMsgCycleTime **Parent Container** [UdpNmChannelConfig](#page-73-1)

**Value Configuration Class**

**SWS Item [ECUC\_UdpNm\_00029] Parameter Name** UdpNmMsgCycleOffset **Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Scope / Dependency** scope: local

**SWS Item [ECUC\_UdpNm\_00032] Parameter Name** UdpNmMainFunctionPeriod **Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucFloatParamDef

**Value Configuration Class**

4

**Post-build time** –

only be enabled if UdpNmNodeIdEnabled == true.

**Description** Pre-processor switch for enabling the node detection support.

Enabled) else Equal(False).

**Post-build time** –

**Post-build time** –

5

79 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

This parameter shall be derived from NmNodeDetectionEnabled. This parameter shall

If(UdpNmPduCbvPosition != UDPNM\_PDU\_OFF) then Equal(NmNodeDetection

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: This parameter is only relevant if UdpNmNodeIdEnabled == True.

dependency: Not available if UdpNmPassiveModeEnabled

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** UdpNmNodeId **Parent Container** [UdpNmChannelConfig](#page-73-1) **Description** Node identifier of local node.

**Multiplicity** 0..1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_UdpNm\_00091] Parameter Name** UdpNmNodeIdEnabled **Parent Container** [UdpNmChannelConfig](#page-73-1)

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_UdpNm\_00090] Parameter Name** UdpNmNodeDetectionEnabled

**Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_UdpNm\_00031]**

**Type** EcucIntegerParamDef

**Value Configuration Class**

4

**Post-build time** –

**Description** Defines the position of the control bit vector within the NM PACKET.

See also UdpNmPduNidPosition

UDPNM\_PDU\_BYTE\_0 – UDPNM\_PDU\_BYTE\_1 –

UDPNM\_PDU\_OFF –

**Post-build time** –

**Description** Defines the position of the source node identifier within the NM PACKET.

PACKET)

PduCbvPosition

ImplementationType: UdpNm\_PduPositionType

5

80 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

This parameter shall be derived from NmNodeIdEnabled.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

The value of the parameter represents the location of the control bit vector in the NM PACKET (UDPNM\_PDU\_BYTE\_0 means byte 0, UDPNM\_PDU\_BYTE\_1 means byte 1, UDPNM\_PDU\_OFF means the control bit vector is not part of the NM PACKET)

if (UdpNmPduCbvPosition != UDPNM\_PDU\_OFF && UdpNmPduNidPosition != UDPNM\_PDU\_OFF) then UdpNmPduCbvPosition != UdpNmPduNidPosition if (UdpNmPduCbvPosition != UDPNM\_PDU\_OFF && UdpNmPduNidPosition == UDPNM\_PDU\_OFF) then UdpNmPduCbvPosition = UDPNM\_PDU\_BYTE0

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

The value of the parameter represents the location of the source node identifier in the NM PACKET (UDPNM\_PDU\_BYTE\_0 means byte 0, UDPNM\_PDU\_BYTE\_1 means byte 1, UDPNM\_PDU\_OFF means source node identifier is not part of the NM

See also UdpNmPduCbvPosition if (UdpNmPduNidPosition!= UDPNM\_PDU\_OFF && UdpNmPduCbvPosition != UDPNM\_PDU\_OFF) then UdpNmPduNidPosition != UdpNm

if (UdpNmPduNidPosition != UDPNM\_PDU\_OFF && UdpNmPduCbvPosition == UDPNM\_PDU\_OFF) then UdpNmPduNidPosition = UDPNM\_PDU\_BYTE0

**Description** Pre-processor switch for enabling the source node identifier.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_UdpNm\_00025] Parameter Name** UdpNmPduNidPosition **Parent Container** [UdpNmChannelConfig](#page-73-1)

**Value Configuration Class**

**Range**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_UdpNm\_00026] Parameter Name** UdpNmPduCbvPosition **Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucEnumerationParamDef

4

UDPNM\_PDU\_BYTE\_0 Byte 0 is used. UDPNM\_PDU\_BYTE\_1 Byte 1 is used.

**Post-build time** –

**Description** Enables or disables support of partial networking. false: Partial networking Range not supported true: Partial networking supported

**Post-build time** –

**Post-build time** –

**Description** false: UdpNm\_NetworkRequest is ignored in NO. true: UdpNm\_NetworkRequest triggers a change from NO to RM.

**Post-build time** –

**Post-build time** –

5

81 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

UDPNM\_PDU\_OFF Node Identification is not used.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_UdpNm\_00063]**

**Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucBooleanParamDef

**Parameter Name** UdpNmPnHandleMultipleNetworkRequests

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_UdpNm\_00061] Parameter Name** UdpNmPnEnabled **Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Range**

**Type** EcucEnumerationParamDef

4

**Description** Timeout for Remote Sleep Indication. It defines the time in [s] how long it shall take to recognize that all other nodes are ready to sleep.

tolerated by the Remote Sleep Indication procedure.

**Post-build time** –

**Description** Timeout for Repeat Message State. It defines the time in seconds how long the NM shall stay in the Repeat Message State.

**Post-build time** –

guaranteed and no node detection procedure is possible.

**Description** Enable/disable the notification that a RepeatMessageRequest bit has been received. 5

82 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

dependency: only available if UdpNmPnEnabled == true

Typically it should be equal to: n \* UdpNmMsgCycleTime, where n denotes the number of NM packets that are normally sent before Remote Sleep Indication is detected. The value of n decremented by one determines the amount of lost NM packets that can be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: UdpNmRepeatMessageTime = n \* UdpNmMsgCycleTime; UdpNm RepeatMessageTime > UdpNmImmediateNmTransmissions \* UdpNmImmediateNm CycleTime Typically it should be equal to: n \* UdpNmMsgCycleTime, where n denotes the number of NM PDUs that are normally sent in the Repeat Message State. The value of n decremented by one determines the amount of lost NM PDUs that can be tolerated by the node detection procedure. The value 0 denotes that no Repeat Message State is configured. It means that Repeat Message State is transient what implicates that it is left immediately after entrance and in result no start-up stability is

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_UdpNm\_00092] Parameter Name** UdpNmRepeatMsgIndEnabled **Parent Container** [UdpNmChannelConfig](#page-73-1)

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_UdpNm\_00022] Parameter Name** UdpNmRepeatMessageTime **Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Value Configuration Class**

**SWS Item [ECUC\_UdpNm\_00023] Parameter Name** UdpNmRemoteSleepIndTime **Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

4

**Post-build time** –

**Description** Specifies if first message request in UdpNm is repeated until accepted by SoAd.

**Post-build time** –

**Post-build time** –

**Description** If this parameter is disabled Prepare Bus-Sleep Mode is left after UdpNmWaitBusSleep

powered off or any restart reason applies.

**Post-build time** –

83 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

Enabled == true

<span id="page-82-0"></span>NmDynamicPncToChannelMappingEnabled == TRUE.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: UdpNmRetryFirstMessageRequest = false if UdpNmPassiveMode

Time. If this parameter is enabled Prepare Bus-Sleep Mode can only be left if ECU is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: UdpNmRepeatMsgIndEnabled = FALSE if UdpNmPassiveModeEnabled == TRUE or (UdpNmNodeDetectionEnabled == FALSE && UdpNmDynamicPncTo ChannelMappingEnabled == FALSE). UdpNmRepeatMsgIndEnabled = TRUE if Udp

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_UdpNm\_00085]**

**Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_UdpNm\_00093] Parameter Name** UdpNmStayInPbsEnabled **Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** UdpNmRetryFirstMessageRequest

**SWS Item [ECUC\_UdpNm\_00097]**

**Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_UdpNm\_00021] Parameter Name** UdpNmWaitBusSleepTime **Parent Container** [UdpNmChannelConfig](#page-73-1)

**Value Configuration Class**

**SWS Item [ECUC\_UdpNm\_00020] Parameter Name** UdpNmTimeoutTime **Parent Container** [UdpNmChannelConfig](#page-73-1)

**Type** EcucFloatParamDef **Range** [0.002 .. 65.535]

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** UdpNmSynchronizedPncShutdownEnabled

**Description** Specifies if UdpNm handle PN shutdown messages to support a synchronized PNC

FALSE: synchronized PNC shutdown is disabled TRUE: synchronized PNC shutdown is enabled

**Post-build time** –

**Post-build time** –

**Description** Network Timeout for NM packets. It denotes the time in [s] how long the NM shall stay

**Post-build time** –

5

84 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

== TRUE.

functionality is enabled and therefore ERA calculation is used.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: Only available if UdpNmPnEnabled == TRUE and NmPnEraCalcEnabled

in the Network Mode before transition into Prepare Bus-Sleep Mode shall take place. It shall be equal for all nodes in the cluster. It shall be greater than UdpNmMsgCycle Time. Typically, it should be equal to: x \* UdpNmMsgCycleTime, where n denotes the number of NM PACKET cycle times in the Ready Sleep State before transition into the Bus-Sleep Mode is initiated. The value of n decremented by one determines the amount of lost NM packets that can be tolerated by the coordination algorithm.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

shutdown across a PN topology. This is only used for ECUs in the role of a top-level PNC coordinator or intermediate PNC coordinator. Thus, the PNC gateway

in the Prepare Bus-Sleep Mode before transition into Bus-Sleep Mode shall take place.

It shall be equal for all nodes in the cluster. It shall be long enough to empty all

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

provides access to the unique channel index value in ComMChannelId.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

Use case: Setting of NMUserData via SWC.

dependency: In case UdpNmStayInPbsEnabled is disabled this parameter shall be

4 **Description** Timeout for bus calm down phase. It denotes the time in [s] how long the NM shall stay

**Post-build time** –

**Description** This reference points to the unique channel defined by the ComMChannel and

**Post-build time** –

[UdpNmRxPdu](#page-88-1) 1..\* This container describes the UdpNm RX PDU's. [UdpNmTxPdu](#page-89-1) 0..1 This container describes the UdpNm TX PDU's.

[UdpNmUserDataTxPdu](#page-90-1) 0..1 Preprocessor switch for enabling the Tx path of Com User Data.

85 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

Tx-buffer empty.

mandatory.

**Type** Symbolic name reference to ComMChannel

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_UdpNm\_00018]**

**Parent Container** [UdpNmChannelConfig](#page-73-1)

**Parameter Name** UdpNmComMNetworkHandleRef

**Value Configuration Class**

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

EcucFloatParamDef min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

+destination

UdpNmRemoteSleepIndTime: EcucFloatParamDef min = 0.001 max = 65.535

UDPNM\_PDU\_BYTE\_0: EcucEnumerationLiteralDef

UDPNM\_PDU\_BYTE\_1: EcucEnumerationLiteralDef

UDPNM\_PDU\_OFF: EcucEnumerationLiteralDef

UDPNM\_PDU\_BYTE\_0: EcucEnumerationLiteralDef

UDPNM\_PDU\_BYTE\_1: EcucEnumerationLiteralDef

UDPNM\_PDU\_OFF: EcucEnumerationLiteralDef

> UdpNmMsgCycleTime: EcucFloatParamDef min = 0.001

> > UdpNmStayInPbsEnabled: EcucBooleanParamDef

UdpNmMainFunctionPeriod: EcucFloatParamDef

defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF

max = 65.535 UdpNmMsgCycleOffset:

+parameter

+parameter

+parameter

EcucFloatParamDef

UdpNmImmediateNmCycleTime: EcucFloatParamDef

> min = 0.0 max = 65.535

+parameter

+parameter

+parameter

min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

UdpNmNodeId: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.2: UdpNmChannelConfig - part 1**

86 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

UdpNmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

max = 65.535 UdpNmWaitBusSleepTime:

+parameter

+literal

+parameter

+literal

+literal

+literal

+literal

+literal

UdpNmTimeoutTime: EcucFloatParamDef min = 0.002

+parameter

+reference

+parameter

+parameter

+parameter

UdpNmRepeatMessageTime: EcucFloatParamDef

> min = 0.0 max = 65.535

UdpNmPduNidPosition: EcucEnumerationParamDef

UdpNmPduCbvPosition: EcucEnumerationParamDef

UdpNmChannelConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R23-11

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

+destination

+destination

UdpNmChannelConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> UdpNmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

UdpNmUserDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

UdpNmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

UdpNmTxPduRef: EcucReferenceDef

UdpNmTxConfirmationPduId: EcucIntegerParamDef min = 0 max = 4294967296 withAuto = true symbolicNameValue = true UdpNmRxPduId: EcucIntegerParamDef min = 0 max = 4294967296 withAuto = true symbolicNameValue = true

UdpNmRxPduRef: EcucReferenceDef

+parameter

**Figure 10.3: UdpNmChannelConfig - part 2**

87 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

+reference

+parameter

+parameter

+reference

UdpNmTxUserDataPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 UdpNmTxUserDataPduId: EcucIntegerParamDef min = 0 max = 65535 withAuto = true symbolicNameValue = true

+reference +destination

AUTOSAR CP R23-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from EcucPdu)

EcucIntegerParamDef

UdpNmCarWakeUpFilterEnabled: EcucBooleanParamDef

> UdpNmAllNmMessagesKeepAwake: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

UdpNmSynchronizedPncShutdownEnabled: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

+parameter

+parameter

min = 0 max = 255

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

UdpNmCarWakeUpBytePosition: EcucIntegerParamDef

UdpNmChannelConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

UdpNmActiveWakeupBitEnabled: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

UdpNmRetryFirstMessageRequest: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

UdpNmCarWakeUpBitPosition: EcucIntegerParamDef

defaultValue = false

UdpNmCarWakeUpRxEnabled: EcucBooleanParamDef

+parameter

UdpNmCarWakeUpFilterNodeId: EcucIntegerParamDef

+parameter

UdpNmNodeDetectionEnabled: EcucBooleanParamDef

UdpNmRepeatMsgIndEnabled: EcucBooleanParamDef

UdpNmDynamicPncToChannelMappingEnabled: EcucBooleanParamDef

UdpNmNodeIdEnabled: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.4: UdpNmChannelConfig - part 3**

88 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

defaultValue = False UdpNmImmediateNmTransmissions:

+parameter

UdpNmPnEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

UdpNmPnHandleMultipleNetworkRequests: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-88-1"></span>**Figure 10.5: UdpNmPnConfig**

+parameter

UdpNmGlobalConfig: EcucParamConfContainerDef

UdpNmChannelConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

<span id="page-88-0"></span>**10.2.4 UdpNmRxPdu**

**Configuration Parameters**

**SWS Item [ECUC\_UdpNm\_00038]**

**Parent Container** [UdpNmChannelConfig](#page-73-1)

**SWS Item [ECUC\_UdpNm\_00043]**

**Parameter Name** UdpNmRxPduId **Parent Container** [UdpNmRxPdu](#page-88-1)

**Range** 0 .. 4294967296

**Scope / Dependency** scope: local

**SWS Item [ECUC\_UdpNm\_00039] Parameter Name** UdpNmRxPduRef **Parent Container** [UdpNmRxPdu](#page-88-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Description** This container describes the UdpNm RX PDU's.

**Description** ID of the RxPdu that will be used by a RxIndication of the lower layer.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

89 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

withAuto = true

**Pre-compile time** X All Variants

**Container Name** UdpNmRxPdu

4 **Description** The reference to a PDU in the global PDU structure described in the AUTOSAR ECU

<span id="page-89-1"></span>**Post-build time** –

**Description** Id of the TxPdu that will be used by a TxConfirmation from the lower layer.

**Link time** –

**Post-build time** –

**Description** The reference to a PDU in the global PDU structure described in the AUTOSAR ECU

5

90 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

Configuration Specification. This reference will be used by the UdpNm module to

withAuto = true

derive the PDU Id.

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

derive the PDU Id.

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

<span id="page-89-0"></span>**10.2.5 UdpNmTxPdu**

**Configuration Parameters**

**Post-Build Variant Value** false

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item [ECUC\_UdpNm\_00036]**

**Parent Container** [UdpNmChannelConfig](#page-73-1)

**SWS Item [ECUC\_UdpNm\_00042] Parameter Name** UdpNmTxConfirmationPduId

**Description** This container describes the UdpNm TX PDU's.

**Container Name** UdpNmTxPdu

**Parent Container** [UdpNmTxPdu](#page-89-1)

**Range** 0 .. 4294967296

**Scope / Dependency** scope: local

**SWS Item [ECUC\_UdpNm\_00037] Parameter Name** UdpNmTxPduRef **Parent Container** [UdpNmTxPdu](#page-89-1)

**Type** Reference to Pdu

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

Configuration Specification. This reference will be used by the UdpNm module to

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

4

**Description** Preprocessor switch for enabling the Tx path of Com User Data. Use case: Setting of

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-90-1"></span>NMUserData via SWC.

**Description** This parameter defines the Handle ID of the NM User Data I-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Reference to the NM User Data I-PDU in the global PDU collection.

**Post-build time** –

91 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

withAuto = true

**Post-build time** –

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_UdpNm\_00057] Parameter Name** UdpNmTxUserDataPduRef **Parent Container** [UdpNmUserDataTxPdu](#page-90-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

<span id="page-90-0"></span>**10.2.6 UdpNmUserDataTxPdu**

**SWS Item [ECUC\_UdpNm\_00056] Container Name** UdpNmUserDataTxPdu **Parent Container** [UdpNmChannelConfig](#page-73-1)

**SWS Item [ECUC\_UdpNm\_00058] Parameter Name** UdpNmTxUserDataPduId **Parent Container** [UdpNmUserDataTxPdu](#page-90-1)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-91-0"></span>**10.3 Published Information**

For details refer to the chapter 10.3 "Published Information" in [\[3\]](#page-10-5).

92 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-92-0"></span>**A Not applicable requirements**

*00054, RS\_Nm\_00142, RS\_Nm\_00144, RS\_Nm\_00154)*

**[SWS\_UdpNm\_NA\_00999]** dThis specification item references requirements that are not applicable to this specification.c*(SRS\_BSW\_00170, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_- BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00429, SRS\_- BSW\_00432, SRS\_BSW\_00336, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_- BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_- BSW\_00325, SRS\_BSW\_00160, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_- BSW\_00305, SRS\_BSW\_00307, SRS\_BSW\_00335, SRS\_BSW\_00410, SRS\_- BSW\_00314, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_- BSW\_00377, SRS\_BSW\_00306, SRS\_BSW\_00309, SRS\_BSW\_00330, SRS\_- BSW\_00331, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_- BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334, RS\_Nm\_00151, RS\_Nm\_- 00046, RS\_Nm\_00050, RS\_Nm\_00052, RS\_Nm\_02509, [RS\\_Nm\\_00153,](#page-14-2) RS\_Nm\_-*

93 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-93-0"></span>**B Change history of AUTOSAR traceable items**

[\[SWS\\_UdpNm\\_00509\]](#page-55-4) [\[SWS\\_UdpNm\\_91008\]](#page-56-2) [\[SWS\\_UdpNm\\_91011\]](#page-42-4)

[UdpNm\\_00088\]](#page-16-3) [\[SWS\\_UdpNm\\_00470\]](#page-18-2) [\[SWS\\_UdpNm\\_91006\]](#page-61-0)

links in the document.

00223]

**TOSAR Release R23-11**

<span id="page-93-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-93-3"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-93-4"></span>**B.1.3 Deleted Specification Items in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-93-1"></span>**B.1 Traceable item history of this document according to AU-**

[\[SWS\\_UdpNm\\_00013\]](#page-36-3) [\[SWS\\_UdpNm\\_00074\]](#page-35-1) [\[SWS\\_UdpNm\\_00075\]](#page-35-2) [\[SWS\\_-](#page-16-3)

[SWS\_UdpNm\_00045] [SWS\_UdpNm\_00076] [SWS\_UdpNm\_00087] [SWS\_- UdpNm\_00115] [SWS\_UdpNm\_00131] [SWS\_UdpNm\_00145] [SWS\_UdpNm\_-

94 of 94 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement