• Added Time Validation use case • Changed Document Status from

Document ID 906: AUTOSAR\_RS\_TimeSync

Final to published

• No content changes

• Initial release

**Document Title** Requirements on Time

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

1 of 32

**Document Identification No** 906

Synchronization

**Document Change History**

— AUTOSAR CONFIDENTIAL —

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 906: AUTOSAR\_RS\_TimeSync

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 32

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-3-1) 4

[3 Acronyms and abbreviations](#page-3-2) 4

[4 Requirements Specification](#page-4-0) 5

[5 Requirements Tracing](#page-30-1) 31

[6 References](#page-31-0) 32

— AUTOSAR CONFIDENTIAL —

Document ID 906: AUTOSAR\_RS\_TimeSync

[4.1 Functional Overview](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [4.2 Functional Requirements](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [4.2.1 Common Requirements](#page-4-3) . . . . . . . . . . . . . . . . . . . . . 5 [4.2.2 Time Synchronization over Ethernet](#page-18-0) . . . . . . . . . . . . . . 19 [4.2.3 Time Synchronization over CAN](#page-23-0) . . . . . . . . . . . . . . . . 24 [4.2.4 Time Synchronization over FlexRay](#page-27-0) . . . . . . . . . . . . . . 28 [4.3 Non-Functional Requirements \(Qualities\)](#page-30-0) . . . . . . . . . . . . . . . . . 31

**Table of Contents**

3 of 32

The purpose of this document is to define the functional and non-functional require-

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-31-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-31-1), chapter Support

The glossary below includes acronyms and abbreviations relevant to <Document

Debounce Time Minimum gap between two Tx messages with the same PDU.

EthTSyn Time Synchronization Provider module for Ethernet

Pdelay Propagation / path delay as given in IEEE 802.1AS

Pdelay\_Req Propagation / path delay request message Pdelay\_Resp Propagation / path delay response message Pdelay\_Resp\_Follow\_Up Propagation / path delay Follow-Up message

Sync Time synchronization message (Sync)

TLV Type, Length, Value field (acc. to IEEE 802.1AS)

— AUTOSAR CONFIDENTIAL —

Document ID 906: AUTOSAR\_RS\_TimeSync

<span id="page-3-0"></span>**1 Scope of Document**

ments of the Time Synchronization Protocol.

<span id="page-3-1"></span>**2 Conventions to be used**

<span id="page-3-2"></span>**3 Acronyms and abbreviations**

(G)TD (Global) Time Domain (G)TM (Global)Time Master

AVB Audio Video Bridging

CID Company ID (IEEE)

GM(C) Grand Master (Clock) OFS Offset synchronization

PDU Protocol Data Unit PTP Precision Time Protocol StbM (Global) Time Domain Timesync Time Synchronization

TG Time Gateway

4 of 32

ETH Ethernet

BMCA Best Master Clock Algorithm

CRC Cyclic Redundancy Checksum

Follow\_Up Time transport message (Follow-Up)

**Abbreviation / Acronym: Description:**

Name> that are not included in the AUTOSAR Glossary [\[2\]](#page-31-2).

<Bus>TSyn A bus specific Time Synchronization module

Traceability.

for Traceability.

The specification status is set to "draft" in release 1.5.0.

**Abbreviation / Acronym: Description:** TS Time Slave TSD Time Sub-domain

VLAN Virtual Local Area Network TSP Time Synchronization Provider

maintained by the Time Synchronization Implementation

also includes the Time Synchronization Provider (TSP) part.

enabled / disabled.

<span id="page-4-2"></span>**4.2 Functional Requirements**

<span id="page-4-3"></span>**4.2.1 Common Requirements**

*Type:* valid

*Description:*

5 of 32

The Time Synchronization Implementation provides means like network time protocols or time agreement protocols to synchronize its local Time Bases to Time Bases on

Modules and applications can consume the time information provided and managed by the Time Synchronization Implemention by reading the time information. Modules and applications, when required to provide time information, can update the Time Base

This specification contains time synchronization requirements for classic and adaptive platform. The classic platform splits the implementation of Time Synchronization into 3 bus protocol specific Time Synchronization Provider (TSP) modules (SWS Time Synchronization over Ethernet, over CAN and over FlexRay) and one module, which manages the Time Bases (SWS Synchronized Time-Base Manager). The adaptive platform defines only one module for Time Synchronization (SWS TimeSync), which

<span id="page-4-4"></span>**[RS\_TS\_00002] The Implementation of Time Synchronization, independently of**

*Rationale:* Time Base is managed by only one instance within the Global Time cluster. 5

— AUTOSAR CONFIDENTIAL —

The Implementation of Time Synchronization shall always maintain the Time Base, by using different HW clock references (i.e. OS counter, GPT, Ethernet HW clock, etc.). The configuration depends on the capabilities of the HW and whether specific Role of the Implementation of Time Synchronization is

Document ID 906: AUTOSAR\_RS\_TimeSync

**the Role it is acting as, shall always maintain its own Time Base** d

<span id="page-4-0"></span>**4 Requirements Specification**

<span id="page-4-1"></span>**4.1 Functional Overview**

other nodes.

4

<span id="page-5-1"></span>**[RS\_TS\_00003] The Implementation of Time Synchronization shall initialize the**

*Description:* The Implementation of Time Synchronization shall initialize the Local Time

**[RS\_TS\_00004] The Implementation of Time Synchronization shall initialize the**

**[RS\_TS\_00005] The Implementation of Time Synchronization shall allow cus-**

— AUTOSAR CONFIDENTIAL —

Document ID 906: AUTOSAR\_RS\_TimeSync

The Implementation of Time Synchronization shall allow configuration of the initialization value of the Global Time Base. The initialization value can be

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00340\)](#page-31-3)*

*Type:* valid

*Dependencies:* – *Use Case:* –

<span id="page-5-2"></span>c*[\(RS\\_Main\\_00340\)](#page-31-3)*

*Type:* valid

*Dependencies:* – *Use Case:* –

<span id="page-5-0"></span>c*[\(RS\\_Main\\_00340\)](#page-31-3)*

*AppliesTo:* CP, AP

*Description:*

*Supporting Material:*

6 of 32

*AppliesTo:* CP, AP

*Supporting Material:*

*AppliesTo:* CP, AP

–

**Local Time Base with zero at startup** d

–

either:

–

Base with zero at startup.

**Global Time Base with a configurable startup value.** d

- a value from static configuration - a value from non-volatile memory

**tomers to have access to the Synchronized Time Base** d

*Rationale:* Start up with a dedicated Time Base value. Resume of time freeze.

*Rationale:* Start up with a known default value.

*Supporting Material:*

The Implementation of Time Synchronization shall allow active customers to have access to the Synchronized Time Base. The Implementation of Time Synchronization shall provide an interface for customers to access the Synchronized Time Base, i.e., to read the current time and the status of the Time Base (i.e. quality characteristics of the Time Base or Clock, like whether or not it is already externally Synchronized, if it presents leap jumps into the Future/Past, rate deviation, etc.). The customers shall always access a Synchronize Time Base via the Implementation of Time Synchronization.

An Adaptive Application wants to know the current definition of time in order to perform a task in a synchronically way to other tasks of other ECUs or

*Rationale:* The Implementation of Time Synchronization offers the possibility to the customers to access the definition of time if required.

<span id="page-6-0"></span>**[RS\_TS\_00006] The Implementation of Time Synchronization shall provide time**

The Implementation of Time Synchronization shall allow the "Time

managed by the Implementation of Time Synchronization module.

Synchronization Provider" modules to have access to the time information

The Implementation of Time Synchronization does not provide its own time agreement protocol / network time protocol. The Implementation of Time Synchronization leaves this to the TSP modules. However, for the time agreement protocol / network time protocol the TSP modules depend on time

information managed by the Implementation of Time Synchronization.

<span id="page-6-1"></span>**[RS\_TS\_00007] The Implementation of Time Synchronization shall synchronize**

— AUTOSAR CONFIDENTIAL —

Document ID 906: AUTOSAR\_RS\_TimeSync

**the Time Base of a Time Slave, on reception of a Time Master value** d

Software Components.

Separation of concerns:

–

c*[\(RS\\_Main\\_00060,](#page-30-2) [RS\\_Main\\_00340\)](#page-31-3)*

–

c*[\(RS\\_Main\\_00400,](#page-31-4) [RS\\_Main\\_00340\)](#page-31-3)*

**information to TSP modules** d

*Type:* valid

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

*Type:* valid

*Description:*

*Rationale:*

*Use Case: Supporting Material:*

7 of 32

*Dependencies:* –

*AppliesTo:* CP, AP

If configured as Time Slave for a Time Base, the Implementation of Time Synchronization shall synchronize its Local Time Base against the Global Time provided by the TSP module each time a valid Time Base value from the latter is received. A valid Global Time Base value replaces the value of the Local

<span id="page-7-0"></span>**[RS\_TS\_00008] The Implementation of Time Synchronization shall continuously**

Time Slave), the module is still able to provide a time value.

<span id="page-7-1"></span>**[RS\_TS\_00009] The Implementation of Time Synchronization shall maintain the**

— AUTOSAR CONFIDENTIAL —

Document ID 906: AUTOSAR\_RS\_TimeSync

The Implementation of Time Synchronization shall maintain its Time Bases

- Time Base is managed by only one instance within the Global Time cluster. - Availability of time information. Even if synchronization fails on the bus (for a

As an example, reference clocks to which the Implementation of Time

**maintain its Time Bases based on a Time Base reference clock** d

Synchronization could access, could be:

based on a local reference clock.

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00340\)](#page-31-3)*

*Type:* valid

*Description:*

*Rationale:*

*Use Case: Supporting Material:*

8 of 32

*Dependencies:* –

c*[\(RS\\_Main\\_00340\)](#page-31-3)*

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

Time Base.

-OS counter

-Ethernet HW clock

-GPT

–

**synchronization status of a Time Base** d

–

*Rationale:* Rapid time synchronization and correction

*Description:*

*Use Case: Supporting Material:*

The Implementation of Time Synchronization shall maintain the synchronization status of a Time Base autonomously. Synchronization status refer to the information regarding leap jumps into the Future/Past, whether or not has the time base been synchronized against an external source, daylight settings, etc.

**[RS\_TS\_00010] The Implementation of Time Synchronization shall allow cus-**

*Description:* If configured as Time Master, the Implementation of Time Synchronization shall

**[RS\_TS\_00011] The Implementation of Time Synchronization shall allow cus-**

— AUTOSAR CONFIDENTIAL —

If configured as Time Master, the Implementation of Time Synchronization shall

Document ID 906: AUTOSAR\_RS\_TimeSync

allow the customer to trigger time transmission by the TSP modules immediately. That is, the TSP modules shall not wait for the next cyclic

**tomers on master side to trigger time transmission by the TSP module** d

transmission, but force immediate transmission.

allow the customer to set the Global Time Base.

*Type:* valid

*Dependencies:* –

<span id="page-8-0"></span>c*[\(RS\\_Main\\_00340\)](#page-31-3)*

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

*Description:*

*Use Case: Supporting Material:*

9 of 32

*Use Case: Supporting Material:*

*AppliesTo:* CP, AP

*Rationale:* Allows Time Base qualification.

**tomer on master side to set the Global Time** d

*Rationale:* Allows Global Time Base adjustment

<span id="page-8-1"></span>c*[\(RS\\_Main\\_00400,](#page-31-4) [RS\\_Main\\_00060,](#page-30-2) [RS\\_Main\\_00340\)](#page-31-3)*

*Rationale:* Allows faster re-synchronization.

<span id="page-8-2"></span>c*[\(RS\\_Main\\_00400,](#page-31-4) [RS\\_Main\\_00060,](#page-30-2) [RS\\_Main\\_00340\)](#page-31-3)*

–

–

–

*Description:*

*Use Case: Supporting Material:*

**[RS\_TS\_00012] The Implementation of Time Synchronization shall allow cus-**

*Description:* The Implementation of Time Synchronization shall allow TSP modules to read

<span id="page-9-0"></span>**[RS\_TS\_00013] The Implementation of Time Synchronization shall allow the customers and TSP modules to set the offset value of an Offset Master Time Base**

*Description:* If configured as Time Master, the Implementation of Time Synchronization shall

<span id="page-9-1"></span>**[RS\_TS\_00014] The Implementation of Time Synchronization shall allow cus-**

5

— AUTOSAR CONFIDENTIAL —

Document ID 906: AUTOSAR\_RS\_TimeSync

*Rationale:* Allows usage of Offset Time Base as Time Master.

c*[\(RS\\_Main\\_00400,](#page-31-4) [RS\\_Main\\_00060,](#page-30-2) [RS\\_Main\\_00340\)](#page-31-3)*

*Rationale:* Allows usage of User Data as Time Slave.

**tomers to read User Data propagated via the TSP modules.** d

source or regarding the progress of time.

allow customers and/or TSP modules to set the offset value of a Time Base.

The Implementation of Time Synchronization shall allow customers to read User Data propagated via the TSP modules. User Data can be used to characterize the Time Base, e.g., regarding the quality of the underlying clock

**tomers and TSP modules to read the offset value of an Offset Time Base** d

the offset value of an Offset Time Base.

*Rationale:* Allows usage of Offset Time Base.

–

c*[\(RS\\_Main\\_00400,](#page-31-4) [RS\\_Main\\_00340\)](#page-31-3)*

–

–

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

*Type:* valid

*Dependencies:* –

*Description:*

*Use Case: Supporting Material:*

10 of 32

*Use Case: Supporting Material:*

*Use Case: Supporting Material:*

d

4

<span id="page-10-0"></span>**[RS\_TS\_00015] The Implementation of Time Synchronization shall allow cus-**

underlying clock source or regarding the progress of time.

<span id="page-10-1"></span>**[RS\_TS\_00016] The Implementation of Time Synchronization shall notify cus-**

*Description:* The Implementation of Time Synchronization shall notify customers (Event

*Rationale:* Immediate information about status change to avoid unnecessary polling.

*Use Case:* Status update to application, on (re-)synchronization by TSP modules.

Notification Customers) about Time Base related status events.

**[RS\_TS\_00017] The Implementation of Time Synchronization shall notify cus-**

— AUTOSAR CONFIDENTIAL —

Document ID 906: AUTOSAR\_RS\_TimeSync

If configured as Time Master the Implementation of Time Synchronization shall allow customers to set User Data propagated via the TSP modules. User Data can be used to characterize the Time Base, e.g., regarding the quality of the

*AppliesTo:* CP, AP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

**tomers about status events** d

–

**tomers about elapsed pre-defined time span.** d

*Type:* valid

*Dependencies:* –

<span id="page-10-2"></span>c*[\(RS\\_Main\\_00340\)](#page-31-3)*

*AppliesTo:* CP, AP

*Supporting Material:*

11 of 32

–

*Description:*

*Use Case: Supporting Material:*

c*[\(RS\\_Main\\_00400,](#page-31-4) [RS\\_Main\\_00060,](#page-30-2) [RS\\_Main\\_00340\)](#page-31-3)*

*Rationale:* Allows usage of User Data as Time Master.

c*[\(RS\\_Main\\_00400,](#page-31-4) [RS\\_Main\\_00060,](#page-30-2) [RS\\_Main\\_00340\)](#page-31-3)*

**tomers to set User Data propagated via the TSP modules.** d

The Implementation of Time Synchronization shall notify customers, when a time span (relative to a given Time Base and previously defined/set by the

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

<span id="page-11-0"></span>c*[\(RS\\_Main\\_00340\)](#page-31-3)*

*Type:* valid

*Dependencies:* –

<span id="page-11-1"></span>c*[\(RS\\_Main\\_00340\)](#page-31-3)*

*AppliesTo:* CP, AP

**damping offset correction** d

*Type:* valid

*Dependencies:* –

–

customer) has elapsed.

on or off at a specific time).

unnecessary polling.

*Rationale:* Immediate information, when a given time span has elapsed to avoid

*Use Case:* Synchronization of actions over the whole network (i.e., Turning different lights

**[RS\_TS\_00018] The Implementation of Time Synchronization shall support rate**

*Description:* The Implementation of Time Synchronization shall support rate measurement

**[RS\_TS\_00019] The Implementation of Time Synchronization shall support**

5

— AUTOSAR CONFIDENTIAL —

*Description:* The Implementation of Time Synchronization shall support smooth offset correction by applying additional rate correction.

The precision of Time Bases is improved if the rate deviation (due to clock deviations) between Time Slaves and the Global Time Masters is measured

Leaps within the Local Time Base are avoided after resynchronization if the offset between the current value of the Local Time Base and the received value of the Global Time Base is removed smoothly by adding an additional rate correction term instead of applying a hard leap to the Local Time Base.

Document ID 906: AUTOSAR\_RS\_TimeSync

and rate correction for Time Bases.

and corrected.

–

*Description:*

*Supporting Material:*

**correction** d

*Rationale:*

*Use Case: Supporting Material:*

*Rationale:*

*Use Case:*

12 of 32

4

**[RS\_TS\_00021] The Implementation of Time Synchronization shall provide inter-**

*Description:* The Implementation of Time Synchronization shall provide interfaces to query

<span id="page-12-1"></span>**[RS\_TS\_00022] The Implementation of Time Synchronization shall support cus-**

<span id="page-12-2"></span>**[RS\_TS\_00023] The Implementation of Time Synchronization shall offer inter-**

— AUTOSAR CONFIDENTIAL —

Document ID 906: AUTOSAR\_RS\_TimeSync

It is desired, to have a provision of multiple clocks based on the same tick source, but with different epochs in order to maintain limited quantity of sources

*Description:* Implementation of Time Synchronization shall support custom clocks.

To avoid that other components are affected by unsynchronized time

information, the synchronicity of the clocks is available and identifiable by the

*Supporting Material:*

*Rationale:*

*Use Case: Supporting Material:*

**tom clocks** d

*Rationale:*

*Use Case: Supporting Material:*

13 of 32

–

**faces to query the synchronization status** d

customer.

–

c*[\(RS\\_Main\\_00060,](#page-30-2) [RS\\_Main\\_00340\)](#page-31-3)*

–

c*[\(RS\\_Main\\_00340,](#page-31-3) [RS\\_Main\\_00340\)](#page-31-3)*

**faces able to handle std::chrono data types.** d

the synchronization status.

of electrical impulses.

*AppliesTo:* CP, AP

<span id="page-12-0"></span>c*[\(RS\\_Main\\_00340\)](#page-31-3)*

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

*Type:* valid

*Dependencies:* –

*AppliesTo:* AP

The Implementation of Time Synchronization shall not only offer interfaces which are able to both accept and return std::chrono data types, but shall also

implementation trying to compare, add or subtract time\_point values between different Roles (i.e. Time Master, Time Slaves, etc.), type safety of clocks are needed so these and other arithmetic operations are possible only between

As an Adaptive Application developer, it is wished to have type safe way of handling different values of time in order to perform arithmetic operations on

If configured as Time Master, the Implementation of Time Synchronization shall

support storage of the last Global Time value to non-volatile memory at

<span id="page-13-0"></span>**[RS\_TS\_00024] The Implementation of Time Synchronization shall support stor-**

<span id="page-13-1"></span>**[RS\_TS\_00025] The Implementation of Time Synchronization shall provide fault**

mechanisms. It must detect the following state changes: - Loss/Re-Establishment of Synchronized Time Bases

5

— AUTOSAR CONFIDENTIAL —

- Errors during customer / provider call

The Implementation of Time Synchronization shall provide fault detection

Document ID 906: AUTOSAR\_RS\_TimeSync

**age of the Time Base value at shutdown if configured as Time Master** d

*Rationale:* Startup with a dedicated Time Base value. Support of time freeze.

To avoid the possibility, either by mistake or intentionally, of having an

internally work with these data types.

time\_points of the same clock.

*Type:* valid

*Dependencies:* –

*AppliesTo:* AP

c*[\(RS\\_Main\\_00513\)](#page-31-5)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00340\)](#page-31-3)*

*AppliesTo:* CP, AP

**detection mechanisms** d

*Type:* valid

*Description:*

14 of 32

*Description:*

*Use Case: Supporting Material:*

them.

shutdown.

–

–

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

4

<span id="page-14-0"></span>**[RS\_TS\_00026] The Implementation of Time Synchronization shall provide to the**

**[RS\_TS\_20001] The configuration of the Time Synchronization implementation**

5

— AUTOSAR CONFIDENTIAL —

Document ID 906: AUTOSAR\_RS\_TimeSync

The configuration of Time Synchronization Implementation shall allow the interaction with different types of customers. The Synchronized Time-Base Manager is a service that should provide a time base (if requested) in such a way : a) it triggers interfaced SW-C and BSW (this functionality is currently limited to OS Schedule Tables) b) it provides the time base on demand when the customer asks for it c) it notifies customers on time base related events The customer shall have the possibility to choose the desired interaction with the

*Description:* The Implementation of Time Synchronization shall provide a different and specific API for each type of Time Base Resource.

**customers a specific API per type of Time Base Resource** d

**shall allow the interaction with different types of customers** d

Synchronized Time-Base Manager. *Rationale:* Allows usage of Offset Time Base as Time Master.

subsystem must trigger appropriate counteractions.

Part of the vehicle dynamic subsystem must guarantee a concurrent execution of their distributed functionality. If a synchronization loss is detected, the

The customer will be provided with a specific API which sets the boundaries of the possible interaction with the Time Base according to its type of Time Base Resource. In this way, the customer cannot try to interact with the Time Base as if it were i.e. a Master Time Base, when it is actually a Slave Time Base.

*Rationale:*

*Use Case: Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00340\)](#page-31-3)*

*Type:* valid

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00340\)](#page-31-3)*

*Type:* valid

*Description:*

15 of 32

*Dependencies:* –

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

–

–

4

**[RS\_TS\_00029] The configuration of the Time Synchronization implementation**

Per supported Time Base the configuration of the Time Synchronization Implementation shall allow to enable / disable the functionality of a (vehicle

wide) Time Master with respect to Global Time Synchronization.

**[RS\_TS\_00030] The configuration of the Time Synchronization implementation**

**[RS\_TS\_00031] The configuration of the Time Synchronization implementation**

— AUTOSAR CONFIDENTIAL —

Document ID 906: AUTOSAR\_RS\_TimeSync

Per supported Time Base the configuration of the Time Synchronization Implementation shall allow to enable / disable the functionality of a Time Slave

**shall allow the implementation to behave as a Time Slave** d

with respect to Global Time Synchronization. *Rationale:* Support of specific communication port role in a given Time Domain.

**shall allow the implementation to behave as a Time Gateway** d

**shall allow the implementation to behave as a (vehicle wide) Time Master** d

*Rationale:* Support of specific communication port role in a given Time Domain.

*Use Case: Supporting Material:*

c*()*

*AppliesTo:* CP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

*Description:*

*Use Case: Supporting Material:*

c*()*

16 of 32

*Description:*

*Use Case: Supporting Material:*

c*()*

–

–

–

If configured as Time Gateway, the TBM shall route Time Base information from one vehicle network to another one. That means, the a Time Sync Module on one vehicle network is configured as slave and another Time Sync Module on the other network is configured as master. The Time Base Manager shall

forward the Time Base information from the slave to the master.

**[RS\_TS\_00032] The Implementation of Time Synchronization shall trigger regis-**

**[RS\_TS\_00033] The Implementation of Time Synchronization shall use a time**

5

— AUTOSAR CONFIDENTIAL —

The Implementation of Time Synchronization shall use independently of the Timesync modules the same time format, which is compatible to IEEE 802.1AS

**Note:** The actual resolution of the time value for a Time Base depends on the Timesync module capabilities. The Implementation of Time Synchronization

**Note:** Some Timesync modules transmit time formats with 4 instead of 6 bytes

Document ID 906: AUTOSAR\_RS\_TimeSync

the configured Time Bases.

and allows for a resolution of 1ns.

adjusts the time value as needed.

for the seconds part of the time.

*Rationale:* Allows Global Time Base adjustment

–

**format with a resolution of 1 ns** d

If OS is configured as triggered customer, the Synchronized Time-Base Manager shall periodically synchronize the corresponding schedule table(s) to

*Rationale:* Support of specific communication port role in a given Time Domain.

*Type:* valid

*Dependencies:* –

**tered customers** d

*Description:*

*Use Case: Supporting Material:*

c*()*

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP

*Type:* valid

*Description:*

17 of 32

*AppliesTo:* CP, AP

–

*Description:*

*Use Case: Supporting Material:*

c*()*

4 *Rationale:* Time Base harmonization between all buses regarding design of Global / Local

**[RS\_TS\_00034] The Implementation of Time Synchronization shall provide mea-**

• Monitoring of raw timing data for Time Validation

**[RS\_TS\_00035] The Implementation of Time Synchronization shall provide a sys-**

*Rationale:* A Synchronized Time is required by customers in application and in the BSW.

*Use Case:* An application SW-C wants to get informed about the current value of a Time

5

— AUTOSAR CONFIDENTIAL —

Document ID 906: AUTOSAR\_RS\_TimeSync

The Synchronized Time-Base Manager shall be located in the AUTOSAR Service Layer and provide its services to customers in the application and in the BSW. It provides its services via a Standardized AUTOSAR Interface to customers in the application and via a standardized C-API to customers in the

data for Time Slaves and Time Masters.

precision of Time Bases

To allow detailed comparison of a Local Time Base to the corresponding Global Time Base, TS shall provide a recording mechanism of Time Base relevant

• During development measurement support is required to validate the

Time Base.

–

**surement data to the application** d

–

**tem service interface to applications** d

BSW.

Base

–

*Dependencies:* –

*AppliesTo:* CP

*Type:* valid

*Rationale:* – *Dependencies:* –

*AppliesTo:* CP

*Type:* valid

*Dependencies:* –

*Description:*

*Supporting Material:*

18 of 32

*Description:*

*Use Case:*

*Supporting Material:*

c*()*

*Use Case: Supporting Material:*

c*()*

4

**[RS\_TS\_00036] The Implementation of Time Synchronization shall provide a bus**

of Time Synchronization adjusts the time value properly. *Rationale:* Hide bus / physical layer specific details to decouple application/ customers

**[RS\_TS\_20047] The Timesync over Ethernet module shall trigger Time Base**

**[RS\_TS\_20048] The Timesync over Ethernet module shall support IEEE 802.1AS**

— AUTOSAR CONFIDENTIAL —

Document ID 906: AUTOSAR\_RS\_TimeSync

Synchronization protocol sequence:

• Immediate triggering on demand

• Cyclic triggering

If configured as Time Master for a time base the Timesync over Ethernet module shall support two ways to trigger the transmission of the Time

The Implementation of Time Synchronization shall provide a bus independent customer interface and time format. The resolution of the received Time Base might be vary depending on the origin bus. In such cases, the Implementation

*AppliesTo:* CP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP

*Description:*

*Use Case: Supporting Material:*

c*()*

**independent customer interface** d

–

<span id="page-18-0"></span>**4.2.2 Time Synchronization over Ethernet**

*Rationale:* Time Synchronization protocol.

–

**as well as AUTOSAR extensions** d

**Synchronization transmission** d

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

*Description:*

*Use Case: Supporting Material:*

c*()*

19 of 32

from the lower layers

c*()*

The Timesync over Ethernet module shall support IEEE 802.1AS [6], chapter 11 in terms of Sync, Follow\_Up (time synchronization) and Pdelay\_Req, Pdelay\_Resp, Pdelay\_Resp\_Follow\_Up (delay measurement) as well as AUTOSAR extensions belonging to the Addressing scheme and message

The Timesync over Ethernet module shall support a static (pre)configuration of IEEE 802.1AS Pdelay values as alternative to the Pdelay measuring protocol

which uses Pdelay\_Req, Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up

**[RS\_TS\_20066] The Timesync over Ethernet module shall support a static**

**[RS\_TS\_20051] The Timesync over Ethernet module shall detect and handle**

5

— AUTOSAR CONFIDENTIAL —

synchronization protocol / communication (e.g. Transceiver Link State Lost).

Document ID 906: AUTOSAR\_RS\_TimeSync

*Description:* The Timesync over Ethernet module shall detect and handle errors in

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

*Type:* valid

*Dependencies:* –

*Use Case: Supporting Material:*

20 of 32

*Description:*

*Use Case: Supporting Material:*

c*()*

format. *Rationale:* Time Synchronization protocol.

**(pre)configuration of IEEE 802.1AS Pdelay** d

messages. *Rationale:* Time Synchronization protocol.

**errors in synchronization protocol / communication** d

*Rationale:* Error handling / detection for synchronization protocol.

–

–

–

*Description:*

*Use Case: Supporting Material:*

c*()*

4

**[RS\_TS\_20052] The configuration of the Time Synchronization over Ethernet**

**[RS\_TS\_20053] The configuration of the Time Synchronization over Ethernet**

**[RS\_TS\_20054] The Implementation of the Time Synchronization shall evaluate**

*Description:* If configured as part of a Time Gateway, the Ethernet Time Synchronization

5

— AUTOSAR CONFIDENTIAL —

module shall evaluate and propagate Time Gateway relevant information.

Document ID 906: AUTOSAR\_RS\_TimeSync

Per supported Time Domain the Implementation of the Time Synchronization configuration shall allow to enable / disable the functionality of a Time Slave

Per supported Time Domain the configuration of the Time Synchronization Implementation shall allow to enable / disable the functionality of a Time Master

**module shall allow the module to work as a Time Master** d

**module shall allow the module to work as a Time Slave** d

**and propagate Time Gateway relevant information** d

with respect to Global Time Synchronization. *Rationale:* Support of specific communication port role in a given Time Domain.

with respect to Global Time Synchronization. *Rationale:* Support of specific communication port role in a given Time Domain.

*AppliesTo:* CP, AP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

*Type:* valid

*Description:*

*Use Case: Supporting Material:*

c*()*

21 of 32

–

–

*Description:*

*Use Case: Supporting Material:*

c*()*

c*()*

4

**[RS\_TS\_20058] The Timesync over Ethernet module shall provide the precision**

*Description:* The Timesync over Ethernet module shall capture and provide measurement

**[RS\_TS\_20059] The Timesync over Ethernet module shall access all communi-**

Ethernet Controller, all Ports of local and external Switches.

**[RS\_TS\_20060] The Timesync over Ethernet module shall provide a Time Base**

— AUTOSAR CONFIDENTIAL —

Document ID 906: AUTOSAR\_RS\_TimeSync

*Rationale:* Allow detailed calculation along to a HW passage of Time Synchronization

The Timesync over Ethernet module shall access Time Synchronization relevant data belonging to each communication port. This includes the local

*Rationale:* Allow detailed analysis of the Time Synchronization mechanisms

data for Time Synchronization relevant parameters (e.g. Link Delay).

*Rationale:* Support of specific communication port role in a given Time Domain.

*Dependencies:* –

*AppliesTo:* CP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

*Description:*

*Use Case: Supporting Material:*

c*()*

22 of 32

*Use Case: Supporting Material:*

c*()*

–

**of Synchronized Time Bases** d

–

**cation ports belonging to Time Synchronization** d

messages.

**after reception of a valid protocol information** d

–

*Use Case: Supporting Material:*

c*()*

If configured as Time Slave, the Timesync over Ethernet module shall provide a Time Base after reception of a valid protocol information (Sync + Follow\_Up message). This time base is forwarded to the Implementation of Time

Synchronization to update the Local Time Base.

**[RS\_TS\_20061] The Timesync over Ethernet module shall support means to pro-**

**[RS\_TS\_20062] The Timesync over Ethernet module shall support user specific**

— AUTOSAR CONFIDENTIAL —

The Ethernet Time Synchronization Provider module shall support transmission / reception of user specific data via the time measurement and synchronization

Document ID 906: AUTOSAR\_RS\_TimeSync

**data within the time measurement and synchronization protocol** d

The Timesync over Ethernet module shall support means (e.g. sequence counter, CRC) to protect the Time Synchronization protocol against corruption

*Rationale:* Synchronization of Local Time Base to Global Time Base.

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

*Description:*

*Use Case: Supporting Material:*

c*()*

23 of 32

*Description:*

*Use Case: Supporting Material:*

c*()*

–

**tect the Time Synchronization protocol** d

–

protocol.

–

*Rationale:* Allows usage of user specific data.

of the time information. *Rationale:* Detection of wrong protocol sequences and data.

*Description:*

*Use Case: Supporting Material:*

c*()*

**[RS\_TS\_20063] The Timesync over Ethernet module shall use the Time Synchronization protocol for Synchronized Time Bases to transmit and receive Offset**

**[RS\_TS\_20031] The Timesync over CAN module shall trigger Time Base Syn-**

**[RS\_TS\_20032] The Timesync over CAN module shall provide the Time Base**

— AUTOSAR CONFIDENTIAL —

Document ID 906: AUTOSAR\_RS\_TimeSync

If configured as Time Master for a Time Base the Timesync over CAN module shall support two ways to trigger the transmission of the Time Synchronization

value via the Time Synchronization protocol.

*Rationale:* Additional Offset Time Synchronization mechanism.

In addition to the transmission of Synchronized Time Bases the Timesync over Ethernet module shall support transmission / reception of an Offset Time Base

**Time Bases** d

*Description:*

*Use Case: Supporting Material:*

c*()*

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

**chronization transmission** d

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP

*Description:*

*Use Case: Supporting Material:*

c*()*

24 of 32

–

<span id="page-23-0"></span>**4.2.3 Time Synchronization over CAN**

protocol sequence:

**after reception of a valid Timesync/TS messages** d

*Rationale:* Time Synchronization protocol.

–

• Cyclic triggering

• Immediate triggering on demand

If configured as Time Slave, the Timesync over CAN module shall provide the Time Base after reception of valid Timesync/TS mesages. This Time Base is forwarded to the Implementation of Time Synchronization to update the Local

The Timesync over CAN module shall support means (e.g. sequence counter, CRC) to protect the Time Synchronization protocol against corruption of the

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP

*Use Case: Supporting Material:*

c*()*

25 of 32

*Description:*

*Use Case: Supporting Material:*

c*()*

Time Base.

–

**the Time synchronization protocol** d

–

–

time information.

*Rationale:* Detection of wrong protocol sequences and data.

**and integrity errors in the Time Synchronization protocol** d

**cise time measurement and synchronization over CAN** d

*Rationale:* Error handling / detection for Time Synchronization protocol

*Rationale:* Synchronization of Local Time Base to Global Time Base

**[RS\_TS\_20033] The Timesync over CAN module shall support means to protect**

**[RS\_TS\_20034] The Timesync over CAN module shall detect and handle timeout**

protocol for timeout and integrity (e.g. sequence counter, CRC).

**[RS\_TS\_20035] The Timesync over CAN module shall support a protocol for pre-**

— AUTOSAR CONFIDENTIAL —

Document ID 906: AUTOSAR\_RS\_TimeSync

*Description:* The Timesync over CAN module shall monitor the Time Synchronization

*Description:*

*Use Case: Supporting Material:*

c*()*

The Timesync over CAN module shall support a protocol for precise time measurement and synchronization over CAN, which is made up of a sequence of a SYNC (synchronization) and a FUP (follow-up) message to achieve higher

**[RS\_TS\_20036] The Timesync over CAN module shall use the time measurement**

**[RS\_TS\_20037] The Timesync over CAN module shall support user specific data**

*Description:* The Timesync over CAN module shall support transmission / reception of user

5

— AUTOSAR CONFIDENTIAL —

Document ID 906: AUTOSAR\_RS\_TimeSync

specific data via the time measurement and synchronization protocol.

Additionally to the actual timestamp the Timesync over CAN module shall support transmission / reception of an offset value via the time measurement and synchronization protocol, which is made up of a sequence of an OFS (offset synchronization) and an OFNS (offset adjustment) message. Note: for CAN FD the sequence may consist only of transmitting an extended OFS

**and synchronization protocol to transmit and receive an offset value** d

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP

*Type:* valid

*Dependencies:* –

*Use Case: Supporting Material:*

26 of 32

*Description:*

*Use Case: Supporting Material:*

c*()*

precision.

message.

*Rationale:* Allows usage of user specific data.

–

–

*Rationale:* Additional Offset Time Synchronization mechanism.

**within the time measurement and synchronization protocol** d

–

*Rationale:* Basic Time Synchronization mechanism.

*Description:*

*Use Case: Supporting Material:*

c*()*

4

**[RS\_TS\_20038] The Timesync over CAN module configuration shall allow the Implementation of Time Synchronization for CAN to support different roles for a**

Synchronization for CAN to fulfill 3 different roles:

*Rationale:* Support of specific communication port role in a given Time Domain.

**[RS\_TS\_20068] The Timesync over CAN module shall support classic CAN and**

— AUTOSAR CONFIDENTIAL —

Document ID 906: AUTOSAR\_RS\_TimeSync

The Timesync over CAN module shall use message formats for classic CAN and extended message formats for CAN FD which allows to transmit more than 8 bytes in a CAN frame. By using extended message formats for CAN FD it shall be possible to transmit an Offset Time Base within a single extended Timesync/TS message instead of distributing it to two consecutive Timesync

- Time Master - Time Slave - Time Gateway

functionality is enabled / disabled

The CAN Timesync/TS configuration shall allow the Implementation of Time

with respect to Global (vehicle wide) Time synchronization. In each role specific

*AppliesTo:* CP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP

–

messages.

–

*Rationale:* Optimization for CAN FD by using longer CAN messages.

c*()*

**Time Base** d

*Description:*

*Use Case: Supporting Material:*

c*()*

**CAN FD** d

*Description:*

*Use Case: Supporting Material:*

c*()*

27 of 32

<span id="page-27-0"></span>**4.2.4 Time Synchronization over FlexRay**

*Rationale:* Time Synchronization protocol.

**after reception of a valid protocol information** d

update the Local Time Base.

*Rationale:* Synchronization of Local Time Base to Global Time Base

–

–

**tect the Time Synchronization protocol** d

of the time information.

**chronization transmission** d

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP

*Type:* valid

*Description:*

28 of 32

*Description:*

*Use Case: Supporting Material:*

c*()*

*Description:*

*Use Case: Supporting Material:*

c*()*

**[RS\_TS\_20039] The Timesync over FlexRay module shall trigger Time Base Syn-**

**[RS\_TS\_20040] The Timesync over FlexRay module shall provide a Time Base**

**[RS\_TS\_20041] The Timesync over FlexRay module shall support means to pro-**

5

— AUTOSAR CONFIDENTIAL —

The Timesync over FlexRay module shall support means (e.g. sequence counter, CRC) to protect the Time Synchronization protocol against corruption

Document ID 906: AUTOSAR\_RS\_TimeSync

If configured as Time Slave, the Timesync over FlexRay module shall provide a Time Base after reception of a valid protocol information (SYNC message). This Time Base is forwarded to the Implementation of Time Synchronization to

Synchronization protocol sequence:

• Immediate triggering on demand

• Cyclic triggering

If configured as Time Master for a Time Base the Timesync over FlexRay module shall support two ways to trigger the transmission of the Time

4

**[RS\_TS\_20042] The Timesync over FlexRay module shall detect and handle time-**

*Description:* The Timesync over FlexRay module shall monitor the Time Synchronization

**[RS\_TS\_20043] The Timesync over FlexRay module shall support a protocol for**

**[RS\_TS\_20044] The Timesync over FlexRay module shall use the time measurement and synchronization protocol to transmit and receive an offset value** d

— AUTOSAR CONFIDENTIAL —

Document ID 906: AUTOSAR\_RS\_TimeSync

sequence of SYNC (synchronization) messages.

The Timesync over FlexRay module shall support a protocol for precise time measurement and synchronization over FlexRay, which is made up of a

protocol for timeout and integrity (e.g. sequence counter, CRC).

*Rationale:* Detection of wrong protocol sequences and data.

**out and integrity errors in the Time Synchronization protocol** d

*Rationale:* Error handling / detection for synchronization protocol

**precise time measurement and synchronization over FlexRay** d

*Rationale:* Basic Time Synchronization mechanism.

*Dependencies:* –

*AppliesTo:* CP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP

*Description:*

*Use Case: Supporting Material:*

c*()*

29 of 32

*Use Case: Supporting Material:*

c*()*

–

–

–

*Use Case: Supporting Material:*

c*()*

Additionally to the actual timestamp the Timesync over FlexRay module shall support transmission / reception of an offset value via the time measurement and synchronization protocol, which is made up of a sequence of OFS (offset

**[RS\_TS\_20045] The Timesync over FlexRay module shall support user specific**

*Description:* The Timesync over FlexRay module shall support transmission / reception of

**[RS\_TS\_20046] The configuration for Time synchronization over FlexRay shall allow the FlexRay Time Synchronization module to support different roles for a**

- Time Master - Time Slave - Time Gateway

*Rationale:* Support of specific communication port role in a given Time Domain.

5

— AUTOSAR CONFIDENTIAL —

functionality is enabled / disabled.

The configuration for Time synchronization over FlexRay shall allow the Implementation of Time Synchronization to fulfill 3 different roles:

with respect to Global (vehicle wide) Time synchronization. In each role specific

Document ID 906: AUTOSAR\_RS\_TimeSync

user specific data via the time measurement and synchronization protocol.

**data within the time measurement and synchronization protocol** d

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP

*Type:* valid

*Dependencies:* –

*Use Case: Supporting Material:*

**Time Base** d

*Description:*

*Use Case:*

30 of 32

c*()*

–

*Rationale:* Allows usage of user specific data.

–

synchronization) messages. *Rationale:* Additional offset time synchronization mechanism.

*Description:*

*Use Case: Supporting Material:*

c*()*

4

<span id="page-30-3"></span>**[RS\_TS\_00027] The TS shall provide a bus independent customer interface** d

bus. In such cases, the TS adjusts the time value property.

*Rationale:* Hide bus / physical layer specific details to decouple applicaiton / customers

*Dependencies:* The TSP modules will do the conversion to a bus independent time format.

The following table references the features specified in [\[3\]](#page-31-6) and links to the fulfillments

— AUTOSAR CONFIDENTIAL —

**Feature Description Satisfied by**

interface for communication between Applications

<span id="page-30-2"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

The TS shall provide a bus independent customer interface and time format. The resolution of the received Time Base might vary depending on the origin

If the ECU is configured as Time Master, reading the Time Base value is

*Supporting Material:*

c*()*

*AppliesTo:* CP

*Type:* valid

*Description:*

*Use Case: Supporting Material:*

of these.

31 of 32

c*[\(RS\\_Main\\_00060\)](#page-30-2)*

–

<span id="page-30-0"></span>**4.3 Non-Functional Requirements (Qualities)**

furthermore possible.

from the lower layers.

–

<span id="page-30-1"></span>**5 Requirements Tracing**

AUTOSAR FO R19-11

[\[RS\\_TS\\_00005\]](#page-5-0) [\[RS\\_TS\\_00010\]](#page-8-0) [\[RS\\_TS\\_00011\]](#page-8-1) [\[RS\\_TS\\_00013\]](#page-9-0) [\[RS\\_TS\\_00014\]](#page-9-1) [\[RS\\_TS\\_00015\]](#page-10-0) [\[RS\\_TS\\_00021\]](#page-12-0) [\[RS\\_TS\\_00027\]](#page-30-3)

Document ID 906: AUTOSAR\_RS\_TimeSync

<span id="page-31-3"></span>**[RS\_Main\_00340]** AUTOSAR shall support the continuous timing requirement analysis

<span id="page-31-4"></span>**[RS\_Main\_00400]** AUTOSAR shall provide a layered software

<span id="page-31-5"></span>**[RS\_Main\_00513]** AUTOSAR shall support language bindings for

different programming languages

— AUTOSAR CONFIDENTIAL —

architecture

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_TR\_Glossary

<span id="page-31-0"></span>**6 References**

<span id="page-31-1"></span>[1] System Template

<span id="page-31-6"></span>[3] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-31-2"></span>[2] Glossary

32 of 32

AUTOSAR FO R19-11

[\[RS\\_TS\\_00002\]](#page-4-4) [\[RS\\_TS\\_00003\]](#page-5-1) [\[RS\\_TS\\_00004\]](#page-5-2) [\[RS\\_TS\\_00005\]](#page-5-0) [\[RS\\_TS\\_00006\]](#page-6-0) [\[RS\\_TS\\_00007\]](#page-6-1) [\[RS\\_TS\\_00008\]](#page-7-0) [\[RS\\_TS\\_00009\]](#page-7-1) [\[RS\\_TS\\_00010\]](#page-8-0) [\[RS\\_TS\\_00011\]](#page-8-1) [\[RS\\_TS\\_00012\]](#page-8-2) [\[RS\\_TS\\_00013\]](#page-9-0) [\[RS\\_TS\\_00014\]](#page-9-1) [\[RS\\_TS\\_00015\]](#page-10-0) [\[RS\\_TS\\_00016\]](#page-10-1) [\[RS\\_TS\\_00017\]](#page-10-2) [\[RS\\_TS\\_00018\]](#page-11-0) [\[RS\\_TS\\_00019\]](#page-11-1) [\[RS\\_TS\\_00021\]](#page-12-0) [\[RS\\_TS\\_00022\]](#page-12-1) [\[RS\\_TS\\_00022\]](#page-12-1) [\[RS\\_TS\\_00024\]](#page-13-0) [\[RS\\_TS\\_00025\]](#page-13-1) [\[RS\\_TS\\_00026\]](#page-14-0)

[\[RS\\_TS\\_00006\]](#page-6-0) [\[RS\\_TS\\_00010\]](#page-8-0) [\[RS\\_TS\\_00011\]](#page-8-1) [\[RS\\_TS\\_00012\]](#page-8-2) [\[RS\\_TS\\_00013\]](#page-9-0) [\[RS\\_TS\\_00014\]](#page-9-1) [\[RS\\_TS\\_00015\]](#page-10-0)

[\[RS\\_TS\\_00023\]](#page-12-2)

Document ID 906: AUTOSAR\_RS\_TimeSync