Editorial changes

support added

transmission)

Concept "Global Time

new functionality, e.g.:

Rate Correction added

Time precision measurement

AUTOSAR specific TLV and

resident time compensation for switches added for Ethernet Various enhancements and corrections (e.g. support for immediate Timesync message

Synchronization" incorporated to replace (and by that improve)

original functionality and to support

o support for gateways to enable time domains spanning several busses

 Due to deficiencies R4.0/1 content has been removed (e.g. customer

API + polling of time-base providers). Exception: API to synchronize OS schedule tables.

Editorial changes

o support of CAN and Ethernet

1 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Document Change History**

**Document Title** Requirements on Synchronized

Time-Base Manager

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 420

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

Document

according to

Initial Release

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

Link Requirement with BSW Feature

Updating format of requirements

TPS\_StandardizationTemplate

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work.

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

3 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Scope of Document**

Architecture as defined in [\[4\].](#page-28-3)

The purpose of this document is to define the functional and non-functional

The StbM module is located in the service layer of the AUTOSAR ECU SW

module provides Synchronized Time Bases to its customers.

requirements of the Synchronized Time-Base Manager (StbM) module. The StbM

5 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

In requirements, the following specific semantics shall be used (based on the

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and

SHALL: This word means that the definition is an absolute requirement

MUST: This word means that the definition is an absolute requirement

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

before implementing any behavior described with this label.

The representation of requirements in AUTOSAR documents follows the table

SHALL NOT: This phrase means that the definition is an absolute

MUST NOT: This phrase means that the definition is an absolute

prohibition of the specification due to legal constraints.

carefully weighed before choosing a different course.

<span id="page-5-0"></span>**2 Conventions to be used**

Internet Engineering Task Force IETF).

of the specification.

provides.)

specified in [3]

prohibition of the specification.

"OPTIONAL" in this document are to be interpreted as:

of the specification due to legal issues.

6 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-6-0"></span>**3 Acronyms, Abbreviations, and Definitions**

chapter in [\[5\].](#page-28-4)

For a complete set of Abbreviations and Definitions refer to the corresponding

7 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

[Figure 1](#page-7-1) illustrates how the Synchronized Time-Base Manager interacts with other

<<Notificaiton Customer>> **SW-C**

<sup>1</sup> <sup>2</sup>

**Synchronized Time-base Manager** <<Triggered Customer>> **OS**

4

5

<<Time Base Provider>> **<bus>TSyn**

<span id="page-7-1"></span>**Figure 1: Synchronized Time-Base Manager as broker**

types of customers may be distingushed:

**a) Triggered customer**

6

7

<span id="page-7-0"></span>**4 Functional Overview**

3

<<Active Customer>> **SW-C**

modules.

8 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The Synchronized Time-Base Manager itself does not provide means like network time protocols or time agreement protocols to synchronize its (local) Time Bases to Time Bases on other nodes. It interacts with the <bus>TSyn modules of the BSW to achieve such synchronization. Those modules take as shown in [Figure 1](#page-7-1) the role of a

With the information retrieved from the provider modules, the Synchronized Time-Base Manager is able to synchronize its Time Bases to Time Bases on other nodes.

BSW modules and SW-C, which take the role of a customer, consume the time information provided and managed by the Synchronized Time-Base Manager. 2

This kind of customer is triggered by the Synchronized Time-Base Manager (arrow "1" in [Figure 1\)](#page-7-1). Thus, the Synchronized Time-Base Manager itself is aware of the required functionality of the customer, and uses the defined

*Time Base Provider* and support above mentioned time protocols.

interface of the customer to access it. This functionality is currently limited to

This kind of customer autonomously calls the Synchronized Time-Base

To read time information (arrow "2" in [Figure 1\)](#page-7-1) from the Synchronized

 To update (arrow "3" in [Figure 1\)](#page-7-1) the timebase maintained by the Synchronized Time-Base Manager according to application information.

An arbitrary number of RunnableEntities must be executed synchronously. Synchronous means that they shall start with a well-defined and guaranteed relative offset (e.g. relative offset "0", means the execution shall occur at the

Such a requirement can be specified by the AUTOSAR Timing Extensions [\[2\]](#page-28-5) and must be fulfilled independently of the actual deployment of the software

Typcial examples of this use case are the sensor data read out or

The application (and other BSW modules) shall provide a central module that is responsible for the provision of information about the absolute time and

Sensor data fusion: Data from various sensor systems like radar or

 Event data recording: In some cases, e.g. crash, it is desirable to store data about the events and the internal state of different ECUs. For a temporal correlation of these events and states a common time base is

Access to synchronized calendar time for diagnostic events storage.

stereo multi-purpose cameras can be temporally correlated.

Thus, the Synchronized Time-Base Manager acts as time base broker by offering the customers access to Synchronized Time Bases. Doing so, the Synchronized Time-

2 main use cases are supported by the Synchronized Time-Base Manager:

synchronous actuator triggering by different RunnableEntities.

synchronization of OS ScheduleTables.

Time-Base Manager or

**1. Synchronization of RunnableEntities**

**2. Provision of absolute time value**

Typical examples of this use case are:

same point in time).

components.

passage of time.

required.

Base Manager abstracts from the "real" Time Base provider.

**b) Active customer**

Manager either

<span id="page-8-0"></span>**4.1 Use Cases**

9 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-9-0"></span>**5 Requirements Tracing**

RS\_BRF\_01000 AUTOSAR architecture

RS\_BRF\_01408 AUTOSAR shall provide a

RS\_BRF\_01432 AUTOSAR services shall

services

RS\_BRF\_01660 AUTOSAR

shall organize the BSW in a hardware independent

and a hardware dependent layer

service layer that is accessible from each basic software layer

support system time

communication shall support distribution and synchronization of a Global Time across different networks

**Requirement Description Satisfied by**

SRS\_StbM\_20012

SRS\_StbM\_20010

SRS\_StbM\_20001, SRS\_StbM\_20002, SRS\_StbM\_20003, SRS\_StbM\_20007, SRS\_StbM\_20010, SRS\_StbM\_20013, SRS\_StbM\_20014, SRS\_StbM\_20016, SRS\_StbM\_20018, SRS\_StbM\_20019, SRS\_StbM\_20020, SRS\_StbM\_20021, SRS\_StbM\_20023, SRS\_StbM\_20024, SRS\_StbM\_20025, SRS\_StbM\_20026, SRS\_StbM\_20027, SRS\_StbM\_20028, SRS\_StbM\_20029, SRS\_StbM\_20030, SRS\_StbM\_20054, SRS\_StbM\_20056, SRS\_StbM\_20057, SRS\_StbM\_20064, SRS\_StbM\_20065, SRS\_StbM\_20067

SRS\_StbM\_20031, SRS\_StbM\_20032, SRS\_StbM\_20033, SRS\_StbM\_20034, SRS\_StbM\_20035, SRS\_StbM\_20036, SRS\_StbM\_20037, SRS\_StbM\_20038, SRS\_StbM\_20039, SRS\_StbM\_20040, SRS\_StbM\_20041, SRS\_StbM\_20042, SRS\_StbM\_20043, SRS\_StbM\_20044, SRS\_StbM\_20045, SRS\_StbM\_20046, SRS\_StbM\_20047, SRS\_StbM\_20048, SRS\_StbM\_20051, SRS\_StbM\_20052, SRS\_StbM\_20058, SRS\_StbM\_20059, SRS\_StbM\_20060, SRS\_StbM\_20061, SRS\_StbM\_20062, SRS\_StbM\_20063, SRS\_StbM\_20066, SRS\_StbM\_20068

10 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

This chapter describes all requirements driving the specification of the Synchronized

The concept is targeted at supporting time-critical and safety-related automotive applications such as airbag systems and braking systems. This doesn't mean that the concept has all that is required by such systems though, but crucial timing-related

In statically defined vehicle networks no dynamic, time consuming protocols are needed. Therefore, for time synchronization over Ethernet, the BMCA protocol like

**6.1.2.1.1 [SRS\_StbM\_20001] The StbM configuration shall allow the interaction with** 

*Description:* The configuration of the Synchronized Time-Base Manager shall allow the

a) it triggers interfaced SW-C and BSW

*Rationale:* It is necessary to have a configurable interface which allows the application

*Use Case:* There exist applications (e.g. with safety-related background) that need to be

the Synchronized Time-Base Manager.

safety-related or not).

reacts on demand.

**different roles for a Time Base**

c) it notifies customers on time base related events

interaction with different types of customers. The Synchronized Time-Base Manager is a service that should provide a time base (if requested) in such

(this functionality is currently limited to OS Schedule Tables) b) it provides the time base on demand when the customer asks for it

The customer shall have the possibility to choose the desired interaction with

of the Synchronized Time-Base Manager in different architectures (e.g.

triggered by the Synchronized Time-Base Manager in order to fulfil the functional requirement (e.g. the OS ScheduleTable must be synchronized by the Synchronized Time-Base Manager actively). However, in many other applications (e.g. DEM functionality), the Synchronized Time-Base Manager

features that cannot be deferred to implementation are considered.

<span id="page-10-0"></span>**6 Requirements**

Time-Base Manager.

<span id="page-10-2"></span>**6.1.1 Limitations**

<span id="page-10-1"></span>**6.1 Timebase Management**

specified in [\[6\]](#page-28-6) shall not be supported.

**different types of customers**

a way :

<span id="page-10-3"></span>**6.1.2 Functional Requirements**

**6.1.2.1 Configuration**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋ (RS\_BRF\_01432)

⌈

⌈

11 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description:* The StbM configuration shall allow the StbM to fulfill 3 different roles:

**6.1.2.1.2 [SRS\_StbM\_20023] The StbM configuration shall allow the StbM to support** 

with respect to Global (vehicle wide) Time Synchronization. In each role specific functionality is enabled / disabled.

*Rationale:* Support of specific communication port role in a given Time Domain.

**6.1.2.1.3 [SRS\_StbM\_20024] The StbM shall always maintain the Time Base**

- General Purpose Timer (GPT)

*Description:* The StbM shall always maintain the Time Base, by using different HW clock

specific functionality of the StbM is enabled / disabled. *Rationale:* Time Base is managed by only one instance within the Global Time cluster.

**6.1.2.2.1 [SRS\_StbM\_20018] The StbM shall initialize the Local Time Base with 0 at** 

*Description:* If configured as Time Slave, the StbM shall initialize the Local Time Base

**6.1.2.2.2 [SRS\_StbM\_20019] The StbM shall initialize the Global Time Base with a** 

*Description:* If configured as Time Master, the StbM shall allow configuration of the

- a value from static configuration or - a value from non-volatile memory *Rationale:* Startup with a dedicated Time Base value. Resume of time freeze.

initialization value of the Global Time Base. The initialization value can be

**configurable startup value if configured as Time Master**

The configuration depends on the capabilities of the HW and whether

- Time Master - Time Slave - Time Gateway

references: - OS counter

**startup if configured as Time Slave**

*Rationale:* Startup with a known default value.

either

with 0 at startup.

- Ethernet HW clock

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01432)

**6.1.2.2 Initialization**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* --

⌋ (RS\_BRF\_01432)

⌋ (RS\_BRF\_01432)

⌈

⌈

⌈

12 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Manager shall periodically synchronize the corresponding schedule table(s)

Synchronous means, that they shall start with a well defined and guaranteed relative offset (e.g. relative offset "0", means the execution shall occur at the

customer with the definition of time. In this case, the customer does not require any additional algorithm for synchronization, and reacts on Time

access to the Synchronized Time Base. The Synchronized Time-Base Manager shall provide an interface for customers to access the Synchronized Time Base, i.e., to read the current time and status. The customers shall always access a Synchronize Time Base via the

*Dependencies:* -- *Supporting Material:* --

**6.1.2.3 Normal Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**modules**

*Type:* Valid

*Rationale:* Separation of Concerns:

⌋ (RS\_BRF\_01432)

**Synchronized Time Base**

⌋ (RS\_BRF\_01432)

**6.1.2.3.1 [SRS\_StbM\_20002] The StbM shall trigger registered customers**

to the configured Time Bases.

same point in time).

Base Synchronization by the StbM.

*Description:* If OS is configured as triggered customer, the Synchronized Time-Base

*Rationale:* The Synchronized Time-Base Manager offers the option of synchronizing the

*Use Case:* An arbitrary number of RunnableEntities must be executed synchronously.

**6.1.2.3.2 [SRS\_StbM\_20003] The StbM shall allow customers to have access to the** 

Synchronized Time-Base Manager. *Rationale:* The Synchronized Time-Base Manager offers the possibility to the

error logging.

*Description:* The Synchronized Time-Base Manager shall allow active customers to have

customers to access the definition of time if required.

*Use Case:* The DEM wants to know the current definition of time in order to clock the

**6.1.2.3.3 [SRS\_StbM\_20013] The StbM shall provide time information for Timesync**

*Description:* The Synchronized Time-Base Manager shall allow the Timesync modules to have access to time information managed by the StbM.

> The Synchronized Time-Base Manager does not provide its own time agreement protocol / network time protocol. The StbM leaves this to the Timesync modules (<Bus>TSyn). However, for the time agreement protocol / network time protocol the Timesync modules depend on time information

⌋ (RS\_BRF\_01432)

⌈

⌈

⌈

13 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

managed by the StbM. Thus, they need access to it.

Local Time Base to the Global Time provided by the bus specific Timesync module each time a valid Time Base value from the <Bus>TSyn is received.

A valid Global Time Base value overwrites the value of the Local Time Base

 Availability of time information. Even if synchronization fails on the bus (for a Time Slave), the module is still be able to provide a time value.

format, which is compatible to IEEE 802.1AS and allows for a resolution of

**Note:** The actual resolution of the time value for a Time Base depends on the Timesync module capabilities. The StbM adjusts the time value as

Note: Some Timesync modules transmit time formats with 4 instead of 6

**6.1.2.3.4 [SRS\_StbM\_20014] The StbM shall synchronize on Time Slave side its Time** 

*Description:* If configured as Time Slave for a Time Base, the StbM shall synchronize its

**6.1.2.3.5 [SRS\_StbM\_20016] The StbM shall continuously maintain its Time Bases** 

*Description:* The StbM shall maintain its Time Bases based on a local reference clock.

As a reference clock the StbM accesses:

General Purpose Timer (GPT)

*Rationale:* Time Base is managed by only one instance within the Global Time

**6.1.2.3.6 [SRS\_StbM\_20021] The StbM shall use a time format with a resolution of 1** 

*Description:* The StbM shall use independently of the Timesync modules the same time

OS counter

cluster.

1ns.

needed.

Local Time Base.

Ethernet HW clock

**Base on reception of a Time Master value**

immediately.

**based on a Time Base reference clock**

*Rationale:* Rapid time synchronization

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01432)

**ns**

*Type:* Valid

⌋ (RS\_BRF\_01432)

⌋ (RS\_BRF\_01432)

⌈

⌈

⌈

14 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

bytes for the 'seconds' part of the time. *Rationale:* Time Base harmonization between all buses regarding design of Global /

**6.1.2.3.7 [SRS\_StbM\_20025] The StbM shall maintain the synchronization status of a** 

*Description:* The StbM shall maintain the synchronization status of a Time Base and

**6.1.2.3.8 [SRS\_StbM\_20026] The StbM shall allow customer on master side to set the**

*Description:* If configured as Time Master the StbM shall allow the customer to set the

**6.1.2.3.9 [SRS\_StbM\_20064] The StbM shall allow customers on master side to** 

*Description:* If configured as Time Master the StbM shall allow the customer to trigger

**6.1.2.3.10[SRS\_StbM\_20027] The StbM shall allow Timesync modules to read the** 

time transmission by the Timesync modules immediately. That is, the Timesync modules shall not wait for the next cyclic transmission, but force

*Rationale:* Allows Time Base qualification, if required by customer.

Global Time Base.

**trigger time transmission by the Time Providers**

immediate transmission.

*Rationale:* Allows Global Time Base adjustment

*Rationale:* Allows faster re-synchronization

**offset value of an Offset Time Base**

Time Base. *Rationale:* Allows usage of Offset Time Base.

provide the customer access to this synchronization status

*Use Case:* --

*Supporting Material:* --

**Time Base**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**global time**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01432)

⌋ (RS\_BRF\_01432)

⌋ (RS\_BRF\_01432)

⌋ (RS\_BRF\_01432)

⌈

⌈

⌈

⌈

*Dependencies:* ["\[6\],](#page-28-6) Annex C/C1"

15 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description:* The StbM shall allow Timesync modules to read the offset value of an Offset

**6.1.2.3.11[SRS\_StbM\_20028] The StbM shall allow customers and Timesync modules**

*Description:* If configured as Time Master the StbM shall allow customers and Timesync modules to set the offset value of a Time Base.

**6.1.2.3.12[SRS\_StbM\_20029] The StbM shall allow customers to read User Data** 

**6.1.2.3.13[SRS\_StbM\_20030] The StbM shall allow customers to set User Data** 

*Description:* If configured as Time Master the StbM shall allow customers to set User

**6.1.2.3.14[SRS\_StbM\_20054] The StbM shall notify customers about status events**

*Description:* The StbM shall notify customers (Event Notification Customers) about Time

*Rationale:* Immediate information about status change to avoid unnecessary polling. *Use Case:* Status update to application, on (re-)synchronisation by a Timesync

Data propagated via the Time Synchronization protocol.

**propagated via the Time Synchronization protocol**

Base related status events

message on Time Slave side.

*Description:* If configured as Time Slave the StbM shall allow customers to read User

Data propagated via the Time Synchronization protocol.

**to set the offset value of an Offset Time Base**

*Rationale:* Allows usage of Offset Time Base as Time Master.

**propagated via the Time Synchronization protocol**

*Rationale:* Allows usage of User Data as Time Slave.

*Rationale:* Allows usage of User Data as Time Master.

⌋ (RS\_BRF\_01432)

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01432)

⌋ (RS\_BRF\_01432)

⌋ (RS\_BRF\_01432)

⌋ (RS\_BRF\_01432)

⌈

⌈

⌈

⌈

⌈

16 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**6.1.2.3.15 [SRS\_StbM\_20056][ The StbM shall notify customers about a set time**

Global Time has reached a time value, which has been previously set by the

Time Base, the StbM shall provide a recording mechanism of Time Base

deviations) between Time Slaves and the Global Time Master is measured

offset between the current value of the Local Time Base and the received value of the Global Time Base is removed smoothly by adding an additional rate correction term instead of applying a hard leap to the Local Time Base.

*Description:* The StbM shall notify customers (Event Notification Customers), when the

*Rationale:* Immediate information, when a given time is reached to avoid unnecessary

*Use Case:* Synchronization of actions over the whole network (e.g., Turning different

lights on or off at a specific time)

**6.1.2.3.16 [SRS\_StbM\_20057] The StbM shall provide measurement data to the** 

relevant data for Time Slaves.

precision of Time Bases.

**6.1.2.3.17[SRS\_StbM\_20065] The StbM shall support rate correction**

Bases.

and corrected.

correction.

*Description:* To verify the precision of each Local Time Base compared to the Global

*Rationale:* During development measurement support is required to validate the

*Description:* The StbM shall support rate measurement and rate correction for Time

**6.1.2.3.18[SRS\_StbM\_20067] The StbM shall support smooth offset correction**

*Rationale:* The precision of Time Bases is improved if the rate deviation (due to clock

*Description:* The StbM shall support smooth offset correction by applying additional rate

*Rationale:* Leaps within the Local Time Base are avoided after resynchronization if the

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**application**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01432)

⌋ (RS\_BRF\_01432)

⌋ (RS\_BRF\_01432)

⌋ (RS\_BRF\_01432)

⌈

⌈

⌈

customer

polling.

17 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**6.1.2.4.1 [SRS\_StbM\_20020] The StbM shall support storage of the Time Base value at** 

*Description:* If configured as Time Master, the StbM shall support storage of the last

*Rationale:* Startup with a dedicated Time Base value. Support of time freeze.

**6.1.2.5.1 [SRS\_StbM\_20007] The StbM shall provide fault detection mechanisms**

*Description:* The Synchronized Time-Base Manager shall provide fault detection

*Rationale:* Part of the vehicle dynamic subsystem must guarantee a concurrent

**6.1.3.1.1 [SRS\_StbM\_20010] The StbM shall provide a system service interface to** 

*Description:* The Synchronized Time-Base Manager shall be located in the AUTOSAR

*Rationale:* A Synchronized Time is required by customers in application and in the

*Use Case:* An application SW-C wants to get informed about the current value of a Time

mechanisms. It must detect the following state changes:

Errors during customer / provider call

Loss/Re-Establishment of Synchronized Time Bases

execution of their distributed functionality. If a synchronization loss is detected, the subsystem must trigger appropriate counteractions.

Service Layer and provide its services to customers in the application and in

It provides its services via a Standardized AUTOSAR Interface to customers in the application and via a standardized C-API to customers in the BSW.

Global Time value to non-volatile memory at shutdown.

**shutdown if configured as Time Master**

**6.1.2.4 Shutdown Operation**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**6.1.2.5 Fault Operation**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

<span id="page-17-0"></span>**6.1.3 Non-Functional Requirements**

the BSW.

BSW.

Base

**6.1.3.1 Design Requirements**

**applications**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01408, RS\_BRF\_01432)

⌋ (RS\_BRF\_01432)

⌋ (RS\_BRF\_01432)

⌈

⌈

⌈

18 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The resolution of the received Time Base might be vary depending on the origin bus. In such cases, the StbM adjusts the time value properly. If the ECU is configured as Time Master, reading the Time Base value is

**6.1.3.1.2 [SRS\_StbM\_20012] The StbM shall provide a bus independent customer** 

*Description:* The StbM shall provide a bus independent customer interface and time

*Rationale:* Hide bus / physical layer specific details to decouple application/ customers

*Dependencies:* The <Bus>TSyn will do the conversion to a bus independent time format.

**interface**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

**6.1.3.2 Resource Usage**

**6.1.3.3 Timing Requirements**

⌋ (RS\_BRF\_01000)

None

None

format.

furthermore possible.

from the lower layers

⌈

19 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-19-0"></span>**6.2 Time Synchronisation over CAN**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01660)

⌋ (RS\_BRF\_01660)

⌋ (RS\_BRF\_01660)

⌈

⌈

⌈

⌈

**Synchronization transmission**

*Rationale:* Time Synchronization protocol.

**6.2.1.1.1 [SRS\_StbM\_20031] The CAN Timesync module shall trigger Time Base** 

Synchronization protocol sequence:

Cyclic triggering

**after reception of a valid Timesync messages**

**protect the Time synchronization protocol**

time information. *Rationale:* Detection of wrong protocol sequences and data.

*Rationale:* Synchronization of Local Time Base to Global Time Base

*Description:* If configured as Time Master for a Time Base the CAN Timesync module

Immediate triggering on demand

**6.2.1.1.2 [SRS\_StbM\_20032] The CAN Timesync Module shall provide the Time Base**

*Description:* If configured as Time Slave, the CAN Timesync Module shall provide the

**6.2.1.1.3 [SRS\_StbM\_20033] The CAN Timesync module shall support means to** 

**6.2.1.1.4 [SRS\_StbM\_20034] The CAN Timesync Module shall detect and handle timeout and integrity errors in the Time Synchronization protocol**

*Rationale:* Error handling / detection for Time Synchronization protocol

*Description:* The CAN Timesync module shall support means (e.g. sequence counter,

forwarded to the StbM to update the Local Time Base.

shall support two ways to trigger the transmission of the Time

Time Base after reception of valid Timesync mesages. This Time Base is

CRC) to protect the Time Synchronization protocol against corruption of the

20 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description:* The CAN Timesync Module shall monitor the Time Synchronization protocol for timeout and integrity (e.g. sequence counter, CRC).

measurement and synchronization over CAN, which is made up of a sequence of a SYNC (synchronization) and a FUP (follow-up) message to

**measurement and synchronization protocol to transmit and receive an offset** 

synchronization) and an OFNS (offset adjustment) message.

transmission / reception of an offset value via the time measurement and synchronization protocol, which is made up of a sequence of an OFS (offset

specific data via the time measurement and synchronization protocol.

Note: for CAN FD the sequence may consist only of tranmitting an extended

*Description:* Additionally to the actual timestamp the CAN Timesync module shall support

**6.2.1.1.7 [SRS\_StbM\_20037] The CAN Timesync module shall support user specific data within the time measurement and synchronization protocol**

*Description:* The CAN Timesync module shall support transmission / reception of user

**6.2.1.1.8 [SRS\_StbM\_20038] The CAN Timesync configuration shall allow the** 

**CanTSyn to support different roles for a Time Base**

**6.2.1.1.5 [SRS\_StbM\_20035] The CAN Timesync module shall support a protocol for** 

*Description:* The CAN Timesync module shall support a protocol for precise time

**precise time measurement and synchronization over CAN**

achieve higher precision.

**6.2.1.1.6 [SRS\_StbM\_20036] The CAN Timesync module shall use the time** 

*Rationale:* Basic Time Synchronization mechanism.

OFS message.

*Rationale:* Allows usage of user specific data.

roles:

- Time Master - Time Slave - Time Gateway

*Rationale:* Additional Offset Time Synchronization mechanism.

⌋ (RS\_BRF\_01660)

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**value**

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋ (RS\_BRF\_01660)

⌋ (RS\_BRF\_01660)

*Type:* Valid

⌋ (RS\_BRF\_01660)

⌈

⌈

⌈

⌈

21 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description:* The CAN Timesync configuration shall allow the CanTSyn to fulfill 3 different

extended message formats for CAN FD which allows to transmit more than 8

By using extended message formats for CAN FD it shall be possible to transmit an Offset Time Base within a single extended Timesync message

instead of distributing it to two consecutive Timesync messages.

with respect to Global (vehicle wide) Time synchronization. In each role specific functionality is enabled / disabled.

*Rationale:* Support of specific communication port role in a given Time Domain.

**6.2.1.1.9 [SRS\_StbM\_20068] The CAN Timesync module shall support classic CAN** 

bytes in a CAN frame.

*Rationale:* Optimization for CAN FD by using longer CAN messages.

*Description:* The CAN Timesync module shall use message formats for classic CAN and

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**and CAN FD**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01660)

⌋ (RS\_BRF\_01660)

⌈

22 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-22-0"></span>**6.3 Time Synchronisation over FlexRay**

**Synchronization transmission**

*Rationale:* Time Synchronization protocol.

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01660)

⌋ (RS\_BRF\_01660)

⌋ (RS\_BRF\_01660)

⌈

⌈

⌈

⌈

**6.3.1.1.1 [SRS\_StbM\_20039] The FlexRay Timesync module shall trigger Time Base** 

Synchronization protocol sequence:

Cyclic triggering

**after reception of a valid protocol information**

**protect the Time Synchronization protocol**

time information. *Rationale:* Detection of wrong protocol sequences and data.

*Rationale:* Synchronization of Local Time Base to Global Time Base

*Description:* If configured as Time Master for a Time Base the FlexRay Timesync module

Immediate triggering on demand

**6.3.1.1.2 [SRS\_StbM\_20040] The FlexRay Timesync module shall provide a Time Base**

*Description:* If configured as Time Slave, the FlexRay Timesync Module shall provide a

**6.3.1.1.3 [SRS\_StbM\_20041] The FlexRay Timesync module shall support means to** 

*Description:* The FlexRay Timesync module shall support means (e.g. sequence counter,

Time Base after reception of a valid protocol information (SYNC message). This Ttime Base is forwarded to the StbM to update the Local Time Base.

CRC) to protect the Time Synchronization protocol against corruption of the

shall support two ways to trigger the transmission of the Time

23 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**6.3.1.1.4 [SRS\_StbM\_20042] The FlexRay Timesync Module shall detect and handle timeout and integrity errors in the Time Synchronization protocol**

*Description:* The FlexRay Timesync module shall monitor the Time Synchronization

*Rationale:* Error handling / detection for synchronization protocol

protocol for timeout and integrity (e.g. sequence counter, CRC).

measurement and synchronization over FlexRay, which is made up of a

support transmission / reception of an offset value via the time measurement and synchronization protocol, which is made up of a sequence of OFS

**6.3.1.1.5 [SRS\_StbM\_20043] The FlexRay Timesync module shall support a protocol for precise time measurement and synchronization over FlexRay**

*Description:* The FlexRay Timesync module shall support a protocol for precise time

**6.3.1.1.6 [SRS\_StbM\_20044] The FlexRay Timesync module shall use the time** 

(offset synchronization) messages.

**6.3.1.1.7 [SRS\_StbM\_20045] The FlexRay Timesync module shall support user** 

**6.3.1.1.8 [SRS\_StbM\_20046] The FlexRay Timesync configuration shall allow the** 

*Description:* The FlexRay Timesync configuration shall allow the FrTSyn to fulfill 3

**FrTSyn to support different roles for a Time Base**

different roles: - Time Master - Time Slave - Time Gateway

**specific data within the time measurement and synchronization protocol**

*Description:* The FlexRay Timesync module shall support transmission / reception of user

specific data via the time measurement and synchronization protocol.

*Rationale:* Additional offset time synchronization mechanism.

*Rationale:* Allows usage of user specific data.

*Description:* Additionally to the actual timestamp the FlexRay Timesync module shall

*Rationale:* Basic Time Synchronization mechanism.

sequence of SYNC (synchronization) messages.

**measurement and synchronization protocol to transmit and receive an offset** 

⌋ (RS\_BRF\_01660)

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**value**

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋ (RS\_BRF\_01660)

⌋ (RS\_BRF\_01660)

*Type:* Valid

⌋ (RS\_BRF\_01660)

⌈

⌈

⌈

⌈

24 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Rationale:* Support of specific communication port role in a given Time Domain.

with respect to Global (vehicle wide) Time synchronization. In each role specific functionality is enabled / disabled.

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01660)

25 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-25-0"></span>**6.4 Time Synchronization over Ethernet**

**Synchronization transmission**

*Rationale:* Time Synchronization protocol.

**802.1AS as well as AUTOSAR extensions**

**(pre)configuration of IEEE 802.1AS Pdelay**

messages.

*Rationale:* Time Synchronization protocol.

format. *Rationale:* Time Synchronization protocol.

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋ (RS\_BRF\_01660)

⌋ (RS\_BRF\_01660)

⌋ (RS\_BRF\_01660)

⌈

⌈

⌈

⌈

**6.4.1.1.1 [SRS\_StbM\_20047] The Ethernet Timesync module shall trigger Time Base** 

*Description:* If configured as Time Master for a time base the Ethernet Timesync module

Immediate triggering on demand

Synchronization protocol sequence:

**6.4.1.1.2 [SRS\_StbM\_20048] The Ethernet Timesync module shall support IEEE** 

*Description:* The Ethernet Timesync module shall support IEEE 802.1AS ["\[6\],](#page-28-6) chapter 11"

**6.4.1.1.3 [SRS\_StbM\_20066] The Ethernet Timesync module shall support a static** 

*Description:* The Ethernet Timesync module shall support a static (pre)configuration of

in terms of Sync, Follow\_Up (time synchronization) and Pdelay\_Req, Pdelay\_Resp, Pdelay\_Resp\_Follow\_Up (delay measurement) as well as AUTOSAR extensions belonging to the Addressing scheme and message

IEEE 802.1AS Pdelay values as alternative to the Pdelay measuring protocol which uses Pdelay\_Req, Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up

synchronization protocol / communication (e.g. Transceiver Link State Lost).

Cyclic triggering

shall support two ways to trigger the transmission of the Time

26 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**6.4.1.1.4 [SRS\_StbM\_20051] The Ethernet Timesync module shall detect and handle** 

*Description:* The Ethernet Timesync module shall detect and handle errors in

**errors in synchronization protocol / communication**

*Rationale:* Error handling / detection for synchronization protocol.

**6.4.1.1.5 [SRS\_StbM\_20052] The Ethernet Timesync configuration shall allow the** 

*Description:* The Ethernet Timesync configuration shall allow the EthTSyn to fulfill 3

*Rationale:* Support of specific communication port role in a given Time Domain.

**6.4.1.1.6 [SRS\_StbM\_20058] The Ethernet Timesync module shall provide the** 

*Rationale:* Allow detailed analysis of the Time Synchronization mechanisms

**6.4.1.1.7 [SRS\_StbM\_20059] The Ethernet Timesync module shall access all communication ports belonging to Time Synchronization**

*Description:* The Ethernet Timesync module shall capture and provide measurement data

*Description:* The Ethernet Timesync module shall access Time Synchronization relevant

Controller, all Ports of local and external Switches. *Rationale:* Allow detailed calculation along to a HW passage of Time Synchronization

for Time Synchronization relevant parameters (e.g. Link Delay).

data belonging to each communication port. This includes the local Ethernet

with respect to Global (vehicle wide) Time synchronization. In each role specific functionality is enabled / disabled.

**EthTSyn to support different roles for a Time Base**

different roles: - Time Master - Time Slave - Time Gateway

**precision of Synchronized Time Bases**

messages

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋ (RS\_BRF\_01660)

⌋ (RS\_BRF\_01660)

⌋ (RS\_BRF\_01660)

⌋ (RS\_BRF\_01660)

⌈

⌈

⌈

⌈

27 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description:* If configured as Time Slave, the Ethernet Timesync Module shall provide a

**6.4.1.1.8 [SRS\_StbM\_20060] The Ethernet Timesync Module shall provide a Time**

**Base after reception of a valid protocol information**

Time Base after reception of a valid protocol information (Sync + Follow\_Up message). This time base is forwarded to the StbM to update the Local Time

CRC) to protect the Time Synchronization protocol against corruption of the

user specific data via the time measurement and synchronization protocol.

Timesync module shall support transmission / reception of an Offset Time

Base.

**protect the Time Synchronization protocol**

time information. *Rationale:* Detection of wrong protocol sequences and data.

*Rationale:* Allows usage of user specific data.

**receive Offset Time Bases**

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01660)

⌋ (RS\_BRF\_01660)

⌋ (RS\_BRF\_01660)

⌋ (RS\_BRF\_01660)

⌈

⌈

⌈

*Rationale:* Synchronization of Local Time Base to Global Time Base

**6.4.1.1.9 [SRS\_StbM\_20061] The Ethernet Timesync module shall support means to** 

**6.4.1.1.10[SRS\_StbM\_20062] The Ethernet Timesync module shall support user** 

**6.4.1.1.11[SRS\_StbM\_20063] The Ethernet Timesync module shall use the Time** 

*Description:* In addition to the transmission of Synchronized Time Bases the Ethernet

*Rationale:* Additional Offset Time Synchronization mechanism.

Base value via the Time Synchronization protocol.

**Synchronization protocol for Synchronized Time Bases to transmit and** 

*Description:* The Ethernet Timesync module shall support means (e.g. sequence counter,

**specific data within the time measurement and synchronization protocol**

*Description:* The Ethernet TimeSync module shall support transmission / reception of

28 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-28-0"></span>**7 References** 

[1] Glossary

<span id="page-28-1"></span>**7.1 AUTOSAR Deliverables**

<span id="page-28-5"></span>AUTOSAR\_TR\_Glossary.pdf [2] Specification of Timing Extensions

[3] Software Standardization Template

<span id="page-28-3"></span>[4] Layered Software Architecture

<span id="page-28-2"></span>**7.2 Related standards and norms**

AUTOSAR\_TPS\_TimingExtensions.pdf

<span id="page-28-6"></span>[6] IEEE Standard 802.1AS™- 30 of March 2011

[7] IEC 7498-1 The Basic Model, IEC Norm, 1994

AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-28-4"></span>AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf [5] Requirements on Synchronized Time-Base Manager

AUTOSAR\_SWS\_SynchronizedTimeBaseManager.pdf

<http://standards.ieee.org/getieee802/download/802.1AS-2011.pdf>

29 of 29 Document ID 420: AUTOSAR\_SRS\_SynchronizedTimeBaseManager - AUTOSAR confidential -