• Updated interaction with State

• Removed APIs and Services (interaction is done via SM) • Temporary removed user data

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

access to applications

Management

• Initial relase

**Document Title** Specification of Network

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 898

**Document Status** Final

**Part of Standard Release** 18-10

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

[8 API specification](#page-25-0) 26

[9 Service Interfaces](#page-25-1) 26

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

[7.1 Architectural Overview](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2 Network Management Algorithm](#page-12-0) . . . . . . . . . . . . . . . . . . . . . 13 [7.3 NetworkControl](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.4 Operational Modes](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4.1 Network Mode](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.4.1.1 Repeat Message State](#page-16-0) . . . . . . . . . . . . . . . . . 17 [7.4.1.2 Normal Operation State](#page-17-0) . . . . . . . . . . . . . . . . 18 [7.4.1.3 Ready Sleep State](#page-17-1) . . . . . . . . . . . . . . . . . . . 18 [7.4.2 Prepare Bus-Sleep Mode](#page-18-0) . . . . . . . . . . . . . . . . . . . . 19 [7.4.3 Bus-Sleep Mode](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.5 Message Format](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.5.1 Source Node Identifier](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . 20 [7.5.2 Control Bit Vector](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.5.3 User Data](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.6 Nm Transmission](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.6.1 Transmission Scheduling](#page-21-1) . . . . . . . . . . . . . . . . . . . . 22 [7.7 Nm Reception](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.8 Partial Networking](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.8.1 Partial Network State Machine](#page-23-1) . . . . . . . . . . . . . . . . . 24 [7.8.2 Rx Handling of NM messages](#page-23-2) . . . . . . . . . . . . . . . . . 24 [7.8.3 Tx Handling of NM messages](#page-23-3) . . . . . . . . . . . . . . . . . 24 [7.8.4 NM message Filter Algorithm](#page-23-4) . . . . . . . . . . . . . . . . . . 24

[3.1 Input documents](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2 Related specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Applicability to car domains](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . 8

[5.1 Platform dependencies](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.2 Protocol layer dependencies](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

3 of 30

[10 Configuration parameters](#page-26-0) 27

[A Interfaces to other Functional Clusters \(informative\)](#page-28-0) 29

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

4 of 30

[A.1 Overview](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [A.2 Interface Tables](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [A.2.1 Network Request/Release](#page-28-3) . . . . . . . . . . . . . . . . . . . 29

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

— AUTOSAR CONFIDENTIAL —

Vector and the Source Node Identifier.

network node, node and NM node are used with the same mean-

User Data, Partial Network Information as well as the Control Bit

header in addition to a NM message. Please note that adaptive network management is currently only supported for Ethernet.

Repeat Message Bit set in the Control Bit Vector of a received

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

work Management that are not included in the AUTOSAR glossary [\[1\]](#page-6-3).

API Application Programming Interface

CM Communication Management

<span id="page-5-1"></span>MTU Maximum Transmission Unit NM Network Management

PNI Partial Network Information UDP User Datagram Protocol

Bus communication Communication on the physical medium

PN communication Communication during partial network operation

NM message.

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

chapter [7.3](#page-13-0) is not available in the manifest.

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

[\[SWS\\_ANM\\_00001\]](#page-12-1) [\[SWS\\_ANM\\_00004\]](#page-14-1) [\[SWS\\_ANM\\_00005\]](#page-15-1) [\[SWS\\_ANM\\_00006\]](#page-15-2) [\[SWS\\_ANM\\_00007\]](#page-16-1) [\[SWS\\_ANM\\_00008\]](#page-16-2) [\[SWS\\_ANM\\_00009\]](#page-16-3) [\[SWS\\_ANM\\_00012\]](#page-16-4) [\[SWS\\_ANM\\_00013\]](#page-16-5) [\[SWS\\_ANM\\_00016\]](#page-17-2) [\[SWS\\_ANM\\_00017\]](#page-17-3) [\[SWS\\_ANM\\_00021\]](#page-17-4) [\[SWS\\_ANM\\_00044\]](#page-21-2) [\[SWS\\_ANM\\_00046\]](#page-21-3) [\[SWS\\_ANM\\_00047\]](#page-21-4) [\[SWS\\_ANM\\_00062\]](#page-14-2) [\[SWS\\_ANM\\_00070\]](#page-16-6)

[\[SWS\\_ANM\\_00011\]](#page-16-7) [\[SWS\\_ANM\\_00014\]](#page-16-8) [\[SWS\\_ANM\\_00015\]](#page-16-9) [\[SWS\\_ANM\\_00016\]](#page-17-2) [\[SWS\\_ANM\\_00018\]](#page-17-5) [\[SWS\\_ANM\\_00019\]](#page-17-6) [\[SWS\\_ANM\\_00020\]](#page-17-7) [\[SWS\\_ANM\\_00022\]](#page-17-8) [\[SWS\\_ANM\\_00023\]](#page-17-9) [\[SWS\\_ANM\\_00025\]](#page-18-2)

[\[SWS\\_ANM\\_00024\]](#page-18-3)

[\[SWS\\_ANM\\_00031\]](#page-18-4) [\[SWS\\_ANM\\_00063\]](#page-13-1)

[\[SWS\\_ANM\\_00024\]](#page-18-3)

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

[\[SWS\\_ANM\\_00007\]](#page-16-1) [\[SWS\\_ANM\\_00013\]](#page-16-5) [\[SWS\\_ANM\\_00028\]](#page-18-5) [\[SWS\\_ANM\\_00033\]](#page-19-4) [\[SWS\\_ANM\\_00035\]](#page-19-5) [\[SWS\\_ANM\\_00040\]](#page-19-6) [\[SWS\\_ANM\\_00044\]](#page-21-2) [\[SWS\\_ANM\\_00047\]](#page-21-4) [\[SWS\\_ANM\\_00051\]](#page-23-5) [\[SWS\\_ANM\\_00077\]](#page-23-6) [\[SWS\\_ANM\\_00081\]](#page-24-0)

[\[SWS\\_ANM\\_00037\]](#page-19-7) [\[SWS\\_ANM\\_00038\]](#page-19-8) [\[SWS\\_ANM\\_00071\]](#page-19-9)

[\[SWS\\_ANM\\_00039\]](#page-19-10)

[\[SWS\\_ANM\\_00039\]](#page-19-10) [\[SWS\\_ANM\\_00048\]](#page-22-1)

[\[SWS\\_ANM\\_00033\]](#page-19-4) [\[SWS\\_ANM\\_00034\]](#page-19-11)

[\[SWS\\_ANM\\_00034\]](#page-19-11)

[\[SWS\\_ANM\\_00067\]](#page-13-2) [\[SWS\\_ANM\\_00068\]](#page-13-3)

[\[SWS\\_ANM\\_00067\]](#page-13-2) [\[SWS\\_ANM\\_00068\]](#page-13-3)

[\[SWS\\_ANM\\_00055\]](#page-23-7) [\[SWS\\_ANM\\_00067\]](#page-13-2) [\[SWS\\_ANM\\_00068\]](#page-13-3)

[\[SWS\\_ANM\\_00066\]](#page-13-4)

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

Figure [7.1](#page-11-2) gives an overview of the Adaptive NM service.

networks, partial networks and physical networks.

or partial networks.

12 of 30

The Adaptive Network Management offers services that allow the applications to request the necessary network states for logical networks that can be mapped to physical

The following figure shows an overview on the interaction between State Management and Network Management as well as an example mapping between logical

<span id="page-11-2"></span>**Figure 7.1: Overview Of Network Management**

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

<span id="page-12-0"></span>**7.2 Network Management Algorithm**

system.

to the sleep mode.

*[\(RS\\_Nm\\_00044\)](#page-9-1)*

13 of 30

awake by transmitting NM packets.

by the following key-requirement.

The AUTOSAR Adaptive NM is based on decentralized direct network management strategy, which means that every network node performs activities self-sufficient depending only on the NM packets received and/or transmitted within the communication

The AUTOSAR Adaptive NM algorithm is based on periodic NM packets, which are received by all nodes in the cluster via multicast. Reception of NM packets indicates that sending nodes want to keep the NM-cluster awake. If any node is ready to go to sleep mode, it stops sending NM packets, but as long as NM packets from other nodes are received, it postpones transition to sleep mode. Finally, if a dedicated timer elapses because no NM packets are received anymore, every node initiates transition

If any node in the NM-cluster requires bus-communication, it can keep the NM-cluster

The main concept of the AUTOSAR Adaptive NM coordination algorithm can be defined

<span id="page-12-1"></span>**[SWS\_ANM\_00001]** d Every network node shall transmit periodic NM messages as long as it requires bus-communication; otherwise it shall not transmit NM messages. c

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

Logical networks are a mapped to one partial or physical network, while a partial net-

With the introduction of the State Management functional cluster, Network Management no longer receives logical network requests from applications, instead they are controlled by the State Management. State Management can split the one or more applications in multiple functions that might require network communication. Applications (or part of) would then request different functions to be activated/deactivated from State Management and then State Management would in turn, depending on configuration, request/release different logical networks. The end effect being that

**[SWS\_ANM\_00063]** dEach port offered by NM shall enable control of single logical

<span id="page-13-4"></span>**[SWS\_ANM\_00066]** dEach port shall be mapped over the manifest to the logical net-

**[SWS\_ANM\_00067]** dIn case of partial networking a mapping between partial network(s) and physical network(s) needs to be configured. c*[\(RS\\_Nm\\_02517,](#page-10-1)*

**[SWS\_ANM\_00068]** dIn case of no partial networking, the mapping will be done between port and physical network(s). c*[\(RS\\_Nm\\_02517,](#page-10-1) [RS\\_Nm\\_02519,](#page-10-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

works can be mapped to one or multiple physical networks.

<span id="page-13-1"></span>one or multiple physical networks are activated/deactivated.

<span id="page-13-0"></span>**7.3 NetworkControl**

network. c*[\(RS\\_Nm\\_00050\)](#page-9-2)*

<span id="page-13-2"></span>works. c*[\(RS\\_Nm\\_02522\)](#page-10-0)*

*[RS\\_Nm\\_02520\)](#page-10-3)*

14 of 30

<span id="page-13-3"></span>*[RS\\_Nm\\_02519,](#page-10-2) [RS\\_Nm\\_02520\)](#page-10-3)*

<span id="page-14-0"></span>**7.4 Operational Modes**

modes:

15 of 30

• Network Mode

• Bus-Sleep Mode

c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

• Prepare Bus-Sleep Mode

• Network Mode, see [7.4.1](#page-15-0)

• Bus-Sleep Mode, see [7.4.3](#page-18-1)

For more information check the following chapters:

And the logical network information bit will be set to 1.

• Prepare Bus-Sleep Mode, see [7.4.2](#page-18-0)

<span id="page-14-2"></span>This chapter describes the operational modes of the AUTOSAR Adaptive NM.

tioned in the figure described below.c*[\(RS\\_Nm\\_00044\)](#page-9-1)* (Figure [7.2\)](#page-15-3)

These modes will not be visible to the Adaptive Application as it is.

denoted in green and error handling related transmissions in red.

<span id="page-14-1"></span>networking, the Nm module should additionally take care of relevant PNs.

**[SWS\_ANM\_00062]** d Each NM Service instance shall realize the state machine men-

Note: The state machine in Figure [7.2](#page-15-3) is applied to physical channels. In case of partial

**[SWS\_ANM\_00004]** d The AUTOSAR Adaptive NM shall contain three operational

When the NM is in Network mode it implies that the network is requested or active.

When the NM is in Prepare Bus-Sleep or Bus-Sleep Mode, It implies that the network

The following figure shows the state diagram. Mode change related transitions are

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

is released or inactive. And the logical network information bit will be set to 0.

<span id="page-15-3"></span>**Figure 7.2: State Chart Diagram**

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

<span id="page-15-1"></span>**[SWS\_ANM\_00005]** d The Network Mode shall consist of three internal states:

<span id="page-15-0"></span>**7.4.1 Network Mode**

• Repeat Message State

• Normal Operation State

For more information check the following chapters:

• Repeat Message State, see [7.4.1.1](#page-16-0)

• Normal Operation State, see [7.4.1.2](#page-17-0)

<span id="page-15-2"></span>• Ready Sleep State, see [7.4.1.3](#page-17-1)

• Ready Sleep State

c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

16 of 30

**[SWS\_ANM\_00006]** d When the Network Mode is entered from Bus-Sleep Mode or Prepare Bus-Sleep Mode, by default, the Repeat Message State shall be entered. c

**[SWS\_ANM\_00007]** d When the Network Mode is entered, the NM-Timeout Timer shall be started with the value NmTimeoutTime. c*[\(RS\\_Nm\\_00044,](#page-9-1) [RS\\_Nm\\_00150\)](#page-10-4)*

<span id="page-16-2"></span>**[SWS\_ANM\_00008]** d Upon successful reception of a NM message in Network Mode, the NM-Timeout Timer shall be restarted with the value NmTimeoutTime. c

**[SWS\_ANM\_00009]** d Upon successful transmission of a NM message in Network Mode, the NM-Timeout Timer shall be restarted with the value NmTimeoutTime. c

The Repeat Message State ensures, that any transition from Bus-Sleep or Prepare Bus-Sleep to the Network Mode becomes visible for the other nodes on the network.

**[SWS\_ANM\_00011]** d When the Repeat Message State of Network Mode is entered from Bus-Sleep Mode, Prepare-Bus-Sleep Mode or from within Network Mode (Normal Operation State or Ready Sleep State) transmission of NM messages shall be (re-)

<span id="page-16-4"></span>**[SWS\_ANM\_00012]** d When the NM-Timeout Timer expires in the Repeat Message

**[SWS\_ANM\_00013]** d The NM shall stay in the Repeat Message State for a configurable amount of time determined by the NmRepeatMessageTime; after that time the

<span id="page-16-8"></span>**[SWS\_ANM\_00014]** d When Repeat Message State is left, the Normal Operation State

<span id="page-16-9"></span>**[SWS\_ANM\_00015]** d When Repeat Message State is left, the Ready Sleep State

**[SWS\_ANM\_00070]** d The Repeat Message State of Network Mode is entered from Bus-Sleep Mode or Prepare-Bus-Sleep Mode by default, when a logical network is requested using RequestNetwork method and the NM module shall transmit a NM

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

<span id="page-16-5"></span>State, the NM-Timeout Timer shall be restarted. c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

Repeat Message State shall be left. c*[\(RS\\_Nm\\_00044,](#page-9-1) [RS\\_Nm\\_00150\)](#page-10-4)*

shall be entered, if the network has been requested. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

<span id="page-16-6"></span>shall be entered, if the network has been released. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

<span id="page-16-7"></span>Additionally, it ensures that any node stays active for a minimum amount of time.

<span id="page-16-1"></span>*[\(RS\\_Nm\\_00044\)](#page-9-1)*

<span id="page-16-3"></span>*[\(RS\\_Nm\\_00044\)](#page-9-1)*

*[\(RS\\_Nm\\_00044\)](#page-9-1)*

<span id="page-16-0"></span>**7.4.1.1 Repeat Message State**

started. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

message immediately.

c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

17 of 30

<span id="page-17-0"></span>**7.4.1.2 Normal Operation State**

shall be entered. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

<span id="page-17-1"></span>**7.4.1.3 Ready Sleep State**

<span id="page-17-7"></span>awake.

<span id="page-17-4"></span>*[\(RS\\_Nm\\_00047\)](#page-9-3)*

c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

implementation-specific.

18 of 30

State shall be entered. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

<span id="page-17-3"></span>*[RS\\_Nm\\_00044\)](#page-9-1)*

<span id="page-17-2"></span>long as the network functionality is required.

The Normal Operation State ensures that any node can keep the NM-cluster awake as

**[SWS\_ANM\_00016]** d When the Normal Operation State is entered from Ready Sleep State, transmission of NM messages shall be started immediately. c*[\(RS\\_Nm\\_00047,](#page-9-3)*

**[SWS\_ANM\_00017]** d When the NM-Timeout Timer expires in the Normal Operation

<span id="page-17-5"></span>**[SWS\_ANM\_00018]** d When the network is released and the current state is Normal Operation State, the Normal Operation State shall be left and the Ready Sleep state

<span id="page-17-6"></span>**[SWS\_ANM\_00019]** d If Repeat Message Request Bit (set in the CBV of the received NM message) is received in the Normal Operation State, the Normal Operation State

The Ready Sleep State ensures that any node in the NM-cluster waits with the transition to the Prepare Bus-Sleep Mode as long as any other node keeps the NM-cluster

**[SWS\_ANM\_00020]** d When the Ready Sleep State is entered from Repeat Message State or Normal Operation State, transmission of NM messages shall be stopped. c

**[SWS\_ANM\_00021]** d When the NM-Timeout Timer expires in the Ready Sleep State, the Ready Sleep State shall be left and the Prepare Bus-Sleep Mode shall be entered.

<span id="page-17-8"></span>**[SWS\_ANM\_00022]** d When the network is requested and the current state is the Ready Sleep State, the Ready Sleep State shall be left and the Normal Operation

<span id="page-17-9"></span>**[SWS\_ANM\_00023]** d If Repeat Message Request Bit (set in the CBV of the received NM message) is received in the Ready Sleep State, the Ready Sleep State shall be

**Note:** Handling of multiple transition conditions which might arise at the same time (e.g. NM-Timeout timer expires vs. network is requested) is considered to be

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

left and the Repeat Message State shall be entered. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

shall be left and the Repeat Message State shall be entered. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

State, the NM-Timeout Timer shall be restarted. c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

The purpose of the Prepare Bus Sleep state is to ensure that all nodes have time to stop their network activity before the Bus Sleep state is entered. Bus activity is calmed down (i.e. queued messages are transmitted in order to empty all TX-buffers) and

**[SWS\_ANM\_00024]** d The NM shall stay in the Prepare Bus-Sleep Mode for an amount of time determined by the NmWaitBusSleepTime; after that time, the Prepare Bus-Sleep Mode shall be left and the Bus-Sleep Mode shall be entered. c*[\(RS\\_Nm\\_00048,](#page-9-4)*

**[SWS\_ANM\_00025]** d Upon successful reception of a NM message in the Prepare Bus-Sleep Mode, the Prepare Bus-Sleep Mode shall be left and the Network Mode shall be entered; by default, the Repeat Message State is entered. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

Rationale: Other nodes in the cluster are still in Prepare Bus-Sleep Mode; in the exceptional situation described above, transition into the Bus-Sleep Mode shall be avoided

The purpose of the Bus-Sleep state is to reduce power consumption in the node, when no messages are to be exchanged. Transmission and reception capabilities can be

If a configurable amount of time determined by NmTimeoutTime + NmWaitBus-SleepTime is identically configured for all nodes in the network management cluster, all nodes in the network management cluster that are coordinated with use of the AUTOSAR NM algorithm perform the transition into the Bus-Sleep Mode at approxi-

**[SWS\_ANM\_00028]** d If bus communication is released and there are no NM messages on the bus for a configurable amount of time, determined by NmTimeoutTime + NmWaitBusSleepTime, transition into the Bus-Sleep Mode shall be performed from

**[SWS\_ANM\_00031]** d In the Bus-Sleep Mode the corresponding bit of Network-State BitVector, which represents the relevant logical network, shall be 0. c

Note: In Bus-Sleep Mode, it is assumed that all nodes in a cluster are in this state. Typically, all nodes request the communication approximately at the same time by a

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

<span id="page-18-3"></span>finally there is no activity on the bus in the Prepare Bus-Sleep Mode.

and bus-communication shall be restored as fast as possible.

<span id="page-18-0"></span>**7.4.2 Prepare Bus-Sleep Mode**

<span id="page-18-2"></span>*[RS\\_Nm\\_00054\)](#page-9-5)*

<span id="page-18-1"></span>**7.4.3 Bus-Sleep Mode**

<span id="page-18-5"></span>mately the same time.

*[\(RS\\_Nm\\_00050\)](#page-9-2)*

19 of 30

switched off if supported by hardware.

<span id="page-18-4"></span>the Network Mode. c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

common trigger, for instance a wake-up line.

<span id="page-19-0"></span>**7.5 Message Format**

<span id="page-19-1"></span>**7.5.1 Source Node Identifier**

<span id="page-19-11"></span>*[\(RS\\_Nm\\_00150,](#page-10-4) [RS\\_Nm\\_02505\)](#page-10-5)*

*[\(RS\\_Nm\\_02508,](#page-10-6) [RS\\_Nm\\_02505\)](#page-10-5)*

transmitted NM message. c*[\(RS\\_Nm\\_00151\)](#page-10-7)*

transmitted NM message. c*[\(RS\\_Nm\\_00151\)](#page-10-7)*

<span id="page-19-2"></span>**7.5.2 Control Bit Vector**

message. c*[\(RS\\_Nm\\_00151\)](#page-10-7)*

message. c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

defined by NmUserDataLength.

<span id="page-19-5"></span>Bit Vector.

*[\(RS\\_Nm\\_00150\)](#page-10-4)*

<span id="page-19-3"></span>**7.5.3 User Data**

20 of 30

Message Layout is shown in [\[3\]](#page-6-5), chapter 5.1.

Note: As mentioned in [\[3\]](#page-6-5), the length of an NM packet shall not exceed the MTU

<span id="page-19-4"></span>**[SWS\_ANM\_00033]** d The location of the source node identifier shall be configurable using NmPduNidPosition, to position Byte 0 or Byte 1 or Off (default: Byte 0). c

**[SWS\_ANM\_00034]** d The source node identifier shall be set with configurable Node-Id value NmNodeId unless the location of the source node identifier is set to Off. c

The format (bit-layout) and definition of the CBV is shown in [\[3\]](#page-6-5), chapter 5.1.2 Control

**[SWS\_ANM\_00035]** d The location of the Control Bit Vector shall be configurable using NmPduCbvPosition, to position Byte 0 or Byte 1 or Off (default: Byte 1). c

<span id="page-19-7"></span>**[SWS\_ANM\_00037]** d Repeat Message Request Bit shall always be set to 0 in the

<span id="page-19-8"></span>**[SWS\_ANM\_00038]** d Active Wakeup Bit shall always be set to 0 in the transmitted NM

<span id="page-19-9"></span>**[SWS\_ANM\_00071]** d NM Coordinator Sleep Ready Bit shall always be set to 0 in the

<span id="page-19-10"></span>**[SWS\_ANM\_00039]** d It shall be possible to enable or disable the support of NM user data, using parameter NmUserDataEnabled c*[\(RS\\_Nm\\_02503,](#page-10-8) [RS\\_Nm\\_02504\)](#page-10-9)*

<span id="page-19-6"></span>**[SWS\_ANM\_00040]** d If NM user data is configured it will be sent always in the NM

Note: the range (in bytes) that contains the user data in the received NM message is

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

(Maximum Transmission Unit) of the underlying physical transport layer.

Note: UserData does not include the PNI in case the Partial Networking is active.

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

Received and Transmitted UserData does not overlap with the PNI.

21 of 30

<span id="page-21-0"></span>**7.6 Nm Transmission**

<span id="page-21-2"></span>"Normal Operation State".

<span id="page-21-4"></span>*[\(RS\\_Nm\\_00044\)](#page-9-1)*

22 of 30

<span id="page-21-1"></span>**7.6.1 Transmission Scheduling**

Note: The periodic transmission mode is used in the "Repeat Message State" and

**[SWS\_ANM\_00044]** d If the Repeat Message State is entered ([\[SWS\\_ANM\\_00070\]](#page-16-6)), the transmission of NM message shall be delayed by NmMsgCycleOffset after en-

<span id="page-21-3"></span>**[SWS\_ANM\_00046]** d If transmission of NM messages has been started and the NM Message Cycle Timer expires, a NM message transmission shall be initiated. c

**[SWS\_ANM\_00047]** d If the NM Message Cycle Timer expires it shall be restarted with

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

tering the Repeat Message State. c*[\(RS\\_Nm\\_00044,](#page-9-1) [RS\\_Nm\\_00150\)](#page-10-4)*

NmMsgCycleTime. c*[\(RS\\_Nm\\_00044,](#page-9-1) [RS\\_Nm\\_00150\)](#page-10-4)*

<span id="page-22-1"></span>**[SWS\_ANM\_00048]** d The NM shall invoke the user data notification every time a changed user data information has been received in the NM message. c

**Note**: A change in the user data implies that at least 1 Bit within the received user data has changed its value. User data information can be changed by any node within the

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

<span id="page-22-0"></span>**7.7 Nm Reception**

*[\(RS\\_Nm\\_02504\)](#page-10-9)*

physical network.

23 of 30

<span id="page-23-0"></span>**7.8 Partial Networking**

<span id="page-23-1"></span>**7.8.1 Partial Network State Machine**

<span id="page-23-2"></span>**7.8.2 Rx Handling of NM messages**

state of a relevant PN or a channel. c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

to be ensured by configuration in the respective platform.

<span id="page-23-6"></span>module still will process the user data information.

Partial Network information. c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

<span id="page-23-3"></span>**7.8.3 Tx Handling of NM messages**

<span id="page-23-4"></span>**7.8.4 NM message Filter Algorithm**

*[\(RS\\_Nm\\_02520\)](#page-10-3)*

• PN Info Offset = 3

Example:

24 of 30

dling of Tx NM messages" of [\[3\]](#page-6-5).

<span id="page-23-5"></span>NmPnEnabled

The partial network state machine mentioned in Figure [7.1](#page-11-2) is supposed to be implementation specific. Note: Although beeing implementation specific, the implemented

Note : Reception Handling of PN Information as described in [\[3\]](#page-6-5) is switched on/off by

**[SWS\_ANM\_00051]** d If NmPnEnabled is TRUE and the PNI bit in the received NM message is 1, the NM shall invoke the NetworkHandle Notifier, every time a BitVector has been received in the NM message that leads to a change in the actual request

Note: If NmPnEnabled is TRUE and the PNI bit in the received NM message is 0, NM

**[SWS\_ANM\_00077]** d If NmPnEnabled is TRUE, the getter for the NetworkHandle shall provide the (aggregated) request state of the PNs instead of mirroring the last received

Note: PnResetTime specified in [\[3\]](#page-6-5) shall be configured by NmPnResetTime. Note: NmPnResetTime shall be configured to a value greater than NmMsgCycleTime.

Note: NmPnEnabled enable/disable the PNI transmission as specified in chapter "Han-

Note: The usage of the CBV is mandatory in case Partial Networking is used. This has

<span id="page-23-7"></span>**[SWS\_ANM\_00055]** d The range (in bytes) that contains the PN request information (PN Info Range) in the received NM message shall be defined by PN Info Offset (NmPnInfoOffset) starting from byte 0 and PN Info Length (NmPnInfoLength). c

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

behaviour shall conform to the Partial Networking requirements described in [\[3\]](#page-6-5).

In the above example only Byte 3 and Byte 4 of the NM message contain PN request

Note: every bit of the PN Info Range represents one Partial Network. If the bit is set to 1 the Partial Network is requested. If the bit is set to 0 there is no request for this PN.

The Adaptive Application requesting the partial network, shall encode the information in the form of Bit fields and use the methods RequestNetwork and ReleaseNetwork.

<span id="page-24-0"></span>**[SWS\_ANM\_00081]** d The Nm shall optionally filter out messages containing PN request information if they do not contain at least one bit set to 1 that corresponds to a pnc that is configured for this ECU. c*[\(RS\\_Nm\\_00150\)](#page-10-4)* Note: When activated the Nm Message Filter Algorithm will filter out any Nm Message not containing at least one relevant PN beeing requested (its Bit in the PN vector set to 1). Note: (Independent)

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

Message Filter Mask like in Classic Platform is currently not forseen.

• PN Info Length = 2

information.

25 of 30

The Network Management does not contain any APIs. All the functionality is pro-

The Network Management does not provide any services towards applications. Requests for networks shall be received from State Management and are defined in

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

<span id="page-25-0"></span>**8 API specification**

<span id="page-25-1"></span>**9 Service Interfaces**

vided via Services.

Appendix A.

26 of 30

long the NM shall stay in the Network Mode before transition into

how long the NM shall stay in the Repeat Message State.

transition into Bus-Sleep Mode shall take place.

NM message. User data excludes the PN information.

networking Range not supported true: Partial networking sup-

time is valid for the reset of PN requests by received messages. The value shall be the same for every channel. Thus it is a global

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

long the NM shall stay in the Prepare Bus-Sleep Mode before

<span id="page-26-0"></span>**10 Configuration parameters**

**Parameter Description**

fication.

27 of 30

The following chapter summarizes the configuration parameters referred in this speci-

NmTimeoutTime Network Timeout for NM packets. It denotes the time in [s] how

NmMsgCycleTime Period of a NM-message. It determines the periodic rate and is

NmRepeatMessageTime Timeout for Repeat Message State. It defines the time in seconds

NmWaitBusSleepTime Timeout for bus calm down phase. It denotes the time in [s] how

NmMsgCycleOffset Time offset in the periodic transmission node. It determines the

NmPduNidPosition Defines the position of the source node identifier within the NM

NmPduCbvPosition Defines the position of the control bit vector within the NM mes-

NmPnInfoLength Specifies the length (in bytes) of the PN request information in the NM message.

NmPnInfoOffset Specifies the offset (in bytes) of the PN request information in the

NmUserDataLength Specifies the length (in bytes) of the user data information in the

NmPnEnabled Enables or disables support of partial networking. false: Partial

NmPnResetTime Specifies the runtime of the reset timer in seconds. This reset

**Table 10.1: Configuration parameters**

— AUTOSAR CONFIDENTIAL —

config parameter.

NM message.

ported.

NmNodeId Specifies the Node Identification of this NM node.

NmUserDataEnabled Enables or disables support of user data information.

message.

sage.

start delay of the transmission.

the basis for transmit scheduling.

Prepare Bus-Sleep Mode shall take place.

Note: The implementer should handle the above-mentioned configuration themselves (eg: as an included header file), as these configuration will not be part of the manifest

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

file in this release of the specification

28 of 30

<span id="page-28-0"></span>**A Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapters [8](#page-25-0) and [9\)](#page-25-1) can also be

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

Since Applications cannot directly interact with NM, the functional clusters does not offer any APIs or Services in chapter 8 and 9. The following service interface with it's elements represents an example implementation on how State Manager can

provider. Additional interfaces, parameters and return values can be added.

*Kind* ProvidedPort *Interface* [NetworkHandle](#page-29-0)

*Variation* **FOR** NmNode **:** MODEL**.**filterType**(**"NmNode"**);**

**Table A.1: Port - NetworkHandle\_{NmNode}**

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

*Description* Provides information about network management status.

<span id="page-28-1"></span>**A.1 Overview**

<span id="page-28-2"></span>**A.2 Interface Tables**

Port

Service Interface

29 of 30

<span id="page-28-3"></span>**A.2.1 Network Request/Release**

interact with Network Management.

*Name* NetworkHandle\_{NmNode}

might depend e.g. on the used Operating System.

used for interaction between Functional Clusters.

<span id="page-29-0"></span>**Table A.2: Service Interfaces - NetworkHandle**

*Description* Set to true by Network Management when (partial) networks are active or by State Management to

**Table A.3: Service Interface NetworkHandle - Field: NetworkHandle**

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

*Name* NetworkHandle *NameSpace* ara::nm

*Name* NetworkHandle

*Type* bool *HasGetter* true *HasNotifier* true *HasSetter* true

activate (partial) networks

Fields

30 of 30