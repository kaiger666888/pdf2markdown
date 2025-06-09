Refined PNC related ComM and NM

Removed references to removed

Changed Document Status from

Replaced OSEK references to ISO

 Removed implementation hint from the description of SRS\_NM0045

TPS\_STDT\_0078 formatting and

Renamed CD to CDD (Complex

BSWAndRTE\_Features Renamed CRI to PRI for Partial

Network requirements

1 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

**Document Change History**

**Document Title** Requirements on Network

Management

handling

requirements Editorial changes

Final to published

Removed section 7.2.2 HIS

Added Requirements Tracing

Editorial changes

section

Editorial changes

Editorial changes

 Added requirement SRS\_Nm\_02537 Added requirement SRS\_Nm\_02536

the traceability of

Device Driver)

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

2020-11-30 R20-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 3

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

Added support for NM Co-ordination

1. Compliance with non AUTOSAR-

3. Bus Synchronization on Demand

1. Compliance with OSEK NM on a

2. Compliance with OSEK NM on

Added support for Partial

on Nested Sub-buses

Added the following New

Removed the following

Legal disclaimer revised

Legal disclaimer revised

Document meta information

 "Advice for users" revised "Revision Information" added

Small layout adaptations made

 New requirements regarding: Immediate Transmission

 Configurable Role In Cluster Shutdown (Passive Node)

(28 hex) service support

Number of FlexRay hardware

Reading the local NM Identifier

send/receive buffers

Legal disclaimer revised

ISO 14229 CommunicationControl

Removed requirements regarding:

Networking

requirements

2. Control of NM

requirements

gateway

one cluster

extended

Confirmation

Bus independency

Initial Release

NMs

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

2 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

**Disclaimer**

in writing from the publisher.

work.

3 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

<span id="page-4-0"></span>**1 Scope of Document** 

**Requirements Guidelines**

Redundancy

Clearness

Atomicity

Testability

Traceability

**Constraints**

medium priority.

requirements

on the AUTOSAR Network Management.

All Requirements shall have the following properties:

technical terms of the glossary may be used.

atomic if it cannot be split up in further requirements.

Requirements shall be testable by analysis, review or test.

The source and status of a requirement shall be visible at all times.

First scope for specification of requirements on basic software modules are systems which are not safety relevant. For this reason safety requirements are assigned to

5 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

The goal of this document is to define the functional and non-functional requirements

Requirements shall not be repeated within one requirement or in other

All requirements shall allow one possibility of interpretation only. Only

Each Requirement shall only contain one requirement. A Requirement is

Existing specifications shall be referenced (in form of a single requirement). Differences to these specifications are specified as additional requirements.

<span id="page-5-0"></span>**2 Conventions to be used**

document are to be interpreted as:

of the specification.

specification.

Internet Engineering Task Force IETF).

specification due to legal issues.

choosing a different course.

feature the option provides.)

the specification due to legal constraints.

any behavior described with this label.

specified in [5].

The representation of requirements in AUTOSAR documents follows the table

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

In requirements, the following specific semantics shall be used (based on the

SHALL: This word means that the definition is an absolute requirement of the

SHALL NOT: This phrase means that the definition is an absolute prohibition

MUST: This word means that the definition is an absolute requirement of the

MUST NOT: This phrase means that the definition is an absolute prohibition of

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

6 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

<span id="page-6-0"></span>**3 Requirements structure**

Functional Requirements:

Non-Functional Requirements:

- Timing Requirements - Resource Usage

- Initialization

- ...

- ...

- Usability

- Normal Operation - Shutdown Operation - Fault Operation

unique ID rather than chapter or page numbers!

under the following headlines (where applicable):

7 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling,...)

<span id="page-7-0"></span>**4 Functional Overview**

traffic and/or application

The following SRS covers requirements on following functional entities: Network Management coordinating a particular NM-cluster. Network Management bus specifics for a particular bus.

Gateway and Interoperability of Network Management between NM-clusters.

The communication system where NM is applicable has to support a "bus sleep" mode. That means that the transceiver of the communication system can switch to a low power mode and can be switched again to full power mode by (specific) bus

8 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

SRS\_Nm\_02517, SRS\_Nm\_02518, SRS\_Nm\_02519, SRS\_Nm\_02520, SRS\_Nm\_02521, SRS\_Nm\_02522, SRS\_Nm\_02523, SRS\_Nm\_02527, SRS\_Nm\_02528, SRS\_Nm\_02529, SRS\_Nm\_02530, SRS\_Nm\_02531, SRS\_Nm\_02532, SRS\_Nm\_02533, SRS\_Nm\_02534, SRS\_Nm\_02540, SRS\_Nm\_02541, SRS\_Nm\_02542, SRS\_Nm\_02543, SRS\_Nm\_02544, SRS\_Nm\_02545

SRS\_Nm\_00052, SRS\_Nm\_02509, SRS\_Nm\_02536

<span id="page-8-0"></span>**5 Requirements Tracing**

RS\_BRF\_01024 AUTOSAR shall provide

symbols

RS\_BRF\_01048 AUTOSAR module design

RS\_BRF\_01088 AUTOSAR shall offer

needs

RS\_BRF\_01096 AUTOSAR shall support

ECUs

RS\_BRF\_01104 AUTOSAR shall support

RS\_BRF\_01160 AUTOSAR shall support

RS\_BRF\_01184 AUTOSAR shall support

RS\_BRF\_01448 AUTOSAR services shall

RS\_BRF\_01464 AUTOSAR services shall

RS\_BRF\_01528 AUTOSAR mode

rules

RS\_BRF\_01544 AUTOSAR communication

RS\_BRF\_01552 AUTOSAR communication

functionality

RS\_BRF\_01592 AUTOSAR communication

and reception of communication data

shall separate bus independent functionality from bus dependent

and buses

core MCUs

degradation

management

environment

naming rules for public

shall support modules to cooperate in a multitasking

interfaces which allow to express high level

application communication

start-up and shutdown of

sleep and wake-up of ECUs

BSW distribution on multi-

different methods of

support mode and state

support standardized handling of watchdogs

management shall perform actions based on the evaluation of configured

shall define transmission

shall offer data transfer on

**Requirement Description Satisfied by**

SRS\_Nm\_02508

SRS\_Nm\_00147

SRS\_Nm\_02536

SRS\_Nm\_00147

SRS\_Nm\_00044

SRS\_Nm\_00149

SRS\_Nm\_00150

SRS\_Nm\_00043, SRS\_Nm\_00151

SRS\_Nm\_02505, SRS\_Nm\_02506

SRS\_Nm\_00148, SRS\_Nm\_00154

SRS\_Nm\_02503, SRS\_Nm\_02504

9 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

SRS\_Nm\_00050, SRS\_Nm\_00051, SRS\_Nm\_00153

SRS\_Nm\_00046, SRS\_Nm\_00047, SRS\_Nm\_00048

SRS\_Nm\_00045, SRS\_Nm\_00054, SRS\_Nm\_02513

SRS\_Nm\_00045, SRS\_Nm\_02511, SRS\_Nm\_02513

SRS\_Nm\_02510, SRS\_Nm\_02527, SRS\_Nm\_02528,

SRS\_Nm\_02532, SRS\_Nm\_02534

SRS\_Nm\_02531, SRS\_Nm\_02533

SRS\_Nm\_02525, SRS\_Nm\_02526

SRS\_Nm\_02512

SRS\_Nm\_00053

SRS\_Nm\_02515

user request, time based, and requested via the

shall support mechanism to keep a bus awake, and to be

shall support to put buses synchronously to sleep

shall support selective shutdown of nodes while bus communication is active

shall support the CAN communication bus

abstraction shall provide access to communication

shall distinguish between defined abnormal operative conditions and unexpected exceptions from intended

provide external access to internal configuration and

RS\_BRF\_1064 - SRS\_Nm\_02524

underlying bus

shall support a state management of buses

kept awake by a bus

RS\_BRF\_01664 AUTOSAR communication

RS\_BRF\_01680 AUTOSAR communication

RS\_BRF\_01688 AUTOSAR communication

RS\_BRF\_01696 AUTOSAR communication

RS\_BRF\_01704 AUTOSAR communication

RS\_BRF\_01720 AUTOSAR communication

CAN

RS\_BRF\_01920 AUTOSAR microcontroller

RS\_BRF\_02176 AUTOSAR error handling

behavior

RS\_BRF\_02200 AUTOSAR diagnostic shall

RS\_BRF\_02280 AUTOSAR shall support

modules

calibration data

non-AUTOSAR BSW

bus controllers

shall support the standardized transport protocol for Diagnostics over

10 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

<span id="page-10-0"></span>**6 Requirement Specification**

<span id="page-10-2"></span><span id="page-10-1"></span>**6.1 Functional Requirements**

**FlexRay and Ethernet**

domains.

*Use Case:* The power consumption can be reduced by e.g

**be statically configurable at pre-compile time**

Hazard flashers

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01088)

<span id="page-10-3"></span>**6.1.2 Configuration**

*Type:* Valid

⌈

⌈

11 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

**6.1.1 [SRS\_Nm\_02517] <Bus>Nm shall support Partial Networking on CAN,** 

*Description:* <Bus>Nm shall support Partial Networking on CAN, FlexRay and Ethernet.

*Rationale:* It is necessary to implement complete partial network support on the bus

**6.1.2.1 [SRS\_Nm\_00150] Specific functions of the Network Management shall** 

*Description:* The following functions of the Network Management shall be statically

Detection of present nodes (on/off) – SRS\_Nm\_00153

NM Coordination support (on/off) – SRS\_Nm\_02514

 Bus Keep Awake Services (on/off) – SRS\_Nm\_00047 Partial Networking extensions (on/off) – SRS\_Nm\_02517 EIRA (External and Internal Requests Aggregated) reset timer

timeout – SRS\_Nm\_02525 and SRS\_Nm\_02526

 Bus load reduction (on/off) – SRS\_Nm\_00142 Sending node identifier (on/off) – SRS\_Nm\_02505 Receiving node identifier (on/off) – SRS\_Nm\_02506

Notification that all other ECUs are (no more) ready to sleep (i.e.

User data support (on/off) – SRS\_Nm\_02503, SRS\_Nm\_02504

 Immediate Transmission Confirmation (on/off) - SRS\_Nm\_02510 Configurable Role In Cluster Shutdown (on/off) - SRS\_Nm\_02511

Remote Sleep Indication (Cancellation)) (on/off) – SRS\_Nm\_00052,

configurable at pre-compile time:

SRS\_Nm\_02509

 Shutting down of seat control functions Shutting down of park assistant functions

Shutting down of Electric Park Brake (EPB)

protocol <Bus>, to reduce the power consumption of <Bus> communication

*Rationale:* Scalability

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01528)

<span id="page-11-0"></span>**6.1.3 Initialization**

*Type:* Valid

*Rationale:* Integration of

*Use Case:* See rationale

*Dependencies:* -- *Supporting Material:* --

**initialized**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-11-1"></span>**6.1.4 Normal Operation**

**a bus sleep mode.**

⌋(RS\_BRF\_01448)

⌋(RS\_BRF\_01448)

⌈

⌈

⌈

*Use Case:* Configuration of ECU SW

12 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

**communication systems which are in the scope of Autosar and support** 

**6.1.4.1 [SRS\_Nm\_00044] The NM shall be applicable to different types of** 

**6.1.3.1 [SRS\_Nm\_00151] The Network Management algorithm shall allow any** 

*Description:* The Network Management algorithm shall allow any node to integrate into an

**6.1.3.2 [SRS\_Nm\_00043] NM shall not prohibit bus traffic with NM not being** 

*Description:* It shall be possible that software modules are enabled to access the

*Rationale:* Initialization delays or errors of NM shall not prohibit the communication of

b) nodes that have recovered from fault state

c) nodes that have been connected to a running vehicle network (e.g.

communication system, independent of the presence of NM (NM initialized

**node to integrate into an already running NM cluster**

already running NM cluster.

by service)

a) late nodes

or not).

application software. *Use Case:* ECU without NM or NM starts later (see rationale)

realized using a limited number of predefined NM states and NM transitions. The events triggering the transitions between states and the actions taken on these transitions may be protocol specific. A bus sleep mode shall be

For energy consumption, all ECUs have to be able to switch into a low power mode. Therefore, network management is necessary for all communication systems. To facilitate understanding, NM shall be constructed from a

either by extending/modifying an existing bus-specific NM or by introducing a Complex Device Driver (CDD) which uses the generic interfaces of the NM.

Support for running both one of the AUTOSAR-NM and a non AUTOSAR-

The actual extensions of bus-specific NMs or CDDs are not specified by

This can be used to support use cases which are not specified by

NM shall be executable on asynchronous communication systems (e.g. CAN) as well as on synchronous communication systems (e.g. FlexRay), and also on any other types of communication systems which are in the

13 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

**6.1.4.2 [SRS\_Nm\_02515] NM shall offer a generic possibility to run other NMs** 

*Description:* Support for managing a non AUTOSAR-NM based network shall be done

AUTOSAR, e.g. usage of a Osek Nm.

*Use Case:* Running ISO 17356-5: NM Specification or another Legacy-NM on one of

NM on a single network shall be done the same way.

*Description:* Network management mechanisms for each supported protocol shall be

*Rationale:* In today's cars, multiple different communication systems are implemented.

supported for each protocol.

common set of state definitions.

scope of Autosar.

⌋(RS\_BRF\_01184)

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Type:* Valid

⌋(RS\_BRF\_02280)

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

⌈

**than the AUTOSAR-NMs**

AUTOSAR.

the networks.

*Use Case:* ECU with CAN and FlexRay

**6.1.4.3 [SRS\_Nm\_00045] NM has to provide services to coordinate shutdown** 

*Description:* NM has to provide services to coordinate shutdown of NM-clusters

to be started up or shut down separately.

**6.1.4.4 [SRS\_Nm\_02513] NM shall provide functionality which enables upper** 

*Description:* NM shall provide an interface which enable upper layers to coordinate the

**6.1.4.5 [SRS\_Nm\_00046] It shall be possible to trigger the startup of all Nodes** 

*Description:* At a specific point in time all nodes connected to NM-cluster have to be

*Rationale:* All nodes means all nodes connected to clamp 30 (nodes permanently

has to be accessible at any time.

delays may occur.

refer SRS\_Nm\_02511. *Use Case:* Driver enters the car and wants to start the engine.

different NM modes (especially sleep and wake-up/keep awake).

Enable the NM Coordinator to control multiple bus-specific NMs.

started-up (e.g. if the car is started). Because of that NM has to provide services to start up NM of all nodes connected to a NM-cluster at any point in time. The point in time can not be calculated offline, therefore this service

Note regarding FlexRay networks: Under certain circumstances, a shutdown may be required before a startup can occur. In this situation substantial

connected to power supply). ECUs connected to clamp 15 (nodes power supplied through some power relay) have to be treated separately, due to

Note: "Passive Nodes" are not able to initiate a start-up of a NM-cluster, but they are able to be woken up if any other node initiates a start-up. Please

the fact that they cannot be started-up at any point in time.

*Rationale:* In today's cars, multiple different communication systems are implemented.

Therefore, ECUs might be connected to multiple communication channels (e.g. 2 CAN clusters, 1 FlexRay cluster, etc.). Not in all cases all channels have to be in full power mode. Because of that, each channel has to be able

independently of each other.

**of NM-clusters independently of each other**

*Use Case:* Gateways with more than one bus

**layers to control the sleep mode.**

*Rationale:* Enable control of NM from the upper layers.

NM Coordinator

*Supporting Material:* Related requirement SRS\_Nm\_02512.

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01688,RS\_BRF\_01696)

*Use Case:* Control of NM

⌋(RS\_BRF\_01688,RS\_BRF\_01696)

**at any Point in Time.**

14 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

⌋(RS\_BRF\_01680)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**occur.**

*Type:* Valid

⌋(RS\_BRF\_01664)

*Use Case:* See Rationale

⌋(RS\_BRF\_01680)

*Rationale:* Basic functionality *Use Case:* See Rationale *Dependencies:* [SRS\_Nm\_00047]

⌋(RS\_BRF\_01680)

*Rationale:* Basic NM functionality

*Use Case:* See Rationale

⌈

⌈

⌈

⌈

15 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

*Use Case:* Especially the transition to sleep state to switch off transceiver is interesting.

**6.1.4.6 [SRS\_Nm\_00047] NM shall provide a service to request to keep the bus** 

*Description:* The application implemented on one ECU must be enabled to signal at any

**6.1.4.7 [SRS\_Nm\_00048] NM shall put the communication controller into sleep** 

*Description:* If no Application/ECU connected to a NM-cluster requires bus

**6.1.4.8 [SRS\_Nm\_00050] The NM shall provide the current state of NM**

*Description:* The NM shall provide an interface to retrieve information about the current

*Rationale:* The application shall be able to get NM state information by accessing

**6.1.4.9 [SRS\_Nm\_00051] NM shall inform application when NM state changes** 

*Description:* NM shall provide an interface, which can be used by applications to get informed when specific NM state changes occur.

*Rationale:* Applications shall be enabled to react on state changes.

point in time after the NM has been initialized, that it requests to keep the bus awake and at any other point in time want to cancel this request. These bus keep awake services shall not be available for nodes configured to not contribute to the cluster shutdown decision, refer SRS\_Nm\_02511

communication, NM shall indicate to put the communication controller into

specific interfaces of NM. Basic functionality. The NM state reflects the state

**awake and a service to cancel this request.**

**mode if there is no bus communication**

sleep mode.

state of NM.

of the bus.

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Type:* Valid

*Supporting Material:* --

⌋(RS\_BRF\_01104)

*Dependencies:* [SRS\_Nm\_02509]

*Dependencies:* [SRS\_Nm\_00052]

**send user data**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**get user data**

*Type:* Valid

⌋(RS\_BRF\_01592)

⌋(RS\_BRF\_01664)

⌋(RS\_BRF\_01104)

⌈

⌈

⌈

⌈

16 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

*Description:* The NM API shall optionally give the possibility to get the user data that may

be attached to every NM message received from the bus. NM shall guarantee data consistency for the read operation.

**6.1.4.13 [SRS\_Nm\_02504] The NM API shall optionally give the possibility to** 

**6.1.4.10 [SRS\_Nm\_00052] The NM interface shall signal to the application that** 

*Description:* NM shall provide an interface, which signals to an application that all other

*Use Case:* Internal check in the application if ECU unintentionally keeps the bus awake. External network management coordination.

**6.1.4.11 [SRS\_Nm\_02509] The NM interface shall signal to the application that** 

*Description:* NM shall provide an interface, which signals to an application that at least

**6.1.4.12 [SRS\_Nm\_02503] The NM API shall optionally give the possibility to** 

*Rationale:* Exchange of system relevant information within the network.

*Rationale:* Exchange of system relevant information within the network.

*Use Case:* Distribution of wakeup-reason in the network.

*Use Case:* Distribution of wakeup-reason in the network.

*Description:* The NM API shall optionally give the possibility to set the user data that may be attached to every NM message sent on the bus.

NM shall guarantee data consistency for the write operation.

one other applications/ECUs is not ready for sleep anymore.

External network management gateway coordination.

**at least one other ECUs is not ready to sleep anymore.**

applications/ECUs are ready for sleep.

**all other ECUs are ready to sleep.**

*Rationale:* Prohibition of unintentional keep awake.

*Supporting Material:* Updated as a result of Feature RS\_BRF\_00256.

*Rationale:* Notification that a bus is kept awake if necessary. *Use Case:* Identification of the last node that keeps the bus awake.

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01544)

**to the NM-message**

⌋(RS\_BRF\_01024)

⌋(RS\_BRF\_01664)

⌋(RS\_BRF\_01592)

⌈

⌈

⌈

17 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

**6.1.4.14 [SRS\_Nm\_00153] The Network Management shall optionally provide a** 

*Description:* The Network Management shall optionally provide a possibility to detect

on request, send their NM-related data.

*Use Case:* The Vehicle State Management can use this information to check the

**6.1.4.15 [SRS\_Nm\_02508] Every node shall have associated with it a node** 

*Description:* Every node shall have associated with it a node identifier that is unique in

**6.1.4.16 [SRS\_Nm\_02505] The NM shall optionally set the local node identifier** 

*Description:* The NM shall optionally set the local node identifier to the NM-message.

*Rationale:* Exchange of system relevant information within the network. *Use Case:* Identification of the last node that keeps the bus awake. Detection of present nodes.

nodes that are currently present on the bus. It shall be possible that nodes,

Comment: This function is only needed in master ECUs (e.g. head unit,

This feature is statically configurable (available or not) (see

**possibility to detect present nodes**

SRS\_Nm\_00150).

**identifier that is unique in the NM-cluster**

the NM-cluster.

*Use Case:* Identification of the last node that keeps the bus awake. Detection of present nodes.

*Rationale:* Avoidance of node misidentification.

central body controller, ...) *Rationale:* For diagnostics purposes and configuration checks.

completeness of the network.

**6.1.4.17 [SRS\_Nm\_02506] The NM API shall give the possibility to read the** 

data consistency for the read operation.

*Rationale:* Exchange of system relevant information within the network. *Use Case:* Identification of the last node that keeps the bus awake. Detection of present nodes.

**6.1.4.18 [SRS\_Nm\_02511] It shall be possible to configure the Network** 

*Description:* It shall be possible to configure the Network Management of a node so that it cannot contribute to the cluster shutdown decision.

*Rationale:* Eliminating unnecessary communication reduces bus and buffer overhead.

*Use Case:* In a dual channel FlexRay cluster with some single channel nodes, the

*Dependencies:* In order to avoid inconsistencies between and NM and the COM Manager,

**6.1.4.19 [SRS\_Nm\_02536] NM shall provide an interface which triggers the** 

**transition to the Network Mode without keeping the network awake**

**Management of a node in Cluster Shutdown**

*Description:* The NM API shall give the possibility to read the source node identifier of the

sender from the most recently received NM message. NM shall guarantee

Note: This NM API is optional, since it is optional to send the source node

Specifically, it shall be possible to configure some nodes of a cluster so that they are not able to broadcast the information used by other nodes to trigger shutdown, i.e., they have no NM-related communication defined for the

Such nodes shall not be capable of keeping the bus awake, but they are

Allowing shutdown to be controlled by a subset of the cluster's nodes enables the possibility that only fault tolerant nodes control shutdown. However, these nodes shall be otherwise capable of normal communication.

cluster can be configured so that only dual channel nodes influence the shutdown. This ensures that all shutdown votes are replicated on across channels even though some nodes are only connected to one channel, thus

making the decision process robust against the loss of a channel.

the COM Manager is not allowed to request keeping the bus awake.

required to shut down in a manner consistent with the others.

**source node identifier of the sender**

identifier.

node.

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01696)

⌈

⌋(RS\_BRF\_01544)

18 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

*Description:* NM shall provide an interface which triggers the transition to the Network Mode without keeping the network awake. *Rationale:* A node has to participate to the network management without actively

requesting communication.

*Use Case:* A bus wake-up occurs.

**shall have a deterministic Behavior** 

behavior.

*Use Case:* Bus unavailability (Bus Off), Loss of NM messages

⌋(RS\_BRF\_01096, RS\_BRF\_01104)

*Dependencies:* -- *Supporting Material:* --

<span id="page-18-0"></span>**6.1.5 Fault Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

enter *bus sleep mode* on its own.

*Type:* Valid

*Rationale:* Error handling

used to communicate in bus sleep mode.

⌋(RS\_BRF\_02176)

**Note:**

⌈

⌈

19 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

*Description:* If bus errors of a specific bus on which NM is running have impact on the NM behavior, the error handling must be performed by NM.

**6.1.5.1 [SRS\_Nm\_00053] NM on a node which is or become bus unavailable** 

*Description:* NM on a node which is or become bus unavailable shall react such that:

*Rationale:* Faults (transient and/or permanent) shall not cause non deterministic

The four rules in the description of SRS\_Nm\_00053 will make sure that the NM of a node that is currently not in *bus sleep mode* will never enter *bus sleep mode* while the node itself is not ready to sleep. If the node itself is ready to sleep, the NM shall

SRS\_Nm\_00053 does not apply for a node that is already in *bus sleep mode*. In addition, bus unavailability may be hard to check at that time since the bus is not

**6.1.5.2 [SRS\_Nm\_00137] NM shall perform communication system error handling for errors that have impact on the NM behavior.**

> Focus: bus errors, not protocol errors. Example: loss of NM message is handled.

NM shall not enter bus sleep mode by itself.

sleep, the NM shall enter bus sleep mode by itself.

sleep, the NM shall not enter bus sleep mode by itself.

shall enter bus sleep mode by itself.

If a bus becomes unavailable and the node is not ready to sleep, the

If a bus becomes unavailable and the node is ready to sleep, the NM

If a bus is unavailable and the node changes its state to not ready to

If a bus is unavailable and the node changes its state to ready to

*Use Case:* Communication loss

*Coordination Clusters*

*Use Case:* NM Coordinator

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Supporting Material:*

*Use Case:* NM Coordinator

**6.1.6.1 [SRS\_Nm\_02514] It shall be possible to group networks into** *NM* 

*Description:* It shall be possible to group networks into *NM Coordination Clusters*.

shutdown synchronization algorithm.

multiple NM clusters independently.

The definitions of *NM Coordination Cluster, NM Coordinator, Synchronize* and

**6.1.6.2 [SRS\_Nm\_02516] All AUTOSAR NM instances shall support the NM** 

**Coordinator functionality including Bus synchronization on demand**

*Description:* All AUTOSAR NM instances shall support the NM Coordinator functionality

NM-cluster are restarted simultaneously. *Rationale:* Bus synchronization on demand allows synchronization of a NM-cluster for

NM-cluster are restarted.

*Coordination Cluster* separately and independently. *Rationale:* It shall be possible to perform coordinated and/or synchronized shutdown of

*Coordination Cluster*.

*Supporting Material:* Introduced because of Feature RS\_BRF\_00256.

*Coordinate* are available in the AUTOSAR Glossary [\[4\].](#page-32-4)

networks.

Each bus specific NM shall, by configuration, be part of 0 or 1 *NM* 

The level of synchronization is determined by the configuration of the

Specifically, it shall be possible to perform *NM Coordination* for each *NM* 

of the Generic NM Interface including Bus synchronization on demand. Bus Synchronization on demand allows for synchronization of an NM-cluster at an arbitrary point in time, meaning the NM-Timeout Timers in all nodes of the

an arbitrary point of time; in result, NM-Timeout Timers in all nodes of the

NM shall provide functionality (*NM Coordination*) to coordinate the different NM modes (especially sleep and keep awake) on all networks in an *NM Coordination Cluster*, by performing a synchronized shutdown on all included

*Dependencies:* -- *Supporting Material:* --

<span id="page-19-0"></span>**6.1.6 Gateway Operation**

*Type:* Valid

⌋()

⌈

⌋()

⌈

Note:

20 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

⌋()

⌈

*Type:* Valid

21 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

*Description:* If Partial Networking is supported, NM shall distinguish between NM

*Short Description:* <Bus>Nm shall be able to distinguish between an NM message without PN

message with PN PNI contained in the NM user data.

**6.1.7.1 [SRS\_Nm\_02518] <Bus>Nm shall be able to distinguish between NM** 

**6.1.6.3 [SRS\_Nm\_02535] NM coordination on Nested Sub-Buses**

active.

*Use Case:* Nested Gateways

**coordinated shutdown**

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

**6.1.7 Partial Networking**

**Messages**

*Type:* Valid

*Supporting Material:*

*Supporting Material:*

⌋()

⌈

<span id="page-20-0"></span>⌋()

⌈

*Description:* Extent the existing algorithm in a way that it allows to coordinate a second

limitation of hierarchy levels with this concept. *Rationale:* The network management stack allows to have a coordinated shutdown of

However, there are currently two limitations

if no node is active – shut down independently. This concept intent to fix these shortcomings.

*Description:* As long as the coordinated shutdown is not completed, a network request on

*Use Case:* Internal or external communication request during coordinated shutdown of

**6.1.6.4 [SRS\_Nm\_02537] The NM Coordinator shall be able to abort the** 

Coordination cluster. *Rationale:* The state of all coordinated busses shall be the same

busses.

level of bus hierarchy, when shutting down coordinated busses. There is no

more than one bus if an ECU exists which is connected to the busses which are to be coordinated. The functionality is included in the NmIf module.

2. The functionality is not reliable, because, if the coordinating ECU fails, the busses will no longer be coordinated and act on their own; that is, they will –

one of the coordinated busses shall be forwarded to other busses of this

request information (PNI = Partial Network Information Bit) and an NM

1. If a sub-bus exists on a coordinated bus, which is connected by a gateway, this sub-bus can currently not be added to the list of coordinated busses, because the algorithm only handles one level. As a result, a coordinated bus may shut down, but connected sub busses may still be

message without PN request information and NM message with PN PNI.

current vehicle platforms and validECUs with Partial Networking. Current

ECUs may not send NM messages with PN request information

*Rationale:* This is required to assure the compatibility between carry over parts from

**6.1.7.2 [SRS\_Nm\_02519] The NM Control Bit Vector shall contain a PNI (Partial** 

*Description:* The NM Control Bit Vector shall contain a PNI (Partial Network Information)

0: NM message does not contain PN request information 1: NM message contains PN request information (PNI)

bit with the following meaning:

**6.1.7.3 [SRS\_Nm\_02520] <Bus>Nm shall evaluate the PNI bit in the NM** 

*Description:* NM shall evaluate the PNI bit in the NM message; If PNI bit is Set, the partial

**6.1.7.4 [SRS\_Nm\_02521] <Bus>Nm shall set the PNI bit for requesting Partial** 

*Description:* While sending NM message, NM will set the PNI bit to request partial

networking functionality.

networking information shall be evaluated from the message.

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Rationale:* -- *Use Case:* --

*Supporting Material:* --

**message**

*Type:* Valid

*Rationale:* -- *Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Rationale:* -- *Use Case:* --

*Supporting Material:* --

⌋(RS\_BRF\_01088)

⌋(RS\_BRF\_01088)

⌋(RS\_BRF\_01088)

⌋(RS\_BRF\_01088)

⌈

⌈

⌈

⌈

*Dependencies:* SRS\_Nm\_02517

*Dependencies:* SRS\_Nm\_02517

*Dependencies:* SRS\_Nm\_02517

**Network functionality**

*Dependencies:* SRS\_Nm\_02517

**network request status EIRA**

**Network Information) bit.**

22 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

**6.1.7.5 [SRS\_Nm\_02522] <Bus>Nm shall calculate the combined partial** 

*Type:* Valid

*Rationale:* -- *Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Rationale:* -- *Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Rationale:* -- *Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Rationale:* -- *Use Case:* --

*Supporting Material:* --

⌋(RS\_BRF\_02200)

⌋(RS\_BRF\_1064)

⌋(RS\_BRF\_01088)

⌋(RS\_BRF\_01088)

⌈

⌈

⌈

*Dependencies:* SRS\_Nm\_02517

*Dependencies:* SRS\_Nm\_02517

*Dependencies:* SRS\_Nm\_02517

**configuration for ERA**

*Dependencies:* SRS\_Nm\_02517

**partial network requests ERA**

ERA requests.

**to the upper layers using virtual PDUs**

Ecu configuration)

**6.1.7.8 [SRS\_Nm\_02525] <Bus>Nm shall support channel-specific** 

*Description:* <Bus>Nm shall support channel-specific configuration for ERA

*Description:* NM shall calculate the combined partial network request status EIRA

**6.1.7.6 [SRS\_Nm\_02523] <Bus>Nm shall calculate the status of the external** 

*Description:* <Bus>Nm shall calculate the status of the external partial network requests

**6.1.7.7 [SRS\_Nm\_02524] <Bus>Nm shall communicate EIRA and ERA requests** 

*Description:* NM shall communicate EIRA and ERA requests to the upper layers using

for resetting EIRA requests.

(External and Internal Requests Aggregated) for each partial network relevant to the ECU. The calculation shall use a configurable time constant

ERA (External Requests Aggregated) for each partial network relevant to the ECU. The calculation shall use a configurable time constant for resetting

virtual PDUs (not contained in the System Description but generated during

23 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

**6.1.7.9 [SRS\_Nm\_02526] <Bus>Nm shall support a global configuration for** 

*Description:* <Bus>Nm shall support a global configuration for EIRA over all channels

**6.1.7.10 [SRS\_Nm\_02540] The NM Control Bit Vector shall contain a PN** 

following meaning:

shutdown request bit.

request for at least one PNC

request

*Description:* The NM Control Bit Vector shall contain a PN shutdown request bit with the

*Rationale:* This bit is used to indicate that a top-level PNC coordinator release at least

**6.1.7.11 [SRS\_Nm\_02541] The <Bus>Nm of intermediate PNC coordinators shall evaluate the PN shutdown request bit of received Nm frames.**

*Description:* The <Bus>NM of an intermediate PNC coordinator shall evaluate the PN

subordinated PNC node ignore this bit. *Use Case:* Synchronized PNC shutdown of the PNC within the network

0: NM message does not contain synchronized Partial Network shutdown

one PNC. This bit is evaluated only by an intermediate PNC coordinator. A

1: NM message does contain synchronized Partial Network shutdown

shutdown request bit of received Nm frames. If the bit is set, then the indicated PNC(s) shall be released and the NM frame received by the toplevel PNC coordinator shall immediately be forwarded to all affected channels with the PN shutdown bit set to 1 and the PN reset timer shall be reset once more for all indicated PNCs (PN bit of the according bit set to 1).

The <Bus>NM of a subordinated PNC node has to ignore the top-level PNC coordinator bit and reset the PN reset timer once more for all indicated PNCs (PN bit of the according bit set to 1). This behavior is independent of the PN

release at least one PNC. All indicated PNCs (PN bit of the according bit set to 1) are qualified by the top-level PNC coordinator to be released. A nearly synchronized shutdown is granted by reset the PN reset timer of the indicated PNCs once more across all PN hierarchy levels from the top-level coordinator down to the sub ordinated nodes which reside on the PNC lowest hierarchy level. Thus, the intermediate PNC coordinators has to additionally release the according PNCs (indicated in the PN shutdown message) and forward PN information to all affected coordinated channels

**EIRA over all channels**

*Dependencies:* SRS\_Nm\_02517

**shutdown request bit.**

*Dependencies:* SRS\_Nm\_02517

*Type:* Valid

*Rationale:* -- *Use Case:* --

*Supporting Material:* --

*Type:* Draft

*Supporting Material:* --

*Type:* Draft

⌋(RS\_BRF\_01088)

⌋(RS\_BRF\_02200)

⌈

⌈

⌈

24 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

with top-level PNC coordinator bit set to 1.

*Rationale:* The PN shutdown request bit is used to indicate that a top-level coordinator

*Use Case:* Synchronized PNC shutdown of PNCs within the network across

**6.1.7.12 [SRS\_Nm\_02542] The <Bus>NM of the top-level PNC coordinator** 

**shall set the PN shutdown request bit if a least one PNC is released** 

*Description:* The <Bus>NM of a top-level PNC coordinator shall transmit a PN shutdown

remaining PN bits are set to "0".

*Use Case:* Synchronized PNC shutdown of the PNC within the network

*Use Case:* Synchronized PNC shutdown of the PNC within the network

**6.1.7.14 [SRS\_Nm\_02544] NM shall forward the indication of a PN** 

*Description:* The NM of an ECU in role of an intermediate PNC coordinator shall

more.

messages

ComM

*Dependencies:* SRS\_Nm\_02517

*Dependencies:* SRS\_Nm\_02517

**shutdown message**

*Supporting Material:* --

**shutdown**

*Type:* Draft

*Supporting Material:* --

*Type:* Draft

⌋(RS\_BRF\_01088)

⌋(RS\_BRF\_01088)

*Rationale:* The PN shutdown request bit is used to indicate that a top-level PNC

**6.1.7.13 [SRS\_Nm\_02543] NM shall forward requests for synchronized PNC** 

*Description:* The NM of an ECU in role a top-level PNC coordinator or intermediate PNC

*Rationale:* Requests for synchronized PNC shutdown shall be immediately forwarded to

shutdown from the ComM to the affected <Bus>Nm's.

message if at least one PNC was released. A PN shutdown message set the PN shutdown request bit and the PN bit of the released PNCs to "1". Thus, only the released PNCs are considered in the PN shutdown message. The

coordinator transmit a PN shutdown message by setting the PN shutdown bit and all PN bits of the released PNCs to "1". Additionally, the top-level PNC coordinator reset the according PN reset timer of the released PNCs once

The receiving nodes shall react immediately in dependency of the PNC network role either intermediate PNC coordinator or sub ordinates node.

coordinator shall immediately forward requests for a synchronized PNC

the <Bus>Nm, to minimize the delay for propagation of PN shutdown

immediately forward an indication of a received PN shutdown messages to

coordinator release at least one PNC. Therefore, a top-level PNC

*Dependencies:* SRS\_Nm\_02517

*Supporting Material:* --

*Type:* Draft

⌋(RS\_BRF\_01088)

⌈

⌈

⌈

intermediate PNC coordinators and sub ordinated nodes.

25 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

*Rationale:* Requests for synchronized PNC shutdown shall be immediately forwarded to

the ComM, to minimize the delay for propagation of PN shutdown messages

PNC coordinator shall handle requests for a synchronized PNC shutdown. Therefore, all information of indicated PNCs which has to be released shall be transformed to a byte array, where each bit represents a particular PNC. This PN information shall be created and transmitted per affected <Bus>NM

within the PNC network

**6.1.7.15 [SRS\_Nm\_02545] <Bus>NM shall handle requests for** 

*Use Case:* Synchronized PNC shutdown of the PNC within the network

**6.2.1.1 [SRS\_Nm\_00054] There shall be a deterministic time from the point**

**where all nodes agree to go to bus sleep to the point where bus is** 

*Description:* The time required from the point in time when the NM of each ECU agree on

*Rationale:* Determinism of network behavior, guarantee of synchronized sleep-mode

shutting down a communication system and the point in time when the communication system is really shutting down, has to be deterministic (guarantee of min time and max time). This time must be statically

*Dependencies:* SRS\_Nm\_02517

*Dependencies:* SRS\_Nm\_02517

**synchronized PNC shutdown**

channel.

**6.2 Non-Functional Requirements (Qualities)**

configurable cluster.

*Supporting Material:* --

*Type:* Draft

*Supporting Material:* --

<span id="page-25-1"></span>**6.2.1 Timing Requirements**

**switched off.**

*Use Case:* See Rationale

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01688)

<span id="page-25-0"></span>⌋(RS\_BRF\_01088)

⌋(RS\_BRF\_01088)

⌈

⌈

*Use Case:* Forwarding of a synchronized PNC shutdown request to support a PNC shutdown almost in the same point in time

*Description:* The <Bus>NM of an ECU in role a top-level PNC coordinator or intermediate

*Rationale:* Requests for synchronized PNC shutdown shall be merged and forwarded as PN information to all affected <Bus>Nm channels

26 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

<span id="page-26-0"></span>**6.2.2 Resource Usage**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

**ECUs**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* Flexibility *Use Case:* See Rationale

*Rationale:* Predictability

*Dependencies:* [SRS\_Nm\_00149]

*Rationale:* Determinism

⌈

⌋()

⌈

⌋()

⌈

⌋()

⌈

**generated by NM itself.**

be specified.

bus wakeup

the timing).

NM.

*Use Case:* Prediction of bus load for NM on the specific bus

27 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

**6.2.2.4 [SRS\_Nm\_00145] On a properly configured node, NM shall tolerate a** 

*Description:* On a properly configured node, NM shall tolerate a loss of a predefined

have to be described in the specification. *Rationale:* Robustness: There shall be no need for NM to receive every NM message.

**loss of a predefined number of NM messages**

**6.2.2.1 [SRS\_Nm\_00142] NM shall guarantee an upper limit for the bus load** 

*Description:* NM shall not exceed a specified upper limit of bus load. This bus load has to

*Use Case:* Avoid solution like in ISO 17356-5: NM Specification: alive messages after

**6.2.2.2 [SRS\_Nm\_00143] The bus load caused by NM shall be predictable.**

*Description:* The bus load caused by NM shall be predictable. The bus load for normal

**6.2.2.3 [SRS\_Nm\_00144] NM shall support communication clusters of up to 64** 

*Description:* Communication clusters of up to 64 ECUs / controllers shall be supported by

operation (no error occurred) has to be specified or calculable (dependent on

number of NM messages. The limitations of the number of message losses

A loss of one message (in case of bursts) shall have no impact on the NM

Example: 3% in normal operation, 6% Bus load peak.

behaviour. *Use Case:* Loss of NM-message(s) must be tolerated

*Use Case:* Jitter of NM-message(s) must be tolerated

*Use Case:* Usage of NM on different processor architectures

**6.2.2.7 [SRS\_Nm\_00149] The timing of NM shall be configurable.**

- pre-compile or - post-compile or - post build.

node specific.

are ready to sleep.

**6.2.2.5 [SRS\_Nm\_00146] The NM shall tolerate a time jitter of NM messages in** 

*Description:* The NM shall tolerate a time jitter of NM messages in one or more ECUs.

**6.2.2.6 [SRS\_Nm\_00147] The NM algorithm shall be processor independent.**

*Description:* The algorithm of NM shall not rely on processor specific mechanisms. It shall be realizable on every processor architecture.

*Description:* All timing parameters of the NM (e.g., the cycle timing of message sent on the communication media) shall be configurable.

*Use Case:* 1. Time until network is shut down after all nodes have indicated that they

whether it is ready to sleep or not.

NM Implementation shall support at least one of the following strategies:

SWS shall define which of parameters are cluster specific and which are

2. Time interval between two consecutive status indications of a node,

3. Determination of timing depending on the configurable number of nodes.

The limitations of the jitter have to be described in the specification.

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* Re-use

⌋(RS\_BRF\_01160,RS\_BRF\_01048)

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* Flexibility

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01464)

*Rationale:* Robustness

**one or more ECUs**

⌋()

⌈

⌋()

⌈

⌈

28 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

<span id="page-28-0"></span>**6.2.3 Hardware independency**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-28-2"></span>**6.3.1 Resource Usage**

*Type:* Valid

*Rationale:* Re-use

**6.3.2 Transmission Confirmation**

*Dependencies:* -- *Supporting Material:* --

<span id="page-28-3"></span>⌋(RS\_BRF\_01552)

⌋(RS\_BRF\_01552)

⌈

⌈

⌈

**from the communication bus**

<span id="page-28-1"></span>**6.3 CAN Specific Requirements**

**system dependent parts**

2006).

**immediately transmit the confirmation**

29 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

**6.2.3.1 [SRS\_Nm\_00154] The Network Management API shall be independent** 

*Rationale:* Common, standardized interface to application and ECU state manager. *Use Case:* Usage of NM on different types of bus; only one interface independent of the

**6.3.1.1 [SRS\_Nm\_00148] The specification and implementation shall be splitup into a communication system independent and communication** 

*Description:* The specification and implementation shall be split-up into a communication

communication system abstraction).

**6.3.2.1 [SRS\_Nm\_02510] For CAN NM it shall be optionally possible to** 

*Use Case:* CAN NM Software Architecture (AUTOSAR SC decision from Apr 25th,

system independent and communication system dependent parts (the

communication system dependent parts shall be based on the

communication bus i.e. equal for CAN and FlexRay.

*Description:* The Network Management API shall be independent from the

underlying bus architecture.

transmission confirmation is generated at the transmission request to the

tool, the actual transmit confirmation to inform the Nm about a successful transmission can be regarded as redundant. Since the maximum arbitration time is known it is acceptable to immediately raise the confirmation at the

Moreover, implementation of superfluous actual transmission confirmation in

such a system only for one NM message would mean a significant performance loss regarding the execution time of the overall CAN Interface/Driver layer making the calculated time schedule inefficient.

management related communication configured for an active NM node. By default network management related communication shall be enabled.

not relevant for the ECU. The algorithm uses the Partial Network request

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-29-0"></span>**6.3.3 Diagnostic Service**

**active NM node**

*Use Case:* Diagnostics *Dependencies:* SRS\_Nm\_02511

*Type:* Valid

*Supporting Material:* --

<span id="page-29-1"></span>**6.3.4 Partial Networking**

*Type:* Valid

*Rationale:* -- *Use Case:* --

⌋(RS\_BRF\_01720)

⌋(RS\_BRF\_01704)

⌈

⌈

*Description:* For CAN NM it shall be optionally possible that the NM message

*Rationale:* If the bus access is completely regulated through an offline system design

**6.3.3.1 [SRS\_Nm\_02512] The NM shall give the possibility to enable or disable the network management related communication configured for an** 

*Description:* The NM shall give the possibility to enable or disable the network

*Rationale:* Conformance to ISO 14229 CommunicationControl (28 hex) service

CAN Interface layer.

transmission request time.

*Use Case:* Usage of CAN NM in a deterministic bus system.

30 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

**6.3.4.1 [SRS\_Nm\_02527] CanNm shall implement a filter algorithm dropping all** 

*Description:* CanNm shall implement a filter algorithm dropping all NM messages that are

information included with CAN NM.

**NM messages that are not relevant for the ECU**

*Dependencies:* SRS\_Nm\_02517

⌋(RS\_BRF\_01088,RS\_BRF\_01704)

*Dependencies:* SRS\_Nm\_02517

⌋(RS\_BRF\_01088,RS\_BRF\_01704)

**6.3.4.2 [SRS\_Nm\_02528] CanNm shall provide a service which allows for** 

*Description:* CanNm shall provide a service which allows for spontaneous sending of NM

*Rationale:* A PN request originating from the ECU needs to be sent out as fast as

**6.3.4.3 [SRS\_Nm\_02529] If partial networking is used, the ECU shall secure** 

*Description:* If partial networking is used, the ECU shall secure that the first message on

*Rationale:* If all ECUs on the bus use partial networking, they use the CAN transceiver

**6.3.4.4 [SRS\_Nm\_02530] CanIf shall provide an optional channel-specific TX** 

*Description:* CanIf shall provide an optional channel-specific TX filter. In blocking mode,

filter shall pass every PDU transmitted by an upper layer.

the bus is the wakeup frame. This requirement will be implemented in CanIf.

with the partial networking extensions. These transceivers only wake up after

the filter shall only pass transmission of wakeup frames. In pass mode the

**that the first message on the bus is the wakeup frame.**

receiving the Wakeup Frame.

possible to avoid long latency

**spontaneous sending of NM messages.**

messages.

*Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

⌋(RS\_BRF\_01088)

**filter**

*Type:* Valid

*Rationale:* -- *Use Case:* --

*Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01088)

*Dependencies:* SRS\_Nm\_02517

*Dependencies:* SRS\_Nm\_02517

**check wake-up flags in the transceiver**

⌈

⌈

⌈

⌈

31 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

*Description:* CanIf shall provide the possibility to initiate clear and check wake-up flags in

**6.3.4.5 [SRS\_Nm\_02531] CanIf shall provide the possibility to initiate clear and** 

the transceiver

**enable pass mode on the CanIf TX filter**

the CanIf TX filter

**and check wake-up flags in the transceiver**

in the transceiver

**6.3.4.6 [SRS\_Nm\_02532] When full communication is requested, CanSm shall** 

*Description:* When full communication is requested, CanSm shall enable pass mode on

**6.3.4.7 [SRS\_Nm\_02533] CanSm shall provide the possibility to initiate clear** 

*Description:* CanSm shall provide the possibility to initiate clear and check wake-up flags

**6.3.4.8 [SRS\_Nm\_02534] CanSm shall support a validPN shutdown sequence**

*Description:* CanSm shall support a validPN shutdown sequence (CAN CC STOP -> CAN TRCV STANBY -> CAN CC SLEEP)

*Rationale:* -- *Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Rationale:* -- *Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Rationale:* -- *Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Rationale:* -- *Use Case:* --

*Supporting Material:* --

⌈

⌈

⌈

None.

*Dependencies:* SRS\_Nm\_02517

⌋(RS\_BRF\_01088,RS\_BRF\_01920)

*Dependencies:* SRS\_Nm\_02517

⌋( RS\_BRF\_01088,RS\_BRF\_01704)

*Dependencies:* SRS\_Nm\_02517

⌋( RS\_BRF\_01088,RS\_BRF\_01920)

*Dependencies:* SRS\_Nm\_02517

<span id="page-31-0"></span>⌋( RS\_BRF\_01088,RS\_BRF\_01704)

**6.4 FlexRay Specific Requirements**

32 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement 

<span id="page-32-0"></span>**7 References** 

<span id="page-32-1"></span>**7.1 Deliverables of AUTOSAR** 

AUTOSAR\_SRS\_BSWGeneral.pdf

[3] Specification of the Virtual Functional Bus

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] General Requirements on Basic Software Modules

AUTOSAR\_TPS\_StandardizationTemplate.pdf

[6] [DOC\_VFB] Specification of the Virtual Functional Bus

[1] Layered Software Architecture

AUTOSAR\_EXP\_VFB.pdf

AUTOSAR\_TR\_Glossary.pdf

AUTOSAR\_EXP\_VFB.pdf

AUTOSAR\_RS\_Features.pdf

[1] ISO 17356-5: NM Specification

[5] Software Standardization Template

[7] Requirements on AUTOSAR Features

<span id="page-32-2"></span>**7.2 Related standards and norms**

<span id="page-32-4"></span>[4] AUTOSAR Glossary

<span id="page-32-3"></span>**7.2.1 ISO 17356-5**

[www.iso.org](http://www.iso.org/)

33 of 33 Document ID 3: AUTOSAR\_SRS\_NetworkManagement