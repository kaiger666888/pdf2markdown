AUTOSAR CP Release 4.3.1

 Changed [SRS\_Lin\_01514] to solve inconsistency on channel state upon

 Corrected [SRS\_Lin\_01564] to fit to current priority handling of LIN

Added requirement tracing section

Schedule Table change request

Transmission of functional requests

 Changed [SRS\_Lin\_01534] LinTp support for half-duplex physical

TPS\_STDT\_0078 formatting

BSWAndRTE\_Features

requirement of wake pin

Change [SRS\_Lin\_01588] - Add

 Conformation the use of the terms cluster, network, bus and channel

Additional requirements for the LIN

Changed [SRS\_Lin\_01564]

Added [SRS\_Lin\_01592]

initialization

buffering

by LinTp

connections

Traceability of

Delete [BSW01527]

Add LIN 2.1 support

Tranceiver Driver Legal disclaimer revised

Schedule Table

1 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Document Title Requirements on LIN

Release Management

Release Management

Release Management

Release Management

Administration

Administration

Administration

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 042

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

AUTOSAR CP Release 4.3.1

Legal disclaimer revised

extended

Document meta information

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

SRS\_Lin\_01555

Initial Release

Small layout adaptations made

Extend description of rationale of

2 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

AUTOSAR CP Release 4.3.1

3 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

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

AUTOSAR CP Release 4.3.1

5 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Scope of this document**

LIN Transport Protocol (LinTp)

conforms to the respective specification).

The reader of this document should know the LIN specifications.

(module names in brackets):

 LIN Driver (Lin) LIN Interface (LinIf)

This document specifies the requirements for the following Basic Software Modules

The intention is to reference as much as possible to the LIN 2.1 specification (see [4.3.2\)](#page-29-2). The behaviour will be restricted to a master node. It is the goal to support LIN 2.1 slaves, LIN 2.0 slaves and LIN 1.3 slaves already existing on the market (i.e. that

AUTOSAR CP Release 4.3.1

6 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

<span id="page-5-0"></span>**2 How to read this document**

**2.1 Conventions used**

specified in [4].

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

AUTOSAR CP Release 4.3.1

7 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

The subchapters are only applied, if they are needed. See following structure.

<span id="page-6-0"></span>**2.2 Requirement structure**

LIN General requirements

- Non-functional requirements - Functional requirements

LIN Interface LIN Driver LIN TP

- Configuration - Initialization

- Normal Operation - Fault Operation

- Shutdown Operations

under the following headlines (where applicable):

"Definitions for LIN" are divided in four chapters.

AUTOSAR CP Release 4.3.1

8 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

*Acronym: Description:*

*Abbreviation: Description:*

FF First Frame

LIN Local Interconnect Network

N\_PDU Network Protocol Data Unit PDUR Protocol Data Unit Router N\_SDU Network Service Data Unit

MRF Master Request Frame SRF Slave Response Frame

N\_TA Extended Addressing Mode Connection

CF Consecutive Frames SF Single Frames

described here.

The LIN 2.1 Glossary is kept as far as possible to make LIN knowledgably readers familiar with this document. Acronyms and abbreviations that are not found in the LIN 2.1 Glossary and therefore are not contained in the AUTOSAR glossary are

LIN-PDU LIN **P**rotocol **D**ata **U**nit is the LIN header and the LIN response, i.e. Break, synch, PID, Data (1-8) and checksum

Schedule Table A Schedule Table determines the traffic on a LIN bus (one channel).

Schedule Table Handler The Schedule Table Handler is placed at the LIN Interface. It will initiate

Schedule Table Manager Keeps track of all available schedule and processes the active schedule

LIN Interface Module name LinIf. LIN Interface , describes the LIN 2.1 master communication stack (= LIN Master functionality) Sleep-mode In the LIN 2.1 specification the term stand-by and sleep-mode is used in

UART Universal Asynchronous Receiver Transmitter. Dear children have many names, it is also known as SCI and ESCI.

One LIN bus could have more than one Schedule Table.

precise and omits confusion. LIN-SDU LIN Service Data Unit. The data-part of the LIN response.

layers.

table.

LIN Driver Module name Lin. Describes the Software Driver.

In LIN 2.0 specification this is called just frame. LIN\_PDU is more

LIN-PDU's and confirm/indicate LIN-PDU's. It will be called by upper

similar manner. To be consequent here only sleep-mode is used

AUTOSAR CP Release 4.3.1

9 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

**4.1.1.1.1 [SRS\_Lin\_01576] The LIN 2.1 specification shall be reused as far as possible**

- Chapter 4 Node Configuration and identification - Chapter 5 Diagnostics specification ( partly )

precompiled option (see [SRS\_Lin\_01579] ).

AUTOSAR as a precompiled option.

details.

configuration):

specification.

The diagnose classes II and III in AUTOSAR are optional and a

The Diagnostic Transport Protocol is also used by the node configuration and identification in the LIN 2.1 specification, so it is mandatory in

The remaining chapters in the LIN 2.1 specification will not be reused as is. Refer to the corresponding LIN Driver and Interface sections for the exact

There are optional functionality in the LIN 2.1 specification (e.g. in the

The [SRS\_Lin\_01577] will take care that the Lin Interface is Compatible with the LIN 2.1 Specification, also [SRS\_Lin\_01578] for the LIN Driver and

The usage of LIN 1.3 Nodes is already covered with the LIN 2.1

If a cluster uses LIN2.0 nodes, the LIN Master has to support the LIN 2.0

Each 2.1 LIN Master will support both models to assign LIN IDs( 2.0 and 2.1 ), the enhanced checksum for LIN 2.x and the classic checksum for LIN 1.x slaves and diagnostic messages (see LIN 2.1 protocol specification

The LIN Physical Layer Specification is not in the scope of AUTOSAR

- All other optional functionality is decided by the design.

- Application Program Interface Specification

*Rationale:* Reuse of existing standards. This ensures the reusability of LIN slave

ECU's inside the vehicle architecture.

[SRS\_Lin\_01579] for the Lin TP.

configuration services also.

chapter 2.3.1.5 Checksum)

The following item shall be used with AUTOSAR adaptations:

*Description:* The following sections in the LIN 2.1 specification shall be reused - Chapter 2.3 Frame Transfer - Chapter 2.4 Schedules tables - Chapter 2.5 Task Behaviour Model - Chapter 2.6 Network Management - Chapter 2.7 Status Management - Chapter 3 Transport Layer

<span id="page-8-0"></span>**4 Requirements Specification**

<span id="page-8-1"></span>**4.1 Functional requirements**

**4.1.1.1 General Requirements** 

*Type:* Valid

<span id="page-8-2"></span>**4.1.1 LIN General**

⌈

AUTOSAR CP Release 4.3.1

The checksum models (classic and enhanced) will be configurable for each

LIN slave nodes are aimed for maximal reuse and flexibility with low costs

LIN ID, except for the reserved LIN ID's (MRF and SRF)

**4.1.1.1.2 [SRS\_Lin\_01504] The usage of AUTOSAR architecture shall be mandatory** 

*Description:* The AUTOSAR LIN should cover only LIN master nodes and skip LIN slave

*Rationale:* AUTOSAR architecture will need too many resources for a simple LIN

**4.1.1.2.1 [SRS\_Lin\_01590] The node configuration of LIN slaves shall only be done via** 

*Description:* The AUTOSAR LIN should cover the "normal" behavior to do the configuration (assign Ids, NADs, …) of LIN slaves.

*Rationale:* This shall be part of the verification of the system design. *Use Case:* LIN node configuration at bus start or after a node fault

**4.1.1.3.1 [SRS\_Lin\_01522] LIN-SDU shall be copied consistently for transfer**

Driver before transmission.

layers after reception.

This shall avoid non LIN-conform configuration methods.

*Dependencies:* [SRS\_Lin\_01577], [SRS\_Lin\_01578] , [SRS\_Lin\_01579]

(i.e. RAM, ROM and runtime).

Thus not in the scope of AUTOSAR.

*Supporting Material:* LIN 2.1 specification, LIN 2.0 specification

**only in LIN master nodes**

nodes.

slave.

**defined schedule table(s).**

*Supporting Material:* LIN 2.1 specification

*Use Case:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01768)

**4.1.1.2 Initialization**

*Type:* Valid

*Dependencies:* --

**4.1.1.3 Normal Operation**

*Type:* Valid

⌋(RS\_BRF\_01768)

⌋(RS\_BRF\_01768)

⌈

⌈

⌈

10 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

*Description:* The data from the upper layers needs to be copied consistently to the LIN

The data from the LIN Driver shall be copied consistently to the upper

AUTOSAR CP Release 4.3.1

The consistent coping includes the payload (data) and the flags.

Needed for every LIN-PDU transmission/reception on the LIN Bus.

shall go back to the running mode. The upper layer shall be notified.

Stop process should be completed, and network affected LIN cluster

Stop operation should be cancelled, and upper layer notified, so that it

If the master is processing the go-to-sleep command and the upper layer

There is a time from the go-to-sleep command is transmitted on the bus until it is confirmed in the LIN Interface. During this time it is possible that a

*Rationale:* Basic functionality. Guarantee 100% message LIN-SDU consistency for

**4.1.1.4.1 [SRS\_Lin\_01560] If a wakeup occurs during transition to sleep-mode, this** 

*Description:* If a wakeup occurs during transition to sleep-mode, the affected channels

If an upper layer wake-up is received during Stop:

If a slave wake-up is received during Stop:

decides which scheduler to start.

slave will transmit a wakeup-request

transmission and reception.

**channel shall go back to the running mode**

started afterwards.

*Use Case:* The following use-cases shall be detected:

requests a wakeup.

In detail:

*Rationale:* Safe wakeup and sleep handling.

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**4.1.1.4 Shutdown Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**4.1.1.4.2 Fault Operation**

<span id="page-10-0"></span>**4.1.2 LIN Interface** 

**4.1.2.1 General requirements**

*Type:* Valid

None

⌈

⌋( RS\_BRF\_01768,RS\_BRF\_01104)

⌋( RS\_BRF\_01768)

⌈

11 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

*Description:* The following sections of the LIN 2.1 specification shall be reused by the

**4.1.2.1.1 [SRS\_Lin\_01577] It shall be compatible to LIN protocol specification**

AUTOSAR CP Release 4.3.1

- Chapter 2.3 Frame Transfer (handling of different types of LIN-PDUs,

- Chapter 2.5 Task Behaviour Model (handling of LIN-PDUs and errors.

The LIN 2.1 specification includes the behavior of previous versions of LIN

If a cluster uses LIN2.0 nodes, the 2.1 LIN Master has to support the LIN

One ECU might contain more than one LIN channel. Thus the LIN Interface

The different mechanisms of hardware access are encapsulated by the LIN

12 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

LIN Interface:

specifications.

2.0 behavior.

*Rationale:* Basic LIN functionality

*Supporting Material:* LIN 2.1 protocol specification

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

⌋( RS\_BRF\_01768)

⌋( RS\_BRF\_01768)

⌈

⌈

LIN 2.1 Protocol Specification:

- Chapter 2.4 Schedules tables

- Chapter 2.6 Network Management - Chapter 2.7 Status Management

**4.1.2.1.2 [SRS\_Lin\_01551] One LIN Interface shall support one or more LIN Drivers.**

*Description:* There shall only be one instance of the LIN Interface in each ECU.

shall support one or more LIN Drivers. *Rationale:* Devices, which use more than one LIN channels, exist on the market.

**4.1.2.1.3 [SRS\_Lin\_01568] The LIN Interface implementation and interface shall be** 

*Description:* The implementation may depend on the amount of available resources of

*Use Case:* If the underlying LIN device driver just handles one controller the

implementation of the LIN interface may be more efficient.

**independent from underlying LIN hardware.**

driver.

*Rationale:* Portability and reusability.

*Dependencies:* [SRS\_Lin\_01552]

⌋( RS\_BRF\_01768,RS\_BRF\_01000)

the underlying hardware.

not the specific bytes of the LIN-PDU)

Not handling specific bytes in the LIN-PDU)

AUTOSAR CP Release 4.3.1

13 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

table", it will be overwritten by a newer request. *Rationale:* In LIN 2.1 the application interfaces directly to the LIN API. In AUTOSAR

*Description:* The schedule table manager will keep schedule table to execute. The

which schedule table to execute

Execute a schedule table once or continuously

Keep a list of schedule table

**4.1.2.2.1 [SRS\_Lin\_01569] The LIN Interface shall support initialization of each LIN** 

*Description:* The LIN Interface shall support initialization of each LIN channel

*Use Case:* If there are more than one LIN channels, than there exist more than one

*Supporting Material:* Comparing with LIN 2.1 specification API's, the LIN Interface init will do

*Description:* The LIN Interface shall support the dynamic selection of at least one static

Compile) is not affected by this requirement.

*Rationale:* Support of different configurations during runtime

**4.1.2.3.1 [SRS\_Lin\_01564] A Schedule Table Manager shall be available**

schedule table manager shall:

and schedule table requests.

configuration set by a parameter passed via the initialization interface.

The selection of the appropriate configuration set itself as well as the way to incorporate the configuration sets into the ECU (Post-Build, Pre-

Be able to receive requests from an upper layer (e.g. LIN NM)

One or more modules from an upper layer will create a sequence of schedule tables and request the schedule table manager to execute specific schedule tables. Priority handling is not handled inside LinStack. The schedule table manager will only coordinate the running schedule table

There exist one memory space for the "continuously execution schedule

both work of l\_ifc\_init and l\_sys\_init

**4.1.2.2.2 [SRS\_Lin\_01570] The LIN Interface shall support dynamic selection of** 

The selection of at least one static configuration set shall be done by a

**4.1.2.2 Initialization**

*Type:* Valid

*Rationale:* --

*Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**4.1.2.3 Normal Operation**

*Type:* Valid

⌈

⌈

⌈

**channel separately**

**configuration sets.**

⌋( RS\_BRF\_01768,RS\_BRF\_01136)

separately.

parameter.

LDF-files.

⌋( RS\_BRF\_01768, RS\_BRF\_01136,RS\_BRF\_01096)

AUTOSAR CP Release 4.3.1

above modules shall be able to independently request a schedule table to be executed. Therefore the schedule table manager is a necessarily

the LIN-PDUs on the LIN bus. It will query the Schedule table manager when active schedule table has reached the point to start transmission or reception of the LIN-PDU (i.e. when a schedule entry is due). The schedule table handler shall notify the upper layer about a successful / erroneous

The LIN 2.1 Spec. defines that the change of a schedule table occur at the

A schedule table change from a "continuously execution schedule table" to a "execution one time schedule table" should occur at the next timeslot. A schedule table change from a "execution one time schedule table" to a "continuously execution schedule table" or other "execution one time schedule table" should occur at the end of the current schedule table.

Only one main function shall exist that executes the schedule table handler

a) "Run"- schedule table (execution continuously, low priority 1 ) b) "Wakeup"- schedule table (execution one time, high priority 10) c) "Node-01-init"- schedule table (execution one time, high priority 9) d) "Node-02-init"- schedule table (execution one time, high priority 8)

e)"Run"- schedule table (execution continuously, low priority 1 ) f) "Node-02-init"- schedule table (execution one time, high priority 8)

extension to the schedule table handler.

Example re-init of a node after a node-reset

**4.1.2.3.2 [SRS\_Lin\_01546] The LIN Interface shall contain a Schedule Table Handler.**

*Description:* The schedule table handler will handle the transmission and reception of

LIN-PDU transfer / reception through callbacks.

end of a timeslot.

*Supporting Material:* LIN 2.1 specification, see LIN API l\_sch\_tick.

on all busses.

**4.1.2.3.3 [SRS\_Lin\_01561] The LIN Interface shall define a main function**

The recommendation:

Sequence b) c) d) a) a) a)...

Sequence ... a) a) f) a) a) ...

*Use Case:* Example system start:

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* -- *Use Case:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* [SRS\_Lin\_01564]

⌋( RS\_BRF\_01768, RS\_BRF\_01592)

*Dependencies:* [SRS\_Lin\_01546]

⌈

⌈

⌋( RS\_BRF\_01768, RS\_BRF\_01592)

14 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

*Use Case:* If an ECU is master on three LIN buses there is only one main function that

executes all the schedule tables on the different busses.

*Description:* The main function is responsible for executing the schedule table handler

AUTOSAR CP Release 4.3.1

15 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

**4.1.2.3.7 [SRS\_Lin\_01515] The LIN Interface shall provide an API to wake-up a LIN** 

*Supporting Material:* --

⌈

⌈

⌈

**scheduling**

*Type:* Valid

*Use Case:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

**up events**

*Type:* Valid

*Dependencies:* --

*Rationale:* Basic functionality

*Supporting Material:* ECU state manager

**channel cluster**

*Dependencies:* [SRS\_Lin\_01561]

⌋( RS\_BRF\_01768, RS\_BRF\_01592)

⌋( RS\_BRF\_01768, RS\_BRF\_01056)

*Rationale:* To uphold normal communication.

transmission.

⌋( RS\_BRF\_01768, RS\_BRF\_01592,RS\_BRF\_01544)

wakeup reason

⌋( RS\_BRF\_01768, RS\_BRF\_01104, RS\_BRF\_01064)

schedule-table rules.

*Rationale:* To enable the Sporadic LIN-PDU behavior in AUTOSAR

**4.1.2.3.4 [SRS\_Lin\_01549] The LIN Interface needs to use a timer service for** 

*Description:* The LIN Interface needs to use a timer service for scheduling. The LIN-

this function must be called with a given period.

*Supporting Material:* This is adequate to the "time base" that is defined in the LIN 2.1

*Description:* The LIN Interface shall provide a transmission request service that allows

*Supporting Material:* See the LIN 2.1 Protocol specification chapter 2.3.3.3 Sporadic Frame.

**4.1.2.3.6 [SRS\_Lin\_01514] The LIN Interface shall inform an upper layer about wake-**

*Description:* The LIN Interface shall inform an upper layer if a wake-up request was

*Use Case:* Wakeup of ECU by LIN. Inform upper layer (ECU State Manager) about the

notified by the underlying LIN Driver.

Configuration Language specification.

**4.1.2.3.5 [SRS\_Lin\_01571] Transmission request service shall be provided**

PDU transmission and reception must be transported at the right time.

The main function is taking care of the schedule handler, so it means that

an upper layer to request the LIN interface for a Sporadic LIN-PDU

The LIN Interface transmits the Sporadic LIN-PDU according to the

AUTOSAR CP Release 4.3.1

16 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

*Use Case:* The normal implementation would be to make the check in the main

function called periodically after the LIN-PDU has been sent.

*Description:* The LIN Interface shall provide an API to wake-up a LIN channel cluster.

*Supporting Material:* LIN 2.1 API specification, chapter 7.2.5.3 l\_ifc\_wake\_up and LIN 2.1 Protocol Specification, chapter 2.6.2 Wake-up

*Description:* The PDU router provides APIs for RX notification and TX confirmation. The

*Use Case:* LIN master node implementation with e.g. gateway to other bus systems.

**4.1.2.3.9 [SRS\_Lin\_01558] The LIN Interface shall check for successful data transfer**

successful transmitted or received on the LIN bus. This check shall be

When the successful communication\*) is detected the appropriate layer

The schedule table handler may also check if the LIN-PDU violates the maximum frame length. It is however not recommended since the overhead is too big and that all nodes in a LIN channel cluster shall conform to the

\*) see LIN 2.1 Spec., Status Management, Chapt.2.7, "Successful\_transfer" shall be set when a frame has been successfully transferred by the node, i.e. a frame has either been received or

*Description:* The LIN Interface shall query the LIN driver if the last message is

done by the schedule table handler.

LIN 2.1 DLL and NMNC test specification.

above shall be notified.

transmitted.

**4.1.2.3.8 [SRS\_Lin\_01502] The LIN Interface shall support an API for RX/TX** 

LIN Interface shall use this API. *Rationale:* This allows a clear interface to the upper layers (PDU router).

up separately.

*Rationale:* Wake-up of LIN by upper layer.

⌋( RS\_BRF\_01768,RS\_BRF\_01064,RS\_BRF\_01544)

The LIN Interface shall support that each LIN channel cluster can be woken

⌈

⌈

⌈

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋( RS\_BRF\_01768, RS\_BRF\_01104)

**notifications.**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01768)

AUTOSAR CP Release 4.3.1

17 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

*Description:* The LIN Driver shall fulfill the general SPAL requirements for Software

*Use Case:* LIN Driver is in the same layer as the SPAL Drivers (e.g.: SPI, ADC).

Modules as specified in AUTOSAR\_SRS\_SPAL\_General.SRS

**4.1.3.1.2 [SRS\_Lin\_01553] The LIN Driver shall fulfill the general SPAL requirements** 

**4.1.2.4 Shutdown Operation**

**mode.**

*Type:* Valid

*Use Case:* -- *Dependencies:* --

**4.1.2.5 Fault Operation**

**4.1.3.1 General requirements** 

*Type:* Valid

*Dependencies:* --

*Type:* Valid

⌋( RS\_BRF\_01768)

<span id="page-16-0"></span>**4.1.3 LIN Driver** 

*Rationale:* Basic functionality

*Supporting Material:* LIN 2.1 specification ⌋( RS\_BRF\_01768, RS\_BRF\_01104)

⌈

none

⌈

⌈

**4.1.2.4.1 [SRS\_Lin\_01523] There shall be an API call to send the LIN bus to sleep-**

on the LIN bus.

independently of each other

**4.1.3.1.1 [SRS\_Lin\_01578] It shall be compatible to LIN Datalinklayer**

is part of the LIN Driver.

Model runs in hardware

*Rationale:* Re-use of requirements valid for all low level Drivers

specifications.

Model.

*Supporting Material:* LIN 2.1 protocol specification

**for Basic Software Modules.**

*Rationale:* Basic LIN functionality

*Description:* The LIN Interface shall provide an API to send the go-to-sleep-command

*Description:* The frame processor has to be emulated by LIN Driver if not already supported by hardware e.g. LIN Controller

*Use Case:* A device driver using an UART will implement the complete Task Behavior

It shall be possible to send the go-to-sleep-command on each LIN bus

The Task Behavior Model (chapter 2.5 in the LIN 2.1 Protocol specification)

The LIN 2.1 specification includes the behavior of previous versions of LIN

If a LIN Hardware (e.g. LIN controller) is used, parts of the Task Behavior

AUTOSAR CP Release 4.3.1

Therefore the general SPAL requirements shall be fulfilled by the LIN

Driver also, if applicable.

**4.1.3.1.3 [SRS\_Lin\_01552] The LIN Driver shall offer a Hardware independent** 

*Description:* The Interface from LIN Interface to LIN Driver shall be independent from

**4.1.3.1.4 [SRS\_Lin\_01503] An API shall exist that enables the LIN driver to directly** 

*Description:* AUTOSAR COM creates the frames to be sent via CAN, LIN and other

*Rationale:* Same behavior for AUTOSAR COM independently if reception/transmission is CAN or LIN based.

**4.1.3.1.5 [SRS\_Lin\_01555] The LIN driver shall have an API which the driver shall use** 

*Description:* The LIN Interface shall be able to poll the LIN Driver for transmit/receive

*Rationale:* According to the Autosar Basic Software Architecture notifications by

busses. The frames are transferred "as a block" to the lower layer. The CAN/LIN layers have therefore a need for an efficient read/write access of

*Supporting Material:* AUTOSAR General Requirements on SPAL [\[3\]](#page-29-3)

underlying hardware.

*Use Case:* Same LIN Interface can be used for different µCs.

**copy up to 8 byte directly from/to the frame buffers.**

whole frame buffers (1 to 8 bytes).

**to poll for transmit / receive notifications.**

notifications.

interrupt are not supported.

*Dependencies:* --

**interface.**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Use Case:* Basic functionality

⌋( RS\_BRF\_01768, RS\_BRF\_01544)

**optimized HW**

⌋( RS\_BRF\_01768)

⌋( RS\_BRF\_01000)

*Rationale:* Portability

⌋( RS\_BRF\_01000)

⌈

⌈

⌈

18 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

**4.1.3.1.6 [SRS\_Lin\_01547] The LIN Driver shall support standard UART and LIN** 

AUTOSAR CP Release 4.3.1

19 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

*Description:* The LIN Driver is responsible to handle the frame according to the

The LIN Driver will process the complete frame by it self.

Using SW UART's is out of the scope.

**4.1.3.2.1 [SRS\_Lin\_01572] The LIN Driver shall support the initialization of each LIN** 

*Description:* The LIN Driver shall support the initialization of each LIN channel

*Rationale:* Hardware specific initialization of the UART, LIN controller. Initiation of

*Use Case:* If there are e.g. 2 LIN channels than there are also 2 different configuration

*Description:* The LIN Driver shall support the dynamic selection of at least one static

Compile) is not affected by this requirement.

*Rationale:* Support of different configurations during runtime

configuration set by a parameter passed via the initialization interface.

The selection of the appropriate configuration set itself as well as the way to incorporate the configuration sets into the ECU (Post-Build, Pre-

variables used in the LIN driver.

**4.1.3.2.2 [SRS\_Lin\_01573] The LIN Driver shall support dynamic selection of** 

It should be possible to support the complete the range of hardware from implementation using an UART to a complex LIN hardware controller.

The selection of at least one static configuration set shall be done by a

⌈

⌈

⌈

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01768)

**4.1.3.2 Initialization**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01152)

**channel separately**

⌋( RS\_BRF\_01056, RS\_BRF\_01136)

**configuration sets.**

hardware.

*Rationale:* Implement a common driver interface.

separately.

parameter.

files.

AUTOSAR CP Release 4.3.1

20 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

Each LIN channel shall be handled independently.

**4.1.3.3 Normal Operation**

**events**

*Type:* Valid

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

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Dependencies:* [SRS\_Lin\_01514]

⌋( RS\_BRF\_01064,RS\_BRF\_01104)

Interface.

request.

controllers.

**4.1.3.4.1 [SRS\_Lin\_01566] Transition to sleep-mode shall be handled**

is idle.

wake-up interrupt capability.

*Rationale:* Inform upper layer about the occurrence of a wake-up event

⌈

⌈

⌈

**4.1.3.3.1 [SRS\_Lin\_01563] The LIN Driver shall provide a notification for wake-up** 

*Description:* The LIN Driver shall notify the LIN Interface in case of a wake-up interrupt.

**4.1.3.3.2 [SRS\_Lin\_01556] One LIN driver shall be able to handle more than one LIN** 

*Description:* One LIN driver shall able to handle more than one LIN channel if the

*Use Case:* If an ECU is a master on two channels and it contains two identical UART

*Description:* After the LIN Driver is requested to be set to the sleep-mode by the appropriate function call it has to do as follows:

monitoring shall be activated.

be read out by LINif afterwards.

The corresponding callback function itself is implemented inside the LIN

This functionality shall only be implemented, if the LIN Hardware unit has a

The wake-up interrupt shall only be enabled when the channel is in sleepmode mode. Otherwise a SynchBreak will be considered as a wake-up

underlying hardware is equipped with more than one identical LIN

- The LIN Driver shall activate sleep-mode as soon as possible after bus

- After successful transmission of the go-to-sleep-command the wakeup

- After wakeup monitoring is active the sleep mode shall be set and can

hardware modules there is only one LIN driver interfacing both UARTs

AUTOSAR CP Release 4.3.1

21 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

needed to configure the driver for a given bus and the supported

*Description:* The bus transceiver driver shall offer configuration parameters that are

⌋( RS\_BRF\_01768,RS\_BRF\_01104)

*Type:* Valid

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

<span id="page-20-0"></span>**4.1.4 LIN Transceiver Driver** 

**4.1.4.1 General Requirements**

⌋( RS\_BRF\_01768)

**4.1.4.2 Configuration**

*Type:* Valid

⌈

⌈

⌈

**4.1.3.4.2 [SRS\_Lin\_01524] The LIN Driver shall be able to put the LIN hardware to a**

**4.1.3.5.1 [SRS\_Lin\_01526] The LIN Driver shall provide a status for error events on** 

*Description:* The LIN driver shall provide an API that returns the errors detected in the

*Supporting Material:* Similar to the l\_read\_status function in the LIN 2.1 API specification.

**4.1.4.2.1 [SRS\_Lin\_01580] The LIN Transceiver Driver shall support separate** 

corresponding LIN hardware to a reduced power operation mode if

This command shall be possible to be activated for each channel

This requirement does not conflict to [SRS\_Lin\_01566]. This requirement [SRS\_Lin\_01524] enables the Power Mode in the LIN hardware the other requirement [SRS\_Lin\_01566] sets the LIN driver in sleep-mode mode.

LIN communication. When the call is made the error-flags shall be reset.

Each LIN channel shall be capable to notify its errors separately to the LIN

*Description:* When going to sleep-mode mode, the LIN Driver shall put the

supported by hardware.

**reduced power operation mode if needed**

independently.

interface

**configuration parameters per bus**

notifications

AUTOSAR CP Release 4.3.1

22 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

Typical parameters are: - Wakeup by bus

*Rationale:* Basic functionality for transceiver configuration.

view

**for more than one channel**

possible.

*Rationale:* Basic functionality for transceiver configuration *Use Case:* Multi bus systems, e.g. LIN-LIN gateways

operation modes

the driver initialization, too

*Rationale:* Set bus transceivers and driver in a pre-defined and known state

ECU.

initialized.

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

- Transceiver control via SPI or port pin

**4.1.4.2.2 [SRS\_Lin\_01581] The LIN transceiver driver shall support the configuration** 

*Description:* The driver shall be able to support multiple LIN busses on the ECU.

therefore an own bus transceiver.

**4.1.4.3.1 [SRS\_Lin\_01583] The LIN Transceiver Driver shall provide an API for** 

*Description:* The bus transceiver driver shall provide an API to initialize the driver

known and supported devices could be selected.

- Call context of the notification functions (ISR, polling) to enable detection of necessary data consistency mechanisms during configuration time Please refer to the corresponding software specification for a more detailed

It must be possible to configure the used transceiver type independently for

Transceiver handling depends strongly on the used device. Therefore each transceiver may need its own implementation within the driver and only

A general solution for the transceiver driver for all use cases might not be

By default each LIN controller is attached to an own bus and needs

internally and set then all attached transceivers in their pre-selected

The driver must be initialized during the power-up/reset sequence of the

Depending on the used drivers to control the transceivers (e.g. DIO, SPI), they must be already available and working when the transceiver driver is

The wakeup reason has to be detected and stored during the execution of

each bus. Only Pre-Compile-Time configuration shall be possible

AUTOSAR CP Release 4.3.1

The bus transceiver driver setup information must provide the necessary configuration data to enable the generation tool to select the appropriate control mechanism (e.g. SPI, I/O ports) and to guarantee the correct allocation of the necessary communication resources and initialization

immediately and shall deliver the result state immediately to the caller.

This will ease up the implementation of wakeup and sleep concepts within

transition to Standby mode. In addition, some power concepts have the need to set the transceiver to Standby only instead of Sleep mode.

Not all transceivers will support such a state. If this is true for a given device, the driver shall confirm the state transition with success

into the sleep mode. The transceiver shall be switched now to a state where the wakeup via bus is supported and the power consumption is as

23 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

*Use Case:* Basic functionality for transceiver control.

sequences.

[\[SRS\\_Lin\\_01588\]](#page-23-0)

**4.1.4.4.1 [SRS\_Lin\_01582] The bus transceiver driver API shall be synchronous.**

*Description:* The bus transceiver driver API shall execute the requested action

*Rationale:* Better usage of transceiver functionality in the complex AUTOSAR BSW

*Use Case:* Atomic transition to other operation mode; easier and better abstraction for

*Dependencies:* ECU state manager, NM. SPAL in case a transceiver is connected via SPI

**4.1.4.4.2 [SRS\_Lin\_01584] The bus transceiver driver shall support an API to send the** 

*Description:* Many transceivers support the transition to the Sleep mode only via the

*Rationale:* Implementation of ECU low power modes with wakeup via bus and internal. *Use Case:* The upper service layers agreed together with other nodes to set the bus

low as possible for the current state of the ECU.

upper layers like the ECU state manager or ComManager. Improved testability compared to asynchronous handling.

the AUTOSAR BSW stack

environment.

**addressed transceiver into its Standby mode.**

*Dependencies:* ⌋( RS\_BRF\_01768, [RS\\_BRF\\_01104\)](#page-22-0)

[\[SRS\\_Lin\\_01585\]](#page-22-0)

*Dependencies:* ⌋( [RS\\_BRF\\_01768\)](#page-23-0)

*Supporting Material:* --

**4.1.4.4 Normal Operation**

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

<span id="page-22-0"></span>⌋( RS\_BRF\_01768, RS\_BRF\_01104)

<span id="page-22-1"></span>⌋( RS\_BRF\_01768)

⌈

⌈

⌋( RS\_BRF\_01768,RS\_BRF\_01136)

AUTOSAR CP Release 4.3.1

24 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

*Description:* The bus transceiver driver shall support an API to read out the reason of

**4.1.4.4.6 [SRS\_Lin\_01588] The LIN Transceiver Driver shall support an API to read out** 

**4.1.4.4.3 [SRS\_Lin\_01585] The bus transceiver driver shall support an API to send the** 

*Rationale:* Implementation of ECU low power modes with wakeup via bus and internal. *Use Case:* The upper service layers agreed together with other nodes to set the bus

**4.1.4.4.4 [SRS\_Lin\_01586] The bus transceiver driver shall support an API to send the** 

**4.1.4.4.5 [SRS\_Lin\_01587] The LIN Transceiver Driver shall support an API to read out** 

*Description:* The bus transceiver driver shall support an API to read out the current

*Use Case:* Check for current operational mode during development and via diagnostic

operation mode of the transceiver of a specified bus within the ECU. The current operation mode of the transceiver will be necessary for upper layers (e.g. diagnostics). The API shall always return the current state seen

by the transceiver driver (this may be a locally stored state, too)

*Description:* All transceivers support this state due to it's the "working state"

switched to Sleep with lowest power consumption.

Not all transceivers will support such a state. If this is true for a given device, the drive shall confirm the state transition with success

into the sleep mode. The transceiver is already in StandBy and shall be

Please note that the state sleep of the transceiver is often similar to the

**addressed transceiver into its Sleep mode.**

*Description:* The transition to sleep mode will be requested with this API.

state "unpowered" of the ECU.

[\[SRS\\_Lin\\_01584\]](#page-22-1)

**addressed transceiver into its Normal mode.**

*Use Case:* All communication must be enable to communicate.

⌈

⌈

⌈

⌈

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

<span id="page-23-0"></span>⌋( RS\_BRF\_01768)

*Dependencies:* ⌋( [RS\\_BRF\\_01768\)](#page-22-1)

⌋( RS\_BRF\_01768,RS\_BRF\_01104)

*Rationale:* Communication!

⌋( RS\_BRF\_01768,RS\_BRF\_01104)

**the current operation mode.**

*Rationale:* State access to transceiver driver

**the the reason of the last wakeup.**

command.

AUTOSAR CP Release 4.3.1

25 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

the last wakeup of a specified bus within the ECU.

- Internally: The wakeup has been caused by software

same time an internal wakeup, the wakeup reason is "bus".).

command. May also be used by the NM or ECU state manager.

standby and/or sleep state, an additional API to disable and enable the

If the notification is disabled, driver shall not perform the notification but store the event internally until the notification is enabled again. The

It shall be possible to clear a pending wakeup event. If no further wakeup

event occurs, no notification shall be performed after enabling the notification again. If a further wakeup event occurs it shall be notified

requested the wakeup: bus or internally". - Bus: The bus has caused the wakeup.

Normal and no wakeup has been occurred.

*Rationale:* Detection of wakeup reason during development and via diagnostic

**4.1.4.4.7 [SRS\_Lin\_01589] The bus transceiver driver shall support an API to enable and disable the wakeup notification for each bus separately.**

*Description:* To enable upper layers to command the bus transceiver safe into its

notification shall then be processed immediately.

wakeup notification is necessary.

been occurred.

"sleep" again

*Rationale:* Safe wakeup and sleep handling.

*Use Case:* All busses with a wakeup by bus are affected.

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-24-1"></span>**4.2.1 LIN General**

<span id="page-24-2"></span>**4.2.2 LIN Interface** 

None

⌋( RS\_BRF\_01768,RS\_BRF\_01104)

<span id="page-24-0"></span>**4.2 Non-functional requirements**

⌈

⌋( RS\_BRF\_01768,RS\_BRF\_01104)

caused the wakeup.

The transceiver driver shall be able to store the local view "who has

- Sleep: The transceiver is in operation mode sleep and no wakeup has

- Wake pin: An edge on the wake pin of the transceiver (if present) has

When a wakeup has occurred, the API shall always return the first detected wakeup reason (e.g. if a wakeup by bus occurs and than nearly at the

After leaving the operation mode Normal, the wakeup reason shall be set to

The wakeup reason should be "sleep" when the operation mode is not

AUTOSAR CP Release 4.3.1

26 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

**4.2.4.2.2 [SRS\_Lin\_01545] The LIN Transport Layer services shall not be operational** 

**4.2.4.1.1 [SRS\_Lin\_01579] The AUTOSAR LIN Transport Layer shall be based on the** 

*Description:* If no requirement is explicitly added or excluded, the implementation of the

*Rationale:* Reuse of existing standards for AUTOSAR BSW. The LIN 2.1 TP

*Use Case:* The typical use-case is where a Diagnostic message is handoff from CAN to LIN through the CAN/LIN master gateway ECU.

The implementation of the LIN TP is a precompiled option.

(chapter 3.2 in the LIN 2.1 specification).

previous versions of LIN specifications.

Diagnostic Services for CAN.

**4.2.4.2.1 [SRS\_Lin\_01540] The LIN Transport Layer shall provide an API for** 

*Description:* The LIN Transport Layer shall support an API for initialization.

session it shall be immediately stopped.

AUTOSAR LIN Transport Layer shall follow the LIN 2.1 specification

LIN TP is not scalable. The LIN 2.1 specification covers the behavior of

specification is based on the ISO 15765-2:2003 specifications, the

This service shall initialize all global variables of the module and set all transport protocol connections in a default state. If there is an ongoing TP

**Diagnostic Transport Layer for LIN 2.1.**

None

None

⌈

⌈

⌈

<span id="page-25-0"></span>**4.2.3 Driver** 

<span id="page-25-1"></span>**4.2.4 LIN Transport Layer** 

*Type:* Valid

*Dependencies:* --

⌋( RS\_BRF\_01768)

**4.2.4.2 Initialization**

**initialization.**

*Type:* Valid

*Rationale:* -- *Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01768,RS\_BRF\_01136)

**before initializing the module.**

*Supporting Material:* ISO 15765-2:2003

**4.2.4.1 General requirements**

AUTOSAR CP Release 4.3.1

27 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

*Description:* Before using the transmission capabilities of the LIN Transport Layer, It

*Rationale:* To avoid usage of the module without a complete initialization this could cause the transmission of corrupted frames.

**4.2.4.3.1 [SRS\_Lin\_01534] The AUTOSAR LIN Transport Layer shall support half-**

*Description:* The LIN TP shall support the transmission/reception of one physical

*Rationale:* To enable diagnostic communication with simple TP implementations. *Use Case:* A tester-tool connected to an ECU on the CAN bus sends a physical

with the response to the diagnostic request.

**4.2.4.3.2 [SRS\_Lin\_01592] The AUTOSAR LIN Transport Layer shall support the** 

*Description:* The LIN TP shall support the transmission of a functional request at any

*Use Case:* A tester-tool connected to an ECU on the CAN bus sends a functional

**4.2.4.3.3 [SRS\_Lin\_01574] It shall be possible to have one instance of the TP for each** 

*Rationale:* Since the only frames that can be used for TP on LIN are the MRF and

*Description:* It shall be possible to have one instance of the TP for each channel.

each LIN channel.

**transmission of functional requests at any time.**

time. *Rationale:* Implementation of the LIN standard.

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**4.2.4.3 Normal Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**channel**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01768)

⌋( RS\_BRF\_01768)

⌈

⌈

⌈

⌋( RS\_BRF\_01768,RS\_BRF\_01096)

**duplex physical connections.**

has been finished.

shall be initialized. If it is not the case, the services have to return an error.

request/response at a time. The next transmission, e.g. for a response or a request to another slave, is scheduled only after the previous transmission

diagnostic request through a CAN/LIN-master ECU to a LIN slave ECU. When the request is finished the LIN slave ECU transmits a TP message

diagnostic request through a CAN/LIN-master ECU to a LIN slave ECU.

SRF it is not possible to have more than one instance of a TP message on

AUTOSAR CP Release 4.3.1

28 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

*Description:* In case of reception of unexpected N\_PDU it shall respect the behavior

defined in chapter "unexpected arrival of network protocol data unit" of the

**4.2.4.3.4 [SRS\_Lin\_01539] The Transport connection properties shall be statically** 

properties of each N-SDU:

*Description:* The LIN Transport connection configuration shall statically assign

- Its unique handle (N\_SDU\_Handle) - Minimum length of the N\_SDU

*Rationale:* At runtime the LIN Transport module shall have all the needed information

*Use Case:* This information can be used at generation time to check the network LIN cluster configuration with a TP point of view.

**4.2.4.3.5 [SRS\_Lin\_01591] The LINif shall take care of the behavior of the masternode** 

*Description:* A transmission handler shall be implemented by the master node according

- Interleaved functional during Tx - Interleaved functional during Rx

*Rationale:* The LIN Transport layer module shall have the specified needed information to manage a transport connection. *Use Case:* This information can be used at generation time to check the network

- Addressing mode: standard

to manage a transport connection.

*Supporting Material:* Similar to [SRS\_Can\_01074] for CAN TP

modes:

*Supporting Material:* LIN 2.1 Specification , Chap 5.4

**4.2.4.4.1 [SRS\_Lin\_01544] Errors shall be handled**

- Idle state

- Tx functional active - Tx physical active - Rx physical active

configuration with a TP point of view.

- Associated N\_PDU handle (N\_PDU\_Handle) - Physical (1 to 1 communication) addressing

- Direction type: full-duplex or half-duplex communication

to the chapter 5.4.4.1 in the LIN specification. This describes the following

⌋( RS\_BRF\_01768)

⌈

⌈

⌈

**configured.**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

**4.2.4.4 Fault Operation**

*Type:* Valid

⌋( RS\_BRF\_01768)

**transmission handler.**

⌋( RS\_BRF\_01768)

AUTOSAR CP Release 4.3.1

ISO-15765-2 specification. For others errors, just aborts the segmentation

to handle error situations occurred during transportation of a TP message.

*Rationale:* This is an extension to the LIN specification since it does not describe how

*Supporting Material:* Section "unexpected arrival of network protocol data unit" in the ISO-

session.

15765-2 specification.

*Dependencies:* --

⌋( RS\_BRF\_01768)

29 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

30 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

<span id="page-29-0"></span>**4.3 References**

<span id="page-29-1"></span>**4.3.1 Deliverables of AUTOSAR** 

[1] Layered Software Architecture

<span id="page-29-3"></span>[3] General Requirements on SPAL

[4] Software Standardization Template

<span id="page-29-2"></span>**4.3.2 Related standards and norms**

[www.lin-subbus.org](http://www.lin-subbus.org/)

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_TPS\_StandardizationTemplate.pdf

**[STD\_LIN\_SPEC]** LIN Specification Rev. 2.1

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] General Requirements on Basic Software Modules

AUTOSAR CP Release 4.3.1

SRS\_Lin\_01552, SRS\_Lin\_01553, SRS\_Lin\_01568

SRS\_Lin\_01502, SRS\_Lin\_01514, SRS\_Lin\_01563

SRS\_Lin\_01514, SRS\_Lin\_01515, SRS\_Lin\_01523, SRS\_Lin\_01524, SRS\_Lin\_01560, SRS\_Lin\_01563, SRS\_Lin\_01566, SRS\_Lin\_01584, SRS\_Lin\_01585, SRS\_Lin\_01586, SRS\_Lin\_01588, SRS\_Lin\_01589

SRS\_Lin\_01540, SRS\_Lin\_01569, SRS\_Lin\_01570,

SRS\_Lin\_01502, SRS\_Lin\_01555, SRS\_Lin\_01571

SRS\_Lin\_01546, SRS\_Lin\_01549, SRS\_Lin\_01564,

SRS\_Lin\_01502, SRS\_Lin\_01503, SRS\_Lin\_01504, SRS\_Lin\_01514, SRS\_Lin\_01515, SRS\_Lin\_01522, SRS\_Lin\_01523, SRS\_Lin\_01524, SRS\_Lin\_01526, SRS\_Lin\_01534, SRS\_Lin\_01539, SRS\_Lin\_01540, SRS\_Lin\_01544, SRS\_Lin\_01545, SRS\_Lin\_01546, SRS\_Lin\_01547, SRS\_Lin\_01549, SRS\_Lin\_01551, SRS\_Lin\_01555, SRS\_Lin\_01556, SRS\_Lin\_01558, SRS\_Lin\_01560, SRS\_Lin\_01561, SRS\_Lin\_01564, SRS\_Lin\_01566, SRS\_Lin\_01568, SRS\_Lin\_01569, SRS\_Lin\_01570, SRS\_Lin\_01571, SRS\_Lin\_01574, SRS\_Lin\_01576, SRS\_Lin\_01577, SRS\_Lin\_01578, SRS\_Lin\_01579, SRS\_Lin\_01580, SRS\_Lin\_01581, SRS\_Lin\_01582, SRS\_Lin\_01583, SRS\_Lin\_01584, SRS\_Lin\_01585, SRS\_Lin\_01586, SRS\_Lin\_01587, SRS\_Lin\_01588, SRS\_Lin\_01589, SRS\_Lin\_01590,

SRS\_Lin\_01561, SRS\_Lin\_01572

SRS\_Lin\_01545, SRS\_Lin\_01569

SRS\_Lin\_01572, SRS\_Lin\_01583

SRS\_Lin\_01573

SRS\_Lin\_01571

31 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -

SRS\_Lin\_01591, SRS\_Lin\_01592

<span id="page-30-0"></span>**5 Requirements Tracing**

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

and a hardware dependent layer

**Requirement Description Satisfied by**

AUTOSAR CP Release 4.3.1

32 of 32 Document ID 042: AUTOSAR\_SRS\_LIN - AUTOSAR confidential -