• Introduced Service Interface for

• Introduced possibility to group PNCs/Channels/VLANs

• Updated interaction with State

• Removed APIs and Services (interaction is done via SM) • Temporary removed user data

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

access to applications

interaction via SM

Management

• Initial relase

**Document Title** Specification of Network

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 898

**Document Status** Final

**Part of Standard Release** 19-03

2019-03-29 19-03

2018-10-30 18-10

2018-03-29 18-03

1 of 30

Management

**Document Change History**

— AUTOSAR CONFIDENTIAL —

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 30

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-7-0) 8

[5 Dependencies to other modules](#page-8-0) 9

[6 Requirements Tracing](#page-9-0) 10

[7 Functional specification](#page-11-0) 12

[8 API specification](#page-26-0) 27

[9 Service Interfaces](#page-26-1) 27

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

[7.1 Architectural Overview](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2 Network Management Algorithm](#page-13-0) . . . . . . . . . . . . . . . . . . . . . 14 [7.3 NetworkControl](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4 Operational Modes](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.4.1 Network Mode](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.4.1.1 Repeat Message State](#page-17-0) . . . . . . . . . . . . . . . . . 18 [7.4.1.2 Normal Operation State](#page-18-0) . . . . . . . . . . . . . . . . 19 [7.4.1.3 Ready Sleep State](#page-18-1) . . . . . . . . . . . . . . . . . . . 19 [7.4.2 Prepare Bus-Sleep Mode](#page-19-0) . . . . . . . . . . . . . . . . . . . . 20 [7.4.3 Bus-Sleep Mode](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.5 Message Format](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.5.1 Source Node Identifier](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . 21 [7.5.2 Control Bit Vector](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.5.3 User Data](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.6 Nm Transmission](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.6.1 Transmission Scheduling](#page-22-1) . . . . . . . . . . . . . . . . . . . . 23 [7.7 Nm Reception](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.8 Partial Networking](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.8.1 Partial Network State Machine](#page-24-1) . . . . . . . . . . . . . . . . . 25 [7.8.2 Rx Handling of NM messages](#page-24-2) . . . . . . . . . . . . . . . . . 25 [7.8.3 Tx Handling of NM messages](#page-24-3) . . . . . . . . . . . . . . . . . 25 [7.8.4 NM message Filter Algorithm](#page-24-4) . . . . . . . . . . . . . . . . . . 25

[3.1 Input documents](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2 Related specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Applicability to car domains](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . 8

[5.1 Platform dependencies](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.2 Protocol layer dependencies](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

3 of 30

[10 Configuration parameters](#page-27-0) 28

[A Mentioned Class Tables](#page-29-0) 30

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

4 of 30

<span id="page-4-0"></span>**1 Introduction and functional overview**

Management for the AUTOSAR Adaptive Platform.

works).

5 of 30

This specification describes the functionality, API and the configuration of the Network

Adaptive Network Management (NM) is intended to work independent of the communication stack used. Its main purpose is to coordinate the transition between normal operation and bus-sleep mode of the underlying networks (physical and partial net-

**Figure 1.1: Architecture overview with example applications**

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

CWU Car Wakeup

PN Partial Network

**Terms: Description:**

Repeat Message Request Bit In-

dication

6 of 30

CBV Control Bit Vector

The glossary below includes acronyms and abbreviations relevant to the Adaptive Net-

NM Node A node that supports network management. Please note that

ing througout the document.

Logical Network A network in which devices can be addressed independent from the actual network technology. NM cluster Set of NM nodes coordinated with the use of the NM algorithm. NM message Refers to the payload transmitted in a packet. It contains the NM

NM packet Refers to an Ethernet Frame containing an IP as well as an UDP

Physical channel A channel enabling communication using physical devices, such as I/O ports and cables.

Internally Requested At least one field NetworkRequestedState associated to that

Exernally Requested A Network Management Message associated to that chan-

FULL\_COM Communication over the network is possible/allowed, the network

NO\_COM Communication over the network is impossible/disabled, the net-

— AUTOSAR CONFIDENTIAL —

channel/network/PNC/VLAN is set to true.

Vector and the Source Node Identifier.

network node, node and NM node are used with the same mean-

User Data, Partial Network Information as well as the Control Bit

header in addition to a NM message. Please note that adaptive network management is currently only supported for Ethernet.

Repeat Message Bit set in the Control Bit Vector of a received

nel/network/PNC/VLAN has been received. In case of PNC associated means the bit corresponding to this PNC had the value

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

work Management that are not included in the AUTOSAR glossary [\[1\]](#page-6-3).

API Application Programming Interface

CM Communication Management

<span id="page-5-1"></span>MTU Maximum Transmission Unit NM Network Management

PNI Partial Network Information UDP User Datagram Protocol

Bus communication Communication on the physical medium

PN communication Communication during partial network operation

NM message.

1.

is up.

work is down.

EM Execution Management IP Internet Protocol

<span id="page-6-0"></span>**3 Related documentation**

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-6-4) RS Gen-

Thus, the specification SWS BSW General shall be considered as additional and re-

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

<span id="page-6-1"></span>**3.1 Input documents**

quired specification for [NM](#page-5-1).

<span id="page-6-3"></span>[1] Glossary

N/A

7 of 30

eral], which is also valid for the [NM](#page-5-1).

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_General

<span id="page-6-2"></span>**3.2 Related specification**

<span id="page-6-4"></span>[2] General Requirements specific to Adaptive Platform

AUTOSAR\_PRS\_NetworkManagementProtocol

<span id="page-6-6"></span>[4] Requirements on AUTOSAR Network Management

AUTOSAR\_RS\_NetworkManagement

<span id="page-6-5"></span>[3] Specification of the AUTOSAR Network Management Protocol

<span id="page-7-0"></span>**4 Constraints and assumptions**

but the network has been woken up by another node.

State) but only handles incoming requests.

chapter [7.3](#page-14-0) is not available in the manifest.

<span id="page-7-2"></span>**4.2 Applicability to car domains**

The Adaptive Network Management is actually only supporting UdpNM.

The Adaptive Network Management does not allow node detection (Repeat Message

The Adaptive Network Management cannot be configured as the master network co-

The Adaptive Network Management does not support coordinated shutdown using the

The Adaptive Network Management does not support passive mode and passive startup. Passive start-up would mean that a node has started (i.e. goes to Normal mode),

Modeling part for mapping the logical networks to the BitVector positions as defined in

Update and access of User Data was removed as the service interface to Applications has been removed. State Management will control the network request/release and it must be clarified if user data changes/indications shall be done via State Management

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

AUTOSAR Adaptive Network Management can be used for all car domains.

<span id="page-7-1"></span>**4.1 Limitations**

information in CBV.

or directly by applications.

ordinator.

8 of 30

<span id="page-8-0"></span>**5 Dependencies to other modules**

There are no dependencies to other functional clusters.

This specification is part of the AUTOSAR Adaptive Platform and therefore depends

The Adaptive Network Management is based on the protocol mentioned in PRS Net-

Adaptive Network Management uses functionality of the underlying communication

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

stack in order to send or receive NM messages on the physical networks.

<span id="page-8-1"></span>**5.1 Platform dependencies**

<span id="page-8-2"></span>**5.2 Protocol layer dependencies**

workManagementProtocol [\[3\]](#page-6-5).

on it.

9 of 30

[\[SWS\\_ANM\\_00001\]](#page-13-1) [\[SWS\\_ANM\\_00004\]](#page-15-1) [\[SWS\\_ANM\\_00005\]](#page-16-1) [\[SWS\\_ANM\\_00006\]](#page-16-2) [\[SWS\\_ANM\\_00007\]](#page-17-1) [\[SWS\\_ANM\\_00008\]](#page-17-2) [\[SWS\\_ANM\\_00009\]](#page-17-3) [\[SWS\\_ANM\\_00012\]](#page-17-4) [\[SWS\\_ANM\\_00013\]](#page-17-5) [\[SWS\\_ANM\\_00016\]](#page-18-2) [\[SWS\\_ANM\\_00017\]](#page-18-3) [\[SWS\\_ANM\\_00021\]](#page-18-4) [\[SWS\\_ANM\\_00044\]](#page-22-2) [\[SWS\\_ANM\\_00046\]](#page-22-3) [\[SWS\\_ANM\\_00047\]](#page-22-4) [\[SWS\\_ANM\\_00062\]](#page-15-2) [\[SWS\\_ANM\\_00070\]](#page-17-6)

[\[SWS\\_ANM\\_00011\]](#page-17-7) [\[SWS\\_ANM\\_00014\]](#page-17-8) [\[SWS\\_ANM\\_00015\]](#page-17-9) [\[SWS\\_ANM\\_00016\]](#page-18-2) [\[SWS\\_ANM\\_00018\]](#page-18-5) [\[SWS\\_ANM\\_00019\]](#page-18-6) [\[SWS\\_ANM\\_00020\]](#page-18-7) [\[SWS\\_ANM\\_00022\]](#page-18-8) [\[SWS\\_ANM\\_00023\]](#page-18-9) [\[SWS\\_ANM\\_00025\]](#page-19-2) [\[SWS\\_ANM\\_00086\]](#page-27-1)

[\[SWS\\_ANM\\_00024\]](#page-19-3)

[\[SWS\\_ANM\\_00031\]](#page-19-4) [\[SWS\\_ANM\\_00063\]](#page-14-1)

[\[SWS\\_ANM\\_00024\]](#page-19-3)

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

<span id="page-9-0"></span>**6 Requirements Tracing**

The following table references the requirements specified in RS Adaptive Network Management [\[4\]](#page-6-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement, or a requirement is not reported in the

table, it means that this requirement is not fulfilled by this document.

different types of communication systems which are in the scope of Autosar and support a bus

request to keep the bus awake and a service to cancel this

controller into sleep mode if there is no bus communication

time from the point where all nodes agree to go to bus sleep to the point where bus is

— AUTOSAR CONFIDENTIAL —

**Requirement Description Satisfied by**

<span id="page-9-1"></span>**[RS\_Nm\_00044]** The NM shall be applicable to

<span id="page-9-3"></span>**[RS\_Nm\_00047]** NM shall provide a service to

request.

<span id="page-9-4"></span>**[RS\_Nm\_00048]** NM shall put the communication

<span id="page-9-2"></span>**[RS\_Nm\_00050]** The NM shall provide the current state of NM

switched off.

<span id="page-9-5"></span>**[RS\_Nm\_00054]** There shall be a deterministic

10 of 30

sleep mode.

[\[SWS\\_ANM\\_00007\]](#page-17-1) [\[SWS\\_ANM\\_00013\]](#page-17-5) [\[SWS\\_ANM\\_00028\]](#page-19-5) [\[SWS\\_ANM\\_00033\]](#page-20-4) [\[SWS\\_ANM\\_00035\]](#page-20-5) [\[SWS\\_ANM\\_00040\]](#page-20-6) [\[SWS\\_ANM\\_00044\]](#page-22-2) [\[SWS\\_ANM\\_00047\]](#page-22-4) [\[SWS\\_ANM\\_00051\]](#page-24-5) [\[SWS\\_ANM\\_00081\]](#page-25-0) [\[SWS\\_ANM\\_00082\]](#page-26-2) [\[SWS\\_ANM\\_00083\]](#page-26-3) [\[SWS\\_ANM\\_00084\]](#page-27-2) [\[SWS\\_ANM\\_00085\]](#page-27-3)

[\[SWS\\_ANM\\_00037\]](#page-20-7) [\[SWS\\_ANM\\_00038\]](#page-20-8) [\[SWS\\_ANM\\_00071\]](#page-20-9)

[\[SWS\\_ANM\\_00039\]](#page-20-10)

[\[SWS\\_ANM\\_00039\]](#page-20-10) [\[SWS\\_ANM\\_00048\]](#page-23-1)

[\[SWS\\_ANM\\_00033\]](#page-20-4) [\[SWS\\_ANM\\_00034\]](#page-20-11)

[\[SWS\\_ANM\\_00034\]](#page-20-11)

[\[SWS\\_ANM\\_00067\]](#page-14-2) [\[SWS\\_ANM\\_00068\]](#page-14-3)

[\[SWS\\_ANM\\_00067\]](#page-14-2) [\[SWS\\_ANM\\_00068\]](#page-14-3)

[\[SWS\\_ANM\\_00055\]](#page-24-6) [\[SWS\\_ANM\\_00067\]](#page-14-2) [\[SWS\\_ANM\\_00068\]](#page-14-3)

[\[SWS\\_ANM\\_00066\]](#page-14-4)

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

**Requirement Description Satisfied by**

algorithm shall allow any node to integrate into an already running

the possibility to send user data

the possibility to get user data

local node identifier to the

associated with it a node identifier that is unique in the

Networking on CAN, FlexRay

contain a PNI (Partial Network

Management shall be

<span id="page-10-4"></span>**[RS\_Nm\_00150]** Specific functions of the Network

<span id="page-10-7"></span>**[RS\_Nm\_00151]** The Network Management

NM cluster

<span id="page-10-8"></span>**[RS\_Nm\_02503]** The NM API shall optionally give

<span id="page-10-9"></span>**[RS\_Nm\_02504]** The NM API shall optionally give

<span id="page-10-5"></span>**[RS\_Nm\_02505]** The NM shall optionally set the

<span id="page-10-6"></span>**[RS\_Nm\_02508]** Every node shall have

NM-message

NM-cluster

and Ethernet

Information) bit.

bit in the NM message

combined partial network request status EIRA

— AUTOSAR CONFIDENTIAL —

<span id="page-10-1"></span>**[RS\_Nm\_02517]** <Bus>Nm shall support Partial

<span id="page-10-2"></span>**[RS\_Nm\_02519]** The NM Control Bit Vector shall

<span id="page-10-3"></span>**[RS\_Nm\_02520]** <Bus>Nm shall evaluate the PNI

<span id="page-10-0"></span>**[RS\_Nm\_02522]** <Bus>Nm shall calculate the

11 of 30

configurable

<span id="page-11-0"></span>**7 Functional specification**

2) Support for partial networking

<span id="page-11-1"></span>**7.1 Architectural Overview**

To do so, the following functionalities are provided:

1) Field for requesting and releasing logical networks

Figure [7.1](#page-12-0) gives an overview of the Adaptive NM service.

networks, partial networks and physical networks.

or partial networks.

12 of 30

The Adaptive Network Management offers services that allow the applications to request the necessary network states for logical networks that can be mapped to physical

The following figure shows an overview on the interaction between State Management and Network Management as well as an example mapping between logical

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

<span id="page-12-0"></span>**Figure 7.1: Overview Of Network Management**

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

13 of 30

<span id="page-13-0"></span>**7.2 Network Management Algorithm**

system.

14 of 30

to the sleep mode.

awake by transmitting NM packets.

by the following key-requirement.

messages. c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

The AUTOSAR Adaptive NM is based on decentralized direct network management strategy, which means that every network node performs activities self-sufficient depending only on the NM packets received and/or transmitted within the communication

The AUTOSAR Adaptive NM algorithm is based on periodic NM packets, which are received by all nodes in the cluster via multicast. Reception of NM packets indicates that sending nodes want to keep the NM-cluster awake. If any node is ready to go to sleep mode, it stops sending NM packets, but as long as NM packets from other nodes are received, it postpones transition to sleep mode. Finally, if a dedicated timer elapses because no NM packets are received anymore, every node initiates transition

If any node in the NM-cluster requires bus-communication, it can keep the NM-cluster

The main concept of the AUTOSAR Adaptive NM coordination algorithm can be defined

<span id="page-13-1"></span>**[SWS\_ANM\_00001]**{DRAFT} d Every network node shall transmit periodic NM messages as long as it requires bus-communication; otherwise it shall not transmit NM

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

Logical networks are a mapped to one partial or physical network, while a partial net-

With the introduction of the State Management functional cluster, Network Management no longer receives logical network requests from applications, instead they are controlled by the State Management. State Management can split the one or more applications in multiple functions that might require network communication. Applications (or part of) would then request different functions to be activated/deactivated from State Management and then State Management would in turn, depending on configuration, request/release different logical networks. The end effect being that

**[SWS\_ANM\_00063]**{DRAFT} dEach port offered by NM shall enable control of single

<span id="page-14-4"></span>**[SWS\_ANM\_00066]**{DRAFT} dEach port shall be mapped over the manifest to the

**[SWS\_ANM\_00067]**{DRAFT} dIn case of partial networking a mapping between partial network(s) and physical network(s) needs to be configured. c*[\(RS\\_Nm\\_02517,](#page-10-1)*

**[SWS\_ANM\_00068]**{DRAFT} dIn case of no partial networking, the mapping will be done between port and physical network(s). c*[\(RS\\_Nm\\_02517,](#page-10-1) [RS\\_Nm\\_02519,](#page-10-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

works can be mapped to one or multiple physical networks.

<span id="page-14-1"></span>one or multiple physical networks are activated/deactivated.

<span id="page-14-0"></span>**7.3 NetworkControl**

logical network. c*[\(RS\\_Nm\\_00050\)](#page-9-2)*

<span id="page-14-2"></span>logical networks. c*[\(RS\\_Nm\\_02522\)](#page-10-0)*

<span id="page-14-3"></span>*[RS\\_Nm\\_02519,](#page-10-2) [RS\\_Nm\\_02520\)](#page-10-3)*

*[RS\\_Nm\\_02520\)](#page-10-3)*

15 of 30

<span id="page-15-0"></span>**7.4 Operational Modes**

ure [7.2\)](#page-16-3)

ational modes:

• Network Mode

• Bus-Sleep Mode

c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

16 of 30

• Prepare Bus-Sleep Mode

• Network Mode, see [7.4.1](#page-16-0)

• Bus-Sleep Mode, see [7.4.3](#page-19-1)

For more information check the following chapters:

And the logical network information bit will be set to 1.

These modes will not be visible to the Adaptive Application as it is.

denoted in green and error handling related transmissions in red.

• Prepare Bus-Sleep Mode, see [7.4.2](#page-19-0)

<span id="page-15-2"></span>This chapter describes the operational modes of the AUTOSAR Adaptive NM.

networking, the Nm module should additionally take care of relevant PNs.

**[SWS\_ANM\_00062]**{DRAFT} d NM shall realize the state machine mentioned in the figure described below for every physical channel separatedly.c*[\(RS\\_Nm\\_00044\)](#page-9-1)* (Fig-

Note: The state machine in Figure [7.2](#page-16-3) is applied to physical channels. In case of partial

<span id="page-15-1"></span>**[SWS\_ANM\_00004]**{DRAFT} d The AUTOSAR Adaptive NM shall contain three oper-

When the NM is in Network mode it implies that the network is requested or active.

When the NM is in Prepare Bus-Sleep or Bus-Sleep Mode, It implies that the network

The following figure shows the state diagram. Mode change related transitions are

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

is released or inactive. And the logical network information bit will be set to 0.

<span id="page-16-3"></span>**Figure 7.2: State Chart Diagram**

<span id="page-16-1"></span>**[SWS\_ANM\_00005]**{DRAFT} d The Network Mode shall consist of three internal

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

<span id="page-16-0"></span>**7.4.1 Network Mode**

• Repeat Message State

• Normal Operation State

For more information check the following chapters:

• Repeat Message State, see [7.4.1.1](#page-17-0)

• Normal Operation State, see [7.4.1.2](#page-18-0)

<span id="page-16-2"></span>• Ready Sleep State, see [7.4.1.3](#page-18-1)

• Ready Sleep State

c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

states:

17 of 30

**[SWS\_ANM\_00006]**{DRAFT} d When the Network Mode is entered from Bus-Sleep Mode or Prepare Bus-Sleep Mode, by default, the Repeat Message State shall be

<span id="page-17-1"></span>**[SWS\_ANM\_00007]**{DRAFT} d When the Network Mode is entered, the NM-Timeout Timer shall be started with the value NmTimeoutTime. c*[\(RS\\_Nm\\_00044,](#page-9-1)*

<span id="page-17-2"></span>**[SWS\_ANM\_00008]**{DRAFT} d Upon successful reception of a NM message in Network Mode, the NM-Timeout Timer shall be restarted with the value NmTimeoutTime.

**[SWS\_ANM\_00009]**{DRAFT} d Upon successful transmission of a NM message in Network Mode, the NM-Timeout Timer shall be restarted with the value NmTimeout-

The Repeat Message State ensures, that any transition from Bus-Sleep or Prepare Bus-Sleep to the Network Mode becomes visible for the other nodes on the network.

**[SWS\_ANM\_00011]**{DRAFT} d When the Repeat Message State of Network Mode is entered from Bus-Sleep Mode, Prepare-Bus-Sleep Mode or from within Network Mode (Normal Operation State or Ready Sleep State) transmission of NM messages shall be

<span id="page-17-4"></span>**[SWS\_ANM\_00012]**{DRAFT} d When the NM-Timeout Timer expires in the Repeat

<span id="page-17-5"></span>**[SWS\_ANM\_00013]**{DRAFT} d The NM shall stay in the Repeat Message State for a configurable amount of time determined by the NmRepeatMessageTime; after that

<span id="page-17-8"></span>**[SWS\_ANM\_00014]**{DRAFT} d When Repeat Message State is left, the Normal Operation State shall be entered, if the network has been requested. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

<span id="page-17-9"></span>**[SWS\_ANM\_00015]**{DRAFT} d When Repeat Message State is left, the Ready Sleep

<span id="page-17-6"></span>**[SWS\_ANM\_00070]**{DRAFT} d The Repeat Message State of Network Mode is entered from Bus-Sleep Mode or Prepare-Bus-Sleep Mode by default, when a logical network is requested using RequestNetwork method and the NM module shall trans-

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

Message State, the NM-Timeout Timer shall be restarted. c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

time the Repeat Message State shall be left. c*[\(RS\\_Nm\\_00044,](#page-9-1) [RS\\_Nm\\_00150\)](#page-10-4)*

State shall be entered, if the network has been released. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

<span id="page-17-7"></span>Additionally, it ensures that any node stays active for a minimum amount of time.

entered. c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

*[RS\\_Nm\\_00150\)](#page-10-4)*

<span id="page-17-3"></span>c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

Time. c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

<span id="page-17-0"></span>**7.4.1.1 Repeat Message State**

(re-) started. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

mit a NM message immediately.

c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

18 of 30

<span id="page-18-0"></span>**7.4.1.2 Normal Operation State**

<span id="page-18-3"></span>*[\(RS\\_Nm\\_00047,](#page-9-3) [RS\\_Nm\\_00044\)](#page-9-1)*

*[\(RS\\_Nm\\_00047\)](#page-9-3)*

<span id="page-18-7"></span>awake.

<span id="page-18-1"></span>**7.4.1.3 Ready Sleep State**

stopped. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

implementation-specific.

19 of 30

shall be entered. c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

<span id="page-18-9"></span>State shall be entered. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

<span id="page-18-2"></span>long as the network functionality is required.

state shall be entered. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

The Normal Operation State ensures that any node can keep the NM-cluster awake as

**[SWS\_ANM\_00016]**{DRAFT} d When the Normal Operation State is entered from Ready Sleep State, transmission of NM messages shall be started immediately. c

**[SWS\_ANM\_00017]**{DRAFT} d When the NM-Timeout Timer expires in the Normal

<span id="page-18-5"></span>**[SWS\_ANM\_00018]**{DRAFT} d When the network is released and the current state is Normal Operation State, the Normal Operation State shall be left and the Ready Sleep

<span id="page-18-6"></span>**[SWS\_ANM\_00019]**{DRAFT} d If Repeat Message Request Bit (set in the CBV of the received NM message) is received in the Normal Operation State, the Normal Operation State shall be left and the Repeat Message State shall be entered. c

The Ready Sleep State ensures that any node in the NM-cluster waits with the transition to the Prepare Bus-Sleep Mode as long as any other node keeps the NM-cluster

**[SWS\_ANM\_00020]**{DRAFT} d When the Ready Sleep State is entered from Repeat Message State or Normal Operation State, transmission of NM messages shall be

<span id="page-18-4"></span>**[SWS\_ANM\_00021]**{DRAFT} d When the NM-Timeout Timer expires in the Ready Sleep State, the Ready Sleep State shall be left and the Prepare Bus-Sleep Mode

<span id="page-18-8"></span>**[SWS\_ANM\_00022]**{DRAFT} d When the network is requested and the current state is the Ready Sleep State, the Ready Sleep State shall be left and the Normal Operation

**[SWS\_ANM\_00023]**{DRAFT} d If Repeat Message Request Bit (set in the CBV of the received NM message) is received in the Ready Sleep State, the Ready Sleep State

**Note:** Handling of multiple transition conditions which might arise at the same time (e.g. NM-Timeout timer expires vs. network is requested) is considered to be

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

shall be left and the Repeat Message State shall be entered. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

Operation State, the NM-Timeout Timer shall be restarted. c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

The purpose of the Prepare Bus Sleep state is to ensure that all nodes have time to stop their network activity before the Bus Sleep state is entered. Bus activity is calmed down (i.e. queued messages are transmitted in order to empty all TX-buffers) and

**[SWS\_ANM\_00024]**{DRAFT} d The NM shall stay in the Prepare Bus-Sleep Mode for an amount of time determined by the NmWaitBusSleepTime; after that time, the Prepare Bus-Sleep Mode shall be left and the Bus-Sleep Mode shall be entered. c

**[SWS\_ANM\_00025]**{DRAFT} d Upon successful reception of a NM message in the Prepare Bus-Sleep Mode, the Prepare Bus-Sleep Mode shall be left and the Network Mode shall be entered; by default, the Repeat Message State is entered. c

Rationale: Other nodes in the cluster are still in Prepare Bus-Sleep Mode; in the exceptional situation described above, transition into the Bus-Sleep Mode shall be avoided

The purpose of the Bus-Sleep state is to reduce power consumption in the node, when no messages are to be exchanged. Transmission and reception capabilities can be

If a configurable amount of time determined by NmTimeoutTime + NmWaitBus-SleepTime is identically configured for all nodes in the network management cluster, all nodes in the network management cluster that are coordinated with use of the AUTOSAR NM algorithm perform the transition into the Bus-Sleep Mode at approxi-

**[SWS\_ANM\_00028]**{DRAFT} d If bus communication is released and there are no NM messages on the bus for a configurable amount of time, determined by NmTimeoutTime + NmWaitBusSleepTime, transition into the Bus-Sleep Mode shall be per-

<span id="page-19-4"></span>**[SWS\_ANM\_00031]**{DRAFT} d In the Bus-Sleep Mode the corresponding bit of NetworkState BitVector, which represents the relevant logical network, shall be 0. c

Note: In Bus-Sleep Mode, it is assumed that all nodes in a cluster are in this state. Typically, all nodes request the communication approximately at the same time by a

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

<span id="page-19-3"></span>finally there is no activity on the bus in the Prepare Bus-Sleep Mode.

and bus-communication shall be restored as fast as possible.

<span id="page-19-0"></span>**7.4.2 Prepare Bus-Sleep Mode**

<span id="page-19-2"></span>*[\(RS\\_Nm\\_00048,](#page-9-4) [RS\\_Nm\\_00054\)](#page-9-5)*

*[\(RS\\_Nm\\_00047\)](#page-9-3)*

<span id="page-19-1"></span>**7.4.3 Bus-Sleep Mode**

<span id="page-19-5"></span>mately the same time.

*[\(RS\\_Nm\\_00050\)](#page-9-2)*

20 of 30

switched off if supported by hardware.

formed from the Network Mode. c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

common trigger, for instance a wake-up line.

<span id="page-20-0"></span>**7.5 Message Format**

<span id="page-20-1"></span>**7.5.1 Source Node Identifier**

<span id="page-20-2"></span>**7.5.2 Control Bit Vector**

<span id="page-20-5"></span>Bit Vector.

c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

<span id="page-20-3"></span>**7.5.3 User Data**

<span id="page-20-6"></span>*[RS\\_Nm\\_02504\)](#page-10-9)*

21 of 30

0). c*[\(RS\\_Nm\\_00150,](#page-10-4) [RS\\_Nm\\_02505\)](#page-10-5)*

to Off. c*[\(RS\\_Nm\\_02508,](#page-10-6) [RS\\_Nm\\_02505\)](#page-10-5)*

in the transmitted NM message. c*[\(RS\\_Nm\\_00151\)](#page-10-7)*

to 0 in the transmitted NM message. c*[\(RS\\_Nm\\_00151\)](#page-10-7)*

mitted NM message. c*[\(RS\\_Nm\\_00151\)](#page-10-7)*

the NM message. c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

defined by NmUserDataLength.

Message Layout is shown in [\[3\]](#page-6-5), chapter 5.1.

Note: As mentioned in [\[3\]](#page-6-5), the length of an NM packet shall not exceed the MTU

<span id="page-20-4"></span>**[SWS\_ANM\_00033]**{DRAFT} d The location of the source node identifier shall be configurable using NmPduNidPosition, to position Byte 0 or Byte 1 or Off (default: Byte

<span id="page-20-11"></span>**[SWS\_ANM\_00034]**{DRAFT} d The source node identifier shall be set with configurable Node-Id value NmNodeId unless the location of the source node identifier is set

The format (bit-layout) and definition of the CBV is shown in [\[3\]](#page-6-5), chapter 5.1.2 Control

**[SWS\_ANM\_00035]**{DRAFT} d The location of the Control Bit Vector shall be configurable using NmPduCbvPosition, to position Byte 0 or Byte 1 or Off (default: Byte 1).

<span id="page-20-7"></span>**[SWS\_ANM\_00037]**{DRAFT} d Repeat Message Request Bit shall always be set to 0

<span id="page-20-8"></span>**[SWS\_ANM\_00038]**{DRAFT} d Active Wakeup Bit shall always be set to 0 in the trans-

<span id="page-20-9"></span>**[SWS\_ANM\_00071]**{DRAFT} d NM Coordinator Sleep Ready Bit shall always be set

<span id="page-20-10"></span>**[SWS\_ANM\_00039]**{DRAFT} d It shall be possible to enable or disable the support of NM user data, using parameter NmUserDataEnabled c*[\(RS\\_Nm\\_02503,](#page-10-8)*

**[SWS\_ANM\_00040]**{DRAFT} d If NM user data is configured it will be sent always in

Note: the range (in bytes) that contains the user data in the received NM message is

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

(Maximum Transmission Unit) of the underlying physical transport layer.

Note: UserData does not include the PNI in case the Partial Networking is active.

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

Received and Transmitted UserData does not overlap with the PNI.

22 of 30

<span id="page-22-0"></span>**7.6 Nm Transmission**

<span id="page-22-2"></span>"Normal Operation State".

<span id="page-22-3"></span>*[RS\\_Nm\\_00150\)](#page-10-4)*

c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

23 of 30

<span id="page-22-1"></span>**7.6.1 Transmission Scheduling**

Note: The periodic transmission mode is used in the "Repeat Message State" and

**[SWS\_ANM\_00044]**{DRAFT} d If the Repeat Message State is entered ([\[SWS\\_ANM\\_00070\]](#page-17-6)), the transmission of NM message shall be delayed by NmMsgCycleOffset after entering the Repeat Message State. c*[\(RS\\_Nm\\_00044,](#page-9-1)*

**[SWS\_ANM\_00046]**{DRAFT} d If transmission of NM messages has been started and the NM Message Cycle Timer expires, a NM message transmission shall be initiated.

<span id="page-22-4"></span>**[SWS\_ANM\_00047]**{DRAFT} d If the NM Message Cycle Timer expires it shall be

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

restarted with NmMsgCycleTime. c*[\(RS\\_Nm\\_00044,](#page-9-1) [RS\\_Nm\\_00150\)](#page-10-4)*

<span id="page-23-1"></span>**[SWS\_ANM\_00048]**{DRAFT} d The NM shall invoke the user data notification every time a changed user data information has been received in the NM message. c

**Note**: A change in the user data implies that at least 1 Bit within the received user data has changed its value. User data information can be changed by any node within the

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

<span id="page-23-0"></span>**7.7 Nm Reception**

*[\(RS\\_Nm\\_02504\)](#page-10-9)*

physical network.

24 of 30

<span id="page-24-0"></span>**7.8 Partial Networking**

<span id="page-24-1"></span>**7.8.1 Partial Network State Machine**

<span id="page-24-2"></span>**7.8.2 Rx Handling of NM messages**

module still will process the user data information.

to be ensured by configuration in the respective platform.

<span id="page-24-3"></span>**7.8.3 Tx Handling of NM messages**

<span id="page-24-4"></span>**7.8.4 NM message Filter Algorithm**

dling of Tx NM messages" of [\[3\]](#page-6-5).

<span id="page-24-5"></span>NmPnEnabled

*[\(RS\\_Nm\\_00150\)](#page-10-4)*

c*[\(RS\\_Nm\\_02520\)](#page-10-3)*

• PN Info Offset = 3

• PN Info Length = 2

Example:

25 of 30

The partial network state machine mentioned in Figure [7.1](#page-12-0) is supposed to be implementation specific. Note: Although beeing implementation specific, the implemented

Note : Reception Handling of PN Information as described in [\[3\]](#page-6-5) is switched on/off by

**[SWS\_ANM\_00051]**{DRAFT} d If NmPnEnabled is TRUE and the PNI bit in the received NM message is 1, the NM shall update the value of the associated NetworkCurrentState, every time a BitVector has been received in the NM message that leads to a change in the actual request state of a relevant PN or a channel to true. c

Note: If NmPnEnabled is TRUE and the PNI bit in the received NM message is 0, NM

Note: PnResetTime specified in [\[3\]](#page-6-5) shall be configured by NmPnResetTime. Note: NmPnResetTime shall be configured to a value greater than NmMsgCycleTime.

Note: NmPnEnabled enable/disable the PNI transmission as specified in chapter "Han-

Note: The usage of the CBV is mandatory in case Partial Networking is used. This has

<span id="page-24-6"></span>**[SWS\_ANM\_00055]**{DRAFT} d The range (in bytes) that contains the PN request information (PN Info Range) in the received NM message shall be defined by PN Info Offset (NmPnInfoOffset) starting from byte 0 and PN Info Length (NmPnInfoLength).

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

behaviour shall conform to the Partial Networking requirements described in [\[3\]](#page-6-5).

In the above example only Byte 3 and Byte 4 of the NM message contain PN request

Note: every bit of the PN Info Range represents one Partial Network. If the bit is set to 1 the Partial Network is requested. If the bit is set to 0 there is no request for this PN.

<span id="page-25-0"></span>**[SWS\_ANM\_00081]**{DRAFT} d The Nm shall optionally filter out messages containing PN request information if they do not contain at least one bit set to 1 that corresponds to a pnc that is configured for this ECU. c*[\(RS\\_Nm\\_00150\)](#page-10-4)* Note: When activated the Nm Message Filter Algorithm will filter out any Nm Message not containing at least one relevant PN beeing requested (its Bit in the PN vector set to 1). Note: (Independent)

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

Message Filter Mask like in Classic Platform is currently not forseen.

information.

26 of 30

The Network Management does not contain any APIs. All the functionality is pro-

The services provided by Network Management are not intended to be used by ap-

**Table 9.1: Port - NetworkState\_{NetworkHandle}**

<span id="page-26-4"></span>**Table 9.2: Service Interfaces - NetworkState**

**Table 9.3: Service Interface NetworkState - Field: NetworkCurrentState**

**Table 9.4: Service Interface NetworkState - Field: NetworkRequestedState**

<span id="page-26-2"></span>**[SWS\_ANM\_00082]**{DRAFT} d For each configured [NmNetworkHandle](#page-29-1) one instance/port of the service interface NetworkState shall be created. c

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

*Description* Request or Release PNC / VLAN / Physical Network to get active or to release

plications. Requests for networks shall be received from State Management.

*Description* Provides information about network status per NetworkHandle. Intended to be only used by State

*Variation* **FOR** NetworkHandle **:** MODEL**.**filterType**(**"

*Kind* ProvidedPort *Interface* [NetworkState](#page-26-4)

<span id="page-26-0"></span>**8 API specification**

<span id="page-26-1"></span>**9 Service Interfaces**

*Name* NetworkState\_{NetworkHandle}

Management!

*Name* NetworkState *NameSpace* ara::nm

*Name* NetworkCurrentState

*Name* NetworkRequestedState

*Type* bool *HasGetter* true *HasNotifier* true *HasSetter* false

*Type* bool *HasGetter* true *HasNotifier* true *HasSetter* true

<span id="page-26-3"></span>*[\(RS\\_Nm\\_00150\)](#page-10-4)*

27 of 30

Fields

NetworkHandle"**);**

*Description* PNC / VLAN / Physical Network is currently active or not

vided via Services.

**[SWS\_ANM\_00083]**{DRAFT} d The value of the field NetworkCurrentState shall be true if all PNCs, VLANs and/or physical channels associated to this instance of the NetworkState service are in FULL\_COM. Otherwise the value shall be false. c

Note: The consequence of [\[SWS\\_ANM\\_00083\]](#page-26-3) is, that a lowest wins strategy is ap-

<span id="page-27-2"></span>**[SWS\_ANM\_00084]**{DRAFT} d Network Management shall consider each PNC, VLAN and/or physical channel as internally requested that is associated to an instance of the service NetworkState and the value of the field NetworkRequestedState

Note:The consequence of [\[SWS\\_ANM\\_00084\]](#page-27-2) is, that a highest wins strategy is applied, that means that if in any instance of the NetworkState Service the field NetworkRequestedState is set to true the target state of the associated

**[SWS\_ANM\_00085]**{DRAFT} d Network Management shall bring (or keep) all networks/physical channels to FULL\_COM that are either internally requested or externally

<span id="page-27-1"></span>**[SWS\_ANM\_00086]**{DRAFT} d A PNC is in FULL\_COM, if all physical channels, to

The following chapter summarizes the configuration parameters referred in this speci-

NmTimeoutTime Network Timeout for NM packets. It denotes the time in [s] how

NmMsgCycleTime Period of a NM-message. It determines the periodic rate and is

NmRepeatMessageTime Timeout for Repeat Message State. It defines the time in seconds

NmWaitBusSleepTime Timeout for bus calm down phase. It denotes the time in [s] how

NmMsgCycleOffset Time offset in the periodic transmission node. It determines the

NmPduNidPosition Defines the position of the source node identifier within the NM

— AUTOSAR CONFIDENTIAL —

message.

start delay of the transmission.

the basis for transmit scheduling.

Prepare Bus-Sleep Mode shall take place.

long the NM shall stay in the Network Mode before transition into

how long the NM shall stay in the Repeat Message State.

transition into Bus-Sleep Mode shall take place.

long the NM shall stay in the Prepare Bus-Sleep Mode before

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

*[\(RS\\_Nm\\_00150\)](#page-10-4)*

has the value true. c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

requested. c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

<span id="page-27-3"></span>PNC/VLAN/channel(s) is Network Mode.

which it is mapped, are in FULL\_COM. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

<span id="page-27-0"></span>**10 Configuration parameters**

**Parameter Description**

plied.

fication.

28 of 30

NmPduCbvPosition Defines the position of the control bit vector within the NM mes-

NmPnInfoLength Specifies the length (in bytes) of the PN request information in the NM message.

NmPnInfoOffset Specifies the offset (in bytes) of the PN request information in the

NmUserDataLength Specifies the length (in bytes) of the user data information in the

NmPnEnabled Enables or disables support of partial networking. false: Partial

NmPnResetTime Specifies the runtime of the reset timer in seconds. This reset

**Table 10.1: Configuration parameters**

Note: The implementer should handle the above-mentioned configuration themselves (eg: as an included header file), as these configuration are not linked to the manifest

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

config parameter.

NM message. User data excludes the PN information.

networking Range not supported true: Partial networking sup-

time is valid for the reset of PN requests by received messages. The value shall be the same for every channel. Thus it is a global

NM message.

ported.

NmNodeId Specifies the Node Identification of this NM node.

file in this release of the specification

29 of 30

NmUserDataEnabled Enables or disables support of user data information.

sage.

<span id="page-29-0"></span>**A Mentioned Class Tables**

<span id="page-29-1"></span>Implementation

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Class* **NmNetworkHandle**

*Base ARObject*, *Referrable*

vlan EthernetCommunication Connector

30 of 30

meta-classes mentioned in the context of this document.

For the sake of completeness, this chapter contains a set of class tables representing

partialNetwork PncMappingIdent \* ref Reference to a Partial Network that is included in the Nm

**Table A.1: NmNetworkHandle**

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

NetworkHandle. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Handle.

\* ref Reference to a VLAN that is included in the NmNetwork

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

*Note* Group of partialNetworks and/or VLANs that can be controlled collectively.