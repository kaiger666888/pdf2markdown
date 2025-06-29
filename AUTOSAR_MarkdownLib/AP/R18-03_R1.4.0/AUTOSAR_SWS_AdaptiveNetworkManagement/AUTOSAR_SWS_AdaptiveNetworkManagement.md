Specification of Network Management for Adaptive

Platform

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

• Initial relase

**Document Title**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 898

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

1 of 29

Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 29

writing from the publisher.

Platform

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-7-0) 8

[5 Dependencies to other modules](#page-8-0) 9

[6 Requirements Tracing](#page-9-0) 10

[7 Functional specification](#page-11-0) 12

[8 API specification](#page-25-0) 26

— AUTOSAR CONFIDENTIAL —

[8.1 Network State Interface](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.1.1 Methods](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

[7.1 Architectural Overview](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2 Network Management Algorithm](#page-12-0) . . . . . . . . . . . . . . . . . . . . . 13 [7.3 NetworkState](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.4 Operational Modes](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4.1 Network Mode](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.4.1.1 Repeat Message State](#page-16-0) . . . . . . . . . . . . . . . . . 17 [7.4.1.2 Normal Operation State](#page-16-1) . . . . . . . . . . . . . . . . 17 [7.4.1.3 Ready Sleep State](#page-17-0) . . . . . . . . . . . . . . . . . . . 18 [7.4.2 Prepare Bus-Sleep Mode](#page-17-1) . . . . . . . . . . . . . . . . . . . . 18 [7.4.3 Bus-Sleep Mode](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.5 Message Format](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.5.1 Source Node Identifier](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . 20 [7.5.2 Control Bit Vector](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.5.3 User Data](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.6 Nm Transmission](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.6.1 Transmission Scheduling](#page-21-1) . . . . . . . . . . . . . . . . . . . . 22 [7.7 Nm Reception](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.8 Partial Networking](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.8.1 Partial Network State Machine](#page-23-1) . . . . . . . . . . . . . . . . . 24 [7.8.2 Rx Handling of NM messages](#page-23-2) . . . . . . . . . . . . . . . . . 24 [7.8.3 Tx Handling of NM messages](#page-23-3) . . . . . . . . . . . . . . . . . 24 [7.8.4 NM message Filter Algorithm](#page-24-0) . . . . . . . . . . . . . . . . . . 25

[3.1 Input documents](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2 Related specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Applicability to car domains](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . 8

[5.1 Platform dependencies](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.2 Protocol layer dependencies](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

3 of 29

Platform

[8.1.2 Field](#page-25-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2 User Data Interface](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.1 Field](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[9 Configuration parameters](#page-27-0) 28

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

4 of 29

Platform

<span id="page-4-0"></span>**1 Introduction and functional overview**

Management for the AUTOSAR Adaptive Platform.

works).

5 of 29

information in the NM message.

This specification describes the functionality, API and the configuration of the Network

Adaptive Network Management (NM) is intended to work independent of the communication stack used. Its main purpose is to coordinate the transition between normal operation and bus-sleep mode of the underlying networks (physical and partial net-

In addition to the core functionality, services are provided to access the user data

**Figure 1.1: Architecture overview**

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

Platform

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

CWU Car Wakeup

**Terms: Description:**

Repeat Message Request Bit In-

dication

6 of 29

CBV Control Bit Vector

The glossary below includes acronyms and abbreviations relevant to the Adaptive Net-

NM cluster Set of NM nodes coordinated with the use of the NM algorithm. NM message Refers to the payload transmitted in a packet. It contains the NM

NM packet Refers to an Ethernet Frame containing an IP as well as an UDP

— AUTOSAR CONFIDENTIAL —

Vector and the Source Node Identifier.

header in addition to a NM message.

User Data, Partial Network Information as well as the Control Bit

Repeat Message Bit set in the Control Bit Vector of a received

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

work Management that are not included in the AUTOSAR glossary [\[1\]](#page-6-3).

API Application Programming Interface

CM Communication Management

MTU Maximum Transmission Unit NM Network Management PN Partial Network

PNI Partial Network Information UDP User Datagram Protocol

Bus communication Communication on the physical medium

PN communication Communication during partial network operation

NM message.

EM Execution Management IP Internet Protocol

Platform

<span id="page-6-0"></span>**3 Related documentation**

<span id="page-6-1"></span>**3.1 Input documents**

AUTOSAR\_TR\_Glossary

<span id="page-6-2"></span>**3.2 Related specification**

<span id="page-6-4"></span>[2] UDP Network Management Protocol Specification

AUTOSAR\_RS\_AdaptiveNetworkManagement

AUTOSAR\_PRS\_UDPNetworkManagementProtocol

<span id="page-6-5"></span>[3] Requirements on Network Management for Adaptive Platform

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

<span id="page-6-3"></span>[1] Glossary

N/A

7 of 29

Platform

<span id="page-7-0"></span>**4 Constraints and assumptions**

chapter [7.3](#page-13-0) is not available in the manifest.

<span id="page-7-2"></span>**4.2 Applicability to car domains**

The Adaptive Network Management is actually only supporting UdpNM.

The Adaptive Network Management cannot be configured as the master network co-

The Adaptive Network Management does not support coordinated shutdown using the

The Adaptive Network Management does not support passive mode and passive

The API's described in this specification will be reworked depending on the final solu-

Modelling part for mapping the logical networks to the BitVector positions as defined in

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

tion for the planned State Manager and therefore shall be considered draft.

AUTOSAR Adaptive Network Management can be used for all car domains.

<span id="page-7-1"></span>**4.1 Limitations**

information in CBV.

ordinator.

startup.

8 of 29

Platform

<span id="page-8-0"></span>**5 Dependencies to other modules**

There are no dependencies to other functional clusters.

This specification is part of the AUTOSAR Adaptive Platform and therefore depends

The Adaptive Network Management is based on the protocol mentioned in PRS UDP-

Adaptive Network Management uses functionality of the underlying communication

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

stack in order to send or receive NM messages on the physical networks.

<span id="page-8-1"></span>**5.1 Platform dependencies**

<span id="page-8-2"></span>**5.2 Protocol layer dependencies**

NetworkManagementProtocol [\[2\]](#page-6-4).

on it.

9 of 29

Platform

[\[SWS\\_ANM\\_00001\]](#page-12-1) [\[SWS\\_ANM\\_00004\]](#page-14-1) [\[SWS\\_ANM\\_00005\]](#page-15-1) [\[SWS\\_ANM\\_00006\]](#page-15-2) [\[SWS\\_ANM\\_00007\]](#page-15-3) [\[SWS\\_ANM\\_00008\]](#page-15-4) [\[SWS\\_ANM\\_00009\]](#page-16-2) [\[SWS\\_ANM\\_00010\]](#page-16-3) [\[SWS\\_ANM\\_00012\]](#page-16-4) [\[SWS\\_ANM\\_00013\]](#page-16-5) [\[SWS\\_ANM\\_00017\]](#page-16-6) [\[SWS\\_ANM\\_00021\]](#page-17-2) [\[SWS\\_ANM\\_00036\]](#page-19-3) [\[SWS\\_ANM\\_00043\]](#page-21-2) [\[SWS\\_ANM\\_00044\]](#page-21-3) [\[SWS\\_ANM\\_00045\]](#page-21-4) [\[SWS\\_ANM\\_00046\]](#page-21-5) [\[SWS\\_ANM\\_00047\]](#page-21-6) [\[SWS\\_ANM\\_00054\]](#page-21-7) [\[SWS\\_ANM\\_00061\]](#page-11-2) [\[SWS\\_ANM\\_00062\]](#page-14-2) [\[SWS\\_ANM\\_00070\]](#page-16-7) [\[SWS\\_ANM\\_00075\]](#page-25-4) [\[SWS\\_ANM\\_00076\]](#page-25-5)

[\[SWS\\_ANM\\_00011\]](#page-16-8) [\[SWS\\_ANM\\_00014\]](#page-16-9) [\[SWS\\_ANM\\_00015\]](#page-16-10) [\[SWS\\_ANM\\_00016\]](#page-16-11) [\[SWS\\_ANM\\_00018\]](#page-16-12) [\[SWS\\_ANM\\_00019\]](#page-17-3) [\[SWS\\_ANM\\_00020\]](#page-17-4) [\[SWS\\_ANM\\_00022\]](#page-17-5) [\[SWS\\_ANM\\_00023\]](#page-17-6) [\[SWS\\_ANM\\_00025\]](#page-17-7) [\[SWS\\_ANM\\_00026\]](#page-18-1) [\[SWS\\_ANM\\_00030\]](#page-18-2)

[\[SWS\\_ANM\\_00024\]](#page-17-8)

[\[SWS\\_ANM\\_00031\]](#page-18-3) [\[SWS\\_ANM\\_00063\]](#page-13-1)

[\[SWS\\_ANM\\_00024\]](#page-17-8)

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

The following table references the requirements specified in RS Adaptive Network Management [\[3\]](#page-6-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not

**Requirement Description Satisfied by**

different types of communication systems which are in the scope of Autosar and support a bus

<span id="page-9-1"></span>**[RS\_Nm\_00044]** The NM shall be applicable to

<span id="page-9-3"></span>**[RS\_Nm\_00047]** NM shall provide a service to

request.

<span id="page-9-4"></span>**[RS\_Nm\_00048]** NM shall put the communication

<span id="page-9-2"></span>**[RS\_Nm\_00050]** The NM shall provide the current state of NM

switched off.

<span id="page-9-5"></span>**[RS\_Nm\_00054]** There shall be a deterministic

10 of 29

request to keep the bus awake and a service to cancel this

controller into sleep mode if there is no bus communication

time from the point where all nodes agree to go to bus sleep to the point where bus is

— AUTOSAR CONFIDENTIAL —

sleep mode.

<span id="page-9-0"></span>**6 Requirements Tracing**

fulfilled by this document.

Platform

[\[SWS\\_ANM\\_00007\]](#page-15-3) [\[SWS\\_ANM\\_00013\]](#page-16-5) [\[SWS\\_ANM\\_00028\]](#page-18-4) [\[SWS\\_ANM\\_00033\]](#page-19-4) [\[SWS\\_ANM\\_00035\]](#page-19-5) [\[SWS\\_ANM\\_00040\]](#page-20-1) [\[SWS\\_ANM\\_00044\]](#page-21-3) [\[SWS\\_ANM\\_00047\]](#page-21-6) [\[SWS\\_ANM\\_00049\]](#page-23-4) [\[SWS\\_ANM\\_00050\]](#page-23-5) [\[SWS\\_ANM\\_00051\]](#page-23-6) [\[SWS\\_ANM\\_00060\]](#page-20-2) [\[SWS\\_ANM\\_00069\]](#page-23-7) [\[SWS\\_ANM\\_00072\]](#page-20-3) [\[SWS\\_ANM\\_00073\]](#page-23-8) [\[SWS\\_ANM\\_00077\]](#page-23-9) [\[SWS\\_ANM\\_00081\]](#page-24-1)

[\[SWS\\_ANM\\_00037\]](#page-20-4) [\[SWS\\_ANM\\_00038\]](#page-20-5) [\[SWS\\_ANM\\_00071\]](#page-20-6)

[\[SWS\\_ANM\\_00039\]](#page-20-7) [\[SWS\\_ANM\\_00080\]](#page-26-2)

[\[SWS\\_ANM\\_00039\]](#page-20-7) [\[SWS\\_ANM\\_00048\]](#page-22-1) [\[SWS\\_ANM\\_00078\]](#page-26-3) [\[SWS\\_ANM\\_00079\]](#page-26-4)

[\[SWS\\_ANM\\_00033\]](#page-19-4) [\[SWS\\_ANM\\_00034\]](#page-19-6)

[\[SWS\\_ANM\\_00034\]](#page-19-6)

[\[SWS\\_ANM\\_00052\]](#page-23-10) [\[SWS\\_ANM\\_00053\]](#page-23-11) [\[SWS\\_ANM\\_00067\]](#page-13-2) [\[SWS\\_ANM\\_00068\]](#page-13-3)

[\[SWS\\_ANM\\_00067\]](#page-13-2) [\[SWS\\_ANM\\_00068\]](#page-13-3)

[\[SWS\\_ANM\\_00055\]](#page-24-2) [\[SWS\\_ANM\\_00067\]](#page-13-2) [\[SWS\\_ANM\\_00068\]](#page-13-3)

[\[SWS\\_ANM\\_00052\]](#page-23-10) [\[SWS\\_ANM\\_00053\]](#page-23-11)

[\[SWS\\_ANM\\_00064\]](#page-13-4) [\[SWS\\_ANM\\_00066\]](#page-13-5)

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

**Requirement Description Satisfied by**

algorithm shall allow any node to integrate into an already running

the possibility to send user data

the possibility to get user data

local node identifier to the

associated with it a node identifier that is unique in the

Networking on CAN, FlexRay

contain a PNI (Partial Network

for requesting Partial Network

— AUTOSAR CONFIDENTIAL —

combined partial network request status EIRA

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

<span id="page-10-1"></span>**[RS\_Nm\_02517]** <Bus>Nm shall support Partial

<span id="page-10-2"></span>**[RS\_Nm\_02519]** The NM Control Bit Vector shall

<span id="page-10-3"></span>**[RS\_Nm\_02520]** <Bus>Nm shall evaluate the PNI

<span id="page-10-10"></span>**[RS\_Nm\_02521]** <Bus>Nm shall set the PNI bit

<span id="page-10-0"></span>**[RS\_Nm\_02522]** <Bus>Nm shall calculate the

11 of 29

functionality

configurable

Platform

The Adaptive Network Management offers services that allow the applications to re-

**[SWS\_ANM\_00061]** d The NM Service shall have a service instance per physical chan-

Note: NM instance may either be a separate thread or a separate executable (up to

<span id="page-11-3"></span>**Figure 7.1: Overview Of NmService**

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

<span id="page-11-0"></span>**7 Functional specification**

2) Support for partial networking

<span id="page-11-1"></span>**7.1 Architectural Overview**

nel. c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

implementation).

12 of 29

To do so, the following functionalities are provided:

1) Methods for requesting and releasing networks

3) Methods to access the user data information

<span id="page-11-2"></span>Figure [7.1](#page-11-3) gives an overview of the Adaptive NM service.

quest the necessary network states (either partial or physical).

Platform

<span id="page-12-0"></span>**7.2 Network Management Algorithm**

system.

to the sleep mode.

*[\(RS\\_Nm\\_00044\)](#page-9-1)*

13 of 29

awake by transmitting NM packets.

by the following key-requirement.

The AUTOSAR Adaptive NM is based on decentralized direct network management strategy, which means that every network node performs activities self-sufficient depending only on the NM packets received and/or transmitted within the communication

The AUTOSAR Adaptive NM algorithm is based on periodic NM packets, which are received by all nodes in the cluster via multicast. Reception of NM packets indicates that sending nodes want to keep the NM-cluster awake. If any node is ready to go to sleep mode, it stops sending NM packets, but as long as NM packets from other nodes are received, it postpones transition to sleep mode. Finally, if a dedicated timer elapses because no NM packets are received anymore, every node initiates transition

If any node in the NM-cluster requires bus-communication, it can keep the NM-cluster

The main concept of the AUTOSAR Adaptive NM coordination algorithm can be defined

<span id="page-12-1"></span>**[SWS\_ANM\_00001]** d Every network node shall transmit periodic NM messages as long as it requires bus-communication; otherwise it shall not transmit NM messages. c

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

Platform

Network State Bitvector represents the state of a single logical network. A logical

**[SWS\_ANM\_00063]** dEach bit in the Network State Bitvector represents the actual

<span id="page-13-4"></span>**[SWS\_ANM\_00064]** dEach logical network has a fixed reserved bit position in the Net-

Note: If the value of the bit is 1, it implies that the network is in requested mode. If the

**[SWS\_ANM\_00066]** dNetwork State BitVector shall be mapped over the manifest to

<span id="page-13-2"></span>**[SWS\_ANM\_00067]** dIn case of partial networking a mapping between partial network(s) Bit and physical network(s) needs to be configured. c*[\(RS\\_Nm\\_02517,](#page-10-1)*

**[SWS\_ANM\_00068]** dIn case of no partial networking, the mapping will be done between Bit position(s) and physical network(s). c*[\(RS\\_Nm\\_02517,](#page-10-1) [RS\\_Nm\\_02519,](#page-10-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

<span id="page-13-0"></span>**7.3 NetworkState**

<span id="page-13-1"></span>network can be a partial or a physical network.

state of a single logical network. c*[\(RS\\_Nm\\_00050\)](#page-9-2)*

work State Bitvector parameter. c*[\(RS\\_Nm\\_02522\)](#page-10-0)*

the logical networks. c*[\(RS\\_Nm\\_02522\)](#page-10-0)*

<span id="page-13-3"></span>*[RS\\_Nm\\_02519,](#page-10-2) [RS\\_Nm\\_02520\)](#page-10-3)*

*[RS\\_Nm\\_02520\)](#page-10-3)*

14 of 29

<span id="page-13-5"></span>value of the bit is 0, it implies that the network is being released.

Platform

<span id="page-14-0"></span>**7.4 Operational Modes**

modes:

15 of 29

c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

tioned in Figure [7.2.](#page-15-5) c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

• Network Mode (see [7.4.1\)](#page-15-0)

• Bus-Sleep Mode (see [7.4.3\)](#page-18-0)

• Prepare Bus-Sleep Mode (see [7.4.2\)](#page-17-1)

<span id="page-14-2"></span>This chapter describes the operational modes of the AUTOSAR Adaptive NM.

<span id="page-14-1"></span>networking, the Nm module should additionally take care of relevant PNs.

These modes will not be visible to the Adaptive Application as it is.

denoted in green and error handling related transmissions in red.

And the logical network information bit will be set to 1.

**[SWS\_ANM\_00062]** d Each NM Service instance shall realize the state machine men-

Note: The state machine in Figure [7.2](#page-15-5) is applied to physical channels. In case of partial

**[SWS\_ANM\_00004]** d The AUTOSAR Adaptive NM shall contain three operational

When the NM is in Network mode it implies that the network is requested or active.

When the NM is in Prepare Bus-Sleep or Bus-Sleep Mode, It implies that the network

The following figure shows the state diagram. Mode change related transitions are

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

is released or inactive. And the logical network information bit will be set to 0.

Platform

<span id="page-15-5"></span>**Figure 7.2: State Chart Diagram**

<span id="page-15-2"></span>**[SWS\_ANM\_00006]** d When the Network Mode is entered from Bus-Sleep Mode or Prepare Bus-Sleep Mode, by default, the Repeat Message State shall be entered. c

<span id="page-15-4"></span>**[SWS\_ANM\_00007]** d When the Network Mode is entered, the NM-Timeout Timer shall be started with the value NmTimeoutTime. c*[\(RS\\_Nm\\_00044,](#page-9-1) [RS\\_Nm\\_00150\)](#page-10-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

<span id="page-15-1"></span>**[SWS\_ANM\_00005]** d The Network Mode shall consist of three internal states:

<span id="page-15-0"></span>**7.4.1 Network Mode**

c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

<span id="page-15-3"></span>*[\(RS\\_Nm\\_00044\)](#page-9-1)*

16 of 29

• Repeat Message State (see [7.4.1.1\)](#page-16-0)

• Normal Operation State (see [7.4.1.2\)](#page-16-1)

• Ready Sleep State (see [7.4.1.3\)](#page-17-0)

Platform

**[SWS\_ANM\_00008]** d Upon successful reception of a NM message in Network Mode,

<span id="page-16-2"></span>**[SWS\_ANM\_00009]** d Upon transmission of a NM message in Network Mode, the

<span id="page-16-3"></span>**[SWS\_ANM\_00010]** d The NM-Timeout Timer shall be reset every time it is started or

The Repeat Message State ensures, that any transition from Bus-Sleep or Prepare Bus-Sleep to the Network Mode becomes visible for the other nodes on the network.

**[SWS\_ANM\_00011]** d When the Repeat Message State is entered from Bus-Sleep Mode, Prepare-Bus-Sleep Mode, Normal Operation State or Ready Sleep State trans-

<span id="page-16-4"></span>**[SWS\_ANM\_00012]** d When the NM-Timeout Timer expires in the Repeat Message

<span id="page-16-5"></span>**[SWS\_ANM\_00013]** d The NM shall stay in the Repeat Message State for a configurable amount of time determined by the NmRepeatMessageTime; after that time the

<span id="page-16-9"></span>**[SWS\_ANM\_00014]** d When Repeat Message State is left, the Normal Operation State

<span id="page-16-10"></span>**[SWS\_ANM\_00015]** d When Repeat Message State is left, the Ready Sleep State

<span id="page-16-7"></span>**[SWS\_ANM\_00070]** d The Repeat Message State is entered from Bus-Sleep Mode, Prepare-Bus-Sleep Mode, when a logical network is requested using RequestNetwork

The Normal Operation State ensures that any node can keep the NM-cluster awake as

**[SWS\_ANM\_00016]** d When the Normal Operation State is entered from Ready Sleep

<span id="page-16-6"></span>**[SWS\_ANM\_00017]** d When the NM-Timeout Timer expires in the Normal Operation

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

State, transmission of NM messages shall be started. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

<span id="page-16-12"></span>State, the NM-Timeout Timer shall be restarted. c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

<span id="page-16-8"></span>Additionally, it ensures that any node stays active for a minimum amount of time.

mission of NM messages shall be (re-) started. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

State, the NM-Timeout Timer shall be restarted. c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

Repeat Message State shall be left. c*[\(RS\\_Nm\\_00044,](#page-9-1) [RS\\_Nm\\_00150\)](#page-10-4)*

shall be entered, if the network has been requested. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

shall be entered, if the network has been released. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

the NM-Timeout Timer shall be restarted. c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

NM-Timeout Timer shall be restarted. c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

restarted. c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

method. c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

17 of 29

<span id="page-16-1"></span>**7.4.1.2 Normal Operation State**

<span id="page-16-11"></span>long as the network functionality is required.

<span id="page-16-0"></span>**7.4.1.1 Repeat Message State**

Platform

**[SWS\_ANM\_00018]** d When the network is released and the current state is Normal Operation State, the Normal Operation State shall be left and the Ready Sleep state

<span id="page-17-3"></span>**[SWS\_ANM\_00019]** d If Repeat Message Request Bit (set in the CBV of the received NM message) is received in the Normal Operation State, the Normal Operation State

The Ready Sleep State ensures that any node in the NM-cluster waits with the transition to the Prepare Bus-Sleep Mode as long as any other node keeps the NM-cluster

**[SWS\_ANM\_00020]** d When the Ready Sleep State is entered from Repeat Message State or Normal Operation State, transmission of NM messages shall be stopped. c

**[SWS\_ANM\_00021]** d When the NM-Timeout Timer expires in the Ready Sleep State, the Ready Sleep State shall be left and the Prepare Bus-Sleep Mode shall be entered.

<span id="page-17-5"></span>**[SWS\_ANM\_00022]** d When the network is requested and the current state is the Ready Sleep State, the Ready Sleep State shall be left and the Normal Operation

<span id="page-17-6"></span>**[SWS\_ANM\_00023]** d If Repeat Message Request Bit (set in the CBV of the received NM message) is received in the Ready Sleep State, the Ready Sleep State shall be

**Note:** Handling of multiple transition conditions which might arise at the same time (e.g. NM-Timeout timer expires vs. network is requested) is considered to be

The purpose of the Prepare Bus Sleep state is to ensure that all nodes have time to stop their network activity before the Bus Sleep state is entered. Bus activity is calmed down (i.e. queued messages are transmitted in order to empty all TX-buffers) and

**[SWS\_ANM\_00024]** d The NM shall stay in the Prepare Bus-Sleep Mode for an amount of time determined by the NmWaitBusSleepTime; after that time, the Prepare Bus-Sleep Mode shall be left and the Bus-Sleep Mode shall be entered. c*[\(RS\\_Nm\\_00048,](#page-9-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

left and the Repeat Message State shall be entered. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

<span id="page-17-8"></span>finally there is no activity on the bus in the Prepare Bus-Sleep Mode.

shall be left and the Repeat Message State shall be entered. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

shall be entered. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

<span id="page-17-0"></span>**7.4.1.3 Ready Sleep State**

<span id="page-17-4"></span>awake.

<span id="page-17-2"></span>*[\(RS\\_Nm\\_00047\)](#page-9-3)*

c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

implementation-specific.

<span id="page-17-7"></span>*[RS\\_Nm\\_00054\)](#page-9-5)*

18 of 29

<span id="page-17-1"></span>**7.4.2 Prepare Bus-Sleep Mode**

State shall be entered. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

Platform

**[SWS\_ANM\_00025]** d Upon successful reception of a NM message in the Prepare Bus-Sleep Mode, the Prepare Bus-Sleep Mode shall be left and the Network Mode shall be entered; by default, the Repeat Message State is entered. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

<span id="page-18-1"></span>**[SWS\_ANM\_00026]** d When the network is requested in the Prepare Bus-Sleep Mode, the Prepare Bus-Sleep Mode shall be left and the Network Mode shall be entered; by default, the Repeat Message State is entered and the NM module shall transmit a NM

Rationale: Other nodes in the cluster are still in Prepare Bus-Sleep Mode; in the exceptional situation described above, transition into the Bus-Sleep Mode shall be avoided

The purpose of the Bus-Sleep state is to reduce power consumption in the node, when no messages are to be exchanged. Transmission and reception capabilities can be

If a configurable amount of time determined by NmTimeoutTime + NmWaitBus-SleepTime is identically configured for all nodes in the network management cluster, all nodes in the network management cluster that are coordinated with use of the AUTOSAR NM algorithm perform the transition into the Bus-Sleep Mode at approxi-

**[SWS\_ANM\_00028]** d If bus communication is released and there are no NM messages on the bus for a configurable amount of time, determined by NmTimeoutTime + NmWaitBusSleepTime, transition into the Bus-Sleep Mode shall be performed from

**[SWS\_ANM\_00030]** d When the network is requested in Bus-Sleep Mode, the NM module shall enter the Network Mode; by default the NM module shall enter the Repeat

<span id="page-18-3"></span>**[SWS\_ANM\_00031]** d In the Bus-Sleep Mode the corresponding bit of Network-State BitVector, which represents the relevant logical network, shall be 0. c

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

message immediately. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

switched off if supported by hardware.

<span id="page-18-2"></span>the Network Mode. c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

Message State. c*[\(RS\\_Nm\\_00047\)](#page-9-3)*

<span id="page-18-0"></span>**7.4.3 Bus-Sleep Mode**

<span id="page-18-4"></span>mately the same time.

*[\(RS\\_Nm\\_00050\)](#page-9-2)*

19 of 29

and bus-communication shall be restored as fast as possible.

Platform

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 7.1: NM packet payload (NM message) default format.**

Note: As mentioned in [\[2\]](#page-6-4), the length of an NM packet shall not exceed the MTU

<span id="page-19-4"></span>**[SWS\_ANM\_00033]** d The location of the source node identifier shall be configurable using NmPduNidPosition, to position Byte 0 or Byte 1 or Off (default: Byte 0). c

**[SWS\_ANM\_00034]** d The source node identifier shall be set with configurable Node-Id value NmNodeId unless the location of the source node identifier is set to Off. c

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

NM Coordinator Sleep Ready

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

Res Res Repeat

Message Request

Wakeup Bit

**Table 7.2: Control Bit Vector.**

<span id="page-19-5"></span>**[SWS\_ANM\_00035]** d The location of the Control Bit Vector shall be configurable using NmPduCbvPosition, to position Byte 0 or Byte 1 or Off (default: Byte 1). c

— AUTOSAR CONFIDENTIAL —

(Maximum Transmission Unit) of the underlying physical transport layer.

The following table describes the format of the Control Bit Vector.

**[SWS\_ANM\_00036]** d The Control Bit Vector shall consist of:

**CBV** Res PNI Bit Res Active

<span id="page-19-0"></span>**7.5 Message Format**

<span id="page-19-1"></span>**7.5.1 Source Node Identifier**

<span id="page-19-6"></span>*[\(RS\\_Nm\\_00150,](#page-10-4) [RS\\_Nm\\_02505\)](#page-10-5)*

*[\(RS\\_Nm\\_02508,](#page-10-6) [RS\\_Nm\\_02505\)](#page-10-5)*

<span id="page-19-2"></span>**7.5.2 Control Bit Vector**

<span id="page-19-3"></span>*[\(RS\\_Nm\\_00150\)](#page-10-4)*

20 of 29

The table below shows an example for n bytes message length:

**Byte 0** Source Node Identifier (default) **Byte 1** Control Bit Vector (default)

**Byte 2** User data 0 **Byte 3** User data 1 **Byte 4** User data 2 **Byte 5** User data 3 **...** ... **Byte n** User data n-2 Platform

• Bit 0: Repeat Message Request

• Bit 4: Active Wakeup Bit

c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

<span id="page-20-0"></span>**7.5.3 User Data**

<span id="page-20-3"></span>*[\(RS\\_Nm\\_00150\)](#page-10-4)*

*[\(RS\\_Nm\\_00150\)](#page-10-4)*

21 of 29

message. c*[\(RS\\_Nm\\_00151\)](#page-10-7)*

<span id="page-20-2"></span>message. c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

0: Repeat Message State not requested 1: Repeat Message State requested

• Bit 6: Partial Network Information Bit (PNI)

• Bits 1,2,5,7 are reserved for future extensions

0: Disabled/Reserved for future usage

transmitted NM message. c*[\(RS\\_Nm\\_00151\)](#page-10-7)*

transmitted NM message. c*[\(RS\\_Nm\\_00151\)](#page-10-7)*

0: Start of synchronized shutdown is not requested by main coordinator 1: Start of synchronized shutdown is requested by main coordinator

0: Node has not woken up the network (passive wakeup) 1: Node has woken up the network (active Wakeup)

0: NM message contains no Partial Network request information 1: NM message contains Partial Network request information

<span id="page-20-4"></span>**[SWS\_ANM\_00037]** d Repeat Message Request Bit shall always be set to 0 in the

<span id="page-20-5"></span>**[SWS\_ANM\_00038]** d Active Wakeup Bit shall always be set to 0 in the transmitted NM

<span id="page-20-6"></span>**[SWS\_ANM\_00071]** d NM Coordinator Sleep Ready Bit shall always be set to 0 in the

<span id="page-20-7"></span>**[SWS\_ANM\_00039]** d It shall be possible to enable or disable the support of NM user data, using parameter NmUserDataEnabled c*[\(RS\\_Nm\\_02503,](#page-10-8) [RS\\_Nm\\_02504\)](#page-10-9)*

<span id="page-20-1"></span>**[SWS\_ANM\_00040]** d If NM user data is configured it will be sent always in the NM

**[SWS\_ANM\_00060]** d The range (in bytes) that contains the user data in the received NM message shall be defined by NmUserDataOffset and NmUserDataLength. c

**[SWS\_ANM\_00072]** d UserData shall not include the PNI in case the Partial Networking is active. Received and Transmitted UserData shall not overlap with the PNI. c

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

• Bit 3: NM Coordinator Sleep Ready Bit

Platform

<span id="page-21-2"></span>**[SWS\_ANM\_00043]** d The NM module shall provide the periodic transmission mode. In this transmission mode, the NM module shall send NM messages periodically. c

Note: The periodic transmission mode is used in the "Repeat Message State" and

**[SWS\_ANM\_00044]** d If the Repeat Message State is entered ([\[SWS\\_ANM\\_00070\]](#page-16-7)), the transmission of NM message shall be delayed by NmMsgCycleOffset after en-

<span id="page-21-4"></span>**[SWS\_ANM\_00045]** d If Normal Operation State is entered from Ready Sleep State the transmission of NM messages shall be started immediately. c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

<span id="page-21-5"></span>**[SWS\_ANM\_00046]** d If transmission of NM messages has been started and the NM Message Cycle Timer expires, a NM message shall be transmitted. c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

<span id="page-21-6"></span>**[SWS\_ANM\_00047]** d If the NM Message Cycle Timer expires it shall be restarted with

<span id="page-21-7"></span>**[SWS\_ANM\_00054]** d If the NM Message Cycle Timer expires a NM message trans-

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

tering the Repeat Message State. c*[\(RS\\_Nm\\_00044,](#page-9-1) [RS\\_Nm\\_00150\)](#page-10-4)*

NmMsgCycleTime. c*[\(RS\\_Nm\\_00044,](#page-9-1) [RS\\_Nm\\_00150\)](#page-10-4)*

mission shall be initiated. c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

<span id="page-21-0"></span>**7.6 Nm Transmission**

*[\(RS\\_Nm\\_00044\)](#page-9-1)*

22 of 29

<span id="page-21-3"></span>"Normal Operation State".

<span id="page-21-1"></span>**7.6.1 Transmission Scheduling**

Platform

<span id="page-22-1"></span>**[SWS\_ANM\_00048]** d The NM shall invoke the user data notification every time a changed user data information has been received in the NM message. c

**Note**: A change in the user data implies that at least 1 Bit within the received user data has changed its value. User data information can be changed by any node within the

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

<span id="page-22-0"></span>**7.7 Nm Reception**

*[\(RS\\_Nm\\_02504\)](#page-10-9)*

physical network.

23 of 29

Platform

The partial network state machine mentioned in Figure [7.1](#page-11-3) is supposed to be implementation specific. Note: Although beeing implementation specific, the implemented

<span id="page-23-4"></span>**[SWS\_ANM\_00049]** d If NmPnEnabled is FALSE, then NM module shall not process the Partial Networking Information of the NM message, regardless the value of the PNI

<span id="page-23-5"></span>**[SWS\_ANM\_00050]** d If NmPnEnabled is TRUE and the PNI bit in the received NM message is 1, NM module shall process the Partial Networking Information of the NM

<span id="page-23-6"></span>**[SWS\_ANM\_00051]** d If NmPnEnabled is TRUE and the PNI bit in the received NM message is 1, the NM shall invoke the NetworkState Notifier, every time a BitVector has been received in the NM message that leads to a change in the actual request

<span id="page-23-7"></span>**[SWS\_ANM\_00069]** d If NmPnEnabled is TRUE and the PNI bit in the received NM message is 0, NM module shall only process the user data information. c

<span id="page-23-9"></span>**[SWS\_ANM\_00077]** d If NmPnEnabled is TRUE, the getter for the NetworkState shall provide the (aggregated) request state of the PNs instead of mirroring the last received

**[SWS\_ANM\_00073]** d A timer shall be used to monitor the logical network request by message reception. If NmPnEnabled is TRUE and a PN is requested by message reception, the monitoring for this PN shall be restarted with respect to NmPnResetTime.

Note: NmPnResetTime shall be configured to a value greater than NmMsgCycleTime.

<span id="page-23-10"></span>**[SWS\_ANM\_00052]** d If NmPnEnabled is TRUE, the NM module shall set the value of the transmitted PNI bit in the CBV always to 1. c*[\(RS\\_Nm\\_02517,](#page-10-1) [RS\\_Nm\\_02521\)](#page-10-10)*

Note: The usage of the CBV is mandatory in case Partial Networking is used. This has

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

behaviour shall conform to the Partial Networking requirements described in [\[2\]](#page-6-4).

<span id="page-23-0"></span>**7.8 Partial Networking**

<span id="page-23-1"></span>**7.8.1 Partial Network State Machine**

<span id="page-23-2"></span>**7.8.2 Rx Handling of NM messages**

state of a relevant PN or a channel. c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

<span id="page-23-8"></span>Partial Network information. c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

<span id="page-23-3"></span>**7.8.3 Tx Handling of NM messages**

<span id="page-23-11"></span>to be ensured by configuration in the respective platform.

bit. c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

*[\(RS\\_Nm\\_00150\)](#page-10-4)*

c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

24 of 29

message. c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

Platform

**[SWS\_ANM\_00053]** d If NmPnEnabled is FALSE, the NM module shall set the value of the transmitted PNI bit in the CBV always to 0. c*[\(RS\\_Nm\\_02517,](#page-10-1) [RS\\_Nm\\_02521\)](#page-10-10)*

<span id="page-24-2"></span>**[SWS\_ANM\_00055]** d The range (in bytes) that contains the PN request information (PN Info Range) in the received NM message shall be defined by PN Info Offset (NmPnInfoOffset) starting from byte 0 and PN Info Length (NmPnInfoLength). c

In the above example only Byte 3 and Byte 4 of the NM message contain PN request

Note: every bit of the PN Info Range represents one Partial Network. If the bit is set to 1 the Partial Network is requested. If the bit is set to 0 there is no request for this PN.

The Adaptive Application requesting the partial network, shall encode the information in the form of Bit fields and use the methods RequestNetwork and ReleaseNetwork.

<span id="page-24-1"></span>**[SWS\_ANM\_00081]** d The Nm Message Filter Algorithm as described in [\[2\]](#page-6-4) shall be

Note: When activated the Nm Message Filter Algorithm will filter out any Nm Message not containing at least one relevant PN beeing requested (its Bit in the PN vector set to

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

<span id="page-24-0"></span>**7.8.4 NM message Filter Algorithm**

supported if enabled. c*[\(RS\\_Nm\\_00150\)](#page-10-4)*

*[\(RS\\_Nm\\_02520\)](#page-10-3)*

• PN Info Offset = 3

• PN Info Length = 2

Example:

information.

1).

25 of 29

Platform

*Description* Only the newly

*Type* BitVector

*Type* BitVector

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

*Direction* IN

networks are currently requested (bit value = 1) or released (bit value =

*Direction* IN

bit fields.

*Description* The networks that need

bit fields.

<span id="page-25-0"></span>**8 API specification**

<span id="page-25-2"></span>**8.1.1 Methods**

<span id="page-25-3"></span>**8.1.2 Field**

26 of 29

<span id="page-25-1"></span>**8.1 Network State Interface**

*Name* RequestNetwork

*Name* ReleaseNetwork

*Name* NetworkState

*Type* DataArray

*HasGetter* true *HasNotifier* true *HasSetter* false *Init-Value* 0x00

*Parameters* PartialNetworkInfo

*Parameters* PartialNetworkInfo

*Description* This API is used to request specific logical networks. Only the newly requested networks are set to 1 in the BitVector.

*Description* This API is used to release specific logical networks. Only the networks which shall be released are set to 1 in the BitVector.

*Description* Contains the BitVector which encapsulates the information about which

<span id="page-25-4"></span>**[SWS\_ANM\_00075]** d The NetworkState notifier shall be called whenever the state of

<span id="page-25-5"></span>**[SWS\_ANM\_00076]** d The getter for the NetworkState shall reflect the changes in the

— AUTOSAR CONFIDENTIAL —

the state machine changes for a physical channel. c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

physical channel state machines. c*[\(RS\\_Nm\\_00044\)](#page-9-1)*

0). When a state change happens it triggers a notification.

Platform

AUTOSAR AP Release 18-03

requested networks are enabled(set to 1) in the

to be released shall be enabled(set to 1) in the

<span id="page-26-0"></span>**8.2 User Data Interface**

*Name* UserData

*Type* VectorType

*HasGetter* true *HasNotifier* true *HasSetter* true *Init-Value* 0x00

<span id="page-26-4"></span>*[\(RS\\_Nm\\_02504\)](#page-10-9)*

27 of 29

*Description* This field contains the vector which represents the UserData information provided or received from the bus.

information to be send out on the bus.

Calling the setter function will trigger the provided user data

An update of the received user data will trigger a notification.

<span id="page-26-3"></span>**[SWS\_ANM\_00078]** d The UserData notifier shall be called whenever the received user data gets changed (at least 1 byte needs to differ from previous value). c

**[SWS\_ANM\_00079]** d The getter for the UserData shall contain the latest values of the

<span id="page-26-2"></span>**[SWS\_ANM\_00080]** d The setter for the UserData shall trigger a transmission of the

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

received user data information from the bus. c*[\(RS\\_Nm\\_02504\)](#page-10-9)*

provided user data information on the bus. c*[\(RS\\_Nm\\_02503\)](#page-10-8)*

<span id="page-26-1"></span>**8.2.1 Field**

Platform

long the NM shall stay in the Network Mode before transition into

how long the NM shall stay in the Repeat Message State.

transition into Bus-Sleep Mode shall take place.

NM message. User data excludes the PN information.

NM message. User data excludes the PN information.

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

networking Range not supported true: Partial networking sup-

time is valid for the reset of PN requests by received messages. The value shall be the same for every channel. Thus it is a global

long the NM shall stay in the Prepare Bus-Sleep Mode before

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

NmUserDataOffset Specifies the offset (in bytes) of the user data information in the

NmPnEnabled Enables or disables support of partial networking. false: Partial

NmPnResetTime Specifies the runtime of the reset timer in seconds. This reset

config parameter.

— AUTOSAR CONFIDENTIAL —

NM message.

ported.

NmNodeId Specifies the Node Identification of this NM node.

NmUserDataEnabled Enables or disables support of user data information.

message.

sage.

start delay of the transmission.

the basis for transmit scheduling.

Prepare Bus-Sleep Mode shall take place.

<span id="page-27-0"></span>**9 Configuration parameters**

**Parameter Description**

fication.

28 of 29

Platform

**Table 9.1: Configuration parameters**

Note: The implementer should handle the above-mentioned configuration themselves (eg: as an included header file), as these configuration will not be part of the manifest

— AUTOSAR CONFIDENTIAL —

Document ID 898: AUTOSAR\_SWS\_AdaptiveNetworkManagement

file in this release of the specification

29 of 29

Platform