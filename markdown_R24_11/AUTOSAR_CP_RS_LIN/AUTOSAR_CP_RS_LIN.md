**Document Title** Requirements on LIN

**Document Change History**

• Support IEEE 1722 Tunneling

• Editorial changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

published

modification)

5

1 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

• Changed Document Status from Final to

• LIN Slave Support (CONC\_631)

17987:2016 (with no functional

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

timer to connection specific

• Added [\[SRS\\_Lin\\_01593\]](#page-36-0) to make TP

• Replaced references to LIN 2.1 by ISO

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 42

• Changed [\[SRS\\_Lin\\_01514\]](#page-20-0) to solve inconsistency on channel state upon

• Corrected [\[SRS\\_Lin\\_01564\]](#page-17-0) to fit to

• Added requirement tracing section

• Changed [\[SRS\\_Lin\\_01564\]](#page-17-0) Schedule Table change request buffering

• Added [\[SRS\\_Lin\\_01592\]](#page-39-0) Transmission

• Traceability of BSWAndRTE\_Features

• Change [\[SRS\\_Lin\\_01588\]](#page-35-0) – Add

• Conformation the use of the terms cluster, network, bus and channel

• Additional requirements for the LIN

• Document meta information extended

• Small layout adaptations made

• "Revision Information" added

• Extend description of rationale of

requirement of wake pin

of functional requests by LinTp

• Changed [\[SRS\\_Lin\\_01534\]](#page-39-1) LinTp support for half-duplex physical

• TPS\_STDT\_0078 formatting

current priority handling of LIN Schedule

initialization

connections

• Delete [BSW01527]

• Add LIN 2.1 support

Transceiver Driver

• Legal disclaimer revised

• Legal disclaimer revised

• "Advice for users" revised

• Legal disclaimer revised

[\[SRS\\_Lin\\_01555\]](#page-25-0)

Table

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

Administration

5

2 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

2017-12-08 4.3.1

2016-11-30 4.3.0

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-03 4.0.1 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

4

Administration • Initial Release

3 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

2006-05-16 2.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-6-0) 7

[2 Conventions to be used](#page-7-0) 8

[3 Acronyms and abbreviations](#page-8-0) 9

[4 Requirements Specification](#page-9-0) 10

[4.1 Functional Requirements](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.1 LIN General](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.1.1 General Requirements](#page-9-3) . . . . . . . . . . . . . . . . . . 10 [4.1.1.2 Initialization](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.1.1.3 Normal Operation](#page-12-1) . . . . . . . . . . . . . . . . . . . . . 13 [4.1.1.4 Shutdown Operation](#page-13-0) . . . . . . . . . . . . . . . . . . . 14 [4.1.2 LIN Interface](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.1.2.1 General requirements](#page-14-1) . . . . . . . . . . . . . . . . . . 15 [4.1.2.2 Initialization](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.1.2.3 Normal Operation](#page-17-1) . . . . . . . . . . . . . . . . . . . . . 18 [4.1.2.4 Shutdown Operation](#page-22-0) . . . . . . . . . . . . . . . . . . . 23 [4.1.2.5 Fault Operation](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . 24 [4.1.3 LIN Driver](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [4.1.3.1 General requirements](#page-23-2) . . . . . . . . . . . . . . . . . . 24 [4.1.3.2 Initialization](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . 27 [4.1.3.3 Normal Operation](#page-27-0) . . . . . . . . . . . . . . . . . . . . . 28 [4.1.3.4 Shutdown Operations](#page-28-0) . . . . . . . . . . . . . . . . . . 29 [4.1.3.5 Fault Operation](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . 30 [4.1.4 LIN Transceiver Driver](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . 31 [4.1.4.1 General Requirements](#page-30-1) . . . . . . . . . . . . . . . . . . 31 [4.1.4.2 Configuration](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . 31 [4.1.4.3 Initialization](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32 [4.1.4.4 Normal Operation](#page-32-0) . . . . . . . . . . . . . . . . . . . . . 33 [4.1.5 LIN Transport Layer](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . 37 [4.1.5.1 Configuration](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . 37

[4.2 Non-Functional Requirements \(Qualities\)](#page-37-0) . . . . . . . . . . . . . . . . . . 38 [4.2.1 LIN General](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [4.2.2 LIN Interface](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [4.2.3 LIN Driver](#page-37-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [4.2.4 LIN Transceiver Driver](#page-37-4) . . . . . . . . . . . . . . . . . . . . . . . 38 [4.2.5 LIN Transport Layer](#page-37-5) . . . . . . . . . . . . . . . . . . . . . . . . 38 [4.2.5.1 General requirements](#page-37-6) . . . . . . . . . . . . . . . . . . 38 [4.2.5.2 Initialization](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . 39 [4.2.5.3 Normal Operation](#page-39-2) . . . . . . . . . . . . . . . . . . . . . 40 [4.2.5.4 Fault Operation](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . 43

5 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

[2.1 Document Conventions](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2 Requirements Guidelines](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

[5 Requirements Tracing](#page-43-0) 44

[6 References](#page-45-0) 46

[A Change history of AUTOSAR traceable items](#page-46-0) 47

[lease R23-11](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [A.1.1 Added Requirements in R23-11](#page-46-2) . . . . . . . . . . . . . . . . . 47 [A.1.2 Changed Requirements in R23-11](#page-46-3) . . . . . . . . . . . . . . . . 47 [A.1.3 Deleted Requirements in R23-11](#page-46-4) . . . . . . . . . . . . . . . . . 47

[lease R24-11](#page-46-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [A.2.1 Added Requirements in R24-11](#page-46-6) . . . . . . . . . . . . . . . . . 47 [A.2.2 Changed Requirements in R24-11](#page-46-7) . . . . . . . . . . . . . . . . 47 [A.2.3 Deleted Requirements in R24-11](#page-47-0) . . . . . . . . . . . . . . . . . 48

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-46-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-46-5)

6 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

<span id="page-6-0"></span>**1 Scope of Document**

• LIN Transceiver Driver (LinTrcv)

• LIN Transport Layer (LinTp)

(module names in brackets):

• LIN Interface (LinIf)

• LIN Driver (Lin)

specification).

This document specifies the requirements for the following Basic Software Modules

The intention is to reference as much as possible to the ISO 17987 specifications [\[1\]](#page-45-1). The behavior covers LIN master nodes and LIN slave nodes. It is the goal to support LIN nodes already existing on the market (i.e. that conforms to the respective

Note: The ISO 17987 specifications cover ISO 14229-7 [\[2\]](#page-45-2) and the behavior of previous versions of LIN specifications: LIN 2.2, LIN 2.1, LIN 2.0 and LIN 1.3 by LIN Consortium.

7 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

The reader of this document should know the LIN specifications.

See Annex B of ISO 17987-3 [\[3\]](#page-45-3) for compatibility information.

<span id="page-7-0"></span>**2 Conventions to be used**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

The subchapters are only applied, if they are needed. See following structure.

8 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

<span id="page-7-1"></span>**2.1 Document Conventions**

<span id="page-7-2"></span>**2.2 Requirements Guidelines**

the following headlines (where applicable):

• LIN General requirements

• LIN Transceiver Driver

• LIN Transport Layer (TP)

• Functional requirements

• Non-functional requirements

• LIN Interface

• Configuration

• Initialization

• Normal Operation

• Shutdown Operations

• Fault Operation

• LIN Driver

The "Requirements on LIN" is divided into five sections.

([\[4\]](#page-45-4)).

Traceability ([\[4\]](#page-45-4)).

response, i.e. Break, synch, PID, Data (1-8) and checksum In the ISO 17987 specifications, this is called just frame. LIN\_PDU is more precise and omits confusion.

channel). One LIN bus could have more than one Schedule

a LIN master node. It will initiate LIN-PDU's and confirm/ indicate LIN-PDU's. It will be called by upper layers.

sleep-mode is used in similar manner. To be consequent

have many names, it is also known as SCI and ESCI.

active schedule table in a LIN master node.

protocol communication stack.

here only sleep-mode is used.

<span id="page-8-0"></span>**3 Acronyms and abbreviations**

on LIN that are not included in the AUTOSAR Glossary [\[5\]](#page-45-5).

Acronym: Description:

Abbreviation: Description:

FF First Frame

LIN Local Interconnect Network

N\_PDU Network Protocol Data Unit PDUR Protocol Data Unit Router N\_SDU Network Service Data Unit

MRF Master Request Frame SRF Slave Response Frame

N\_TA Extended Addressing Mode Connection

UART Universal Asynchronous Receiver Transmitter. Dear children

9 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

CF Consecutive Frames SF Single Frames

The glossary below includes acronyms and abbreviations relevant to the Requirements

LIN-PDU LIN Protocol Data Unit is the LIN header and the LIN

LIN-SDU LIN Service Data Unit. The data-part of the LIN response. Schedule Table A Schedule Table determines the traffic on a LIN bus (one

Schedule Table Handler The Schedule Table Handler is placed at the LIN Interface of

Schedule Table Manager Keeps track of all available schedule and processes the

LIN Interface Module name LinIf. LIN Interface, describes the ISO 17987

Sleep-mode In the ISO 17987 specifications the term stand-by and

LIN Driver Module name Lin. Describes the Software Driver.

Table.

<span id="page-9-0"></span>**4 Requirements Specification**

<span id="page-9-1"></span>**4.1 Functional Requirements**

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

ISO 17987-3 [\[3\]](#page-45-3):

ISO 17987-2 [\[6\]](#page-45-6):

bytes of the LIN-PDU)

• Clause 5.3 Schedules tables

• Clause 5.5 Status Management

• Clause 5 Network Management • Clause 7 Transport Layer Protocol

option (see [\[SRS\\_Lin\\_01579\]](#page-37-7) ).

as a precompiled option.

details.

configuration):

handling specific bytes in the LIN-PDU)

• Clause 6 Node Configuration and identification

• Clause 9 Diagnostic communication requirements ( partly )

<span id="page-9-3"></span>**4.1.1.1 General Requirements**

<span id="page-9-2"></span>**4.1.1 LIN General**

LIN.

d

*Description:*

This chapter describes all requirements driving the work to define the Requirements of

<span id="page-9-4"></span>**[SRS\_Lin\_01576] The ISO 17987 specifications shall be reused as far as possible**

The following sections in the ISO 17987 specifications shall be reused

• Clause 5.2 Frame (handling of different types of LIN-PDUs, not the specific

• Clause 5.4 Task Behaviour Model (handling of LIN-PDUs and errors. Not

The diagnose classes II and III in AUTOSAR are optional and a precompiled

The Diagnostic Transport Protocol is also used by the node configuration and identification in the ISO 17987 specifications, so it is mandatory in AUTOSAR

The remaining chapters in the ISO 17987 specifications will not be reused as is. Refer to the corresponding LIN Driver and Interface sections for the exact

There are optional functionality in the ISO 17987 specifications (e.g. in the

5

10 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

5

4

• All other optional functionality is decided by the design.

• Application Program Interface Specification

non-ISO versions of the LIN specification, too.

ID, except for the reserved LIN ID's (MRF and SRF)

<span id="page-10-0"></span>**[SRS\_Lin\_01504] The usage of AUTOSAR architecture shall be applicable for LIN**

*Rationale:* Modelling and implementation of LIN master nodes according to LIN 2.1, LIN

11 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

[\[SRS\\_Lin\\_01579\]](#page-37-7) for the LIN TP.

inside the vehicle architecture.

17987-3 [\[3\]](#page-45-3) clause 5.2.2.7 Checksum)

*Dependencies:* [\[SRS\\_Lin\\_01577\]](#page-14-2), [\[SRS\\_Lin\\_01578\]](#page-23-3), [\[SRS\\_Lin\\_01579\]](#page-37-7)

ISO 17987 specifications [\[1\]](#page-45-1)

*Description:* The AUTOSAR LIN should cover LIN master nodes.

2.2 and ISO 17987.

17987 specifications.

*Rationale:*

*Supporting Material:*

**master nodes**

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

–

c

d

c

*Use Case:* –

The following item shall be used with AUTOSAR adaptations:

4

The [\[SRS\\_Lin\\_01577\]](#page-14-2) will take care that the LIN Interface is compatible with the ISO 17987 specifications, also [\[SRS\\_Lin\\_01578\]](#page-23-3) for the LIN Driver and

The usage of nodes with previous LIN versions is already covered with the ISO

If a cluster nodes based on previous/non-ISO versions of the LIN specification, the LIN Master has to support the configuration services of the previous/

Reuse of existing standards. This ensures the reusability of LIN slave ECU's

Each ISO 17987 LIN Master will support both models to assign LIN IDs ( "2.0" and "2.1 or later" ), the enhanced checksum for LIN 2.x/ISO 17987 and the classic checksum for LIN 1.x slaves and diagnostic messages (see ISO

The checksum models (classic and enhanced) will be configurable for each LIN

The LIN Physical Layer Specification is not in the scope of AUTOSAR

<span id="page-11-1"></span>**[SRS\_Lin\_01598] The usage of AUTOSAR architecture shall be applicable for LIN**

*Rationale:* Modelling and implementation of LIN slave nodes according to LIN 1.3, LIN 2.0,

<span id="page-11-0"></span>**[SRS\_Lin\_01594] LIN slave shall support the node configuration and identifica-**

This requirement is only applicable to LIN slave nodes.

12 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

LIN slave nodes shall support the mandatory node configuration and

identification services to assign frame IDs and to retrieve the node identification information. LIN slave nodes shall also support the assign node address for

**slave nodes**

*Use Case:* – *Dependencies:* –

**tion services for slave nodes.**

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

d

c

d

c

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

*Description:* The AUTOSAR LIN should cover LIN slave nodes.

LIN2.1, LIN2.2 and ISO 17987.

Concept 631 "LIN Slave Support"

diagnostics (NAD) service.

ISO 17987-3 [\[3\]](#page-45-3) specification

*Use Case:* Basic functionality and support of LIN conformance test

*Rationale:* Implementation of the LIN standard.

<span id="page-12-0"></span>**4.1.1.2 Initialization**

d

c

d

*Description:*

*Rationale:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

*Description:*

*Supporting Material:*

*Dependencies:* –

<span id="page-12-1"></span>**4.1.1.3 Normal Operation**

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

–

**defined schedule table(s) in master nodes.**

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

<span id="page-12-3"></span>**[SRS\_Lin\_01590] The node configuration of LIN slaves shall only be done via**

This shall avoid non LIN-conform configuration methods.

(assign IDs, NADs, . . .) of LIN slaves.

*Rationale:* This shall be part of the verification of the system design. *Use Case:* LIN node configuration at bus start or after a node fault

<span id="page-12-2"></span>**[SRS\_Lin\_01522] LIN-SDU shall be copied consistently for transfer**

ISO 17987 specifications [\[1\]](#page-45-1)

Driver before transmission.

transmission and reception.

after reception.

The AUTOSAR LIN should cover the "normal" behavior to do the configuration

The data from the upper layers needs to be copied consistently to the LIN

The data from the LIN Driver shall be copied consistently to the upper layers

Basic functionality. Guarantee 100% message LIN-SDU consistency for

The consistent coping includes the payload (data) and the flags.

Needed for every LIN-PDU transmission/reception on the LIN Bus.

13 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

<span id="page-13-0"></span>**4.1.1.4 Shutdown Operation**

d

*Description:*

*Use Case:*

*Supporting Material:*

c

None

*Dependencies:* –

**4.1.1.4.1 Fault Operation**

–

**nel shall go back to the running mode**

In detail:

afterwards.

*Rationale:* Safe wakeup and sleep handling.

requests a wakeup.

transmit a wakeup-request

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01104](#page-43-2)

<span id="page-13-1"></span>**[SRS\_Lin\_01560] If a wakeup occurs during transition to sleep-mode, this chan-**

go back to the running mode. The upper layer shall be notified.

Stop operation should be cancelled, and upper layer notified.

The following use-cases shall be detected for LIN slave:

14 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

another node will transmit a wakeup-request.

The following use-cases shall be detected for LIN master nodes:

If the master is processing the go-to-sleep command and the upper layer

There is a time from the go-to-sleep command is transmitted on the bus until it is confirmed in the LIN Interface. During this time it is possible that a slave will

If the slave is processing a sleep transition and a wakeup request is received. There is a time after a sleep mode frame is received or a bus idle condition is detected until confirmation in upper layer. During this time, it is possible that

If an upper layer wake-up is received during Stop:

If a bus wake-up is received during Stop:

If a wakeup occurs during transition to sleep-mode, the affected channels shall

Stop process should be completed, and network affected LIN cluster started

<span id="page-14-0"></span>**4.1.2 LIN Interface**

d

*Description:*

<span id="page-14-1"></span>**4.1.2.1 General requirements**

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

<span id="page-14-2"></span>**[SRS\_Lin\_01577] It shall be compatible to LIN protocol specification**

reused by the LIN Interface:

bytes of the LIN-PDU)

• Clause 5.3 Schedules tables

• Clause 5.5 Status Management

• Clause 5 Network Management

handling specific bytes in the LIN-PDU)

<span id="page-14-3"></span>**[SRS\_Lin\_01551] One LIN Interface shall support one or more LIN Drivers.**

shall support one or more LIN Drivers.

There shall only be one instance of the LIN Interface in each ECU.

5

15 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

One ECU might contain more than one LIN channel. Thus the LIN Interface

ISO 17987-3 [\[3\]](#page-45-3):

ISO 17987-2 [\[6\]](#page-45-6):

specifications.

*Rationale:* Basic LIN functionality

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:*

c

d

LIN protocol version.

ISO 17987-2 [\[6\]](#page-45-6) ISO 17987-3 [\[3\]](#page-45-3)

The following parts and clauses of the ISO 17987 specifications shall be

• Clause 5.2 Frame (handling of different types of LIN-PDUs, not the specific

• Clause 5.4 Task Behaviour Model (handling of LIN-PDUs and errors. Not

The ISO 17987 specifications cover the behavior of previous versions of LIN

If a cluster uses slave nodes based on previous/non-ISO versions of the LIN specification, the LIN Master node has to support the behavior of this previous

4

<span id="page-15-0"></span>**[SRS\_Lin\_01568] The LIN Interface implementation and interface shall be inde-**

The implementation may depend on the amount of available resources of the

The different mechanisms of hardware access are encapsulated by the LIN

The LinIf shall have forward L-PDUs to the LSduR. Additional Information: The LinIf must have exactly one upper layer module which perform the PDU routing with frame specific information. Therefore a L-PDU must be split in frame specific information and payload. Frame specific information must be added to

meta data and payload must be assigned to the according PDU ID.

*Use Case:* Time Synchronous and Non-Time Synchronous Control Frames Format to

16 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

Support Tunneling of CAN and LIN

[\[7,](#page-45-7) IEEE1722]

*Rationale:* Devices, which use more than one LIN channels, exist on the market.

*Use Case:* – *Dependencies:* –

–

**pendent from underlying LIN hardware.**

driver. *Rationale:* Portability and reusability.

*Dependencies:* [\[SRS\\_Lin\\_01552\]](#page-24-0)

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00280](#page-44-0)

–

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01000](#page-43-3)

underlying hardware.

<span id="page-15-1"></span>**[SRS\_Lin\_01599] LinIf Forwarding of L-PDUs to LSduR**

*Use Case:* If the underlying LIN device driver just handles one controller the

implementation of the LIN interface may be more efficient.

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

c

d

c

d

c

<span id="page-16-0"></span>**4.1.2.2 Initialization**

**nel separately**

*Description:*

*Supporting Material:*

**ration sets.**

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

–

*Rationale:* –

*Dependencies:* –

d

c

d

c

<span id="page-16-1"></span>**[SRS\_Lin\_01569] The LIN Interface shall support initialization of each LIN chan-**

*Use Case:* If there are more than one LIN channels, than there exist more than one

<span id="page-16-2"></span>**[SRS\_Lin\_01570] The LIN Interface shall support dynamic selection of configu-**

17 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

The LIN Interface shall support initialization of each LIN channel separately.

Comparing with the ISO 17987 specifications' APIs, the LIN Interface init will do

The LIN Interface shall support the dynamic selection of at least one static configuration set by a parameter passed via the initialization interface.

The selection of the appropriate configuration set itself as well as the way to incorporate the configuration sets into the ECU (Post-Build, Pre-Compile) is not

The selection of at least one static configuration set shall be done by a

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01136,](#page-43-4) [RS\\_BRF\\_01096](#page-43-5)

both work of l\_ifc\_init and l\_sys\_init

parameter.

LDF-files.

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01136](#page-43-4)

affected by this requirement. *Rationale:* Support of different configurations during runtime

<span id="page-17-1"></span>**4.1.2.3 Normal Operation**

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01592](#page-43-6)

table manager shall:

• Keep a list of schedule table

and schedule table requests.

Example system start:

Sequence b) c) d) a) a) a)...

Sequence ... a) a) f) a) a) ...

Example re-init of a node after a node-reset

it will be overwritten by a newer request.

execute

**nodes.**

*Description:*

*Rationale:*

*Use Case:*

*Dependencies:* –

–

*Supporting Material:*

c

d

<span id="page-17-0"></span>**[SRS\_Lin\_01564] A Schedule Table Manager shall be available for LIN master**

This requirement is only applicable to LIN master nodes.

• Execute a schedule table once or continuously

tables. Priority handling is not handled inside LinStack.

necessarily extension to the schedule table handler.

a) "Run"- schedule table (execution continuously, low priority 1 ) b) "Wakeup"- schedule table (execution one time, high priority 10) c) "Node-01-init"- schedule table (execution one time, high priority 9) d) "Node-02-init"- schedule table (execution one time, high priority 8)

e)"Run"- schedule table (execution continuously, low priority 1 )

18 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

f) "Node-02-init"- schedule table (execution one time, high priority 8)

The schedule table manager will keep schedule table to execute. The schedule

• Be able to receive requests from an upper layer which schedule table to

One or more modules from an upper layer will create a sequence of schedule tables and request the schedule table manager to execute specific schedule

The schedule table manager will only coordinate the running schedule table

In the ISO 17987 specifications, the application interfaces directly to the LIN API. In AUTOSAR above modules shall be able to independently request a schedule table to be executed. Therefore the schedule table manager is a

There exist one memory space for the "continuously execution schedule table",

<span id="page-18-0"></span>**[SRS\_Lin\_01546] The LIN Interface shall contain a Schedule Table Handler for**

This requirement is only applicable to LIN master nodes.

table" should occur at the end of the current schedule table.

ISO/TR 17987-5 [\[8\]](#page-45-8), clause 4.3.6.1 (LIN API l\_sch\_tick)

<span id="page-18-1"></span>**[SRS\_Lin\_01561] The LIN Interface shall define a main function per channel**

schedule table handler for the corresponding channel.

*Use Case:* If an ECU is connected to three LIN buses there are three main functions that execute corresponding schedule table for each channel.

19 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

For LIN master nodes, the main function is responsible for executing the

For LIN slave nodes, the main function is responsible for timeout observation

The schedule table handler will handle the transmission and reception of the LIN-PDUs on the LIN bus. It will query the Schedule table manager when active schedule table has reached the point to start transmission or reception of the LIN-PDU (i.e. when a schedule entry is due). The schedule table handler shall notify the upper layer about a successful / erroneous LIN-PDU transfer /

The ISO 17987 specifications define that the change of a schedule table occur

A schedule table change from a "continuously execution schedule table" to a "execution one time schedule table" should occur at the next timeslot. A schedule table change from a "execution one time schedule table" to a "continuously execution schedule table" or other "execution one time schedule

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01592](#page-43-6)

reception through callbacks.

at the end of a timeslot. The recommendation:

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01056](#page-43-7)

for the corresponding channel.

**LIN master nodes.**

*Description:*

*Rationale:* – *Use Case:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* [\[SRS\\_Lin\\_01546\]](#page-18-0)

–

c

d

c

*Dependencies:* [\[SRS\\_Lin\\_01564\]](#page-17-0)

d

<span id="page-19-1"></span>**[SRS\_Lin\_01549] The LIN Interface needs to use a timer service for scheduling**

This requirement is only applicable to LIN master nodes.

function must be called with a given period.

clause 12 LIN description file (LDF).

<span id="page-19-0"></span>**[SRS\_Lin\_01571] Transmission request service shall be provided** *Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01592,](#page-43-6) [RS\\_BRF\\_01544](#page-43-8)

interface for a Sporadic LIN-PDU transmission.

schedule-table rules.

event-triggered frame.

Sporadic frame

transmission and reception must be transported at the right time.

The LIN Interface shall provide a transmission request service.

The LIN Interface transmits the Sporadic LIN-PDU according to the

For LIN master nodes, this service allows an upper layer to request the LIN

For LIN slave nodes, this service allows an upper layer to request the LIN interface for an unconditional LIN response transmission that is allocated to an

The LIN Interface transmits the LIN response after the LIN header of the event-triggered frame (to which the LIN-PDU is allocated to) was received.

ISO 17987-3 [\[3\]](#page-45-3), clause 5.2.4.3 Event-triggered frame and clause 5.2.4.4

*Rationale:* To enable the Sporadic and Event-triggered LIN-PDU behavior in AUTOSAR

20 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

The LIN Interface needs to use a timer service for scheduling. The LIN-PDU

The main function is taking care of the schedule handler, so it means that this

This is adequate to the "time base" that is defined in the ISO 17987-2 [\[6\]](#page-45-6),

**for LIN master nodes**

*Description:*

*Supporting Material:*

*Description:*

*Use Case:* – *Dependencies:* –

*Supporting Material:*

c

*Use Case:* –

*Dependencies:* [\[SRS\\_Lin\\_01561\]](#page-18-1)

d

c

d

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01592](#page-43-6)

*Rationale:* To uphold normal communication.

<span id="page-20-0"></span>**[SRS\_Lin\_01514] The LIN Interface shall inform an upper layer about wake-up**

*Description:* The LIN Interface shall inform an upper layer if a wake-up request was notified

*Use Case:* Wakeup of ECU by LIN. Inform upper layer (ECU State Manager) about the

<span id="page-20-2"></span>**[SRS\_Lin\_01515] The LIN Interface shall provide an API to wake-up a LIN channel**

<span id="page-20-1"></span>**[SRS\_Lin\_01502] The LIN Interface shall support an API for RX/TX notifications.**

*Description:* The PDU router provides APIs for RX notification and TX confirmation. The LIN

5

21 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

The LIN Interface shall provide an API to wake-up a LIN channel cluster.

The LIN Interface shall support that each LIN channel cluster can be woken up

ISO/TR 17987-5 [\[8\]](#page-45-8), clause 4.3.7.4 (LIN API l\_ifc\_wake\_up) and ISO 17987-3

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01104,](#page-43-2) [RS\\_BRF\\_01064](#page-43-9)

by the underlying LIN Driver.

wakeup reason

ECU state manager

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01104](#page-43-2)

[\[3\]](#page-45-3), clause 5.3 Wake up

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01064,](#page-43-9) [RS\\_BRF\\_01544](#page-43-8)

*Rationale:* This allows a clear interface to the upper layers (PDU router). *Use Case:* LIN node implementation with e.g. gateway to other bus systems.

Interface shall use this API.

separately. *Rationale:* Wake-up of LIN by upper layer.

*Rationale:* Basic functionality

*Dependencies:* –

*Supporting Material:*

**events**

d

c

d

c

d

**cluster**

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Dependencies:* –

4

<span id="page-21-0"></span>**[SRS\_Lin\_01558] The LIN Interface shall check for successful data transfer for**

This requirement is only applicable to LIN master nodes.

The LIN Interface shall query the LIN driver if the last message is successful transmitted or received on the LIN bus. This check shall be done by the

When the successful communication\*) is detected the appropriate layer above

\*) ISO 17987-3 [\[3\]](#page-45-3), clause 5.5 Status Management, "Successful\_transfer" shall be set when a frame has been successfully transferred by the node, i.e. a

The schedule table handler may also check if the LIN-PDU violates the maximum frame length. It is however not recommended since the overhead is too big and that all nodes in a LIN channel cluster shall conform to the ISO 17987-6 [\[9\]](#page-45-9) (Data Link Layer (DLL), Network Management and Node

*Supporting Material:*

**LIN master nodes**

*Description:*

*Rationale:* –

*Dependencies:* –

–

**response error signal for LIN slave nodes.**

*Rationale:* Implementation of the LIN standard.

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

*Supporting Material:*

*Description:*

c

d

c

d

–

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

schedule table handler.

Configuration (NMNC) test specification).

frame has either been received or transmitted.

*Use Case:* The normal implementation would be to make the check in the main function called periodically after the LIN-PDU has been sent.

<span id="page-21-1"></span>**[SRS\_Lin\_01595] The LIN Interface shall support the setting and clearing of the**

This requirement is only applicable to LIN slave nodes.

For LIN slave nodes, the LIN interface shall set and clear the response error

signal according to the conditions described by the LIN standard.

5

22 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

shall be notified.

4

The LIN master node shall be informed about communication errors detected

The LIN Interface shall provide an API to set the sleep state on each LIN bus

LIN Master nodes send a go-to-sleep command when entering sleep state.

Basic functionality and support of LIN conformance test.

<span id="page-22-1"></span>**[SRS\_Lin\_01523] There shall be an API call to set the LIN bus to sleep-mode.**

<span id="page-22-2"></span>**[SRS\_Lin\_01596] The LIN Interface shall provide bus idle condition observation**

This requirement is only applicable to LIN slave nodes.

5

23 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

For LIN slave nodes, the LIN interface shall observe each LIN bus for communication. If no communication occurs for a configurable time, the LIN interface shall inform the upper layer about the sleep state of the LIN bus.

by the slave node.

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01104](#page-43-2)

independently of each other.

ISO 17987 specifications [\[1\]](#page-45-1)

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01104](#page-43-2)

*Rationale:* Implementation of the LIN standard.

ISO 17987-3 [\[3\]](#page-45-3) specification

*Use Case:*

*Supporting Material:*

c

d

c

d

*Description:*

*Supporting Material:*

**for slave nodes.**

*Description:*

*Use Case:* – *Dependencies:* –

*Dependencies:* –

<span id="page-22-0"></span>**4.1.2.4 Shutdown Operation**

*Rationale:* Basic functionality

4

If communication with the master node is not possible anymore, e.g. due to a defect master node or disturbed or broken bus line, the slave node shall transit

The frame processor has to be emulated by LIN Driver if not already supported

The Task Behavior Model (clause 5.4 in the ISO 17987-3 [\[3\]](#page-45-3)) is part of the LIN

The ISO 17987 specifications cover the behavior of previous/non-ISO versions

A device driver using an UART will implement the complete Task Behavior

If a LIN Hardware (e.g. LIN controller) is used, parts of the Task Behavior

24 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

Basic functionality and support of LIN conformance test.

*Use Case:*

*Supporting Material:*

c

none

d

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*Dependencies:* –

<span id="page-23-0"></span>**4.1.2.5 Fault Operation**

<span id="page-23-2"></span>**4.1.3.1 General requirements**

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

Driver.

Model.

*Rationale:* Basic LIN functionality

<span id="page-23-1"></span>**4.1.3 LIN Driver**

to sleep state.

ISO 17987-2 [\[6\]](#page-45-6) specification

<span id="page-23-3"></span>**[SRS\_Lin\_01578] It shall be compatible to LIN Datalinklayer**

by hardware e.g. LIN Controller

of LIN specifications.

Model runs in hardware

ISO 17987-3 [\[3\]](#page-45-3)

<span id="page-24-1"></span>**[SRS\_Lin\_01553] The LIN Driver shall fulfill the general SPAL requirements for**

*Description:* The LIN Driver shall fulfill the general SPAL requirements for Software Modules

LIN Driver is in the same layer as the SPAL Drivers (e.g.: SPI, ADC). Therefore the general SPAL requirements shall be fulfilled by the LIN Driver also, if

as specified in AUTOSAR RS SPAL General [\[10\]](#page-45-10)

AUTOSAR General Requirements on SPAL [\[10\]](#page-45-10)

<span id="page-24-0"></span>**[SRS\_Lin\_01552] The LIN Driver shall offer a Hardware independent interface.**

*Description:* The Interface from LIN Interface to LIN Driver shall be independent from

<span id="page-24-2"></span>**[SRS\_Lin\_01503] An API shall exist that enables the LIN driver to directly copy**

*Rationale:* Same behavior for AUTOSAR COM independently if reception/transmission is

5

25 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

AUTOSAR COM creates the frames to be sent via CAN, LIN and other busses. The frames are transferred "as a block" to the lower layer. The CAN/LIN layers have therefore a need for an efficient read/write access of whole frame buffers

*Rationale:* Re-use of requirements valid for all low level Drivers

**Basic Software Modules.**

d

c

d

c

d

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Upstream requirements:* [RS\\_BRF\\_01000](#page-43-3)

applicable.

*Upstream requirements:* [RS\\_BRF\\_01000](#page-43-3)

–

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

*Rationale:* Portability

*Dependencies:* –

*Supporting Material:*

*Description:*

*Use Case:* –

underlying hardware.

**up to 8 byte directly from/to the frame buffers.**

(1 to 8 bytes).

CAN or LIN based.

*Use Case:* Same LIN Interface can be used for different µCs.

4

<span id="page-25-0"></span>**[SRS\_Lin\_01555] The LIN driver shall have an interface to retrieve transmit /**

<span id="page-25-1"></span>**[SRS\_Lin\_01547] The LIN Driver shall support standard UART and LIN optimized**

The LIN Driver will process the complete frame by it self.

26 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

For LIN master nodes, the LIN Interface shall be able to poll the LIN Driver for

For LIN slave nodes, the transmit/receive notifications shall be indicated to LIN

The LIN Driver is responsible to handle the frame according to the hardware. It should be possible to support the complete the range of hardware from implementation using an UART to a complex LIN hardware controller. Using

*Dependencies:* –

**receive notifications.**

–

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01544](#page-43-8)

transmit/receive notifications.

interface on interrupt level.

SW UART's is out of the scope.

Implement a common driver interface.

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Rationale:* –

*Dependencies:* –

*Use Case:* Basic functionality

–

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

–

c

d

c

**HW**

d

c

<span id="page-26-2"></span>**[SRS\_Lin\_01600] Lin Driver API for Fetching L-PDU Message State**

is added to the ACF header.

[\[7,](#page-45-7) IEEE1722]

*Upstream requirements:* [RS\\_BRF\\_01056,](#page-43-7) [RS\\_BRF\\_01136](#page-43-4)

used in the LIN driver.

parameter.

files.

–

Support Tunneling of CAN and LIN

*Description:* The Lin Driver shall provide an API to fetch the message state of an L-PDU.

*Use Case:* Time Synchronous and Non-Time Synchronous Control Frames Format to

*Rationale:* L-PDUs encapsulated with IEEE1722 protocol require the message state which

<span id="page-26-1"></span>**[SRS\_Lin\_01572] The LIN Driver shall support the initialization of each LIN chan-**

*Rationale:* Hardware specific initialization of the UART, LIN controller. Initiation of variables

27 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

*Use Case:* If there are e.g. 2 LIN channels than there are also 2 different configuration

The LIN Driver shall support the initialization of each LIN channel separately.

The selection of at least one static configuration set shall be done by a

*Status:* DRAFT

*Dependencies:* –

<span id="page-26-0"></span>**4.1.3.2 Initialization**

**nel separately**

*Description:*

*Supporting Material:*

*Dependencies:* –

*Supporting Material:*

d

c

d

c

*Upstream requirements:* [RS\\_Main\\_00280](#page-44-0)

<span id="page-27-2"></span>**[SRS\_Lin\_01573] The LIN Driver shall support dynamic selection of configura-**

<span id="page-27-1"></span>**[SRS\_Lin\_01563] The LIN Driver shall provide a notification for wake-up events**

28 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

The LIN Driver shall notify the LIN Interface in case of a wake-up interrupt. The corresponding callback function itself is implemented inside the LIN

This functionality shall only be implemented, if the LIN Hardware unit has a

The wake-up interrupt shall only be enabled when the channel is in sleep-mode mode. Otherwise a SynchBreak will be considered as a wake-up request.

The LIN Driver shall support the dynamic selection of at least one static configuration set by a parameter passed via the initialization interface.

The selection of the appropriate configuration set itself as well as the way to incorporate the configuration sets into the ECU (Post-Build, Pre-Compile) is not

**tion sets.**

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

d

c

d

*Description:*

*Supporting Material:*

c

*Use Case:* –

*Dependencies:* [\[SRS\\_Lin\\_01514\]](#page-20-0)

–

*Upstream requirements:* [RS\\_BRF\\_01152](#page-43-10)

–

<span id="page-27-0"></span>**4.1.3.3 Normal Operation**

affected by this requirement. *Rationale:* Support of different configurations during runtime

*Upstream requirements:* [RS\\_BRF\\_01064,](#page-43-9) [RS\\_BRF\\_01104](#page-43-2)

wake-up interrupt capability.

*Rationale:* Inform upper layer about the occurrence of a wake-up event

Interface.

<span id="page-28-2"></span>**[SRS\_Lin\_01556] One LIN driver shall be able to handle more than one LIN chan-**

*Description:* One LIN driver shall able to handle more than one LIN channel if the underlying hardware is equipped with more than one identical LIN controllers.

After the LIN Driver is requested to be set to the sleep-mode by the appropriate

• The LIN Driver shall activate sleep-mode as soon as possible after bus is

• Master nodes: After successful transmission of the go-to-sleep-command

• Slave nodes: After successful reception of the go-to-sleep-command or detection of the bus idle condition, the wakeup monitoring shall be activated.

• After wakeup monitoring is active the sleep mode shall be set and can be

*Use Case:* If an ECU uses two channels and it contains two identical UART hardware modules there is only one LIN driver interfacing both UARTs

<span id="page-28-1"></span>**[SRS\_Lin\_01566] Transition to sleep-mode shall be handled**

function call it has to do as follows:

read out by LINif afterwards.

the wakeup monitoring shall be activated.

Each LIN channel shall be handled independently.

29 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01104](#page-43-2)

idle.

*Rationale:* Basic functionality

*Dependencies:* [\[SRS\\_Lin\\_01524\]](#page-29-1)

–

**nel**

d

c

d

*Description:*

*Use Case:* –

*Supporting Material:*

c

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

–

<span id="page-28-0"></span>**4.1.3.4 Shutdown Operations**

*Rationale:* Portability

*Dependencies:* –

*Supporting Material:*

<span id="page-29-1"></span>**[SRS\_Lin\_01524] The LIN Driver shall be able to put the LIN hardware to a re-**

When going to sleep-mode mode, the LIN Driver shall put the corresponding LIN hardware to a reduced power operation mode if supported by hardware.

This requirement does not conflict to [\[SRS\\_Lin\\_01566\]](#page-28-1). This requirement [\[SRS\\_Lin\\_01524\]](#page-29-1) enables the Power Mode in the LIN hardware the other requirement [\[SRS\\_Lin\\_01566\]](#page-28-1) sets the LIN driver in sleep-mode mode.

This command shall be possible to be activated for each channel

<span id="page-29-2"></span>**[SRS\_Lin\_01526] The LIN Driver shall provide a status for error events on the**

30 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

The LIN driver shall provide an API that returns the errors detected in the LIN

Each LIN channel shall be capable to notify its errors separately to the LIN

Similar to the l\_ifc\_read\_status function (ISO/TR 17987-5 [\[8\]](#page-45-8), clause 4.3.7.9)

communication. When the call is made the error-flags shall be reset.

**duced power operation mode if needed**

d

*Description:*

*Supporting Material:*

c

**bus.**

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

d

c

*Rationale:* Power saving

*Dependencies:* [\[SRS\\_Lin\\_01566\]](#page-28-1)

–

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

interface

*Rationale:* Bus error handling

*Use Case:* –

<span id="page-29-0"></span>**4.1.3.5 Fault Operation**

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01104](#page-43-2)

independently.

<span id="page-30-0"></span>**4.1.4 LIN Transceiver Driver**

<span id="page-30-1"></span>**4.1.4.1 General Requirements**

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

view

–

Typical parameters are:

*Rationale:* Basic functionality for transceiver configuration.

- Transceiver control via SPI or port pin

- Wakeup by bus

<span id="page-30-3"></span>**[SRS\_Lin\_01580] The LIN Transceiver Driver shall support separate configura-**

The bus transceiver driver shall offer configuration parameters that are needed

- Call context of the notification functions (ISR, polling) to enable detection of

Please refer to the corresponding software specification for a more detailed

to configure the driver for a given bus and the supported notifications

necessary data consistency mechanisms during configuration time

31 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

<span id="page-30-2"></span>**4.1.4.2 Configuration**

**tion parameters per bus**

d

*Description:*

*Use Case:* – *Dependencies:* –

*Supporting Material:*

c

<span id="page-31-2"></span>**[SRS\_Lin\_01581] The LIN transceiver driver shall support the configuration for**

The driver shall be able to support multiple LIN busses on the ECU.

each bus. Only Pre-Compile-Time configuration shall be possible

<span id="page-31-1"></span>**[SRS\_Lin\_01583] The LIN Transceiver Driver shall provide an API for initializa-**

The bus transceiver driver shall provide an API to initialize the driver internally and set then all attached transceivers in their pre-selected operation modes The driver must be initialized during the power-up/reset sequence of the ECU. Depending on the used drivers to control the transceivers (e.g. DIO, SPI), they must be already available and working when the transceiver driver is initialized. The wakeup reason has to be detected and stored during the execution of the

and supported devices could be selected.

It must be possible to configure the used transceiver type independently for

Transceiver handling depends strongly on the used device. Therefore each transceiver may need its own implementation within the driver and only known

A general solution for the transceiver driver for all use cases might not be

By default each LIN controller is attached to an own bus and needs therefore

**more than one channel**

d

*Description:*

*Dependencies:* –

<span id="page-31-0"></span>**4.1.4.3 Initialization**

*Supporting Material:*

c

**tion.**

*Description:*

d

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

possible.

–

an own bus transceiver. *Rationale:* Basic functionality for transceiver configuration *Use Case:* Multi bus systems, e.g. LIN-LIN gateways

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01136](#page-43-4)

driver initialization, too

*Use Case:* Basic functionality for transceiver control.

*Rationale:* Set bus transceivers and driver in a pre-defined and known state

5

32 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

4

<span id="page-32-1"></span>**[SRS\_Lin\_01582] The bus transceiver driver API shall be synchronous.**

and shall deliver the result state immediately to the caller.

upper layers like the ECU state manager or ComManager. Improved testability compared to asynchronous handling. *Dependencies:* ECU state manager, NM. SPAL in case a transceiver is connected via SPI

33 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

*Rationale:* Better usage of transceiver functionality in the complex AUTOSAR BSW

The bus transceiver driver setup information must provide the necessary configuration data to enable the generation tool to select the appropriate control mechanism (e.g. SPI, I/O ports) and to guarantee the correct allocation of the

The bus transceiver driver API shall execute the requested action immediately

This will ease up the implementation of wakeup and sleep concepts within the

Atomic transition to other operation mode; easier and better abstraction for

necessary communication resources and initialization sequences.

[\[SRS\\_Lin\\_01588\]](#page-35-0)

–

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

AUTOSAR BSW stack

environment.

–

<span id="page-32-0"></span>**4.1.4.4 Normal Operation**

*Dependencies:*

*Supporting Material:*

c

d

*Description:*

*Use Case:*

*Supporting Material:*

c

<span id="page-33-1"></span>**[SRS\_Lin\_01584] The bus transceiver driver shall support an API to send the**

set the transceiver to Standby only instead of Sleep mode.

<span id="page-33-0"></span>**[SRS\_Lin\_01585] The bus transceiver driver shall support an API to send the**

The transition to sleep mode will be requested with this API.

34 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

the drive shall confirm the state transition with success *Rationale:* Implementation of ECU low power modes with wakeup via bus and internal.

Sleep with lowest power consumption.

"unpowered" of the ECU.

Not all transceivers will support such a state. If this is true for a given device,

The upper service layers agreed together with other nodes to set the bus into the sleep mode. The transceiver is already in StandBy and shall be switched to

Please note that the state sleep of the transceiver is often similar to the state

the driver shall confirm the state transition with success *Rationale:* Implementation of ECU low power modes with wakeup via bus and internal.

Many transceivers support the transition to the Sleep mode only via the

transition to Standby mode. In addition, some power concepts have the need to

Not all transceivers will support such a state. If this is true for a given device,

The upper service layers agreed together with other nodes to set the bus into the sleep mode. The transceiver shall be switched now to a state where the wakeup via bus is supported and the power consumption is as low as possible

**addressed transceiver into its Standby mode.**

d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

c

d

*Dependencies:* [\[SRS\\_Lin\\_01585\]](#page-33-0)

*Dependencies:* [\[SRS\\_Lin\\_01584\]](#page-33-1)

–

–

**addressed transceiver into its Sleep mode.**

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01104](#page-43-2)

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01104](#page-43-2)

for the current state of the ECU.

<span id="page-34-0"></span>**[SRS\_Lin\_01586] The bus transceiver driver shall support an API to send the**

<span id="page-34-1"></span>**[SRS\_Lin\_01587] The LIN Transceiver Driver shall support an API to read out the**

the transceiver driver (this may be a locally stored state, too)

35 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

*Use Case:* Check for current operational mode during development and via diagnostic

The bus transceiver driver shall support an API to read out the current operation mode of the transceiver of a specified bus within the ECU.

The current operation mode of the transceiver will be necessary for upper layers (e.g. diagnostics). The API shall always return the current state seen by

*Description:* All transceivers support this state due to it's the "working state"

*Use Case:* All communication must be enable to communicate.

**addressed transceiver into its Normal mode.**

*Rationale:* Communication!

–

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

*Rationale:* State access to transceiver driver

command.

–

*Dependencies:* –

**current operation mode.**

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Dependencies:* –

d

c

d

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01104](#page-43-2)

<span id="page-35-0"></span>**[SRS\_Lin\_01588] The LIN Transceiver Driver shall support an API to read out the**

last wakeup of a specified bus within the ECU.

• Internally: The wakeup has been caused by software

time an internal wakeup, the wakeup reason is "bus".).

*Rationale:* Detection of wakeup reason during development and via diagnostic command. May also be used by the NM or ECU state manager.

36 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

• Bus: The bus has caused the wakeup.

and no wakeup has been occurred.

The bus transceiver driver shall support an API to read out the reason of the

The transceiver driver shall be able to store the local view "who has requested

• Sleep: The transceiver is in operation mode sleep and no wakeup has been

• Wake pin: An edge on the wake pin of the transceiver (if present) has caused

The wakeup reason should be "sleep" when the operation mode is not Normal

When a wakeup has occurred, the API shall always return the first detected wakeup reason (e.g. if a wakeup by bus occurs and than nearly at the same

After leaving the operation mode Normal, the wakeup reason shall be set to

**the reason of the last wakeup.**

d

*Description:*

*Use Case:* – *Dependencies:* –

*Supporting Material:*

c

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01104](#page-43-2)

occurred.

the wakeup.

"sleep" again

–

the wakeup: bus or internally".

<span id="page-36-3"></span>**[SRS\_Lin\_01589] The bus transceiver driver shall support an API to enable and**

To enable upper layers to command the bus transceiver safe into its standby and/or sleep state, an additional API to disable and enable the wakeup

If the notification is disabled, driver shall not perform the notification but store the event internally until the notification is enabled again. The notification shall

It shall be possible to clear a pending wakeup event. If no further wakeup event occurs, no notification shall be performed after enabling the notification again.

**disable the wakeup notification for each bus separately.**

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01104](#page-43-2)

notification is necessary.

*Use Case:* All busses with a wakeup by bus are affected.

*Rationale:* Safe wakeup and sleep handling.

–

<span id="page-36-1"></span>**4.1.5 LIN Transport Layer**

**configurable for each connection.**

each connection.

<span id="page-36-2"></span>**4.1.5.1 Configuration**

then be processed immediately.

If a further wakeup event occurs it shall be notified

<span id="page-36-0"></span>**[SRS\_Lin\_01593] The value of LIN Transport protocol timeouts shall be statically**

The configuration parameters shall be allowed to be of types

*Use Case:* The communication constraints may be totally different between a diagnostics connection and an applicative one (e.g. display data).

37 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

Pre-Compile-Time, Link-Time or Post-Build-Time.

All the defined timeout of the ISO 17987-2 [\[6\]](#page-45-6) are statically configurable for

ISO 17987-2 [\[6\]](#page-45-6), clause 7.6.4. Similar to [SRS\_Can\_01081] for CAN TP.

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01600,](#page-43-11) [RS\\_BRF\\_01770](#page-44-1)

*Rationale:* To adapt the timeout value to the ECU application domain.

d

*Description:*

*Dependencies:* –

*Supporting Material:*

c

d

c

*Description:*

*Supporting Material:*

*Dependencies:* –

<span id="page-37-0"></span>**4.2 Non-Functional Requirements (Qualities)**

<span id="page-37-1"></span>**4.2.1 LIN General**

<span id="page-37-2"></span>**4.2.2 LIN Interface**

<span id="page-37-3"></span>**4.2.3 LIN Driver**

<span id="page-37-4"></span>**4.2.4 LIN Transceiver Driver**

<span id="page-37-5"></span>**4.2.5 LIN Transport Layer**

<span id="page-37-6"></span>**4.2.5.1 General requirements**

**nostic Transport Layer for ISO 17987.** *Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

17987-3 [\[3\]](#page-45-3)).

<span id="page-37-7"></span>**[SRS\_Lin\_01579] The AUTOSAR LIN Transport Layer shall be based on the Diag-**

The implementation of the LIN TP is a precompiled option.

*Use Case:* The typical use-case is where a Diagnostic message is handoff from CAN to

5

38 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

LIN through the CAN/LIN master gateway ECU.

(clause 7 in the ISO 17987-2 [\[6\]](#page-45-6)).

*Rationale:* Reuse of existing standards for AUTOSAR BSW.

If no requirement is explicitly added or excluded, the implementation of the AUTOSAR LIN Transport Layer shall follow the ISO 17987 specifications

LIN TP is not scalable. The ISO 17987 specifications cover ISO 14229-7 [\[2\]](#page-45-2) and the behavior of previous versions of LIN specifications (see Annex B of ISO

None

None

None

None

d

*Description:*

*Dependencies:* –

4

<span id="page-38-2"></span>**[SRS\_Lin\_01540] The LIN Transport Layer shall provide an API for initialization.**

The LIN Transport Layer shall support an API for initialization.

<span id="page-38-1"></span>**[SRS\_Lin\_01545] The LIN Transport Layer services shall not be operational be-**

*Description:* Before using the transmission capabilities of the LIN Transport Layer, It shall be initialized. If it is not the case, the services have to return an error.

*Rationale:* To avoid usage of the module without a complete initialization this could cause

39 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

the transmission of corrupted frames.

session it shall be immediately stopped.

This service shall initialize all global variables of the module and set all transport protocol connections in a default state. If there is an ongoing TP

ISO 17987-2 [\[6\]](#page-45-6) ISO 17987-3 [\[3\]](#page-45-3) ISO 14229-7 [\[2\]](#page-45-2)

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01136](#page-43-4)

*Upstream requirements:* [RS\\_BRF\\_01768,](#page-43-1) [RS\\_BRF\\_01096](#page-43-5)

*Supporting Material:*

<span id="page-38-0"></span>**4.2.5.2 Initialization**

c

d

c

d

c

*Description:*

*Supporting Material:*

*Rationale:* – *Use Case:* – *Dependencies:* –

–

–

**fore initializing the module.**

*Use Case:* – *Dependencies:* –

*Supporting Material:*

<span id="page-39-2"></span>**4.2.5.3 Normal Operation**

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

finished.

–

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

–

*Rationale:* Implementation of the LIN standard.

diagnostic request.

**sion of functional requests at any time for master nodes.**

**physical connections.**

d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c

d

c

*Dependencies:* –

<span id="page-39-1"></span>**[SRS\_Lin\_01534] The AUTOSAR LIN Transport Layer shall support half-duplex**

*Rationale:* To enable diagnostic communication with simple TP implementations.

<span id="page-39-0"></span>**[SRS\_Lin\_01592] The AUTOSAR LIN Transport Layer shall support the transmis-**

This requirement is only applicable to LIN master nodes.

40 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

*Use Case:* A tester-tool connected to an ECU on the CAN bus sends a functional

The LIN TP shall support the transmission of a functional request at any time.

diagnostic request through a CAN/LIN-master ECU to a LIN slave ECU.

The LIN TP shall support the transmission/reception of one physical request/ response at a time. The next transmission, e.g. for a response or a request to another slave, is scheduled only after the previous transmission has been

A tester-tool connected to an ECU on the CAN bus sends a physical diagnostic request through a CAN/LIN-master ECU to a LIN slave ECU. When the request is finished the LIN slave ECU transmits a TP message with the response to the

<span id="page-40-1"></span>**[SRS\_Lin\_01574] It shall be possible to have one instance of the TP for each**

<span id="page-40-0"></span>**[SRS\_Lin\_01539] The Transport connection properties shall be statically config-**

Since the only frames that can be used for TP on LIN are the MRF and SRF it is not possible to have more than one instance of a TP message on each LIN

The LIN Transport connection configuration shall statically assign properties of

*Description:* It shall be possible to have one instance of the TP for each channel.

**channel**

*Rationale:*

*Supporting Material:*

*Description:*

*Dependencies:* –

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

d

c

d

**ured.**

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

channel.

–

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

each N-SDU:

• Its unique handle (N\_SDU\_Handle)

• Associated N\_PDU handle (N\_PDU\_Handle) • Physical (1 to 1 communication) addressing

• Direction type: full-duplex or half-duplex communication

*Rationale:* At runtime the LIN Transport module shall have all the needed information to

41 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

*Use Case:* This information can be used at generation time to check the network LIN

cluster configuration with a TP point of view.

Similar to [SRS\_Can\_01074] for CAN TP

• Minimum length of the N\_SDU

• Addressing mode: standard

manage a transport connection.

<span id="page-41-0"></span>**[SRS\_Lin\_01591] The LIN Interface shall take care of the behavior of the master**

This requirement is only applicable to LIN master nodes.

*Rationale:* The LIN Transport layer module shall have the specified needed information to

<span id="page-41-1"></span>**[SRS\_Lin\_01597] The Lin Interface shall take care of the behavior of the slaven-**

This requirement is only applicable to LIN slave nodes.

*Rationale:* The LIN Transport layer module shall have the specified needed information to

5

42 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

*Use Case:* This information can be used at generation time to check the network

A transmission handler shall be implemented by the slave node according to the chapter 9.7.3 in the ISO 17987-2 [\[6\]](#page-45-6) specification. This describes the

*Use Case:* This information can be used at generation time to check the network

A transmission handler shall be implemented by the master node according to the clause 9.7.2 in the ISO 17987-2 [\[6\]](#page-45-6). This describes the following modes:

**node transmission handler for master nodes.**

• Idle state

**ode transmission handler for slave nodes.**

following modes: • Idle state

• Receive physical request • Transmit physical response • Receive functional request

manage a transport connection.

configuration with a TP point of view.

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

• Tx functional active • Tx physical active • Rx physical active

• Interleaved functional during Tx • Interleaved functional during Rx

manage a transport connection.

configuration with a TP point of view.

ISO 17987-2 [\[6\]](#page-45-6), clause 9.6 and 9.7.2

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

d

*Description:*

*Dependencies:* –

*Supporting Material:*

*Description:*

c

d

4

In case of reception of unexpected N\_PDU it shall respect the behavior defined in clause 7.6.4 (unexpected arrival of N\_PDU) of the ISO 17987-2 [\[6\]](#page-45-6). For

handle error situations occurred during transportation of a TP message.

ISO 17987-2 [\[6\]](#page-45-6) specification, clause 9.7.3

others errors, just aborts the segmentation session.

ISO 17987-2 [\[6\]](#page-45-6), clause 7.6.4.

*Rationale:* This is an extension to the LIN specification since it does not describe how to

43 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

*Dependencies:* –

<span id="page-42-0"></span>**4.2.5.4 Fault Operation**

<span id="page-42-1"></span>**[SRS\_Lin\_01544] Errors shall be handled**

*Upstream requirements:* [RS\\_BRF\\_01768](#page-43-1)

*Supporting Material:*

c

d

c

*Description:*

*Supporting Material:*

*Dependencies:* –

<span id="page-43-0"></span>**5 Requirements Tracing**

**Requirement Description Satisfied by**

the BSW in a hardware independent and a hardware dependent layer

callback functions in order to access

configured BSW data resolved after

define transmission and reception of

data transfer on user request, time based, and requested via the

provide standardized interfaces

wake-up of ECUs and buses

upper layer modules

shutdown of ECUs

<span id="page-43-3"></span>**[RS\_BRF\_01000]** AUTOSAR architecture shall organize

<span id="page-43-5"></span>**[RS\_BRF\_01096]** AUTOSAR shall support start-up and

<span id="page-43-2"></span>**[RS\_BRF\_01104]** AUTOSAR shall support sleep and

<span id="page-43-4"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants of

<span id="page-43-10"></span>**[RS\_BRF\_01152]** AUTOSAR shall support limited

<span id="page-43-8"></span>**[RS\_BRF\_01544]** AUTOSAR communication shall

<span id="page-43-11"></span>**[RS\_BRF\_01600]** AUTOSAR communication shall

<span id="page-43-1"></span>**[RS\_BRF\_01768]** AUTOSAR communication shall support LIN

<span id="page-43-6"></span>**[RS\_BRF\_01592]** AUTOSAR communication shall offer

underlying bus

system start-up

dynamic reconfiguration

support time-out handling

communication data

<span id="page-43-7"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-43-9"></span>**[RS\_BRF\_01064]** AUTOSAR BSW shall provide

of these.

The following table references the features specified in [\[11\]](#page-45-11) and links to the fulfillments

[\[SRS\\_Lin\\_01552\]](#page-24-0) [\[SRS\\_Lin\\_01553\]](#page-24-1)

[\[SRS\\_Lin\\_01561\]](#page-18-1) [\[SRS\\_Lin\\_01572\]](#page-26-1)

[\[SRS\\_Lin\\_01502\]](#page-20-1) [\[SRS\\_Lin\\_01514\]](#page-20-0)

[\[SRS\\_Lin\\_01545\]](#page-38-1) [\[SRS\\_Lin\\_01569\]](#page-16-1)

[\[SRS\\_Lin\\_01514\]](#page-20-0) [\[SRS\\_Lin\\_01515\]](#page-20-2) [\[SRS\\_Lin\\_01523\]](#page-22-1) [\[SRS\\_Lin\\_01524\]](#page-29-1) [\[SRS\\_Lin\\_01560\]](#page-13-1) [\[SRS\\_Lin\\_01563\]](#page-27-1) [\[SRS\\_Lin\\_01566\]](#page-28-1) [\[SRS\\_Lin\\_01584\]](#page-33-1) [\[SRS\\_Lin\\_01585\]](#page-33-0) [\[SRS\\_Lin\\_01586\]](#page-34-0) [\[SRS\\_Lin\\_01588\]](#page-35-0) [\[SRS\\_Lin\\_01589\]](#page-36-3)

[\[SRS\\_Lin\\_01540\]](#page-38-2) [\[SRS\\_Lin\\_01569\]](#page-16-1) [\[SRS\\_Lin\\_01570\]](#page-16-2) [\[SRS\\_Lin\\_01572\]](#page-26-1)

[\[SRS\\_Lin\\_01502\]](#page-20-1) [\[SRS\\_Lin\\_01555\]](#page-25-0)

[\[SRS\\_Lin\\_01546\]](#page-18-0) [\[SRS\\_Lin\\_01549\]](#page-19-1) [\[SRS\\_Lin\\_01564\]](#page-17-0) [\[SRS\\_Lin\\_01571\]](#page-19-0)

[\[SRS\\_Lin\\_01502\]](#page-20-1) [\[SRS\\_Lin\\_01503\]](#page-24-2) [\[SRS\\_Lin\\_01504\]](#page-10-0) [\[SRS\\_Lin\\_01514\]](#page-20-0) [\[SRS\\_Lin\\_01515\]](#page-20-2) [\[SRS\\_Lin\\_01522\]](#page-12-2) [\[SRS\\_Lin\\_01523\]](#page-22-1) [\[SRS\\_Lin\\_01524\]](#page-29-1) [\[SRS\\_Lin\\_01526\]](#page-29-2) [\[SRS\\_Lin\\_01534\]](#page-39-1) [\[SRS\\_Lin\\_01539\]](#page-40-0) [\[SRS\\_Lin\\_01540\]](#page-38-2) [\[SRS\\_Lin\\_01544\]](#page-42-1) [\[SRS\\_Lin\\_01545\]](#page-38-1) [\[SRS\\_Lin\\_01546\]](#page-18-0) [\[SRS\\_Lin\\_01547\]](#page-25-1) [\[SRS\\_Lin\\_01549\]](#page-19-1) [\[SRS\\_Lin\\_01551\]](#page-14-3) [\[SRS\\_Lin\\_01555\]](#page-25-0) [\[SRS\\_Lin\\_01556\]](#page-28-2) [\[SRS\\_Lin\\_01558\]](#page-21-0) [\[SRS\\_Lin\\_01560\]](#page-13-1) [\[SRS\\_Lin\\_01561\]](#page-18-1) [\[SRS\\_Lin\\_01564\]](#page-17-0) [\[SRS\\_Lin\\_01566\]](#page-28-1) [\[SRS\\_Lin\\_01568\]](#page-15-0) [\[SRS\\_Lin\\_01569\]](#page-16-1) [\[SRS\\_Lin\\_01570\]](#page-16-2) [\[SRS\\_Lin\\_01571\]](#page-19-0) [\[SRS\\_Lin\\_01574\]](#page-40-1) [\[SRS\\_Lin\\_01576\]](#page-9-4) [\[SRS\\_Lin\\_01577\]](#page-14-2) [\[SRS\\_Lin\\_01578\]](#page-23-3) [\[SRS\\_Lin\\_01579\]](#page-37-7) [\[SRS\\_Lin\\_01580\]](#page-30-3) [\[SRS\\_Lin\\_01581\]](#page-31-2) [\[SRS\\_Lin\\_01582\]](#page-32-1) [\[SRS\\_Lin\\_01583\]](#page-31-1) [\[SRS\\_Lin\\_01584\]](#page-33-1) [\[SRS\\_Lin\\_01585\]](#page-33-0) [\[SRS\\_Lin\\_01586\]](#page-34-0) [\[SRS\\_Lin\\_01587\]](#page-34-1) [\[SRS\\_Lin\\_01588\]](#page-35-0) [\[SRS\\_Lin\\_01589\]](#page-36-3)

5

[\[SRS\\_Lin\\_01568\]](#page-15-0)

[\[SRS\\_Lin\\_01563\]](#page-27-1)

[\[SRS\\_Lin\\_01596\]](#page-22-2)

[\[SRS\\_Lin\\_01583\]](#page-31-1)

[\[SRS\\_Lin\\_01573\]](#page-27-2)

[\[SRS\\_Lin\\_01571\]](#page-19-0)

[\[SRS\\_Lin\\_01593\]](#page-36-0)

5

44 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

4

[\[SRS\\_Lin\\_01590\]](#page-12-3) [\[SRS\\_Lin\\_01591\]](#page-41-0) [\[SRS\\_Lin\\_01592\]](#page-39-0) [\[SRS\\_Lin\\_01593\]](#page-36-0) [\[SRS\\_Lin\\_01594\]](#page-11-0) [\[SRS\\_Lin\\_01595\]](#page-21-1) [\[SRS\\_Lin\\_01596\]](#page-22-2) [\[SRS\\_Lin\\_01597\]](#page-41-1)

[\[SRS\\_Lin\\_01599\]](#page-15-1) [\[SRS\\_Lin\\_01600\]](#page-26-2)

[\[SRS\\_Lin\\_01598\]](#page-11-1)

[\[SRS\\_Lin\\_01593\]](#page-36-0)

4

**Table 5.1: Requirements Tracing**

45 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

**Requirement Description Satisfied by**

support LIN transport protocol

Communication Protocols

<span id="page-44-1"></span>**[RS\_BRF\_01770]** AUTOSAR communication shall

<span id="page-44-0"></span>**[RS\_Main\_00280]** Standardized Automotive

<span id="page-45-0"></span>**6 References**

<https://www.iso.org>

<https://www.iso.org>

Protocol specification <https://www.iso.org>

<span id="page-45-4"></span>[4] Standardization Template

<https://www.iso.org>

<https://www.iso.org>

<https://www.iso.org>

<span id="page-45-10"></span>[10] General Requirements on SPAL

AUTOSAR\_CP\_RS\_SPALGeneral

<span id="page-45-11"></span>[11] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_FO\_TR\_Glossary

<span id="page-45-5"></span>[5] Glossary

<span id="page-45-1"></span>[1] ISO 17987:2016 (all parts), Road vehicles – Local Interconnect Network (LIN)

UDS on local interconnect network (UDSonLIN)

AUTOSAR\_FO\_TPS\_StandardizationTemplate

Transport protocol and network layer services

Application programmers interface (API)

Protocol conformance test specification

Sensitive Applications in Bridged Local Area Networks

<span id="page-45-2"></span>[2] ISO 14229-7:2015 Road vehicles – Unified diagnostic services (UDS) – Part 7:

<span id="page-45-3"></span>[3] ISO 17987-3:2016 Road vehicles – Local Interconnect Network (LIN) – Part 3:

<span id="page-45-6"></span>[6] ISO 17987-2:2016 Road vehicles – Local Interconnect Network (LIN) – Part 2:

<span id="page-45-7"></span>[7] IEEE Standard 1722-2016 - IEEE Standard for a Transport Protocol for Time-

<span id="page-45-8"></span>[8] ISO/TR 17987-5:2016 Road vehicles – Local Interconnect Network (LIN) – Part 5:

<span id="page-45-9"></span>[9] ISO 17987-6:2016 Road vehicles – Local Interconnect Network (LIN) – Part 6:

Note: Non-ISO LIN specifications (LIN 2.2A and LIN 2.1 by LIN Consortium) are available at <https://www.lin-cia.org/standards/>, even after closure of the LIN Consortium.

46 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

<span id="page-46-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

none

**TOSAR Release R23-11**

<span id="page-46-3"></span>**A.1.2 Changed Requirements in R23-11**

<span id="page-46-4"></span>**A.1.3 Deleted Requirements in R23-11**

**TOSAR Release R24-11**

<span id="page-46-7"></span>**A.2.2 Changed Requirements in R24-11**

[\[SRS\\_Lin\\_01599\]](#page-15-1) LinIf Forwarding of L-PDUs to LSduR

[\[SRS\\_Lin\\_01600\]](#page-26-2) Lin Driver API for Fetching L-PDU Message State

<span id="page-46-6"></span>**A.2.1 Added Requirements in R24-11**

**Number Heading**

<span id="page-46-2"></span>**A.1.1 Added Requirements in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-46-1"></span>**A.1 Traceable item history of this document according to AU-**

<span id="page-46-5"></span>**A.2 Traceable item history of this document according to AU-**

**Table A.1: Added Requirements in R24-11**

47 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

<span id="page-47-0"></span>**A.2.3 Deleted Requirements in R24-11**

48 of 48 Document ID 42: AUTOSAR\_CP\_RS\_LIN

none