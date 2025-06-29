Protocol Specification

• Initial Release

**Document Title** UDP Network Management

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 856

**Document Status** Final

**Part of Standard Release** 17-10

2017-10-27 17-10

1 of 27

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 27

writing from the publisher.

[1 Introduction and overview](#page-3-0) 4

[2 Use Cases](#page-5-0) 6

[3 Requirements Traceability](#page-6-0) 7

[4 Definition of terms and acronyms](#page-8-0) 9

[5 Protocol specification](#page-9-0) 10

[5.1 Network management algorithm](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . 10 [5.2 Network states](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.3 Operational Modes](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.3.1 Network Mode](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.3.1.1 Repeat Message State](#page-12-0) . . . . . . . . . . . . . . . . . 13 [5.3.1.2 Normal Operation State](#page-13-0) . . . . . . . . . . . . . . . . 14 [5.3.1.3 Ready Sleep State](#page-13-1) . . . . . . . . . . . . . . . . . . . 14 [5.3.2 Prepare Bus-Sleep Mode](#page-14-0) . . . . . . . . . . . . . . . . . . . . 15 [5.3.3 Bus-Sleep Mode](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.4 Message format](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.4.1 Source Node Identifier](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . 18 [5.4.2 Control Bit Vector](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.4.3 User Data](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.4.3.1 Car Wakeup](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . 19

[5.5 NM Transmission](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.5.1 Transmission Communication Control](#page-18-3) . . . . . . . . . . . . . 19 [5.5.2 Transmission Scheduling](#page-19-0) . . . . . . . . . . . . . . . . . . . . 20 [5.6 Partial Networking](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [5.6.1 Rx Handling of NM messages](#page-22-1) . . . . . . . . . . . . . . . . . 23 [5.6.2 Tx Handling of NM messages](#page-22-2) . . . . . . . . . . . . . . . . . 23 [5.6.3 NM message Filter Algorithm](#page-23-0) . . . . . . . . . . . . . . . . . . 24 [5.7 Additional Features](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.7.1 Passive Mode](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.7.2 Detection of Remote Sleep Indication](#page-24-0) . . . . . . . . . . . . . 25 [5.7.3 Active Wakeup Bit handling](#page-25-0) . . . . . . . . . . . . . . . . . . . 26

[6 Configuration parameters](#page-26-0) 27

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

[1.1 Limitations](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [1.2 Dependencies to other protocol layers](#page-4-0) . . . . . . . . . . . . . . . . . . 5 [1.3 Dependencies to the upper layers](#page-4-1) . . . . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

3 of 27

This specification specifies the operational states, message format and semantics of

UdpNm is intended to work together with a TCP/IP Stack, independent of the physical

The AUTOSAR UDP Network Management is a hardware independent protocol that can be used on TCP/IP based systems (for limitations refer to chapter [1.1\)](#page-3-1). Its main purpose is to coordinate the transition between normal operation and bus-sleep mode

In addition to the core functionality optional features are provided e.g. to implement a service to detect all present nodes or to detect if all other nodes are ready to sleep.

**Figure 1.1: UdpNm module location**

1. One instance of UdpNm is associated with only one NM-Cluster in one network.

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

One NM-Cluster can have only one instance of UdpNm in one node.

2. UdpNm is only applicable for TCP/IP based systems.

<span id="page-3-0"></span>**1 Introduction and overview**

layer of the communication system used.

of the network.

<span id="page-3-1"></span>**1.1 Limitations**

4 of 27

the AUTOSAR UDP Network Management (UdpNm) protocol.

<span id="page-4-0"></span>**1.2 Dependencies to other protocol layers**

<span id="page-4-1"></span>**1.3 Dependencies to the upper layers**

i.e. to activate or deactivate sending of NM messages.

receive NM messages.

UdpNm operational modes.

5 of 27

UdpNm module uses services of the TCP/IP underlying modules in order to send or

Upper layer (e.g. application) uses UdpNm services to request or release a network

In addition, upper layers may use the possibility to get informed about changes of the

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

<span id="page-5-0"></span>**2 Use Cases**

6 of 27

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

No use case in UdpNm\_PRS document.

[\[PRS\\_UdpNm\\_00100\]](#page-12-1) [\[PRS\\_UdpNm\\_00103\]](#page-12-2) [\[PRS\\_UdpNm\\_00104\]](#page-10-2) [\[PRS\\_UdpNm\\_00105\]](#page-10-3) [\[PRS\\_UdpNm\\_00106\]](#page-12-3) [\[PRS\\_UdpNm\\_00108\]](#page-13-2) [\[PRS\\_UdpNm\\_00110\]](#page-14-1) [\[PRS\\_UdpNm\\_00111\]](#page-14-2) [\[PRS\\_UdpNm\\_00112\]](#page-14-3) [\[PRS\\_UdpNm\\_00113\]](#page-14-4) [\[PRS\\_UdpNm\\_00116\]](#page-13-3) [\[PRS\\_UdpNm\\_00118\]](#page-13-4) [\[PRS\\_UdpNm\\_00119\]](#page-13-5) [\[PRS\\_UdpNm\\_00120\]](#page-13-6) [\[PRS\\_UdpNm\\_00121\]](#page-13-7) [\[PRS\\_UdpNm\\_00122\]](#page-15-1) [\[PRS\\_UdpNm\\_00123\]](#page-15-2) [\[PRS\\_UdpNm\\_00124\]](#page-14-5)

[\[PRS\\_UdpNm\\_00115\]](#page-14-6) [\[PRS\\_UdpNm\\_00128\]](#page-16-2)

[\[PRS\\_UdpNm\\_00051\]](#page-21-1) [\[PRS\\_UdpNm\\_00096\]](#page-11-1) [\[PRS\\_UdpNm\\_00098\]](#page-12-4) [\[PRS\\_UdpNm\\_00099\]](#page-12-5) [\[PRS\\_UdpNm\\_00101\]](#page-12-6) [\[PRS\\_UdpNm\\_00102\]](#page-12-7) [\[PRS\\_UdpNm\\_00109\]](#page-14-7) [\[PRS\\_UdpNm\\_00117\]](#page-13-8) [\[PRS\\_UdpNm\\_00173\]](#page-19-1) [\[PRS\\_UdpNm\\_00174\]](#page-19-2) [\[PRS\\_UdpNm\\_00175\]](#page-19-3) [\[PRS\\_UdpNm\\_00179\]](#page-19-4) [\[PRS\\_UdpNm\\_00180\]](#page-19-5) [\[PRS\\_UdpNm\\_00330\]](#page-20-1)

[\[PRS\\_UdpNm\\_00013\]](#page-17-2) [\[PRS\\_UdpNm\\_00045\]](#page-17-3) [\[PRS\\_UdpNm\\_00074\]](#page-17-4) [\[PRS\\_UdpNm\\_00075\]](#page-17-5) [\[PRS\\_UdpNm\\_00107\]](#page-12-8) [\[PRS\\_UdpNm\\_00136\]](#page-18-4) [\[PRS\\_UdpNm\\_00149\]](#page-24-2) [\[PRS\\_UdpNm\\_00158\]](#page-18-5) [\[PRS\\_UdpNm\\_00161\]](#page-23-3) [\[PRS\\_UdpNm\\_00328\]](#page-22-3)

[\[PRS\\_UdpNm\\_00107\]](#page-12-8) [\[PRS\\_UdpNm\\_00135\]](#page-18-6)

[\[PRS\\_UdpNm\\_00013\]](#page-17-2) [\[PRS\\_UdpNm\\_00074\]](#page-17-4)

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

[\[PRS\\_UdpNm\\_00129\]](#page-16-1)

[\[PRS\\_UdpNm\\_00115\]](#page-14-6)

[\[PRS\\_UdpNm\\_00150\]](#page-24-1)

[\[PRS\\_UdpNm\\_00334\]](#page-20-2)

<span id="page-6-0"></span>**3 Requirements Traceability**

<span id="page-6-1"></span>**[RS\_Nm\_00047]** NM shall provide a

<span id="page-6-5"></span>**[RS\_Nm\_00048]** NM shall put the

<span id="page-6-6"></span>**[RS\_Nm\_00054]** There shall be a

<span id="page-6-3"></span>**[RS\_Nm\_00150]** Specific functions of

<span id="page-6-4"></span>**[RS\_Nm\_00153]** The Network

<span id="page-6-7"></span>**[RS\_Nm\_02505]** The NM shall

7 of 27

the Network

configurable

Management shall be

Management shall optionally provide a possibility to detect present nodes

optionally set the local node identifier to the NM-message

<span id="page-6-8"></span>**[RS\_Nm\_00052]** The NM interface shall

**Requirement Description Satisfied by**

communication controller into sleep mode if there is no bus communication

signal to the application that all other ECUs are ready

deterministic time from the point where all nodes agree to go to bus sleep to the point where bus is switched off.

<span id="page-6-2"></span>**[RS\_Nm\_00149]** No description [\[PRS\\_UdpNm\\_00032\]](#page-20-0) [\[PRS\\_UdpNm\\_00040\]](#page-21-0)

— AUTOSAR CONFIDENTIAL —

to sleep.

service to request to keep the bus awake and a service to cancel this request.

[\[PRS\\_UdpNm\\_00151\]](#page-24-3) [\[PRS\\_UdpNm\\_00152\]](#page-24-4)

[\[PRS\\_UdpNm\\_00072\]](#page-19-6) [\[PRS\\_UdpNm\\_00116\]](#page-13-3) [\[PRS\\_UdpNm\\_00128\]](#page-16-2) [\[PRS\\_UdpNm\\_00161\]](#page-23-3) [\[PRS\\_UdpNm\\_00162\]](#page-23-4) [\[PRS\\_UdpNm\\_00163\]](#page-24-5)

[\[PRS\\_UdpNm\\_00328\]](#page-22-3) [\[PRS\\_UdpNm\\_00332\]](#page-22-4)

[\[PRS\\_UdpNm\\_00328\]](#page-22-3) [\[PRS\\_UdpNm\\_00329\]](#page-22-6) [\[PRS\\_UdpNm\\_00331\]](#page-22-7) [\[PRS\\_UdpNm\\_00460\]](#page-22-8) [\[PRS\\_UdpNm\\_00461\]](#page-22-9) [\[PRS\\_UdpNm\\_00462\]](#page-22-10)

[\[PRS\\_UdpNm\\_00329\]](#page-22-6) [\[PRS\\_UdpNm\\_00331\]](#page-22-7) [\[PRS\\_UdpNm\\_00335\]](#page-23-5) [\[PRS\\_UdpNm\\_00337\]](#page-23-6) [\[PRS\\_UdpNm\\_00338\]](#page-23-7) [\[PRS\\_UdpNm\\_00460\]](#page-22-8) [\[PRS\\_UdpNm\\_00461\]](#page-22-9) [\[PRS\\_UdpNm\\_00462\]](#page-22-10)

[\[PRS\\_UdpNm\\_00332\]](#page-22-4) [\[PRS\\_UdpNm\\_00333\]](#page-22-5)

[\[PRS\\_UdpNm\\_00333\]](#page-22-5)

[\[PRS\\_UdpNm\\_00128\]](#page-16-2)

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

**Requirement Description Satisfied by**

signal to the application that at least one ECU is not ready to sleep anymore.

configure the Network Management of a node in Cluster Shutdown

support Partial Networking on CAN, FlexRay and Ethernet

able to distinguish between NM Messages

evaluate the PNI bit in the NM message

the PNI bit for requesting Partial Network functionality

interface which triggers the transition to the Network Mode without keeping the network awake

<span id="page-7-6"></span>**[RS\_Nm\_02509]** The NM interface shall

<span id="page-7-0"></span>**[RS\_Nm\_02511]** It shall be possible to

<span id="page-7-2"></span>**[RS\_Nm\_02517]** <Bus>Nm shall

<span id="page-7-3"></span>**[RS\_Nm\_02518]** <Bus>Nm shall be

<span id="page-7-4"></span>**[RS\_Nm\_02520]** <Bus>Nm shall

<span id="page-7-5"></span>**[RS\_Nm\_02521]** <Bus>Nm shall set

<span id="page-7-1"></span>**[RS\_Nm\_02536]** NM shall provide an

8 of 27

This means that the NM message transmission has been disabled.

Repeat Message Bit set in the Control Bit Vector of a received NM mes-

Data as well as the Control Bit Vector and the Source Node Identifier.

in addition to the data transmitted by the NM in the payload section

<span id="page-8-0"></span>**4 Definition of terms and acronyms**

API Application Programming Interface

sage.

PN-communication Communication during partial network operation

TCP/IP A family of communication protocols used in computer networks

NM-Cluster Set of NM nodes coordinated with the use of the NM algorithm.

NM Message Refers to the payload transmitted in a packet. It contains the NM User

NM Packet Refers to an Ethernet Frame containing an IP as well as a UDP header

**Table 4.2: Terms and Definitions**

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

**Table 4.1: Abbreviations and Acronyms**

PNI Partial Network Information TCP Transmission Control Protocol

UDP User Datagram Protocol UDPNM UDP Network Management

**Abbreviation or Acronym: Description**

CWU Car Wakeup IP Internet Protocol NM Network Management PN Partial Network

**Term or Definition Description**

NM transmission ability is dis-

Repeat Message Request Bit In-

abled

9 of 27

dication

<span id="page-9-0"></span>**5 Protocol specification**

transmition to the sleep mode.

10 of 27

awake by transmitting NM packets.

<span id="page-9-1"></span>**5.1 Network management algorithm**

The AUTOSAR UdpNm is based on decentralized direct network management strategy, which means that every network node performs activities self-sufficient depending only on the UDP packets received and/or transmitted within the communication system.

The AUTOSAR UdpNm algorithm is based on periodic NM packets, which are received by all nodes in the cluster via multicast transmission. Reception of NM packets indicates that sending nodes want to keep the NM-cluster awake. If any node is ready to go to sleep mode, it stops sending NM packets, but as long as NM packets from other nodes are received, it postpones transmission to sleep mode. Finally, if a dedicated timer elapses because no NM packets are received anymore, every node initiates

If any node in the NM-cluster requires bus-communication, it can keep the NM-cluster

Every network node transmits periodic NM messages as long as it requires bus-

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

communication, otherwise it doesn't transmit NM messages.

Two network states of the AUTOSAR UdpNm exist in parallel to the state machine. Network states denote, whether the application needs to communicate on the bus(the network state is then 'requested'); or whether there is currently no demand for active

The ECU needs to continue its communication until the network enters the Bus-Sleep

**[PRS\_UdpNm\_00104]** d If the network is requested, the UdpNm module shall change

<span id="page-10-3"></span>**[PRS\_UdpNm\_00105]** d If the network is released, the UdpNm module shall change

**[PRS\_UdpNm\_00092]** d The AUTOSAR UdpNm shall contain three operational modes

The following figure shows an UML state diagram. Mode change related transitions are denoted in green, error handling related transmitions in red and optional node detection

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

communication on the bus (the bus network state is then 'released').

<span id="page-10-2"></span>Rational: some other ECU may still request network communication.

This chapter describes the operational modes of the AUTOSAR UdpNm.

network state to 'requested'. c*[\(RS\\_Nm\\_00047\)](#page-6-1)*

network state to 'released'. c*[\(RS\\_Nm\\_00047\)](#page-6-1)*

<span id="page-10-1"></span>**5.3 Operational Modes**

visible at the modules interface:

• Prepare Bus-Sleep Mode

• Network Mode

• Bus-Sleep Mode

related transitions in blue.

c*()*

11 of 27

<span id="page-10-0"></span>**5.2 Network states**

Mode.

**Figure 5.1: State chart diagram**

**[PRS\_UdpNm\_00094]** d The Network Mode shall consist of three internal states:

**[PRS\_UdpNm\_00095]** d When the Network Mode is entered from Bus-Sleep Mode or

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

<span id="page-11-1"></span>Prepare Bus-Sleep Mode, the Repeat Message State shall be entered. c*()*

<span id="page-11-0"></span>**5.3.1 Network Mode**

• Repeat Message State

• Normal Operation State

• Ready Sleep State

c*()*

12 of 27

**[PRS\_UdpNm\_00096]** d When the Network Mode is entered, the NM-Timeout Timer

<span id="page-12-4"></span>**[PRS\_UdpNm\_00098]** d Upon successful reception of an NM message in Network

<span id="page-12-5"></span>**[PRS\_UdpNm\_00099]** d Upon transmission of an NM message in Network Mode, the

For nodes that are not in passive mode and NM message transmission enabled, the Repeat Message State ensures that any transition from Bus-Sleep or Prepare Bus-Sleep to the Network Mode becomes visible for the other nodes on the network. Additionally, it ensures that any node stays active for a minimum amount of time.

<span id="page-12-1"></span>**[PRS\_UdpNm\_00100]** d When the Repeat Message State is entered from Bus-Sleep Mode, Prepare-Bus-Sleep Mode, Normal Operation State or Ready Sleep State transmission of NM messages shall be (re-) started unless passive mode is enabled.

<span id="page-12-6"></span>**[PRS\_UdpNm\_00101]** d When the NM-Timeout Timer expires in the Repeat Message

<span id="page-12-7"></span>**[PRS\_UdpNm\_00102]** d The NM shall stay in the Repeat Message State for a configurable amount of time determined by the UdpNmRepeatMessageTime; after

<span id="page-12-2"></span>**[PRS\_UdpNm\_00103]** d When Repeat Message State is left, the Normal Operation

<span id="page-12-3"></span>**[PRS\_UdpNm\_00106]** d When Repeat Message State is left, the Ready Sleep State

<span id="page-12-8"></span>**[PRS\_UdpNm\_00107]** d When Repeat Message State is left and the Node Detection option is enabled, the Repeat Message Request Bit (see [5.4.2\)](#page-17-1) shall be set to 0. c

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

State shall be entered, if the network has been requested. c*[\(RS\\_Nm\\_00047\)](#page-6-1)*

State, the NM-Timeout Timer shall be restarted. c*[\(RS\\_Nm\\_00149\)](#page-6-2)*

that time the Repeat Message State shall be left. c*[\(RS\\_Nm\\_00149\)](#page-6-2)*

shall be entered, if the network has been released. c*[\(RS\\_Nm\\_00047\)](#page-6-1)*

UdpNmTimeoutTime shall be started. c*[\(RS\\_Nm\\_00149\)](#page-6-2)*

NM-Timeout Timer shall be restarted. c*[\(RS\\_Nm\\_00149\)](#page-6-2)*

Optionally it can be used for detection of present nodes.

<span id="page-12-0"></span>**5.3.1.1 Repeat Message State**

*[\(RS\\_Nm\\_00150,](#page-6-3) [RS\\_Nm\\_00153\)](#page-6-4)*

13 of 27

c*[\(RS\\_Nm\\_00047\)](#page-6-1)*

Mode, the NM-Timeout Timer shall be restarted. c*[\(RS\\_Nm\\_00149\)](#page-6-2)*

**[PRS\_UdpNm\_00137]** d If the Repeat Message is requested in Repeat Message State, Prepare Bus-Sleep Mode or Bus-Sleep Mode, the UdpNm module shall ignore

The Normal Operation State ensures that any node can keep the NM-cluster awake

<span id="page-13-3"></span>**[PRS\_UdpNm\_00116]** d When the Normal Operation State is entered from Ready Sleep State, transmission of NM messages shall be started unless passive mode is enabled or the NM message transmission ability has been disabled. c*[\(RS\\_Nm\\_00047,](#page-6-1)*

<span id="page-13-8"></span>**[PRS\_UdpNm\_00117]** d When the NM-Timeout Timer expires in the Normal Operation State, the NM-Timeout Timer shall be restarted with UdpNmTimeoutTime. c

<span id="page-13-4"></span>**[PRS\_UdpNm\_00118]** d When the network is released and the current state is Normal Operation State, the Normal Operation State shall be left and the Ready Sleep state

<span id="page-13-5"></span>**[PRS\_UdpNm\_00119]** d At Repeat Message Request Bit Indication in the Normal Operation State, the Normal Operation State shall be left and the Repeat Message

<span id="page-13-6"></span>**[PRS\_UdpNm\_00120]** d If the Repeat Message is requested in the Normal Operation State, the Normal Operation State shall be left and the Repeat Message State shall

<span id="page-13-7"></span>**[PRS\_UdpNm\_00121]** d If the Repeat Message is requested in Normal Operation

<span id="page-13-2"></span>The Ready Sleep State ensures that any node in the NM-cluster waits with transition to the Prepare Bus-Sleep Mode as long as any other node keeps the NM-cluster awake.

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

State the Repeat Message Bit shall be set to 1 (see [5.4.2\)](#page-17-1). c*[\(RS\\_Nm\\_00047\)](#page-6-1)*

the repeat message request. c*()*

<span id="page-13-0"></span>**5.3.1.2 Normal Operation State**

shall be entered. c*[\(RS\\_Nm\\_00047\)](#page-6-1)*

be entered. c*[\(RS\\_Nm\\_00047\)](#page-6-1)*

<span id="page-13-1"></span>**5.3.1.3 Ready Sleep State**

14 of 27

State shall be entered. c*[\(RS\\_Nm\\_00047\)](#page-6-1)*

*[RS\\_Nm\\_02511\)](#page-7-0)*

*[\(RS\\_Nm\\_00149\)](#page-6-2)*

as long as the network functionality is required.

**[PRS\_UdpNm\_00108]** d When the Ready Sleep State is entered from Repeat Message State or Normal Operation State, transmission of NM messages shall be

Note: If passive mode is enabled no NM messages are transmitted, no action is re-

<span id="page-14-7"></span>**[PRS\_UdpNm\_00109]** d When the NM-Timeout Timer expires in the Ready Sleep State, the Ready Sleep State shall be left and the Prepare Bus-Sleep Mode shall be

<span id="page-14-1"></span>**[PRS\_UdpNm\_00110]** d When the network is requested and the current state is the Ready Sleep State, the Ready Sleep State shall be left and the Normal Operation

<span id="page-14-2"></span>**[PRS\_UdpNm\_00111]** d At Repeat Message Request Bit Indication in the Ready Sleep State, the Ready Sleep State shall be left and the Repeat Message State shall

<span id="page-14-3"></span>**[PRS\_UdpNm\_00112]** d If the Repeat Message is requested in the Ready Sleep State, the Ready Sleep State shall be left and the Repeat Message State shall be

<span id="page-14-4"></span>**[PRS\_UdpNm\_00113]** d If the Repeat Message is requested in Ready Sleep State the Repeat Message Bit shall be set to 1 if CBV is available (see [5.4.2\)](#page-17-1). c*[\(RS\\_Nm\\_00047\)](#page-6-1)*

The purpose of the Prepare Bus Sleep state is to ensure that all nodes have time to stop their network activity before the Bus Sleep state is entered. Bus activity is calmed down (i.e. queued messages are transmitted in order to empty all Tx-buffers) and finally there is no activity on the bus in the Prepare Bus-Sleep Mode.

<span id="page-14-6"></span>**[PRS\_UdpNm\_00115]** d The NM shall stay in the Prepare Bus-Sleep Mode for an amount of time determined by the UdpNmWaitBusSleepTime; after that time, the Prepare Bus-Sleep Mode shall be left and the Bus-Sleep Mode shall be entered. c

<span id="page-14-5"></span>**[PRS\_UdpNm\_00124]** d Upon successful reception of an NM message in the Prepare Bus-Sleep Mode, the Prepare Bus-Sleep Mode shall be left and the Network Mode

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

stopped. c*[\(RS\\_Nm\\_00047\)](#page-6-1)*

entered. c*[\(RS\\_Nm\\_00149\)](#page-6-2)*

be entered. c*[\(RS\\_Nm\\_00047\)](#page-6-1)*

entered. c*[\(RS\\_Nm\\_00047\)](#page-6-1)*

<span id="page-14-0"></span>**5.3.2 Prepare Bus-Sleep Mode**

*[\(RS\\_Nm\\_00048,](#page-6-5) [RS\\_Nm\\_00054\)](#page-6-6)*

15 of 27

State shall be entered. c*[\(RS\\_Nm\\_00047\)](#page-6-1)*

quired.

<span id="page-15-2"></span>**[PRS\_UdpNm\_00123]** d When the network is requested in the Prepare Bus-Sleep Mode, the Prepare Bus-Sleep Mode shall be left and the Network Mode shall be

<span id="page-15-1"></span>**[PRS\_UdpNm\_00122]** d When the network has been requested in the Prepare Bus-Sleep Mode and the UdpNm module has entered Network Mode and if the Immediate Restart option is enabled (UdpNmImmediateRestartEnabled = TRUE),

Rationale: Other nodes in the cluster are still in Prepare Bus-Sleep Mode; in the exceptional situation described above, transition into the Bus-Sleep Mode shall be avoided

Caused by the transmission offset for NM messages in UdpNm, the transmission of the first NM message in Repeat Message State can be delayed significantly. In order to avoid a delayed re-start of the network, the transmission of a NM message can be

Note: If the Immediate Restart option is enabled and a wake-up line is used, a burst of NM messages occurs if all network nodes get a network request in Prepare Bus-Sleep

The purpose of the Bus-Sleep state is to reduce power consumption in the node, when

The communication controller is switched to sleep mode, respective wakeup mechanisms are activated and finally power consumption is reduced to the adequate level in

If a configurable amount of time determined by the (UdpNmTimeoutTime + UdpNmWaitBusSleepTime) is identically configured for all nodes in the network management cluster, all nodes in the network management cluster that are coordinated with use of the AUTOSAR NM algorithm perform the transition into the Bus-Sleep Mode at

Note: The parameters UdpNmTimeoutTime and UdpNmWaitBusSleepTime should

Depending on the specific implementation and other factors, transition into the Bus-Sleep Mode takes place approximately at the same time. The time jitter experienced

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

have the same values within all network nodes of the NM-cluster.

for this transition depends on the following factors:

the UdpNm module shall transmit a NM message. c*[\(RS\\_Nm\\_00047\)](#page-6-1)*

and bus-communication shall be restored as fast as possible.

shall be entered. c*[\(RS\\_Nm\\_00047\)](#page-6-1)*

entered. c*[\(RS\\_Nm\\_00047\)](#page-6-1)*

requested immediately.

<span id="page-15-0"></span>**5.3.3 Bus-Sleep Mode**

the Bus-Sleep Mode.

approximately the same time.

no messages are to be exchanged.

Mode.

16 of 27

• internal clock precision (oscillator's drift),

immediately after transmit request).

<span id="page-16-0"></span>**5.4 Message format**

*[\(RS\\_Nm\\_00054,](#page-6-6) [RS\\_Nm\\_02511,](#page-7-0) [RS\\_Nm\\_02536\)](#page-7-1)*

• NM-task cycle time (if tasks are not synchronized with a global time),

• NM messages waiting time in the Tx-queue (if transmission confirmation is made

<span id="page-16-2"></span>**[PRS\_UdpNm\_00128]** d If passive start-up is requested in the Bus-Sleep Mode or Prepare Bus Sleep Mode, the UdpNm module shall enter the Network Mode. c

Note: In the Prepare Bus-Sleep Mode and Bus-Sleep Mode is assumed that the

<span id="page-16-1"></span>**[PRS\_UdpNm\_00129]** d When the network is requested in Bus-Sleep Mode, the

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 5.1: NM packet payload (NM message) default format.**

**[PRS\_UdpNm\_00076]** d The lenght of an NM packet shall not exceed the MTU

Note: as defined in RFC 894, the maximum length of an IP datagram (including

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

(Maximum Transmission Unit) of the underlying physical transport layer.c*()*

network is released, unless bus communication is explicity requested.

UdpNm module shall enter the Network Mode. c*[\(RS\\_Nm\\_00047\)](#page-6-1)*

The table below shows an example for n bytes message length:

**Byte 0** Source Node Identifier (default) **Byte 1** Control Bit Vector (default)

**Byte 2** User data 0 **Byte 3** User data 1 **Byte 4** User data 2 **Byte 5** User data 3 **...** ... **Byte n** User data n-2

header) sent over an Ethernet is 1500 bytes.

17 of 27

<span id="page-17-4"></span>**[PRS\_UdpNm\_00074]** d The location of the source node identifier shall be configured by UdpNmPduNidPosition to position Byte 0 or Byte 1 or Off (default: Byte 0).c*[\(](#page-6-3)*

<span id="page-17-2"></span>**[PRS\_UdpNm\_00013]** d The source node identifier shall be set with configuration parameter UdpNmNodeId unless the location of the source node identifier is set to

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

NM Coordinator Sleep Ready

Wakeup Bit

**Table 5.2: Control Bit Vector.**

0: Start of synchronized shutdown is not requested by main coordinator

1: Start of synchronized shutdown is requested by main coordinator

0: NM message contains no Partial Network request information

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

0: Node has not woken up the network (passive wakeup)

1: Node has woken up the network (active Wakeup)

<span id="page-17-5"></span>**[PRS\_UdpNm\_00075]** d The location of the Control Bit Vector shall be configurable by UdpNmPduCbvPosition to position Byte 0 or Byte 1 or Off (default: Byte 1). c

The following table describes the format of the Control Bit Vector.

<span id="page-17-3"></span>**[PRS\_UdpNm\_00045]** d The Control Bit Vector shall consist of:

0: Repeat Message State not requested

1: Repeat Message State requested

• Bit 6: Partial Network Information Bit (PNI)

• Bit 3: NM Coordinator Sleep Ready Bit

**CBV** Res PNI Bit Res Active

• Bit 0: Repeat Message Request

• Bit 4: Active Wakeup Bit

<span id="page-17-0"></span>**5.4.1 Source Node Identifier**

*[RS\\_Nm\\_00150,](#page-6-3) [RS\\_Nm\\_02505\)](#page-6-7)*

<span id="page-17-1"></span>**5.4.2 Control Bit Vector**

*[\(RS\\_Nm\\_00150\)](#page-6-3)*

18 of 27

Off.c*[\(RS\\_Nm\\_00150,](#page-6-3) [RS\\_Nm\\_02505\)](#page-6-7)*

AUTOSAR AP Release 17-10

Res Res Repeat

Message Request

1: NM message contains Partial Network request information

<span id="page-18-6"></span>**[PRS\_UdpNm\_00135]** d It shall be possible to enable or disable the handling of Repeat Message Request Bit and Repeat Message State Request with use of Node

<span id="page-18-4"></span>**[PRS\_UdpNm\_00136]** d It shall be possible to enable or disable the handling of Active

<span id="page-18-5"></span>**[PRS\_UdpNm\_00158]** d It shall be possible to enable or disable the support of NM

Note: If either Node Identifier or Control Bit Vector is defined, user data starts from Byte 1. If both Node Identifier and Control Bit Vector are not defined, user data starts

The Car Wakeup filter is necessary to realize sub gateways that only consider the Car

**[PRS\_UdpNm\_00373]** d The position of the Car Wakeup bit in the NM-message User

**[PRS\_UdpNm\_00168]** d It shall be possible to enable or disable the communication

Note: The NM coordination algorithm cannot work correctly if NM message transmission ability is disabled. Therefore, it has to be ensured that the ECU is not shutdown

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

user data using parameter UdpNmUserDataEnabled. c*[\(RS\\_Nm\\_00150\)](#page-6-3)*

Wakeup of the central Gateway to avoid wrong wakeups.

<span id="page-18-3"></span>**5.5.1 Transmission Communication Control**

Data shall be defined by a configurable byte and bit position. c*()*

• Bits 1,2,5,7 are reserved for future extensions

0: Disabled/Reserved for future usage

Detection Option (configuration parameter). c*[\(RS\\_Nm\\_00153\)](#page-6-4)*

c*[\(RS\\_Nm\\_00150\)](#page-6-3)*

<span id="page-18-0"></span>**5.4.3 User Data**

from Byte 0.

control. c*()*

19 of 27

<span id="page-18-1"></span>**5.4.3.1 Car Wakeup**

<span id="page-18-2"></span>**5.5 NM Transmission**

Wakeup Bit. c*[\(RS\\_Nm\\_00150\)](#page-6-3)*

as long as the NM message transmission ability is disabled.

a wrong usage of communication control.

next NM main function. c*()*

<span id="page-19-0"></span>**5.5.2 Transmission Scheduling**

down synchronously.

20 of 27

message transmission ability is enabled.

transmission of NM messages. c*[\(RS\\_Nm\\_00149\)](#page-6-2)*

NM-Timeout Timer shall be stopped. c*[\(RS\\_Nm\\_00149\)](#page-6-2)*

If communication release is requested and NM message transmission ability has been disabled, ECU will shut down. This ensures that ECU can shut down also in case of race conditions (e.g. diagnostic session left shortly before enabling communication) or

<span id="page-19-1"></span>**[PRS\_UdpNm\_00173]** d When the NM message transmission ability is disabled, the UdpNm module shall stop the UdpNm Message Cycle Timer in order to stop the

<span id="page-19-2"></span>**[PRS\_UdpNm\_00174]** d When the NM message transmission ability is disabled, the

<span id="page-19-3"></span>**[PRS\_UdpNm\_00175]** d When the NM message transmission ability is disabled, the detection of Remote Sleep Indication Timer shall be suspended. c*[\(RS\\_Nm\\_00149\)](#page-6-2)*

**[PRS\_UdpNm\_00178]** d When the Network Management message transmission ability is enabled, the transmission of NM messages shall be started latest within the

<span id="page-19-4"></span>**[PRS\_UdpNm\_00179]** d When the Network Management message transmission

<span id="page-19-5"></span>**[PRS\_UdpNm\_00180]** d When the NM message transmission ability is enabled, the detection of Remote Sleep Indication Timer shall be resumed. c*[\(RS\\_Nm\\_00149\)](#page-6-2)*

The transmission mechanisms described in this chapter are only relevant if the NM

<span id="page-19-6"></span>**[PRS\_UdpNm\_00072]** d The transmission of NM messages shall be enabled or

Note: Passive nodes do not transmit NM messages, i.e. they cannot actively influence the shutdown decision, but they do receive NM message in order to be able to shut

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

disabled by means of Passive Mode option (see [5.7.1\)](#page-23-2) c*[\(RS\\_Nm\\_02511\)](#page-7-0)*

ability is enabled, the NM-Timeout Timer shall be restarted. c*[\(RS\\_Nm\\_00149\)](#page-6-2)*

Note: The transmission mechanisms described in this chapter are only relevant if

**[PRS\_UdpNm\_00237]** d The UdpNm module shall provide the periodic transmission of NM messages. In "Repeat Message State" and "Normal Operation State" the

**[PRS\_UdpNm\_00005]** d If the Repeat Message State is entered because of an external event (e.g. reception of a NM-message) OR UdpNmImmediateNm-Transmissions is zero, the transmission of NM message shall be delayed by

Note: requirement PRS\_UdpNm\_00005 covers also the case if Repeat Message State is entered from Network Operation State or Ready Sleep State due to a Repeat Message Request or Repeat Message Request Bit received (see PRS\_UdpNm\_00111, PRS\_UdpNm\_00112, PRS\_UdpNm\_00119, PRS\_UdpNm\_00120). This means that in this case the immediate transmission is not used (even if UdpNmImmediateNmTransmissions > 0) i.e. UdpNmMsgCycleOffset will always be applied. This

<span id="page-20-2"></span>**[PRS\_UdpNm\_00334]** d When entering the Repeat Message State from Bus Sleep Mode or Prepare Bus Sleep Mode because of network request (active wakeup) and if UdpNmImmediateNmTransmissions is greater zero, the NM messages shall be transmitted using UdpNmImmediateNmCycleTime as cycle time. The transmission of the first NM message shall be triggered as soon as possible. After the transmission, the Message Cycle Timer shall be reloaded with UdpNmImmediateNmCycleTime. The UdpNmMsgCycleOffset shall not be applied in this case. c*[\(RS\\_Nm\\_00149\)](#page-6-2)*

**[PRS\_UdpNm\_00006]** d If Normal Operation State is entered from Ready Sleep State

<span id="page-20-1"></span>**[PRS\_UdpNm\_00330]** d If NM messages shall be transmitted with UdpNmImmediateNmCycleTime (see PRS\_UdpNm\_00334), UdpNm shall ensure that UdpNmImmediateNmTransmissions (including first immediate transmission) with this timing are requested successfully. If a transmission request fails, UdpNm shall retry the transmission request. Afterwards UdpNm shall continue transmitting NM

Note: While transmitting NM messages using the UdpNmImmediateNmCycleTime no other Nm messages shall be transmitted (i.e. the UdpNmMsgCycleTime transmission

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

the transmission of NM messages shall be started immediately. c*()*

messages using the UdpNmMsgCycleTime. c*[\(RS\\_Nm\\_00149\)](#page-6-2)*

<span id="page-20-0"></span>cycle is stopped).

21 of 27

UdpNmMsgCycleOffset after entering the Repeat Message State. c*()*

Passive Mode option is disabled.

UdpNm module shall send NM messages periodically. c*()*

mechanism prevents bursts of NM messages.

**[PRS\_UdpNm\_00032]** d If transmission of NM messages has been started and the UdpNm Message Cycle Timer expires, a NM message shall be transmitted. c

<span id="page-21-0"></span>**[PRS\_UdpNm\_00040]** d If the UdpNm Message Cycle Timer expires it shall be

<span id="page-21-1"></span>**[PRS\_UdpNm\_00051]** d If transmission of NM messages has been stopped the

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

restarted with UdpNmMsgCycleTime. c*[\(RS\\_Nm\\_00149\)](#page-6-2)*

UdpNm Message Cycle Timer shall be canceled. c*[\(RS\\_Nm\\_00149\)](#page-6-2)*

*[\(RS\\_Nm\\_00149\)](#page-6-2)*

22 of 27

<span id="page-22-3"></span>**[PRS\_UdpNm\_00328]** d If the PN support is disabled, the UdpNm shall perform the normal Rx Indication handling and the partial networking extensions shall be disabled.

<span id="page-22-8"></span>**[PRS\_UdpNm\_00460]** d If no relevant PN is requested in the received NM message and UdpNmAllNmMessagesKeepAwake is FALSE the message shall be dropped

<span id="page-22-9"></span>**[PRS\_UdpNm\_00461]** d If no relevant PN is requested in the received NM message and UdpNmAllNmMessagesKeepAwake is TRUE the message shall not be dropped

<span id="page-22-6"></span>**[PRS\_UdpNm\_00329]** d If the PN support is enabled and the PNI bit in the received NM message is 0 and UdpNmAllNmMessagesKeepAwake is TRUE, the UdpNm module shall perform the normal Rx Indication handling omitting the extensions for

<span id="page-22-10"></span>**[PRS\_UdpNm\_00462]** d If the PN support is enabled and the PNI bit in the received NM message is 0 and UdpNmAllNmMessagesKeepAwake is FALSE, the UdpNm module shall ignore the received NM message. c*[\(RS\\_Nm\\_02518,](#page-7-3) [RS\\_Nm\\_02520\)](#page-7-4)*

<span id="page-22-7"></span>**[PRS\_UdpNm\_00331]** d If the PN support is enabled and the PNI bit in the received NM message is 1, UdpNm module shall process the Partial Networking Information of

<span id="page-22-4"></span>**[PRS\_UdpNm\_00332]** d If the PN support is enabled, the UdpNm module shall set the value of the transmitted PNI bit in the CBV to 1. c*[\(RS\\_Nm\\_02517,](#page-7-2) [RS\\_Nm\\_02521\)](#page-7-5)*

<span id="page-22-5"></span>**[PRS\_UdpNm\_00333]** d If the PN support is disabled, the UdpNm module shall set the value of the transmitted PNI bit in the CBV always to 0. c*[\(RS\\_Nm\\_02517,](#page-7-2)*

Constraint: The usage of the CBV is mandatory in case Partial Networking is used.

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

This has to be ensured by configuration in the respective platform.

<span id="page-22-0"></span>**5.6 Partial Networking**

<span id="page-22-1"></span>**5.6.1 Rx Handling of NM messages**

c*[\(RS\\_Nm\\_00150,](#page-6-3) [RS\\_Nm\\_02517,](#page-7-2) [RS\\_Nm\\_02518\)](#page-7-3)*

from further processing. c*[\(RS\\_Nm\\_02518,](#page-7-3) [RS\\_Nm\\_02520\)](#page-7-4)*

partial networking. c*[\(RS\\_Nm\\_02518,](#page-7-3) [RS\\_Nm\\_02520\)](#page-7-4)*

the NM message. c*[\(RS\\_Nm\\_02518,](#page-7-3) [RS\\_Nm\\_02520\)](#page-7-4)*

<span id="page-22-2"></span>**5.6.2 Tx Handling of NM messages**

*[RS\\_Nm\\_02521\)](#page-7-5)*

23 of 27

from further Rx Indication handling. c*[\(RS\\_Nm\\_02518,](#page-7-3) [RS\\_Nm\\_02520\)](#page-7-4)*

<span id="page-23-5"></span>**[PRS\_UdpNm\_00335]** d The range (in bytes) that contains the PN request information (PN Info Range) in the received NM message shall be defined by PN Info Offset (in

bytes) starting from byte 0 and PN Info Length (in bytes). c*[\(RS\\_Nm\\_02520\)](#page-7-4)*

Only Byte 3 and Byte 4 of the NM message contain PN request information.

Note: every bit of the PN Info Range represents one Partial Network. If the bit is set to 1 the Partial Network is requested. If the bit is set to 0 there is no request for this PN.

<span id="page-23-6"></span>**[PRS\_UdpNm\_00337]** d By means of PN Filter Mask Byte the UdpNm shall detect

<span id="page-23-7"></span>**[PRS\_UdpNm\_00338]** d Each PN Filter Mask Byte shall be mapped (bitwise AND) to the corresponding byte in the PN Info Range of the NM message. c*[\(RS\\_Nm\\_02520\)](#page-7-4)*

Note: If at least one bit within the PN Info Range of the received NM message matches with a bit in the NM filter mask, the PN request information is relevant for the ECU.

In Passive Mode the node is only receiving NM messages but not transmitting any NM

<span id="page-23-3"></span>**[PRS\_UdpNm\_00161]** d It shall be possible to enable or disable the support of the

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

<span id="page-23-0"></span>**5.6.3 NM message Filter Algorithm**

PN Info Offset = 3

PN Info Length = 2

which PN is relevant for the ECU and which not.

0 The PN request is irrelevant for the ECU

1 The PN request is relevant for the ECU

<span id="page-23-4"></span>Passive Mode. c*[\(RS\\_Nm\\_00150,](#page-6-3) [RS\\_Nm\\_02511\)](#page-7-0)*

Each bit of the PN Filter Mask Byte has the following meaning:

Example:

c*[\(RS\\_Nm\\_02520\)](#page-7-4)*

<span id="page-23-1"></span>**5.7 Additional Features**

<span id="page-23-2"></span>**5.7.1 Passive Mode**

messages.

24 of 27

**[PRS\_UdpNm\_00162]** d Passive Mode shall be configured consistent for all UdpNm

<span id="page-24-5"></span>**[PRS\_UdpNm\_00163]** d If Passive Mode is enabled, the following options shall not be

The "Remote Sleep Indication" denotes a situation, where a node in Normal Operation State finds all other nodes in the cluster are ready to sleep. The node still in Normal

<span id="page-24-2"></span>**[PRS\_UdpNm\_00149]** d It shall be possible to enable or disable the detection of

<span id="page-24-1"></span>**[PRS\_UdpNm\_00150]** d If no NM messages are received in the Normal Operation State for a configurable amount of time determined by UdpNmRemoteSleepIndTime, the UdpNm shall detect that all other nodes in the cluster are ready to sleep (the

<span id="page-24-3"></span>**[PRS\_UdpNm\_00151]** d If Remote Sleep Indication has been previously acknowledged and if a NM message is received in the Normal Operation State or Ready Sleep State again, the UdpNm shall detect that some nodes in the cluster are not ready to sleep anymore (the so-called 'Remote Sleep Cancellation'). c*[\(RS\\_Nm\\_02509\)](#page-7-6)*

<span id="page-24-4"></span>**[PRS\_UdpNm\_00152]** d If Remote Sleep Indication has been previously acknowledged and if Repeat Message State is entered from Normal Operation State, the UdpNm shall detect that some nodes in the cluster are not ready to sleep anymore

**[PRS\_UdpNm\_00154]** d The NM shall reject a check of Remote Sleep Indication in

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

Bus-Sleep Mode, Prepare Bus-Sleep Mode and Repeat Message State. c*()*

instances within one NM node. c*[\(RS\\_Nm\\_02511\)](#page-7-0)*

<span id="page-24-0"></span>**5.7.2 Detection of Remote Sleep Indication**

Operation State will still keep the bus awake.

Remote Sleep Indication. c*[\(RS\\_Nm\\_00150\)](#page-6-3)*

so-called 'Remote Sleep Indication'). c*[\(RS\\_Nm\\_00052\)](#page-6-8)*

(the so-called 'Remote Sleep Cancellation'). c*[\(RS\\_Nm\\_02509\)](#page-7-6)*

used:

25 of 27

• Bus Synchronisation

• Node Detection

c*[\(RS\\_Nm\\_02511\)](#page-7-0)*

• Remote Sleep Indication

**[PRS\_UdpNm\_00366]** d If the UdpNm performs a state change from BusSleep state or PrepareBusSleep state to NetworkMode due to an internal communication request and support of Active Wakeup Bit is enabled, the UdpNm shall set the Active Wakeup

**[PRS\_UdpNm\_00367]** d If the UdpNm module leaves the NetworkMode and support of Active Wakeup Bit is enabled, the UdpNm module shall set the Active Wakeup Bit to

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

<span id="page-25-0"></span>**5.7.3 Active Wakeup Bit handling**

Bit to 1. c*()*

0. c*()*

26 of 27

long the NM shall stay in the Network Mode before transition into

long the NM shall stay in the Prepare Bus-Sleep Mode before

is used for UdpNmImmediateNmTransmissions NM message

how long it shall take to recognize that all other nodes are ready

upon bus-communication request in Prepare-Bus-Sleep mode

how long the NM shall stay in the Repeat Message State.

transition into Bus-Sleep Mode shall take place.

The following chapter summarizes the configuration parameters referred in this speci-

UdpNmTimeoutTime Network Timeout for NM packets. It denotes the time in [s] how

UdpNmMsgCycleTime Period of a NM-message. It determines the periodic rate and is

UdpNmRepeatMessageTime Timeout for Repeat Message State. It defines the time in seconds

UdpNmWaitBusSleepTime Timeout for bus calm down phase. It denotes the time in [s] how

UdpNmImmediateNmCycleTime Defines the immediate NM message cycle time in seconds which

UdpNmRemoteSleepIndTime Timeout for Remote Sleep Indication. It defines the time in [s]

UdpNmMsgCycleOffset Time offset in the periodic transmission node. It determines the

UdpNmImmediateNmTransmissions Defines the number of immediate NM message s which shall be

UdpNmImmediateRestartEnabled Enables/disables the immediate transmission of a NM message

UdpNmPduNidPosition Defines the position of the source node identifier within the NM

UdpNmPduCbvPosition Defines the position of the control bit vector within the NM mes-

**Table 6.1: Configuration parameters**

— AUTOSAR CONFIDENTIAL —

Document ID 856: AUTOSAR\_PRS\_UDPNetworkManagementProtocol

start delay of the transmission.

transmissions.

to sleep.

transmitted

message

UdpNmAllNmMessagesKeepAwake Specifies if UdpNm drops irrelevant NM messages

sage

UdpNmNodeId Node identifier of a local node

UdpNmUserDataEnabled Enables/disables user data support

the basis for transmit scheduling.

Prepare Bus-Sleep Mode shall take place.

<span id="page-26-0"></span>**6 Configuration parameters**

**Parameter Description**

fication.

27 of 27