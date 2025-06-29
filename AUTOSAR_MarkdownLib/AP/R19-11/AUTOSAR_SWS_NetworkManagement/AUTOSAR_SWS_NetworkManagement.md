• Added Functional Cluster Lifecycle

• Several quality improvments • Improved linking to Manifest • Changed Document Status from

• Introduced Service Interface for

• Introduced possibility to group PNCs/Channels/VLANs

• Updated interaction with State

• Removed APIs and Services (interaction is done via SM) • Temporary removed user data

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

access to applications

Final to published

interaction via SM

Management

• Initial relase

— AUTOSAR CONFIDENTIAL —

**Document Title** Specification of Network

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-30 18-10

2018-03-29 18-03

1 of 35

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 898

Management

**Document Change History**

Chapter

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

2 of 35

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-7-0) 8

[5 Dependencies to other modules](#page-8-0) 9

[6 Requirements Tracing](#page-9-0) 10

[7 Functional specification](#page-11-0) 12

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

[7.1 Architectural Overview](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2 Network Management Algorithm](#page-13-0) . . . . . . . . . . . . . . . . . . . . . 14 [7.3 NetworkControl](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4 Operational Modes](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.4.1 Network Mode](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.4.1.1 Repeat Message State](#page-17-0) . . . . . . . . . . . . . . . . . 18 [7.4.1.2 Normal Operation State](#page-18-0) . . . . . . . . . . . . . . . . 19 [7.4.1.3 Ready Sleep State](#page-18-1) . . . . . . . . . . . . . . . . . . . 19 [7.4.2 Prepare Bus-Sleep Mode](#page-19-0) . . . . . . . . . . . . . . . . . . . . 20 [7.4.3 Bus-Sleep Mode](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.5 Message Format](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.5.1 Source Node Identifier](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . 21 [7.5.2 Control Bit Vector](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.5.3 User Data](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.6 Nm Transmission](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.6.1 Transmission Scheduling](#page-21-1) . . . . . . . . . . . . . . . . . . . . 22 [7.7 Nm User Data Handling](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.8 Partial Networking](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.8.1 Partial Network State Machine](#page-22-2) . . . . . . . . . . . . . . . . . 23 [7.8.2 Rx Handling of NM messages](#page-22-3) . . . . . . . . . . . . . . . . . 23 [7.8.3 Tx Handling of NM messages](#page-22-4) . . . . . . . . . . . . . . . . . 23 [7.8.4 NM message Filter Algorithm](#page-22-5) . . . . . . . . . . . . . . . . . . 23 [7.9 Functional Cluster Lifecycle](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.9.1 Startup](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.9.2 Shutdown](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[3.1 Input documents](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2 Related specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Applicability to car domains](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . 8

[5.1 Platform dependencies](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.2 Protocol layer dependencies](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

3 of 35

[8 API specification](#page-25-0) 26

[9 Service Interfaces](#page-25-1) 26

[10 Configuration parameters](#page-26-0) 27

[A Mentioned Class Tables](#page-28-0) 29

[B History of Specification Items](#page-32-0) 33

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

[R19-03.](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [B.1.1 Added Traceables in R19-11](#page-33-1) . . . . . . . . . . . . . . . . . . 34 [B.1.2 Changed Traceables in R19-11](#page-33-2) . . . . . . . . . . . . . . . . . 34 [B.1.3 Deleted Traceables in R19-11](#page-34-0) . . . . . . . . . . . . . . . . . 35

[B.1 Specification Item History of this document compared to AUTOSAR](#page-33-0)

4 of 35

<span id="page-4-0"></span>**1 Introduction and functional overview**

Management for the AUTOSAR Adaptive Platform.

works).

5 of 35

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

6 of 35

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

7 of 35

eral], which is also valid for the [NM](#page-5-1).

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_General

<span id="page-6-4"></span>[2] General Requirements specific to Adaptive Platform

AUTOSAR\_PRS\_NetworkManagementProtocol

<span id="page-6-6"></span>[4] Requirements on AUTOSAR Network Management

AUTOSAR\_RS\_NetworkManagement

AUTOSAR\_SWS\_StateManagement

<span id="page-6-7"></span>[5] Specification of State Management

<span id="page-6-2"></span>**3.2 Related specification**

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

8 of 35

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

9 of 35

[\[SWS\\_ANM\\_00090\]](#page-24-3)

[\[SWS\\_ANM\\_00004\]](#page-15-1) [\[SWS\\_ANM\\_00005\]](#page-16-1) [\[SWS\\_ANM\\_00006\]](#page-16-2) [\[SWS\\_ANM\\_00007\]](#page-17-1) [\[SWS\\_ANM\\_00008\]](#page-17-2) [\[SWS\\_ANM\\_00009\]](#page-17-3) [\[SWS\\_ANM\\_00012\]](#page-17-4) [\[SWS\\_ANM\\_00013\]](#page-17-5) [\[SWS\\_ANM\\_00016\]](#page-18-2) [\[SWS\\_ANM\\_00017\]](#page-18-3) [\[SWS\\_ANM\\_00021\]](#page-18-4) [\[SWS\\_ANM\\_00044\]](#page-21-2) [\[SWS\\_ANM\\_00046\]](#page-21-3) [\[SWS\\_ANM\\_00047\]](#page-21-4) [\[SWS\\_ANM\\_00062\]](#page-15-2) [\[SWS\\_ANM\\_00070\]](#page-17-6)

[\[SWS\\_ANM\\_00011\]](#page-17-7) [\[SWS\\_ANM\\_00014\]](#page-17-8) [\[SWS\\_ANM\\_00015\]](#page-17-9) [\[SWS\\_ANM\\_00016\]](#page-18-2) [\[SWS\\_ANM\\_00018\]](#page-18-5) [\[SWS\\_ANM\\_00019\]](#page-18-6) [\[SWS\\_ANM\\_00020\]](#page-18-7) [\[SWS\\_ANM\\_00022\]](#page-18-8) [\[SWS\\_ANM\\_00023\]](#page-18-9) [\[SWS\\_ANM\\_00025\]](#page-19-2) [\[SWS\\_ANM\\_00086\]](#page-26-1) [\[SWS\\_ANM\\_00087\]](#page-26-2) [\[SWS\\_ANM\\_00088\]](#page-26-3)

[\[SWS\\_ANM\\_00024\]](#page-19-3)

[\[SWS\\_ANM\\_00031\]](#page-19-4) [\[SWS\\_ANM\\_00063\]](#page-14-1)

[\[SWS\\_ANM\\_00024\]](#page-19-3)

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

<span id="page-9-0"></span>**6 Requirements Tracing**

The following table references the requirements specified in RS Adaptive Network Management [\[4\]](#page-6-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement, or a requirement is not reported in the

table, it means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

with NM not being initialized

different types of communication systems which are in the scope of Autosar and support a bus

request to keep the bus awake and a service to cancel this

controller into sleep mode if there is no bus communication

time from the point where all nodes agree to go to bus sleep to the point where bus is

— AUTOSAR CONFIDENTIAL —

<span id="page-9-6"></span>**[RS\_Nm\_00043]** NM shall not prohibit bus traffic

<span id="page-9-2"></span>**[RS\_Nm\_00044]** The NM shall be applicable to

<span id="page-9-3"></span>**[RS\_Nm\_00047]** NM shall provide a service to

request.

<span id="page-9-4"></span>**[RS\_Nm\_00048]** NM shall put the communication

<span id="page-9-1"></span>**[RS\_Nm\_00050]** The NM shall provide the current state of NM

switched off.

<span id="page-9-5"></span>**[RS\_Nm\_00054]** There shall be a deterministic

10 of 35

sleep mode.

[\[SWS\\_ANM\\_00007\]](#page-17-1) [\[SWS\\_ANM\\_00013\]](#page-17-5) [\[SWS\\_ANM\\_00028\]](#page-19-5) [\[SWS\\_ANM\\_00033\]](#page-20-4) [\[SWS\\_ANM\\_00035\]](#page-20-5) [\[SWS\\_ANM\\_00040\]](#page-20-6) [\[SWS\\_ANM\\_00044\]](#page-21-2) [\[SWS\\_ANM\\_00047\]](#page-21-4) [\[SWS\\_ANM\\_00051\]](#page-22-6) [\[SWS\\_ANM\\_00081\]](#page-23-0) [\[SWS\\_ANM\\_00082\]](#page-26-4) [\[SWS\\_ANM\\_00083\]](#page-26-5) [\[SWS\\_ANM\\_00084\]](#page-26-6) [\[SWS\\_ANM\\_00085\]](#page-26-7) [\[SWS\\_ANM\\_00089\]](#page-23-1)

[\[SWS\\_ANM\\_00037\]](#page-20-7) [\[SWS\\_ANM\\_00038\]](#page-20-8) [\[SWS\\_ANM\\_00071\]](#page-20-9)

[\[SWS\\_ANM\\_00033\]](#page-20-4) [\[SWS\\_ANM\\_00034\]](#page-20-10)

[\[SWS\\_ANM\\_00034\]](#page-20-10)

[\[SWS\\_ANM\\_00067\]](#page-14-2)

[\[SWS\\_ANM\\_00067\]](#page-14-2)

[\[SWS\\_ANM\\_00051\]](#page-22-6) [\[SWS\\_ANM\\_00055\]](#page-22-7) [\[SWS\\_ANM\\_00067\]](#page-14-2)

[\[SWS\\_ANM\\_00081\]](#page-23-0)

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

**Requirement Description Satisfied by**

algorithm shall allow any node to integrate into an already running

local node identifier to the

associated with it a node identifier that is unique in the

Networking on CAN, FlexRay

<span id="page-10-8"></span>**[RS\_Nm\_02518]** No description [\[SWS\\_ANM\\_00051\]](#page-22-6)

contain a PNI (Partial Network

<span id="page-10-0"></span>**[RS\_Nm\_02522]** No description [\[SWS\\_ANM\\_00066\]](#page-14-3)

filter algorithm dropping all NM messages that are not relevant

— AUTOSAR CONFIDENTIAL —

Management shall be

<span id="page-10-4"></span>**[RS\_Nm\_00150]** Specific functions of the Network

<span id="page-10-7"></span>**[RS\_Nm\_00151]** The Network Management

NM cluster

NM-message

NM-cluster

and Ethernet

Information) bit.

bit in the NM message

<span id="page-10-1"></span>**[RS\_Nm\_02517]** <Bus>Nm shall support Partial

<span id="page-10-2"></span>**[RS\_Nm\_02519]** The NM Control Bit Vector shall

<span id="page-10-3"></span>**[RS\_Nm\_02520]** <Bus>Nm shall evaluate the PNI

<span id="page-10-9"></span>**[RS\_Nm\_02527]** <Bus>Nm shall implement a

11 of 35

for the ECU

<span id="page-10-5"></span>**[RS\_Nm\_02505]** The NM shall optionally set the

<span id="page-10-6"></span>**[RS\_Nm\_02508]** Every node shall have

configurable

<span id="page-11-0"></span>**7 Functional specification**

2) Support for partial networking

<span id="page-11-1"></span>**7.1 Architectural Overview**

works and physical networks.

To do so, the following functionalities are provided:

Figure [7.1](#page-12-0) gives an overview of the Adaptive NM service.

1) Field for requesting and releasing logical network handles

networks.

12 of 35

The Adaptive Network Management offers services that allows to request and query the network states for logical network handles that can be mapped to physical or partial

The following figure shows an overview on the interaction between [\[5\]](#page-6-7) and Network Management as well as an example mapping between logical networks, partial net-

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

<span id="page-12-0"></span>**Figure 7.1: Overview Of Network Management**

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

13 of 35

<span id="page-13-0"></span>**7.2 Network Management Algorithm**

system.

14 of 35

to the sleep mode.

awake by transmitting NM packets.

in [\[3\]](#page-6-5) can be summarized by the following key-behavior:

communication; otherwise it does not transmit NM messages.

The AUTOSAR Adaptive NM is based on decentralized direct network management strategy, which means that every network node performs activities self-sufficient depending only on the NM packets received and/or transmitted within the communication

The AUTOSAR Adaptive NM algorithm is based on periodic NM packets, which are received by all nodes in the cluster via multicast. Reception of NM packets indicates that sending nodes want to keep the NM-cluster awake. If any node is ready to go to sleep mode, it stops sending NM packets, but as long as NM packets from other nodes are received, it postpones transition to sleep mode. Finally, if a dedicated timer elapses because no NM packets are received anymore, every node initiates transition

If any node in the NM-cluster requires bus-communication, it can keep the NM-cluster

The main concept of the AUTOSAR Adaptive NM coordination algorithm as described

Every network node transmits periodic NM messages as long as it requires bus-

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

Logical network handles are a mapped to one or more partial or physical networks, while a partial network itself can be mapped to one or multiple physical networks. By using the logical network hanlde all assigned partial networks, VLANs and underlying

With the introduction of the State Management functional cluster, Network Management no longer receives logical network requests from applications, instead they are controlled by the State Management. State Management can split the one or more applications in multiple functions that might require network communication. Applications (or part of) would then request different functions to be activated/deactivated from State Management and then State Management would in turn, depending on configuration, request/release different logical networks. NM checks then the requested state over all logical networks handles and will activate or deactivate the

<span id="page-14-1"></span>**[SWS\_ANM\_00063]**{DRAFT} dEach port offered by NM shall enable control of one logical [NmNetworkHandle](#page-29-0) which in turn can be mapped to partial networks or VLANs.c

<span id="page-14-3"></span>Note: In the Manifest the untagged VLAN represents the physical ethernet channel.

**[SWS\_ANM\_00066]**{DRAFT} dEach logical [NmNetworkHandle](#page-29-0) shall be mapped to partial networks(via [PncMappingIdent](#page-30-0)) and/or VLANs (via [EthernetCommuni](#page-28-1)[cationConnector](#page-28-1)). Configurations where a logical [NmNetworkHandle](#page-29-0) maps the same VLAN directly and via partial network(s) shall not be possible.c*[\(RS\\_Nm\\_02522\)](#page-10-0)*

<span id="page-14-2"></span>**[SWS\_ANM\_00067]**{DRAFT} dIf partial networking is used a mapping between partial network(s) and [EthernetCommunicationConnector](#page-28-1) shall be configured in [PncMapping](#page-29-1).c*[\(RS\\_Nm\\_02517,](#page-10-1) [RS\\_Nm\\_02519,](#page-10-2) [RS\\_Nm\\_02520\)](#page-10-3)* Note: One Partial

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

<span id="page-14-0"></span>**7.3 NetworkControl**

according physical networks.

*[\(RS\\_Nm\\_00050\)](#page-9-1)*

15 of 35

physical channel(s) are controlled together.

Network can be mapped to several VLAN(s)

<span id="page-15-0"></span>**7.4 Operational Modes**

ational modes according to [\[3\]](#page-6-5):

• Prepare Bus-Sleep Mode

• Network Mode, see [7.4.1](#page-16-0)

• Bus-Sleep Mode, see [7.4.3](#page-19-1)

For more information check the following chapters:

And the logical network information bit will be set to 1.

These modes will not be visible to the Adaptive Application as it is.

denoted in green and error handling related transmissions in red.

• Prepare Bus-Sleep Mode, see [7.4.2](#page-19-0)

• Network Mode

• Bus-Sleep Mode

c*[\(RS\\_Nm\\_00044\)](#page-9-2)*

16 of 35

[7.2\)](#page-16-3)

<span id="page-15-2"></span>This chapter describes the operational modes of the AUTOSAR Adaptive NM.

networking, the Nm module should additionally take care of relevant PNs.

**[SWS\_ANM\_00062]**{DRAFT} dNM shall realize the state machine mentioned in the figure described below for every physical channel separately.c*[\(RS\\_Nm\\_00044\)](#page-9-2)* (Figure

Note: The state machine in Figure [7.2](#page-16-3) is applied to physical channels. In case of partial

<span id="page-15-1"></span>**[SWS\_ANM\_00004]**{DRAFT} dThe AUTOSAR Adaptive NM shall contain three oper-

When the NM is in Network mode it implies that the network is requested or active.

When the NM is in Prepare Bus-Sleep or Bus-Sleep Mode, It implies that the network

The following figure shows the state diagram. Mode change related transitions are

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

is released or inactive. And the logical network information bit will be set to 0.

<span id="page-16-3"></span>**Figure 7.2: State Chart Diagram**

<span id="page-16-1"></span>**[SWS\_ANM\_00005]**{DRAFT} dThe Network Mode shall consist of three internal

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

<span id="page-16-0"></span>**7.4.1 Network Mode**

states as described in [\[3\]](#page-6-5):

• Repeat Message State

• Normal Operation State

For more information check the following chapters:

• Repeat Message State, see [7.4.1.1](#page-17-0)

• Normal Operation State, see [7.4.1.2](#page-18-0)

<span id="page-16-2"></span>• Ready Sleep State, see [7.4.1.3](#page-18-1)

• Ready Sleep State

c*[\(RS\\_Nm\\_00044\)](#page-9-2)*

17 of 35

**[SWS\_ANM\_00006]**{DRAFT} dWhen the Network Mode is entered from Bus-Sleep Mode or Prepare Bus-Sleep Mode, by default, the Repeat Message State shall be

<span id="page-17-1"></span>**[SWS\_ANM\_00007]**{DRAFT} dWhen the Network Mode is entered, the NM-Timeout Timer shall be started with the value [nmNetworkTimeout](#page-31-0).c*[\(RS\\_Nm\\_00044,](#page-9-2) [RS\\_-](#page-10-4)*

<span id="page-17-2"></span>**[SWS\_ANM\_00008]**{DRAFT} dUpon successful reception of a NM message in Network Mode, the NM-Timeout Timer shall be restarted with the value [nmNetworkTime-](#page-31-0)

<span id="page-17-3"></span>**[SWS\_ANM\_00009]**{DRAFT} dUpon successful transmission of a NM message in Network Mode, the NM-Timeout Timer shall be restarted with the value [nmNetwork-](#page-31-0)

The Repeat Message State ensures, that any transition from Bus-Sleep or Prepare Bus-Sleep to the Network Mode becomes visible for the other nodes on the network.

**[SWS\_ANM\_00011]**{DRAFT} dWhen the Repeat Message State of Network Mode is entered from Bus-Sleep Mode, Prepare-Bus-Sleep Mode or from within Network Mode (Normal Operation State or Ready Sleep State) transmission of NM messages shall be

<span id="page-17-4"></span>**[SWS\_ANM\_00012]**{DRAFT} dWhen the NM-Timeout Timer expires in the Repeat

<span id="page-17-5"></span>**[SWS\_ANM\_00013]**{DRAFT} dThe NM shall stay in the Repeat Message State for a configurable amount of time determined by the [nmRepeatMessageTime](#page-32-1); after that

<span id="page-17-8"></span>**[SWS\_ANM\_00014]**{DRAFT} dWhen Repeat Message State is left, the Normal Operation State shall be entered, if the network has been requested.c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

<span id="page-17-9"></span>**[SWS\_ANM\_00015]**{DRAFT} dWhen Repeat Message State is left, the Ready Sleep

<span id="page-17-6"></span>**[SWS\_ANM\_00070]**{DRAFT} dThe Repeat Message State of Network Mode is entered from Bus-Sleep Mode or Prepare-Bus-Sleep Mode by default, when a network (channel/PNC/VLAN) is requested by setting the value of NetworkRequestedState to true and the NM module shall transmit a NM message immediately.c*[\(RS\\_Nm\\_00044\)](#page-9-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

Message State, the NM-Timeout Timer shall be restarted.c*[\(RS\\_Nm\\_00044\)](#page-9-2)*

time the Repeat Message State shall be left.c*[\(RS\\_Nm\\_00044,](#page-9-2) [RS\\_Nm\\_00150\)](#page-10-4)*

State shall be entered, if the network has been released.c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

<span id="page-17-7"></span>Additionally, it ensures that any node stays active for a minimum amount of time.

entered.c*[\(RS\\_Nm\\_00044\)](#page-9-2)*

[out](#page-31-0).c*[\(RS\\_Nm\\_00044\)](#page-9-2)*

[Timeout](#page-31-0).c*[\(RS\\_Nm\\_00044\)](#page-9-2)*

<span id="page-17-0"></span>**7.4.1.1 Repeat Message State**

(re-) started.c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

18 of 35

*[Nm\\_00150\)](#page-10-4)*

<span id="page-18-0"></span>**7.4.1.2 Normal Operation State**

<span id="page-18-3"></span>*[Nm\\_00047,](#page-9-3) [RS\\_Nm\\_00044\)](#page-9-2)*

<span id="page-18-1"></span>**7.4.1.3 Ready Sleep State**

stopped.c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

<span id="page-18-9"></span>*[\(RS\\_Nm\\_00047\)](#page-9-3)*

implementation-specific.

19 of 35

shall be entered.c*[\(RS\\_Nm\\_00044\)](#page-9-2)*

*[00047\)](#page-9-3)*

<span id="page-18-7"></span>awake.

<span id="page-18-2"></span>long as the network functionality is required.

state shall be entered.c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

The Normal Operation State ensures that any node can keep the NM-cluster awake as

**[SWS\_ANM\_00016]**{DRAFT} dWhen the Normal Operation State is entered from Ready Sleep State, transmission of NM messages shall be started immediately.c*[\(RS\\_-](#page-9-3)*

**[SWS\_ANM\_00017]**{DRAFT} dWhen the NM-Timeout Timer expires in the Normal

<span id="page-18-5"></span>**[SWS\_ANM\_00018]**{DRAFT} dWhen the network is released and the current state is Normal Operation State, the Normal Operation State shall be left and the Ready Sleep

<span id="page-18-6"></span>**[SWS\_ANM\_00019]**{DRAFT} dIf Repeat Message Request Bit (set in the CBV of the received NM message) is received in the Normal Operation State, the Normal Operation State shall be left and the Repeat Message State shall be entered.c*[\(RS\\_Nm\\_-](#page-9-3)*

The Ready Sleep State ensures that any node in the NM-cluster waits with the transition to the Prepare Bus-Sleep Mode as long as any other node keeps the NM-cluster

**[SWS\_ANM\_00020]**{DRAFT} dWhen the Ready Sleep State is entered from Repeat Message State or Normal Operation State, transmission of NM messages shall be

<span id="page-18-4"></span>**[SWS\_ANM\_00021]**{DRAFT} dWhen the NM-Timeout Timer expires in the Ready Sleep State, the Ready Sleep State shall be left and the Prepare Bus-Sleep Mode

<span id="page-18-8"></span>**[SWS\_ANM\_00022]**{DRAFT} dWhen the network is requested (by setting the value of NetworkRequestedState to true) and the current state is the Ready Sleep State, the Ready Sleep State shall be left and the Normal Operation State shall be entered.c

**[SWS\_ANM\_00023]**{DRAFT} dIf Repeat Message Request Bit (set in the CBV of the received NM message) is received in the Ready Sleep State, the Ready Sleep State

**Note:** Handling of multiple transition conditions which might arise at the same time (e.g. NM-Timeout timer expires vs. network is requested) is considered to be

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

shall be left and the Repeat Message State shall be entered.c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

Operation State, the NM-Timeout Timer shall be restarted.c*[\(RS\\_Nm\\_00044\)](#page-9-2)*

The purpose of the Prepare Bus Sleep state is to ensure that all nodes have time to stop their network activity before the Bus Sleep state is entered. Bus activity is calmed down (i.e. queued messages are transmitted in order to empty all TX-buffers) and

**[SWS\_ANM\_00024]**{DRAFT} dThe NM shall stay in the Prepare Bus-Sleep Mode for an amount of time determined by the [nmWaitBusSleepTime](#page-32-2); after that time, the Prepare Bus-Sleep Mode shall be left and the Bus-Sleep Mode shall be entered.c*[\(RS\\_-](#page-9-4)*

**[SWS\_ANM\_00025]**{DRAFT} dUpon successful reception of a NM message in the Prepare Bus-Sleep Mode, the Prepare Bus-Sleep Mode shall be left and the Network Mode shall be entered; by default, the Repeat Message State is entered.c*[\(RS\\_Nm\\_-](#page-9-3)*

Rationale: Other nodes in the cluster are still in Prepare Bus-Sleep Mode; in the exceptional situation described above, transition into the Bus-Sleep Mode shall be avoided

The purpose of the Bus-Sleep state is to reduce power consumption in the node, when no messages are to be exchanged. Transmission and reception capabilities can be

If a configurable amount of time determined by [nmNetworkTimeout](#page-31-0) + [nmWaitBus-](#page-32-2)[SleepTime](#page-32-2) is identically configured for all nodes in the network management cluster, all nodes in the network management cluster that are coordinated with use of the AUTOSAR NM algorithm perform the transition into the Bus-Sleep Mode at approxi-

**[SWS\_ANM\_00028]**{DRAFT} dIf bus communication is released and there are no NM messages on the bus for a configurable amount of time, determined by [nmNetwork-](#page-31-0)[Timeout](#page-31-0) + [nmWaitBusSleepTime](#page-32-2), transition into the Bus-Sleep Mode shall be per-

<span id="page-19-4"></span>**[SWS\_ANM\_00031]**{DRAFT} dIn the Bus-Sleep Mode the value of the corresponding NetworkState.NetworkCurrentState field(s) shall be false.c*[\(RS\\_Nm\\_00050\)](#page-9-1)*

Note: In Bus-Sleep Mode, it is assumed that all nodes in a cluster are in this state. Typically, all nodes request the communication approximately at the same time by a

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

<span id="page-19-3"></span>finally there is no activity on the bus in the Prepare Bus-Sleep Mode.

and bus-communication shall be restored as fast as possible.

<span id="page-19-0"></span>**7.4.2 Prepare Bus-Sleep Mode**

<span id="page-19-2"></span>*[Nm\\_00048,](#page-9-4) [RS\\_Nm\\_00054\)](#page-9-5)*

<span id="page-19-1"></span>**7.4.3 Bus-Sleep Mode**

<span id="page-19-5"></span>mately the same time.

20 of 35

switched off if supported by hardware.

formed from the Network Mode.c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

common trigger, for instance a wake-up line.

*[00047\)](#page-9-3)*

<span id="page-20-0"></span>**7.5 Message Format**

<span id="page-20-1"></span>**7.5.1 Source Node Identifier**

<span id="page-20-10"></span>*[\(RS\\_Nm\\_00150,](#page-10-4) [RS\\_Nm\\_02505\)](#page-10-5)*

*[Nm\\_02508,](#page-10-6) [RS\\_Nm\\_02505\)](#page-10-5)*

<span id="page-20-2"></span>**7.5.2 Control Bit Vector**

message.c*[\(RS\\_Nm\\_00151\)](#page-10-7)*

defined by [nmUserDataLength](#page-32-4).

transmitted NM message.c*[\(RS\\_Nm\\_00151\)](#page-10-7)*

transmitted NM message.c*[\(RS\\_Nm\\_00151\)](#page-10-7)*

<span id="page-20-5"></span>Bit Vector.

*[\(RS\\_Nm\\_00150\)](#page-10-4)*

<span id="page-20-3"></span>**7.5.3 User Data**

*[\(RS\\_Nm\\_00150\)](#page-10-4)*

21 of 35

Message Layout is shown in [\[3\]](#page-6-5), chapter 5.1.

Note: As mentioned in [\[3\]](#page-6-5), the length of an NM packet shall not exceed the MTU

<span id="page-20-4"></span>**[SWS\_ANM\_00033]**{DRAFT} dThe location of the source node identifier shall be configurable using [nmNidPosition](#page-32-3), to position Byte 0 or Byte 1 or Off (default: Byte 0).c

**[SWS\_ANM\_00034]** dThe source node identifier shall be set with configurable Node-Id value [nmNodeId](#page-29-2) unless the location of the source node identifier is set to Off.c*[\(RS\\_-](#page-10-6)*

The format (bit-layout) and definition of the CBV is shown in [\[3\]](#page-6-5), chapter 5.1.2 Control

**[SWS\_ANM\_00035]**{DRAFT} dThe location of the Control Bit Vector shall be configurable using [nmCbvPosition](#page-31-1), to position Byte 0 or Byte 1 or Off (default: Byte 1).c

<span id="page-20-7"></span>**[SWS\_ANM\_00037]** dRepeat Message Request Bit shall always be set to 0 in the

<span id="page-20-8"></span>**[SWS\_ANM\_00038]** dActive Wakeup Bit shall always be set to 0 in the transmitted NM

<span id="page-20-9"></span>**[SWS\_ANM\_00071]** dNM Coordinator Sleep Ready Bit shall always be set to 0 in the

<span id="page-20-6"></span>**[SWS\_ANM\_00040]** dIf NM user data is configured (i.e. [nmUserDataLength](#page-32-4) is existing with a value greater than 0) it shall be always included in the NM message.c

Note: the range (in bytes) that contains the user data in the received NM message is

Note: UserData does not include the PNI in case the Partial Networking is active.

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

Received and Transmitted UserData does not overlap with the PNI.

(Maximum Transmission Unit) of the underlying physical transport layer.

<span id="page-21-0"></span>**7.6 Nm Transmission**

<span id="page-21-2"></span>"Normal Operation State".

<span id="page-21-3"></span>*[RS\\_Nm\\_00150\)](#page-10-4)*

<span id="page-21-4"></span>*[\(RS\\_Nm\\_00044\)](#page-9-2)*

22 of 35

<span id="page-21-1"></span>**7.6.1 Transmission Scheduling**

Note: The periodic transmission mode is used in the "Repeat Message State" and

**[SWS\_ANM\_00044]**{DRAFT} dIf the Repeat Message State is entered ([\[SWS\\_ANM\\_00070\]](#page-17-6)), the transmission of NM message shall be delayed by [nmMsgCycleOffset](#page-32-5) after entering the Repeat Message State.c*[\(RS\\_Nm\\_00044,](#page-9-2)*

**[SWS\_ANM\_00046]**{DRAFT} dIf transmission of NM messages has been started and the NM Message Cycle Timer expires, a NM message transmission shall be initiated.c

**[SWS\_ANM\_00047]**{DRAFT} dIf the NM Message Cycle Timer expires it shall be

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

restarted with [nmMsgCycleTime](#page-31-2).c*[\(RS\\_Nm\\_00044,](#page-9-2) [RS\\_Nm\\_00150\)](#page-10-4)*

<span id="page-22-0"></span>**7.7 Nm User Data Handling**

case is seen for user data.

<span id="page-22-1"></span>**7.8 Partial Networking**

<span id="page-22-2"></span>**7.8.1 Partial Network State Machine**

<span id="page-22-3"></span>**7.8.2 Rx Handling of NM messages**

*[00150,](#page-10-4) [RS\\_Nm\\_02520,](#page-10-3) [RS\\_Nm\\_02518\)](#page-10-8)*

<span id="page-22-4"></span>**7.8.3 Tx Handling of NM messages**

<span id="page-22-5"></span>**7.8.4 NM message Filter Algorithm**

23 of 35

dling of Tx NM messages" of [\[3\]](#page-6-5).

module still will process the user data information.

to be ensured by configuration in the respective platform.

Note: Although contained in the underlying Protocol Specification [\[3\]](#page-6-5) currently no use

The partial network state machine mentioned in Figure [7.1](#page-12-0) is supposed to be implementation specific. Note: Although being implementation specific, the implemented

Note : Reception Handling of PN Information as described in [\[3\]](#page-6-5) is switched on/off by

**[SWS\_ANM\_00051]** dIf NmPnEnabled is TRUE and the PNI bit in the received NM message is 1, the NM shall update the value of the associated NetworkCurrentState, every time a BitVector has been received in the NM message that leads to a change in the actual request state of a relevant Partial Network or a channel to true.c*[\(RS\\_Nm\\_-](#page-10-4)*

Note: If NmPnEnabled is TRUE and the PNI bit in the received NM message is 0, NM

Note: PnResetTime specified in [\[3\]](#page-6-5) shall be configured by [pnResetTimer](#page-28-2) Note: [pnResetTimer](#page-28-2) shall be configured to a value greater than [nmMsgCycleTime](#page-31-2).

Note: NmPnEnabled enable/disable the PNI transmission as specified in chapter "Han-

Note: The usage of the CBV is mandatory in case Partial Networking is used. This has

<span id="page-22-7"></span>**[SWS\_ANM\_00055]** dThe range (in bytes) that contains the Partial Network request information (PN Info Range) in the received NM message shall be defined by PN Info

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

behaviour shall conform to the Partial Networking requirements described in [\[3\]](#page-6-5).

<span id="page-22-6"></span>NmPnEnabled. NmPnEnabled is not available in the Manifest.

Offset ([pncVectorOffset](#page-31-3)) starting from byte 0 and PN Info Length ([pncVector-](#page-31-4)

In the above example only Byte 3 and Byte 4 of the NM message contain Partial Net-

Note: Every bit of the PN Info Range represents one Partial Network. If the bit is set to 1 the Partial Network is requested. If the bit is set to 0 there is no request for this

**[SWS\_ANM\_00081]** dThe Nm shall optionally filter out messages containing Partial Network request information if they do not contain at least one bit set to 1 that corresponds to a Partial Network that is configured for this ECU.c*[\(RS\\_Nm\\_00150,](#page-10-4) [RS\\_-](#page-10-9)*

Note: When activated the Nm Message Filter Algorithm will filter out any Nm Message not containing at least one relevant Partial Network being requested (its Bit in the PN

**[SWS\_ANM\_00089] allNmMessagesKeepAwake** dIf no relevant Partial Network is requested in the received NM Message and [allNmMessagesKeepAwake](#page-32-6) is TRUE the Message shall not be filtered out from further Rx Indication handling.c*[\(RS\\_Nm\\_-](#page-10-4)*

Note: This is required to enable the ECU to stay awake on any kind of NM Message.

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

[Length](#page-31-4)).c*[\(RS\\_Nm\\_02520\)](#page-10-3)*

• PN Info Offset = 3

• PN Info Length = 2

work request information.

<span id="page-23-0"></span>Partial Network.

*[Nm\\_02527\)](#page-10-9)*

*[00150\)](#page-10-4)*

24 of 35

<span id="page-23-1"></span>bit vector set to 1).

Example:

<span id="page-24-0"></span>**7.9 Functional Cluster Lifecycle**

No special startup handling needed for Network Management. The environment is expected to take care that Network Management is running and able to serve communication requests as soon as network communication is needed. If and how the Nm is actually start up in advance depends on platform constraints like e.g. fast (re-)start etc.

<span id="page-24-3"></span>**[SWS\_ANM\_00090]**{DRAFT} **Communication Shutdown** dWhen a SigTERM is received by NM, any active Network Requests shall be withdrawn and NetworkCurrentState shall be set to false. Afterwards all provided service offers shall be

Note: The NetworkHardware might be shutdown afterwards. It is assumed that State-Management takes care that no shutdown is initiated while Network Communication is still needed and that active Network Requests during shutdown are an exceptional

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

<span id="page-24-1"></span>**7.9.1 Startup**

<span id="page-24-2"></span>**7.9.2 Shutdown**

situation.

25 of 35

stopped.c*[\(RS\\_Nm\\_00043\)](#page-9-6)*

The Network Management does not contain any APIs. All the functionality is pro-

The services provided by Network Management are not intended to be used by ap-

**Table 9.1: Port - NetworkState\_{NetworkHandle}**

<span id="page-25-2"></span>**Table 9.2: Service Interfaces - NetworkState**

**Table 9.3: Service Interface NetworkState - Field: NetworkCurrentState**

5

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

*Description* Request or Release PNC / VLAN / Physical Network to get active or to release

plications. Requests for networks shall be received from State Management.

*Description* Provides information about network status per NetworkHandle. Intended to be only used by State

*Kind* ProvidedPort *Interface* [NetworkState](#page-25-2)

MODEL**.**filterType**(**"NetworkHandle"**);**

<span id="page-25-0"></span>**8 API specification**

<span id="page-25-1"></span>**9 Service Interfaces**

*Name* NetworkState\_{NetworkHandle}

Management!

*Name* NetworkState *NameSpace* ara::nm

*Name* NetworkCurrentState

*Name* NetworkRequestedState

*Type* bool *HasGetter* true *HasNotifier* true *HasSetter* false

*Type* bool *HasGetter* true *HasNotifier* true

26 of 35

*Description* PNC / VLAN / Physical Network is currently active or not

vided via Services.

*Variation*

Fields

AUTOSAR AP R19-11

**FOR** NetworkHandle **:**

4

**Table 9.4: Service Interface NetworkState - Field: NetworkRequestedState**

<span id="page-26-4"></span>**[SWS\_ANM\_00082]**{DRAFT} dFor each configured [NmNetworkHandle](#page-29-0) one instance/port of the service interface NetworkState shall be created.c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

<span id="page-26-5"></span>**[SWS\_ANM\_00083]**{DRAFT} dThe value of the field NetworkCurrentState shall be true if all PNCs, VLANs and/or physical channels associated to this instance of the NetworkState service are in FULL\_COM. Otherwise the value shall be false.c*[\(RS\\_-](#page-10-4)*

Note: The consequence of [\[SWS\\_ANM\\_00083\]](#page-26-5) is, that a lowest wins strategy is ap-

**[SWS\_ANM\_00084]**{DRAFT} dNetwork Management shall consider each PNC, VLAN and/or physical channel as internally requested that is associated to an instance of the service NetworkState and the value of the field NetworkRequestedState has the

Note:The consequence of [\[SWS\\_ANM\\_00084\]](#page-26-6) is, that a highest wins strategy is applied, that means that if in any instance of the NetworkState Service the field NetworkRequestedState is set to true the target state of the associated

**[SWS\_ANM\_00085]**{DRAFT} dNetwork Management shall bring (or keep) all networks/physical channels to FULL\_COM that are either internally requested or externally re-

<span id="page-26-1"></span>**[SWS\_ANM\_00086]**{DRAFT} dA PNC is in FULL\_COM, if all physical channels, to

<span id="page-26-2"></span>**[SWS\_ANM\_00087]**{DRAFT} **Handling of external wake-up** dUpon detection of of an external wake-up, FULL\_COM shall be the target state for the corresponding channel(s). If Network Management is configured for that channel, the target state shall be Network Mode, with the default initial sub state Repeat Message.c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

<span id="page-26-3"></span>Note: Its up to the Platfrom Implementation how an external wakeup event is detected.

**[SWS\_ANM\_00088]**{DRAFT} **Default target state after start-up** dThe default target state after start up for channels for which no external wake-up has been detected shall

The following chapter summarizes the configuration parameters referred in this specification. These Parameters are partly redundand to the mentioned class tables from

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

*HasSetter* true

*[Nm\\_00150\)](#page-10-4)*

value true.c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

quested.c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

be NO\_COM.c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

27 of 35

<span id="page-26-0"></span>**10 Configuration parameters**

the manifest and shall not replace them.

<span id="page-26-7"></span>PNC/VLAN/channel(s) is Network Mode.

which it is mapped, are in FULL\_COM.c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

<span id="page-26-6"></span>plied.

long the NM shall stay in the Network Mode before transition into

how long the NM shall stay in the Repeat Message State.

transition into Bus-Sleep Mode shall take place.

NM message. User data excludes the PN information.

networking Range not supported true: Partial networking sup-

time is valid for the reset of PN requests by received messages. The value shall be the same for every channel. Thus it is a global

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

long the NM shall stay in the Prepare Bus-Sleep Mode before

**Parameter Description**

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

Note: The implementer should handle the above-mentioned configuration themselves (eg: as an included header file), as these configuration are not linked to the manifest

— AUTOSAR CONFIDENTIAL —

config parameter.

NM message.

ported.

NmNodeId Specifies the Node Identification of this NM node.

file in this release of the specification

28 of 35

NmUserDataEnabled Enables or disables support of user data information.

message.

sage.

start delay of the transmission.

the basis for transmit scheduling.

Prepare Bus-Sleep Mode shall take place.

<span id="page-28-1"></span>"Packet Too Big" messages and stores a MTU value for

stored for each destination after n seconds.

Ethernet Transceiver for partial network wakeup.

<span id="page-28-0"></span>**A Mentioned Class Tables**

*Class* **EthernetCommunicationConnector**

maximum Transmission Unit

network

pathMtu

pncFilterData

unicastNetwork

communication

29 of 35

*Class* **MachineDesign**

Connector Communication

<span id="page-28-2"></span>Connector

system. **Tags:**

atp.Status=draft

meta-classes mentioned in the context of this document.

*Note* Ethernet specific attributes to the CommunicationConnector. **Tags:**atp.ManifestKind=MachineManifest

Endpoint NetworkEndpoint \* ref NetworkEndpoints

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SystemDesign

atp.ManifestKind=MachineManifest

*Attribute Type Mult. Kind Note*

atp.recommendedPackage=MachineDesigns

*Attribute Type Mult. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing

PositiveInteger 0..1 attr This attribute specifies the maximum transmission unit in bytes.

machine.

each destination address.

**Tags:**atp.Status=draft

Service Instance is defined.

**Tags:**atp.Status=draft

machine.

\* aggr This aggregation defines the network connection of the

reset time is valid for the reset of PN requests.

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology

*Base ARObject*, *CommunicationConnector*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

Enabled Boolean 0..1 attr If enabled the IPv4/IPv6 processes incoming ICMP

Mask PositiveUnlimitedInteger 0..1 attr Bit mask for Ethernet Payload used to configure the

Endpoint NetworkEndpoint 0..1 ref Network Endpoint that defines the IPAddress of the

<span id="page-28-3"></span>**Table A.1: EthernetCommunicationConnector**

*Note* This meta-class represents the ability to define requirements on a Machine in the context of designing a

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

accessControl AccessControlEnum 0..1 attr This attribute defines how the access restriction to the

pnResetTimer TimeValue 0..1 attr Specifies the runtime of the reset timer in seconds. This

5

— AUTOSAR CONFIDENTIAL —

pathMtuTimeout TimeValue 0..1 attr If this value is >0 the IPv4/IPv6 will reset the MTU value

\* aggr Set of service discovery configuration settings that are

defined on the machine for individual Communication

4

<span id="page-29-0"></span>**Table A.2: MachineDesign**

partialNetwork [PncMappingIdent](#page-30-0) \* ref Reference to a Partial Network that is included in the Nm

<span id="page-29-3"></span>**Table A.3: NmNetworkHandle**

machine [MachineDesign](#page-28-3) 0..1 ref Reference to the machine that contains the NmNode.

<span id="page-29-2"></span>nmNodeId Integer 0..1 attr Node identifier of local NmNode. Shall be unique in the

**Table A.4: NmNode**

*Note* Describes a mapping between one or several Virtual Function Clusters onto Partial Network Clusters. A

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

*Note* Group of partialNetworks and/or VLANs that can be controlled collectively.

*Package* M2::AUTOSARTemplates::SystemTemplate::NetworkManagement *Note* The linking of NmEcus to NmClusters is realized via the NmNodes.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Subclasses* CanNmNode, FlexrayNmNode, J1939NmNode, [UdpNmNode](#page-32-7)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::PncMapping

*Attribute Type Mult. Kind Note*

ServiceInstances.

*Base ARObject*, *Describable*

Connectors.

NetworkHandle. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

NmCluster.

<span id="page-29-1"></span>Virtual Function Cluster is realized by a PortGroup. A Partial Network Cluster is realized by one or more

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

Handle.

\* ref Reference to a VLAN that is included in the NmNetwork

**Tags:**atp.Status=draft

*Class* **MachineDesign**

Config ServiceDiscovery

*Class* **NmNetworkHandle**

*Base ARObject*, *Referrable*

vlan [EthernetCommunication](#page-28-1) [Connector](#page-28-1)

*Class NmNode* (abstract)

*Class* **PncMapping**

30 of 35

Configuration

Implementation

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

serviceDiscover

Partial Network Cluster. This reference is optional, since this could be used for starting and stopping Consumed ProvidedServiceInstanceGroup according the requested

represents the absolute bit position of this Partial Network

will be woken up as soon as a channel wakeup occurs on a channel where this PNC is assigned to. This is ensured by adding this PNC to the corresponding channel wakeup

PncMapping. It shall be unique in the System scope.

Network Cluster. This reference is optional in case that the System Description doesn't use a complete Software Component Description (VFB View). This supports the

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

partial network, but is not necessarily needed.

4

ident [PncMappingIdent](#page-30-0) 0..1 aggr This adds the ability to become referrable to PncMapping.

pncIdentifier PositiveInteger <sup>1</sup> attr Identifer of the Partial Network Cluster. This number

Enable Boolean 0..1 attr If this parameter is available and set to true then this PNC

shortLabel Identifier 0..1 attr This attribute specifies an identifying shortName for the

<span id="page-30-0"></span>**Table A.5: PncMapping**

*Note* This meta-class is created to add the ability to become the target of a reference to the non-Referrable

**Table A.6: PncMappingIdent**

5

— AUTOSAR CONFIDENTIAL —

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

vfc PortGroup \* iref Virtual Function Cluster to be mapped onto a Partial

communication channel.

**Stereotypes:** atpVariation

Cluster in the NM Pdu.

Partial Network Cluster. **Tags:**atp.Status=draft

inclusion of legacy systems.

\* ref ConsumedProvidedServiceInstanceGroup used in a

**Tags:**vh.latestBindingTime=postBuild

sources during upstream mapping.

\* ref Reference to ServiceInstances that are participating in a

Channel PhysicalChannel \* ref This reference maps the partial network to a

*Class* **PncMapping**

serviceInstance AdaptivePlatform

*Class* **PncMappingIdent**

*Base ARObject*, *Referrable*

*Class* **System**

31 of 35

PncMapping.

ServiceInstance

*Package* M2::AUTOSARTemplates::SystemTemplate::PncMapping

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::SystemTemplate *Note* The top level element of the System Description.

**Tags:**atp.recommendedPackage=Systems

*Attribute Type Mult. Kind Note*

ConsumedProvided ServiceInstanceGroup

physical

pncConsumed Provided ServiceInstance Group

pncWakeup

All Fibex Elements used within a System Description shall

atpVariation: In order to describe a product-line, all Fibex

Communication and Topology.

Elements can be optional. **Stereotypes:** atpVariation

System Description.

**Tags:**

**Tags:**

**Table A.7: System**

nmCbvPosition Integer 0..1 attr Defines the position of the control bit vector within the Nm

Time TimeValue <sup>1</sup> attr Period of a NmPdu in seconds. It determines the periodic

<span id="page-31-0"></span>Timeout TimeValue <sup>1</sup> attr Network Timeout for NmPdus in seconds. It denotes the

5

— AUTOSAR CONFIDENTIAL —

place.

*Package* M2::AUTOSARTemplates::SystemTemplate::NetworkManagement

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *NmCluster*, *Referrable*

**Tags:**atp.ManifestKind=MachineManifest

*Attribute Type Mult. Kind Note*

be referenced from the System Element.

**Tags:**vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

information vector (in bytes).

atp.Splitkey=shortName, variationPoint.shortLabel

is defined in bytes as an index starting with 0.

0..1 aggr Aggregation of the root software composition, containing

**Stereotypes:** atpSplitable; atpVariation

0..1 aggr Configuration of a UDP port and UDP multicast IP

**Tags:**atp.Status=draft

Pdu (Byte positon).

address of the Nm communication on a VLAN.

rate in the periodic transmission mode with bus load reduction and is the basis for transmit scheduling in the periodic transmission mode without bus load reduction.

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

time how long the UdpNm shall stay in the Network Mode before transition into Prepare Bus-Sleep Mode shall take

partial networking request release information vector that

all software components in the System in a hierarchical structure. This element is not required when the System description is used for a network-only use-case.

atpVariation: The RootSwCompositionPrototype can vary.

atp.Splitkey=shortName, variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

4

fibexElement FibexElement \* ref Reference to ASAM FIBEX elements specifying

mapping SystemMapping \* aggr Aggregation of all mapping aspects relevant in the

<span id="page-31-4"></span>Length PositiveInteger 0..1 attr Length of the partial networking request release

<span id="page-31-3"></span>pncVectorOffset PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of the

*Class* **System**

pncVector

rootSoftware

network

<span id="page-31-2"></span>nmMsgCycle

nmNetwork

32 of 35

Composition RootSwComposition Prototype

*Class* **UdpNmCluster**

Configuration UdpNmNetwork

*Note* Udp specific NmCluster attributes

<span id="page-31-1"></span>Configuration

the time how long the NM shall stay in the Repeat

in the NM message. User data excludes the PN

the Nm message. User data excludes the PN information.

the time how long the CanNm shall stay in the Prepare Bus-Sleep Mode before transition into Bus-Sleep Mode

PhysicalChannel) this UdpNmCluster shall apply to.

false: Only NM PDUs with a Partial Network Information Bit (PNI) = true and containing a Partial Network request for this ECU trigger the standard RX indication handling

true: Every NM PDU triggers the standard RX indication

represents the UdpNmNode in the topology description.

node. It determines the start delay of the transmission.

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

4

within the NmPdu.

Message State.

information.

**Tags:**atp.Status=draft

0..1 ref Reference to the vlan (represented by the Ethernet

and thus keep the ECU awake

0..1 ref Reference to the CommunicationConnector that

**Tags:**atp.Status=draft

Specified in seconds.

handling and keeps the ECU awake

shall take place.

<span id="page-32-3"></span>nmNidPosition Integer 0..1 attr Defines the byte position of the source node identifier

<span id="page-32-1"></span>MessageTime TimeValue <sup>1</sup> attr Timeout for Repeat Message State in seconds. Defines

<span id="page-32-4"></span>Length Integer 0..1 attr Defines the length in bytes of the user data contained in

Offset PositiveInteger 0..1 attr Specifies the offset (in bytes) of the user data information

<span id="page-32-2"></span>SleepTime TimeValue <sup>1</sup> attr Timeout for bus calm down phase in seconds. It denotes

<span id="page-32-7"></span>**Table A.8: UdpNmCluster**

*Package* M2::AUTOSARTemplates::SystemTemplate::NetworkManagement

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[NmNode](#page-29-3)*, *Referrable*

<span id="page-32-6"></span>KeepAwake Boolean 0..1 attr Specifies if Nm drops irrelevant NM PDUs.

Offset TimeValue <sup>1</sup> attr Node specific time offset in the periodic transmission

**Table A.9: UdpNmNode**

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

— AUTOSAR CONFIDENTIAL —

**Tags:**atp.ManifestKind=MachineManifest

*Attribute Type Mult. Kind Note*

[EthernetCommunication](#page-28-1)

<span id="page-32-0"></span>**B History of Specification Items**

[Connector](#page-28-1)

appear as hyperlinks in the document.

*Class* **UdpNmCluster**

vlan EthernetPhysical

*Class* **UdpNmNode**

Channel

*Note* Udp specific NM Node attributes.

nmRepeat

nmUserData

nmUserData

nmWaitBus

allNmMessages

communication Connector

<span id="page-32-5"></span>nmMsgCycle

33 of 35

<span id="page-33-0"></span>**B.1 Specification Item History of this document compared to**

**Table B.1: Added Traceables in R19-11**

5

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

**AUTOSAR R19-03.**

<span id="page-33-1"></span>**B.1.1 Added Traceables in R19-11**

<span id="page-33-2"></span>**B.1.2 Changed Traceables in R19-11**

[\[SWS\\_ANM\\_00087\]](#page-26-2) Handling of external wake-up [\[SWS\\_ANM\\_00088\]](#page-26-3) Default target state after start-up [\[SWS\\_ANM\\_00089\]](#page-23-1) allNmMessagesKeepAwake [\[SWS\\_ANM\\_00090\]](#page-24-3) Communication Shutdown

**Number Heading**

**Number Heading**

[\[SWS\\_ANM\\_00004\]](#page-15-1) [\[SWS\\_ANM\\_00005\]](#page-16-1) [\[SWS\\_ANM\\_00007\]](#page-17-1) [\[SWS\\_ANM\\_00008\]](#page-17-2) [\[SWS\\_ANM\\_00009\]](#page-17-3) [\[SWS\\_ANM\\_00013\]](#page-17-5) [\[SWS\\_ANM\\_00022\]](#page-18-8) [\[SWS\\_ANM\\_00024\]](#page-19-3) [\[SWS\\_ANM\\_00028\]](#page-19-5) [\[SWS\\_ANM\\_00031\]](#page-19-4) [\[SWS\\_ANM\\_00033\]](#page-20-4) [\[SWS\\_ANM\\_00034\]](#page-20-10) [\[SWS\\_ANM\\_00035\]](#page-20-5) [\[SWS\\_ANM\\_00040\]](#page-20-6) [\[SWS\\_ANM\\_00044\]](#page-21-2) [\[SWS\\_ANM\\_00047\]](#page-21-4) [\[SWS\\_ANM\\_00051\]](#page-22-6) [\[SWS\\_ANM\\_00055\]](#page-22-7) [\[SWS\\_ANM\\_00062\]](#page-15-2) [\[SWS\\_ANM\\_00063\]](#page-14-1) [\[SWS\\_ANM\\_00066\]](#page-14-3) [\[SWS\\_ANM\\_00067\]](#page-14-2) [\[SWS\\_ANM\\_00070\]](#page-17-6)

34 of 35

4

**Table B.2: Changed Traceables in R19-11**

**Table B.3: Deleted Traceables in R19-11**

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_NetworkManagement

**Number Heading**

**Number Heading**

<span id="page-34-0"></span>**B.1.3 Deleted Traceables in R19-11**

[\[SWS\\_ANM\\_00081\]](#page-23-0)

[SWS\_ANM\_00001] [SWS\_ANM\_00039] [SWS\_ANM\_00048] [SWS\_ANM\_00068]

35 of 35