• Replaced Network Management Service

Interface with C++ API

Operational Modes

• Removed chapter 10

Chapter

published

5

1 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

interaction via SM

• Several quality improvements

• Added clarifications regarding

• Several quality improvements

• Several quality improvements

• Several quality improvments

bool to NetworkStateType

• Several quality improvments

• Improved linking to Manifest

• Introduced Service Interface for

• Introduced possibility to group PNCs/Channels/VLANs

• Changed NetworkState DataType from

• Changed Document Status from Final to

• Added Functional Cluster Lifecycle

**Document Title** Specification of Network

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 898

Management

**Document Change History**

• Removed APIs and Services (interaction

• Temporary removed user data access to

• Updated interaction with State

Management

is done via SM)

applications

• Initial relase

4

2 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

AUTOSAR Release Management

AUTOSAR Release Management

2018-10-30 18-10

2018-03-29 18-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other Functional Clusters](#page-9-0) 10

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-13-0) 14

4 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

[7.1 Architectural Overview](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2 Network Management Algorithm](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . 16 [7.3 NetworkControl](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.4 Operational Modes](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.4.1 Network Mode](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4.1.1 Repeat Message State](#page-20-0) . . . . . . . . . . . . . . . . . . 21 [7.4.1.2 Normal Operation State](#page-21-0) . . . . . . . . . . . . . . . . . 22 [7.4.1.3 Ready Sleep State](#page-21-1) . . . . . . . . . . . . . . . . . . . . 22 [7.4.2 Prepare Bus-Sleep Mode](#page-22-0) . . . . . . . . . . . . . . . . . . . . . 23 [7.4.3 Bus-Sleep Mode](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5 Message Format](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.5.1 Source Node Identifier](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . 24 [7.5.2 Control Bit Vector](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.5.3 User Data](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.6 Nm Transmission](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.6.1 Transmission Scheduling](#page-25-1) . . . . . . . . . . . . . . . . . . . . . 26 [7.7 Nm User Data Handling](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.8 Partial Networking](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.8.1 Partial Network State Machine](#page-26-2) . . . . . . . . . . . . . . . . . . 27 [7.8.2 Rx Handling of NM messages](#page-26-3) . . . . . . . . . . . . . . . . . . 27 [7.8.3 Tx Handling of NM messages](#page-26-4) . . . . . . . . . . . . . . . . . . 27 [7.8.4 NM message Filter Algorithm](#page-27-0) . . . . . . . . . . . . . . . . . . . 28 [7.9 Functional Cluster Lifecycle](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.9.1 Startup](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . . 8 [3.2 Further applicable specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Known Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 Provided Interfaces](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2 Required Interfaces](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.3 Platform dependencies](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.4 Protocol layer dependencies](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[7.9.2 Shutdown](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[8 API specification](#page-29-0) 30

[9 Service Interfaces](#page-41-0) 42

[A Mentioned Manifest Elements](#page-42-0) 43

[B History of Specification Items](#page-49-0) 50

[R22-11.](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [B.1.1 Added Specification Items in R23-11](#page-49-2) . . . . . . . . . . . . . . . 50 [B.1.2 Changed Specification Items in R23-11](#page-50-0) . . . . . . . . . . . . . 51 [B.1.3 Deleted Specification Items in R23-11](#page-51-0) . . . . . . . . . . . . . . 52

[R21-11.](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [B.2.1 Added Specification Items in R22-11](#page-51-2) . . . . . . . . . . . . . . . 52 [B.2.2 Changed Specification Items in R22-11](#page-51-3) . . . . . . . . . . . . . 52 [B.2.3 Deleted Specification Items in R22-11](#page-51-4) . . . . . . . . . . . . . . 52

[B.1 Specification Item History of this document compared to AUTOSAR](#page-49-1)

[B.2 Specification Item History of this document compared to AUTOSAR](#page-51-1)

5 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

[8.1 Errors](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.1.1 NmErrc](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.1.2 NmException class](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.1.3 NmErrorDomain class](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2 NetworkHandle class](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.2.1 Special member functions](#page-33-1) . . . . . . . . . . . . . . . . . . . . . 34 [8.2.2 Class Specific Data Types](#page-35-0) . . . . . . . . . . . . . . . . . . . . 36 [8.2.2.1 NetworkStateChangeNotifier](#page-35-1) . . . . . . . . . . . . . . 36 [8.2.2.2 NetworkStateType](#page-35-2) . . . . . . . . . . . . . . . . . . . . 36 [8.2.3 GetNetworkState](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.2.4 GetNetworkRequestedState](#page-36-1) . . . . . . . . . . . . . . . . . . . 37 [8.2.5 SetNetworkRequestedState](#page-37-0) . . . . . . . . . . . . . . . . . . . 38 [8.2.6 RegisterNetworkStateChangeNotifier](#page-37-1) . . . . . . . . . . . . . . 38 [8.2.7 UnregisterNetworkStateChangeNotifier](#page-38-0) . . . . . . . . . . . . . 39 [8.2.8 RegisterNetworkRequestedStateChangeNotifier](#page-39-0) . . . . . . . . 40 [8.2.9 UnregisterNetworkRequestedStateChangeNotifier](#page-40-0) . . . . . . . 41

<span id="page-5-0"></span>**1 Introduction and functional overview**

Management for the AUTOSAR Adaptive Platform.

works).

This specification describes the functionality, API and the configuration of the Network

Adaptive Network Management (NM) is intended to work independent of the communication stack used. Its main purpose is to coordinate the transition between normal operation and bus-sleep mode of the underlying networks (physical and partial net-

**Figure 1.1: Architecture overview with example applications**

6 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

CWU Car Wakeup

PN Partial Network

**Terms: Description:**

Repeat Message Request Bit In-

dication

CBV Control Bit Vector

The glossary below includes acronyms and abbreviations relevant to the Adaptive Net-

NM Node A node that supports network management. Please note that

ing througout the document.

Logical Network A network in which devices can be addressed independent from the actual network technology. NM cluster Set of NM nodes coordinated with the use of the NM algorithm. NM message Refers to the payload transmitted in a packet. It contains the NM

NM packet Refers to an Ethernet Frame containing an IP as well as an UDP

Physical channel A channel enabling communication using physical devices, such as I/O ports and cables.

Internally Requested At least one field NetworkRequestedState associated to that

Exernally Requested A Network Management Message associated to that chan-

<span id="page-6-2"></span>FULL\_COM Communication over the network is possible/allowed, the network

<span id="page-6-3"></span>NO\_COM Communication over the network is impossible/disabled, the net-

7 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

channel/network/PNC/VLAN is set to kFullCom.

Vector and the Source Node Identifier.

network node, node and NM node are used with the same mean-

User Data, Partial Network Information as well as the Control Bit

header in addition to a NM message. Please note that adaptive network management is currently only supported for Ethernet.

Repeat Message Bit set in the Control Bit Vector of a received

nel/network/PNC/VLAN has been received. In case of PNC associated means the bit corresponding to this PNC had the value

work Management that are not included in the AUTOSAR glossary [\[1\]](#page-7-3).

API Application Programming Interface

CM Communication Management

<span id="page-6-1"></span>MTU Maximum Transmission Unit NM Network Management

PNI Partial Network Information PNL Partial Network Learning UDP User Datagram Protocol

Bus communication Communication on the physical medium

PN communication Communication during partial network operation

NM message.

1.

is up.

work is down.

EM Execution Management IP Internet Protocol

<span id="page-7-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_AP\_RS\_General

<span id="page-7-7"></span>[5] Specification of State Management

eral], which is also valid for the [NM](#page-6-1).

<span id="page-7-3"></span>[1] Glossary

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-7-5"></span>[3] Specification of the AUTOSAR Network Management Protocol

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-7-4) RS Gen-

8 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

<span id="page-7-6"></span>[4] Requirements on AUTOSAR Network Management

AUTOSAR\_FO\_RS\_NetworkManagement

AUTOSAR\_AP\_SWS\_StateManagement

<span id="page-7-2"></span>**3.2 Further applicable specification**

<span id="page-7-4"></span>[2] General Requirements specific to Adaptive Platform

<span id="page-8-0"></span>**4 Constraints and assumptions**

but the network has been woken up by another node.

State) but only handles incoming requests.

chapter [7.3](#page-16-0) is not available in the manifest.

<span id="page-8-2"></span>**4.2 Applicability to car domains**

The Adaptive Network Management is actually only supporting UdpNM.

The Adaptive Network Management does not allow node detection (Repeat Message

The Adaptive Network Management cannot be configured as the master network co-

The Adaptive Network Management does not support coordinated shutdown using the

The Adaptive Network Management does not support passive mode and passive startup. Passive start-up would mean that a node has started (i.e. goes to Normal mode),

Modeling part for mapping the logical networks to the BitVector positions as defined in

Update and access of User Data was removed as the service interface to Applications has been removed. State Management will control the network request/release and it must be clarified if user data changes/indications shall be done via State Management

9 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

AUTOSAR Adaptive Network Management can be used for all car domains.

<span id="page-8-1"></span>**4.1 Known Limitations**

ordinator.

information in CBV.

or directly by applications.

<span id="page-9-0"></span>**5 Dependencies to other Functional Clusters**

the AUTOSAR Adaptive Platform.

required by Network Management.

<span id="page-9-1"></span>**5.1 Provided Interfaces**

This chapter provides an overview of the dependencies to other Functional Clusters in

Section [5.1](#page-9-1) ["Provided Interfaces"](#page-9-1) lists the interfaces provided by Network Management to other Functional Clusters. Section [5.2](#page-10-0) ["Required Interfaces"](#page-10-0) lists the interfaces

> «aapFunctionalCluster» State Management

«aapAPI,aapPortInterface» NetworkHandle

«use» «aapRequiredPort»

+ RegisterNetworkRequestedStateChangeNotifier() + RegisterNetworkStateChangeNotifier() + SetNetworkRequestedState()

+ UnregisterNetworkRequestedStateChangeNotifier() + UnregisterNetworkStateChangeNotifier()

> «aapFunctionalCluster» Network Management

**Figure 5.1: Interfaces provided by Network Management to other Functional Clusters**

[NetworkHandle](#page-33-2) State Management This interface shall be used to retrieve information about

**Table 5.1: Interfaces provided to other Functional Clusters**

10 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

the network status of a NetworkHandle.

daemon-based

*Interface Functional Cluster Purpose*

+ GetNetworkRequestedState() + GetNetworkState()

<span id="page-10-0"></span>**5.2 Required Interfaces**

«aapFunctionalCluster» Network Management

«use» «use»

**Figure 5.2: Interfaces required by Network Management from other Functional Clusters**

Log and Trace Logger Network Management shall use this interface to log

**Table 5.2: Interfaces required from other Functional Clusters**

This specification is part of the AUTOSAR Adaptive Platform and therefore depends

The Adaptive Network Management is based on the protocol mentioned in PRS Net-

Adaptive Network Management uses functionality of the underlying communication

11 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

stack in order to send or receive NM messages on the physical networks.

«aapAPI,aapNativeInterface» Log and Trace::Logger

«aapFunctionalCluster» Log and Trace

*Functional Cluster Interface Purpose*

<span id="page-10-1"></span>**5.3 Platform dependencies**

<span id="page-10-2"></span>**5.4 Protocol layer dependencies**

workManagementProtocol [\[3\]](#page-7-5).

on it.

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapInternal» TCP/IP Stack

Operating System

standardized messages.

[\[SWS\\_ANM\\_01107\]](#page-31-2) [\[SWS\\_ANM\\_01109\]](#page-29-3)

[\[SWS\\_ANM\\_01106\]](#page-31-1) [\[SWS\\_ANM\\_01107\]](#page-31-2) [\[SWS\\_ANM\\_01108\]](#page-32-0) [\[SWS\\_ANM\\_01109\]](#page-29-3)

[\[SWS\\_ANM\\_01108\]](#page-32-0) [\[SWS\\_ANM\\_01110\]](#page-29-4)

[\[SWS\\_ANM\\_01103\]](#page-32-1) [\[SWS\\_ANM\\_01104\]](#page-32-2)

[\[SWS\\_ANM\\_01106\]](#page-31-1) [\[SWS\\_ANM\\_01107\]](#page-31-2) [\[SWS\\_ANM\\_01109\]](#page-29-3) [\[SWS\\_ANM\\_01110\]](#page-29-4)

[\[SWS\\_ANM\\_00005\]](#page-19-1) [\[SWS\\_ANM\\_00006\]](#page-19-2) [\[SWS\\_ANM\\_00007\]](#page-20-1) [\[SWS\\_ANM\\_00008\]](#page-20-2) [\[SWS\\_ANM\\_00009\]](#page-20-3) [\[SWS\\_ANM\\_00012\]](#page-20-4) [\[SWS\\_ANM\\_00013\]](#page-20-5) [\[SWS\\_ANM\\_00016\]](#page-21-2) [\[SWS\\_ANM\\_00017\]](#page-21-3) [\[SWS\\_ANM\\_00021\]](#page-21-4) [\[SWS\\_ANM\\_00044\]](#page-25-2) [\[SWS\\_ANM\\_00046\]](#page-25-3) [\[SWS\\_ANM\\_00047\]](#page-25-4) [\[SWS\\_ANM\\_00062\]](#page-18-1) [\[SWS\\_ANM\\_00070\]](#page-20-6) [\[SWS\\_ANM\\_00092\]](#page-20-7)

[\[SWS\\_ANM\\_00011\]](#page-20-8) [\[SWS\\_ANM\\_00014\]](#page-20-9) [\[SWS\\_ANM\\_00015\]](#page-20-10) [\[SWS\\_ANM\\_00016\]](#page-21-2) [\[SWS\\_ANM\\_00018\]](#page-21-5) [\[SWS\\_ANM\\_00019\]](#page-21-6) [\[SWS\\_ANM\\_00020\]](#page-21-7) [\[SWS\\_ANM\\_00022\]](#page-21-8) [\[SWS\\_ANM\\_00023\]](#page-21-9) [\[SWS\\_ANM\\_00025\]](#page-22-2) [\[SWS\\_ANM\\_00066\]](#page-16-1) [\[SWS\\_ANM\\_00086\]](#page-17-0) [\[SWS\\_ANM\\_00087\]](#page-17-1) [\[SWS\\_ANM\\_00088\]](#page-17-2)

[\[SWS\\_ANM\\_01110\]](#page-29-4)

[\[SWS\\_ANM\\_01110\]](#page-29-4)

[\[SWS\\_ANM\\_01111\]](#page-29-5)

[\[SWS\\_ANM\\_01111\]](#page-29-5)

[\[SWS\\_ANM\\_00090\]](#page-28-3)

[\[SWS\\_ANM\\_01009\]](#page-37-2)

[\[SWS\\_ANM\\_00024\]](#page-22-3)

<span id="page-11-0"></span>**6 Requirements Tracing**

The following table references the requirements specified in RS Adaptive Network Management [\[4\]](#page-7-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement, or a requirement is not reported in the

table, it means that this requirement is not fulfilled by this document.

<span id="page-11-9"></span>**[RS\_AP\_00119]** Return values / application errors. [\[SWS\\_ANM\\_01105\]](#page-31-0) [\[SWS\\_ANM\\_01106\]](#page-31-1)

<span id="page-11-10"></span>**[RS\_AP\_00120]** Method and Function names. [\[SWS\\_ANM\\_01102\]](#page-30-2) [\[SWS\\_ANM\\_01105\]](#page-31-0)

<span id="page-11-12"></span>**[RS\_AP\_00121]** Parameter names. [\[SWS\\_ANM\\_01102\]](#page-30-2) [\[SWS\\_ANM\\_01107\]](#page-31-2)

<span id="page-11-5"></span>**[RS\_AP\_00122]** Type names. [\[SWS\\_ANM\\_01100\]](#page-30-3) [\[SWS\\_ANM\\_01101\]](#page-30-4)

<span id="page-11-7"></span>**[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_ANM\\_01100\]](#page-30-3) [\[SWS\\_ANM\\_01101\]](#page-30-4)

<span id="page-11-11"></span>**[RS\_AP\_00132]** noexcept behavior of API functions [\[SWS\\_ANM\\_01102\]](#page-30-2) [\[SWS\\_ANM\\_01105\]](#page-31-0)

<span id="page-11-13"></span>**[RS\_AP\_00135]** Avoidance of shared ownership. [\[SWS\\_ANM\\_01102\]](#page-30-2) [\[SWS\\_ANM\\_01110\]](#page-29-4)

**Requirement Description Satisfied by**

<span id="page-11-6"></span>**[RS\_AP\_00125]** Enumerator and constant names. [\[SWS\\_ANM\\_01111\]](#page-29-5)

<span id="page-11-14"></span><span id="page-11-8"></span>**[RS\_AP\_00140]** Usage of "final specifier" in ara types. [\[SWS\\_ANM\\_01101\]](#page-30-4) **[RS\_AP\_00149]** Guidance on error handling. [\[SWS\\_ANM\\_01111\]](#page-29-5)

> different types of communication systems which are in the scope of AUTOSAR and support a bus sleep

coordinate shutdown of Nm-clusters independently of each other

to keep the bus awake and a service

controller into sleep mode if there is

5

12 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

Nm not being initialized

<span id="page-11-4"></span>**[RS\_Nm\_00043]** Nm shall not prohibit bus traffic with

mode.

<span id="page-11-1"></span>**[RS\_Nm\_00047]** Nm shall provide a service to request

<span id="page-11-3"></span>**[RS\_Nm\_00048]** Nm shall put the communication

to cancel this request.

no bus communication

<span id="page-11-2"></span>**[RS\_Nm\_00044]** The Nm shall be applicable to

<span id="page-11-15"></span>**[RS\_Nm\_00045]** Nm shall provide services to

[\[SWS\\_ANM\\_00063\]](#page-16-2) [\[SWS\\_ANM\\_00083\]](#page-16-3) [\[SWS\\_ANM\\_01000\]](#page-33-3) [\[SWS\\_ANM\\_01001\]](#page-33-4) [\[SWS\\_ANM\\_01002\]](#page-33-5) [\[SWS\\_ANM\\_01003\]](#page-34-0) [\[SWS\\_ANM\\_01004\]](#page-34-1) [\[SWS\\_ANM\\_01005\]](#page-34-2) [\[SWS\\_ANM\\_01006\]](#page-35-3) [\[SWS\\_ANM\\_01007\]](#page-36-2)

[\[SWS\\_ANM\\_01007\]](#page-36-2) [\[SWS\\_ANM\\_01008\]](#page-36-3) [\[SWS\\_ANM\\_01010\]](#page-37-3) [\[SWS\\_ANM\\_01011\]](#page-38-1) [\[SWS\\_ANM\\_01012\]](#page-39-1) [\[SWS\\_ANM\\_01013\]](#page-40-1) [\[SWS\\_ANM\\_01014\]](#page-39-2) [\[SWS\\_ANM\\_01015\]](#page-38-2) [\[SWS\\_ANM\\_01020\]](#page-35-4) [\[SWS\\_ANM\\_01358\]](#page-35-5)

[\[SWS\\_ANM\\_00007\]](#page-20-1) [\[SWS\\_ANM\\_00013\]](#page-20-5) [\[SWS\\_ANM\\_00029\]](#page-22-4) [\[SWS\\_ANM\\_00033\]](#page-23-4) [\[SWS\\_ANM\\_00035\]](#page-23-5) [\[SWS\\_ANM\\_00040\]](#page-23-6) [\[SWS\\_ANM\\_00044\]](#page-25-2) [\[SWS\\_ANM\\_00047\]](#page-25-4) [\[SWS\\_ANM\\_00051\]](#page-26-5) [\[SWS\\_ANM\\_00081\]](#page-27-1) [\[SWS\\_ANM\\_00084\]](#page-16-4) [\[SWS\\_ANM\\_00085\]](#page-17-3) [\[SWS\\_ANM\\_00089\]](#page-27-2) [\[SWS\\_ANM\\_00095\]](#page-24-0)

[\[SWS\\_ANM\\_00037\]](#page-23-7) [\[SWS\\_ANM\\_00038\]](#page-23-8) [\[SWS\\_ANM\\_00071\]](#page-23-9) [\[SWS\\_ANM\\_00091\]](#page-23-10)

[\[SWS\\_ANM\\_00033\]](#page-23-4) [\[SWS\\_ANM\\_00034\]](#page-23-11)

[\[SWS\\_ANM\\_00067\]](#page-16-5) [\[SWS\\_ANM\\_00092\]](#page-20-7)

[\[SWS\\_ANM\\_00051\]](#page-26-5) [\[SWS\\_ANM\\_00055\]](#page-27-3)

[\[SWS\\_ANM\\_00051\]](#page-26-5) [\[SWS\\_ANM\\_00055\]](#page-27-3)

[\[SWS\\_ANM\\_01008\]](#page-36-3)

[\[SWS\\_ANM\\_00024\]](#page-22-3)

[\[SWS\\_ANM\\_00034\]](#page-23-11)

[\[SWS\\_ANM\\_01009\]](#page-37-2)

[\[SWS\\_ANM\\_00081\]](#page-27-1)

[\[SWS\\_ANM\\_00094\]](#page-25-5)

4

**Requirement Description Satisfied by**

<span id="page-12-0"></span>**[RS\_Nm\_00050]** The Nm shall provide the current state of Nm

<span id="page-12-11"></span>**[RS\_Nm\_00051]** Nm shall inform application when Nm

<span id="page-12-3"></span>**[RS\_Nm\_00054]** There shall be a deterministic time

<span id="page-12-2"></span>**[RS\_Nm\_00150]** Specific features of the Network

<span id="page-12-6"></span>**[RS\_Nm\_00151]** The Network Management algorithm

<span id="page-12-4"></span>**[RS\_Nm\_02505]** The Nm shall optionally set the local

<span id="page-12-12"></span>**[RS\_Nm\_02513]** Nm shall provide functionality which

sleep mode.

Networking on CAN

Information) bit.

Nm messages.

<span id="page-12-5"></span>**[RS\_Nm\_02508]** Every node shall have a node

<span id="page-12-1"></span>**[RS\_Nm\_02517]** CanNm shall support Partial

<span id="page-12-8"></span>**[RS\_Nm\_02519]** The Nm Control Bit Vector shall

<span id="page-12-10"></span>**[RS\_Nm\_02527]** Nm shall implement a filter algorithm

<span id="page-12-7"></span>**[RS\_Nm\_02528]** Nm shall provide a service which

<span id="page-12-9"></span>**[RS\_Nm\_02546]** UdpNm shall support Partial

state changes occur.

bus is switched off.

from the point where all nodes agree to go to bus sleep to the point where

Management shall be configurable

shall allow any node to integrate into an already running Nm cluster

node identifier to the Nm-message

identifier associated with it that is unique in the Nm-cluster.

enables upper layers to control the

contain a PNI (Partial Network

not relevant for the ECU

Networking on Ethernet

dropping all Nm messages that are

allows for instantaneous sending of

**Table 6.1: RequirementsTracing**

13 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-13-0"></span>**7 Functional specification**

2) Support for partial networking

<span id="page-13-1"></span>**7.1 Architectural Overview**

works and physical networks.

To do so, the following functionalities are provided:

Figure [7.1](#page-14-0) gives an overview of the Adaptive NM service.

networks.

The Adaptive Network Management offers services that allows to request and query the network states for logical network handles that can be mapped to physical or partial

The following figure shows an overview on the interaction between [\[5\]](#page-7-7) and Network Management as well as an example mapping between logical networks, partial net-

14 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

1) Interfaces for requesting and releasing logical network handles

<span id="page-14-0"></span>**Figure 7.1: Overview Of Network Management**

15 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-15-0"></span>**7.2 Network Management Algorithm**

system.

to the sleep mode.

awake by transmitting NM packets.

in [\[3\]](#page-7-5) can be summarized by the following key-behavior:

communication; otherwise it does not transmit NM messages.

The AUTOSAR Adaptive NM is based on decentralized direct network management strategy, which means that every network node performs activities self-sufficient depending only on the NM packets received and/or transmitted within the communication

The AUTOSAR Adaptive NM algorithm is based on periodic NM packets, which are received by all nodes in the cluster via multicast. Reception of NM packets indicates that sending nodes want to keep the NM-cluster awake. If any node is ready to go to sleep mode, it stops sending NM packets, but as long as NM packets from other nodes are received, it postpones transition to sleep mode. Finally, if a dedicated timer elapses because no NM packets are received anymore, every node initiates transition

If any node in the NM-cluster requires bus-communication, it can keep the NM-cluster

The main concept of the AUTOSAR Adaptive NM coordination algorithm as described

Every network node transmits periodic NM messages as long as it requires bus-

16 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

Logical network handles are a mapped to one or more partial or physical networks, while a partial network itself can be mapped to one or multiple physical networks. By using the logical network hanlde all assigned partial networks, VLANs and underlying

With the introduction of the State Management functional cluster, Network Management no longer receives logical network requests from applications, instead they are controlled by the State Management. State Management can split the one or more applications in multiple functions that might require network communication. Applications (or part of) would then request different functions to be activated/deactivated from State Management and then State Management would in turn, depending on configuration, request/release different logical networks. NM checks then the requested state over all logical networks handles and will activate or deactivate the

<span id="page-16-2"></span>**[SWS\_ANM\_00063]** dEach port offered by NM shall enable control of one logical [Nm-](#page-44-0)[NetworkHandle](#page-44-0) which in turn can be mapped to partial networks or VLANs.c*[\(RS\\_-](#page-12-0)*

Note: In the Manifest the untagged VLAN represents the physical ethernet channel.

directly and via partial network(s) shall not be possible.c*[\(RS\\_Nm\\_00047\)](#page-11-1)*

<span id="page-16-1"></span>**[SWS\_ANM\_00066]** dEach logical [NmNetworkHandle](#page-44-0) shall be mapped to partial networks(via [PncMappingIdent](#page-45-0)) and/or VLANs (via [EthernetCommunicationCon](#page-42-1)[nector](#page-42-1)). Configurations where a logical [NmNetworkHandle](#page-44-0) maps the same VLAN

<span id="page-16-5"></span>**[SWS\_ANM\_00067]** dIf partial networking is used a mapping between partial network(s) and [EthernetCommunicationConnector](#page-42-1) shall be configured in [PncMap](#page-44-1)[ping](#page-44-1).c*[\(RS\\_Nm\\_02517\)](#page-12-1)* Note: One Partial Network can be mapped to several VLAN(s)

<span id="page-16-3"></span>**[SWS\_ANM\_00083]** dThe return value of the [ara::nm::NetworkHandle::Get-](#page-36-4)[NetworkState](#page-36-4) shall be [kFullCom](#page-35-6), if all PNCs, VLANs and/or physical channels associated to this instance of [NmNetworkHandle](#page-44-0) are in [FULL\\_COM](#page-6-2). Otherwise the value

Note: The consequence of [\[SWS\\_ANM\\_00083\]](#page-16-3) is, that a lowest wins strategy is ap-

<span id="page-16-4"></span>**[SWS\_ANM\_00084]** dIf [ara::nm::NetworkHandle::SetNetworkRequested-](#page-37-4)[State](#page-37-4) is called with [kFullCom](#page-35-6), the Network Management shall consider each PNC, VLAN and/or physical channel associated with the instance of [NmNetworkHandle](#page-44-0) as

Note:The consequence of [\[SWS\\_ANM\\_00084\]](#page-16-4) is, that a highest wins strategy is applied, that means that if in any instance of [NmNetworkHandle](#page-44-0)the network requested state is set to [FULL\\_COM](#page-6-2) (via [ara::nm::NetworkHandle::SetNet](#page-37-4)[workRequestedState](#page-37-4) is called with [kFullCom](#page-35-6)), the target state of the associated PNC/VLAN/channel(s) is Network Mode, substate Normal Operation State.

17 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-16-0"></span>**7.3 NetworkControl**

according physical networks.

shall be [kNoCom](#page-35-7).c*[\(RS\\_Nm\\_00050\)](#page-12-0)*

internally requested.c*[\(RS\\_Nm\\_00150\)](#page-12-2)*

*[Nm\\_00050\)](#page-12-0)*

plied.

physical channel(s) are controlled together.

<span id="page-17-3"></span>**[SWS\_ANM\_00085]** dNetwork Management shall bring (or keep) all networks/physical channels to [FULL\\_COM](#page-6-2) that are either internally requested or externally requested.c

<span id="page-17-0"></span>**[SWS\_ANM\_00086]** dA PNC shall be considered in [FULL\\_COM](#page-6-2), if all physical channels, to which it is mapped, are in [FULL\\_COM](#page-6-2) and the PNC is internally or externally requested. This includes a call of the registered change notification via [ara::](#page-37-5) [nm::NetworkHandle::RegisterNetworkStateChangeNotifier](#page-37-5) or via [ara::](#page-38-3) [nm::NetworkHandle::RegisterNetworkStateChangeNotifier](#page-38-3) using an execution context executor. If the notification is registerd via [ara::nm::NetworkHan](#page-38-3)[dle::RegisterNetworkStateChangeNotifier](#page-38-3) using an execution context executor, the call shall be done in the context of the passed [executor](#page-38-4).c*[\(RS\\_Nm\\_00047\)](#page-11-1)*

<span id="page-17-1"></span>**[SWS\_ANM\_00087] Handling of external wake-up** dUpon detection of of an external wake-up, [FULL\\_COM](#page-6-2) shall be the target state for the corresponding channel(s). If Network Management is configured for that channel, the target state shall be Network

Note: Its up to the Platfrom Implementation how an external wakeup event is detected.

<span id="page-17-2"></span>**[SWS\_ANM\_00088] Default target state after start-up** dThe default target state after start up for channels for which no external wake-up has been detected shall be [NO\\_-](#page-6-3)

18 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

Mode, with the default initial sub state Repeat Message.c*[\(RS\\_Nm\\_00047\)](#page-11-1)*

*[\(RS\\_Nm\\_00150\)](#page-12-2)*

[COM](#page-6-3).c*[\(RS\\_Nm\\_00047\)](#page-11-1)*

<span id="page-18-0"></span>**7.4 Operational Modes**

• Network Mode, see [7.4.1](#page-19-0)

• Bus-Sleep Mode, see [7.4.3](#page-22-1)

• Prepare Bus-Sleep Mode, see [7.4.2](#page-22-0)

*[00044\)](#page-11-2)*

This chapter describes the operational modes of the AUTOSAR Adaptive NM.

networking, the Nm module should additionally take care of relevant PNs.

The Network Management contains three operational modes:

These modes will not be visible to the Adaptive Application as it is.

denoted in green and error handling related transmissions in red.

And the logical network information bit will be set to 1.

<span id="page-18-1"></span>**[SWS\_ANM\_00062]**{DRAFT} dNM shall realize the behavior of the state machine mentioned in the figure described below for every physical channel separately.c*[\(RS\\_Nm\\_-](#page-11-2)*

Note: The state machine in Figure [7.2](#page-19-3) is applied to physical channels. In case of partial

When the NM is in Network mode it implies that the network is requested or active.

When the NM is in Prepare Bus-Sleep or Bus-Sleep Mode, It implies that the network

The following figure shows the state diagram. Mode change related transitions are

19 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

is released or inactive. And the logical network information bit will be set to 0.

Prepare Bus Sleep Mode

Repeat Meassage Request Bit Indication; Start Repeat Message timer;

NM-Timeout timer expired; Start Wait Bus-Sleep timer;

Network Mode

Start NM-Timeout timer: Start Repeat Message timer

Wait Bus Sleep timer expired

> Network requested; NM Message Received

Network Mode

RepeatMessageState

Repeat Message timer expired

Nomral Operation State Ready Sleep State Network released

Network requested

Network requested

<span id="page-19-3"></span>NM-Timeout timer expired; State NM-Timeout timer

<span id="page-19-1"></span>**[SWS\_ANM\_00005]** dThe Network Mode shall consist of three internal states:

**Figure 7.2: State Chart Diagram**

<span id="page-19-2"></span>**[SWS\_ANM\_00006]** dWhen the Network Mode is entered from Bus-Sleep Mode or Prepare Bus-Sleep Mode, by default, the Repeat Message State shall be entered.c

20 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

Network released

Bus Sleep Mode

Network requested; NM Message Received (project specific: if wake up is supported)

> NM message sent; Start NM-Timeout timer;

NM-Timeout timer expired; Start NM-Timeout timer

> Repeat Message Request Bit Indication; Start Repeat Message timer

PowerOff

<span id="page-19-0"></span>**7.4.1 Network Mode**

• Repeat Message State

• Normal Operation State

For more information check the following chapters:

• Repeat Message State, see [7.4.1.1](#page-20-0)

• Normal Operation State, see [7.4.1.2](#page-21-0)

• Ready Sleep State, see [7.4.1.3](#page-21-1)

• Ready Sleep State

c*[\(RS\\_Nm\\_00044\)](#page-11-2)*

*[\(RS\\_Nm\\_00044\)](#page-11-2)*

NM message received; Start NM-Timeout timer;

<span id="page-20-1"></span>**[SWS\_ANM\_00007]** dWhen the Network Mode is entered, the NM-Timeout Timer shall be started with the value [nmNetworkTimeout](#page-47-0).c*[\(RS\\_Nm\\_00044,](#page-11-2) [RS\\_Nm\\_00150\)](#page-12-2)*

<span id="page-20-2"></span>**[SWS\_ANM\_00008]** dUpon successful reception of a NM message in Network Mode, the NM-Timeout Timer shall be restarted with the value [nmNetworkTimeout](#page-47-0).c*[\(RS\\_-](#page-11-2)*

<span id="page-20-3"></span>**[SWS\_ANM\_00009]** dUpon successful transmission of a NM message in Network Mode, the NM-Timeout Timer shall be restarted with the value [nmNetworkTimeout](#page-47-0).c

The Repeat Message State ensures, that any transition from Bus-Sleep or Prepare Bus-Sleep to the Network Mode becomes visible for the other nodes on the network.

<span id="page-20-8"></span>**[SWS\_ANM\_00011]** dWhen the Repeat Message State of Network Mode is entered from Bus-Sleep Mode, Prepare-Bus-Sleep Mode or from within Network Mode (Normal Operation State or Ready Sleep State) transmission of NM messages shall be (re-)

<span id="page-20-4"></span>**[SWS\_ANM\_00012]** dWhen the NM-Timeout Timer expires in the Repeat Message

<span id="page-20-5"></span>**[SWS\_ANM\_00013]** dThe NM shall stay in the Repeat Message State for a configurable amount of time determined by the [nmRepeatMessageTime](#page-47-1); after that time the

<span id="page-20-9"></span>**[SWS\_ANM\_00014]** dWhen Repeat Message State is left, the Normal Operation State

<span id="page-20-10"></span>**[SWS\_ANM\_00015]** dWhen Repeat Message State is left, the Ready Sleep State shall

<span id="page-20-6"></span>**[SWS\_ANM\_00070]** dThe Repeat Message State of Network Mode is entered from Bus-Sleep Mode or Prepare-Bus-Sleep Mode by default, when a network (channel/P-NC/VLAN) is requested by calling [ara::nm::NetworkHandle::SetNetworkRe](#page-37-4)[questedState](#page-37-4) with the value [kFullCom](#page-35-6) and the NM module shall transmit a NM

<span id="page-20-7"></span>**[SWS\_ANM\_00092]**{DRAFT} **nmPnHandleMultipleNetworkRequests** dIf in Ready Sleep State, Normal Operation State or Repeat Message State and [nmPnHandleMul](#page-48-0)[tipleNetworkRequests](#page-48-0) is set to true and the requested state of the channel/VLAN or an associated PNC changes, Repeat Message State shall be (re-)entered.c*[\(RS\\_-](#page-11-2)*

21 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

State, the NM-Timeout Timer shall be restarted.c*[\(RS\\_Nm\\_00044\)](#page-11-2)*

Repeat Message State shall be left.c*[\(RS\\_Nm\\_00044,](#page-11-2) [RS\\_Nm\\_00150\)](#page-12-2)*

shall be entered, if the network has been requested.c*[\(RS\\_Nm\\_00047\)](#page-11-1)*

be entered, if the network has been released.c*[\(RS\\_Nm\\_00047\)](#page-11-1)*

message immediately.c*[\(RS\\_Nm\\_00044\)](#page-11-2)*

*[Nm\\_00044,](#page-11-2) [RS\\_Nm\\_02517\)](#page-12-1)*

Additionally, it ensures that any node stays active for a minimum amount of time.

*[Nm\\_00044\)](#page-11-2)*

*[\(RS\\_Nm\\_00044\)](#page-11-2)*

<span id="page-20-0"></span>**7.4.1.1 Repeat Message State**

started.c*[\(RS\\_Nm\\_00047\)](#page-11-1)*

<span id="page-21-0"></span>**7.4.1.2 Normal Operation State**

shall be entered.c*[\(RS\\_Nm\\_00047\)](#page-11-1)*

<span id="page-21-1"></span>**7.4.1.3 Ready Sleep State**

awake.

*[\(RS\\_Nm\\_00047\)](#page-11-1)*

*[\(RS\\_Nm\\_00044\)](#page-11-2)*

implementation-specific.

*[RS\\_Nm\\_00044\)](#page-11-2)*

long as the network functionality is required.

The Normal Operation State ensures that any node can keep the NM-cluster awake as

<span id="page-21-2"></span>**[SWS\_ANM\_00016]** dWhen the Normal Operation State is entered from Ready Sleep State, transmission of NM messages shall be started immediately.c*[\(RS\\_Nm\\_00047,](#page-11-1)*

<span id="page-21-3"></span>**[SWS\_ANM\_00017]** dWhen the NM-Timeout Timer expires in the Normal Operation

<span id="page-21-5"></span>**[SWS\_ANM\_00018]** dWhen the network is released and the current state is Normal Operation State, the Normal Operation State shall be left and the Ready Sleep state

<span id="page-21-6"></span>**[SWS\_ANM\_00019]** dIf Repeat Message Request Bit (set in the CBV of the received NM message) is received in the Normal Operation State, the Normal Operation State

The Ready Sleep State ensures that any node in the NM-cluster waits with the transition to the Prepare Bus-Sleep Mode as long as any other node keeps the NM-cluster

<span id="page-21-7"></span>**[SWS\_ANM\_00020]** dWhen the Ready Sleep State is entered from Repeat Message State or Normal Operation State, transmission of NM messages shall be stopped.c

<span id="page-21-4"></span>**[SWS\_ANM\_00021]** dWhen the NM-Timeout Timer expires in the Ready Sleep State, the Ready Sleep State shall be left and the Prepare Bus-Sleep Mode shall be entered.c

<span id="page-21-8"></span>**[SWS\_ANM\_00022]** dWhen the network is requested (by calling [ara::nm::Net](#page-37-4)[workHandle::SetNetworkRequestedState](#page-37-4) with [kFullCom](#page-35-6)) and the current state is the Ready Sleep State, the Ready Sleep State shall be left and the Normal

<span id="page-21-9"></span>**[SWS\_ANM\_00023]** dIf Repeat Message Request Bit (set in the CBV of the received NM message) is received in the Ready Sleep State, the Ready Sleep State shall be

**Note:** Handling of multiple transition conditions which might arise at the same time (e.g. NM-Timeout timer expires vs. network is requested) is considered to be

22 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

left and the Repeat Message State shall be entered.c*[\(RS\\_Nm\\_00047\)](#page-11-1)*

Operation State shall be entered.c*[\(RS\\_Nm\\_00047\)](#page-11-1)*

shall be left and the Repeat Message State shall be entered.c*[\(RS\\_Nm\\_00047\)](#page-11-1)*

State, the NM-Timeout Timer shall be restarted.c*[\(RS\\_Nm\\_00044\)](#page-11-2)*

The purpose of the Prepare Bus Sleep state is to ensure that all nodes have time to stop their network activity before the Bus Sleep state is entered. Bus activity is calmed down (i.e. queued messages are transmitted in order to empty all TX-buffers) and

<span id="page-22-3"></span>**[SWS\_ANM\_00024]** dThe NM shall stay in the Prepare Bus-Sleep Mode for an amount of time determined by the [nmWaitBusSleepTime](#page-47-2); after that time, the Prepare Bus-Sleep Mode shall be left and the Bus-Sleep Mode shall be entered.c*[\(RS\\_Nm\\_00048,](#page-11-3)*

<span id="page-22-2"></span>**[SWS\_ANM\_00025]** dUpon successful reception of a NM message in the Prepare Bus-Sleep Mode, the Prepare Bus-Sleep Mode shall be left and the Network Mode shall be

Rationale: Other nodes in the cluster are still in Prepare Bus-Sleep Mode; in the exceptional situation described above, transition into the Bus-Sleep Mode shall be avoided

The purpose of the Bus-Sleep state is to reduce power consumption in the node, when no messages are to be exchanged. Transmission and reception capabilities can be

If a configurable amount of time determined by [nmNetworkTimeout](#page-47-0) + [nmWaitBus-](#page-47-2)[SleepTime](#page-47-2) is identically configured for all nodes in the network management cluster, all nodes in the network management cluster that are coordinated with use of the AUTOSAR NM algorithm perform the transition into the Bus-Sleep Mode at approxi-

<span id="page-22-4"></span>**[SWS\_ANM\_00029]**{DRAFT} dIn Bus-Sleep Mode the return value of the corresponding [ara::nm::NetworkHandle::GetNetworkState](#page-36-4) are [kNoCom](#page-35-7) (see also

Note: Reception of a message during bus sleep (if receiving capability is not switched off) is not explicitly handled in this specification as for example wake-up is considered

Note: In Bus-Sleep Mode, it is assumed that all nodes in a cluster are in this state. Typically, all nodes request the communication approximately at the same time by a

23 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

entered; by default, the Repeat Message State is entered.c*[\(RS\\_Nm\\_00047\)](#page-11-1)*

and bus-communication shall be restored as fast as possible.

finally there is no activity on the bus in the Prepare Bus-Sleep Mode.

<span id="page-22-0"></span>**7.4.2 Prepare Bus-Sleep Mode**

*[RS\\_Nm\\_00054\)](#page-12-3)*

<span id="page-22-1"></span>**7.4.3 Bus-Sleep Mode**

mately the same time.

project specific.

switched off if supported by hardware.

[\[SWS\\_ANM\\_00083\]](#page-16-3)).c*[\(RS\\_Nm\\_00150\)](#page-12-2)*

common trigger, for instance a wake-up line.

<span id="page-23-0"></span>**7.5 Message Format**

Message Layout is shown in [\[3\]](#page-7-5).

<span id="page-23-1"></span>**7.5.1 Source Node Identifier**

<span id="page-23-2"></span>**7.5.2 Control Bit Vector**

message.c*[\(RS\\_Nm\\_00151\)](#page-12-6)*

<span id="page-23-3"></span>**7.5.3 User Data**

Note: As mentioned in [\[3\]](#page-7-5), the length of an NM packet shall not exceed the MTU

<span id="page-23-4"></span>**[SWS\_ANM\_00033]** dThe location of the source node identifier shall be taken from [nmNidPosition](#page-47-3). If [nmNidPosition](#page-47-3) is not set, NID shall not be contained in the Nm

<span id="page-23-11"></span>**[SWS\_ANM\_00034]** dThe source node identifier shall be set with configurable Node-Id value [nmNodeId](#page-44-2) unless the location of the source node identifier is set to Off (see

<span id="page-23-5"></span>**[SWS\_ANM\_00035]** dThe location of the Control Bit Vector shall be configurable using [nmCbvPosition](#page-47-4). If [nmCbvPosition](#page-47-4) is not set, CBV shall not be contained in the

<span id="page-23-7"></span>**[SWS\_ANM\_00037]** dRepeat Message Request Bit shall always be set to 0 in the

<span id="page-23-8"></span>**[SWS\_ANM\_00038]** dActive Wakeup Bit shall always be set to 0 in the transmitted NM

<span id="page-23-9"></span>**[SWS\_ANM\_00071]** dNM Coordinator Sleep Ready Bit shall always be set to 0 in the

<span id="page-23-10"></span>**[SWS\_ANM\_00091]** dPartial Network Learning Bit (PNL) shall always be set to 0 in the

<span id="page-23-6"></span>**[SWS\_ANM\_00040]** dIf NM user data is configured (i.e. [nmUserDataLength](#page-47-5) is existing with a value greater than 0) it shall be always included in the NM message (see

Note: the range (in bytes) that contains the user data in the received NM message is

24 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

(Maximum Transmission Unit) of the underlying physical transport layer.

messages (see [PRS\_Nm\_00074]).c*[\(RS\\_Nm\\_00150,](#page-12-2) [RS\\_Nm\\_02505\)](#page-12-4)*

The format (bit-layout) and definition of the CBV is described in [\[3\]](#page-7-5).

Nm messages (see [PRS\_Nm\_00075]).c*[\(RS\\_Nm\\_00150\)](#page-12-2)*

transmitted NM message.c*[\(RS\\_Nm\\_00151\)](#page-12-6)*

transmitted NM message.c*[\(RS\\_Nm\\_00151\)](#page-12-6)*

transmitted NM message.c*[\(RS\\_Nm\\_00151\)](#page-12-6)*

[PRS\_Nm\_00158]).c*[\(RS\\_Nm\\_00150\)](#page-12-2)*

defined by [nmUserDataLength](#page-47-5).

[PRS\_Nm\_00013]).c*[\(RS\\_Nm\\_02508,](#page-12-5) [RS\\_Nm\\_02505\)](#page-12-4)*

Note: UserData does not include the PNI in case the Partial Networking is active.

<span id="page-24-0"></span>**[SWS\_ANM\_00095]**{DRAFT} dIf [nmUserDataLength](#page-47-5) is existing with a value greater than 0 and no data is provided by the application then the Nm shall set the user data

25 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

Received and Transmitted UserData does not overlap with the PNI.

Note: Currently there is no standardized API to get/set user data.

to 0 before sending the NM message.c*[\(RS\\_Nm\\_00150\)](#page-12-2)*

<span id="page-25-0"></span>**7.6 Nm Transmission**

"Normal Operation State".

*[Nm\\_00044\)](#page-11-2)*

using:

c*[\(RS\\_Nm\\_02528\)](#page-12-7)*

<span id="page-25-1"></span>**7.6.1 Transmission Scheduling**

Note: The periodic transmission mode is used in the "Repeat Message State" and

<span id="page-25-2"></span>**[SWS\_ANM\_00044]** dIf the Repeat Message State is entered ([\[SWS\\_ANM\\_00070\]](#page-20-6)), the transmission of NM message shall be delayed by [nmMsgCycleOffset](#page-48-1) after en-

<span id="page-25-3"></span>**[SWS\_ANM\_00046]** dIf transmission of NM messages has been started and the NM Message Cycle Timer expires, a NM message transmission shall be initiated.c*[\(RS\\_-](#page-11-2)*

<span id="page-25-4"></span>**[SWS\_ANM\_00047]** dIf the NM Message Cycle Timer expires it shall be restarted with

<span id="page-25-5"></span>**[SWS\_ANM\_00094] Immediate Nm Transmissions** dUpon an active network request (by calling [ara::nm::NetworkHandle::SetNetworkRequestedState](#page-37-4) with [kFullCom](#page-35-6)) immediate Nm messages shall be sent according to PRS\_Nm\_00334

• [nmImmediateNmCycleTime](#page-47-7) as NmImmediateNmCycleTime and

• [nmImmediateNmTransmissions](#page-47-8) as NmImmediateNmTransmissions

26 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

tering the Repeat Message State.c*[\(RS\\_Nm\\_00044,](#page-11-2) [RS\\_Nm\\_00150\)](#page-12-2)*

[nmMsgCycleTime](#page-47-6).c*[\(RS\\_Nm\\_00044,](#page-11-2) [RS\\_Nm\\_00150\)](#page-12-2)*

<span id="page-26-0"></span>**7.7 Nm User Data Handling**

case is seen for user data.

<span id="page-26-1"></span>**7.8 Partial Networking**

<span id="page-26-2"></span>**7.8.1 Partial Network State Machine**

<span id="page-26-3"></span>**7.8.2 Rx Handling of NM messages**

[NmCluster](#page-43-0).[nmPncParticipation](#page-43-1)

*[02519,](#page-12-8) [RS\\_Nm\\_02546\)](#page-12-9)*

by [pnResetTimer](#page-43-2).c*()*

than [nmMsgCycleTime](#page-47-6).c*()*

<span id="page-26-4"></span>**7.8.3 Tx Handling of NM messages**

ception and transmission of PN information.c*()*

to be ensured by configuration in the respective platform.

*()*

Note: Although contained in the underlying Protocol Specification [\[3\]](#page-7-5) currently no use

The partial network state machine mentioned in Figure [7.1](#page-14-0) is supposed to be implementation specific. Note: Although being implementation specific, the implemented

Note : Reception Handling of PNC bit vector as described in [\[3\]](#page-7-5) is switched on/off by

<span id="page-26-5"></span>**[SWS\_ANM\_00051]** dIf [nmPncParticipation](#page-43-1) is TRUE and the PNI bit in the received NM message is 1, the NM shall consider this messages as relevant to update the internal states. Otherwise the message is ignored.c*[\(RS\\_Nm\\_00150,](#page-12-2) [RS\\_Nm\\_-](#page-12-8)*

<span id="page-26-6"></span>**[SWS\_ANM\_00052]**{DRAFT} dIf [nmPncParticipation](#page-43-1) is set to TRUE and the PNI bit in the received NM message is 0, NM shall still process the user data information.c

<span id="page-26-7"></span>**[SWS\_ANM\_00053]**{DRAFT} dThe reset time value PnResetTime shall be configured

<span id="page-26-9"></span>**[SWS\_ANM\_00056]**{DRAFT} d[pnResetTimer](#page-43-2) shall be configured to a value greater

<span id="page-26-8"></span>**[SWS\_ANM\_00054]**{DRAFT} d[nmPncParticipation](#page-43-1) shall enable/disable the re-

Note: The usage of the CBV is mandatory in case Partial Networking is used. This has

27 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

behaviour shall conform to the Partial Networking requirements described in [\[3\]](#page-7-5).

<span id="page-27-0"></span>**7.8.4 NM message Filter Algorithm**

• PNC bit vector Offset = 3

• PNC bit vector Length = 2

work request information.

Partial Network.

bit vector set to 1).

*[00150\)](#page-12-2)*

Example:

[pncVectorLength](#page-46-1)).c*[\(RS\\_Nm\\_02519,](#page-12-8) [RS\\_Nm\\_02546\)](#page-12-9)*

**Byte 0** Control Bit Vector (default)

**Byte 1** User data 0 **Byte 2** User data 1 **Byte 3** PNC bit vector 0 **Byte 4** PNC bit vector 1

Awake is FALSE.c*[\(RS\\_Nm\\_00150,](#page-12-2) [RS\\_Nm\\_02527\)](#page-12-10)*

<span id="page-27-3"></span>**[SWS\_ANM\_00055]** dThe range (in bytes) that contains the Partial Network request information (PNC bit vector) in the received NM message shall be defined by PNC bit vector offset ([pncVectorOffset](#page-46-0)) starting from byte 0 and PNC bit vector length [\(](#page-46-1)

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 7.1: NM message layout example**

In the above example only Byte 3 and Byte 4 of the NM message contain Partial Net-

Note: Every bit of the PNC bit vector represents one Partial Network. If the bit is set to 1 the Partial Network is requested. If the bit is set to 0 there is no request for this

<span id="page-27-1"></span>**[SWS\_ANM\_00081]** dThe Nm shall filter out messages containing Partial Network request information if they do not contain at least one bit set to 1 that corresponds to a Partial Network that is configured in a NmNetworkHandle and allNmMessagesKeep-

Note: When activated the Nm Message Filter Algorithm will filter out any Nm Message not containing at least one relevant Partial Network being requested (its Bit in the PN

<span id="page-27-2"></span>**[SWS\_ANM\_00089] allNmMessagesKeepAwake** dIf no relevant Partial Network is requested in the received NM Message and [allNmMessagesKeepAwake](#page-47-9) is TRUE the Message shall not be filtered out from further Rx Indication handling.c*[\(RS\\_Nm\\_-](#page-12-2)*

Note: This is required to enable the ECU to stay awake on any kind of NM Message.

28 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-28-0"></span>**7.9 Functional Cluster Lifecycle**

No special startup handling needed for Network Management. The environment is expected to take care that Network Management is running and able to serve communication requests as soon as network communication is needed. If and how the Nm is actually start up in advance depends on platform constraints like e.g. fast (re-)start etc.

<span id="page-28-3"></span>**[SWS\_ANM\_00090] Communication Shutdown** dWhen a SIGTERM is received by NM, any active Network Requests via [ara::nm::NetworkHandle::SetNet](#page-37-4)[workRequestedState](#page-37-4) shall be withdrawn and [ara::nm::NetworkHandle::](#page-36-4) [GetNetworkState](#page-36-4) shall return [kNoCom](#page-35-7) until process termination.c*[\(RS\\_Nm\\_00043\)](#page-11-4)*

Note: The NetworkHardware might be shutdown afterwards. It is assumed that State-Management takes care that no shutdown is initiated while Network Communication is still needed and that active Network Requests during shutdown are an exceptional

29 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-28-1"></span>**7.9.1 Startup**

<span id="page-28-2"></span>**7.9.2 Shutdown**

situation.

<span id="page-29-0"></span>**8 API specification**

*Kind:* enumeration

*Symbol:* NmErrc

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Kind:* function

*Scope:* namespace ara::nm

*Scope:* namespace ara::nm *Symbol:* GetNmDomain()

*Return value:* const ara::core::Error

*Header file:* #include "ara/nm/nm\_error\_domain.h"

*Underlying type:* ara::core::ErrorDomain::CodeType

*Description:* Defines the errors for NetworkManagement.

*Header file:* #include "ara/nm/nm\_error\_domain.h"

Domain &

*Description:* Returns the global NmErrorDomain object.

c*[\(RS\\_AP\\_00119,](#page-11-9) [RS\\_AP\\_00120,](#page-11-10) [RS\\_AP\\_00132\)](#page-11-11)*

*Header file:* #include "ara/nm/nm\_error\_domain.h"

*Parameters (in):* code Error code number.

*Return value:* ara::core::ErrorCode An ErrorCode object.

*Forwarding header file:* #include "ara/nm/nm\_fwd.h"

*Scope:* namespace ara::nm

<span id="page-29-5"></span>**[SWS\_ANM\_01111] Definition of API enum ara::nm::NmErrc** d

*Syntax:* enum class NmErrc : ara::core::ErrorDomain::CodeType {...}; *Values:* kServiceNotAvailable= 1 The connection to the daemon is currently lost.

is free to define additional errors starting from 256.

<span id="page-29-3"></span>**[SWS\_ANM\_01109] Definition of API function ara::nm::GetNmDomain** d

*Syntax:* constexpr const ara::core::ErrorDomain & GetNmDomain () noexcept;

<span id="page-29-4"></span>**[SWS\_ANM\_01110] Definition of API function ara::nm::MakeErrorCode** d

*Symbol:* MakeErrorCode(NmErrc code, ara::core::ErrorDomain::SupportDataType data) *Syntax:* constexpr ara::core::ErrorCode MakeErrorCode [\(NmErrc](#page-29-6) code,

ara::core::ErrorDomain::SupportDataType data) noexcept;

data Vendor defined data associated with the error.

5

30 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

c*[\(RS\\_AP\\_00122,](#page-11-5) [RS\\_AP\\_00125,](#page-11-6) [RS\\_AP\\_00127,](#page-11-7) [RS\\_AP\\_00149\)](#page-11-8)*

<span id="page-29-6"></span>The enumeration values 0 - 255 are reserved for AUTOSAR assigned errors, the stack provider

The global NmErrorDomain object.

<span id="page-29-1"></span>**8.1 Errors**

<span id="page-29-2"></span>**8.1.1 NmErrc**

4

c*[\(RS\\_AP\\_00119,](#page-11-9) [RS\\_AP\\_00120,](#page-11-10) [RS\\_AP\\_00121,](#page-11-12) [RS\\_AP\\_00132,](#page-11-11) [RS\\_AP\\_00135\)](#page-11-13)*

<span id="page-30-3"></span>**[SWS\_ANM\_01100] Definition of API class ara::nm::NmException** d

*Syntax:* class NmException : public ara::core::Exception {...};

<span id="page-30-2"></span>**[SWS\_ANM\_01102] Definition of API function ara::nm::NmException::NmExcep-**

*Syntax:* explicit NmException (ara::core::ErrorCode errorCode) noexcept;

*Description:* Construct a new NetworkManagement exception object containing an error code.

<span id="page-30-4"></span>**[SWS\_ANM\_01101] Definition of API class ara::nm::NmErrorDomain** d

5

31 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

c*[\(RS\\_AP\\_00120,](#page-11-10) [RS\\_AP\\_00121,](#page-11-12) [RS\\_AP\\_00132,](#page-11-11) [RS\\_AP\\_00135\)](#page-11-13)*

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-30-0"></span>**8.1.2 NmException class**

*Kind:* class

*Description:* Creates an error code.

*Header file:* #include "ara/nm/nm\_error\_domain.h"

*Header file:* #include "ara/nm/nm\_error\_domain.h"

*Symbol:* NmException(ara::core::ErrorCode errorCode)

*Parameters (in):* errorCode The error code.

*Header file:* #include "ara/nm/nm\_error\_domain.h"

*Forwarding header file:* #include "ara/nm/nm\_fwd.h"

*Scope:* namespace ara::nm

*Scope:* [class ara::nm::NmException](#page-30-5)

*Description:* Exception type thrown by NetworkManagement.

*Forwarding header file:* #include "ara/nm/nm\_fwd.h"

<span id="page-30-5"></span>*Scope:* namespace ara::nm *Symbol:* NmException *Base class:* ara::core::Exception

c*[\(RS\\_AP\\_00122,](#page-11-5) [RS\\_AP\\_00127\)](#page-11-7)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-30-1"></span>**8.1.3 NmErrorDomain class**

*Kind:* class

**tion** d

<span id="page-31-3"></span>4

<span id="page-31-0"></span>**[SWS\_ANM\_01105] Definition of API function ara::nm::NmErrorDomain::NmEr-**

<span id="page-31-1"></span>**[SWS\_ANM\_01106] Definition of API function ara::nm::NmErrorDomain::Name** d

<span id="page-31-2"></span>**[SWS\_ANM\_01107] Definition of API function ara::nm::NmErrorDo-**

*Syntax:* const char \* Message (CodeType errorCode) const noexcept override;

5

32 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

*Return value:* const char \* The message associated with the error code.

*Syntax:* class NmErrorDomain final : public ara::core::ErrorDomain {...};

*Symbol:* NmErrorDomain *Base class:* ara::core::ErrorDomain

**rorDomain** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

*Symbol:* Name()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Kind:* function

*Exception Safety:* noexcept

**main::Message** d

*Symbol:* NmErrorDomain()

*Unique ID:* 0x8000'0000'0000'0042

*Description:* Defines the error domain for Nmsistency.

c*[\(RS\\_AP\\_00122,](#page-11-5) [RS\\_AP\\_00127,](#page-11-7) [RS\\_AP\\_00140\)](#page-11-14)*

*Header file:* #include "ara/nm/nm\_error\_domain.h" *Scope:* [class ara::nm::NmErrorDomain](#page-31-3)

*Syntax:* NmErrorDomain () noexcept;

*Description:* Creates a NmErrorDomain instance.

c*[\(RS\\_AP\\_00119,](#page-11-9) [RS\\_AP\\_00120,](#page-11-10) [RS\\_AP\\_00132\)](#page-11-11)*

*Header file:* #include "ara/nm/nm\_error\_domain.h" *Scope:* [class ara::nm::NmErrorDomain](#page-31-3)

*Description:* Returns the name of the error domain.

*Header file:* #include "ara/nm/nm\_error\_domain.h" *Scope:* [class ara::nm::NmErrorDomain](#page-31-3) *Symbol:* Message(CodeType errorCode)

*Parameters (in):* errorCode The error code number.

c*[\(RS\\_AP\\_00119,](#page-11-9) [RS\\_AP\\_00120,](#page-11-10) [RS\\_AP\\_00132\)](#page-11-11)*

*Syntax:* const char \* Name () const noexcept override; *Return value:* const char \* The name of the error domain.

4

<span id="page-32-0"></span>**[SWS\_ANM\_01108] Definition of API function ara::nm::NmErrorDomain::Throw**

*Syntax:* void ThrowAsException (const ara::core::ErrorCode &errorCode) const

<span id="page-32-1"></span>**[SWS\_ANM\_01103] Definition of API type ara::nm::NmErrorDomain::Errc** d

<span id="page-32-2"></span>**[SWS\_ANM\_01104] Definition of API type ara::nm::NmErrorDomain::Exception** d

33 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

*Description:* Returns the message associated with the error code.

*Header file:* #include "ara/nm/nm\_error\_domain.h" *Scope:* [class ara::nm::NmErrorDomain](#page-31-3)

override; *Parameters (in):* errorCode The error to throw.

*Header file:* #include "ara/nm/nm\_error\_domain.h" *Scope:* [class ara::nm::NmErrorDomain](#page-31-3)

*Description:* Alias for the error code value enumeration.

*Header file:* #include "ara/nm/nm\_error\_domain.h" *Scope:* [class ara::nm::NmErrorDomain](#page-31-3)

*Syntax:* using Exception = NmException; *Description:* Alias for the exception base class.

*Syntax:* using Errc = NmErrc;

c*[\(RS\\_AP\\_00119,](#page-11-9) [RS\\_AP\\_00120,](#page-11-10) [RS\\_AP\\_00121,](#page-11-12) [RS\\_AP\\_00132\)](#page-11-11)*

*Symbol:* ThrowAsException(const ara::core::ErrorCode &errorCode)

*Description:* Throws the exception associated with the error code.

*Thread Safety:* no

*Kind:* function

*Return value:* None

*Thread Safety:* no

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00120,](#page-11-10) [RS\\_AP\\_00121\)](#page-11-12)*

*Kind:* type alias

*Kind:* type alias

*Symbol:* Exception

*Symbol:* Errc

c*[\(RS\\_AP\\_00122\)](#page-11-5)*

c*[\(RS\\_AP\\_00122\)](#page-11-5)*

**AsException** d

<span id="page-33-0"></span>**8.2 NetworkHandle class**

*Scope:* namespace ara::nm *Symbol:* NetworkHandle

<span id="page-33-1"></span>**8.2.1 Special member functions**

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-33-2)

noexcept;

*Description:* NetworkHandle constructor.

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-33-2)

*Syntax:* ~NetworkHandle () noexcept;

*Description:* NetworkHandle destructor.

*Symbol:* NetworkHandle(const ara::core::InstanceSpecifier &specifier)

*Header file:* #include "ara/nm/network\_handle.h" *Forwarding header file:* #include "ara/nm/nm\_fwd.h"

*Syntax:* class NetworkHandle final {...};

StateManagement!

*Kind:* class

c*[\(RS\\_Nm\\_00050\)](#page-12-0)*

**dle::NetworkHandle** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Nm\\_00050\)](#page-12-0)*

**dle::~NetworkHandle** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Nm\\_00050\)](#page-12-0)*

*Symbol:* ~NetworkHandle()

<span id="page-33-3"></span>**[SWS\_ANM\_01000] Definition of API class ara::nm::NetworkHandle** d

*Description:* Class NetworkHandle is the access to the network handle referenced by the InstanceSpecifier.

<span id="page-33-4"></span>**[SWS\_ANM\_01001]**{DRAFT} **Definition of API function ara::nm::NetworkHan-**

*Syntax:* explicit NetworkHandle (const ara::core::InstanceSpecifier &specifier)

<span id="page-33-5"></span>**[SWS\_ANM\_01002]**{DRAFT} **Definition of API function ara::nm::NetworkHan-**

34 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

*Parameters (in):* specifier InstanceSpecifier to an PortPrototype of an NetworkHandle Interface

<span id="page-33-2"></span>Provides information about network status per NetworkHandle. Intended to be only used by

<span id="page-34-0"></span>**[SWS\_ANM\_01003]**{DRAFT} **Definition of API function ara::nm::NetworkHan-**

<span id="page-34-1"></span>**[SWS\_ANM\_01004]**{DRAFT} **Definition of API function ara::nm::NetworkHan-**

<span id="page-34-2"></span>**[SWS\_ANM\_01005]**{DRAFT} **Definition of API function ara::nm::NetworkHan-**

35 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

*Syntax:* [NetworkHandle](#page-33-2) & operator= [\(NetworkHandle](#page-33-2) &&stbc) & noexcept;

*Parameters (in):* stbc The NetworkHandle object to be moved. *Return value:* NetworkHandle & The moved NetworkHandle object.

**dle::NetworkHandle** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

c*[\(RS\\_Nm\\_00050\)](#page-12-0)*

c*[\(RS\\_Nm\\_00050\)](#page-12-0)*

**dle::NetworkHandle** d

*Kind:* function

c*[\(RS\\_Nm\\_00050\)](#page-12-0)*

**dle::operator=** d

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-33-2)

*Symbol:* NetworkHandle(NetworkHandle &&stbc)

*Description:* Move constructor for NetworkHandle.

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-33-2) *Symbol:* operator=(NetworkHandle &&stbc)

*Description:* Move assignment operator for NetworkHandle.

\*

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-33-2)

*Symbol:* NetworkHandle(const NetworkHandle &)

*Syntax:* NetworkHandle (const NetworkHandle &)=delete; *Description:* The copy constructor for NetworkHandle shall not be used.

*Syntax:* NetworkHandle (NetworkHandle &&stbc) noexcept; *Parameters (in):* stbc The NetworkHandle object to be moved.

<span id="page-35-3"></span>**[SWS\_ANM\_01006]**{DRAFT} **Definition of API function ara::nm::NetworkHan-**

<span id="page-35-4"></span>**[SWS\_ANM\_01020]**{DRAFT} **Definition of API type ara::nm::NetworkHan-**

*Syntax:* using NetworkStateChangeNotifier = std::function<void(const Network

<span id="page-35-5"></span>**[SWS\_ANM\_01358]**{DRAFT} **Definition of API enum ara::nm::NetworkHan-**

5

36 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-35-7"></span>kNoCom= 0 not all PNCs, VLANs and/or physical channels associated to this

<span id="page-35-6"></span>kFullCom= 1 all PNCs, VLANs and/or physical channels associated to this

<span id="page-35-8"></span>instance of the NetworkState are in kFullCom.

instance of the NetworkState are in kFullCom.

*Description:* A function wrapper for the handler function that gets called by the Communi- cation Management software in case the network state has changed.

*Syntax:* enum class NetworkStateType : std::uint32\_t {...};

*Syntax:* [NetworkHandle](#page-33-2) & operator= (const [NetworkHandle](#page-33-2) &)=delete;

*Description:* The copy assignment operator for NetworkHandle shall not be used.

**dle::operator=** d

c*[\(RS\\_Nm\\_00050\)](#page-12-0)*

*Kind:* function

<span id="page-35-0"></span>**8.2.2 Class Specific Data Types**

<span id="page-35-1"></span>**8.2.2.1 NetworkStateChangeNotifier**

**dle::NetworkStateChangeNotifier** d

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-33-2) *Symbol:* NetworkStateChangeNotifier

<span id="page-35-9"></span>StateType&)>;

*Kind:* type alias

<span id="page-35-2"></span>**8.2.2.2 NetworkStateType**

**dle::NetworkStateType** d

*Kind:* enumeration

*Symbol:* NetworkStateType *Underlying type:* std::uint32\_t

*Header file:* #include "ara/nm/network\_handle.h" *Forwarding header file:* #include "ara/nm/nm\_fwd.h" *Scope:* [class ara::nm::NetworkHandle](#page-33-2)

c*[\(RS\\_Nm\\_00051\)](#page-12-11)*

*Values:*

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-33-2) *Symbol:* operator=(const NetworkHandle &)

<span id="page-36-4"></span>The network state of the corresponding PNC / VLAN / Physical

The connection to the daemon is lost, so the application must implement an appropriate error strategy, such as taking over the

The network requested state of the corresponding PNC / VLAN /

The connection to the daemon is lost, so the application must implement an appropriate error strategy, such as taking over the

4

<span id="page-36-2"></span>**[SWS\_ANM\_01007]**{DRAFT} **Definition of API function ara::nm::NetworkHan-**

*Syntax:* ara::core::Result< [NetworkStateType](#page-35-8) > GetNetworkState () const

Network

*Description:* Method to obtain the current network state i.e. PNC / VLAN / Physical Network is currently active

<span id="page-36-3"></span>**[SWS\_ANM\_01008]**{DRAFT} **Definition of API function ara::nm::NetworkHan-**

*Syntax:* ara::core::Result< [NetworkStateType](#page-35-8) > GetNetworkRequestedState ()

Physical Network

previous NetworkState.

*Description:* Method to obtain the current network requested state i.e. if the PNC / VLAN / Physical Network

37 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

previous NetworkState.

*Description:* Enumeration of elementary supervision status. Scoped Enumeration of uint32\_t.

c*[\(RS\\_Nm\\_00051\)](#page-12-11)*

<span id="page-36-0"></span>**8.2.3 GetNetworkState**

**dle::GetNetworkState** d

*Kind:* function

*Symbol:* GetNetworkState()

*Return value:* ara::core::Result<

*Errors:* NmErrc::kServiceNot

c*[\(RS\\_Nm\\_00050,](#page-12-0) [RS\\_Nm\\_00051\)](#page-12-11)*

<span id="page-36-1"></span>**8.2.4 GetNetworkRequestedState**

**dle::GetNetworkRequestedState** d

*Return value:* ara::core::Result<

*Errors:* NmErrc::kServiceNot

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-33-2)

noexcept;

Available

or not.

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-33-2) *Symbol:* GetNetworkRequestedState()

Available

const noexcept;

NetworkStateType >

is currently requested or released.

NetworkStateType >

<span id="page-37-4"></span>The connection to the daemon is lost, so the application needs to

c*[\(RS\\_Nm\\_00050,](#page-12-0) [RS\\_Nm\\_00051\)](#page-12-11)*

<span id="page-37-0"></span>**8.2.5 SetNetworkRequestedState**

**dle::SetNetworkRequestedState** d

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-33-2)

*Return value:* ara::core::Result< void > –

Available

Network.

<span id="page-37-1"></span>**8.2.6 RegisterNetworkStateChangeNotifier**

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-33-2)

*Return value:* ara::core::Result< void > –

registration.

*Errors:* NmErrc::kServiceNot

c*[\(RS\\_Nm\\_00045,](#page-11-15) [RS\\_Nm\\_02513\)](#page-12-12)*

**NetworkStateChangeNotifier** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* unsafe

c*[\(RS\\_Nm\\_00051\)](#page-12-11)*

*Symbol:* SetNetworkRequestedState(NetworkStateType networkState)

networkState) noexcept; *Parameters (in):* networkState The request state to be set.

*Description:* A method that can be used to set a new network requested state.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* unsafe

<span id="page-37-2"></span>**[SWS\_ANM\_01009]**{DRAFT} **Definition of API function ara::nm::NetworkHan-**

*Syntax:* ara::core::Result< void > SetNetworkRequestedState [\(NetworkStateType](#page-35-8)

retry later.

<span id="page-37-3"></span>**[SWS\_ANM\_01010] Definition of API function ara::nm::NetworkHandle::Register**

*Syntax:* ara::core::Result< void > RegisterNetworkStateChangeNotifier [\(Network](#page-35-9)

*Description:* Register a notifier function which is called if the current network state is changed (i.e. changed

38 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

A maximum of one notifier can be registered. Every further registration overwrites the current

*Symbol:* RegisterNetworkStateChangeNotifier(NetworkStateChangeNotifier notifier)

*Parameters (in):* notifier The function to unregister.

into FullCom or into NoCom).

<span id="page-37-5"></span>[StateChangeNotifier](#page-35-9) notifier) noexcept;

Setting a new new network requested state will request or release the PNC / VLAN / Physical

<span id="page-38-2"></span>**[SWS\_ANM\_01015] Definition of API function ara::nm::NetworkHandle::Register**

<span id="page-38-3"></span>ara::core::Result< void > RegisterNetworkStateChangeNotifier [\(Network](#page-35-9)

<span id="page-38-4"></span>executor Executioner object in which any asynchronous computation spawn

A maximum of one notifier can be registered. Every further registration overwrites the current

by RegisterNetworkStateChangeNotifier shall be invoked.

[StateChangeNotifier](#page-35-9) notifier, ExecutorT &&executor) noexcept;

*Symbol:* RegisterNetworkStateChangeNotifier(NetworkStateChangeNotifier notifier, ExecutorT

*Description:* Register a notifier function which is called if the current network state is changed (i.e. changed into FullCom or into NoCom) using an execution context executor.

<span id="page-38-1"></span>**[SWS\_ANM\_01011]**{DRAFT} **Definition of API function ara::nm::NetworkHan-**

*Syntax:* void UnregisterNetworkStateChangeNotifier () noexcept;

*Description:* Unregister a notifier function which is called if a current network state is changed.

39 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

**NetworkStateChangeNotifier** d

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-33-2)

*Return value:* ara::core::Result< void > –

&&executor) *Syntax:* template <typename ExecutorT>

registration.

<span id="page-38-0"></span>**8.2.7 UnregisterNetworkStateChangeNotifier**

**dle::UnregisterNetworkStateChangeNotifier** d

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-33-2)

*Symbol:* UnregisterNetworkStateChangeNotifier()

*Parameters (in):* notifier The function to unregister.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* unsafe

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* unsafe

c*[\(RS\\_Nm\\_00051\)](#page-12-11)*

c*[\(RS\\_Nm\\_00051\)](#page-12-11)*

<span id="page-39-0"></span>**8.2.8 RegisterNetworkRequestedStateChangeNotifier**

*Parameters (in):* notifier The function to register.

**NetworkRequestedStateChangeNotifier** d

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-33-2)

*Return value:* ara::core::Result< void > –

**NetworkRequestedStateChangeNotifier** d

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-33-2)

*Return value:* ara::core::Result< void > –

&&executor) *Syntax:* template <typename ExecutorT>

*Parameters (in):* notifier The function to register.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* unsafe

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* unsafe

c*[\(RS\\_Nm\\_00051\)](#page-12-11)*

c*[\(RS\\_Nm\\_00051\)](#page-12-11)*

<span id="page-39-1"></span>**[SWS\_ANM\_01012] Definition of API function ara::nm::NetworkHandle::Register**

*Symbol:* RegisterNetworkRequestedStateChangeNotifier(NetworkStateChangeNotifier notifier) *Syntax:* ara::core::Result< void > RegisterNetworkRequestedStateChangeNotifier [\(NetworkStateChangeNotifier](#page-35-9) notifier) noexcept;

*Description:* Register a notifier function which is called if the current network requested state is changed (i.e.

<span id="page-39-2"></span>**[SWS\_ANM\_01014] Definition of API function ara::nm::NetworkHandle::Register**

*Symbol:* RegisterNetworkRequestedStateChangeNotifier(NetworkStateChangeNotifier notifier, ExecutorT

invoked.

*Description:* Register a notifier function which is called if the current network requested state is changed (i.e.

40 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

further registration overwrites the current registration.

changed into FullCom or into NoCom). A maximum of one notifier can be registered. Every

ara::core::Result< void > RegisterNetworkRequestedStateChangeNotifier [\(NetworkStateChangeNotifier](#page-35-9) notifier, ExecutorT &&executor) noexcept;

executor Executioner object in which any asynchronous computation spawn

changed into FullCom or into NoCom) using an execution context executor. A maximum of one notifier can be registered. Every further registration overwrites the current registration.

by RegisterNetworkRequestedStateChangeNotifier shall be

<span id="page-40-0"></span>**8.2.9 UnregisterNetworkRequestedStateChangeNotifier**

**dle::UnregisterNetworkRequestedStateChangeNotifier** d

*Symbol:* UnregisterNetworkRequestedStateChangeNotifier()

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-33-2)

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* unsafe

c*[\(RS\\_Nm\\_00051\)](#page-12-11)*

<span id="page-40-1"></span>**[SWS\_ANM\_01013]**{DRAFT} **Definition of API function ara::nm::NetworkHan-**

*Syntax:* void UnregisterNetworkRequestedStateChangeNotifier () noexcept;

*Description:* Unregister a notifier function which is called if a current network requested state is changed. .

41 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-41-0"></span>**9 Service Interfaces**

Network Management does not contain any Service Interfaces.

42 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-42-0"></span>**A Mentioned Manifest Elements**

*Note* Ethernet specific attributes to the CommunicationConnector.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SystemDesign

*Element*, *UploadablePackageElement*

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=MachineDesigns

*Attribute Type Mult. Kind Note*

*Aggregated by* EcuInstance.connector, [MachineDesign](#page-42-2)[.communicationConnector](#page-43-3)

*Class* **EthernetCommunicationConnector**

Chapter is generated.

apApplication Endpoint

maximum Transmission Unit

Size

pathMtu Enabled

neighborCache

unicastNetwork Endpoint

*Class* **MachineDesign**

system.

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology

*Base ARObject*, *CommunicationConnector*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

canXlProps CanXlProps \* ref If the Ethernet frames handled by this Ethernet

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

ApApplicationEndpoint \* aggr Collection of Application Addresses that are used on the

PositiveInteger 0..1 attr This attribute specifies the maximum transmission unit in bytes.

PositiveInteger 0..1 attr This attribute specifies the size of neighbor cache or ARP

Boolean 0..1 attr If enabled the IPv4/IPv6 processes incoming ICMP

NetworkEndpoint \* ref Network Endpoint that defines the IPAddress of the machine.

*Element*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDesign*

Service Instance is defined.

pathMtuTimeout TimeValue 0..1 attr If this value is >0 the IPv4/IPv6 will reset the MTU value

<span id="page-42-2"></span>**Table A.1: EthernetCommunicationConnector**

*Note* This meta-class represents the ability to define requirements on a Machine in the context of designing a

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *Fibex*

accessControl AccessControlEnum 0..1 attr This attribute defines how the access restriction to the

5

43 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-42-1"></span>CommunicationConnector.

used for tunneling.

table in units of entries.

each destination address.

CommunicationConnector are tunneled through CAN XL, then this reference shall refer the CanXlProps which contains the specific configuration parameters of the CAN XL controller of the physical CAN XL connection to be

"Packet Too Big" messages and stores a MTU value for

stored for each destination after n seconds.

**Tags:** atp.Splitkey=communicationConnector.shortName

**Tags:** atp.Splitkey=communicationController.shortName

reset time is valid for the reset of PN requests.

**Tags:** atp.Splitkey=serviceDiscoveryConfig

defined on the machine for individual Communication

atpVariation: Derived, because NmNode can be variable.

CommunicationCluster (and VLAN in case of UdpNm). If not defined then System.pncVectorLength applies. Should only make the PNC Vector shorter (or same length as defined in System.pncVectorLength).

atp.Splitkey=nmNode.shortName, nmNode.variation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

\* aggr Set of service discovery configuration settings that are

\* aggr This aggregation defines the network connection of the

\* aggr CommunicationControllers of the Machine that are used for description of 10-Base-T1S topologies

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

PNC\_PREPARE\_SLEEP.

**Stereotypes:** atpSplitable

Protocol) attributes

4

ethIpProps EthIpProps \* ref Machine specific IP attributes.

machine.

<span id="page-43-2"></span>TimeValue 0..1 attr Time in seconds the PNC state machine shall wait in

Connectors.

CommunicationCluster 0..1 ref Association to a CommunicationCluster in the topology description.

**Tags:**

<span id="page-43-1"></span>Boolean 0..1 attr Defines whether this NmCluster contributes to the partial

PositiveInteger 0..1 attr Optionally defines the length of the PNC Vector per

**Table A.3: NmCluster**

44 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

Point.shortLabel

network mechanism.

pnResetTimer TimeValue 0..1 attr Specifies the runtime of the reset timer in seconds. This

tcpIpIcmpProps EthTcpIpIcmpProps \* ref Machine specific ICMP (Internet Control Message

<span id="page-43-0"></span>**Table A.2: MachineDesign**

tcpIpProps EthTcpIpProps \* ref Machine specific TcpIp Stack attributes.

<span id="page-43-4"></span>nmNode [NmNode](#page-44-3) \* aggr Collection of NmNodes of the NmCluster.

*Package* M2::AUTOSARTemplates::SystemTemplate::NetworkManagement *Note* Set of NM nodes coordinated with use of the NM algorithm. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Subclasses* CanNmCluster, FlexrayNmCluster, [UdpNmCluster](#page-46-2)

*Attribute Type Mult. Kind Note*

*Class* **MachineDesign**

<span id="page-43-3"></span>Communication Connector

Communication Controller

ServiceDiscovery Configuration

*Class NmCluster* (abstract)

*Aggregated by* NmConfig.nmCluster

communication Cluster

nmPnc Participation

pncCluster VectorLength

communication Connector

communication Controller

pncPrepare SleepTimer

service Discovery Config

*Class* **NmNetworkHandle**

*Base ARObject*, *Referrable*

vlan [EthernetCommunication](#page-42-1) [Connector](#page-42-1)

*Class NmNode* (abstract)

*Aggregated by [NmCluster](#page-43-0)*[.nmNode](#page-43-4)

*Class* **PncMapping**

physical Channel <span id="page-44-0"></span>Implementation

*Aggregated by* NmInstantiation.networkHandle

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

partialNetwork [PncMappingIdent](#page-45-0) \* ref Reference to a Partial Network that is included in the Nm

<span id="page-44-3"></span>**Table A.4: NmNetworkHandle**

<span id="page-44-2"></span>machine [MachineDesign](#page-42-2) 0..1 ref Reference to the machine that contains the NmNode. nmNodeId Integer 0..1 attr Node identifier of local NmNode. Shall be unique in the

**Table A.5: NmNode**

*Note* Describes a mapping between one or several Virtual Function Clusters onto Partial Network Clusters. A

<span id="page-44-4"></span>ident [PncMappingIdent](#page-45-0) 0..1 aggr This adds the ability to become referrable to PncMapping.

5

45 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

PhysicalChannel \* ref This reference maps the partial network to a

NetworkHandle.

Handle.

NmCluster.

<span id="page-44-1"></span>Virtual Function Cluster is realized by a PortGroup. A Partial Network Cluster is realized by one or more

communication channel. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=physicalChannel

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=partialNetwork

\* ref Reference to a VLAN that is included in the NmNetwork

*Note* Group of partialNetworks and/or VLANs that can be controlled collectively.

*Package* M2::AUTOSARTemplates::SystemTemplate::NetworkManagement *Note* The linking of NmEcus to NmClusters is realized via the NmNodes. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Subclasses* CanNmNode, FlexrayNmNode, [UdpNmNode](#page-47-10)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::PncMapping

*Attribute Type Mult. Kind Note*

ServiceInstances.

*Base ARObject*, *Describable Aggregated by* SystemMapping.pncMapping

Partial Network Cluster. This reference is optional, since this could be used for starting and stopping Consumed ProvidedServiceInstanceGroup according the requested

partial network, but is not necessarily needed. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=pncConsumedProvidedServiceInstance Group.consumedProvidedServiceInstanceGroup, pnc ConsumedProvidedServiceInstanceGroup.variation

represents the absolute bit position of this Partial Network

will be woken up as soon as a channel wakeup occurs on a channel where this PNC is assigned to. This is ensured by adding this PNC to the corresponding channel wakeup

PncMapping. It shall be unique in the System scope.

Network Cluster. This reference is optional in case that the System Description doesn't use a complete Software Component Description (VFB View). This supports the

**InstanceRef implemented by:** PortGroupInSystem

\* ref ConsumedProvidedServiceInstanceGroup used in a

vh.latestBindingTime=postBuild

sources during upstream mapping.

\* ref Reference to ServiceInstances that are participating in a

4

pncIdentifier PositiveInteger 0..1 attr Identifer of the Partial Network Cluster. This number

shortLabel Identifier 0..1 attr This attribute specifies an identifying shortName for the

<span id="page-45-0"></span>**Table A.6: PncMapping**

*Note* This meta-class is created to add the ability to become the target of a reference to the non-Referrable

**Table A.7: PncMappingIdent**

5

46 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDesignElement*,

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*,

vfc PortGroup \* iref Virtual Function Cluster to be mapped onto a Partial

**Tags:**

Point.shortLabel

Boolean 0..1 attr If this parameter is available and set to true then this PNC

Cluster in the NM Pdu.

Partial Network Cluster.

inclusion of legacy systems.

InstanceRef

*Class* **PncMapping**

serviceInstance AdaptivePlatform

*Class* **PncMappingIdent**

*Base ARObject*, *Referrable Aggregated by* [PncMapping](#page-44-1)[.ident](#page-44-4)

*Class* **System**

PncMapping.

ServiceInstance

*Package* M2::AUTOSARTemplates::SystemTemplate::PncMapping

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::SystemTemplate *Note* The top level element of the System Description.

*UploadablePackageElement*

**Tags:** atp.recommendedPackage=Systems

ConsumedProvided ServiceInstanceGroup

pncConsumed Provided ServiceInstance Group

pncWakeup Enable

All Fibex Elements used within a System Description shall

atpVariation: In order to describe a product-line, all Fibex

Communication and Topology.

Elements can be optional.

**Tags:**

System.

**Tags:**

**Tags:**

<span id="page-46-0"></span>PositiveInteger 0..1 attr Length of the partial networking request release

System Description.

Point.shortLabel

be referenced from the System Element.

**Stereotypes:** atpSplitable; atpVariation

\* ref This reference identifies the InterpolationRoutineMapping

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

information vector (in bytes).

Element.variationPoint.shortLabel vh.latestBindingTime=postBuild

atp.Splitkey=fibexElement.fibexElement, fibex

Sets that are relevant in the context of the enclosing

atp.Splitkey=mapping.shortName, mapping.variation

partial networking request release information vector that

all software components in the System in a hierarchical structure. This element is not required when the System description is used for a network-only use-case.

atpVariation: The RootSwCompositionPrototype can vary.

atp.Splitkey=rootSoftwareComposition.shortName, root SoftwareComposition.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

is defined in bytes as an index starting with 0.

0..1 aggr Aggregation of the root software composition, containing

**Stereotypes:** atpSplitable; atpVariation

0..1 aggr Configuration of a UDP port and UDP multicast IP

address of the Nm communication on a VLAN.

4

fibexElement FibexElement \* ref Reference to ASAM FIBEX elements specifying

mapping SystemMapping \* aggr Aggregation of all mapping aspects relevant in the

pncVectorOffset PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of the

systemVersion RevisionLabelString 0..1 attr Version number of the System Description.

*Package* M2::AUTOSARTemplates::SystemTemplate::NetworkManagement

*Attribute Type Mult. Kind Note*

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[NmCluster](#page-43-0)*, *Referrable*

<span id="page-46-2"></span>**Table A.8: System**

5

47 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

*Class* **System**

interpolation Routine MappingSet

<span id="page-46-1"></span>pncVector Length

rootSoftware Composition

network Configuration

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

> InterpolationRoutine MappingSet

> RootSwComposition

Prototype

*Class* **UdpNmCluster**

*Aggregated by* NmConfig.nmCluster

*Note* Udp specific NmCluster attributes

UdpNmNetwork Configuration

Pdu (Byte position). If this attribute is not configured, the

which is used for nmImmediateNmTransmissions NmPdu transmissions. This attribute is only valid if nmImmediate

transmitted. If the value is zero no immediate NmPdus are transmitted. The cycle time of immediate NmPdus is

rate in the periodic transmission mode with bus load reduction and is the basis for transmit scheduling in the periodic transmission mode without bus load reduction.

time how long the UdpNm shall stay in the Network Mode before transition into Prepare Bus-Sleep Mode shall take

within the NmPdu. If this attribute is not configured, the

the Nm message. User data excludes the PNC bit vector.

in the NM message. User data excludes the PNC bit

the time how long the CanNm shall stay in the Prepare Bus-Sleep Mode before transition into Bus-Sleep Mode

PhysicalChannel) this UdpNmCluster shall apply to.

false: Only NM PDUs with a Partial Network Information Bit (PNI) = true and containing a Partial Network request for this ECU trigger the standard RX indication handling

true: Every NM PDU triggers the standard RX indication

represents the UdpNmNode in the topology description.

the time how long the NM shall stay in the Repeat

Control Bit Vector is not used.

NmTransmissions is greater one.

Node Identification is not used.

0..1 ref Reference to the vlan (represented by the Ethernet

and thus keep the ECU awake

0..1 ref Reference to the CommunicationConnector that

handling and keeps the ECU awake

defined by nmImmediateNmCycleTime.

4

nmCbvPosition Integer 0..1 attr Defines the position of the control bit vector within the Nm

<span id="page-47-7"></span><span id="page-47-4"></span>TimeValue 0..1 attr Defines the immediate NmPdu cycle time in seconds

<span id="page-47-8"></span>PositiveInteger 0..1 attr Defines the number of immediate NmPdus which shall be

TimeValue 0..1 attr Period of a NmPdu in seconds. It determines the periodic

TimeValue 0..1 attr Network Timeout for NmPdus in seconds. It denotes the

place.

<span id="page-47-3"></span><span id="page-47-1"></span>TimeValue 0..1 attr Timeout for Repeat Message State in seconds. Defines

Integer 0..1 attr Defines the length in bytes of the user data contained in

PositiveInteger 0..1 attr Specifies the offset (in bytes) of the user data information

<span id="page-47-2"></span>TimeValue 0..1 attr Timeout for bus calm down phase in seconds. It denotes

shall take place.

vector.

<span id="page-47-10"></span>**Table A.9: UdpNmCluster**

<span id="page-47-9"></span>Boolean 0..1 attr Specifies if Nm drops irrelevant NM PDUs.

5

48 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

*Package* M2::AUTOSARTemplates::SystemTemplate::NetworkManagement

*Attribute Type Mult. Kind Note*

[EthernetCommunication](#page-42-1)

[Connector](#page-42-1)

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[NmNode](#page-44-3)*, *Referrable*

Message State.

nmNidPosition Integer 0..1 attr Defines the byte position of the source node identifier

*Class* **UdpNmCluster**

nmImmediate NmCycleTime

nmImmediate

Transmissions

<span id="page-47-6"></span>nmMsgCycle Time

<span id="page-47-0"></span>nmNetwork Timeout

nmRepeat MessageTime

<span id="page-47-5"></span>nmUserData Length

nmUserData Offset

nmWaitBus SleepTime

allNmMessages KeepAwake

communication Connector

vlan EthernetPhysical

*Class* **UdpNmNode**

*Aggregated by [NmCluster](#page-43-0)*[.nmNode](#page-43-4)

Channel

*Note* Udp specific NM Node attributes.

Nm

node. It determines the start delay of the transmission.

Network Mode to Repeat Message State (true) or not

4

**Table A.10: UdpNmNode**

49 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

TimeValue 0..1 attr Node specific time offset in the periodic transmission

Boolean 0..1 attr Specifies if NM performs an additional transition from

(false).

Specified in seconds.

*Class* **UdpNmNode**

<span id="page-48-1"></span>nmMsgCycle Offset

<span id="page-48-0"></span>nmPnHandle MultipleNetwork Requests

<span id="page-49-0"></span>**B History of Specification Items**

appear as hyperlinks in the document.

**AUTOSAR R22-11.**

**Number Heading**

[\[SWS\\_ANM\\_00052\]](#page-26-6) [\[SWS\\_ANM\\_00053\]](#page-26-7) [\[SWS\\_ANM\\_00054\]](#page-26-8) [\[SWS\\_ANM\\_00056\]](#page-26-9) [\[SWS\\_ANM\\_00095\]](#page-24-0)

[\[SWS\\_ANM\\_01008\]](#page-36-3)

[\[SWS\\_ANM\\_01009\]](#page-37-2)

[\[SWS\\_ANM\\_01010\]](#page-37-3)

[\[SWS\\_ANM\\_01011\]](#page-38-1)

[\[SWS\\_ANM\\_01012\]](#page-39-1)

[\[SWS\\_ANM\\_01013\]](#page-40-1)

[\[SWS\\_ANM\\_01014\]](#page-39-2)

[\[SWS\\_ANM\\_01015\]](#page-38-2)

<span id="page-49-2"></span>**B.1.1 Added Specification Items in R23-11**

State

State

ChangeNotifier

ChangeNotifier

ChangeNotifier

RequestedStateChangeNotifier

RequestedStateChangeNotifier

RequestedStateChangeNotifier

[\[SWS\\_ANM\\_01000\]](#page-33-3) Definition of API class ara::nm::NetworkHandle

[\[SWS\\_ANM\\_01001\]](#page-33-4) Definition of API function ara::nm::NetworkHandle::NetworkHandle [\[SWS\\_ANM\\_01002\]](#page-33-5) Definition of API function ara::nm::NetworkHandle::~NetworkHandle [\[SWS\\_ANM\\_01003\]](#page-34-0) Definition of API function ara::nm::NetworkHandle::NetworkHandle [\[SWS\\_ANM\\_01004\]](#page-34-1) Definition of API function ara::nm::NetworkHandle::operator=

[\[SWS\\_ANM\\_01005\]](#page-34-2) Definition of API function ara::nm::NetworkHandle::NetworkHandle [\[SWS\\_ANM\\_01006\]](#page-35-3) Definition of API function ara::nm::NetworkHandle::operator=

[\[SWS\\_ANM\\_01007\]](#page-36-2) Definition of API function ara::nm::NetworkHandle::GetNetworkState

Definition of API function ara::nm::NetworkHandle::GetNetworkRequested

Definition of API function ara::nm::NetworkHandle::SetNetworkRequested

Definition of API function ara::nm::NetworkHandle::RegisterNetworkState

Definition of API function ara::nm::NetworkHandle::UnregisterNetworkState

Definition of API function ara::nm::NetworkHandle::RegisterNetwork

Definition of API function ara::nm::NetworkHandle::UnregisterNetwork

Definition of API function ara::nm::NetworkHandle::RegisterNetwork

5

50 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

Definition of API function ara::nm::NetworkHandle::RegisterNetworkState

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-49-1"></span>**B.1 Specification Item History of this document compared to**

4

[\[SWS\\_ANM\\_01020\]](#page-35-4) Definition of API type ara::nm::NetworkHandle::NetworkStateChangeNotifier

[\[SWS\\_ANM\\_01102\]](#page-30-2) Definition of API function ara::nm::NmException::NmException

[\[SWS\\_ANM\\_01105\]](#page-31-0) Definition of API function ara::nm::NmErrorDomain::NmErrorDomain

[\[SWS\\_ANM\\_01108\]](#page-32-0) Definition of API function ara::nm::NmErrorDomain::ThrowAsException

[\[SWS\\_ANM\\_01358\]](#page-35-5) Definition of API enum ara::nm::NetworkHandle::NetworkStateType

**Table B.1: Added Specification Items in R23-11**

**Table B.2: Changed Specification Items in R23-11**

51 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

[\[SWS\\_ANM\\_01104\]](#page-32-2) Definition of API type ara::nm::NmErrorDomain::Exception

[\[SWS\\_ANM\\_01106\]](#page-31-1) Definition of API function ara::nm::NmErrorDomain::Name [\[SWS\\_ANM\\_01107\]](#page-31-2) Definition of API function ara::nm::NmErrorDomain::Message

[\[SWS\\_ANM\\_01103\]](#page-32-1) Definition of API type ara::nm::NmErrorDomain::Errc

[\[SWS\\_ANM\\_01109\]](#page-29-3) Definition of API function ara::nm::GetNmDomain [\[SWS\\_ANM\\_01110\]](#page-29-4) Definition of API function ara::nm::MakeErrorCode

[\[SWS\\_ANM\\_01111\]](#page-29-5) Definition of API enum ara::nm::NmErrc

<span id="page-50-0"></span>**B.1.2 Changed Specification Items in R23-11**

[\[SWS\\_ANM\\_00090\]](#page-28-3) Communication Shutdown [\[SWS\\_ANM\\_00094\]](#page-25-5) Immediate Nm Transmissions

**Number Heading**

[\[SWS\\_ANM\\_00022\]](#page-21-8) [\[SWS\\_ANM\\_00029\]](#page-22-4) [\[SWS\\_ANM\\_00051\]](#page-26-5) [\[SWS\\_ANM\\_00062\]](#page-18-1) [\[SWS\\_ANM\\_00070\]](#page-20-6) [\[SWS\\_ANM\\_00083\]](#page-16-3) [\[SWS\\_ANM\\_00084\]](#page-16-4) [\[SWS\\_ANM\\_00086\]](#page-17-0)

[\[SWS\\_ANM\\_01100\]](#page-30-3) Definition of API class ara::nm::NmException [\[SWS\\_ANM\\_01101\]](#page-30-4) Definition of API class ara::nm::NmErrorDomain

**Number Heading**

<span id="page-51-0"></span>**B.1.3 Deleted Specification Items in R23-11**

**Table B.3: Deleted Specification Items in R23-11**

<span id="page-51-1"></span>**B.2 Specification Item History of this document compared to**

**Table B.4: Changed Specification Items in R22-11**

**Table B.5: Deleted Specification Items in R22-11**

52 of 52 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

**Number Heading**

**AUTOSAR R21-11.**

**Number Heading**

**Number Heading**

[SWS\_ANM\_00004] [SWS\_ANM\_00028]

[\[SWS\\_ANM\\_00055\]](#page-27-3) [\[SWS\\_ANM\\_00083\]](#page-16-3) [SWS\_ANM\_00093] [SWS\_ANM\_91000] [SWS\_ANM\_91001]

<span id="page-51-2"></span>**B.2.1 Added Specification Items in R22-11**

<span id="page-51-3"></span>**B.2.2 Changed Specification Items in R22-11**

<span id="page-51-4"></span>**B.2.3 Deleted Specification Items in R22-11**

[SWS\_ANM\_00093] [SWS\_ANM\_91000] [SWS\_ANM\_91001]

none