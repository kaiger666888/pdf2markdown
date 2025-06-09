Modifications to enhance the precision of Global Time Synchronization

clarifications / editorial changes; For

Corrections and clarification on how to

Clarifications on Time Base Status and

clarifications / editorial changes; For

Time precision measurement support

Time/status notification mechanism

Various enhancements and corrections

Config parameter argument added to

StbM\_TimeStampRawType changed

StbM\_BusSetGlobalTime allow NULL

'const' added to input arguments

Debugging support marked as

Additional minor corrections /

details please refer to the ChangeDocumentation

apply rate correction

Time Leap behavior

Rate Correction added

added

added

StbM\_Init

as userDataPtr

passed by pointer

uint32

obsolete

Additional minor corrections /

details please refer to the ChangeDocumentation

**Document Title** Specification of Synchronized

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 421

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

Time-Base Manager

1 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Concept "Global Time

functionality, e.g.:

schedule tables.

Maintenance

added

removed

Editorial changes

documentation

General Rollout

SWS\_BSWGeneral

removed

provision

Synchronization" incorporated to

functionality and to support new

 support for gateways to enable time domains spanning several busses Due to deficiencies R4.0/1 content has been removed (e.g. customer API +

polling of time-base providers). Exception: API to synchronize OS

Clarification on Autonomous Time

Parameter StbMMainFunctionPeriod

Requirements StbM\_0030 and 00035

 Restructuring of and clarification w.r.t. Service Interface related chapters Parameters StbMFlexRayClusterRef / StbMTtcanClusterRef set to obsolete

Removed chapter(s) on change

Contradictions in error handling

 Added chapter service interfaces Added Subchapter 3.x due to SWS

Reworked according to the new

Added functionality for absolute time

Added "Known Limitations"

support of CAN and Ethernet

replace (and by that improve) original

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Administration

Administration

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SRS\_General: SRS\_BSW\_00004

SWS Documents.

Initial Release

 Binding character of the Standardized AUTOSAR Interfaces mentioned in the

Missing Port Driver DET Error Codes

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

3 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

4 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

10.1 How to read this chapter [..........................................................................127](#page-126-1) 10.2 [Containers and configuration parameters](#page-126-2) ................................................127 10.2.1 [StbM..................................................................................................127](#page-126-3) 10.2.2 [StbMGeneral.....................................................................................128](#page-127-0) 10.2.3 [StbMSynchronizedTimeBase............................................................131](#page-130-0) 10.2.4 StbMTimeCorrection [.........................................................................138](#page-137-0) 10.2.5 StbMLocalTimeClock [........................................................................142](#page-141-0) 10.2.6 StbMTimeRecording [.........................................................................143](#page-142-0) 10.2.7 [StbMNotificationCustomer.................................................................146](#page-145-0) 10.2.8 [StbMTriggeredCustomer...................................................................148](#page-147-0) 10.3 Constraints [...............................................................................................149](#page-148-0) 10.4 [Published Information...............................................................................150](#page-149-0)

11 Not applicable requirements [........................................................................151](#page-150-0)

7 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-7-0"></span>**1 Introduction and Functional Overview**

Synchronized Time-Base Manager (StbM) module.

<span id="page-7-1"></span>bases on other nodes of a distributed system.

**Synchronization of RunnableEntities**

same point in time).

software components.

passage of time.

required.

<span id="page-7-2"></span>**1.2 Functional Overview**

modules.

**Provision of absolute time value**

Typical examples of this use case are:

**1.1 Use Cases**

This document specifies the functionality, API and the configuration of the

The purpose of the Synchronized Time-Base Manager is to provide Synchronized Time Bases to its customers, i.e., time bases, which are synchronized with time

An arbitrary number of RunnableEntities must be executed synchronously. Synchronous means that they shall start with a well-defined and guaranteed relative offset (e.g. relative offset "0", means the execution shall occur at the

Such a requirement can be specified by the AUTOSAR Timing Extensions [\[10\]](#page-20-2) and must be fulfilled independently of the actual deployment of the

Typcial examples of this use case are the sensor data read out or

The application (and other BSW modules) shall provide a central module that is responsible for the provision of information about the absolute time and

Sensor data fusion: Data from various sensor systems like radar or

 Event data recording: In some cases, e.g. crash, it is desirable to store data about the events and the internal state of different ECUs. For a temporal correlation of these events and states a common time base is

Access to synchronized calendar time for diagnostic events storage.

stereo multi-purpose cameras can be temporally correlated.

Two main use cases are supported by the Synchronized Time-Base Manager:

synchronous actuator triggering by different RunnableEntities.

8 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

[Figure 1](#page-8-0) illustrates how the Synchronized Time-Base Manager interacts with other

<<Notificaiton Customer>> **SW-C**

<sup>1</sup> <sup>2</sup>

**Synchronized Time-base Manager** <<Triggered Customer>> **OS**

The Synchronized Time-Base Manager itself does not provide means like network time protocols or time agreement protocols to synchronize its (local) Time Bases to Time Bases on other nodes. It interacts with the <Bus>TSyn modules of the BSW to achieve such synchronization. Those modules take as shown in [Figure 1](#page-8-0) the role of

With the information retrieved from the provider modules, the Synchronized Time-Base Manager is able to synchronize its Time Bases to Time Bases on other nodes.

BSW modules and SW-C, which take the role of a customer, consume the time information provided and managed by the Synchronized Time-Base Manager. Three

Thus, the Synchronized Time-Base Manager acts as Time Base broker by offering the customers access to Synchronized Time Bases. Doing so, the Synchronized

Providing access to Synchronized Time Bases between the updates of the Time Base Providers is usually realized by using a Hardware Reference Clock; often in combination with a Software Counter which keeps track of the Hardware Reference Clock's overflows. Together Software Counter and Hardware Reference clock form the Virtual Local Time (despite the name the Virtual Local Time is an actually

a [Time Base Provider](#page-12-0) and support above mentioned time protocols.

For a detailed description of those three types refer to chapter [2.2.8.](#page-13-0)

Time-Base Manager abstracts from the "real" Time Base provider.

4

5

<<Time Base Provider>> **<bus>TSyn**

<span id="page-8-0"></span>**Figure 1: Synchronized Time-Base Manager as broker**

types of customers may be distingushed:

a) Triggered customer b) Active customer c) Notification customer

realized implementation).

6

7

3

<<Active Customer>> **SW-C**

9 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Rate Deviation**

**Offset**

**Conversion Clock Rate**

**Rate**

The API for accessing the Synchronized Time Bases is provided to application

For the interaction with application software components, standardized

For the interaction with other BSW modules, respective interfaces are

This time is subsequently used to drive the time of the Time Bases, taking account

their Rate Deviations and Offsets to the Virtual Local Time.

**Correction**

**Local Instance of Synchronized Time Base**

<<Customer>> **OS / SW-C**

**Virtual Local Time**

**Software Counter Hardware Reference Clock (GPT)**

**Figure 2: Abstract Working Principle of the Synchronized Time-Base Manager**

software components as well as to other BSW modules:

specified in chapter [8.1.3.](#page-79-0)

AUTOSAR interfaces are specified in chapter [8.2.](#page-101-0)

**BusSetGlobalTime Time Progression-/**

10 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-10-0"></span>**2 Acronyms, Abbreviations, and Definitions**

<Bus>TSyn A bus specific Time Synchronization Provider module

CanTSyn Time Synchronization Provider module for CAN

EthTSyn Time Synchronization Provider module for Ethernet

FrTSyn Time Synchronization Provider module for FlexRay FUP message Follow-Up message for a Synchronized Time Base

the nanosecond part of the time)

OFS message Time Synchronization message for an Offset Time Base

SYNC message Time Synchronization message for a Synchronized Time Base

OFNS message Time Synchronization message for an Offset Time Base (containing

<span id="page-10-1"></span>**2.1 Acronyms and Abbreviations**

(G)TD (Global) Time Domain (G)TM (Global)Time Master

AVB Audio Video Bridging

DET Default Error Tracer ECU Electronic Control Unit

FRC Free running counter

GM(C) Grand Master (Clock)

PTP Precision Time Protocol

Timesync Time Synchronization

<span id="page-10-2"></span>TSD Time Sub-domain

TG Time Gateway

TS Time Slave

**2.2 Definitions**

<span id="page-10-3"></span>**2.2.1 Clock**

GTS Global Time Synchronization

StbM Synchronized Time-Base Manager

ETH Ethernet

FR FlexRay

**Description**

BMCA Best Master Clock Algorithm CAN Controller Area Network

**Abbreviation / Acronym:**

Acronyms, abbreviations, and definitions, which have a StbM local scope and therefore are not contained in the AUTOSAR glossary, appear in this local glossary.

11 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Definition:** A Clock references to a time capable hardware part of a microcontroller.

**Definition:** A Global Time Master is the global owner and origin for a certain Time

**Definition:** A Synchronized Time Base is a Time Base existing at a processing entity (actor / processor / node of a distributed system) that is synchronized with Time Bases at different processing entities. A Synchronized Time Base can be achieved by time protocols or time agreement protocols that derive the Synchronized Time Base in a defined way from one or more physical Time Bases. Examples are the

The synchronization will apply to the clock rate and optionally apply also to the clock

A Synchronized Time Base allows synchronized action of the processing units.

More than one Synchronized Time Base can exist at one processing unit, e.g. a FlexRay node will have the Synchronized Time Base retrieved from the FlexRay time agreement protocol in the network cluster but might also have a Synchronized Time Base derived from the time provided by a UTC time server (which is based on a set of atomic clocks). Both Synchronized Time Bases will probably have slightly different

 Progression of time, which denotes how time progresses, i.e. the rate (i.e. the rate is derived from a local quartz oscillator) and absolute changes of the time

 Ownership, which denotes who is the owner of the time base. A distributed FlexRay Time Base e.g. has multiple owners and the progression of time with respect to rate and offset corrections is a result of involving a subset of FlexRay

 Reference to the physical world, i.e. whether the Time Base is a relative Time Base counting local operation time of an ECU or representing an absolute time like UTC. A Time Base can have more than one reference, e.g. it can be a relative time

which in combination with an offset value also represents an absolute time.

value at certain point in times (e.g. effects of offset correction in FlexRay).

<span id="page-11-1"></span>Base and on the top of the Time Base hierarchy for that Time Base.

network time protocol (NTP) and FlexRay time agreement protocol.

<span id="page-11-2"></span>rate, and there is no relationship defined between their absolute values.

**Definition:** A Time Base is a unique time entity characterized by:

Synchronized Time Bases are often called "Global Time".

<span id="page-11-0"></span>**2.2.2 Global Time Master**

absolute value.

**2.2.4 Time Base**

nodes.

Examples of Time Bases in vehicles are:

Absolute, which is based on a GPS based time

**2.2.3 Synchronized Time Base**

12 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

 Relative, which represents the accumulated overall operating time of a vehicle, i.e. this Time Base does not start with a value of zero whenever the vehicle starts

A Pure Local Time Base is a Time Base with a local scope as it is neither propagated to other nodes nor received from other nodes. A Pure Local Time Base will only locally be set and read. It is therefore possible to have multiple Pure Local Time Bases with the same Time Domain number in various nodes in parallel. A Pure Local Time Base behaves like a Synchronized Time Base since it progresses in time, however it is not synchronized via Timesync Modules. Pure Local Time Bases

**Definition:** A Time Base Provider is the role that a <Bus>TSyn module takes for a given Time Base. Therefore a <Bus>TSyn module can contain only one Time Base provider or more than one Time Base provider. Time Base providers are either of type importer or exporter, whereas an importer acts as Time Slave and an exporter acts as Time Master. A Time Gateway consists of one Time Base importer and one or more Time Base exporters for a given Time Base. In order to limit the terminology

**Definition:** A Time Communication Port is a physical communication interface (in AUTOSAR coverable by the item: Physical Connector) at an ECU which is used to

**Definition:** A Time Communication Service is an interaction between Time Bases which is performed by Time Base providers. Time communication services are message based between a Time Master and one or more Time Slaves or between

<span id="page-12-1"></span>importers are denoted as slaves and exporters are denoted as masters.

**[Figure 3](#page-13-1) shows a network topology example and the related terminology.**

Relative, starting at zero when the ECU begins its operation

A Time Base implies the availability of a Clock.

<span id="page-12-0"></span>behaving like Offset Time Bases are not supported.

**Special case "Pure Local Time Base":**

**2.2.5 Time Base Provider**

**2.2.6 Time Communication Port**

**2.2.7 Time Communication Service**

one Time Slave and his Time Master.

<span id="page-12-2"></span>transport time information.

operating

13 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

14 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

This kind of customer autonomously calls the Synchronized Time-Base Manager

To read time information (arrow "2" in [Figure 1\)](#page-8-0) from the Synchronized

 To update (arrow "3" in [Figure 1\)](#page-8-0) the Time Base maintained by the Synchronized Time-Base Manager according to application information.

This kind of customer is triggered by the Synchronized Time-Base Manager (arrow "1" in [Figure 1\)](#page-8-0). Thus, the Synchronized Time-Base Manager itself is aware of the required functionality of the customer, and uses the defined interface

This kind of customer is notified by the Synchronized Time-Base Manager (arrow

Time Base status has changed (e.g. a timeout has occurred for a Time

Time Base value has reached a given value, which has been previously

This functionality is currently limited to synchronization of OS ScheduleTables.

"4" in [Figure 1\)](#page-8-0), if the following Time Base related events occur:

set by the customer (arrow "5" in [Figure 1\)](#page-8-0).

<span id="page-13-1"></span><span id="page-13-0"></span>**Figure 3: Terminology Example**

**2.2.8 Time Base Customer**

Time-Base Manager or

**a) Active Customer**

**b) Triggered Customer**

**c) Notification Customer**

Base)

of the customer to access it.

either

**Definition:** A Time Domain denotes which components (e.g. nodes, communication systems) are linked to a certain Time Base. A Time Domain can contain no or more than one Time Sub-domains. If the timing hierarchy of a Time Domain contains no Time Gateways, i.e. all nodes are connected to the same bus system, then there is no dedicated Time Sub-domain which otherwise would be equal to the Time Domain

**Definition:** A Time Gateway is a set of entities where one entity is acting as Time Slave for a certain Time Base. The other (one or more) entities are acting as Time Masters which are distributing this Time Base to sets of Time Slaves. A Timesync ECU can contain multiple Time Gateways. A Time Gateway can be connected to different types of bus systems (e.g. the slave side could be connected to a FlexRay

**Definition:** The Time Hierarchy describes how a certain Time Base is distributed, starting at the Global Time Master and being distributed across various Time

**Definition:** A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain

If a Time Master is also the owner of the Time Base then he is the Global Time Master. A Time Gateway typically consists of one Time Slave and one or more Time Masters. When mapping time entities to real ECUs it has to be noted, that an ECU could be Time Master (or even Global Time Master) for one Time Base and Time

A Pure Local Time Master is an entity which is the master of a Pure Local Time Base

**Definition:** A Time Slave is an entity which is the recipient for a certain Time Base within a certain segment of a communication network, being a consumer for this

<span id="page-14-2"></span>bus whereas the master side could be connected to a CAN bus system).

segment of a communication network, being a source for this Time Base.

<span id="page-14-4"></span>and which does therefore not propagate this time base to any Time Slave.

<span id="page-14-0"></span>**2.2.9 Time Domain**

**2.2.10 Time Gateway**

**2.2.11 Time Hierarchy**

**2.2.12 Time Master**

Slave for another Time Base.

**2.2.13 Time Slave**

Time Base.

Special Case "Pure Local Time Master":

<span id="page-14-3"></span>Gateways (if present) to various Time Slaves.

<span id="page-14-1"></span>itself.

15 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Definition:** A Time Sub-domain denotes which components (e.g. nodes) are linked

**Definition:** A Timesync ECU is an ECU which is part of a Time Domain by

**Definition:** Timesync Modules (<Bus>TSyn modules) are bus specific modules to receive or transmit time information on bus systems by applying bus specific mechanisms. A Timesync module can serve multiple communication buses of the

**Definition:** The Virtual Local Time is a time which is driven by the OS counter or a hardware clock and which in turn drives a Synchronized Time Base. The associated Synchronized Time Base has an offset to the Virtual Local Time. For Time Slaves there is usually also a deviation in rate caused by different clock drifts of the HW

The term Virtual Local Time describes a Time Base whose time progresses

In addition, Virtual Local Time Bases can be used to measure timespans, i.e., for

Virtual Local Time Bases are based on a hardware clock and can be derived from

Ethernet freerunning counter (used for ingress and egress timestamping)

local instances of Synchronized Time Bases (in either Master or Slave)

<span id="page-15-1"></span>to a certain Time Base whereas the scope is limited to one communication bus.

<span id="page-15-2"></span>containing one or more Time Slaves or Time Masters.

reference clocks used by Time Master and Time Slave.

Virtual Local Time Bases are necessary for interpolating

rate correction measurement intervals or timeouts.

and Offset Time Bases (in case of rate correction)

It is possible to use different Virtual Local Time Bases in parallel.

<span id="page-15-0"></span>**2.2.14 Time Sub-domain**

**2.2.15 Timesync ECU**

**2.2.16 Timesync Module**

**2.2.17 Virtual Local Time**

monotonously without jumps.

various sources: OS counter GPT counter

duration (1 ns).

Pure Local Time Bases

<span id="page-15-3"></span>same type.

16 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Although the different counter sources vary regarding tick duration and counter width, each derived Virtual Local Time Base has the same width (64 bit) and tick

To achieve this, it is necessary to count overflows of the counters and to convert

**Definition:** Time Correction in Time Slaves is the process of adjusting the value of

In Time Masters, Time Correction is the process of eliminating the deviation of an

Time Correction can be divided into Rate Correction, which corrects rate deviations and Offset Correction, which corrects absolute time deviations. Offset Correction can be furthermore divided into (Offset Correction By) Jump Correction or (Offset

**Time Correction**

**Offset Correction Rate Correction**

 Rate Deviation: This means that the time progresses at different rates in the local instance of the Time Base and the Global Time Base. Such deviations can occur if, for example, the local hardware reference clock is driven by a crystal whose frequency is off due to manufacturing tolerances and/or thermal

 Time Offset: This means that the local instance of the Time Base and the Global Time Base are not synchronized precisely. Such deviations occur when the rate of the local hardware reference clock is not accurate and because the synchronization with the global Time Base is influenced by jitter

the local instance of the Time Base to the value of the Global Time Base.

Offset Clock compared to its corresponding Synchronized Time Base.

**Jump Correction Rate Adaption**

effects, software delays and counter granularities.

<span id="page-16-0"></span>counter specific tick durations if required.

**2.2.18 Time Correction**

Correction By) Rate Adaption.

**Figure 4 Time Correction Hierarchy**

effects.

**Note**:

17 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Time progression

**TTBGlobal**

**Definition:** Rate Correction corrects the rate-deviation of a local hardware reference clock. This correction is done by a [multiplicative](http://www.dict.cc/englisch-deutsch/multiplicative.html) correction factor which is used in addition to the clock's preconfigured rate. Rate Correction determines the correction factor in the scope of a measurement. This correction factor is however not fixed but

The working principle of Rate Correction is not to adjust the local hardware reference clock in order to let it progress with the correct rate. Instead Rate Correction only corrects the values of the local instance of the Time Base on-the-fly when they are

Time Offset

**Figure 5: Time Deviations Rate Correction**

updated after each successful measurement.

Rate Deviation

**TTBLocal**

read.

**Figure 6: Rate Correction**

18 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Definition:** Offset Correction corrects absolute time deviations (offsets). Depending on the magnitude of the offset and the configuration of StbM, this correction is either

Offset Correction is independent from Rate Correction. It is performed each time the

**Definition:** Jump Correction corrects absolute time offsets in a single step by adding the offset to the local instance of the Time Base (which is equivalent to taking over

**Definition:** Rate Adaption corrects time offsets gradually within a predefined timespan. Hereto, Rate Adaption switches the rate of the local instance of the Time Base temporarily to a different value. This rate is chosen to completely eliminate the

Like Rate Correction, Rate Adaption does not adjust the local instance of the Time Base (including hardware reference clock). It merely corrects the clock values on-

**Note:** Rate Adaption and Rate Correction use a similar mechanism. They are

<span id="page-18-1"></span>local instance of the Time Base is synchronized to its Global Time Base.

<span id="page-18-0"></span>**2.2.19 Offset Correction**

**2.2.20 Jump Correction**

the value of the Global Time Base).

<span id="page-18-2"></span>**Figure 7: Offset Jump Correction**

offset within the preconfigured timespan.

however completely independent from each other.

**2.2.21 Rate Adaption**

the-fly when they are read.

performed by Jump Correction or Rate Adaption.

19 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

20 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Figure 8: Offset Rate Adaption**

<span id="page-20-0"></span>**3 Related documentation**

[2] Layered Software Architecture

[3] Specification of ECU Configuration

<span id="page-20-4"></span>[4] Specification of Operating System AUTOSAR\_SWS\_OS.pdf

[5] Specification of FlexRay Interface

[6] Specification of CAN Interface

AUTOSAR\_EXP\_VFB.pdf

[8] Software Component Template

<span id="page-20-2"></span>[10] Specification of TimingExtensions

AUTOSAR\_SWS\_RTE.pdf

[7] Virtual Functional Bus

[15] Specification of RTE

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_FlexRayInterface.pdf

AUTOSAR\_SWS\_CANInterface.pdf

[9] Basic Software Module Description Template

AUTOSAR\_TPS\_TimingExtensions.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[13] General Requirements on Basic Software Modules

<span id="page-20-3"></span>[14] General Specification of Basic Software Modules

<span id="page-20-5"></span>[16] Specification of Synchronized Time-Base Manager

AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline.pdf

[1] Requirements on Synchronized Time-Base Manager

AUTOSAR\_SRS\_SynchronizedTimeBaseManager.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-20-1"></span>**3.1 Input documents** 

21 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-21-0"></span>**3.2 Related standards and norms**

<span id="page-21-1"></span>**3.3 Related specification**

<span id="page-21-2"></span>[17] IEEE Standard 802.1AS™- 30 of March 2011

<http://standards.ieee.org/getieee802/download/802.1AS-2011.pdf>

BSW General), which is also valid for the Synchronized Time-Base Manager.

required specification for the Synchronized Time-Base Manager.

AUTOSAR provides a General Specification on Basic Software modules [\[14\]](#page-20-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

22 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The current module proposal has a number of limitations for the application of the

The Synchronized Time-Base Manager shall perform the functionality of synchronizing OS ScheduleTables with a respective Synchronized Time Base. However, the StbM considers only the case when the targeted OS ScheduleTable is **explicitly** synchronized. The **implicit** synchronization does not affect the StbM, because the synchronization mechanism bypasses the module (for more information about the difference between explicit and implicit synchronization, please refer to [\[4\]\)](#page-20-4). Thus, when talking in the following about synchronization of OS

The StbMSynchronizedTimeBaseIdentifier range (128 .. 65535) is currently reserved and might still be used by legacy applications (implementing Triggered Customers). The ID range will however be reassigned to new features in the next

The Synchronized Time-Base Manager does not deal with mode switches during

Postbuild configuration of the StbM is limited to enabling or disabling the functionality of a system wide Global Time Master for a Time Base (refer to **[ECUC\\_StbM\\_00036](#page-131-0)** 

 Errors, which occurred during Global Time establishment and which are not caused by the module itself (e.g. loss of FlexRay global time is a FlexRay

Example: Calling the explicit OS ScheduleTable synchronization may cause an exception, because the delta between the submitted parameter "counterValue" and the OS internal counter is higher than the tolerance range

issue is not an issue of the Synchronized Time-Base Manager).

Errors, which occurred during interaction with *customers*.

<span id="page-22-2"></span>Synchronized Time-Base Manager within an AUTOSAR system.

<span id="page-22-0"></span>**4 Constraints and assumptions**

<span id="page-22-3"></span>ScheduleTables, always the explicit one is meant.

<span id="page-22-4"></span>release. Legacy applications will then no longer be supported.

**4.1.2 Synchronized Time Base Identifier**

<span id="page-22-1"></span>**4.1 Limitations**

**4.1.1 OS ScheduleTable**

**4.1.3 Mode switches**

**4.1.4 Configuration**

**4.1.5 Out of scope**

<span id="page-22-5"></span>runtime.

<span id="page-22-6"></span>**[:](#page-131-0)** ).

23 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

of affected expiry points. Dealing with this exception is an OS issue, not an

The concept is targeted at supporting time-critical and safety-related automotive applications such as airbag systems and braking systems. This doesn't mean that the concept has all that is required by such systems though, but crucial timing-

<span id="page-23-1"></span>related features that cannot be deferred to implementation are considered.

issue of the Synchronized Time-Base Manager.

<span id="page-23-0"></span>**4.2 Applicability to car domains**

**4.3 Conflicts**

None.

24 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-24-0"></span>**5 Dependencies to other modules**

<span id="page-24-2"></span>For details refer to the chapter 5.1.6 "Code file structure" in SWS BSW General [\[14\]](#page-20-3)

For details, refer to the section 5.1.7 " Header file structure" of the SWS BSW

In addition to the files defined in section 5.1.7 "Header file structure" of the SWS

If a triggered customer is configured (refer to **[ECUC\\_StbM\\_00004 :](#page-147-1)**  StbMTriggeredCustomer), StbM.c shall include Os.h to have access to the

If time stamping via Ethernet shall be supported (refer to EthIfGlobalTimeSupport, which is referenced via StbMLocalTimeHardware **[ECUC\\_StbM\\_00053 : ,](#page-141-1)** if set to EthTSynGlobalTimeDomain), StbM.c shall

If time stamping via GPT shall be supported (which is referenced via StbMLocalTimeHardware (**[ECUC\\_StbM\\_00053 :](#page-141-1)** ), if set to GptChannelConfiguration), StbM.c shall include Gpt.h to have access to the

BSW General, the StbM needs to include the file Os.h, EthIf.h and Gpt.h.

include EthIf.h to have access to the interface of the EthIf module.

<span id="page-24-1"></span>**5.1 Code file structure**

**5.2 Header file structure**

schedule table interface of the OS.

General [\[14\].](#page-20-3)

**[SWS\_StbM\_00065]**⌈

⌋ (SRS\_BSW\_00384)

**[SWS\_StbM\_00246]**⌈

⌋ (SRS\_BSW\_00384)

[**SWS\_StbM\_00426]**⌈

interface of the GPT module. ⌋ (RS\_TS\_00017, RS\_TS\_00002)

25 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00178, SWS\_StbM\_00180, SWS\_StbM\_00342, SWS\_StbM\_00413, SWS\_StbM\_00426, SWS\_StbM\_00433

SWS\_StbM\_00142, SWS\_StbM\_00173, SWS\_StbM\_00195, SWS\_StbM\_00200, SWS\_StbM\_00240, SWS\_StbM\_00244, SWS\_StbM\_00247, SWS\_StbM\_00248, SWS\_StbM\_00261, SWS\_StbM\_00262, SWS\_StbM\_00263, SWS\_StbM\_00267, SWS\_StbM\_00434, SWS\_StbM\_00435, SWS\_StbM\_00436, SWS\_StbM\_91005

SWS\_StbM\_00173, SWS\_StbM\_00174, SWS\_StbM\_00175, SWS\_StbM\_00195, SWS\_StbM\_00205, SWS\_StbM\_00209, SWS\_StbM\_00434, SWS\_StbM\_00435, SWS\_StbM\_00436, SWS\_StbM\_00437, SWS\_StbM\_91005, SWS\_StbM\_91006

SWS\_StbM\_00179, SWS\_StbM\_00233, SWS\_StbM\_00393, SWS\_StbM\_00438,

SWS\_StbM\_00174, SWS\_StbM\_00175, SWS\_StbM\_00178, SWS\_StbM\_00180, SWS\_StbM\_00205, SWS\_StbM\_00209, SWS\_StbM\_00413, SWS\_StbM\_00433, SWS\_StbM\_00437, SWS\_StbM\_91006

SWS\_StbM\_00179, SWS\_StbM\_00181, SWS\_StbM\_00182, SWS\_StbM\_00183, SWS\_StbM\_00184, SWS\_StbM\_00185, SWS\_StbM\_00187, SWS\_StbM\_00194, SWS\_StbM\_00239, SWS\_StbM\_00305, SWS\_StbM\_00393, SWS\_StbM\_00399, SWS\_StbM\_00425, SWS\_StbM\_00438, SWS\_StbM\_00439, SWS\_StbM\_91003

SWS\_StbM\_00213, SWS\_StbM\_00240, SWS\_StbM\_00244, SWS\_StbM\_00300, SWS\_StbM\_00342, SWS\_StbM\_00385

SWS\_StbM\_00170

SWS\_StbM\_00171

SWS\_StbM\_00439

<span id="page-25-0"></span>**6 Requirements traceability**

RS\_TS\_00002 The Implementation of Time

RS\_TS\_00003 The Implementation of Time

RS\_TS\_00004 The Implementation of Time

RS\_TS\_00005 The Implementation of Time

RS\_TS\_00006 The Implementation of Time

RS\_TS\_00007 The Implementation of Time

value

RS\_TS\_00008 The Implementation of Time

RS\_TS\_00009 The Implementation of Time

RS\_TS\_00010 The Implementation of Time

TSP modules

Synchronization shall provide time information to

Synchronization shall synchronize the Time Base

of a Time Slave, on

Synchronization shall continuously maintain its Time Bases based on a Time Base reference clock

Synchronization shall maintain the synchronization

status of a Time Base

Synchronization shall allow customer on master side to

reception of a Time Master

startup value.

Synchronization,

Synchronization shall initialize the Local Time Base with zero at startup

Synchronization shall initialize the Global Time Base with a configurable

Synchronization shall allow customers to have access to the Synchronized Time Base

independently of the Role it is acting as, shall always maintain its own Time Base

**Requirement Description Satisfied by**

26 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00240, SWS\_StbM\_00344, SWS\_StbM\_00346, SWS\_StbM\_00347, SWS\_StbM\_00350, SWS\_StbM\_00351,

SWS\_StbM\_00191, SWS\_StbM\_00193,

SWS\_StbM\_00177, SWS\_StbM\_00190, SWS\_StbM\_00191, SWS\_StbM\_00192, SWS\_StbM\_00193, SWS\_StbM\_00223, SWS\_StbM\_00240, SWS\_StbM\_00244,

SWS\_StbM\_00173, SWS\_StbM\_00192, SWS\_StbM\_00195, SWS\_StbM\_00200, SWS\_StbM\_00243, SWS\_StbM\_00247, SWS\_StbM\_00248, SWS\_StbM\_00434, SWS\_StbM\_00435, SWS\_StbM\_00436,

SWS\_StbM\_00190, SWS\_StbM\_00218, SWS\_StbM\_00240, SWS\_StbM\_00243, SWS\_StbM\_00244, SWS\_StbM\_00381, SWS\_StbM\_00398, SWS\_StbM\_00427

SWS\_StbM\_00277, SWS\_StbM\_00279, SWS\_StbM\_00280, SWS\_StbM\_00284, SWS\_StbM\_00285, SWS\_StbM\_00286, SWS\_StbM\_00287, SWS\_StbM\_00288, SWS\_StbM\_00290, SWS\_StbM\_00299,

SWS\_StbM\_00247, SWS\_StbM\_00270, SWS\_StbM\_00271, SWS\_StbM\_00272, SWS\_StbM\_00273, SWS\_StbM\_00274, SWS\_StbM\_00275, SWS\_StbM\_00276, SWS\_StbM\_00288, SWS\_StbM\_00301, SWS\_StbM\_00335, SWS\_StbM\_00336, SWS\_StbM\_00337, SWS\_StbM\_00409, SWS\_StbM\_00421, SWS\_StbM\_00426, SWS\_StbM\_00432, SWS\_StbM\_91004

SWS\_StbM\_00352, SWS\_StbM\_00353, SWS\_StbM\_00355, SWS\_StbM\_00356, SWS\_StbM\_00359, SWS\_StbM\_00360, SWS\_StbM\_00361, SWS\_StbM\_00362, SWS\_StbM\_00364, SWS\_StbM\_00366, SWS\_StbM\_00367, SWS\_StbM\_00368, SWS\_StbM\_00370, SWS\_StbM\_00371, SWS\_StbM\_00372, SWS\_StbM\_00373, SWS\_StbM\_00374, SWS\_StbM\_00375, SWS\_StbM\_00376, SWS\_StbM\_00377, SWS\_StbM\_00378, SWS\_StbM\_00390, SWS\_StbM\_00395, SWS\_StbM\_00396, SWS\_StbM\_00397, SWS\_StbM\_00400,

SWS\_StbM\_00414

SWS\_StbM\_00228

SWS\_StbM\_00304

SWS\_StbM\_91005

SWS\_StbM\_00345

set the Global Time

the TSP module

Offset Time Base

Synchronization shall allow customers on master side to trigger time transmission by

Synchronization shall allow customers and TSP modules to read the offset value of an

Synchronization shall allow the customers and TSP modules to set the offset value of an Offset Master

Synchronization shall allow customers to read User Data propagated via the TSP

Synchronization shall allow customers to set User Data propagated via the TSP

Synchronization shall notify customers about status

Synchronization shall notify customers about elapsed pre-defined time span.

RS\_TS\_00011 The Implementation of Time

RS\_TS\_00012 The Implementation of Time

RS\_TS\_00013 The Implementation of Time

Time Base

RS\_TS\_00014 The Implementation of Time

modules.

RS\_TS\_00015 The Implementation of Time

modules.

RS\_TS\_00016 The Implementation of Time

events

RS\_TS\_00017 The Implementation of Time

RS\_TS\_00018 The Implementation of Time

Synchronization shall support rate correction

27 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00411, SWS\_StbM\_00412, SWS\_StbM\_00422, SWS\_StbM\_00424, SWS\_StbM\_00431, SWS\_StbM\_00440, SWS\_StbM\_00441, SWS\_StbM\_00442,

SWS\_StbM\_00031, SWS\_StbM\_00183, SWS\_StbM\_00187, SWS\_StbM\_00199

SWS\_StbM\_00195, SWS\_StbM\_00213, SWS\_StbM\_00223, SWS\_StbM\_00228, SWS\_StbM\_00244, SWS\_StbM\_00408, SWS\_StbM\_91001, SWS\_StbM\_91002,

SWS\_StbM\_00195, SWS\_StbM\_00233,

SWS\_StbM\_00195, SWS\_StbM\_00228, SWS\_StbM\_00233, SWS\_StbM\_00248,

SWS\_StbM\_00020, SWS\_StbM\_00022, SWS\_StbM\_00077, SWS\_StbM\_00084, SWS\_StbM\_00092, SWS\_StbM\_00093, SWS\_StbM\_00107, SWS\_StbM\_00142, SWS\_StbM\_00302, SWS\_StbM\_00303

SWS\_StbM\_00174, SWS\_StbM\_00175,

SWS\_StbM\_00233, SWS\_StbM\_00247, SWS\_StbM\_00306, SWS\_StbM\_00307, SWS\_StbM\_00308, SWS\_StbM\_00309, SWS\_StbM\_00310, SWS\_StbM\_00311, SWS\_StbM\_00312, SWS\_StbM\_00313, SWS\_StbM\_00314, SWS\_StbM\_00315, SWS\_StbM\_00316, SWS\_StbM\_00317, SWS\_StbM\_00318, SWS\_StbM\_00319, SWS\_StbM\_00320, SWS\_StbM\_00322, SWS\_StbM\_00323, SWS\_StbM\_00325, SWS\_StbM\_00326, SWS\_StbM\_00328, SWS\_StbM\_00329, SWS\_StbM\_00331,

SWS\_StbM\_00443

SWS\_StbM\_00356

SWS\_StbM\_00172

SWS\_StbM\_91005

SWS\_StbM\_00248

SWS\_StbM\_91005

SWS\_StbM\_00437

RS\_TS\_00019 The Implementation of Time

correction

RS\_TS\_00024 The Implementation of Time

RS\_TS\_00025 The Implementation of Time

RS\_TS\_00029 The configuration of the

RS\_TS\_00030 The configuration of the

RS\_TS\_00031 The configuration of the

RS\_TS\_00032 The Implementation of Time

RS\_TS\_00033 The Implementation of Time

of 1 ns

RS\_TS\_00034 The Implementation of Time

mechanisms

Time Master

Synchronization shall support damping offset

Synchronization shall support storage of the Time Base value at shutdown if configured as Time Master

Synchronization shall provide fault detection

Time Synchronization implementation shall allow the implementation to behave as a (vehicle wide)

Time Synchronization implementation shall allow the implementation to behave as a Time Slave

Time Synchronization implementation shall allow the implementation to behave as a Time Gateway

registered customers

Synchronization shall provide measurement data

to the application

Synchronization shall trigger

Synchronization shall use a time format with a resolution

28 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00332, SWS\_StbM\_00333, SWS\_StbM\_00334, SWS\_StbM\_00339, SWS\_StbM\_00382, SWS\_StbM\_00383, SWS\_StbM\_00384, SWS\_StbM\_00387, SWS\_StbM\_00388, SWS\_StbM\_00428

SWS\_StbM\_00142, SWS\_StbM\_00240, SWS\_StbM\_00244, SWS\_StbM\_00247, SWS\_StbM\_00248, SWS\_StbM\_00275, SWS\_StbM\_00276, SWS\_StbM\_00286, SWS\_StbM\_00287, SWS\_StbM\_00288,

SWS\_StbM\_00241, SWS\_StbM\_00242

SWS\_StbM\_00020, SWS\_StbM\_00022, SWS\_StbM\_00093, SWS\_StbM\_00277, SWS\_StbM\_00278, SWS\_StbM\_00279, SWS\_StbM\_00282, SWS\_StbM\_00285,

SWS\_StbM\_00290

SWS\_StbM\_00303

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00052

SWS\_StbM\_00140

SWS\_StbM\_00140

RS\_TS\_00035 The Implementation of Time

RS\_TS\_00036 The Implementation of Time

RS\_TS\_20001 The configuration of the

SRS\_BSW\_00005 Modules of the µC

SRS\_BSW\_00006 The source code of software

SRS\_BSW\_00007 All Basic SW Modules

Synchronization shall provide a system service interface to applications

Synchronization shall provide a bus independent

Time Synchronization implementation shall allow the interaction with different

Abstraction Layer (MCAL) may not have hard coded horizontal interfaces

modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler dependent.

written in C language shall conform to the MISRA C

be documented according to

all Basic SW Modules shall be documented for a defined

2012 Standard.

a common standard.

configuration for all supported platforms.

shall be able to initialize variables and hardware in a separate initialization

AUTOSAR Basic SW module shall be readable for

Software shall provide a microcontroller abstraction layer which provides a

human beings

SRS\_BSW\_00009 All Basic SW Modules shall

SRS\_BSW\_00010 The memory consumption of

SRS\_BSW\_00101 The Basic Software Module

function

SRS\_BSW\_00160 Configuration files of

SRS\_BSW\_00161 The AUTOSAR Basic

customer interface

types of customers

29 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00059

SWS\_StbM\_00140

SWS\_StbM\_00142

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00057, SWS\_StbM\_00407

SWS\_StbM\_00051, SWS\_StbM\_00058,

standardized interface to higher software layers

Software shall provide a hardware abstraction layer

interrupt service routines shall be done by the

drivers or modules

Operating System, complex

tested by a function defined in a common API in the

Components shall provide information about their dependency from faults, signal qualities, driver

is built inside the Basic Software Modules shall be compatible with the strategy

Software Modules shall only import the necessary

Software Modules shall use the following data types instead of native C data

Modules shall not define global data in their header files, but in the C file

Software Modules shall indicate all global data with read-only purposes by explicitly assigning the const

shall separate the interrupt frame definition from the

used in the system

SRS\_BSW\_00162 The AUTOSAR Basic

SRS\_BSW\_00164 The Implementation of

SRS\_BSW\_00168 SW components shall be

SRS\_BSW\_00170 The AUTOSAR SW

SRS\_BSW\_00301 All AUTOSAR Basic

SRS\_BSW\_00304 All AUTOSAR Basic

SRS\_BSW\_00305 Data types naming

types

SRS\_BSW\_00307 Global variables naming convention

SRS\_BSW\_00308 AUTOSAR Basic Software

keyword

SRS\_BSW\_00314 All internal driver modules

SRS\_BSW\_00309 All AUTOSAR Basic

SRS\_BSW\_00312 Shared code shall be reentrant

convention

Basis-SW

demands

SRS\_BSW\_00172 The scheduling strategy that

information

30 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00197, SWS\_StbM\_00201, SWS\_StbM\_00202, SWS\_StbM\_00206, SWS\_StbM\_00210, SWS\_StbM\_00214, SWS\_StbM\_00215, SWS\_StbM\_00219, SWS\_StbM\_00220, SWS\_StbM\_00224, SWS\_StbM\_00225, SWS\_StbM\_00229, SWS\_StbM\_00230, SWS\_StbM\_00234, SWS\_StbM\_00235, SWS\_StbM\_00264, SWS\_StbM\_00268, SWS\_StbM\_00269, SWS\_StbM\_00296, SWS\_StbM\_00298, SWS\_StbM\_00327, SWS\_StbM\_00340, SWS\_StbM\_00341, SWS\_StbM\_00348, SWS\_StbM\_00349, SWS\_StbM\_00379, SWS\_StbM\_00380, SWS\_StbM\_00386, SWS\_StbM\_00391, SWS\_StbM\_00392, SWS\_StbM\_00394, SWS\_StbM\_00404, SWS\_StbM\_00405, SWS\_StbM\_00406, SWS\_StbM\_00415, SWS\_StbM\_00416, SWS\_StbM\_00417, SWS\_StbM\_00418, SWS\_StbM\_00444, SWS\_StbM\_00445,

SWS\_StbM\_00447

SWS\_StbM\_00140

SWS\_StbM\_00041

SWS\_StbM\_00140

SWS\_StbM\_00285

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00107, SWS\_StbM\_00273,

SWS\_StbM\_00041, SWS\_StbM\_00094

SWS\_StbM\_00058, SWS\_StbM\_00059

noname, SWS\_StbM\_00041, SWS\_StbM\_00196,

service routine

Software Modules shall check passed API parameters for validity

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00325 The runtime of interrupt

SRS\_BSW\_00327 Error values naming

SRS\_BSW\_00328 All AUTOSAR Basic

kept short

convention

SRS\_BSW\_00333 For each callback function it

or not

SRS\_BSW\_00334 All Basic Software Modules

SRS\_BSW\_00336 Basic SW module shall be

SRS\_BSW\_00339 Reporting of production

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00342 It shall be possible to create

informations

SRS\_BSW\_00337 Classification of

able to shutdown

development errors

relevant error status

contains all needed

an AUTOSAR ECU out of modules provided as source code and modules provided as object code, even mixed

service routines and

Software Modules shall avoid the duplication of code

shall be specified if it is called from interrupt context

shall provide an XML file that contains the meta data

functions that are running in interrupt context shall be

31 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00273, SWS\_StbM\_00285

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00052

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00057

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00041

SWS\_StbM\_00065, SWS\_StbM\_00246

SWS\_StbM\_00196, SWS\_StbM\_00197, SWS\_StbM\_00201, SWS\_StbM\_00202, SWS\_StbM\_00206, SWS\_StbM\_00210, SWS\_StbM\_00214, SWS\_StbM\_00215, SWS\_StbM\_00219, SWS\_StbM\_00220, SWS\_StbM\_00224, SWS\_StbM\_00225, SWS\_StbM\_00229, SWS\_StbM\_00230, SWS\_StbM\_00234, SWS\_StbM\_00235, SWS\_StbM\_00264, SWS\_StbM\_00268,

noname, SWS\_StbM\_00041, SWS\_StbM\_00094,

SRS\_BSW\_00344 BSW Modules shall support

SRS\_BSW\_00353 All integer type definitions of

header

SRS\_BSW\_00360 AUTOSAR Basic Software

SRS\_BSW\_00361 All mappings of not

SRS\_BSW\_00371 The passing of function

SRS\_BSW\_00373 The main processing

SRS\_BSW\_00375 Basic Software Modules

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type

SRS\_BSW\_00384 The Basic Software Module

notifications

SRS\_BSW\_00386 The BSW shall specify the

error

SRS\_BSW\_00385 List possible error

parameters

keyword header

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00347 A Naming seperation of

link-time configuration

different instances of BSW drivers shall be in place

target and compiler specific scope shall be placed and organized in a single type

functions implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and

pointers as API parameter is forbidden for all AUTOSAR Basic Software Modules

function of each AUTOSAR Basic Software Module shall be named according the defined convention

shall report wake-up reasons

specifications shall specify at least in the description which other modules they require

configuration for detecting an

are allowed to have

32 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00269, SWS\_StbM\_00296, SWS\_StbM\_00298, SWS\_StbM\_00327, SWS\_StbM\_00340, SWS\_StbM\_00341, SWS\_StbM\_00348, SWS\_StbM\_00349, SWS\_StbM\_00379, SWS\_StbM\_00380, SWS\_StbM\_00386, SWS\_StbM\_00391, SWS\_StbM\_00392, SWS\_StbM\_00394, SWS\_StbM\_00404, SWS\_StbM\_00405, SWS\_StbM\_00406, SWS\_StbM\_00415, SWS\_StbM\_00416, SWS\_StbM\_00417, SWS\_StbM\_00418, SWS\_StbM\_00444, SWS\_StbM\_00445, SWS\_StbM\_00447

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00066

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00100, SWS\_StbM\_00121

SWS\_StbM\_00052, SWS\_StbM\_00249

33 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SRS\_BSW\_00398 The link-time configuration is

SRS\_BSW\_00399 Parameter-sets shall be

achieved on object code basis in the stage after compiling and before linking

located in a separate

from multiple sets of parameters after code has been loaded and started

post-build configuration

multiple configuration sets

provide a function to read out the version information of

SRS\_BSW\_00412 - SWS\_StbM\_00140

a dedicated module implementation

the instances of BSW modules shall be done

pointer to a configuration structure as single

provided exclusively for one module shall be separated into a dedicated header file

be initialized shall be

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

after the code

SRS\_BSW\_00400 Parameter shall be selected

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00405 BSW Modules shall support

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00413 An index-based accessing of

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00415 Interfaces which are

parameter

SRS\_BSW\_00416 The sequence of modules to

configurable

segment and shall be loaded

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00273, SWS\_StbM\_00285

SRS\_BSW\_00417 Software which is not part of

SRS\_BSW\_00422 Pre-de-bouncing of error

SRS\_BSW\_00426 BSW Modules shall ensure

template

SRS\_BSW\_00428 A BSW module shall state if

or sequence

its main processing function(s) has to be executed in a specific order

SRS\_BSW\_00427 ISR functions shall be

SRS\_BSW\_00432 Modules should have

SRS\_BSW\_00433 Main processing functions

SRS\_BSW\_00437 Memory mapping shall

fully operational.

within the DEM

BSW modules

the SW-C shall report error events only after the DEM is

status information is done

data consistency of data which is shared between

defined and documented in the BSW module description

separate main processing functions for read/receive and write/transmit data path

are only allowed to be called from task bodies provided by

the BSW Scheduler

during startup

SRS\_BSW\_00438 Configuration data shall be

SRS\_BSW\_00439 Enable BSW modules to

SRS\_BSW\_00440 The callback function

SRS\_BSW\_00453 BSW Modules shall be

SRS\_BSW\_00457 Callback functions of

provide the possibility to define RAM segments which are not to be initialized

defined in a structure

invocation by the BSW module shall follow the signature provided by RTE to invoke servers via

handle interrupts

Rte\_Call API

harmonized

Application software

by the Basis SW

components shall be invoked

SRS\_BSW\_00429 Access to OS is restricted SWS\_StbM\_00020, SWS\_StbM\_00092

34 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

This chapter describes the actions, which shall be performed during StbM\_Init(). StbM\_Init() shall establish the initial state of the module to prepare the module

<span id="page-34-3"></span>Required basic software modules for the Synchronized Time-Base Manager must be available (running) before the Synchronized Time-Base Manager accesses them.

On invocation of StbM\_Init() each configured Time Base (refer to StbMSynchronizedTimeBase, **[ECUC\\_StbM\\_00003 :](#page-130-1)** ) shall be initialized with

For each Time Base the StbM shall initialize the corresponding event status

For each Time Base the StbM shall initialize the corresponding update counter

For each Time Base configured to be stored non-volatile (StbMStoreTimebaseNonVolatile == STORAGE\_AT\_SHUTDOWN), the Time Base value shall be loaded from NvM. In case the restore is not successful, the Time

**Note:** The further details on the NvM handling is intentionally left open. The implementer could choose e.g. between the ReadAll/WriteAll functionality from NvM; or explicit NvM-Block configuration and synchronization; also block restore via

zero and its synchronization status timeBaseStatus shall be set to 0x00.

<span id="page-34-2"></span>for the actual functionality of providing Global Time Bases to the *customers*.

<span id="page-34-0"></span>**7 Functional specification**

<span id="page-34-1"></span>**7.1 Startup behavior**

**7.1.1 Preconditions** 

**7.1.2 Initialization**

**[SWS\_StbM\_00170]**⌈

⌋ (RS\_TS\_00003)

⌋ (RS\_TS\_00016)

⌋ (RS\_TS\_00011)

⌋ (RS\_TS\_00004)

**[SWS\_StbM\_00171]**⌈

Base shall start with zero.

callback or via constant.

**[SWS\_StbM\_00306]**⌈

**[SWS\_StbM\_00344]**⌈

**[SWS\_StbM\_00345]**⌈

NotificationEvents with 0.

timeBaseUpdateCounter with 0.

35 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-128-0)** ) is set to TRUE, the StbM

shall initialize all Block Elements of the measurement recording table with zero.

For each Time Base the StbM shall initialize all of the corresponding User Data bytes

For each Time Base configured to be stored non-volatile (StbMStoreTimebaseNonVolatile == STORAGE\_AT\_SHUTDOWN), the value

A Global Time network contains of a Time Master and at least one Time Slave. The Time Master is distributing via Time Synchronization messages the Global Time Base to the connected Time Slaves for each Time Domain. For CAN and Ethernet, the Time Slave corrects the received Global Time Base by considering the Time Stamp at the transmitter side and the own generated receiver Time Stamp. For FlexRay, the Time Synchronization mechanism is based on the local time of the

The local instance of the Time Base (derived from a HW reference clock) will be updated with the latest received valid value of the Global Time Base and runs

autonomously until the next value of the Global Time Base is received.

⌋ (RS\_TS\_00034)

<span id="page-35-0"></span>⌋ (RS\_TS\_00015)

**[SWS\_StbM\_00172]**⌈

<span id="page-35-1"></span>⌋ (RS\_TS\_00024)

<span id="page-35-2"></span>**7.3.1 Introduction**

FlexRay bus.

**7.3 Normal operation**

**7.2 Shutdown behavior**

shall be stored to NvM latest at shutdown.

with 0.

[**SWS\_StbM\_00427**]⌈

36 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

TimesyncMsg

init

update

update

37 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The Time Domains 16 to 31 are Offset Time Bases. An Offset Time Base is linked to

Time Stamp

**Time Master**

Time Base Reference Clock

Time Stamp

Local Time Base Raw

**Figure 9: Global Time Base Distribution**

**7.3.1.1.1 Synchronized and Offset Time Bases**

TimesyncMsg

init

update

The Time Domains 0 to 15 are Synchronized Time Bases.

a Synchronized Time Base only by system wide configuration.

**7.3.1.1 Types of Time Bases**

Global Time Synchronized / Offset

Global Time Base per Time Domain

r/w access

Global Time Base Raw

update

AUTOSAR CP Release 4.4.0

**Time Slave**

Time Base Reference Clock

Local Time Base per Time Domain

read access

Global Time Synchronized / Offset

38 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

A Global Time Master is the system wide origin for a given Time Base. Its Time Base

**Figure 10: Offset Time Base to Synchronized Time Base relationship**

For an Offset Time Base with Time Domain number 17 the OFFSET Timesync

(Note that the OFS Sub-TLVs within the AUTOSAR TLV on Ethernet always contain 17 in the Time Domain field). However the underlying Synchronized Time Base could have Time Domain number 0, i.e., SYNC and FUP Timesync messages contain 0 in the Time Domain field. Another Offset Time Base with Time Domain number 18 (2 in the Time Domain field), is also based on the underlying Synchronized Time Base 0. An Offset Time Base might have leaps in time, e.g. after

Depending on its configuration the StbM may take one of the following three roles for

messages on CAN and FR always contain 17-16 = 1 in the Time Domain field

**Example**:

GPS time becomes available.

**7.3.1.1.2 Pure Local Time Bases**

**7.3.1.2 Roles of the StbM**

Global Time Master

**7.3.1.2.1 Global Time Master**

**[SWS\_StbM\_00408]**⌈

a Time Base:

 Time Slave Time Gateway

For details of Pure Local Time Bases refer to [7.3.4.](#page-45-0)

In each role specific functionality is supported or not supported.

values are distributed via the network to the Time Slaves.

StbM\_GetMasterConfig() shall return the value of the configuration parameter StbMIsSystemWideGlobalTimeMaster (**[ECUC\\_StbM\\_00036 :](#page-131-0)** ) for the Time Base timeBaseId. This is to check, if the StbM is configured as system wide Global

In the role of a Time Slave the StbM updates its internally maintained local Time Base based on Global Time Base values, which are provided by the corresponding

A Time Gateway in the StbM is a Time Base which is referenced by one Time Slave and one or more Time Masters. The Time Slave, which references a StbM Time Gateway receives Timesync messages on the corresponding bus and passes the received Time Base values to the StbM (refer to [7.3.1](#page-35-2) "Introduction" for the basic mechanisms). Every Time Master referencing the Time Gateway retrieves the Gateway Time Base values from the StbM and transmits those on the bus. Depending on configuration the reception on slave side can or can not automatically

So, Timesync messages are not routed directly through an AUTOSAR Time

The Synchronized Time-Base Manager has to interpolate the local instance of the

Interpolation is done based on the Virtual Local Time, which is a local time reference

Gateway. This is because routing delays need to be compensated.

from the Timesync Modules (for a Time Slave) and

Interpolation is done in principle according to the formula

TV: Current value of the Virtual Local Time

TGSync and TVSync form the Main Time Tuple.

derived from some kind of HW counter (refer to **ECUC\_StbM\_00047**).

 TL: Current value of the local instance of the Global Time TGSync: Global Time value (part of the Main Time Tuple)

TVSync: Virtual Local Time value (part of the Main Time Tuple)

Synchronized Time Bases and 0 for Offset Time Bases

Time Master for a specific Time Base.

trigger the transmission on the master side.

**7.3.1.3 Interpolating the Global Time**

Global Time Base between the updates

TL = TGSync + (TV – TVSync) \* r

With

from the application (for a Time Master)

⌋ (RS\_TS\_00029)

**7.3.1.2.2 Time Slave**

Timesync module.

**7.3.1.2.3 Time Gateway**

39 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

r: optional Rate and Offset-By-Rate correction – if not used set to 1 for

For every Time Base there is more than one Time Tuple but there is only one Time Tuple which is used to interpolate the local instance of the Time Base. This Time

for a Time Master or Time Gateway: how is it transmitted by the Timesync

for a Time Slave or Time Gateway: how is it received by the Timesync

Regarding the interpolation by the StbM it is obvious that the precision depends on rounding effects and the granularity of the HW counters, e.g., if the Main Time Tuple would be updated in every StbM\_MainFunction() while the applied rate

If requesting a Global Time by the application would always lead to an update of the Main Tuple, the frequency of those requests would influence the precision as well.

It is therefore necessary to ensure that updates of the Main Time Tuple don't happen

after setting a new Global Time or a new Rate Correction value by the

 every time a Global Time value is requested by either StbM\_GetCurrentTime(), StbM\_GetCurrentTimeExtended() or

Once a new Time Tuple (denoted as **Received Time Tuple** [TGRx;TVRx]) is obtained from a Timesync Module (i.e., after reception of Timesync message(s)), the StbM determines a Time Tuple (denoted as **Synclocal Time Tuple** [TLSync;TVSync]) of the local instance of the Global Time by using the Virtual Local Time of the Received

In case of actually performing Offset Correction By Rate Adaption (i.e., the mechanism is enabled and the prerequisites are fulfilled), the Main Time Tuple is not overwritten by the Received Time Tuple, instead the Main Time Tuple is overwritten

after obtaining a new Time Tuple from a Timesync Module

by the Synclocal Time Tuple of the local instance of the Global Time.

updated, TVSync has to be updated as well and vice versa.

Otherwise the Main Time Tuple is overwritten by the Received Time Tuple.

on every invocation of StbM\_MainFunction()

The precision of a Time Base depends on the handling of the Main Time Tuple:

Tuple is denoted as the **Main Time Tuple**.

Modules

Modules

correction value is small.

application

too often.

when and how is it interpolated by the StbM

The Main Time Tuple shall be updated however

The Main Time Tuple shall not be updated:

StbM\_BusGetCurrentTime()

Time Tuple as reference (i.e., TV = TVRx).

update (refer to **[\[SWS\\_StbM\\_00433\]](#page-40-1)**).

40 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The Main Time Tuple [TGSync;TVSync] is managed by the StbM. Each time TGSync is

The Main Time Tuple can be updated if a certain time has elapsed since the last

Below the application, in the BSW, the Time of a Time Base is always managed via

Timesync Modules obtain the Global Time to transmit as a Time Tuple

Tuple by adding the current value of the Virtual Local Time

It is essential to always adhere to the integrity of the Time Tuple.

Timesync Modules provide the received Global Time in form of a Time Tuple

A Global Time value set by the application is immediately extended to a Time

after setting a new Global Time or a new Rate Correction value by the

after obtaining a Received Time Tuple (i.e., a new Time Tuple) from a

after the Offset Correction By Rate Adaption interval (see

However, the Main Time Tuple may be updated if there has been no update for more

**Note:** The 3s interval is derived from the value range of 32 bit results (e.g., when calculating the Virtual Local Time difference, i.e., 4.29 sec) with some safety margin. This is to prevent too frequent updates of the Main Time Tuple, which would lead to

After initialization the StbM shall maintain the Local Time of each Time Base autonomously via a hardware reference clock (referenced by

**Note:** While no Global Time Base value has yet been set/received (GLOBAL\_TIME\_BASE bit is not yet set), the StbM shall maintain the Local Time of each Time Base (i.e., progress the time) starting at the value restored from NvM or

**Note:** Progressing the time means that the Virtual Local Time as part of the Main Time Tuple needs to be retrieved once the Global Time part of the Main Time Tuple

at value 0 (depending on setting of StbMStoreTimebaseNonVolatile).

was either set to 0 or to the value restored from NvM.

the Time Tuple structure:

to the StbM

<span id="page-40-1"></span>**[SWS\_StbM\_00433]**⌈

application

than 3s.

Timesync Module

**[\[SWS\\_StbM\\_00353\]](#page-58-0)**)

⌋ (RS\_TS\_00008, RS\_TS\_00002)

<span id="page-40-0"></span>accumulation of rounding errors.

**[SWS\_StbM\_00180]**⌈

<span id="page-40-2"></span>**[SWS\_StbM\_00173]**⌈

StbMLocalTimeClock).

**7.3.2 Synchronized Time Bases**

⌋ (RS\_TS\_00008, RS\_TS\_00002)

The Main Time Tuple shall only be updated

41 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For Time Domains 0 to 15 StbM\_GetCurrentTime() and StbM\_GetCurrentTimeExtended() shall return for the requested Time Domain the time of the Time Base, the related Status and the User Data. The current time of the Time Base shall be derived from the associated Virtual Local Time, which is derived from either the referenced OS counter, a GPT or a referenced Ethernet

If EthIfGlobalTimeSupport (referenced via StbMLocalTimeHardware **[ECUC\\_StbM\\_00053 : ,](#page-141-1)** if set to EthTSynGlobalTimeDomain) is set to TRUE for a Synchronized Time Base, the StbM shall get the current value of the freerunning HW counter from the corresponding Ethernet Controller via

For Time Domains 0 to 15 StbM\_GetCurrentTime(), StbM\_GetCurrentTimeExtended(), and StbM\_BusGetCurrentTime()shall return E\_NOT\_OK if the value of the associated Virtual Local Time could not be

**Note:** Retrieving a Virtual Local Time value may fail for several reasons, e.g., if the

For Time Base 0 to 15 StbM\_BusGetCurrentTime() shall return for the requested Time Domain the Time Tuple [TL;TV] of the Time Base, the related Status and the User Data. The current time of the Time Base shall be derived from the associated Virtual Local Time, which is derived from either the referenced OS counter, a GPT or a referenced Ethernet controller (refer to

Although the retrieved value of the Virtual Local Time and the time which is returned by StbM\_GetCurrentTime(), StbM\_GetCurrentTimeExtended(), and StbM\_BusGetCurrentTime() form a new Time Tuple [TL;TV], this tuple shall only replace the Main Time Tuple if the requirements as specified in

controller (refer to StbMLocalTimeHardware). ⌋ (RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00014)

⌋ (RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00014)

⌋ (RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00014)

⌋ (RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00014)

related hardware counter was not yet activated.

**[SWS\_StbM\_00178]**⌈

**[SWS\_StbM\_00434]**⌈

**[SWS\_StbM\_00435]**⌈

**[SWS\_StbM\_00436]**⌈

**[SWS\_StbM\_00352]**⌈

StbMLocalTimeHardware).

**[\[SWS\\_StbM\\_00433\]](#page-40-1)** are met.

retrieved.

EthIf\_GetCurrentTime(). ⌋ (RS\_TS\_00008, RS\_TS\_00002)

42 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Note:** Prohibiting the update of the Main Time Tuple after e.g. every invocation of StbM\_BusGetCurrentTime() and StbM\_GetCurrentTime() prevents

worsening the precision of the requested Time Base due to rounding errors.

In the scope of StbM\_GetCurrentTime(), StbM\_GetCurrentTimeExtended() and StbM\_BusGetCurrentTime(), StbM shall use the factor (StbMClockPrescaler/StbMClockFrequency) to convert the time of its local hardware reference clock to the actual time of the Virtual Local

**Note:** Rationale is that a tick duration of the hardware reference clock does not

StbM\_GetCurrentTimeRaw() shall return the nanoseconds part of the Virtual

StbM\_GetCurrentTimeDiff() shall return the time difference of the nanoseconds part of the Virtual Local Time of the associated Time Base (refer to **[\[SWS\\_StbM\\_00173\]](#page-40-2)**) minus the time given by the paramerter givenTimeStamp in

StbM\_GetCurrentVirtualLocalTime() shall return the value of the Virtual

If the Virtual Local Time could not be determined (e.g., the underlying hardware counter was not yet activated), StbM\_GetCurrentVirtualLocalTime() shall

**Note:** StbM\_GetCurrentVirtualLocalTime() is called by the Timesync

On a valid invocation of StbM\_SetGlobalTime() or StbM\_UpdateGlobalTime() the StbM shall update the Main Time Tuple of the

Within the functions StbM\_SetGlobalTime() and StbM\_UpdateGlobalTime() the StbM shall retrieve the value of the Virtual Local Time (as part of the Local Time

tuple) **as soon as possible** in order to improve precision of the Time Base.

necessarily have to match the resolution of the Virtual Local Time.

Local Time of the associated Time Base (refer **[\[SWS\\_StbM\\_00173\]](#page-40-2)**).

Time.

raw format.

**[SWS\_StbM\_00437]**⌈

return E\_NOT\_OK.

**7.3.2.1 Global Time Master**

<span id="page-42-0"></span>**[SWS\_StbM\_00342]**⌈

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00174]** {OBSOLETE} ⌈

**[SWS\_StbM\_00175]** {OBSOLETE} ⌈

Local Time of the associated Time Base.

corresponding Synchronized Time Base.

⌋ (RS\_TS\_00010, RS\_TS\_00002)

⌋ (RS\_TS\_00006,RS\_TS\_00008, RS\_TS\_00033)

⌋ (RS\_TS\_00008, RS\_TS\_00033, RS\_TS\_00006)

⌋ (RS\_TS\_00006, RS\_TS\_00008, RS\_TS\_00033)

modules with an established protection against interruptions.

43 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Note:** In order to improve precision further it may be beneficial for applications to call StbM\_SetGlobalTime() or StbM\_UpdateGlobalTime() with locked interrupts.

For Time Bases 0 to 15 each invocation of StbM\_BusSetGlobalTime() shall update the corresponding Main Time Tuple and set the User Data and the Time

**Note:** To update the Main Time Tuple does not mean to automatically overwrite the

The StbM shall determine for Time Bases 0 to 15 on each invocation of StbM\_BusSetGlobalTime() the Synclocal Time Tuple [TLSync;TVSync] by using the value of the Virtual Local Time of the Received Time Tuple as reference (i.e., TVRx is used for TV when calculating TL in **[\[SWS\\_StbM\\_00355\]\)](#page-57-0)**. The Synclocal Time Tuple shall be determined using the Main Time Tuple before the Main Time Tuple itself is

An Offset Time Base only exists in combination with its underlying Synchronized

The **Absolute Time** value of an Offset Time Base is given by adding the **Offset Time** value of an Offset Time Base to the time value of the underlying Synchronized

StbM\_SetOffset() and StbM\_GetOffset() shall only accept Offset Time

For Time Bases 16 to 31 the StbM\_GetCurrentTime() and StbM\_GetCurrentTimeExtended() shall return for the requested Time Base an absolute time value calculated by adding the given offset to the current Time Base of

the referenced Time Base via StbMOffsetTimeBase (**[ECUC\\_StbM\\_00030 :](#page-134-0)** ).

**7.3.2.2 Time Slave**

**[SWS\_StbM\_00179]**⌈

Base Status accordingly.

<span id="page-43-1"></span>**[SWS\_StbM\_00438]**⌈

updated.

Time Base.

Time Base.

**[SWS\_StbM\_00191]**⌈

**[SWS\_StbM\_00177]**⌈

⌋ (RS\_TS\_00013)

**[SWS\_StbM\_00193]**⌈

Bases with a timeBaseId 16 to 31. ⌋ (RS\_TS\_00012, RS\_TS\_00013)

⌋ (RS\_TS\_00007, RS\_TS\_00009)

⌋ (RS\_TS\_00007, RS\_TS\_00009)

<span id="page-43-0"></span>**7.3.3 Offset Time Bases**

Main Time Tuple with the Received Time Tuple.

44 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Configuration Constraint: The parameter StbMOffsetTimeBase shall only be valid

Each invocation of StbM\_SetOffset() shall update the Main Time Tuple of the corresponding Offset Time Base. The Offset Time value and the User Data shall be

Each invocation of StbM\_GetOffset() shall return the Offset Time value and the

On invocation of StbM\_SetGlobalTime() or StbM\_UpdateGlobalTime() for Time Bases 16 to 31 the StbM shall check the GLOBAL\_TIME\_BASE bit within timeBaseStatus of the underlying Synchronized Time Base and shall return

1. the StbM shall calculate the Offset Time by obtaining the actual Time Base value of the underlying Synchronized Time Base and subtract that from the Absolute Time value which is passed by StbM\_SetGlobalTime() or

a) if the calculated Offset Time value is equal or greater than zero, the StbM shall update the corresponding Offset Time Base with the calculated Offset Time value and the User Data that was passed by

b) otherwise (calculated Offset Time value is less than zero) the StbM shall return E\_NOT\_OK via StbM\_SetGlobalTime() or

StbM\_SetGlobalTime() or StbM\_UpdateGlobalTime(),

StbM\_UpdateGlobalTime(), respectively.

for StbMSynchronizedTimeBaseIdentifier 16 to 31.

⌋ (RS\_TS\_00012, RS\_TS\_00013)

⌋ (RS\_TS\_00013, RS\_TS\_00015)

⌋ (RS\_TS\_00013, RS\_TS\_00014)

If the GLOBAL\_TIME\_BASE bit is set:

StbM\_UpdateGlobalTime()

User Data of the corresponding Offset Time Base.

**7.3.3.1 Global Time Master**

<span id="page-44-0"></span>**[SWS\_StbM\_00190]**⌈

**[SWS\_StbM\_00192]**⌈

<span id="page-44-1"></span>**[SWS\_StbM\_00304]**⌈

E\_NOT\_OK if is not set.

2.

⌋ (RS\_TS\_00013)

**7.3.3.2 Time Slave**

**[SWS\_StbM\_00393]**⌈

Base Status accordingly.

⌋ (RS\_TS\_00007, RS\_TS\_00009)

set accordingly.

45 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For Time Bases 16 to 31 each invocation of StbM\_BusSetGlobalTime() shall update the corresponding Main Time Tuple and set the User Data and the Time

**Note:** To update the Main Time Tuple does not mean to automatically overwrite the

The StbM shall determine for Time Bases 16 to 31 on each invocation of StbM\_BusSetGlobalTime() the Synclocal Time Tuple [TLSync;TVSync] by using the value of the Virtual Local Time of the Received Time Tuple as reference (i.e., TVRx is used for TV when calculating TL in **[\[SWS\\_StbM\\_00355\]](#page-57-0)**). The Synclocal Time Tuple shall be determined using the Main Time Tuple before the Main Time Tuple is

A Pure Local Time Base will only locally be set and read. A Pure Local Time Base behaves like a Synchronized Time Base since it progresses in time, however it is not synchronized via Timesync modules. So, only a subset of APIs is supported by Pure Local Time Base. Pure Local Time Bases behaving like an Offset Time Bases are

After initialization the StbM shall maintain the Time of each Pure Local Time Base autonomously via a hardware reference clock (referenced by

**Note:** While no Time Base value has yet been set (GLOBAL\_TIME\_BASE bit is not yet set), the StbM shall maintain the time value of each Pure Local Time Base (i.e.,

For Pure Local Time Bases StbM\_GetCurrentTime() and StbM\_GetCurrentTimeExtended() shall return the User Data as set by StbM\_SetGlobalTime(), StbM\_UpdateGlobalTime() or

For Pure Local Time Bases all bits of the Time Base status timeBaseStatus shall

GLOBAL\_TIME\_BASE shall be set to 1, by a valid invocation of StbM\_SetGlobalTime() or StbM\_UpdateGlobalTime() and only set to 0 by

StbM\_SetUserData() by the local Pure Local Time Master.

Main Time Tuple with the Received Time Tuple.

<span id="page-45-2"></span>**[SWS\_StbM\_00439]**⌈

⌋ (RS\_TS\_00007, RS\_TS\_00009)

<span id="page-45-0"></span>**7.3.4 Pure Local Time Bases**

updated.

not supported.

**[SWS\_StbM\_00413]**⌈

**[SWS\_StbM\_00398]**⌈

⌋ (RS\_TS\_00015)

StbM\_Init(). ⌋ (RS\_TS\_00009)

<span id="page-45-1"></span>**[SWS\_StbM\_00399]**⌈

StbMLocalTimeClock).

⌋ (RS\_TS\_00008, RS\_TS\_00002)

progress the time) starting at the value 0.

be set to 0, except for bit GLOBAL\_TIME\_BASE.

46 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

0: No Timeout occurred - neither for Offset nor

1: Timeout occurred for Offset or for referenced

Time Base is synchronous to Global Offset Time

1: Local Offset or referenced Synchronized Time Base updates are based on a Time Gateway below the Global Time Master

Time Base are based on Local Time Base reference clock only (never synchronized with

1: Local Offset and referenced Synchronized Time Base have been synchronized with Global

time for the Offset and referenced Synchronized

1: Leap into the future within the received time for the Offset or referenced Synchronized Time

for the Offset and referenced Synchronized

1: Leap into the past within the received time for the Offset or referenced Synchronized Time

for referenced Synchronized Time Base

Synchronized Time Base

For Offset Time Bases StbM\_GetCurrentTime() and StbM\_GetCurrentTimeExtended() shall derive the status timeBaseStatus to be returned with the actual time value as follows from the status of the actual Offset Time Base and the Synchronized Time Base (referenced via parameter

**Description**

Reserved Bit 1 Bit 1: Always 0 (reserved for future usage) SYNC\_TO\_GATEWAY Bit 2 0: Local Offset and referenced Synchronized

Master

GLOBAL\_TIME\_BASE Bit 3 0: Local Offset or referenced Synchronized

Time Base

Time Base

Global Time Base)

Time Base at least once

Bit 4 0: No leap into the future within the received

Base exceeds a configured threshold

Bit 5 0: No leap into the past within the received time

Base exceeds a configured threshold

<span id="page-46-0"></span>**7.3.5 Synchronization State**

**Bit Name Bit** 

TIMEOUT Bit 0

TIMELEAP\_FUTURE

TIMELEAP\_PAST

⌋ (RS\_TS\_00005)

**[SWS\_StbM\_00262]**⌈

syncTimeBaseStatus and 0 via offsetTimeBaseStatus

StbMOffsetTimeBase (**[ECUC\\_StbM\\_00030 :](#page-134-0)** ):

**Position**

(LSB)

**[SWS\_StbM\_00261]**⌈

47 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

the status of the corresponding Synchronized Time Base via

For Synchronized Time Bases StbM\_GetTimeBaseStatus() shall return

For Offset Time Bases StbM\_GetTimeBaseStatus() shall return

[ECUC\\_StbM\\_00030 : \)](#page-134-1) via syncTimeBaseStatus.

For Pure Local Time Bases StbM\_GetTimeBaseStatus() shall return

offsetTimeBaseStatus and

syncTimeBaseStatus and 0 via offsetTimeBaseStatus

⌋ (RS\_TS\_00005)

**[SWS\_StbM\_00181]**⌈

⌋ (RS\_TS\_00009)

**7.3.5.2 Time Slaves**

**[SWS\_StbM\_00182]**⌈

successfully received before.

within timeBaseStatus of the Time Base.

received.

With:

**7.3.5.1 Global Time Master**

the status of the corresponding Offset Time Base via

the status of the related Synchronized Time Base (referenced by

the status of the corresponding Time Base (refer to **[\[SWS\\_StbM\\_00399\]](#page-45-1)**) via

On a valid invocation of StbM\_SetGlobalTime(), StbM\_UpdateGlobalTime(), or StbM\_SetOffset() the StbM shall set the GLOBAL\_TIME\_BASE bit within

Usually a Time Slave starts its local Time Base from 0. So, after initialization the 1st check against StbMTimeLeapFutureThreshold / StbMTimeLeapPastThreshold would most likely always fail and the TIMELEAP\_FUTURE / TIMELEAP\_PAST bit would be always set. To avoid this, threshold monitoring will start only after a first valid Time Base value has been

For each Time Base where a Time Slave or a Time Gateway Slave Port belongs to, an invocation of StbM\_BusSetGlobalTime() shall check, if the Global Time difference between the Received Time (i.e., the updated Time Base value) and the Synclocal Time (i.e., the current Time Base value) exceeds the configured threshold of StbMTimeLeapFutureThreshold (**[ECUC\\_StbM\\_00041 :](#page-133-0)** ), i.e., TGRx - TLSync > StbMTimeLeapFutureThreshold, if at least one Time Base value has been

timeBaseStatus of the corresponding Time Base and shall clear all other bits.

48 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

In case the threshold is exceeded the StbM shall set the TIMELEAP\_FUTURE bit

 TLSync = Global Time part of the Synclocal Time Tuple TGRx = Global Time part of the Received Time Tuple

If the next StbMClearTimeleapCount updates are within the threshold of StbMTimeLeapFutureThreshold the StbM shall clear the TIMELEAP\_FUTURE bit

For each Time Base where a Time Slave or a Time Gateway Slave Port belongs to, an invocation of StbM\_BusSetGlobalTime() shall check, if the Global Time difference between the Synclocal Time (i.e., the current Time Base value) and the Received Time (i.e., the updated Time Base value) exceeds the configured threshold of StbMTimeLeapPastThreshold (**[ECUC\\_StbM\\_00042 :](#page-134-2)** ), i.e., TLSync - TGRx > StbMTimeLeapPastThreshold, if at least one Time Base value has been

In case the threshold is exceeded the StbM shall set the TIMELEAP\_PAST bit within

If the next StbMClearTimeleapCount updates are within the threshold of StbMTimeLeapPastThreshold the StbM shall clear the TIMELEAP\_PAST bit

**Note**: After a longer timeout a time leap is likely to be detected (either StbMTimeLeapFutureThreshold or StbMTimeLeapPastThreshold is exceeded), although the time drift was within the acceptable range. A time leap could also occur if a Time Slaves continues operating while a Time Master performs a

Additional measures could be taken on application level to cope with those

**Note**: If set, a TIMELEAP\_FUTURE/TIMELEAP\_PAST bit remains set while a timeout is active (i.e., while the TIMEOUT bit is set) and also beyond, if StbMClearTimeleapCount updates within the threshold of StbMTimeLeapFutureThreshold/StbMTimeLeapPastThreshold have not yet

 TLSync = Global Time part of the Synclocal Time Tuple TGRx = Global Time part of the Received Time Tuple

within timeBaseStatus of the Time Base.

A threshold of 0 shall deactivate this check.

⌋ (RS\_TS\_00009)

⌋ (RS\_TS\_00009)

restart.

situations.

happened.

**[SWS\_StbM\_00425]**⌈

With:

**[SWS\_StbM\_00305]**⌈

successfully received before.

timeBaseStatus of the Time Base.

within timeBaseStatus of the Time Base.

A threshold of 0 shall deactivate this check.

49 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For Time Slaves and Time Gateways StbM\_GetTimeLeap() shall return the Global Time difference between the Received Time and the Synclocal Time, i.e., TGRx -

TLSync, which is calculated upon each, except the very first, valid invocation of

If the calculated time difference exceeds the value range of the timeJump parameter of StbM\_GetTimeLeap() the returned time difference shall be limited to either the maximum negative or the maximum positive value of the type of

StbM\_GetTimeLeap() shall return E\_NOT\_OK until the second valid invocation of

For each Time Base where a Time Slave belongs to, the StbM shall observe the timeout StbMSyncLossTimeout (**[ECUC\\_StbM\\_00028 :](#page-133-1)** ). The timeout shall be

If the timeout occurs, the StbM shall set the TIMEOUT bit within timeBaseStatus

**Note:** Refer to notes beneath **[\[SWS\\_StbM\\_00187\]](#page-49-0)** for suitable time references for

For each Time Base where a Time Gateway Slave Port belongs to, the StbM shall observe the timeout StbMSyncLossTimeout (**[ECUC\\_StbM\\_00028 :](#page-133-1)** ). The timeout

If the timeout occurs, the StbM shall set the TIMEOUT bit within timeBaseStatus

If the timeout occurs, the StbM shall set the SYNC\_TO\_GATEWAY bit within

**Note:** The Global Time is only suitable as a time reference for determining the StbMSyncLossTimeout (**[ECUC\\_StbM\\_00028 :](#page-133-1)** ) timeout, if time leap detection is configured appropriately - otherwise time leaps may shorten or lengthen the time

An invocation of StbM\_BusSetGlobalTime() shall clear the TIMEOUT bit.

determining the StbMSyncLossTimeout (**[ECUC\\_StbM\\_00028 :](#page-133-1)** ) timeout.

shall be measured from last invocation of StbM\_BusSetGlobalTime().

An invocation of StbM\_BusSetGlobalTime() shall clear the TIMEOUT bit.

StbM\_BusSetGlobalTime() for the corresponding Time Base.

 TLSync = Global Time part of the Synclocal Time Tuple TGRx = Global Time part of the Received Time Tuple

StbM\_BusSetGlobalTime() for the corresponding Time Base.

measured from last invocation of StbM\_BusSetGlobalTime().

timeJump (refer to [StbM\\_TimeDiffType\)](#page-116-0).

With

⌋ (RS\_TS\_00009)

of the Time Base.

<span id="page-49-0"></span>**[SWS\_StbM\_00187]**⌈

of the Time Base.

interval unacceptably.

⌋ (RS\_TS\_00025, RS\_TS\_00009)

timeBaseStatus of the Time Base. ⌋ (RS\_TS\_00025, RS\_TS\_00009)

**[SWS\_StbM\_00183]**⌈

50 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Instead the timeout StbMSyncLossTimeout (**[ECUC\\_StbM\\_00028 :](#page-133-1)** ) should be

In case of time span measurement based on the Virtual Local Time, the StbM shall check for a timeout condition of a Time Base within StbM\_MainFunction() and all API functions, which return the Time Base Status (e.g.

In case of time span measurement based on counting invocations of the StbM\_MainFunction the StbM shall check for a timeout condition of a Time Base within StbM\_MainFunction(). When determining the number of invocations based on StbMMainFunctionPeriod (**[ECUC\\_StbM\\_00027 :](#page-128-1)** ) and StbMSyncLossTimeout (**[ECUC\\_StbM\\_00028 :](#page-133-1)** ), it has to be ensured, that the

Since a Status Notification is triggered inside StbM\_MainFunction(), the other functions like e.g StbM\_GetTimeBaseStatus() might detect a timeout condition sooner than the corresponding Status Notification is actually triggered. Such a

Every invocation of StbM\_BusSetGlobalTime() shall set the SYNC\_TO\_GATEWAY bit within timeBaseStatus of the Time Base to the value of the SYNC\_TO\_GATEWAY bit within timeBaseStatus of the timeStampPtr argument

For each Time Base where a Time Slave or a Time Gateway Slave Port belongs to an invocation of StbM\_BusSetGlobalTime() shall set the GLOBAL\_TIME\_BASE bit within timeBaseStatus of the Time Base. Once set, the bit is never cleared.

All Timesync Modules are working independently of the StbM regarding the handling of the bus-specific Time Synchronization protocol (i.e. autonomous transmission of

Nevertheless it is necessary, that the StbM provides an interface, based on a timeBaseUpdateCounter, to allow the Timesync Modules to detect, if a Time Base has been updated or not and thus may perform an immediate transmission of

by counting invocations of the main function StbM\_MainFunction()

StbM\_GetTimeBaseStatus() or StbM\_GetCurrentTime().

resulting timespan is not shorter than StbMSyncLossTimeout.

delayed Status Notification is considered acceptable.

passed to StbM\_BusSetGlobalTime().

<span id="page-50-0"></span>**7.3.6 Immediate Time Synchronization**

Timesync messages, e.g. to speed up re-synchronization.

Timesync messages on the bus).

measured either

**[SWS\_StbM\_00184]**⌈

⌋ (RS\_TS\_00009)

⌋ (RS\_TS\_00009)

**[SWS\_StbM\_00185]**⌈

based on the Virtual Local Time or

51 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

StbM\_GetTimeBaseUpdateCounter() allows the Timesync Modules to detect, whether a Time Base should be transmitted immediately in the subsequent

StbM\_GetTimeBaseUpdateCounter() shall return the value of the

For Synchronized and Offset Time Bases, the timeBaseUpdateCounter of a

 For Synchronized and Offset Time Bases on a valid invocation of StbM\_SetGlobalTime(), StbM\_BusSetGlobalTime(), or

the StbM shall increment the timeBaseUpdateCounter of the corresponding

**Note:** For Offset Time Bases the term "corresponding Time Base" refers to the

**Note:** StbM\_UpdateGlobalTime() can be used instead of StbM\_SetGlobalTime(), if the StbM shall not increment the

User Data is part of each Global Time Base. User Data is set by the Global Time

User Data can be used to characterize the Time Base, e.g., regarding the quality of

User Data consists of up to three bytes. Due to the frame format of various Timesync messages it is not possible to transmit all three bytes on every bus system. It is the responsibility of the system designer to only use those User Data bytes that can be

Master of each Time Base and distributed as part of the Timesync messages.

for Offset Time Bases on a valid invocation of StbM\_SetOffset(),

Offset Time Base only and not to the underlying Synchronized Time Base.

At 255 the timeBaseUpdateCounter shall wrap around to 0.

<span id="page-51-0"></span>timeBaseUpdateCounter of the corresponding Time Base.

the underlying clock source or regarding the progress of time.

distributed inside the vehicle network.

timeBaseUpdateCounter of the corresponding Time Base.

<Bus>TSyn\_MainFunction() cycle.

Time Base shall have the value range 0 to 255.

StbM\_TriggerTimeTransmission() and

**[SWS\_StbM\_00414]**⌈

⌋ (RS\_TS\_00011)

⌋ (RS\_TS\_00011)

**[SWS\_StbM\_00350]**⌈

Time Base by 1 (one).

⌋ (RS\_TS\_00011)

**7.3.7 User Data**

**[SWS\_StbM\_00381]**⌈

**[SWS\_StbM\_00351]**⌈

52 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

All functions that are setting User Data shall only set as many User Data bytes as defined within the userDataLength element of the StbM\_UserDataType

If userDataLength is equal to 0, no User Data bytes shall be set. User Data bytes

The Synchronized Time-Base Manager provides the ability for Time Slaves to

For Global Time Masters the StbM provides the ability to perform Rate Correction of

Rate Correction detects and eliminates rate deviations of local instances of Time Bases. Rate Correction determines the rate deviation in the scope of a measurement. This rate deviation is used as correction factor which the StbM uses to correct the Time Base's time whenever it is determined (e.g., in the scope of

**Note:** Applying rate correction is inaccurate for short intervals (and for small rate

The StbM shall not perform Rate Correction when the measurement duration StbMRateCorrectionMeasurementDuration (**[ECUC\\_StbM\\_00054 :](#page-138-0)** ) is set to

For Rate Correction measurements, the StbM shall evaluate the TIMELEAP\_FUTURE and TIMELEAP\_PAST flags during measurements. The StbM shall discard the

For Rate Correction measurements, the StbM shall evaluate state changes of the SYNC\_TO\_GATEWAY flag during measurements. The StbM shall discard the

Time Correction can be configured individually for each Time Base.

StbM\_GetCurrentTime() or StbM\_BusGetCurrentTime()).

**7.3.8.1 Rate Correction Measurement (for Time Slaves)**

that are not set shall remain at their previous value.

structure.

<span id="page-52-0"></span>⌋ (RS\_TS\_00015)

their Time Base(s).

deviation values).

⌋ (RS\_TS\_00018)

⌋ (RS\_TS\_00018)

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00375]**⌈

**[SWS\_StbM\_00376]**⌈

measurement, if any of the flags equals "Set".

measurement if the flag state changes.

zero.

<span id="page-52-1"></span>**[SWS\_StbM\_00377]**⌈

**7.3.8 Time Correction**

perform Rate and Offset Correction.

53 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For Rate Correction measurements, the StbM shall evaluate the TIMEOUT flag. The

For Rate Correction, the StbM shall evaluate the TIMELEAP\_FUTURE/ TIMELEAP\_PAST flags during the start of a measurement. The StbM shall not start a

The StbM shall perform Rate Correction measurements to determine the rate

The StbM shall perform Rate Correction measurements continuously. The end of a

The start and end of measurements are always triggered by and aligned to the

<sup>n</sup> n+1 n+2

<sup>n</sup> n+1 n+2

Measurement

BusSetGlobalTime()

Rate Correction measurement when the state of any of the flags equals "Set".

StbM shall discard the measurement, if the flag equals "Set".

**[SWS\_StbM\_00374]**⌈

⌋ (RS\_TS\_00018)

⌋ (RS\_TS\_00018)

⌋ (RS\_TS\_00018)

⌋ (RS\_TS\_00018)

<span id="page-53-0"></span>**[SWS\_StbM\_00370]**⌈

⌋(RS\_TS\_00018)

vary.

**Measurement #**

<span id="page-53-1"></span>**[SWS\_StbM\_00371]**⌈

**[SWS\_StbM\_00372]**⌈

deviation of each configured Time Base.

StbMRateCorrectionMeasurementDuration

**Figure 11: Visualization of two parallel measurements**

measurement on the basis of the Virtual Local Time.

measurement marks the start of the next measurement.

reception of time values for Synchronized or Offset Time Bases.

**[SWS\_StbM\_00373]**⌈

54 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

otherwise time leaps may shorten or lengthen the time interval unacceptably.

The Global Time is only suitable as a time reference for determining the timespan of a Rate Correction measurement, if time leap detection is configured appropriately -

During runtime the StbM shall determine the timespan of a Rate Correction

**Note:** Simply counting StbM\_BusSetGlobalTime() calls (caused by incoming Timesync messages) and deriving the timespan, which has passed from the cycle time, may lead to incorrect results, because the Timesync cycle time is allowed to

AUTOSAR CP Release 4.4.0

**t**

Instead the timespan should be determined either based on the Virtual Local Time or

StbMRateCorrectionMeasurementDuration.

**[\[SWS\\_StbM\\_00370\]](#page-53-0)**.

**[SWS\_StbM\_00368]**⌈

(**[ECUC\\_StbM\\_00055 :](#page-139-0)** ).

⌋ (RS\_TS\_00018)

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00366]**⌈

following denotation:

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00367]**⌈

index of the current measurement).

Synchronized or Offset Time Bases.

by counting invocations of the main function StbM\_MainFunction()

In the latter case, when determining the number of invocations based on StbMMainFunctionPeriod (**[ECUC\\_StbM\\_00027 :](#page-128-1)** ) and StbMRateCorrectionMeasurementDuration (**[ECUC\\_StbM\\_00054 :](#page-138-0)** ), it has to be ensured, that the resulting timespan is not shorter than

**Note:** For implementation details of the timespan measurement refer to Note after

The StbM shall perform as many simultaneous Rate Correction measurements as configured by parameter: StbMRateCorrectionsPerMeasurementDuration

Simultaneous Rate Correction measurements shall be started with a defined offset (ton) to yield Rate Corrections evenly distributed over the measurement duration.

to<sup>n</sup> = n \* (StbMRateCorrectionMeasurementDuration / StbMRateCorrectionsPerMeasurementDuration) (where 'n' is the zero-based

**Note:** If a Rate Correction measurement start is delayed e.g. due to a late reception of time values for Synchronized or Offset Time Bases (refer also to **[\[SWS\\_StbM\\_00371\]](#page-53-1)**) such, that it would coincide with the start of a later simultaneous Rate Correction measurement, then the delayed measurement should be discarded and only the most recent one should be started. That is, only one of the simultaneous measurements is started at any reception of time values for

**Note:** The implementation can, e.g., be realized by storing the relevant time snapshots in chained lists. Alternatively, measurements can be seen as objects,

At the start of a Rate Correction measurement, the StbM shall store the Received Time Tuple that is passed in the scope of the function StbM\_BusSetGlobalTime(). The elements of the stored Time Tuple have the

which store their relevant data and can be used independently.

 TGStart – Global Time part of the Received Time Tuple TVStart –Virtual Local Time part of the Received Time Tuple

55 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Note:** This is equivalent to an atomic Time Tuple assigment: [TGStart;TVStart] =

TGStop – Global Time part of the Received Time Tuple

correction rate (rrc) for Synchronized Time Bases as shown:

correction rate (rorc) for Offset Time Bases as shown:

correction rorc and rrc and the corresponding rate deviation values.

rorc = (TGStop - TGStart) / (TVStop - TVStart) + 1

TVStop – Virtual Local Time part of the Received Time Tuple

At the end of the Rate Correction measurement, the StbM shall store the Received Time Tuple that is passed in the scope of the function StbM\_BusSetGlobalTime(). The elements of the stored Time Tuple have the

**Note:** This is equivalent to an atomic Time Tuple assigment: [TGStop;TVStop] =

At the end of a Rate Correction measurement, the StbM shall calculate the resulting

**Note:** To determine the resulting rate deviation the value 1 has to be subtracted from

The StbM shall use the same value for rrc and rorc until a new value has been

**Note:** A newly calculated Rate Correction rrc or rorc is only applied to following time

At the end of a Rate Correction measurement, the StbM shall calculate the resulting

[TGRx;TVRx]

**[SWS\_StbM\_00364]**⌈

following denotation:

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00361]**⌈

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00362]**⌈

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00360]**⌈

⌋ (RS\_TS\_00018)

<span id="page-55-0"></span>**[SWS\_StbM\_00397]**⌈

rrc.

calculated.

calculations.

rrc = (TGStop – TGStart) / (TVStop- TVStart)

[TGRx;TVRx]

56 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Note:** +1 is added for formal reasons in the formula for rorc. This is to have in **[\[SWS\\_StbM\\_00397\]](#page-55-0)** and **[\[SWS\\_StbM\\_00412\]](#page-56-0)** aligned value ranges for rate

For Time Bases with StbMSynchronizedTimeBaseIdentifier 0 to 31 (**[ECUC\\_StbM\\_00021 :](#page-133-2)** ) and StbMIsSystemWideGlobalTimeMaster = False (**[ECUC\\_StbM\\_00036 :](#page-131-0)** ), the StbM shall return on invocation of StbM\_GetRateDeviation() the rate deviation, which has been calculated for that Time Base (i.e., rrc -1 for Synchronized Time Bases or rorc - 1 for Offset Time Bases).

If no rate deviation has been calculated, StbM\_GetRateDeviation() shall return

For a Synchronized Time Base the StbM shall use rrc = 1, if a valid correction rate (rrc) has not yet been calculated or is not being calculated (refer

For an Offset Time Base the StbM shall use rorc = 1, if a valid correction rate (rorc) has not yet been calculated or is not being calculated (refer **[\[SWS\\_StbM\\_00377\]](#page-52-1)**)

Time interpolation happens whenever the current value of the local instance of a Time Base shall be determined. The calculation is based on the Main Time Tuple.

If Rate Correction is enabled for a given Time Base the calculation includes the Calculated Rate Correction value (rrc for Synchronized Time Bases, rorc for Offset

Whenever a new Global Time Tuple is received, there is a difference between the received Global Time and the Global Time of the Synclocal Time Tuple (see **[\[SWS\\_StbM\\_00438\]](#page-43-1)**, **[\[SWS\\_StbM\\_00439\]](#page-45-2)**). This difference is denoted as offset.

 Offset Correction By Jump: the Main Time Tuple is overwritten by the Received Time Tuple, i.e., the time of the local instance of the Time Base

 Offset Correction By Rate Adaption: the Main Time Tuple is not overwritten by the Received Time Tuple, instead the applied Rate Correction is adapted such that the existing offset is steadily reduced to zero within a configured time span. Offset Correction By Rate Adaption can only be applied if Rate

<span id="page-56-1"></span>**7.3.8.2 Time Interpolation, Rate and Offset Correction (for Time Slaves)**

**[\[SWS\\_StbM\\_00377\]](#page-52-1)**) but shall be applied (refer to [7.3.8.2\)](#page-56-1).

E\_NOT\_OK.

⌋ (RS\_TS\_00018)

⌋ (RS\_TS\_00018)

Time Bases).

**[SWS\_StbM\_00359]**⌈

<span id="page-56-0"></span>**[SWS\_StbM\_00412]**⌈

but shall be applied (refer to [7.3.8.2\)](#page-56-1).

Offset Correction can be done in two ways:

Correction is enabled, of course.

jumps to the value of the received Global Time.

for calculating the Global Time offset have the following denotation:

57 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The StbM shall calculate the Global Time offset (i.e., difference) between the Received Time and the Synclocal Time upon each, except the very first, valid invocation of StbM\_BusSetGlobalTime(). The elements of the Time Tuples used

 TLSync = Global Time part of the Synclocal Time Tuple TGRx = Global Time part of the Received Time Tuple

and the current rate correction term according to:

TL = Current value of the Time Base

TV = Current value of the Virtual Local Time

shall use the factor rrc for the rate correction term r:

shall use the factor rorc for the rate correction term r:

**[\[SWS\\_StbM\\_00356\]](#page-57-1)** or **[\[SWS\\_StbM\\_00355\]](#page-57-0)**.

**[\[SWS\\_StbM\\_00356\]](#page-57-1)** or **[\[SWS\\_StbM\\_00353\]](#page-58-0)**.

TVSync = Virtual Local Time part of the Main Time Tuple

r = Current rate for correcting the local instance of the Time Base

For Synchronized Time Bases and if rate correction is enabled (see **[\[SWS\\_StbM\\_00377\]\)](#page-52-1)** and if the absolute value of the time offset between the Received Time and the Synclocal Time (abs(TGRx - TLSync)) is equal or greater than StbMOffsetCorrectionJumpThreshold (**[ECUC\\_StbM\\_00056 :](#page-138-1)** ), the StbM

Otherwise r shall be set to 1, unless r shall be set accordingly to

For Offset Time Bases and if rate correction is enabled (see **[\[SWS\\_StbM\\_00377\]\)](#page-52-1)** and if the absolute value of the time offset between the Received Time and the Synclocal Time (abs(TGRx - TLSync)) is equal or greater than StbMOffsetCorrectionJumpThreshold (**[ECUC\\_StbM\\_00056 :](#page-138-1)** ), the StbM

Otherwise r shall be set to 0, unless r shall be set accordlingly to

TGSync = Global Time part of the Main Time Tuple

The StbM shall calculate the current value of a Time Base based on the Main Tuple

⌋ (RS\_TS\_00018)

⌋ (RS\_TS\_00018)

r = rrc

⌋ (RS\_TS\_00018)

<span id="page-57-2"></span>**[SWS\_StbM\_00441]**⌈

r = rorc - 1

⌋ (RS\_TS\_00018)

<span id="page-57-1"></span>**[SWS\_StbM\_00356]**⌈

**[SWS\_StbM\_00440]**⌈

With:

<span id="page-57-0"></span>**[SWS\_StbM\_00355]**⌈

TL = TGSync + (TV - TVSync) \* r

58 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If rate correction is enabled (see **[\[SWS\\_StbM\\_00377\]\)](#page-52-1)** and if the absolute value of the time offset between the Received Time and the Synclocal Time (abs(TGRx - TLSync)) is smaller than StbMOffsetCorrectionJumpThreshold

(**[ECUC\\_StbM\\_00056 :](#page-138-1)** ), the StbM shall correct the time offset by temporarily

This rate correction term shall be applied for the duration defined by parameter StbMOffsetCorrectionAdaptionInterval (**[ECUC\\_StbM\\_00057 :](#page-138-2)** ), starting when obtaining the Received Time Tuple (i.e., it shall be applied as long as (TV - TVSync) (see **[\[SWS\\_StbM\\_00355\]](#page-57-0)**) is smaller than

If an additional rate has been applied (Offset Correction By Rate Adaption according to **[\[SWS\\_StbM\\_00356\]](#page-57-1)**), the StbM shall **after** the period of StbMOffsetCorrectionAdaptionInterval (i.e., (TV - TVSync) (see **[\[SWS\\_StbM\\_00355\]](#page-57-0)**) is larger or equal than StbMOffsetCorrectionAdaptionInterval) insert the following two steps if it needs to calculate the current value of a Time Base as defined by

1. It shall first calculate a temporary Time Tuple [TLTemp;TVTemp] using the

operation to the values of the temporary Time Tuple [TLTemp;TVTemp].

Then the calculation in **[\[SWS\\_StbM\\_00355\]](#page-57-0)** shall be done by using the updated Main Time Tuple, the current value of the Virtual Local Time and r = rrc respective r =

**Note:** It is possible for the StbM to perform the first two steps (i.e., to update the Main Time Tuple) in its Main Function after expiration of StbMOffsetCorrectionAdaptionInterval without being requested to calculate the current time. However, since a request to calculate the current time might occur after expiration of StbMOffsetCorrectionAdaptionInterval but

TV = TVTemp = TVSync + StbMOffsetCorrectionAdaptionInterval

2. Afterwards the Main Time Tuple [TGSync;TVSync] shall be set by an atomic

applying an additional rate (roc) to r:

roc shall be calculated as shown:

⌋ (RS\_TS\_00018, RS\_TS\_00019)

<span id="page-58-0"></span>**[SWS\_StbM\_00353]**⌈

**[SWS\_StbM\_00355]:**

(rorc – 1).

⌋ (RS\_TS\_00018)

roc = (TGRx – TLSync) / (TCorrInt)

With:

r = rrc + roc (for Synchronized Time Bases) r = (rorc – 1) + roc (for Offset Time Bases)

StbMOffsetCorrectionAdaptionInterval).

formula in **[\[SWS\\_StbM\\_00355\]](#page-57-0)** with

r = rrc + roc (for Synchronized Time Bases) r = (rorc – 1) + roc (for Offset Time Bases) TLTemp shall be set to the resulting value TL

 TCorrInt = StbMOffsetCorrectionAdaptionInterval TLSync = Global Time part of the Synclocal Time Tuple TGRx = Global Time part of the Received Time Tuple

59 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

before the next Main Function invocation, it is not possible to always decouple the

If StbMOffsetCorrectionJumpThreshold (**[ECUC\\_StbM\\_00056 :](#page-138-1)** ) is set to 0,

Rate correction in Global Time Masters can be applied to Synchronized and Offset

Use cases are setting the rate of a Pure Local Time Base to the rate of a received Synchronized Time Base or adjusting the rate of Synchronized Time Bases to

Rate correction is applied by setting a correction factor which the StbM uses to correct the Time Base's time whenever it is read (e.g., in the scope of

The interpolation of the Time Base is based on the Main Time Tuple, the current

If StbMAllowMasterRateCorrection equals TRUE, an invocation of StbM\_SetRateCorrection() shall set the rate correction value. Otherwise

The StbM shall apply rate correction to a Time Base, if StbMAllowMasterRateCorrection (**[ECUC\\_StbM\\_00043 :](#page-137-1)** ) equals TRUE and a

If the absolute value of the rate correction parameter rateDeviation, which is passed to StbM\_SetRateCorrection(), is greater than StbMMasterRateDeviationMax, StbM\_SetRateCorrection shall set the actually applied rate correction value to either (StbMMasterRateDeviationMax) or (-StbMMasterRateDeviationMax)(depending on sign of rateDeviation).

**7.3.8.3 Time Interpolation and Rate Correction for Global Time Masters**

Offset Correction shall be performed by Jump Correction only.

StbM\_GetCurrentTime() or StbM\_BusGetCurrentTime()).

value of the Virtual Local Time and the current Rate Correction value.

StbM\_SetRateCorrection() shall do nothing and return E\_NOT\_OK.

valid rate correction value has been set by StbM\_SetRateCorrection().

Time Bases (including Pure Local Time Bases).

first two steps from the last one.

external time sources (e.g., GPS).

**[SWS\_StbM\_00395]**⌈

⌋ (RS\_TS\_00018)

⌋ (RS\_TS\_00018)

⌋ (RS\_TS\_00018)

**Note:** The actual applied resulting rate will be

**[\[SWS\\_StbM\\_00424\]](#page-60-0)**)

**[SWS\_StbM\_00396]**⌈

**[SWS\_StbM\_00411]**⌈

**[SWS\_StbM\_00400]**⌈

⌋ (RS\_TS\_00018)

60 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

• for Synchronized Time Bases: rateDeviation + 1 (= rrc as given in

• for Offset Time Bases: rateDeviation (= rorc – 1 as given in

with rateDeviation: deviation value passed to

If aligning the rate of one Time Base to the rate of another one, it is possible to use StbM\_GetRateDeviation() and pass the value as argument to

The StbM shall calculate the (rate corrected) time (TL) of its local instance of the

If StbMAllowMasterRateCorrection (**[ECUC\\_StbM\\_00043 :](#page-137-1)** ) equals FALSE

For Synchronized Time Bases the Main Time Tuple shall be updated according to

In case of StbM\_SetRateCorrection() the StbM shall calculate a temporary Time Tuple according to **[\[SWS\\_StbM\\_00424\]](#page-60-0)** and replace the Main Time Tuple by

For Offset Time Bases the Main Time Tuple shall be updated according to

In case of StbM\_SetRateCorrection() the StbM shall calculate a temporary Time Tuple according to **[\[SWS\\_StbM\\_00424\]](#page-60-0)** and replace the Main Time Tuple by

**[\[SWS\\_StbM\\_00441\]](#page-57-2)**, **[\[SWS\\_StbM\\_00190\]](#page-44-0)** and **[\[SWS\\_StbM\\_00304\]](#page-44-1)**.

**[\[SWS\\_StbM\\_00424\]](#page-60-0)**)

TV = Current value of the Virtual Local Time

 r = Rate for correcting the Time Base with r = rrc for Synchronized Time Bases r = rorc -1 for Offset Time Bases

**Note:** TL and TV form a new temporary Time Tuple.

**[\[SWS\\_StbM\\_00441\]](#page-57-2)** and **[\[SWS\\_StbM\\_00342\]](#page-42-0)**.

1 for Synchronized Time Bases

 0 for Offset Time Bases (i.e., no rate correction is applied).

TVSync = Virtual Local Time part of the Main Time Tuple

TGSync = Global Time part of the Main Time Tuple

StbM\_SetRateCorrection()

StbM\_SetRateCorrection().

TL = TGSync + (TV - TVSync) \* r

<span id="page-60-0"></span>**[SWS\_StbM\_00424]**⌈

Time Base as:

r shall be set to

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00442]**⌈

this temporary Time Tuple.

this temporary Time Tuple.

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00443]**⌈

With:

61 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For Time Bases with StbMSynchronizedTimeBaseIdentifier 32 to 127

 for Time Bases with StbMSynchronizedTimeBaseIdentifier 0 to 31 and StbMIsSystemWideGlobalTimeMaster equals True (**[ECUC\\_StbM\\_00036 :](#page-131-0)** 

the StbM shall return on invocation of StbM\_GetRateDeviation() the rate deviation that has been set by StbM\_SetRateCorrection() for that Time Base.

If no rate deviation has been set, StbM\_GetRateDeviation() shall return

For the Time Master of a Synchronized Time Base the StbM shall use rrc = 1, if a

For the Time Master of an Offset Time Base the StbM shall use rorc = 1, if a valid

The StbM allows Notification Customers (i.e., SW-Cs or other BSW modules) either to register to be notified of status change events for a Time Base or to be notified if

The StbM allows Notification Customers to register to be notified if a Customer

⌋ (RS\_TS\_00018)

)

E\_NOT\_OK.

⌋ (RS\_TS\_00018)

<span id="page-61-0"></span>⌋ (RS\_TS\_00018)

an alarm expires.

**7.3.9.1 Time Notifications**

specific alarm expires.

**[SWS\_StbM\_00431]**⌈

**[SWS\_StbM\_00422]**⌈

(**[ECUC\\_StbM\\_00021 :](#page-133-2)** ) and

valid correction rate (rrc) has not yet been set.

correction rate (rorc) has not yet been set.

**7.3.9 Notification of Customers**

62 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Time Notification

StbM\_StartTimer

<sup>x</sup> <Customer>\_TimeNotificationCallback<TimeBase>

**[ECUC\\_StbM\\_00039 :](#page-129-0)** ), which is not used for other purposes.

Customer Timer will expire based on the corresponding Time Base.

CustomerTimerExpireTime

**Figure 12: Basic mechanism of Time Notification**

T

StbMTimerStartThreshold

**[SWS\_StbM\_00421]**⌈

⌋ (RS\_TS\_00017)

⌋ (RS\_TS\_00017)

⌋ (RS\_TS\_00017)

**[SWS\_StbM\_00336]**⌈

**[SWS\_StbM\_00335]**⌈

'CustomerTimerExpireTime'.

by StbM\_BusSetGlobalTime().

**[SWS\_StbM\_00270]**⌈

Customer StbM GPT

StbM\_TimerCallback

Trigger High Priority Task

StbM\_BusSetGlobalTime

StbM\_BusSetGlobalTime

ISR

Main Function / Task High Priority Task

Gpt\_StartTimer

If any StbMNotificationCustomer (**[ECUC\\_StbM\\_00050 :](#page-145-1)** ) is configured, the StbM shall use one additional GPT source (referenced by StbMGptTimerRef

On invocation of StbM\_StartTimer for a Time Notification Customer of a Time Base the StbM shall calculate the time CustomerTimerExpireTime when that

For currently active Time Notification Customers the StbM shall cyclically calculate and monitor in its StbM\_MainFunction the difference between the current value of the corresponding Time Base and the expiration time

63 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Note:** Cyclic recalculation accounts for asynchronous updates of the Time Base e.g.

AUTOSAR CP Release 4.4.0

<bus>TSyn

A time interval StbMTimerStartThreshold (**[ECUC\\_StbM\\_00063 :](#page-128-2)** ) before a Customer Timer expires, the StbM shall calculate the time difference between CustomerTimerExpireTime and the current value of the corresponding Time

The StbM shall then start a GPT timer (**[ECUC\\_StbM\\_00039 :](#page-129-0)** ) via

**Note:** StbMTimerStartThreshold should be set to a value greater than StbMMainFunctionPeriod to account for the jitter of the StbM\_MainFunction.

If the GPT timer expires for a Time Notification Customer, StbM\_TimerCallback is

Upon invocation of StbM\_TimerCallback, the StbM shall calculate the time difference between CustomerTimerExpireTime and the current value of the

If StbMTimeNotificationCallback (**[ECUC\\_StbM\\_00064 :](#page-146-0)** ) is not NULL,

<Customer>\_TimeNotificationCallback<TimeBase>()

GlobalTime\_TimeEvent\_{TBName}\_{CName}

calculated time difference in the parameter deviationTime.

(StbM\_TimerCallback) is declared via Gpt header.

the StbM shall call the service operation NotifyTime of the required port

to inform the corresponding Time Notification Customer and return the value of the

**Note:** StbM\_TimerCallback() is called in interrupt context. The operation NotifyTime may however only be called from task context. Therefore, the StbM has to decouple the interrupt context from the task context (e.g. by triggering an ExternalTriggerOccurredEvent). The details are considered to be

**Note:** The StbM\_TimerCallback notification function, which is implemented by the StbM and called by the Gpt, conforms to the <Gpt\_Notification\_<channel>> prototype. The configured notification function

If the CustomerTimerExpireTime has been already passed, when the StbM checks for the first time if StbMTimerStartThreshold has been reached, the

StbM shall call StbM\_TimeNotificationCallback() immediately.

Gpt\_StartTimer() to be notified, when the time difference has elapsed.

Base.

else

⌋ (RS\_TS\_00017)

called by the GPT.

⌋ (RS\_TS\_00017)

implementation specific.

**[SWS\_StbM\_00432]**⌈

⌋ (RS\_TS\_00017)

**[SWS\_StbM\_00271]**⌈

corresponding Time Base.

the StbM shall call the function

64 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Note:** This can happen, if the Time Base jumps over the expiration time (i.e., CustomerTimerExpireTime) due to an invocation of StbM\_BusSetGlobalTime

If multiple Customer Timers run and expire within the same interval StbMTimerStartThreshold, the StbM shall calculate all expiry points within the StbMTimerStartThreshold interval and re-start the same GPT timer for next

**Caveat:** If a StbM\_BusSetGlobalTime function call occurs and updates the Time Base, for which a GPT timer is running, the newly received Global Time value could be in the future relative to the Local Time of the Time Base. Depending on how far, that value is in the future, it could mean, that the timer expires too late (based on the

The StbM allows Notification Customers to register to be notified of status change events for a Time Base. The StbM tracks for each registered Notification Customer the occurence of various Time Base related events. Notification Customers can configure the StbM such, that they will be informed by a notification callback, if one

 If parameter StbMNotificationInterface (**[ECUC\\_StbM\\_00068 :](#page-131-1)** ) is set to either SR\_INTERFACE or CALLBACK\_AND\_SR\_INTERFACE, the StbM shall

 If parameter StbMNotificationInterface is set to either CALLBACK or CALLBACK\_AND\_SR\_INTERFACE, the StbM shall use the callback StatusNotificationCallback<TimeBase> to notify a CDD about status

If parameter StbMNotificationInterface is set to NO\_NOTIFICATION

the notification mechanism shall be disabled for the given Time Base.

The callback StatusNotificationCallback<TimeBase> shall be set via configuration parameter StbMStatusNotificationCallback

notify the application via the StatusNotification service interface.

expiry point after the previous expiry point has been reached.

For Synchronized, Offset and Pure Local Time Bases:

but the GPT timer was not yet started.

**[SWS\_StbM\_00337]**⌈

⌋ (RS\_TS\_00017)

new Global Time).

or more events occur.

**[SWS\_StbM\_00277]**⌈

related events.

(**[ECUC\\_StbM\\_00046 :](#page-131-2)** ).

**[SWS\_StbM\_00279]**⌈

⌋ (RS\_TS\_20001, RS\_TS\_00016)

individually status event notifications. ⌋ (RS\_TS\_20001, RS\_TS\_00016)

**7.3.9.2 Status Notifications**

65 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For each Time Base the StbM has a configurable mask StbMStatusNotificationMask (**[ECUC\\_StbM\\_00045 :](#page-132-0)** ), which allows to mask

timeBaseStatus has changed from 0 to 1

timeBaseStatus has changed from 1 to 0

timeBaseStatus has changed from 0 to 1

timeBaseStatus has changed from 1 to 0

<span id="page-65-0"></span>**[SWS\_StbM\_00284]**⌈

⌋(RS\_TS\_00016)

Base occurs.

**[SWS\_StbM\_00278]**⌈

The StbM shall detect the following status events:

**Status Event Name Status Event Set Condition**

EV\_TIMELEAP\_FUTURE 1: TIMELEAP\_FUTURE bit in

EV\_TIMELEAP\_FUTURE\_REMOVED 1: TIMELEAP\_FUTURE bit in

EV\_SYNC\_TO\_SUBDOMAIN 1: SYNC\_TO\_GATEWAY bit in

EV\_SYNC\_TO\_GLOBAL\_MASTER 1: SYNC\_TO\_GATEWAY bit in

EV\_GLOBAL\_TIME\_BASE 1: GLOBAL\_TIME\_BASE in timeBaseStatus

EV\_TIMEOUT\_OCCURED 1: TIMEOUT bit in timeBaseStatus has

EV\_TIMEOUT\_REMOVED 1: TIMEOUT bit in timeBaseStatus has

0: otherwise

0: otherwise

0: otherwise

0: otherwise

0: otherwise EV\_TIMELEAP\_PAST 1: TIMELEAP\_PAST bit in timeBaseStatus

0: otherwise EV\_TIMELEAP\_PAST\_REMOVED 1: TIMELEAP\_PAST bit in timeBaseStatus

0: otherwise

0: otherwise

0: otherwise EV\_RESYNC 1: resynchronization has occurred and a new

0: otherwise EV\_RATECORRECTION 1: a valid rate correction has been calculated

0: otherwise

(not beyond limits)

has changed from 0 to 1

changed from 0 to 1

changed from 1 to 0

has changed from 0 to 1

has changed from 1 to 0

time value has been applied

66 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For Synchronized and Offset Time Bases the StbM shall use a variable NotificationEvents of type StbM\_TimeBaseNotificationType to keep track, if any status event (refer to **[\[SWS\\_StbM\\_00284\]](#page-65-0)**) for the referenced Time

If any status event occurs and the corresponding bit in the NotificationMask mask is set, the corresponding bit in the NotificationEvents variable is set , i.e., NotificationEvents contains the bits for the events, which are enabled within

If any status event (refer to **[\[SWS\\_StbM\\_00284\]](#page-65-0)**) occurs and the corresponding bit in the NotificationMask mask is set, the StbM shall report the value of the

via the callback function StatusNotificationCallback<TimeBase>

via StatusNotification service interface (refer to data element

depending on the setting of parameter StbMNotificationInterface

If multiple status events occur simultaneously for the same Time Base, the StbM shall trigger the callback function StatusNotificationCallback<TimeBase>

**Note:** If e.g. a (re)synchronization takes place several of the following events may occur simultaneously: EV\_RESYNC, EV\_TIMEOUT\_REMOVED, EV\_GLOBAL\_TIME\_BASE, EV\_TIMELEAP\_FUTURE, EV\_TIMELEAP\_PAST, EV\_TIMELEAP\_FUTURE\_REMOVED / EV\_TIMELEAP\_PAST\_REMOVED, EV\_RATECORRECTION, EV\_SYNC\_TO\_SUBDOMAIN and

After reporting a status event via the StatusNotificationCallback<TimeBase> API and the StatusNotification service interface the StbM shall reset

the NotificationMask mask (refer to **[\[SWS\\_StbM\\_00284\]](#page-65-0)**).

(refer to parameter eventNotifications) and/or

and the StatusNotification service interface only once.

⌋ (RS\_TS\_20001)

**[SWS\_StbM\_00282]**⌈

(**[ECUC\\_StbM\\_00068 :](#page-131-1)** ).

⌋ (RS\_TS\_20001)

**[SWS\_StbM\_00280]**⌈

⌋ (RS\_TS\_00016)

to a counter value.

ScheduleTables.

**[SWS\_StbM\_00020]**⌈

NotificationEvents variable

eventNotification)

EV\_SYNC\_TO\_GLOBAL\_MASTER.

NotificationEvents to 0.

<span id="page-66-0"></span>**7.3.10 Triggering Customers**

⌋ (SRS\_BSW\_00429, RS\_TS\_20001, RS\_TS\_00032)

67 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The OS provides the API SyncScheduleTable() to synchronize a schedule table

The Synchronized Time-Base Manager must be able to interact with the OS as Triggered Customer. The module calls the OS API for synchronizing OS

The Synchronized Time-Base Manager shall provide means to configure the Time Base to which the OS ScheduleTable should be synchronized (see container

The schedule table to be synchronized is given by StbMOSScheduleTableRef (refer to **[ECUC\\_StbM\\_00007 :](#page-148-1)** ) and the Time Base, which synchronizes the

It is configurable at pre-compile time if an OS ScheduleTable shall be synchronized

Customers of type Triggered Customer shall be invoked periodically by the

The triggering period StbMTriggeredCustomerPeriod (refer to

Based on the configuration, the Synchronized Time-Base Manager synchronizes the

The StbM shall set the synchronization count of the OS ScheduleTable via

The Synchronized Time-Base Manager is not responsible for starting and stopping

The StbM shall derive the synchronization count of the OS ScheduleTable in microseconds by calculating the modulus of the current Time Base value (converted to microseconds) and OsScheduleTableDuration (see OsScheduleTable

**Note:** This requires, that the ticks of an OS counter, which drives a schedule table,

**[ECUC\\_StbM\\_00020 :](#page-147-2)** ) shall be configurable for each Triggered Customer.

**[SWS\_StbM\_00022]**⌈

⌋ (RS\_TS\_20001, RS\_TS\_00032)

with a Synchronized Time Base.

Synchronized Time-Base Manager.

⌋ (RS\_TS\_20001, RS\_TS\_00032)

the execution of OS ScheduleTables.

⌋ (RS\_TS\_20001, RS\_TS\_00032)

container referenced by **[ECUC\\_StbM\\_00007 :](#page-148-2)** ).

when the associated Synchronized Time Base is synchronized.

OS counter value of the associated OS ScheduleTable.

**[SWS\_StbM\_00084]**⌈

⌋ (RS\_TS\_00032)

**[SWS\_StbM\_00093]**⌈

**[SWS\_StbM\_00302]**⌈

⌋ (RS\_TS\_00032)

**[SWS\_StbM\_00303]**⌈

have a duration of 1 us.

**[SWS\_StbM\_00077]**⌈

⌋ (RS\_TS\_00032)

SyncScheduleTable().

**[ECUC\\_StbM\\_00004 :](#page-147-1)** StbMTriggeredCustomer).

schedule table, is given by StbMSynchronizedTimeBaseRef.

68 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The Synchronized Time-Base Manager shall synchronize OS ScheduleTables only

The Synchronized Time-Base Manager shall check the OS for the status of the OS ScheduleTable by calling GetScheduleTableStatus() before performing the

The Synchronized Time-Base Manager shall synchronize only OS ScheduleTables that are in one of the states SCHEDULETABLE\_WAITING,

**Note:** The Synchronized Time-Base Manager should ignore possible errors caused by the sequential execution of a) getting OS ScheduleTable status and b) performing the synchronization (e.g., someone else might have called a service to stop the OS

To verify the precision of each Local Time Base compared to the Global Time Base a recording mechanism shall be optionally supported for Time Slaves and Time

In principle, the StbM takes a snapshot of all required data at the point in time, where a synchronization event takes place. The StbM provides access to those values by an actively pushed API function on each successful assembled data block. An Off-Board Tester collects each block and calculates the precision afterwards and

How and by which protocol the data will be transferred to the Off-Board Tester will be

maintains a history of recorded blocks and their elements accordingly.

SCHEDULETABLE\_RUNNING or SCHEDULETABLE\_RUNNING\_SYNCHRONOUS.

**[SWS\_StbM\_00092]**⌈

⌋ (SRS\_BSW\_00429, RS\_TS\_00032)

**7.3.11 Global Time Precision Measurement Support**

<span id="page-68-0"></span>ScheduleTable in the meantime).

specified by the Application.

synchronization.

Gateways.

69 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

70 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Figure 13: Simplified view how the recorded Time Base related snapshot data are taken**

StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-128-0)** ) is set to TRUE.

The StbM shall support the Global Time precision measurement, if

The StbM shall do Global Time precision measurement only for Synchronized Time Bases and Offset Time Bases, for which StbMIsSystemWideGlobalTimeMaster

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-69-0)** and **[\[SWS\\_StbM\\_00307\]](#page-69-1)**) for the Time Base, the StbM shall establish a table to record

**Range Bytes Type / Unit**

values depending on the Synchronized Time Base with the following structure:

**plicity**

SynchronizedTimeDomain 1 0..15 1 uint8

HWprescaler 1 0..4294967295 4 uint32

HWfrequency 1 0..4294967295 4 uint32 / Hz

<span id="page-69-1"></span>**[SWS\_StbM\_00307]**⌈

⌋ (RS\_TS\_00034)

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00308]**⌈

<span id="page-69-0"></span>**[SWS\_StbM\_00428]**⌈

(**[ECUC\\_StbM\\_00036 :](#page-131-0) :** ) is set to FALSE.

**Record Table Element Multi-**

**7.3.11.1 Synchronized Time Base Record Table**

**Header** 1 9

**Block 0** 1 27

GlbSeconds 1 0..4294967295 4

GlbNanoSeconds 1 0..999999999 4

TimeBaseStatus 1 0..255 1

RateDeviation 1 0..+-32000 2

LocSeconds 1 0..4294967295 4

LocNanoSeconds 1 0..999999999 4

**Block 1** …

…

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00309]**⌈

be set to 1000000000. ⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00310]**⌈

be set to 1.

⌋ (RS\_TS\_00034)

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00382]**⌈

**… Block** (Block-Count-1)

VirtualLocalTimeLow 1 0..4294967295 4 uint32 / nanoseconds

PathDelay 1 0..4294967295 4 uint32 / nanoseconds

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-69-0)** and **[\[SWS\\_StbM\\_00307\]](#page-69-1)**) for the Time Base, StbMClockfrequency (**[ECUC\\_StbM\\_00051 :](#page-141-2)** ) shall be mapped to the Header Element HWfrequency of the table belonging to the Synchronized Time Base unless the Virtual Local Time for the Time Base is provided by a Timesync module. In this case, HWfrequency shall

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-69-0)** and **[\[SWS\\_StbM\\_00307\]](#page-69-1)**) for the Time Base, StbMClockprescaler (**[ECUC\\_StbM\\_00052 :](#page-141-3)** ) shall be mapped to the Header Element HWprescaler of the table belonging to the Synchronized Time Base unless the Virtual Local Time for the Time Base is provided by a Timesync module. In this case, HWprescaler shall

71 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-69-0)** and **[\[SWS\\_StbM\\_00307\]](#page-69-1)**) for the Time Base, the Synchronized Time Base Record Table shall contain as many blocks as configured by

StbMSyncTimeRecordTableBlockCount (**[ECUC\\_StbM\\_00058 :](#page-144-0)** ).

AUTOSAR CP Release 4.4.0

StbM\_TimeStampType.

StbM\_TimeStampType.

StbM\_TimeStampType. StbM\_TimeBaseStatusType

StbM\_RateDeviationType /

StbM\_TimeStampType.

StbM\_TimeStampType.

seconds

ppm

seconds

nanoseconds

nanoseconds

**Range Bytes Type / Unit**

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-69-0)** and **[\[SWS\\_StbM\\_00307\]](#page-69-1)**) for the Time Base, the StbM shall establish a table to record

values depending on the Offset Time Base with the following structure:

OffsetTimeDomain 1 16..31 1 uint8

**Multiplicity**

GlbSeconds 1 0..4294967295 4

GlbNanoSeconds 1 0..999999999 4

TimeBaseStatus 1 0..255 1

**Header** 1 1

**Block 0** 1 9

**7.3.11.2 Offset Time Base Record Table**

**[SWS\_StbM\_00311]**⌈

**Block 1** …

…

⌋ (RS\_TS\_00034)

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00312]**⌈

recording table.

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00383]**⌈

**… Block** (Block-Count-1) **Record Table Element**

72 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

containing the oldest measurement data with the incoming measurement data.

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-69-0)** and **[\[SWS\\_StbM\\_00307\]](#page-69-1)**) for the Time Base, the Offset Time Base Record Table shall contain as many blocks as configured by

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-69-0)** and **[\[SWS\\_StbM\\_00307\]](#page-69-1)**) for the Time Base, on an invocation of StbM\_BusSetGlobalTime() the StbM shall update all elements of the block of the

If all blocks have been written and no notification via SyncTimeRecordBlockCallback<TimeBase> or OffsetTimeRecordBlockCallback<TimeBase> has yet occurred to pass all blocks with their elements to the application, the StbM shall again overwrite the block

StbMOffsetTimeRecordTableBlockCount (**[ECUC\\_StbM\\_00059 :](#page-143-0)** ).

**7.3.11.3 Record Table Snapshot Conditions**

AUTOSAR CP Release 4.4.0

StbM\_TimeStampType.

StbM\_TimeStampType.

StbM\_TimeStampType. StbM\_TimeBaseStatusType

seconds

nanoseconds

**Note:** From the implementation point of view, this mechanism belongs to a ring

For Synchronized Time Bases, if Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-69-0)** and **[\[SWS\\_StbM\\_00307\]](#page-69-1)**) for the Time Base, on an invocation of StbM\_BusSetGlobalTime() the StbM shall write the block elements LocSeconds and LocNanoSeconds to the related measurement recording table before updating the Main Time Tuple (i.e., updating the Local Time Base by the Global Time Base). LocSeconds and LocNanoSeconds are the elements of the Global Time part of the Synclocal Time Tuple (i.e., TLSync , see

For Synchronized Time Bases, if Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-69-0)** and **[\[SWS\\_StbM\\_00307\]](#page-69-1)**) for the Time Base, on an invocation of StbM\_BusSetGlobalTime() the StbM shall write the block elements GlbSeconds, GlbNanoSeconds, VirtualLocalTimeLow, RateDeviation, TimeBaseStatus and PathDelay to the related measurement recording table after updating the Main Time Tuple (i.e., after updating the Local Time Base by the Global Time Base). GlbSeconds, GlbNanoSeconds are the elements of the Global Time part of the Received Time Tuple (i.e., TGRx); VirtualLocalTimeLow is the nanosecondsLo element of the Virtual Local Time part of the Received Time Tuple

**Note:** PathDelay will be retrieved from the <Bus>TSyn module as PathDelay

For Offset Time Bases, if Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-69-0)** and **[\[SWS\\_StbM\\_00307\]](#page-69-1)**) for the Time Base, on an invocation of StbM\_BusSetGlobalTime() the StbM shall write the block elements GlbSeconds, GlbNanoSeconds and TimeBaseStatus to the related

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-69-0)** and **[\[SWS\\_StbM\\_00307\]](#page-69-1)**) for the Time Base, the application collects the contents of the header of the Synchronized Time Base Record Table by calling

member of parameter measureDataPtr of StbM\_BusSetGlobalTime().

buffer concept in case data cannot be forwarded to the Application fast enough.

**[SWS\_StbM\_00313]**⌈

**[\[SWS\\_StbM\\_00438\]](#page-43-1)**). ⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00314]**⌈

(i.e., TVRx).

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00388]**⌈

⌋ (RS\_TS\_00034)

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00316]**⌈

**[SWS\_StbM\_00315]**⌈

measurement recording table.

StbM\_GetSyncTimeRecordHead().

73 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-69-0)** and **[\[SWS\\_StbM\\_00307\]](#page-69-1)**) for the Time Base, the application collects the contents of the

header of the Offset Time Base Record Table by calling

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-69-0)** and **[\[SWS\\_StbM\\_00307\]](#page-69-1)**) for the Time Base, the StbM shall notify the Application by calling SyncTimeRecordBlockCallback<TimeBase> in the next StbM\_MainFunction() call cycle block by block (i.e., repeatedly) for all unread blocks (i.e., containing data that has yet not been passed to the Application), starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order), the block containing the newest data

The StbM shall ensure data integrity: a block shall not be passed if it currently being overwritten and a block that is passed shall be prevented from being overwritten until

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-69-0)** and **[\[SWS\\_StbM\\_00307\]](#page-69-1)**) for the Time Base, the StbM shall notify the Application by calling OffsetTimeRecordBlockCallback<TimeBase> in the next StbM\_MainFunction() call cycle block by block (i.e., repeatedly) for all unread blocks (i.e., containing data that has yet not been passed to the Application), starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order), the block containing the newest data

The StbM shall ensure data integrity: a block shall not be passed if it currently being overwritten and a block that is passed shall be prevented from being overwritten until

User defined Time Base Providers are implemented by a CDD module. Details of the interaction between the StbM and such a CDD module are described in section

<span id="page-73-0"></span>**7.3.12 Interaction with User Defined Timesync Module (CDD)** 

guarantee cyclic synchronization of OS schedule tables.

StbM\_GetOffsetTimeRecordHead().

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00317]**⌈

shall be passed last.

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00318]**⌈

shall be passed last.

⌋ (RS\_TS\_00034)

**7.4 Error Handling**

**[SWS\_StbM\_00031]**⌈

processed by the Application.

<span id="page-73-1"></span>"Interfacing with StbM module" of [\[16\].](#page-20-5)

processed by the Application.

74 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If a triggered customer is configured (refer to **[ECUC\\_StbM\\_00004 :](#page-147-1)**  StbMTriggeredCustomer), the Synchronized Time-Base Manager shall monitor the cyclic execution of the StbM\_MainFunction() (see section [8.1.3.24\)](#page-97-0). This is to

STBM\_E\_INIT\_FAILED 0x11

STBM\_E\_PARAM\_POINTER 0x10

For any StbM API service other then StbM\_Init() and StbM\_GetVersion() all out parameters shall remain untouched, if an error occurs during execution of that

For further details refer to the chapter 7.2 "Error Handling" in *SWS\_BSWGeneral* and

The following errors and exceptions shall be detectable by the Synchronized Time-

Base Manager depending on its build version (development/production mode).

*Type or error Related error code Value* 

API called while StbM is not initialized STBM\_E\_UNINIT 0x0B API called with wrong parameter STBM\_E\_PARAM 0x0A

API disabled by configuration STBM\_E\_SERVICE\_DISABLED 0x12

⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00327,

There exist errors, which are of interest for the user of the Synchronized Time-Base Manager, but the source of failure is somewhere else (e.g., the FlexRay Time Base is not synchronized). Thus, they do not appear in the above-mentioned error list and the Synchronized Time-Base Manager does not perform an error handling for those

⌋ (RS\_TS\_00025)

⌋ (RS\_TS\_00025)

<span id="page-74-0"></span>chapter [8](#page-76-0) for API specific error handling.

**7.5 Error Classification**

<span id="page-74-1"></span>**7.5.1 Development Errors**

StbM\_Init called with an invalid

API called with invalid pointer in

**[SWS\_StbM\_00041]**⌈

configuration pointer

SRS\_BSW\_00323)

<span id="page-74-2"></span>kinds of errors.

**7.5.2 Runtime Errors**

<span id="page-74-3"></span>No Runtime Errors defined.

**7.5.3 Transient Faults**

No Transient Faults defined.

parameter list

**Note:**

API service.

**[SWS\_StbM\_00199]**⌈

75 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

*[hex]*

<span id="page-75-0"></span>**7.5.4 Production Errors**

**7.6 Version Check**

<span id="page-75-1"></span>No Production Errors defined.

**7.5.5 Extended Production Errors**

<span id="page-75-2"></span>No Extended Production Errors defined.

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

76 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-76-0"></span>**8 API specification**

<span id="page-76-2"></span>**8.1.1 Imported types** 

**[SWS\_StbM\_00051]** ⌈

⌋ (SRS\_BSW\_00301)

In this chapter, all types included from the following modules are listed:

Eth\_GeneralTypes Eth\_GeneralTypes.h Eth\_TimeStampQualType

Eth\_GeneralTypes.h Eth\_TimeStampType

Os.h ScheduleTableType

StandardTypes.h Std\_VersionInfoType

Gpt.h Gpt\_ValueType Os Os.h ScheduleTableStatusRefType

> Os.h StatusType Os.h TickRefType Os.h TickType Rte\_Os\_Type.h CounterType

*Module Header File Imported Type*

Gpt Gpt.h Gpt\_ChannelType

Std\_Types StandardTypes.h Std\_ReturnType

<span id="page-76-1"></span>**8.1 API**

77 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

(0x000 00000 .. 0xFFFF FFFF)

Virtual Local Time

Virtual Local Time

<span id="page-77-0"></span>**8.1.2 Type definitions**

**8.1.2.1 StbM\_ConfigType**

*Type:* Structure

*Available via:* StbM.h ⌋ (SRS\_BSW\_00414)

**[SWS\_StbM\_00194]** ⌈

*Type:* uint32

*Available via:* StbM.h

⌋ (RS\_TS\_00009)

**[SWS\_StbM\_91003]** ⌈

*Type:* Structure

*Available via:* StbM.h

**8.1.2.4 StbM\_MeasurementType**

*Name:* StbM\_MeasurementType

⌋ (RS\_TS\_00009)

**[SWS\_StbM\_00384]** ⌈

*Name:* StbM\_ConfigType

*Range:* implementation

specific

**8.1.2.2 {Obsolete} StbM\_TimeStampRawType**

*Name:* StbM\_TimeStampRawType (obsolete)

*Range:* 0..4294967295 -- nanoseconds

nanoseconds only.

atp.Status=obsolete

**Tags:**

**8.1.2.3 StbM\_VirtualLocalTimeType**

*Name:* StbM\_VirtualLocalTimeType

nanoseconds.

--

*Description:* Variables of this type are used for expressing time stamps in raw format in

*Element:* uint32 nanosecondsLo Least significant 32 bits of the 64 bit

*Description:* Variables of this type store time stamps of the Virtual Local Time. The unit is

uint32 nanosecondsHi Most significant 32 bits of the 64 bit

*Description:* Configuration data structure of the StbM module.

**[SWS\_StbM\_00249]** ⌈

78 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Element:* uint32 pathDelay Propagation delay in nanoseconds

*Description:* Structure which contains additional measurement data

*Type:* Structure

*Available via:* StbM.h

⌋ (RS\_TS\_00034)

79 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-79-0"></span>**8.1.3 Function definitions**

**8.1.3.1 StbM\_GetVersionInfo**

*Service name:* StbM\_GetVersionInfo

)

None

⌋(SRS\_BSW\_00386, SRS\_BSW\_00337)

*Syntax:* void StbM\_Init(

)

None

*Syntax:* void StbM\_GetVersionInfo(

**[SWS\_StbM\_00066]** ⌈

*Service ID[hex]:* 0x05

*Return value:* None

**[SWS\_StbM\_00094]**⌈

**8.1.3.2 StbM\_Init**

**[SWS\_StbM\_00052]** ⌈ *Service name:* StbM\_Init

*Service ID[hex]:* 0x00

*Parameters (out):* None *Return value:* None

*Available via:* StbM.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* StbM.h ⌋ (SRS\_BSW\_00407)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

This is a list of functions provided for upper layer modules.

module.

*Description:* Returns the version information of this module.

StbM\_GetVersionInfo shall raise the development error

Std\_VersionInfoType\* versioninfo

If development error detection for the StbM module is enabled the function

const StbM\_ConfigType\* ConfigPtr

*Parameters (in):* ConfigPtr Pointer to the selected configuration set.

*Description:* Initializes the Synchronized Time-base Manager

⌋ (SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

STBM\_E\_PARAM\_POINTER and return if versioninfo is a NULL pointer (NULL\_PTR).

*Parameters (out):* versioninfoPointer to the memory location holding the version information of the

80 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The ECU State Manager calls the function StbM\_Init() during the startup phase of the ECU in order to initialize the module. The StbM is not functional until this

A static status variable denoting if the StbM is initialized shall be initialized with value

StbM\_SynchronizedTimeBaseType timeBaseId,

 StbM\_TimeStampType\* timeStamp, StbM\_UserDataType\* userData

*Parameters (out):* timeStamp Current time stamp that is valid at this time userData User data of the Time Base

*Description:* Returns a time value (Local Time Base derived from Global Time Base) in

⌋ (RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00029, RS\_TS\_00030, RS\_TS\_00031,

E\_NOT\_OK: failed

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

StbM\_Init shall set the static status variable to a value not equal to 0.

*Syntax:* Std\_ReturnType StbM\_GetCurrentTime(

*Parameters (in):* timeBaseId time base reference

*Return value:* Std\_ReturnType E\_OK: successful

STBM\_E\_PARAM, if called with a parameter timeBaseId, which is

standard format.

function call).

 within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

function has been called.

0 before any APIs of the StbM are called.

**[SWS\_StbM\_00100]**⌈

⌋ (SRS\_BSW\_00406)

**[SWS\_StbM\_00121]**⌈

⌋ (SRS\_BSW\_00406)

**[SWS\_StbM\_00195]** ⌈

*Service ID[hex]:* 0x07

*Available via:* StbM.h

RS\_TS\_00014)

**[SWS\_StbM\_00196]**⌈

not configured or

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.1.3.3 StbM\_GetCurrentTime**

*Service name:* StbM\_GetCurrentTime

)

None

81 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-127-1)** ) is set to TRUE, StbM\_GetCurrentTime() shall report to DET the development error

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-127-1)** ) is set to TRUE, StbM\_GetCurrentTime() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp

> StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_TimeStampExtendedType\* timeStamp,

**[SWS\_StbM\_00197]**⌈

**[SWS\_StbM\_00200]** ⌈

*Service ID[hex]:* 0x08

*Available via:* StbM.h

not configured or

**[SWS\_StbM\_00201]**⌈

**[SWS\_StbM\_00202]**⌈

or userData.

⌋ (RS\_TS\_00005, RS\_TS\_00014)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.4 StbM\_GetCurrentTimeExtended**

)

None

*Service name:* StbM\_GetCurrentTimeExtended

*Syntax:* Std\_ReturnType StbM\_GetCurrentTimeExtended(

*Parameters (in):* timeBaseId time base reference

*Return value:* Std\_ReturnType E\_OK: successful

STBM\_E\_PARAM, if called with a parameter timeBaseId, which is

extended format.

function call).

 within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

StbM\_UserDataType\* userData

*Parameters (out):* timeStamp Current time stamp that is valid at this time userData User data of the Time Base

*Description:* Returns a time value (Local Time Base derived from Global Time Base) in

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-127-1)** ) is set to TRUE, StbM\_GetCurrentTimeExtended() shall report to DET the development error

E\_NOT\_OK: failed

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

or userData.

82 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-127-1)** ) is set to TRUE, StbM\_GetCurrentTimeExtended() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp

**8.1.3.5 StbM\_GetCurrentVirtualLocalTime**

*Service name:* StbM\_GetCurrentVirtualLocalTime

)

None

*Syntax:* Std\_ReturnType StbM\_GetCurrentVirtualLocalTime(

*Parameters (out):* localTimePtr Current Virtual Local Time value

*Description:* Returns the Virtual Local Time of the referenced Time Base.

*Parameters (in):* timeBaseId Time Base reference

*Return value:* Std\_ReturnType E\_OK: successful

 StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_VirtualLocalTimeType\* localTimePtr

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-127-1)** ) is set to TRUE, StbM\_GetCurrentVirtualLocalTime () shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

**[SWS\_StbM\_00445]**⌈ If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012](#page-127-1) :**  ) is set to TRUE, StbM\_GetCurrentVirtualLocalTime () shall report to DET the development error STBM\_E\_PARAM, if called with a parameter timeBaseId,

E\_NOT\_OK: failed

**[SWS\_StbM\_91006]** ⌈

*Service ID[hex]:* 0x1e

*Available via:* StbM.h

is not configured or

**[SWS\_StbM\_00205]** ⌈

*Service ID[hex]:* 0x09

*Parameters* None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**[SWS\_StbM\_00444]**⌈

localTimePtr.

which

⌋ (RS\_TS\_00006, RS\_TS\_00008)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

 is within the reserved value range. ⌋ ( SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.6 {Obsolete} StbM\_GetCurrentTimeRaw**

*Service name:* StbM\_GetCurrentTimeRaw (obsolete)

)

*Syntax:* Std\_ReturnType StbM\_GetCurrentTimeRaw(

*Parameters (in):* timeBaseId Time Base reference

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

83 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

 StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_TimeStampRawType\* timeStampRawPtr

*Parameters (out):* timeStampRawPtr Current time stamp that is valid at this time

E\_NOT\_OK: failed

*Description:* Returns nanosecond part of the Virtual Local Time of the referenced Time Base.

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-127-1)** ) is set to TRUE, StbM\_GetCurrentTimeRaw() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012](#page-127-1) :** ) is set to TRUE, StbM\_GetCurrentTimeRaw() shall report to DET the development error

> StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_TimeStampRawType givenTimeStamp, StbM\_TimeStampRawType\* timeStampDiffPtr

givenTimeStamp Given time stamp as difference calculation basis

referenced Time Base minus the time given by the parameter givenTimeStamp.

*Parameters (out):* timeStampDiffPtr Time difference of current time stamp that is valid at this time minus given time stamp

E\_NOT\_OK: failed *Description:* Returns time difference of the nanoseconds part of the Virtual Local Time of the

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

*Syntax:* Std\_ReturnType StbM\_GetCurrentTimeDiff(

*Return value:* Std\_ReturnType E\_OK: successful

atp.Status=obsolete

**Tags:**

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (RS\_TS\_00006, RS\_TS\_00008)

**[SWS\_StbM\_00206]** {Obsolete}⌈

**[SWS\_StbM\_00417]** {Obsolete}⌈

• is referring to Offset time base

)

None

**Tags:**

⌋ (RS\_TS\_00006, RS\_TS\_00008)

• is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.7 {Obsolete} StbM\_GetCurrentTimeDiff**

*Service name:* StbM\_GetCurrentTimeDiff (obsolete)

*Parameters (in):* timeBaseId Time Base reference

*Return value:* Std\_ReturnType E\_OK: successful

atp.Status=obsolete

• is not configured or

**[SWS\_StbM\_00209]** ⌈

*Service ID[hex]:* 0x0a

*Available via:* StbM.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* StbM.h

timeStampRawPtr.

*(inout):*

84 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-127-1) is set to TRUE, StbM\_GetCurrentTimeDiff() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012](#page-127-1) :** ) is set to TRUE, StbM\_GetCurrentTimeDiff() shall report to DET the development error

> StbM\_SynchronizedTimeBaseType timeBaseId, const StbM\_TimeStampType\* timeStamp, const StbM\_UserDataType\* userData

timeBaseId time base reference timeStamp New time stamp

*Description:* Allows the Customers to set the new global time that has to be valid for the

userData New user data (if not NULL)

system, which will be sent to the busses. This function will be used if a Time

E\_NOT\_OK: failed

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

*Syntax:* Std\_ReturnType StbM\_SetGlobalTime(

*Return value:* Std\_ReturnType E\_OK: successful

STBM\_E\_PARAM, if called with a parameter timeBaseId, which is

Master is present in this ECU.

**[SWS\_StbM\_00210]** {Obsolete}⌈

**[SWS\_StbM\_00418]** {Obsolete}⌈

• is referring to Offset time base

• is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

• is not configured or

**8.1.3.8 StbM\_SetGlobalTime**

*Service name:* StbM\_SetGlobalTime

)

None

**[SWS\_StbM\_00213]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (out):* None

*Available via:* StbM.h

not configured or

**[SWS\_StbM\_00214]**⌈

⌋ (RS\_TS\_00029, RS\_TS\_00010)

 within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

timeStampDiffPtr.

85 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-127-1)** ) is set to TRUE, StbM\_SetGlobalTime() shall report to DET the development error

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-127-1) is set to TRUE, StbM\_SetGlobalTime() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp.

> StbM\_SynchronizedTimeBaseType timeBaseId, const StbM\_TimeStampType\* timeStamp, const StbM\_UserDataType\* userData

timeBaseId time base reference timeStamp New time stamp

*Description:* Allows the Customers to set the Global Time that will be sent to the buses. This

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-127-1) is set to TRUE, StbM\_UpdateGlobalTime() shall report to DET the development error

function will be used if a Time Master is present in this ECU. Using

UpdateGlobalTime will not lead to an immediate transmission of the Global Time.

userData New user data (if not NULL)

E\_NOT\_OK: failed

**[SWS\_StbM\_00215]**⌈

**[SWS\_StbM\_00385]** ⌈

*Service ID[hex]:* 0x10

*Parameters (out):* None

*Available via:* StbM.h

not configured or

 within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (RS\_TS\_00010)

**[SWS\_StbM\_00340]**⌈

**[SWS\_StbM\_00341]**⌈

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.9 StbM\_UpdateGlobalTime**

*Service name:* StbM\_UpdateGlobalTime

)

None

*Syntax:* Std\_ReturnType StbM\_UpdateGlobalTime(

*Return value:* Std\_ReturnType E\_OK: successful

STBM\_E\_PARAM, if called with a parameter timeBaseId, which is

86 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-127-1) is set to TRUE, StbM\_UpdateGlobalTime() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp.

E\_NOT\_OK: failed

**8.1.3.10 StbM\_SetUserData**

*Service name:* StbM\_SetUserData

)

None

if called with a parameter timeBaseId, which

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

*Syntax:* Std\_ReturnType StbM\_SetOffset(

*Syntax:* Std\_ReturnType StbM\_SetUserData(

StbM\_SynchronizedTimeBaseType timeBaseId,

userData New User Data

*Description:* Allows the Customers to set the new User Data that has to be valid for the system,

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-127-1)** ) is set to TRUE, StbM\_SetUserData() shall report to DET the development error STBM\_E\_PARAM,

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-127-1) is set to TRUE, StbM\_SetUserData() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter userData.

const StbM\_UserDataType\* userData

*Parameters (in):* timeBaseId Time Base reference

*Return value:* Std\_ReturnType E\_OK: successful

which will be sent to the busses.

**[SWS\_StbM\_00218]** ⌈

*Service ID[hex]:* 0x0c

*Parameters (out):* None

*Available via:* StbM.h

is not configured or

⌋ (RS\_TS\_00015)

**[SWS\_StbM\_00219]**⌈

**[SWS\_StbM\_00220]**⌈

**8.1.3.11 StbM\_SetOffset**

*Service name:* StbM\_SetOffset

)

**[SWS\_StbM\_00223]** ⌈

*Service ID[hex]:* 0x0d

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

87 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

timeStamp New offset time stamp

*Parameters (in):* timeBaseId time base reference

 StbM\_SynchronizedTimeBaseType timeBaseId, const StbM\_TimeStampType\* timeStamp, const StbM\_UserDataType\* userData

E\_NOT\_OK: failed

userData New User Data

*Description:* Allows the Customers and the Timesync Modules to set the Offset Time and the

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-127-1)** ) is set to TRUE, StbM\_SetOffset() shall report to DET the development error STBM\_E\_PARAM, if

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-127-1) is set to TRUE, StbM\_SetOffset() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp

StbM\_SynchronizedTimeBaseType timeBaseId,

 StbM\_TimeStampType\* timeStamp, StbM\_UserDataType\* userData

*Parameters (in):* timeBaseId Time Base reference

*Return value:* Std\_ReturnType E\_OK: successful

⌋ (RS\_TS\_00012, RS\_TS\_00029, RS\_TS\_00031)

*Parameters (out):* timeStamp Current Offset Time value

*Return value:* Std\_ReturnType E\_OK: successful

refers to a Synchronized or Pure Local Time Base or

*Parameters (inout):*

*Parameters (out):* None

*Available via:* StbM.h

**[SWS\_StbM\_00224]**⌈

**[SWS\_StbM\_00225]**⌈

**8.1.3.12 StbM\_GetOffset**

*Service name:* StbM\_GetOffset

)

None

**[SWS\_StbM\_00228]** ⌈

*Service ID[hex]:* 0x0e

*Available via:* StbM.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

or userData.

⌋ (RS\_TS\_00029, RS\_TS\_00013)

is not configured or

None

User Data.

called with a parameter timeBaseId, which

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

*Syntax:* Std\_ReturnType StbM\_GetOffset(

88 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

E\_NOT\_OK: failed

userData Current User Data

*Description:* Allows the Timesync Modules to get the current Offset Time and User Data.

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-127-1) is set to TRUE, StbM\_GetOffset() shall report to DET the development error STBM\_E\_PARAM, if

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-127-1) is set to TRUE, StbM\_GetOffset() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp

StbM\_SynchronizedTimeBaseType timeBaseId,

StbM\_VirtualLocalTimeType\* localTimePtr,

when the function is called

function is called userData User data of the Time Base

E\_NOT\_OK: failed *Description:* Returns the current Time Tuple, status and User Data of the Time Base.

⌋ (RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00029, RS\_TS\_00031, RS\_TS\_00014)

globalTimePtr Value of the local instance of the Global Time, which is sampled

localTimePtr Value of the Virtual Local Time, which is sampled when the

StbM\_TimeStampType\* globalTimePtr,

StbM\_UserDataType\* userData

**[SWS\_StbM\_00229]**⌈

**[SWS\_StbM\_00230]**⌈

**[SWS\_StbM\_91005]** ⌈

*Service ID[hex]:* 0x07

*Parameters (inout):*

*Parameters (out):*

*Available via:* StbM.h

**[SWS\_StbM\_00446][**⌈

not configured or

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

or userData.

is not configured or

called with a parameter timeBaseId, which

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.13 StbM\_BusGetCurrentTime**

)

None

*Parameters (in):* timeBaseId Time Base reference

*Return value:* Std\_ReturnType E\_OK: successful

referring to an Offset Time Base

*Service name:* StbM\_BusGetCurrentTime

refers to a Synchronized or Pure Local Time Base or

*Syntax:* Std\_ReturnType StbM\_BusGetCurrentTime(

89 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-127-1)** ) is set to TRUE, StbM\_BusGetCurrentTime() shall report to DET the development error

STBM\_E\_PARAM, if called with a parameter timeBaseId, which is

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-127-1)** ) is set to TRUE, StbM\_BusGetCurrentTime() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

> StbM\_SynchronizedTimeBaseType timeBaseId, const StbM\_TimeStampType\* globalTimePtr, const StbM\_UserDataType\* userDataPtr,

 const StbM\_MeasurementType\* measureDataPtr, const StbM\_VirtualLocalTimeType\* localTimePtr

localTimePtr Value of the Virtual Local Time associated to the new Global

 within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.14 StbM\_BusSetGlobalTime**

*Service name:* StbM\_BusSetGlobalTime

)

None

*Return value:* Std\_ReturnType E\_OK: successful

globalTimePtr, localTimePtr or userData.

*Syntax:* Std\_ReturnType StbM\_BusSetGlobalTime(

timeBaseId Time Base reference globalTimePtr New Global Time value userDataPtr New User Data (if not NULL) measureDataPtr New measurement data

Time

the Received Time Tuple) to the StbM.

⌋ (RS\_TS\_00007, RS\_TS\_00030, RS\_TS\_00031, RS\_TS\_00034)

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

E\_NOT\_OK: failed *Description:* Allows the Time Base Provider Modules to forward a new Global Time tuple (i.e.,

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-127-1)** ) is set to TRUE, StbM\_BusSetGlobalTime() shall report to DET the development error

**[SWS\_StbM\_00447]**⌈

**[SWS\_StbM\_00233]** ⌈

*Service ID[hex]:* 0x0f

*Parameters (out):* None

*Available via:* StbM.h

is not configured or

 refers to a Pure Local Time Base ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**[SWS\_StbM\_00234]**⌈

**Note:**

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

90 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

A parameter timeBaseId within the reserved value range indicates legacy use.

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-127-1) is set to TRUE, StbM\_BusSetGlobalTime() shall report to DET the development error

> StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_RateDeviationType\* rateDeviation

*Parameters (out):* rateDeviation Value of the current rate deviation of a Time Base

*Description:* Returns value of the current rate deviation of a Time Base

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

E\_NOT\_OK: failed

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-127-1) is set to TRUE, StbM\_GetRateDeviation() shall report to DET the development error

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-127-1) is set to TRUE, StbM\_GetRateDeviation() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

**[SWS\_StbM\_00235]**⌈

**[SWS\_StbM\_00378]** ⌈

*Service ID[hex]:* 0x11

*Available via:* StbM.h

is not configured or

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00379]**⌈

**[SWS\_StbM\_00380]**⌈

rateDeviation.

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

 globalTimePtr measureDataPtr localTimePtr

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.15 StbM\_GetRateDeviation**

*Service name:* StbM\_GetRateDeviation

)

None

*Syntax:* Std\_ReturnType StbM\_GetRateDeviation(

*Parameters (in):* timeBaseId Time Base reference

*Return value:* Std\_ReturnType E\_OK: successful

91 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**8.1.3.16 StbM\_SetRateCorrection**

*Service name:* StbM\_SetRateCorrection

)

None

*Syntax:* Std\_ReturnType StbM\_SetRateCorrection(

*Parameters (in):* timeBaseId Time Base reference

*Return value:* Std\_ReturnType E\_OK: successful

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

Time Base or not).

 StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_RateDeviationType rateDeviation

rateDeviation Value of the applied rate deviation

*Description:* Allows to set the rate of a Synchronized Time Base (being either a Pure Local

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-127-1) is set to TRUE, StbM\_SetRateCorrection() shall report to DET the development error

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-127-1) is set to TRUE, StbM\_SetRateCorrection() shall report to DET the development error STBM\_E\_SERVICE\_DISABLED, if StbMAllowMasterRateCorrection is set to FALSE for the corresponding Time Base, i.e., it is not allowed to call

E\_NOT\_OK: failed

**[SWS\_StbM\_00390]** ⌈

*Service ID[hex]:* 0x12

*Parameters (out):* None

*Available via:* StbM.h

is not configured or

StbM\_SetRateCorrection().

**8.1.3.17 StbM\_GetTimeLeap**

*Service name:* StbM\_GetTimeLeap

)

*Syntax:* Std\_ReturnType StbM\_GetTimeLeap(

**[SWS\_StbM\_00267]** ⌈

*Service ID[hex]:* 0x13

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00391]**⌈

**[SWS\_StbM\_00392]**⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

92 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

StbM\_SynchronizedTimeBaseType timeBaseId,

StbM\_TimeDiffType\* timeJump

E\_NOT\_OK: failed

*Parameters (in):* timeBaseId Time Base reference

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-127-1) is set to TRUE, StbM\_GetTimeLeap() shall report to DET the development error STBM\_E\_PARAM,

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-127-1) is set to TRUE, StbM\_GetTimeLeap() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeJump.

> StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_TimeBaseStatusType\* syncTimeBaseStatus, StbM\_TimeBaseStatusType\* offsetTimeBaseStatus

syncTimeBaseStatus Status of the Synchronized (or Pure Local) Time

E\_NOT\_OK: failed

and, if called for an Offset Time Base, for the Offset Time Base and the underlying

Base offsetTimeBaseStatus Status of the Offset Time Base

*Parameters (out):* timeJump Time leap value *Return value:* Std\_ReturnType E\_OK: successful

*Parameters (inout):*

None

*Description:* Returns value of Time Leap.

if called with a parameter timeBaseId, which

 refers to a Pure Local Time Base or is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.18 StbM\_GetTimeBaseStatus**

)

None

*Service name:* StbM\_GetTimeBaseStatus

*Syntax:* Std\_ReturnType StbM\_GetTimeBaseStatus(

*Parameters (in):* timeBaseId Time Base reference

*Return value:* Std\_ReturnType E\_OK: successful

Synchronized Time Base.

*Available via:* StbM.h

is not configured or

⌋ (RS\_TS\_00005)

**[SWS\_StbM\_00268]**⌈

**[SWS\_StbM\_00269]**⌈

**[SWS\_StbM\_00263]** ⌈

*Service ID[hex]:* 0x14

*Parameters (inout):*

*Parameters (out):*

*Available via:* StbM.h

⌋ (RS\_TS\_00005)

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

93 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description:* Returns detailed status information for a Synchronized (or Pure Local) Time Base

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-127-1)** ) is set to TRUE, StbM\_GetTimeBaseStatus() shall report to DET the development error

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-127-1) is set to TRUE, StbM\_GetTimeBaseStatus() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

StbM\_SynchronizedTimeBaseType timeBaseId,

customerId Status of the Synchronized Time Base

E\_NOT\_OK: failed *Description:* Sets a time value, which the Time Base value is compared against

expireTime Time value relative to current Time Base value of the Notification

Customer, when the Timer shall expire

 StbM\_CustomerIdType customerId, const StbM\_TimeStampType\* expireTime

timeBaseId Time Base reference

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

syncTimeBaseStatus or offsetTimeBaseStatus.

*Syntax:* Std\_ReturnType StbM\_StartTimer(

**[SWS\_StbM\_00264]**⌈

**[SWS\_StbM\_00386]**⌈

**8.1.3.19 StbM\_StartTimer**

*Service name:* StbM\_StartTimer

)

None

*Return value:* Std\_ReturnType E\_OK: successful

called with a parameter timeBaseId, which

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**[SWS\_StbM\_00272]** ⌈

*Service ID[hex]:* 0x15

*Parameters (out):* None

*Available via:* StbM.h

is not configured or

⌋ (RS\_TS\_00017)

**[SWS\_StbM\_00296]**⌈

**[SWS\_StbM\_00406]**⌈

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

is not configured or

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

94 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-127-1)** ) is set to TRUE, StbM\_StartTimer() shall report to DET the development error STBM\_E\_PARAM, if

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-127-1)** ) is set to TRUE, StbM\_StartTimer() shall report to DET the development error STBM\_E\_PARAM, if

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-127-1) is set to TRUE, StbM\_StartTimer() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with an invalid pointer of parameter

StbM\_SynchronizedTimeBaseType timeBaseId,

*Description:* Accesses to the recorded snapshot data Header of the table belonging to the

The function StbM\_GetSyncTimeRecordHead() shall be pre compile time configurable ON/OFF by the configuration parameter:

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-127-1)** ) is set to TRUE, StbM\_GetSyncTimeRecordHead() shall report to DET the development error

StbM\_SyncRecordTableHeadType\* syncRecordTableHead

E\_NOT\_OK: Table contains no data or access invalid

called with a parameter customerId, which is not configured.

*Syntax:* Std\_ReturnType StbM\_GetSyncTimeRecordHead(

*Parameters (in):* timeBaseId Time Base reference

*Parameters (out):* syncRecordTableHead Header of the table

Synchronized Time Base.

StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-128-0)** ).

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

refers to a Pure Local or a Offset Time Base or

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

*Return value:* Std\_ReturnType E\_OK: Table access done

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.20 StbM\_GetSyncTimeRecordHead**

*Service name:* StbM\_GetSyncTimeRecordHead

)

None

**[SWS\_StbM\_00298]**⌈

**[SWS\_StbM\_00319]** ⌈

*Service ID[hex]:* 0x16

*Available via:* StbM.h

⌋ (RS\_TS\_00034)

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00394]**⌈

is not configured or

**[SWS\_StbM\_00320]**⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

expireTime.

95 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-127-1) is set to TRUE, GetSyncTimeRecordHead shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with an invalid pointer of parameter

StbM\_SynchronizedTimeBaseType timeBaseId,

*Description:* Accesses to the recorded snapshot data Header of the table belonging to the

The function StbM\_GetOffsetTimeRecordHead() shall be pre compile time

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-127-1) is set to TRUE, StbM\_GetOffsetTimeRecordHead() shall report to DET the development error

StbM\_OffsetRecordTableHeadType\* offsetRecordTableHead

E\_NOT\_OK: Table contains no data or access invalid

**[SWS\_StbM\_00405]**⌈

syncRecordTableHead.

**[SWS\_StbM\_00325]** ⌈

*Service ID[hex]:* 0x17

*Available via:* StbM.h

⌋ (RS\_TS\_00034)

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00327]**⌈

**[SWS\_StbM\_00404]**⌈

is not configured or

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**[SWS\_StbM\_00326]**⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.21 StbM\_GetOffsetTimeRecordHead**

*Service name:* StbM\_GetOffsetTimeRecordHead

)

None

*Syntax:* Std\_ReturnType StbM\_GetOffsetTimeRecordHead(

*Parameters (in):* timeBaseId Time Base reference

*Parameters (out):* offsetRecordTableHead Header of the table

Offset Time Base.

configurable ON/OFF by the configuration parameter:

StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-128-0)** ) .

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

refers to a Pure Local or a Synchronized Time Base or

*Return value:* Std\_ReturnType E\_OK: Table access done

96 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-127-1) is set to TRUE, GetOffsetTimeRecordHead shall report to DET the development error

E\_NOT\_OK: Operation not successful

STBM\_E\_PARAM\_POINTER, if called with an invalid pointer of parameter

StbM\_SynchronizedTimeBaseType timeBaseId

*Description:* Called by the <Upper Layer> to force the Timesync Modules to transmit the current Time Base again due to an incremented

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-127-1)** ) is set to TRUE, StbM\_TriggerTimeTransmission() shall report to DET the development error

offsetRecordTableHead.

**[SWS\_StbM\_00346]** ⌈

*Service ID[hex]:* 0x1c

*Parameters (out):* None

*Available via:* StbM.h

is not configured or

 refers to a Pure Local Time Base or is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.23 StbM\_GetTimeBaseUpdateCounter**

*Service name:* StbM\_GetTimeBaseUpdateCounter

*Parameters (in):* timeBaseId Time Base reference

None

)

*Syntax:* uint8 StbM\_GetTimeBaseUpdateCounter(

⌋ (RS\_TS\_00011)

**[SWS\_StbM\_00349]**⌈

**[SWS\_StbM\_00347]** ⌈

*Service ID[hex]:* 0x1b

*Parameters (out):* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.22 StbM\_TriggerTimeTransmission**

*Service name:* StbM\_TriggerTimeTransmission

)

None

*Syntax:* Std\_ReturnType StbM\_TriggerTimeTransmission(

*Return value:* Std\_ReturnType E\_OK: Operation successful

timeBaseUpdateCounter[timeBaseId]

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

*Parameters (in):* timeBaseId Time Base reference

97 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Return value:* uint8 Counter value belonging to the Time Base, that indicates a Time

StbM\_SynchronizedTimeBaseType timeBaseId

Base update to the Timesync Modules

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-127-1)** ) is set to TRUE, StbM\_GetTimeBaseUpdateCounter() shall report to DET the development error

StbM\_SynchronizedTimeBaseType timeBaseId,

*Parameters (out):* masterConfig Indicates, if system wide master functionality is supported

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-127-1)** ) is set to TRUE, StbM\_GetMasterConfig() shall report to DET the development error

for a given Time Base is available or not.

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

E\_NOT\_OK: failed *Description:* Indicates if the functionality for a system wide master (e.g. StbM\_SetGlobalTime)

StbM\_MasterConfigType\* masterConfig

transmitted immediately in the subsequent <Bus>TSyn\_MainFunction() cycle.

*Description:* Allows the Timesync Modules to detect, whether a Time Base should be

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

*Syntax:* Std\_ReturnType StbM\_GetMasterConfig(

*Parameters (in):* timeBaseId Time Base reference

*Return value:* Std\_ReturnType E\_OK: successful

*Available via:* StbM.h

is not configured or

<span id="page-97-0"></span>**8.1.3.24 StbM\_GetMasterConfig**

*Service name:* StbM\_GetMasterConfig

)

None

**[SWS\_StbM\_91002]** ⌈

*Service ID[hex]:* 0x1d

*Available via:* StbM.h

is not configured or

 is within the reserved value range. ⌋( SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (RS\_TS\_00029)

**[SWS\_StbM\_00415]**⌈

**[SWS\_StbM\_00416]**⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

 refers to a Pure Local Time Base or is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (RS\_TS\_00011)

**[SWS\_StbM\_00348]**⌈

98 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-127-1)** ) is set to TRUE, StbM\_GetMasterConfig() shall report to DET the development error

STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

*Description:* This function will be called cyclically by a task body provided by the BSW

The frequency of invocations of StbM\_MainFunction is determined by the

If OS is configured as triggered customer, the function StbM\_MainFunction shall

It will invoke the triggered customers and synchronize the referenced OS

masterConfig.

<span id="page-98-0"></span>⌋( SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.4 Scheduled functions**

**8.1.4.1 StbM\_MainFunction**

*Service name:* StbM\_MainFunction

)

*Available via:* SchM\_StbM.h

*Syntax:* void StbM\_MainFunction( void

Schedule.

⌋ (SRS\_BSW\_00172, SRS\_BSW\_00373)

ScheduleTables.

configuration parameter StbMMainFunctionPeriod.

In this chapter all interfaces required from other modules are listed.

synchronize the referenced OS ScheduleTable.

⌋ (RS\_TS\_00032, SRS\_BSW\_00333)

<span id="page-98-1"></span>**8.1.5 Expected Interfaces**

**8.1.5.1 Mandatory Interfaces**

**[SWS\_StbM\_00058]** ⌈

the Synchronized Time-Base Manager.

⌋ (SRS\_BSW\_00301, SRS\_BSW\_00339)

*API function Header File Description*

**[SWS\_StbM\_00057]** ⌈

*Service ID[hex]:* 0x04

**[SWS\_StbM\_00407]**⌈

⌋ (SRS\_BSW\_00172)

**[SWS\_StbM\_00107]**⌈

99 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Det\_ReportError Det.h Service to report development errors.

This chapter defines all interfaces which are required to fulfill the core functionality of

capability of the HW. Is the HW resolution is lower than the Eth\_TimeStampType resolution resp. range, the remaining bits

Important Note: EthIf\_GetCurrentTime may be called within an

(returning either the hardware timer ticks if counter is driven by hardware or the software ticks when user drives counter).

E\_NOT\_OK: Table contains no data or access

This chapter defines all interfaces which are required to fulfill an optional functionality

EthIf\_GetCurrentTime EthIf.h Returns a time value out of the HW registers according to the

will be filled with 0.

GetElapsedValue Os.h This service gets the number of ticks between the current tick

GetScheduleTableStatus Os.h This service queries the state of a schedule table (also with

*Syntax:* Std\_ReturnType SyncTimeRecordBlockCallback<TimeBase>( const StbM\_SyncRecordTableBlockType\*

respect to synchronization).

count and start synchronization.

SyncScheduleTable Os.h This service provides the schedule table with a synchronization

value and a previously read tick value.

exclusive area. GetCounterValue Os.h This service reads the current count value of a counter

*Description*

**8.1.5.2 Optional Interfaces**

**[SWS\_StbM\_00059]** ⌈

of the Synchronized Time-Base Manager.

*File*

Gpt\_StartTimer Gpt.h Starts a timer channel.

*Service name:* SyncTimeRecordBlockCallback<TimeBase>

syncRecordTableBlock

*Parameters (in):* syncRecordTableBlock Block of the table

⌋ (SRS\_BSW\_00301, SRS\_BSW\_00339)

**8.1.5.3 Configurable Interfaces**

**[SWS\_StbM\_00322]** ⌈

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00323]**⌈

**8.1.5.3.1 SyncTimeRecordBlockCallback**

)

None

*Available via:* StbM\_Externals.h

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*API function Header* 

100 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Std\_ReturnType E\_OK: Table access done

*Description:* Provides a recorded snapshot data block of the measurement data table

belonging to the Synchronized Time Base.

invalid

E\_NOT\_OK: Table contains no data or access

The function SyncTimeRecordBlockCallback<timeBaseId>()shall be set by the parameter StbMSyncTimeRecordBlockCallback (**[ECUC\\_StbM\\_00060 :](#page-143-1)** ).

*Syntax:* Std\_ReturnType OffsetTimeRecordBlockCallback<TimeBase>( const StbM\_OffsetRecordTableBlockType\*

Std\_ReturnType E\_OK: Table access done

The function OffsetTimeRecordBlockCallback<timeBaseId> shall set by the parameter StbMOffsetTimeRecordBlockCallback (**[ECUC\\_StbM\\_00061 :](#page-143-2)** ).

*Syntax:* Std\_ReturnType StatusNotificationCallback<TimeBase>(

events

which is enabled by the notification mask

⌋ (RS\_TS\_20001, RS\_TS\_00016, SRS\_BSW\_00457, SRS\_BSW\_00360,

StbM\_TimeBaseNotificationType eventNotification

*Description:* Provides a recorded snapshot data block of the measurement data table

invalid

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00328]** ⌈

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ (RS\_TS\_00034)

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00285]** ⌈

*Service ID[hex]:* 0x19

*Parameters (out):* None

SRS\_BSW\_00333)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**[SWS\_StbM\_00329]**⌈

**8.1.5.3.2 OffsetTimeRecordBlockCallback**

)

None

*Available via:* StbM\_Externals.h

**8.1.5.3.3 StatusNotificationCallback**

)

None

*Available via:* StbM\_Externals.h

*Service name:* StatusNotificationCallback<TimeBase>

*Return value:* Std\_ReturnType E\_OK: successful

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* OffsetTimeRecordBlockCallback<TimeBase>

offsetRecordTableBlock

*Parameters (in):* offsetRecordTableBlock Block of the table

belonging to the Offset Time Base.

101 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Parameters (in):* eventNotification Holds the notification bits for the different Time Base related

E\_NOT\_OK: failed *Description:* The callback notifies the customers, when a <TimeBase> related event occurs,

**[SWS\_StbM\_00299]**⌈

⌋ (RS\_TS\_00016)

**[SWS\_StbM\_00273]** ⌈

*Service ID[hex]:* 0x18

*Parameters (out):* None

**[SWS\_StbM\_00274]**⌈

⌋ (RS\_TS\_00017)

Time-Base Manager.

<span id="page-101-0"></span>**8.2 Service Interfaces**

"Synchronized Time-base Manager" (StbM).

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

The status notification callback function shall be set by the parameter StbMStatusNotificationCallback (**[ECUC\\_StbM\\_00046 :](#page-131-2)** ).

is no callback configured in StbM which belongs to a SW-C.

*Service name:* <Customer>\_TimeNotificationCallback<TimeBase>

**8.1.5.3.4 <Customer>\_TimeNotificationCallback**

*Syntax:* Std\_ReturnType

)

None

*Available via:* StbM\_Externals.h

*Return value:* Std\_ReturnType E\_OK: successful

**Note:** The event notification callback might be called in interrupt context only, if there

<Customer>\_TimeNotificationCallback<TimeBase>(

*Parameters (in):* deviationTime Difference time value when callback is called by StbM.

E\_NOT\_OK: failed *Description:* This callback notifies the <Customer>, when a Time Base reaches the time value

StbM\_TimeDiffType deviationTime

set by StbM\_StartTimer for the <TimeBase>

The event notification callback function shall be set by the parameter

StbMTimeNotificationCallback (**[ECUC\\_StbM\\_00064 :](#page-146-0)** .)

⌋ (RS\_TS\_00017, SRS\_BSW\_00457 , SRS\_BSW\_00360, SRS\_BSW\_00333)

102 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

This chapter defines the AUTOSAR Interfaces and Ports of the AUTOSAR Service

The interfaces and ports described here will be visible on the VFB and are used to generate the RTE between application software components and the Synchronized

<span id="page-102-0"></span>**8.2.1 Provided Ports**

**[SWS\_StbM\_00244]** ⌈

Description --

Port Defined Argument Value(s)

Variation

RS\_TS\_00015)

**8.2.1.2 GlobalTime\_Slave**

Name GlobalTime\_Slave\_{Name}

**8.2.1.3 GlobalTime\_StatusEvent**

Name GlobalTime\_StatusEvent\_{TBName}

**[SWS\_StbM\_00248]** ⌈

Description --

**[SWS\_StbM\_00290]** ⌈

Description --

Port Defined Argument Value(s)

**8.2.1.1 GlobalTime\_Master**

Name GlobalTime\_Master\_{Name}

Kind ProvidedPort Interface GlobalTime\_Master\_{Name}

Type StbM\_SynchronizedTimeBaseType

== TRUE ) ||({ecuc(StbM/StbMSynchronizedTimeBase/

Kind ProvidedPort Interface GlobalTime\_Slave\_{Name}

Type StbM\_SynchronizedTimeBaseType

⌋ (RS\_TS\_00005, RS\_TS\_00030, RS\_TS\_00031, RS\_TS\_00035, RS\_TS\_00014)

Variation Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

Kind ProvidedPort Interface StatusNotification

Variation (({ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationInterface)} ==

Value {ecuc(StbM/StbMSynchronizedTimeBase/

StbMSynchronizedTimeBaseIdentifier.value)}

Value {ecuc(StbM/StbMSynchronizedTimeBase/

StbMSynchronizedTimeBaseIdentifier.value)}

(({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)}

StbMAllowSystemWideGlobalTimeMaster)} == TRUE ))&&({ecuc(StbM/ StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 128)

Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)} ⌋ (RS\_TS\_00005, RS\_TS\_00035, RS\_TS\_00029, RS\_TS\_00010, RS\_TS\_00013,

103 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SR\_INTERFACE|| {ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationInterface)} == CALLBACK\_AND\_SR\_INTERFACE))&& ({ecuc(StbM/StbMSynchronizedTimeBase/

TBName = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

StbMSynchronizedTimeBaseIdentifier)} < 128)

Kind ProvidedPort Interface StartTimer

Type StbM\_CustomerIdType

{ecuc(StbM/StbMSynchronizedTimeBase/ StbMSynchronizedTimeBaseIdentifier)} < 128

StbMNotificationCustomer.SHORT-NAME)}

Kind RequiredPort Interface TimeNotification

StbMSynchronizedTimeBaseIdentifier)} < 128)

Type StbM\_SynchronizedTimeBaseType

Value {ecuc(StbM/StbMSynchronizedTimeBase/

Value {ecuc(StbM/StbMSynchronizedTimeBase/

Customer = {ecuc(StbM/StbMSynchronizedTimeBase/

StbMSynchronizedTimeBaseIdentifier.value)}

TimeBase = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

StbMNotificationCustomer/StbMNotificationCustomerId.value)}

⌋ (RS\_TS\_00035, RS\_TS\_00016)

Name StartTimer\_{TimeBase}\_{Customer}

**8.2.1.4 StartTimer**

**[SWS\_StbM\_91004]** ⌈

Description --

Port Defined Argument Value(s)

Variation

<span id="page-103-0"></span>⌋ (RS\_TS\_00017)

**8.2.2 Required Ports**

**[SWS\_StbM\_00276]** ⌈

Description --

Variation

**8.2.2.1 GlobalTime\_TimeEvent**

NAME)}

Name GlobalTime\_TimeEvent\_{TBName}\_{CName}

104 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

({ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationCustomer/

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

StbMTimeNotificationCallback)}==NULL) && ({ecuc(StbM/StbMSynchronizedTimeBase/

CName={ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationCustomer.SHORT-

⌋ (RS\_TS\_00035, RS\_TS\_00017)

**8.2.2.2 GlobalTime\_Measurement**

**8.2.3 Sender-Receiver Interfaces**

Name StatusNotification

⌋ (RS\_TS\_00035, RS\_TS\_00016)

<span id="page-104-1"></span>**8.2.4 Client-Server-Interfaces**

Name GlobalTime\_Master\_{Name}

**8.2.4.1 GlobalTime\_Master**

**[SWS\_StbM\_00240]** ⌈

Comment --

**8.2.3.1 StatusNotification**

IsService false

Variation --

Data Elements

**[SWS\_StbM\_00286]** ⌈

Name MeasurementNotification\_{TBName}

Kind RequiredPort Interface MeasurementNotification\_{TB\_Name}

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

FALSE) &&({ecuc(StbM/StbMSynchronizedTimeBase/

StbMSynchronizedTimeBaseIdentifier)} < 32)

Comment Notification about a Time Base related status change

eventNotification

Variation --

(({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} ==

StbMAllowSystemWideGlobalTimeMaster)} == FALSE)) &&({ecuc(StbM/StbMGeneral/ StbMTimeRecordingSupport)} == True) &&({ecuc(StbM/StbMSynchronizedTimeBase/

**[SWS\_StbM\_00387]** ⌈

Description --

<span id="page-104-0"></span>⌋ (RS\_TS\_00034)

Variation

105 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Type StbM\_TimeBaseNotificationType

(({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} ==

StbMAllowSystemWideGlobalTimeMaster)} == TRUE ))&& ({ecuc(StbM/ StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 128)

Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

Comments Indicates in postbuild use case, if the StbM is actually configured as system wide

Comment --

Variation --

Comment --

Variation --

Direction IN

Comment --

Variation --

E\_OK Operation successful

E\_NOT\_OK Operation failed

transmission of the Global Time.

Direction OUT

Variation {ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTimeMaster)}

Type StbM\_MasterConfigType

Allows the Customers to set the Global Time that will be sent to the buses and modify HW registers behind the providers, if supported. This function will be used if a Time Master is present in this ECU. Using SetGlobalTimecan lead to an immediate

Type StbM\_TimeStampType

Type StbM\_UserDataType

TRUE ) || ({ecuc(StbM/StbMSynchronizedTimeBase/

0 E\_OK

1 E\_NOT\_OK

IsService true

Variation

Possible Errors

Operations

Possible Errors

SetGlobalTime

Variation --

timeStamp

userData

Comments

Parameters

GetMasterConfig

master

!= NULL

Parameters masterConfig

106 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Direction IN

Comments Allows the Customers and the Timesync Modules to set the Offset Time.

Comment --

Variation --

Direction IN

Comment --

Variation --

Direction IN

Comments Allows to set the rate of a Synchronized Time Base (being either a Pure Local Time

Variation --

Direction IN

E\_OK Operation successful

E\_OK Operation successful

E\_NOT\_OK Operation failed

E\_NOT\_OK Operation failed

{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} > 15 &&{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} <

Type StbM\_TimeStampType

Type StbM\_UserDataType

Comment Value of the applied rate deviation

Type StbM\_RateDeviationType

E\_OK Operation successful

E\_NOT\_OK Operation failed

Possible Errors

SetOffset

Variation

Parameters

Possible Errors

SetRateCorrection

Variation --

Possible Errors

SetUserData

Parameters rateDeviation

32

timeStamp

userData

Base or not).

107 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Comments Allows the Customers to set the User Data that will be sent to the buses.

Variation --

Direction IN

Comments Allows the Customers to force the Timesync Modules to transmit the current Time

Variation {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 32

Allows the Customers to set the Global Time that will be sent to the buses and modify HW registers behind the providers, if supported. This function will be used if a Time

Type StbM\_TimeStampType

Type StbM\_UserDataType

Using UpdateGlobalTime will not lead to an immediate transmission of the Global

Comment --

Variation --

Direction IN

Comment --

Variation --

Direction IN

E\_OK Operation successful

E\_NOT\_OK Operation failed

Base due to an incremented timeBaseUpdateCounter

E\_OK Operation successful

E\_OK Operation successful

E\_NOT\_OK Operation failed

Master is present in this ECU.

E\_NOT\_OK Operation failed

Comment New user data

Type StbM\_UserDataType

Variation --

Possible Errors

Possible Errors

Comments

Variation --

Parameters

Possible Errors

UpdateGlobalTime

Time.

timeStamp

userData

Parameters userData

TriggerTimeTransmission

108 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

⌋ (RS\_TS\_00005, RS\_TS\_00035, RS\_TS\_00010, RS\_TS\_00013, RS\_TS\_00015,

{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} <

Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

Comments Returns a time value (Local Time Base derived from Global Time Base) in standard

Comment --

Variation --

Comment --

Variation --

E\_OK Operation successful

E\_NOT\_OK Operation failed

Direction OUT

Direction OUT

Type StbM\_TimeStampType

Type StbM\_UserDataType

RS\_TS\_00011)

**8.2.4.2 GlobalTime\_Slave**

Name GlobalTime\_Slave\_{Name}

128

format.

timeStamp

userData

0 E\_OK

1 E\_NOT\_OK

**[SWS\_StbM\_00247]** ⌈

Comment --

Variation

Possible Errors

Operations

GetCurrentTime

Variation --

Parameters

Possible Errors

GetCurrentTimeExtended

format.

IsService true

109 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Comments Returns a time value (Local Time Base derived from Global Time Base) in extended

Type StbM\_TimeStampExtendedType

Type StbM\_UserDataType

Variation {ecuc(StbM/StbMGeneral/StbMGetCurrentTimeExtendedAvailable)}

E\_OK Operation successful

FALSE) &&({ecuc(StbM/StbMSynchronizedTimeBase/

E\_OK Operation successful

E\_NOT\_OK Operation failed

Comments Returns value of the current rate deviation of a Time Base

StbMSynchronizedTimeBaseIdentifier)} > 15) && {ecuc(StbM/

E\_NOT\_OK Operation failed

Comment --

Variation --

Comment --

Variation --

Comments Reads the header of the table with recorded measurement data belonging to the Offset

StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 32

Variation --

Direction OUT

(({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} ==

StbMAllowSystemWideGlobalTimeMaster)} == FALSE)) &&({ecuc(StbM/StbMGeneral/ StbMTimeRecordingSupport)} == True) &&({ecuc(StbM/StbMSynchronizedTimeBase/

Comment Header of the table

Base

Type StbM\_RateDeviationType

Type StbM\_OffsetRecordTableHeadType

Comment Value of the current rate deviation of a Time

Direction OUT

Direction OUT

Parameters

Possible Errors

Variation

Possible Errors

GetRateDeviation

Variation --

Parameters rateDeviation

timeStamp

userData

GetOffsetTimeRecordHead

Time Base

Parameters offsetRecordTableHead

110 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Variation --

Comments Reads the header of the table with recorded measurement data belonging to the

E\_OK Operation successful

FALSE) &&({ecuc(StbM/StbMSynchronizedTimeBase/

StbMSynchronizedTimeBaseIdentifier)} < 16)

E\_NOT\_OK Operation failed

Synchronized Time Base

Synchronized Time Base.

syncTimeBaseStatus

offsetTimeBaseStatus

Possible E\_OK Operation successful

Possible Errors

Variation

Possible Errors

Comments

Parameters

Variation --

GetTimeBaseStatus

GetSyncTimeRecordHead

Parameters syncRecordTableHead

Direction OUT

(({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} ==

StbMAllowSystemWideGlobalTimeMaster)} == FALSE)) &&({ecuc(StbM/StbMGeneral/ StbMTimeRecordingSupport)} == True) &&({ecuc(StbM/StbMSynchronizedTimeBase/

Variation --

E\_OK Record head read successfully.

E\_NOT\_OK Read access to record head failed.

Direction OUT

Returns detailed status information for a Synchronized (or Pure Local) Time Base and,

Time Base

Type StbM\_TimeBaseStatusType

Comment Status of the Offset Time Base.

Type StbM\_TimeBaseStatusType

if called for an Offset Time Base, for the Offset Time Base and the underlying

Variation --

Direction OUT

Comment Header of the table

Type StbM\_SyncRecordTableHeadType

Comment Status of the Synchronized (or Pure Local)

111 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Variation --

Direction OUT

Errors E\_NOT\_OK Operation failed

Variation {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 32

Variation --

⌋ (RS\_TS\_00005, RS\_TS\_00035, RS\_TS\_00014, RS\_TS\_00017, RS\_TS\_00034)

E\_OK Operation successful

E\_NOT\_OK Operation failed

Comment Interface, which starts a timer for a Time Base

0 E\_OK

a time notification callback.

1 E\_NOT\_OK

Direction OUT

Comment Time leap value

Type StbM\_TimeDiffType

Comments Returns value of time leap.

GetTimeLeap

Possible Errors

Parameters timeJump

**8.2.4.3 StartTimer**

**[SWS\_StbM\_00409]** ⌈

Name StartTimer

IsService true

Variation --

Possible Errors

Operations

StartTimer

Variation --

Parameters expireTime

112 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Comments Starts a StbM internal timer, which expires at the given expireTime and which triggers

Comment --

Variation --

Direction IN

Type StbM\_TimeStampType

Possible Errors

⌋ (RS\_TS\_00017)

**8.2.4.4 TimeNotification**

Name TimeNotification

StartTimer

0 E\_OK

StbM\_StartTimer

1 E\_NOT\_OK

**[SWS\_StbM\_00275]** ⌈

IsService true

Variation --

Possible Errors

Operations

NotifyTime

Possible Errors

Variation --

Parameters deviationTime

⌋ (RS\_TS\_00035, RS\_TS\_00017)

**8.2.4.5 MeasurementNotification**

Name MeasurementNotification\_{TB\_Name}

the Time Base.

**[SWS\_StbM\_00339]** ⌈

E\_OK Operation successful

Comment Notification, which indicates, that the timer has expired, which has been set by

Comments Notification, which indicates, that the timer has expired, which has been set by

E\_OK Operation successful

E\_NOT\_OK Operation failed

Comment --

Variation --

Direction IN

Type StbM\_TimeDiffType

E\_NOT\_OK Operation failed

113 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Comment Notifies about the availability of a new recorded measurement data block belonging to

(ecuc(StbM/StbMGeneral/StbMTimeRecordingSupport)} == True) &&({ecuc(StbM/ StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 32) TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

Comments Provides to the recorded snapshot data Block of the table belonging to the Offset Time

Variation --

Direction IN

E\_NOT\_OK Measurement data access failed

Comments Provides the recorded snapshot data Block of the table belonging to the Synchronized

Variation {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16

Variation --

Direction IN

E\_OK Measurement data access completed successfully

Comment Block of the table

Type StbM\_SyncRecordTableBlockType

E\_OK Measurement data access completed successfully

{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} > 15 &&{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} <

Comment Header of the table

Type StbM\_OffsetRecordTableBlockType

IsService true

0 E\_OK

1 E\_NOT\_OK

Variation

Possible Errors

Operations

Variation

Possible Errors

Possible Errors

⌋ (RS\_TS\_00034)

SetOffsetTimeRecordTable

Base.

32

SetSyncTimeRecordTable

Parameters offsetRecordTableBlock

Time Base.

Parameters syncRecordTableBlock

114 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

E\_NOT\_OK Measurement data access failed

This chapter specifies the data types which will be used for the service port

The implementation header defines additionally those data types, which are listed in

Description Variables of this type are used to represent the kind of synchronized time-base.

Range 0..2^16-1 --

⌋ (SRS\_BSW\_00305, RS\_TS\_00005, RS\_TS\_00032, RS\_TS\_00035)

Kind Name Mask Description

bit TIMEOUT 0x01

bit SYNC\_TO\_GATEWAY 0x04

bit GLOBAL\_TIME\_BASE 0x08

interfaces for accessing the Synchronized Time-Base Manager service.

chapter [8.1.2,](#page-77-0) if not included by the application types header.

<span id="page-114-0"></span>**8.2.5 Implementation Data Types**

**8.2.5.1 StbM\_SynchronizedTimeBaseType**

Name StbM\_SynchronizedTimeBaseType

**[SWS\_StbM\_00142]** ⌈

Kind Type

Derived from uint16

Variation --

Available via Rte\_StbM\_Type.h

**[SWS\_StbM\_00239]** ⌈

Kind Bitfield

from uint8

Derived

Elements

**8.2.5.2 StbM\_TimeBaseStatusType**

Name StbM\_TimeBaseStatusType

115 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Bit 0 (LSB):

Global Time Master

Time Master

Bit 2

Bit 3

0x00: No Timeout on receiving Synchronisation Messages 0x01: Timeout on receiving Synchronisation Messages

0x00: Local Time Base is synchronous to

0x04: Local Time Base updates are based on a Time Gateway below the Global

0x00: Local Time Base is based on Local Time Base reference clock only (never

time

Bit 4

Bit 5

bit TIMELEAP\_FUTURE 0x10

bit TIMELEAP\_PAST 0x20

the GLOBAL\_TIME\_BASE bit is set.

Bit 1, 6, and 7 are always 0 (reserved for future usage)

Variables of this type are used to express if and how a Local Time Base is

although not every combination is possible, i.e. any of the bits TIMEOUT,

synchronized to the Global Time Master. The type is a bitfield of individual status bits,

TIMELEAP\_FUTURE, TIMELEAP\_PAST and SYNC\_TO\_GATEWAY can only be set if

timeBaseStatus StbM\_TimeBaseStatusType Status of the Time Base

seconds uint32 32 bit LSB of the 48 bits

secondsHi uint16 16 bit MSB of the 48 bits

Variables of this type are used for expressing time stamps including relative time and

nanoseconds uint32 Nanoseconds part of the time

Description

Available

via Rte\_StbM\_Type.h

**8.2.5.3 StbM\_TimeStampType**

Name StbM\_TimeStampType

0 to 999999999ns [0x3B9A C9FF]

Bit 30 and 31 reserved, default: 0

⌋ (RS\_TS\_00009)

**[SWS\_StbM\_00241]** ⌈

Kind Structure

Elements

Description

116 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

absolute calendar time. The absolute time starts from 1970-01-01. 0 to 281474976710655s == 3257812230d [0xFFFF FFFF FFFF]

invalid value in nanoseconds: [0x3B9A CA00] to [0x3FFF FFFF]

AUTOSAR CP Release 4.4.0

synchronized with Global Time Base) 0x08: Local Time Base was at least synchronized with Global Time Base one

0x00: No leap into the future within the

0x10: Leap into the future within the received time for Time Base exceeds a

0x00: No leap into the past within the

Seconds part of the time

Seconds part of the time

received time for Time Base

received time for Time Base 0x20: Leap into the past within the received time for Time Base exceeds a

configured threshold

configured threshold

**Note:** Start of absolute time (1970-01-01) is according to [\[17\],](#page-21-2) Annex C/C1 (refer to

timeBaseStatus StbM\_TimeBaseStatusType Status of the Time Base

nanoseconds uint32 Nanoseconds part of the

seconds uint64 48 bit Seconds part of the

Description Variables of this type are used for expressing time stamps including relative time and absolute calendar time. The absolute time starts from 1970-01-01.

**Note**: Start of absolute time (1970-01-01) is according to [\[17\],](#page-21-2) Annex C/C1 (refer to

time

time

(-2147483647 .. 2147483647)

Variation --

⌋ (RS\_TS\_00036)

**[SWS\_StbM\_00242]** ⌈

Kind Structure

Elements

Variation --

⌋ (RS\_TS\_00036)

via Rte\_StbM\_Type.h

<span id="page-116-0"></span>**8.2.5.5 StbM\_TimeDiffType**

Name StbM\_TimeDiffType

**[SWS\_StbM\_00300]** ⌈

Kind Type

from sint32

Derived

parameter "approximate epoch" for PTP)

in nanoseconds

Range -2147483647..2147483647 nanoseconds

Available

via Rte\_StbM\_Type.h

parameter "approximate epoch" for PTP)

**8.2.5.4 StbM\_TimeStampExtendedType**

Name StbM\_TimeStampExtendedType

Available

117 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Description Variables of this type are used to express time differences / offsets as signed values in

(-32000..32000)

Variation --

⌋ (RS\_TS\_00010)

**[SWS\_StbM\_00301]** ⌈

Kind Type

Derived from sint16

Variation --

⌋ (RS\_TS\_00017)

Available via Rte\_StbM\_Type.h

**8.2.5.7 StbM\_UserDataType**

Kind Structure

Name StbM\_UserDataType

Description Current user data of the Time Base

**[SWS\_StbM\_00243]** ⌈

Variation --

Available via Rte\_StbM\_Type.h ⌋ (RS\_TS\_00014, RS\_TS\_00015)

Elements

via Rte\_StbM\_Type.h

**8.2.5.6 StbM\_RateDeviationType**

Name StbM\_RateDeviationType

Description Variables of this type are used to express a rate deviation in ppm.

Range -32000..32000 parts per million

Available

118 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

userDataLength uint8 User Data Length in bytes

userByte0 uint8 User Byte 0

userByte1 uint8 User Byte 1

userByte2 uint8 User Byte 2

**8.2.5.8 StbM\_CustomerIdType**

Name StbM\_CustomerIdType

Available via Rte\_StbM\_Type.h

**8.2.5.9 StbM\_TimeBaseNotificationType**

Name StbM\_TimeBaseNotificationType

⌋ (RS\_TS\_00035, RS\_TS\_00016, RS\_TS\_00017)

Description unique identifier of a notification customer

Range 0..255 (0x00..0xFF)

**[SWS\_StbM\_00288]** ⌈

Kind Type

Derived from uint16

Variation --

**[SWS\_StbM\_00287]** ⌈

Kind Bitfield

from uint32

Derived

Elements

119 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

bit EV\_TIMELEAP\_FUTURE\_REMOVED 0x10 Bit 4

Kind Name Mask Description

bit EV\_GLOBAL\_TIME 0x01

bit EV\_TIMEOUT\_OCCURRED 0x02

bit EV\_TIMEOUT\_REMOVED 0x04

bit EV\_TIMELEAP\_FUTURE 0x08

AUTOSAR CP Release 4.4.0

Bit 0 (LSB):

Bit 1:

Bit 2

Bit 3

from 0 to 1 0: otherwise

from 1 to 0 0: otherwise

from 0 to 1 0: otherwise

1: TIMEOUT bit in

1: TIMEOUT bit in

0: synchronization to global time master not changed 1: GLOBAL\_TIME\_BASE in StbM\_TimeBaseStatusType has changed from 0 to 1

timeBaseStatus has changed

timeBaseStatus has changed

1: TIMELEAP\_FUTURE bit in timeBaseStatus has changed

bit EV\_TIMELEAP\_PAST 0x20

bit EV\_TIMELEAP\_PAST\_REMOVED 0x40

bit EV\_SYNC\_TO\_SUBDOMAIN 0x80

bit EV\_SYNC\_TO\_GLOBAL\_MASTER 0x100

bit EV\_RESYNC 0x0200

bit EV\_RATECORRECTION 0x0400

subset of events for which an interrupt request shall be raised.

Description

Available

via Rte\_StbM\_Type.h

**[SWS\_StbM\_00331]** ⌈

⌋ (RS\_TS\_00035, RS\_TS\_00016)

**8.2.5.10 StbM\_SyncRecordTableHeadType**

120 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The StbM\_TimeBaseNotificationType type defines a number of global time related events. The type definition is used for storing the events in the status variable

NotificationEvents and for setting the mask variable NotificationMask which defines a

AUTOSAR CP Release 4.4.0

from 1 to 0 0: otherwise

from 0 to 1 0: otherwise

from 1 to 0 0: otherwise

0: otherwise

from 1 to 0 0: otherwise

event occured

Bit 5

Bit 6

Bit 7

Bit 8

Bit 9:

Bit 10

limits)

calculated

1: TIMELEAP\_FUTURE bit in timeBaseStatus has changed

1: TIMELEAP\_PAST bit in timeBaseStatus has changed

1: TIMELEAP\_PAST bit in timeBaseStatus has changed

1: SYNC\_TO\_GATEWAY bit in timeBaseStatus has changed from 0 to 1

1: SYNC\_TO\_GATEWAY bit of Time Domain changes

1: A synchronization of the local time to the valid Global Time value has occured 0: No resynchronization

1: a valid rate correction has been calculated (not beyond

0: No rate correction

SynchronizedTimeDomain uint8 Time Domain 0..15

HWfrequency uint32 HW Frequency in Hz

HWprescaler uint32 Prescaler value

Name StbM\_SyncRecordTableHeadType

Description Synchronized Time Base Record Table Header

**8.2.5.11 StbM\_SyncRecordTableBlockType**

GlbSeconds uint32

GlbNanoSeconds uint32

VirtualLocalTimeLow uint32

LocSeconds uint32

LocNanoSeconds uint32

TimeBaseStatus StbM\_TimeBaseStatusType

RateDeviation StbM\_RateDeviationType

Name StbM\_SyncRecordTableBlockType

Kind Structure

Variation --

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00332]** ⌈

Kind Structure

Elements

Available via Rte\_StbM\_Type.h

Elements

121 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

Seconds of the Local Time Base directly after synchronization with

Nanoseconds of the Local Time

synchronization with the Global

Time Base Status of the Local Time Base directly after

synchronization with the Global

Least significant 32 bit of the Virtual Local Time directly after synchronization with the Global

Calculated Rate Deviation directly after rate deviation

Seconds of the Local Time Base directly before synchronization with the Global Time Base

Nanoseconds of the Local Time

synchronization with the Global

Base directly before

Time Base

the Global Time Base

Base directly after

Time Base

Time Base

Time Base

measurement

nanoseconds

PathDelay uint32 Current propagation delay in

Description Synchronized Time Base Record Table Block

**8.2.5.12 StbM\_OffsetRecordTableHeadType**

Name StbM\_OffsetRecordTableHeadType

Description Offset Time Base Record Table Header

**8.2.5.13 StbM\_OffsetRecordTableBlockType**

TimeBaseStatus StbM\_TimeBaseStatusType

Name StbM\_OffsetRecordTableBlockType

Description Offset Time Base Record Table Block

Elements OffsetTimeDomain uint8 Time Domain 16..31

Variation --

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00333]** ⌈

Variation --

**[SWS\_StbM\_00334]** ⌈

Kind Structure

Elements

Variation --

⌋ (RS\_TS\_00034)

via Rte\_StbM\_Type.h

Available

⌋ (RS\_TS\_00034)

Kind Structure

Available via Rte\_StbM\_Type.h

via Rte\_StbM\_Type.h

Available

122 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

GlbSeconds uint32 Seconds of the Offset Time Base

GlbNanoSeconds uint32 Nanoseconds of the Offset Time

Base

Time Base Status of the Local Time Base directly after synchronization

with the Global Time Base

**8.2.5.14 StbM\_MasterConfigType**

Base is available or not.

Name StbM\_MasterConfigType

**[SWS\_StbM\_91001]** ⌈

Kind Type

from uint8

Derived

Range

Variation --

⌋ (RS\_TS\_00029)

via Rte\_StbM\_Type.h

Available

123 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Description This type indicates if an ECU is configured for a system wide master for a given Time

STBM\_SYSTEM\_WIDE\_MASTER\_DISABLED 0x00 not configured as System

STBM\_SYSTEM\_WIDE\_MASTER\_ENABLED 0x01 configured as System

AUTOSAR CP Release 4.4.0

Wide Master

Wide Master

<span id="page-123-0"></span>**9 Sequence diagrams**

Synchronized Time-Base Manager.

**9.1 StbM Initialization**

«module» EcuM

**Figure 14: StbM Initialization**

<span id="page-123-1"></span>to ease understanding of the specification.

The sequence diagrams in this chapter show the basic operations of the

StbM\_Init()

StbM\_Init()

Please note that the sequence diagrams are an extension for illustrational purposes

«module» StbM

124 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-124-0"></span>**9.2 Immediate Time Synchronisation**

125 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

[ScheduleStatus == SCHEDULETABLE\_WAITING or SCHEDULETABLE\_RUNNING or SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS]

SyncScheduleTable(ScheduleTableType, GlobalTimeTickType)

SyncScheduleTable()

GetScheduleTableStatus(StatusType, ScheduleTableType, ScheduleTableStatusRefType\*)

<span id="page-125-0"></span>**Figure 15: Immediate time synchronization sequence (StbM API)**

**9.3 Explicit synchronization of OS ScheduleTable**

«module» StbM

BSW Task (OS task or cyclic call)

alt

[else]

StbM\_MainFunction()

**Figure 16: Explicit synchronization of OS Schedule Table**

StbM\_MainFunction()

126 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

«module» Os

<span id="page-126-0"></span>**10 Configuration specification**

<span id="page-126-1"></span>the module Synchronized Time-Base Manager.

*SWS Item* **ECUC\_StbM\_00065 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

*Module Name StbM*

*Post-Build Variant Support* true

StbMTriggeredCustomer 0..\*

**10.2Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-34-0) and Chapter [8.](#page-76-0)

selectable configuration sets), but not post-build loadable configuration.

**10.1 How to read this chapter**

comprehension.

<span id="page-126-2"></span>*SWS\_BSWGeneral.*

<span id="page-126-3"></span>configuration time.

*Included Containers* 

**10.2.1 StbM**

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave chapter 10.1 in the specification to guarantee

Synchronized Time-Base Manager. Chapter 10.3 specifies published information of

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

The module supports different post-build variants (previously known as post-build

The configuration tool must check the consistency of the configuration at

*Module Description* Configuration of the Synchronized Time-base Manager (StbM) module.

Synchronized Time-base Manager

specific time-base provider within the system.

The triggered customer is directly triggered by the

Synchronized Time-base Manager by getting synchronized with the current (global) definition of time and passage of time.

StbMGeneral 1 This container holds the general parameters of the

StbMSynchronizedTimeBase 1..\* Synchronized time.base collects the information about a

containers. In order to support the specification chapter 10.1 describes

Chapter 10.2 specifies the structure (containers) and the parameters of the

127 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

StbMDevErrorDetect: EcucBooleanParamDef defaultValue = false

StbMVersionInfoApi: EcucBooleanParamDef defaultValue = false

> StbMMainFunctionPeriod: EcucFloatParamDef

StbMGetCurrentTimeExtendedAvailable: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> StbMTimeRecordingSupport: EcucBooleanParamDef

StbMGptTimerRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

StbMTimerStartThreshold: EcucFloatParamDef

min = 0.0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

*Description* This container holds the general parameters of the Synchronized Time-

*Description* Switches the development error detection and notification on or off.

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = INF

StbM: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMTriggeredCustomer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

+container

+container

<span id="page-127-0"></span>**10.2.2 StbMGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false

*SWS Item* **ECUC\_StbM\_00002 :** 

*SWS Item* **ECUC\_StbM\_00012 :**  *Name* StbMDevErrorDetect

*Type* EcucBooleanParamDef

<span id="page-127-1"></span>base Manager

*Container Name* StbMGeneral

*Parent Container* StbMGeneral

StbMGeneral: EcucParamConfContainerDef

128 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

 true: detection and notification is enabled. false: detection and notification is disabled.

AUTOSAR CP Release 4.4.0

GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* StbMGeneral

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* StbMGeneral

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* StbMGeneral

*Scope / Dependency* scope: local

*Parent Container* StbMGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_StbM\_00027 :**  *Name* StbMMainFunctionPeriod

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_StbM\_00038 :**  *Name* StbMTimeRecordingSupport

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_StbM\_00063 :**  *Name* StbMTimerStartThreshold

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_StbM\_00032 :** 

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Name* StbMGetCurrentTimeExtendedAvailable

*Link time* -- *Post-build time* --

*Description* This allows to define whether an additional variant of the API

*Link time* -- *Post-build time* --

<span id="page-128-1"></span>*Link time* -- *Post-build time* --

*Description* Schedule period of the main function StbM\_MainFunction. Unit: [s].

<span id="page-128-0"></span>*Link time* -- *Post-build time* --

<span id="page-128-2"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

GetCurrentTime with a 64 bit argument is provided.

*Pre-compile time* X All Variants

129 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* Enables/Disables the usage of the recording functionality for Synchronized

and Offset timebases for Global Time precision measurement purpose.

Notification Customers for which the corresponding Customer Timer is

True: version information API activated False: version information API

The designated GPT timer has to be configured to have a tick duration of

*Description* This interval defines, when a GPT Timer shall be started for Time

*Pre-compile time* X All Variants

*Description* Activate/Deactivate the version information API (StbM\_GetVersionInfo).

*Description* This represents an optional sub-container in case any Time Notification

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

deactivated.

*Value Configuration Class Pre-compile time* X All Variants

Customer is configured.

*Type* Symbolic name reference to [ GptChannelConfiguration ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

one micro second.

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-129-0"></span>*Link time* -- *Post-build time* --

running [unit: seconds].

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00013 :**  *Name* StbMVersionInfoApi *Parent Container* StbMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_StbM\_00039 :**  *Name* StbMGptTimerRef *Parent Container* StbMGeneral

*Type* EcucFloatParamDef

130 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* Synchronized time.base collects the information about a specific time-base

*Pre-compile time* X All Variants

*Description* For postbuild variant of the StbM this parameter has to be set to true for a

StbMIsSystemWideGlobalTimeMaster.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

Time Base is cleared.

*Value Configuration Class Pre-compile time* X All Variants

has to be enabled/disabled separately via parameter

*Pre-compile time* X All Variants

*Description* This attribute describes the required number of updates to the Time Base

where the time difference to the previous value has to remain below StbMTimeLeapPastThreshold/StbMTimeLeapFutureThreshold until the TIMELEAP\_PAST/TIMELEAP\_FUTURE bit within timeBaseStatus of the

Global Time Master that may act as a system-wide source of time. Otherwise no corresponding service ports/interfaces is provided.

The Global Time Master functionality behind the service ports/interfaces

<span id="page-130-1"></span>provider within the system.

*Link time* -- *Post-build time* --

<span id="page-130-0"></span>**10.2.3 StbMSynchronizedTimeBase**

*Post-Build Variant* 

*Class* 

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* 1

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 1 .. 65535

*SWS Item* **ECUC\_StbM\_00037 :**  *Name* StbMClearTimeleapCount *Parent Container* StbMSynchronizedTimeBase

*Type* EcucIntegerParamDef

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_StbM\_00003 :** 

*SWS Item* **ECUC\_StbM\_00066 :** 

*Type* EcucBooleanParamDef

*Parent Container* StbMSynchronizedTimeBase

*Name* StbMAllowSystemWideGlobalTimeMaster

*Container Name* StbMSynchronizedTimeBase

131 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* --

<span id="page-131-0"></span>*Post-build time* --

*Description* This parameter shall be set to true for a Global Time Master that acts as a

*Description* The parameter defines what type of interface shall be used to notify a customer of a

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

on different buses it is connected to.

*Link time* -- *Post-build time* --

CALLBACK\_AND\_SR\_INTERFACE -- NO\_NOTIFICATION -- SR\_INTERFACE --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

system-wide source of time information with respect to Global Time. It is possible that several Global Time Masters exist that have set this parameter set to true because the Global Time Masters exist once per Global Time Domain and one ECU may own several Global Time Domains

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00068 :**  *Name* StbMNotificationInterface *Parent Container* StbMSynchronizedTimeBase

*SWS Item* **ECUC\_StbM\_00036 :** 

*Type* EcucBooleanParamDef

<span id="page-131-1"></span>status event.

scope: local

*SWS Item* **ECUC\_StbM\_00046 :** 

*Type* EcucFunctionNameDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Name* StbMStatusNotificationCallback *Parent Container* StbMSynchronizedTimeBase

*Type* EcucEnumerationParamDef

*Parent Container* StbMSynchronizedTimeBase

*Name* StbMIsSystemWideGlobalTimeMaster

*Value Configuration Class Pre-compile time* X All Variants

*Range* CALLBACK --

132 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* Name of the customer specific status notification callback function, which

<span id="page-131-2"></span>shall be called, if a non-masked status event occurs.

dependency: StbMStatusNotificationCallback shall be available, if and only

defines the events for which the event notification callback function shall

if StbMNotificationInterface is set to either CALLBACK or

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-132-0"></span>CALLBACK\_AND\_SR\_INTERFACE.

*Description* The parameter defines the initial value for NotificationMask mask, which

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This allows for specifying that the Time Base shall be stored in the NvRam.

STORAGE\_AT\_SHUTDOWN --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Range* NO\_STORAGE --

*Value Configuration Class Pre-compile time* X All Variants

be called.

*Post-Build Variant* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* 0

*Multiplicity Configuration* 

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00031 :** 

*Name* StbMStoreTimebaseNonVolatile *Parent Container* StbMSynchronizedTimeBase

*Type* EcucEnumerationParamDef

scope: local

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_StbM\_00045 :**  *Name* StbMStatusNotificationMask *Parent Container* StbMSynchronizedTimeBase

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Multiplicity Configuration* 

133 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*SWS Item* **ECUC\_StbM\_00021 :** 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF[

*SWS Item* **ECUC\_StbM\_00041 :** 

*Type* EcucFloatParamDef

*Name* StbMTimeLeapFutureThreshold *Parent Container* StbMSynchronizedTimeBase

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00028 :**  *Name* StbMSyncLossTimeout *Parent Container* StbMSynchronizedTimeBase

*Type* EcucFloatParamDef

*Parent Container* StbMSynchronizedTimeBase

*Name* StbMSynchronizedTimeBaseIdentifier

<span id="page-133-2"></span>Range:

*Value Configuration Class Pre-compile time* X All Variants

*Description* Identification of a Synchronized TimeBase via a unique identifier.

128 .. 65535: Reserved

<span id="page-133-1"></span>*Link time* -- *Post-build time* --

*Description* This attribute describes the timeout for the situation that the time

*Link time* -- *Post-build time* --

<span id="page-133-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

[unit: seconds].

*Pre-compile time* X All Variants

*Description* This represents the maximum allowed positive difference between a newly

synchronization gets lost in the scope of the time domain. Unit: seconds

received Global Time Base value and the current Local Time Base value

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

 0 .. 15: Synchronized Time Bases 16 .. 31: Offset Time Bases 32 .. 127: Pure Local Time Bases

134 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X All Variants

current Local Time Base value and a newly received Global Time Base

*Post-build time* --

<span id="page-134-2"></span>*Link time* -- *Post-build time* --

*Description* This represents the maximum allowed negative difference between the

*Pre-compile time* X All Variants

*Description* This is the reference to the Synchronized Time-Base this Offset Time-Base is based on. This reference makes the containing StbMSynchronizedTimeBase an Offset Time-Base.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-134-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

value [unit: seconds].

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ StbMSynchronizedTimeBase ]

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF[

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

StbMNotificationCustomer 0..\*

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

<span id="page-134-1"></span>*SWS Item* **ECUC\_StbM\_00030 :**  *Name* StbMOffsetTimeBase

*Parent Container* StbMSynchronizedTimeBase

*SWS Item* **ECUC\_StbM\_00042 :** 

*Type* EcucFloatParamDef

*Name* StbMTimeLeapPastThreshold *Parent Container* StbMSynchronizedTimeBase

135 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

StbMLocalTimeClock 0..1 References the hardware reference clock of this Synchronized

a Time-base related event.

correction of a Time Base.

This container holds the configuration of a notification

customer, which is notified is informed about the occurance of

Time Base.

StbMTimeCorrection 0..1 Collects the information relevant for the rate- and offset

StbMTimeRecording 0..1 Collects the information relevant for configuration of the

precision measurement of a Time Base.

136 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

+literal

+literal

StbMSynchronizedTimeBaseIdentifier: EcucIntegerParamDef

StbMTimeLeapFutureThreshold: EcucFloatParamDef

StbMStoreTimebaseNonVolatile: EcucEnumerationParamDef

StbMSyncLossTimeout: EcucFloatParamDef

StbMOffsetTimeBase: EcucReferenceDef

StbMStatusNotificationMask: EcucIntegerParamDef

StbMStatusNotificationCallback: EcucFunctionNameDef

StbMNotificationInterface: EcucEnumerationParamDef

StbMClearTimeleapCount: EcucIntegerParamDef

StbMTimeCorrection: EcucParamConfContainerDef

EcucParamConfContainerDef

lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = \*

min = 1 max = 65535 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 symbolicNameValue = true

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference

+destination

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

137 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

upperMultiplicity = 1 StbMTimeRecording:

+subContainer

+subContainer

upperMultiplicity = 1 SR\_INTERFACE:

upperMultiplicity = 1 StbMNotificationCustomer:

AUTOSAR CP Release 4.4.0

NO\_STORAGE: EcucEnumerationLiteralDef

STORAGE\_AT\_SHUTDOWN: EcucEnumerationLiteralDef

StbMIsSystemWideGlobalTimeMaster: EcucBooleanParamDef

StbMAllowSystemWideGlobalTimeMaster: EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

> StbMLocalTimeClock: EcucParamConfContainerDef

EcucEnumerationLiteralDef

CALLBACK\_AND\_SR\_INTERFACE: EcucEnumerationLiteralDef

NO\_NOTIFICATION: EcucEnumerationLiteralDef

CALLBACK: EcucEnumerationLiteralDef

EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

+literal

+literal

lowerMultiplicity = 0

StbMTimeLeapPastThreshold: EcucFloatParamDef

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

<span id="page-137-0"></span>**10.2.4 StbMTimeCorrection**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* 0

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 0 .. 32000

*SWS Item* **ECUC\_StbM\_00044 :** 

*Parent Container* StbMTimeCorrection

*Type* EcucIntegerParamDef

*Name* StbMMasterRateDeviationMax

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_StbM\_00048 :**  *Container Name* StbMTimeCorrection

*SWS Item* **ECUC\_StbM\_00043 :** 

*Parent Container* StbMTimeCorrection

*Type* EcucBooleanParamDef

*Name* StbMAllowMasterRateCorrection

Time Base.

*Description* Collects the information relevant for the rate- and offset correction of a

<span id="page-137-1"></span>*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* This attribute describes whether the rate correction value of a Time Base can be set by StbM\_SetRateCorrection():

StbM\_SetRateCorrection()

StbM\_SetRateCorrection()

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

false: the rate correction value can not be set by

true: the rate correction value can be set by

138 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* This attribute describes the maximum allowed absolute value of the rate

deviation value to be set by StbM\_SetRateCorrection() [unit: ppm].

*Value Configuration Class Pre-compile time* X All Variants

*Name* StbMOffsetCorrectionAdaptionInterval

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF[

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* 1 *Post-Build Variant* false

*Range* [0 .. INF[

*SWS Item* **ECUC\_StbM\_00054 :** 

*Parent Container* StbMTimeCorrection

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_StbM\_00056 :** 

*Parent Container* StbMTimeCorrection

*Type* EcucFloatParamDef

*Name* StbMOffsetCorrectionJumpThreshold

*SWS Item* **ECUC\_StbM\_00057 :** 

*Parent Container* StbMTimeCorrection

*Type* EcucFloatParamDef

<span id="page-138-2"></span>*Link time* -- *Post-build time* --

*Description* Defines the interval during which the adaptive rate correction cancels out the rate- and time deviation [unit: seconds].

*Pre-compile time* X All Variants

*Description* Threshold for the correction method. Deviations below this value will be

time- and rate in form of a jump [unit: seconds].

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-138-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* StbMRateCorrectionMeasurementDuration

corrected by a linear reduction over a defined timespan. Values equal- and greater than this value will be corrected by immediately setting the correct

*Link time* -- *Post-build time* --

<span id="page-138-1"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

139 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* Definition of the time span [s] which is used to calculate the rate deviation.

*Pre-compile time* X All Variants

*Description* Number of simultaneous rate measurements to determine the current rate

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-139-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* StbMRateCorrectionsPerMeasurementDuration

*Value Configuration Class Pre-compile time* X All Variants

deviation.

*Multiplicity* 

*Class* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* 1

*Multiplicity Configuration* 

*No Included Containers* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00055 :** 

*Parent Container* StbMTimeCorrection

*Type* EcucIntegerParamDef

*Multiplicity Configuration* 

140 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

StbMRateCorrectionMeasurementDuration: EcucFloatParamDef

StbMRateCorrectionsPerMeasurementDuration: EcucIntegerParamDef

> StbMOffsetCorrectionJumpThreshold: EcucFloatParamDef

StbMOffsetCorrectionAdaptionInterval: EcucFloatParamDef

StbMAllowMasterRateCorrection: EcucBooleanParamDef

StbMMasterRateDeviationMax: EcucIntegerParamDef

min = 0.0 max = INF defaultValue = 1.0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

min = 1 max = 65535 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0.0 max = INF

min = 0.0 max = INF

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

StbMSynchronizedTimeBase: EcucParamConfContainerDef

StbMTimeCorrection: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

141 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

min = 0 max = 32000 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

*Description* References the hardware reference clock of this Synchronized Time Base.

*Pre-compile time* X All Variants

*Description* Represents the frequency [Hz] of the HW reference clock used by the

<span id="page-141-2"></span>*Link time* -- *Post-build time* --

<span id="page-141-0"></span>**10.2.5 StbMLocalTimeClock**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_StbM\_00047 :**  *Container Name* StbMLocalTimeClock

*SWS Item* **ECUC\_StbM\_00051 :**  *Name* StbMClockFrequency *Parent Container* StbMLocalTimeClock

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_StbM\_00052 :**  *Name* StbMClockPrescaler *Parent Container* StbMLocalTimeClock

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_StbM\_00053 :**  *Name* StbMLocalTimeHardware *Parent Container* StbMLocalTimeClock

StbM.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Type* Choice reference to [ EthTSynGlobalTimeDomain ,

*Description* Reference to the local time hardware.

<span id="page-141-3"></span>*Link time* -- *Post-build time* --

*Description* Represents the prescaler to calculate the resulting frequency of the HW

reference clock used by the StbM.

<span id="page-141-1"></span>*Link time* -- *Post-build time* --

142 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

GptChannelConfiguration , OsCounter ]

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

> StbMClockFrequency: EcucIntegerParamDef

max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1 StbMClockPrescaler: EcucIntegerParamDef

max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

StbMLocalTimeHardware: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

min = 0

min = 0

+parameter

+reference

+parameter

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

*No Included Containers* 

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMLocalTimeClock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-142-0"></span>**10.2.6 StbMTimeRecording**

*SWS Item* **ECUC\_StbM\_00049 :**  *Container Name* StbMTimeRecording

+subContainer

*Scope / Dependency* scope: local

*Class* 

143 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* Collects the information relevant for configuration of the precision

AUTOSAR CP Release 4.4.0

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

measurement of a Time Base.

<span id="page-143-2"></span>*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* Name of the customer specific callback function, which shall be called, if a

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-143-0"></span>*Link time* -- *Post-build time* --

*Description* Represents the number of Blocks used for queing time measurement events for the Offset Time Base Record Table.

*Value Configuration Class Pre-compile time* X All Variants

*Name* StbMOffsetTimeRecordTableBlockCount

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-143-1"></span>*Link time* -- *Post-build time* --

measurement data for a Offset Time Base are available.

*Post-Build Variant* 

*Class* 

*Multiplicity* false

*SWS Item* **ECUC\_StbM\_00061 :** 

*Parent Container* StbMTimeRecording

*Type* EcucFunctionNameDef

*Name* StbMOffsetTimeRecordBlockCallback

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00059 :** 

*Parent Container* StbMTimeRecording

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_StbM\_00060 :** 

*Parent Container* StbMTimeRecording

*Type* EcucFunctionNameDef

*Name* StbMSyncTimeRecordBlockCallback

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

144 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* Name of the customer specific callback function, which shall be called, if a

measurement data for a Synchronized Time Base are available.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-144-0"></span>*Link time* -- *Post-build time* --

*Description* Represents the number of Blocks used for queing time measurement

events for the Synchronized Time Base Record Table.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Name* StbMSyncTimeRecordTableBlockCount

*Post-Build Variant* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00058 :** 

*Parent Container* StbMTimeRecording

*Type* EcucIntegerParamDef

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

145 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

StbMSyncTimeRecordTableBlockCount: EcucIntegerParamDef

StbMOffsetTimeRecordTableBlockCount: EcucIntegerParamDef

StbMSyncTimeRecordBlockCallback: EcucFunctionNameDef

StbMOffsetTimeRecordBlockCallback: EcucFunctionNameDef

min = 0 max = 65535

min = 0 max = 65535

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-145-1"></span>notified is informed about the occurance of a Time-base related event.

StbMSynchronizedTimeBase: EcucParamConfContainerDef

StbMTimeRecording: EcucParamConfContainerDef

<span id="page-145-0"></span>**10.2.7 StbMNotificationCustomer**

*Post-Build Variant* 

*Class* 

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*SWS Item* **ECUC\_StbM\_00050 :**  *Container Name* StbMNotificationCustomer

*SWS Item* **ECUC\_StbM\_00062 :**  *Name* StbMNotificationCustomerId *Parent Container* StbMNotificationCustomer

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

146 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* This container holds the configuration of a notification customer, which is

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

+parameter

+parameter

+parameter

+parameter

*Description* Identification of a event notification customer.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Name of the customer specific notification callback function, which shall be

called, if the time previously set by the customer is reached.

<span id="page-146-0"></span>*Link time* -- *Post-build time* --

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00064 :** 

*Type* EcucFunctionNameDef

*Name* StbMTimeNotificationCallback *Parent Container* StbMNotificationCustomer

147 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

StbMSynchronizedTimeBase: EcucParamConfContainerDef

StbMNotificationCustomer: EcucParamConfContainerDef

<span id="page-147-0"></span>**10.2.8 StbMTriggeredCustomer**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Description* 

*Class* 

*Post-Build Variant* 

*SWS Item* **ECUC\_StbM\_00004 :**  *Container Name* StbMTriggeredCustomer

*SWS Item* **ECUC\_StbM\_00020 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Name* StbMTriggeredCustomerPeriod *Parent Container* StbMTriggeredCustomer

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

148 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The period is documented in microseconds.

AUTOSAR CP Release 4.4.0

StbMNotificationCustomerId: EcucIntegerParamDef

symbolicNameValue = true

StbMTimeNotificationCallback: EcucFunctionNameDef

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535

<span id="page-147-1"></span>The triggered customer is directly triggered by the Synchronized Timebase Manager by getting synchronized with the current (global) definition

+parameter

+parameter

*Pre-compile time* X All Variants

of time and passage of time.

<span id="page-147-2"></span>*Link time* -- *Post-build time* --

*Description* The triggering period of the triggered customer, called by the

*Link time* -- *Post-build time* --

StbM\_MainFunction.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Mandatory reference to synchronized OS ScheduleTable, which will be explicitly synchronized by the StbM.

> <span id="page-148-1"></span>*Link time* -- *Post-build time* --

*Description* Mandatory reference to the required synchronized time-base.

*Link time* -- *Post-build time* --

> StbMOSScheduleTableRef: EcucReferenceDef

+destination +reference

StbMSynchronizedTimeBaseRef: EcucReferenceDef

StbMTriggeredCustomerPeriod: EcucIntegerParamDef

min = 0 max = 4294967295

+parameter

+reference

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

StbMTriggeredCustomer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-148-0"></span>**10.3Constraints**

shall be mandatory.

**[SWS\_StbM\_CONSTR\_00001]**

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00010 :** 

*Parent Container* StbMTriggeredCustomer

<span id="page-148-2"></span>*SWS Item* **ECUC\_StbM\_00007 :**  *Name* StbMOSScheduleTableRef *Parent Container* StbMTriggeredCustomer

*Type* Reference to [ OsScheduleTable ]

*Name* StbMSynchronizedTimeBaseRef

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ StbMSynchronizedTimeBase ]

*Value Configuration Class Pre-compile time* X All Variants

149 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If variant is VARIANT-POST-BUILD, StbMAllowSystemWideGlobalTimeMaster

AUTOSAR CP Release 4.4.0

OsScheduleTable: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

If variant is VARIANT-POST-BUILD, StbMIsSystemWideGlobalTimeMaster can

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

only be set to TRUE, if StbMAllowSystemWideGlobalTimeMaster is set to

**[SWS\_StbM\_CONSTR\_00002]**

**10.4Published Information**

<span id="page-149-0"></span>TRUE.

150 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-150-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00453)

**[SWS\_StbM\_00140]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00304, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00334, SRS\_BSW\_00336, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00344, SRS\_BSW\_00347, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00371, SRS\_BSW\_00375, SRS\_BSW\_00378, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00412, SRS\_BSW\_00413, SRS\_BSW\_00415, SRS\_BSW\_00416,SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00439, SRS\_BSW\_00440,

151 of 151 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -