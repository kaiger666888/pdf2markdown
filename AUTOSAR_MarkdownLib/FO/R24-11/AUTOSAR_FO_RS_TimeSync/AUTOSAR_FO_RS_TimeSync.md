• Removal of Offset Time Bases

• Support of PTP physical clock adjustment incorporated

• Support for "Secured Time Synchronization" added

• Use case table added

timebase introduced

• Trace IDs update

5

1 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

incorporated

added

• Time Validation for Classic Platform

• Support for time synchronization on peer-to-peer and multidrop topologies

• AUTOSAR TLV processing enhanced

supporting of hardware timestamping

• New function allowing to clone a

• Update of CanTSyn module for

**Document Title** Requirements on Time

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 906

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

Synchronization

**Document Change History**

• Moved certain contents from other SWS

• TLV information access handling

• Rate Correction, Sync- TB and -TG

• figures, abreviations and wording

• Added Time Validation use case

• Changed Document Status from Final to

4

2 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

Documents

updates

corrections

published

• Initial release

• No content changes

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-5-0) 6

[2 Conventions to be used](#page-6-0) 7

[3 Acronyms, Abbreviations and Definitions](#page-7-0) 8

[4 Use Cases](#page-15-0) 16

[5 Requirements Specification](#page-16-0) 17

[6 Requirements Tracing](#page-49-0) 50

[7 References](#page-50-0) 51

[A Change History](#page-51-0) 52

4 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

[5.1 Functional Overview](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.2 Functional Requirements](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.2.1 Common Requirements](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . 17 [5.2.2 Time Synchronization over Ethernet](#page-33-0) . . . . . . . . . . . . . . . 34 [5.2.3 Time Synchronization over CAN](#page-40-0) . . . . . . . . . . . . . . . . . 41 [5.2.4 Time Synchronization over FlexRay](#page-44-0) . . . . . . . . . . . . . . . 45 [5.3 Non-Functional Requirements \(Qualities\)](#page-48-0) . . . . . . . . . . . . . . . . . . 49

[3.1 Acronyms and abbreviations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2 Definitions](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2.1 Clock](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2.2 Global Time Master](#page-7-4) . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2.3 Time Base](#page-7-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2.4 Synchronized Time Base](#page-8-0) . . . . . . . . . . . . . . . . . . . . . 9 [3.2.5 Offset Time Base](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.2.6 Time Base Provider](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.2.7 Time Communication Port](#page-9-2) . . . . . . . . . . . . . . . . . . . . 10 [3.2.8 Time Domain](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.2.9 Time Gateway](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [3.2.10 Time Hierarchy](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [3.2.11 Time Master](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.2.12 Time Slave](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.2.13 Time Sub-domain](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.2.14 Timesync ECU](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.2.15 TSP Module / Timesync Module](#page-11-4) . . . . . . . . . . . . . . . . . 12 [3.2.16 Virtual Local Time](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.2.17 Time Correction](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.2.18 Rate Correction](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [3.2.19 Offset Correction](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [3.2.20 Jump Correction](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [3.2.21 Rate Adaption](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

**Contents**

[A.1 Change History of this document according to AUTOSAR Release](#page-51-1)

5 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

[R24-11](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [A.1.1 Added Requirements in R24-11](#page-51-2) . . . . . . . . . . . . . . . . . 52 [A.1.2 Changed Requirements in R24-11](#page-51-3) . . . . . . . . . . . . . . . . 52 [A.1.3 Deleted Requirements in R24-11](#page-52-0) . . . . . . . . . . . . . . . . . 53

The purpose of this document is to define the functional and non-functional require-

6 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

<span id="page-5-0"></span>**1 Scope of Document**

ments of the Time Synchronization Protocol.

<span id="page-6-0"></span>**2 Conventions to be used**

([\[1\]](#page-50-1)).

Traceability ([\[1\]](#page-50-1)).

[FlexRay\)](#page-44-0).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

In scope of this document the IDs in the range of RS\_TS\_00xxx are used for common requirements (refer to section [Common Requirements\)](#page-16-3) and the IDs in the range of RS\_TS\_20xxx are used for bus specific requirements (refer to sections [Time Synchro](#page-33-0)[nization over Ethernet,](#page-33-0) [Time Synchronization over CAN,](#page-40-0) [Time Synchronization over](#page-44-0)

7 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

<span id="page-7-0"></span>**3 Acronyms, Abbreviations and Definitions**

Pdelay Propagation / path delay as given in IEEE 802.1AS

Pdelay\_Req Propagation / path delay request message Pdelay\_Resp Propagation / path delay response message Pdelay\_Resp\_Follow\_Up Propagation / path delay Follow-Up message

Sync Time synchronization message (Sync)

TSP Time Synchronization Provider

nization that are not included in the AUTOSAR Glossary [\[2\]](#page-50-2).

CRC Cyclic Redundancy Checksum

FVM Freshness Value Manager

Timesync Time Synchronization

TS Time Syncronisation

source like a RTC, GPS, Ethernet, etc.

<span id="page-7-4"></span>**3.2.2 Global Time Master**

<span id="page-7-5"></span>**3.2.3 Time Base**

<span id="page-7-2"></span>**3.2 Definitions**

<span id="page-7-3"></span>**3.2.1 Clock**

The glossary below includes acronyms and abbreviations relevant to Time Synchro-

**Definition:** A Clock refers to the unit conformed by the combination of a Time Base (either synchronized against an external source or not) and a hardware capable of changing cyclically the electric state of its output (e.g. toggling between two different voltage levels). The frequency of such electric state changes can be adjustable. This hardware could be e.g. part of a microcontroller, or an external electronic component. Likewise the Synchronized Time Base information can be acquired from an external

Therefore when talking about a Clock we may refer to either its quality (e.g. rate, accuracy, etc.) or to the Time Base it holds (e.g. time information relative to the Global

**Definition:** A Global Time Master is the global owner and origin for a certain Time

8 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

Position, daylight, etc.) depending on the context that holds the term.

Base and on the top of the Time Base hierarchy for that Time Base.

**Definition:** A Time Base is a unique time entity characterized by:

<span id="page-7-1"></span>**3.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

FV Freshness Value

• Progression of time, which denotes how time progresses, i.e. the rate (which in turn is derived from a local quartz oscillator) and absolute changes of the time

• Ownership, which denotes who is the owner of the Time Base. A distributed NTP Time Base e.g. has multiple owners and the progression of time with respect to

• Reference to the physical world, i.e. whether the Time Base is a relative Time Base counting local operation time of an ECU HW or representing an absolute time like UTC. A Time Base can have more than one reference, e.g. it can be a relative time which, in combination with an offset value, also represents an

• Relative, which represents the accumulated overall operating time of a vehicle, i.e. this Time Base does not start with a value of zero whenever the vehicle starts

A Pure Local Time Base is a Time Base with a local scope as it is neither propagated to other nodes nor received from other nodes. A Pure Local Time Base will only locally be set and read. It is therefore possible to have multiple Pure Local Time Bases with the same Time Domain number in various nodes in parallel. A Pure Local Time Base behaves like a Synchronized Time Base since it progresses in time, however it is not

**Definition:** A Synchronized Time Base is a Time Base existing at a processing entity (actor / processor / node of a distributed system) that is synchronized with Time Bases at different processing entities. A Synchronized Time Base can be achieved by time protocols or time agreement protocols that derive the Synchronized Time Base in a defined way from one or more physical Time Bases (e.g. Network Time Protocol (NTP) or Flexray time agreement protocol). The synchronization will apply to the clock rate

The synchronization will apply to the clock absolute value and optionally apply also to the clock rate. A Synchronized Time Base allows synchronized action of the processing

9 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

• Relative, starting at zero whenever the ECU HW begins its operation.

value at certain point in times (e.g. effects of offset correction in NTP).

rate and offset corrections is a result of involving a subset of NTP nodes.

absolute time.

operating.

Examples of Time Bases in vehicles are:

• Absolute, which is based on a GNSS time.

A Time Base implies the availability of a Clock.

and optionally also to the Time Base absolute value.

units. Synchronized Time Bases are often called "Global Time".

**Special case "Pure Local Time Base":**

synchronized via TSP modules.

<span id="page-8-0"></span>**3.2.4 Synchronized Time Base**

More than one Synchronized Time Base can exist at one processing unit, e.g. a NTP node will have the Synchronized Time Base retrieved from NTP in the network cluster but might also have a Synchronized Time Base derived from the time provided by a UTC time server (which is based on a set of atomic clocks). Both Synchronized Time Bases will probably have slightly different rates, and there is no relationship defined

**Definition:** An Offset Time Base is a Time Base existing at a processing entity (actor / processor / node of a distributed system). An Offset Time Base depends on one particular Synchronized Time Base, therefore it is synchronized with the same Time

An Offset Time Base holds an offset value relative to the Time Base of its underlying Synchronized TBR. Therefore, it provides to the Application a time base with a value of its underlying Synchronized TBR plus the Offset value it holds. Since an Offset Time Base receives its time value from the same TSP as its underlying Synchronized TBR,

**Definition:** A Time Base Provider is the role that a TSP module takes for a given Time Base. Therefore a TSP module can contain one or more Time Base providers. Time Base providers are either of type importer or exporter, whereas an importer acts as Time Slave and an exporter acts as Time Master. A Time Gateway consists of one Time Base importer and one or more Time Base exporters for a given Time Base. In order to limit the terminology, importers are denoted as slaves and exporters are

**Definition:** A Time Communication Port is a physical communication interface (in Classic Platform coverable by the item: Physical Connector) at an ECU HW which is used

**Definition:** A Time Domain denotes which components (e.g. nodes, communication systems) are linked to a certain Time Base. A Time Domain can contain zero or more

10 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

it will present the same rate deviation and correction properties.

**Note:** Offset Time Bases are no longer supported by AUTOSAR.

between their absolute values.

Base Source as its underlying TBR.

<span id="page-9-1"></span>**3.2.6 Time Base Provider**

denoted as masters.

<span id="page-9-2"></span>**3.2.7 Time Communication Port**

to transport time information.

<span id="page-9-3"></span>**3.2.8 Time Domain**

<span id="page-9-0"></span>**3.2.5 Offset Time Base**

Time Sub-Domains. If the timing hierarchy of a Time Domain contains no Time Gateways, i.e. all nodes are connected to the same bus system, then there is no dedicated

**Figure 3.1: Terminology Example**

**Definition:** A Time Gateway is a set of entities where one entity is acting as Time Slave for a certain Time Base. The other (one or more) entities are acting as Time Masters which are distributing this Time Base to sets of Time Slaves. A Timesync ECU can contain multiple Time Gateways. A Time Gateway can be connected to different types of bus systems (e.g. the slave side could be connected to CAN whereas the master

**Definition:** The Time Hierarchy describes how a certain Time Base is distributed, starting at the Global Time Master and being distributed across various Time Gateways

11 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

<span id="page-10-0"></span>**3.2.9 Time Gateway**

<span id="page-10-1"></span>**3.2.10 Time Hierarchy**

side could be connected to Ethernet).

(if present) to various Time Slaves.

Time Sub-Domain which otherwise would be equal to the Time Domain itself.

**Definition:** A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain segment of a

If a Time Master is also the owner of the Time Base then he is the Global Time Master. A Time Gateway typically consists of one Time Slave and one or more Time Masters. When mapping time entities to real ECUs it has to be noted, that an ECU HW could be Time Master (or even Global Time Master) for one Time Base and Time Slave for

A Pure Local Time Master is an entity which is the master of a Pure Local Time Base

**Definition:** A Time Slave is an entity, which is the recipient for a certain Time Base within a certain segment of a communication network, being a consumer for this Time

**Definition:** A Time Sub-Domain denotes which components (e.g. nodes) are linked to

**Definition:** A Timesync ECU is an ECU HW which is part of a Time Domain by con-

**Definition:** TSP Modules (Timesync over <BUS> modules) are bus specific modules to receive or transmit time information on bus systems by applying bus specific mechanisms. A TSP module can serve multiple communication buses of the same type

12 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

a certain Time Base, whereas the scope is limited to one communication bus.

and which therefore does not propagate this Time Base to any Time Slave.

communication network, being a source for this Time Base.

<span id="page-11-0"></span>**3.2.11 Time Master**

another Time Base.

<span id="page-11-1"></span>**3.2.12 Time Slave**

<span id="page-11-2"></span>**3.2.13 Time Sub-domain**

<span id="page-11-3"></span>**3.2.14 Timesync ECU**

taining one or more Time Slaves or Time Masters.

<span id="page-11-4"></span>**3.2.15 TSP Module / Timesync Module**

Base.

**Special case "Pure Local Time Master":**

**Definition:** The Virtual Local Time is a time which is driven by the OS counter or a hardware clock and which in turn drives a Synchronized Time Base. The associated Synchronized Time Base has an offset to the Virtual Local Time. For Time Slaves there is usually also a deviation in rate caused by different clock drifts of the HW reference

The term Virtual Local Time describes a Time Base whose time progresses

In addition, Virtual Local Time Bases can be used to measure timespans, i.e., for rate

Virtual Local Time Bases are based on a hardware clock and can be derived from

• Ethernet freerunning counter (used for ingress and egress timestamping)

Although the different counter sources vary regarding tick duration and counter width each derived Virtual Local Time Base has the same width (64 bit) and tick duration (1 ns). To achieve this, it is necessary to count overflows of the counters and to convert

**Definition:**Time Correction in Time Slaves is the process of adjusting the value of the local instance of the Time Base to the value of the Global Time Base. In Time Masters, Time Correction is the process of eliminating the deviation of an Offset Clock compared to its corresponding Synchronized Time Base. Time Correction can be divided into Rate Correction, which corrects rate deviations and Offset Correction, which corrects absolute time deviations. Offset Correction can be furthermore divided into (Offset

13 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

Correction By) Jump Correction or (Offset Correction By) Rate Adaption.

It is possible to use different Virtual Local Time Bases in parallel.

• local instances of Synchronized Time Bases (in either Master or Slave)

<span id="page-12-0"></span>**3.2.16 Virtual Local Time**

monotonously without jumps.

• Pure Local Time Bases

various sources:

• OS counter

• GPT counter

<span id="page-12-1"></span>**3.2.17 Time Correction**

clocks used by Time Master and Time Slave.

correction measurement intervals or timeouts.

counter specific tick durations if required.

Virtual Local Time Bases are necessary for interpolating

**Figure 3.2: Time Correction Hierarchy**

• Rate Deviation: This means that the time progresses at different rates in the local instance of the Time Base and the Global Time Base. Such deviations can occur if, for example, the local hardware reference clock is driven by a crystal whose

• Time Offset: This means that the local instance of the Time Base and the Global Time Base are not synchronized precisely. Besides an initial offset that is compensated upon synchronization, such deviations occur recurringly due to inaccuracies of the rate of the local hardware reference clock and because of jitter effects, software delays and counter granularities that influence the re-

**Figure 3.3: Time Deviations RateCorrection**

14 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

frequency is off due to manufacturing tolerances and/or thermal effects.

synchronization with the Global Time Base.

**Note:**

**Definition:** Rate Correction corrects the rate-deviation of a local hardware reference clock towards the rate of the Global Time Master's clock. This correction is done by a multiplicative correction factor which is used in addition to the clock's preconfigured rate. Rate Correction determines the correction factor in the scope of a measurement. This correction factor is however not fixed but updated after each successful measure-

The working principle of Rate Correction is not to adjust the local hardware reference clock in order to let it progress with the correct rate. Instead Rate Correction only corrects the values of the local instance of the Time Base on-the-fly when they are

**Definition:**Offset Correction corrects absolute time deviations (offsets). Depending on the magnitude of the offset and the configuration of StbM, this correction is either performed by Jump Correction or Rate Adaption. Offset Correction is independent from Rate Correction. It is performed each time the local instance of the Time Base is

**Definition:**Jump Correction corrects absolute time offsets in a single step by adding the offset to the local instance of the Time Base (which is equivalent to taking over the

**Definition:**Rate Adaption corrects time offsets gradually within a predefined timespan. Hereto, Rate Adaption switches the rate of the local instance of the Time Base temporarily to a different value. This rate is chosen to completely eliminate the offset within

Like Rate Correction, Rate Adaption does not adjust the local instance of the Time Base (including hardware reference clock). It merely corrects the clock values on-the-

**Note:** Rate Adaption and Rate Correction use a similar mechanism. They are however completely independent from each other, i.e. Rate Adaptation may be performed upon

15 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

<span id="page-14-0"></span>**3.2.18 Rate Correction**

<span id="page-14-1"></span>**3.2.19 Offset Correction**

<span id="page-14-2"></span>**3.2.20 Jump Correction**

<span id="page-14-3"></span>**3.2.21 Rate Adaption**

the preconfigured timespan.

Rate Correction without causing interference.

fly when they are read.

value of the Global Time Base).

synchronized to its Global Time Base.

ment.

read.

This chapter describes the use cases which can be realized by an environment of an

16 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

Measuring of delays between Ethernet messages

Time synchronization of different time bases.

ECU HW which implements the Time Synchronization Protocol.

*ID Name Description*

measurement

chronization

<span id="page-15-0"></span>**4 Use Cases**

**0001** Pdelay

**0002** Time Syn-

<span id="page-16-0"></span>**5 Requirements Specification**

maintained by the Time Synchronization Implementation

also includes the Time Synchronization Provider (TSP) part.

**own Time Base independently of the acting role.**

enabled / disabled.

<span id="page-16-2"></span>**5.2 Functional Requirements**

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

<span id="page-16-3"></span>**5.2.1 Common Requirements**

The Time Synchronization Implementation provides means like network time protocols or time agreement protocols to synchronize its local Time Bases to Time Bases on

Modules and applications can consume the time information provided and managed by the Time Synchronization Implemention by reading the time information. Modules and applications, when required to provide time information, can update the Time Base

This specification contains time synchronization requirements for classic and adaptive platform. The classic platform splits the implementation of Time Synchronization into 3 bus protocol specific Time Synchronization Provider (TSP) modules (SWS Time Synchronization over Ethernet, over CAN and over FlexRay) and one module, which manages the Time Bases (SWS Synchronized Time-Base Manager). The adaptive platform defines only one module for Time Synchronization (SWS TimeSync), which

<span id="page-16-4"></span>**[RS\_TS\_00002] The Implementation of Time Synchronization shall maintain its**

*Rationale:* Time Base is managed by only one instance within the Global Time cluster.

17 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

The Implementation of Time Synchronization shall always maintain the Time Base, by using different HW clock references (i.e. OS counter, GPT, Ethernet HW clock, etc.). The configuration depends on the capabilities of the HW and whether specific Role of the Implementation of Time Synchronization is

<span id="page-16-1"></span>**5.1 Functional Overview**

other nodes.

d

c

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

*AppliesTo:* CP, AP

<span id="page-17-0"></span>**[RS\_TS\_00003] The TS shall initialize the Local Time Base with a configurable**

*Description:* The TS shall initialize the Local Time Base with a configurable startup value

<span id="page-17-1"></span>**[RS\_TS\_00004] The Implementation of Time Synchronization shall initialize the**

The Implementation of Time Synchronization shall allow configuration of the initialization value of the Global Time Base. The initialization value can be

**startup value**

*Dependencies:* – *Use Case:* –

*AppliesTo:* CP

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

*AppliesTo:* CP, AP

d

c

d

c

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

either:

–

*Rationale:* Start up with a known default value.

**Global Time Base with a configurable startup value.**

- a value from static configuration - a value from non-volatile memory

*Rationale:* Start up with a dedicated Time Base value. Resume of time freeze.

18 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

<span id="page-18-0"></span>**[RS\_TS\_00005] The Implementation of Time Synchronization shall allow cus-**

*Rationale:* The Implementation of Time Synchronization offers the possibility to the customers to access the definition of time if required.

<span id="page-18-1"></span>**[RS\_TS\_00006] The Implementation of Time Synchronization shall provide time**

The Implementation of Time Synchronization shall allow the "Time

managed by the Implementation of Time Synchronization module.

Synchronization Provider" modules to have access to the time information

The Implementation of Time Synchronization does not provide its own time agreement protocol / network time protocol. The Implementation of Time Synchronization leaves this to the TSP modules. However, for the time agreement protocol / network time protocol the TSP modules depend on time

information managed by the Implementation of Time Synchronization.

19 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

The Implementation of Time Synchronization shall allow active customers to have access to the Synchronized Time Base. The Implementation of Time Synchronization shall provide an interface for customers to access the Synchronized Time Base, i.e., to read the current time and the status of the Time Base (i.e. quality characteristics of the Time Base or Clock, like whether or not it is already externally Synchronized, if it presents leap jumps into the Future/Past, rate deviation, etc.). The customers shall always access a Synchronize Time Base via the Implementation of Time Synchronization.

An Adaptive Application wants to know the current definition of time in order to perform a task in a synchronically way to other tasks of other ECUs or

**tomers to have access to the Synchronized Time Base**

*Upstream requirements:* [RS\\_Main\\_00060,](#page-49-2) [RS\\_Main\\_00512](#page-49-1)

Software Components.

*Upstream requirements:* [RS\\_Main\\_00400,](#page-49-3) [RS\\_Main\\_00512](#page-49-1)

Separation of concerns:

–

d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case: Supporting Material:*

c

*Dependencies:* –

*AppliesTo:* CP, AP

–

c

d

*Dependencies:* –

*AppliesTo:* CP, AP

**information to TSP modules**

<span id="page-19-0"></span>**[RS\_TS\_00007] The Implementation of Time Synchronization shall synchronize**

<span id="page-19-1"></span>**[RS\_TS\_00008] The Implementation of Time Synchronization shall continuously**

Time Slave), the module is still able to provide a time value.

20 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

The Implementation of Time Synchronization shall maintain its Time Bases

- Time Base is managed by only one instance within the Global Time cluster. - Availability of time information. Even if synchronization fails on the bus (for a

As an example, reference clocks to which the Implementation of Time

**maintain its Time Bases based on a Time Base reference clock**

based on a local reference clock.

Synchronization could access, could be:

If configured as Time Slave for a Time Base, the Implementation of Time Synchronization shall synchronize its Local Time Base against the Global Time provided by the TSP module each time a valid Time Base value from the latter is received. A valid Global Time Base value replaces the value of the Local

**the Time Base of a Time Slave, on reception of a Time Master value**

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

Time Base.

–

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

-OS counter

-Ethernet HW clock

-GPT

–

*Rationale:* Rapid time synchronization and correction

d

c

d

*Description:*

*Rationale:*

*Use Case: Supporting Material:*

c

*Dependencies:* –

*AppliesTo:* CP, AP

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

<span id="page-20-2"></span>**[RS\_TS\_00009] The Implementation of Time Synchronization shall maintain the**

<span id="page-20-0"></span>**[RS\_TS\_00010] The Implementation of Time Synchronization shall allow cus-**

*Description:* If configured as Time Master, the Implementation of Time Synchronization shall

<span id="page-20-1"></span>**[RS\_TS\_00011] The Implementation of Time Synchronization shall allow cus-**

5

21 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

If configured as Time Master, the Implementation of Time Synchronization shall

allow the customer to trigger time transmission by the TSP modules immediately. That is, the TSP modules shall not wait for the next cyclic

**tomers on master side to trigger time transmission by the TSP module**

transmission, but force immediate transmission.

*Upstream requirements:* [RS\\_Main\\_00400,](#page-49-3) [RS\\_Main\\_00060,](#page-49-2) [RS\\_Main\\_00512](#page-49-1)

allow the customer to set the Global Time Base.

*Upstream requirements:* [RS\\_Main\\_00400,](#page-49-3) [RS\\_Main\\_00060,](#page-49-2) [RS\\_Main\\_00512](#page-49-1)

The Implementation of Time Synchronization shall maintain the synchronization status of a Time Base autonomously. Synchronization status refer to the information regarding leap jumps into the Future/Past, whether or not has the time base been synchronized against an external source, daylight settings, etc.

**synchronization status of a Time Base** *Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

*Rationale:* Allows Time Base qualification.

**tomer on master side to set the Global Time**

*Rationale:* Allows Global Time Base adjustment

–

–

d

c

d

c

d

*Description:*

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*AppliesTo:* CP, AP

*Use Case: Supporting Material:*

*AppliesTo:* CP, AP

4

<span id="page-21-0"></span>**[RS\_TS\_00014] The Implementation of Time Synchronization shall allow cus-**

*Upstream requirements:* [RS\\_Main\\_00400,](#page-49-3) [RS\\_Main\\_00060,](#page-49-2) [RS\\_Main\\_00512,](#page-49-1) [RS\\_Main\\_00510](#page-49-4)

<span id="page-21-1"></span>**[RS\_TS\_00015] The Implementation of Time Synchronization shall allow cus-**

*Upstream requirements:* [RS\\_Main\\_00400,](#page-49-3) [RS\\_Main\\_00060,](#page-49-2) [RS\\_Main\\_00512,](#page-49-1) [RS\\_Main\\_00510](#page-49-4)

5

22 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

The Implementation of Time Synchronization shall allow customers to read User Data propagated via the TSP modules. User Data can be used to characterize the Time Base, e.g., regarding the quality of the underlying clock source or regarding the progress of time or regarding the security of the clock

User of the Time Base can reject the instance of a time base value with quality and/or security issue, based on usage of this time value in a safety and/or

If configured as Time Master the Implementation of Time Synchronization shall allow customers to set User Data propagated via the TSP modules. User Data can be used to characterize the Time Base, e.g., regarding the quality of the underlying clock source or regarding the progress of time or the security of the

**tomers to read User Data propagated via the TSP modules.**

*Rationale:* Allows faster re-synchronization.

–

source.

–

*Rationale:* Allows usage of User Data as Time Slave.

security critical function.

**tomers to set User Data propagated via the TSP modules.**

clock source.

*Rationale:* Allows usage of User Data as Time Master.

*Dependencies:* –

*AppliesTo:* CP, AP

*Use Case: Supporting Material:*

c

d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Dependencies:* –

c

d

*Dependencies:* –

*AppliesTo:* CP, AP

4

<span id="page-22-0"></span>**[RS\_TS\_00016] The Implementation of Time Synchronization shall notify cus-**

*Description:* The Implementation of Time Synchronization shall notify customers (Event

*Rationale:* Immediate information about status change to avoid unnecessary polling.

*Use Case:* Status update to application, on (re-)synchronization by TSP modules.

*Rationale:* Immediate information, when a given time span has elapsed to avoid

*Use Case:* Synchronization of actions over the whole network (i.e., Turning different lights

23 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

Notification Customers) about Time Base related status events.

<span id="page-22-1"></span>**[RS\_TS\_00017] The Implementation of Time Synchronization shall notify cus-**

The Implementation of Time Synchronization shall notify customers, when a time span (relative to a given Time Base and previously defined/set by the

action when required.

–

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

**tomers about elapsed pre-defined time span.**

customer) has elapsed.

on or off at a specific time).

unnecessary polling.

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

*AppliesTo:* CP, AP

**tomers about status events**

*Dependencies:* –

*AppliesTo:* CP, AP

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

Provider of the Time Base communicates each instance of time base value with quality, security qualifiers. So, the user of Time base can take appropriate

*Use Case:*

*Supporting Material:*

c

d

c

d

c

<span id="page-23-0"></span>**[RS\_TS\_00018] The Implementation of Time Synchronization shall support rate**

*Description:* The Implementation of Time Synchronization shall support rate measurement

<span id="page-23-1"></span>**[RS\_TS\_00019] The Implementation of Time Synchronization shall support**

*Description:* The Implementation of Time Synchronization shall support smooth offset correction by applying additional rate correction.

24 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

The precision of Time Bases is improved if the rate deviation (due to clock deviations) between Time Slaves and the Global Time Masters is measured

Leaps within the Local Time Base are avoided after resynchronization if the offset between the current value of the Local Time Base and the received value of the Global Time Base is removed smoothly by adding an additional rate correction term instead of applying a hard leap to the Local Time Base.

and rate correction for Time Bases.

**correction**

*Rationale:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

**damping offset correction**

d

c

d

c

*Rationale:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

and corrected.

<span id="page-24-0"></span>**[RS\_TS\_00021] The Implementation of Time Synchronization shall provide inter-**

*Description:* The Implementation of Time Synchronization shall provide interfaces to query

<span id="page-24-1"></span>**[RS\_TS\_00024] The Implementation of Time Synchronization shall support stor-**

25 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

**age of the Time Base value at shutdown if configured as Time Master**

*Rationale:* Startup with a dedicated Time Base value. Support of time freeze.

To avoid that other components are affected by unsynchronized time

information, the synchronicity of the clocks is available and identifiable by the

If configured as Time Master, the Implementation of Time Synchronization shall

support storage of the last Global Time value to non-volatile memory at

**faces to query the synchronization status**

customer.

–

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

shutdown.

d

c

d

c

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

*Rationale:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

*Upstream requirements:* [RS\\_Main\\_00060,](#page-49-2) [RS\\_Main\\_00512](#page-49-1)

the synchronization status.

<span id="page-25-0"></span>**[RS\_TS\_00025] The Implementation of Time Synchronization shall provide fault**

mechanisms. It must detect the following state changes: - Loss/Re-Establishment of Synchronized Time Bases

subsystem must trigger appropriate counteractions.

<span id="page-25-1"></span>**[RS\_TS\_00026] The Implementation of Time Synchronization shall provide to the**

*Description:* The Implementation of Time Synchronization shall provide a different and specific API for each type of Time Base Resource.

26 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

- Errors during customer / provider call

**customers a specific API per type of Time Base Resource**

The Implementation of Time Synchronization shall provide fault detection

Part of the vehicle dynamic subsystem must guarantee a concurrent execution of their distributed functionality. If a synchronization loss is detected, the

The customer will be provided with a specific API which sets the boundaries of the possible interaction with the Time Base according to its type of Time Base Resource. In this way, the customer cannot try to interact with the Time Base as if it were i.e. a Master Time Base, when it is actually a Slave Time Base.

**detection mechanisms**

d

*Description:*

*Rationale:*

*Use Case: Supporting Material:*

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

*AppliesTo:* CP, AP

*Dependencies:* –

*AppliesTo:* CP, AP

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

<span id="page-26-1"></span>**[RS\_TS\_00037] The configuration of the Time Synchronization implementation**

The configuration of Time Synchronization Implementation shall allow the interaction with different types of customers. The Synchronized Time-Base Manager is a service that should provide a time base (if requested) in such a

1. it triggers interfaced SW-C and BSW (this functionality is currently limited to

The customer shall have the possibility to choose the desired interaction with

2. it provides the time base on demand when the customer asks for it

3. it notifies customers on time base related events

<span id="page-26-0"></span>**[RS\_TS\_00029] The configuration of the Time Synchronization implementation**

Per supported Time Base the configuration of the Time Synchronization Implementation shall allow to enable / disable the functionality of a (vehicle

wide) Time Master with respect to Global Time Synchronization.

27 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

**shall allow the implementation to behave as a (vehicle wide) Time Master**

*Rationale:* Support of specific communication port role in a given Time Domain.

the Synchronized Time-Base Manager.

**shall allow the interaction with different types of customers** d

OS Schedule Tables)

*Description:*

*Use Case: Supporting Material:*

c

d

c

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

*Dependencies:* –

*AppliesTo:* CP

way :

–

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

<span id="page-27-1"></span>**[RS\_TS\_00030] The configuration of the Time Synchronization implementation**

**[RS\_TS\_00031] The configuration of the Time Synchronization implementation**

forward the Time Base information from the slave to the master.

<span id="page-27-0"></span>**[RS\_TS\_00032] The Implementation of Time Synchronization shall trigger regis-**

5

28 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

If OS is configured as triggered customer, the Synchronized Time-Base Manager shall periodically synchronize the corresponding schedule table(s) to

*Rationale:* Support of specific communication port role in a given Time Domain.

If configured as Time Gateway, the TBM shall route Time Base information from one vehicle network to another one. That means, the a Time Sync Module on one vehicle network is configured as slave and another Time Sync Module on the other network is configured as master. The Time Base Manager shall

Per supported Time Base the configuration of the Time Synchronization Implementation shall allow to enable / disable the functionality of a Time Slave

**shall allow the implementation to behave as a Time Slave**

with respect to Global Time Synchronization. *Rationale:* Support of specific communication port role in a given Time Domain.

**shall allow the implementation to behave as a Time Gateway** d

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

–

*Upstream requirements:* [RS\\_Main\\_00512,](#page-49-1) [RS\\_Main\\_00400](#page-49-3)

the configured Time Bases.

*Rationale:* Allows Global Time Base adjustment

d

c

*Description:*

*Use Case: Supporting Material:*

*Description:*

*Use Case: Supporting Material:*

c

d

*Dependencies:* –

**tered customers**

*Description:*

*Dependencies:* –

*AppliesTo:* CP, AP

*Dependencies:* –

*AppliesTo:* CP, AP

4

<span id="page-28-0"></span>**[RS\_TS\_00033] The Implementation of Time Synchronization shall use a time**

*Rationale:* Time Base harmonization between all buses regarding design of Global / Local

<span id="page-28-1"></span>**[RS\_TS\_00034] The Implementation of Time Synchronization shall provide mea-**

5

29 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

data for Time Slaves and Time Masters.

and allows for a resolution of 1ns.

adjusts the time value as needed.

for the seconds part of the time.

Time Base.

–

**surement data to the application**

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

The Implementation of Time Synchronization shall use independently of the Timesync modules the same time format, which is compatible to IEEE 802.1AS

**Note:** The actual resolution of the time value for a Time Base depends on the Timesync module capabilities. The Implementation of Time Synchronization

**Note:** Some Timesync modules transmit time formats with 4 instead of 6 bytes

To allow detailed comparison of a Local Time Base to the corresponding Global Time Base, TS shall provide a recording mechanism of Time Base relevant

*Use Case: Supporting Material:*

c

d

*Description:*

*Use Case: Supporting Material:*

c

d

*Description:*

*Rationale:* – *Dependencies:* –

*Dependencies:* –

*AppliesTo:* CP

*AppliesTo:* CP

–

**format with a resolution of 1 ns**

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

4

<span id="page-29-0"></span>**[RS\_TS\_00035] The Implementation of Time Synchronization shall provide a sys-**

*Rationale:* A Synchronized Time is required by customers in application and in the BSW.

*Use Case:* An application SW-C wants to get informed about the current value of a Time

<span id="page-29-1"></span>**[RS\_TS\_00036] The Implementation of Time Synchronization shall provide a bus**

of Time Synchronization adjusts the time value properly. *Rationale:* Hide bus / physical layer specific details to decouple application/ customers

5

30 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

The Implementation of Time Synchronization shall provide a bus independent customer interface and time format. The resolution of the received Time Base might be vary depending on the origin bus. In such cases, the Implementation

• Monitoring of raw timing data for Time Validation

precision of Time Bases

• During development measurement support is required to validate the

The Synchronized Time-Base Manager shall be located in the AUTOSAR Service Layer and provide its services to customers in the application and in the BSW. It provides its services via a Standardized AUTOSAR Interface to customers in the application and via a standardized C-API to customers in the

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*AppliesTo:* CP

c

d

c

d

–

**tem service interface to applications**

BSW.

Base

–

**independent customer interface**

–

*Upstream requirements:* [RS\\_Main\\_00512,](#page-49-1) [RS\\_Main\\_00400](#page-49-3)

from the lower layers

*Upstream requirements:* [RS\\_Main\\_00512,](#page-49-1) [RS\\_Main\\_00060](#page-49-2)

*AppliesTo:* CP, AP

4

<span id="page-30-1"></span>**[RS\_TS\_00038] The Implementation of Time Synchronization shall copy Time**

<span id="page-30-0"></span>**[RS\_TS\_00039] The implementation of Time Synchronization shall provide Freshness Value (FV) to TSP modules required to secure the time information**

TSP modules for the FV communication between them.

*Use Case:* Addition of FV to Integrity Check Value (ICV) calculation secures the time

31 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

The implementation of Time Synchronization module shall allow the Time Synchronization Provider (TSP) modules to have access to FV managed by

Separation of concerns: The implementation of Time Synchronization module does not manage the FV. It provisions required interfaces to FVM SWC and

Time Base to a Destination Time Base.

Freshness Value Manager (FVM) SWC.

information against the replay attacks.

*Rationale:* Copying Time Bases without loss of precision.

*Use Case:* Reverse Time Synchronization, Local Fallback

For Synchronized Time Bases, the Time Synchronization shall upon user request copy Time Base information (time value, User Data, ...) from a Source

*AppliesTo:* CP

**Base information upon user request** *Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

*Upstream requirements:* [RS\\_Main\\_00510](#page-49-4)

–

c

d

c

d

c

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

*Dependencies:* –

*AppliesTo:* CP, AP

<span id="page-31-0"></span>**[RS\_TS\_00040] Monitoring of the Synchronization Process Monitoring**

Integrity level needs typically to be at least ASIL B.

Integrity level needs typically to be at least ASIL B

32 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

The Time Synchronization implementation shall monitor the synchronization process with integrity and report detected faults in the time synchronization

The Time Synchronization implementation shall monitor the progression of Global Time with integrity and report detected faults in time progression.

*Upstream requirements:* [RS\\_Main\\_00010,](#page-49-5) [RS\\_Main\\_00512](#page-49-1)

Additional information:

ISO 26262; IEEE 802.1AS

<span id="page-31-1"></span>**[RS\_TS\_00041] Global Time Progress Monitoring** *Upstream requirements:* [RS\\_Main\\_00010,](#page-49-5) [RS\\_Main\\_00512](#page-49-1)

Additional information:

ISO 26262

process.

*Status:* DRAFT

d

c

d

c

*Description:*

*Rationale:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

*Description:*

*Rationale:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

<span id="page-32-0"></span>**[RS\_TS\_00042] Continuous Time Progression Assurance in Error Cases**

<span id="page-32-1"></span>**[RS\_TS\_00043] Providing Relevant Information to SWCs/Adaptive Applications**

The Time Synchronization implementation shall provide.

Integrity level needs typically to be at least ASIL B.

33 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

of the validated Time Base atomically to SWCs/Applications with integrity.

*Upstream requirements:* [RS\\_Main\\_00400,](#page-49-3) [RS\\_Main\\_00060,](#page-49-2) [RS\\_Main\\_00030](#page-49-6)

• information on the integrity • and the synchronized time

Additional information:

ISO 26262

If a fault in time synchronization or progression of a validated Time Base has been detected, then the Time Synchronization implementation shall switch-over to a fallback Time Base that is able to continue extrapolating the validated Time

*Upstream requirements:* [RS\\_Main\\_00030,](#page-49-6) [RS\\_Main\\_00512](#page-49-1)

Base seamlessly.

IEEE 802.1AS

d

c

d

*Description:*

*Rationale:*

*Use Case: Supporting Material:*

c

*Dependencies:* –

*AppliesTo:* CP, AP

*Description:*

*Rationale:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

<span id="page-33-0"></span>**5.2.2 Time Synchronization over Ethernet**

**Synchronization transmission**

d

c

d

c

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

<span id="page-33-1"></span>**[RS\_TS\_20047] The Timesync over Ethernet module shall trigger Time Base**

<span id="page-33-2"></span>**[RS\_TS\_20048] The Timesync over Ethernet module shall support IEEE 802.1AS**

34 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

The Timesync over Ethernet module shall support IEEE 802.1AS [6], chapter 11 in terms of Sync, Follow\_Up (time synchronization) and Pdelay\_Req, Pdelay\_Resp, Pdelay\_Resp\_Follow\_Up (delay measurement) as well as AUTOSAR extensions belonging to the Addressing scheme and message

Synchronization protocol sequence:

• Immediate triggering on demand

• Cyclic triggering

*Rationale:* Time Synchronization protocol.

–

**as well as AUTOSAR extensions**

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

format. *Rationale:* Time Synchronization protocol.

–

If configured as Time Master for a time base the Timesync over Ethernet module shall support two ways to trigger the transmission of the Time

<span id="page-34-1"></span>**[RS\_TS\_20069] The TimeSync over Ethernet module shall provide read / write**

Per supported Synchronized Time Base the Time Synchronization Implementation shall provide read / write access to bus protocol specific

*Rationale:* Some applications require access to protocol specific parameter.

*Use Case:* Applications running RTP with IEEE 1733 require access to IEEE 802.1as

<span id="page-34-0"></span>**[RS\_TS\_20066] The Timesync over Ethernet module shall support measuring the**

delay using the IEEE 802.1AS peer-to-peer delay mechanism.

35 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

The Timesync over Ethernet module shall support measuring the peer-to-peer

The Timesync over Ethernet module shall set the peer-to-peer delay to a static

• which shall be used if the peer-to-peer delay mechanism is not used, • or which shall be used as an initial value in case the IEEE 802.1AS

**peer-to-peer delay using the IEEE 802.1AS peer-to-peer delay mechanism.**

peer-to-peer delay mechanism is used

**access to bus protocol specific parameters**

parameters.

protocol parameters.

(configurable) value,

*Rationale:* Time Synchronization protocol.

–

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Use Case: Supporting Material:*

c

*Dependencies:* –

*AppliesTo:* CP, AP

*Dependencies:* –

*AppliesTo:* CP

<span id="page-35-0"></span>**[RS\_TS\_20051] The Timesync over Ethernet module shall detect and handle**

<span id="page-35-1"></span>**[RS\_TS\_20052] The configuration of the Time Synchronization over Ethernet**

<span id="page-35-2"></span>**[RS\_TS\_20053] The configuration of the Time Synchronization over Ethernet**

5

36 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

Per supported Time Domain the Implementation of the Time Synchronization configuration shall allow to enable / disable the functionality of a Time Slave

Per supported Time Domain the configuration of the Time Synchronization Implementation shall allow to enable / disable the functionality of a Time Master

synchronization protocol / communication (e.g. Transceiver Link State Lost).

*Description:* The Timesync over Ethernet module shall detect and handle errors in

*Rationale:* Error handling / detection for synchronization protocol.

**module shall allow the module to work as a Time Master**

**module shall allow the module to work as a Time Slave**

with respect to Global Time Synchronization. *Rationale:* Support of specific communication port role in a given Time Domain.

with respect to Global Time Synchronization. *Rationale:* Support of specific communication port role in a given Time Domain.

**errors in synchronization protocol / communication**

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

d

c

d

c

d

*Description:*

*Dependencies:* –

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

*Dependencies:* –

*AppliesTo:* CP, AP

*Use Case: Supporting Material:*

4

**[RS\_TS\_20054] The Implementation of the Time Synchronization shall evaluate**

<span id="page-36-0"></span>**[RS\_TS\_20058] The Timesync over Ethernet module shall provide the precision**

*Description:* The Timesync over Ethernet module shall capture and provide measurement

37 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

*Rationale:* Allow detailed analysis of the Time Synchronization mechanisms

data for Time Synchronization relevant parameters (e.g. Link Delay).

module shall evaluate and propagate Time Gateway relevant information.

*Description:* If configured as part of a Time Gateway, the Ethernet Time Synchronization

*Rationale:* Support of specific communication port role in a given Time Domain.

*Use Case: Supporting Material:*

c

c

d

c

–

–

**of Synchronized Time Bases**

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

**and propagate Time Gateway relevant information** d

*AppliesTo:* CP, AP

*Dependencies:* –

*AppliesTo:* CP

*Dependencies:* –

*AppliesTo:* CP, AP

*Use Case: Supporting Material:*

*Use Case: Supporting Material:*

<span id="page-37-0"></span>**[RS\_TS\_20059] The Timesync over Ethernet module shall access all communi-**

Ethernet Controller, all Ports of local and external Switches.

<span id="page-37-1"></span>**[RS\_TS\_20060] The Timesync over Ethernet module shall provide a Time Base**

<span id="page-37-2"></span>**[RS\_TS\_20061] The Timesync over Ethernet module shall support means to pro-**

5

38 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

The Timesync over Ethernet module shall support means (e.g. sequence counter, CRC) to protect the Time Synchronization protocol against corruption

Synchronization to update the Local Time Base.

*Rationale:* Synchronization of Local Time Base to Global Time Base.

If configured as Time Slave, the Timesync over Ethernet module shall provide a Time Base after reception of a valid protocol information (Sync + Follow\_Up message). This time base is forwarded to the Implementation of Time

*Rationale:* Allow detailed calculation along to a HW passage of Time Synchronization

The Timesync over Ethernet module shall access Time Synchronization relevant data belonging to each communication port. This includes the local

**cation ports belonging to Time Synchronization** *Upstream requirements:* [RS\\_Main\\_00512,](#page-49-1) [RS\\_Main\\_00400](#page-49-3)

messages.

**after reception of a valid protocol information**

*Upstream requirements:* [RS\\_Main\\_00512,](#page-49-1) [RS\\_Main\\_00400](#page-49-3)

–

d

c

d

c

d

*Description:*

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

–

**tect the Time Synchronization protocol** *Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

of the time information.

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

4

<span id="page-38-0"></span>**[RS\_TS\_20062] The Timesync over Ethernet module shall support user specific**

<span id="page-38-1"></span>**[RS\_TS\_20071] The Timesync over Ethernet module shall enable time synchro-**

39 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

The Timesync over Ethernet module shall enable time synchronization on peer-to-peer topologies as originally targeted by 802.1AS as well as on multidrop topologies (e.g. 10BASE-T1S) which are relevant in the automotive

The Ethernet Time Synchronization Provider module shall support transmission / reception of user specific data via the time measurement and synchronization

**data within the time measurement and synchronization protocol**

*Upstream requirements:* [RS\\_Main\\_00512,](#page-49-1) [RS\\_Main\\_00400](#page-49-3)

protocol.

–

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

sector

–

*Rationale:* Allows usage of user specific data.

**nization on peer-to-peer and multidrop topologies**

*Rationale:* Detection of wrong protocol sequences and data.

*Dependencies:* –

*AppliesTo:* CP, AP

–

*Use Case: Supporting Material:*

c

d

c

d

c

*Description:*

*Use Case: Supporting Material:*

*Rationale:* – *Dependencies:* –

*AppliesTo:* CP, AP

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

<span id="page-39-0"></span>**[RS\_TS\_20072] The Timesync over Ethernet module shall support means to se-**

Integrity and authenticity failure of the global time results into

These impacts reduce the vehicle availability / robustness.

*Description:* A Time Slave of the Timesync over Ethernet protocol shall calculate the rate ratio of the local clock to the Time Master's clock. *Rationale:* Accurate syntonization/synchronization of the local clock to master clock

• chapter 10.2.4.6 "neighborRateRatio",

• chapter 11.2.15.2.3 "computePdelayRateRatio"

• and chapter 11.4.4.3.6 "cumulativeScaledRateOffset"

40 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

The Timesync over Ethernet module shall support the means to secure the Time Synchronization protocol against manipulation of the time information

• Protection of authenticity and integrity of the time information on Ethernet

• Detection and Reporting of unauthentic and tampered time information on

**cure the Time Synchronization protocol** *Upstream requirements:* [RS\\_Main\\_00510](#page-49-4)

(integrity, authenticity).

• Accuracy degradation

• False time

bus.

–

<span id="page-39-1"></span>**[RS\_TS\_20075] Rate Ratio Calculation** *Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

Ethernet bus.

[\[3,](#page-50-3) IEEE 802.1 AS]

d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

d

c

*Dependencies:* –

*AppliesTo:* CP, AP

*Dependencies:* –

*AppliesTo:* CP, AP

*Use Case:*

*Supporting Material:*

<span id="page-40-0"></span>**5.2.3 Time Synchronization over CAN**

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

protocol sequence: • Cyclic triggering

**after reception of a valid Timesync/TS messages** *Upstream requirements:* [RS\\_Main\\_00512,](#page-49-1) [RS\\_Main\\_00400](#page-49-3)

Time Base.

–

*Rationale:* Time Synchronization protocol.

–

• Immediate triggering on demand

*Rationale:* Synchronization of Local Time Base to Global Time Base

**chronization transmission**

d

c

d

c

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP

<span id="page-40-2"></span>**[RS\_TS\_20031] The Timesync over CAN module shall trigger Time Base Syn-**

<span id="page-40-1"></span>**[RS\_TS\_20032] The Timesync over CAN module shall provide the Time Base**

41 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

If configured as Time Slave, the Timesync over CAN module shall provide the Time Base after reception of valid Timesync/TS mesages. This Time Base is forwarded to the Implementation of Time Synchronization to update the Local

If configured as Time Master for a Time Base the Timesync over CAN module shall support two ways to trigger the transmission of the Time Synchronization

<span id="page-41-0"></span>**[RS\_TS\_20033] The Timesync over CAN module shall support means to protect**

<span id="page-41-1"></span>**[RS\_TS\_20034] The Timesync over CAN module shall detect and handle timeout**

protocol for timeout and integrity (e.g. sequence counter, CRC).

<span id="page-41-2"></span>**[RS\_TS\_20035] The Timesync over CAN module shall support a protocol for**

5

42 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

The Timesync over CAN module shall support a protocol for precise time measurement and synchronization over CAN, which is made up of a sequence of a SYNC (synchronization) and a FUP (follow-up) message to achieve higher

*Description:* The Timesync over CAN module shall monitor the Time Synchronization

*Rationale:* Error handling / detection for Time Synchronization protocol

**precise time measurement and synchronization over CAN**

The Timesync over CAN module shall support means (e.g. sequence counter, CRC) to protect the Time Synchronization protocol against corruption of the

**the Time synchronization protocol** *Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

precision.

*Rationale:* Basic Time Synchronization mechanism.

time information.

*Rationale:* Detection of wrong protocol sequences and data.

**and integrity errors in the Time Synchronization protocol**

d

c

d

c

d

*Description:*

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP

*Dependencies:* –

*AppliesTo:* CP

*Use Case: Supporting Material:*

4

<span id="page-42-0"></span>**[RS\_TS\_20037] The Timesync over CAN module shall support user specific data**

*Description:* The Timesync over CAN module shall support transmission / reception of user

<span id="page-42-1"></span>**[RS\_TS\_20038] The Timesync over CAN module configuration shall allow the Implementation of Time Synchronization for CAN to support different roles for a**

Synchronization for CAN to fulfill 3 different roles:

*Rationale:* Support of specific communication port role in a given Time Domain.

43 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

- Time Master - Time Slave - Time Gateway

functionality is enabled / disabled

The CAN Timesync/TS configuration shall allow the Implementation of Time

with respect to Global (vehicle wide) Time synchronization. In each role specific

specific data via the time measurement and synchronization protocol.

**within the time measurement and synchronization protocol**

*Dependencies:* –

*AppliesTo:* CP

*Dependencies:* –

*AppliesTo:* CP

*Use Case: Supporting Material:*

**Time Base**

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP

–

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

*Rationale:* Allows usage of user specific data.

*Use Case: Supporting Material:*

c

d

c

d

c

<span id="page-43-1"></span>**[RS\_TS\_20068] The Timesync over CAN module shall support classic CAN and**

<span id="page-43-2"></span>**[RS\_TS\_20070] The Timesync over CAN module shall support hardware and soft-**

*Description:* The Timesync over CAN module shall support time synchronization with and without hardware timestamping support by the CAN hardware.

hardware supports hardware timestamping.

*Rationale:* Hardware timestamping increases precision of the Global Time, but not all CAN

<span id="page-43-0"></span>**[RS\_TS\_20073] The Timesync over CAN module shall support means to secure**

5

44 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

The Timesync over CAN module shall support the means to secure the Time Synchronization protocol against manipulation of the time information (integrity,

The Timesync over CAN module shall use message formats for classic CAN and extended message formats for CAN FD which allows to transmit more than

**CAN FD**

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP

**ware timestamping**

*Dependencies:* –

*AppliesTo:* CP

*Supporting Material:*

*Description:*

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

*Use Case:* Time Synchronization over CAN

authenticity).

**the Time Synchronization protocol** *Upstream requirements:* [RS\\_Main\\_00510](#page-49-4)

CIA 603 standard

d

c

d

c

d

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

8 bytes in a CAN frame.

*Rationale:* Optimization for CAN FD by using longer CAN messages.

4

These impacts reduce the vehicle availability / robustness.

<span id="page-44-1"></span>**[RS\_TS\_20039] The Timesync over FlexRay module shall trigger Time Base Syn-**

45 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

Synchronization protocol sequence:

• Immediate triggering on demand

• Cyclic triggering

*Rationale:* Time Synchronization protocol.

–

If configured as Time Master for a Time Base the Timesync over FlexRay module shall support two ways to trigger the transmission of the Time

• Protection of authenticity and integrity of the time information on CAN bus. • Detection and Reporting of unauthentic and tampered time information on

Integrity and authenticity failure of the global time results into

*Rationale:*

*Use Case:*

*Supporting Material:*

c

d

c

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP

*Dependencies:* –

*AppliesTo:* CP

**chronization transmission**

• False time

CAN bus.

<span id="page-44-0"></span>**5.2.4 Time Synchronization over FlexRay**

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

• Accuracy degradation

<span id="page-45-0"></span>**[RS\_TS\_20040] The Timesync over FlexRay module shall provide a Time Base**

<span id="page-45-1"></span>**[RS\_TS\_20041] The Timesync over FlexRay module shall support means to pro-**

<span id="page-45-2"></span>**[RS\_TS\_20042] The Timesync over FlexRay module shall detect and handle time-**

*Description:* The Timesync over FlexRay module shall monitor the Time Synchronization

5

46 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

protocol for timeout and integrity (e.g. sequence counter, CRC).

**out and integrity errors in the Time Synchronization protocol**

*Rationale:* Error handling / detection for synchronization protocol

The Timesync over FlexRay module shall support means (e.g. sequence counter, CRC) to protect the Time Synchronization protocol against corruption

If configured as Time Slave, the Timesync over FlexRay module shall provide a Time Base after reception of a valid protocol information (SYNC message). This Time Base is forwarded to the Implementation of Time Synchronization to

**after reception of a valid protocol information**

d

c

d

c

d

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP

–

**tect the Time Synchronization protocol** *Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

of the time information. *Rationale:* Detection of wrong protocol sequences and data.

*Upstream requirements:* [RS\\_Main\\_00512,](#page-49-1) [RS\\_Main\\_00400](#page-49-3)

update the Local Time Base.

*Rationale:* Synchronization of Local Time Base to Global Time Base

4

<span id="page-46-1"></span>**[RS\_TS\_20043] The Timesync over FlexRay module shall support a protocol for**

<span id="page-46-0"></span>**[RS\_TS\_20045] The Timesync over FlexRay module shall support user specific**

*Description:* The Timesync over FlexRay module shall support transmission / reception of

47 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

user specific data via the time measurement and synchronization protocol.

**data within the time measurement and synchronization protocol**

sequence of SYNC (synchronization) messages.

The Timesync over FlexRay module shall support a protocol for precise time measurement and synchronization over FlexRay, which is made up of a

**precise time measurement and synchronization over FlexRay**

*Rationale:* Basic Time Synchronization mechanism.

*Upstream requirements:* [RS\\_Main\\_00512,](#page-49-1) [RS\\_Main\\_00400](#page-49-3)

*Rationale:* Allows usage of user specific data.

–

*Dependencies:* –

*AppliesTo:* CP

–

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

*Use Case: Supporting Material:*

c

d

c

d

c

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP

*Dependencies:* –

*AppliesTo:* CP

*Use Case: Supporting Material:*

<span id="page-47-1"></span>**[RS\_TS\_20046] The configuration for Time synchronization over FlexRay shall allow the FlexRay Time Synchronization module to support different roles for a**

- Time Master - Time Slave - Time Gateway

*Rationale:* Support of specific communication port role in a given Time Domain.

<span id="page-47-0"></span>**[RS\_TS\_20074] The Timesync over FlexRay module shall support means to se-**

Integrity and authenticity failure of the global time results into

These impacts reduce the vehicle availability / robustness.

48 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

The Timesync over FlexRay module shall support the means to secure the Time Synchronization protocol against manipulation of the time information

• Protection of authenticity and integrity of the time information on FlexRay

• Detection and Reporting of unauthentic and tampered time information on

functionality is enabled / disabled.

The configuration for Time synchronization over FlexRay shall allow the Implementation of Time Synchronization to fulfill 3 different roles:

with respect to Global (vehicle wide) Time synchronization. In each role specific

**Time Base**

*Description:*

*Use Case: Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP

d

c

d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*AppliesTo:* CP

*Upstream requirements:* [RS\\_Main\\_00512](#page-49-1)

–

**cure the Time Synchronization protocol** *Upstream requirements:* [RS\\_Main\\_00510](#page-49-4)

(integrity, authenticity).

• Accuracy degradation

• False time

bus.

–

FlexRay bus.

<span id="page-48-0"></span>**5.3 Non-Functional Requirements (Qualities)**

furthermore possible.

from the lower layers.

*Upstream requirements:* [RS\\_Main\\_00060](#page-49-2)

–

*AppliesTo:* CP, AP

d

*Description:*

*Use Case: Supporting Material:*

c

<span id="page-48-1"></span>**[RS\_TS\_00027] The TS shall provide a bus independent customer interface**

bus. In such cases, the TS adjusts the time value property.

*Rationale:* Hide bus / physical layer specific details to decouple applicaiton / customers

*Dependencies:* The TSP modules will do the conversion to a bus independent time format.

49 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

The TS shall provide a bus independent customer interface and time format. The resolution of the received Time Base might vary depending on the origin

If the ECU HW is configured as Time Master, reading the Time Base value is

[\[RS\\_TS\\_00005\]](#page-18-0) [\[RS\\_TS\\_00010\]](#page-20-0) [\[RS\\_TS\\_00011\]](#page-20-1) [\[RS\\_TS\\_00014\]](#page-21-0) [\[RS\\_TS\\_00015\]](#page-21-1) [\[RS\\_TS\\_00021\]](#page-24-0) [\[RS\\_TS\\_00027\]](#page-48-1) [\[RS\\_TS\\_00035\]](#page-29-0) [\[RS\\_TS\\_00043\]](#page-32-1)

[\[RS\\_TS\\_00006\]](#page-18-1) [\[RS\\_TS\\_00010\]](#page-20-0) [\[RS\\_TS\\_00011\]](#page-20-1) [\[RS\\_TS\\_00014\]](#page-21-0) [\[RS\\_TS\\_00015\]](#page-21-1) [\[RS\\_TS\\_00032\]](#page-27-0) [\[RS\\_TS\\_00036\]](#page-29-1) [\[RS\\_TS\\_00043\]](#page-32-1) [\[RS\\_TS\\_20032\]](#page-40-1) [\[RS\\_TS\\_20040\]](#page-45-0) [\[RS\\_TS\\_20045\]](#page-46-0) [\[RS\\_TS\\_20059\]](#page-37-0)

[\[RS\\_TS\\_20072\]](#page-39-0) [\[RS\\_TS\\_20073\]](#page-43-0) [\[RS\\_TS\\_20074\]](#page-47-0)

[\[RS\\_TS\\_00002\]](#page-16-4) [\[RS\\_TS\\_00003\]](#page-17-0) [\[RS\\_TS\\_00004\]](#page-17-1) [\[RS\\_TS\\_00005\]](#page-18-0) [\[RS\\_TS\\_00006\]](#page-18-1) [\[RS\\_TS\\_00007\]](#page-19-0) [\[RS\\_TS\\_00008\]](#page-19-1) [\[RS\\_TS\\_00009\]](#page-20-2) [\[RS\\_TS\\_00010\]](#page-20-0) [\[RS\\_TS\\_00011\]](#page-20-1) [\[RS\\_TS\\_00014\]](#page-21-0) [\[RS\\_TS\\_00015\]](#page-21-1) [\[RS\\_TS\\_00016\]](#page-22-0) [\[RS\\_TS\\_00017\]](#page-22-1) [\[RS\\_TS\\_00018\]](#page-23-0) [\[RS\\_TS\\_00019\]](#page-23-1) [\[RS\\_TS\\_00021\]](#page-24-0) [\[RS\\_TS\\_00024\]](#page-24-1) [\[RS\\_TS\\_00025\]](#page-25-0) [\[RS\\_TS\\_00026\]](#page-25-1) [\[RS\\_TS\\_00029\]](#page-26-0) [\[RS\\_TS\\_00030\]](#page-27-1) [\[RS\\_TS\\_00032\]](#page-27-0) [\[RS\\_TS\\_00033\]](#page-28-0) [\[RS\\_TS\\_00034\]](#page-28-1) [\[RS\\_TS\\_00035\]](#page-29-0) [\[RS\\_TS\\_00036\]](#page-29-1) [\[RS\\_TS\\_00038\]](#page-30-1) [\[RS\\_TS\\_00040\]](#page-31-0) [\[RS\\_TS\\_00041\]](#page-31-1) [\[RS\\_TS\\_00042\]](#page-32-0) [\[RS\\_TS\\_20031\]](#page-40-2) [\[RS\\_TS\\_20032\]](#page-40-1) [\[RS\\_TS\\_20033\]](#page-41-0) [\[RS\\_TS\\_20034\]](#page-41-1) [\[RS\\_TS\\_20035\]](#page-41-2) [\[RS\\_TS\\_20037\]](#page-42-0) [\[RS\\_TS\\_20038\]](#page-42-1) [\[RS\\_TS\\_20039\]](#page-44-1) [\[RS\\_TS\\_20040\]](#page-45-0) [\[RS\\_TS\\_20041\]](#page-45-1) [\[RS\\_TS\\_20042\]](#page-45-2) [\[RS\\_TS\\_20043\]](#page-46-1) [\[RS\\_TS\\_20045\]](#page-46-0) [\[RS\\_TS\\_20046\]](#page-47-1) [\[RS\\_TS\\_20047\]](#page-33-1) [\[RS\\_TS\\_20048\]](#page-33-2) [\[RS\\_TS\\_20051\]](#page-35-0) [\[RS\\_TS\\_20052\]](#page-35-1) [\[RS\\_TS\\_20053\]](#page-35-2) [\[RS\\_TS\\_20058\]](#page-36-0) [\[RS\\_TS\\_20059\]](#page-37-0) [\[RS\\_TS\\_20060\]](#page-37-1) [\[RS\\_TS\\_20061\]](#page-37-2) [\[RS\\_TS\\_20062\]](#page-38-0) [\[RS\\_TS\\_20066\]](#page-34-0) [\[RS\\_TS\\_20068\]](#page-43-1) [\[RS\\_TS\\_20069\]](#page-34-1) [\[RS\\_TS\\_20070\]](#page-43-2) [\[RS\\_TS\\_20071\]](#page-38-1)

[\[RS\\_TS\\_20060\]](#page-37-1) [\[RS\\_TS\\_20062\]](#page-38-0)

[\[RS\\_TS\\_20075\]](#page-39-1)

<span id="page-49-0"></span>**6 Requirements Tracing**

<span id="page-49-2"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-49-3"></span>**[RS\_Main\_00400]** AUTOSAR shall provide a layered

<span id="page-49-1"></span>**[RS\_Main\_00512]** AUTOSAR shall support time

**Requirement Description Satisfied by**

Communication Interface

software architecture

synchronization

<span id="page-49-6"></span><span id="page-49-5"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_TS\\_00040\]](#page-31-0) [\[RS\\_TS\\_00041\]](#page-31-1) **[RS\_Main\_00030]** Safety Related Process Support [\[RS\\_TS\\_00042\]](#page-32-0) [\[RS\\_TS\\_00043\]](#page-32-1)

of these.

The following table references the features specified in [\[4\]](#page-50-4) and links to the fulfillments

<span id="page-49-4"></span>**[RS\_Main\_00510]** Secure Onboard Communication [\[RS\\_TS\\_00014\]](#page-21-0) [\[RS\\_TS\\_00015\]](#page-21-1) [\[RS\\_TS\\_00039\]](#page-30-0)

**Table 6.1: Requirements Tracing**

50 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

<span id="page-50-0"></span>**7 References**

<span id="page-50-2"></span>[2] Glossary

<span id="page-50-1"></span>[1] Standardization Template

<span id="page-50-4"></span><span id="page-50-3"></span>[3] IEEE Std 802.1AS-2011

AUTOSAR\_FO\_RS\_Main

[4] Main Requirements

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_TPS\_StandardizationTemplate

51 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-51-1"></span>**A.1 Change History of this document according to AUTOSAR Re-**

User Data propagated via the TSP modules.

User Data propagated via the TSP modules.

the interaction with different types of customers

[\[RS\\_TS\\_20068\]](#page-43-1) The Timesync over CAN module shall support classic CAN and CAN FD

**Table A.1: Changed Requirements in R24-11**

52 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

Synchronization protocol

Synchronization protocol

Synchronization protocol

(FV) to TSP modules required to secure the time information

The Implementation of Time Synchronization shall allow customers to read

The Implementation of Time Synchronization shall allow customers to set

The configuration of the Time Synchronization implementation shall allow

The implementation of Time Synchronization shall provide Freshness Value

The Timesync over Ethernet module shall support means to secure the Time

The Timesync over FlexRay module shall support means to secure the Time

The Timesync over CAN module shall support means to secure the Time

specification items do not appear as hyperlinks in the document.

<span id="page-51-0"></span>**A Change History**

**lease R24-11**

**Number Heading**

[\[RS\\_TS\\_00014\]](#page-21-0)

[\[RS\\_TS\\_00015\]](#page-21-1)

[\[RS\\_TS\\_00037\]](#page-26-1)

[\[RS\\_TS\\_00039\]](#page-30-0)

[\[RS\\_TS\\_20072\]](#page-39-0)

[\[RS\\_TS\\_20073\]](#page-43-0)

[\[RS\\_TS\\_20074\]](#page-47-0)

none

<span id="page-51-2"></span>**A.1.1 Added Requirements in R24-11**

<span id="page-51-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-52-0"></span>**A.1.3 Deleted Requirements in R24-11**

Bases

[RS\_TS\_00012] The Implementation of Time Synchronization shall allow customers and TSP modules to read the offset value of an Offset Time Base

[RS\_TS\_00013] The Implementation of Time Synchronization shall allow the customers and

[RS\_TS\_20036] The Timesync over CAN module shall use the time measurement and

[RS\_TS\_20044] The Timesync over FlexRay module shall use the time measurement and

**Table A.2: Deleted Requirements in R24-11**

53 of 53 Document ID 906: AUTOSAR\_FO\_RS\_TimeSync

TSP modules to set the offset value of an Offset Master Time Base

synchronization protocol to transmit and receive an offset value

synchronization protocol to transmit and receive an offset value

The Timesync over Ethernet module shall use the Time Synchronization protocol for Synchronized Time Bases to transmit and receive Offset Time

**Number Heading**

[RS\_TS\_20063]