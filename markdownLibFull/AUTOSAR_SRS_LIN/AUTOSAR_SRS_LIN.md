AUTOSAR CP Release 4.4.0

 LIN Slave Support (CONC\_631) Added [SRS\_Lin\_01593] to make TP timer to connection specific Replaced references to LIN 2.1 by

modification)

initialization

buffering

by LinTp

connections

Traceability of

Schedule Table

ISO 17987:2016 (with no functional

editorial changes; For details please refer to the ChangeDocumentation

 Changed [SRS\_Lin\_01514] to solve inconsistency on channel state upon

 Corrected [SRS\_Lin\_01564] to fit to current priority handling of LIN

Added requirement tracing section

Schedule Table change request

Transmission of functional requests

 Changed [SRS\_Lin\_01534] LinTp support for half-duplex physical

TPS\_STDT\_0078 formatting

BSWAndRTE\_Features

Changed [SRS\_Lin\_01564]

Added [SRS\_Lin\_01592]

Minor corrections / clarifications /

1 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Document Title Requirements on LIN

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

2018-10-31 4.4.0 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 042

**Document Status** Final

**Part of Standard Release** 4.4.0

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

AUTOSAR CP Release 4.4.0

2 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

**Document Change History**

Delete [BSW01527]

Add LIN 2.1 support

Tranceiver Driver Legal disclaimer revised

extended

Legal disclaimer revised

Document meta information

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

SRS\_Lin\_01555

Initial Release

Small layout adaptations made

Extend description of rationale of

Change [SRS\_Lin\_01588] - Add

 Conformation the use of the terms cluster, network, bus and channel

Additional requirements for the LIN

requirement of wake pin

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

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

AUTOSAR CP Release 4.4.0

3 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

AUTOSAR CP Release 4.4.0

5 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Scope of this document**

LIN Transceiver Driver (LinTrcv)

LIN Transport Layer (LinTp)

(module names in brackets):

LIN Interface (LinIf)

LIN Driver (Lin)

respective specification).

This document specifies the requirements for the following Basic Software Modules

The intention is to reference as much as possible to the ISO 17987 specifications (see [4.3.2\)](#page-31-2). The behavior covers LIN master nodes and LIN slave nodes. It is the goal to support LIN nodes already existing on the market (i.e. that conforms to the

Note: The ISO 17987 specifications cover ISO 14229-7 [\[8\]](#page-31-3) and the behavior of previous versions of LIN specifications: LIN 2.2, LIN 2.1, LIN 2.0 and LIN 1.3 by LIN

The reader of this document should know the LIN specifications.

Consortium. See Annex B of ISO 17987-3 [\[7\]](#page-31-4) for compatibility information.

AUTOSAR CP Release 4.4.0

6 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

<span id="page-5-0"></span>**2 How to read this document**

**2.1 Conventions used**

specified in [\[4\].](#page-31-5)

<span id="page-5-1"></span>unique ID rather than chapter or page numbers!

In requirements, the following specific semantics are used

which they are used modifies the force of these words.

choosing a different course.

feature the option provides.)

any behavior described with this label.

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions please refer to this

The representation of requirements in AUTOSAR documents follows the table

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted. Note that the requirement level of the document in

definition is an absolute requirement of the specification.

definition is an absolute prohibition of the specification.

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

AUTOSAR CP Release 4.4.0

7 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

The subchapters are only applied, if they are needed. See following structure.

<span id="page-6-0"></span>**2.2 Requirement structure**

- LIN General requirements

- Non-functional requirements - Functional requirements

- LIN Transceiver Driver - LIN Transport Layer (TP)

- LIN Interface - LIN Driver

- Configuration - Initialization

- Normal Operation - Fault Operation

- Shutdown Operations

under the following headlines (where applicable):

"Definitions for LIN" are divided in five sections.

AUTOSAR CP Release 4.4.0

8 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

AUTOSAR glossary are described here.

*Acronym: Description:*

*Abbreviation: Description:*

FF First Frame

LIN Local Interconnect Network

N\_PDU Network Protocol Data Unit PDUR Protocol Data Unit Router N\_SDU Network Service Data Unit

MRF Master Request Frame SRF Slave Response Frame

N\_TA Extended Addressing Mode Connection

CF Consecutive Frames SF Single Frames

The ISO 17987 Glossary (clause 3 of each part) is kept as far as possible to make LIN knowledgably readers familiar with this document. Acronyms and abbreviations that are not found in the ISO 17987 Glossary and therefore are not contained in the

LIN-PDU LIN **P**rotocol **D**ata **U**nit is the LIN header and the LIN response, i.e. Break, synch, PID, Data (1-8) and checksum

Schedule Table A Schedule Table determines the traffic on a LIN bus (one channel).

Schedule Table Handler The Schedule Table Handler is placed at the LIN Interface of a LIN

Schedule Table Manager Keeps track of all available schedule and processes the active schedule

LIN Interface Module name LinIf. LIN Interface, describes the ISO 17987 protocol

Sleep-mode In the ISO 17987 specifications the term stand-by and sleep-mode is

UART Universal Asynchronous Receiver Transmitter. Dear children have many names, it is also known as SCI and ESCI.

One LIN bus could have more than one Schedule Table.

more precise and omits confusion.

LIN-SDU LIN Service Data Unit. The data-part of the LIN response.

will be called by upper layers.

table in a LIN master node.

LIN Driver Module name Lin. Describes the Software Driver.

used.

communication stack.

In the ISO 17987 specifications, this is called just frame. LIN\_PDU is

master node. It will initiate LIN-PDU's and confirm/indicate LIN-PDU's. It

used in similar manner. To be consequent here only sleep-mode is

AUTOSAR CP Release 4.4.0

9 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

*Rationale:* Reuse of existing standards. This ensures the reusability of LIN slave

<span id="page-8-0"></span>**4 Requirements Specification**

**4.1.1.1.1 [SRS\_Lin\_01576] The ISO 17987 specifications shall be reused as far as** 

*Description:* The following sections in the ISO 17987 specifications shall be reused

specific bytes of the LIN-PDU) - Clause 5.3 Schedules tables

- Clause 5.5 Status Management

- Clause 5 Network Management - Clause 7 Transport Layer Protocol

AUTOSAR as a precompiled option.

precompiled option (see [SRS\_Lin\_01579] ).

Not handling specific bytes in the LIN-PDU)

- Clause 6 Node Configuration and identification

- Clause 9 Diagnostic communication requirements ( partly )

- All other optional functionality is decided by the design.

the previous/non-ISO versions of the LIN specification, too.

- Application Program Interface Specification

and [SRS\_Lin\_01579] for the LIN TP.

ECU's inside the vehicle architecture.

ISO 17987 specifications.

The following item shall be used with AUTOSAR adaptations:

- Clause 5.2 Frame (handling of different types of LIN-PDUs, not the

- Clause 5.4 Task Behaviour Model (handling of LIN-PDUs and errors.

The diagnose classes II and III in AUTOSAR are optional and a

The Diagnostic Transport Protocol is also used by the node configuration and identification in the ISO 17987 specifications, so it is mandatory in

The remaining chapters in the ISO 17987 specifications will not be reused as is. Refer to the corresponding LIN Driver and Interface sections for the

There are optional functionality in the ISO 17987 specifications (e.g. in the

The [SRS\_Lin\_01577] will take care that the LIN Interface is compatible with the ISO 17987 specifications, also [SRS\_Lin\_01578] for the LIN Driver

The usage of nodes with previous LIN versions is already covered with the

If a cluster nodes based on previous/non-ISO versions of the LIN specification, the LIN Master has to support the configuration services of

ISO 17987-3 [\[7\]:](#page-31-4)

ISO 17987-2 [\[6\]:](#page-31-6)

exact details.

configuration):

<span id="page-8-1"></span>**4.1 Functional requirements**

**4.1.1.1 General Requirements** 

**possible**

*Type:* Valid

<span id="page-8-2"></span>**4.1.1 LIN General**

⌈

AUTOSAR CP Release 4.4.0

Each ISO 17987 LIN Master will support both models to assign LIN IDs ( "2.0" and "2.1 or later" ), the enhanced checksum for LIN 2.x/ISO 17987 and the classic checksum for LIN 1.x slaves and diagnostic messages (see

The checksum models (classic and enhanced) will be configurable for each

The LIN Physical Layer Specification is not in the scope of AUTOSAR

LIN ID, except for the reserved LIN ID's (MRF and SRF)

ISO 17987-3 [\[7\]](#page-31-4) clause 5.2.2.7 Checksum)

**4.1.1.1.2 [SRS\_Lin\_01504] The usage of AUTOSAR architecture shall be applicable** 

*Rationale:* Modelling and implementation of LIN master nodes according to LIN 2.1,

**4.1.1.1.3 [SRS\_Lin\_01598] The usage of AUTOSAR architecture shall be applicable for**

*Rationale:* Modelling and implementation of LIN slave nodes according to LIN 1.3, LIN

2.0, LIN2.1, LIN2.2 and ISO 17987.

**4.1.1.1.4 [SRS\_Lin\_01594] LIN slave shall support the node configuration and** 

*Description:* This requirement is only applicable to LIN slave nodes.

*Dependencies:* [SRS\_Lin\_01577], [SRS\_Lin\_01578], [SRS\_Lin\_01579]

*Description:* The AUTOSAR LIN should cover LIN master nodes.

LIN 2.2 and ISO 17987.

*Description:* The AUTOSAR LIN should cover LIN slave nodes.

*Supporting Material:* Concept 631 "LIN Slave Support"

**identification services for slave nodes.**

*Rationale:* Implementation of the LIN standard.

*Use Case:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**LIN slave nodes**

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

⌋( RS\_BRF\_01768)

⌋( RS\_BRF\_01768)

⌋(RS\_BRF\_01768)

⌈

⌈

⌈

*Supporting Material:* ISO 17987 specifications

**for LIN master nodes**

10 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

node address for diagnostics (NAD) service.

LIN slave nodes shall support the mandatory node configuration and identification services to assign frame IDs and to retrieve the node identification information. LIN slave nodes shall also support the assign

AUTOSAR CP Release 4.4.0

11 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

*Description:* If a wakeup occurs during transition to sleep-mode, the affected channels

**4.1.1.4.1 [SRS\_Lin\_01560] If a wakeup occurs during transition to sleep-mode, this** 

*Use Case:* Basic functionality and support of LIN conformance test

**defined schedule table(s) in master nodes.**

*Rationale:* This shall be part of the verification of the system design. *Use Case:* LIN node configuration at bus start or after a node fault

**4.1.1.3.1 [SRS\_Lin\_01522] LIN-SDU shall be copied consistently for transfer**

Driver before transmission.

transmission and reception.

layers after reception.

**channel shall go back to the running mode**

*Description:* The data from the upper layers needs to be copied consistently to the LIN

*Rationale:* Basic functionality. Guarantee 100% message LIN-SDU consistency for

The data from the LIN Driver shall be copied consistently to the upper

The consistent coping includes the payload (data) and the flags.

Needed for every LIN-PDU transmission/reception on the LIN Bus.

**4.1.1.2.1 [SRS\_Lin\_01590] The node configuration of LIN slaves shall only be done via** 

*Description:* The AUTOSAR LIN should cover the "normal" behavior to do the configuration (assign Ids, NADs, …) of LIN slaves.

This shall avoid non LIN-conform configuration methods.

*Dependencies:* --

⌋(RS\_BRF\_01768)

**4.1.1.2 Initialization**

*Type:* Valid

*Dependencies:* --

**4.1.1.3 Normal Operation**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**4.1.1.4 Shutdown Operation**

*Type:* Valid

⌋( RS\_BRF\_01768)

⌋(RS\_BRF\_01768)

⌈

⌈

⌈

*Supporting Material:* ISO17987-3 [\[7\]](#page-31-4) specification

*Supporting Material:* ISO 17987 specifications

AUTOSAR CP Release 4.4.0

shall go back to the running mode. The upper layer shall be notified.

Stop operation should be cancelled, and upper layer notified.

The following use-cases shall be detected for LIN slave:

that another node will transmit a wakeup-request.

If the slave is processing a sleep transition and a wakeup request is

Stop process should be completed, and network affected LIN cluster

If the master is processing the go-to-sleep command and the upper layer

There is a time from the go-to-sleep command is transmitted on the bus until it is confirmed in the LIN Interface. During this time it is possible that a

There is a time after a sleep mode frame is received or a bus idle condition is detected until confirmation in upper layer. During this time, it is possible

- Clause 5.2 Frame (handling of different types of LIN-PDUs, not the

- Clause 5.4 Task Behaviour Model (handling of LIN-PDUs and errors.

The ISO 17987 specifications cover the behavior of previous versions of

If an upper layer wake-up is received during Stop:

If a bus wake-up is received during Stop:

*Use Case:* The following use-cases shall be detected for LIN master nodes:

slave will transmit a wakeup-request

**4.1.2.1.1 [SRS\_Lin\_01577] It shall be compatible to LIN protocol specification**

specific bytes of the LIN-PDU) - Clause 5.3 Schedules tables

- Clause 5.5 Status Management

- Clause 5 Network Management

reused by the LIN Interface:

ISO 17987-3 [\[7\]:](#page-31-4)

ISO 17987-2 [\[6\]:](#page-31-6)

*Description:* The following parts and clauses of the ISO 17987 specifications shall be

Not handling specific bytes in the LIN-PDU)

In detail:

*Rationale:* Safe wakeup and sleep handling.

received.

*Dependencies:* -- *Supporting Material:* --

**4.1.1.4.2 Fault Operation**

<span id="page-11-0"></span>**4.1.2 LIN Interface** 

**4.1.2.1 General requirements**

*Type:* Valid

None

⌈

⌋( RS\_BRF\_01768,RS\_BRF\_01104)

started afterwards.

requests a wakeup.

12 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

If a cluster uses slave nodes based on previous/non-ISO versions of the LIN specification, the LIN Master node has to support the behavior of this

One ECU might contain more than one LIN channel. Thus the LIN Interface

The different mechanisms of hardware access are encapsulated by the LIN

The selection of at least one static configuration set shall be done by a

13 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

*Description:* The LIN Interface shall support initialization of each LIN channel

**4.1.2.2.1 [SRS\_Lin\_01569] The LIN Interface shall support initialization of each LIN** 

LIN specifications.

ISO 17987-3 [\[7\]](#page-31-4)

**independent from underlying LIN hardware.**

driver.

separately.

parameter.

*Rationale:* Portability and reusability.

*Dependencies:* [SRS\_Lin\_01552]

⌋( RS\_BRF\_01768,RS\_BRF\_01000)

**channel separately**

the underlying hardware.

*Rationale:* Basic LIN functionality

*Supporting Material:* ISO 17987-2 [\[6\]](#page-31-6)

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

**4.1.2.2 Initialization**

*Type:* Valid

⌋( RS\_BRF\_01768)

⌋( RS\_BRF\_01768)

⌈

⌈

⌈

previous LIN protocol version.

**4.1.2.1.2 [SRS\_Lin\_01551] One LIN Interface shall support one or more LIN Drivers.**

*Description:* There shall only be one instance of the LIN Interface in each ECU.

shall support one or more LIN Drivers. *Rationale:* Devices, which use more than one LIN channels, exist on the market.

**4.1.2.1.3 [SRS\_Lin\_01568] The LIN Interface implementation and interface shall be** 

*Description:* The implementation may depend on the amount of available resources of

*Use Case:* If the underlying LIN device driver just handles one controller the

implementation of the LIN interface may be more efficient.

AUTOSAR CP Release 4.4.0

14 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

table", it will be overwritten by a newer request. *Rationale:* In the ISO 17987 specifications, the application interfaces directly to the

*Use Case:* If there are more than one LIN channels, than there exist more than one

*Supporting Material:* Comparing with the ISO 17987 specifications' APIs, the LIN Interface init will do both work of l\_ifc\_init and l\_sys\_init

*Description:* The LIN Interface shall support the dynamic selection of at least one static

Compile) is not affected by this requirement.

**4.1.2.3.1 [SRS\_Lin\_01564] A Schedule Table Manager shall be available for LIN** 

*Description:* This requirement is only applicable to LIN master nodes.

schedule table manager shall:

and schedule table requests.

table to execute

Keep a list of schedule table

Execute a schedule table once or continuously

*Rationale:* Support of different configurations during runtime

configuration set by a parameter passed via the initialization interface.

The selection of the appropriate configuration set itself as well as the way to incorporate the configuration sets into the ECU (Post-Build, Pre-

The schedule table manager will keep schedule table to execute. The

One or more modules from an upper layer will create a sequence of schedule tables and request the schedule table manager to execute specific schedule tables. Priority handling is not handled inside LinStack. The schedule table manager will only coordinate the running schedule table

There exist one memory space for the "continuously execution schedule

LIN API. In AUTOSAR above modules shall be able to independently request a schedule table to be executed. Therefore the schedule table

manager is a necessarily extension to the schedule table handler.

a) "Run"- schedule table (execution continuously, low priority 1 ) b) "Wakeup"- schedule table (execution one time, high priority 10) c) "Node-01-init"- schedule table (execution one time, high priority 9) d) "Node-02-init"- schedule table (execution one time, high priority 8)

Be able to receive requests from an upper layer which schedule

**4.1.2.2.2 [SRS\_Lin\_01570] The LIN Interface shall support dynamic selection of** 

*Rationale:* --

*Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**4.1.2.3 Normal Operation**

*Type:* Valid

⌈

⌈

**configuration sets.**

⌋( RS\_BRF\_01768,RS\_BRF\_01136)

**master nodes.**

*Use Case:* Example system start:

LDF-files.

⌋( RS\_BRF\_01768, RS\_BRF\_01136,RS\_BRF\_01096)

AUTOSAR CP Release 4.4.0

15 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

**4.1.2.3.3 [SRS\_Lin\_01561] The LIN Interface shall define a main function per channel**

*Description:* For LIN master nodes, the main function is responsible for executing the schedule table handler for the corresponding channel.

*Use Case:* If an ECU is connected to three LIN buses there are three main functions

that execute corresponding schedule table for each channel.

observation for the corresponding channel.

Sequence b) c) d) a) a) a)...

Sequence ... a) a) f) a) a) ...

*Description:* This requirement is only applicable to LIN master nodes.

occur at the end of a timeslot.

*Supporting Material:* ISO/TR 17987-5 [\[9\],](#page-31-7) clause 4.3.6.1 (LIN API l\_sch\_tick)

The recommendation:

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* -- *Use Case:* --

*Type:* Valid

*Rationale:* --

*Supporting Material:* --

*Dependencies:* [SRS\_Lin\_01564]

⌋( RS\_BRF\_01768, RS\_BRF\_01592)

*Dependencies:* [SRS\_Lin\_01546]

⌋( RS\_BRF\_01768, RS\_BRF\_01056)

⌈

⌈

⌋( RS\_BRF\_01768, RS\_BRF\_01592)

**for LIN master nodes.**

Example re-init of a node after a node-reset

**4.1.2.3.2 [SRS\_Lin\_01546] The LIN Interface shall contain a Schedule Table Handler**

LIN-PDU transfer / reception through callbacks.

e)"Run"- schedule table (execution continuously, low priority 1 ) f) "Node-02-init"- schedule table (execution one time, high priority 8)

The schedule table handler will handle the transmission and reception of the LIN-PDUs on the LIN bus. It will query the Schedule table manager when active schedule table has reached the point to start transmission or reception of the LIN-PDU (i.e. when a schedule entry is due). The schedule table handler shall notify the upper layer about a successful / erroneous

The ISO 17987 specifications define that the change of a schedule table

A schedule table change from a "continuously execution schedule table" to a "execution one time schedule table" should occur at the next timeslot. A schedule table change from a "execution one time schedule table" to a "continuously execution schedule table" or other "execution one time schedule table" should occur at the end of the current schedule table.

For LIN slave nodes, the main function is responsible for timeout

AUTOSAR CP Release 4.4.0

16 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

**4.1.2.3.4 [SRS\_Lin\_01549] The LIN Interface needs to use a timer service for** 

this function must be called with a given period.

*Supporting Material:* This is adequate to the "time base" that is defined in the ISO 17987-2 [\[6\],](#page-31-6)

interface for a Sporadic LIN-PDU transmission.

*Rationale:* To enable the Sporadic and Event-triggered LIN-PDU behavior in

*Supporting Material:* ISO 17987-3 [\[7\],](#page-31-4) clause 5.2.4.3 Event-triggered frame and clause 5.2.4.4

**4.1.2.3.6 [SRS\_Lin\_01514] The LIN Interface shall inform an upper layer about wake-**

*Description:* The LIN Interface shall inform an upper layer if a wake-up request was

*Use Case:* Wakeup of ECU by LIN. Inform upper layer (ECU State Manager) about the

notified by the underlying LIN Driver.

clause 12 LIN description file (LDF).

**4.1.2.3.5 [SRS\_Lin\_01571] Transmission request service shall be provided**

*Description:* The LIN Interface shall provide a transmission request service.

schedule-table rules.

AUTOSAR

⌋( RS\_BRF\_01768, RS\_BRF\_01592,RS\_BRF\_01544)

Sporadic frame

wakeup reason

an event-triggered frame.

The LIN Interface needs to use a timer service for scheduling. The LIN-PDU transmission and reception must be transported at the right time.

The main function is taking care of the schedule handler, so it means that

For LIN master nodes, this service allows an upper layer to request the LIN

The LIN Interface transmits the Sporadic LIN-PDU according to the

For LIN slave nodes, this service allows an upper layer to request the LIN interface for an unconditional LIN response transmission that is allocated to

The LIN Interface transmits the LIN response after the LIN header of the event-triggered frame (to which the LIN-PDU is allocated to) was received.

*Description:* This requirement is only applicable to LIN master nodes.

**scheduling for LIN master nodes**

*Rationale:* To uphold normal communication.

*Type:* Valid

*Use Case:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

**up events**

*Type:* Valid

*Dependencies:* --

*Rationale:* Basic functionality

*Supporting Material:* ECU state manager

*Dependencies:* [SRS\_Lin\_01561]

⌋( RS\_BRF\_01768, RS\_BRF\_01592)

⌈

⌈

⌈

AUTOSAR CP Release 4.4.0

17 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

i.e. a frame has either been received or transmitted.

Configuration (NMNC) test specification).

⌋( RS\_BRF\_01768, RS\_BRF\_01104, RS\_BRF\_01064)

up separately.

*Rationale:* Wake-up of LIN by upper layer.

⌋( RS\_BRF\_01768,RS\_BRF\_01064,RS\_BRF\_01544)

**for LIN master nodes**

**channel cluster**

⌋( RS\_BRF\_01768, RS\_BRF\_01104)

**notifications.**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌈

⌈

⌈

**4.1.2.3.7 [SRS\_Lin\_01515] The LIN Interface shall provide an API to wake-up a LIN** 

*Description:* The LIN Interface shall provide an API to wake-up a LIN channel cluster.

*Supporting Material:* ISO/TR 17987-5 [\[9\],](#page-31-7) clause 4.3.7.4 (LIN API l\_ifc\_wake\_up) and ISO

*Description:* The PDU router provides APIs for RX notification and TX confirmation. The

**4.1.2.3.9 [SRS\_Lin\_01558] The LIN Interface shall check for successful data transfer**

The LIN Interface shall query the LIN driver if the last message is successful transmitted or received on the LIN bus. This check shall be

When the successful communication\*) is detected the appropriate layer

The schedule table handler may also check if the LIN-PDU violates the maximum frame length. It is however not recommended since the overhead is too big and that all nodes in a LIN channel cluster shall conform to the ISO 17987-6 [\[10\]](#page-31-8) (Data Link Layer (DLL), Network Management and Node

\*) ISO 17987-3 [\[7\]](#page-31-4), clause 5.5 Status Management, "Successful\_transfer" shall be set when a frame has been successfully transferred by the node,

17987-3 [\[7\],](#page-31-4) clause 5.3 Wake up

**4.1.2.3.8 [SRS\_Lin\_01502] The LIN Interface shall support an API for RX/TX** 

LIN Interface shall use this API. *Rationale:* This allows a clear interface to the upper layers (PDU router). *Use Case:* LIN node implementation with e.g. gateway to other bus systems.

*Description:* This requirement is only applicable to LIN master nodes.

above shall be notified.

done by the schedule table handler.

The LIN Interface shall support that each LIN channel cluster can be woken

AUTOSAR CP Release 4.4.0

18 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

*Use Case:* The normal implementation would be to make the check in the main

**4.1.2.3.10[SRS\_Lin\_01595] The LIN Interface shall support the setting and clearing of** 

**4.1.2.4.1 [SRS\_Lin\_01523] There shall be an API call to set the LIN bus to sleep-mode.**

*Description:* The LIN Interface shall provide an API to set the sleep state on each LIN

bus independently of each other.

**4.1.2.4.2 [SRS\_Lin\_01596] The LIN Interface shall provide bus idle condition** 

*Description:* This requirement is only applicable to LIN slave nodes.

*Use Case:* Basic functionality and support of LIN conformance test.

**the response error signal for LIN slave nodes.**

*Rationale:* Implementation of the LIN standard.

*Supporting Material:* ISO17987-3 [\[7\]](#page-31-4) specification

*Description:* This requirement is only applicable to LIN slave nodes.

*Use Case:* Basic functionality and support of LIN conformance test.

detected by the slave node.

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

**4.1.2.4 Shutdown Operation**

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Rationale:* Basic functionality

⌋( RS\_BRF\_01768, RS\_BRF\_01104)

*Supporting Material:* ISO 17987 specifications

**observation for slave nodes.**

*Rationale:* Implementation of the LIN standard.

⌋( RS\_BRF\_01768)

⌋( RS\_BRF\_01768)

⌈

⌈

⌈

function called periodically after the LIN-PDU has been sent.

For LIN slave nodes, the LIN interface shall set and clear the response error signal according to the conditions described by the LIN standard.

The LIN master node shall be informed about communication errors

LIN Master nodes send a go-to-sleep command when entering sleep state.

For LIN slave nodes, the LIN interface shall observe each LIN bus for communication. If no communication occurs for a configurable time, the LIN interface shall inform the upper layer about the sleep state of the LIN bus.

If communication with the master node is not possible anymore, e.g. due to a defect master node or disturbed or broken bus line, the slave node shall

AUTOSAR CP Release 4.4.0

19 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

**4.1.3.1.3 [SRS\_Lin\_01552] The LIN Driver shall offer a Hardware independent** 

transit to sleep state.

**4.1.3.1.1 [SRS\_Lin\_01578] It shall be compatible to LIN Datalinklayer**

versions of LIN specifications.

Model runs in hardware

*Rationale:* Re-use of requirements valid for all low level Drivers

Driver also, if applicable.

*Supporting Material:* AUTOSAR General Requirements on SPAL [\[3\]](#page-31-9)

LIN Driver.

Model.

**for Basic Software Modules.**

*Rationale:* Basic LIN functionality

*Supporting Material:* ISO 17987-3 [\[7\]](#page-31-4)

*Description:* The frame processor has to be emulated by LIN Driver if not already supported by hardware e.g. LIN Controller

*Use Case:* A device driver using an UART will implement the complete Task Behavior

**4.1.3.1.2 [SRS\_Lin\_01553] The LIN Driver shall fulfill the general SPAL requirements** 

*Description:* The LIN Driver shall fulfill the general SPAL requirements for Software

*Use Case:* LIN Driver is in the same layer as the SPAL Drivers (e.g.: SPI, ADC).

Modules as specified in AUTOSAR\_SRS\_SPAL\_General.SRS

Therefore the general SPAL requirements shall be fulfilled by the LIN

The Task Behavior Model (clause 5.4 in the ISO 17987-3 [\[7\]\)](#page-31-4) is part of the

The ISO 17987 specifications cover the behavior of previous/non-ISO

If a LIN Hardware (e.g. LIN controller) is used, parts of the Task Behavior

*Supporting Material:* ISO17987-2 [\[6\]](#page-31-6) specification

⌋( RS\_BRF\_01768, RS\_BRF\_01104)

*Dependencies:* --

**4.1.2.5 Fault Operation**

**4.1.3.1 General requirements** 

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

**interface.**

⌋( RS\_BRF\_01000)

⌋( RS\_BRF\_01768)

<span id="page-18-0"></span>**4.1.3 LIN Driver** 

none

⌈

⌈

⌈

AUTOSAR CP Release 4.4.0

20 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

The LIN Driver will process the complete frame by it self.

*Description:* The LIN Driver is responsible to handle the frame according to the

*Description:* The Interface from LIN Interface to LIN Driver shall be independent from

**4.1.3.1.4 [SRS\_Lin\_01503] An API shall exist that enables the LIN driver to directly** 

*Description:* AUTOSAR COM creates the frames to be sent via CAN, LIN and other

*Rationale:* Same behavior for AUTOSAR COM independently if reception/transmission is CAN or LIN based.

**4.1.3.1.5 [SRS\_Lin\_01555] The LIN driver shall have an interface to retrieve transmit /** 

*Description:* For LIN master nodes, the LIN Interface shall be able to poll the LIN Driver

for transmit/receive notifications.

LIN interface on interrupt level.

**4.1.3.1.6 [SRS\_Lin\_01547] The LIN Driver shall support standard UART and LIN** 

Using SW UART's is out of the scope.

busses. The frames are transferred "as a block" to the lower layer. The CAN/LIN layers have therefore a need for an efficient read/write access of

For LIN slave nodes, the transmit/receive notifications shall be indicated to

It should be possible to support the complete the range of hardware from implementation using an UART to a complex LIN hardware controller.

underlying hardware.

*Use Case:* Same LIN Interface can be used for different µCs.

**copy up to 8 byte directly from/to the frame buffers.**

whole frame buffers (1 to 8 bytes).

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

**receive notifications.**

*Use Case:* Basic functionality

⌋( RS\_BRF\_01768, RS\_BRF\_01544)

hardware.

*Rationale:* Implement a common driver interface.

**optimized HW**

*Type:* Valid

⌋( RS\_BRF\_01768)

⌋( RS\_BRF\_01000)

⌈

⌈

⌈

*Rationale:* Portability

AUTOSAR CP Release 4.4.0

21 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

wake-up interrupt capability.

*Description:* The LIN Driver shall notify the LIN Interface in case of a wake-up interrupt.

**4.1.3.2.1 [SRS\_Lin\_01572] The LIN Driver shall support the initialization of each LIN** 

*Description:* The LIN Driver shall support the initialization of each LIN channel

*Rationale:* Hardware specific initialization of the UART, LIN controller. Initiation of

*Use Case:* If there are e.g. 2 LIN channels than there are also 2 different configuration

*Description:* The LIN Driver shall support the dynamic selection of at least one static

Compile) is not affected by this requirement.

**4.1.3.3.1 [SRS\_Lin\_01563] The LIN Driver shall provide a notification for wake-up** 

*Rationale:* Support of different configurations during runtime

Interface.

configuration set by a parameter passed via the initialization interface.

The selection of the appropriate configuration set itself as well as the way to incorporate the configuration sets into the ECU (Post-Build, Pre-

The corresponding callback function itself is implemented inside the LIN

This functionality shall only be implemented, if the LIN Hardware unit has a

variables used in the LIN driver.

**4.1.3.2.2 [SRS\_Lin\_01573] The LIN Driver shall support dynamic selection of** 

The selection of at least one static configuration set shall be done by a

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01768)

**4.1.3.2 Initialization**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**4.1.3.3 Normal Operation**

**events**

*Type:* Valid

⌋( RS\_BRF\_01152)

⌈

⌈

⌈

**channel separately**

⌋( RS\_BRF\_01056, RS\_BRF\_01136)

**configuration sets.**

separately.

parameter.

files.

AUTOSAR CP Release 4.4.0

The wake-up interrupt shall only be enabled when the channel is in sleepmode mode. Otherwise a SynchBreak will be considered as a wake-up

underlying hardware is equipped with more than one identical LIN

- The LIN Driver shall activate sleep-mode as soon as possible after bus

- Master nodes: After successful transmission of the go-to-sleep-

- Slave nodes: After successful reception of the go-to-sleep-command or detection of the bus idle condition, the wakeup monitoring shall be

- After wakeup monitoring is active the sleep mode shall be set and can

command the wakeup monitoring shall be activated.

request.

controllers.

**4.1.3.4.1 [SRS\_Lin\_01566] Transition to sleep-mode shall be handled**

is idle.

activated.

**reduced power operation mode if needed**

*Use Case:* --

*Supporting Material:* --

**channel**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01768)

*Rationale:* Portability

**4.1.3.4 Shutdown Operations** 

*Rationale:* Basic functionality

*Dependencies:* [SRS\_Lin\_01524]

⌋( RS\_BRF\_01768,RS\_BRF\_01104)

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Type:* Valid

⌈

⌈

⌈

*Dependencies:* [SRS\_Lin\_01514]

⌋( RS\_BRF\_01064,RS\_BRF\_01104)

*Rationale:* Inform upper layer about the occurrence of a wake-up event

**4.1.3.3.2 [SRS\_Lin\_01556] One LIN driver shall be able to handle more than one LIN** 

*Description:* One LIN driver shall able to handle more than one LIN channel if the

*Use Case:* If an ECU uses two channels and it contains two identical UART hardware

*Description:* After the LIN Driver is requested to be set to the sleep-mode by the appropriate function call it has to do as follows:

be read out by LINif afterwards.

Each LIN channel shall be handled independently.

modules there is only one LIN driver interfacing both UARTs

22 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

**4.1.3.4.2 [SRS\_Lin\_01524] The LIN Driver shall be able to put the LIN hardware to a**

AUTOSAR CP Release 4.4.0

23 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

*Description:* When going to sleep-mode mode, the LIN Driver shall put the

**4.1.3.5.1 [SRS\_Lin\_01526] The LIN Driver shall provide a status for error events on** 

*Description:* The LIN driver shall provide an API that returns the errors detected in the

*Supporting Material:* Similar to the l\_ifc\_read\_status function (ISO/TR 17987-5 [\[9\],](#page-31-7) clause

**4.1.4.2.1 [SRS\_Lin\_01580] The LIN Transceiver Driver shall support separate** 

*Description:* The bus transceiver driver shall offer configuration parameters that are

- Transceiver control via SPI or port pin

needed to configure the driver for a given bus and the supported

- Call context of the notification functions (ISR, polling) to enable detection of necessary data consistency mechanisms during configuration time Please refer to the corresponding software specification for a more detailed

supported by hardware.

independently.

interface

4.3.7.9)

**configuration parameters per bus**

notifications

view

Typical parameters are: - Wakeup by bus

*Rationale:* Power saving

*Dependencies:* [SRS\_Lin\_01566]

⌋( RS\_BRF\_01768,RS\_BRF\_01104)

*Rationale:* Bus error handling

*Use Case:* --

*Supporting Material:* --

**4.1.3.5 Fault Operation**

**the bus.**

*Type:* Valid

*Use Case:* -- *Dependencies:* --

<span id="page-22-0"></span>**4.1.4 LIN Transceiver Driver** 

**4.1.4.1 General Requirements**

⌋( RS\_BRF\_01768)

**4.1.4.2 Configuration**

*Type:* Valid

⌈

⌈

corresponding LIN hardware to a reduced power operation mode if

This command shall be possible to be activated for each channel

This requirement does not conflict to [SRS\_Lin\_01566]. This requirement [SRS\_Lin\_01524] enables the Power Mode in the LIN hardware the other requirement [SRS\_Lin\_01566] sets the LIN driver in sleep-mode mode.

LIN communication. When the call is made the error-flags shall be reset.

Each LIN channel shall be capable to notify its errors separately to the LIN

AUTOSAR CP Release 4.4.0

24 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

*Rationale:* Basic functionality for transceiver configuration.

**for more than one channel**

possible.

*Rationale:* Basic functionality for transceiver configuration *Use Case:* Multi bus systems, e.g. LIN-LIN gateways

operation modes

the driver initialization, too

*Rationale:* Set bus transceivers and driver in a pre-defined and known state

ECU.

initialized.

*Use Case:* Basic functionality for transceiver control.

*Dependencies:* [SRS\_Lin\_01588]

**4.1.4.2.2 [SRS\_Lin\_01581] The LIN transceiver driver shall support the configuration** 

*Description:* The driver shall be able to support multiple LIN busses on the ECU.

therefore an own bus transceiver.

**4.1.4.3.1 [SRS\_Lin\_01583] The LIN Transceiver Driver shall provide an API for** 

*Description:* The bus transceiver driver shall provide an API to initialize the driver

known and supported devices could be selected.

It must be possible to configure the used transceiver type independently for

Transceiver handling depends strongly on the used device. Therefore each transceiver may need its own implementation within the driver and only

A general solution for the transceiver driver for all use cases might not be

By default each LIN controller is attached to an own bus and needs

internally and set then all attached transceivers in their pre-selected

The driver must be initialized during the power-up/reset sequence of the

Depending on the used drivers to control the transceivers (e.g. DIO, SPI), they must be already available and working when the transceiver driver is

The wakeup reason has to be detected and stored during the execution of

The bus transceiver driver setup information must provide the necessary configuration data to enable the generation tool to select the appropriate control mechanism (e.g. SPI, I/O ports) and to guarantee the correct allocation of the necessary communication resources and initialization

each bus. Only Pre-Compile-Time configuration shall be possible

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01768)

**4.1.4.3 Initialization**

⌈

**initialization.**

*Type:* Valid

⌋( RS\_BRF\_01768)

⌈

AUTOSAR CP Release 4.4.0

25 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

*Rationale:* Implementation of ECU low power modes with wakeup via bus and internal.

sequences.

**4.1.4.4.1 [SRS\_Lin\_01582] The bus transceiver driver API shall be synchronous.**

*Description:* The bus transceiver driver API shall execute the requested action

*Rationale:* Better usage of transceiver functionality in the complex AUTOSAR BSW

*Use Case:* Atomic transition to other operation mode; easier and better abstraction for

*Dependencies:* ECU state manager, NM. SPAL in case a transceiver is connected via SPI

**4.1.4.4.2 [SRS\_Lin\_01584] The bus transceiver driver shall support an API to send the** 

*Description:* Many transceivers support the transition to the Sleep mode only via the

*Rationale:* Implementation of ECU low power modes with wakeup via bus and internal. *Use Case:* The upper service layers agreed together with other nodes to set the bus

low as possible for the current state of the ECU.

**4.1.4.4.3 [SRS\_Lin\_01585] The bus transceiver driver shall support an API to send the** 

upper layers like the ECU state manager or ComManager. Improved testability compared to asynchronous handling.

the AUTOSAR BSW stack

environment.

**addressed transceiver into its Standby mode.**

**addressed transceiver into its Sleep mode.**

*Description:* The transition to sleep mode will be requested with this API.

immediately and shall deliver the result state immediately to the caller.

This will ease up the implementation of wakeup and sleep concepts within

transition to Standby mode. In addition, some power concepts have the need to set the transceiver to Standby only instead of Sleep mode.

Not all transceivers will support such a state. If this is true for a given device, the driver shall confirm the state transition with success

into the sleep mode. The transceiver shall be switched now to a state where the wakeup via bus is supported and the power consumption is as

Not all transceivers will support such a state. If this is true for a given device, the drive shall confirm the state transition with success

*Supporting Material:* --

**4.1.4.4 Normal Operation**

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Dependencies:* [SRS\_Lin\_01585]

⌋( RS\_BRF\_01768, RS\_BRF\_01104)

*Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01768)

⌈

⌈

⌈

⌋( RS\_BRF\_01768,RS\_BRF\_01136)

AUTOSAR CP Release 4.4.0

26 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

Normal and no wakeup has been occurred.

*Use Case:* The upper service layers agreed together with other nodes to set the bus

**4.1.4.4.4 [SRS\_Lin\_01586] The bus transceiver driver shall support an API to send the** 

**4.1.4.4.5 [SRS\_Lin\_01587] The LIN Transceiver Driver shall support an API to read out** 

*Description:* The bus transceiver driver shall support an API to read out the current

*Use Case:* Check for current operational mode during development and via diagnostic

**4.1.4.4.6 [SRS\_Lin\_01588] The LIN Transceiver Driver shall support an API to read out** 

*Description:* The bus transceiver driver shall support an API to read out the reason of the last wakeup of a specified bus within the ECU.

> requested the wakeup: bus or internally". - Bus: The bus has caused the wakeup.

been occurred.

caused the wakeup.

operation mode of the transceiver of a specified bus within the ECU. The current operation mode of the transceiver will be necessary for upper layers (e.g. diagnostics). The API shall always return the current state seen

The transceiver driver shall be able to store the local view "who has

- Sleep: The transceiver is in operation mode sleep and no wakeup has

- Wake pin: An edge on the wake pin of the transceiver (if present) has

When a wakeup has occurred, the API shall always return the first detected wakeup reason (e.g. if a wakeup by bus occurs and than nearly at the

The wakeup reason should be "sleep" when the operation mode is not

- Internally: The wakeup has been caused by software

by the transceiver driver (this may be a locally stored state, too)

state "unpowered" of the ECU.

*Description:* All transceivers support this state due to it's the "working state"

**addressed transceiver into its Normal mode.**

*Use Case:* All communication must be enable to communicate.

*Dependencies:* [SRS\_Lin\_01584]

⌋( RS\_BRF\_01768,RS\_BRF\_01104)

*Rationale:* Communication!

⌋( RS\_BRF\_01768,RS\_BRF\_01104)

**the current operation mode.**

*Rationale:* State access to transceiver driver

**the the reason of the last wakeup.**

command.

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01768)

⌈

⌈

⌈

switched to Sleep with lowest power consumption.

into the sleep mode. The transceiver is already in StandBy and shall be

Please note that the state sleep of the transceiver is often similar to the

AUTOSAR CP Release 4.4.0

same time an internal wakeup, the wakeup reason is "bus".).

command. May also be used by the NM or ECU state manager.

standby and/or sleep state, an additional API to disable and enable the

If the notification is disabled, driver shall not perform the notification but store the event internally until the notification is enabled again. The

It shall be possible to clear a pending wakeup event. If no further wakeup

The configuration parameters shall be allowed to be of types Pre-Compile-

diagnostics connection and an applicative one (e.g. display data).

event occurs, no notification shall be performed after enabling the notification again. If a further wakeup event occurs it shall be notified

*Rationale:* Detection of wakeup reason during development and via diagnostic

**4.1.4.4.7 [SRS\_Lin\_01589] The bus transceiver driver shall support an API to enable and disable the wakeup notification for each bus separately.**

*Description:* To enable upper layers to command the bus transceiver safe into its

**4.1.5.1.1 [SRS\_Lin\_01593] The value of LIN Transport protocol timeouts shall be** 

Time, Link-Time or Post-Build-Time. *Rationale:* To adapt the timeout value to the ECU application domain.

*Use Case:* The communication constraints may be totally different between a

*Supporting Material:* ISO 17987-2 [\[6\]](#page-31-6), clause 7.6.4. Similar to [SRS\_Can\_01081] for CAN TP.

*Description:* All the defined timeout of the ISO 17987-2 [\[6\]](#page-31-6) are statically configurable for

notification shall then be processed immediately.

wakeup notification is necessary.

"sleep" again

*Rationale:* Safe wakeup and sleep handling.

*Use Case:* All busses with a wakeup by bus are affected.

**statically configurable for each connection.**

each connection.

⌋ (RS\_BRF\_01768, RS\_BRF\_01600, RS\_BRF\_01770)

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-26-0"></span>**4.1.5 LIN Transport Layer** 

*Type:* Valid

*Dependencies:* --

**4.1.5.1 Configuration**

⌋( RS\_BRF\_01768,RS\_BRF\_01104)

⌈

⌈

⌋( RS\_BRF\_01768,RS\_BRF\_01104)

After leaving the operation mode Normal, the wakeup reason shall be set to

27 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

28 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

**4.2.4.1.1 [SRS\_Lin\_01579] The AUTOSAR LIN Transport Layer shall be based on the** 

*Description:* If no requirement is explicitly added or excluded, the implementation of the

*Use Case:* The typical use-case is where a Diagnostic message is handoff from CAN to LIN through the CAN/LIN master gateway ECU.

The implementation of the LIN TP is a precompiled option.

(clause 7 in the ISO 17987-2 [\[6\]\)](#page-31-6).

**4.2.4.2.1 [SRS\_Lin\_01540] The LIN Transport Layer shall provide an API for** 

*Description:* The LIN Transport Layer shall support an API for initialization.

session it shall be immediately stopped.

AUTOSAR LIN Transport Layer shall follow the ISO 17987 specifications

LIN TP is not scalable. The ISO 17987 specifications cover ISO 14229-7 [\[8\]](#page-31-3) and the behavior of previous versions of LIN specifications (see Annex B of

This service shall initialize all global variables of the module and set all transport protocol connections in a default state. If there is an ongoing TP

**Diagnostic Transport Layer for ISO 17987.**

ISO 17987-3 [\[7\]\)](#page-31-4). *Rationale:* Reuse of existing standards for AUTOSAR BSW.

> ISO 17987-3 [\[7\]](#page-31-4) ISO 14229-7 [\[8\]](#page-31-3)

<span id="page-27-0"></span>**4.2 Non-functional requirements**

<span id="page-27-1"></span>**4.2.1 LIN General**

<span id="page-27-2"></span>**4.2.2 LIN Interface** 

<span id="page-27-4"></span>**4.2.4 LIN Transport Layer** 

*Type:* Valid

*Dependencies:* --

⌋( RS\_BRF\_01768)

**4.2.4.2 Initialization**

**initialization.**

*Type:* Valid

*Rationale:* -- *Use Case:* --

*Supporting Material:* ISO 17987-2 [\[6\]](#page-31-6)

**4.2.4.1 General requirements**

None

None

None

⌈

⌈

<span id="page-27-3"></span>**4.2.3 Driver** 

AUTOSAR CP Release 4.4.0

29 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

*Use Case:* A tester-tool connected to an ECU on the CAN bus sends a functional

**4.2.4.2.2 [SRS\_Lin\_01545] The LIN Transport Layer services shall not be operational** 

*Description:* Before using the transmission capabilities of the LIN Transport Layer, It

*Rationale:* To avoid usage of the module without a complete initialization this could cause the transmission of corrupted frames.

**4.2.4.3.1 [SRS\_Lin\_01534] The AUTOSAR LIN Transport Layer shall support half-**

*Description:* The LIN TP shall support the transmission/reception of one physical

*Rationale:* To enable diagnostic communication with simple TP implementations. *Use Case:* A tester-tool connected to an ECU on the CAN bus sends a physical

with the response to the diagnostic request.

**4.2.4.3.2 [SRS\_Lin\_01592] The AUTOSAR LIN Transport Layer shall support the transmission of functional requests at any time for master nodes.**

*Description:* This requirement is only applicable to LIN master nodes.

time. *Rationale:* Implementation of the LIN standard.

shall be initialized. If it is not the case, the services have to return an error.

request/response at a time. The next transmission, e.g. for a response or a request to another slave, is scheduled only after the previous transmission

diagnostic request through a CAN/LIN-master ECU to a LIN slave ECU. When the request is finished the LIN slave ECU transmits a TP message

The LIN TP shall support the transmission of a functional request at any

diagnostic request through a CAN/LIN-master ECU to a LIN slave ECU.

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**4.2.4.3 Normal Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01768)

⌋( RS\_BRF\_01768)

⌈

⌈

⌈

⌋( RS\_BRF\_01768,RS\_BRF\_01136)

⌋( RS\_BRF\_01768,RS\_BRF\_01096)

**before initializing the module.**

**duplex physical connections.**

has been finished.

AUTOSAR CP Release 4.4.0

30 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

*Rationale:* The LIN Transport layer module shall have the specified needed information to manage a transport connection. *Use Case:* This information can be used at generation time to check the network

- Interleaved functional during Tx - Interleaved functional during Rx

**4.2.4.3.3 [SRS\_Lin\_01574] It shall be possible to have one instance of the TP for each** 

*Rationale:* Since the only frames that can be used for TP on LIN are the MRF and

SRF it is not possible to have more than one instance of a TP message on

*Description:* It shall be possible to have one instance of the TP for each channel.

**4.2.4.3.4 [SRS\_Lin\_01539] The Transport connection properties shall be statically** 

properties of each N-SDU:

*Description:* The LIN Transport connection configuration shall statically assign

- Its unique handle (N\_SDU\_Handle) - Minimum length of the N\_SDU

*Rationale:* At runtime the LIN Transport module shall have all the needed information

*Use Case:* This information can be used at generation time to check the network LIN cluster configuration with a TP point of view.

- Addressing mode: standard

**4.2.4.3.5 [SRS\_Lin\_01591] The LIN Interface shall take care of the behavior of the** 

**master node transmission handler for master nodes.**

*Description:* This requirement is only applicable to LIN master nodes.

- Tx functional active - Tx physical active - Rx physical active

- Idle state

to manage a transport connection.

*Supporting Material:* Similar to [SRS\_Can\_01074] for CAN TP

modes:

- Associated N\_PDU handle (N\_PDU\_Handle) - Physical (1 to 1 communication) addressing

- Direction type: full-duplex or half-duplex communication

A transmission handler shall be implemented by the master node according to the clause 9.7.2 in the ISO 17987-2 [\[6\].](#page-31-6) This describes the following

each LIN channel.

**channel**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**configured.**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

⌋( RS\_BRF\_01768)

⌋( RS\_BRF\_01768)

⌈

⌈

⌈

AUTOSAR CP Release 4.4.0

31 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

configuration with a TP point of view.

**4.2.4.3.6 [SRS\_Lin\_01597] The Lin Interface shall take care of the behavior of the** 

- Idle state

configuration with a TP point of view.

*Description:* In case of reception of unexpected N\_PDU it shall respect the behavior

*Rationale:* This is an extension to the LIN specification since it does not describe how

[\[6\].](#page-31-6) For others errors, just aborts the segmentation session.

- Receive physical request - Transmit physical response - Receive functional request *Rationale:* The LIN Transport layer module shall have the specified needed information to manage a transport connection. *Use Case:* This information can be used at generation time to check the network

A transmission handler shall be implemented by the slave node according to the chapter 9.7.3 in the ISO 17987-2 [\[6\]](#page-31-6) specification. This describes the

defined in clause 7.6.4 (unexpected arrival of N\_PDU) of the ISO 17987-2

to handle error situations occurred during transportation of a TP message.

**slavenode transmission handler for slave nodes.**

*Description:* This requirement is only applicable to LIN slave nodes.

following modes:

*Supporting Material:* ISO17987-2 [\[6\]](#page-31-6) specification, clause 9.7.3

**4.2.4.4.1 [SRS\_Lin\_01544] Errors shall be handled**

*Supporting Material:* ISO 17987-2 [\[6\],](#page-31-6) clause 7.6.4.

*Supporting Material:* ISO 17987-2 [\[6\],](#page-31-6) clause 9.6 and 9.7.2

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

**4.2.4.4 Fault Operation**

*Type:* Valid

*Dependencies:* --

⌋( RS\_BRF\_01768)

⌋( RS\_BRF\_01768)

⌋( RS\_BRF\_01768)

⌈

⌈

AUTOSAR CP Release 4.4.0

32 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

[5] ISO 17987-1:2016 Road vehicles – Local Interconnect Network (LIN) –

<span id="page-31-6"></span>[6] ISO 17987-2:2016 Road vehicles – Local Interconnect Network (LIN) – Part 2:

<span id="page-31-4"></span>[7] ISO 17987-3:2016 Road vehicles – Local Interconnect Network (LIN) – Part 3:

<span id="page-31-3"></span>[8] ISO 14229-7:2015 Road vehicles – Unified diagnostic services (UDS) – Part 7:

<span id="page-31-7"></span>[9] ISO/TR 17987-5:2016 Road vehicles – Local Interconnect Network (LIN) – Part 5:

<span id="page-31-8"></span>[10] ISO 17987-6:2016 Road vehicles – Local Interconnect Network (LIN) – Part 6:

Note: Non-ISO LIN specifications (LIN 2.2A and LIN 2.1 by LIN Consortium) are available at [<https://www.lin-cia.org/standards/>](https://www.lin-cia.org/standards/), even after closure of the LIN

<span id="page-31-0"></span>**4.3 References**

<span id="page-31-1"></span>**4.3.1 Deliverables of AUTOSAR** 

[1] Layered Software Architecture

<span id="page-31-9"></span>[3] General Requirements on SPAL

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

<span id="page-31-5"></span>[4] Software Standardization Template

<span id="page-31-2"></span>**4.3.2 Related standards and norms**

Protocol specification

Consortium.

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] General Requirements on Basic Software Modules

AUTOSAR\_TPS\_StandardizationTemplate.pdf

Part 1: General information and use case definition

Transport protocol and network layer services

UDS on local interconnect network (UDSonLIN)

Application programmers interface (API)

Protocol conformance test specification

AUTOSAR CP Release 4.4.0

SRS\_Lin\_01552, SRS\_Lin\_01553, SRS\_Lin\_01568

SRS\_Lin\_01502, SRS\_Lin\_01514, SRS\_Lin\_01563

SRS\_Lin\_01514, SRS\_Lin\_01515, SRS\_Lin\_01523, SRS\_Lin\_01524, SRS\_Lin\_01560, SRS\_Lin\_01563, SRS\_Lin\_01566, SRS\_Lin\_01584, SRS\_Lin\_01585, SRS\_Lin\_01586, SRS\_Lin\_01588, SRS\_Lin\_01589,

SRS\_Lin\_01540, SRS\_Lin\_01569, SRS\_Lin\_01570,

SRS\_Lin\_01502, SRS\_Lin\_01555, SRS\_Lin\_01571

SRS\_Lin\_01546, SRS\_Lin\_01549, SRS\_Lin\_01564,

SRS\_Lin\_01502, SRS\_Lin\_01503, SRS\_Lin\_01504, SRS\_Lin\_01514, SRS\_Lin\_01515, SRS\_Lin\_01522, SRS\_Lin\_01523, SRS\_Lin\_01524, SRS\_Lin\_01526, SRS\_Lin\_01534, SRS\_Lin\_01539, SRS\_Lin\_01540, SRS\_Lin\_01544, SRS\_Lin\_01545, SRS\_Lin\_01546, SRS\_Lin\_01547, SRS\_Lin\_01549, SRS\_Lin\_01551, SRS\_Lin\_01555, SRS\_Lin\_01556, SRS\_Lin\_01558, SRS\_Lin\_01560, SRS\_Lin\_01561, SRS\_Lin\_01564, SRS\_Lin\_01566, SRS\_Lin\_01568, SRS\_Lin\_01569, SRS\_Lin\_01570, SRS\_Lin\_01571, SRS\_Lin\_01574, SRS\_Lin\_01576, SRS\_Lin\_01577, SRS\_Lin\_01578,

SRS\_Lin\_01561, SRS\_Lin\_01572

SRS\_Lin\_01545, SRS\_Lin\_01569

SRS\_Lin\_01572, SRS\_Lin\_01583

SRS\_Lin\_01596

SRS\_Lin\_01573

SRS\_Lin\_01571

SRS\_Lin\_01593

33 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

<span id="page-32-0"></span>**5 Requirements Tracing**

RS\_BRF\_01000 AUTOSAR architecture

RS\_BRF\_01056 AUTOSAR BSW modules

interfaces

layer modules

RS\_BRF\_01064 AUTOSAR BSW shall

RS\_BRF\_01096 AUTOSAR shall support

ECUs

RS\_BRF\_01104 AUTOSAR shall support

RS\_BRF\_01136 AUTOSAR shall support

RS\_BRF\_01152 AUTOSAR shall support

RS\_BRF\_01544 AUTOSAR communication

RS\_BRF\_01592 AUTOSAR communication

RS\_BRF\_01600 AUTOSAR communication

handling

RS\_BRF\_01768 AUTOSAR communication shall support LIN

shall organize the BSW in a hardware independent

shall provide standardized

provide callback functions in order to access upper

start-up and shutdown of

sleep and wake-up of ECUs and buses

variants of configured BSW data resolved after

shall define transmission

shall offer data transfer on user request, time based, and requested via the

system start-up

limited dynamic reconfiguration

and reception of communication data

underlying bus

shall support time-out

and a hardware dependent layer

**Requirement Description Satisfied by**

AUTOSAR CP Release 4.4.0

SRS\_Lin\_01579, SRS\_Lin\_01580, SRS\_Lin\_01581, SRS\_Lin\_01582, SRS\_Lin\_01583, SRS\_Lin\_01584, SRS\_Lin\_01585, SRS\_Lin\_01586, SRS\_Lin\_01587, SRS\_Lin\_01588, SRS\_Lin\_01589, SRS\_Lin\_01590, SRS\_Lin\_01591, SRS\_Lin\_01592, SRS\_Lin\_01593, SRS\_Lin\_01594, SRS\_Lin\_01595, SRS\_Lin\_01596,

SRS\_Lin\_01597, SRS\_Lin\_01598

SRS\_Lin\_01593

RS\_BRF\_01770 AUTOSAR communication

protocol

shall support LIN transport

34 of 34 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -