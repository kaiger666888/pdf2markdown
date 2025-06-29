Requirement on Time

Platform

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Synchronization for Adaptive

• Minor changes and bugfixes

Document ID 879: AUTOSAR\_RS\_TimeSync

• Initial release

**Document Title**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 879

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

2017-10-27 17-10

1 of 14

Adaptive Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 879: AUTOSAR\_RS\_TimeSync

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 14

writing from the publisher.

Adaptive Platform

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-3-1) 4

[3 Acronyms and abbreviations](#page-3-2) 4

[4 Requirements Specification](#page-3-3) 4

[5 Requirements Tracing](#page-12-1) 13

[6 References](#page-13-0) 14

— AUTOSAR CONFIDENTIAL —

Document ID 879: AUTOSAR\_RS\_TimeSync

[4.1 Functional Overview](#page-3-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [4.2 Functional Requirements](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [4.3 Non-Functional Requirements \(Qualities\)](#page-12-0) . . . . . . . . . . . . . . . . . 13

**Table of Contents**

3 of 14

Adaptive Platform

The purpose of this document is to define the functional and non-functional requirements of the Time Synchronization module. The Time Synchronization module (from

The TS is located in the service layer of the AUTOSAR ECU SW Architecture as de-

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-13-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-13-1), chapter Support

The glossary below includes acronyms and abbreviations relevant to RS\_TimeSync

**Table 3.1: Acronyms and Abbreviations**

This chapter describes all requirements driving the work to define the TS Specification.

The TS itself does not provide means like network time protocols or time agreement protocols to synchronize its local Time Bases to Time Bases on other nodes. It interacts

— AUTOSAR CONFIDENTIAL —

Document ID 879: AUTOSAR\_RS\_TimeSync

now referred to as TS) provides Synchronized Time Bases to its customers.

<span id="page-3-0"></span>**1 Scope of Document**

<span id="page-3-1"></span>**2 Conventions to be used**

<span id="page-3-2"></span>**3 Acronyms and abbreviations**

that are not included in the AUTOSAR Glossary [\[2\]](#page-13-2).

TS Time Synchronization

OS Operating System GPT General Purpose Timer

<span id="page-3-3"></span>**4 Requirements Specification**

TSP A bus specific Time Synchronization Provider

**Abbreviation / Acronym: Description:**

HW Hardware

<span id="page-3-4"></span>**4.1 Functional Overview**

4 of 14

fined in [4].

Traceability.

for Traceability.

Adaptive Platform

with the TSP modules to achieve such synchronization. Those modules take the role

With the information retrieved from the TSP modules, the TS is able to synchronize its

Adaptive modules as well as Adaptive Applications which take the role of a customer, consume the time information provided and managed by the TS by autonomously interacting with it to read the time information. Adaptive Applications, when in charge of providing time information, can also interact with the TS to update the timebase

Thus, the TS acts as time base broker by offering the customers access to Synchronized Time Bases. By doing so, the TS abstracts from the "real" Time Base provider

<span id="page-4-1"></span>**[RS\_TS\_00001] The configuration shall allow the TS module to support different**

*Description:* The TS configuration shall allow the TS to fulfill different roles (i.e. Time Master, Time Slave) with respect to Global (vehicle wide) TS. *Rationale:* Support of specific communication port role in a given Time Domain

<span id="page-4-2"></span>**[RS\_TS\_00002] The TS instance, independently of the Role it is acting like, shall**

*Rationale:* Time Base is managed by only one instance within the Global Time cluster.

<span id="page-4-3"></span>**[RS\_TS\_00003] The TS shall initialize the Local Time Base with a configurable**

— AUTOSAR CONFIDENTIAL —

Document ID 879: AUTOSAR\_RS\_TimeSync

The TS shall always maintain the Time Base, by using different HW clock references (i.e. OS counter, GPT, Ethernet HW clock, etc.). The configuration depends on the capabilities of the HW and whether specific Role of the TS is

of a Time Base Provider and support above mentioned time protocols.

mantained by the TS module according to such application's information.

Time Bases against Time Bases on other nodes.

<span id="page-4-0"></span>**4.2 Functional Requirements**

**always maintain its own Time Base** d

enabled / disabled.

(i.e. TSP module).

**roles for a Time Base** d

*Type:* valid

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00340\)](#page-13-3)*

*Type:* valid

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00340\)](#page-13-3)*

**startup value** d

5 of 14

*Supporting*

*Description:*

*Supporting*

Adaptive Platform

The TS shall allow configuration of the initialization value of the Local Time

The TS shall allow configuration of the initialization value of the Global Time

The TS shall allow active customers to have access to the Synchronized Time

An Adaptive Application wants to know the current definition of time in order to perform a task in a synchronically way to other tasks of other ECUs or

Document ID 879: AUTOSAR\_RS\_TimeSync

Base. The TS shall provide an interface for customers to access the Synchronized Time Base, i.e., to read the current time and the status of the Time Base (i.e. quality characteristics of the Time Base or Clock, like whether or not it is already externally Synchronized, if it presents leap jumps into the Future/Past, rate deviation, etc.). The customers shall always access a

Base. The initialization value can be either:

Base. The initialization value can be either:

*Rationale:* Startup with a dedicated Time Base value. Resume of time freeze.

- a value from static configuration - a value from non-volatile memory

Synchronize Time Base via the TS.

required.

c*[\(RS\\_Main\\_00060,](#page-12-2) [RS\\_Main\\_00340\)](#page-13-3)*

Software Components.

<span id="page-5-1"></span>**[RS\_TS\_00004] The TS shall initialize the Global Time Base with a configurable**

<span id="page-5-0"></span>**[RS\_TS\_00005] The TS shall allow customers to have access to the Synchro-**

*Rationale:* The TS offers the possibility to the customers to access the definition of time if

<span id="page-5-2"></span>**[RS\_TS\_00006] The TS shall provide time information to TSP modules** d

— AUTOSAR CONFIDENTIAL —

- a value from static configuration - a value from non-volatile memory

*Rationale:* Startup with a known default value.

*Type:* valid

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00340\)](#page-13-3)*

*Type:* valid

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00340\)](#page-13-3)*

**nized Time Base** d

*Description:*

*Use Case:*

*Supporting*

6 of 14

*Type:* valid

*Dependencies:* –

*Material:* –

*Type:* valid

**startup value** d

*Description:*

*Supporting*

*Description:*

*Supporting*

Adaptive Platform

*Description:* The TS shall allow the "Time Synchronization Provider" modules to have access to the time information managed by the TS module.

<span id="page-6-0"></span>**[RS\_TS\_00007] The TS shall synchronize the time base of a Time Slave, on re-**

<span id="page-6-1"></span>**[RS\_TS\_00008] The TS shall continuously maintain its Time Bases based on a**

Time Slave), the module is still able to provide a time value.

<span id="page-6-2"></span>**[RS\_TS\_00009] The TS shall maintain the synchronization status of a Time Base**

— AUTOSAR CONFIDENTIAL —

The TS shall maintain its Time Bases based on a local reference clock. As an example, reference clocks to which the TS could access, could be:

- Time Base is managed by only one instance within the Global Time cluster. - Availability of time information. Even if synchronization fails on the bus (for a

Document ID 879: AUTOSAR\_RS\_TimeSync

value replaces the value of the Local Time Base.

The TS does not provide its own time agreement protocol / network time protocol. The TS leaves this to the TSP modules. However, for the time agreement protocol / network time protocol the TSP modules depend on time

If configured as Time Slave for a Time Base, the TS shall synchronize its Local Time Base against the Global Time provided by the TSP module each time a valid Time Base value from the latter is received. A valid Global Time Base

Separation of concerns:

*Rationale:* Rapid time synchronization and correction

\* OS counter \* GPT

\* Ethernet HW clock

information managed by the TS.

*Rationale:*

*Use Case: Supporting*

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00340\)](#page-13-3)*

**Time Base reference clock** d

*Type:* valid

*Description:*

*Rationale:*

*Use Case: Supporting*

d

7 of 14

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00340\)](#page-13-3)*

*Type:* valid

*Description:*

*Use Case: Supporting*

c*[\(RS\\_Main\\_00400,](#page-13-4) [RS\\_Main\\_00340\)](#page-13-3)*

**ception of a Time Master value** d

Adaptive Platform

The TS shall maintain the synchronization status of a Time Base

jumps into the Future/Past, whether or not has the time base been synchronized against an external source, daylight settings, etc.

<span id="page-7-0"></span>**[RS\_TS\_00010] The TS shall allow customer on master side to set the Global**

*Description:* If configured as Time Master the TS shall allow the customer to set the Global

<span id="page-7-1"></span>**[RS\_TS\_00011] The TS shall allow customers on master side to trigger time**

<span id="page-7-2"></span>**[RS\_TS\_00012] The TS shall allow customers and TSP modules to read the offset**

— AUTOSAR CONFIDENTIAL —

Document ID 879: AUTOSAR\_RS\_TimeSync

*Description:* The TS shall allow TSP modules to read the offset value of an Offset Time

If configured as Time Master the TS shall allow the customer to trigger time transmission by the TSP modules immediately. That is, the TSP modules shall not wait for the next cyclic transmission, but force immediate transmission.

autonomously. Synchronization status refer to the information regarding leap

*Description:*

*Use Case: Supporting*

**Time** d

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00340\)](#page-13-3)*

*Type:* valid

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

*Material:* –

*Use Case: Supporting*

8 of 14

**value of an Offset Time Base** d

Base.

*Rationale:* Allows usage of Offset Time Base.

*Description:*

*Use Case: Supporting*

*Use Case: Supporting*

*Rationale:* Allows Time Base qualification.

Time Base. *Rationale:* Allows Global Time Base adjustment

*Rationale:* Allows faster re-synchronization.

**transmission by the TSP module** d

c*[\(RS\\_Main\\_00400,](#page-13-4) [RS\\_Main\\_00060,](#page-12-2) [RS\\_Main\\_00340\)](#page-13-3)*

c*[\(RS\\_Main\\_00400,](#page-13-4) [RS\\_Main\\_00060,](#page-12-2) [RS\\_Main\\_00340\)](#page-13-3)*

Adaptive Platform

c*[\(RS\\_Main\\_00400,](#page-13-4) [RS\\_Main\\_00340\)](#page-13-3)*

*Type:* valid

*Dependencies:* –

*Material:* –

**the TSP modules.** d

*Dependencies:* –

*Material:* –

**the TSP modules.** d

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

9 of 14

*Description:*

*Use Case: Supporting*

*Type:* valid

*Description:*

*Use Case: Supporting*

*Type:* valid

*Use Case: Supporting*

**offset value of an Offset Master Time Base** d

<span id="page-8-0"></span>**[RS\_TS\_00013] The TS shall allow the customers and TSP modules to set the**

<span id="page-8-1"></span>**[RS\_TS\_00014] The TS shall allow customers to read User Data propagated via**

<span id="page-8-2"></span>**[RS\_TS\_00015] The TS shall allow customers to set User Data propagated via**

The TS shall allow customers to read User Data propagated via the TSP modules. User Data can be used to characterize the Time Base, e.g., regarding the quality of the underlying clock source or regarding the progress of time.

If configured as Time Master the TS shall allow customers to set User Data propagated via the TSP modules. User Data can be used to characterize the Time Base, e.g., regarding the quality of the underlying clock source or

*Description:* If configured as Time Master, the TS shall allow customers and/or TSP modules to set the offset value of a Time Base.

*Rationale:* Allows usage of Offset Time Base as Timer Master.

c*[\(RS\\_Main\\_00400,](#page-13-4) [RS\\_Main\\_00060,](#page-12-2) [RS\\_Main\\_00340\)](#page-13-3)*

*Rationale:* Allows usage of User Data as Time Slave.

c*[\(RS\\_Main\\_00400,](#page-13-4) [RS\\_Main\\_00060,](#page-12-2) [RS\\_Main\\_00340\)](#page-13-3)*

regarding the progress of time.

*Rationale:* Allows usage of User Data as Time Master.

c*[\(RS\\_Main\\_00400,](#page-13-4) [RS\\_Main\\_00060,](#page-12-2) [RS\\_Main\\_00340\)](#page-13-3)*

related status events.

<span id="page-8-3"></span>**[RS\_TS\_00016] The TS shall notify customers about status events** d

*Description:* The TS shall notify customers (Event Notification Customers) about Time Base

— AUTOSAR CONFIDENTIAL —

Document ID 879: AUTOSAR\_RS\_TimeSync

*Rationale:* Immediate information about status change to avoid unnecessary polling.

Adaptive Platform

*Use Case:* Status update to application, on (re-)synchronization by TSP modules.

<span id="page-9-0"></span>**[RS\_TS\_00017] The TS shall notify customers about elapsed pre-defined time**

*Description:* The TS shall notify customers, when a time span (relative to a given Time Base and previously defined/set by the customer) has elapsed.

*Use Case:* Synchronization of actions over the whole network (i.e., Turning different lights

*Description:* The TS shall support rate measurement and rate correction for Time Bases.

<span id="page-9-2"></span>**[RS\_TS\_00019] The TS shall support damping offset correction** d

*Description:* The TS shall support smooth offset correction by applying additional rate

<span id="page-9-3"></span>**[RS\_TS\_00020] TS shall support synchronizing with the time clock master over**

— AUTOSAR CONFIDENTIAL —

The precision of Time Bases is improved if the rate deviation (due to clock deviations) between Time Slaves and the Global Time Masters is measured

Leaps within the Local Time Base are avoided after resynchronization if the offset between the current value of the Local Time Base and the received value of the Global Time Base is removed smoothly by adding an additional rate correction term instead of applying a hard leap to the Local Time Base.

Document ID 879: AUTOSAR\_RS\_TimeSync

*Rationale:* Immediate information, when a given time span has elapsed to avoid

unnecessary polling.

on or off at a specific time).

<span id="page-9-1"></span>**[RS\_TS\_00018] The TS shall support rate correction** d

and corrected.

correction.

*Supporting*

**span.** d

*Material:* –

c*[\(RS\\_Main\\_00340\)](#page-13-3)*

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00340\)](#page-13-3)*

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00340\)](#page-13-3)*

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00340\)](#page-13-3)*

*Supporting*

*Rationale:*

*Use Case: Supporting*

*Rationale:*

*Use Case: Supporting*

**Ethernet** d

10 of 14

Adaptive Platform

*Description:* TS shall support synchronizing with the real-time clock master over Ethernet

<span id="page-10-0"></span>**[RS\_TS\_00021] The TS shall provide interfaces to query the synchronization sta-**

To avoid that other components are affected by unsynchronized time

information, the synchronicity of the clocks is available and identifiable by the

It is desired, to have a provision of multiple clocks based on the same tick source, but with different epochs in order to maintain limited quantity of sources

<span id="page-10-2"></span>**[RS\_TS\_00023] The TS shall offer interfaces able to handle std::chrono data**

— AUTOSAR CONFIDENTIAL —

To avoid the possibility, either by mistake or intentionally, of having an

implementation trying to compare, add or subtract time\_point values between different Roles (i.e. Time Master, Time Slaves, etc.), type safety of clocks are needed so these and other arithmetic operations are possible only between

Document ID 879: AUTOSAR\_RS\_TimeSync

*Description:* The TS shall offer interfaces able to handle std::chrono data types.

time\_points of the same clock.

*Description:* The TS shall provide interfaces to query the synchronization status.

To make sure that a correlation in time between different data flows and events is possible at a System wide scope, the different ECUs and SW Components need to be synchronized (in terms of Time) against a same common Time

As an Adaptive Application developer I want to have shared common time base over the Ethernet in order to allow calculations based on sensor-data from

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00340\)](#page-13-3)*

*Type:* valid

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

*Material:* –

*Type:* valid

Base source.

customer.

*Description:* TS shall support custom clocks.

<span id="page-10-1"></span>**[RS\_TS\_00022] The TS shall support custom clocks** d

of electrical impulses.

c*[\(RS\\_Main\\_00060,](#page-12-2) [RS\\_Main\\_00340\)](#page-13-3)*

c*[\(RS\\_Main\\_00340,](#page-13-3) [RS\\_Main\\_00340\)](#page-13-3)*

different sources within a car.

*Rationale:*

*Use Case:*

*Supporting*

*Rationale:*

*Use Case: Supporting*

*Rationale:*

*Use Case: Supporting*

**types.** d

*Rationale:*

11 of 14

**tus** d

Adaptive Platform

As an Adaptive Application developer, it is wished to have type safe way of handling different values of time in order to perform arithmetic operations on

The TS shall provide fault detection mechanisms. It must detect the following

Part of the vehicle dynamic subsystem must guarantee a concurrent execution of their distributed functionality. If a synchronization loss is detected, the

The customer will be provided with a specific API which sets the boundaries of the possible interaction with the Time Base according to its type of Time Base Resource. In this way, the customer cannot try to interact with the Time Base as if it were i.e. a Master Time Base, when it is actually a Slave Time Base.

Document ID 879: AUTOSAR\_RS\_TimeSync

<span id="page-11-0"></span>**[RS\_TS\_00024] The TS shall support storage of the Time Base value at shutdown**

*Description:* If configured as Time Master, the TS shall support storage of the last Global Time value to non-volatile memory at shutdown. *Rationale:* Startup with a dedicated Time Base value. Support of time freeze.

\* Loss/Re-Establishment of Synchronized Time Bases

subsystem must trigger appropriate counteractions.

<span id="page-11-2"></span>**[RS\_TS\_00026] The TS shall provide to the customers a specific API per type of**

*Description:* The TS shall provide a different and specific API for each type of Time Base

— AUTOSAR CONFIDENTIAL —

<span id="page-11-1"></span>**[RS\_TS\_00025] The TS shall provide fault detection mechanisms** d

\* Errors during customer / provider call

state changes:

Resource

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00513\)](#page-13-5)*

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00340\)](#page-13-3)*

*Description:*

*Rationale:*

*Use Case: Supporting*

*Rationale:*

*Use Case: Supporting*

12 of 14

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00340\)](#page-13-3)*

**Time Base Resource** d

*Type:* valid

*Dependencies:* –

*Material:* –

*Use Case: Supporting* them.

**if configured as Time Master** d

*Use Case:*

*Supporting*

Adaptive Platform

c*[\(RS\\_Main\\_00340\)](#page-13-3)*

*Type:* valid

*Description:*

*Use Case: Supporting*

of these.

13 of 14

*Material:* –

c*[\(RS\\_Main\\_00060\)](#page-12-2)*

<span id="page-12-1"></span>**5 Requirements Tracing**

<span id="page-12-0"></span>**4.3 Non-Functional Requirements (Qualities)**

furthermore possible.

from the lower layers.

<span id="page-12-3"></span>**[SRS\_TS\_00027] The TS shall provide a bus independent customer interface** d

bus. In such cases, the TS adjusts the time value property.

*Rationale:* Hide bus / physical layer specific details to decouple applicaiton / customers

*Dependencies:* The TSP modules will do the conversion to a bus independent time format.

The following table references the features specified in [\[3\]](#page-13-6) and links to the fulfillments

— AUTOSAR CONFIDENTIAL —

**Feature Description Satisfied by**

interface for communication between Applications

<span id="page-12-2"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

The TS shall provide a bus independent customer interface and time format. The resolution of the received Time Base might vary depending on the origin

If the ECU is configured as Time Master, reading the Time Base value is

Adaptive Platform

AUTOSAR AP Release 18-03

[\[RS\\_TS\\_00005\]](#page-5-0) [\[RS\\_TS\\_00010\]](#page-7-0) [\[RS\\_TS\\_00011\]](#page-7-1) [\[RS\\_TS\\_00013\]](#page-8-0) [\[RS\\_TS\\_00014\]](#page-8-1) [\[RS\\_TS\\_00015\]](#page-8-2) [\[RS\\_TS\\_00021\]](#page-10-0) [\[SRS\\_TS\\_00027\]](#page-12-3)

Document ID 879: AUTOSAR\_RS\_TimeSync

<span id="page-13-3"></span>**[RS\_Main\_00340]** AUTOSAR shall support the continuous timing requirement analysis

<span id="page-13-4"></span>**[RS\_Main\_00400]** AUTOSAR shall provide a layered software

<span id="page-13-5"></span>**[RS\_Main\_00513]** AUTOSAR shall support language bindings for

different programming languages

— AUTOSAR CONFIDENTIAL —

architecture

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_TR\_Glossary

<span id="page-13-0"></span>**6 References**

<span id="page-13-1"></span>[1] System Template

<span id="page-13-6"></span>[3] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-13-2"></span>[2] Glossary

14 of 14

Adaptive Platform

AUTOSAR AP Release 18-03

[\[RS\\_TS\\_00001\]](#page-4-1) [\[RS\\_TS\\_00002\]](#page-4-2) [\[RS\\_TS\\_00003\]](#page-4-3) [\[RS\\_TS\\_00004\]](#page-5-1) [\[RS\\_TS\\_00005\]](#page-5-0) [\[RS\\_TS\\_00006\]](#page-5-2) [\[RS\\_TS\\_00007\]](#page-6-0) [\[RS\\_TS\\_00008\]](#page-6-1) [\[RS\\_TS\\_00009\]](#page-6-2) [\[RS\\_TS\\_00010\]](#page-7-0) [\[RS\\_TS\\_00011\]](#page-7-1) [\[RS\\_TS\\_00012\]](#page-7-2) [\[RS\\_TS\\_00013\]](#page-8-0) [\[RS\\_TS\\_00014\]](#page-8-1) [\[RS\\_TS\\_00015\]](#page-8-2) [\[RS\\_TS\\_00016\]](#page-8-3) [\[RS\\_TS\\_00017\]](#page-9-0) [\[RS\\_TS\\_00018\]](#page-9-1) [\[RS\\_TS\\_00019\]](#page-9-2) [\[RS\\_TS\\_00020\]](#page-9-3) [\[RS\\_TS\\_00021\]](#page-10-0) [\[RS\\_TS\\_00022\]](#page-10-1) [\[RS\\_TS\\_00022\]](#page-10-1) [\[RS\\_TS\\_00024\]](#page-11-0) [\[RS\\_TS\\_00025\]](#page-11-1) [\[RS\\_TS\\_00026\]](#page-11-2)

[\[RS\\_TS\\_00006\]](#page-5-2) [\[RS\\_TS\\_00010\]](#page-7-0) [\[RS\\_TS\\_00011\]](#page-7-1) [\[RS\\_TS\\_00012\]](#page-7-2) [\[RS\\_TS\\_00013\]](#page-8-0) [\[RS\\_TS\\_00014\]](#page-8-1) [\[RS\\_TS\\_00015\]](#page-8-2)

[\[RS\\_TS\\_00023\]](#page-10-2)

Document ID 879: AUTOSAR\_RS\_TimeSync