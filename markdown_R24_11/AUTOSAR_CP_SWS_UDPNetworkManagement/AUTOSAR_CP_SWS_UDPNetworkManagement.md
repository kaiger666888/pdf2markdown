**Document Title** Specification of UDP Network

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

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

AUTOSAR Release Management

**Document Identification No** 414

Management

**Document Change History**

• Editorial changes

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

1 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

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

2 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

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

3 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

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

4 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related documentation](#page-11-0) 12

[4 Constraints and assumptions](#page-12-0) 13

[5 Dependencies to other modules](#page-13-0) 14

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-18-0) 19

5 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

[7.1 Coordination algorithm](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2 Operational Modes](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.1 Network Mode](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.1.1 Repeat Message State](#page-21-0) . . . . . . . . . . . . . . . . . 22 [7.2.1.2 Normal Operation State](#page-22-0) . . . . . . . . . . . . . . . . 23 [7.2.1.3 Ready Sleep State](#page-23-0) . . . . . . . . . . . . . . . . . . . 24 [7.2.2 Prepare Bus-Sleep Mode](#page-24-0) . . . . . . . . . . . . . . . . . . . . 25 [7.2.3 Bus-Sleep Mode](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.3 Network states](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.4 Initialization](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.5 Execution](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.5.1 Processor architecture](#page-29-1) . . . . . . . . . . . . . . . . . . . . . 30 [7.5.2 Timing parameters](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.6 Communication Scheduling](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.6.1 NM Message Transmission](#page-30-1) . . . . . . . . . . . . . . . . . . . 31 [7.6.2 NM Message Reception](#page-33-0) . . . . . . . . . . . . . . . . . . . . . 34 [7.7 Additional features](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.7.1 Detection of Remote Sleep Indication \(optional\)](#page-34-1) . . . . . . . 35 [7.7.2 User Data \(optional\)](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . 36 [7.7.3 Passive Mode \(optional\)](#page-36-0) . . . . . . . . . . . . . . . . . . . . . 37 [7.7.4 State change notification \(optional\)](#page-37-0) . . . . . . . . . . . . . . . 38 [7.7.5 Communication Control \(optional\)](#page-37-1) . . . . . . . . . . . . . . . 38 [7.7.6 NM Coordinator synchronization support \(optional\)](#page-39-0) . . . . . . 40 [7.8 Partial Networking](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.8.1 Rx Handling of NM PDUs](#page-40-1) . . . . . . . . . . . . . . . . . . . . 41

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . 12 [3.2 Related specification](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Applicability to car domains](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13

[5.1 File Structure](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.1 Code File Structure](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2 Protocol layer dependencies](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . 15

**Contents**

[7.8.2 Tx Handling of NM PDUs](#page-43-0) . . . . . . . . . . . . . . . . . . . . 44 [7.8.3 Handling of Internal Requested Partial Network Clusters](#page-45-0) . . 46

[workRequest](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 46

[7.8.4 Spontaneous Transmission of NM-PDUs via UdpNm\\_Net-](#page-45-1)

[7.9 Payload \(PDU\) Structure](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.10 Functional requirements on UdpNm API](#page-48-0) . . . . . . . . . . . . . . . . . 49 [7.11 Car Wakeup](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.12 Error Classification](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.12.1 Development Errors](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . 50 [7.12.2 Runtime Errors](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.12.3 Production Errors](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.12.4 Extended Production Errors](#page-50-2) . . . . . . . . . . . . . . . . . . . 51 [7.13 Scheduling of the main function](#page-50-3) . . . . . . . . . . . . . . . . . . . . . . 51 [7.14 Application notes](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.14.1 Wakeup notification](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . 52 [7.14.2 Coordination of coupled networks](#page-51-2) . . . . . . . . . . . . . . . 52 [7.15 Version check](#page-51-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.16 Parameter check](#page-51-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.17 Security Events](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53

[8 API specification](#page-53-0) 54

6 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

[8.1 Imported types](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.2 Type definitions](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.2.1 UdpNm\\_ConfigType](#page-54-2) . . . . . . . . . . . . . . . . . . . . . . . 55 [8.2.2 UdpNm\\_PduPositionType](#page-55-0) . . . . . . . . . . . . . . . . . . . . 56 [8.3 Function definitions](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.3.1 UdpNm\\_Init](#page-55-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.3.2 UdpNm\\_PassiveStartUp](#page-56-0) . . . . . . . . . . . . . . . . . . . . 57 [8.3.3 UdpNm\\_NetworkRequest](#page-57-0) . . . . . . . . . . . . . . . . . . . . 58 [8.3.4 UdpNm\\_NetworkRelease](#page-57-1) . . . . . . . . . . . . . . . . . . . . 58 [8.3.5 UdpNm\\_DisableCommunication](#page-58-0) . . . . . . . . . . . . . . . . 59 [8.3.6 UdpNm\\_EnableCommunication](#page-59-0) . . . . . . . . . . . . . . . . 60 [8.3.7 UdpNm\\_SetUserData](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . 61 [8.3.8 UdpNm\\_GetUserData](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . 62 [8.3.9 UdpNm\\_GetNodeIdentifier](#page-61-1) . . . . . . . . . . . . . . . . . . . 62 [8.3.10 UdpNm\\_GetLocalNodeIdentifier](#page-62-0) . . . . . . . . . . . . . . . . 63 [8.3.11 UdpNm\\_RepeatMessageRequest](#page-63-0) . . . . . . . . . . . . . . . 64 [8.3.12 UdpNm\\_GetPduData](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . 64 [8.3.13 UdpNm\\_GetState](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.3.14 UdpNm\\_GetVersionInfo](#page-65-0) . . . . . . . . . . . . . . . . . . . . . 66 [8.3.15 UdpNm\\_RequestBusSynchronization](#page-65-1) . . . . . . . . . . . . . 66 [8.3.16 UdpNm\\_CheckRemoteSleepIndication](#page-66-0) . . . . . . . . . . . . 67 [8.3.17 UdpNm\\_SetSleepReadyBit](#page-67-0) . . . . . . . . . . . . . . . . . . . 68 [8.3.18 UdpNm\\_Transmit](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.3.19 UdpNm\\_PnLearningRequest](#page-68-1) . . . . . . . . . . . . . . . . . . 69 [8.3.20 UdpNm\\_ActivateTxPnShutdownMsg](#page-69-0) . . . . . . . . . . . . . . 70

[8.3.21 UdpNm\\_DeactivateTxPnShutdownMsg](#page-70-0) . . . . . . . . . . . . 71 [8.3.22 UdpNm\\_RepeatMessageIndication](#page-71-0) . . . . . . . . . . . . . . 72 [8.4 Callback notifications](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [8.4.1 UdpNm\\_SoAdIfTxConfirmation](#page-72-1) . . . . . . . . . . . . . . . . . 73 [8.4.2 UdpNm\\_SoAdIfRxIndication](#page-73-0) . . . . . . . . . . . . . . . . . . 74 [8.4.3 UdpNm\\_SoAdIfTriggerTransmit](#page-73-1) . . . . . . . . . . . . . . . . . 74 [8.5 Scheduled functions](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [8.5.1 UdpNm\\_MainFunction\\_<Instance Id>](#page-75-1) . . . . . . . . . . . . . 76 [8.6 Expected interfaces](#page-75-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [8.6.1 Mandatory interfaces](#page-75-3) . . . . . . . . . . . . . . . . . . . . . . 76 [8.6.2 Optional interfaces](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . 77 [8.6.3 Configurable interfaces](#page-77-0) . . . . . . . . . . . . . . . . . . . . . 78 [8.7 Service Interfaces](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.8 UML State chart diagram](#page-77-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 78

[9 Sequence diagrams and Transition Tables](#page-79-0) 80

[10 Configuration specification](#page-81-0) 82

[A Not applicable requirements](#page-114-0) 115

[B Change history of AUTOSAR traceable items](#page-115-0) 116

[lease R22-11](#page-115-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [B.1.1 Added Advisories in R22-11](#page-115-2) . . . . . . . . . . . . . . . . . . 116 [B.1.2 Changed Advisories in R22-11](#page-115-3) . . . . . . . . . . . . . . . . . 116 [B.1.3 Deleted Advisories in R22-11](#page-115-4) . . . . . . . . . . . . . . . . . . 116 [B.1.4 Added Constraints in R22-11](#page-115-5) . . . . . . . . . . . . . . . . . . 116 [B.1.5 Changed Constraints in R22-11](#page-115-6) . . . . . . . . . . . . . . . . 116 [B.1.6 Deleted Constraints in R22-11](#page-115-7) . . . . . . . . . . . . . . . . . 116 [B.1.7 Added Specification Items in R22-11](#page-116-0) . . . . . . . . . . . . . . 117 [B.1.8 Changed Specification Items in R22-11](#page-125-0) . . . . . . . . . . . . 126 [B.1.9 Deleted Specification Items in R22-11](#page-125-1) . . . . . . . . . . . . . 126

[lease R23-11](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [B.2.1 Added Specification Items in R23-11](#page-126-1) . . . . . . . . . . . . . . 127

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-115-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-126-0)

7 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

[9.1 UdpNmTransmission](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [9.2 UdpNm Reception](#page-79-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80

[10.1 How to read this chapter](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [10.2 Containers and configuration parameters](#page-81-2) . . . . . . . . . . . . . . . . . 82 [10.2.1 UdpNm](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [10.2.2 UdpNmGlobalConfig](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . 83 [10.2.3 UdpNmChannelConfig](#page-90-0) . . . . . . . . . . . . . . . . . . . . . 91 [10.2.4 UdpNmRxPdu](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [10.2.5 UdpNmTxPdu](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [10.2.6 UdpNmUserDataTxPdu](#page-111-0) . . . . . . . . . . . . . . . . . . . . . 112 [10.3 Published Information](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 114

[B.2.2 Changed Specification Items in R23-11](#page-126-2) . . . . . . . . . . . . 127 [B.2.3 Deleted Specification Items in R23-11](#page-126-3) . . . . . . . . . . . . . 127

[lease R24-11](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [B.3.1 Added Specification Items in R24-11](#page-127-1) . . . . . . . . . . . . . . 128 [B.3.2 Changed Specification Items in R24-11](#page-127-2) . . . . . . . . . . . . 128 [B.3.3 Deleted Specification Items in R24-11](#page-127-3) . . . . . . . . . . . . . 128

[B.3 Traceable item history of this document according to AUTOSAR Re-](#page-127-0)

8 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-8-0"></span>**1 Introduction and functional overview**

operation and bus-sleep mode of the network.

Specification of Network Management Interface].

This document describes the concept, core functionality, optional features, interfaces and configuration issues of the AUTOSAR UDP Network Management (UdpNm). UdpNm is intended to be an optional feature. It is intended to work together with a TCP/IP Stack, independent of the physical layer of the communication system used. The AUTOSAR UDP Network Management is a hardware independent protocol that can be used on TCP/IP based systems (for limitations refer to chapter [4.1](#page-12-1) ["Limitations"](#page-12-1)). Its main purpose is to coordinate the transition between normal

In addition to the core functionality optional features are provided e.g. to implement a service to detect all present nodes or to detect if all other nodes are ready to sleep. The UDP Network Management (UdpNm) function provides an adaptation between Network Management Interface (Nm) and a TCP/IP Stack (TCP/IP). For a general understanding of the AUTOSAR Network Management functionality please refer to [\[1,](#page-11-3)

**Figure 1.1: Extended AUTOSAR Communication Stack.**

9 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

BSW Basic Software CWU Car Wakeup EthIf Ethernet Interface DET Default Error Tracer IP Internet Protocol NM Network Management PDU Protocol Data Unit PNL Partial Network Learning SDU Service Data Unit

ule that are not included in the [\[2,](#page-11-4) AUTOSAR glossary].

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

passively coordinated on at least one channel. This ECU has the PNC gateway

synchronized PNC shutdown to active coordinated channels for PNCs which are

PDU transmission ability is disabled This means that the NM message transmission has been disabled by the

NM Packet Refers to an Ethernet Frame containing an IP as well as a UDP header in

Bus-Off state Refers to a situation where no cable is connected to the Ethernet HW. Top-level PNC coordinator An ECU acts as top-level PNC coordinator for those PNCs which are actively

Intermediate PNC coordinator An ECU acts as intermediate PNC coordinator for those PNCs which are

PNC leaf node A PNC leaf node is an ECU that acts not as a PNC coordinator at all in the

5

10 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

coordinators.

Repeat Message Request Bit Indication UdpNm\_SoAdIfRxIndication finds the Repeat Message Bit set in the Control Bit Vector of a received NM message. NM PDU Refers to the payload transmitted in a packet. It contains the NM User Data as

NM Message Most abstract term referring to any single information item transferred within the methodology of the NM algorithm.

if the synchronized PNC shutdown is enabled.

The glossary below includes acronyms and abbreviations relevant to the UdpNm mod-

synchronized PNC shutdown across the PN topology. A PN shutdown message is as NM message which has PNSR bit in the control bit vector and all PNCs

which are indicated for a synchronized shutdown set to '1'.

4 PN shutdown message A top-level PNC coordinator transmit PN shutdown messages to indicate a

**Table 2.2: Terms used in the scope of this Document**

11 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-11-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-11-4"></span>[2] Glossary

<span id="page-11-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-6"></span>[4] Specification of the AUTOSAR Network Management Protocol

AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

<span id="page-11-7"></span>[5] General Requirements on Basic Software Modules

<span id="page-11-8"></span>[6] Requirements on AUTOSAR Network Management

AUTOSAR\_CP\_EXP\_ModeManagementGuide

AUTOSAR\_FO\_RS\_NetworkManagement

<span id="page-11-9"></span>[7] Specification of Communication Manager AUTOSAR\_CP\_SWS\_COMManager

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_SWS\_ECUStateManager

quired specification for UDP Network Management.

General], which is also valid for UDP Network Management.

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-11-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

12 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-11-12"></span>[10] Specification of ECU State Manager

<span id="page-11-10"></span>[8] Guide to Mode Management

<span id="page-11-2"></span>**3.2 Related specification**

<span id="page-11-11"></span>[9] System Template

AUTOSAR\_CP\_SWS\_NetworkManagementInterface

<span id="page-11-3"></span>[1] Specification of Network Management Interface

<span id="page-11-5"></span>[3] General Specification of Basic Software Modules

<span id="page-12-0"></span>**4 Constraints and assumptions**

3. UdpNm is only applicable for TCP/IP based systems.

**id AUTOSAR NM Stack over UDP**

**:Nm**

**:UdpNm :UdpNm**

**:SoAd**

<span id="page-12-3"></span>**Figure 4.1: AUTOSAR NM stack within an example ECU belonging to two UDP NM-**

13 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

1. One instance of UdpNm is associated with only one NM-Cluster in one network.

2. One instance of UdpNm is associated with only one network within the same

[Figure](#page-12-3) [4.1](#page-12-3) presents an AUTOSAR NM stack within an example ECU belonging to two

One NM-Cluster can have only one instance of UdpNm in one node.

<span id="page-12-1"></span>**4.1 Limitations**

ECU.

UDP NM-clusters.

**clusters**

N/A

<span id="page-12-2"></span>**4.2 Applicability to car domains**

<span id="page-13-0"></span>**5 Dependencies to other modules**

**id UdpNm**

UdpNm\_\*

SoAd\_\*

<span id="page-13-1"></span>**5.1 File Structure**

<span id="page-13-3"></span>**[SWS\_UdpNm\_00081]**

<span id="page-13-2"></span>**5.1.1 Code File Structure**

**Nm**

**UdpNm**

**SoAd**

services to the Generic Network Management Interface (Nm).

Nm\_\*

UdpNM\_\*

UDP Network Management (UdpNm) uses services of the TCP/IP Stack and provides

**Figure 5.1: Dependencies on other modules.**

dThe code file structure shall not be fully defined within this specification. However, the

14 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

*Upstream requirements:* [SRS\\_BSW\\_00419,](#page-17-0) [SRS\\_BSW\\_00346,](#page-17-1) [SRS\\_BSW\\_00308](#page-17-2)

• UdpNm\_PBcfg.c (for post build time configurable parameters)

• UdpNm\_Lcfg.c (for link time configurable parameters)

code file structure shall include the following files:

Det\_ReportError

AUTOSAR CP R24-11

**DET**

These files shall contain all link time post build time configurable parameters.c

The Udp Network Management is based on the protocol mentioned in PRS Network-ManagementProtocol [\[4,](#page-11-6) Specification of the AUTOSAR Network Management Proto-

15 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-14-0"></span>**5.2 Protocol layer dependencies**

col].

[\[SWS\\_UdpNm\\_00202\]](#page-81-3) [\[SWS\\_UdpNm\\_00203\]](#page-81-4)

[\[SWS\\_UdpNm\\_00005\]](#page-30-2) [\[SWS\\_UdpNm\\_00006\]](#page-31-0) [\[SWS\\_UdpNm\\_00037\]](#page-34-2) [\[SWS\\_UdpNm\\_00040\]](#page-33-1) [\[SWS\\_UdpNm\\_00092\]](#page-19-2) [\[SWS\\_UdpNm\\_00094\]](#page-19-3) [\[SWS\\_UdpNm\\_00095\]](#page-19-4) [\[SWS\\_UdpNm\\_00096\]](#page-20-0) [\[SWS\\_UdpNm\\_00098\]](#page-20-1) [\[SWS\\_UdpNm\\_00099\]](#page-20-2) [\[SWS\\_UdpNm\\_00100\]](#page-21-1) [\[SWS\\_UdpNm\\_00101\]](#page-21-2) [\[SWS\\_UdpNm\\_00102\]](#page-21-3) [\[SWS\\_UdpNm\\_00103\]](#page-21-4) [\[SWS\\_UdpNm\\_00104\]](#page-27-2) [\[SWS\\_UdpNm\\_00108\]](#page-23-1) [\[SWS\\_UdpNm\\_00109\]](#page-23-2) [\[SWS\\_UdpNm\\_00110\]](#page-24-1) [\[SWS\\_UdpNm\\_00116\]](#page-22-1) [\[SWS\\_UdpNm\\_00117\]](#page-22-2) [\[SWS\\_UdpNm\\_00122\]](#page-25-1) [\[SWS\\_UdpNm\\_00123\]](#page-25-2) [\[SWS\\_UdpNm\\_00124\]](#page-25-3) [\[SWS\\_UdpNm\\_00127\]](#page-26-0) [\[SWS\\_UdpNm\\_00128\]](#page-26-1) [\[SWS\\_UdpNm\\_00129\]](#page-27-3) [\[SWS\\_UdpNm\\_00237\]](#page-30-3) [\[SWS\\_UdpNm\\_00316\]](#page-72-2) [\[SWS\\_UdpNm\\_00330\]](#page-31-1) [\[SWS\\_UdpNm\\_00334\]](#page-31-2) [\[SWS\\_UdpNm\\_00362\]](#page-45-3) [\[SWS\\_UdpNm\\_00366\]](#page-47-0) [\[SWS\\_UdpNm\\_00378\]](#page-74-0) [\[SWS\\_UdpNm\\_00454\]](#page-31-3)

[\[SWS\\_UdpNm\\_00033\]](#page-28-0) [\[SWS\\_UdpNm\\_00051\]](#page-33-2) [\[SWS\\_UdpNm\\_00092\]](#page-19-2) [\[SWS\\_UdpNm\\_00094\]](#page-19-3) [\[SWS\\_UdpNm\\_00105\]](#page-27-4) [\[SWS\\_UdpNm\\_00106\]](#page-22-3) [\[SWS\\_UdpNm\\_00114\]](#page-24-2) [\[SWS\\_UdpNm\\_00118\]](#page-22-4) [\[SWS\\_UdpNm\\_00126\]](#page-26-2) [\[SWS\\_UdpNm\\_00141\]](#page-27-5) [\[SWS\\_UdpNm\\_00143\]](#page-28-1) [\[SWS\\_UdpNm\\_00144\]](#page-28-2) [\[SWS\\_UdpNm\\_00150\]](#page-34-3) [\[SWS\\_UdpNm\\_00367\]](#page-47-1)

[\[SWS\\_UdpNm\\_00093\]](#page-19-5) [\[SWS\\_UdpNm\\_00097\]](#page-20-3)

[\[SWS\\_UdpNm\\_00150\]](#page-34-3) [\[SWS\\_UdpNm\\_00153\]](#page-67-1) [\[SWS\\_UdpNm\\_00154\]](#page-35-1) [\[SWS\\_UdpNm\\_00320\]](#page-39-1)

[\[SWS\\_UdpNm\\_00137\]](#page-63-2) [\[SWS\\_UdpNm\\_00189\]](#page-49-2) [\[SWS\\_UdpNm\\_00190\]](#page-53-1) [\[SWS\\_UdpNm\\_00192\]](#page-53-2) [\[SWS\\_UdpNm\\_00196\]](#page-51-5) [\[SWS\\_UdpNm\\_00210\]](#page-56-1) [\[SWS\\_UdpNm\\_00379\]](#page-33-3) [\[SWS\\_UdpNm\\_00466\]](#page-50-4) [\[SWS\\_UdpNm\\_00467\]](#page-50-5) [\[SWS\\_UdpNm\\_00471\]](#page-69-1)

[\[SWS\\_UdpNm\\_00007\]](#page-33-4) [\[SWS\\_UdpNm\\_00013\]](#page-47-2) [\[SWS\\_UdpNm\\_00060\]](#page-28-3) [\[SWS\\_UdpNm\\_00072\]](#page-30-4) [\[SWS\\_UdpNm\\_00075\]](#page-46-0) [\[SWS\\_UdpNm\\_00088\]](#page-18-2) [\[SWS\\_UdpNm\\_00130\]](#page-66-1) [\[SWS\\_UdpNm\\_00147\]](#page-57-2) [\[SWS\\_UdpNm\\_00149\]](#page-34-4) [\[SWS\\_UdpNm\\_00161\]](#page-36-1) [\[SWS\\_UdpNm\\_00162\]](#page-37-3) [\[SWS\\_UdpNm\\_00163\]](#page-37-4) [\[SWS\\_UdpNm\\_00166\]](#page-37-2) [\[SWS\\_UdpNm\\_00168\]](#page-37-5) [\[SWS\\_UdpNm\\_00246\]](#page-29-3) [\[SWS\\_UdpNm\\_00247\]](#page-29-4) [\[SWS\\_UdpNm\\_00248\]](#page-29-5) [\[SWS\\_UdpNm\\_00249\]](#page-29-6) [\[SWS\\_UdpNm\\_00312\]](#page-36-2) [\[SWS\\_UdpNm\\_00322\]](#page-40-3) [\[SWS\\_UdpNm\\_00328\]](#page-40-4) [\[SWS\\_UdpNm\\_00373\]](#page-48-2) [\[SWS\\_UdpNm\\_00376\]](#page-48-3) [\[SWS\\_UdpNm\\_00509\]](#page-69-2)

[\[SWS\\_UdpNm\\_00166\]](#page-37-2)

[\[SWS\\_UdpNm\\_00321\]](#page-40-2)

[\[SWS\\_UdpNm\\_00089\]](#page-18-3)

The following tables reference the requirements specified in [\[5\]](#page-11-7) and [\[6\]](#page-11-8) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

to cancel this request.

coordinate shutdown of Nm-clusters independently of each other

to keep the bus awake and a service

controller into sleep mode if there is

application that all other ECUs are

system error handling for errors that have impact on the Nm behavior.

Management shall be configurable

shall allow any node to integrate into an already running Nm cluster

5

16 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

no bus communication

state changes occur.

ready to sleep.

<span id="page-15-0"></span>**6 Requirements Tracing**

<span id="page-15-8"></span>**[RS\_Nm\_00045]** Nm shall provide services to

<span id="page-15-3"></span>**[RS\_Nm\_00047]** Nm shall provide a service to request

<span id="page-15-4"></span>**[RS\_Nm\_00048]** Nm shall put the communication

<span id="page-15-5"></span>**[RS\_Nm\_00051]** Nm shall inform application when Nm

<span id="page-15-7"></span>**[RS\_Nm\_00052]** The Nm interface shall signal to the

<span id="page-15-6"></span>**[RS\_Nm\_00137]** Nm shall perform communication

<span id="page-15-1"></span>**[RS\_Nm\_00150]** Specific features of the Network

<span id="page-15-2"></span>**[RS\_Nm\_00151]** The Network Management algorithm

[\[SWS\\_UdpNm\\_00014\]](#page-48-4) [\[SWS\\_UdpNm\\_00107\]](#page-22-5) [\[SWS\\_UdpNm\\_00111\]](#page-24-3) [\[SWS\\_UdpNm\\_00112\]](#page-24-4) [\[SWS\\_UdpNm\\_00113\]](#page-24-5) [\[SWS\\_UdpNm\\_00119\]](#page-23-3) [\[SWS\\_UdpNm\\_00120\]](#page-23-4) [\[SWS\\_UdpNm\\_00121\]](#page-23-5) [\[SWS\\_UdpNm\\_00468\]](#page-20-4) [\[SWS\\_UdpNm\\_91008\]](#page-71-1)

[\[SWS\\_UdpNm\\_00025\]](#page-28-4) [\[SWS\\_UdpNm\\_00085\]](#page-28-5) [\[SWS\\_UdpNm\\_00158\]](#page-35-2) [\[SWS\\_UdpNm\\_00159\]](#page-35-3) [\[SWS\\_UdpNm\\_00160\]](#page-35-4) [\[SWS\\_UdpNm\\_00315\]](#page-68-2) [\[SWS\\_UdpNm\\_00317\]](#page-36-3) [\[SWS\\_UdpNm\\_00464\]](#page-36-4) [\[SWS\\_UdpNm\\_00491\]](#page-46-1) [\[SWS\\_UdpNm\\_00495\]](#page-74-1)

[\[SWS\\_UdpNm\\_00138\]](#page-64-1) [\[SWS\\_UdpNm\\_00158\]](#page-35-2) [\[SWS\\_UdpNm\\_00160\]](#page-35-4) [\[SWS\\_UdpNm\\_00375\]](#page-48-5)

[\[SWS\\_UdpNm\\_00074\]](#page-46-2) [\[SWS\\_UdpNm\\_00089\]](#page-18-3) [\[SWS\\_UdpNm\\_00132\]](#page-62-1) [\[SWS\\_UdpNm\\_00133\]](#page-62-2) [\[SWS\\_UdpNm\\_00138\]](#page-64-1) [\[SWS\\_UdpNm\\_00148\]](#page-29-7)

[\[SWS\\_UdpNm\\_00151\]](#page-34-5) [\[SWS\\_UdpNm\\_00152\]](#page-35-5) [\[SWS\\_UdpNm\\_00154\]](#page-35-1) [\[SWS\\_UdpNm\\_00320\]](#page-39-1)

[\[SWS\\_UdpNm\\_00170\]](#page-38-0) [\[SWS\\_UdpNm\\_00172\]](#page-38-1) [\[SWS\\_UdpNm\\_00173\]](#page-38-2) [\[SWS\\_UdpNm\\_00174\]](#page-38-3) [\[SWS\\_UdpNm\\_00175\]](#page-38-4) [\[SWS\\_UdpNm\\_00176\]](#page-59-1) [\[SWS\\_UdpNm\\_00177\]](#page-59-2) [\[SWS\\_UdpNm\\_00178\]](#page-38-5) [\[SWS\\_UdpNm\\_00179\]](#page-39-3) [\[SWS\\_UdpNm\\_00180\]](#page-39-4) [\[SWS\\_UdpNm\\_00181\]](#page-39-5) [\[SWS\\_UdpNm\\_00215\]](#page-58-1) [\[SWS\\_UdpNm\\_00216\]](#page-59-3) [\[SWS\\_UdpNm\\_00305\]](#page-59-4) [\[SWS\\_UdpNm\\_00306\]](#page-60-1) [\[SWS\\_UdpNm\\_00307\]](#page-58-2)

[\[SWS\\_UdpNm\\_00373\]](#page-48-2) [\[SWS\\_UdpNm\\_00374\]](#page-48-6)

[\[SWS\\_UdpNm\\_00146\]](#page-29-8) [\[SWS\\_UdpNm\\_00174\]](#page-38-3) [\[SWS\\_UdpNm\\_00185\]](#page-51-6) [\[SWS\\_UdpNm\\_00187\]](#page-66-2)

[\[SWS\\_UdpNm\\_00496\]](#page-28-6) [\[SWS\\_UdpNm\\_00503\]](#page-44-0)

[\[SWS\\_UdpNm\\_00329\]](#page-40-5) [\[SWS\\_UdpNm\\_00332\]](#page-43-1) [\[SWS\\_UdpNm\\_00333\]](#page-43-2) [\[SWS\\_UdpNm\\_00462\]](#page-40-6) [\[SWS\\_UdpNm\\_00486\]](#page-41-0) [\[SWS\\_UdpNm\\_00496\]](#page-28-6)

[\[SWS\\_UdpNm\\_00473\]](#page-42-0) [\[SWS\\_UdpNm\\_00488\]](#page-42-1)

[\[SWS\\_UdpNm\\_00486\]](#page-41-0) [\[SWS\\_UdpNm\\_00487\]](#page-41-1)

[\[SWS\\_UdpNm\\_00470\]](#page-22-6) [\[SWS\\_UdpNm\\_00485\]](#page-28-7)

[\[SWS\\_UdpNm\\_00491\]](#page-46-1)

[\[SWS\\_UdpNm\\_00364\]](#page-39-2)

[\[SWS\\_UdpNm\\_00376\]](#page-48-3)

[\[SWS\\_UdpNm\\_00148\]](#page-29-7)

[\[SWS\\_UdpNm\\_00206\]](#page-20-5)

[\[SWS\\_UdpNm\\_00503\]](#page-44-0)

[\[SWS\\_UdpNm\\_00487\]](#page-41-1)

[\[SWS\\_UdpNm\\_00504\]](#page-44-1)

[\[SWS\\_UdpNm\\_00486\]](#page-41-0)

4

**Requirement Description Satisfied by**

detect present nodes

optionally provide a possibility to

possibility to send user data

possibility to get user data

identifier associated with it that is unique in the Nm-cluster.

application that at least one ECU is not ready to sleep anymore.

enables upper layers to control the

into *Nm Coordination Clusters*

support the Nm Coordinator functionality including Bus synchronization on demand

contain a PNI (Partial Network

dropping all Nm messages that are

contain a PN shutdown request bit.

and evaluate the need for Partial Networking Learning (optional)

5

17 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

not relevant for the ECU

PN shutdown message

Networking on Ethernet

Networking on CAN

Information) bit.

enable or disable the network management related communication configured for an active Nm node

<span id="page-16-2"></span>**[RS\_Nm\_00153]** The Network Management shall

<span id="page-16-4"></span>**[RS\_Nm\_02503]** The Nm API shall optionally give the

<span id="page-16-9"></span>**[RS\_Nm\_02504]** The Nm API shall optionally give the

<span id="page-16-8"></span>**[RS\_Nm\_02509]** The Nm interface shall signal to the

<span id="page-16-10"></span>**[RS\_Nm\_02512]** The Nm shall give the possibility to

<span id="page-16-15"></span>**[RS\_Nm\_02513]** Nm shall provide functionality which

<span id="page-16-7"></span>**[RS\_Nm\_02514]** It shall be possible to group networks

<span id="page-16-1"></span>**[RS\_Nm\_02516]** All AUTOSAR Nm instances shall

<span id="page-16-5"></span>**[RS\_Nm\_02517]** CanNm shall support Partial

<span id="page-16-6"></span>**[RS\_Nm\_02519]** The Nm Control Bit Vector shall

<span id="page-16-14"></span>**[RS\_Nm\_02540]** The Nm Control Bit Vector shall

<span id="page-16-11"></span>**[RS\_Nm\_02546]** UdpNm shall support Partial

<span id="page-16-13"></span>**[RS\_Nm\_02544]** Nm shall forward the indication of a

<span id="page-16-3"></span>**[RS\_Nm\_02547]** <Bus>Nm shall be able to propagate

<span id="page-16-12"></span>**[RS\_Nm\_02527]** Nm shall implement a filter algorithm

sleep mode.

<span id="page-16-0"></span>**[RS\_Nm\_02508]** Every node shall have a node

[\[SWS\\_UdpNm\\_00500\]](#page-43-3) [\[SWS\\_UdpNm\\_00501\]](#page-43-4)

[\[SWS\\_UdpNm\\_00497\]](#page-32-0) [\[SWS\\_UdpNm\\_00498\]](#page-32-1) [\[SWS\\_UdpNm\\_00504\]](#page-44-1) [\[SWS\\_UdpNm\\_00505\]](#page-70-1) [\[SWS\\_UdpNm\\_00506\]](#page-70-2) [\[SWS\\_UdpNm\\_00507\]](#page-71-2) [\[SWS\\_UdpNm\\_00508\]](#page-71-3) [\[SWS\\_UdpNm\\_91009\]](#page-69-3)

[\[SWS\\_UdpNm\\_00192\]](#page-53-2) [\[SWS\\_UdpNm\\_00197\]](#page-51-7) [\[SWS\\_UdpNm\\_00198\]](#page-52-1) [\[SWS\\_UdpNm\\_00199\]](#page-52-2) [\[SWS\\_UdpNm\\_00244\]](#page-53-3) [\[SWS\\_UdpNm\\_00314\]](#page-54-3) [\[SWS\\_UdpNm\\_00318\]](#page-65-2) [\[SWS\\_UdpNm\\_00463\]](#page-53-4)

[\[SWS\\_UdpNm\\_00192\]](#page-53-2) [\[SWS\\_UdpNm\\_00196\]](#page-51-5) [\[SWS\\_UdpNm\\_00197\]](#page-51-7) [\[SWS\\_UdpNm\\_00198\]](#page-52-1) [\[SWS\\_UdpNm\\_00199\]](#page-52-2) [\[SWS\\_UdpNm\\_00314\]](#page-54-3) [\[SWS\\_UdpNm\\_00318\]](#page-65-2) [\[SWS\\_UdpNm\\_00463\]](#page-53-4)

[\[SWS\\_UdpNm\\_00473\]](#page-42-0)

[\[SWS\\_UdpNm\\_00469\]](#page-20-6)

[\[SWS\\_UdpNm\\_00035\]](#page-34-6)

[\[SWS\\_UdpNm\\_00502\]](#page-44-2)

[\[SWS\\_UdpNm\\_91010\]](#page-70-3)

[\[SWS\\_UdpNm\\_00499\]](#page-32-2)

[\[SWS\\_UdpNm\\_00081\]](#page-13-3)

[\[SWS\\_UdpNm\\_00492\]](#page-53-5)

[\[SWS\\_UdpNm\\_00492\]](#page-53-5)

[\[SWS\\_UdpNm\\_00244\]](#page-53-3)

[\[SWS\\_UdpNm\\_00081\]](#page-13-3)

[\[SWS\\_UdpNm\\_91008\]](#page-71-1)

[\[SWS\\_UdpNm\\_00026\]](#page-81-5)

[\[SWS\\_UdpNm\\_00081\]](#page-13-3)

4

**Requirement Description Satisfied by**

and evaluate the need for synchronized PNC shutdown in the role of a top-level PNC coordinator or intermediate PNC coordinator

and indicate Repeat Message

synchronized PNC shutdown

retransmission of NM-PDUs

shall not define global data in their header files, but in the C file

Modules shall check passed API

Modules shall provide at least a basic

parameter is implemented as const it should be placed into a separate

<span id="page-17-9"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_UdpNm\\_00189\]](#page-49-2) [\[SWS\\_UdpNm\\_00190\]](#page-53-1)

**Table 6.1: Requirements Tracing**

18 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

parameters for validity

synchronized PNC shutdown as

Request (optional)

<span id="page-17-7"></span>**[RS\_Nm\_02548]** <Bus>Nm shall be able to propagate

(optional)

<span id="page-17-3"></span>**[RS\_Nm\_02549]** Nm shall offer interfaces to Request

<span id="page-17-6"></span>**[RS\_Nm\_02562]** Nm shall support channel-specific storage of IRA

<span id="page-17-4"></span>**[RS\_Nm\_02572]** <Bus>Nm shall transmit requests for

NM-PDU

<span id="page-17-2"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software Modules

<span id="page-17-11"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-17-12"></span>**[SRS\_BSW\_00359]** Callback Function Return Types for AUTOSAR BSW

<span id="page-17-13"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-17-0"></span>**[SRS\_BSW\_00419]** If a pre-compile time configuration

c-file

set of module files

<span id="page-17-1"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software

<span id="page-17-10"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-17-8"></span>**[RS\_Nm\_02571]** Nm shall handle requests for

<span id="page-17-5"></span>**[RS\_Nm\_02573]** <Bus>Nm shall handle

<span id="page-18-0"></span>**7 Functional specification**

Specification of Communication Manager].

the following two key-requirements:

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

sEnabled from the [PRS\_Nm\_00506] specification.c

*Upstream requirements:* [RS\\_Nm\\_00151,](#page-15-2) [RS\\_Nm\\_02508](#page-16-0)

view of one single node in the NM cluster.c

<span id="page-18-2"></span>**[SWS\_UdpNm\_00088]**

defined as follows:

<span id="page-18-3"></span>**[SWS\_UdpNm\_00089]**

[8](#page-53-0) ["API specification"](#page-53-0)

The AUTOSAR UdpNm is based on decentralized direct network management strategy, which means that every network node performs activities self-sufficient depending only on the UDP packets received and/or transmitted within the communication system.

The AUTOSAR UdpNm coordination algorithm is based on periodic NM packets, which are received by all nodes in the cluster via broadcast transmission. Reception of NM packets indicates that sending nodes want to keep the NM-cluster awake. If any node is ready to go to the Bus-Sleep Mode, it stops sending NM packets, but as long as NM packets from other nodes are received, it postpones transition to the Bus-Sleep Mode. Finally, if a dedicated timer elapses because no NM packets are received anymore, every node initiates transition to the Bus-Sleep Mode. If any node in the NM-cluster requires bus-communication, it can keep the NM-cluster awake by transmitting NM packets. For more details concerning the wakeup procedure itself, please refer to [\[7,](#page-11-9)

The main concept of the AUTOSAR UdpNm coordination algorithm can be defined by

dThe parameter UdpNmStayInPbsEnabled shall match parameter NmStayInPb-

**Note:** [PRS\_Nm\_00506] implicitly contains that if UdpNmStayInPbsEnabled is enabled UdpNm will never be left due to a timeout, i.e. UdpNm will stay in Prepare Bus-Sleep Mode until either ECU goes to Power Off or any restart reason applies.

The overall state machine of the AUTOSAR UdpNm coordination algorithm can be

dThe AUTOSAR UdpNm state machine shall contain states, transitions and triggers required for the AUTOSAR UdpNm coordination algorithm as seen from the point of

**Note:** A UML state chart of the AUTOSAR UdpNm state machine from the point of view of one single node in the NM cluster can be found in the API specifications chapter

19 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-18-1"></span>**7.1 Coordination algorithm**

This chapter describes the operational modes of the AUTOSAR UdpNm coordination

dThe AUTOSAR UdpNm shall contain three operational modes visible at the modules

dChanges of the AUTOSAR UdpNm operational modes shall be signalled to the upper

dWhen the Network Mode is entered from Bus-Sleep Mode or Prepare Bus-Sleep

20 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-19-0"></span>**7.2 Operational Modes**

*Upstream requirements:* [RS\\_Nm\\_00047,](#page-15-3) [RS\\_Nm\\_00048](#page-15-4)

<span id="page-19-2"></span>**[SWS\_UdpNm\_00092]**

• Network Mode

• Bus-Sleep Mode

<span id="page-19-5"></span>**[SWS\_UdpNm\_00093]**

<span id="page-19-1"></span>**7.2.1 Network Mode**

<span id="page-19-3"></span>**[SWS\_UdpNm\_00094]**

• Repeat Message State

• Normal Operation State

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

• Ready Sleep State

<span id="page-19-4"></span>**[SWS\_UdpNm\_00095]**

• Prepare Bus-Sleep Mode

*Upstream requirements:* [RS\\_Nm\\_00051](#page-15-5)

layer by means of call-back functions.c

*Upstream requirements:* [RS\\_Nm\\_00047,](#page-15-3) [RS\\_Nm\\_00048](#page-15-4)

dThe Network Mode shall consist of three internal states:

Mode, by default, the Repeat Message State shall be entered.c

algorithm.

interface:

c

c

<span id="page-20-0"></span>**[SWS\_UdpNm\_00096]**

<span id="page-20-3"></span>**[SWS\_UdpNm\_00097]**

Nm\_NetworkMode.c

<span id="page-20-1"></span>**[SWS\_UdpNm\_00098]**

<span id="page-20-2"></span>**[SWS\_UdpNm\_00099]**

<span id="page-20-5"></span>**[SWS\_UdpNm\_00206]**

<span id="page-20-4"></span>**[SWS\_UdpNm\_00468]**

the Repeat Message State.c

<span id="page-20-6"></span>**[SWS\_UdpNm\_00469]**

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

*Upstream requirements:* [RS\\_Nm\\_00051](#page-15-5)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

*Upstream requirements:* [RS\\_Nm\\_02516](#page-16-1)

*Upstream requirements:* [RS\\_Nm\\_00153](#page-16-2)

*Upstream requirements:* [RS\\_Nm\\_02549](#page-17-3)

Network Mode, the NM-Timeout Timer shall be restarted.c

successful Network Management PDU transmission.

OK) in the Network Mode, the NM-Timeout Timer shall be restarted.c

dThe NM-Timeout Timer shall be reset every time it is started or restarted.c

dWhen the Network Mode is entered, the NM-Timeout Timer shall be started.c

dWhen the Network Mode is entered, the UdpNm shall notify the upper layer by calling

dUpon successful reception of an NM PDU (call of UdpNm\_SoAdIfRxIndication) in

dUpon transmission of an NM PDU (call of UdpNm\_SoAdIfTxConfirmation with E\_

**Note:** As no transmission confirmation is available from the SoAd or the TCP/IP stack it is assumed that each Network Management PDU transmission request results in a

dIf function UdpNm\_PnLearningRequest is called on a channel where UdpNmDynamicPncToChannelMappingEnabled is set to TRUE and UdpNm is in the Network Mode the UdpNm module shall set the Repeat Message Bit and the Partial Network Learning Bit in the CBV to 1 on this channel and change to or restart

dIf the bits Partial Network Learning and Repeat Message Request both are received with value 1 on a channel where UdpNmDynamicPncToChannelMappingEnabled is set to TRUE and UdpNm is in the Network Mode the UdpNm module shall set the

21 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

Partial Network Learning Bit in the CBV to 1 on this channel and change to or restart

**Note:** Restart in [\[SWS\\_UdpNm\\_00468\]](#page-20-4) or [\[SWS\\_UdpNm\\_00469\]](#page-20-6) means that UdpNm is already in Repeat Message State and then a complete re-entry of the Repeat Mes-

For nodes that are not in passive mode (refer to chapter [7.7.3](#page-36-0) ["Passive Mode \(op](#page-36-0)[tional\)"](#page-36-0)) the Repeat Message State ensures, that any transition from Bus-Sleep or Prepare Bus-Sleep to the Network Mode becomes visible for the other nodes on the network. Additionally it ensures that any node stays active for a minimum amount of time (UdpNmRepeatMessageTime). Optionally it can be used for detection of present

dWhen the Repeat Message State is entered from Bus-Sleep Mode, Prepare-Bus-Sleep Mode, Normal Operation State or Ready Sleep State transmission of NM packets

dWhen the NM-Timeout Timer expires in the Repeat Message State, the NM-Timeout

dThe NM shall stay in the Repeat Message State for a configurable amount of time determined by the UdpNmRepeatMessageTime (configuration parameter); after that

dWhen Repeat Message State is left, the Normal Operation State shall be entered, if

22 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

the network has been requested (see [\[SWS\\_UdpNm\\_00104\]](#page-27-2)).c

the Repeat Message State.c

sage State has to be performed once.

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

time the Repeat Message State shall be left.c

shall be (re-) started unless passive mode is enabled.c

<span id="page-21-0"></span>**7.2.1.1 Repeat Message State**

nodes.

<span id="page-21-1"></span>**[SWS\_UdpNm\_00100]**

<span id="page-21-2"></span>**[SWS\_UdpNm\_00101]**

Timer shall be restarted.c

<span id="page-21-3"></span>**[SWS\_UdpNm\_00102]**

<span id="page-21-4"></span>**[SWS\_UdpNm\_00103]**

dWhen Repeat Message State is left, the Ready Sleep State shall be entered, if the

dIf UdpNmNodeDetectionEnabled is set to TRUE UdpNm shall clear the Repeat

dIf UdpNmDynamicPncToChannelMappingEnabled is set to TRUE UdpNm shall

The Normal Operation State ensures that any node can keep the NM-cluster awake as

dWhen the Normal Operation State is entered from Ready Sleep State, transmission of NM PDUs shall be started unless passive mode is enabled or the NM message

dWhen the NM-Timeout Timer expires in the Normal Operation State, the NM-Timeout

dWhen the network is released and the current state is Normal Operation State, the Normal Operation State shall be left and the Ready Sleep state shall be entered (refer

23 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

clear the Partial Network Learning Bit when leaving the Repeat Message State.c

<span id="page-22-3"></span>**[SWS\_UdpNm\_00106]**

<span id="page-22-5"></span>**[SWS\_UdpNm\_00107]**

<span id="page-22-6"></span>**[SWS\_UdpNm\_00470]**

<span id="page-22-1"></span>**[SWS\_UdpNm\_00116]**

<span id="page-22-2"></span>**[SWS\_UdpNm\_00117]**

Timer shall be restarted.c

<span id="page-22-4"></span>**[SWS\_UdpNm\_00118]**

to [\[SWS\\_UdpNm\\_00105\]](#page-27-4)).c

*Upstream requirements:* [RS\\_Nm\\_00048](#page-15-4)

*Upstream requirements:* [RS\\_Nm\\_00153](#page-16-2)

*Upstream requirements:* [RS\\_Nm\\_02547](#page-16-3)

<span id="page-22-0"></span>**7.2.1.2 Normal Operation State**

long as the network functionality is required.

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

transmission ability has been disabled.c

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

*Upstream requirements:* [RS\\_Nm\\_00048](#page-15-4)

network has been released (see [\[SWS\\_UdpNm\\_00105\]](#page-27-4)).c

Message Bit when leaving Repeat Message State.c

dIf UdpNmNodeDetectionEnabled is set to TRUE and Repeat Message Request bit is received in the Normal Operation State, UdpNm shall enter Repeat Message State.c

dIf UdpNmNodeDetectionEnabled is set to TRUE and function UdpNm\_RepeatMessageRequest is called in the Normal Operation State, UdpNm

dIf UdpNmNodeDetectionEnabled is set to TRUE and function UdpNm\_RepeatMessageRequest is called in the Normal Operation State, UdpNm

The Ready Sleep State ensures that any node in the NM-cluster waits with transition to the Prepare Bus-Sleep Mode as long as any other node keeps the NM-cluster awake.

dWhen the Ready Sleep State is entered from Repeat Message State or Normal Op-

**Note:** If passive mode is enabled no NM PDUs are transmited, no action is required. If passive mode is disabled, in some cases NM PDUs have to be transmitted in Ready Sleep State to grant a synchronized shutdown in the network, e.g. re-transmission of

dWhen the NM-Timeout Timer expires in the Ready Sleep State, the Ready Sleep

24 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

State shall be left and the Prepare Bus-Sleep Mode shall be entered.c

<span id="page-23-3"></span>**[SWS\_UdpNm\_00119]**

<span id="page-23-4"></span>**[SWS\_UdpNm\_00120]**

<span id="page-23-5"></span>**[SWS\_UdpNm\_00121]**

*Upstream requirements:* [RS\\_Nm\\_00153](#page-16-2)

*Upstream requirements:* [RS\\_Nm\\_00153](#page-16-2)

shall enter Repeat Message State.c

*Upstream requirements:* [RS\\_Nm\\_00153](#page-16-2)

shall set the Repeat Message Bit.c

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

eration State, transmission of NM PDUs shall be stopped.c

<span id="page-23-0"></span>**7.2.1.3 Ready Sleep State**

<span id="page-23-1"></span>**[SWS\_UdpNm\_00108]**

PN shutdown messages.

<span id="page-23-2"></span>**[SWS\_UdpNm\_00109]**

dWhen the network is requested and the current state is the Ready Sleep State, the Ready Sleep State shall be left and the Normal Operation State shall be entered (refer

dIf UdpNmNodeDetectionEnabled is set to TRUE and Repeat Message Request bit is received in the Ready Sleep State, UdpNm shall enter Repeat Message State.c

dIf UdpNmNodeDetectionEnabled is set to TRUE and function UdpNm\_RepeatMessageRequest is called in the Ready Sleep State, UdpNm

dIf UdpNmNodeDetectionEnabled is set to TRUE and function UdpNm\_RepeatMessageRequest is called in the Ready Sleep State, UdpNm

The purpose of the Prepare Bus Sleep state is to ensure that all nodes have time to stop their network activity before the Bus Sleep state is entered. Bus activity is calmed down (i.e. queued messages are transmitted in order to empty all Tx-buffers) and

dWhen Prepare Bus-Sleep Mode is entered, the UdpNm shall notify the upper layer by

25 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

finally there is no activity on the bus in the Prepare Bus-Sleep Mode.

<span id="page-24-1"></span>**[SWS\_UdpNm\_00110]**

to SWS\_UdpNm\_00104).c

<span id="page-24-3"></span>**[SWS\_UdpNm\_00111]**

<span id="page-24-4"></span>**[SWS\_UdpNm\_00112]**

<span id="page-24-5"></span>**[SWS\_UdpNm\_00113]**

<span id="page-24-2"></span>**[SWS\_UdpNm\_00114]**

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

*Upstream requirements:* [RS\\_Nm\\_00153](#page-16-2)

*Upstream requirements:* [RS\\_Nm\\_00153](#page-16-2)

shall enter Repeat Message State.c

*Upstream requirements:* [RS\\_Nm\\_00153](#page-16-2)

shall set the Repeat Message Bit.c

<span id="page-24-0"></span>**7.2.2 Prepare Bus-Sleep Mode**

*Upstream requirements:* [RS\\_Nm\\_00048](#page-15-4)

calling Nm\_PrepareBusSleepMode.c

dUpon successful reception of an NM PDU in the Prepare Bus-Sleep Mode, the Prepare Bus-Sleep Mode shall be left and the Network Mode shall be entered; by default

dWhen the network is requested in the Prepare Bus-Sleep Mode, the Prepare Bus-Sleep Mode shall be left and the Network Mode shall be entered; by default the Repeat

dWhen the network has been requested (see [\[SWS\\_UdpNm\\_00104\]](#page-27-2)) in the Prepare Bus-Sleep Mode and the UdpNm module has entered Network Mode and if UdpNmImmediateRestartEnabled (configuration parameter) is TRUE, the UdpNm

Rationale: Other nodes in the cluster are still in Prepare Bus-Sleep Mode; in the exceptional situation described above transition into the Bus-Sleep Mode shall be avoided

Caused by the transmission offset for Network Management PDUs in UdpNm, the transmission of the first Network Management PDU in Repeat Message State can be delayed significantly. In order to avoid a delayed re-start of the network the transmis-

**Note:** If UdpNmImmediateRestartEnabled is TRUE and a wake-up line is used, a burst of Network Management PDUs occurs if all network nodes get a network request

The purpose of the Bus-Sleep state is to reduce power consumption in the node, when

The communication controller is switched to sleep mode, respective wakeup mechanisms are activated and finally power consumption is reduced to the adequate level in

If UdpNmStayInPbsEnabled is disabled and configurable amount of time determined by the UdpNmTimeoutTime + UdpNmWaitBusSleepTime (both configuration parameters) is identically configured for all nodes in the network management cluster,

26 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

the Repeat Message State is entered (refer to [\[SWS\\_UdpNm\\_00095\]](#page-19-4)).c

Message State is entered (refer to [\[SWS\\_UdpNm\\_00095\]](#page-19-4))c

module shall transmit a Network Management PDU.c

and bus-communication shall be restored as fast as possible.

sion of a Network Management PDU can be requested immediately.

<span id="page-25-3"></span>**[SWS\_UdpNm\_00124]**

<span id="page-25-2"></span>**[SWS\_UdpNm\_00123]**

<span id="page-25-1"></span>**[SWS\_UdpNm\_00122]**

in Prepare Bus-Sleep Mode.

<span id="page-25-0"></span>**7.2.3 Bus-Sleep Mode**

the Bus-Sleep Mode.

no messages are to be exchanged.

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

all nodes in the network management cluster that are coordinated with use of the AUTOSAR NM algorithm perform the transition into the Bus-Sleep Mode at approxi-

**Note:** The parameters UdpNmTimeoutTime and UdpNmWaitBusSleepTime should have the same values within all network nodes of the NM-cluster. Depending on the specific implementation, transition into the Bus-Sleep Mode takes place approximately at the same time. The time jitter experienced for this transition depends on the following

• NM PDUs waiting time in the Tx-queue (if transmission confirmation is made

For a best case estimation only oscillator drift should be taken into account for a configurable amount of time determined by the value UdpNmTimeoutTime +

dWhen Bus-Sleep Mode is entered, the UdpNm shall notify the upper layer by calling Nm\_BusSleepMode; this shall not be the case if Bus-Sleep Mode is entered by default

dWhen the UdpNm module receives successfully Network Management PDU in the Bus-Sleep Mode (call of UdpNm\_SoAdIfRxIndication), the Udp Nm module shall notify the upper layer by calling the callback function

Rationale: To avoid race conditions and state inconsistencys between Network and Mode Management, UdpNm will not automatically perform the transition from Bus-Sleep Mode to Network Mode. UdpNm will only inform the upper layers which have to make the wake-up decision. NM packet reception in Bus-Sleep Mode must be handled

dIf UdpNm\_PassiveStartUp is called in the Bus-Sleep Mode or Prepare Bus Sleep Mode, the UdpNm module shall enter the Network Mode; by default the Repeat Message State is entered (refer to [\[SWS\\_UdpNm\\_00095\]](#page-19-4) and [\[SWS\\_UdpNm\\_00104\]](#page-27-2)).c

27 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

depending on the current state of the ECU shutdown or startup process.

• NM-task cycle time (if tasks are not synchronized with a global time),

mately the same time.

<span id="page-26-2"></span>**[SWS\_UdpNm\_00126]**

<span id="page-26-0"></span>**[SWS\_UdpNm\_00127]**

<span id="page-26-1"></span>**[SWS\_UdpNm\_00128]**

at initialization.c

*Upstream requirements:* [RS\\_Nm\\_00048](#page-15-4)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

Nm\_NetworkStartIndication.c

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

• internal clock precision (oscillator's drift),

immediately after transmit request).

UdpNmWaitBusSleepTime (both configuration parameters).

factors:

**Note:** In the Prepare Bus-Sleep Mode and Bus-Sleep Mode is assumed that the net-

dWhen the network is requested in Bus-Sleep Mode, the UdpNm module shall enter the Network Mode; by default the UdpNm module shall enter the Repeat Message

Network states (i.e. 'requested' and 'released') are two additional states of the AUTOSAR UdpNm state machine that exist in parallel to the state machine. Network states denote, whether the software components need to communicate on the bus (the network state is then 'requested'); or whether the software components don't have to communicate on the bus (the bus network state is then 'released'); note that if the network is released an ECU may still communicate because some other ECU still request

dThe function call UdpNm\_NetworkRequest shall request the network. I.e. the Udp

dThe function call UdpNm\_NetworkRelease shall release the network. I.e. the Udp

dAfter successful initialization the Network Management state shall be set to BusSleep

28 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

work is released, unless bus communication is explicitly requested.

State (refer to SWS\_UdpNm\_00095 and SWS\_UdpNm\_00104).c

<span id="page-27-3"></span>**[SWS\_UdpNm\_00129]**

<span id="page-27-0"></span>**7.3 Network states**

<span id="page-27-2"></span>**[SWS\_UdpNm\_00104]**

<span id="page-27-4"></span>**[SWS\_UdpNm\_00105]**

<span id="page-27-1"></span>**7.4 Initialization**

<span id="page-27-5"></span>**[SWS\_UdpNm\_00141]**

Mode.c

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

*Upstream requirements:* [RS\\_Nm\\_00048](#page-15-4)

*Upstream requirements:* [RS\\_Nm\\_00048](#page-15-4)

Nm module shall change network state to 'requested'.c

Nm module shall change network state to 'released'.c

the network.

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

**Note:** The UdpNm module should be initialized after SoAd is initialized and before any

dWhen initialized, by default, the UdpNm module shall set the network state to 're-

dWhen initialized, by default, the UdpNm module shall enter the Bus-Sleep Mode.c

dThe function UdpNm\_Init shall select the active configuration set by means of a

configuration pointer parameter being passed (see [\[SWS\\_UdpNm\\_00208\]](#page-55-3)).c

dAfter initialization the transmission of NM messages shall be stopped.c

dAfter initialization each byte of the user data bytes shall be set to 0xFF.c

dAfter initialization the Control Bit Vector shall be set to 0x00.c

dDuring initialization and if UdpNmPnEnabled is TRUE, the UdpNm module shall set

dUdpNmSynchronizedPncShutdownEnabled is set to TRUE, the UdpNm module shall

29 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

consider transmission of PN shutdown message as inactive after initialization.c

other network management service is called.

*Upstream requirements:* [RS\\_Nm\\_00048](#page-15-4)

*Upstream requirements:* [RS\\_Nm\\_00048](#page-15-4)

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

*Upstream requirements:* [RS\\_Nm\\_00048](#page-15-4)

*Upstream requirements:* [RS\\_Nm\\_02503](#page-16-4)

*Upstream requirements:* [RS\\_Nm\\_02503](#page-16-4)

*Upstream requirements:* [RS\\_Nm\\_02547](#page-16-3)

each byte of the PNC bit vector to 0x00.c

*Upstream requirements:* [RS\\_Nm\\_02517,](#page-16-5) [RS\\_Nm\\_02519](#page-16-6)

<span id="page-28-1"></span>**[SWS\_UdpNm\_00143]**

<span id="page-28-2"></span>**[SWS\_UdpNm\_00144]**

<span id="page-28-3"></span>**[SWS\_UdpNm\_00060]**

<span id="page-28-0"></span>**[SWS\_UdpNm\_00033]**

<span id="page-28-4"></span>**[SWS\_UdpNm\_00025]**

<span id="page-28-5"></span>**[SWS\_UdpNm\_00085]**

<span id="page-28-7"></span>**[SWS\_UdpNm\_00485]**

<span id="page-28-6"></span>**[SWS\_UdpNm\_00496]**

leased'.c

<span id="page-29-7"></span>**[SWS\_UdpNm\_00148]**

UDP receive port.c

<span id="page-29-0"></span>**7.5 Execution**

<span id="page-29-8"></span>**[SWS\_UdpNm\_00146]**

<span id="page-29-2"></span>**7.5.2 Timing parameters**

<span id="page-29-3"></span>**[SWS\_UdpNm\_00246]**

<span id="page-29-4"></span>**[SWS\_UdpNm\_00247]**

<span id="page-29-5"></span>**[SWS\_UdpNm\_00248]**

<span id="page-29-6"></span>**[SWS\_UdpNm\_00249]**

<span id="page-29-1"></span>**7.5.1 Processor architecture**

*Upstream requirements:* [RS\\_Nm\\_02516](#page-16-1)

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

UdpNm timing parameter NM-Timeout Time.c

TOSAR UdpNm timing parameter Repeat Message Time.c

TOSAR UdpNm timing parameter Wait Bus-Sleep Time.c

*Upstream requirements:* [RS\\_Nm\\_02508,](#page-16-0) [RS\\_Nm\\_02514](#page-16-7)

dAll instances of UDP NM on different ECUs in one NM cluster shall use the same

dThe AUTOSAR UdpNm coordination algorithm shall be processor independent, meaning it shall not rely on any processor specific hardware support and thus shall be realizable on any processor architecture that is within the scope of AUTOSAR.c

dThe configuration parameter UdpNmTimeoutTime shall determine the AUTOSAR

dThe configuration parameter UdpNmRepeatMessageTime shall determine the AU-

dThe configuration parameter UdpNmWaitBusSleepTime shall determine the AU-

dThe optional configuration parameter UdpNmRemoteSleepIndTime shall determine

30 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

the AUTOSAR UdpNm timing parameter Remote Sleep Indication Time.c

<span id="page-30-0"></span>**7.6 Communication Scheduling**

NM message transmission ability is enabled.

**Note:** The transmission mechanisms described in this chapter are only relevant if the

dThe transmission of NM messages shall be configurable by means of

**Note:** Passive nodes do not transmit NM messages, i.e. they can not actively influence the shut down decision, but they do receive NM message in order to be able to shut

**Note:** The transmission mechanisms described in this chapter are only relevant if

dThe UdpNm module shall provide the periodic transmission mode. In this transmission

**Note:** The periodic transmission mode is used in the "Repeat Message State" and

dIf the Repeat Message State is not entered via UdpNm\_NetworkRequest OR UdpNmImmediateNmTransmissions is zero the transmission of NM PDU shall be

**Note:** This requirement covers also the case if Repeat Message State is entered from Network Operation State or Ready Sleep State due to Repeat Message Request or Bit (see [\[SWS\\_UdpNm\\_00111\]](#page-24-3), [\[SWS\\_UdpNm\\_00112\]](#page-24-4), [\[SWS\\_UdpNm\\_00119\]](#page-23-3), [\[SWS\\_UdpNm\\_00120\]](#page-23-4)). This means that in this case the immediate transmission is not used (even if UdpNmImmediateNmTransmissions > 0 and independent from configuration of UdpNmPnHandleMultipleNetworkRequests) i.e. UdpNmMsgCycleOffset will always be applied. This mechanism prevents bursts of

31 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

delayed by UdpNmMsgCycleOffset after entering the repeat message state.c

mode the UdpNm module shall send Network Management PDUs periodically.c

UdpNmPassiveModeEnabled (see [\[ECUC\\_UdpNm\\_00010\]](#page-86-0)).c

<span id="page-30-1"></span>**7.6.1 NM Message Transmission**

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

UdpNmPassiveModeEnabled is FALSE.

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

<span id="page-30-4"></span>**[SWS\_UdpNm\_00072]**

down synchronously.

<span id="page-30-3"></span>**[SWS\_UdpNm\_00237]**

"Normal Operation State".

<span id="page-30-2"></span>**[SWS\_UdpNm\_00005]**

NM messages.

dWhen entering the Repeat Message State from Bus Sleep Mode or Prepare Bus Sleep Mode because of UdpNm\_NetworkRequest() (active wakeup) and if UdpNmImmediateNmTransmissions is greater zero, the NM PDUs shall be transmitted using UdpNmImmediateNmCycleTime as cycle time. The transmission of the first NM PDU shall be triggered as soon as possible. After the transmission the Message Cycle Timer shall be reloaded with UdpNmImmediateNmCycleTime. The

dIf Normal Operation State is entered from Ready Sleep State the transmission of NM

dIf UdpNmPnHandleMultipleNetworkRequests is set to TRUE UdpNm\_NetworkRequest shall trigger a state transition from Network Mode to Repeat Message state. If PDU transmission ability is enabled the NM PDUs shall be transmitted using UdpNmImmediateNmCycleTime as cycle time. The transmission of the first NM PDU shall be triggered as soon as possible. After the transmission the Message Cycle Timer shall be reloaded with UdpNmImmediateNmCycleTime. The

**Note:** UdpNmImmediateNmTransmissions has to be greater zero in this case due

dIf NM PDUs shall be transmitted with UdpNmImmediateNmCycleTime (See [\[SWS\\_UdpNm\\_00334\]](#page-31-2) and [\[SWS\\_UdpNm\\_00454\]](#page-31-3)), UdpNm shall ensure that UdpNmImmediateNmTransmissions (including first immediate transmission) with this timing are requested successfully. If a transmission request to SoAd fails ( E\_NOT\_OK is returned), UdpNm shall retry the transmission request in the next main function. Afterwards UdpNm shall continue transmitting NM PDUs using the

**Note:** While transmitting NM PDUs using the UdpNmImmediateNmCycleTime no other Nm PDUs shall be transmitted (i.e. the UdpNmMsgCycleTime transmission cycle

32 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-31-2"></span>**[SWS\_UdpNm\_00334]**

<span id="page-31-0"></span>**[SWS\_UdpNm\_00006]**

<span id="page-31-3"></span>**[SWS\_UdpNm\_00454]**

to [\[ECUC\\_UdpNm\\_00075\]](#page-95-0).

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

<span id="page-31-1"></span>**[SWS\_UdpNm\_00330]**

UdpNmMsgCycleTime.c

is stopped).

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

PDUs shall be started immediately.c

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

UdpNmMsgCycleOffset shall not be applied in this case.c

UdpNmMsgCycleOffset shall not be applied in this case.c

dIf transmission of Network Management PDUs has been started, the UdpNm Message Cycle Timer expires and when UdpNmSynchronizedPncShutdownEnabled is set either to FALSE or if set to TRUE and additionally the transmission of PN shutdown messages is inactive, then the UdpNm module shall transmit a Network Management

dIf transmission of Network Management PDUs has been started, the UdpNm Message Cycle Timer expires and when UdpNmSynchronizedPncShutdownEnabled is set to TRUE and the transmission of PN shutdown messages is active, the transmission

• A NM-PDU transmitted as PN shutdown messsage has to be sent immediately and therefore processing of cylic NM-PDUs transmitted with UdpNmMsgCycleTime has to be delayed. In rare cases this could lead to a

• The NM timing has to consider that an NM message transmitted with UdpNmMsgCycleTime may be delayed for more than one main function cycle time. Therefore the following condition has to be fulfilled to tolerate multiple delays of those NM Messages: (NmPnResetTime - UdpNmMsgCycleTime) > n \* UdpNmMainFunctionPeriod, where n denotes the number of tolerated delays

dIf the UdpNm module has requested a transmission of a NM-PDU, UdpNmSynchronizedPncShutdownEnabled is set to TRUE, the transmission of PN shutdown messages is active, UdpNm\_TxConfirmation is called with result E\_NOT\_OK or the transmission request for this NM-PDU was not accepted ( SoAd\_IfTransmit returned E\_NOT\_OK), then the UdpNm module shall perform a

retransmission of a NM-PDU for this NM-Channel in the next main function call.c

• UdpNm has to perform a retry transmission handling for a NM-PDU in the context of the main function calls, if the transmission of PN shutdown messages is active and if the transmission of this NM-PDU was not accepted or was not confirmed by

33 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

of this NM PDU shall be postponed to the next UdpNm\_Mainfunction call.c

before the PnResetTime expires, if no NM message is received.

delay of more than one main function cycle time.

<span id="page-32-0"></span>**[SWS\_UdpNm\_00497]**

<span id="page-32-1"></span>**[SWS\_UdpNm\_00498]**

<span id="page-32-2"></span>**[SWS\_UdpNm\_00499]**

*Upstream requirements:* [RS\\_Nm\\_02573](#page-17-5)

**Note:**

**Note:**

*Upstream requirements:* [RS\\_Nm\\_02572](#page-17-4)

PDU by calling SoAd\_IfTransmit.c

*Upstream requirements:* [RS\\_Nm\\_02572](#page-17-4)

the lower layer. The retry transmission requests should cover error cases, where

• The dependency to a pending transmission confirmation indicated by the lower layer, should support reliable communication, e.g. ensure PN shutdown message was transmitted on the bus or avoid transmissions of outdated PN shutdown mes-

dIf the UdpNm Message Cycle Timer expires it shall be restarted with

dIf transmission of NM PDUs has been stopped the UdpNm Message Cycle Timer shall

dIf parameter UdpNmRetryFirstMessageRequest (see [\[ECUC\\_UdpNm\\_00085\]](#page-102-0)) is TRUE and if the first transmit request after transition from Bus Sleep to Repeat Message State is not accepted by SoAd, the message request shall be repeated in the next main

**Note:** This feature can be used in case of partial network wakeup filter to avoid a blocking of all messages in case of passive start-up and first message request is not accepted by SoAd due to EthSM could not enable transmission path fast enough (e.g.

dIf UdpNm\_SoAdIfTxConfirmation is called with result E\_NOT\_OK, UdpNm shall

If an NM message has been successfully received, the SoAd will call

34 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

the lower layer cannot transmit the Nm messages.

<span id="page-33-1"></span>**[SWS\_UdpNm\_00040]**

UdpNmMsgCycleTime.c

<span id="page-33-2"></span>**[SWS\_UdpNm\_00051]**

<span id="page-33-4"></span>**[SWS\_UdpNm\_00007]**

<span id="page-33-3"></span>**[SWS\_UdpNm\_00379]**

be canceled.c

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

*Upstream requirements:* [RS\\_Nm\\_00048](#page-15-4)

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

function until one transmit request is accepted by SoAd.c

in case of asynchronous transceiver handling).

call the function Nm\_TxTimeoutException.c

*Upstream requirements:* [RS\\_Nm\\_00137](#page-15-6)

<span id="page-33-0"></span>**7.6.2 NM Message Reception**

UdpNm\_SoAdIfRxIndication.

sages, if for example queueing in the lower layer is configured.

dUpon a call of UdpNm\_SoAdIfRxIndication, the UdpNm module shall copy the data of the Network Management PDU referenced in the function parameter to an

dWhen an NM PDU has been received, the Nm function Nm\_PduRxIndication shall be called, if UdpNmPduRxIndicationEnabled (configuration parameter) is TRUE.c

The "Remote Sleep Indication" denotes a situation, where a node in Normal Operation State finds all other nodes in the cluster are ready to sleep. The node still in Normal

dDetection of remote sleep indication shall be statically configurable with use of the

dIf no NM PDUs are received in the Normal Operation State for a configurable amount of time determined by the UdpNmRemoteSleepIndTime (configuration parameter), the NM shall notify the Generic Network Management Interface that all other nodes in the cluster are ready to sleep (the so-called 'Remote Sleep Indication') by calling

dIf Remote Sleep Indication has been previously detected and if an NM PDU is received in the Normal Operation State or Ready Sleep State again, the NM shall notify the Generic Network Management Interface that some nodes in the cluster are not ready to sleep anymore (the so-called 'Remote Sleep Cancellation') by calling

35 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

UdpNmRemoteSleepIndEnabled switch (configuration parameter).c

<span id="page-34-6"></span>**[SWS\_UdpNm\_00035]**

<span id="page-34-2"></span>**[SWS\_UdpNm\_00037]**

internal buffer.c

*Upstream requirements:* [RS\\_Nm\\_02562](#page-17-6)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

<span id="page-34-0"></span>**7.7 Additional features**

<span id="page-34-4"></span>**[SWS\_UdpNm\_00149]**

<span id="page-34-3"></span>**[SWS\_UdpNm\_00150]**

<span id="page-34-5"></span>**[SWS\_UdpNm\_00151]**

<span id="page-34-1"></span>**7.7.1 Detection of Remote Sleep Indication (optional)**

Operation State will still keep the bus awake.

*Upstream requirements:* [RS\\_Nm\\_00048,](#page-15-4) [RS\\_Nm\\_00052](#page-15-7)

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

Nm\_RemoteSleepIndication.c

*Upstream requirements:* [RS\\_Nm\\_02509](#page-16-8)

Nm\_RemoteSleepCancellation.c

dIf Remote Sleep Indication has been previously detected and if Repeat Message State is entered from Normal Operation State or Ready Sleep State, the UdpNm shall notify the Generic Network Management Interface that some nodes in the cluster are not ready to sleep anymore (the so-called 'Remote Sleep Cancellation') by calling

dThe NM shall reject a check of Remote Sleep Indication in Bus-Sleep Mode, Prepare Bus-Sleep Mode and Repeat Message State; the service shall not be executed and

dSupport of NM user data shall be statically configurable using the

dWhen UdpNm\_SetUserData is called, the NM user data for NM packets transmitted next on the bus shall be set; operation of setting the NM user data shall guarantee data

dWhen UdpNm\_GetUserData is called, the NM user data contained in the payload of the most recently received NM PDU shall be provided; operation of providing the NM

**Note:** If NM user data is configured it will be sent for sure in the Repeat Message

36 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-35-5"></span>**[SWS\_UdpNm\_00152]**

<span id="page-35-1"></span>**[SWS\_UdpNm\_00154]**

E\_NOT\_OK shall be returned.c

<span id="page-35-0"></span>**7.7.2 User Data (optional)**

<span id="page-35-2"></span>**[SWS\_UdpNm\_00158]**

<span id="page-35-3"></span>**[SWS\_UdpNm\_00159]**

<span id="page-35-4"></span>**[SWS\_UdpNm\_00160]**

consistency.c

*Upstream requirements:* [RS\\_Nm\\_02503](#page-16-4)

*Upstream requirements:* [RS\\_Nm\\_02509](#page-16-8)

Nm\_RemoteSleepCancellation.c

*Upstream requirements:* [RS\\_Nm\\_00052,](#page-15-7) [RS\\_Nm\\_02509](#page-16-8)

*Upstream requirements:* [RS\\_Nm\\_02503,](#page-16-4) [RS\\_Nm\\_02504](#page-16-9)

*Upstream requirements:* [RS\\_Nm\\_02503,](#page-16-4) [RS\\_Nm\\_02504](#page-16-9)

State. In Ready Sleep State the user data will not be sent.

user data shall guarantee data consistency.c

UdpNmUserDataEnabled switch (configuration parameter).c

dIf UdpNmComUserDataSupport is enabled the API UdpNm\_SetUserData shall not

dIf UdpNmComUserDataSupport is enabled and NM-PDU is not configured for triggered transmission in SoAd ( SoAdBswModules/SoAdIfTriggerTransmit = FALSE), the UdpNm shall collect the NM User Data from the referenced NM I-PDU by calling PduR\_UdpNmTriggerTransmit and combine the user data with the further NM bytes each time before it requests the transmission of the corresponding NM

**Note:** In case of triggered transmission no data is needed at the transmission request, just the length is needed. The data will be collected within UdpNm\_SoAdIfTriggerTransmit (see chapter [8.4.3](#page-73-1) ["UdpNm\\_SoAdIfTriggerTrans-](#page-73-1)

dIf UdpNmComUserDataSupport is enabled and if UdpNm is in RepeatMessage state or NormalOperation state and if UdpNm\_Transmit is called, UdpNm shall request an

**Note:** The call of UdpNm\_Transmit request to transmit a NM PDU between the periodic transmissions with the current data (e.g. system bytes, user data and PNC bit

In Passive Mode the node is only receiving NM messages but not transmitting any NM

dPassive Mode shall be statically configurable with use of the

37 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

UdpNmPassiveModeEnabled switch (configuration parameter).c

additional transmission of the NM PDU with the current data.c

<span id="page-36-2"></span>**[SWS\_UdpNm\_00312]**

<span id="page-36-3"></span>**[SWS\_UdpNm\_00317]**

<span id="page-36-4"></span>**[SWS\_UdpNm\_00464]**

*Upstream requirements:* [RS\\_Nm\\_02503](#page-16-4)

<span id="page-36-0"></span>**7.7.3 Passive Mode (optional)**

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

be available.c

message.c

[mit"](#page-73-1)).

vector)

messages.

<span id="page-36-1"></span>**[SWS\_UdpNm\_00161]**

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

*Upstream requirements:* [RS\\_Nm\\_02503](#page-16-4)

dPassive Mode shall be statically configured consistent for all instances within one

dIf Passive Mode is used (configuration parameter UdpNmPassiveModeEnabled) the

dAll changes of the AUTOSAR UdpNm states shall be notified to the upper layer by calling Nm\_StateChangeNotification if the callback Nm\_StateChangeNotification is enabled (configuration parameter

dCommunication Control shall be statically configurable with use of the

38 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

UdpNmComControlEnabled switch (configuration parameter).c

(configuration parameter UdpNmBusSynchronizationEnabled)

(configuration parameter UdpNmRemoteSleepIndEnabled)

(configuration parameter UdpNmNodeDetectionEnabled)

<span id="page-37-3"></span>**[SWS\_UdpNm\_00162]**

<span id="page-37-4"></span>**[SWS\_UdpNm\_00163]**

ECU.c

c

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

following options must not be used:

• Remote Sleep Indication

<span id="page-37-0"></span>**7.7.4 State change notification (optional)**

UdpNmStateChangeIndEnabled is TRUE).c

<span id="page-37-1"></span>**7.7.5 Communication Control (optional)**

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

*Upstream requirements:* [RS\\_Nm\\_00051,](#page-15-5) [RS\\_Nm\\_00150](#page-15-1)

• Bus Synchronization

• Node Detection

<span id="page-37-2"></span>**[SWS\_UdpNm\_00166]**

<span id="page-37-5"></span>**[SWS\_UdpNm\_00168]**

dThe optional service UdpNm\_DisableCommunication shall disable the NM PDU

**Note:** The NM coordination algorithm cannot work correctly if NM PDU transmission ability is disabled. Therefore it has to be ensured that the ECU is not shutdown as long

If UdpNm\_NetworkRelease is called and NM PDU transmission ability has been disabled, ECU will shut down. This ensures that ECU can shut down also in case of race conditions (e.g. diagnostic session left shortly before enabling communication) or a

dThe optional service UdpNm\_DisableCommunication shall return E\_NOT\_OK, if the

dWhen the Network Management PDU transmission ability is disabled, the UdpNm module shall stop the UdpNm Message Cycle Timer in order to stop the transmission

dWhen the NM PDU transmission ability is disabled, the NM-Timeout Timer shall be

dWhen the NM PDU transmission ability is disabled, the detection of Remote Sleep

dWhen the Network Management PDU transmission ability is enabled, the transmis-

39 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

sion of NM PDUs shall be started latest within the next NM main function.c

<span id="page-38-0"></span>**[SWS\_UdpNm\_00170]**

transmission ability.c

<span id="page-38-1"></span>**[SWS\_UdpNm\_00172]**

<span id="page-38-2"></span>**[SWS\_UdpNm\_00173]**

<span id="page-38-3"></span>**[SWS\_UdpNm\_00174]**

<span id="page-38-4"></span>**[SWS\_UdpNm\_00175]**

<span id="page-38-5"></span>**[SWS\_UdpNm\_00178]**

stopped.c

*Upstream requirements:* [RS\\_Nm\\_02512](#page-16-10)

as the NM PDU transmission ability is disabled.

wrong usage of communication control.

*Upstream requirements:* [RS\\_Nm\\_02512](#page-16-10)

current mode is not Network Mode.c

*Upstream requirements:* [RS\\_Nm\\_02512](#page-16-10)

*Upstream requirements:* [RS\\_Nm\\_02512](#page-16-10)

Indication Timer shall be suspended.c

*Upstream requirements:* [RS\\_Nm\\_02512](#page-16-10)

*Upstream requirements:* [RS\\_Nm\\_02512,](#page-16-10) [RS\\_Nm\\_02516](#page-16-1)

of Network Management PDUs.c

dWhen the NM PDU transmission ability is enabled, the NM-Timeout Timer shall be

dWhen the NM PDU transmission ability is enabled, the detection of Remote Sleep

dThe optional service UdpNm\_RequestBusSynchronization shall return

When having more than one coordinator connected to the same bus a special bit in the CBV, the NmCoordinatorSleepReady bit is used to indicate that the main coordinator requests to start shutdown sequence. The main functionality of the algorithm

dIf the UdpNm called NM\_CoordReadyToSleepIndication and is still in Network Mode it shall notify the Nm by calling Nm\_CoordReadyToSleepCancellation on the first reception of a NM message with the NmCoordinatorSleepReady bit (see

dIf UdpNm has entered Network mode or called Nm\_CoordReadyToSleepCancellation before it shall notify the NM by calling NM\_CoordReadyToSleepIndication on the first reception of NM message

40 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-39-3"></span>**[SWS\_UdpNm\_00179]**

<span id="page-39-4"></span>**[SWS\_UdpNm\_00180]**

<span id="page-39-5"></span>**[SWS\_UdpNm\_00181]**

restarted.c

*Upstream requirements:* [RS\\_Nm\\_02512](#page-16-10)

*Upstream requirements:* [RS\\_Nm\\_02512](#page-16-10)

Indication Timer shall be resumed.c

*Upstream requirements:* [RS\\_Nm\\_02512](#page-16-10)

is described in the Nm module.

<span id="page-39-1"></span>**[SWS\_UdpNm\_00320]**

<span id="page-39-2"></span>**[SWS\_UdpNm\_00364]**

*Upstream requirements:* [RS\\_Nm\\_02509](#page-16-8)

CBV) set it to 0c

E\_NOT\_OK if the NM PDU transmission ability is disabled.c

<span id="page-39-0"></span>**7.7.6 NM Coordinator synchronization support (optional)**

with the NmCoordinatorSleepReady bit (see CBV) set to 1c

*Upstream requirements:* [RS\\_Nm\\_00052,](#page-15-7) [RS\\_Nm\\_02509](#page-16-8)

dIf UdpNmCoodinatorSyncSupport is set to TRUE and the API UdpNm\_SetSleepReadyBit is called UdpNm shall set the "NM Coordinator Sleep Ready Bit" bit to passed value and trigger a single Network Management PDU.c

dThe API UdpNm\_SetSleepReadyBit() and the feature "Coordinated Bus Shutdown" shall only be available if UdpNmCoordinatorSyncSupport is set to TRUE.c

An overview regarding the partial network cluster functionality can be found in docu-

dIf the UdpNmPnEnabled is FALSE, the UdpNm shall perform the normal Rx Indication

dIf UdpNmPnEnabled is TRUE, the PNI bit in the received NM-PDU is 0 and UdpNmAllNmMessagesKeepAwake is TRUE, the UdpNm module shall perform the normal Rx Indication handling and omitting the extensions for partial networking.c

dIf UdpNmPnEnabled is TRUE, the PNI bit in the received NM-PDU is 0 and UdpNmAllNmMessagesKeepAwake is FALSE, the UdpNm module shall ignore the

41 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

handling and the partial networking extensions shall be disabled.c

<span id="page-40-2"></span>**[SWS\_UdpNm\_00321]**

<span id="page-40-3"></span>**[SWS\_UdpNm\_00322]**

*Upstream requirements:* [RS\\_Nm\\_00052](#page-15-7)

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

ment [\[8,](#page-11-10) Guide to Mode Management].

<span id="page-40-1"></span>**7.8.1 Rx Handling of NM PDUs**

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

*Upstream requirements:* [RS\\_Nm\\_02519](#page-16-6)

*Upstream requirements:* [RS\\_Nm\\_02519](#page-16-6)

<span id="page-40-4"></span>**[SWS\_UdpNm\_00328]**

<span id="page-40-5"></span>**[SWS\_UdpNm\_00329]**

<span id="page-40-6"></span>**[SWS\_UdpNm\_00462]**

received NM-PDU.c

<span id="page-40-0"></span>**7.8 Partial Networking**

<span id="page-41-0"></span>**[SWS\_UdpNm\_00486]**

is set to 0

<span id="page-41-1"></span>**[SWS\_UdpNm\_00487]**

the following conditions:

c

**Note:**

Example:

*Upstream requirements:* [RS\\_Nm\\_02546,](#page-16-11) [RS\\_Nm\\_02519,](#page-16-6) [RS\\_Nm\\_02547](#page-16-3)

bit vector by calling Nm\_PncBitVectorRxIndication.c

*Upstream requirements:* [RS\\_Nm\\_02546,](#page-16-11) [RS\\_Nm\\_02527](#page-16-12)

awake on any kind of NM-PDU.

bit has been detected.

• UdpNmPduCbvPosition = 0

• UdpNmPduNidPosition = 1

• NmPncBitVectorOffset = 4

• NmPncBitVectorLength = 4

• Calculated length of user data range = 2

UdpNmSynchronizedPncShutdownEnabled is set to TRUE.

• UdpNmAllNmMessagesKeepAwake is set to TRUE OR

• UdpNmSynchronizedPncShutdownEnabled is set to FALSE

and one of the following pre-conditions is valid:

dIf UdpNmPnEnabled is set to TRUE, the PNI bit in the received NM-PDU is set to 1

• UdpNmSynchronizedPncShutdownEnabled is set to TRUE and the PNSR bit

then the UdpNm module shall extract the PNC bit vector from the received NM-PDU according to the partial network configuration (NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NM-channel) and forward the PNC

**Note:** The PNSR bit shall be evaluated only if

dIf UdpNmPnEnabled is set to TRUE and Nm\_PncBitVectorRxIndication was called, then a received NM PDU shall only be considered for further processing under

• the output value of RelevantPncRequestDetectedPtr is set to TRUE

• UdpNmAllNmMessagesKeepAwake is required to enable a gateway to stay

• As consequence of [\[SWS\\_UdpNm\\_00487\]](#page-41-1), a NM PDU is not considered for further processing if not all messages shall keep the ECU awake or no relevant PNC

42 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

Byte 2 and Byte 3 of the NM PDU contain user data and

CBV NID User Data PNC bit vector

*Upstream requirements:* [RS\\_Nm\\_02544,](#page-16-13) [RS\\_Nm\\_02548](#page-17-7)

nore the PNSR bit and handle the PDU as usual NM PDU.c

shutdown handling, if the NM of an ECU is malfunction.

in the Nm module.

<span id="page-42-0"></span>**[SWS\_UdpNm\_00473]**

<span id="page-42-1"></span>**[SWS\_UdpNm\_00488]**

*Upstream requirements:* [RS\\_Nm\\_02544](#page-16-13)

Nm\_ForwardSynchronizedPncShutdown.c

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

dIf UdpNmSynchronizedPncShutdownEnabled is TRUE, the PNI bit in the received NM-PDU is 1, the PNSR bit in the received NM-PDU is 1 and the corresponding ComMChannel configured via UdpNmComMNetworkHandleRef where this NM-PDU was received is actively coordinated (ComMPncGatewayType set to COMM\_ GATEWAY\_TYPE\_ACTIVE), then the UdpNm module shall report the runtime error UDPNM\_E\_INVALID\_PN\_SYNC\_SHUTDOWN\_REQUEST to the Default Error Tracer, ig-

**Note:** The handling should support the robustness of the PN regarding a synchronized

dIf UdpNmSynchronizedPncShutdownEnabled is TRUE, the PNI bit in the received NM-PDU is set to 1 and the PNSR bit is set to 1, UdpNm module shall extract the PNC bit vector from the received NM-PDU according to the partial network configuration (NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NM-channel) and forward the PNC bit vector by calling

43 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Note:** PNSR Bit set to 1 is only possible if a synchronized PNC shutdown is requested. A synchronized PNC shutdown should be handled across the PN topology. Therefore, it is assumed that either all coordinators have the synchronized PNC shutdown enabled or all coordinators have the synchronized PNC shutdown disabled. A mixture of both

dIf UdpNmPnEnabled is TRUE the UdpNm module shall set the value of the transmitted

dIf UdpNmPnEnabled is FALSE the UdpNm module shall set the value of the transmit-

dIf UdpNmGlobalPnSupport is set to TRUE, the UdpNm module shall store the latest PNC bit vector per NM-channel everytime the PNC bit vector has been fetched from

dIf UdpNmGlobalPnSupport is set to TRUE, a NM-PDU has been transmitted on a NM-Channel and UdpNm\_TxConfirmation is called with result E\_OK for this NM-PDU, then the UdpNm module shall forward the confirmation to Nm by calling Nm\_PncBitVectorTxConfirmation with the stored PNC bit vector (see

**Note:** The confirmation towards the Nm is always performed, independent of the reason for transmission of a NM-PDU (e.g. cyclic NM-PDU transmitted with

44 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

the Nm modul via call of Nm\_PncBitVectorTxIndication.c

[\[SWS\\_UdpNm\\_00500\]](#page-43-3)) for this NM-channel with result set to E\_OK.c

UdpNmMsgCycleTime or NM-PDU transmitted as PN shutdown message).

**Note:** The usage of the CBV is mandatory in case Partial Networking is used.

would lead to an unsynchronized PNC shutdown, which has to be avoided.

<span id="page-43-0"></span>**7.8.2 Tx Handling of NM PDUs**

*Upstream requirements:* [RS\\_Nm\\_02519](#page-16-6)

*Upstream requirements:* [RS\\_Nm\\_02519](#page-16-6)

*Upstream requirements:* [RS\\_Nm\\_02571](#page-17-8)

*Upstream requirements:* [RS\\_Nm\\_02571](#page-17-8)

ted PNI bit in the CBV always to 0.c

<span id="page-43-1"></span>**[SWS\_UdpNm\_00332]**

PNI bit in the CBV to 1.c

<span id="page-43-2"></span>**[SWS\_UdpNm\_00333]**

<span id="page-43-3"></span>**[SWS\_UdpNm\_00500]**

<span id="page-43-4"></span>**[SWS\_UdpNm\_00501]**

dIf UdpNmGlobalPnSupport is set to TRUE, a NM-PDU has been transmitted on a NM-Channel and UdpNm\_TxConfirmation is called with result E\_NOT\_OK or the transmission request for this NM-PDU was not accepted (SoAd\_IfTransmit returned E\_NOT\_OK) for this NM-PDU, then the UdpNm module shall forward the confirmation to Nm by calling Nm\_PncBitVectorTxConfirmation with the stored PNC bit vector

**Note:** The call of Nm\_PncBitVectorTxConfirmation with E\_NOT\_OK is used by the Nm module to perform the synchronized PNC shutdown handling, if PNC shutdown

dIf UdpNmPnEnabled is TRUE and a NM-PDU has to be transmitted (either as cylic NM-PDU transmitted with UdpNmMsgCycleTime (see [\[SWS\\_UdpNm\\_00497\]](#page-32-0)) or as PN shutdown message), the UdpNm module shall additionally fetch the PNC bit vector by calling Nm\_PncBitVectorTxIndication and copy the PNC bit vector with respect to NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NM-channel to the NM-PDU before requesting the transmission of the NM-PDU.c

• The transmission of a NM-PDU has to consider user data if the usage of user

• PNC bit vector is always fetched up front to a transmission request independent if SoAdTxPduTriggerTransmit is set to TRUE or FALSE. This should ensure to re-start the PN reset timer of the affected PNC in the Nm on a transmission

dIf UdpNmSynchronizedPncShutdownEnabled is set to TRUE, the transmission of PN shutdown messages is active for this NM-Channel and no transmission confirmation of a previous call to transmit a NM-PDU as PN shutdown message on this NM-Channel is pending, then the UdpNm module shall request in the next main function call a transmission of a NM-PDU as PN shutdown message by calling

45 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

data is configured. Please refer to [7.7.2](#page-35-0) ["User Data \(optional\)"](#page-35-0).

(see [\[SWS\\_UdpNm\\_00500\]](#page-43-3)) for this NM-Channel with result set to E\_NOT\_OK.c

<span id="page-44-2"></span>**[SWS\_UdpNm\_00502]**

handling is configured.

<span id="page-44-0"></span>**[SWS\_UdpNm\_00503]**

**Note:**

request.

<span id="page-44-1"></span>**[SWS\_UdpNm\_00504]**

SoAd\_IfTransmit.c

*Upstream requirements:* [RS\\_Nm\\_02517,](#page-16-5) [RS\\_Nm\\_02519](#page-16-6)

*Upstream requirements:* [RS\\_Nm\\_02540,](#page-16-14) [RS\\_Nm\\_02572](#page-17-4)

*Upstream requirements:* [RS\\_Nm\\_02571](#page-17-8)

<span id="page-45-0"></span>**7.8.3 Handling of Internal Requested Partial Network Clusters**

the PNC reset timer is re-started).

<span id="page-45-3"></span>**[SWS\_UdpNm\_00362]**

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

Request if the PNC bits change.

bytes and the PNC bit vector:

<span id="page-45-2"></span>**7.9 Payload (PDU) Structure**

feature 'Immediate Transmission' is mandatory.

All internal PNC requests are maintained by ComM. ComM forwards the aggregated internal PNC requests per channel as PNC bit vector to NmIf. This PNC bit vector carries the so-called "Internal Request Array". The UdpNm has to retrieve the latest IRA from NmIf every time an NM\_PDU is transmitted. NmIf provides the IRA information to UdpNm and updates the PNC reset timer (each time a relevant PNC is transmitted,

**Note:** For all configured NM-channel where UdpNmPnEnabled is set to TRUE, the UdpNm will call Nm\_PncBitVectorTxIndication(<NM-channel>, <buffer to store the unfiltered PNC bit vector of aggregated internal PNC requests>) (see [\[SWS\\_UdpNm\\_00503\]](#page-44-0), [\[SWS\\_UdpNm\\_00506\]](#page-70-2) and [\[SWS\\_UdpNm\\_00508\]](#page-71-3)) to indicate the transmission and to retrieve the current internal PNC requests as PNC bit vector with respect to the configured NmPncBitVectorLength. The UdpNm will copy

received internal PNC requests to the PNC bit vector bytes of the NM-PDU.

<span id="page-45-1"></span>**7.8.4 Spontaneous Transmission of NM-PDUs via UdpNm\_NetworkRequest**

Message State, UdpNm shall change to or restart the Repeat Message State.c

dIf UdpNm\_NetworkRequest is called, UdpNmPnHandleMultipleNetworkRequests is set to TRUE and UdpNm is in Ready Sleep State, Normal Operation State or Repeat

**Note:** If UdpNmPnHandleMultipleNetworkRequests is set to TRUE the UdpNm

**Note:** The PNC Control Module (e.g. ComM) is responsible to call UdpNm\_Network

The figure below shows an example for n bytes PDU length where the source node identifier is located in the first byte, the control bit vector in the second byte, user data is used and partial network is enabled. User data range is located between the system

46 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 7.2: Example of NM packet payload (NM PDU)**

The length of the Network Management PDU (NM PDU) is defined by the PduLength parameter in the "global" ECUC module ([EcuC003\_Conf], see Ecu Configuration

dThe location of the source node identifier shall be configurable by means of

dThe location of the control Bit vector shall be configurable by means of

**Note:** The location of the PNC bit vector is configurable by means of NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NMchannel. The location of the PNC bit vector is placed after the system bytes (control bit

dThe remaining bytes not assigned to Nm System Bytes or PNC bit vector shall be

**Note:** According to [\[9,](#page-11-11) System Template] (TPS\_SYST\_03069, TPS\_SYST\_03070, TPS\_SYST\_03071, TPS\_SYST\_03072) the use and location of user data is configurable. If user data are used, the user data are placed within the PduLenght of the NM-PDU and do not overlap with the range of system bytes or PNC bit vector. If partial

47 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

vector and source node identifier) and within the PduLenght of the NM-PDU.

**Byte 0** Source Node Identifier (default) **Byte 1** Control Bit Vector (default)

**Byte 2** User data 0 **Byte 3** User data 1

**Byte i+2** User data i

**Byte i+3** PNC bit vector - byte 0 **Byte i+4** PNC bit vector - byte 1

**Byte n** PNC bit vector - byte j

**Byte 4** ...

**...** ...

specification).

<span id="page-46-2"></span>**[SWS\_UdpNm\_00074]**

<span id="page-46-0"></span>**[SWS\_UdpNm\_00075]**

<span id="page-46-1"></span>**[SWS\_UdpNm\_00491]**

available for User Data.c

*Upstream requirements:* [RS\\_Nm\\_02508](#page-16-0)

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

UdpNmPduNidPosition to Byte 0, Byte 1, or off.c

UdpNmPduCbvPosition to Byte 0, Byte 1, or off.c

*Upstream requirements:* [RS\\_Nm\\_02503,](#page-16-4) [RS\\_Nm\\_02504](#page-16-9)

**Note:**

network functionaliy is enabled (UdpNmPnEnabled is set to TRUE) and user data are used, the user data range is exclusively located either between the system bytes and the PNC bit vector or between the PNC bit vector and the end of the NM-PDU. The

• If the user data range resides between the system bytes and the PNC bit vector, then the length of the user data range is determined by the difference of the PNC

• If the user data range resides between the PNC bit vector and the end of the NM-PDU, then the length of the user data range is determined by the difference of the NM-PDU length and the position/index of the last byte of the PNC bit vector

If partial network functionaliy is disabled (UdpNmPnEnabled is set to FALSE) and user data are used, the user data range is determined by the difference of NM-PDU length

dThe source node identifier shall be set with the configuration parameter

dIf the UdpNm performs a state change from BusSleep state or PrepareBusSleep state to NetworkMode due to a call to UdpNm\_NetworkRequest() (i.e. due to an active wakeup) and UdpNmActiveWakeupBitEnabled is TRUE, the UdpNm shall set the

dIf the UdpNm module leaves the NetworkMode and UdpNmActiveWakeupBitEnabled is TRUE, the UdpNm module shall clear the

48 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

length of user data range shall be calculated according the following restrictions:

bit vector offset and the length of the system bytes.

(defined by PNC bit offset + PNC bit vector length)

UDPNM\_NODE\_ID unless UdpNmPduNidPosition is set to off.c

and the length of the system bytes.

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

*Upstream requirements:* [RS\\_Nm\\_00048](#page-15-4)

<span id="page-47-2"></span>**[SWS\_UdpNm\_00013]**

<span id="page-47-0"></span>**[SWS\_UdpNm\_00366]**

ActiveWakeupBit in the CBV.c

ActiveWakeupBit in the CBV.c

<span id="page-47-1"></span>**[SWS\_UdpNm\_00367]**

<span id="page-48-0"></span>**7.10 Functional requirements on UdpNm API**

*Upstream requirements:* [RS\\_Nm\\_00150,](#page-15-1) [RS\\_Nm\\_02513](#page-16-15)

dIf UdpNmRepeatMsgIndEnabled is set to TRUE and the Repeat Message Request bit set to 1 is received UdpNm module shall call the callback function Nm\_Repeat MessageIndication. In case the Partial Network Learning Bit is also received and UdpNmDynamicPncToChannelMappingEnabled is set to TRUE the parameter pn

dThe position of the Car Wakeup bit in the NM-PDU is defined by the configuration parameters UdpNmCarWakeUpBytePosition and UdpNmCarWakeUpBitPosition.c

dIf the Car Wakeup bit within any received NM-PDU is 1, UdpNmCarWakeUpRxEnabled is TRUE, and UdpNmCarWakeUpFilterEnabled is FALSE UdpNm shall call Nm\_CarWakeUpIndication and perform the standard Rx

dIf UdpNm\_GetPduData is called in the context of Nm\_CarWakeUpIndication and if UdpNmNodeDetectionEnabled or UdpNmUserDataEnabled or UdpNmNodeIdEnabled is set to TRUE, UdpNm shall return the PDU data of

**Note:** This is required to enable ECU to identify detail about the sender of the Car

dIf UdpNmCarWakeUpFilterEnabled is TRUE, the Car Wakeup bit within any received NM-PDU is 1, UdpNmCarWakeUpRxEnabled is TRUE and the Node ID in the

49 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

the PDU that causes the call of Nm\_CarWakeUpIndication.c

*Upstream requirements:* [RS\\_Nm\\_00150,](#page-15-1) [RS\\_Nm\\_02513](#page-16-15)

LearningBitSet in this function call shall be set to TRUE, otherwise to FALSE.c

<span id="page-48-4"></span>**[SWS\_UdpNm\_00014]**

<span id="page-48-1"></span>**7.11 Car Wakeup**

<span id="page-48-2"></span>**[SWS\_UdpNm\_00373]**

<span id="page-48-6"></span>**[SWS\_UdpNm\_00374]**

indication handling.c

Wakeup request

<span id="page-48-3"></span>**[SWS\_UdpNm\_00376]**

<span id="page-48-5"></span>**[SWS\_UdpNm\_00375]**

*Upstream requirements:* [RS\\_Nm\\_02513](#page-16-15)

*Upstream requirements:* [RS\\_Nm\\_02504](#page-16-9)

*Upstream requirements:* [RS\\_Nm\\_00153](#page-16-2)

received NM-PDU is equal to UdpNmCarWakeUpFilterNodeId the UdpNm module shall call Nm\_CarWakeUpIndication and perform the standard Rx Indication han-

**Note:** The Car Wakeup filter is necessary to realize sub gateways that only consider

This section describes how the UdpNm module has to manage the error classes that

The general requirements document of AUTOSAR [\[5,](#page-11-7) General Requirements on Basic Software Modules] specifies that all basic software modules must distinguish (accord-

• **Development errors:** these errors should be detected and fixed during the development phase. In most cases, these errors are software errors. The detection errors that should only occur during development can be switched off for produc-

• **Production errors:** these errors are hardware errors and software exceptions that cannot be avoided and are expected to occur in the production (i.e. series)

tion code (by static configuration, namely preprocessor switches).

code. This kind of error is commonly known as a run-time error.

<span id="page-49-3"></span>**[SWS\_UdpNm\_00018] Definiton of development errors in module UdpNm** d

Null pointer has been passed as an argument UDPNM\_E\_PARAM\_POINTER 0x12

error, the respective API function will return E\_NOT\_OK, if applicable.c

dDevelopment errors shall not be returned by API functions; in case of a development

50 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

*Upstream requirements:* [RS\\_Nm\\_00137,](#page-15-6) [SRS\\_BSW\\_00337](#page-17-9)

*Type of error Related error code Error value* API service used without module initialization UDPNM\_E\_UNINIT 0x01 API service called with wrong channel handle UDPNM\_E\_INVALID\_CHANNEL 0x02 API service called with wrong PDU ID. UDPNM\_E\_INVALID\_PDUID 0x03

UDPNM\_E\_INIT\_FAILED 0x04

the Car Wakeup of the central Gateway to avoid wrong wakeups

may occur during the life cycle of this basic software.

ing to the product life cycle) two error types:

dling.c

<span id="page-49-0"></span>**7.12 Error Classification**

<span id="page-49-1"></span>**7.12.1 Development Errors**

UdpNm initialization has failed, e.g. selected

configuration set doesn't exist

<span id="page-49-2"></span>**[SWS\_UdpNm\_00189]**

c

UDPNM\_E\_NETWORK\_TIMEOUT 0x11

UDPNM\_E\_INVALID\_PN\_SYNC\_SHUTDOWN\_

<span id="page-50-0"></span>**7.12.2 Runtime Errors**

Normal Operation state)

<span id="page-50-4"></span>**[SWS\_UdpNm\_00466]**

<span id="page-50-5"></span>**[SWS\_UdpNm\_00467]**

<span id="page-50-1"></span>**7.12.3 Production Errors**

There are no production errors.

<span id="page-50-2"></span>**7.12.4 Extended Production Errors**

There are no extended production errors.

<span id="page-50-3"></span>**7.13 Scheduling of the main function**

c

Tracer.c

Tracer.c

NM-Timeout timer has expired outside Ready Sleep State (either in Repeat Message state or in

A NM message with PN Shutdown Request Bit was received on a channel that is actively coordinated by the ComM PNC Gateway.

*Upstream requirements:* [RS\\_Nm\\_00137](#page-15-6)

*Upstream requirements:* [RS\\_Nm\\_00137](#page-15-6)

<span id="page-50-6"></span>**[SWS\_UdpNm\_00465] Definiton of runtime errors in module UdpNm** d

*Type of error Related error code Error value*

REQUEST

dWhen the NM-Timeout Timer expires in the Repeat Message State, the UdpNm module shall report the runtime error UDPNM\_E\_NETWORK\_TIMEOUT to the Default Error

dWhen the NM-Timeout Timer expires in the Normal Operation State, the UdpNm module shall report runtime error UDPNM\_E\_NETWORK\_TIMEOUT to the Default Error

For details refer to the chapter 8.5 "Scheduled functions" in SWS\_BSWGeneral.

51 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

AUTOSAR CP R24-11

0x20

Wakeup notification is defined in detail in the ECU State Manager specification [\[10,](#page-11-12)

dSupport of bus synchronization on demand shall be statically configurable with use of

**Note:** Since the shutdown of UdpNm can be done at any time, the call of the API

dIf detection of development errors is enabled by UDPNM\_DEV\_ERROR\_DETECT (configuration parameter), validity checks for all input parameters shall be performed for

dParameter type checking shall be performed at compile time; if types do not match, the compilation process shall be stopped and respective compilation warnings or errors

52 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

the UdpNmBusSynchronizationEnabled switch (configuration parameter).c

For details refer to the chapter 5.1.8 "Version Check" in SWS\_BSWGeneral.

<span id="page-51-0"></span>**7.14 Application notes**

<span id="page-51-1"></span>**7.14.1 Wakeup notification**

<span id="page-51-6"></span>**[SWS\_UdpNm\_00185]**

<span id="page-51-3"></span>**7.15 Version check**

<span id="page-51-4"></span>**7.16 Parameter check**

each UDP NM API service call.c

<span id="page-51-5"></span>**[SWS\_UdpNm\_00196]**

<span id="page-51-7"></span>**[SWS\_UdpNm\_00197]**

Specification of ECU State Manager].

*Upstream requirements:* [RS\\_Nm\\_02516](#page-16-1)

<span id="page-51-2"></span>**7.14.2 Coordination of coupled networks**

Nm\_SynchronizationPoint is not supported.

*Upstream requirements:* [RS\\_Nm\\_00137,](#page-15-6) [SRS\\_BSW\\_00337](#page-17-9)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-10) [SRS\\_BSW\\_00337](#page-17-9)

shall be returned as far as supported by the compiler.c

<span id="page-52-1"></span>**[SWS\_UdpNm\_00198]**

<span id="page-52-2"></span>**[SWS\_UdpNm\_00199]**

<span id="page-52-0"></span>**7.17 Security Events**

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-10) [SRS\\_BSW\\_00337](#page-17-9)

and the respective configuration error shall be reported.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-10) [SRS\\_BSW\\_00337](#page-17-9)

respective development error shall be reported.c

The module does not report security events.

dParameter value check (for parameters of the constant value) shall be performed at configuration time; if the value is invalid, the configuration process shall be stopped

dParameter value check (for parameters of the variable value) shall be performed at execution time; if the value is invalid, execution of a service shall be denied and the

53 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-53-0"></span>**8 API specification**

rameter and shall inform the DET.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-10) [SRS\\_BSW\\_00339](#page-17-11)

*Upstream requirements:* [RS\\_Nm\\_00137,](#page-15-6) [SRS\\_BSW\\_00337](#page-17-9)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-10) [SRS\\_BSW\\_00337](#page-17-9)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-10) [SRS\\_BSW\\_00337](#page-17-9)

UDPNM\_E\_INVALID\_PDUID to the Default Error Tracer.c

the respective API function will return E\_NOT\_OK, if applicable.c

*Upstream requirements:* [RS\\_Nm\\_00137,](#page-15-6) [SRS\\_BSW\\_00323,](#page-17-10) [SRS\\_BSW\\_00337](#page-17-9)

dThe UdpNm module shall reject the execution of a service called with an invalid pa-

AUTOSAR UdpNm API consists of services, which are UDP specific and can be called whenever they are required; each service apart from UdpNm\_Init refers to one NM

dProduction errors shall not be returned by API functions; in case of a production error,

dWhen NM API service with an invalid network handle is called, the called function shall not be executed, but instead of that it shall report UDPNM\_E\_INVALID\_CHANNEL to the Default Error Tracer (if development error detection is enabled) otherwise it shall

**Note:** The network handle is invalid if it is different from allowed configured values.

dWhen a Null pointer has been passed to a UdpNm service, the called function shall not be executed and it shall return E\_NOT\_OK to the calling function if applicable. If development error detection is enabled (UdpNmDevErrorDetect is set to TRUE) the

dWhen UdpNm Callback Notifications with an invalid Pdu ID are called, the called function shall not be executed and E\_NOT\_OK shall be returned if possible. If Development Error Detection is enabled then additionally UdpNm shall report

54 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

corresponding error UDPNM\_E\_PARAM\_POINTER shall be reported to DET.c

<span id="page-53-3"></span>**[SWS\_UdpNm\_00244]**

<span id="page-53-1"></span>**[SWS\_UdpNm\_00190]**

<span id="page-53-2"></span>**[SWS\_UdpNm\_00192]**

<span id="page-53-5"></span>**[SWS\_UdpNm\_00492]**

<span id="page-53-4"></span>**[SWS\_UdpNm\_00463]**

return E\_NOT\_OK to the calling functionc

channel only.

<span id="page-54-3"></span>**[SWS\_UdpNm\_00314]**

tion of Basic Software Modules].

<span id="page-54-0"></span>**8.1 Imported types**

<span id="page-54-1"></span>**8.2 Type definitions**

<span id="page-54-2"></span>**8.2.1 UdpNm\_ConfigType**

sub containers.

ation time.c

boolean

uint8

uint16

uint32

Comtype

c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-10) [SRS\\_BSW\\_00337](#page-17-9)

The following types of Std\_Types.h are imported:

*Module Header File Imported Type*

Nm NmStack\_types.h Nm\_ModeType

Std Std\_Types.h Std\_ReturnType

dIf UdpNmComUserDataSupport is enabled and the UdpNm User Data length does not match with the length of the referenced I-PDU an error shall be reported at gener-

**Note:** NULL Pointer checking is specified within BSW General [\[3,](#page-11-5) General Specifica-

<span id="page-54-4"></span>**[SWS\_UdpNm\_91011] Definition of imported datatypes of module UdpNm** d

ComStack\_Types.h NetworkHandleType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

NmStack\_types.h Nm\_StateType

Std\_Types.h Std\_VersionInfoType

This type shall contain the parameters of the container UdpNm\_GlobalConfig and its

55 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

*Comment* This type shall contain the parameters of the container UdpNm\_Global

<span id="page-55-4"></span>Config and its sub containers.

<span id="page-55-6"></span>**[SWS\_UdpNm\_00308] Definition of datatype UdpNm\_ConfigType** d

<span id="page-55-5"></span>**[SWS\_UdpNm\_00304] Definition of datatype UdpNm\_PduPositionType** d

*Description* Used to define the position of the control bit vector within the NM PACKET.

<span id="page-55-3"></span>**[SWS\_UdpNm\_00208] Definition of API function UdpNm\_Init** d

*Parameters (in)* UdpNmConfigPtr Pointer to a selected configuration structure

[const UdpNm\\_ConfigType\\*](#page-55-4) UdpNmConfigPtr

5

56 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

UDPNM\_PDU\_BYTE\_0 0x00 Byte 0 is used UDPNM\_PDU\_BYTE\_1 0x01 Byte 1 is used

UDPNM\_PDU\_OFF 0xFF Node Identification is not used

implementation specific *Type* –

*Name* UdpNm\_ConfigType

<span id="page-55-0"></span>**8.2.2 UdpNm\_PduPositionType**

*Name* UdpNm\_PduPositionType

*Kind* Enumeration

*Available via* UdpNm.h

<span id="page-55-1"></span>**8.3 Function definitions**

*Service Name* UdpNm\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Syntax* void UdpNm\_Init (

)

<span id="page-55-2"></span>**8.3.1 UdpNm\_Init**

*Kind* Structure

*Available via* UdpNm.h

*Description* –

*Elements*

c

*Range*

c

E\_NOT\_OK: Passive startup of network management has failed

4

*Description* Initialize the complete UdpNm module, i.e. all channels which are activated at configuration

dIf an error has to be indicated to the DET the value 0x00 shall be used as the instance

<span id="page-56-2"></span>**[SWS\_UdpNm\_00211] Definition of API function UdpNm\_PassiveStartUp** d

*Description* Passive startup of the AUTOSAR UdpNm. It triggers the transition from Bus-Sleep Mode or

57 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

Prepare Bus Sleep Mode to the Network Mode in Repeat Message State.

NetworkHandleType nmChannelHandle

Configuration: Mandatory

Rationale: the value 0 x 00 is not error value but instance ID

*Syntax* Std\_ReturnType UdpNm\_PassiveStartUp (

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

*Parameters (in)* nmChannelHandle Identification of the NM-channel

Caveats: UdpNm is initialized correctly.

time are initialized. A UDP socket shall be set up with the TCP/IP stack. Caveats: This function has to be called after initialization of the TCP/IP stack.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* UdpNm.h

*Upstream requirements:* [RS\\_Nm\\_00137](#page-15-6)

<span id="page-56-0"></span>**8.3.2 UdpNm\_PassiveStartUp**

*Service ID [hex]* 0x0e

*Parameters (inout)* None *Parameters (out)* None

*Available via* UdpNm.h

c

*Sync/Async* Asynchronous

*Service Name* UdpNm\_PassiveStartUp

)

<span id="page-56-1"></span>**[SWS\_UdpNm\_00210]**

c

id.c

dIf UdpNm\_PassiveStartUp is called in the Network Mode, the UdpNm module shall

<span id="page-57-3"></span>**[SWS\_UdpNm\_00213] Definition of API function UdpNm\_NetworkRequest** d

*Description* Request the network, since ECU needs to communicate on the bus. Network state shall be

<span id="page-57-4"></span>**[SWS\_UdpNm\_00214] Definition of API function UdpNm\_NetworkRelease** d

5

58 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

NetworkHandleType nmChannelHandle

Configuration: Optional (Only available if UdpNmPassiveModeEnabled == false)

E\_NOT\_OK: Requesting of network has failed

NetworkHandleType nmChannelHandle

<span id="page-57-2"></span>**[SWS\_UdpNm\_00147]**

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

<span id="page-57-0"></span>**8.3.3 UdpNm\_NetworkRequest**

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* UdpNm.h

<span id="page-57-1"></span>**8.3.4 UdpNm\_NetworkRelease**

*Service ID [hex]* 0x03

*Sync/Async* Asynchronous

*Service Name* UdpNm\_NetworkRelease

)

c

*Sync/Async* Asynchronous

*Service Name* UdpNm\_NetworkRequest

)

not execute this service and shall return E\_NOT\_OK.c

*Syntax* Std\_ReturnType UdpNm\_NetworkRequest (

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

changed to 'requested'

*Syntax* Std\_ReturnType UdpNm\_NetworkRelease (

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Parameters (in)* nmChannelHandle Identification of the NM-channel

Caveats: UdpNm is initialized correctly.

E\_NOT\_OK: Disabling of NM PDU transmission ability has failed

E\_NOT\_OK: Releasing of network has failed

4

*Description* Release the network, since ECU doesn't have to communicate on the bus. Network state shall

<span id="page-58-1"></span>**[SWS\_UdpNm\_00215] Definition of API function UdpNm\_DisableCommunication**

Configuration: Optional (Only available if UdpNmPassiveModeEnabled == false)

*Parameters (inout)* None *Parameters (out)* None

*Available via* UdpNm.h

<span id="page-58-0"></span>**8.3.5 UdpNm\_DisableCommunication**

*Upstream requirements:* [RS\\_Nm\\_02512](#page-16-10)

*Service Name* UdpNm\_DisableCommunication

)

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

service

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None

*Available via* UdpNm.h

*Upstream requirements:* [RS\\_Nm\\_02512](#page-16-10)

<span id="page-58-2"></span>**[SWS\_UdpNm\_00307]**

E\_NOT\_OK.c

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType UdpNm\_DisableCommunication (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

Caveats: UdpNm is initialized correctly.

NetworkHandleType nmChannelHandle

*Description* Disable the NM PDU transmission ability due to a ISO14229 Communication Control (0x28)

dIf the module operates in passive mode (UdpNmPassiveModeEnabled) the service UdpNm\_DisableCommunication shall have no effects and shall directly return

59 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

Configuration: Optional (Only available if UdpNmComControlEnabled == true)

c

d

c

*Return value* Std\_ReturnType E\_OK: No error

be changed to 'released'.

Caveats: UdpNm is initialized correctly.

E\_NOT\_OK: Enabling of NM PDU transmission ability has failed

<span id="page-59-0"></span>**8.3.6 UdpNm\_EnableCommunication**

*Upstream requirements:* [RS\\_Nm\\_02512](#page-16-10)

*Service Name* UdpNm\_EnableCommunication

)

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None

*Available via* UdpNm.h

*Upstream requirements:* [RS\\_Nm\\_02512](#page-16-10)

*Upstream requirements:* [RS\\_Nm\\_02512](#page-16-10)

*Upstream requirements:* [RS\\_Nm\\_02512](#page-16-10)

<span id="page-59-1"></span>**[SWS\_UdpNm\_00176]**

<span id="page-59-2"></span>**[SWS\_UdpNm\_00177]**

<span id="page-59-4"></span>**[SWS\_UdpNm\_00305]**

mode is not Network Mode.c

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType UdpNm\_EnableCommunication (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

Caveats: UdpNm is initialized correctly.

transmission ability if the NM PDU transmission ability is disabled.c

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

service

NetworkHandleType nmChannelHandle

*Description* Enable the NM PDU transmission ability due to a ISO14229 Communication Control (0x28)

dThe optional service UdpNm\_EnableCommunication shall enable the NM PDU

dThe optional service UdpNm\_EnableCommunication shall return E\_NOT\_OK if the

dThe service UdpNm\_EnableCommunication shall return E\_NOT\_OK, if the current

60 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

NM PDU transmission ability is already enabled when the service is called.c

Configuration: Optional (Only available if UdpNmComControlEnabled == true).

d

c

<span id="page-59-3"></span>**[SWS\_UdpNm\_00216] Definition of API function UdpNm\_EnableCommunication**

dIf the module operates in passive mode (UdpNmPassiveModeEnabled is TRUE) the service UdpNm\_EnableCommunication shall have no effects and shall directly return

<span id="page-60-2"></span>**[SWS\_UdpNm\_00217] Definition of API function UdpNm\_SetUserData** d

NetworkHandleType nmChannelHandle,

*Description* Set user data for all NM messages transmitted on the bus after this function has returned

61 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

nmUserDataPtr Pointer where the user data for the next transmitted NM message

E\_NOT\_OK: Setting of user data has failed

Configuration: Optional (Only available if UdpNmUserDataEnabled==true and UdpNmPassive

shall be copied from.

const uint8\* nmUserDataPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

Caveats: UdpNm is initialized correctly.

<span id="page-60-1"></span>**[SWS\_UdpNm\_00306]**

E\_NOT\_OK.c

*Upstream requirements:* [RS\\_Nm\\_02512](#page-16-10)

<span id="page-60-0"></span>**8.3.7 UdpNm\_SetUserData**

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* UdpNm.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* UdpNm\_SetUserData

)

*Syntax* Std\_ReturnType UdpNm\_SetUserData (

*Return value* Std\_ReturnType E\_OK: No error

without error.

ModeEnabled==false).

<span id="page-61-0"></span>**8.3.8 UdpNm\_GetUserData**

*Service ID [hex]* 0x05

*Parameters (inout)* None

*Available via* UdpNm.h

<span id="page-61-1"></span>**8.3.9 UdpNm\_GetNodeIdentifier**

*Service Name* UdpNm\_GetNodeIdentifier

)

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType UdpNm\_GetNodeIdentifier (

uint8\* nmNodeIdPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Return value* Std\_ReturnType E\_OK: No error

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* UdpNm\_GetUserData

)

*Syntax* Std\_ReturnType UdpNm\_GetUserData (

*Return value* Std\_ReturnType E\_OK: No error

uint8\* nmUserDataPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Get user data from the most recently received NM message.

Caveats: UdpNm is initialized correctly.

<span id="page-61-2"></span>**[SWS\_UdpNm\_00218] Definition of API function UdpNm\_GetUserData** d

NetworkHandleType nmChannelHandle,

*Parameters (out)* nmUserDataPtr Pointer where user data out of the most recently received NM

<span id="page-61-3"></span>**[SWS\_UdpNm\_00219] Definition of API function UdpNm\_GetNodeIdentifier** d

*Parameters (out)* nmNodeIdPtr Pointer where the source node identifier from the most recently

handle. 5

62 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

received NM PDU shall be copied to.

E\_NOT\_OK: Getting of the node identifier out of the most recently received NM PDU has failed or is not configured for this network

NetworkHandleType nmChannelHandle,

message shall be copied to.

Configuration: Optional (Only available if UdpNmUserDataEnabled == true).

E\_NOT\_OK: Getting of user data has failed

4

dThe service call UdpNm\_GetNodeIdentifier shall provide the node identifier out of the most recently received Network Management PDU if UdpNmNodeIdEnabled is

<span id="page-62-3"></span>**[SWS\_UdpNm\_00220] Definition of API function UdpNm\_GetLocalNodeIdentifier**

*Parameters (out)* nmNodeIdPtr Pointer where node identifier of the local node shall be copied to.

dThe service call UdpNm\_GetLocalNodeIdentifier shall provide the node identi-

63 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

fier configured for the local host node if UdpNmNodeIdEnabled is set to TRUE.c

E\_NOT\_OK: Getting of the node identifier of the local node has

failed or is not configured for this network handle.

NetworkHandleType nmChannelHandle,

*Description* Get node identifier from the most recently received NM PDU.

*Available via* UdpNm.h

*Upstream requirements:* [RS\\_Nm\\_02508](#page-16-0)

<span id="page-62-0"></span>**8.3.10 UdpNm\_GetLocalNodeIdentifier**

*Service Name* UdpNm\_GetLocalNodeIdentifier

)

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Available via* UdpNm.h

*Upstream requirements:* [RS\\_Nm\\_02508](#page-16-0)

<span id="page-62-2"></span>**[SWS\_UdpNm\_00133]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType UdpNm\_GetLocalNodeIdentifier (

uint8\* nmNodeIdPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

Caveats: UdpNm is initialized correctly.

*Return value* Std\_ReturnType E\_OK: No error

*Description* Get node identifier configured for the local node.

<span id="page-62-1"></span>**[SWS\_UdpNm\_00132]**

set to TRUE.c

c

d

c

Caveats: UdpNm is initialized correctly.

E\_NOT\_OK: Setting of Repeat Message Request Bit has failed or

is not configured for this network handle.

<span id="page-63-0"></span>**8.3.11 UdpNm\_RepeatMessageRequest**

*Service Name* UdpNm\_RepeatMessageRequest

)

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* UdpNm.h

*Upstream requirements:* [RS\\_Nm\\_00137](#page-15-6)

the service and return E\_NOT\_OK.c

*Service Name* UdpNm\_GetPduData

)

*Syntax* Std\_ReturnType UdpNm\_GetPduData (

uint8\* nmPduDataPtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

<span id="page-63-1"></span>**8.3.12 UdpNm\_GetPduData**

*Service ID [hex]* 0x0a

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-63-2"></span>**[SWS\_UdpNm\_00137]**

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType UdpNm\_RepeatMessageRequest (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

has returned without error.

**quest** d

c

<span id="page-63-3"></span>**[SWS\_UdpNm\_00221] Definition of API function UdpNm\_RepeatMessageRe-**

*Description* Set Repeat Message Request Bit for all NM messages transmitted on the bus after this function

dIf the service UdpNm\_RepeatMessageRequest is called in Repeat Message State, Prepare Bus-Sleep Mode or Bus-Sleep Mode, the UdpNm module shall not execute

<span id="page-63-4"></span>**[SWS\_UdpNm\_00309] Definition of API function UdpNm\_GetPduData** d

NetworkHandleType nmChannelHandle,

5

64 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

NetworkHandleType nmChannelHandle

E\_NOT\_OK: Getting of NM PDU Data has failed or is not

configured for this network handle.

nmStatePtr Pointer where state of the network management shall be copied

E\_NOT\_OK: Getting of NM state has failed

nmModePtr Pointer where the mode of the network management shall be

4

dThe service call UdpNm\_GetPduData shall provide whole payload (Source Node ID, Control Bit Vector and User Data) of the most recently received Network Management PDU if UdpNmNodeDetectionEnabled or UdpNmUserDataEnabled or

*Parameters (out)* nmPduDataPtr Pointer where NM PDU shall be copied to.

*Description* Get the whole PDU data out of the most recently received NM message. Caveats: UdpNm is initialized correctly.

<span id="page-64-2"></span>**[SWS\_UdpNm\_00310] Definition of API function UdpNm\_GetState** d

Nm\_StateType\* nmStatePtr, Nm\_ModeType\* nmModePtr

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Returns the state and the mode of the network management. Caveats: UdpNm is initialized correctly.

Configuration: Mandatory

NetworkHandleType nmChannelHandle,

to.

copied to.

65 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

*Return value* Std\_ReturnType E\_OK: No error

*Upstream requirements:* [RS\\_Nm\\_02504,](#page-16-9) [RS\\_Nm\\_02508](#page-16-0)

*Syntax* Std\_ReturnType UdpNm\_GetState (

*Return value* Std\_ReturnType E\_OK: No error

)

UdpNmNodeIdEnabled is set to TRUE.c

*Available via* UdpNm.h

<span id="page-64-1"></span>**[SWS\_UdpNm\_00138]**

<span id="page-64-0"></span>**8.3.13 UdpNm\_GetState**

*Service ID [hex]* 0x0b

*Parameters (inout)* None

*Available via* UdpNm.h

*Parameters (out)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* UdpNm\_GetState

c

<span id="page-65-0"></span>**8.3.14 UdpNm\_GetVersionInfo**

*Service Name* UdpNm\_GetVersionInfo

*Service ID [hex]* 0x09

*Return value* None

<span id="page-65-2"></span>**[SWS\_UdpNm\_00318]**

c

**nization** d

*Available via* UdpNm.h

and return without any action.c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void UdpNm\_GetVersionInfo (

)

<span id="page-65-3"></span>**[SWS\_UdpNm\_00224] Definition of API function UdpNm\_GetVersionInfo** d

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

dIf DET is enabled for the UdpNm module, the function UdpNm\_GetVersionInfo shall raise UDPNM\_E\_PARAM\_POINTER, if the argument versioninfo is a NULL pointer

<span id="page-65-4"></span>**[SWS\_UdpNm\_00226] Definition of API function UdpNm\_RequestBusSynchro-**

5

66 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

E\_NOT\_OK: Requesting of bus synchronization has failed

Std\_VersionInfoType\* versioninfo

*Description* This service returns the version information of this module.

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-17-10) [SRS\\_BSW\\_00337](#page-17-9)

<span id="page-65-1"></span>**8.3.15 UdpNm\_RequestBusSynchronization**

*Service Name* UdpNm\_RequestBusSynchronization

)

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType UdpNm\_RequestBusSynchronization (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Return value* Std\_ReturnType E\_OK: No error

NetworkHandleType nmChannelHandle

4

dThe service call UdpNm\_RequestBusSynchronization shall trigger transmission of a single Network Management PDU if UdpNmPassiveModeEnabled (configuration

Rationale: This service is typically used for supporting the NM gateway extensions.

dIf UdpNm\_RequestBusSynchronization is called in Bus-Sleep Mode and Prepare Bus-Sleep Mode the UdpNm module shall not execute the service and shall return

<span id="page-66-3"></span>**[SWS\_UdpNm\_00227] Definition of API function UdpNm\_CheckRemoteSleepIn-**

Configuration: Optional (only available if UdpNmBusSynchronizationEnabled==true and Udp

Caveats: UdpNm is initialized correctly.

NmPassiveModeEnabled==false).

*Description* Request bus synchronization.

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

*Upstream requirements:* [RS\\_Nm\\_02516](#page-16-1)

<span id="page-66-0"></span>**8.3.16 UdpNm\_CheckRemoteSleepIndication**

*Service Name* UdpNm\_CheckRemoteSleepIndication

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

)

*Service ID [hex]* 0x11

*Parameters (inout)* None

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType UdpNm\_CheckRemoteSleepIndication (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

NetworkHandleType nmChannelHandle, boolean\* NmRemoteSleepIndPtr

*Parameters (out)* NmRemoteSleepIndPtr Pointer where check result of remote sleep indication shall be copied to.

5

67 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

E\_NOT\_OK: Checking of remote sleep indication bits has failed

*Available via* UdpNm.h

<span id="page-66-1"></span>**[SWS\_UdpNm\_00130]**

parameter) is FALSE.c

<span id="page-66-2"></span>**[SWS\_UdpNm\_00187]**

E\_NOT\_OK.c

**dication** d

c

4

dThe service call UdpNm\_CheckRemoteSleepIndication shall provide the information about current status of Remote Sleep Indication (i.e. already detected or not).c

<span id="page-67-2"></span>**[SWS\_UdpNm\_00324] Definition of API function UdpNm\_SetSleepReadyBit** d

nmSleepReadyBit Value written to ReadySleep Bit in CBV

68 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

E\_NOT\_OK: Writing of remote sleep indication bit has failed

NetworkHandleType nmChannelHandle,

Configuration: Optional (only available if UdpNmRemoteSleepIndEnabled == true)

*Description* Check if remote sleep indication takes place or not.

*Available via* UdpNm.h

*Upstream requirements:* [RS\\_Nm\\_00052](#page-15-7)

<span id="page-67-0"></span>**8.3.17 UdpNm\_SetSleepReadyBit**

*Service Name* UdpNm\_SetSleepReadyBit

)

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None

*Available via* UdpNm.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType UdpNm\_SetSleepReadyBit (

boolean nmSleepReadyBit

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Set the NM Coordinator Sleep Ready bit in the Control Bit Vector

*Return value* Std\_ReturnType E\_OK: No error

<span id="page-67-1"></span>**[SWS\_UdpNm\_00153]**

c

Caveats: UdpNm is initialized correctly.

<span id="page-68-0"></span>**8.3.18 UdpNm\_Transmit**

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* UdpNm.h

<span id="page-68-2"></span>**[SWS\_UdpNm\_00315]**

*Status:* DRAFT

*Service ID [hex]* 0x4a

*Parameters (inout)* None

*Sync/Async* Asynchronous

c

d

*Sync/Async* Synchronous

*Service Name* UdpNm\_Transmit

*Syntax* Std\_ReturnType UdpNm\_Transmit (

)

*Description* Requests transmission of a PDU.

*Upstream requirements:* [RS\\_Nm\\_02503](#page-16-4)

<span id="page-68-1"></span>**8.3.19 UdpNm\_PnLearningRequest**

*Service Name* UdpNm\_PnLearningRequest (draft)

)

*Syntax* Std\_ReturnType UdpNm\_PnLearningRequest (

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Reentrancy* Reentrant (but not for the same NM-channel)

mentation shall provide an API UdpNm\_Transmit.c

PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

<span id="page-68-3"></span>**[SWS\_UdpNm\_00313] Definition of API function UdpNm\_Transmit** d

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

dIf UdpNmComUserDataSupport or UdpNmPnEnabled is enabled the UdpNm imple-

<span id="page-68-4"></span>**[SWS\_UdpNm\_91004] Definition of API function UdpNm\_PnLearningRequest**

5

69 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

NetworkHandleType nmChannelHandle

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

E\_NOT\_OK: PN Learning Requesthas failed or is not configured

4

dIf the function UdpNm\_PnLearningRequest is called in "Prepare Bus-Sleep Mode" or "Bus Sleep Mode" no functionality shall be executed and E\_NOT\_OK shall be re-

dThe function UdpNm\_PnLearningRequest shall only be available if

<span id="page-69-3"></span>**[SWS\_UdpNm\_91009] Definition of API function UdpNm\_ActivateTxPnShutdown**

UdpNmDynamicPncToChannelMappingSupport is set to TRUE.c

*Syntax* Std\_ReturnType UdpNm\_ActivateTxPnShutdownMsg (

NetworkHandleType nmChannelHandle

*Reentrancy* Reentrant for different nmChannelHandle. Non reentrant for the same nmChannelHandle. *Parameters (in)* nmChannelHandle Identifier of the NM-Channel where the PNC shutdown process is started.

5

70 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

*Description* Set Repeat Message Request Bit and Partial Network Learning Bit for NM messages

for this network handle.

transmitted next on the bus. This will force all nodes on the bus to enter the PNC Learning Phase. This is needed for the optional Dynamic PNC-to-channel-mapping feature.

*Parameters (out)* None

*Available via* UdpNm.h

*Upstream requirements:* [RS\\_Nm\\_00137](#page-15-6)

*Upstream requirements:* [RS\\_Nm\\_00150](#page-15-1)

*Upstream requirements:* [RS\\_Nm\\_02572](#page-17-4)

<span id="page-69-0"></span>**8.3.20 UdpNm\_ActivateTxPnShutdownMsg**

*Service Name* UdpNm\_ActivateTxPnShutdownMsg

)

*Service ID [hex]* 0xf4

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

<span id="page-69-1"></span>**[SWS\_UdpNm\_00471]**

<span id="page-69-2"></span>**[SWS\_UdpNm\_00509]**

c

turned.c

**Msg**

d

*Return value* Std\_ReturnType E\_OK: No error

**Tags:** atp.Status=draft

E\_NOT\_OK: Request has not been accepted.

This results in transmission of a NM-PDU with PNSR bit set to 1 (PN shutdown message).

4

*Description* NM indicate to activate the transmission of PN shutdown messages on the given NM-Channel.

dIf UdpNmSynchronizedPncShutdownEnabled is set to TRUE the UdpNm imple-

dIf UdpNmSynchronizedPncShutdownEnabled is set to TRUE and UdpNm\_ActivateTxPnShutdownMsg is called with a valid NM-Channel ( nmChannelHandle), then the UdpNm module shall consider the PN shutdown message transmission as active on the given NM-channel, set PNSR bit in the CBV to

<span id="page-70-3"></span>**[SWS\_UdpNm\_91010] Definition of API function UdpNm\_DeactivateTxPnShut-**

mentation shall provide the API UdpNm\_ActivateTxPnShutdownMsg.c

*Return value* Std\_ReturnType E\_OK:Request has been accepted.

*Available via* UdpNm.h

*Upstream requirements:* [RS\\_Nm\\_02572](#page-17-4)

*Upstream requirements:* [RS\\_Nm\\_02572](#page-17-4)

*Upstream requirements:* [RS\\_Nm\\_02572](#page-17-4)

<span id="page-70-0"></span>**8.3.21 UdpNm\_DeactivateTxPnShutdownMsg**

*Service Name* UdpNm\_DeactivateTxPnShutdownMsg

)

*Syntax* Std\_ReturnType UdpNm\_DeactivateTxPnShutdownMsg (

*Return value* Std\_ReturnType E\_OK:Request has been accepted.

NetworkHandleType nmChannelHandle

*Reentrancy* Reentrant for different nmChannelHandle. Non reentrant for the same nmChannelHandle. *Parameters (in)* nmChannelHandle Identifier of the NM-Channel where the PNC shutdown process is stopped.

5

71 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

E\_NOT\_OK: Request has not been accepted.

<span id="page-70-1"></span>**[SWS\_UdpNm\_00505]**

<span id="page-70-2"></span>**[SWS\_UdpNm\_00506]**

1 and return with E\_OK.c

*Service ID [hex]* 0xf5

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

**downMsg**

d

c

4 *Description* NM indicate to deactive the transmission of PN shutdown messages on the given NM-Channel. This result in transmission of a usual NM-PDUs with PNSR bit set to 0.

dIf UdpNmSynchronizedPncShutdownEnabled is set to TRUE the UdpNm imple-

dIf UdpNmSynchronizedPncShutdownEnabled is set to TRUE and UdpNm\_DeactivateTxPnShutdownMsg is called with a valid NM-Channel ( nmChannelHandle), then the UdpNm module shall consider the PN shutdown message transmission as inactive on the given NM-channel, set PNSR bit in the CBV to

<span id="page-71-1"></span>**[SWS\_UdpNm\_91008] Definition of callback function UdpNm\_RepeatMessage**

NetworkHandleType nmNetworkHandle

*Description* Service to indicate that an NM message with set Repeat Message Re- quest Bit has been

received. This is needed for node detection and PNC dynamic learning.

72 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

mentation shall provide the API UdpNm\_DeactivateTxPnShutdownMsg.c

*Available via* UdpNm.h

*Upstream requirements:* [RS\\_Nm\\_02572](#page-17-4)

*Upstream requirements:* [RS\\_Nm\\_02572](#page-17-4)

<span id="page-71-0"></span>**8.3.22 UdpNm\_RepeatMessageIndication**

*Service Name* UdpNm\_RepeatMessageIndication

)

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-17-12) [RS\\_Nm\\_00153](#page-16-2)

*Syntax* void UdpNm\_RepeatMessageIndication (

*Parameters (in)* nmNetworkHandle Identification of the NM-channel

<span id="page-71-2"></span>**[SWS\_UdpNm\_00507]**

<span id="page-71-3"></span>**[SWS\_UdpNm\_00508]**

0 and return with E\_OK.c

*Service ID [hex]* 0x1a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

**Indication**

*Available via*

c

d

c

<span id="page-72-0"></span>**8.4 Callback notifications**

**mation** d

c

<span id="page-72-1"></span>**8.4.1 UdpNm\_SoAdIfTxConfirmation**

*Service Name* UdpNm\_SoAdIfTxConfirmation

)

and is implemented by the UdpNm module.

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* UdpNm.h

<span id="page-72-2"></span>**[SWS\_UdpNm\_00316]**

by SoAdc

*Sync/Async* Synchronous

*Syntax* void UdpNm\_SoAdIfTxConfirmation (

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

<span id="page-72-3"></span>**[SWS\_UdpNm\_00228] Definition of callback function UdpNm\_SoAdIfTxConfir-**

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

**Note:** The callback function UdpNm\_SoAdIfTxConfirmation is called by the SoAd

**Note:** The callback function UdpNm\_SoAdIfTxConfirmation is either called on interrupt level (interrupt mode) or on task level (Polling Mode) with respect to the context.

The value passed to UdpNm via the API parameter TxPduId shall refer to the NM channel handle, i.e. a mapping from PduId to NM channel handle is not necessary.

dIf UdpNmComUserDataSupport is enabled the UdpNm shall call PduR\_UdpNmTxConfirmation within the message transmission confirmation function UdpNm\_SoAdIfTxConfirmation called by the SoAd and with result passed

73 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-73-2"></span>**[SWS\_UdpNm\_00231] Definition of callback function UdpNm\_SoAdIfRxIndica-**

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

<span id="page-73-0"></span>**8.4.2 UdpNm\_SoAdIfRxIndication**

*Service Name* UdpNm\_SoAdIfRxIndication

)

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* UdpNm.h

<span id="page-73-1"></span>**8.4.3 UdpNm\_SoAdIfTriggerTransmit**

*Service Name* UdpNm\_SoAdIfTriggerTransmit

)

*Service ID [hex]* 0x41

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType UdpNm\_SoAdIfTriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Sync/Async* Synchronous

*Syntax* void UdpNm\_SoAdIfRxIndication (

PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

The callback function UdpNm\_SoAdIfRxIndication called by the SoAd and implemented by the UdpNm module. It is called in case of a receive indication event of the

The value passed to UdpNm via the API parameter udpNmRxPduId shall refer to the UdpNm channel handle, i.e. a mapping from PduId to UdpNm channel handle is not

<span id="page-73-3"></span>**[SWS\_UdpNm\_91001] Definition of callback function UdpNm\_SoAdIfTrigger**

5

74 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**tion** d

c

SoAd.

necessary.

**Transmit** d

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

4

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

**Note:** The PNC bit vector is not updated within the call of UdpNm\_TriggerTransmit but upfront of each NM message transmission request (see [\[SWS\\_UdpNm\\_00503\]](#page-44-0)). This ensure a common handling independent of the SoAdTxPduTriggerTransmit

dIf UdpNm\_SoAdIfTriggerTransmit is called and UdpNmComUserDataSupport is enabled, UdpNm shall collect the NM User Data from the referenced NM I-PDU by calling PduR\_UdpNmTriggerTransmit and copy the data to the user data range of

dThe function UdpNm\_SoAdIfTriggerTransmit shall copy the NM PDU data of the

**Note:** The function UdpNm\_SoAdIfTriggerTransmit might be called by the SoAd

75 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (out)* None

*Available via* UdpNm.h

setting (TRUE or FALSE).

<span id="page-74-1"></span>**[SWS\_UdpNm\_00495]**

<span id="page-74-0"></span>**[SWS\_UdpNm\_00378]**

in an interrupt context.

the NM-PDU.c

*Upstream requirements:* [RS\\_Nm\\_02503](#page-16-4)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-15-3)

according NM PDU requested by TxPduId.c

c

been configured then this callout shall be called.

in the Bus-Sleep Mode, what indicates that some nodes in the network have already entered the

entered Bus-Sleep Mode.

entered Network Mode.

entered Prepare Bus-Sleep Mode.

Network Mode.

<span id="page-75-0"></span>**8.5 Scheduled functions**

**tion<Instance\_Id>** d

*Service ID [hex]* 0x13

c

*Available via* SchM\_UdpNm.h

<span id="page-75-2"></span>**8.6 Expected interfaces**

<span id="page-75-3"></span>**8.6.1 Mandatory interfaces**

the module.

**UdpNm** d

<span id="page-75-1"></span>**8.5.1 UdpNm\_MainFunction\_<Instance Id>**

*Service Name* UdpNm\_MainFunction<Instance\_Id>

void )

*Syntax* void UdpNm\_MainFunction<Instance\_Id> (

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

<span id="page-75-4"></span>**[SWS\_UdpNm\_00234] Definition of scheduled function UdpNm\_MainFunc-**

*Description* Main function of the UdpNm which processes the algorithm describes in that document. E.g.:

This section defines all interfaces, which are required to fulfill the core functionality of

<span id="page-75-5"></span>**[SWS\_UdpNm\_91007] Definition of mandatory interfaces required by module**

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

Nm\_BusSleepMode Nm.h Notification that the network management has

Nm\_NetworkMode Nm.h Notification that the network management has

Nm\_PrepareBusSleepMode Nm.h Notification that the network management has

5

76 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

Nm\_NetworkStartIndication Nm.h Notification that a NM-message has been received

MainFunction\_1() represents the UdpNm instance for the UDP channel 1

UdpNm\_MainFunction\_0() represents the UdpNm instance for the UDP channel 0 UdpNm\_

reception of a CWU request.

to 0.

Nm.h Notification that the network management has

given NM-Channel.

within the Nm message.

topology.

Sleep Ready bit in the Control Bit Vector is set back

received a PN shutdown message on a particular NM-channel. This is used to grant a nearly synchronized PNC shutdown across the entire PN

has received a NM message on a particular NM-channel that contain a PNC bit vector. This is used to aggregate the external PNC requests. The function evaluate if a relevant PNC request (PNC bit set to '1') is available in the given PNC bit vector. If a relevant PNC request is available (PNC bit passes the PNC bit vector filter), then the RelevantPnc RequestDetectedPtr refers to a boolean with value set to TRUE. Otherwise refer to booelan with value set to FALSE. RelevantPncRequestDetectedPtr is evaluated by the callee <Bus>Nm module to qualify the further processing of the received NM-PDU.

the transmission for the given PNC bit vector on the

aggregated internal PNC requests for transmission

detected that not all other nodes on the network are

longer ready to enter Bus-Sleep Mode.

Ready bit in the Control Bit Vector is set

4

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-76-1"></span>**[SWS\_UdpNm\_91006] Definition of optional interfaces requested by module Udp**

Nm\_CarWakeUpIndication Nm.h This function is called by a <Bus>Nm to indicate

Nm\_CoordReadyToSleepCancellation Nm.h Cancels an indication, when the NM Coordinator

Nm\_CoordReadyToSleepIndication Nm.h Sets an indication, when the NM Coordinator Sleep

Nm\_PduRxIndication Nm.h Notification that a NM message has been received. Nm\_PncBitVectorRxIndication Nm.h Indication that a bus specific network management

Nm\_PncBitVectorTxConfirmation Nm.h Function called by <Bus>Nms to confirm the state of

Nm\_PncBitVectorTxIndication Nm.h Function called by <Bus>Nms to request the

Nm\_RemoteSleepCancellation Nm.h Notification that the network management has

5

77 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

*API Function Header File Description*

c

<span id="page-76-0"></span>**8.6.2 Optional interfaces**

Nm\_ForwardSynchronizedPnc

of the module.

**Nm** d

Shutdown

SoAd\_IfTransmit SoAd.h Requests transmission of a PDU.

detected that all other nodes on the network are

Repeat Message Re- quest Bit has been received. This is needed for node detection and the Dynamic

module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->Sdu Length. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->Sdu Length. If not, it returns E\_NOT\_OK without

confirms the transmission of a PDU, or the failure to

ready to enter Bus-Sleep Mode.

PNC-to-channel-mapping feature.

communication interface module.

<Bus>Nm has changed.

message failed.

changing PduInfoPtr.

transmit a PDU.

4

Nm\_RemoteSleepIndication Nm.h Notification that the network management has

Nm\_RepeatMessageIndication Nm.h Service to indicate that an NM message with set

Nm\_TxTimeoutException Nm.h Service to indicate that an attempt to send an NM

PduR\_UdpNmRxIndication PduR\_UdpNm.h Indication of a received PDU from a lower layer

PduR\_UdpNmTriggerTransmit PduR\_UdpNm.h Within this API, the upper layer module (called

PduR\_UdpNmTxConfirmation PduR\_UdpNm.h The lower layer communication interface module

The following figure shows an UML state diagram with respect to the API specification. Mode change related transitions are denoted in green, error handling related transitions

78 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

Nm\_StateChangeNotification Nm.h Notification that the state of the lower layer

*API Function Header File Description*

c

Not applicable

Not applicable

<span id="page-77-0"></span>**8.6.3 Configurable interfaces**

<span id="page-77-1"></span>**8.7 Service Interfaces**

<span id="page-77-2"></span>**8.8 UML State chart diagram**

in red and optional node detection related transitions in blue.

UdpNm\_PassiveStartUp();

UdpNm\_SoAdRxIndication();

UdpNm\_NetworkRequest();

UdpNm\_NetworkRequest();

/Start Repeat Message Timer

Repeat Message Bit Received, UdpNm\_RepeatMessageRequest(); /Start Repeat Message Timer;

[UdpNmPnHandleMultipleNetworkRequests == TRUE]

Network Mode

/Start NM-Timeout Timer; Start Repeat Message Timer; Nm\_NetworkMode();

Network Mode

UdpNm\_NetworkRequest();

Wait Bus Sleep Timer has expired /Nm\_BusSleepMode()

Repeat Message State

Repeat Message Timer has expired

Normal Operation State Ready Sleep State

**Figure 8.1: State chart diagram.**

79 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

[UdpNmPnHandleMultipleNetworkRequests

UdpNm\_NetworkRelease();

UdpNm\_NetworkRequest();

== FALSE]

[Network Requested]

Repeat Message

[Network Released]

Bus-Sleep Mode

UdpNm\_SoAdTxConfirmation(); /Start NM-Timeout Timer;

UdpNm\_PassiveStartUp();

PowerOff

Repeat Message Bit Received, UdpNm\_RepeatMessageRequest(); /Start Repeat Message Timer;

NM-Timeout Timer has expired /Start NM-Timeout Timer;

UdpNm\_SoAdRxIndication(); /Start NM-Timeout Timer;

UpdNm\_SoAdRxIndication(); /Nm\_NetworkStartIndication();

UdpNm\_Init() /Initialization of UdpNm

NM-Timeout Timer has expired /Start NM-Timeout Timer;

PowerOff PowerOff

AUTOSAR CP R24-11

NM-Timeout Timer has expired /Start Wait Bus-Sleep Timer; Nm\_PrepareBusSleepMode();

Prepare Bus-Sleep Mode

Message Timeout Timer

<span id="page-79-0"></span>**9 Sequence diagrams and Transition Tables**

TimerExpired()

StartTimer(UdpNmMsgCycleTime)

«module» UdpNm: UdpNm Message Cycle Timer

StartTimer(UdpNmTimeoutTime)

**Figure 9.1: Sequence diagram - PDU transmission.**

80 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

*Call direction Action/Decision Description*

SoAd->UdpNm UdpNm\_SoAdIfRxIndication()

UdpNm\_SoAdIfTxConfirmation(PduIdType, Std\_ReturnType)

UdpNm\_SoAdIfTxConfirmation()

SoAdIf\_Transmit()

SoAd\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

<span id="page-79-1"></span>**9.1 UdpNmTransmission**

loop repeated for every transmission

«module» Nm: Nm

<span id="page-79-2"></span>**9.2 UdpNm Reception**

AUTOSAR CP R24-11

«module» SoAd: SoAd

«Module» :SoAd

Message Timeout Timer

Message Cycle Timer

StartTimer(UdpNmTimeoutTime)

UdpNm\_SoAdIfRxIndication() UdpNm\_SoAdIfRxIndication(PduIdType, PduInfoType\*)

**Figure 9.2: Sequence diagram - PDU reception.**

81 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

«Module» :UdpNm

loop repeated for every transmission

<span id="page-81-0"></span>**10 Configuration specification**

<span id="page-81-1"></span>**10.1 How to read this chapter**

instances of the UdpNm.

<span id="page-81-5"></span>**[SWS\_UdpNm\_00026]**

<span id="page-81-3"></span>**[SWS\_UdpNm\_00202]**

<span id="page-81-4"></span>**[SWS\_UdpNm\_00203]**

*Upstream requirements:* [SRS\\_BSW\\_00405](#page-17-13)

*Upstream requirements:* [RS\\_Nm\\_00045](#page-15-8)

*Upstream requirements:* [RS\\_Nm\\_00045](#page-15-8)

be configurable for each NM-cluster separately.c

ness.

UdpNm.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-81-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter [10.1](#page-81-1) in the specification document to ensure comprehensive-

Chapter [10.2](#page-81-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3\]](#page-11-5).

The configuration parameters as defined in this chapter are used to create a data model for an AUTOSAR tool chain. The realization in the code is implementation specific.

The configuration parameters as defined in this chapter are used to create a data model for an AUTOSAR tool chain. The realization in the code is implementation specific.

The configuration parameters are divided into parameters used to enable features, parameters affecting all instances of the UdpNm and parameters affecting the respective

dThe container UdpNm\_ChannelConfig specifies configuration parameter that shall

dRuntime configurable parameters listed in container UdpNm\_ChannelConfig shall

82 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

dAll configuration items shall be located outside the kernel of the module.c

be located in a data structure of type UdpNm\_ConfigType.c

Chapter [10.3](#page-113-0) specifies published information of the module UdpNm.

<span id="page-81-2"></span>**10.2 Containers and configuration parameters**

<span id="page-82-3"></span>UDP NM. The parameters and the parameters of the sub containers shall be mapped to the C data type UdpNm\_Config Type (for parameters where it is possible) which is passed to the

<span id="page-82-0"></span>**10.2.1 UdpNm**

**Included Containers**

c

**Config** d

**Module Name** UdpNm

**Post-Build Variant Support** true

<span id="page-82-1"></span>**10.2.2 UdpNmGlobalConfig**

**Parent Container** [UdpNm](#page-82-3)

**Configuration Parameters**

**Included Parameters**

**Container Name** UdpNmGlobalConfig

**[ECUC\_UdpNm\_00088] Definition of EcucModuleDef UdpNm** d

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-PRE-COMPILE

[UdpNmGlobalConfig](#page-82-2) 1 This container contains all global configuration parameters of

**[ECUC\_UdpNm\_00001] Definition of EcucParamConfContainerDef UdpNmGlobal**

**Description** This container contains all global configuration parameters of UDP NM. The

[UdpNmBusSynchronizationEnabled](#page-83-0) 1 [\[ECUC\\_UdpNm\\_00006\]](#page-83-1) [UdpNmComControlEnabled](#page-83-2) 1 [\[ECUC\\_UdpNm\\_00013\]](#page-83-3) [UdpNmComUserDataSupport](#page-84-0) 1 [\[ECUC\\_UdpNm\\_00055\]](#page-84-1) [UdpNmCoordinatorSyncSupport](#page-84-2) 1 [\[ECUC\\_UdpNm\\_00059\]](#page-84-3) [UdpNmDevErrorDetect](#page-85-0) 1 [\[ECUC\\_UdpNm\\_00002\]](#page-85-1) [UdpNmDynamicPncToChannelMappingSupport](#page-85-2) 1 [\[ECUC\\_UdpNm\\_00094\]](#page-85-3) [UdpNmImmediateRestartEnabled](#page-86-1) 1 [\[ECUC\\_UdpNm\\_00009\]](#page-86-2) [UdpNmNumberOfChannels](#page-86-3) 1 [\[ECUC\\_UdpNm\\_00014\]](#page-86-4) [UdpNmPassiveModeEnabled](#page-86-5) 1 [\[ECUC\\_UdpNm\\_00010\]](#page-86-0) [UdpNmPduRxIndicationEnabled](#page-87-0) 1 [\[ECUC\\_UdpNm\\_00011\]](#page-87-1)

5

83 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

UdpNm\_Init function.

**Parameter Name Multiplicity ECUC ID**

UdpNm\_Init function.

<span id="page-82-2"></span>parameters and the parameters of the sub containers shall be mapped to the C data type UdpNm\_ConfigType (for parameters where it is possible) which is passed to the

**Description** Configuration of the UdpNm module.

**Container Name Multiplicity Scope / Dependency**

4

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** UdpNmBusSynchronizationEnabled

**Description** Pre-processor switch for enabling bus synchronization support.

SynchronizationEnabled.

**Parent Container** [UdpNmGlobalConfig](#page-82-2)

**Type** EcucBooleanParamDef

**Parameter Name** UdpNmComControlEnabled **Parent Container** [UdpNmGlobalConfig](#page-82-2)

**Type** EcucBooleanParamDef

[UdpNmRemoteSleepIndEnabled](#page-87-2) 1 [\[ECUC\\_UdpNm\\_00005\]](#page-87-3) [UdpNmStateChangeIndEnabled](#page-88-0) 1 [\[ECUC\\_UdpNm\\_00012\]](#page-88-1) [UdpNmUserDataEnabled](#page-88-2) 1 [\[ECUC\\_UdpNm\\_00004\]](#page-88-3) [UdpNmVersionInfoApi](#page-88-4) 1 [\[ECUC\\_UdpNm\\_00003\]](#page-88-5)

[UdpNmChannelConfig](#page-90-1) 1..\* This container contains the channel-specific configuration

<span id="page-83-1"></span>**[ECUC\_UdpNm\_00006] Definition of EcucBooleanParamDef UdpNmBusSyn-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Pre-processor switch for enabling the Communication Control support.

**Link time** –

<span id="page-83-2"></span>5

84 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-83-3"></span>**[ECUC\_UdpNm\_00013] Definition of EcucBooleanParamDef UdpNmComControl**

<span id="page-83-0"></span>parameters of the UdpNm.

This feature is required for gateway nodes only. It must not be defined if UdpNm PassiveModeEnabled==true. This parameter shall be derived from NmBus

**Included Parameters**

**Included Containers**

**chronizationEnabled** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Enabled** d

4

<span id="page-84-0"></span>Equal(NmComControlEnabled) else Equal(False)

<span id="page-84-1"></span>**[ECUC\_UdpNm\_00055] Definition of EcucBooleanParamDef UdpNmComUser**

**Pre-compile time** X All Variants

<span id="page-84-2"></span>data, then UdpNmComUserDataSupport shall be set to False .

<span id="page-84-3"></span>**[ECUC\_UdpNm\_00059] Definition of EcucBooleanParamDef UdpNmCoordinator**

**Pre-compile time** X All Variants

dependency: UdpNmCoordinatorSyncSupport has to be set to FALSE if UdpNm

**Link time** –

**Post-build time** –

PassiveModeEnabled is set to TRUE.

85 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Link time** –

**Post-build time** –

dependency: calculationFormula = If (UdpNmPassiveModeEnabled == False) then

dependency: If UdpNmPassiveModeEnabled == True OR if all bytes of the NM PDU are used for NM System Bytes and for the PNC bit vector and no space is left for user

**Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** UdpNmComUserDataSupport

**Description** Enable/disable the user data support.

**Parameter Name** UdpNmCoordinatorSyncSupport

**Description** Enables/disables the coordinator synchronization support.

**Parent Container** [UdpNmGlobalConfig](#page-82-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parent Container** [UdpNmGlobalConfig](#page-82-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**SyncSupport** d

c

c

c

**DataSupport** d

<span id="page-85-1"></span>**[ECUC\_UdpNm\_00002] Definition of EcucBooleanParamDef UdpNmDevErrorDe-**

<span id="page-85-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Parameter Name** UdpNmDynamicPncToChannelMappingSupport

<span id="page-85-3"></span>**[ECUC\_UdpNm\_00094] Definition of EcucBooleanParamDef UdpNmDynamicPnc**

**Description** Precompile time switch to enable the dynamic PNC-to-channel-mapping handling.

PNC-to-channel-mapping is enabled

**Link time** –

**Post-build time** –

86 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Tags:** atp.Status=draft

Enabled == FALSE

<span id="page-85-2"></span>False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic

**Pre-compile time** X All Variants

dependency: UdpNmDynamicPncToChannelMappingSupport == TRUE only allowed if UdpNmPnEnabled == true for at least one UdpNm Channel and UdpNmPassiveMode

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**tect** d

c

d

c

**Parameter Name** UdpNmDevErrorDetect **Parent Container** [UdpNmGlobalConfig](#page-82-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [UdpNmGlobalConfig](#page-82-2)

**Type** EcucBooleanParamDef

**ToChannelMappingSupport**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

*Status:* DRAFT

<span id="page-86-2"></span>**[ECUC\_UdpNm\_00009] Definition of EcucBooleanParamDef UdpNmImmediate**

**Description** Pre-processor switch for enabling the immediate transmission of a NM PACKET upon bus-communication request in Prepare-Bus-Sleep mode. Must not be defined if UdpNmPassiveModeEnabled== true.

**Link time** –

<span id="page-86-3"></span>**Post-build time** –

<span id="page-86-4"></span>**[ECUC\_UdpNm\_00014] Definition of EcucIntegerParamDef UdpNmNumberOf**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Pre-processor switch for enabling support of the Passive Mode.

<span id="page-86-0"></span>**[ECUC\_UdpNm\_00010] Definition of EcucBooleanParamDef UdpNmPassive**

<span id="page-86-5"></span>5

87 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-86-1"></span>**Pre-compile time** X All Variants

**RestartEnabled** d

**Parameter Name** UdpNmImmediateRestartEnabled

**Parent Container** [UdpNmGlobalConfig](#page-82-2)

**Type** EcucBooleanParamDef

**Parameter Name** UdpNmNumberOfChannels **Parent Container** [UdpNmGlobalConfig](#page-82-2)

**Type** EcucIntegerParamDef

**Description** Number of NM channels allowed within one ECU.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**ModeEnabled** d

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** UdpNmPassiveModeEnabled

**Parent Container** [UdpNmGlobalConfig](#page-82-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Channels** d

4

<span id="page-87-1"></span>**[ECUC\_UdpNm\_00011] Definition of EcucBooleanParamDef UdpNmPduRxIndi-**

<span id="page-87-0"></span>This parameter shall be derived from NmPduRxIndicationEnabled.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Pre-processor switch for enabling remote sleep indication support.

IndEnabled.

<span id="page-87-3"></span>**[ECUC\_UdpNm\_00005] Definition of EcucBooleanParamDef UdpNmRemote**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

88 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-87-2"></span>This feature is required for gateway nodes only. It must not be defined if UdpNm PassiveModeEnabled==true. This parameter shall be derived from NmRemoteSleep

**Link time** –

**Post-build time** –

**Value Configuration Class**

**cationEnabled** d

c

c

c

**Scope / Dependency** scope: local

**Parameter Name** UdpNmPduRxIndicationEnabled

**Parameter Name** UdpNmRemoteSleepIndEnabled

**Parent Container** [UdpNmGlobalConfig](#page-82-2)

**Type** EcucBooleanParamDef

**Description** Pre-processor switch for enabling the PDU Rx Indication.

**Parent Container** [UdpNmGlobalConfig](#page-82-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**SleepIndEnabled** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Pre-compile time** X All Variants

<span id="page-88-1"></span>**[ECUC\_UdpNm\_00012] Definition of EcucBooleanParamDef UdpNmStateChange**

<span id="page-88-0"></span>parameter shall be derived from NmStateChangeIndEnabled.

**Pre-compile time** X All Variants

**Description** Pre-processor switch for enabling the UDP NM state change notification. This

**Link time** –

**Post-build time** –

<span id="page-88-3"></span>**[ECUC\_UdpNm\_00004] Definition of EcucBooleanParamDef UdpNmUserDataEn-**

<span id="page-88-2"></span>This parameter shall be derived from NmUserDataEnabled.

**Pre-compile time** X All Variants

dependency: UdpNmUserDataEnabled shall be set to FALSE, if all bytes of the NM PDU are used for NM System Bytes and for the PNC bit vector and no space is left for user data. Otherwise the parameter shall be set according the following formular:

**Link time** –

**Post-build time** –

calculationFormula =Equal(NmUserDataEnabled).

<span id="page-88-5"></span>**[ECUC\_UdpNm\_00003] Definition of EcucBooleanParamDef UdpNmVersionInfo**

<span id="page-88-4"></span>5

89 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Description** Pre-processor switch for enabling version info API support.

**IndEnabled** d

**Parameter Name** UdpNmStateChangeIndEnabled

**Parent Container** [UdpNmGlobalConfig](#page-82-2)

**Type** EcucBooleanParamDef

**Parameter Name** UdpNmUserDataEnabled **Parent Container** [UdpNmGlobalConfig](#page-82-2)

**Type** EcucBooleanParamDef

**Parameter Name** UdpNmVersionInfoApi **Parent Container** [UdpNmGlobalConfig](#page-82-2)

**Multiplicity** 1

**Description** Pre-processor switch for enabling user data support.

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

**Api** d

**abled** d

UdpNmVersionInfoApi: EcucBooleanParamDef defaultValue = false

UdpNmRemoteSleepIndEnabled: EcucBooleanParamDef

UdpNmImmediateRestartEnabled: EcucBooleanParamDef

UdpNmPduRxIndicationEnabled: EcucBooleanParamDef

UdpNmComControlEnabled: EcucBooleanParamDef

UdpNmComUserDataSupport: EcucBooleanParamDef

UdpNmDynamicPncToChannelMappingSupport: EcucBooleanParamDef

4

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

EcucBooleanParamDef defaultValue = false

UdpNmUserDataEnabled: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

UdpNmBusSynchronizationEnabled: EcucBooleanParamDef

UdpNmPassiveModeEnabled: EcucBooleanParamDef

UdpNmStateChangeIndEnabled: EcucBooleanParamDef

UdpNmNumberOfChannels: EcucIntegerParamDef

UdpNmCoordinatorSyncSupport: EcucBooleanParamDef

**Figure 10.1: Diagram: UdpNmGlobalConfig.**

90 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

+parameter

+parameter

min = 1 max = 255

**Type** EcucBooleanParamDef

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

UdpNm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

UdpNmGlobalConfig:

EcucParamConfContainerDef UdpNmDevErrorDetect:

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

c

**[ECUC\_UdpNm\_00017] Definition of EcucParamConfContainerDef UdpNmChan-**

**Description** This container contains the channel-specific configuration parameters of the UdpNm.

91 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Parameter Name Multiplicity ECUC ID**

[UdpNmActiveWakeupBitEnabled](#page-91-0) 0..1 [\[ECUC\\_UdpNm\\_00074\]](#page-91-1) [UdpNmAllNmMessagesKeepAwake](#page-91-2) 0..1 [\[ECUC\\_UdpNm\\_00089\]](#page-91-3) [UdpNmCarWakeUpBitPosition](#page-92-0) 0..1 [\[ECUC\\_UdpNm\\_00087\]](#page-92-1) [UdpNmCarWakeUpBytePosition](#page-92-2) 0..1 [\[ECUC\\_UdpNm\\_00086\]](#page-92-3) [UdpNmCarWakeUpFilterEnabled](#page-93-0) 0..1 [\[ECUC\\_UdpNm\\_00077\]](#page-93-1) [UdpNmCarWakeUpFilterNodeId](#page-93-2) 0..1 [\[ECUC\\_UdpNm\\_00078\]](#page-93-3) [UdpNmCarWakeUpRxEnabled](#page-94-0) 1 [\[ECUC\\_UdpNm\\_00076\]](#page-94-1) [UdpNmDynamicPncToChannelMappingEnabled](#page-94-2) 0..1 [\[ECUC\\_UdpNm\\_00095\]](#page-94-3) [UdpNmImmediateNmCycleTime](#page-95-1) 0..1 [\[ECUC\\_UdpNm\\_00079\]](#page-95-2) [UdpNmImmediateNmTransmissions](#page-95-3) 1 [\[ECUC\\_UdpNm\\_00075\]](#page-95-0) [UdpNmMainFunctionPeriod](#page-96-0) 1 [\[ECUC\\_UdpNm\\_00032\]](#page-96-1) [UdpNmMsgCycleOffset](#page-96-2) 1 [\[ECUC\\_UdpNm\\_00029\]](#page-96-3) [UdpNmMsgCycleTime](#page-97-0) 1 [\[ECUC\\_UdpNm\\_00028\]](#page-97-1) [UdpNmNodeDetectionEnabled](#page-97-2) 1 [\[ECUC\\_UdpNm\\_00090\]](#page-97-3) [UdpNmNodeId](#page-98-0) 0..1 [\[ECUC\\_UdpNm\\_00031\]](#page-98-1) [UdpNmNodeIdEnabled](#page-98-2) 1 [\[ECUC\\_UdpNm\\_00091\]](#page-98-3) [UdpNmPduCbvPosition](#page-99-0) 1 [\[ECUC\\_UdpNm\\_00026\]](#page-99-1) [UdpNmPduNidPosition](#page-99-2) 1 [\[ECUC\\_UdpNm\\_00025\]](#page-99-3) [UdpNmPnEnabled](#page-100-0) 0..1 [\[ECUC\\_UdpNm\\_00061\]](#page-100-1) [UdpNmPnHandleMultipleNetworkRequests](#page-100-2) 0..1 [\[ECUC\\_UdpNm\\_00063\]](#page-100-3) [UdpNmRemoteSleepIndTime](#page-101-0) 1 [\[ECUC\\_UdpNm\\_00023\]](#page-101-1) [UdpNmRepeatMessageTime](#page-101-2) 1 [\[ECUC\\_UdpNm\\_00022\]](#page-101-3) [UdpNmRepeatMsgIndEnabled](#page-102-1) 1 [\[ECUC\\_UdpNm\\_00092\]](#page-102-2) [UdpNmRetryFirstMessageRequest](#page-102-3) 0..1 [\[ECUC\\_UdpNm\\_00085\]](#page-102-0) [UdpNmStayInPbsEnabled](#page-103-0) 1 [\[ECUC\\_UdpNm\\_00093\]](#page-103-1) [UdpNmSynchronizedPncShutdownEnabled](#page-103-2) 0..1 [\[ECUC\\_UdpNm\\_00097\]](#page-103-3) [UdpNmTimeoutTime](#page-104-0) 1 [\[ECUC\\_UdpNm\\_00020\]](#page-104-1) [UdpNmWaitBusSleepTime](#page-104-2) 0..1 [\[ECUC\\_UdpNm\\_00021\]](#page-104-3) [UdpNmComMNetworkHandleRef](#page-105-0) 1 [\[ECUC\\_UdpNm\\_00018\]](#page-105-1)

<span id="page-90-0"></span>**10.2.3 UdpNmChannelConfig**

<span id="page-90-1"></span>**Container Name** UdpNmChannelConfig **Parent Container** [UdpNmGlobalConfig](#page-82-2)

**nelConfig** d

**Configuration Parameters**

**Included Parameters**

<span id="page-91-0"></span>Use case: Setting of NMUserData via SWC.

**Included Containers**

**WakeupBitEnabled** d

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** UdpNmAllNmMessagesKeepAwake

**Description** Specifies if UdpNm drops irrelevant NM PDUs.

**Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**sagesKeepAwake** d

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

c

c

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** UdpNmActiveWakeupBitEnabled

**Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucBooleanParamDef

[UdpNmRxPdu](#page-109-1) 1..\* This container describes the UdpNm RX PDU's. [UdpNmTxPdu](#page-110-1) 0..1 This container describes the UdpNm TX PDU's.

[UdpNmUserDataTxPdu](#page-112-0) 0..1 Preprocessor switch for enabling the Tx path of Com User Data.

<span id="page-91-1"></span>**[ECUC\_UdpNm\_00074] Definition of EcucBooleanParamDef UdpNmActive**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: This parameter is only valid if UdpNmPassiveModeEnabled is False.

<span id="page-91-2"></span>false: Only NM PDUs with a PNI bit = true and containing a PN request for this ECU

true: Every NM PDU triggers the standard RX indication handling

**Link time** X VARIANT-LINK-TIME

**Description** Enables/Disables the handling of the Active Wakeup Bit in the UdpNm module.

**Post-build time** –

**Post-build time** –

<span id="page-91-3"></span>**[ECUC\_UdpNm\_00089] Definition of EcucBooleanParamDef UdpNmAllNmMes-**

triggers the standard RX indication handling

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

92 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

4

<span id="page-92-1"></span>**[ECUC\_UdpNm\_00087] Definition of EcucIntegerParamDef UdpNmCarWakeUp**

**Post-build time** –

**Post-build time** –

<span id="page-92-3"></span>**[ECUC\_UdpNm\_00086] Definition of EcucIntegerParamDef UdpNmCarWakeUp**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: only available if UdpNmCarWakeUpRxEnabled == TRUE

dependency: only valid if NmPnEiraCalcEnabled == true or NmPnEraCalcEnabled ==

**Post-build time** –

**Post-build time** –

**Value Configuration Class**

c

c

**BitPosition** d

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** UdpNmCarWakeUpBytePosition

**Description** Specifies the Byte position of the CWU within the NM PDU.

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-92-2"></span>5

93 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**BytePosition** d

<span id="page-92-0"></span>true

**Description** Specifies the Bit position of the CWU within the NM PDU.

**Parameter Name** UdpNmCarWakeUpBitPosition **Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucIntegerParamDef

4

<span id="page-93-1"></span>**[ECUC\_UdpNm\_00077] Definition of EcucBooleanParamDef UdpNmCarWakeUp**

**Description** If CWU filtering is supported, only the CWU bit within the NM PDU with source node

**Post-build time** –

**Post-build time** –

<span id="page-93-3"></span>**[ECUC\_UdpNm\_00078] Definition of EcucIntegerParamDef UdpNmCarWakeUp**

**Description** Source node identifier for CWU filtering. If CWU filtering is supported, only the CWU bit

<span id="page-93-2"></span>5

94 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

considered as CWU request.

**Post-build time** –

**Post-build time** –

**Value Configuration Class**

**FilterEnabled** d

c

c

**Scope / Dependency** scope: local

**Parameter Name** UdpNmCarWakeUpFilterEnabled

**Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** UdpNmCarWakeUpFilterNodeId

**Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 255

**Multiplicity Configuration Class**

**Value Configuration Class**

**FilterNodeId** d

**Link time** X VARIANT-LINK-TIME

WakeupBytePosition >= number of enabled system bytes (CBV, NID)

<span id="page-93-0"></span>identifier UdpNmCarWakeUpFilterNodeId is considered as CWU request. FALSE - CWU filtering is not supported TRUE - CWU filtering is supported.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: only available if UdpNmCarWakeUpRxEnabled == TRUE

within the NM PDU with source node identifier UdpNmCarWakeUpFilterNodeId is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: only available if UdpNmCarWakeUpRxEnabled == TRUE UdpNmCar

4

**Post-build time** –

**Post-build time** –

<span id="page-94-1"></span>**[ECUC\_UdpNm\_00076] Definition of EcucBooleanParamDef UdpNmCarWakeUp**

**Description** Enables or disables support of CarWakeUp bit evaluation in received NM PDUs.

**Post-build time** –

**Parameter Name** UdpNmDynamicPncToChannelMappingEnabled

<span id="page-94-3"></span>**[ECUC\_UdpNm\_00095] Definition of EcucBooleanParamDef UdpNmDynamicPnc**

**Description** Channel-specific parameter to enable the dynamic PNC-to-channel-mapping feature.

<span id="page-94-2"></span>5

95 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

PNC-to-channel-mapping is enabled

**Tags:** atp.Status=draft

False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: only available if UdpNmCarWakeUpFilterEnabled == TRUE

<span id="page-94-0"></span>FALSE - CarWakeUp not supported. TRUE - CarWakeUp supported.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** UdpNmCarWakeUpRxEnabled

**Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Parent Container** [UdpNmChannelConfig](#page-90-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**ToChannelMappingEnabled**

**Multiplicity** 0..1

*Status:* DRAFT

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

d

**RxEnabled** d

4

<span id="page-95-2"></span>**[ECUC\_UdpNm\_00079] Definition of EcucFloatParamDef UdpNmImmediateNm**

**Description** Defines the immediate NM PDU cycle time in seconds which is used for UdpNm

**Post-build time** –

**Post-build time** –

<span id="page-95-0"></span>**[ECUC\_UdpNm\_00075] Definition of EcucIntegerParamDef UdpNmImmediateNm**

**Description** Defines the number of immediate NM PDUs which shall be transmitted. If the value is

is defined by UdpNmImmediateNmCycleTime.

<span id="page-95-3"></span>5

96 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

greater one.

**Parameter Name** UdpNmImmediateNmTransmissions

**Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucIntegerParamDef

<span id="page-95-1"></span>ImmediateNmTransmissions NM PDU transmissions.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: This parameter is only valid if UdpNmImmediateNmTransmissions is

zero no immediate NM PDUs are transmitted. The cycle time of immeditate NM PDUs

**Post-build time** –

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: Shall only be TRUE if UdpNmDynamicPncToChannelMappingSupport is

**Type** EcucBooleanParamDef

TRUE

**Parameter Name** UdpNmImmediateNmCycleTime

**Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Transmissions** d

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**CycleTime** d

4

<span id="page-96-1"></span>**[ECUC\_UdpNm\_00032] Definition of EcucFloatParamDef UdpNmMainFunction**

**Post-build time** –

<span id="page-96-0"></span>ImmediateNmTransmissions > 0

**Description** Call cycle of UdpNm\_MainFunction\_x for the respective instance in [s].

**Post-build time** –

<span id="page-96-3"></span>**[ECUC\_UdpNm\_00029] Definition of EcucFloatParamDef UdpNmMsgCycleOffset**

**Description** Time offset in the periodic transmission node. It determines the start delay of the

<span id="page-96-2"></span>transmission.

< UdpNmMsgCycleTime

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

97 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

This parameter is only valid if UdpNmPassiveModeEnabled is disabled.

dependency: If UdpNmImmediateRestartEnabled = true then UdpNmImmediateNm Transmissions = 0 If UdpNmPnHandleMultipleNetworkRequests == True then UdpNm

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Parameter Name** UdpNmMsgCycleOffset **Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Parameter Name** UdpNmMainFunctionPeriod **Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucFloatParamDef

**Value Configuration Class**

c

c

d

**Period** d

4

<span id="page-97-1"></span>**[ECUC\_UdpNm\_00028] Definition of EcucFloatParamDef UdpNmMsgCycleTime**

**Description** Period of a NM-message. It determines the periodic rate and is the basis for transmit

UdpNmPassiveModeEnabled is disabled.

**Post-build time** –

**Description** Pre-processor switch for enabling the node detection support.

Enabled) else Equal(False).

**Post-build time** –

<span id="page-97-3"></span>**[ECUC\_UdpNm\_00090] Definition of EcucBooleanParamDef UdpNmNodeDetec-**

only be enabled if UdpNmNodeIdEnabled == true.

**Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** UdpNmMsgCycleTime **Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parameter Name** UdpNmNodeDetectionEnabled

**Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**tionEnabled** d

c

d

c

c

**Link time** X VARIANT-LINK-TIME

<span id="page-97-0"></span>scheduling. NmTimeoutTime = n \* UdpNmMsgCycleTime This parameter is only valid if

<span id="page-97-2"></span>This parameter shall be derived from NmNodeDetectionEnabled. This parameter shall

If(UdpNmPduCbvPosition != UDPNM\_PDU\_OFF) then Equal(NmNodeDetection

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: Not available if UdpNmPassiveModeEnabled

98 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-98-1"></span>**[ECUC\_UdpNm\_00031] Definition of EcucIntegerParamDef UdpNmNodeId** d

**Post-build time** –

**Description** Pre-processor switch for enabling the source node identifier.

<span id="page-98-3"></span>**[ECUC\_UdpNm\_00091] Definition of EcucBooleanParamDef UdpNmNodeIdEn-**

<span id="page-98-2"></span>This parameter shall be derived from NmNodeIdEnabled.

**Post-build time** –

99 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-98-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: This parameter is only relevant if UdpNmNodeIdEnabled == True.

**Parameter Name** UdpNmNodeId **Parent Container** [UdpNmChannelConfig](#page-90-1) **Description** Node identifier of local node.

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Value Configuration Class**

c

c

**abled** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** UdpNmNodeIdEnabled **Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-99-0"></span>The value of the parameter represents the location of the control bit vector in the NM PACKET (UDPNM\_PDU\_BYTE\_0 means byte 0, UDPNM\_PDU\_BYTE\_1 means byte 1, UDPNM\_PDU\_OFF means the control bit vector is not part of the NM PACKET)

if (UdpNmPduCbvPosition != UDPNM\_PDU\_OFF && UdpNmPduNidPosition != UDPNM\_PDU\_OFF) then UdpNmPduCbvPosition != UdpNmPduNidPosition if (UdpNmPduCbvPosition != UDPNM\_PDU\_OFF && UdpNmPduNidPosition == UDPNM\_PDU\_OFF) then UdpNmPduCbvPosition = UDPNM\_PDU\_BYTE0

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

The value of the parameter represents the location of the source node identifier in the NM PACKET (UDPNM\_PDU\_BYTE\_0 means byte 0, UDPNM\_PDU\_BYTE\_1 means byte 1, UDPNM\_PDU\_OFF means source node identifier is not part of the NM

See also UdpNmPduCbvPosition if (UdpNmPduNidPosition!= UDPNM\_PDU\_OFF && UdpNmPduCbvPosition != UDPNM\_PDU\_OFF) then UdpNmPduNidPosition != UdpNm

if (UdpNmPduNidPosition != UDPNM\_PDU\_OFF && UdpNmPduCbvPosition == UDPNM\_PDU\_OFF) then UdpNmPduNidPosition = UDPNM\_PDU\_BYTE0

<span id="page-99-1"></span>**[ECUC\_UdpNm\_00026] Definition of EcucEnumerationParamDef UdpNmPduCbv**

**Description** Defines the position of the control bit vector within the NM PACKET.

See also UdpNmPduNidPosition

UDPNM\_PDU\_BYTE\_0 – UDPNM\_PDU\_BYTE\_1 –

UDPNM\_PDU\_OFF –

**Post-build time** –

**Description** Defines the position of the source node identifier within the NM PACKET.

PACKET)

PduCbvPosition

<span id="page-99-3"></span>**[ECUC\_UdpNm\_00025] Definition of EcucEnumerationParamDef UdpNmPduNid**

<span id="page-99-2"></span>ImplementationType: UdpNm\_PduPositionType

UDPNM\_PDU\_BYTE\_0 Byte 0 is used. UDPNM\_PDU\_BYTE\_1 Byte 1 is used.

5

100 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

UDPNM\_PDU\_OFF Node Identification is not used.

**Position** d

**Range**

c

**Position** d

**Range**

**Parameter Name** UdpNmPduCbvPosition **Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** UdpNmPduNidPosition **Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

4

<span id="page-100-1"></span>**[ECUC\_UdpNm\_00061] Definition of EcucBooleanParamDef UdpNmPnEnabled** d

**Description** Enables or disables support of partial networking. false: Partial networking Range not supported true: Partial networking supported

**Post-build time** –

<span id="page-100-2"></span>**Post-build time** –

<span id="page-100-3"></span>**[ECUC\_UdpNm\_00063] Definition of EcucBooleanParamDef UdpNmPnHandle**

**Description** false: UdpNm\_NetworkRequest is ignored in NO. true: UdpNm\_NetworkRequest triggers a change from NO to RM.

**Post-build time** –

**Post-build time** –

5

101 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-100-0"></span>**Post-build time** –

**Value Configuration Class**

c

c

**Scope / Dependency** scope: local

**Parameter Name** UdpNmPnEnabled **Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** UdpNmPnHandleMultipleNetworkRequests

**Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucBooleanParamDef

**MultipleNetworkRequests** d

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

4

<span id="page-101-1"></span>**[ECUC\_UdpNm\_00023] Definition of EcucFloatParamDef UdpNmRemoteSleep**

**Description** Timeout for Remote Sleep Indication. It defines the time in [s] how long it shall take to recognize that all other nodes are ready to sleep.

tolerated by the Remote Sleep Indication procedure.

<span id="page-101-2"></span>**Post-build time** –

<span id="page-101-3"></span>**[ECUC\_UdpNm\_00022] Definition of EcucFloatParamDef UdpNmRepeatMessage**

**Description** Timeout for Repeat Message State. It defines the time in seconds how long the NM shall stay in the Repeat Message State.

**Post-build time** –

5

102 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-101-0"></span>Typically it should be equal to: n \* UdpNmMsgCycleTime, where n denotes the number of NM packets that are normally sent before Remote Sleep Indication is detected. The value of n decremented by one determines the amount of lost NM packets that can be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: only available if UdpNmPnEnabled == true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** UdpNmRepeatMessageTime **Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Value Configuration Class**

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

**Parameter Name** UdpNmRemoteSleepIndTime **Parent Container** [UdpNmChannelConfig](#page-90-1)

c

c

**Time** d

**IndTime** d

4

<span id="page-102-1"></span>guaranteed and no node detection procedure is possible.

<span id="page-102-2"></span>**[ECUC\_UdpNm\_00092] Definition of EcucBooleanParamDef UdpNmRepeatMsg**

**Description** Enable/disable the notification that a RepeatMessageRequest bit has been received.

**Post-build time** –

<span id="page-102-3"></span>NmDynamicPncToChannelMappingEnabled == TRUE.

<span id="page-102-0"></span>**[ECUC\_UdpNm\_00085] Definition of EcucBooleanParamDef UdpNmRetryFirst**

**Description** Specifies if first message request in UdpNm is repeated until accepted by SoAd.

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

103 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: UdpNmRepeatMsgIndEnabled = FALSE if UdpNmPassiveModeEnabled == TRUE or (UdpNmNodeDetectionEnabled == FALSE && UdpNmDynamicPncTo ChannelMappingEnabled == FALSE). UdpNmRepeatMsgIndEnabled = TRUE if Udp

dependency: UdpNmRepeatMessageTime = n \* UdpNmMsgCycleTime; UdpNm RepeatMessageTime > UdpNmImmediateNmTransmissions \* UdpNmImmediateNm CycleTime Typically it should be equal to: n \* UdpNmMsgCycleTime, where n denotes the number of NM PDUs that are normally sent in the Repeat Message State. The value of n decremented by one determines the amount of lost NM PDUs that can be tolerated by the node detection procedure. The value 0 denotes that no Repeat Message State is configured. It means that Repeat Message State is transient what implicates that it is left immediately after entrance and in result no start-up stability is

**Scope / Dependency** scope: local

**Parameter Name** UdpNmRepeatMsgIndEnabled **Parent Container** [UdpNmChannelConfig](#page-90-1)

**Parameter Name** UdpNmRetryFirstMessageRequest

**Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Type** EcucBooleanParamDef

c

c

**IndEnabled** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**MessageRequest** d

4

<span id="page-103-1"></span>**[ECUC\_UdpNm\_00093] Definition of EcucBooleanParamDef UdpNmStayInPbs**

**Description** If this parameter is disabled Prepare Bus-Sleep Mode is left after UdpNmWaitBusSleep

powered off or any restart reason applies.

**Post-build time** –

<span id="page-103-3"></span>**[ECUC\_UdpNm\_00097] Definition of EcucBooleanParamDef UdpNmSynchro-**

**Description** Specifies if UdpNm handle PN shutdown messages to support a synchronized PNC

FALSE: synchronized PNC shutdown is disabled TRUE: synchronized PNC shutdown is enabled

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

104 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

functionality is enabled and therefore ERA calculation is used.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** –

Enabled == true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**nizedPncShutdownEnabled** d

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Parameter Name** UdpNmStayInPbsEnabled **Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucBooleanParamDef

**Parameter Name** UdpNmSynchronizedPncShutdownEnabled

c

c

**Enabled** d

**Link time** X VARIANT-LINK-TIME

dependency: UdpNmRetryFirstMessageRequest = false if UdpNmPassiveMode

<span id="page-103-0"></span>Time. If this parameter is enabled Prepare Bus-Sleep Mode can only be left if ECU is

<span id="page-103-2"></span>shutdown across a PN topology. This is only used for ECUs in the role of a top-level PNC coordinator or intermediate PNC coordinator. Thus, the PNC gateway

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

4

<span id="page-104-1"></span>**[ECUC\_UdpNm\_00020] Definition of EcucFloatParamDef UdpNmTimeoutTime** d

**Description** Network Timeout for NM packets. It denotes the time in [s] how long the NM shall stay

**Post-build time** –

<span id="page-104-3"></span>**[ECUC\_UdpNm\_00021] Definition of EcucFloatParamDef UdpNmWaitBusSleep**

**Description** Timeout for bus calm down phase. It denotes the time in [s] how long the NM shall stay

**Post-build time** –

5

105 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Post-build time** –

== TRUE.

**Scope / Dependency** scope: local

**Parameter Name** UdpNmTimeoutTime **Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucFloatParamDef **Range** [0.002 .. 65.535]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** UdpNmWaitBusSleepTime **Parent Container** [UdpNmChannelConfig](#page-90-1)

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

Tx-buffer empty.

**Value Configuration Class**

c

c

**Time** d

**Link time** X VARIANT-LINK-TIME

dependency: Only available if UdpNmPnEnabled == TRUE and NmPnEraCalcEnabled

<span id="page-104-0"></span>in the Network Mode before transition into Prepare Bus-Sleep Mode shall take place. It shall be equal for all nodes in the cluster. It shall be greater than UdpNmMsgCycle Time. Typically, it should be equal to: x \* UdpNmMsgCycleTime, where n denotes the number of NM PACKET cycle times in the Ready Sleep State before transition into the Bus-Sleep Mode is initiated. The value of n decremented by one determines the amount of lost NM packets that can be tolerated by the coordination algorithm.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-104-2"></span>in the Prepare Bus-Sleep Mode before transition into Bus-Sleep Mode shall take place.

It shall be equal for all nodes in the cluster. It shall be long enough to empty all

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

4

<span id="page-105-1"></span>**[ECUC\_UdpNm\_00018] Definition of EcucReferenceDef UdpNmComMNetwork**

**Description** This reference points to the unique channel defined by the ComMChannel and

**Post-build time** –

106 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

dependency: In case UdpNmStayInPbsEnabled is disabled this parameter shall be

<span id="page-105-0"></span>provides access to the unique channel index value in ComMChannelId.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Scope / Dependency** scope: local

c

c

**HandleRef** d

mandatory.

**Parameter Name** UdpNmComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**Parent Container** [UdpNmChannelConfig](#page-90-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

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

+literal

+literal

+literal

+literal

+parameter

+literal

+literal

+parameter

**Figure 10.2: UdpNmChannelConfig - part 1**

107 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

+parameter

EcucFloatParamDef

UdpNmImmediateNmCycleTime: EcucFloatParamDef

> min = 0.0 max = 65.535

min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

UdpNmNodeId: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

UdpNmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

max = 65.535 UdpNmWaitBusSleepTime:

+parameter

UdpNmTimeoutTime: EcucFloatParamDef min = 0.002

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

UdpNmRepeatMessageTime: EcucFloatParamDef

> min = 0.0 max = 65.535

UdpNmPduNidPosition: EcucEnumerationParamDef

UdpNmPduCbvPosition: EcucEnumerationParamDef

UdpNmChannelConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R24-11

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

+destination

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

+parameter

+reference

+reference

+reference

+parameter

**Figure 10.3: UdpNmChannelConfig - part 2**

108 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

UdpNmTxUserDataPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 UdpNmTxUserDataPduId: EcucIntegerParamDef min = 0 max = 65535 withAuto = true symbolicNameValue = true AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from EcucPdu)

EcucIntegerParamDef

min = 0 max = 255

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

UdpNmCarWakeUpBytePosition: EcucIntegerParamDef

> UdpNmCarWakeUpFilterEnabled: EcucBooleanParamDef

> > UdpNmAllNmMessagesKeepAwake: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

UdpNmSynchronizedPncShutdownEnabled: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

+parameter

+parameter

UdpNmChannelConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

UdpNmActiveWakeupBitEnabled: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

UdpNmRetryFirstMessageRequest: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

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

109 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

+parameter

+parameter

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

<span id="page-109-1"></span>**Figure 10.5: UdpNmPnConfig**

**[ECUC\_UdpNm\_00038] Definition of EcucParamConfContainerDef UdpNmRx**

+parameter

UdpNmGlobalConfig: EcucParamConfContainerDef

UdpNmChannelConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

<span id="page-109-0"></span>**10.2.4 UdpNmRxPdu**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Container Name** UdpNmRxPdu

**Parameter Name** UdpNmRxPduId **Parent Container** [UdpNmRxPdu](#page-109-1)

**Multiplicity** 1

**Parent Container** [UdpNmChannelConfig](#page-90-1)

**Description** This container describes the UdpNm RX PDU's.

**Parameter Name Multiplicity ECUC ID**

[UdpNmRxPduId](#page-109-2) 1 [\[ECUC\\_UdpNm\\_00043\]](#page-109-3) [UdpNmRxPduRef](#page-110-2) 1 [\[ECUC\\_UdpNm\\_00039\]](#page-110-3)

<span id="page-109-3"></span>**[ECUC\_UdpNm\_00043] Definition of EcucIntegerParamDef UdpNmRxPduId** d

<span id="page-109-2"></span>5

110 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Description** ID of the RxPdu that will be used by a RxIndication of the lower layer.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pdu** d

c

4

**Link time** –

**Post-build time** –

<span id="page-110-3"></span>**[ECUC\_UdpNm\_00039] Definition of EcucReferenceDef UdpNmRxPduRef** d

**Description** The reference to a PDU in the global PDU structure described in the AUTOSAR ECU

<span id="page-110-1"></span>**Post-build time** –

**[ECUC\_UdpNm\_00036] Definition of EcucParamConfContainerDef UdpNmTxPdu**

<span id="page-110-2"></span>Configuration Specification. This reference will be used by the UdpNm module to

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

withAuto = true

derive the PDU Id.

**Pre-compile time** X All Variants

**Range** 0 .. 4294967296

**Scope / Dependency** scope: local

**Parameter Name** UdpNmRxPduRef **Parent Container** [UdpNmRxPdu](#page-109-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Container Name** UdpNmTxPdu

**Parent Container** [UdpNmChannelConfig](#page-90-1)

**Description** This container describes the UdpNm TX PDU's.

**Parameter Name Multiplicity ECUC ID**

[UdpNmTxConfirmationPduId](#page-111-1) 1 [\[ECUC\\_UdpNm\\_00042\]](#page-111-2) [UdpNmTxPduRef](#page-111-3) 1 [\[ECUC\\_UdpNm\\_00037\]](#page-111-4)

111 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Multiplicity** 1

**Value Configuration Class**

<span id="page-110-0"></span>**10.2.5 UdpNmTxPdu**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Post-Build Variant Value** false

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

c

d

<span id="page-111-2"></span>**[ECUC\_UdpNm\_00042] Definition of EcucIntegerParamDef UdpNmTxConfirma-**

<span id="page-111-1"></span>**Pre-compile time** X All Variants

**Description** Id of the TxPdu that will be used by a TxConfirmation from the lower layer.

**Link time** –

**Post-build time** –

<span id="page-111-4"></span>**[ECUC\_UdpNm\_00037] Definition of EcucReferenceDef UdpNmTxPduRef** d

**Post-build time** –

**[ECUC\_UdpNm\_00056] Definition of EcucParamConfContainerDef UdpNmUser**

112 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Description** The reference to a PDU in the global PDU structure described in the AUTOSAR ECU

<span id="page-111-3"></span>Configuration Specification. This reference will be used by the UdpNm module to

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

withAuto = true

derive the PDU Id.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

c

c

c

**tionPduId** d

**Parameter Name** UdpNmTxConfirmationPduId

**Parent Container** [UdpNmTxPdu](#page-110-1)

**Range** 0 .. 4294967296

**Scope / Dependency** scope: local

**Parameter Name** UdpNmTxPduRef **Parent Container** [UdpNmTxPdu](#page-110-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-111-0"></span>**10.2.6 UdpNmUserDataTxPdu**

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**DataTxPdu** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Container Name** UdpNmUserDataTxPdu **Parent Container** [UdpNmChannelConfig](#page-90-1)

**Parameter Name** UdpNmTxUserDataPduId **Parent Container** [UdpNmUserDataTxPdu](#page-112-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** UdpNmTxUserDataPduRef **Parent Container** [UdpNmUserDataTxPdu](#page-112-0)

**Type** Reference to Pdu

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Ref** d

**PduId** d

**Description** Preprocessor switch for enabling the Tx path of Com User Data. Use case: Setting of

<span id="page-112-2"></span>**[ECUC\_UdpNm\_00058] Definition of EcucIntegerParamDef UdpNmTxUserData**

<span id="page-112-1"></span>**Pre-compile time** X All Variants

<span id="page-112-0"></span>NMUserData via SWC.

**Parameter Name Multiplicity ECUC ID**

[UdpNmTxUserDataPduId](#page-112-1) 1 [\[ECUC\\_UdpNm\\_00058\]](#page-112-2) [UdpNmTxUserDataPduRef](#page-112-3) 1 [\[ECUC\\_UdpNm\\_00057\]](#page-112-4)

**Description** This parameter defines the Handle ID of the NM User Data I-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Reference to the NM User Data I-PDU in the global PDU collection.

**Post-build time** –

<span id="page-112-3"></span>5

113 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-112-4"></span>**[ECUC\_UdpNm\_00057] Definition of EcucReferenceDef UdpNmTxUserDataPdu**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

withAuto = true

4

114 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

For details refer to the chapter 10.3 "Published Information" in [\[3\]](#page-11-5).

**Scope / Dependency** scope: local

<span id="page-113-0"></span>**10.3 Published Information**

c

<span id="page-114-0"></span>**A Not applicable requirements**

RS\_Nm\_00154

*Upstream requirements:* SRS\_BSW\_00170, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_-

dThis specification item references requirements that are not applicable to this specifi-

115 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00429, SRS\_- BSW\_00432, SRS\_BSW\_00336, SRS\_BSW\_00417, RS\_Nm\_00046, RS\_Nm\_00050, RS\_Nm\_00054, RS\_Nm\_00142, RS\_Nm\_00144,

<span id="page-114-1"></span>**[SWS\_UdpNm\_NA\_00999]**

cation.c

<span id="page-115-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

none

none

none

none

none

**TOSAR Release R22-11**

<span id="page-115-2"></span>**B.1.1 Added Advisories in R22-11**

<span id="page-115-3"></span>**B.1.2 Changed Advisories in R22-11**

<span id="page-115-4"></span>**B.1.3 Deleted Advisories in R22-11**

<span id="page-115-5"></span>**B.1.4 Added Constraints in R22-11**

<span id="page-115-6"></span>**B.1.5 Changed Constraints in R22-11**

<span id="page-115-7"></span>**B.1.6 Deleted Constraints in R22-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-115-1"></span>**B.1 Traceable item history of this document according to AU-**

116 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

<span id="page-116-0"></span>**B.1.7 Added Specification Items in R22-11**

**Number Heading**

[\[SWS\\_UdpNm\\_-](#page-30-2)

[\[SWS\\_UdpNm\\_-](#page-31-0)

[\[SWS\\_UdpNm\\_-](#page-33-4)

[\[SWS\\_UdpNm\\_-](#page-47-2)

[\[SWS\\_UdpNm\\_-](#page-48-4)

[\[SWS\\_UdpNm\\_-](#page-49-3)

[\[SWS\\_UdpNm\\_-](#page-28-4)

[\[SWS\\_UdpNm\\_-](#page-81-5)

[\[SWS\\_UdpNm\\_-](#page-28-0)

[\[SWS\\_UdpNm\\_-](#page-34-6)

[\[SWS\\_UdpNm\\_-](#page-34-2)

[\[SWS\\_UdpNm\\_-](#page-33-1)

[SWS\_UdpNm\_-

[\[SWS\\_UdpNm\\_-](#page-33-2)

[\[SWS\\_UdpNm\\_-](#page-28-3)

[\[SWS\\_UdpNm\\_-](#page-30-4)

[\[SWS\\_UdpNm\\_-](#page-46-2)

[\[SWS\\_UdpNm\\_-](#page-46-0)

[SWS\_UdpNm\_-

[\[SWS\\_UdpNm\\_-](#page-13-3)

5

117 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

[00005\]](#page-30-2)

[00006\]](#page-31-0)

[00007\]](#page-33-4)

[00013\]](#page-47-2)

[00014\]](#page-48-4)

[00018\]](#page-49-3)

[00025\]](#page-28-4)

[00026\]](#page-81-5)

[00033\]](#page-28-0)

[00035\]](#page-34-6)

[00037\]](#page-34-2)

[00040\]](#page-33-1)

00045]

[00051\]](#page-33-2)

[00060\]](#page-28-3)

[00072\]](#page-30-4)

[00074\]](#page-46-2)

[00075\]](#page-46-0)

00076]

[00081\]](#page-13-3)

4

5

118 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Number Heading**

[\[SWS\\_UdpNm\\_-](#page-28-5)

[SWS\_UdpNm\_-

[\[SWS\\_UdpNm\\_-](#page-18-2)

[\[SWS\\_UdpNm\\_-](#page-18-3)

[\[SWS\\_UdpNm\\_-](#page-19-2)

[\[SWS\\_UdpNm\\_-](#page-19-5)

[\[SWS\\_UdpNm\\_-](#page-19-3)

[\[SWS\\_UdpNm\\_-](#page-19-4)

[\[SWS\\_UdpNm\\_-](#page-20-0)

[\[SWS\\_UdpNm\\_-](#page-20-3)

[\[SWS\\_UdpNm\\_-](#page-20-1)

[\[SWS\\_UdpNm\\_-](#page-20-2)

[\[SWS\\_UdpNm\\_-](#page-21-1)

[\[SWS\\_UdpNm\\_-](#page-21-2)

[\[SWS\\_UdpNm\\_-](#page-21-3)

[\[SWS\\_UdpNm\\_-](#page-21-4)

[\[SWS\\_UdpNm\\_-](#page-27-2)

[\[SWS\\_UdpNm\\_-](#page-27-4)

[\[SWS\\_UdpNm\\_-](#page-22-3)

[\[SWS\\_UdpNm\\_-](#page-22-5)

[\[SWS\\_UdpNm\\_-](#page-23-1)

[\[SWS\\_UdpNm\\_-](#page-23-2)

[00085\]](#page-28-5)

00087]

[00088\]](#page-18-2)

[00089\]](#page-18-3)

[00092\]](#page-19-2)

[00093\]](#page-19-5)

[00094\]](#page-19-3)

[00095\]](#page-19-4)

[00096\]](#page-20-0)

[00097\]](#page-20-3)

[00098\]](#page-20-1)

[00099\]](#page-20-2)

[00100\]](#page-21-1)

[00101\]](#page-21-2)

[00102\]](#page-21-3)

[00103\]](#page-21-4)

[00104\]](#page-27-2)

[00105\]](#page-27-4)

[00106\]](#page-22-3)

[00107\]](#page-22-5)

[00108\]](#page-23-1)

[00109\]](#page-23-2)

4

5

119 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Number Heading**

[\[SWS\\_UdpNm\\_-](#page-24-1)

[\[SWS\\_UdpNm\\_-](#page-24-3)

[\[SWS\\_UdpNm\\_-](#page-24-4)

[\[SWS\\_UdpNm\\_-](#page-24-5)

[\[SWS\\_UdpNm\\_-](#page-24-2)

[SWS\_UdpNm\_-

[\[SWS\\_UdpNm\\_-](#page-22-1)

[\[SWS\\_UdpNm\\_-](#page-22-2)

[\[SWS\\_UdpNm\\_-](#page-22-4)

[\[SWS\\_UdpNm\\_-](#page-23-3)

[\[SWS\\_UdpNm\\_-](#page-23-4)

[\[SWS\\_UdpNm\\_-](#page-23-5)

[\[SWS\\_UdpNm\\_-](#page-25-1)

[\[SWS\\_UdpNm\\_-](#page-25-2)

[\[SWS\\_UdpNm\\_-](#page-25-3)

[\[SWS\\_UdpNm\\_-](#page-26-2)

[\[SWS\\_UdpNm\\_-](#page-26-0)

[\[SWS\\_UdpNm\\_-](#page-26-1)

[\[SWS\\_UdpNm\\_-](#page-27-3)

[\[SWS\\_UdpNm\\_-](#page-66-1)

[SWS\_UdpNm\_-

[\[SWS\\_UdpNm\\_-](#page-62-1)

:

[00110\]](#page-24-1)

[00111\]](#page-24-3)

[00112\]](#page-24-4)

[00113\]](#page-24-5)

[00114\]](#page-24-2)

00115]

[00116\]](#page-22-1)

[00117\]](#page-22-2)

[00118\]](#page-22-4)

[00119\]](#page-23-3)

[00120\]](#page-23-4)

[00121\]](#page-23-5)

[00122\]](#page-25-1)

[00123\]](#page-25-2)

[00124\]](#page-25-3)

[00126\]](#page-26-2)

[00127\]](#page-26-0)

[00128\]](#page-26-1)

[00129\]](#page-27-3)

[00130\]](#page-66-1)

00131]

[00132\]](#page-62-1)

4

5

120 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Number Heading**

[\[SWS\\_UdpNm\\_-](#page-62-2)

[\[SWS\\_UdpNm\\_-](#page-63-2)

[\[SWS\\_UdpNm\\_-](#page-64-1)

[\[SWS\\_UdpNm\\_-](#page-27-5)

[\[SWS\\_UdpNm\\_-](#page-28-1)

[\[SWS\\_UdpNm\\_-](#page-28-2)

[SWS\_UdpNm\_-

[\[SWS\\_UdpNm\\_-](#page-29-8)

[\[SWS\\_UdpNm\\_-](#page-57-2)

[\[SWS\\_UdpNm\\_-](#page-29-7)

[\[SWS\\_UdpNm\\_-](#page-34-4)

[\[SWS\\_UdpNm\\_-](#page-34-3)

[\[SWS\\_UdpNm\\_-](#page-34-5)

[\[SWS\\_UdpNm\\_-](#page-35-5)

[\[SWS\\_UdpNm\\_-](#page-67-1)

[\[SWS\\_UdpNm\\_-](#page-35-1)

[\[SWS\\_UdpNm\\_-](#page-35-2)

[\[SWS\\_UdpNm\\_-](#page-35-3)

[\[SWS\\_UdpNm\\_-](#page-35-4)

[\[SWS\\_UdpNm\\_-](#page-36-1)

[\[SWS\\_UdpNm\\_-](#page-37-3)

[\[SWS\\_UdpNm\\_-](#page-37-4)

[00133\]](#page-62-2)

[00137\]](#page-63-2)

[00138\]](#page-64-1)

[00141\]](#page-27-5)

[00143\]](#page-28-1)

[00144\]](#page-28-2)

00145]

[00146\]](#page-29-8)

[00147\]](#page-57-2)

[00148\]](#page-29-7)

[00149\]](#page-34-4)

[00150\]](#page-34-3)

[00151\]](#page-34-5)

[00152\]](#page-35-5)

[00153\]](#page-67-1)

[00154\]](#page-35-1)

[00158\]](#page-35-2)

[00159\]](#page-35-3)

[00160\]](#page-35-4)

[00161\]](#page-36-1)

[00162\]](#page-37-3)

[00163\]](#page-37-4)

4

5

121 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Number Heading**

[\[SWS\\_UdpNm\\_-](#page-37-2)

[\[SWS\\_UdpNm\\_-](#page-37-5)

[\[SWS\\_UdpNm\\_-](#page-38-0)

[\[SWS\\_UdpNm\\_-](#page-38-1)

[\[SWS\\_UdpNm\\_-](#page-38-2)

[\[SWS\\_UdpNm\\_-](#page-38-3)

[\[SWS\\_UdpNm\\_-](#page-38-4)

[\[SWS\\_UdpNm\\_-](#page-59-1)

[\[SWS\\_UdpNm\\_-](#page-59-2)

[\[SWS\\_UdpNm\\_-](#page-38-5)

[\[SWS\\_UdpNm\\_-](#page-39-3)

[\[SWS\\_UdpNm\\_-](#page-39-4)

[\[SWS\\_UdpNm\\_-](#page-39-5)

[\[SWS\\_UdpNm\\_-](#page-51-6)

[\[SWS\\_UdpNm\\_-](#page-66-2)

[\[SWS\\_UdpNm\\_-](#page-49-2)

[\[SWS\\_UdpNm\\_-](#page-53-1)

[\[SWS\\_UdpNm\\_-](#page-53-2)

[\[SWS\\_UdpNm\\_-](#page-51-5)

[\[SWS\\_UdpNm\\_-](#page-51-7)

[\[SWS\\_UdpNm\\_-](#page-52-1)

[\[SWS\\_UdpNm\\_-](#page-52-2)

[00166\]](#page-37-2)

[00168\]](#page-37-5)

[00170\]](#page-38-0)

[00172\]](#page-38-1)

[00173\]](#page-38-2)

[00174\]](#page-38-3)

[00175\]](#page-38-4)

[00176\]](#page-59-1)

[00177\]](#page-59-2)

[00178\]](#page-38-5)

[00179\]](#page-39-3)

[00180\]](#page-39-4)

[00181\]](#page-39-5)

[00185\]](#page-51-6)

[00187\]](#page-66-2)

[00189\]](#page-49-2)

[00190\]](#page-53-1)

[00192\]](#page-53-2)

[00196\]](#page-51-5)

[00197\]](#page-51-7)

[00198\]](#page-52-1)

[00199\]](#page-52-2)

4

5

122 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Number Heading**

[\[SWS\\_UdpNm\\_-](#page-81-3)

[\[SWS\\_UdpNm\\_-](#page-81-4)

[\[SWS\\_UdpNm\\_-](#page-20-5)

[\[SWS\\_UdpNm\\_-](#page-55-3)

[\[SWS\\_UdpNm\\_-](#page-56-1)

[\[SWS\\_UdpNm\\_-](#page-56-2)

[\[SWS\\_UdpNm\\_-](#page-57-3)

[\[SWS\\_UdpNm\\_-](#page-57-4)

[\[SWS\\_UdpNm\\_-](#page-58-1)

[\[SWS\\_UdpNm\\_-](#page-59-3)

[\[SWS\\_UdpNm\\_-](#page-60-2)

[\[SWS\\_UdpNm\\_-](#page-61-2)

[\[SWS\\_UdpNm\\_-](#page-61-3)

[\[SWS\\_UdpNm\\_-](#page-62-3)

[\[SWS\\_UdpNm\\_-](#page-63-3)

[SWS\_UdpNm\_-

[\[SWS\\_UdpNm\\_-](#page-65-3)

[\[SWS\\_UdpNm\\_-](#page-65-4)

[\[SWS\\_UdpNm\\_-](#page-66-3)

[\[SWS\\_UdpNm\\_-](#page-72-3)

[\[SWS\\_UdpNm\\_-](#page-73-2)

[\[SWS\\_UdpNm\\_-](#page-75-4)

[00202\]](#page-81-3)

[00203\]](#page-81-4)

[00206\]](#page-20-5)

[00208\]](#page-55-3)

[00210\]](#page-56-1)

[00211\]](#page-56-2)

[00213\]](#page-57-3)

[00214\]](#page-57-4)

[00215\]](#page-58-1)

[00216\]](#page-59-3)

[00217\]](#page-60-2)

[00218\]](#page-61-2)

[00219\]](#page-61-3)

[00220\]](#page-62-3)

[00221\]](#page-63-3)

00223]

[00224\]](#page-65-3)

[00226\]](#page-65-4)

[00227\]](#page-66-3)

[00228\]](#page-72-3)

[00231\]](#page-73-2)

[00234\]](#page-75-4)

4

5

123 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Number Heading**

[\[SWS\\_UdpNm\\_-](#page-30-3)

[\[SWS\\_UdpNm\\_-](#page-53-3)

[\[SWS\\_UdpNm\\_-](#page-29-3)

[\[SWS\\_UdpNm\\_-](#page-29-4)

[\[SWS\\_UdpNm\\_-](#page-29-5)

[\[SWS\\_UdpNm\\_-](#page-29-6)

[\[SWS\\_UdpNm\\_-](#page-55-5)

[\[SWS\\_UdpNm\\_-](#page-59-4)

[\[SWS\\_UdpNm\\_-](#page-60-1)

[\[SWS\\_UdpNm\\_-](#page-58-2)

[\[SWS\\_UdpNm\\_-](#page-55-6)

[\[SWS\\_UdpNm\\_-](#page-63-4)

[\[SWS\\_UdpNm\\_-](#page-64-2)

[\[SWS\\_UdpNm\\_-](#page-36-2)

[\[SWS\\_UdpNm\\_-](#page-68-3)

[\[SWS\\_UdpNm\\_-](#page-54-3)

[\[SWS\\_UdpNm\\_-](#page-68-2)

[\[SWS\\_UdpNm\\_-](#page-72-2)

[\[SWS\\_UdpNm\\_-](#page-36-3)

[\[SWS\\_UdpNm\\_-](#page-65-2)

[\[SWS\\_UdpNm\\_-](#page-39-1)

[\[SWS\\_UdpNm\\_-](#page-40-2)

[00237\]](#page-30-3)

[00244\]](#page-53-3)

[00246\]](#page-29-3)

[00247\]](#page-29-4)

[00248\]](#page-29-5)

[00249\]](#page-29-6)

[00304\]](#page-55-5)

[00305\]](#page-59-4)

[00306\]](#page-60-1)

[00307\]](#page-58-2)

[00308\]](#page-55-6)

[00309\]](#page-63-4)

[00310\]](#page-64-2)

[00312\]](#page-36-2)

[00313\]](#page-68-3)

[00314\]](#page-54-3)

[00315\]](#page-68-2)

[00316\]](#page-72-2)

[00317\]](#page-36-3)

[00318\]](#page-65-2)

[00320\]](#page-39-1)

[00321\]](#page-40-2)

4

5

124 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Number Heading**

[\[SWS\\_UdpNm\\_-](#page-40-3)

[\[SWS\\_UdpNm\\_-](#page-67-2)

[\[SWS\\_UdpNm\\_-](#page-40-4)

[\[SWS\\_UdpNm\\_-](#page-40-5)

[\[SWS\\_UdpNm\\_-](#page-31-1)

[\[SWS\\_UdpNm\\_-](#page-43-1)

[\[SWS\\_UdpNm\\_-](#page-43-2)

[\[SWS\\_UdpNm\\_-](#page-31-2)

[\[SWS\\_UdpNm\\_-](#page-45-3)

[\[SWS\\_UdpNm\\_-](#page-39-2)

[\[SWS\\_UdpNm\\_-](#page-47-0)

[\[SWS\\_UdpNm\\_-](#page-47-1)

[\[SWS\\_UdpNm\\_-](#page-48-2)

[\[SWS\\_UdpNm\\_-](#page-48-6)

[\[SWS\\_UdpNm\\_-](#page-48-5)

[\[SWS\\_UdpNm\\_-](#page-48-3)

[\[SWS\\_UdpNm\\_-](#page-74-0)

[\[SWS\\_UdpNm\\_-](#page-33-3)

[\[SWS\\_UdpNm\\_-](#page-31-3)

[\[SWS\\_UdpNm\\_-](#page-40-6)

[\[SWS\\_UdpNm\\_-](#page-53-4)

[\[SWS\\_UdpNm\\_-](#page-36-4)

[00322\]](#page-40-3)

[00324\]](#page-67-2)

[00328\]](#page-40-4)

[00329\]](#page-40-5)

[00330\]](#page-31-1)

[00332\]](#page-43-1)

[00333\]](#page-43-2)

[00334\]](#page-31-2)

[00362\]](#page-45-3)

[00364\]](#page-39-2)

[00366\]](#page-47-0)

[00367\]](#page-47-1)

[00373\]](#page-48-2)

[00374\]](#page-48-6)

[00375\]](#page-48-5)

[00376\]](#page-48-3)

[00378\]](#page-74-0)

[00379\]](#page-33-3)

[00454\]](#page-31-3)

[00462\]](#page-40-6)

[00463\]](#page-53-4)

[00464\]](#page-36-4)

4

5

125 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Number Heading**

[\[SWS\\_UdpNm\\_-](#page-50-6)

[\[SWS\\_UdpNm\\_-](#page-50-4)

[\[SWS\\_UdpNm\\_-](#page-50-5)

[\[SWS\\_UdpNm\\_-](#page-20-4)

[\[SWS\\_UdpNm\\_-](#page-20-6)

[\[SWS\\_UdpNm\\_-](#page-22-6)

[\[SWS\\_UdpNm\\_-](#page-69-1)

[\[SWS\\_UdpNm\\_-](#page-42-0)

[\[SWS\\_UdpNm\\_-](#page-28-7)

[\[SWS\\_UdpNm\\_-](#page-41-0)

[\[SWS\\_UdpNm\\_-](#page-41-1)

[\[SWS\\_UdpNm\\_-](#page-42-1)

[\[SWS\\_UdpNm\\_-](#page-46-1)

[\[SWS\\_UdpNm\\_-](#page-53-5)

[\[SWS\\_UdpNm\\_-](#page-74-1)

[\[SWS\\_UdpNm\\_-](#page-28-6)

[\[SWS\\_UdpNm\\_-](#page-32-0)

[\[SWS\\_UdpNm\\_-](#page-32-1)

[\[SWS\\_UdpNm\\_-](#page-32-2)

[\[SWS\\_UdpNm\\_-](#page-43-3)

[\[SWS\\_UdpNm\\_-](#page-43-4)

[\[SWS\\_UdpNm\\_-](#page-44-2)

[00465\]](#page-50-6)

[00466\]](#page-50-4)

[00467\]](#page-50-5)

[00468\]](#page-20-4)

[00469\]](#page-20-6)

[00470\]](#page-22-6)

[00471\]](#page-69-1)

[00473\]](#page-42-0)

[00485\]](#page-28-7)

[00486\]](#page-41-0)

[00487\]](#page-41-1)

[00488\]](#page-42-1)

[00491\]](#page-46-1)

[00492\]](#page-53-5)

[00495\]](#page-74-1)

[00496\]](#page-28-6)

[00497\]](#page-32-0)

[00498\]](#page-32-1)

[00499\]](#page-32-2)

[00500\]](#page-43-3)

[00501\]](#page-43-4)

[00502\]](#page-44-2)

4

**Table B.1: Added Specification Items in R22-11**

126 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Number Heading**

[\[SWS\\_UdpNm\\_-](#page-44-0)

[\[SWS\\_UdpNm\\_-](#page-44-1)

[\[SWS\\_UdpNm\\_-](#page-70-1)

[\[SWS\\_UdpNm\\_-](#page-70-2)

[\[SWS\\_UdpNm\\_-](#page-71-2)

[\[SWS\\_UdpNm\\_-](#page-71-3)

[\[SWS\\_UdpNm\\_-](#page-73-3)

[\[SWS\\_UdpNm\\_-](#page-68-4)

[\[SWS\\_UdpNm\\_-](#page-76-1)

[\[SWS\\_UdpNm\\_-](#page-75-5)

[\[SWS\\_UdpNm\\_-](#page-69-3)

[\[SWS\\_UdpNm\\_-](#page-70-3)

[\[SWS\\_UdpNm\\_NA\\_-](#page-114-1)

<span id="page-125-0"></span>**B.1.8 Changed Specification Items in R22-11**

<span id="page-125-1"></span>**B.1.9 Deleted Specification Items in R22-11**

[00503\]](#page-44-0)

[00504\]](#page-44-1)

[00505\]](#page-70-1)

[00506\]](#page-70-2)

[00507\]](#page-71-2)

[00508\]](#page-71-3)

[91001\]](#page-73-3)

[91004\]](#page-68-4)

[91006\]](#page-76-1)

[91007\]](#page-75-5)

[91009\]](#page-69-3)

[91010\]](#page-70-3)

[00999\]](#page-114-1)

none

none

<span id="page-126-0"></span>**B.2 Traceable item history of this document according to AU-**

Definition of imported datatypes of module UdpNm

**Table B.2: Added Specification Items in R23-11**

Definition of optional interfaces in module UdpNm

**Table B.3: Changed Specification Items in R23-11**

5

127 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

Definition of callback function UdpNm\_RepeatMessageIndication

**TOSAR Release R23-11**

**Number Heading**

**Number Heading**

[\[SWS\\_UdpNm\\_-](#page-69-2)

[\[SWS\\_UdpNm\\_-](#page-71-1)

[\[SWS\\_UdpNm\\_-](#page-54-4)

[\[SWS\\_UdpNm\\_-](#page-47-2)

[\[SWS\\_UdpNm\\_-](#page-46-2)

[\[SWS\\_UdpNm\\_-](#page-46-0)

[\[SWS\\_UdpNm\\_-](#page-18-2)

[\[SWS\\_UdpNm\\_-](#page-22-6)

[\[SWS\\_UdpNm\\_-](#page-76-1)

[SWS\_UdpNm\_-

[SWS\_UdpNm\_-

00045]

00076]

[00013\]](#page-47-2)

[00074\]](#page-46-2)

[00075\]](#page-46-0)

[00088\]](#page-18-2)

[00470\]](#page-22-6)

[91006\]](#page-76-1)

[00509\]](#page-69-2)

[91008\]](#page-71-1)

[91011\]](#page-54-4)

<span id="page-126-1"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-126-2"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-126-3"></span>**B.2.3 Deleted Specification Items in R23-11**

**Number Heading**

4

**Table B.4: Deleted Specification Items in R23-11**

<span id="page-127-0"></span>**B.3 Traceable item history of this document according to AU-**

128 of 128 Document ID 414: AUTOSAR\_CP\_SWS\_UDPNetworkManagement

**Number Heading**

**TOSAR Release R24-11**

<span id="page-127-1"></span>**B.3.1 Added Specification Items in R24-11**

<span id="page-127-2"></span>**B.3.2 Changed Specification Items in R24-11**

<span id="page-127-3"></span>**B.3.3 Deleted Specification Items in R24-11**

[SWS\_UdpNm\_-

[SWS\_UdpNm\_-

[SWS\_UdpNm\_-

[SWS\_UdpNm\_-

[SWS\_UdpNm\_-

00087]

00115]

00131]

00145]

00223]

none

none

none