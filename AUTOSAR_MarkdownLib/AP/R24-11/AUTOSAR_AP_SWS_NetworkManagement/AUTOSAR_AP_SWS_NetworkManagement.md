NetworkManagementPortInterface and

• Reworked ara::com C++ API decriptions based on header files with generated

• Replaced Network Management Service

<span id="page-0-0"></span>**Document Title** Specification of Network

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 898

Management

**Document Change History**

5

1 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

• Added

PortPrototype

API Tables

• Editorial changes

Interface with C++ API

Operational Modes

• Removed chapter 10

• Several quality improvements

• Added clarifications regarding

• Several quality improvements

• Several quality improvements

• Several quality improvments

bool to NetworkStateType

• Changed NetworkState DataType from

• Added Functional Cluster Lifecycle

• Changed Document Status from Final to

• Removed APIs and Services (interaction

• Temporary removed user data access to

• Several quality improvments

• Improved linking to Manifest

• Introduced Service Interface for

• Introduced possibility to group PNCs/Channels/VLANs

• Updated interaction with State

4

Chapter

published

interaction via SM

Management

is done via SM)

applications

• Initial relase

2 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2019-03-29 19-03

2018-10-30 18-10

2018-03-29 18-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other Functional Clusters](#page-10-0) 11

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-14-0) 15

4 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

[7.1 Architectural Overview](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 Network Management Algorithm](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . 17 [7.3 NetworkControl](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.4 Operational Modes](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.4.1 Network Mode](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.4.1.1 Repeat Message State](#page-22-0) . . . . . . . . . . . . . . . . . . 23 [7.4.1.2 Normal Operation State](#page-23-0) . . . . . . . . . . . . . . . . . 24 [7.4.1.3 Ready Sleep State](#page-24-0) . . . . . . . . . . . . . . . . . . . . 25 [7.4.2 Prepare Bus-Sleep Mode](#page-25-0) . . . . . . . . . . . . . . . . . . . . . 26 [7.4.3 Bus-Sleep Mode](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.5 Message Format](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.5.1 Source Node Identifier](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . 28 [7.5.2 Control Bit Vector](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.5.3 User Data](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.6 Nm Transmission](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.6.1 Transmission Scheduling](#page-29-1) . . . . . . . . . . . . . . . . . . . . . 30 [7.7 Nm User Data Handling](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.8 Partial Networking](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.8.1 Partial Network State Machine](#page-30-2) . . . . . . . . . . . . . . . . . . 31 [7.8.2 Rx Handling of NM messages](#page-30-3) . . . . . . . . . . . . . . . . . . 31 [7.8.3 Tx Handling of NM messages](#page-31-0) . . . . . . . . . . . . . . . . . . 32 [7.8.4 NM message Filter Algorithm](#page-31-1) . . . . . . . . . . . . . . . . . . . 32 [7.9 Functional Cluster Lifecycle](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.9.1 Startup](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.9.2 Shutdown](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Further applicable specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Known Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 Provided Interfaces](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.2 Required Interfaces](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.3 Protocol layer dependencies](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[7.10 Reporting](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.10.1 Security Events](#page-33-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.10.2 Log Messages](#page-33-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.10.3 Violation Messages](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.10.4 Production Errors](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . 36

[8 API specification](#page-36-0) 37

[8.1 Header: ara/nm/network\\_handle.h](#page-37-0) . . . . . . . . . . . . . . . . . . . . . 38 [8.1.1 Class: NetworkHandle](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . 38 [8.1.1.1 Public Member Types](#page-37-2) . . . . . . . . . . . . . . . . . . 38

> [8.1.1.1.1 Type Alias: NetworkStateChangeNotifier](#page-37-3) . . . . 38 [8.1.1.1.2 Enumeration: NetworkStateType](#page-38-0) . . . . . . . . . 39

> [8.1.1.2.1 Special Member Functions](#page-38-2) . . . . . . . . . . . . 39 [8.1.1.2.1.1 Copy Constructor](#page-38-3) . . . . . . . . . . . . . 39 [8.1.1.2.1.2 Move Constructor](#page-39-0) . . . . . . . . . . . . . 40 [8.1.1.2.1.3 Copy Assignment Operator](#page-39-1) . . . . . . . . 40 [8.1.1.2.1.4 Move Assignment Operator](#page-40-0) . . . . . . . . 41 [8.1.1.2.1.5 Destructor](#page-40-1) . . . . . . . . . . . . . . . . . 41 [8.1.1.2.2 Constructors](#page-41-0) . . . . . . . . . . . . . . . . . . . . 42 [8.1.1.2.2.1 NetworkHandle](#page-41-1) . . . . . . . . . . . . . . . 42 [8.1.1.2.3 Member Functions](#page-41-2) . . . . . . . . . . . . . . . . . 42 [8.1.1.2.3.1 GetNetworkRequestedState](#page-41-3) . . . . . . . 42 [8.1.1.2.3.2 GetNetworkState](#page-42-0) . . . . . . . . . . . . . . 43

[8.1.1.2 Public Member Functions](#page-38-1) . . . . . . . . . . . . . . . . 39

[8.1.1.2.3.3 RegisterNetworkRequestedState](#page-43-0)

[8.1.1.2.3.4 RegisterNetworkRequestedState](#page-43-1)

[8.1.1.2.3.8 UnregisterNetworkRequestedState](#page-46-0)

[8.2 Header: ara/nm/nm\\_error\\_domain.h](#page-47-1) . . . . . . . . . . . . . . . . . . . . 48 [8.2.1 Non-Member Types](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.2.1.1 Enumeration: NmErrc](#page-47-3) . . . . . . . . . . . . . . . . . . 48 [8.2.2 Non-Member Functions](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . 49 [8.2.2.1 Other](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 49

[8.2.3 Class: NmErrorDomain](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . 50 [8.2.3.1 Public Member Types](#page-49-1) . . . . . . . . . . . . . . . . . . 50

5 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

[8.2.3.2 Public Member Functions](#page-50-1) . . . . . . . . . . . . . . . . 51

[8.1.1.2.3.5 RegisterNetworkStateChangeNotifier](#page-44-0) . . 45 [8.1.1.2.3.6 RegisterNetworkStateChangeNotifier](#page-45-0) . . 46 [8.1.1.2.3.7 SetNetworkRequestedState](#page-45-1) . . . . . . . 46

[8.1.1.2.3.9 UnregisterNetworkStateChangeNotifier](#page-47-0) . 48

[8.2.2.1.1 GetNmDomain](#page-48-2) . . . . . . . . . . . . . . . . . . . 49 [8.2.2.1.2 MakeErrorCode](#page-48-3) . . . . . . . . . . . . . . . . . . 49

[8.2.3.1.1 Type Alias: Errc](#page-49-2) . . . . . . . . . . . . . . . . . . 50 [8.2.3.1.2 Type Alias: Exception](#page-50-0) . . . . . . . . . . . . . . . 51

[ChangeNotifier](#page-43-0) . . . . . . . . . . . . . . . 44

[ChangeNotifier](#page-43-1) . . . . . . . . . . . . . . . 44

[ChangeNotifier](#page-46-0) . . . . . . . . . . . . . . . 47

[8.2.3.2.1 Special Member Functions](#page-50-2) . . . . . . . . . . . . 51 [8.2.3.2.1.1 Default Constructor](#page-50-3) . . . . . . . . . . . . 51 [8.2.3.2.2 Member Functions](#page-51-0) . . . . . . . . . . . . . . . . . 52 [8.2.3.2.2.1 Message](#page-51-1) . . . . . . . . . . . . . . . . . . 52 [8.2.3.2.2.2 Name](#page-51-2) . . . . . . . . . . . . . . . . . . . . 52 [8.2.3.2.2.3 ThrowAsException](#page-52-0) . . . . . . . . . . . . . 53

[8.2.4.1.1 Constructors](#page-53-1) . . . . . . . . . . . . . . . . . . . . 54 [8.2.4.1.1.1 NmException](#page-53-2) . . . . . . . . . . . . . . . . 54

[8.2.4 Class: NmException](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.2.4.1 Public Member Functions](#page-53-0) . . . . . . . . . . . . . . . . 54

[9 Service Interfaces](#page-54-0) 55

[10 Configuration](#page-55-0) 56

[A Mentioned Manifest Elements](#page-56-0) 57

[B Demands and constraints on Base Software \(normative\)](#page-64-0) 65

[C Platform Extension Interfaces \(normative\)](#page-65-0) 66

[D Not implemented requirements](#page-66-0) 67

[E History of Constraints and Specification Items](#page-67-0) 68

[lease R23-11 and R24-11](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [E.1.1 Added Specification Items in R24-11](#page-67-2) . . . . . . . . . . . . . . . 68 [E.1.2 Changed Specification Items in R24-11](#page-67-3) . . . . . . . . . . . . . 68 [E.1.3 Deleted Specification Items in R24-11](#page-68-0) . . . . . . . . . . . . . . 69 [E.1.4 Added Constraints in R24-11](#page-68-1) . . . . . . . . . . . . . . . . . . . 69 [E.1.5 Changed Constraints in R24-11](#page-68-2) . . . . . . . . . . . . . . . . . 69 [E.1.6 Deleted Constraints in R24-11](#page-68-3) . . . . . . . . . . . . . . . . . . 69

[lease R22-11 and R23-11](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [E.2.1 Added Specification Items in R23-11](#page-69-1) . . . . . . . . . . . . . . . 70 [E.2.2 Changed Specification Items in R23-11](#page-70-0) . . . . . . . . . . . . . 71 [E.2.3 Deleted Specification Items in R23-11](#page-70-1) . . . . . . . . . . . . . . 71

[lease R21-11 and R22-11](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [E.3.1 Added Specification Items in R22-11](#page-71-1) . . . . . . . . . . . . . . . 72 [E.3.2 Changed Specification Items in R22-11](#page-71-2) . . . . . . . . . . . . . 72 [E.3.3 Deleted Specification Items in R22-11](#page-71-3) . . . . . . . . . . . . . . 72 [E.3.4 Added Constraints in R22-11](#page-71-4) . . . . . . . . . . . . . . . . . . . 72 [E.3.5 Changed Constraints in R22-11](#page-71-5) . . . . . . . . . . . . . . . . . 72 [E.3.6 Deleted Constraints in R22-11](#page-71-6) . . . . . . . . . . . . . . . . . . 72

[E.1 Constraint and Specification Item Changes between AUTOSAR Re-](#page-67-1)

[E.2 Constraint and Specification Item Changes between AUTOSAR Re-](#page-69-0)

[E.3 Constraint and Specification Item Changes between AUTOSAR Re-](#page-71-0)

6 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

[10.1 Default Values](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [10.2 Semantic Constraints](#page-55-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56

<span id="page-6-0"></span>**1 Introduction and functional overview**

Management for the AUTOSAR Adaptive Platform.

works).

This specification describes the functionality, API and the configuration of the Network

Adaptive Network Management (NM) is intended to work independent of the communication stack used. Its main purpose is to coordinate the transition between normal operation and bus-sleep mode of the underlying networks (physical and partial net-

**Figure 1.1: Architecture overview with example applications**

7 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

API Application Programming Interface

CM Communication Management

MTU Maximum Transmission Unit NM Network Management

PNI Partial Network Information PNL Partial Network Learning UDP User Datagram Protocol

Bus communication Communication on the physical medium

PN communication Communication during partial network operation

NM message.

1.

is up.

work is down.

EM Execution Management IP Internet Protocol

**Abbreviation / Acronym: Description:**

CWU Car Wakeup

PN Partial Network

**Terms: Description:**

Repeat Message Request Bit In-

dication

CBV Control Bit Vector

The glossary below includes acronyms and abbreviations that are only relevant within

NM Node A node that supports network management. Please note that

ing througout the document.

Logical Network A network in which devices can be addressed independent from the actual network technology. NM cluster Set of NM nodes coordinated with the use of the NM algorithm. NM message Refers to the payload transmitted in a packet. It contains the NM

NM packet Refers to an Ethernet Frame containing an IP as well as an UDP

Physical channel A channel enabling communication using physical devices, such as I/O ports and cables.

Internally Requested At least one field NetworkRequestedState associated to that

Exernally Requested A Network Management Message associated to that chan-

<span id="page-7-1"></span>FULL\_COM Communication over the network is possible/allowed, the network

<span id="page-7-2"></span>NO\_COM Communication over the network is impossible/disabled, the net-

8 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

channel/network/PNC/VLAN is set to kFullCom.

Vector and the Source Node Identifier.

network node, node and NM node are used with the same mean-

User Data, Partial Network Information as well as the Control Bit

header in addition to a NM message. Please note that adaptive network management is currently only supported for Ethernet.

Repeat Message Bit set in the Control Bit Vector of a received

nel/network/PNC/VLAN has been received. In case of PNC associated means the bit corresponding to this PNC had the value

this specification. A general list of acronyms and abbreviations is available in [\[1\]](#page-8-3).

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_AP\_SWS\_Core

AUTOSAR\_AP\_RS\_General

<span id="page-8-10"></span>[8] Specification of Manifest

cluster.

<span id="page-8-9"></span>[7] Specification of State Management

<span id="page-8-4"></span>[2] Specification of Adaptive Platform Core

AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-8-3"></span>[1] Glossary

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-8-5"></span>[3] Explanation of Adaptive Platform Software Architecture

AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

<span id="page-8-7"></span>[5] Requirements on AUTOSAR Network Management

<span id="page-8-8"></span>[6] General Requirements specific to Adaptive Platform

AUTOSAR\_FO\_RS\_NetworkManagement

AUTOSAR\_AP\_SWS\_StateManagement

AUTOSAR\_AP\_TPS\_ManifestSpecification

<span id="page-8-2"></span>**3.2 Further applicable specification**

<span id="page-8-6"></span>[4] Specification of the AUTOSAR Network Management Protocol

AUTOSAR provides a core specification [\[2\]](#page-8-4) which is also applicable for this functional cluster. The chapter "General requirements for all Functional Clusters" of [\[2\]](#page-8-4) shall be considered an additional and required specification for implementing this functional

9 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-9-0"></span>**4 Constraints and assumptions**

but the network has been woken up by another node.

State) but only handles incoming requests.

chapter [7.3](#page-17-0) is not available in the manifest.

<span id="page-9-2"></span>**4.2 Applicability to car domains**

The Adaptive Network Management is actually only supporting UdpNM.

The Adaptive Network Management does not allow node detection (Repeat Message

The Adaptive Network Management cannot be configured as the master network co-

The Adaptive Network Management does not support coordinated shutdown using the

The Adaptive Network Management does not support passive mode and passive startup. Passive start-up would mean that a node has started (i.e. goes to Normal mode),

Modeling part for mapping the logical networks to the BitVector positions as defined in

Update and access of User Data was removed as the service interface to Applications has been removed. State Management will control the network request/release and it must be clarified if user data changes/indications shall be done via State Management

10 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

AUTOSAR Adaptive Network Management can be used for all car domains.

<span id="page-9-1"></span>**4.1 Known Limitations**

ordinator.

information in CBV.

or directly by applications.

<span id="page-10-0"></span>**5 Dependencies to other Functional Clusters**

of the overall AUTOSAR Adaptive Platform is provided in [\[3\]](#page-8-5).

daemon-based

*Interface Functional Cluster Purpose*

+ GetNetworkRequestedState() + GetNetworkState()

required by Network Management.

cluster towards other functional clusters.

<span id="page-10-1"></span>**5.1 Provided Interfaces**

rationale.

This chapter defines the dependencies of this functional cluster to other functional clusters. AUTOSAR decided not to standardize interfaces which are exclusively used between functional clusters to allow efficient implementations which might depend e.g., on the used operating system. The goal of this chapter is to provide an informative guideline for the interactions between functional clusters without specifying syntactical details. This ensures compatibility between documents specifying different functional clusters and supports parallel implementation of different functional clusters. Details of internal interfaces are up to the platform provider. Additional internal interfaces, parameters, and return values can be added. A detailed technical architecture documentation

Section [5.1](#page-10-1) ["Provided Interfaces"](#page-10-1) lists the interfaces provided by Network Management to other Functional Clusters. Section [5.2](#page-11-0) ["Required Interfaces"](#page-11-0) lists the interfaces

This section provides an overview of the public interfaces provided by this functional

«aapFunctionalCluster» State Management

«aapAPI,aapPortInterface» NetworkHandle

«use» «aapRequiredPort»

+ RegisterNetworkRequestedStateChangeNotifier() + RegisterNetworkStateChangeNotifier() + SetNetworkRequestedState()

+ UnregisterNetworkRequestedStateChangeNotifier() + UnregisterNetworkStateChangeNotifier()

> «aapFunctionalCluster» Network Management

<span id="page-10-2"></span>**Figure 5.1: Interfaces provided by Network Management to other Functional Clusters**

[Figure](#page-10-2) [5.1](#page-10-2) shows the interfaces provided by Network Management to other functional clusters within the AUTOSAR Adaptive Platform. [Table](#page-0-0) [5.1](#page-0-0) lists the interfaces provided to other functional clusters within the AUTOSAR Adaptive Platform and provides a

[NetworkHandle](#page-37-4) State Management This interface shall be used to retrieve information about

**Table 5.1: Interfaces provided to other Functional Clusters**

11 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

the network status of a NetworkHandle.

This section provides an overview of the public interfaces required by this functional

«aapFunctionalCluster» Network Management

«use» «use»

<span id="page-11-2"></span>**Figure 5.2: Interfaces required by Network Management from other Functional Clusters**

[Figure](#page-11-2) [5.2](#page-11-2) shows the interfaces required by Network Management from other functional clusters within the AUTOSAR Adaptive Platform. [Table](#page-0-0) [5.2](#page-0-0) lists the interfaces required from other functional clusters within the AUTOSAR Adaptive Platform and

Log and Trace Logger Network Management shall use this interface to log

**Table 5.2: Interfaces required from other Functional Clusters**

The Adaptive Network Management is based on the protocol mentioned in PRS Net-

Adaptive Network Management uses functionality of the underlying communication

12 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

stack in order to send or receive NM messages on the physical networks.

«aapAPI,aapNativeInterface» Log and Trace::Logger

«aapFunctionalCluster» Log and Trace

*Functional Cluster Interface Purpose*

<span id="page-11-1"></span>**5.3 Protocol layer dependencies**

workManagementProtocol [\[4\]](#page-8-6).

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapInternal» TCP/IP Stack

Operating System

standardized messages.

<span id="page-11-0"></span>**5.2 Required Interfaces**

provides a rationale.

cluster from other functional clusters.

[\[SWS\\_ANM\\_01107\]](#page-51-4) [\[SWS\\_ANM\\_01109\]](#page-48-4)

[\[SWS\\_ANM\\_01106\]](#page-51-3) [\[SWS\\_ANM\\_01107\]](#page-51-4) [\[SWS\\_ANM\\_01108\]](#page-52-2) [\[SWS\\_ANM\\_01109\]](#page-48-4)

[\[SWS\\_ANM\\_01108\]](#page-52-2) [\[SWS\\_ANM\\_01110\]](#page-48-5)

[\[SWS\\_ANM\\_01103\]](#page-49-4) [\[SWS\\_ANM\\_01104\]](#page-50-5)

[\[SWS\\_ANM\\_01106\]](#page-51-3) [\[SWS\\_ANM\\_01107\]](#page-51-4) [\[SWS\\_ANM\\_01109\]](#page-48-4) [\[SWS\\_ANM\\_01110\]](#page-48-5)

[\[SWS\\_ANM\\_00005\]](#page-21-1) [\[SWS\\_ANM\\_00006\]](#page-22-1) [\[SWS\\_ANM\\_00007\]](#page-22-2) [\[SWS\\_ANM\\_00008\]](#page-22-3) [\[SWS\\_ANM\\_00009\]](#page-22-4) [\[SWS\\_ANM\\_00012\]](#page-22-5) [\[SWS\\_ANM\\_00013\]](#page-23-1) [\[SWS\\_ANM\\_00016\]](#page-24-1) [\[SWS\\_ANM\\_00017\]](#page-24-2) [\[SWS\\_ANM\\_00021\]](#page-24-3) [\[SWS\\_ANM\\_00044\]](#page-29-2) [\[SWS\\_ANM\\_00046\]](#page-29-3) [\[SWS\\_ANM\\_00047\]](#page-29-4) [\[SWS\\_ANM\\_00062\]](#page-20-1) [\[SWS\\_ANM\\_00070\]](#page-23-2) [\[SWS\\_ANM\\_00092\]](#page-23-3)

[\[SWS\\_ANM\\_00011\]](#page-22-6) [\[SWS\\_ANM\\_00014\]](#page-23-4) [\[SWS\\_ANM\\_00015\]](#page-23-5) [\[SWS\\_ANM\\_00016\]](#page-24-1) [\[SWS\\_ANM\\_00018\]](#page-24-4) [\[SWS\\_ANM\\_00019\]](#page-24-5) [\[SWS\\_ANM\\_00020\]](#page-24-6) [\[SWS\\_ANM\\_00022\]](#page-25-1) [\[SWS\\_ANM\\_00023\]](#page-25-2) [\[SWS\\_ANM\\_00025\]](#page-25-3) [\[SWS\\_ANM\\_00066\]](#page-17-1) [\[SWS\\_ANM\\_00086\]](#page-18-0) [\[SWS\\_ANM\\_00087\]](#page-18-1) [\[SWS\\_ANM\\_00088\]](#page-19-0)

[\[SWS\\_ANM\\_01110\]](#page-48-5)

[\[SWS\\_ANM\\_01110\]](#page-48-5)

[\[SWS\\_ANM\\_01111\]](#page-47-4)

[\[SWS\\_ANM\\_01111\]](#page-47-4)

[\[SWS\\_ANM\\_01111\]](#page-47-4)

[\[SWS\\_ANM\\_00090\]](#page-33-6)

[\[SWS\\_ANM\\_01009\]](#page-45-2)

[\[SWS\\_ANM\\_00024\]](#page-25-4)

<span id="page-12-0"></span>**6 Requirements Tracing**

that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

<span id="page-12-7"></span>**[RS\_AP\_00125]** Enumerator and constant names [\[SWS\\_ANM\\_01111\]](#page-47-4)

<span id="page-12-15"></span>**[RS\_AP\_00140]** Usage of "final specifier" [\[SWS\\_ANM\\_01101\]](#page-49-3)

<span id="page-12-9"></span>**[RS\_AP\_00149]** Error handling for non-initialized

<span id="page-12-4"></span>**[RS\_Nm\_00043]** Nm shall not prohibit bus traffic with

mode.

<span id="page-12-1"></span>**[RS\_Nm\_00047]** Nm shall provide a service to request

<span id="page-12-3"></span>**[RS\_Nm\_00048]** Nm shall put the communication

to cancel this request.

no bus communication

<span id="page-12-2"></span>**[RS\_Nm\_00044]** The Nm shall be applicable to

<span id="page-12-5"></span>**[RS\_Nm\_00045]** Nm shall provide services to

Functional Cluster

Nm not being initialized

different types of communication systems which are in the scope of AUTOSAR and support a bus sleep

coordinate shutdown of Nm-clusters independently of each other

to keep the bus awake and a service

controller into sleep mode if there is

5

13 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

The following tables reference the requirements specified in RS Adaptive Network Management [\[5\]](#page-8-7) and the AUTOSAR RS General [\[6\]](#page-8-8), and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

<span id="page-12-10"></span>**[RS\_AP\_00119]** Return values / application errors [\[SWS\\_ANM\\_01105\]](#page-50-4) [\[SWS\\_ANM\\_01106\]](#page-51-3)

<span id="page-12-11"></span>**[RS\_AP\_00120]** Method and Function names [\[SWS\\_ANM\\_01102\]](#page-53-3) [\[SWS\\_ANM\\_01105\]](#page-50-4)

<span id="page-12-13"></span>**[RS\_AP\_00121]** Parameter names [\[SWS\\_ANM\\_01102\]](#page-53-3) [\[SWS\\_ANM\\_01107\]](#page-51-4)

<span id="page-12-6"></span>**[RS\_AP\_00122]** Type names [\[SWS\\_ANM\\_01100\]](#page-52-3) [\[SWS\\_ANM\\_01101\]](#page-49-3)

<span id="page-12-8"></span>**[RS\_AP\_00127]** Usage of ara::core types [\[SWS\\_ANM\\_01100\]](#page-52-3) [\[SWS\\_ANM\\_01101\]](#page-49-3)

<span id="page-12-14"></span>**[RS\_AP\_00135]** Avoidance of shared ownership [\[SWS\\_ANM\\_01102\]](#page-53-3) [\[SWS\\_ANM\\_01110\]](#page-48-5)

<span id="page-12-12"></span>**[RS\_AP\_00159]** usage of "noexcept" specifier [\[SWS\\_ANM\\_01102\]](#page-53-3) [\[SWS\\_ANM\\_01105\]](#page-50-4)

[\[SWS\\_ANM\\_00063\]](#page-17-2) [\[SWS\\_ANM\\_00083\]](#page-18-2) [\[SWS\\_ANM\\_01000\]](#page-37-5) [\[SWS\\_ANM\\_01001\]](#page-41-4) [\[SWS\\_ANM\\_01002\]](#page-40-2) [\[SWS\\_ANM\\_01003\]](#page-39-2) [\[SWS\\_ANM\\_01004\]](#page-40-3) [\[SWS\\_ANM\\_01005\]](#page-38-4) [\[SWS\\_ANM\\_01006\]](#page-39-3) [\[SWS\\_ANM\\_01007\]](#page-42-1)

[\[SWS\\_ANM\\_01007\]](#page-42-1) [\[SWS\\_ANM\\_01008\]](#page-41-5) [\[SWS\\_ANM\\_01010\]](#page-44-1) [\[SWS\\_ANM\\_01011\]](#page-47-5) [\[SWS\\_ANM\\_01012\]](#page-43-2) [\[SWS\\_ANM\\_01013\]](#page-46-1) [\[SWS\\_ANM\\_01014\]](#page-43-3) [\[SWS\\_ANM\\_01015\]](#page-45-3) [\[SWS\\_ANM\\_01020\]](#page-37-6) [\[SWS\\_ANM\\_01358\]](#page-38-5)

[\[SWS\\_ANM\\_00053\]](#page-30-4) [\[SWS\\_ANM\\_00056\]](#page-30-5)

[\[SWS\\_ANM\\_00007\]](#page-22-2) [\[SWS\\_ANM\\_00013\]](#page-23-1) [\[SWS\\_ANM\\_00029\]](#page-26-1) [\[SWS\\_ANM\\_00033\]](#page-27-3) [\[SWS\\_ANM\\_00035\]](#page-27-4) [\[SWS\\_ANM\\_00040\]](#page-28-1) [\[SWS\\_ANM\\_00044\]](#page-29-2) [\[SWS\\_ANM\\_00047\]](#page-29-4) [\[SWS\\_ANM\\_00051\]](#page-30-6) [\[SWS\\_ANM\\_00052\]](#page-30-7) [\[SWS\\_ANM\\_00054\]](#page-31-2) [\[SWS\\_ANM\\_00081\]](#page-32-0) [\[SWS\\_ANM\\_00084\]](#page-18-3) [\[SWS\\_ANM\\_00085\]](#page-18-4) [\[SWS\\_ANM\\_00089\]](#page-32-1) [\[SWS\\_ANM\\_00095\]](#page-28-2)

[\[SWS\\_ANM\\_00037\]](#page-27-5) [\[SWS\\_ANM\\_00038\]](#page-27-6) [\[SWS\\_ANM\\_00071\]](#page-28-3) [\[SWS\\_ANM\\_00091\]](#page-28-4)

[\[SWS\\_ANM\\_00033\]](#page-27-3) [\[SWS\\_ANM\\_00034\]](#page-27-7)

[\[SWS\\_ANM\\_00051\]](#page-30-6) [\[SWS\\_ANM\\_00052\]](#page-30-7) [\[SWS\\_ANM\\_00054\]](#page-31-2) [\[SWS\\_ANM\\_00055\]](#page-31-3)

[\[SWS\\_ANM\\_00067\]](#page-17-3) [\[SWS\\_ANM\\_00081\]](#page-32-0)

[\[SWS\\_ANM\\_00051\]](#page-30-6) [\[SWS\\_ANM\\_00052\]](#page-30-7) [\[SWS\\_ANM\\_00053\]](#page-30-4) [\[SWS\\_ANM\\_00054\]](#page-31-2) [\[SWS\\_ANM\\_00055\]](#page-31-3) [\[SWS\\_ANM\\_00056\]](#page-30-5)

[\[SWS\\_ANM\\_01008\]](#page-41-5)

[\[SWS\\_ANM\\_00024\]](#page-25-4)

[\[SWS\\_ANM\\_00034\]](#page-27-7)

[\[SWS\\_ANM\\_01009\]](#page-45-2)

[\[SWS\\_ANM\\_00067\]](#page-17-3)

[\[SWS\\_ANM\\_00094\]](#page-29-5)

4

**Requirement Description Satisfied by**

<span id="page-13-0"></span>**[RS\_Nm\_00050]** The Nm shall provide the current state of Nm

<span id="page-13-11"></span>**[RS\_Nm\_00051]** Nm shall inform application when Nm

<span id="page-13-4"></span>**[RS\_Nm\_00054]** There shall be a deterministic time

<span id="page-13-10"></span>**[RS\_Nm\_00149]** The timing of Nm shall be

<span id="page-13-3"></span>**[RS\_Nm\_00150]** Specific features of the Network

<span id="page-13-7"></span>**[RS\_Nm\_00151]** The Network Management algorithm

<span id="page-13-5"></span>**[RS\_Nm\_02505]** The Nm shall optionally set the local

<span id="page-13-12"></span>**[RS\_Nm\_02513]** Nm shall provide functionality which

<span id="page-13-2"></span>**[RS\_Nm\_02527]** Nm shall implement a filter algorithm

<span id="page-13-8"></span>**[RS\_Nm\_02528]** Nm shall provide a service which

<span id="page-13-9"></span>**[RS\_Nm\_02546]** UdpNm shall support Partial

<span id="page-13-1"></span>**[RS\_Nm\_02519]** The Nm Control Bit Vector shall

sleep mode.

Information) bit.

Nm messages.

<span id="page-13-6"></span>**[RS\_Nm\_02508]** Every node shall have a node

state changes occur.

bus is switched off.

configurable.

from the point where all nodes agree to go to bus sleep to the point where

Management shall be configurable

shall allow any node to integrate into an already running Nm cluster

node identifier to the Nm-message

identifier associated with it that is unique in the Nm-cluster.

enables upper layers to control the

dropping all Nm messages that are

allows for instantaneous sending of

**Table 6.1: Requirements Tracing**

14 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

contain a PNI (Partial Network

not relevant for the ECU

Networking on Ethernet

<span id="page-14-0"></span>**7 Functional specification**

2. Support for partial networking

<span id="page-14-1"></span>**7.1 Architectural Overview**

works and physical networks.

To do so, the following functionalities are provided:

Figure [7.1](#page-15-0) gives an overview of the Adaptive NM service.

networks.

The Adaptive Network Management offers services that allows to request and query the network states for logical network handles that can be mapped to physical or partial

The following figure shows an overview on the interaction between [\[7\]](#page-8-9) and Network Management as well as an example mapping between logical networks, partial net-

15 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

1. Interfaces for requesting and releasing logical network handles

<span id="page-15-0"></span>**Figure 7.1: Overview Of Network Management**

16 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-16-0"></span>**7.2 Network Management Algorithm**

system.

to the sleep mode.

awake by transmitting NM packets.

in [\[4\]](#page-8-6) can be summarized by the following key-behavior:

communication; otherwise it does not transmit NM messages.

The AUTOSAR Adaptive NM is based on decentralized direct network management strategy, which means that every network node performs activities self-sufficient depending only on the NM packets received and/or transmitted within the communication

The AUTOSAR Adaptive NM algorithm is based on periodic NM packets, which are received by all nodes in the cluster via multicast. Reception of NM packets indicates that sending nodes want to keep the NM-cluster awake. If any node is ready to go to sleep mode, it stops sending NM packets, but as long as NM packets from other nodes are received, it postpones transition to sleep mode. Finally, if a dedicated timer elapses because no NM packets are received anymore, every node initiates transition

If any node in the NM-cluster requires bus-communication, it can keep the NM-cluster

The main concept of the AUTOSAR Adaptive NM coordination algorithm as described

Every network node transmits periodic NM messages as long as it requires bus-

17 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

Logical network handles are a mapped to one or more partial or physical networks, while a partial network itself can be mapped to one or multiple physical networks. By using the logical network handle all assigned partial networks, VLANs and underlying

With the introduction of the State Management functional cluster, Network Management no longer receives logical network requests from applications, instead they are controlled by the State Management. State Management can split the one or more applications in multiple functions that might require network communication. Applications (or part of) would then request different functions to be activated/deactivated from State Management and then State Management would in turn, depending on configuration, request/release different logical networks. NM checks then the requested state over all logical networks handles and will activate or deactivate the

dEach port offered by NM shall enable control of one logical [NmNetworkHandle](#page-58-0) which

Note: In the Manifest the untagged VLAN represents the physical ethernet channel.

dEach logical [NmNetworkHandle](#page-58-0) shall be mapped to partial networks(via [PncMap](#page-60-0)[pingIdent](#page-60-0)) and/or VLANs (via [EthernetCommunicationConnector](#page-56-1)). Configurations where a logical [NmNetworkHandle](#page-58-0) maps the same VLAN directly and via partial

dIf partial networking is used a mapping between partial network(s) and [Ethernet-](#page-56-1)

18 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-17-0"></span>**7.3 NetworkControl**

according physical networks.

*Upstream requirements:* [RS\\_Nm\\_00050](#page-13-0)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-12-1)

network(s) shall not be possible.c

in turn can be mapped to partial networks or VLANs.c

*Upstream requirements:* [RS\\_Nm\\_02519,](#page-13-1) [RS\\_Nm\\_02527](#page-13-2)

[CommunicationConnector](#page-56-1) shall be configured in [PncMapping](#page-59-0).c

Note: One Partial Network can be mapped to several VLAN(s)

<span id="page-17-2"></span>**[SWS\_ANM\_00063]**

<span id="page-17-1"></span>**[SWS\_ANM\_00066]**

<span id="page-17-3"></span>**[SWS\_ANM\_00067]**

physical channel(s) are controlled together.

<span id="page-18-2"></span>**[SWS\_ANM\_00083]**

<span id="page-18-3"></span>**[SWS\_ANM\_00084]**

<span id="page-18-4"></span>**[SWS\_ANM\_00085]**

<span id="page-18-0"></span>**[SWS\_ANM\_00086]**

plied.

*Upstream requirements:* [RS\\_Nm\\_00050](#page-13-0)

*Upstream requirements:* [RS\\_Nm\\_00150](#page-13-3)

*Upstream requirements:* [RS\\_Nm\\_00150](#page-13-3)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-12-1)

in the context of the passed [executor](#page-45-6).c

*Upstream requirements:* [RS\\_Nm\\_00047](#page-12-1)

<span id="page-18-1"></span>**[SWS\_ANM\_00087] Handling of external wake-up**

dThe return value of the [ara::nm::NetworkHandle::GetNetworkState](#page-42-2) shall be [kFullCom](#page-38-6), if all PNCs, VLANs and/or physical channels associated to this instance of

Note: The consequence of [\[SWS\\_ANM\\_00083\]](#page-18-2) is, that a lowest wins strategy is ap-

dIf [ara::nm::NetworkHandle::SetNetworkRequestedState](#page-45-4) is called with [kFullCom](#page-38-6), the Network Management shall consider each PNC, VLAN and/or physical channel associated with the instance of [NmNetworkHandle](#page-58-0) as internally requested.c

Note: The consequence of [\[SWS\\_ANM\\_00084\]](#page-18-3) is, that a highest wins strategy is applied, that means that if in any instance of [NmNetworkHandle](#page-58-0) the network requested state is set to [FULL\\_COM](#page-7-1) (via [ara::nm::NetworkHandle::SetNet](#page-45-4)[workRequestedState](#page-45-4) is called with [kFullCom](#page-38-6)), the target state of the associated PNC/VLAN/channel(s) is Network Mode, substate Normal Operation State.

dNetwork Management shall bring (or keep) all networks/physical channels to [FULL\\_-](#page-7-1)

dA PNC shall be considered in [FULL\\_COM](#page-7-1), if all physical channels, to which it is mapped, are in [FULL\\_COM](#page-7-1) and the PNC is internally or externally requested. This includes a call of the registered change notification via [ara::nm::NetworkHandle::](#page-44-2) [RegisterNetworkStateChangeNotifier](#page-44-2) or via [ara::nm::NetworkHandle::](#page-45-5) [RegisterNetworkStateChangeNotifier](#page-45-5) using an execution context executor. If the notification is registerd via [ara::nm::NetworkHandle::RegisterNetwork-](#page-45-5)[StateChangeNotifier](#page-45-5) using an execution context executor, the call shall be done

dUpon detection of of an external wake-up, [FULL\\_COM](#page-7-1) shall be the target state for the corresponding channel(s). If Network Management is configured for that channel,

19 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

[COM](#page-7-1) that are either internally requested or externally requested.c

[NmNetworkHandle](#page-58-0) are in [FULL\\_COM](#page-7-1). Otherwise the value shall be [kNoCom](#page-38-7).c

the target state shall be Network Mode, with the default initial sub state Repeat

Note: Its up to the Platfrom Implementation how an external wakeup event is detected.

dThe default target state after start up for channels for which no external wake-up has

20 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-19-0"></span>**[SWS\_ANM\_00088] Default target state after start-up**

*Upstream requirements:* [RS\\_Nm\\_00047](#page-12-1)

been detected shall be [NO\\_COM](#page-7-2).c

Message.c

<span id="page-20-0"></span>**7.4 Operational Modes**

*Upstream requirements:* [RS\\_Nm\\_00044](#page-12-2)

• Network Mode, see [7.4.1](#page-21-0)

• Bus-Sleep Mode, see [7.4.3](#page-26-0)

below for every physical channel separately.c

• Prepare Bus-Sleep Mode, see [7.4.2](#page-25-0)

<span id="page-20-1"></span>**[SWS\_ANM\_00062]**

This chapter describes the operational modes of the AUTOSAR Adaptive NM.

dNM shall realize the behavior of the state machine mentioned in the figure described

Note: The state machine in Figure [7.2](#page-21-2) is applied to physical channels. In case of partial

When the NM is in Network mode it implies that the network is requested or active.

When the NM is in Prepare Bus-Sleep or Bus-Sleep Mode, It implies that the network

The following figure shows the state diagram. Mode change related transitions are

21 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

is released or inactive. And the logical network information bit will be set to 0.

networking, the Nm module should additionally take care of relevant PNs.

The Network Management contains three operational modes:

These modes will not be visible to the Adaptive Application as it is.

denoted in green and error handling related transmissions in red.

And the logical network information bit will be set to 1.

Prepare Bus Sleep Mode

Repeat Meassage Request Bit Indication; Start Repeat Message timer;

NM-Timeout timer expired; Start Wait Bus-Sleep timer;

Network Mode

Wait Bus Sleep timer expired

Network Mode

Start NM-Timeout timer: Start Repeat Message timer

Network requested; NM Message Received

RepeatMessageState

Repeat Message timer expired

Nomral Operation State Ready Sleep State

Network released

Network requested

Network released

Network requested

<span id="page-21-2"></span>NM-Timeout timer expired; State NM-Timeout timer

**Figure 7.2: State Chart Diagram**

22 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

Bus Sleep Mode

Network requested; NM Message Received (project specific: if wake up is supported)

> NM message sent; Start NM-Timeout timer;

Repeat Message Request Bit Indication; Start Repeat Message timer

dThe Network Mode shall consist of three internal states:

For more information check the following chapters:

• Repeat Message State, see [7.4.1.1](#page-22-0)

• Normal Operation State, see [7.4.1.2](#page-23-0)

NM-Timeout timer expired; Start NM-Timeout timer

PowerOff

<span id="page-21-0"></span>**7.4.1 Network Mode**

<span id="page-21-1"></span>**[SWS\_ANM\_00005]**

*Upstream requirements:* [RS\\_Nm\\_00044](#page-12-2)

• Repeat Message State

• Normal Operation State

• Ready Sleep State

c

NM message received; Start NM-Timeout timer;

• Ready Sleep State, see [7.4.1.3](#page-24-0)

*Upstream requirements:* [RS\\_Nm\\_00044](#page-12-2)

dWhen the Network Mode is entered from Bus-Sleep Mode or Prepare Bus-Sleep

dWhen the Network Mode is entered, the NM-Timeout Timer shall be started with the

dUpon successful reception of a NM message in Network Mode, the NM-Timeout Timer

dUpon successful transmission of a NM message in Network Mode, the NM-Timeout

The Repeat Message State ensures, that any transition from Bus-Sleep or Prepare Bus-Sleep to the Network Mode becomes visible for the other nodes on the network.

dWhen the Repeat Message State of Network Mode is entered from Bus-Sleep Mode, Prepare-Bus-Sleep Mode or from within Network Mode (Normal Operation State or

dWhen the NM-Timeout Timer expires in the Repeat Message State, the NM-Timeout

23 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

Additionally, it ensures that any node stays active for a minimum amount of time.

Ready Sleep State) transmission of NM messages shall be (re-) started.c

Mode, by default, the Repeat Message State shall be entered.c

*Upstream requirements:* [RS\\_Nm\\_00044,](#page-12-2) [RS\\_Nm\\_00150](#page-13-3)

shall be restarted with the value [nmNetworkTimeout](#page-62-0).c

Timer shall be restarted with the value [nmNetworkTimeout](#page-62-0).c

<span id="page-22-1"></span>**[SWS\_ANM\_00006]**

<span id="page-22-2"></span>**[SWS\_ANM\_00007]**

<span id="page-22-3"></span>**[SWS\_ANM\_00008]**

<span id="page-22-4"></span>**[SWS\_ANM\_00009]**

<span id="page-22-6"></span>**[SWS\_ANM\_00011]**

<span id="page-22-5"></span>**[SWS\_ANM\_00012]**

Timer shall be restarted.c

value [nmNetworkTimeout](#page-62-0).c

*Upstream requirements:* [RS\\_Nm\\_00044](#page-12-2)

*Upstream requirements:* [RS\\_Nm\\_00044](#page-12-2)

<span id="page-22-0"></span>**7.4.1.1 Repeat Message State**

*Upstream requirements:* [RS\\_Nm\\_00047](#page-12-1)

*Upstream requirements:* [RS\\_Nm\\_00044](#page-12-2)

<span id="page-23-1"></span>**[SWS\_ANM\_00013]**

<span id="page-23-4"></span>**[SWS\_ANM\_00014]**

<span id="page-23-5"></span>**[SWS\_ANM\_00015]**

<span id="page-23-2"></span>**[SWS\_ANM\_00070]**

ately.c

)entered.c

*Upstream requirements:* [RS\\_Nm\\_00047](#page-12-1)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-12-1)

*Upstream requirements:* [RS\\_Nm\\_00044](#page-12-2)

*Upstream requirements:* [RS\\_Nm\\_00044](#page-12-2)

<span id="page-23-0"></span>**7.4.1.2 Normal Operation State**

long as the network functionality is required.

network has been released.c

the network has been requested.c

shall be left.c

*Upstream requirements:* [RS\\_Nm\\_00044,](#page-12-2) [RS\\_Nm\\_00150](#page-13-3)

dThe NM shall stay in the Repeat Message State for a configurable amount of time determined by the [nmRepeatMessageTime](#page-62-1); after that time the Repeat Message State

dWhen Repeat Message State is left, the Normal Operation State shall be entered, if

dWhen Repeat Message State is left, the Ready Sleep State shall be entered, if the

dThe Repeat Message State of Network Mode is entered from Bus-Sleep Mode or Prepare-Bus-Sleep Mode by default, when a network (channel/PNC/VLAN) is requested by calling [ara::nm::NetworkHandle::SetNetworkRequestedState](#page-45-4) with the value [kFullCom](#page-38-6) and the NM module shall transmit a NM message immedi-

dIf in Ready Sleep State, Normal Operation State or Repeat Message State and [nmPn-](#page-63-0)[HandleMultipleNetworkRequests](#page-63-0) is set to true and the requested state of the channel/VLAN or an associated PNC changes, Repeat Message State shall be (re-

The Normal Operation State ensures that any node can keep the NM-cluster awake as

24 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-23-3"></span>**[SWS\_ANM\_00092] nmPnHandleMultipleNetworkRequests**

<span id="page-24-1"></span>**[SWS\_ANM\_00016]**

<span id="page-24-2"></span>**[SWS\_ANM\_00017]**

<span id="page-24-4"></span>**[SWS\_ANM\_00018]**

<span id="page-24-5"></span>**[SWS\_ANM\_00019]**

Timer shall be restarted.c

*Upstream requirements:* [RS\\_Nm\\_00047,](#page-12-1) [RS\\_Nm\\_00044](#page-12-2)

of NM messages shall be started immediately.c

*Upstream requirements:* [RS\\_Nm\\_00044](#page-12-2)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-12-1)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-12-1)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-12-1)

*Upstream requirements:* [RS\\_Nm\\_00044](#page-12-2)

<span id="page-24-0"></span>**7.4.1.3 Ready Sleep State**

<span id="page-24-6"></span>**[SWS\_ANM\_00020]**

<span id="page-24-3"></span>**[SWS\_ANM\_00021]**

awake.

the Repeat Message State shall be entered.c

dWhen the Normal Operation State is entered from Ready Sleep State, transmission

dWhen the NM-Timeout Timer expires in the Normal Operation State, the NM-Timeout

dWhen the network is released and the current state is Normal Operation State, the Normal Operation State shall be left and the Ready Sleep state shall be entered.c

dIf Repeat Message Request Bit (set in the CBV of the received NM message) is received in the Normal Operation State, the Normal Operation State shall be left and

The Ready Sleep State ensures that any node in the NM-cluster waits with the transition to the Prepare Bus-Sleep Mode as long as any other node keeps the NM-cluster

dWhen the Ready Sleep State is entered from Repeat Message State or Normal Op-

dWhen the NM-Timeout Timer expires in the Ready Sleep State, the Ready Sleep

25 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

eration State, transmission of NM messages shall be stopped.c

State shall be left and the Prepare Bus-Sleep Mode shall be entered.c

<span id="page-25-1"></span>**[SWS\_ANM\_00022]**

<span id="page-25-2"></span>**[SWS\_ANM\_00023]**

implementation-specific.

<span id="page-25-4"></span>**[SWS\_ANM\_00024]**

<span id="page-25-3"></span>**[SWS\_ANM\_00025]**

entered.c

*Upstream requirements:* [RS\\_Nm\\_00047](#page-12-1)

*Upstream requirements:* [RS\\_Nm\\_00047](#page-12-1)

Message State shall be entered.c

<span id="page-25-0"></span>**7.4.2 Prepare Bus-Sleep Mode**

dWhen the network is requested (by calling [ara::nm::NetworkHandle::SetNet](#page-45-4)[workRequestedState](#page-45-4) with [kFullCom](#page-38-6)) and the current state is the Ready Sleep State, the Ready Sleep State shall be left and the Normal Operation State shall be

dIf Repeat Message Request Bit (set in the CBV of the received NM message) is received in the Ready Sleep State, the Ready Sleep State shall be left and the Repeat

**Note:** Handling of multiple transition conditions which might arise at the same time (e.g. NM-Timeout timer expires vs. network is requested) is considered to be

The purpose of the Prepare Bus Sleep state is to ensure that all nodes have time to stop their network activity before the Bus Sleep state is entered. Bus activity is calmed down (i.e. queued messages are transmitted in order to empty all TX-buffers) and

dThe NM shall stay in the Prepare Bus-Sleep Mode for an amount of time determined by the [nmWaitBusSleepTime](#page-63-1); after that time, the Prepare Bus-Sleep Mode shall be

dUpon successful reception of a NM message in the Prepare Bus-Sleep Mode, the Prepare Bus-Sleep Mode shall be left and the Network Mode shall be entered; by

Rationale: Other nodes in the cluster are still in Prepare Bus-Sleep Mode; in the exceptional situation described above, transition into the Bus-Sleep Mode shall be avoided

26 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

finally there is no activity on the bus in the Prepare Bus-Sleep Mode.

*Upstream requirements:* [RS\\_Nm\\_00048,](#page-12-3) [RS\\_Nm\\_00054](#page-13-4)

left and the Bus-Sleep Mode shall be entered.c

default, the Repeat Message State is entered.c

and bus-communication shall be restored as fast as possible.

*Upstream requirements:* [RS\\_Nm\\_00047](#page-12-1)

The purpose of the Bus-Sleep state is to reduce power consumption in the node, when no messages are to be exchanged. Transmission and reception capabilities can be

If a configurable amount of time determined by [nmNetworkTimeout](#page-62-0) + [nmWaitBus-](#page-63-1)[SleepTime](#page-63-1) is identically configured for all nodes in the network management cluster, all nodes in the network management cluster that are coordinated with use of the AUTOSAR NM algorithm perform the transition into the Bus-Sleep Mode at approxi-

dIn Bus-Sleep Mode the return value of the corresponding [ara::nm::NetworkHan-](#page-42-2)

Note: Reception of a message during bus sleep (if receiving capability is not switched off) is not explicitly handled in this specification as for example wake-up is considered

Note: In Bus-Sleep Mode, it is assumed that all nodes in a cluster are in this state. Typically, all nodes request the communication approximately at the same time by a

27 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

[dle::GetNetworkState](#page-42-2) are [kNoCom](#page-38-7) (see also [\[SWS\\_ANM\\_00083\]](#page-18-2)).c

<span id="page-26-0"></span>**7.4.3 Bus-Sleep Mode**

mately the same time.

<span id="page-26-1"></span>**[SWS\_ANM\_00029]**

project specific.

switched off if supported by hardware.

*Upstream requirements:* [RS\\_Nm\\_00150](#page-13-3)

common trigger, for instance a wake-up line.

<span id="page-27-0"></span>**7.5 Message Format**

Message Layout is shown in [\[4\]](#page-8-6).

<span id="page-27-1"></span>**7.5.1 Source Node Identifier**

*Upstream requirements:* [RS\\_Nm\\_00150,](#page-13-3) [RS\\_Nm\\_02505](#page-13-5)

*Upstream requirements:* [RS\\_Nm\\_02508,](#page-13-6) [RS\\_Nm\\_02505](#page-13-5)

The format (bit-layout) and definition of the CBV is described in [\[4\]](#page-8-6).

<span id="page-27-3"></span>**[SWS\_ANM\_00033]**

[PRS\_Nm\_00074]).c

<span id="page-27-7"></span>**[SWS\_ANM\_00034]**

<span id="page-27-2"></span>**7.5.2 Control Bit Vector**

*Upstream requirements:* [RS\\_Nm\\_00150](#page-13-3)

*Upstream requirements:* [RS\\_Nm\\_00151](#page-13-7)

*Upstream requirements:* [RS\\_Nm\\_00151](#page-13-7)

<span id="page-27-4"></span>**[SWS\_ANM\_00035]**

[PRS\_Nm\_00075]).c

<span id="page-27-5"></span>**[SWS\_ANM\_00037]**

<span id="page-27-6"></span>**[SWS\_ANM\_00038]**

sage.c

Note: As mentioned in [\[4\]](#page-8-6), the length of an NM packet shall not exceed the MTU

dThe location of the source node identifier shall be taken from [nmNidPosition](#page-62-2). If [nmNidPosition](#page-62-2) is not set, NID shall not be contained in the Nm messages (see

dThe source node identifier shall be set with configurable Node-Id value [nmNodeId](#page-59-1) unless the location of the source node identifier is set to Off (see [PRS\_Nm\_00013]).c

dThe location of the Control Bit Vector shall be configurable using [nmCbvPosition](#page-62-3). If [nmCbvPosition](#page-62-3) is not set, CBV shall not be contained in the Nm messages (see

dRepeat Message Request Bit shall always be set to 0 in the transmitted NM mes-

28 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

dActive Wakeup Bit shall always be set to 0 in the transmitted NM message.c

(Maximum Transmission Unit) of the underlying physical transport layer.

<span id="page-28-3"></span>**[SWS\_ANM\_00071]**

<span id="page-28-4"></span>**[SWS\_ANM\_00091]**

<span id="page-28-0"></span>**7.5.3 User Data**

<span id="page-28-1"></span>**[SWS\_ANM\_00040]**

<span id="page-28-2"></span>**[SWS\_ANM\_00095]**

message.c

sage.c

message.c

00158]).c

*Upstream requirements:* [RS\\_Nm\\_00151](#page-13-7)

*Upstream requirements:* [RS\\_Nm\\_00151](#page-13-7)

*Upstream requirements:* [RS\\_Nm\\_00150](#page-13-3)

defined by [nmUserDataLength](#page-62-4).

*Upstream requirements:* [RS\\_Nm\\_00150](#page-13-3)

dNM Coordinator Sleep Ready Bit shall always be set to 0 in the transmitted NM mes-

dPartial Network Learning Bit (PNL) shall always be set to 0 in the transmitted NM

dIf NM user data is configured (i.e. [nmUserDataLength](#page-62-4) is existing with a value greater than 0) it shall be always included in the NM message (see [PRS\_Nm\_-

Note: the range (in bytes) that contains the user data in the received NM message is

Note: UserData does not include the PNI in case the Partial Networking is active.

dIf [nmUserDataLength](#page-62-4) is existing with a value greater than 0 and no data is provided by the application then the Nm shall set the user data to 0 before sending the NM

29 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

Received and Transmitted UserData does not overlap with the PNI.

Note: Currently there is no standardized API to get/set user data.

<span id="page-29-0"></span>**7.6 Nm Transmission**

"Normal Operation State".

<span id="page-29-2"></span>**[SWS\_ANM\_00044]**

<span id="page-29-3"></span>**[SWS\_ANM\_00046]**

<span id="page-29-4"></span>**[SWS\_ANM\_00047]**

State.c

c

<span id="page-29-1"></span>**7.6.1 Transmission Scheduling**

*Upstream requirements:* [RS\\_Nm\\_00044](#page-12-2)

*Upstream requirements:* [RS\\_Nm\\_02528](#page-13-8)

cording to PRS\_Nm\_00334 using:

*Upstream requirements:* [RS\\_Nm\\_00044,](#page-12-2) [RS\\_Nm\\_00150](#page-13-3)

expires, a NM message transmission shall be initiated.c

*Upstream requirements:* [RS\\_Nm\\_00044,](#page-12-2) [RS\\_Nm\\_00150](#page-13-3)

<span id="page-29-5"></span>**[SWS\_ANM\_00094] Immediate Nm Transmissions**

Note: The periodic transmission mode is used in the "Repeat Message State" and

dIf the Repeat Message State is entered ([\[SWS\\_ANM\\_00070\]](#page-23-2)), the transmission of NM message shall be delayed by [nmMsgCycleOffset](#page-63-2) after entering the Repeat Message

dIf transmission of NM messages has been started and the NM Message Cycle Timer

dIf the NM Message Cycle Timer expires it shall be restarted with [nmMsgCycleTime](#page-62-5).c

dUpon an active network request (by calling [ara::nm::NetworkHandle::SetNet](#page-45-4)[workRequestedState](#page-45-4) with [kFullCom](#page-38-6)) immediate Nm messages shall be sent ac-

30 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

• [nmImmediateNmCycleTime](#page-62-6) as NmImmediateNmCycleTime and

• [nmImmediateNmTransmissions](#page-62-7) as NmImmediateNmTransmissions

<span id="page-30-0"></span>**7.7 Nm User Data Handling**

case is seen for user data.

<span id="page-30-1"></span>**7.8 Partial Networking**

<span id="page-30-2"></span>**7.8.1 Partial Network State Machine**

<span id="page-30-3"></span>**7.8.2 Rx Handling of NM messages**

[NmCluster](#page-57-0).[nmPncParticipation](#page-58-1)

wise the message is ignored.c

<span id="page-30-6"></span>**[SWS\_ANM\_00051]**

<span id="page-30-7"></span>**[SWS\_ANM\_00052]**

<span id="page-30-4"></span>**[SWS\_ANM\_00053]**

<span id="page-30-5"></span>**[SWS\_ANM\_00056]**

Note: Although contained in the underlying Protocol Specification [\[4\]](#page-8-6) currently no use

The partial network state machine mentioned in Figure [7.2](#page-21-2) is supposed to be implementation specific. Note: Although being implementation specific, the implemented

Note : Reception Handling of PNC bit vector as described in [\[4\]](#page-8-6) is switched on/off by

dIf [nmPncParticipation](#page-58-1) is TRUE and the PNI bit in the received NM message is 1, the NM shall consider this messages as relevant to update the internal states. Other-

dIf [nmPncParticipation](#page-58-1) is set to TRUE and the PNI bit in the received NM message

dThe reset time value PnResetTime shall be configured by [pnResetTimer](#page-57-1).c

d[pnResetTimer](#page-57-1) shall be configured to a value greater than [nmMsgCycleTime](#page-62-5).c

31 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

*Upstream requirements:* [RS\\_Nm\\_00150,](#page-13-3) [RS\\_Nm\\_02519,](#page-13-1) [RS\\_Nm\\_02546](#page-13-9)

*Upstream requirements:* [RS\\_Nm\\_00150,](#page-13-3) [RS\\_Nm\\_02519,](#page-13-1) [RS\\_Nm\\_02546](#page-13-9)

is 0, NM shall still process the user data information.c

*Upstream requirements:* [RS\\_Nm\\_00149,](#page-13-10) [RS\\_Nm\\_02546](#page-13-9)

*Upstream requirements:* [RS\\_Nm\\_00149,](#page-13-10) [RS\\_Nm\\_02546](#page-13-9)

behaviour shall conform to the Partial Networking requirements described in [\[4\]](#page-8-6).

<span id="page-31-0"></span>**7.8.3 Tx Handling of NM messages**

<span id="page-31-1"></span>**7.8.4 NM message Filter Algorithm**

• PNC bit vector Offset = 3

• PNC bit vector Length = 2

work request information.

Partial Network.

*Upstream requirements:* [RS\\_Nm\\_00150,](#page-13-3) [RS\\_Nm\\_02519,](#page-13-1) [RS\\_Nm\\_02546](#page-13-9)

to be ensured by configuration in the respective platform.

*Upstream requirements:* [RS\\_Nm\\_02519,](#page-13-1) [RS\\_Nm\\_02546](#page-13-9)

**Byte 0** Control Bit Vector (default)

**Byte 1** User data 0 **Byte 2** User data 1 **Byte 3** PNC bit vector 0 **Byte 4** PNC bit vector 1

d[nmPncParticipation](#page-58-1) shall enable/disable the reception and transmission of PN

Note: The usage of the CBV is mandatory in case Partial Networking is used. This has

dThe range (in bytes) that contains the Partial Network request information (PNC bit vector) in the received NM message shall be defined by PNC bit vector offset ([pncVec](#page-61-0)[torOffset](#page-61-0)) starting from byte 0 and PNC bit vector length ([pncVectorLength](#page-61-1)).c

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 7.1: NM message layout example**

In the above example only Byte 3 and Byte 4 of the NM message contain Partial Net-

Note: Every bit of the PNC bit vector represents one Partial Network. If the bit is set to 1 the Partial Network is requested. If the bit is set to 0 there is no request for this

32 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-31-2"></span>**[SWS\_ANM\_00054]**

<span id="page-31-3"></span>**[SWS\_ANM\_00055]**

Example:

information.c

<span id="page-32-0"></span>**[SWS\_ANM\_00081]**

bit vector set to 1).

Indication handling.c

*Upstream requirements:* [RS\\_Nm\\_00150,](#page-13-3) [RS\\_Nm\\_02527](#page-13-2)

<span id="page-32-1"></span>**[SWS\_ANM\_00089] allNmMessagesKeepAwake**

*Upstream requirements:* [RS\\_Nm\\_00150](#page-13-3)

dThe Nm shall filter out messages containing Partial Network request information if they do not contain at least one bit set to 1 that corresponds to a Partial Network that is configured in a NmNetworkHandle and allNmMessagesKeepAwake is FALSE.c

Note: When activated the Nm Message Filter Algorithm will filter out any Nm Message not containing at least one relevant Partial Network being requested (its Bit in the PN

dIf no relevant Partial Network is requested in the received NM Message and [allN](#page-63-3)[mMessagesKeepAwake](#page-63-3) is TRUE the Message shall not be filtered out from further Rx

Note: This is required to enable the ECU to stay awake on any kind of NM Message.

33 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-33-0"></span>**7.9 Functional Cluster Lifecycle**

<span id="page-33-6"></span>**[SWS\_ANM\_00090] Communication Shutdown**

This functional cluster does not define any security events.

*Upstream requirements:* [RS\\_Nm\\_00043](#page-12-4)

<span id="page-33-1"></span>**7.9.1 Startup**

<span id="page-33-2"></span>**7.9.2 Shutdown**

mination.c

situation.

<span id="page-33-3"></span>**7.10 Reporting**

<span id="page-33-4"></span>**7.10.1 Security Events**

<span id="page-33-5"></span>**7.10.2 Log Messages**

DLT messages).

This section defines behavior of this functional cluster during its life-cycle. Please note that there is a general behavior for ara::core::Initialize and ara::core::Deinitialize

No special startup handling needed for Network Management. The environment is expected to take care that Network Management is running and able to serve communication requests as soon as network communication is needed. If and how the Nm is actually start up in advance depends on platform constraints like e.g. fast (re-)start etc.

dWhen a SIGTERM is received by NM, any active Network Requests via [ara::nm::](#page-45-4) [NetworkHandle::SetNetworkRequestedState](#page-45-4) shall be withdrawn and [ara::](#page-42-2) [nm::NetworkHandle::GetNetworkState](#page-42-2) shall return [kNoCom](#page-38-7) until process ter-

Note: The NetworkHardware might be shutdown afterwards. It is assumed that State-Management takes care that no shutdown is initiated while Network Communication is still needed and that active Network Requests during shutdown are an exceptional

This functional cluster does not define any non-verbose log messages (i.e., modelled

34 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

defined in [\[2\]](#page-8-4) by [SWS\_CORE\_90021] and [SWS\_CORE\_90022].

uint8 [encoding UTF-8] NoUnit

uint8 [encoding UTF-8] NoUnit

uint8 [encoding UTF-8] NoUnit

This section lists all violation messages (i.e., DLT messages logged for Violations ac-

*Description* InstanceSpecifier either cannot be resolved in the model in the context of your executable, or it refers to

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

processIdentifier Identifier of the process that caused the violation. uint8 [encoding UTF-8] NoUnit

instanceSpecifier InstanceSpecifier used to try to create the object. uint8 [encoding UTF-8] NoUnit className Name of the class that was instantiated. uint8 [encoding UTF-8] NoUnit

*Description* The type of mapping does not match the expected type of PortInterface: {portInterfaceTypeName}

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

processIdentifier Identifier of the process that caused the violation. uint8 [encoding UTF-8] NoUnit

instanceSpecifier InstanceSpecifier used to try to create the object. uint8 [encoding UTF-8] NoUnit className Name of the class that was instantiated. uint8 [encoding UTF-8] NoUnit

*Description* Matching InstanceRef exists, but no matching (modelled) Process found that matches the (runtime)

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

35 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

processIdentifier Identifier of the process that caused the violation. uint8 [encoding UTF-8] NoUnit

instanceSpecifier InstanceSpecifier used to try to create the object. uint8 [encoding UTF-8] NoUnit className Name of the class that was instantiated. uint8 [encoding UTF-8] NoUnit

{instanceSpecifier} in a constructor of class: {className}"

process. String format: "Violation detected in {processIdentifier} at {location}: Invalid InstanceSpecifer

referenced by a {mappingTypeName}. String format: "Violation detected in {processIdentifier} at {location}: Invalid InstanceSpecifer {instanceSpecifier} in a constructor of class: {className}"

a model element other than a PortPrototype. String format: "Violation detected in {processIdentifier} at {location}: Invalid InstanceSpecifer {instanceSpecifier} in a constructor of class: {className}"

cording to [SWS\_CORE\_00021]) defined by this functional cluster.

<span id="page-34-0"></span>**7.10.3 Violation Messages**

*MessageId* 0x80001ffc

*MessageId* 0x80001ffb

*MessageType*

*Info*

*MessageType*

*Info*

*Dlt-Message* InstanceSpecifierMappingIntegrityViolation

DLT\_LOG\_FATAL

location An implementation-defined identifier of the location

{filename}:{linenumber}.

*Dlt-Message* PortInterfaceMappingViolation

*Dlt-Message* ProcessMappingViolation

DLT\_LOG\_FATAL

location An implementation-defined identifier of the location

{filename}:{linenumber}.

where the violation was detected, for example

*MessageId* 0x80001ffa

*MessageType*

*Info*

DLT\_LOG\_FATAL

location An implementation-defined identifier of the location

{filename}:{linenumber}.

where the violation was detected, for example

where the violation was detected, for example

uint8 [encoding UTF-8] NoUnit

*Dlt-Message* InstanceSpecifierAlreadyInUseViolation

DLT\_LOG\_FATAL

location An implementation-defined identifier of the location

{filename}:{linenumber}.

where the violation was detected, for example

process"

*MessageId* 0x80001ff9

<span id="page-35-0"></span>**7.10.4 Production Errors**

*MessageType*

*Info*

*Description* Violation message that is sent in case a constructor in the ara framework was called with an Instance

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

This functional cluster does not define any production errors (i.e., Diagnostic Events).

36 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

processIdentifier Identifier of the process that caused the violation. uint8 [encoding UTF-8] NoUnit

instanceSpecifier InstanceSpecifier used to try to create the object. uint8 [encoding UTF-8] NoUnit className Name of the class that was instantiated. uint8 [encoding UTF-8] NoUnit

Specifier already in use in this process. String format: "Violation detected in {processIdentifier} at {location}: InstanceSpecifer {instanceSpecifier} in constructor of class {className} already in use in this

This chapter provides a reference of the APIs defined by this functional cluster. The API is described in the following chapters in tables. Table [8.1](#page-0-0) explains the content that

*Kind:* Defines the kind of the declaration that this API table describes. The following values are

• function (Declaration of a member or non-member function)

*Scope:* Defines the scope that may be a namespace (in case of a class or non-member function) or a

*Exception Safety:* Defines whether a function is exception-safe, not exception safe or conditionally exception safe

*Errors:* Error type (0..\*) List of defined error codes that may be returned by the function with

**Table 8.1: Explanation of an API table**

37 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

*Thread Safety:* Defines whether a function is thread-safe, not thread-safe, or conditional according to [SWS\_CORE\_13200] and [SWS\_CORE\_13202]

Defines the forwarding header file to be included according to [SWS\_CORE\_90001]

Template parameter(s) used to parametrize the template

their recoverability class defined in [RS\_AP\_00160]. APIs can be extended with vendor-specific error codes. These are not part of

Parameter(s) that are passed to the function

Parameter(s) that are returned to the caller

the AUTOSAR SWS specifications

<span id="page-36-0"></span>**8 API specification**

is described in such an API table.

*Forwarding Header*

*Symbol:* Entity name

*Syntax:* Description of C++ syntax *Template Param:* Template parameter

*Parameters (in):* Parameter declaration

*Parameters (out):* Parameter declaration

(0..\*)

(0..\*)

(0..\*)

*Description:* Brief description of the function

*File:*

supported:

• class (Declaration of a class)

• struct (Declaration of a structure) • type alias (Declaration of a type alias) • enumeration (Declaration of an enumeration)

• variable (Declaration of a variable) *Header File:* Defines the header file to be included according to [SWS\_CORE\_90001]

class declaration (in case of a member)

*Return Value:* Return type Type of the value that the function returns

*Exceptions:* List of exceptions that may be thrown from the function

*Violations:* List of violations that may occur in the function

<span id="page-37-0"></span>**8.1 Header: ara/nm/network\_handle.h**

<span id="page-37-5"></span>**[SWS\_ANM\_01000] Definition of API class ara::nm::NetworkHandle**

*Description:* Class NetworkHandle is the access to the network handle referenced by the ara::core::

<span id="page-37-6"></span>**[SWS\_ANM\_01020] Definition of API type ara::nm::NetworkHandle::Network**

*Syntax:* using NetworkStateChangeNotifier = std::function<void(const Network

software in case the network state has changed.

*Description:* A function wrapper for the handler function that gets called by the Communication Management

38 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-37-4"></span>InstanceSpecifier. Provides information about network state per NetworkHandle. Intended

<span id="page-37-1"></span>**8.1.1 Class: NetworkHandle**

*Kind:* class

<span id="page-37-2"></span>**8.1.1.1 Public Member Types**

*Upstream requirements:* [RS\\_Nm\\_00051](#page-13-11)

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-37-4)

<span id="page-37-7"></span>StateType&)>;

*Symbol:* NetworkStateChangeNotifier

**StateChangeNotifier**

*Kind:* type alias

*Thread Safety:* not thread-safe

d

c

d

c

*Upstream requirements:* [RS\\_Nm\\_00050](#page-13-0)

*Header file:* #include "ara/nm/network\_handle.h" *Forwarding header file:* #include "ara/nm/nm\_fwd.h" *Scope:* namespace ara::nm *Symbol:* NetworkHandle

*Syntax:* class NetworkHandle final {...};

<span id="page-37-3"></span>**8.1.1.1.1 Type Alias: NetworkStateChangeNotifier**

to be only used by StateManagement

<span id="page-38-0"></span>**8.1.1.1.2 Enumeration: NetworkStateType**

*Header file:* #include "ara/nm/network\_handle.h" *Forwarding header file:* #include "ara/nm/nm\_fwd.h"

*Scope:* [class ara::nm::NetworkHandle](#page-37-4)

*Description:* Enumeration of elementary supervision status.

*Syntax:* enum class NetworkStateType : std::uint32\_t {...};

*Upstream requirements:* [RS\\_Nm\\_00051](#page-13-11)

*Kind:* enumeration

*Symbol:* NetworkStateType *Underlying type:* std::uint32\_t

<span id="page-38-1"></span>**8.1.1.2 Public Member Functions**

<span id="page-38-3"></span>**8.1.1.2.1.1 Copy Constructor**

*Kind:* function

<span id="page-38-2"></span>**8.1.1.2.1 Special Member Functions**

*Upstream requirements:* [RS\\_Nm\\_00050](#page-13-0)

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-37-4)

*Syntax:* NetworkHandle (const NetworkHandle &)=delete; *Description:* The copy constructor for NetworkHandle shall not be used.

**StateType**

*Values:*

**Handle**

d

c

c

d

<span id="page-38-5"></span>**[SWS\_ANM\_01358] Definition of API enum ara::nm::NetworkHandle::Network**

<span id="page-38-4"></span>**[SWS\_ANM\_01005] Definition of API function ara::nm::NetworkHandle::Network**

39 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-38-8"></span><span id="page-38-7"></span>kNoCom= 0 **Not all** PNCs, VLANs and/or physical channels associated to this instance of the NetworkState are in kFullCom.

instance of the NetworkState are in kFullCom.

<span id="page-38-6"></span>kFullCom= 1 **All** PNCs, VLANs and/or physical channels associated to this

<span id="page-39-2"></span>**[SWS\_ANM\_01003] Definition of API function ara::nm::NetworkHandle::Network**

<span id="page-39-3"></span>**[SWS\_ANM\_01006] Definition of API function ara::nm::NetworkHan-**

40 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

*Syntax:* [NetworkHandle](#page-37-4) & operator= (const [NetworkHandle](#page-37-4) &)=delete;

*Description:* The copy assignment operator for NetworkHandle shall not be used.

<span id="page-39-0"></span>**8.1.1.2.1.2 Move Constructor**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

*Upstream requirements:* [RS\\_Nm\\_00050](#page-13-0)

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-37-4)

*Description:* Move constructor for NetworkHandle.

<span id="page-39-1"></span>**8.1.1.2.1.3 Copy Assignment Operator**

*Upstream requirements:* [RS\\_Nm\\_00050](#page-13-0)

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-37-4)

*Kind:* function

*Syntax:* NetworkHandle (NetworkHandle &&stbc) noexcept; *Parameters (in):* stbc The NetworkHandle object to be moved.

**Handle**

d

c

d

c

**dle::operator=**

<span id="page-40-0"></span>**8.1.1.2.1.4 Move Assignment Operator**

*Upstream requirements:* [RS\\_Nm\\_00050](#page-13-0)

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-37-4)

*Description:* Move assignment operator for NetworkHandle.

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

<span id="page-40-1"></span>**8.1.1.2.1.5 Destructor**

**dle::~NetworkHandle**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Description:* NetworkHandle destructor

*Upstream requirements:* [RS\\_Nm\\_00050](#page-13-0)

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-37-4) *Syntax:* ~NetworkHandle () noexcept;

**dle::operator=**

d

c

d

c

<span id="page-40-3"></span>**[SWS\_ANM\_01004] Definition of API function ara::nm::NetworkHan-**

<span id="page-40-2"></span>**[SWS\_ANM\_01002] Definition of API function ara::nm::NetworkHan-**

41 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

*Syntax:* [NetworkHandle](#page-37-4) & operator= [\(NetworkHandle](#page-37-4) &&stbc) & noexcept;

*Parameters (in):* stbc The NetworkHandle object to be moved. *Return value:* NetworkHandle & The moved NetworkHandle object.

<span id="page-41-4"></span>**[SWS\_ANM\_01001] Definition of API function ara::nm::NetworkHandle::Network**

*Syntax:* explicit NetworkHandle (const ara::core::InstanceSpecifier &specifier)

*Parameters (in):* specifier ara::core::InstanceSpecifier to a [PortPrototype](#page-60-1) of a

<span id="page-41-5"></span>**[SWS\_ANM\_01008] Definition of API function ara::nm::NetworkHandle::GetNet-**

*Syntax:* ara::core::Result< [NetworkStateType](#page-38-8) > GetNetworkRequestedState ()

As per [\[SWS\\_ANM\\_01007\]](#page-42-1)

rollback\_semantics

5

42 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

[NetworkManagementPortInterface](#page-57-2)

<span id="page-41-0"></span>**8.1.1.2.2 Constructors**

**Handle**

d

c

d

<span id="page-41-1"></span>**8.1.1.2.2.1 NetworkHandle**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-41-2"></span>**8.1.1.2.3 Member Functions**

**workRequestedState**

*Kind:* function

*Return value:* ara::core::Result<

*Errors:* NmErrc::kServiceNot

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Description:* NetworkHandle constructor

<span id="page-41-3"></span>**8.1.1.2.3.1 GetNetworkRequestedState**

*Upstream requirements:* [RS\\_Nm\\_00050,](#page-13-0) [RS\\_Nm\\_00051](#page-13-11)

const noexcept;

NetworkStateType >

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-37-4)

Available

*Upstream requirements:* [RS\\_Nm\\_00050](#page-13-0)

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-37-4)

noexcept;

The connection to the daemon is currently lost, so the application must implement an appropriate error strategy, such as taking over

• If successful: an ara::core::Result containing a ara:: core::Result::value\_type containing a ara::nm:: NetworkStateType indicating the network requested state of

• If unsuccessful: an ara::core::Result containing an ara:: core::Result::error\_type i.e. a corresponding ara::

must implement an appropriate error strategy, such as taking over

the corresponding PNC / VLAN / Physical Network

4

*Description:* Method to obtain the current network requested state i.e. if the PNC / VLAN / Physical Network

<span id="page-42-1"></span>**[SWS\_ANM\_01007] Definition of API function ara::nm::NetworkHandle::GetNet-**

*Syntax:* ara::core::Result< [NetworkStateType](#page-38-8) > GetNetworkState () const

com::NmErrc

Available The connection to the daemon is currently lost, so the application

the previous NetworkState.

*Description:* Method to obtain the current network state i.e. PNC / VLAN / Physical Network is currently active

43 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

is currently requested or released

*Upstream requirements:* [RS\\_Nm\\_00050,](#page-13-0) [RS\\_Nm\\_00051](#page-13-11)

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-37-4)

<span id="page-42-2"></span>noexcept;

NetworkStateType >

*Errors:* NmErrc::kServiceNot rollback\_semantics

or not

c

d

c

**workState**

<span id="page-42-0"></span>**8.1.1.2.3.2 GetNetworkState**

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

the previous NetworkState.

<span id="page-43-0"></span>**8.1.1.2.3.3 RegisterNetworkRequestedStateChangeNotifier**

**NetworkRequestedStateChangeNotifier**

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-37-4)

*Parameters (in):* notifier The function to register *Return value:* ara::core::Result< void > As per [\[SWS\\_ANM\\_01010\]](#page-44-1)

*Errors:* NmErrc::kInvalidHandler rollback\_semantics

**NetworkRequestedStateChangeNotifier**

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-37-4) *Syntax:* template <typename ExecutorT>

*Upstream requirements:* [RS\\_Nm\\_00051](#page-13-11)

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Upstream requirements:* [RS\\_Nm\\_00051](#page-13-11)

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

c

d

<span id="page-43-2"></span>**[SWS\_ANM\_01012] Definition of API function ara::nm::NetworkHandle::Register**

*Syntax:* ara::core::Result< void > RegisterNetworkRequestedStateChangeNotifier [\(NetworkStateChangeNotifier](#page-37-7) notifier) noexcept;

*Description:* Register a notifier function which is called if the current network requested state is changed (i.e.

<span id="page-43-3"></span>**[SWS\_ANM\_01014] Definition of API function ara::nm::NetworkHandle::Register**

executor As per executor in [\[SWS\\_ANM\\_01015\]](#page-45-3)

5

44 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

further registration overwrites the current registration.

<span id="page-43-1"></span>**8.1.1.2.3.4 RegisterNetworkRequestedStateChangeNotifier**

*Template param:* As per ExecutorT in [\[SWS\\_ANM\\_01015\]](#page-45-3) *Parameters (in):* notifier As per notifier in [\[SWS\\_ANM\\_01012\]](#page-43-2)

*Return value:* ara::core::Result< void > As per [\[SWS\\_ANM\\_01010\]](#page-44-1)

Provided Callable handler does not exist or is null

changed into FullCom or into NoCom). A maximum of one notifier can be registered. Every

ara::core::Result< void > RegisterNetworkRequestedStateChangeNotifier [\(NetworkStateChangeNotifier](#page-37-7) notifier, ExecutorT &&executor) noexcept;

Provided Callable handler does not exist or is null

<span id="page-44-2"></span>registered. Every further registration overwrites the current

core::Result::value\_type containing a void

Provided Callable handler does not exist or is null

• If unsuccessful: an ara::core::Result containing an ara:: core::Result::error\_type i.e. a corresponding ara::

4

<span id="page-44-1"></span>**[SWS\_ANM\_01010] Definition of API function ara::nm::NetworkHandle::Register**

*Syntax:* ara::core::Result< void > RegisterNetworkStateChangeNotifier [\(Network](#page-37-7)

registration. *Return value:* ara::core::Result< void > • If successful: an ara::core::Result containing a ara::

*Description:* Register a notifier function which is called if the current network state is changed (i.e. changed

45 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

com::NmErrc

[StateChangeNotifier](#page-37-7) notifier) noexcept; *Parameters (in):* notifier The function to register. A maximum of one notifier can be

*Description:* As per [\[SWS\\_ANM\\_01012\]](#page-43-2) but the method shall execute in a provided context

*Errors:* NmErrc::kInvalidHandler rollback\_semantics

<span id="page-44-0"></span>**8.1.1.2.3.5 RegisterNetworkStateChangeNotifier**

**NetworkStateChangeNotifier**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Upstream requirements:* [RS\\_Nm\\_00051](#page-13-11)

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-37-4)

*Errors:* NmErrc::kInvalidHandler rollback\_semantics

into FullCom or into NoCom).

c

d

c

<span id="page-45-0"></span>**8.1.1.2.3.6 RegisterNetworkStateChangeNotifier**

**NetworkStateChangeNotifier**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

**workRequestedState**

*Kind:* function

d

c

d

*Upstream requirements:* [RS\\_Nm\\_00051](#page-13-11)

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-37-4) *Syntax:* template <typename ExecutorT>

*Parameters (in):* notifier As per [\[SWS\\_ANM\\_01010\]](#page-44-1)

*Return value:* ara::core::Result< void > As per [\[SWS\\_ANM\\_01010\]](#page-44-1)

*Description:* As per [\[SWS\\_ANM\\_01010\]](#page-44-1) but the method shall execute in a provided context

*Errors:* NmErrc::kInvalidHandler rollback\_semantics

<span id="page-45-1"></span>**8.1.1.2.3.7 SetNetworkRequestedState**

*Upstream requirements:* [RS\\_Nm\\_00045,](#page-12-5) [RS\\_Nm\\_02513](#page-13-12)

networkState) noexcept; *Parameters (in):* networkState The request state to be set

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-37-4)

<span id="page-45-3"></span>**[SWS\_ANM\_01015] Definition of API function ara::nm::NetworkHandle::Register**

*Template param:* ExecutorT Context object type in which the asynchronous computation spawn shall be invoked.

<span id="page-45-2"></span>**[SWS\_ANM\_01009] Definition of API function ara::nm::NetworkHandle::SetNet-**

*Syntax:* ara::core::Result< void > SetNetworkRequestedState [\(NetworkStateType](#page-38-8)

<span id="page-45-4"></span>5

46 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

ara::core::Result< void > RegisterNetworkStateChangeNotifier [\(Network](#page-37-7)

<span id="page-45-6"></span>executor Executioner object in which any asynchronous computation spawn

<span id="page-45-5"></span>by RegisterNetworkStateChangeNotifier shall be invoked.

Provided Callable handler does not exist or is null

[StateChangeNotifier](#page-37-7) notifier, ExecutorT &&executor) noexcept;

core::Result::value\_type containing a void

• If unsuccessful: an ara::core::Result containing an ara:: core::Result::error\_type i.e. a corresponding ara::

must implement an appropriate error strategy, such as taking over

4 *Return value:* ara::core::Result< void > • If successful: an ara::core::Result containing a ara::

*Description:* A method that can be used to set a new network requested state. Setting a new network

<span id="page-46-0"></span>**8.1.1.2.3.8 UnregisterNetworkRequestedStateChangeNotifier**

**dle::UnregisterNetworkRequestedStateChangeNotifier**

*Upstream requirements:* [RS\\_Nm\\_00051](#page-13-11)

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-37-4)

*Kind:* function

*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

c

d

c

*Errors:* NmErrc::kServiceNot rollback\_semantics

com::NmErrc

Available The connection to the daemon is currently lost, so the application

the previous NetworkState.

requested state will request or release the PNC / VLAN / Physical Network.

<span id="page-46-1"></span>**[SWS\_ANM\_01013] Definition of API function ara::nm::NetworkHan-**

*Syntax:* void UnregisterNetworkRequestedStateChangeNotifier () noexcept;

*Description:* Unregister a notifier function which is called if a current network requested state is changed.

47 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-47-0"></span>**8.1.1.2.3.9 UnregisterNetworkStateChangeNotifier**

**dle::UnregisterNetworkStateChangeNotifier**

*Header file:* #include "ara/nm/network\_handle.h" *Scope:* [class ara::nm::NetworkHandle](#page-37-4)

<span id="page-47-1"></span>**8.2 Header: ara/nm/nm\_error\_domain.h**

<span id="page-47-4"></span>**[SWS\_ANM\_01111] Definition of API enum ara::nm::NmErrc**

*Description:* Defines the error codes for the [ara::nm::NmErrorDomain](#page-49-5)

*Upstream requirements:* [RS\\_AP\\_00122,](#page-12-6) [RS\\_AP\\_00125,](#page-12-7) [RS\\_AP\\_00127,](#page-12-8) [RS\\_AP\\_00149](#page-12-9)

*Syntax:* enum class NmErrc : ara::core::ErrorDomain::CodeType {...};

<span id="page-47-6"></span>kServiceNotAvailable= 1 The connection to the daemon is currently lost, so the application

the previous NetworkState.

kInvalidHandler= 2 Provided Callable handler does not exist or is null

48 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

must implement an appropriate error strategy, such as taking over

*Upstream requirements:* [RS\\_Nm\\_00051](#page-13-11)

*Kind:* function

*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

<span id="page-47-2"></span>**8.2.1 Non-Member Types**

<span id="page-47-3"></span>**8.2.1.1 Enumeration: NmErrc**

*Kind:* enumeration

*Symbol:* NmErrc

*Header file:* #include "ara/nm/nm\_error\_domain.h"

*Underlying type:* ara::core::ErrorDomain::CodeType

*Forwarding header file:* #include "ara/nm/nm\_fwd.h" *Scope:* namespace ara::nm

d

c

d

*Values:*

c

<span id="page-47-5"></span>**[SWS\_ANM\_01011] Definition of API function ara::nm::NetworkHan-**

*Syntax:* void UnregisterNetworkStateChangeNotifier () noexcept;

*Description:* Unregister a notifier function which is called if a current network state is changed.

<span id="page-48-0"></span>**8.2.2 Non-Member Functions**

<span id="page-48-4"></span>**[SWS\_ANM\_01109] Definition of API function ara::nm::GetNmDomain**

*Syntax:* constexpr const ara::core::ErrorDomain & GetNmDomain () noexcept;

<span id="page-48-5"></span>**[SWS\_ANM\_01110] Definition of API function ara::nm::MakeErrorCode**

*Syntax:* constexpr ara::core::ErrorCode MakeErrorCode [\(NmErrc](#page-47-6) code,

*Return value:* ara::core::ErrorCode An ara::core::ErrorCode object.

*Upstream requirements:* [RS\\_AP\\_00119,](#page-12-10) [RS\\_AP\\_00120,](#page-12-11) [RS\\_AP\\_00121,](#page-12-13) [RS\\_AP\\_00159,](#page-12-12) [RS\\_-](#page-12-14)

ara::core::ErrorDomain::SupportDataType data) noexcept;

data Vendor defined data associated with the error

49 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

Reference to the [ara::nm::NmErrorDomain](#page-49-5) object

*Upstream requirements:* [RS\\_AP\\_00119,](#page-12-10) [RS\\_AP\\_00120,](#page-12-11) [RS\\_AP\\_00159](#page-12-12)

*Description:* Returns a reference to the [ara::nm::NmErrorDomain](#page-49-5) object

[AP\\_00135](#page-12-14)

*Parameters (in):* code Error code number

*Description:* Creates an instance of ara::core::ErrorCode

*Header file:* #include "ara/nm/nm\_error\_domain.h"

*Scope:* namespace ara::nm

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-48-2"></span>**8.2.2.1.1 GetNmDomain**

*Kind:* function

*Header file:* #include "ara/nm/nm\_error\_domain.h"

Domain &

*Scope:* namespace ara::nm

*Return value:* const ara::core::Error

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-48-3"></span>**8.2.2.1.2 MakeErrorCode**

*Kind:* function

<span id="page-48-1"></span>**8.2.2.1 Other**

d

c

d

c

<span id="page-49-0"></span>**8.2.3 Class: NmErrorDomain**

*Kind:* class

d

c

d

c

<span id="page-49-3"></span>**[SWS\_ANM\_01101] Definition of API class ara::nm::NmErrorDomain**

*Syntax:* class NmErrorDomain final : public ara::core::ErrorDomain {...};

<span id="page-49-4"></span>**[SWS\_ANM\_01103] Definition of API type ara::nm::NmErrorDomain::Errc**

50 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

*Upstream requirements:* [RS\\_AP\\_00122,](#page-12-6) [RS\\_AP\\_00127,](#page-12-8) [RS\\_AP\\_00140](#page-12-15)

*Unique ID:* As per [ara::nm::NmErrorDomain](#page-49-5) in [SWS\_CORE\_90023] *Description:* A class representing a network management error domain.

*Header file:* #include "ara/nm/nm\_error\_domain.h"

<span id="page-49-5"></span>*Forwarding header file:* #include "ara/nm/nm\_fwd.h" *Scope:* namespace ara::nm *Symbol:* NmErrorDomain *Base class:* ara::core::ErrorDomain

<span id="page-49-1"></span>**8.2.3.1 Public Member Types**

*Upstream requirements:* [RS\\_AP\\_00122](#page-12-6)

*Syntax:* using Errc = NmErrc;

*Header file:* #include "ara/nm/nm\_error\_domain.h" *Scope:* [class ara::nm::NmErrorDomain](#page-49-5)

*Description:* Alias for the error code value enumeration

<span id="page-49-2"></span>**8.2.3.1.1 Type Alias: Errc**

*Kind:* type alias

*Symbol:* Errc

<span id="page-50-0"></span>**8.2.3.1.2 Type Alias: Exception**

*Upstream requirements:* [RS\\_AP\\_00122](#page-12-6)

<span id="page-50-1"></span>**8.2.3.2 Public Member Functions**

<span id="page-50-3"></span>**8.2.3.2.1.1 Default Constructor**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-50-2"></span>**8.2.3.2.1 Special Member Functions**

*Header file:* #include "ara/nm/nm\_error\_domain.h" *Scope:* [class ara::nm::NmErrorDomain](#page-49-5) *Syntax:* NmErrorDomain () noexcept;

*Header file:* #include "ara/nm/nm\_error\_domain.h" *Scope:* [class ara::nm::NmErrorDomain](#page-49-5)

*Syntax:* using Exception = NmException; *Description:* Alias for the exception base class

*Kind:* type alias

*Symbol:* Exception

d

c

**rorDomain**

d

c

<span id="page-50-5"></span>**[SWS\_ANM\_01104] Definition of API type ara::nm::NmErrorDomain::Exception**

<span id="page-50-4"></span>**[SWS\_ANM\_01105] Definition of API function ara::nm::NmErrorDomain::NmEr-**

51 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

*Upstream requirements:* [RS\\_AP\\_00119,](#page-12-10) [RS\\_AP\\_00120,](#page-12-11) [RS\\_AP\\_00159](#page-12-12)

*Description:* Constructs a new [ara::nm::NmErrorDomain](#page-49-5) object

<span id="page-51-4"></span>**[SWS\_ANM\_01107] Definition of API function ara::nm::NmErrorDo-**

*Upstream requirements:* [RS\\_AP\\_00119,](#page-12-10) [RS\\_AP\\_00120,](#page-12-11) [RS\\_AP\\_00121,](#page-12-13) [RS\\_AP\\_00159](#page-12-12)

*Syntax:* const char \* Message (CodeType errorCode) const noexcept override;

<span id="page-51-3"></span>**[SWS\_ANM\_01106] Definition of API function ara::nm::NmErrorDomain::Name**

*Return value:* const char \* A string constant associated with the [ara::nm::NmErrorDomain](#page-49-5)

52 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

*Return value:* const char \* The message associated with the error code

<span id="page-51-0"></span>**8.2.3.2.2 Member Functions**

<span id="page-51-1"></span>**8.2.3.2.2.1 Message**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-51-2"></span>**8.2.3.2.2.2 Name**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Header file:* #include "ara/nm/nm\_error\_domain.h" *Scope:* [class ara::nm::NmErrorDomain](#page-49-5)

*Description:* Retrieve the name of the error domain

*Header file:* #include "ara/nm/nm\_error\_domain.h" *Scope:* [class ara::nm::NmErrorDomain](#page-49-5)

*Parameters (in):* errorCode The error code number.

*Description:* Returns the message associated with the error code

*Upstream requirements:* [RS\\_AP\\_00119,](#page-12-10) [RS\\_AP\\_00120,](#page-12-11) [RS\\_AP\\_00159](#page-12-12)

*Syntax:* const char \* Name () const noexcept override;

**main::Message**

d

c

d

c

<span id="page-52-2"></span>**[SWS\_ANM\_01108] Definition of API function ara::nm::NmErrorDomain::Throw**

*Syntax:* void ThrowAsException (const ara::core::ErrorCode &errorCode) const

*Description:* Throws the exception associated with the error code. As per [SWS\_CORE\_10304], this function

does not participate in overload resolution when C++ exceptions are disabled in the compiler

<span id="page-52-0"></span>**8.2.3.2.2.3 ThrowAsException**

*Kind:* function

*Return value:* None

*Exception Safety:* not exception safe *Thread Safety:* thread-safe

<span id="page-52-1"></span>**8.2.4 Class: NmException**

*Kind:* class

<span id="page-52-4"></span>*Symbol:* NmException *Base class:* ara::core::Exception

*Upstream requirements:* [RS\\_AP\\_00120,](#page-12-11) [RS\\_AP\\_00121](#page-12-13)

*Header file:* #include "ara/nm/nm\_error\_domain.h" *Scope:* [class ara::nm::NmErrorDomain](#page-49-5)

toolchain.

*Upstream requirements:* [RS\\_AP\\_00122,](#page-12-6) [RS\\_AP\\_00127](#page-12-8)

*Header file:* #include "ara/nm/nm\_error\_domain.h"

*Forwarding header file:* #include "ara/nm/nm\_fwd.h" *Scope:* namespace ara::nm

*Parameters (in):* errorCode The error to throw.

noexcept(false) override;

<span id="page-52-3"></span>**[SWS\_ANM\_01100] Definition of API class ara::nm::NmException**

*Syntax:* class NmException : public ara::core::Exception {...};

53 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

*Description:* Defines a class for exceptions to be thrown by the API.

**AsException**

d

c

d

c

<span id="page-53-0"></span>**8.2.4.1 Public Member Functions**

<span id="page-53-3"></span>**[SWS\_ANM\_01102] Definition of API function ara::nm::NmException::NmExcep-**

*Upstream requirements:* [RS\\_AP\\_00120,](#page-12-11) [RS\\_AP\\_00121,](#page-12-13) [RS\\_AP\\_00159,](#page-12-12) [RS\\_AP\\_00135](#page-12-14)

*Syntax:* explicit NmException (ara::core::ErrorCode errorCode) noexcept;

*Description:* Constructs a new [ara::nm::NmException](#page-52-4) containing an ara::core::ErrorCode

54 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-53-1"></span>**8.2.4.1.1 Constructors**

**tion**

d

c

<span id="page-53-2"></span>**8.2.4.1.1.1 NmException**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Header file:* #include "ara/nm/nm\_error\_domain.h" *Scope:* [class ara::nm::NmException](#page-52-4)

*Parameters (in):* errorCode The error code

<span id="page-54-0"></span>**9 Service Interfaces**

This functional cluster does not define any provided or required service interfaces.

55 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

The configuration model of this functional cluster is defined in [\[8\]](#page-8-10). This chapter defines the default values for attributes and semantic constraints for elements specified in [\[8\]](#page-8-10)

This functional cluster does not define any default values for attributes specified in [\[8\]](#page-8-10).

This section defines semantic constraints for elements specified in [\[8\]](#page-8-10) that are part of

<span id="page-55-3"></span>**[SWS\_ANM\_CONSTR\_00001] Configurable Namespace for Network Manage-**

56 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

**ment** d[NetworkManagementPortInterface](#page-57-2).[namespace](#page-60-2) shall never exist.c

that are part of the configuration model of this functional cluster.

<span id="page-55-0"></span>**10 Configuration**

<span id="page-55-1"></span>**10.1 Default Values**

<span id="page-55-2"></span>**10.2 Semantic Constraints**

the configuration model of this functional cluster.

<span id="page-56-0"></span>**A Mentioned Manifest Elements**

*Note* Ethernet specific attributes to the CommunicationConnector.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SystemDesign

*Element*, *UploadablePackageElement*

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=MachineDesigns

*Attribute Type Mult. Kind Note*

*Aggregated by* EcuInstance.connector, [MachineDesign](#page-56-2)[.communicationConnector](#page-57-3)

This chapter is generated.

apApplication Endpoint

maximum Transmission Unit

Size

pathMtu Enabled

neighborCache

unicastNetwork Endpoint

*Class* **MachineDesign**

system.

*Class* **EthernetCommunicationConnector**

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

<span id="page-56-2"></span>**Table A.1: EthernetCommunicationConnector**

*Note* This meta-class represents the ability to define requirements on a Machine in the context of designing a

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *Fibex*

accessControl AccessControlEnum 0..1 attr This attribute defines how the access restriction to the

5

57 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-56-1"></span>CommunicationConnector.

used for tunneling.

table in units of entries.

each destination address.

CommunicationConnector are tunneled through CAN XL, then this reference shall refer the CanXlProps which contains the specific configuration parameters of the CAN XL controller of the physical CAN XL connection to be

"Packet Too Big" messages and stores a MTU value for

stored for each destination after n seconds.

**Tags:** atp.Splitkey=communicationConnector.shortName

**Tags:** atp.Splitkey=communicationController.shortName

slot design is created in the context of the enclosing

**Tags:** atp.Splitkey=cryptoKeySlot.shortName

reset time is valid for the reset of PN requests.

**Tags:** atp.Splitkey=serviceDiscoveryConfig

defined on the machine for individual Communication

\* aggr Configuration settings for Functional Clusters on the

\* aggr Set of service discovery configuration settings that are

\* aggr This aggregation defines the network connection of the

\* aggr CommunicationControllers of the Machine that are used for description of 10-Base-T1S topologies

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

machine design level.

PNC\_PREPARE\_SLEEP.

**Stereotypes:** atpSplitable

Protocol) attributes

<span id="page-57-1"></span>TimeValue 0..1 attr Time in seconds the PNC state machine shall wait in

Connectors.

machine design.

4

cryptoKeySlot CryptoKeySlotDesign \* aggr This aggregation represents the key slots for which a key

pnResetTimer TimeValue 0..1 attr Specifies the runtime of the reset timer in seconds. This

tcpIpIcmpProps EthTcpIpIcmpProps \* ref Machine specific ICMP (Internet Control Message

<span id="page-57-2"></span>**Table A.2: MachineDesign**

tcpIpProps EthTcpIpProps \* ref Machine specific TcpIp Stack attributes.

**Tags:** atp.recommendedPackage=NetworkManagementInterfaces

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-60-3)*, *Referrable*

<span id="page-57-0"></span>**Table A.3: NetworkManagementPortInterface**

5

58 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This PortInterface shall be used to submit triggers to the state management

ethIpProps EthIpProps \* ref Machine specific IP attributes.

machine.

*Class* **MachineDesign**

<span id="page-57-3"></span>Communication Connector

Communication Controller

AbstractFunctional ClusterDesign

ServiceDiscovery Configuration

*Class* **NetworkManagementPortInterface**

*Attribute Type Mult. Kind Note* – – – – –

*Subclasses* CanNmCluster, FlexrayNmCluster, [UdpNmCluster](#page-62-8)

*Package* M2::AUTOSARTemplates::SystemTemplate::NetworkManagement *Note* Set of NM nodes coordinated with use of the NM algorithm. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Aggregated by* ARPackage.element

*Class NmCluster* (abstract)

communication Connector

communication Controller

functional ClusterDesign

pncPrepare SleepTimer

service Discovery Config

COMMUNICATION sub-state COMM\_FULL\_COM\_

atp.Splitkey=nmNode.shortName, nmNode.variation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

atpVariation: Derived, because NmNode can be variable.

CommunicationCluster (and VLAN in case of UdpNm). If not defined then System.pncVectorLength applies. Should only make the PNC Vector shorter (or same length as defined in System.pncVectorLength).

4

nmLightTimeout TimeValue 0..1 attr Defines the timeout (in seconds) after COMM\_FULL\_

<span id="page-58-3"></span>nmNode [NmNode](#page-58-2) \* aggr Collection of NmNodes of the NmCluster.

CommunicationCluster 0..1 ref Association to a CommunicationCluster in the topology description.

**Tags:**

<span id="page-58-1"></span>Boolean 0..1 attr Defines whether this NmCluster contributes to the partial

PositiveInteger 0..1 attr Optionally defines the length of the PNC Vector per

<span id="page-58-0"></span>**Table A.4: NmCluster**

partialNetwork [PncMappingIdent](#page-60-0) \* ref Reference to a Partial Network that is included in the Nm

<span id="page-58-2"></span>**Table A.5: NmNetworkHandle**

machine [MachineDesign](#page-56-2) 0..1 ref Reference to the machine that contains the NmNode. 5

59 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

NetworkHandle.

Handle.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=partialNetwork

\* ref Reference to a VLAN that is included in the NmNetwork

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

*Note* Group of partialNetworks and/or VLANs that can be controlled collectively.

*Package* M2::AUTOSARTemplates::SystemTemplate::NetworkManagement *Note* The linking of NmEcus to NmClusters is realized via the NmNodes. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Subclasses* CanNmNode, FlexrayNmNode, [UdpNmNode](#page-63-4)

*Attribute Type Mult. Kind Note*

Point.shortLabel

network mechanism.

READY\_SLEEP is left.

*Class NmCluster* (abstract) *Aggregated by* NmConfig.nmCluster

*Class* **NmNetworkHandle**

*Base ARObject*, *Referrable*

vlan [EthernetCommunication](#page-56-1) [Connector](#page-56-1)

*Class NmNode* (abstract)

*Aggregated by [NmCluster](#page-57-0)*[.nmNode](#page-58-3)

Implementation

*Aggregated by* NmInstantiation.networkHandle

*Attribute Type Mult. Kind Note*

communication Cluster

nmPnc Participation

pncCluster VectorLength

*Attribute Type Mult. Kind Note*

4

<span id="page-59-1"></span>nmNodeId Integer 0..1 attr Node identifier of local NmNode. Shall be unique in the

**Table A.6: NmNode**

*Note* Describes a mapping between one or several Virtual Function Clusters onto Partial Network Clusters. A

<span id="page-59-2"></span>ident [PncMappingIdent](#page-60-0) 0..1 aggr This adds the ability to become referrable to PncMapping.

pncIdentifier PositiveInteger 0..1 attr Identifer of the Partial Network Cluster. This number

shortLabel Identifier 0..1 attr This attribute specifies an identifying shortName for the

**Table A.7: PncMapping**

60 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

vfc PortGroup \* iref Virtual Function Cluster to be mapped onto a Partial

PhysicalChannel \* ref This reference maps the partial network to a

**Tags:**

Point.shortLabel

Boolean 0..1 attr If this parameter is available and set to true then this PNC

Cluster in the NM Pdu.

Partial Network Cluster.

inclusion of legacy systems.

InstanceRef

nmVariant NmVariantEnum 0..1 attr Defines the functionality of Network Management.

NmCluster.

<span id="page-59-0"></span>Virtual Function Cluster is realized by a PortGroup. A Partial Network Cluster is realized by one or more

communication channel. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=physicalChannel

\* ref ConsumedProvidedServiceInstanceGroup used in a

vh.latestBindingTime=postBuild

sources during upstream mapping.

\* ref Reference to ServiceInstances that are participating in a

Partial Network Cluster. This reference is optional, since this could be used for starting and stopping Consumed ProvidedServiceInstanceGroup according the requested

partial network, but is not necessarily needed. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=pncConsumedProvidedServiceInstance Group.consumedProvidedServiceInstanceGroup, pnc ConsumedProvidedServiceInstanceGroup.variation

represents the absolute bit position of this Partial Network

will be woken up as soon as a channel wakeup occurs on a channel where this PNC is assigned to. This is ensured by adding this PNC to the corresponding channel wakeup

PncMapping. It shall be unique in the System scope.

Network Cluster. This reference is optional in case that the System Description doesn't use a complete Software Component Description (VFB View). This supports the

**InstanceRef implemented by:** PortGroupInSystem

*Class NmNode* (abstract)

*Class* **PncMapping**

physical Channel

pncConsumed Provided ServiceInstance Group

pncWakeup Enable

serviceInstance AdaptivePlatform

ServiceInstance

*Package* M2::AUTOSARTemplates::SystemTemplate::PncMapping

*Attribute Type Mult. Kind Note*

ServiceInstances.

ConsumedProvided ServiceInstanceGroup

*Base ARObject*, *Describable Aggregated by* SystemMapping.pncMapping

of a hierarchical namespace applicable for the generation of code artifacts out of the definition of a ServiceInterface.

*Class* **PncMappingIdent**

*Base ARObject*, *Referrable Aggregated by* [PncMapping](#page-59-0)[.ident](#page-59-2)

*Class PortInterface* (abstract)

TriggerInterface

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

*Class PortPrototype* (abstract)

existence of ports.

DelegatedPort Annotation

Annotation

IoHwAbstractionServer

namespace (ordered)

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

<span id="page-60-0"></span>PncMapping.

*Package* M2::AUTOSARTemplates::SystemTemplate::PncMapping

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Note* This meta-class is created to add the ability to become the target of a reference to the non-Referrable

<span id="page-60-3"></span>**Table A.8: PncMappingIdent**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable Subclasses AbstractRawDataStreamInterface*, *AbstractSynchronizedTimeBaseInterface*, ClientServerInterface,

<span id="page-60-1"></span>**Table A.9: PortInterface**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

ModePortAnnotation \* aggr Annotations on this mode port.

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

5

61 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

*CryptoInterface*, *DataInterface*, *DiagnosticPortInterface*, FirewallStateSwitchInterface, *IdsmAbstractPort Interface*, LogAndTraceInterface, ModeSwitchInterface, [NetworkManagementPortInterface,](#page-57-2) *Persistency Interface*, *PlatformHealthManagementInterface*, ServiceInterface, *StateManagementPortInterface*,

<span id="page-60-2"></span>SymbolProps \* aggr This represents the SymbolProps used for the definition

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

0..1 aggr Annotations on this delegated port.

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=namespace.shortName

qualification of the semantics of a PortPrototype.

\* aggr Collection of annotations of this ports sender/receiver

Communication and Topology.

Elements can be optional.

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

is defined in bytes as an index starting with 0.

All Fibex Elements used within a System Description shall

atpVariation: In order to describe a product-line, all Fibex

4

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*,

fibexElement FibexElement \* ref Reference to ASAM FIBEX elements specifying

mapping SystemMapping \* aggr Aggregation of all mapping aspects relevant in the

pncVectorOffset PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of the

5

62 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

**Table A.10: PortPrototype**

PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

\* aggr Annotations on this parameter port.

communication.

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDesignElement*,

**Tags:**

System.

**Tags:**

<span id="page-61-0"></span>PositiveInteger 0..1 attr Length of the partial networking request release

System Description.

Point.shortLabel

*Class PortPrototype* (abstract)

ParameterPort Annotation

SenderReceiver Annotation

*Package* M2::AUTOSARTemplates::SystemTemplate *Note* The top level element of the System Description.

*UploadablePackageElement Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

> InterpolationRoutine MappingSet

**Tags:** atp.recommendedPackage=Systems

parameterPort Annotation

portPrototype Props

senderReceiver Annotation

*Class* **System**

triggerPort Annotation

interpolation Routine MappingSet

<span id="page-61-1"></span>pncVector Length

all software components in the System in a hierarchical structure. This element is not required when the System description is used for a network-only use-case.

atpVariation: The RootSwCompositionPrototype can vary.

atp.Splitkey=rootSoftwareComposition.shortName, root SoftwareComposition.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

0..1 aggr Aggregation of the root software composition, containing

**Stereotypes:** atpSplitable; atpVariation

0..1 aggr Configuration of a UDP port and UDP multicast IP

Control Bit Vector is not used.

NmTransmissions is greater one.

Node Identification is not used.

defined by nmImmediateNmCycleTime.

address of the Nm communication on a VLAN.

Pdu (Byte position). If this attribute is not configured, the

which is used for nmImmediateNmTransmissions NmPdu transmissions. This attribute is only valid if nmImmediate

transmitted. If the value is zero no immediate NmPdus are transmitted. The cycle time of immediate NmPdus is

rate in the periodic transmission mode with bus load reduction and is the basis for transmit scheduling in the periodic transmission mode without bus load reduction.

time how long the UdpNm shall stay in the Network Mode before transition into Prepare Bus-Sleep Mode shall take

within the NmPdu. If this attribute is not configured, the

the Nm message. User data excludes the PNC bit vector.

in the NM message. User data excludes the PNC bit

the time how long the NM shall stay in the Repeat

4

systemVersion RevisionLabelString 0..1 attr Version number of the System Description.

*Package* M2::AUTOSARTemplates::SystemTemplate::NetworkManagement

*Attribute Type Mult. Kind Note*

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[NmCluster](#page-57-0)*, *Referrable*

<span id="page-62-8"></span>**Table A.11: System**

nmCbvPosition Integer 0..1 attr Defines the position of the control bit vector within the Nm

<span id="page-62-6"></span>TimeValue 0..1 attr Defines the immediate NmPdu cycle time in seconds

<span id="page-62-7"></span>PositiveInteger 0..1 attr Defines the number of immediate NmPdus which shall be

TimeValue 0..1 attr Period of a NmPdu in seconds. It determines the periodic

TimeValue 0..1 attr Network Timeout for NmPdus in seconds. It denotes the

place.

<span id="page-62-2"></span><span id="page-62-1"></span>TimeValue 0..1 attr Timeout for Repeat Message State in seconds. Defines

Integer 0..1 attr Defines the length in bytes of the user data contained in

PositiveInteger 0..1 attr Specifies the offset (in bytes) of the user data information

vector.

5

63 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

Message State.

nmNidPosition Integer 0..1 attr Defines the byte position of the source node identifier

**Tags:**

*Class* **System**

*Class* **UdpNmCluster**

*Aggregated by* NmConfig.nmCluster

*Note* Udp specific NmCluster attributes

<span id="page-62-3"></span>UdpNmNetwork Configuration

RootSwComposition

Prototype

rootSoftware Composition

network Configuration

nmImmediate NmCycleTime

nmImmediate

Transmissions

<span id="page-62-5"></span>nmMsgCycle Time

<span id="page-62-0"></span>nmNetwork Timeout

nmRepeat MessageTime

<span id="page-62-4"></span>nmUserData Length

nmUserData Offset

Nm

the time how long the CanNm shall stay in the Prepare Bus-Sleep Mode before transition into Bus-Sleep Mode

PhysicalChannel) this UdpNmCluster shall apply to.

false: Only NM PDUs with a Partial Network Information Bit (PNI) = true and containing a Partial Network request for this ECU trigger the standard RX indication handling

true: Every NM PDU triggers the standard RX indication

represents the UdpNmNode in the topology description.

node. It determines the start delay of the transmission.

Network Mode to Repeat Message State (true) or not

4

<span id="page-63-4"></span>**Table A.12: UdpNmCluster**

<span id="page-63-3"></span>Boolean 0..1 attr Specifies if Nm drops irrelevant NM PDUs.

TimeValue 0..1 attr Node specific time offset in the periodic transmission

Boolean 0..1 attr Specifies if NM performs an additional transition from

(false).

**Table A.13: UdpNmNode**

64 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

*Package* M2::AUTOSARTemplates::SystemTemplate::NetworkManagement

*Attribute Type Mult. Kind Note*

[EthernetCommunication](#page-56-1)

[Connector](#page-56-1)

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[NmNode](#page-58-2)*, *Referrable*

<span id="page-63-1"></span>TimeValue 0..1 attr Timeout for bus calm down phase in seconds. It denotes

shall take place.

0..1 ref Reference to the vlan (represented by the Ethernet

and thus keep the ECU awake

0..1 ref Reference to the CommunicationConnector that

Specified in seconds.

handling and keeps the ECU awake

*Class* **UdpNmCluster**

vlan EthernetPhysical

*Class* **UdpNmNode**

*Aggregated by [NmCluster](#page-57-0)*[.nmNode](#page-58-3)

Channel

*Note* Udp specific NM Node attributes.

nmWaitBus SleepTime

allNmMessages KeepAwake

communication Connector

<span id="page-63-2"></span>nmMsgCycle Offset

<span id="page-63-0"></span>nmPnHandle MultipleNetwork Requests

<span id="page-64-0"></span>**B Demands and constraints on Base Software**

This functional cluster defines no demands or constraints for the Base Software on which the AUTOSAR Adaptive Platform is running on (usually a POSIX-compatible

65 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

**(normative)**

operating system).

<span id="page-65-0"></span>**C Platform Extension Interfaces (normative)**

This functional cluster does not specify any Platform Extension Interfaces.

66 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-66-0"></span>**D Not implemented requirements**

sponding requirement specifications.

This functional cluster implements all functional requirements specified in the corre-

67 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-67-0"></span>**E History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**AUTOSAR Release R23-11 and R24-11**

<span id="page-67-2"></span>**E.1.1 Added Specification Items in R24-11**

<span id="page-67-3"></span>**E.1.2 Changed Specification Items in R24-11**

State

State

ChangeNotifier

ChangeNotifier

RequestedStateChangeNotifier

RequestedStateChangeNotifier

[\[SWS\\_ANM\\_01102\]](#page-53-3) Definition of API function ara::nm::NmException::NmException

[\[SWS\\_ANM\\_01105\]](#page-50-4) Definition of API function ara::nm::NmErrorDomain::NmErrorDomain

**Number Heading**

[\[SWS\\_ANM\\_00029\]](#page-26-1)

[\[SWS\\_ANM\\_01008\]](#page-41-5)

[\[SWS\\_ANM\\_01009\]](#page-45-2)

[\[SWS\\_ANM\\_01010\]](#page-44-1)

[\[SWS\\_ANM\\_01012\]](#page-43-2)

[\[SWS\\_ANM\\_01014\]](#page-43-3)

[\[SWS\\_ANM\\_01015\]](#page-45-3)

none

This chapter provides an overview of the history of constraints and specification items. Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-67-1"></span>**E.1 Constraint and Specification Item Changes between**

[\[SWS\\_ANM\\_01001\]](#page-41-4) Definition of API function ara::nm::NetworkHandle::NetworkHandle [\[SWS\\_ANM\\_01002\]](#page-40-2) Definition of API function ara::nm::NetworkHandle::~NetworkHandle [\[SWS\\_ANM\\_01003\]](#page-39-2) Definition of API function ara::nm::NetworkHandle::NetworkHandle [\[SWS\\_ANM\\_01004\]](#page-40-3) Definition of API function ara::nm::NetworkHandle::operator=

[\[SWS\\_ANM\\_01005\]](#page-38-4) Definition of API function ara::nm::NetworkHandle::NetworkHandle [\[SWS\\_ANM\\_01006\]](#page-39-3) Definition of API function ara::nm::NetworkHandle::operator=

[\[SWS\\_ANM\\_01007\]](#page-42-1) Definition of API function ara::nm::NetworkHandle::GetNetworkState

Definition of API function ara::nm::NetworkHandle::GetNetworkRequested

Definition of API function ara::nm::NetworkHandle::SetNetworkRequested

Definition of API function ara::nm::NetworkHandle::RegisterNetworkState

Definition of API function ara::nm::NetworkHandle::RegisterNetworkState

Definition of API function ara::nm::NetworkHandle::RegisterNetwork

Definition of API function ara::nm::NetworkHandle::RegisterNetwork

[\[SWS\\_ANM\\_01020\]](#page-37-6) Definition of API type ara::nm::NetworkHandle::NetworkStateChangeNotifier

5

68 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

4

**Table E.1: Changed Specification Items in R24-11**

[\[SWS\\_ANM\\_01108\]](#page-52-2) Definition of API function ara::nm::NmErrorDomain::ThrowAsException

[\[SWS\\_ANM\\_01107\]](#page-51-4) Definition of API function ara::nm::NmErrorDomain::Message

Configurable Namespace for Network Management

**Table E.2: Added Constraints in R24-11**

69 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

**Number Heading**

none

none

none

<span id="page-68-0"></span>**E.1.3 Deleted Specification Items in R24-11**

<span id="page-68-1"></span>**E.1.4 Added Constraints in R24-11**

<span id="page-68-2"></span>**E.1.5 Changed Constraints in R24-11**

<span id="page-68-3"></span>**E.1.6 Deleted Constraints in R24-11**

**Number Heading**

[\[SWS\\_ANM\\_-](#page-55-3) [CONSTR\\_-](#page-55-3) [00001\]](#page-55-3)

<span id="page-69-0"></span>**E.2 Constraint and Specification Item Changes between**

**AUTOSAR Release R22-11 and R23-11**

[\[SWS\\_ANM\\_01000\]](#page-37-5) Definition of API class ara::nm::NetworkHandle

[\[SWS\\_ANM\\_01001\]](#page-41-4) Definition of API function ara::nm::NetworkHandle::NetworkHandle [\[SWS\\_ANM\\_01002\]](#page-40-2) Definition of API function ara::nm::NetworkHandle::~NetworkHandle [\[SWS\\_ANM\\_01003\]](#page-39-2) Definition of API function ara::nm::NetworkHandle::NetworkHandle [\[SWS\\_ANM\\_01004\]](#page-40-3) Definition of API function ara::nm::NetworkHandle::operator=

[\[SWS\\_ANM\\_01005\]](#page-38-4) Definition of API function ara::nm::NetworkHandle::NetworkHandle [\[SWS\\_ANM\\_01006\]](#page-39-3) Definition of API function ara::nm::NetworkHandle::operator=

[\[SWS\\_ANM\\_01007\]](#page-42-1) Definition of API function ara::nm::NetworkHandle::GetNetworkState

Definition of API function ara::nm::NetworkHandle::GetNetworkRequested

Definition of API function ara::nm::NetworkHandle::SetNetworkRequested

Definition of API function ara::nm::NetworkHandle::RegisterNetworkState

Definition of API function ara::nm::NetworkHandle::UnregisterNetworkState

Definition of API function ara::nm::NetworkHandle::RegisterNetwork

Definition of API function ara::nm::NetworkHandle::UnregisterNetwork

Definition of API function ara::nm::NetworkHandle::RegisterNetwork

[\[SWS\\_ANM\\_01020\]](#page-37-6) Definition of API type ara::nm::NetworkHandle::NetworkStateChangeNotifier

5

70 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

Definition of API function ara::nm::NetworkHandle::RegisterNetworkState

<span id="page-69-1"></span>**E.2.1 Added Specification Items in R23-11**

State

State

ChangeNotifier

ChangeNotifier

ChangeNotifier

[\[SWS\\_ANM\\_01100\]](#page-52-3) Definition of API class ara::nm::NmException [\[SWS\\_ANM\\_01101\]](#page-49-3) Definition of API class ara::nm::NmErrorDomain

RequestedStateChangeNotifier

RequestedStateChangeNotifier

RequestedStateChangeNotifier

[\[SWS\\_ANM\\_01102\]](#page-53-3) Definition of API function ara::nm::NmException::NmException

[\[SWS\\_ANM\\_01104\]](#page-50-5) Definition of API type ara::nm::NmErrorDomain::Exception

[\[SWS\\_ANM\\_01103\]](#page-49-4) Definition of API type ara::nm::NmErrorDomain::Errc

**Number Heading**

[\[SWS\\_ANM\\_00052\]](#page-30-7) [\[SWS\\_ANM\\_00053\]](#page-30-4) [\[SWS\\_ANM\\_00054\]](#page-31-2) [\[SWS\\_ANM\\_00056\]](#page-30-5) [\[SWS\\_ANM\\_00095\]](#page-28-2)

[\[SWS\\_ANM\\_01008\]](#page-41-5)

[\[SWS\\_ANM\\_01009\]](#page-45-2)

[\[SWS\\_ANM\\_01010\]](#page-44-1)

[\[SWS\\_ANM\\_01011\]](#page-47-5)

[\[SWS\\_ANM\\_01012\]](#page-43-2)

[\[SWS\\_ANM\\_01013\]](#page-46-1)

[\[SWS\\_ANM\\_01014\]](#page-43-3)

[\[SWS\\_ANM\\_01015\]](#page-45-3)

4

[\[SWS\\_ANM\\_01105\]](#page-50-4) Definition of API function ara::nm::NmErrorDomain::NmErrorDomain

[\[SWS\\_ANM\\_01108\]](#page-52-2) Definition of API function ara::nm::NmErrorDomain::ThrowAsException

[\[SWS\\_ANM\\_01358\]](#page-38-5) Definition of API enum ara::nm::NetworkHandle::NetworkStateType

**Table E.3: Added Specification Items in R23-11**

**Table E.4: Changed Specification Items in R23-11**

**Table E.5: Deleted Specification Items in R23-11**

71 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

[\[SWS\\_ANM\\_01106\]](#page-51-3) Definition of API function ara::nm::NmErrorDomain::Name [\[SWS\\_ANM\\_01107\]](#page-51-4) Definition of API function ara::nm::NmErrorDomain::Message

[\[SWS\\_ANM\\_01109\]](#page-48-4) Definition of API function ara::nm::GetNmDomain [\[SWS\\_ANM\\_01110\]](#page-48-5) Definition of API function ara::nm::MakeErrorCode

[\[SWS\\_ANM\\_01111\]](#page-47-4) Definition of API enum ara::nm::NmErrc

<span id="page-70-0"></span>**E.2.2 Changed Specification Items in R23-11**

[\[SWS\\_ANM\\_00090\]](#page-33-6) Communication Shutdown [\[SWS\\_ANM\\_00094\]](#page-29-5) Immediate Nm Transmissions

<span id="page-70-1"></span>**E.2.3 Deleted Specification Items in R23-11**

**Number Heading**

[SWS\_ANM\_00093] [SWS\_ANM\_91000] [SWS\_ANM\_91001]

**Number Heading**

**Number Heading**

[\[SWS\\_ANM\\_00022\]](#page-25-1) [\[SWS\\_ANM\\_00029\]](#page-26-1) [\[SWS\\_ANM\\_00051\]](#page-30-6) [\[SWS\\_ANM\\_00062\]](#page-20-1) [\[SWS\\_ANM\\_00070\]](#page-23-2) [\[SWS\\_ANM\\_00083\]](#page-18-2) [\[SWS\\_ANM\\_00084\]](#page-18-3) [\[SWS\\_ANM\\_00086\]](#page-18-0)

<span id="page-71-0"></span>**E.3 Constraint and Specification Item Changes between**

**Table E.6: Changed Specification Items in R22-11**

**Table E.7: Deleted Specification Items in R22-11**

72 of 72 Document ID 898: AUTOSAR\_AP\_SWS\_NetworkManagement

**AUTOSAR Release R21-11 and R22-11**

<span id="page-71-1"></span>**E.3.1 Added Specification Items in R22-11**

<span id="page-71-2"></span>**E.3.2 Changed Specification Items in R22-11**

<span id="page-71-3"></span>**E.3.3 Deleted Specification Items in R22-11**

**Number Heading**

**Number Heading**

<span id="page-71-4"></span>**E.3.4 Added Constraints in R22-11**

<span id="page-71-5"></span>**E.3.5 Changed Constraints in R22-11**

<span id="page-71-6"></span>**E.3.6 Deleted Constraints in R22-11**

[SWS\_ANM\_00004] [SWS\_ANM\_00028]

none

none

none

[\[SWS\\_ANM\\_00055\]](#page-31-3) [\[SWS\\_ANM\\_00083\]](#page-18-2) [SWS\_ANM\_00093] [SWS\_ANM\_91000] [SWS\_ANM\_91001]

none