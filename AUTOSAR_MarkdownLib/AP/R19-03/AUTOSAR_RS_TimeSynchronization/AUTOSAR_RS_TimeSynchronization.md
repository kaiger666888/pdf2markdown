Requirement on Time

Platform

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Synchronization for Adaptive

• No content changes

• Editorial changes

• Initial release

• Minor changes and bugfixes

• Minor changes and bugfixes

Document ID 879: AUTOSAR\_RS\_TimeSynchronization

**Document Title**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 879

**Document Status** Final

**Part of Standard Release** 19-03

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

1 of 16

Adaptive Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 879: AUTOSAR\_RS\_TimeSynchronization

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 16

writing from the publisher.

Adaptive Platform

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-3-1) 4

[3 Acronyms and abbreviations](#page-3-2) 4

[4 Requirements Specification](#page-3-3) 4

[5 Requirements Tracing](#page-14-0) 15

[6 References](#page-15-0) 16

— AUTOSAR CONFIDENTIAL —

Document ID 879: AUTOSAR\_RS\_TimeSynchronization

[4.1 Functional Overview](#page-3-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [4.2 Functional Requirements](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [4.3 Non-Functional Requirements \(Qualities\)](#page-13-0) . . . . . . . . . . . . . . . . . 14

**Table of Contents**

3 of 16

Adaptive Platform

The purpose of this document is to define the functional and non-functional requirements of the Time Synchronization module. The Time Synchronization module (from

The TS is located in the service layer of the AUTOSAR ECU SW Architecture as de-

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-15-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-15-1), chapter Support

The glossary below includes acronyms and abbreviations relevant to RS\_TimeSync

**Table 3.1: Acronyms and Abbreviations**

This chapter describes all requirements driving the work to define the TS Specification.

The TS itself does not provide means like network time protocols or time agreement protocols to synchronize its local Time Bases to Time Bases on other nodes. It interacts with the TSP modules to achieve such synchronization. Those modules take the role

— AUTOSAR CONFIDENTIAL —

Document ID 879: AUTOSAR\_RS\_TimeSynchronization

now referred to as TS) provides Synchronized Time Bases to its consumers.

<span id="page-3-0"></span>**1 Scope of Document**

<span id="page-3-1"></span>**2 Conventions to be used**

<span id="page-3-2"></span>**3 Acronyms and abbreviations**

that are not included in the AUTOSAR Glossary [\[2\]](#page-15-2).

TS Time Synchronization

GPT General Purpose Timer

<span id="page-3-3"></span>**4 Requirements Specification**

<span id="page-3-4"></span>**4.1 Functional Overview**

4 of 16

TSP A bus specific Time Synchronization Provider

of a Time Base Provider and support above mentioned time protocols.

**Abbreviation / Acronym: Description:**

fined in [4].

Traceability.

for Traceability.

Adaptive Platform

With the information retrieved from the TSP modules, the TS is able to synchronize its

Functional Clusters as well as Adaptive Applications which take the role of a consumer, consume the time information provided and managed by the TS by autonomously interacting with it to read the time information. Adaptive Applications, when in charge of providing time information, can also interact with the TS to update the timebase

Thus, the TS acts as time base broker by offering the consumers access to Synchronized Time Bases. By doing so, the TS abstracts from the "real" Time Base provider

<span id="page-4-1"></span>**[RS\_TS\_00001] The configuration shall allow the TS module to support different**

*Description:* The TS configuration shall allow the TS to fulfill different roles (i.e. Time Master, Time Slave) with respect to Global (vehicle wide) TS.

<span id="page-4-2"></span>**[RS\_TS\_00002] The TS instance, independently of the Role it is acting as, shall**

5

— AUTOSAR CONFIDENTIAL —

The TS shall always maintain the Time Bases based on different HW clock

As an example, reference clocks to which the TS could access, could be:

The configuration depends on the capabilities of the HW and whether specific

Document ID 879: AUTOSAR\_RS\_TimeSynchronization

*Rationale:* Support of specific communication port role in a given Time Domain

mantained by the TS module according to such application's information.

Time Bases against Time Bases on other nodes.

<span id="page-4-0"></span>**4.2 Functional Requirements**

–

**always maintain its own Time Base** d

references.

\* OS counter

\* Ethernet HW clock

Role of the TS is enabled / disabled.

\* GPT

(i.e. TSP module).

**roles for a Time Base** d

*Type:* draft

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00340\)](#page-14-1)*

*Type:* draft

*Supporting Material:*

*Description:*

5 of 16

Adaptive Platform

4

Time Slave), the module is still able to provide a time value.

<span id="page-5-1"></span>**[RS\_TS\_00003] The TS shall initialize the Local Time Base with a configurable**

**[RS\_TS\_00004] The TS shall initialize the Global Time Base with a configurable**

**[RS\_TS\_00005] The TS shall allow consumers to have access to the Synchro-**

— AUTOSAR CONFIDENTIAL —

Document ID 879: AUTOSAR\_RS\_TimeSynchronization

The TS shall allow configuration of the initialization value of the Global Time

Base. The initialization value can be either:

Base. The initialization value can be either:

*Rationale:* Startup with a dedicated Time Base value. Resume of time freeze.

- a value from static configuration - a value from non-volatile memory

- a value from static configuration - a value from non-volatile memory

*Rationale:* Startup with a known default value.

–

–

- Time Base is managed by only one instance within the Global Time cluster. - Availability of time information. Even if synchronization fails on the bus (for a

The TS shall allow configuration of the initialization value of the Local Time

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00340\)](#page-14-1)*

*Type:* draft

*Dependencies:* – *Use Case:* –

<span id="page-5-2"></span>c*[\(RS\\_Main\\_00340\)](#page-14-1)*

*Type:* draft

*Dependencies:* – *Use Case:* –

<span id="page-5-0"></span>c*[\(RS\\_Main\\_00340\)](#page-14-1)*

**nized Time Base** d

6 of 16

**startup value** d

*Description:*

*Supporting Material:*

**startup value** d

*Description:*

*Supporting Material:*

–

Adaptive Platform

The TS shall allow active consumers to have access to the Synchronized Time

An Adaptive Application wants to know the current definition of time in order to perform a task in a synchronous way with other tasks of other ECUs or

The TS does not provide its own time agreement protocol / network time protocol. The TS leaves this to the TSP modules. However, for the time agreement protocol / network time protocol the TSP modules depend on time

Base. The TS shall provide an interface for consumers to access the Synchronized Time Base, i.e., to read the current time and the status of the Time Base (i.e. quality characteristics of the Time Base or Clock, like whether or not it is already externally Synchronized, if it presents leap jumps into the Future/Past, rate deviation, etc.). The consumers shall always access a

*Rationale:* The TS offers the possibility to the consumers to access the definition of time if

<span id="page-6-0"></span>**[RS\_TS\_00006] The TS shall provide time information to TSP modules** d

*Description:* The TS shall allow the "Time Synchronization Provider" modules to have access to the time information managed by the TS module.

<span id="page-6-1"></span>**[RS\_TS\_00007] The TS shall synchronize the time base of a Time Slave, on re-**

5

— AUTOSAR CONFIDENTIAL —

always be preferred against a local time.

If configured as Time Slave for a Time Base, the TS shall synchronize its Local Time Base against the Global Time provided by the TSP module each time a valid Time Base value from the latter is received. A valid global time shall

Document ID 879: AUTOSAR\_RS\_TimeSynchronization

Synchronized Time Base via the TS.

required.

–

c*[\(RS\\_Main\\_00060,](#page-14-2) [RS\\_Main\\_00340\)](#page-14-1)*

–

c*[\(RS\\_Main\\_00400,](#page-14-3) [RS\\_Main\\_00340\)](#page-14-1)*

**ception of a Time Master value** d

*Type:* draft

*Description:*

7 of 16

Software Components.

Separation of concerns:

information managed by the TS.

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Description:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case: Supporting Material:*

Adaptive Platform

4

<span id="page-7-2"></span>**[RS\_TS\_00009] The TS shall maintain the synchronization status of a Time Base**

The TS shall maintain the synchronization status of a Time Base

jumps into the Future/Past, whether or not has the time base been synchronized against an external source, daylight settings, etc.

**[RS\_TS\_00010] The TS shall allow consumer on Master side to set the Global**

*Description:* If configured as Time Master the TS shall allow the consumer to set the Global

<span id="page-7-1"></span>**[RS\_TS\_00011] The TS shall allow consumers on Master side to trigger time**

— AUTOSAR CONFIDENTIAL —

Document ID 879: AUTOSAR\_RS\_TimeSynchronization

autonomously. Synchronization status refer to the information regarding leap

*Rationale:* Rapid time synchronization and correction

*Dependencies:* –

c*[\(RS\\_Main\\_00340\)](#page-14-1)*

*Type:* draft

*Dependencies:* –

<span id="page-7-0"></span>c*[\(RS\\_Main\\_00340\)](#page-14-1)*

*Type:* draft

*Dependencies:* –

*Use Case: Supporting Material:*

8 of 16

*Description:*

*Use Case: Supporting Material:*

**Time** d

–

*Rationale:* Allows Time Base qualification.

Time Base. *Rationale:* Allows Global Time Base adjustment

c*[\(RS\\_Main\\_00400,](#page-14-3) [RS\\_Main\\_00060,](#page-14-2) [RS\\_Main\\_00340\)](#page-14-1)*

–

**transmission by the TSP module** d

–

*Use Case: Supporting Material:*

d

Adaptive Platform

If configured as Time Master the TS shall allow the consumer to trigger time transmission by the TSP modules immediately. That is, the TSP modules shall not wait for the next cyclic transmission, but force immediate transmission.

**[RS\_TS\_00012] The TS shall allow consumers and TSP modules to read the off-**

*Description:* The TS shall allow TSP modules to read the offset value of an Offset Time

<span id="page-8-0"></span>**[RS\_TS\_00013] The TS shall allow the consumers and TSP modules to set the**

**[RS\_TS\_00014] The TS shall allow consumers to read User Data propagated via**

— AUTOSAR CONFIDENTIAL —

Document ID 879: AUTOSAR\_RS\_TimeSynchronization

*Description:* If configured as Time Master, the TS shall allow consumers and/or TSP modules to set the offset value of a Time Base.

*Rationale:* Allows usage of Offset Time Base as Timer Master.

<span id="page-8-1"></span>c*[\(RS\\_Main\\_00400,](#page-14-3) [RS\\_Main\\_00060,](#page-14-2) [RS\\_Main\\_00340\)](#page-14-1)*

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

**the TSP modules.** d

*Use Case: Supporting Material:*

9 of 16

*Use Case: Supporting Material:*

*Rationale:* Allows faster re-synchronization.

<span id="page-8-2"></span>c*[\(RS\\_Main\\_00400,](#page-14-3) [RS\\_Main\\_00060,](#page-14-2) [RS\\_Main\\_00340\)](#page-14-1)*

–

**set value of an Offset Time Base** d

Base.

–

c*[\(RS\\_Main\\_00400,](#page-14-3) [RS\\_Main\\_00340\)](#page-14-1)*

–

*Rationale:* Allows usage of Offset Time Base.

**offset value of an Offset Master Time Base** d

*Description:*

*Use Case: Supporting Material:*

Adaptive Platform

The TS shall allow consumers to read User Data propagated via the TSP modules. User Data can be used to characterize the Time Base, e.g., regarding the quality of the underlying clock source or regarding the progress of time.

<span id="page-9-0"></span>**[RS\_TS\_00015] The TS shall allow consumer on Master side to set User Data**

If configured as Time Master the TS shall allow consumers to set User Data propagated via the TSP modules. User Data can be used to characterize the Time Base, e.g., regarding the quality of the underlying clock source or

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

<span id="page-9-2"></span>c*[\(RS\\_Main\\_00340\)](#page-14-1)*

*Supporting Material:*

**span.** d

10 of 16

*Description:*

*Use Case: Supporting Material:*

–

**propagated via the TSP modules.** d

–

–

*Rationale:* Allows usage of User Data as Time Slave.

c*[\(RS\\_Main\\_00400,](#page-14-3) [RS\\_Main\\_00060,](#page-14-2) [RS\\_Main\\_00340\)](#page-14-1)*

regarding the progress of time.

*Rationale:* Allows usage of User Data as Time Master.

c*[\(RS\\_Main\\_00400,](#page-14-3) [RS\\_Main\\_00060,](#page-14-2) [RS\\_Main\\_00340\)](#page-14-1)*

Base related status events.

<span id="page-9-1"></span>**[RS\_TS\_00016] The TS shall notify consumers about status events** d

*Description:* The TS shall notify consumers (Event Notification Consumers) about Time

*Rationale:* Immediate information about status change to avoid unnecessary polling.

**[RS\_TS\_00017] The TS shall notify consumers about elapsed pre-defined time**

— AUTOSAR CONFIDENTIAL —

Document ID 879: AUTOSAR\_RS\_TimeSynchronization

*Use Case:* Status update to application, on (re-)synchronization by TSP modules.

*Description:*

*Use Case: Supporting Material:*

Adaptive Platform

*Description:* The TS shall notify consumers, when a time span (relative to a given Time

*Use Case:* Synchronization of actions over the whole network (i.e., Turning different lights

*Description:* The TS shall support rate measurement and rate correction for Time Bases.

**[RS\_TS\_00019] The TS shall support damping offset correction** d

*Description:* The TS shall support smooth offset correction by applying additional rate

**[RS\_TS\_00020] TS shall support synchronizing with the time clock master over**

— AUTOSAR CONFIDENTIAL —

Document ID 879: AUTOSAR\_RS\_TimeSynchronization

The precision of Time Bases is improved if the rate deviation (due to clock deviations) between Time Slaves and the Global Time Masters is measured

Leaps within the Local Time Base are avoided after resynchronization if the offset between the current value of the Local Time Base and the received value of the Global Time Base is removed smoothly by adding an additional rate correction term instead of applying a hard leap to the Local Time Base.

*Rationale:* Immediate information, when a given time span has elapsed to avoid

unnecessary polling.

on or off at a specific time).

**[RS\_TS\_00018] The TS shall support rate correction** d

and corrected.

correction.

–

–

Base and previously defined/set by the consumer) has elapsed.

*Type:* draft

*Dependencies:* –

<span id="page-10-0"></span>c*[\(RS\\_Main\\_00340\)](#page-14-1)*

*Type:* draft

*Dependencies:* –

<span id="page-10-1"></span>c*[\(RS\\_Main\\_00340\)](#page-14-1)*

*Type:* draft

*Dependencies:* –

<span id="page-10-2"></span>c*[\(RS\\_Main\\_00340\)](#page-14-1)*

–

*Supporting Material:*

*Rationale:*

*Use Case: Supporting Material:*

*Rationale:*

*Use Case: Supporting Material:*

**Ethernet** d

11 of 16

Adaptive Platform

*Description:* TS shall support synchronizing with the real-time clock master over Ethernet

**[RS\_TS\_00021] The TS shall provide interfaces to query the synchronization sta-**

To avoid that other components are affected by unsynchronized time

information, the synchronicity of the clocks is available and identifiable by the

It is desired, to have a provision of multiple clocks based on the same tick source, but with different epochs in order to maintain limited quantity of sources

*Use Case:* A system integrator would require the possibility to customize clocks according

**[RS\_TS\_00023] The TS shall offer interfaces able to handle std::chrono data**

— AUTOSAR CONFIDENTIAL —

Document ID 879: AUTOSAR\_RS\_TimeSynchronization

*Description:* The TS shall provide interfaces to query the synchronization status.

<span id="page-11-1"></span>**[RS\_TS\_00022] The TS shall support user-customized clocks** d

*Description:* The TS shall support user-customized clocks.

to consumer requirements.

of electrical impulses.

To make sure that a correlation in time between different data flows and events is possible at a System wide scope, the different ECUs and SW Components need to be synchronized (in terms of Time) against a same common Time

As an Adaptive Application developer I want to have shared common time base over the Ethernet in order to allow calculations based on sensor-data from

*Type:* draft

*Dependencies:* –

<span id="page-11-0"></span>c*[\(RS\\_Main\\_00340\)](#page-14-1)*

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

Base source.

consumer.

–

c*[\(RS\\_Main\\_00060,](#page-14-2) [RS\\_Main\\_00340\)](#page-14-1)*

–

<span id="page-11-2"></span>c*[\(RS\\_Main\\_00340,](#page-14-1) [RS\\_Main\\_00340\)](#page-14-1)*

–

different sources within a car.

*Rationale:*

*Use Case:*

*Supporting Material:*

**tus** d

*Rationale:*

*Use Case: Supporting Material:*

*Rationale:*

*Supporting Material:*

**types.** d

12 of 16

Adaptive Platform

*Type:* draft

*Dependencies:* –

<span id="page-12-0"></span>c*[\(RS\\_Main\\_00513\)](#page-14-4)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00340\)](#page-14-1)*

*Description:*

*Rationale:*

*Use Case:*

13 of 16

*Dependencies:* –

*Type:* draft

*Use Case: Supporting Material:*

them.

–

**if configured as Time Master** d

–

state changes:

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:* The TS shall offer interfaces able to handle std::chrono data types.

time\_points of the same clock.

To avoid the possibility, either by mistake or intentionally, of having an

implementation trying to compare, add or subtract time\_point values between different Roles (i.e. Time Master, Time Slaves, etc.), type safety of clocks are needed so these and other arithmetic operations are possible only between

As an Adaptive Application developer, it is wished to have type safe way of handling different values of time in order to perform arithmetic operations on

The TS shall provide fault detection mechanisms. It must detect the following

Part of the vehicle dynamic subsystem must guarantee a concurrent execution of their distributed functionality. If a synchronization loss is detected, the

Document ID 879: AUTOSAR\_RS\_TimeSynchronization

**[RS\_TS\_00024] The TS shall support storage of the Time Base value at shutdown**

*Description:* If configured as Time Master, the TS shall support storage of the last Global Time value to non-volatile memory at shutdown. *Rationale:* Startup with a dedicated Time Base value. Support of time freeze.

<span id="page-12-1"></span>**[RS\_TS\_00025] The TS shall provide fault detection mechanisms** d

\* Errors during consumer / provider call

\* Loss/Re-Establishment of Synchronized Time Bases

subsystem must trigger appropriate counteractions.

5

— AUTOSAR CONFIDENTIAL —

Adaptive Platform

4

<span id="page-13-2"></span>**[RS\_TS\_00026] The TS shall provide to the consumers a specific API per type of**

*Description:* The TS shall provide a different and specific API for each type of Time Base

<span id="page-13-1"></span>**[RS\_TS\_00027] The TS shall provide a bus independent consumer interface** d

bus. In such cases, the TS adjusts the time value property.

*Rationale:* Hide bus / physical layer specific details to decouple application / consumers

*Dependencies:* The TSP modules will do the conversion to a bus independent time format.

— AUTOSAR CONFIDENTIAL —

Document ID 879: AUTOSAR\_RS\_TimeSynchronization

The consumer will be provided with a specific API which sets the boundaries of the possible interaction with the Time Base according to its type of Time Base Resource. In this way, the consumer cannot try to interact with the Time Base as if it were i.e. a Master Time Base, when it is actually a Slave Time Base.

The TS shall provide a bus independent consumer interface and time format. The resolution of the received Time Base might vary depending on the origin

If the ECU is configured as Time Master, reading the Time Base value is

*Supporting Material:*

*Rationale:*

*Use Case: Supporting Material:*

c*[\(RS\\_Main\\_00340\)](#page-14-1)*

**Time Base Resource** d

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00340\)](#page-14-1)*

*Type:* draft

*Description:*

*Use Case: Supporting Material:*

14 of 16

c*[\(RS\\_Main\\_00060\)](#page-14-2)*

–

Resource

<span id="page-13-0"></span>**4.3 Non-Functional Requirements (Qualities)**

furthermore possible.

from the lower layers.

–

–

Adaptive Platform

<span id="page-14-0"></span>**5 Requirements Tracing**

of these.

15 of 16

The following table references the features specified in [\[3\]](#page-15-3) and links to the fulfillments

**Feature Description Satisfied by**

interface for communication between Applications

<span id="page-14-2"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

<span id="page-14-1"></span>**[RS\_Main\_00340]** AUTOSAR shall support the continuous timing requirement analysis

<span id="page-14-3"></span>**[RS\_Main\_00400]** AUTOSAR shall provide a layered software

<span id="page-14-4"></span>**[RS\_Main\_00513]** AUTOSAR shall support language bindings for

different programming languages

— AUTOSAR CONFIDENTIAL —

architecture

Adaptive Platform

AUTOSAR AP Release 19-03

[\[RS\\_TS\\_00005\]](#page-5-0) [\[](#page-7-0) [RS\\_TS\\_00010\]](#page-7-0) [\[](#page-7-1) [RS\\_TS\\_00011\]](#page-7-1) [\[RS\\_TS\\_00013\]](#page-8-0) [\[RS\\_TS\\_00014\]](#page-8-1) [\[RS\\_TS\\_00015\]](#page-9-0) [\[RS\\_TS\\_00021\]](#page-11-0) [\[RS\\_TS\\_00027\]](#page-13-1)

[\[RS\\_TS\\_00001\]](#page-4-1) [\[RS\\_TS\\_00002\]](#page-4-2) [\[RS\\_TS\\_00003\]](#page-5-1) [\[RS\\_TS\\_00004\]](#page-5-2) [\[RS\\_TS\\_00005\]](#page-5-0) [\[RS\\_TS\\_00006\]](#page-6-0) [\[RS\\_TS\\_00007\]](#page-6-1) [\[RS\\_TS\\_00009\]](#page-7-2) [\[RS\\_TS\\_00010\]](#page-7-0) [\[RS\\_TS\\_00011\]](#page-7-1) [\[RS\\_TS\\_00012\]](#page-8-2) [\[RS\\_TS\\_00013\]](#page-8-0) [\[RS\\_TS\\_00014\]](#page-8-1) [\[RS\\_TS\\_00015\]](#page-9-0) [\[RS\\_TS\\_00016\]](#page-9-1) [\[RS\\_TS\\_00017\]](#page-9-2) [\[RS\\_TS\\_00018\]](#page-10-0) [\[RS\\_TS\\_00019\]](#page-10-1) [\[RS\\_TS\\_00020\]](#page-10-2) [\[RS\\_TS\\_00021\]](#page-11-0) [\[RS\\_TS\\_00022\]](#page-11-1) [\[RS\\_TS\\_00022\]](#page-11-1) [\[RS\\_TS\\_00024\]](#page-12-0) [\[RS\\_TS\\_00025\]](#page-12-1) [\[RS\\_TS\\_00026\]](#page-13-2)

[\[RS\\_TS\\_00006\]](#page-6-0) [\[RS\\_TS\\_00010\]](#page-7-0) [\[RS\\_TS\\_00011\]](#page-7-1) [\[RS\\_TS\\_00012\]](#page-8-2) [\[RS\\_TS\\_00013\]](#page-8-0) [\[RS\\_TS\\_00014\]](#page-8-1) [\[RS\\_TS\\_00015\]](#page-9-0)

[\[RS\\_TS\\_00023\]](#page-11-2)

Document ID 879: AUTOSAR\_RS\_TimeSynchronization

<span id="page-15-0"></span>**6 References**

<span id="page-15-2"></span>[2] Glossary

16 of 16

— AUTOSAR CONFIDENTIAL —

Document ID 879: AUTOSAR\_RS\_TimeSynchronization

<span id="page-15-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-15-3"></span>[3] Main Requirements

AUTOSAR\_RS\_Main

AUTOSAR\_TPS\_StandardizationTemplate

Adaptive Platform