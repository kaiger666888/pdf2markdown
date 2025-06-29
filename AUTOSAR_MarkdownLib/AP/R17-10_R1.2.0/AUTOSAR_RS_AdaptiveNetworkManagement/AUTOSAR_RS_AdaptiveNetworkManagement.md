Requirements on Network Management for Adaptive

Platform

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

• Initial Release

**Document Title**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 855

**Document Status** Final

**Part of Standard Release** 17-10

2017-10-27 17-10

1 of 31

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 31

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Requirements Specification](#page-6-0) 7

[5 Requirements Tracing](#page-28-0) 29

[6 References](#page-30-0) 31

— AUTOSAR CONFIDENTIAL —

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

[6.1 Deliverables of AUTOSAR](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . 31

[4.1 Functional Requirements](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.1.1 Configuration](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.1.2 Initialization](#page-6-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.1.3 Normal Operation](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.1.4 Fault Operation](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.1.5 Gateway Operation](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . 17 [4.1.6 Partial Networking](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.2 Non-Functional Requirements \(Qualities\)](#page-21-0) . . . . . . . . . . . . . . . . . 22 [4.2.1 Timing Requirements](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . 22 [4.2.2 Resource Usage](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [4.2.3 Hardware independency](#page-24-0) . . . . . . . . . . . . . . . . . . . . 25 [4.3 CAN Specific Requirements](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . 25 [4.3.1 Resource Usage](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [4.3.2 Transmission Confirmation](#page-25-0) . . . . . . . . . . . . . . . . . . . 26 [4.3.3 Partial Networking](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . 26

**Table of Contents**

3 of 31

This document specifies requirements on the AUTOSAR Network Management.

• Gateway and Interoperability of Network Management between NM-clusters.

The communication system where NM is applicable has to support a "bus sleep" mode. That means that the transceiver of the communication system can switch to a low power mode and can be switched again to full power mode by (specific) bus traffic

— AUTOSAR CONFIDENTIAL —

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

<span id="page-3-0"></span>**1 Scope of Document**

and/or application.

4 of 31

The requirements apply on following functional entities:

• Network Management coordinating a particular NM-cluster.

• Network Management bus specifics for a particular bus.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-30-2), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-30-2), chapter Support

— AUTOSAR CONFIDENTIAL —

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

<span id="page-4-0"></span>**2 Conventions to be used**

Traceability.

for Traceability.

5 of 31

The acronyms and abbreviations used in this document are already included in the

— AUTOSAR CONFIDENTIAL —

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

AUTOSAR Glossary [\[2\]](#page-30-3).

6 of 31

<span id="page-6-4"></span>**[RS\_Nm\_00150] Specific functions of the Network Management shall be config-**

**Use Case:** The following functions of the Network Management shall be config-

[\[RS\\_Nm\\_00052\]](#page-11-0), [\[RS\\_Nm\\_02509\]](#page-11-1)

- Detection of present nodes (on/off) – [\[RS\\_Nm\\_00153\]](#page-12-0)

- NM Coordination support (on/off) – [\[RS\\_Nm\\_02514\]](#page-16-1)

- Bus load reduction (on/off) – [\[RS\\_Nm\\_00142\]](#page-22-1)

- Sending node identifier (on/off) – [\[RS\\_Nm\\_02505\]](#page-12-1) - Receiving node identifier (on/off) – [\[RS\\_Nm\\_02506\]](#page-13-0)

- Bus Keep Awake Services (on/off) – [\[RS\\_Nm\\_00047\]](#page-9-0) - Partial Networking extensions (on/off) – [\[RS\\_Nm\\_02517\]](#page-17-1)

timeout – [\[RS\\_Nm\\_02525\]](#page-21-2) and [\[RS\\_Nm\\_02526\]](#page-21-3)

<span id="page-6-5"></span>**[RS\_Nm\_00151] The Network Management algorithm shall allow any node to in-**

— AUTOSAR CONFIDENTIAL —

- Notification that all other ECUs are (no more) ready to sleep (i.e. Remote Sleep Indication (Cancellation)) (on/off) –

- User data support (on/off) – [\[RS\\_Nm\\_02503\]](#page-11-2), [\[RS\\_Nm\\_02504\]](#page-11-3)

- Immediate Transmission Confirmation (on/off) – [\[RS\\_Nm\\_02510\]](#page-25-2) - Configurable Role In Cluster Shutdown (on/off) – [\[RS\\_Nm\\_02511\]](#page-13-1)

- EIRA (External and Internal Requests Aggregated) reset timer

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

<span id="page-6-0"></span>**4 Requirements Specification**

urable:

<span id="page-6-1"></span>**4.1 Functional Requirements**

<span id="page-6-2"></span>**4.1.1 Configuration**

**Type:** Valid

**Rationale:** Scalability

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

<span id="page-6-3"></span>**4.1.2 Initialization**

7 of 31

**Type:** Valid

**Use Case:** Configuration of ECU SW

**tegrate into an already running NM cluster** d

**urable** d

c) nodes that have been connected to a running vehicle network (e.g.

munication system, independent of the presence of NM (NM initialized or

realized using a limited number of predefined NM states and NM transitions. The events triggering the transitions between states and the actions taken on these transitions may be protocol specific. A bus sleep mode shall be supported for each protocol. NM shall be executable on asynchronous communication systems (e.g. CAN) as well as on synchronous communication systems (e.g. FlexRay), and also on any other types of communication systems which are in the scope of Autosar.

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

**Description:** The Network Management algorithm shall allow any node to integrate

<span id="page-7-1"></span>**[RS\_Nm\_00043] NM shall not prohibit bus traffic with NM not being initialized** d

**Description:** It shall be possible that software modules are enabled to access the com-

**Rationale:** Initialization delays or errors of NM shall not prohibit the communication

<span id="page-7-2"></span>**[RS\_Nm\_00044] The NM shall be applicable to different types of communication systems which are in the scope of Autosar and support a bus sleep mode.** d

**Description:** Network management mechanisms for each supported protocol shall be

— AUTOSAR CONFIDENTIAL —

b) nodes that have recovered from fault state

into an already running NM cluster.

a) Late nodes

by service)

of application software. **Use Case:** ECU without NM or NM starts later (see rationale)

**Rationale:** Integration of

**Use Case:** See rationale **Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

8 of 31

<span id="page-7-0"></span>**4.1.3 Normal Operation**

**Type:** Valid

**Type:** Valid

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

not).

ed. For energy consumption, all ECUs have to be able to switch into a low power mode. Therefore, network management is necessary for all communication systems. To facilitate understanding, NM shall be con-

either by extending/modifying an existing bus-specific NM or by introducing a Complex Device Driver (CDD) which uses the generic interfaces of

Support for running both one of the AUTOSAR-NM and a non AUTOSAR-

The actual extensions or bus-specific NMs or CDDs is not specified by

ed. Therefore, ECUs might be connected to multiple communication channels (e.g. 2 CAN clusters, 1 FlexRay cluster, etc.). Not in all cases all channels have to be in full power mode. Because of that, each

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

channel has to be able to be started up or shut down separately.

**Rationale:** In today's cars, multiple different communication systems are implement-

structed from a common set of state definitions.

<span id="page-8-0"></span>**[RS\_Nm\_02515] NM shall offer a generic possibility to run other NMs than the**

**Description:** Support for managing a non AUTOSAR-NM based network shall be done

**Use Case:** Running OSEK-NM or another Legacy-NM on one of the networks.

<span id="page-8-1"></span>**[RS\_Nm\_00045] NM shall provide services to coordinate shutdown of NM-**

**Description:** NM has to provide services to coordinate shutdown of NM-clusters inde-

**Rationale:** In today's cars, multiple different communication systems are implement-

— AUTOSAR CONFIDENTIAL —

pendently of each other.

**Use Case:** Gateways with more than one bus

NM on a single network shall be done the same way.

**Use Case:** ECU with CAN and FlexRay

the NM.

AUTOSAR.

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

**Type:** Valid

**Rationale:** - -

**Applies to:** CP **Dependencies:** - - **Supporting Material:** - -

**Type:** Valid

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

<span id="page-8-2"></span>c*[\(RS\\_Main\\_00420\)](#page-28-1)*

9 of 31

**clusters independently of each other** d

c*[\(RS\\_Main\\_00190\)](#page-28-2)*

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

**AUTOSAR-NMs** d

the different NM modes (especially sleep and wake-up/keep awake).

started-up (e.g. if the car is started). Because of that NM has to provide services to start up NM of all nodes connected to a NM-cluster at any point in time. The point in time can not be calculated offline, therefore

Note regarding FlexRay networks: Under certain circumstances, a shutdown may be required before a startup can occur. In this situation sub-

connected to power supply). ECUs connected to clamp 15 (nodes power supplied through some power relay) have to be treated separately, due to the fact that they cannot be started-up at any point in time. Note: "Passive Nodes" are not able to initiate a start-up of a NM-cluster, but they are able to be woken up if any other node initiates a start-up. Please

any point in time after the NM has been initialized, that it requests to keep the bus awake and at any other point in time want to cancel this request. These bus keep awake services shall not be available for nodes configured to not contribute to the cluster shutdown decision, refer

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

Enable the NM Coordinator to control multiple bus-specific NMs.

**[RS\_Nm\_02513] NM shall provide functionality which enables upper layers to**

**Description:** NM shall provide an interface which enable upper layers to coordinate

<span id="page-9-1"></span>**[RS\_Nm\_00046] It shall be possible to trigger the startup of all Nodes at any Point**

**Description:** At a specific point in time all nodes connected to NM-cluster have to be

this service has to be accessible at any time.

**Rationale:** All nodes means all nodes connected to clamp 30 (nodes permanently

<span id="page-9-0"></span>**[RS\_Nm\_00047] NM shall provide a service to request to keep the bus awake and**

**Description:** The application implemented on one ECU must be enabled to signal at

— AUTOSAR CONFIDENTIAL —

stantial delays may occur.

refer [\[RS\\_Nm\\_02511\]](#page-13-1) **Rationale:** Driver enters the car and wants to start the engine.

[\[RS\\_Nm\\_02511\]](#page-13-1)

**Rationale:** Enable control of NM from the upper layers.

NM Coordinator

**Supporting Material:** Related requirement [\[RS\\_Nm\\_02512\]](#page-14-1)

**control the sleep mode.** d

**Type:** Valid

**Rationale:** Control of NM

**Applies to:** AP, CP **Dependencies:** - -

**Type:** Valid

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

**a service to cancel this request.** d

**Type:** Valid

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

10 of 31

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

**in Time** d

cation, NM shall indicate to put the communication controller into sleep

<span id="page-10-0"></span>**[RS\_Nm\_00048] NM shall put the communication controller into sleep mode if**

**Description:** If no Application/ECU connected to a NM-cluster requires bus communi-

**Description:** The NM shall provide an interface to retrieve information about the cur-

**Rationale:** The application shall be able to get NM state information by accessing

<span id="page-10-2"></span>**[RS\_Nm\_00051] NM shall inform application when NM state changes occur.** d

**Rationale:** Applications shall be enabled to react on state changes.

esting.

**Description:** NM shall provide an interface, which can be used by applications to get informed when specific NM state changes occur.

**Use Case:** Especially the transition to sleep state to switch off transceiver is inter-

— AUTOSAR CONFIDENTIAL —

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

specific interfaces of NM. The NM state reflects the state of the bus.

**Rationale:** Basic NM functionality

**Use Case:** See Rationale

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

**there is no bus communication** d

mode.

<span id="page-10-1"></span>**[RS\_Nm\_00050] The NM shall provide the current state of NM** d

rent state of NM.

**Rationale:** Basic NM functionality

**Use Case:** See Rationale

**Dependencies:** [\[RS\\_Nm\\_00047\]](#page-9-0)

**Applies to:** AP, CP

**Supporting Material:** - -

**Type:** Valid

**Use Case:** See Rationale

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

**Type:** Valid

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

11 of 31

**Type:** Valid

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

<span id="page-11-0"></span>**[RS\_Nm\_00052] The NM interface shall signal to the application that all other**

**Description:** NM shall provide an interface, which signals to an application that all other applications/ECUs are ready for sleep.

**Use Case:** Internal check in the application if ECU unintentionally keeps the bus

<span id="page-11-1"></span>**[RS\_Nm\_02509] The NM interface shall signal to the application that at least one**

**Description:** NM shall provide an interface, which signals to an application that at least

<span id="page-11-2"></span>**[RS\_Nm\_02503] The NM API shall optionally give the possibility to send user**

**Description:** The NM API shall optionally give the possibility to set the user data that

— AUTOSAR CONFIDENTIAL —

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

**Rationale:** Exchange of system relevant information within the network.

**Use Case:** Distribution of wakeup-reason in the network.

may be attached to every NM message sent on the bus. NM shall guarantee data consistency for the write operation.

**Rationale:** Notification that a bus is kept awake if necessary. **Use Case:** Identification of the last node that keeps the bus awake.

one other applications/ECUs is not ready for sleep anymore.

External network management gateway coordination.

External network management coordination.

**Rationale:** Prohibition of unintentional keep awake.

awake.

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

**ECUs are ready to sleep.** d

**Type:** Valid

**Applies to:** AP, CP

**Supporting Material:** - -

**Type:** Valid

**Applies to:** AP, CP

**Supporting Material:** - -

**Type:** Valid

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

<span id="page-11-3"></span>c*[\(RS\\_Main\\_00420\)](#page-28-1)*

**data** d

12 of 31

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

**Dependencies:** [\[RS\\_Nm\\_02509\]](#page-11-1)

**ECU is not ready to sleep anymore.** d

**Dependencies:** [\[RS\\_Nm\\_00052\]](#page-11-0)

**[RS\_Nm\_02504] The NM API shall optionally give the possibility to get user data**

**Description:** The NM API shall optionally give the possibility to get the user data that may be included in a received NM message.

<span id="page-12-0"></span>**[RS\_Nm\_00153] The Network Management shall optionally provide a possibility**

**Description:** The Network Management shall optionally provide a possibility to detect

nodes, on request, send their NM-related data.

**Use Case:** The Vehicle State Management can use this information to check the

<span id="page-12-2"></span>**[RS\_Nm\_02508] Every node shall have associated with it a node identifier that is**

**Description:** Every node shall have associated with it a node identifier that is unique

— AUTOSAR CONFIDENTIAL —

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

nodes that are currently present on the bus. It shall be possible that

This feature is statically configurable(available or not)(see

Comment: This function is only needed in master ECUs (e.g. head unit,

**Rationale:** Exchange of system relevant information within the network.

**Use Case:** Distribution of wakeup-reason in the network.

[\[RS\\_Nm\\_00150\]](#page-6-4)).

in the NM-cluster. **Rationale:** Avoidance of node misidentification.

**Use Case:** Identification of the last node that keeps the bus awake. Detection of present nodes.

central body controller, ...) **Rationale:** For diagnostics purposes and configuration checks.

completeness of the network.

NM shall guarantee data consistency for the read operation.

d

**Type:** Valid

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

**to detect present nodes** d

**Type:** Valid

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

**unique in the NM-cluster** d

**Type:** Valid

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

<span id="page-12-1"></span>c*[\(RS\\_Main\\_00420\)](#page-28-1)*

13 of 31

**[RS\_Nm\_02505] The NM shall optionally set the local node identifier to the NM-**

**Description:** The NM shall optionally set the local node identifier to the NM-message.

<span id="page-13-0"></span>**[RS\_Nm\_02506] The NM API shall give the possibility to read the source node**

**Description:** The NM API shall give the possibility to read the source node identifier

<span id="page-13-1"></span>**[RS\_Nm\_02511] It shall be possible to configure the Network Management of a**

**Description:** It shall be possible to configure the Network Management of a node so

**Rationale:** Eliminating unnecessary communication reduces bus and buffer over-

— AUTOSAR CONFIDENTIAL —

that it cannot contribute to the cluster shutdown decision.

required to shut down in a manner consistent with the others.

Specifically, it shall be possible to configure some nodes of a cluster so that they are not able to broadcast the information used by other nodes to trigger shutdown, i.e., they have no NM-related communication defined

Such nodes shall not be capable of keeping the bus awake, but they are

head. Allowing shutdown to be controlled by a subset of the cluster's nodes enables the possibility that only fault tolerant nodes control shutdown. However, these nodes shall be otherwise capable of normal com-

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

**Rationale:** Exchange of system relevant information within the network. **Use Case:** Identification of the last node that keeps the bus awake. Detection of present nodes.

node identifier.

for the node.

munication.

guarantee data consistency for the read operation.

of the sender from the most recently received NM message. NM shall

Note: This NM API is optional, since it is optional to send the source

**Rationale:** Exchange of system relevant information within the network. **Use Case:** Identification of the last node that keeps the bus awake. Detection of present nodes.

**message** d

**Type:** Valid

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

**identifier of the sender** d

**Type:** Valid

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

**node in Cluster Shutdown** d

**Type:** Valid

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

14 of 31

cluster can be configured so that only dual channel nodes influence the shutdown. This ensures that all shutdown votes are replicated on across channels even though some nodes are only connected to one channel, thus making the decision process robust against the loss of a channel.

the COM Manager is not allowed to request keeping the bus awake.

**Use Case:** In a dual channel FlexRay cluster with some single channel nodes, the

**Dependencies:** In order to avoid inconsistencies between the NM and the COM Manager,

<span id="page-14-3"></span>**[RS\_Nm\_02536] NM shall provide an interface which triggers the transition to the**

**Description:** NM shall provide an interface which triggers the transition to the Network Mode without keeping the network awake. **Rationale:** A node has to participate to the network management without actively

<span id="page-14-1"></span>**[RS\_Nm\_02512] The NM shall give the possibility to enable or disable the network management related communication configured for an active NM node** d

**Description:** The NM shall give the possibility to enable or disable the network man-

**Rationale:** Conformance to ISO 14229 CommunicationControl (28 hex) service

<span id="page-14-2"></span>**[RS\_Nm\_00053] NM on a node which is or become bus unavailable shall have a**

— AUTOSAR CONFIDENTIAL —

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

agement related communication configured for an active NM node. By default network management related communication shall be en-

requesting communication.

**Network Mode without keeping the network awake** d

**Use Case:** A bus wake-up occurs.

abled.

**Applies to:** AP, CP

**Supporting Material:** - -

**Type:** Valid

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

**Type:** Valid

**Supporting Material:** - -

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

<span id="page-14-0"></span>**4.1.4 Fault Operation**

**deterministic Behavior** d

15 of 31

**Use Case:** Diagnostics **Applies to:** AP, CP

**Dependencies:** [\[RS\\_Nm\\_02511\]](#page-13-1)

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

• If a bus becomes unavailable and the node is not ready to sleep,

• If a bus becomes unavailable and the node is ready to sleep, the

• If a bus is unavailable and the node changes its state to ready to

• If a bus is unavailable and the node changes its state to not ready to sleep, the NM shall not enter bus sleep mode by itself.

the NM shall not enter bus sleep mode by itself.

sleep, the NM shall enter bus sleep mode by itself.

NM shall enter bus sleep mode by itself.

**Description:** NM on a node which is or become bus unavailable shall react such that:

**Rationale:** Faults (transient and/or permanent) shall not cause non deterministic be-

The four rules in the description of [\[RS\\_Nm\\_00053\]](#page-14-2) will make sure that the NM of a node that is currently not in *bus sleep mode* will never enter *bus sleep mode* while the node itself is not ready to sleep. If the node itself is ready to sleep, the NM shall enter

[\[RS\\_Nm\\_00053\]](#page-14-2) does not apply for a node that is already in *bus sleep mode*. In addition, bus unavailability may be hard to check at that time since the bus is not used

<span id="page-15-0"></span>**[RS\_Nm\_00137] NM shall perform communication system error handling for er-**

**Description:** If bus errors of a specific bus on which NM is running have impact on the

— AUTOSAR CONFIDENTIAL —

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

Focus: bus errors, not protocol errors. Example: loss of NM message is handled.

NM behavior, the error handling must be performed by NM.

havior.

**Use Case:** Bus unavailability (Bus Off), Loss of NM messages

**Type:** Valid

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

c*[\(RS\\_Main\\_00011\)](#page-28-3)*

*bus sleep mode* on its own.

to communicate in bus sleep mode.

**Rationale:** Error handling **Use Case:** Communication loss

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

c*[\(RS\\_Main\\_00011\)](#page-28-3)*

16 of 31

**Type:** Valid

**rors that have impact on the NM behavior.** d

Note:

Each bus specific NM shall, by configuration, be part of 0 or 1 *NM Coor-*

NM shall provide functionality (*NM Coordination*) to coordinate the different NM modes (especially sleep and keep awake) on all networks in an *NM Coordination Cluster*, by performing a synchronized shutdown on all

The level of synchronization is determined by the configuration of the

Specifically, it shall be possible to perform *NM Coordination* for each *NM*

ality of the Generic NM Interface including Bus synchronization on demand. Bus Synchronization on demand allows for synchronization of an NM-cluster at an arbitrary point in time, meaning the NM-Timeout Timers

for an arbitrary point of time; in result, NM-Timeout Timers in all nodes of

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

<span id="page-16-1"></span>**[RS\_Nm\_02514] It shall be possible to group networks into** *NM Coordination*

**Description:** It shall be possible to group networks into *NM Coordination Clusters*.

shutdown synchronization algorithm.

of multiple NM clusters independently.

*Coordination Cluster* separately and independently. **Rationale:** It shall be possible to perform coordinated and/or synchronized shutdown

The definitions of *NM Coordination Cluster, NM Coordinator, Synchronize* and *Coordi-*

<span id="page-16-2"></span>**[RS\_Nm\_02516] All AUTOSAR NM instances shall support the NM Coordinator**

**Description:** All AUTOSAR NM instances shall support the NM Coordinator function-

**Rationale:** Bus synchronization on demand allows synchronization of a NM-cluster

— AUTOSAR CONFIDENTIAL —

the NM-cluster are restarted.

in all nodes of the NM-cluster are restarted simultaneously.

*dination Cluster*.

included networks.

**functionality including Bus synchronization on demand** d

<span id="page-16-3"></span>**[RS\_Nm\_02535] NM coordination on Nested Sub-Buses** d

<span id="page-16-0"></span>**4.1.5 Gateway Operation**

**Type:** Valid

**Use Case:** NM Coordinator

**Applies to:** CP **Dependencies:** - - **Supporting Material:** - -

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

*nate* are available in [\[2\]](#page-30-3).

**Type:** Valid

**Applies to:** CP **Dependencies:** - - **Supporting Material:**

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

17 of 31

**Use Case:** NM Coordinator

Note:

*Clusters* d

level of bus hierarchy, when shutting down coordinated busses. There is

of more than one bus if an ECU exists which is connected to the busses which are to be coordinated. The functionality is included in the NmIf

1. If a sub-bus exists on a coordinated bus, which is connected by a gateway, this sub-bus can currently not be added to the list of coordinated busses, because the algorithm only handles one level. As a result, a coordinated bus may shut down, but connected sub busses may still be

2. The functionality is not reliable, because, if the coordinating ECU fails, the busses will no longer be coordinated and act on their own; that is, they will – if no node is active – shut down independently. This concept

on one of the coordinated busses shall be forwarded to other busses of

**Description:** Extent the existing algorithm in a way that it allows to coordinate a second

no limitation of hierarchy levels with this concept. **Rationale:** The network management stack allows to have a coordinated shutdown

module. However, there are currently two limitations

**Type:** Valid

active.

**Use Case:** Nested Gateways

**Applies to:** CP **Dependencies:** - - **Supporting Material:**

**Type:** Valid

**Applies to:** CP **Dependencies:** - - **Supporting Material:**

<span id="page-17-0"></span>**4.1.6 Partial Networking**

**Type:** Valid

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

**Ethernet** d

18 of 31

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

**down** d

intent to fix these shortcomings.

<span id="page-17-2"></span>**[RS\_Nm\_02537] The NM Coordinator shall be able to abort the coordinated shut-**

**Description:** As long as the coordinated shutdown is not completed, a network request

**Use Case:** Internal or external communication request during coordinated shutdown

<span id="page-17-1"></span>**[RS\_Nm\_02517] <Bus>Nm shall support Partial Networking on CAN, FlexRay and**

**Description:** <Bus>Nm shall support Partial Networking on CAN, FlexRay and Ether-

— AUTOSAR CONFIDENTIAL —

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

this Coordination cluster. **Rationale:** The state of all coordinated busses shall be the same

of busses.

net.

protocol <Bus>, to reduce the power consumption of <Bus> communica-

**Rationale:** It is necessary to implement complete partial network support on the bus

• Shutting down of seat control functions • Shutting down of park assistant functions

• Shutting down of Electric Park Brake (EPB)

tion domains.

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

**Type:** Valid

**Use Case:** - - **Applies to:** AP, CP

**Supporting Material:** - -

**Type:** Valid

**Rationale:** - - **Use Case:** - - **Applies to:** AP, CP

**Dependencies:** [\[RS\\_Nm\\_02517\]](#page-17-1)

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

**Information) bit.** d

19 of 31

**Dependencies:** [\[RS\\_Nm\\_02517\]](#page-17-1)

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

Note:

**Use Case:** The power consumption can be reduced by e.g

• Hazard flashers

The definitions of *Partial Networking* is available in more details in [\[3\]](#page-30-4).

<span id="page-18-0"></span>**[RS\_Nm\_02518] <Bus>Nm shall be able to distinguish between NM Messages** d

**Short Description:** <Bus>Nm shall be able to distinguish between an NM message without

**Description:** If Partial Networking is supported, NM shall distinguish between NM

**Rationale:** This is required to assure the compatibility between carry over parts from

<span id="page-18-1"></span>**[RS\_Nm\_02519] The NM Control Bit Vector shall contain a PNI (Partial Network**

**Description:** The NM Control Bit Vector shall contain a PNI (Partial Network Informa-

— AUTOSAR CONFIDENTIAL —

0: NM message does not contain PN request information 1: NM message contains PN request information (PNI)

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

tion) bit with the following meaning:

NM message with PN PNI contained in the NM user data.

PN request information (PNI = Partial Network Information Bit) and an

message without PN request information and NM message with PN PNI.

current vehicle platforms and validECUs with Partial Networking. Current

ECUs may not send NM messages with PN request information

<span id="page-19-0"></span>**[RS\_Nm\_02520] <Bus>Nm shall evaluate the PNI bit in the NM message** d

**Description:** NM shall evaluate the PNI bit in the NM message; If PNI bit is Set, the

<span id="page-19-1"></span>**[RS\_Nm\_02521] <Bus>Nm shall set the PNI bit for requesting Partial Network**

**Description:** While sending NM message, NM will set the PNI bit to request partial

<span id="page-19-2"></span>**[RS\_Nm\_02527] <Bus>Nm shall implement a filter algorithm dropping all NM**

**Description:** <Bus>Nm shall implement a filter algorithm dropping all NM messages

— AUTOSAR CONFIDENTIAL —

request information included with <Bus>Nm.

that are not relevant for the ECU. The algorithm uses the Partial Network

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

networking functionality.

partial networking information shall be evaluated from the message.

**Supporting Material:** - -

**Type:** Valid

**Rationale:** - - **Use Case:** - - **Applies to:** AP, CP

**Supporting Material:** - -

**Type:** Valid

**Rationale:** - - **Use Case:** - - **Applies to:** AP, CP

**Supporting Material:** - -

**Type:** Valid

**Rationale:** - - **Use Case:** - - **Applies to:** AP, CP

**Supporting Material:** - -

<span id="page-19-3"></span>c*[\(RS\\_Main\\_00420\)](#page-28-1)*

20 of 31

**Dependencies:** [\[RS\\_Nm\\_02517\]](#page-17-1)

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

**functionality** d

**Dependencies:** [\[RS\\_Nm\\_02517\]](#page-17-1)

**Dependencies:** [\[RS\\_Nm\\_02517\]](#page-17-1)

**messages that are not relevant for the ECU** d

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

**[RS\_Nm\_02528] <Bus>Nm shall provide a service which allows for spontaneous**

**Description:** <Bus>Nm shall provide a service which allows for spontaneous sending

**Rationale:** A PN request originating from the ECU needs to be sent out as fast as

<span id="page-20-0"></span>**[RS\_Nm\_02522] <Bus>Nm shall calculate the combined partial network request**

**Description:** NM shall calculate the combined partial network request status EIRA (Ex-

<span id="page-20-1"></span>**[RS\_Nm\_02523] <Bus>Nm shall calculate the status of the external partial net-**

**Description:** <Bus>Nm shall calculate the status of the external partial network re-

<span id="page-20-2"></span>**[RS\_Nm\_02524] <Bus>Nm shall communicate EIRA and ERA requests to the up-**

— AUTOSAR CONFIDENTIAL —

stant for resetting ERA requests.

ternal and Internal Requests Aggregated) for each partial network relevant to the ECU. The calculation shall use a configurable time constant

quests ERA (External Requests Aggregated) for each partial network relevant to the ECU. The calculation shall use a configurable time con-

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

of NM messages.

possible to avoid long latency

for resetting EIRA requests

**sending of NM messages.** d

**Type:** Valid

**Use Case:** - - **Applies to:** AP, CP

**Supporting Material:** - -

**Type:** Valid

**Rationale:** - - **Use Case:** - - **Applies to:** AP, CP

**Supporting Material:** - -

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

**work requests ERA** d

**Type:** Valid

**Rationale:** - - **Use Case:** - - **Applies to:** AP, CP

**Supporting Material:** - -

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

**per layers** d

21 of 31

**Dependencies:** [\[RS\\_Nm\\_02517\]](#page-17-1)

**Dependencies:** [\[RS\\_Nm\\_02517\]](#page-17-1)

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

**status EIRA** d

**Dependencies:** [\[RS\\_Nm\\_02517\]](#page-17-1)

**Description:** <Bus>NM shall communicate calculated EIRA and ERA requests to the

<span id="page-21-2"></span>**[RS\_Nm\_02525] <Bus>Nm shall support channel-specific configuration for ERA**

<span id="page-21-3"></span>**[RS\_Nm\_02526] <Bus>Nm shall support a global configuration for EIRA over all**

**Description:** <Bus>Nm shall support a global configuration for EIRA over all channels

<span id="page-21-4"></span>**[RS\_Nm\_00054] There shall be a deterministic time from the point where all n-**

— AUTOSAR CONFIDENTIAL —

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

**odes agree to go to bus sleep to the point where bus is switched off.** d

**Description:** <Bus>Nm shall support channel-specific configuration for ERA

**Type:** Valid

**Rationale:** - - **Use Case:** - - **Applies to:** AP, CP

**Supporting Material:** - -

**Type:** Valid

**Rationale:** - - **Use Case:** - - **Applies to:** CP

**Supporting Material:** - -

**Type:** Valid

**Rationale:** - - **Use Case:** - - **Applies to:** AP, CP

**Supporting Material:** - -

<span id="page-21-1"></span>**4.2.1 Timing Requirements**

**Type:** Valid

22 of 31

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

**channels** d

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

d

**Dependencies:** [\[RS\\_Nm\\_02517\]](#page-17-1)

**Dependencies:** [\[RS\\_Nm\\_02517\]](#page-17-1)

**Dependencies:** [\[RS\\_Nm\\_02517\]](#page-17-1)

<span id="page-21-0"></span>**4.2 Non-Functional Requirements (Qualities)**

upper layers

on shutting down a communication system and the point in time when the communication system is really shutting down, has to be deterministic (guarantee of min time and max time). This time must be statically

**Description:** The time required from the point in time when the NM of each ECU agree

**Rationale:** Determinism of network behavior, guarantee of synchronized sleep-

<span id="page-22-1"></span>**[RS\_Nm\_00142] NM shall guarantee an upper limit for the bus load generated by**

**Description:** NM shall not exceed a specified upper limit of bus load. This bus load

**Use Case:** Avoid solution like in OSEK NM 2.5.3: alive messages after bus wakeup

**Description:** The bus load caused by NM shall be predictable. The bus load for normal

<span id="page-22-3"></span>**[RS\_Nm\_00144] NM shall support communication clusters of up to 64 ECUs** d

— AUTOSAR CONFIDENTIAL —

operation (no error occurred) has to be specified or calculable (depen-

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

Example: 3% in normal operation, 6% Bus load peak.

configurable per cluster.

has to be specified.

<span id="page-22-2"></span>**[RS\_Nm\_00143] The bus load caused by NM shall be predictable.** d

dent on the timing).

**Use Case:** Prediction of bus load for NM on the specific bus

mode.

**Use Case:** See Rationale

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

c*[\(RS\\_Main\\_00340\)](#page-28-4)*

**NM itself.** d

<span id="page-22-0"></span>**4.2.2 Resource Usage**

**Type:** Valid

**Rationale:** Determinism

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

**Type:** Valid

**Rationale:** Predictability

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

c*[\(RS\\_Main\\_00200\)](#page-28-5)*

c*[\(RS\\_Main\\_00200\)](#page-28-5)*

23 of 31

**Description:** Communication clusters of up to 64 ECUs / controllers shall be supported

<span id="page-23-1"></span>**[RS\_Nm\_00145] On a properly configured node, NM shall tolerate a loss of a**

**Description:** On a properly configured node, NM shall tolerate a loss of a predefined

losses have to be described in the specification. **Rationale:** Robustness: There shall be no need for NM to receive every NM mes-

<span id="page-23-2"></span>**[RS\_Nm\_00146] The NM shall tolerate a time jitter of NM messages in one or**

**Description:** The NM shall tolerate a time jitter of NM messages in one or more ECUs.

**Description:** The algorithm of NM shall not rely on processor specific mechanisms. It shall be realizable on every processor architecture.

— AUTOSAR CONFIDENTIAL —

The limitations of the jitter have to be described in the specification.

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

the NM behaviour. **Use Case:** Loss of NM-message(s) must be tolerated

**Use Case:** Jitter of NM-message(s) must be tolerated

<span id="page-23-0"></span>**[RS\_Nm\_00147] The NM algorithm shall be processor independent.** d

**Use Case:** Usage of NM on different processor architectures

number of NM messages. The limitations of the number of message

sage. A loss of one message (in case of bursts) shall have no impact on

**Type:** Valid

**Rationale:** Flexibility **Use Case:** See Rationale

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

**Type:** Valid

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

**Type:** Valid

**Rationale:** Robustness

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

**Type:** Valid

**Rationale:** Re-use

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

24 of 31

**more ECUs** d

**predefined number of NM messages** d

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

by NM.

<span id="page-24-4"></span>**[RS\_Nm\_00154] The Network Management API shall be independent from the**

**Description:** The Network Management API shall be independent from the communication bus i.e. equal for CAN and FlexRay.

**Use Case:** Usage of NM on different types of bus; only one interface independent of

<span id="page-24-3"></span>**[RS\_Nm\_00148] The specification and implementation shall be split-up into a communication system independent and communication system dependent**

**Description:** The specification and implementation shall be split-up into a communi-

**Use Case:** CAN NM Software Architecture (AUTOSAR SC decision from Apr 25th,

— AUTOSAR CONFIDENTIAL —

munication system abstraction).

cation system independent and communication system dependent parts (the communication system dependent parts shall be based on the com-

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

**Rationale:** Common, standardized interface to upper layers.

the underlying bus architecture.

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

<span id="page-24-0"></span>**4.2.3 Hardware independency**

**Type:** Valid

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

<span id="page-24-1"></span>**4.3 CAN Specific Requirements**

c*[\(RS\\_Main\\_00130\)](#page-28-6)*

**communication bus** d

c*[\(RS\\_Main\\_00140\)](#page-28-7)*

<span id="page-24-2"></span>**4.3.1 Resource Usage**

**Type:** Valid

**Rationale:** Re-use

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

2006).

**parts** d

25 of 31

mission confirmation is generated at the transmission request to the CAN

sign tool, the actual transmit confirmation to inform the Nm about a successful transmission can be regarded as redundant. Since the maximum arbitration time is known it is acceptable to immediately raise the confir-

Moreover, implementation of superfluous actual transmission confirmation in such a system only for one NM message would mean a significant performance loss regarding the execution time of the overall CAN Inter-

on the bus is the wakeup frame. This requirement will be implemented in

er with the partial networking extensions. These transceivers only wake

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

face/Driver layer making the calculated time schedule inefficient.

<span id="page-25-2"></span>**[RS\_Nm\_02510] For CAN NM it shall be optionally possible to immediately trans-**

**Description:** For CAN NM it shall be optionally possible that the NM message trans-

**Rationale:** If the bus access is completely regulated through an offline system de-

<span id="page-25-3"></span>**[RS\_Nm\_02529] If partial networking is used, the ECU shall secure that the first**

**Description:** If partial networking is used, the ECU shall secure that the first message

**Rationale:** If all ECUs on the bus use partial networking, they use the CAN transceiv-

— AUTOSAR CONFIDENTIAL —

up after receiving the Wakeup Frame.

mation at the transmission request time.

Interface layer.

**Use Case:** Usage of CAN NM in a deterministic bus system.

c*[\(RS\\_Main\\_00140\)](#page-28-7)*

**mit the confirmation** d

**Type:** Valid

**Applies to:** AP, CP **Dependencies:** - - **Supporting Material:** - -

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

<span id="page-25-1"></span>**4.3.3 Partial Networking**

**Type:** Valid

**Use Case:** - - **Applies to:** CP

**Supporting Material:** - -

<span id="page-25-4"></span>c*[\(RS\\_Main\\_00420\)](#page-28-1)*

26 of 31

**Dependencies:** [\[RS\\_Nm\\_02517\]](#page-17-1)

**message on the bus is the wakeup frame.** d

CanIf.

<span id="page-25-0"></span>**4.3.2 Transmission Confirmation**

e, the filter shall only pass transmission of wakeup frames. In pass mode

the filter shall pass every PDU transmitted by an upper layer.

**[RS\_Nm\_02530] CanIf shall provide an optional channel-specific TX filter** d

**Description:** CanIf shall provide an optional channel-specific TX filter. In blocking mod-

<span id="page-26-0"></span>**[RS\_Nm\_02531] CanIf shall provide the possibility to initiate clear and check**

**Description:** CanIf shall provide the possibility to initiate clear and check wake-up flags

<span id="page-26-1"></span>**[RS\_Nm\_02532] When full communication is requested, CanSm shall enable**

**Description:** When full communication is requested, CanSm shall enable pass mode

<span id="page-26-2"></span>**[RS\_Nm\_02533] CanSm shall provide the possibility to initiate clear and check**

**Description:** CanSm shall provide the possibility to initiate clear and check wake-up

— AUTOSAR CONFIDENTIAL —

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

in the transceiver

on the CanIf TX filter

flags in the transceiver

**Type:** Valid

**Rationale:** - - **Use Case:** - - **Applies to:** CP

**Supporting Material:** - -

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

**Dependencies:** [\[RS\\_Nm\\_02517\]](#page-17-1)

**wake-up flags in the transceiver** d

**Dependencies:** [\[RS\\_Nm\\_02517\]](#page-17-1)

**pass mode on the CanIf TX filter** d

**Dependencies:** [\[RS\\_Nm\\_02517\]](#page-17-1)

**wake-up flags in the transceiver** d

**Type:** Valid

**Rationale:** - - **Use Case:** - -

**Type:** Valid

**Rationale:** - - **Use Case:** - - **Applies to:** CP

**Supporting Material:** - -

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

27 of 31

**Type:** Valid

**Rationale:** - - **Use Case:** - - **Applies to:** CP

**Supporting Material:** - -

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

**Applies to:** CP

**Supporting Material:** - -

**Type:** Valid

**Rationale:** - - **Use Case:** - - **Applies to:** CP

**Supporting Material:** - -

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

28 of 31

c*[\(RS\\_Main\\_00420\)](#page-28-1)*

**Dependencies:** [\[RS\\_Nm\\_02517\]](#page-17-1)

**Dependencies:** [\[RS\\_Nm\\_02517\]](#page-17-1)

<span id="page-27-0"></span>**[RS\_Nm\_02534] CanSm shall support a validPN shutdown sequence** d

**Description:** CanSm shall support a validPN shutdown sequence (CAN CC STOP -> CAN TRCV STANBY -> CAN CC SLEEP)

— AUTOSAR CONFIDENTIAL —

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

[\[RS\\_Nm\\_00053\]](#page-14-2) [\[RS\\_Nm\\_00137\]](#page-15-0)

[\[RS\\_Nm\\_00148\]](#page-24-3) [\[RS\\_Nm\\_00154\]](#page-24-4)

[\[RS\\_Nm\\_00142\]](#page-22-1) [\[RS\\_Nm\\_00143\]](#page-22-2)

[\[RS\\_Nm\\_00043\]](#page-7-1) [\[RS\\_Nm\\_00044\]](#page-7-2) [\[RS\\_Nm\\_00045\]](#page-8-1) [\[RS\\_Nm\\_00046\]](#page-9-1) [\[RS\\_Nm\\_00047\]](#page-9-0) [\[RS\\_Nm\\_00048\]](#page-10-0) [\[RS\\_Nm\\_00050\]](#page-10-1) [\[RS\\_Nm\\_00051\]](#page-10-2) [\[RS\\_Nm\\_00052\]](#page-11-0) [\[RS\\_Nm\\_00144\]](#page-22-3) [\[RS\\_Nm\\_00145\]](#page-23-1) [\[RS\\_Nm\\_00146\]](#page-23-2) [\[RS\\_Nm\\_00150\]](#page-6-4) [\[RS\\_Nm\\_00151\]](#page-6-5) [\[RS\\_Nm\\_00153\]](#page-12-0) [\[RS\\_Nm\\_02503\]](#page-11-2) [\[RS\\_Nm\\_02504\]](#page-11-3) [\[RS\\_Nm\\_02505\]](#page-12-1) [\[RS\\_Nm\\_02506\]](#page-13-0) [\[RS\\_Nm\\_02508\]](#page-12-2) [\[RS\\_Nm\\_02509\]](#page-11-1) [\[RS\\_Nm\\_02510\]](#page-25-2) [\[RS\\_Nm\\_02511\]](#page-13-1) [\[RS\\_Nm\\_02512\]](#page-14-1)

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

[\[RS\\_Nm\\_00147\]](#page-23-0)

[\[RS\\_Nm\\_02515\]](#page-8-0)

[\[RS\\_Nm\\_00054\]](#page-21-4)

— AUTOSAR CONFIDENTIAL —

<span id="page-28-0"></span>**5 Requirements Tracing**

<span id="page-28-3"></span>**[RS\_Main\_00011]** AUTOSAR shall

<span id="page-28-6"></span>**[RS\_Main\_00130]** AUTOSAR shall

<span id="page-28-7"></span>**[RS\_Main\_00140]** AUTOSAR shall

<span id="page-28-2"></span>**[RS\_Main\_00190]** AUTOSAR shall

<span id="page-28-5"></span>**[RS\_Main\_00200]** AUTOSAR

<span id="page-28-4"></span>**[RS\_Main\_00340]** AUTOSAR shall

<span id="page-28-1"></span>**[RS\_Main\_00420]** AUTOSAR shall use

29 of 31

**Requirement Description Satisfied by**

support the development of reliable systems

from hardware

provide network independent communication mechanisms for applications

interoperability with non-AUTOSAR software on the same

specifications shall allow resource efficient

implementations

established software standards and consolidate de-facto standards for basic software functionality

support the continuous timing requirement analysis

support

ECU

provide an abstraction

[\[RS\\_Nm\\_02513\]](#page-8-2) [\[RS\\_Nm\\_02514\]](#page-16-1) [\[RS\\_Nm\\_02516\]](#page-16-2) [\[RS\\_Nm\\_02517\]](#page-17-1) [\[RS\\_Nm\\_02518\]](#page-18-0) [\[RS\\_Nm\\_02519\]](#page-18-1) [\[RS\\_Nm\\_02520\]](#page-19-0) [\[RS\\_Nm\\_02521\]](#page-19-1) [\[RS\\_Nm\\_02522\]](#page-20-0) [\[RS\\_Nm\\_02523\]](#page-20-1) [\[RS\\_Nm\\_02524\]](#page-20-2) [\[RS\\_Nm\\_02525\]](#page-21-2) [\[RS\\_Nm\\_02526\]](#page-21-3) [\[RS\\_Nm\\_02527\]](#page-19-2) [\[RS\\_Nm\\_02528\]](#page-19-3) [\[RS\\_Nm\\_02529\]](#page-25-3) [\[RS\\_Nm\\_02530\]](#page-25-4) [\[RS\\_Nm\\_02531\]](#page-26-0) [\[RS\\_Nm\\_02532\]](#page-26-1) [\[RS\\_Nm\\_02533\]](#page-26-2) [\[RS\\_Nm\\_02534\]](#page-27-0) [\[RS\\_Nm\\_02535\]](#page-16-3) [\[RS\\_Nm\\_02536\]](#page-14-3) [\[RS\\_Nm\\_02537\]](#page-17-2)

**Requirement Description Satisfied by**

30 of 31

— AUTOSAR CONFIDENTIAL —

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

<span id="page-30-0"></span>**6 References**

<span id="page-30-3"></span>[2] Glossary

31 of 31

<span id="page-30-1"></span>**6.1 Deliverables of AUTOSAR**

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

— AUTOSAR CONFIDENTIAL —

Document ID 855: AUTOSAR\_RS\_AdaptiveNetworkManagement

<span id="page-30-2"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-30-4"></span>[3] Layered Software Architecture