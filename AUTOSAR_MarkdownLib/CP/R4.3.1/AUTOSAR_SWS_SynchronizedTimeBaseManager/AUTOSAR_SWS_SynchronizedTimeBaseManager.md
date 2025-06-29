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

**Document Identification No** 421

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

Time-Base Manager

1 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

2 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

3 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

4 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

10.1 How to read this chapter [..........................................................................118](#page-117-1) 10.2 [Containers and configuration parameters](#page-117-2) ................................................118 10.2.1 [StbM..................................................................................................118](#page-117-3) 10.2.2 [StbMGeneral.....................................................................................119](#page-118-0) 10.2.3 [StbMSynchronizedTimeBase............................................................122](#page-121-0) 10.2.4 StbMTimeCorrection [.........................................................................129](#page-128-0) 10.2.5 StbMLocalTimeClock [........................................................................131](#page-130-0) 10.2.6 StbMTimeRecording [.........................................................................133](#page-132-0) 10.2.7 [StbMNotificationCustomer.................................................................136](#page-135-0) 10.2.8 [StbMTriggeredCustomer...................................................................138](#page-137-0) 10.3 Constraints [...............................................................................................140](#page-139-0) 10.4 [Published Information...............................................................................140](#page-139-1)

11 Not applicable requirements [........................................................................141](#page-140-0)

7 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

Two main use cases are supported by the Synchronized Time-Base Manager:

An arbitrary number of RunnableEntities must be executed synchronously. Synchronous means that they shall start with a well-defined and guaranteed relative offset (e.g. relative offset "0", means the execution shall occur at the

Such a requirement can be specified by the AUTOSAR Timing Extensions [\[10\]](#page-19-2) and must be fulfilled independently of the actual deployment of the

The application (and other BSW modules) shall provide a central module that is responsible for the provision of information about the absolute time and

 Sensor data fusion: Data from various sensor systems like radar or stereo multi-purpose cameras can be temporally correlated.

 Event data recording: In some cases, e.g. crash, it is desirable to store data about the events and the internal state of different ECUs. For a temporal correlation of these events and states a common time base is

Access to synchronized calendar time for diagnostic events storage.

Typcial examples of this use case are the sensor data read out or synchronous actuator triggering by different RunnableEntities.

8 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

[Figure 1](#page-8-0) illustrates how the Synchronized Time-Base Manager interacts with other

<<Notificaiton Customer>> **SW-C**

<sup>1</sup> <sup>2</sup>

**Synchronized Time-base Manager** <<Triggered Customer>> **OS**

The Synchronized Time-Base Manager itself does not provide means like network time protocols or time agreement protocols to synchronize its (local) Time Bases to Time Bases on other nodes. It interacts with the <bus>TSyn modules of the BSW to achieve such synchronization. Those modules take as shown in [Figure 1](#page-8-0) the role of

With the information retrieved from the provider modules, the Synchronized Time-Base Manager is able to synchronize its Time Bases to Time Bases on other nodes.

BSW modules and SW-C, which take the role of a customer, consume the time information provided and managed by the Synchronized Time-Base Manager. Three

a [Time Base Provider](#page-12-0) and support above mentioned time protocols.

For a detailed description of those three types refer to chapter [2.2.8.](#page-13-0)

Time-Base Manager abstracts from the "real" Time Base provider.

4

5

<<Time Base Provider>> **<bus>TSyn**

<span id="page-8-0"></span>**Figure 1: Synchronized Time-Base Manager as broker**

types of customers may be distingushed:

a) Triggered customer b) Active customer c) Notification customer

implementation).

6

7

3

<<Active Customer>> **SW-C**

9 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Thus, the Synchronized Time-Base Manager acts as Time Base broker by offering the customers access to Synchronized Time Bases. Doing so, the Synchronized

Providing access to Synchronized Time Bases between the updates of the Time Base Providers is usually realized by using a Hardware Reference Clock; often in combination with a Software Counter which keeps track of the Hardware Reference Clock's overflows. Together Software Counter and Hardware Reference clock form a

Virtual Local Time (Most likely the Virtual Local Time is an actually realized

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

specified in chapter [8.1.3.](#page-71-0)

AUTOSAR interfaces are specified in chapter [8.2.](#page-92-0)

**BusSetGlobalTime Time Progression-/**

10 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-10-0"></span>**2 Acronyms, Abbreviations, and Definitions**

<Bus>TSyn A bus specific Time Synchronization Provider module

CanTSyn Time Synchronization Provider module for CAN

EthTSyn Time Synchronization Provider module for Ethernet

FrTSyn Time Synchronization Provider module for FlexRay

<span id="page-10-1"></span>**2.1 Acronyms and Abbreviations**

(G)TD (Global) Time Domain (G)TM (Global)Time Master

AVB Audio Video Bridging

DET Default Error Tracer ECU Electronic Control Unit

FRC Free running counter

FUP message Follow-Up message GM(C) Grand Master (Clock)

GTS Global Time Synchronization OFNS message Offset adjustment message OFS message Offset Synchronization message

StbM Synchronized Time-Base Manager SYNC message Time Synchronization message

PTP Precision Time Protocol

Timesync Time Synchronization

<span id="page-10-2"></span>TSD Time Sub-domain

TG Time Gateway

TS Time Slave

**2.2 Definitions**

<span id="page-10-3"></span>**2.2.1 Clock**

ETH Ethernet

FR FlexRay

**Description**

BMCA Best Master Clock Algorithm CAN Controller Area Network

**Abbreviation / Acronym:**

Acronyms, abbreviations, and definitions, which have a StbM local scope and therefore are not contained in the AUTOSAR glossary, appear in this local glossary.

11 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Definition:** A Clock references to a time capable hardware part of a microcontroller.

**Definition:** A Global Time Master is the global owner and origin for a certain Time

**Definition:** A Synchronized Time Base is a Time Base existing at a processing entity (actor / processor / node of a distributed system) that is synchronized with Time Bases at different processing entities. A Synchronized Time Base can be achieved by time protocols or time agreement protocols that derive the Synchronized Time Base in a defined way from one or more physical Time Bases. Examples are the

The synchronization will apply to the clock rate and optionally apply also to the clock

A Synchronized Time Base allows synchronized action of the processing units.

More than one Synchronized Time Base can exist at one processing unit, e.g. a FlexRay node will have the Synchronized Time Base retrieved from the FlexRay time agreement protocol in the network cluster but might also have a Synchronized Time Base derived from the time provided by a UTC time server (which is based on a set of atomic clocks). Both Synchronized Time Bases will probably have slightly different

 Progression of time, which denotes how time progresses, i.e. the rate (i.e. the rate is derived from a local quartz oscillator) and absolute changes of the time

value at certain point in times (e.g. effects of offset correction in FlexRay). Ownership, which denotes who is the owner of the time base. A distributed

FlexRay Time Base e.g. has multiple owners and the progression of time with respect to rate and offset corrections is a result of involving a subset of FlexRay

Reference to the physical world, i.e. whether the Time Base is a relative Time

Base counting local operation time of an ECU or representing an absolute time

A Time Base can have more than one reference, e.g. it can be a relative time which in combination with an offset value also represents an absolute time.

<span id="page-11-2"></span>rate, and there is no relationship defined between their absolute values.

**Definition:** A Time Base is a unique time entity characterized by:

<span id="page-11-1"></span>Base and on the top of the Time Base hierarchy for that Time Base.

network time protocol (NTP) and FlexRay time agreement protocol.

Synchronized Time Bases are often called "Global Time".

<span id="page-11-0"></span>**2.2.2 Global Time Master**

absolute value.

**2.2.4 Time Base**

nodes.

like UTC.

Examples of Time Bases in vehicles are:

Absolute, which is based on a GPS based time

**2.2.3 Synchronized Time Base**

12 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

 Relative, which represents the accumulated overall operating time of a vehicle, i.e. this Time Base does not start with a value of zero whenever the vehicle starts

Relative, starting at zero when the ECU begins its operation

A Pure Local Time Base is a Time Base with a local scope as it is neither

propagated to other nodes nor received from other nodes. A Pure Local Time Base will only locally be set and read. It is therefore possible to have multiple Pure Local Time Bases with the same Time Domain number in various nodes in parallel. A Pure Local Time Base behaves like a Synchronized Time Base since it progresses in time, however it is not synchronized via Timesync modules. Pure Local Time Bases

**Definition:** A Time Base Provider is the role that a <Bus>TSyn module takes for a given Time Base. Therefore a <Bus>TSyn module can contain only one Time Base provider or more than one Time Base provider. Time Base providers are either of type importer or exporter, whereas an importer acts as Time Slave and an exporter acts as Time Master. A Time Gateway consists of one Time Base importer and one or more Time Base exporters for a given Time Base. In order to limit the terminology

**Definition:** A Time Communication Port is a physical communication interface (in AUTOSAR coverable by the item: Physical Connector) at an ECU which is used to

**Definition:** A Time Communication Service is an interaction between Time Bases which is performed by Time Base providers. Time communication services are message based between a Time Master and one or more Time Slaves or between

**[Figure 3](#page-13-1) shows a network topology example and the related terminology.**

<span id="page-12-1"></span>importers are denoted as slaves and exporters are denoted as masters.

A Time Base implies the availability of a Clock.

<span id="page-12-0"></span>behaving like an Offset Time Bases are not supported.

**Special case "Pure Local Time Base":**

**2.2.5 Time Base Provider**

**2.2.6 Time Communication Port**

**2.2.7 Time Communication Service**

one Time Slave and his Time Master.

<span id="page-12-2"></span>transport time information.

operating

13 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

14 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

This kind of customer autonomously calls the Synchronized Time-Base Manager

To read time information (arrow "2" in [Figure 1\)](#page-8-0) from the Synchronized

Synchronized Time-Base Manager according to application information.

aware of the required functionality of the customer, and uses the defined interface

This kind of customer is notified by the Synchronized Time-Base Manager (arrow

Time Base status has changed (e.g. a timeout has occurred for a Time

Time Base value has reached a given value, which has been previously

To update (arrow "3" in [Figure 1\)](#page-8-0) the Time Base maintained by the

This kind of customer is triggered by the Synchronized Time-Base Manager (arrow "1" in [Figure 1\)](#page-8-0). Thus, the Synchronized Time-Base Manager itself is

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

**Definition:** The Time Hierarchy describes how a certain Time Base is distributed,

**Definition:** A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain segment of a communication network, being a source for this Time Base.

A Pure Local Time Master is an entity which is the master of a Pure Local Time Base

**Definition:** A Time Slave is an entity which is the recipient for a certain Time Base within a certain segment of a communication network, being a consumer for this

<span id="page-14-4"></span>and which does therefore not propagate this time base to any Time Slave.

If a Time Master is also the owner of the Time Base then he is the Global Time Master. A Time Gateway typically consists of one Time Slave and one or more Time Masters. When mapping time entities to real ECUs it has to be noted, that an ECU could be Time Master (or even Global Time Master) for one Time Base and Time

starting at the Global Time Master and being distributed across various Time

<span id="page-14-2"></span>bus whereas the master side could be connected to a CAN bus system).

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

15 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-15-1"></span>**Definition:** A Time Sub-domain denotes which components (e.g. nodes) are linked to a certain Time Base whereas the scope is limited to one communication bus.

**Definition:** A Timesync ECU is an ECU which is part of a Time Domain by

**Definition:** Timesync Modules (<Bus>TSyn modules) are bus specific modules to

**Definition:** Virtual Local Time is a time which is driven by a hardware reference

Synchronized Time Base has an offset to the Virtual Local Time. Furthermore there is usually also a deviation in rate caused by the limited precision of the hardware

The term Virtual Local Time describes a Time Base which does not overflow and whose time progresses monotonously without jumps. In the scope of this document, it is an abstract construct used to describe functionalities (e.g. time spans) of the

Virtual Local Times could be actually implemented to simplify the realization of StbM functionalities. A typical approach would be to use a hardware timer as real-time source and count its overflows with a software counter. Hence the counter-width can be extended virtually indefinite. Depending on the hardware timer's tick-duration, an

**Definition:** Time Correction in Time Slaves is the process of adjusting the value of

In Time Masters, Time Correction is the process of eliminating the deviation of an

Time Correction can be divided into Rate Correction, which corrects rate deviations and Offset Correction, which corrects absolute time deviations. Offset Correction can

<span id="page-15-4"></span>additional conversion of its counter value to real-time has to be performed.

the local instance of the Time Base to the value of the Global Time Base.

Offset Clock compared to its corresponding Synchronized Time Base.

furthermore be divided into Jump Correction or Rate Adaption.

clock and which in turn drives a Synchronized Time Base. The associated

receive or transmit time information on bus systems by applying bus specific mechanisms. A Timesync module can serve multiple communication buses of the

<span id="page-15-0"></span>**2.2.14 Time Sub-domain**

**2.2.15 Timesync ECU**

**2.2.16 Timesync Module**

**2.2.17 Virtual Local Time**

**2.2.18 Time Correction**

<span id="page-15-3"></span>same type.

reference clock.

StbM.

<span id="page-15-2"></span>containing one or more Time Slaves or Time Masters.

16 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Time Correction**

**Offset Correction Rate Correction**

 Rate Deviation: This means that the time progresses at different rates in the local instance of the Time Base and the global Time Base. Such deviations can occur if, for example, the local hardware reference clock is driven by a crystal whose frequency is off due to manufacturing tolerances and/or thermal

Time Offset: This means that the local instance of the Time Base and the

synchronization with the global Time Base is influenced by jitter effects,

global Time Base are not synchronized precisely. Such deviations occur when the rate of the local hardware reference clock is not accurate and because the

Time progression

**TTBGlobal**

**Jump Correction Rate Adaption**

software delays and counter granularities.

Rate Deviation

Time Offset

**Figure 5: Time Deviations Rate Correction**

**Figure 4 Time Correction Hierarchy**

effects.

**TTBLocal**

**Note**:

17 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Definition:** Rate Correction corrects the rate-deviation of a local hardware reference clock. This correction is done by a [multiplicative](http://www.dict.cc/englisch-deutsch/multiplicative.html) correction factor which is used in addition to the clock's preconfigured rate. Rate Correction determines the correction

factor in the scope of a measurement. This correction factor is however not fixed but

The working principle of Rate Correction is not to adjust the local hardware reference clock in order to let it progress with the correct rate. Instead Rate Correction only corrects the values of the local instance of the Time Base on-the-fly when they are

updated after each successful measurement.

read.

<span id="page-17-0"></span>**Figure 6: Rate Correction**

**2.2.19 Offset Correction**

**2.2.20 Jump Correction**

the value of the Global Time Base).

performed by Jump Correction or Rate Adaption.

18 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Definition:** Offset Correction corrects absolute time deviations (offsets). Depending on the magnitude of the offset and the configuration of StbM, this correction is either

Offset Correction is independent from Rate Correction. It is performed each time the

**Definition:** Jump Correction corrects absolute time offsets in a single step by adding the offset to the local instance of the Time Base (which is equivalent to taking over

<span id="page-17-1"></span>local instance of the Time Base is synchronized to its Global Time Base.

19 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Definition:** Rate Adaption corrects time offsets gradually within a predefined

**Note:** Rate Adaption and Rate Correction use a similar mechanism, they are

timespan. Hereto, Rate Adaption switches the rate of the local instance of the Time Base temporarily to a different value. This rate is chosen to completely eliminate the

Like Rate Correction, Rate Adaption does not adjust the local instance of the Time Base (including hardware reference clock). It merely corrects the clock values on-

<span id="page-18-0"></span>**Figure 7: Offset Jump Correction**

offset within the preconfigured timespan.

however completely independent from each other.

**2.2.21 Rate Adaption**

the-fly when they are read.

**Figure 8: Offset Rate Adaption**

<span id="page-19-0"></span>**3 Related documentation**

[2] Layered Software Architecture

[3] Specification of ECU Configuration

<span id="page-19-4"></span>[4] Specification of Operating System AUTOSAR\_SWS\_OS.pdf

[5] Specification of FlexRay Interface

[6] Specification of CAN Interface

AUTOSAR\_EXP\_VFB.pdf

[8] Software Component Template

<span id="page-19-2"></span>[10] Specification of TimingExtensions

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

<span id="page-19-3"></span>[14] General Specification of Basic Software Modules

<span id="page-19-5"></span>[16] Specification of Synchronized Time-Base Manager

AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline.pdf

[1] Requirements on Synchronized Time-Base Manager

AUTOSAR\_SRS\_SynchronizedTimeBaseManager.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-19-1"></span>**3.1 Input documents** 

20 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-20-0"></span>**3.2 Related standards and norms**

<span id="page-20-1"></span>**3.3 Related specification**

<span id="page-20-2"></span>[17] IEEE Standard 802.1AS™- 30 of March 2011

<http://standards.ieee.org/getieee802/download/802.1AS-2011.pdf>

BSW General), which is also valid for the Synchronized Time-Base Manager.

required specification for the Synchronized Time-Base Manager.

AUTOSAR provides a General Specification on Basic Software modules [\[14\]](#page-19-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

21 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-21-0"></span>**4 Constraints and assumptions**

The current module proposal has a number of limitations for the application of the

<span id="page-21-2"></span>Synchronized Time-Base Manager within an AUTOSAR system.

The Synchronized Time-Base Manager shall perform the functionality of

[\[4\]\)](#page-19-4). Thus, when talking in the following about synchronization of OS

<span id="page-21-4"></span>release. Legacy applications will then no longer be supported.

<span id="page-21-3"></span>ScheduleTables, always the explicit one is meant.

**4.1.2 Synchronized Time Base Identifier**

synchronizing OS ScheduleTables with a respective Synchronized Time Base.

However, the StbM considers only the case when the targeted OS ScheduleTable is **explicitly** synchronized. The **implicit** synchronization does not affect the StbM, because the synchronization mechanism bypasses the module (for more information about the difference between explicit and implicit synchronization, please refer to

The StbMSynchronizedTimeBaseIdentifier range (128 .. 65535) is currently reserved and might still be used by legacy applications (implementing Triggered Customers). The ID range will however be reassigned to new features in the next

The Synchronized Time-Base Manager does not deal with mode switches during

Postbuild configuration of the StbM is limited to enabling or disabling the functionality of a system wide Global Time Master for a Time Base (refer to **[ECUC\\_StbM\\_00036](#page-122-0)** 

 Errors, which occurred during Global Time establishment and which are not caused by the module itself (e.g. loss of FlexRay global time is a FlexRay

Example: Calling the explicit OS ScheduleTable synchronization may cause

"counterValue" and the OS internal counter is higher than the tolerance range

issue is not an issue of the Synchronized Time-Base Manager).

an exception, because the delta between the submitted parameter

Errors, which occurred during interaction with *customers*.

<span id="page-21-1"></span>**4.1 Limitations**

**4.1.1 OS ScheduleTable**

**4.1.3 Mode switches**

**4.1.4 Configuration**

**4.1.5 Out of scope**

<span id="page-21-5"></span>runtime.

<span id="page-21-6"></span>**[:](#page-122-0)** ).

22 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

of affected expiry points. Dealing with this exception is an OS issue, not an

The concept is targeted at supporting time-critical and safety-related automotive applications such as airbag systems and braking systems. This doesn't mean that the concept has all that is required by such systems though, but crucial timingrelated features that cannot be deferred to implementation are considered.

issue of the Synchronized Time-Base Manager.

<span id="page-22-0"></span>**4.2 Applicability to car domains**

<span id="page-22-1"></span>**4.3 Conflicts**

None.

23 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-23-0"></span>**5 Dependencies to other modules**

<span id="page-23-2"></span>For details refer to the chapter 5.1.6 "Code file structure" in SWS BSW General [\[14\]](#page-19-3)

For details, refer to the section 5.1.7 " Header file structure" of the SWS BSW

In addition to the files defined in section 5.1.7 "Header file structure" of the SWS

If a triggered customer is configured (refer to **[ECUC\\_StbM\\_00004 :](#page-137-1)**  StbMTriggeredCustomer), StbM.c shall include Os.h to have access to the

If time stamping via Ethernet shall be supported (refer to EthIfGlobalTimeSupport, which is referenced via StbMLocalTimeHardware **[ECUC\\_StbM\\_00053 : ,](#page-131-0)** if set to EthTSynGlobalTimeDomain), StbM.c shall

BSW General, the StbM needs to include the file Os.h, EthIf.h and Gpt.h.

include EthIf.h to have access to the interface of the EthIf module.

<span id="page-23-1"></span>**5.1 Code file structure**

**5.2 Header file structure**

schedule table interface of the OS.

General [\[14\].](#page-19-3)

**[SWS\_StbM\_00065]**⌈

⌋ (SRS\_BSW\_00384)

**[SWS\_StbM\_00246]**⌈

⌋ (SRS\_BSW\_00384)

24 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

25 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Figure 9: Header File Structure**

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00052

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

<span id="page-25-0"></span>**6 Requirements traceability**

SRS\_BSW\_00006 The source code of software

SRS\_BSW\_00007 All Basic SW Modules

SRS\_BSW\_00005 Modules of the µC

**Requirement Description Satisfied by**

Abstraction Layer (MCAL) may not have hard coded horizontal interfaces

modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler dependent.

written in C language shall conform to the MISRA C

be documented according to

all Basic SW Modules shall be documented for a defined configuration for all supported platforms.

shall be able to initialize variables and hardware in a separate initialization

AUTOSAR Basic SW module shall be readable for

Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

Software shall provide a hardware abstraction layer

interrupt service routines shall be done by the

drivers or modules

Operating System, complex

tested by a function defined in a common API in the

SRS\_BSW\_00170 The AUTOSAR SW SWS\_StbM\_00140

human beings

2012 Standard.

a common standard.

SRS\_BSW\_00009 All Basic SW Modules shall

SRS\_BSW\_00010 The memory consumption of

SRS\_BSW\_00101 The Basic Software Module

function

SRS\_BSW\_00160 Configuration files of

SRS\_BSW\_00161 The AUTOSAR Basic

SRS\_BSW\_00162 The AUTOSAR Basic

SRS\_BSW\_00164 The Implementation of

SRS\_BSW\_00168 SW components shall be

Basis-SW

26 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00057, SWS\_StbM\_00407

SWS\_StbM\_00051, SWS\_StbM\_00058,

SWS\_StbM\_00059

SWS\_StbM\_00140

SWS\_StbM\_00142

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00041, SWS\_StbM\_00196, SWS\_StbM\_00197, SWS\_StbM\_00201, SWS\_StbM\_00202, SWS\_StbM\_00206, SWS\_StbM\_00210, SWS\_StbM\_00214, SWS\_StbM\_00215, SWS\_StbM\_00219, SWS\_StbM\_00220, SWS\_StbM\_00224, SWS\_StbM\_00225, SWS\_StbM\_00229, SWS\_StbM\_00230, SWS\_StbM\_00234, SWS\_StbM\_00235, SWS\_StbM\_00264, SWS\_StbM\_00268, SWS\_StbM\_00269, SWS\_StbM\_00296, SWS\_StbM\_00298, SWS\_StbM\_00327, SWS\_StbM\_00340, SWS\_StbM\_00341, SWS\_StbM\_00348, SWS\_StbM\_00349, SWS\_StbM\_00379, SWS\_StbM\_00380, SWS\_StbM\_00386, SWS\_StbM\_00391, SWS\_StbM\_00392,

Components shall provide information about their dependency from faults, signal qualities, driver

is built inside the Basic Software Modules shall be compatible with the strategy

Software Modules shall only import the necessary

Software Modules shall use the following data types instead of native C data

Modules shall not define global data in their header files, but in the C file

Software Modules shall indicate all global data with read-only purposes by explicitly assigning the const

shall separate the interrupt frame definition from the

Software Modules shall check passed API parameters for validity

used in the system

information

demands SRS\_BSW\_00172 The scheduling strategy that

SRS\_BSW\_00301 All AUTOSAR Basic

SRS\_BSW\_00304 All AUTOSAR Basic

SRS\_BSW\_00305 Data types naming

types

SRS\_BSW\_00307 Global variables naming convention

SRS\_BSW\_00308 AUTOSAR Basic Software

keyword

SRS\_BSW\_00314 All internal driver modules

service routine

SRS\_BSW\_00309 All AUTOSAR Basic

SRS\_BSW\_00312 Shared code shall be reentrant

SRS\_BSW\_00323 All AUTOSAR Basic

convention

27 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00394, SWS\_StbM\_00402, SWS\_StbM\_00403, SWS\_StbM\_00404, SWS\_StbM\_00405, SWS\_StbM\_00406, SWS\_StbM\_00415, SWS\_StbM\_00416, SWS\_StbM\_00417, SWS\_StbM\_00418

SWS\_StbM\_00041, SWS\_StbM\_00198

SWS\_StbM\_00107, SWS\_StbM\_00273,

SWS\_StbM\_00041, SWS\_StbM\_00094,

SWS\_StbM\_00058, SWS\_StbM\_00059

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00285

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00198

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00052

SWS\_StbM\_00273, SWS\_StbM\_00285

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

SRS\_BSW\_00344 BSW Modules shall support

SRS\_BSW\_00353 All integer type definitions of

header

SRS\_BSW\_00360 AUTOSAR Basic Software

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00347 A Naming seperation of

informations

SRS\_BSW\_00337 Classification of

able to shutdown

development errors

relevant error status

contains all needed

an AUTOSAR ECU out of modules provided as source code and modules provided as object code, even mixed

link-time configuration

different instances of BSW drivers shall be in place

target and compiler specific scope shall be placed and organized in a single type

functions implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions

service routines and

Software Modules shall avoid the duplication of code

shall be specified if it is called from interrupt context

shall provide an XML file that contains the meta data

functions that are running in interrupt context shall be

28 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00057

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00041

SWS\_StbM\_00065, SWS\_StbM\_00246

SWS\_StbM\_00041, SWS\_StbM\_00094, SWS\_StbM\_00196, SWS\_StbM\_00197, SWS\_StbM\_00198, SWS\_StbM\_00201, SWS\_StbM\_00202, SWS\_StbM\_00206, SWS\_StbM\_00210, SWS\_StbM\_00214, SWS\_StbM\_00215, SWS\_StbM\_00219, SWS\_StbM\_00220, SWS\_StbM\_00224, SWS\_StbM\_00225, SWS\_StbM\_00229, SWS\_StbM\_00230, SWS\_StbM\_00234, SWS\_StbM\_00235, SWS\_StbM\_00264, SWS\_StbM\_00268, SWS\_StbM\_00269, SWS\_StbM\_00296, SWS\_StbM\_00298, SWS\_StbM\_00327, SWS\_StbM\_00340, SWS\_StbM\_00341, SWS\_StbM\_00348, SWS\_StbM\_00349, SWS\_StbM\_00379, SWS\_StbM\_00380, SWS\_StbM\_00386, SWS\_StbM\_00391, SWS\_StbM\_00392, SWS\_StbM\_00394, SWS\_StbM\_00402, SWS\_StbM\_00403, SWS\_StbM\_00404, SWS\_StbM\_00405, SWS\_StbM\_00406, SWS\_StbM\_00415, SWS\_StbM\_00416, SWS\_StbM\_00417, SWS\_StbM\_00418

are allowed to have

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and

pointers as API parameter is forbidden for all AUTOSAR Basic Software Modules

function of each AUTOSAR Basic Software Module shall be named according the defined convention

shall report wake-up

specifications shall specify at least in the description which other modules they

configuration for detecting

parameters

keyword header

SRS\_BSW\_00361 All mappings of not

SRS\_BSW\_00371 The passing of function

SRS\_BSW\_00373 The main processing

SRS\_BSW\_00375 Basic Software Modules

reasons

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type

SRS\_BSW\_00384 The Basic Software Module

require

SRS\_BSW\_00386 The BSW shall specify the

an error

SRS\_BSW\_00398 The link-time configuration

is achieved on object code basis in the stage after compiling and before linking

notifications

SRS\_BSW\_00385 List possible error

29 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00140

SWS\_StbM\_00100, SWS\_StbM\_00121

SWS\_StbM\_00052, SWS\_StbM\_00249

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00066

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SRS\_BSW\_00399 Parameter-sets shall be

SRS\_BSW\_00400 Parameter shall be selected

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00405 BSW Modules shall support

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00412 References to c-

located in a separate segment and shall be loaded after the code

from multiple sets of parameters after code has been loaded and started

post-build configuration

multiple configuration sets

provide a function to read out the version information of a dedicated module

configuration parameters shall be placed into a

of the instances of BSW modules shall be done

pointer to a configuration structure as single

provided exclusively for one module shall be separated into a dedicated header file

the SW-C shall report error events only after the DEM is

status information is done

data consistency of data which is shared between

SRS\_BSW\_00427 ISR functions shall be SWS\_StbM\_00140

be initialized shall be

implementation

separate h-file

SRS\_BSW\_00413 An index-based accessing

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00415 Interfaces which are

parameter

SRS\_BSW\_00416 The sequence of modules to

SRS\_BSW\_00417 Software which is not part of

SRS\_BSW\_00422 Pre-de-bouncing of error

SRS\_BSW\_00426 BSW Modules shall ensure

configurable

fully operational.

within the DEM

BSW modules

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

30 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00303

SWS\_StbM\_00273, SWS\_StbM\_00285

SWS\_StbM\_00020, SWS\_StbM\_00022, SWS\_StbM\_00093, SWS\_StbM\_00277, SWS\_StbM\_00278, SWS\_StbM\_00279, SWS\_StbM\_00282, SWS\_StbM\_00285,

SWS\_StbM\_00020, SWS\_StbM\_00022, SWS\_StbM\_00077, SWS\_StbM\_00084, SWS\_StbM\_00092, SWS\_StbM\_00093, SWS\_StbM\_00107, SWS\_StbM\_00142, SWS\_StbM\_00302, SWS\_StbM\_00303

SWS\_StbM\_00142, SWS\_StbM\_00173, SWS\_StbM\_00195, SWS\_StbM\_00200, SWS\_StbM\_00240, SWS\_StbM\_00244, SWS\_StbM\_00247, SWS\_StbM\_00248, SWS\_StbM\_00261, SWS\_StbM\_00262,

defined and documented in the BSW module description

separate main processing functions for read/receive and write/transmit data path

are only allowed to be called from task bodies provided by the BSW Scheduler

provide the possibility to define RAM segments which are not to be initialized

defined in a structure

invocation by the BSW module shall follow the signature provided by RTE to invoke servers via

handle interrupts

Rte\_Call API

harmonized

SRS\_StbM\_20001 The StbM configuration shall

Application software components shall be invoked by the Basis SW

allow the interaction with different types of customers

registered customers

customers to have access to the Synchronized Time

during startup

SRS\_BSW\_00438 Configuration data shall be

SRS\_BSW\_00439 Enable BSW modules to

SRS\_BSW\_00440 The callback function

SRS\_BSW\_00453 BSW Modules shall be

SRS\_BSW\_00457 - Callback functions of

SRS\_StbM\_20002 The StbM shall trigger

SRS\_StbM\_20003 The StbM shall allow

Base

SRS\_BSW\_00429 Access to OS is restricted SWS\_StbM\_00020, SWS\_StbM\_00092

its main processing function(s) has to be executed in a specific order

template SRS\_BSW\_00428 A BSW module shall state if

or sequence

SRS\_BSW\_00432 Modules should have

SRS\_BSW\_00433 Main processing functions

SRS\_BSW\_00437 Memory mapping shall

31 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00263, SWS\_StbM\_00267

SWS\_StbM\_00031, SWS\_StbM\_00183, SWS\_StbM\_00187, SWS\_StbM\_00199, SWS\_StbM\_00419, SWS\_StbM\_00420

SWS\_StbM\_00142, SWS\_StbM\_00240, SWS\_StbM\_00244, SWS\_StbM\_00247, SWS\_StbM\_00248, SWS\_StbM\_00275, SWS\_StbM\_00276, SWS\_StbM\_00286, SWS\_StbM\_00287, SWS\_StbM\_00288,

SWS\_StbM\_00241, SWS\_StbM\_00242

SWS\_StbM\_00173, SWS\_StbM\_00174, SWS\_StbM\_00175, SWS\_StbM\_00195, SWS\_StbM\_00205, SWS\_StbM\_00209

SWS\_StbM\_00179, SWS\_StbM\_00233,

SWS\_StbM\_00174, SWS\_StbM\_00175, SWS\_StbM\_00178, SWS\_StbM\_00180, SWS\_StbM\_00205, SWS\_StbM\_00209,

SWS\_StbM\_00174, SWS\_StbM\_00175

SWS\_StbM\_00195, SWS\_StbM\_00213, SWS\_StbM\_00223, SWS\_StbM\_00233, SWS\_StbM\_00244, SWS\_StbM\_00408, SWS\_StbM\_91001, SWS\_StbM\_91002

SWS\_StbM\_00178, SWS\_StbM\_00180, SWS\_StbM\_00342, SWS\_StbM\_00413

SWS\_StbM\_00179, SWS\_StbM\_00181, SWS\_StbM\_00182, SWS\_StbM\_00183, SWS\_StbM\_00184, SWS\_StbM\_00185, SWS\_StbM\_00187, SWS\_StbM\_00194, SWS\_StbM\_00239, SWS\_StbM\_00305, SWS\_StbM\_00393, SWS\_StbM\_00399, SWS\_StbM\_00419, SWS\_StbM\_00420,

SWS\_StbM\_00290

SWS\_StbM\_00393

SWS\_StbM\_00413

SWS\_StbM\_00170

SWS\_StbM\_00171

SWS\_StbM\_00172

SRS\_StbM\_20007 The StbM shall provide fault

SRS\_StbM\_20010 The StbM shall provide a

SRS\_StbM\_20012 The StbM shall provide a

interface

SRS\_StbM\_20013 The StbM shall provide time

modules

SRS\_StbM\_20014 The StbM shall synchronize

SRS\_StbM\_20016 The StbM shall continuously

SRS\_StbM\_20018 The StbM shall initialize the

Slave

SRS\_StbM\_20020 The StbM shall support

SRS\_StbM\_20021 The StbM shall use a time

SRS\_StbM\_20023 The StbM configuration shall

Base

SRS\_StbM\_20025 The StbM shall maintain the

Time Base

SRS\_StbM\_20024 The StbM shall always

ns

SRS\_StbM\_20019 The StbM shall initialize the

Master value

reference clock

applications

detection mechanisms

system service interface to

bus independent customer

information for Timesync

on Time Slave side its Time Base on reception of a Time

maintain its Time Bases based on a Time Base

Local Time Base with 0 at startup if configured as Time

Global Time Base with a configurable startup value if configured as Time Master

storage of the Time Base value at shutdown if configured as Time Master

format with a resolution of 1

allow the StbM to support different roles for a Time

maintain the Time Base

synchronization status of a

32 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00425

SWS\_StbM\_00213, SWS\_StbM\_00240, SWS\_StbM\_00244, SWS\_StbM\_00342,

SWS\_StbM\_00191, SWS\_StbM\_00193,

SWS\_StbM\_00177, SWS\_StbM\_00190, SWS\_StbM\_00191, SWS\_StbM\_00192, SWS\_StbM\_00193, SWS\_StbM\_00223, SWS\_StbM\_00240, SWS\_StbM\_00244,

SWS\_StbM\_00173, SWS\_StbM\_00192, SWS\_StbM\_00195, SWS\_StbM\_00200, SWS\_StbM\_00243, SWS\_StbM\_00247,

SWS\_StbM\_00190, SWS\_StbM\_00218, SWS\_StbM\_00240, SWS\_StbM\_00243, SWS\_StbM\_00244, SWS\_StbM\_00381,

SWS\_StbM\_00277, SWS\_StbM\_00279, SWS\_StbM\_00280, SWS\_StbM\_00284, SWS\_StbM\_00285, SWS\_StbM\_00286, SWS\_StbM\_00287, SWS\_StbM\_00288, SWS\_StbM\_00290, SWS\_StbM\_00299,

SWS\_StbM\_00247, SWS\_StbM\_00257, SWS\_StbM\_00270, SWS\_StbM\_00271, SWS\_StbM\_00272, SWS\_StbM\_00273, SWS\_StbM\_00274, SWS\_StbM\_00275, SWS\_StbM\_00276, SWS\_StbM\_00288, SWS\_StbM\_00300, SWS\_StbM\_00301, SWS\_StbM\_00335, SWS\_StbM\_00336, SWS\_StbM\_00337, SWS\_StbM\_00409, SWS\_StbM\_00421, SWS\_StbM\_91004

SWS\_StbM\_00233, SWS\_StbM\_00247, SWS\_StbM\_00306, SWS\_StbM\_00307, SWS\_StbM\_00308, SWS\_StbM\_00309, SWS\_StbM\_00310, SWS\_StbM\_00311, SWS\_StbM\_00312, SWS\_StbM\_00313, SWS\_StbM\_00314, SWS\_StbM\_00315, SWS\_StbM\_00316, SWS\_StbM\_00317, SWS\_StbM\_00318, SWS\_StbM\_00319, SWS\_StbM\_00320, SWS\_StbM\_00322, SWS\_StbM\_00323, SWS\_StbM\_00325, SWS\_StbM\_00326, SWS\_StbM\_00328, SWS\_StbM\_00329, SWS\_StbM\_00331, SWS\_StbM\_00332, SWS\_StbM\_00333, SWS\_StbM\_00334, SWS\_StbM\_00339, SWS\_StbM\_00382, SWS\_StbM\_00383, SWS\_StbM\_00384, SWS\_StbM\_00387,

SWS\_StbM\_00240, SWS\_StbM\_00344, SWS\_StbM\_00346, SWS\_StbM\_00347, SWS\_StbM\_00350, SWS\_StbM\_00351,

SWS\_StbM\_00385

SWS\_StbM\_00228

SWS\_StbM\_00304

SWS\_StbM\_00248

SWS\_StbM\_00398

SWS\_StbM\_00345

SRS\_StbM\_20026 The StbM shall allow

SRS\_StbM\_20027 The StbM shall allow

SRS\_StbM\_20028 The StbM shall allow

Base

protocol

SRS\_StbM\_20029 The StbM shall allow

SRS\_StbM\_20030 The StbM shall allow

SRS\_StbM\_20054 The StbM shall notify

SRS\_StbM\_20056 The StbM shall notify

SRS\_StbM\_20057 The StbM shall provide

SRS\_StbM\_20064 The StbM shall allow

application

events

customer on master side to

Timesync modules to read the offset value of an Offset

customers and Timesync modules to set the offset value of an Offset Time

customers to read User Data propagated via the Time Synchronization

customers to set User Data propagated via the Time Synchronization protocol

customers about status

customers about a set time

measurement data to the

customers on master side to trigger time transmission by

set the global time

Time Base

33 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00388

SWS\_StbM\_00352, SWS\_StbM\_00353, SWS\_StbM\_00354, SWS\_StbM\_00355, SWS\_StbM\_00356, SWS\_StbM\_00359, SWS\_StbM\_00360, SWS\_StbM\_00361, SWS\_StbM\_00362, SWS\_StbM\_00363, SWS\_StbM\_00364, SWS\_StbM\_00365, SWS\_StbM\_00366, SWS\_StbM\_00367, SWS\_StbM\_00368, SWS\_StbM\_00369, SWS\_StbM\_00370, SWS\_StbM\_00371, SWS\_StbM\_00372, SWS\_StbM\_00373, SWS\_StbM\_00374, SWS\_StbM\_00375, SWS\_StbM\_00376, SWS\_StbM\_00377, SWS\_StbM\_00378, SWS\_StbM\_00390, SWS\_StbM\_00395, SWS\_StbM\_00396, SWS\_StbM\_00397, SWS\_StbM\_00400, SWS\_StbM\_00411, SWS\_StbM\_00412, SWS\_StbM\_00422, SWS\_StbM\_00423,

SWS\_StbM\_00354, SWS\_StbM\_00356

SWS\_StbM\_00424

the Time Providers SWS\_StbM\_00414

SRS\_StbM\_20065 The StbM shall support rate correction

SRS\_StbM\_20067 The StbM shall support

smooth offset correction

34 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

This chapter describes the actions, which shall be performed during StbM\_Init(). StbM\_Init() shall establish the initial state of the module to prepare the module

<span id="page-34-3"></span>Required basic software modules for the Synchronized Time-Base Manager must be available (running) before the Synchronized Time-Base Manager accesses them.

StbMSynchronizedTimeBase, **[ECUC\\_StbM\\_00003 :](#page-121-1)** ) shall be initialized with

zero and its synchronization status timeBaseStatus shall be set to 0x00.

For each Time Base the StbM shall initialize the corresponding event status

For each Time Base the StbM shall initialize the corresponding update counter

For each Time Base configured to be stored non-volatile (StbMStoreTimebaseNonVolatile == STORAGE\_AT\_SHUTDOWN), the Time Base value shall be loaded from NvM. In case the restore is not successful, the Time

**Note:** The further details on the NvM handling is intentionally left open. The implementer could choose e.g. between the ReadAll/WriteAll functionality from NvM; or explicit NvM-Block configuration and synchronization; also block restore via

<span id="page-34-2"></span>for the actual functionality of providing Global Time Bases to the *customers*.

On invocation of StbM\_Init() each configured Time Base (refer to

<span id="page-34-0"></span>**7 Functional specification**

<span id="page-34-1"></span>**7.1 Startup behavior**

**7.1.1 Preconditions** 

**7.1.2 Initialization**

**[SWS\_StbM\_00170]**⌈

⌋ (SRS\_StbM\_20018)

**[SWS\_StbM\_00345]**⌈

⌋ (SRS\_StbM\_20054)

**[SWS\_StbM\_00344]**⌈

⌋ (SRS\_StbM\_20064)

**[SWS\_StbM\_00171]**⌈

Base shall start with zero. ⌋ (SRS\_StbM\_20019)

callback or via constant.

**[SWS\_StbM\_00306]**⌈

NotificationEvents with 0.

timeBaseUpdateCounter with 0.

35 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-120-0)** ) is set to TRUE, the StbM

shall initialize all Block Elements of the measurement recording table with zero.

For each Time Base configured to be stored non-volatile (StbMStoreTimebaseNonVolatile == STORAGE\_AT\_SHUTDOWN), the value

A Global Time network contains of a Time Master and at least one Time Slave. The Time Master is distributing via Time Synchronization messages the Global Time Base to the connected Time Slaves for each Time Domain. For CAN and Ethernet, the Time Slave corrects the received Global Time Base by considering the Time Stamp at the transmitter side and the own generated receiver Time Stamp. For FlexRay, the Time Synchronization mechanism is based on the local time of the

The Local Time Base (derived from a reference clock) will be updated with the latest received valid Global Time Base and runs autonomously until the next Global Time

<span id="page-35-0"></span>⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00172]**⌈

<span id="page-35-1"></span>⌋ (SRS\_StbM\_20020)

<span id="page-35-2"></span>**7.3.1 Introduction**

FlexRay bus.

Base is received.

**7.3 Normal operation**

**7.2 Shutdown behavior**

shall be stored to NvM latest at shutdown.

36 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

TimesyncMsg

init

update

update

37 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The Time Domains 16 to 31 are Offset Time Bases. An Offset Time Base is linked to

Time Stamp

**Time Master**

Time Base Reference Clock

Time Stamp

Local Time Base Raw

**Figure 10: Global Time Base Distribution**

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

AUTOSAR CP Release 4.3.1

**Time Slave**

Time Base Reference Clock

Local Time Base per Time Domain

read access

Global Time Synchronized / Offset

38 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

A Global Time Master is the system wide origin for a given Time Base. Its Time Base

**Figure 11: Offset Time Base to Synchronized Time Base relationship**

For details of the Pure Local Time Bases refer to [7.3.4.](#page-41-0)

In each role specific functionality is supported or not supported.

values are distributed via the network to the Time Slaves.

For an Offset Time Base with Time Domain number 17 the OFFSET Timesync messages on CAN and FR always contain 17-16 = 1 in the Time Domain field

number 18 (2 in the Time Domain field), is also based on the underlying

(Note that the OFS Sub-TLVs within the AUTOSAR TLV on Ethernet always contain 17 in the Time Domain field). However the underlying Synchronized Time Base could have Time Domain number 0, i.e., SYNC and FUP Timesync messages contain 0 in the Time Domain field. Another Offset Time Base with Time Domain

Synchronized Time Base 0. An Offset Time Base might have leaps in time, e.g. after

Depending on its configuration the StbM may take one of the following three roles for

**Example**:

GPS time becomes available.

**7.3.1.1.2 Pure Local Time Bases**

**7.3.1.2 Roles of the StbM**

Global Time Master

**7.3.1.2.1 Global Time Master**

**[SWS\_StbM\_00408]**⌈

a Time Base:

 Time Slave Time Gateway

StbM\_GetMasterConfig() shall return the value of the configuration parameter StbMIsSystemWideGlobalTimeMaster (**[ECUC\\_StbM\\_00036 :](#page-122-0)** ) for the Time Base timeBaseId. This is to check, if the StbM is configured as system wide Global

In the role of a Time Slave the StbM updates its internally maintained local Time Base based on Global Time Base values, which are provided by the corresponding

A Time Gateway in the StbM is a Time Base which is referenced by one Time Slave and one or more Time Masters. The Time Slave, which references a StbM Time Gateway receives Timesync messages on the corresponding bus and passes the received Time Base values to the StbM (refer to [7.3.1](#page-35-2) "Introduction" for the basic mechanisms). Every Time Master referencing the Time Gateway retrieves the Gateway Time Base values from the StbM and transmits those on the bus.

Depending on configuration the reception on slave side can or can not automatically

So, Timesync messages are not routed directly through an AUTOSAR Time

After initialization the StbM shall maintain the Local Time of each Time Base

(GLOBAL\_TIME\_BASE bit is not yet set), the StbM shall maintain the Local Time of each Time Base (i.e., progress the time) starting at the value restored from NvM or

**[ECUC\\_StbM\\_00053 : ,](#page-131-0)** if set to EthTSynGlobalTimeDomain) is set to TRUE for a

at value 0 (depending on setting of StbMStoreTimebaseNonVolatile).

If EthIfGlobalTimeSupport (referenced via StbMLocalTimeHardware

Synchronized Time Base, the StbM shall retrieve the Local Time from the

corresponding Ethernet Controller via EthIf\_GetCurrentTime().

<span id="page-38-0"></span>Gateway. This is because routing delays need to be compensated.

autonomously via a hardware reference clock (referenced by

**Note:** While no Global Time Base value has yet been set/received

Time Master for a specific Time Base.

trigger the transmission on the master side.

**7.3.2 Synchronized Time Bases**

⌋ (SRS\_StbM\_20016, SRS\_StbM\_20024)

⌋ (SRS\_StbM\_20016, SRS\_StbM\_20024)

**[SWS\_StbM\_00180]**⌈

**[SWS\_StbM\_00178]**⌈

<span id="page-38-1"></span>**[SWS\_StbM\_00173]**⌈

StbMLocalTimeClock).

⌋ (SRS\_StbM\_20023)

**7.3.1.2.2 Time Slave**

Timesync module.

**7.3.1.2.3 Time Gateway**

39 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For Time Domains 0 to 15 StbM\_GetCurrentTime() and

⌋ (SRS\_StbM\_20003, SRS\_StbM\_20013, SRS\_StbM\_20029)

StbM\_GetCurrentTimeExtended(), StbM shall use the factor

hardware reference clock to the actual time of the Virtual Local Time.

necessarily have to match the resolution of the Virtual Local Time.

Local Time of the associated Time Base (refer **[\[SWS\\_StbM\\_00173\]](#page-38-1)**).

StbM\_GetCurrentTimeDiff() shall return the time difference of the

⌋ (SRS\_StbM\_20013,SRS\_StbM\_20016, SRS\_StbM\_20021)

⌋ (SRS\_StbM\_20016, SRS\_StbM\_20021, SRS\_StbM\_20013)

On a valid invocation of StbM\_SetGlobalTime() or

⌋ (SRS\_StbM\_20026, SRS\_StbM\_20024)

(refer to StbMLocalTimeHardware).

In the scope of StbM\_GetCurrentTime() and

requested Time Base.

**[SWS\_StbM\_00352]**⌈

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00174]**⌈

**[SWS\_StbM\_00175]**⌈

**7.3.2.1 Global Time Master**

corresponding Time Base.

**[SWS\_StbM\_00342]**⌈

**7.3.2.2 Time Slave**

**[SWS\_StbM\_00179]**⌈

raw format.

StbM\_GetCurrentTimeExtended() shall return for the requested Time Domain the time of the Time Base, the related Status and the User Data. The current time of the Time Base shall be derived from the related Virtual Local Time, which is derived from either the referenced OS counter, a GPT or a referenced Ethernet controller

**Note:** Calling StbM\_GetCurrentTime() shall not worsen the precision of the

(StbMClockPrescaler /StbMClockFrequency) to convert the time of its local

**Note:** Rationale is that a tick duration of the hardware reference clock does not

StbM\_GetCurrentTimeRaw() shall return the nanoseconds part of the Virtual

nanoseconds part of the Virtual Local Time of the associated Time Base (refer to **[\[SWS\\_StbM\\_00173\]](#page-38-1)**) minus the time given by the paramerter givenTimeStamp in

StbM\_UpdateGlobalTime() the StbM shall update the Local Time of the

40 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For Time Domains 0 to 15 each invocation of StbM\_BusSetGlobalTime() shall update the corresponding Synchronized Time Base and set the User Data and the

StbM\_SetOffset() and StbM\_GetOffset() shall only accept Offset Time

StbM\_GetCurrentTimeExtended() shall return for the requested Time Domain an absolute time value calculated by adding the given offset to the current Time

Configuration Constraint: The parameter StbMOffsetTimeBase shall only be valid

Each invocation of StbM\_SetOffset() shall update the Offset Time and the User

Each invocation of StbM\_GetOffset() shall return the Offset Time and the User

On invocation of StbM\_SetGlobalTime() or StbM\_UpdateGlobalTime() for Time Domains 16 to 31 the StbM shall check the GLOBAL\_TIME\_BASE bit within timeBaseStatus of the underlying Synchronized Time Base and shall return

 shall calculate the Offset Time by obtaining the actual Time Base value of the underlying Synchronized Time Base and subtract that from the Absolute Time

For Time Domains 16 to 31 the StbM\_GetCurrentTime() and

Base of the referenced Time Domain via StbMOffsetTimeBase

for StbMSynchronizedTimeBaseIdentifier 16 to 31.

Time Base Status accordingly.

**7.3.3 Offset Time Bases**

Bases with a timeBaseId 16 to 31.

**[SWS\_StbM\_00191]**⌈

**[SWS\_StbM\_00177]**⌈

(**[ECUC\\_StbM\\_00030 :](#page-125-0)** ). ⌋ (SRS\_StbM\_20028)

**[SWS\_StbM\_00193]**⌈

**[SWS\_StbM\_00190]**⌈

**[SWS\_StbM\_00192]**⌈

**[SWS\_StbM\_00304]**⌈

E\_NOT\_OK if is not set.

**7.3.3.1 Global Time Master**

<span id="page-40-0"></span>⌋ (SRS\_StbM\_20014, SRS\_StbM\_20025)

⌋ (SRS\_StbM\_20027, SRS\_StbM\_20028)

⌋ (SRS\_StbM\_20027, SRS\_StbM\_20028)

Data of the corresponding Time Base. ⌋ (SRS\_StbM\_20028, SRS\_StbM\_20030)

Data of the corresponding Offset Time Base. ⌋ (SRS\_StbM\_20028, SRS\_StbM\_20029)

If the GLOBAL\_TIME\_BASE bit is set, the StbM:

41 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

value which is passed by StbM\_SetGlobalTime() or

 shall update the corresponding Offset Time Base with the calculated Offset Time value and the User Data that was passed by StbM\_SetGlobalTime() or

For Time Domains 16 to 31 each invocation of StbM\_BusSetGlobalTime() shall update the corresponding Offset Time Base and set the User Data and the Time

A Pure Local Time Base will only locally be set and read. A Pure Local Time Base behaves like a Synchronized Time Base since it progresses in time, however it is not synchronized via Timesync modules. So, only a subset of APIs is supported by Pure Local Time Base. Pure Local Time Bases behaving like an Offset Time Bases are

After initialization the StbM shall maintain the Time of each Pure Local Time Base

**Note:** While no Time Base value has yet been set (GLOBAL\_TIME\_BASE bit is not yet set), the StbM shall maintain the time value of each Pure Local Time Base (i.e.,

StbM\_GetCurrentTimeExtended() shall return the User Data as set by

autonomously via a hardware reference clock (referenced by

For Pure Local Time Bases StbM\_GetCurrentTime() and

StbM\_SetGlobalTime(), StbM\_UpdateGlobalTime() or StbM\_SetUserData() by the local Pure Local Time Master.

StbM\_UpdateGlobalTime()

StbM\_UpdateGlobalTime().

⌋ (SRS\_StbM\_20014, SRS\_StbM\_20025)

⌋ (SRS\_StbM\_20016, SRS\_StbM\_20024)

progress the time) starting at the value 0.

be set to 0, except for bit GLOBAL\_TIME\_BASE.

⌋ (SRS\_StbM\_20028)

**7.3.3.2 Time Slave**

**[SWS\_StbM\_00393]**⌈

Base Status accordingly.

not supported.

**[SWS\_StbM\_00413]**⌈

**[SWS\_StbM\_00398]**⌈

⌋ (SRS\_StbM\_20030)

**[SWS\_StbM\_00399]**⌈

StbMLocalTimeClock).

<span id="page-41-0"></span>**7.3.4 Pure Local Time Bases**

42 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For Pure Local Time Bases all bits of the Time Base status timeBaseStatus shall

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

GLOBAL\_TIME\_BASE shall be set to 1, by a valid invocation of

For Offset Time Bases StbM\_GetCurrentTime() and

**Position**

(LSB)

StbMOffsetTimeBase (**[ECUC\\_StbM\\_00030 :](#page-125-0)** ):

StbM\_Init().

⌋ (SRS\_StbM\_20025)

**[SWS\_StbM\_00261]**⌈

<span id="page-42-0"></span>**7.3.5 Synchronization State**

**Bit Name Bit** 

TIMEOUT Bit 0

TIMELEAP\_FUTURE

TIMELEAP\_PAST

⌋ (SRS\_StbM\_20003)

StbM\_SetGlobalTime() or StbM\_UpdateGlobalTime() and only set to 0 by

StbM\_GetCurrentTimeExtended() shall derive the status timeBaseStatus to be returned with the actual time value as follows from the status of the actual Offset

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

Time Base and the Synchronized Time Base (referenced via parameter

43 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For Synchronized Time Bases StbM\_GetTimeBaseStatus() shall return the status of the corresponding Synchronized Time Base via

the status of the related Synchronized Time Base (referenced by

On a valid invocation of StbM\_SetGlobalTime(), StbM\_UpdateGlobalTime(),

Usually a Time Slave starts its local Time Base from 0. So, after initialization the 1st

TIMELEAP\_FUTURE / TIMELEAP\_PAST bit would be always set. To avoid this, threshold monitoring will start only after a first valid Time Base value has been

For each Time Domain where a Time Slave or a Time Gateway Slave Port belongs to, an invocation of StbM\_BusSetGlobalTime() shall check, if the time difference

between the updated and the current Time Base value exceeds the configured threshold of StbMTimeLeapFutureThreshold (**[ECUC\\_StbM\\_00041 :](#page-125-2)** ), i.e. TG - TLSync > StbMTimeLeapFutureThreshold, if at least one Time Base value has

StbMTimeLeapPastThreshold would most likely always fail and the

or StbM\_SetOffset() the StbM shall set the GLOBAL\_TIME\_BASE bit within timeBaseStatus of the corresponding Time Base and shall clear all other bits.

For Offset Time Bases StbM\_GetTimeBaseStatus() shall return the status of the corresponding Offset Time Base via

[ECUC\\_StbM\\_00030 : \)](#page-125-1) via syncTimeBaseStatus.

**[SWS\_StbM\_00262]**⌈

⌋ (SRS\_StbM\_20003)

**[SWS\_StbM\_00181]**⌈

⌋ (SRS\_StbM\_20025)

**7.3.5.2 Time Slaves**

**[SWS\_StbM\_00182]**⌈

been successfully received before.

the Global Time is applied

within timeBaseStatus of the Time Base.

- TG = Received value of the Global Time

received.

With:

**7.3.5.1 Global Time Master**

syncTimeBaseStatus and 0 via offsetTimeBaseStatus

offsetTimeBaseStatus and

check against StbMTimeLeapFutureThreshold /

44 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

In case the threshold is exceeded the StbM shall set the TIMELEAP\_FUTURE bit

- TLSync = Value of the local instance of the Time Base before the new value of

If the next StbMClearTimeleapCount updates are within the threshold of

within timeBaseStatus of the Time Base.

A threshold of 0 shall deactivate this check.

⌋ (SRS\_StbM\_20025)

**[SWS\_StbM\_00305]**⌈

With:

successfully received before.

the Global Time is applied

timeBaseStatus of the Time Base.

within timeBaseStatus of the Time Base.

A threshold of 0 shall deactivate this check.

⌋ (SRS\_StbM\_20025)

restart.

situations.

happened.

**[SWS\_StbM\_00425]**⌈

- TG = Received value of the Global Time

StbMTimeLeapFutureThreshold the StbM shall clear the TIMELEAP\_FUTURE bit

For each Time Domain where a Time Slave or a Time Gateway Slave Port belongs to, an invocation of StbM\_BusSetGlobalTime() shall check, if the time difference

- TLSync = Value of the local instance of the Time Base before the new value of

In case the threshold is exceeded the StbM shall set the TIMELEAP\_PAST bit within

If the next StbMClearTimeleapCount updates are within the threshold of StbMTimeLeapPastThreshold the StbM shall clear the TIMELEAP\_PAST bit

**Note**: After a longer timeout a time leap is likely to be detected (either

StbMTimeLeapFutureThreshold or StbMTimeLeapPastThreshold is

Additional measures could be taken on application level to cope with those

is active (i.e., while the TIMEOUT bit is set) and also beyond, if StbMClearTimeleapCount updates within the threshold of

For Time Slaves and Time Gateways of Synchronized Time Bases

exceeded), although the time drift was within the acceptable range. A time leap could also occur if a Time Slaves continues operating while a Time Master performs a

**Note**: If set, a TIMELEAP\_FUTURE/TIMELEAP\_PAST bit remains set while a timeout

StbMTimeLeapFutureThreshold/StbMTimeLeapPastThreshold have not yet

between the current and the updated Time Base value exceeds the configured threshold of StbMTimeLeapPastThreshold (**[ECUC\\_StbM\\_00042 :](#page-125-3)** ), i.e. TLSync - TG > StbMTimeLeapPastThreshold, if at least one Time Base value has been

45 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

StbM\_GetTimeLeap() shall return the time difference between the newly received and the current Time Base value, i.e. TG - TL, which is calculated upon each, except

the very first, valid invocation of StbM\_BusSetGlobalTime() for the

received Time Base value is applied) - TG = Newly received Time Base value

- TL = Current value of the local instance of the Time Base (before newly

For Time Slaves and Time Gateways of Offset Time Bases StbM\_GetTimeLeap() shall return the time difference between the newly received and the current Time Base offset value, i.e. TOG - TOL, which is calculated upon each, except the very first, valid invocation of StbM\_BusSetGlobalTime() for the corresponding Time

- TOL = Current offset value of the local instance of the Time Base (before

parameter of StbM\_GetTimeLeap() the returned time difference shall be limited to

StbM\_GetTimeLeap() shall return E\_NOT\_OK until the second valid invocation of

For each Time Domain where a Time Slave belongs to, the StbM shall observe a timeout. The timeout StbMSyncLossTimeout (**[ECUC\\_StbM\\_00028 :](#page-124-0)** ) shall be

If the timeout occurs, the StbM shall set the TIMEOUT bit within timeBaseStatus

An invocation of StbM\_BusSetGlobalTime() shall clear the TIMEOUT bit.

shall be measured based on the Virtual Local Time from last invocation of

If the calculated time difference exceeds the value range of the timeJump

either the maximum negative or the maximum positive value of the type of

newly received Time Base offset value is applied)

StbM\_BusSetGlobalTime() for the corresponding Time Base.

measured based on the Virtual Local Time from last invocation of

- TOG = Newly received Time Base offset value

timeJump (refer to [StbM\\_TimeDiffType\)](#page-106-0).

⌋ (SRS\_StbM\_20025)

**[SWS\_StbM\_00183]**⌈

of the Time Base.

**[SWS\_StbM\_00187]**⌈

of the Time Base.

StbM\_BusSetGlobalTime().

StbM\_BusSetGlobalTime().

⌋ (SRS\_StbM\_20007, SRS\_StbM\_20025)

corresponding Time Base.

With

Base.

With

46 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the timeout occurs, the StbM shall set the TIMEOUT bit within timeBaseStatus

For each Time Domain where a Time Gateway Slave Port belongs to, the StbM shall observe a timeout. The timeout StbMSyncLossTimeout (**[ECUC\\_StbM\\_00028 :](#page-124-0)** )

An invocation of StbM\_BusSetGlobalTime() shall clear the TIMEOUT bit.

If the timeout occurs, the StbM shall set the SYNC\_TO\_GATEWAY bit within

StbM\_MainFunction() and all API functions, which return the Time Base Status

**Note:** Since a Status Notification is triggered inside StbM\_MainFunction(), the other functions like e.g StbM\_GetTimeBaseStatus() might detect a timeout condition sooner than the corresponding Status Notification is actually triggered.

StbM\_MainFunction() and all API functions, which return the Time Base Status

**Note:** Since a Status Notification is triggered inside StbM\_MainFunction(), the other functions like e.g StbM\_GetTimeBaseStatus() might detect a timeout condition sooner than the corresponding Status Notification is actually triggered.

Every invocation of StbM\_BusSetGlobalTime() shall set the SYNC\_TO\_GATEWAY

SYNC\_TO\_GATEWAY bit within timeBaseStatus of the timeStampPtr argument

For each Time Domain where a Time Slave or a Time Gateway Slave Port belongs

GLOBAL\_TIME\_BASE bit within timeBaseStatus of the Time Base. Once set, the

The StbM shall check for a timeout condition of a Time Base within

Such a delayed Status Notification is considered acceptable.

Such a delayed Status Notification is considered acceptable.

bit within timeBaseStatus of the Time Base to the value of the

to an invocation of StbM\_BusSetGlobalTime() shall set the

The StbM shall check for a timeout condition of a Time Base within

(e.g. StbM\_GetTimeBaseStatus() or StbM\_GetCurrentTime())

(e.g. StbM\_GetTimeBaseStatus() or StbM\_GetCurrentTime())

timeBaseStatus of the Time Base.

**[SWS\_StbM\_00420]**⌈

**[SWS\_StbM\_00419]**⌈

**[SWS\_StbM\_00184]**⌈

⌋ (SRS\_StbM\_20025)

**[SWS\_StbM\_00185]**⌈

bit is never cleared. ⌋ (SRS\_StbM\_20025)

⌋ (SRS\_StbM\_20007, SRS\_StbM\_20025)

⌋ (SRS\_StbM\_20007, SRS\_StbM\_20025)

⌋ (SRS\_StbM\_20007, SRS\_StbM\_20025)

passed to StbM\_BusSetGlobalTime().

47 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

All Timesync Modules are working independently of the StbM regarding the handling of the bus-specific Time Synchronization protocol (i.e. autonomous transmission of

Nevertheless it is necessary, that the StbM provides an interface, based on a timeBaseUpdateCounter, to allow the Timesync modules to detect, if a Time Base has been updated or not and thus may perform an immediate transmission of

whether a Time Base should be transmitted immediately in the subsequent

StbM\_GetTimeBaseUpdateCounter() shall return the value of the

 For Synchronized and Offset Time Bases on a valid invocation of StbM\_SetGlobalTime(), StbM\_BusSetGlobalTime(), or

At 255 the timeBaseUpdateCounter shall wrap around to 0.

**Note:** StbM\_UpdateGlobalTime() can be used instead of StbM\_SetGlobalTime(), if the StbM shall not increment the timeBaseUpdateCounter of the corresponding Time Base.

for Offset Time Bases on a valid invocation of StbM\_SetOffset(),

the StbM shall increment the timeBaseUpdateCounter of the corresponding

**Note:** For Offset Time Bases the term "corresponding Time Base" refers to the Offset Time Base only and not to the underlying Synchronized Time Base.

timeBaseUpdateCounter of the corresponding Time Base.

StbM\_GetTimeBaseUpdateCounter() allows the Timesync Modules to detect,

For Synchronized and Offset Time Bases, the timeBaseUpdateCounter of a

Timesync messages, e.g. to speed up re-synchronization.

<span id="page-47-0"></span>**7.3.6 Immediate Time Synchronization**

Timesync messages on the bus).

<Bus>TSyn\_MainFunction() cycle.

Time Base shall have the value range 0 to 255.

StbM\_TriggerTimeTransmission() and

**[SWS\_StbM\_00414]**⌈

⌋ (SRS\_StbM\_20064)

**[SWS\_StbM\_00351]**⌈

⌋ (SRS\_StbM\_20064)

**[SWS\_StbM\_00350]**⌈

Time Base by 1 (one).

⌋ (SRS\_StbM\_20064)

<span id="page-47-1"></span>**7.3.7 User Data**

48 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

User Data is part of each Global Time Base. User Data is set by the Global Time Master of each Time Base and distributed as part of the Timesync messages.

User Data can be used to characterize the Time Base, e.g., regarding the quality of

User Data consists of up to three bytes. Due to the frame format of various Timesync messages it is not possible to transmit all three bytes on every bus system. It is the responsibility of the system designer to only use those User Data bytes that can be

All functions that are setting User Data shall only set as many User Data bytes as

If userDataLength is equal to 0, no User Data bytes shall be set. User Data bytes

defined within the userDataLength element of the StbM\_UserDataType

The Synchronized Time-Base Manager provides the ability for Time Slaves to perform Rate and Offset Correction of a Synchronized Time Base and Rate

Time correction can be configured individually for each Time Base.

For Global Time Masters the StbM provides the ability to perform Rate Correction of

Rate Correction detects- and eliminates rate deviations of local instances of Time Bases and of Offset Time Bases. Rate Correction determines the rate deviation in the scope of a measurement. This rate deviation is used as correction factor which the StbM uses to correct the Time Base's time whenever it is read (E.g. in the scope

The StbM shall not perform Rate Correction when the measurement duration StbMRateCorrectionMeasurementDuration (**[ECUC\\_StbM\\_00054 :](#page-129-0)** ) is set to

For Rate Correction measurements, the StbM shall evaluate the TIMELEAP\_FUTURE and TIMELEAP\_PAST flags during measurements. The StbM shall discard the

the underlying clock source or regarding the progress of time.

distributed inside the vehicle network.

that are not set shall remain at their previous value.

**[SWS\_StbM\_00381]**⌈

<span id="page-48-0"></span>⌋ (SRS\_StbM\_20030)

their Time Base(s).

**7.3.8 Time Correction**

Correction of an Offset Time Base.

of StbM\_GetCurrentTime()).

<span id="page-48-1"></span>**[SWS\_StbM\_00377]**⌈

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00376]**⌈

⌋ (SRS\_StbM\_20065)

zero.

**7.3.8.1 Rate Correction (for Time Slaves)**

measurement, if any of the flags equals "Set".

structure.

49 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For Rate Correction measurements, the StbM shall evaluate state changes of the SYNC\_TO\_GATEWAY flag during measurements. The StbM shall discard the

For Rate Correction measurements, the StbM shall evaluate the TIMEOUT flag. The

For Rate Correction, the StbM shall evaluate the TIMELEAP\_FUTURE/ TIMELEAP\_PAST flags during the start of a measurement. The StbM shall not start a

Rate Correction measurement when the state of any of the flags equals "Set".

The StbM shall perform Rate Correction measurements to determine the rate

The start and end of measurements is always triggered by and aligned to the

<sup>n</sup> n+1 n+2

During runtime, and for Synchronized Time Bases the StbM shall determine the timespan of a Rate Correction measurement on the basis of the Virtual Local Time.

**Note:** Determination of the measurement duration by simply counting

The StbM shall perform Rate Correction measurements continuously. The end of a

<sup>n</sup> n+1 n+2

Measurement

BusSetGlobalTime()

StbM shall discard the measurement, if the flag equals "Set".

**[SWS\_StbM\_00375]**⌈

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00374]**⌈

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00373]**⌈

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00372]**⌈

⌋ (SRS\_StbM\_20065)

<span id="page-49-0"></span>**[SWS\_StbM\_00371]**⌈

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00370]**⌈

⌋ (SRS\_StbM\_20065)

**Measurement #**

measurement if the flag state changes.

deviation of each configured Time Base.

StbMRateCorrectionMeasurementDuration

**Figure 12: Visualization of two parallel measurements**

measurement marks the start of the next measurement.

reception of time values for Synchronized or Offset Time Bases.

50 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

StbM\_BusSetGlobalTime()calls (caused by incoming Timesync messages) and

AUTOSAR CP Release 4.3.1

**t**

deriving the timespan which has passed from the cycle time may not lead to correct

During runtime, and for Offset Time Bases the StbM shall determine the timespan of

The StbM shall perform as many simultaneous Rate Correction measurements as configured by parameter: StbMRateCorrectionsPerMeasurementDuration

Simultaneous Rate Correction measurements shall be started with a defined offset (ton) to yield Rate Corrections evenly distributed over the measurement duration.

StbMRateCorrectionsPerMeasurementDuration) (where 'n' is the zero-based

**Note:** If a Rate Correction measurement start is delayed e.g. due to a late reception

simultaneous Rate Correction measurement, then the delayed measurement should be discarded and only the most recent one should be started. That is, only one of the

results since the Timesync cycle time is allowed to vary.

a Rate Correction measurement on basis of the Virtual Local Time.

to<sup>n</sup> = n \* (StbMRateCorrectionMeasurementDuration /

of time values for Synchronized or Offset Time Bases (refer also to

which store their relevant data and can be used independently.

**[\[SWS\\_StbM\\_00371\]](#page-49-0)**) such, that it would coincide with the start of a later

simultaneous measurements is started at any reception of time values for

**Note:** The implementation can e.g. be realized by storing the relevant time

StbM shall take the following time-snapshots in the scope of the function

- TGStart – Current time of the global Time Base Time Master

take the following time-snapshots in the scope of the function

Time Base at the start of the measurement

snapshots in chained lists. Alternatively, measurements can be seen as objects,

At the start of a Rate correction measurement of Synchronized Time Bases, the

- TVStart – Current time of the Virtual Local Time of the associated Time Base

At the start of a Rate correction measurement of Offset Time Bases, the StbM shall

- TVStart – Value of the Virtual Local Time Base of the related Synchronized

**[SWS\_StbM\_00369]**⌈

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00368]**⌈

(**[ECUC\\_StbM\\_00055 :](#page-129-1)** ). ⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00367]**⌈

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00366]**⌈

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00365]**⌈

StbM\_BusSetGlobalTime():

StbM\_BusSetGlobalTime():

index of the current measurement)

Synchronized or Offset Time Bases."

51 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

- TOStart – Current Offset value of the Offset Time Base given as function

At the end of the Rate Correction measurement of Synchronized Time Bases, the

- TVStop – Current time of the Virtual Local Time of the associated Time Base

At the end of the Rate Correction measurement of Offset Time Bases, the StbM shall

- TVStop – Current time of the Virtual Local Time of the related Synchronized

At the end of a Rate Correction measurement, the StbM shall calculate the resulting

**Note:** To determine the resulting rate deviation the value 1 has to be subtracted from

The StbM shall use the same value for rrc until a new value has been calculated.

**Note:** A newly calculated Rate Correction rrc is only applied to following time

- TOStop – Current Offset value of the Offset Time Base given as function

StbM shall take the following time-snapshots in the scope of the function

- TGStop – Current time of the Global Time Base Time Master

take the following time-snapshots in the scope of the function

correction rate (rrc) for Synchronized Time Bases as shown:

parameter ⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00364]**⌈

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00363]**⌈

Time Base

parameter ⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00361]**⌈

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00362]**⌈

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00360]**⌈

for Offset Time Bases as shown:

rorc = (TOStop - TOStart)) / (TVStop - TVStart)

- rorc = Rate correction value of the Offset Time Base

calculations.

With:

rrc.

StbM\_BusSetGlobalTime():

StbM\_BusSetGlobalTime():

rrc = (TGStop – TGStart) / (TVStop- TVStart)

52 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

At the end of a Rate Correction measurement, the StbM shall calculate the rate (rorc)

- TVStop – Current time of the Virtual Local Time of the related Synchronized

- TVStart – Value of the Virtual Local Time Base of the related Synchronized

- TOStart – Offset value of the Offset Time Base at the start of the measurement

**Note:** To determine the resulting rate deviation the value 1 has to be subtracted from

For Offset Time Bases the StbM shall calculate the rate-corrected offset value of the

- TOL = Current rate corrected offset value of the local instance of the Offset

- TVSync = Value of the Virtual Local Time when Offset Time Base value is newly

This correction shall also be done when the StbM needs to determine the time of the

This correction shall be done whenever the time is read in the scope of these

For Time Bases with StbMSynchronizedTimeBaseIdentifier 0 to 31

(**[ECUC\\_StbM\\_00036 :](#page-122-0)** ), the StbM shall return on invocation of

(rrc) has not yet been calculated or is not being calculated (refer

(**[ECUC\\_StbM\\_00021 :](#page-124-1)** ) and StbMIsSystemWideGlobalTimeMaster = False

StbM\_GetRateDeviation() the rate deviation, which has been calculated for that Time Base (i.e., rrc -1 for Synchronized Time Bases or rorc - 1 for Offset Time Bases).

If no rate deviation has been calculated, StbM\_GetRateDeviation() shall return

- TOStop – Current Offset value of the Offset Time Base

- rorc = Rate correction value of the Offset Time Base

- TOG = newly received Offset Time Base value - TV = Current value of the Virtual Local Time

Time Base at the start of the measurement

Time Base

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00423]**⌈

Time Base.

local instance of the Time Base as:

TOL = TOG + (TV – TVSync) \* rorc

received from master

StbM\_GetCurrentTime()

local instance of the Time Base.

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00397]**⌈

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00412]**⌈

StbM\_GetCurrentTimeExtended()

rorc.

With:

functions:

E\_NOT\_OK.

53 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For a Synchronized Time Base the StbM shall use rrc = 1, if a valid correction rate

**[\[SWS\\_StbM\\_00377\]](#page-48-1)**) but shall be applied (refer **[\[SWS\\_StbM\\_00355\]](#page-53-0)** and

For an Offset Time Base the StbM shall use rorc = 1, if a valid correction rate (rorc) has not yet been calculated or is not being calculated (refer **[\[SWS\\_StbM\\_00377\]](#page-48-1)**)

Offset Correction eliminates time offsets of local instances of Synchronized Time Bases. This correction takes place whenever the current time is read (e.g. in the scope of StbM\_GetCurrentTime()). The offset is measured by the StbM when the local instance of the Time Base is synchronized in the scope of

For Synchronized Time Bases, the StbM shall measure the offset between its local instance of the Time Base and the Global Time Base whenever the Time Base is synchronized in the scope of the function StbM\_BusSetGlobalTime() by taking a

- TLSync = Value of the local instance of the Time Base before the new value of

If the absolute value of the time offset between Global Time Base and local instance

- TVSync = Value of the Virtual Local Time as defined in **[\[SWS\\_StbM\\_00359\]](#page-53-1)**

- rrc = Most current rate for correcting the local instance of the Time Base

This correction shall be done whenever the time is read in the scope of these

StbMOffsetCorrectionJumpThreshold (**[ECUC\\_StbM\\_00056 :](#page-128-1)** ), the StbM shall calculate the corrected time (TL) of its local instance of the Time Base as

**[\[SWS\\_StbM\\_00354\]](#page-54-0)**).

but shall be applied. ⌋ (SRS\_StbM\_20065)

**7.3.8.2 Offset Correction (for Time Slaves)**

StbM\_BusSetGlobalTime().

snapshot of the following values:

the Global Time is applied

- TVSync = Value of the Virtual Local Time

of the Time Base (abs(TG - TLSync)) is equal or greater than

- TV = Current value of the Virtual Local Time

- TG = Received value of the Global Time

- StbM\_GetCurrentTimeExtended()

- StbM\_GetCurrentTime()

<span id="page-53-1"></span>**[SWS\_StbM\_00359]**⌈

⌋ (SRS\_StbM\_20065)

<span id="page-53-0"></span>**[SWS\_StbM\_00355]**⌈

TL = TG + (TV - TVSync) \* rrc

shown:

With:

functions:

54 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

This correction shall also be done when the StbM needs to determine the time of the

The StbM shall correct absolute time offsets between the Global Time Base and the local instance of the Time Base (abs(TG - TLSync)), which are smaller than the value given by StbMOffsetCorrectionJumpThreshold (**[ECUC\\_StbM\\_00056 :](#page-128-1)** ) by temporarily applying an additional rate (roc) to rrc. This rate shall be used for the duration defined by parameter StbMOffsetCorrectionAdaptionInterval

- TLSync = Value of the local instance of the Time Base before the new value of

If the absolute time offset between Global Time Base and local instance of the Time Base (abs(TG - TLSync)) is smaller than StbMOffsetCorrectionJumpThreshold (**[ECUC\\_StbM\\_00056 :](#page-128-1)** ), the StbM shall calculate the corrected time (TL) of its local

StbMOffsetCorrectionAdaptionInterval (**[ECUC\\_StbM\\_00057 :](#page-128-2)** ) as shown:

- TLSync = Value of the local instance of the Time Base before the new value of

- TVSync = Value of the Virtual Local Time as defined in **[\[SWS\\_StbM\\_00359\]](#page-53-1)**

- TV = Current value of the Virtual Local Time of the Time Base

- roc = Rate for time offset elimination via Rate Adaption

- rrc = Actual rate for correcting the local instance of the Time Base

This correction shall be done whenever the time is read in the scope of these

local instance of the Time Base.

(**[ECUC\\_StbM\\_00057 :](#page-128-2)** ). roc is calculated as shown:

- TG = Received value of the Global Time

instance of the Time Base **within** the period of

TL = TLSync + (TV - TVSync) \* (rrc + roc)

the Global Time is applied

- StbM\_GetCurrentTime()

⌋ (SRS\_StbM\_20065, SRS\_StbM\_20067)

local instance of the Time Base.

**[SWS\_StbM\_00353]**⌈

- StbM\_GetCurrentTimeExtended()

the Time Base (abs(TG - TLSync)) is smaller than

- TCorrInt = StbMOffsetCorrectionAdaptionInterval

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00356]**⌈

roc = (TG – TLSync) / (TCorrInt)

<span id="page-54-0"></span>**[SWS\_StbM\_00354]**⌈

the Global Time is applied

⌋ (SRS\_StbM\_20065, SRS\_StbM\_20067)

With:

With:

functions:

55 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the absolute time offset between the Global Time Base and the local instance of

This correction shall also be done when the StbM needs to determine the time of the

StbMOffsetCorrectionJumpThreshold (**[ECUC\\_StbM\\_00056 :](#page-128-1)** ), the StbM shall calculate the corrected time (TL) of its local instance of the Time Base after the period of StbMOffsetCorrectionAdaptionInterval (**[ECUC\\_StbM\\_00057 :](#page-128-2)** )

If StbMOffsetCorrectionJumpThreshold (**[ECUC\\_StbM\\_00056 :](#page-128-1)** ) is set to 0,

Rate correction in Global Time Masters can be applied to Synchronized and Offset

Use cases are setting the rate of a Pure Local Time Base to the rate of a received Synchronized Time Base or adjusting the rate of Synchronized Time Bases to

Rate correction is applied by setting a correction factor which the StbM uses to

StbM\_SetRateCorrection() shall set the rate correction value. Otherwise

StbMAllowMasterRateCorrection (**[ECUC\\_StbM\\_00043 :](#page-121-2)** ) equals TRUE and a

valid rate correction value has been set by StbM\_SetRateCorrection().

If the absolute value of the rate correction parameter rateDeviation, which is

StbMMasterRateDeviationMax, StbM\_SetRateCorrection shall set the actually applied rate correction value to either (StbMMasterRateDeviationMax) or (-StbMMasterRateDeviationMax)(depending on sign of rateDeviation).

**Note:** The actual applied resulting rate will be the passed deviation value + 1.

StbM\_GetRateDeviation() and pass the value as argument to

If aligning the rate of one Time Base to the rate of another one, it is possible to use

correct the Time Base's time whenever it is read (e.g. in the scope of

If StbMAllowMasterRateCorrection equals TRUE, an invocation of

StbM\_SetRateCorrection() shall do nothing and return E\_NOT\_OK.

The StbM shall apply rate correction to a Time Base, if

passed to StbM\_SetRateCorrection(), is greater than

Offset Correction shall be performed by Jump Correction only.

**7.3.8.3 Rate Correction for Global Time Masters**

Time Bases (including Pure Local Time Bases).

external time sources (e.g., GPS).

StbM\_GetCurrentTime().)

**[SWS\_StbM\_00395]**⌈

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00411]**⌈

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00396]**⌈

⌋ (SRS\_StbM\_20065)

StbM\_SetRateCorrection().

as specified in **[\[SWS\\_StbM\\_00355\]](#page-53-0)**.

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00400]**⌈

⌋ (SRS\_StbM\_20065)

56 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The StbM shall calculate the rate corrected time (TL) of its local instance of the Time

- TVSync = Value of the Virtual Local Time at the synchronization event

**Note:** Synchronization events for determining TVSync and TGSync are invocations of

StbM\_SetOffset() is an additional synchronization event for Offset Time Bases. In case of StbM\_SetRateCorrection() TGSync is calculated as TL based on the

synchronization (e.g., overflow of underlying HW timers). Those should however occur not too often to avoid worsening the precision, e.g., by rounding effects.

For Time Bases with StbMSynchronizedTimeBaseIdentifier 32 to 127

for Time Bases with StbMSynchronizedTimeBaseIdentifier 0 to 31 and

the StbM shall return on invocation of StbM\_GetRateDeviation() the rate deviation that has been set by StbM\_SetRateCorrection() for that Time Base.

If no rate deviation has been set, StbM\_GetRateDeviation() shall return

StbMIsSystemWideGlobalTimeMaster equals True (**[ECUC\\_StbM\\_00036 :](#page-122-0)** 

- TGSync = Value of the Global Time at the synchronization event

previous TGSync value. Additional events might need to be considered for

**[SWS\_StbM\_00424]**⌈

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00422]**⌈

),

E\_NOT\_OK.

<span id="page-56-0"></span>⌋ (SRS\_StbM\_20065)

an alarm expires.

**7.3.9.1 Time Notifications**

specific alarm expires.

(**[ECUC\\_StbM\\_00021 :](#page-124-1)** ) and

**7.3.9 Notification of Customers**

TL = TGSync + (TV - TVSync) \* rrc

- TV = Current value of the Virtual Local Time

StbM\_SetRateCorrection(), StbM\_SetGlobalTime(), StbM\_UpdateGlobalTime(), and the initialization of the StbM.

- rrc = Rate for correcting the Time Base

Base as:

With:

57 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The StbM allows Notification Customers to register to be notified if a Customer

The StbM allows Notification Customers (i.e., SW-Cs or other BSW modules) either to register to be notified of status change events for a Time Base or to be notified if

Time Notification

StbM\_StartTimer

<sup>x</sup> StbM\_TimeNotificationCallback

CustomerTimerExpireTime

**Figure 13: Basic mechanism of Time Notification**

currently active Time Notification Customers.

asynchronously e.g. by StbM\_BusSetGlobalTime.

which is not used for other purposes.

T

StbMTimerStartThreshold

**[SWS\_StbM\_00421]**⌈

⌋ (SRS\_StbM\_20056)

**[SWS\_StbM\_00270]**⌈

⌋ (SRS\_StbM\_20056)

**[SWS\_StbM\_00335]**⌈

⌋ (SRS\_StbM\_20056)

**[SWS\_StbM\_00336]**⌈

Customer StbM GPT

StbM\_TimerCallback

StbM\_BusSetGlobalTime

StbM\_BusSetGlobalTime

Trigger High Priority Task

If any StbM\_TimeNotificationCallback is configured, the StbM shall use one additional GPT source (referenced by **[ECUC\\_StbM\\_00039 :](#page-120-1)** StbMGptTimerRef),

On invocation of StbM\_StartTimer for a Time Notification Customer of a Time Base the StbM shall calculate the time CustomerTimerExpireTime when that

The StbM shall cyclically monitor the Time Bases and, if needed, re-adjust in its StbM\_MainFunction the expiration time CustomerTimerExpireTime for the

Customer Timer will expire based on the corresponding Time Base.

Main Function / Task High Priority Task

ISR

Gpt\_StartTimer

58 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Note:** Re-adjustment is necessary, because the Time Base value could be updated

AUTOSAR CP Release 4.3.1

<bus>TSyn

A time interval StbMTimerStartThreshold (**[ECUC\\_StbM\\_00063 :](#page-136-0)** ) before a Customer Timer expires, the StbM shall calculate the time difference between CustomerTimerExpireTime and the current value of the corresponding Time

The StbM shall then start a GPT timer (**[ECUC\\_StbM\\_00039 :](#page-120-1)** ) to be notified, when

StbMMainFunctionPeriod to account for the jitter of the StbM\_MainFunction.

If the GPT timer expires for a Time Notification Customer, StbM\_TimerCallback is

**Note:** StbMTimerStartThreshold should be set to a value greater than

Upon invocation of StbM\_TimerCallback, the StbM shall calculate the time difference between CustomerTimerExpireTime and the current value of the

The StbM shall then call StbM\_TimeNotificationCallback() to inform the corresponding Time Notification Customer and return the value of the calculated time

StbM\_TimeNotificationCallback may however only be called from task

To support N (N > 1) Customer Timers to run and expire within the same interval StbMTimerStartThreshold, the StbM shall calculate all expiry points within the StbMTimerStartThreshold interval and re-start the same GPT timer for next

**Caveat:** If a StbM\_BusSetGlobalTime function call occurs and updates the Time Base, for which a GPT timer is running, the newly received Global Time value could be in the future relative to the Local Time of the Time Base. Depending on how far, that value is in the future, it could mean, that the timer expires too late (based on the

StbM\_TimeNotificationCallback). The details are considered to be

context, if any of the Time Notification Customers is a SW Component. So, the StbM has to decouple the interrupt context from the task context (e.g. by triggering an

**Note:** StbM\_TimerCallback() is called in interrupt context.

expiry point after the previous expiry point has been reached

Base.

the time difference has elapsed.

⌋ (SRS\_StbM\_20056)

called by the GPT.

**[SWS\_StbM\_00271]**⌈

⌋ (SRS\_StbM\_20056)

implementation specific.

**[SWS\_StbM\_00337]**⌈

⌋ (SRS\_StbM\_20056)

new Global Time)

corresponding Time Base.

difference by parameter deviationTime.

ExternalTriggerOccurredEvent inside

59 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The StbM allows Notification Customers to register to be notified of status change events for a Time Base. The StbM tracks for each registered Notification Customer the occurence of various Time Base related events. Notification Customers can configure the StbM such, that they will be informed by a notification callback, if one

For Synchronized, Offset and Pure Local Time Bases the StbM shall notify Status Notification Customers of a Time Base about status related events by the callback StbM\_StatusNotificationCallback, which shall to be set via configuration parameter StbMStatusNotificationCallback (**[ECUC\\_StbM\\_00046 :](#page-123-0)** ).

StbMStatusNotificationMask (**[ECUC\\_StbM\\_00045 :](#page-123-1)** ), which allows to mask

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

has changed from 0 to 1

changed from 0 to 1

changed from 1 to 0

has changed from 0 to 1

has changed from 1 to 0

timeBaseStatus has changed from 0 to 1

timeBaseStatus has changed from 1 to 0

timeBaseStatus has changed from 0 to 1

**7.3.9.2 Status Notifications**

or more events occur.

**[SWS\_StbM\_00277]**⌈

**[SWS\_StbM\_00279]**⌈

<span id="page-59-0"></span>**[SWS\_StbM\_00284]**⌈

⌋ (SRS\_StbM\_20001, SRS\_StbM\_20054)

individually status event notifications.

⌋ (SRS\_StbM\_20001, SRS\_StbM\_20054)

The StbM shall detect the following status events:

**Status Event Name Status Event Set Condition**

EV\_TIMELEAP\_FUTURE 1: TIMELEAP\_FUTURE bit in

EV\_TIMELEAP\_FUTURE\_REMOVED 1: TIMELEAP\_FUTURE bit in

EV\_SYNC\_TO\_SUBDOMAIN 1: SYNC\_TO\_GATEWAY bit in

For each Time Base the StbM has a configurable mask

60 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

timeBaseStatus has changed from 1 to 0

0: otherwise

0: otherwise EV\_RESYNC 1: resynchronization has occurred and a new

0: otherwise EV\_RATECORRECTION 1: a valid rate correction has been calculated

0: otherwise

(not beyond limits)

time value has been applied

EV\_SYNC\_TO\_GLOBAL\_MASTER 1: SYNC\_TO\_GATEWAY bit in

For Synchronized and Offset Time Bases the StbM shall use a variable

the NotificationMask mask (refer to **[\[SWS\\_StbM\\_00284\]](#page-59-0)**).

The StbM shall set the eventNotifications parameter of StbM\_StatusNotificationCallback to the value of the

occur simultaneously: EV\_RESYNC, EV\_TIMEOUT\_REMOVED,

EV\_RATECORRECTION, EV\_SYNC\_TO\_SUBDOMAIN and

NotificationEvents of type StbM\_TimeBaseNotificationType to keep track, if any status event (refer to **[\[SWS\\_StbM\\_00284\]](#page-59-0)**) for the referenced Time

If any status event occurs and the corresponding bit in the NotificationMask

mask is set, the corresponding bit in the NotificationEvents variable is set , i.e., NotificationEvents contains the bits for the events, which are enabled within

If any status event (refer to **[\[SWS\\_StbM\\_00284\]](#page-59-0)**) occurs and the corresponding bit

If multiple status events occur simultaneously for the same Time Base, the StbM shall call the callback function StbM\_StatusNotificationCallback only once.

**Note:** If e.g. a (re)synchronization takes place several of the following events may

EV\_GLOBAL\_TIME\_BASE, EV\_TIMELEAP\_FUTURE, EV\_TIMELEAP\_PAST, EV\_TIMELEAP\_FUTURE\_REMOVED / EV\_TIMELEAP\_PAST\_REMOVED,

in the NotificationMask mask is set, the StbM shall the callback function

⌋ (SRS\_StbM\_20054)

**[SWS\_StbM\_00278]**⌈

⌋ (SRS\_StbM\_20001)

**[SWS\_StbM\_00282]**⌈

⌋ (SRS\_StbM\_20001)

**[SWS\_StbM\_00280]**⌈

⌋ (SRS\_StbM\_20054)

StbM\_StatusNotificationCallback.

NotificationEvents variable.

EV\_SYNC\_TO\_GLOBAL\_MASTER.

reset NotificationEvents to 0.

Base occurs.

61 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

After returning from the StbM\_StatusNotificationCallback the StbM shall

The OS provides the API SyncScheduleTable() to synchronize a schedule table

The Synchronized Time-Base Manager must be able to interact with the OS as Triggered Custome*r*. The module calls the OS API for synchronizing OS

The Synchronized Time-Base Manager shall provide means to configure the Time Base to which the OS ScheduleTable should be synchronized. (see container

The schedule table to be synchronized is given by StbMOSScheduleTableRef (refer to **[ECUC\\_StbM\\_00007 :](#page-138-0)** ) and the Time Base, which synchronizes the

It is configurable at pre-compile time if an OS ScheduleTable shall be synchronized

Customers of type Triggered Customer shall be invoked periodically by the

The triggering period StbMTriggeredCustomerPeriod (refer to

Based on the configuration, the Synchronized Time-Base Manager synchronizes the

The StbM shall set the synchronization count of the OS ScheduleTable via

The Synchronized Time-Base Manager is not responsible for starting and stopping

**[ECUC\\_StbM\\_00020 :](#page-137-2)** ) shall be configurable for each Triggered Customer

⌋ (SRS\_BSW\_00429, SRS\_StbM\_20001, SRS\_StbM\_20002)

schedule table, is given by StbMSynchronizedTimeBaseRef.

**[ECUC\\_StbM\\_00004 :](#page-137-1)** StbMTriggeredCustomer)

⌋ (SRS\_StbM\_20001, SRS\_StbM\_20002)

with a Synchronized Time Base.

Synchronized Time-Base Manager.

⌋ (SRS\_StbM\_20001, SRS\_StbM\_20002)

OS counter value of the associated OS ScheduleTable.

**[SWS\_StbM\_00084]**⌈

⌋ (SRS\_StbM\_20002)

**[SWS\_StbM\_00093]**⌈

**[SWS\_StbM\_00302]**⌈

**[SWS\_StbM\_00303]**⌈

SyncScheduleTable(). ⌋ (SRS\_StbM\_20002)

the execution of OS ScheduleTables.

<span id="page-61-0"></span>**7.3.10 Triggering Customers**

to a counter value.

ScheduleTables.

**[SWS\_StbM\_00020]**⌈

**[SWS\_StbM\_00022]**⌈

62 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The StbM shall derive the synchronization count of the OS ScheduleTable in microseconds by calculating the modulus of the current Time Base value (converted to microseconds) and OsScheduleTableDuration (see OsScheduleTable

**Note:** This requires, that the ticks of an OS counter, which drives a schedule table,

The Synchronized Time-Base Manager shall synchronize OS ScheduleTables only

The Synchronized Time-Base Manager shall synchronize only OS ScheduleTables

This implies that the Synchronized Time-Base Manager shall check the OS for the

**Note:** The Synchronized Time-Base Manager should ignore possible errors caused by the sequential execution of a) getting OS ScheduleTable status and b) performing the synchronization (e.g. someone else might have called a service to stop the OS

To verify the precision of each Local Time Base compared to the Global Time Base a recording mechanism shall be optionally supported for Time Slaves and Time

In principle, the StbM takes a snapshot of all required data at the point in time, where a synchronization event takes place. The StbM provides access to those values by an actively pushed API function on each successful assembled data block. An Off-Board Tester collects each block and calculates the precision afterwards and

How and by which protocol the data will be transferred to the Off-Board Tester will be

maintains a history of recorded blocks and their elements accordingly.

that are in one of the states WAITING, RUNNING or RUNNING\_SYNCHRONOUS.

status of the OS ScheduleTable before performing the synchronization.

container referenced by **[ECUC\\_StbM\\_00007 :](#page-138-1)** ).

when the associated Synchronized Time Base is synchronized.

⌋ (SRS\_StbM\_20001, SRS\_StbM\_20002)

⌋ (SRS\_BSW\_00429, SRS\_StbM\_20002)

**7.3.11 Global Time Precision Measurement Support**

<span id="page-62-0"></span>ScheduleTable in the meantime).

specified by the Application.

Gateways.

have a duration of 1 us.

**[SWS\_StbM\_00077]**⌈

⌋ (SRS\_StbM\_20002)

**[SWS\_StbM\_00092]**⌈

63 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

64 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Figure 14: Simplified view how the recorded Time Base related snapshot data are taken**

StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-120-0)** ) is set to TRUE.

**plicity**

SynchronizedTimeDomain 1 0..15 1 uint8

HWprescaler 1 0..4294967295 4 uint32

HWfrequency 1 0..4294967295 4 uint32 / Hz

**7.3.11.1 Synchronized Time Base Record Table**

**Header** 1 9

**Block 0** 1 27

GlbSeconds 1 0..4294967295 4

GlbNanoSeconds 1 0..999999999 4

TimeBaseStatus 1 0..255 1

**Record Table Element Multi-**

The StbM shall support the Global Time precision measurement, if

If StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-120-0)** ) is set to TRUE, the StbM establishes a table to record values depending on the Synchronized Time Base with

**Range Bytes Type / Unit**

StbM\_TimeStampType.

StbM\_TimeStampType.

StbM\_TimeStampType. StbM\_TimeBaseStatusType

seconds

nanoseconds

**[SWS\_StbM\_00307]**⌈

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00308]**⌈

the following structure:

ppm

seconds

nanoseconds

HWcounter 1 0..4294967295 4 uint32 / nanoseconds

PathDelay 1 0..4294967295 4 uint32 / nanoseconds

If StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-120-0)** ) is set to TRUE, StbMClockfrequency (**[ECUC\\_StbM\\_00051 :](#page-131-1)** ) shall be mapped to the Header

If StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-120-0)** ) is set to TRUE, StbMClockprescaler (**[ECUC\\_StbM\\_00052 :](#page-131-2)** ) shall be mapped to the Header

If StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-120-0)** ) is set to TRUE, StbMSyncTimeRecordTableBlockCount (**[ECUC\\_StbM\\_00058 :](#page-134-0)** ) shall be used

If StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-120-0)** ) is set to TRUE, the StbM establishes a table to record values depending on the Offset Time Base with the

**Range Bytes Type / Unit**

Element HWfrequency of the table belonging to the Synchronized Time Base.

Element HWprescaler of the table belonging to the Synchronized Time Base.

to increase the number of blocks of the Synchronized Time Base Record Table.

RateDeviation 1 0..+-32000 2

LocSeconds 1 0..4294967295 4

LocNanoSeconds 1 0..999999999 4

**Block 1** …

…

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00309]**⌈

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00310]**⌈

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00382]**⌈

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00311]**⌈

following structure:

**Record Table Element**

**7.3.11.2 Offset Time Base Record Table**

**Multiplicity**

**Header** 1 1

**Block 0** 1 9

**… Block** (Block-Count-1)

65 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

OffsetTimeDomain 1 16..31 1 uint8

AUTOSAR CP Release 4.3.1

StbM\_RateDeviationType /

StbM\_TimeStampType.

StbM\_TimeStampType.

GlbSeconds 1 0..4294967295 4

GlbNanoSeconds 1 0..999999999 4

TimeBaseStatus 1 0..255 1

If StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-120-0)** ) is set to TRUE, StbMOffsetTimeRecordTableBlockCount (**[ECUC\\_StbM\\_00059 :](#page-133-0)** ) shall be

If StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-120-0)** ) is set to TRUE, on an invocation of StbM\_BusSetGlobalTime() the StbM shall update all elements of

If all blocks have been written and no notification via

StbM\_OffsetTimeRecordBlockCallback()did release all blocks with their elements, the StbM shall again overwrite the Block index 0 (zero) with the incoming

**Note:** From the implementation point of view, this mechanism belongs to a ring buffer concept in case data cannot be forwarded to the application fast enough. Old data are kept to give the Tester a chance to recognize a jump in time backwards, which implies a potential misconfiguration of StbMSyncTimeRecordTableBlockCount (**[ECUC\\_StbM\\_00058 :](#page-134-0)** ) or

StbMOffsetTimeRecordTableBlockCount (**[ECUC\\_StbM\\_00059 :](#page-133-0)** ).

before updating the Local Time Base by the Global Time Base.

used to increase the number of blocks of the Offset Time Base Record Table.

**7.3.11.3 Record Table Snapshot Conditions**

StbM\_SyncTimeRecordBlockCallback()or

**Block 1** …

…

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00383]**⌈

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00312]**⌈

measurement data. ⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00313]**⌈

⌋ (SRS\_StbM\_20057)

the block of the recording table.

**… Block** (Block-Count-1)

66 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For Synchronized Time Bases, if StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-120-0)** ) is set to TRUE, on an invocation of StbM\_BusSetGlobalTime() the StbM shall write the block elements LocSeconds and LocNanoSeconds of the related measurement recording table

AUTOSAR CP Release 4.3.1

StbM\_TimeStampType.

StbM\_TimeStampType.

StbM\_TimeStampType. StbM\_TimeBaseStatusType

seconds

nanoseconds

For Synchronized Time Bases, if StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-120-0)** ) is set to TRUE, on an invocation of StbM\_BusSetGlobalTime() the StbM shall write the block elements GlbSeconds, GlbNanoSeconds, HWcounter, RateDeviation, TimeBaseStatus and PathDelay to the related measurement recording table

**Note:** PathDelay will be retrieved from the <Bus>TSyn module via PathDelay

For Offset Time Bases, if StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-120-0)** ) is set to TRUE, on an invocation of StbM\_BusSetGlobalTime() the StbM shall write the block elements GlbSeconds, GlbNanoSeconds and TimeBaseStatus

If StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-120-0)** ) is set to TRUE, the application collects the contents of the header of the Synchronized Time Base

If StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-120-0)** ) is set to TRUE, the application collects the contents of the header of the Offset Time Base Record Table

If StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-120-0)** ) is set to TRUE, the StbM notifies the Application by calling StbM\_SyncTimeRecordBlockCallback() in the next StbM\_MainFunction() call cycle block by block for all available blocks, starting with block index 0 (zero), if all elements of each block belonging to the

member of parameter measureData of StbM\_BusSetGlobalTime().

after updating the Local Time Base by the Global Time Base.

Record Table by calling StbM\_GetSyncTimeRecordHead().

by calling StbM\_GetOffsetTimeRecordHead().

Synchronized Time Base Record Table have been updated.

Time Base Record Table have been updated.

**[SWS\_StbM\_00314]**⌈

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00388]**⌈

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00315]**⌈

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00316]**⌈

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00317]**⌈

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00318]**⌈

⌋ (SRS\_StbM\_20057)

to the related measurement recording table.

67 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-120-0)** ) is set to TRUE, the StbM notifies the Application by calling StbM\_OffsetTimeRecordBlockCallback() in the next StbM\_MainFunction() call cycle block by block for all available blocks, starting with block index 0 (zero), if all elements of the block belonging to the Offset

<span id="page-67-0"></span>**7.3.12 Interaction with User Defined Timesync Module (CDD)** 

If a triggered customer is configured (refer to **[ECUC\\_StbM\\_00004 :](#page-137-1)** 

guarantee cyclic synchronization of OS schedule tables.

not execute their normal operation

<span id="page-67-2"></span>chapter [8](#page-69-0) for API specific error handling.

<span id="page-67-1"></span>"Interfacing with StbM module" of [\[16\].](#page-19-5)

**7.4 Error Handling**

**[SWS\_StbM\_00031]**⌈

⌋ (SRS\_StbM\_20007)

**[SWS\_StbM\_00198]**⌈

return E\_NOT\_OK

**[SWS\_StbM\_00199]**⌈

⌋ (SRS\_StbM\_20007)

**7.5 Error Classification**

<span id="page-67-3"></span>**7.5.1 Development Errors**

**[SWS\_StbM\_00041]**⌈

API service.

User defined Time Base Providers are implemented by a CDD module. Details of the

StbMTriggeredCustomer), the Synchronized Time-Base Manager shall monitor the cyclic execution of the StbM\_MainFunction() (see section [8.1.3.22\)](#page-87-1). This is to

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-119-0)** ) is set to TRUE, all

report to DET the development error STBM\_E\_NOT\_INITIALIZED and

For any StbM API service other then StbM\_Init() and StbM\_GetVersion() all out parameters shall remain untouched, if an error occurs during execution of that

For further details refer to the chapter 7.2 "Error Handling" in *SWS\_BSWGeneral* and

StbM API services other then StbM\_Init() and StbM\_GetVersion() shall

unless the StbM has been initialized with a preceding call of StbM\_Init().

⌋ (SRS\_BSW\_00337, SRS\_BSW\_00386, SRS\_BSW\_00327)

interaction between the StbM and such a CDD module are described in section

68 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The following errors and exceptions shall be detectable by the Synchronized Time-

Base Manager depending on its build version (development/production mode).

*Type or error Related error code Value* 

StbM\_Init called with an invalid STBM\_E\_INIT\_FAILED 0x11

AUTOSAR CP Release 4.3.1

*[hex]*

STBM\_E\_PARAM\_POINTER 0x10

API called while StbM is not initialized STBM\_E\_NOT\_INITIALIZED 0x0B API called with wrong parameter STBM\_E\_PARAM 0x0A

API disabled by configuration STBM\_E\_SERVICE\_DISABLED 0x12

⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00327,

There exist errors, which are of interest for the user of the Synchronized Time-Base Manager, but the source of failure is somewhere else (e.g. the FlexRay Time Base is not synchronized). Thus, they do not appear in the above-mentioned error list and the Synchronized Time-Base Manager does not perform an error handling for those

configuration pointer

SRS\_BSW\_00323)

<span id="page-68-0"></span>kinds of errors.

**7.5.2 Runtime Errors**

<span id="page-68-1"></span>No Runtime Errors defined.

**7.5.3 Transient Faults**

<span id="page-68-2"></span>No Transient Faults defined.

**7.5.4 Production Errors**

**7.6 Version Check**

<span id="page-68-3"></span>No Production Errors defined.

**7.5.5 Extended Production Errors**

<span id="page-68-4"></span>No Extended Production Errors defined.

parameter list

**Note:**

API called with invalid pointer in

69 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

<span id="page-69-0"></span>**8 API specification**

<span id="page-69-2"></span>**8.1.1 Imported types** 

**[SWS\_StbM\_00051]** ⌈

⌋ (SRS\_BSW\_00301)

*Module Imported Type*

Os CounterType

Std\_Types Std\_ReturnType

Eth\_GeneralTypes Eth\_TimeStampQualType

Eth\_TimeStampType

ScheduleTableType

Std\_VersionInfoType

StatusType TickRefType TickType

ScheduleTableStatusRefType

In this chapter, all types included from the following files are listed:

<span id="page-69-1"></span>**8.1 API**

70 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

(0x000 00000 .. 0xFFFF FFFF)

<span id="page-70-0"></span>**8.1.2 Type definitions**

**8.1.2.1 StbM\_ConfigType**

*Type:* Structure

*Name:* StbM\_ConfigType

*Range:* implementation

**8.1.2.2 StbM\_TimeStampRawType**

**8.1.2.3 StbM\_MeasurementType**

*Name:* StbM\_MeasurementType

*Name:* StbM\_TimeStampRawType

*Range:* 0..4294967295 -- nanoseconds

nanoseconds only.

specific

--

*Description:* Variables of this type are used for expressing time stamps in raw format in

*Element:* uint32 pathDelay Propagation delay in nanoseconds

*Description:* Structure which contains additional measurement data

*Description:* Configuration data structure of the StbM module.

**[SWS\_StbM\_00249]** ⌈

⌋ (SRS\_BSW\_00414)

**[SWS\_StbM\_00194]** ⌈

⌋ (SRS\_StbM\_20025)

**[SWS\_StbM\_00384]** ⌈

⌋ (SRS\_StbM\_20057)

*Type:* Structure

*Type:* uint32

71 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-71-0"></span>**8.1.3 Function definitions**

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

⌋ (SRS\_BSW\_00407)

**[SWS\_StbM\_00094]**⌈

**8.1.3.2 StbM\_Init**

**[SWS\_StbM\_00052]** ⌈ *Service name:* StbM\_Init

*Service ID[hex]:* 0x00

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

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

*Description:* Initializes the Synchronized Time-base Manager ⌋ (SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

STBM\_E\_PARAM\_POINTER and return if versioninfo is a NULL pointer (NULL\_PTR).

*Parameters (out):* versioninfoPointer to the memory location holding the version information of the

72 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The ECU State Manager calls the function StbM\_Init() during the startup phase of the ECU in order to initialize the module. The StbM is not functional until this

A static status variable denoting if the StbM is initialized shall be initialized with value

StbM\_SynchronizedTimeBaseType timeBaseId,

E\_NOT\_OK: failed

 StbM\_TimeStampType\* timeStamp, StbM\_UserDataType\* userData

*Parameters (out):* timeStamp Current time stamp that is valid at this time userData User data of the Time Base

*Description:* Returns a time value (Local Time Base derived from Global Time Base) in

⌋ (SRS\_StbM\_20003, SRS\_StbM\_20013, SRS\_StbM\_20023, SRS\_StbM\_20029)

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-119-0)** ) is set to TRUE, StbM\_GetCurrentTime() shall report to DET the development error

StbM\_Init shall set the static status variable to a value not equal to 0.

*Syntax:* Std\_ReturnType StbM\_GetCurrentTime(

*Parameters (in):* timeBaseId time base reference

*Return value:* Std\_ReturnType E\_OK: successful

STBM\_E\_PARAM, if called with a parameter timeBaseId, which is

standard format.

 within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

function has been called.

0 before any APIs of the StbM are called.

**[SWS\_StbM\_00100]**⌈

⌋ (SRS\_BSW\_00406)

**[SWS\_StbM\_00121]**⌈

⌋ (SRS\_BSW\_00406)

**[SWS\_StbM\_00195]** ⌈

*Service ID[hex]:* 0x07

**[SWS\_StbM\_00196]**⌈

**[SWS\_StbM\_00197]**⌈

or userData.

not configured or

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.1.3.3 StbM\_GetCurrentTime**

*Service name:* StbM\_GetCurrentTime

)

None

73 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-119-0)** ) is set to TRUE, StbM\_GetCurrentTime() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp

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

⌋ (SRS\_StbM\_20003, SRS\_StbM\_20029)

 within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

*Service name:* StbM\_GetCurrentTimeRaw

*Syntax:* Std\_ReturnType StbM\_GetCurrentTimeRaw(

**8.1.3.5 StbM\_GetCurrentTimeRaw**

)

StbM\_UserDataType\* userData

*Parameters (out):* timeStamp Current time stamp that is valid at this time userData User data of the Time Base

*Description:* Returns a time value (Local Time Base derived from Global Time Base) in

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-119-0)** ) is set to TRUE, StbM\_GetCurrentTimeExtended() shall report to DET the development error

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-119-0)** ) is set to TRUE, StbM\_GetCurrentTimeExtended() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp

 StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_TimeStampExtendedType\* timeStamp,

E\_NOT\_OK: failed

**[SWS\_StbM\_00200]** ⌈

*Service ID[hex]:* 0x08

**[SWS\_StbM\_00201]**⌈

**[SWS\_StbM\_00202]**⌈

**[SWS\_StbM\_00205]** ⌈

*Service ID[hex]:* 0x09

*Sync/Async:* Synchronous

or userData.

not configured or

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

74 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

 StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_TimeStampRawType\* timeStampRawPtr

*Reentrancy:* Non Reentrant

None

⌋ (SRS\_StbM\_20013, SRS\_StbM\_20016)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

• is referring to Offset time base

**8.1.3.6 StbM\_GetCurrentTimeDiff**

*Service name:* StbM\_GetCurrentTimeDiff

)

None

⌋ (SRS\_StbM\_20013, SRS\_StbM\_20016)

• is within the reserved value range. ⌋ ( SRS\_BSW\_00386, SRS\_BSW\_00323)

*Parameters (inout):*

**[SWS\_StbM\_00206]**⌈

timeStampRawPtr.

**[SWS\_StbM\_00417]**⌈

• is not configured or

**[SWS\_StbM\_00209]** ⌈

*Service ID[hex]:* 0x0a

**[SWS\_StbM\_00210]**⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (in):* timeBaseId Time Base reference

*Return value:* Std\_ReturnType E\_OK: successful

*Parameters (out):* timeStampRawPtr Current time stamp that is valid at this time

E\_NOT\_OK: failed

*Description:* Returns nanosecond part of the Virtual Local Time of the referenced Time Base.

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-119-0)** ) is set to TRUE, StbM\_GetCurrentTimeRaw() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012](#page-119-0) :** ) is set to TRUE, StbM\_GetCurrentTimeRaw() shall report to DET the development error

> StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_TimeStampRawType givenTimeStamp, StbM\_TimeStampRawType\* timeStampDiffPtr

givenTimeStamp Given time stamp as difference calculation basis

referenced Time Base minus the time given by the parameter givenTimeStamp.

*Parameters (out):* timeStampDiffPtr Time difference of current time stamp that is valid at this time minus given time stamp

E\_NOT\_OK: failed *Description:* Returns time difference of the nanoseconds part of the Virtual Local Time of the

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

*Syntax:* Std\_ReturnType StbM\_GetCurrentTimeDiff(

*Parameters (in):* timeBaseId Time Base reference

*Return value:* Std\_ReturnType E\_OK: successful

75 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-119-0) is set to TRUE, StbM\_GetCurrentTimeDiff() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012](#page-119-0) :** ) is set to TRUE, StbM\_GetCurrentTimeDiff() shall report to DET the development error

> StbM\_SynchronizedTimeBaseType timeBaseId, const StbM\_TimeStampType\* timeStamp, const StbM\_UserDataType\* userData

timeBaseId time base reference timeStamp New time stamp

*Description:* Allows the Customers to set the new global time that has to be valid for the

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-119-0)** ) is set to TRUE, StbM\_SetGlobalTime() shall report to DET the development error

userData New user data (if not NULL)

system, which will be sent to the busses. This function will be used if a Time

E\_NOT\_OK: failed

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

*Syntax:* Std\_ReturnType StbM\_SetGlobalTime(

*Return value:* Std\_ReturnType E\_OK: successful

STBM\_E\_PARAM, if called with a parameter timeBaseId, which is

Master is present in this ECU.

timeStampDiffPtr.

**[SWS\_StbM\_00418]**⌈

• is not configured or

**8.1.3.7 StbM\_SetGlobalTime**

*Service name:* StbM\_SetGlobalTime

)

None

⌋ (SRS\_StbM\_20023, SRS\_StbM\_20026)

 within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**[SWS\_StbM\_00213]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (out):* None

**[SWS\_StbM\_00214]**⌈

**[SWS\_StbM\_00215]**⌈

not configured or

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

• is referring to Offset time base

• is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

76 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-119-0) is set to TRUE, StbM\_SetGlobalTime() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp.

> StbM\_SynchronizedTimeBaseType timeBaseId, const StbM\_TimeStampType\* timeStamp, const StbM\_UserDataType\* userData

timeBaseId time base reference timeStamp New time stamp

*Description:* Allows the Customers to set the Global Time that will be sent to the buses. This

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-119-0) is set to TRUE, StbM\_UpdateGlobalTime() shall report to DET the development error

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-119-0) is set to TRUE, StbM\_UpdateGlobalTime() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp.

function will be used if a Time Master is present in this ECU. Using

UpdateGlobalTime will not lead to an immediate transmission of the Global Time.

userData New user data (if not NULL)

E\_NOT\_OK: failed

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.8 StbM\_UpdateGlobalTime**

*Service name:* StbM\_UpdateGlobalTime

)

None

*Syntax:* Std\_ReturnType StbM\_UpdateGlobalTime(

*Return value:* Std\_ReturnType E\_OK: successful

STBM\_E\_PARAM, if called with a parameter timeBaseId, which is

**[SWS\_StbM\_00385]** ⌈

*Service ID[hex]:* 0x10

*Parameters (out):* None

⌋ (SRS\_StbM\_20026)

**[SWS\_StbM\_00340]**⌈

**[SWS\_StbM\_00341]**⌈

not configured or

**8.1.3.9 StbM\_SetUserData**

*Service name:* StbM\_SetUserData

**[SWS\_StbM\_00218]** ⌈

 within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

77 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

E\_NOT\_OK: failed

*Syntax:* Std\_ReturnType StbM\_SetUserData(

)

None

if called with a parameter timeBaseId, which

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

*Syntax:* Std\_ReturnType StbM\_SetOffset(

*Service ID[hex]:* 0x0c

*Parameters (out):* None

⌋ (SRS\_StbM\_20030)

**[SWS\_StbM\_00219]**⌈

**[SWS\_StbM\_00220]**⌈

**8.1.3.10 StbM\_SetOffset**

*Service name:* StbM\_SetOffset

)

None

**[SWS\_StbM\_00223]** ⌈

*Service ID[hex]:* 0x0d

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

is not configured or

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

StbM\_SynchronizedTimeBaseType timeBaseId,

userData New User Data

*Description:* Allows the Customers to set the new User Data that has to be valid for the system,

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-119-0)** ) is set to TRUE, StbM\_SetUserData() shall report to DET the development error STBM\_E\_PARAM,

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-119-0) is set to TRUE, StbM\_SetUserData() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter userData.

> StbM\_SynchronizedTimeBaseType timeBaseId, const StbM\_TimeStampType\* timeStamp, const StbM\_UserDataType\* userData

timeBaseId time base reference timeStamp New offset time stamp

userData New User Data

*Return value:* Std\_ReturnType E\_OK: successful

const StbM\_UserDataType\* userData

*Parameters (in):* timeBaseId Time Base reference

*Return value:* Std\_ReturnType E\_OK: successful

which will be sent to the busses.

78 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

E\_NOT\_OK: failed

*Description:* Allows the Customers and the Timesync Modules to set the Offset Time and the

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-119-0)** ) is set to TRUE, StbM\_SetOffset() shall report to DET the development error STBM\_E\_PARAM, if

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-119-0) is set to TRUE, StbM\_SetOffset() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp

StbM\_SynchronizedTimeBaseType timeBaseId,

 StbM\_TimeStampType\* timeStamp, StbM\_UserDataType\* userData

*Parameters (in):* timeBaseId Time Base reference

*Return value:* Std\_ReturnType E\_OK: successful

refers to a Synchronized or Pure Local Time Base or

*Parameters (out):* timeStamp Current Offset Time value

userData Current User Data

*Description:* Allows the Timesync Modules to get the current Offset Time and User Data.

E\_NOT\_OK: failed

User Data. ⌋ (SRS\_StbM\_20023, SRS\_StbM\_20028)

called with a parameter timeBaseId, which

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

*Syntax:* Std\_ReturnType StbM\_GetOffset(

refers to a Synchronized or Pure Local Time Base or

**[SWS\_StbM\_00224]**⌈

**[SWS\_StbM\_00225]**⌈

**8.1.3.11 StbM\_GetOffset**

*Service name:* StbM\_GetOffset

)

None

called with a parameter timeBaseId, which

is within the reserved value range.

**[SWS\_StbM\_00228]** ⌈

*Service ID[hex]:* 0x0e

⌋ (SRS\_StbM\_20027)

**[SWS\_StbM\_00229]**⌈

is not configured or

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

or userData.

is not configured or

79 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-119-0) is set to TRUE, StbM\_GetOffset() shall report to DET the development error STBM\_E\_PARAM, if

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-119-0) is set to TRUE, StbM\_GetOffset() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp

> StbM\_SynchronizedTimeBaseType timeBaseId, const StbM\_TimeStampType\* timeStampPtr, const StbM\_UserDataType\* userDataPtr, const StbM\_MeasurementType\* measureDataPtr

timeBaseId Time Base reference timeStampPtr New time stamp

userDataPtr New User Data (if not NULL) measureDataPtr New measurement data

*Description:* Allows the Time Base Provider Modules to forward a new Global Time value to the

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-119-0)** ) is set to TRUE, StbM\_BusSetGlobalTime() shall report to DET the development error

E\_NOT\_OK: failed

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.12 StbM\_BusSetGlobalTime**

*Service name:* StbM\_BusSetGlobalTime

)

None

*Syntax:* Std\_ReturnType StbM\_BusSetGlobalTime(

*Return value:* Std\_ReturnType E\_OK: successful

⌋ (SRS\_StbM\_20014, SRS\_StbM\_20023, SRS\_StbM\_20057)

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

StbM, which has been received from a bus.

**[SWS\_StbM\_00230]**⌈

**[SWS\_StbM\_00233]** ⌈

*Service ID[hex]:* 0x0f

*Parameters (out):* None

**[SWS\_StbM\_00234]**⌈

**[SWS\_StbM\_00235]**⌈

is not configured or

 refers to a Pure Local Time Base ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

*Parameters (in):*

*Parameters (inout):*

**Note:**

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

or userData.

80 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

A parameter timeBaseId within the reserved value range indicates legacy use.

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-119-0) is set to TRUE, StbM\_BusSetGlobalTime() shall report to DET the development error

> StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_RateDeviationType\* rateDeviation

*Parameters (out):* rateDeviation Value of the current rate deviation of a Time Base

*Description:* Returns value of the current rate deviation of a Time Base

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

*Syntax:* Std\_ReturnType StbM\_SetRateCorrection(

E\_NOT\_OK: failed

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-119-0) is set to TRUE, StbM\_GetRateDeviation() shall report to DET the development error

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-119-0) is set to TRUE, StbM\_GetRateDeviation() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

*Syntax:* Std\_ReturnType StbM\_GetRateDeviation(

*Parameters (in):* timeBaseId Time Base reference

*Return value:* Std\_ReturnType E\_OK: successful

 timeStampPtr. measureDataPtr

**[SWS\_StbM\_00378]** ⌈

*Service ID[hex]:* 0x11

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00379]**⌈

**[SWS\_StbM\_00380]**⌈

rateDeviation.

**[SWS\_StbM\_00390]** ⌈

is not configured or

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.14 StbM\_SetRateCorrection**

*Service name:* StbM\_SetRateCorrection

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.13 StbM\_GetRateDeviation**

*Service name:* StbM\_GetRateDeviation

)

None

81 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

 StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_RateDeviationType rateDeviation

rateDeviation Value of the applied rate deviation

*Description:* Allows to set the rate of a Synchronized Time Base (being either a Pure Local

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-119-0) is set to TRUE, StbM\_SetRateCorrection() shall report to DET the development error

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-119-0) is set to TRUE, StbM\_SetRateCorrection() shall report to DET the development error STBM\_E\_SERVICE\_DISABLED, if StbMAllowMasterRateCorrection is set to FALSE for the corresponding Time Base, i.e., it is not allowed to call

E\_NOT\_OK: failed

)

None

*Parameters (in):* timeBaseId Time Base reference

*Return value:* Std\_ReturnType E\_OK: successful

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

Time Base or not).

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

*Service ID[hex]:* 0x12

*Parameters (out):* None

⌋ (SRS\_StbM\_20065)

**[SWS\_StbM\_00391]**⌈

**[SWS\_StbM\_00392]**⌈

is not configured or

StbM\_SetRateCorrection().

**8.1.3.15 StbM\_GetTimeLeap**

*Service name:* StbM\_GetTimeLeap

)

None

*Syntax:* Std\_ReturnType StbM\_GetTimeLeap(

**[SWS\_StbM\_00267]** ⌈

*Service ID[hex]:* 0x13

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

82 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

E\_NOT\_OK: failed

StbM\_SynchronizedTimeBaseType timeBaseId,

StbM\_TimeDiffType\* timeJump

*Parameters (in):* timeBaseId Time Base reference

*Parameters (out):* timeJump Time leap value *Return value:* Std\_ReturnType E\_OK: successful

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-119-0) is set to TRUE, StbM\_GetTimeLeap() shall report to DET the development error STBM\_E\_PARAM,

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-119-0) is set to TRUE, StbM\_GetTimeLeap() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeJump.

> StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_TimeBaseStatusType\* syncTimeBaseStatus, StbM\_TimeBaseStatusType\* offsetTimeBaseStatus

*Parameters (out):* syncTimeBaseStatus Status of the Synchronized Time Base

offsetTimeBaseStatus Status of the Offset Time Base

the Offset Time Base itself and the status of the underlying Synchronized Time

*Description:* Returns the detailed status of the Time Base. For Offset Time Bases the status of

E\_NOT\_OK: failed

*Description:* Returns value of Time Leap.

if called with a parameter timeBaseId, which

 refers to a Pure Local Time Base or is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.16 StbM\_GetTimeBaseStatus**

)

None

Base is returned.

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

*Service name:* StbM\_GetTimeBaseStatus

*Syntax:* Std\_ReturnType StbM\_GetTimeBaseStatus(

*Parameters (in):* timeBaseId Time Base reference

*Return value:* Std\_ReturnType E\_OK: successful

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

⌋ (SRS\_StbM\_20003)

**[SWS\_StbM\_00268]**⌈

**[SWS\_StbM\_00269]**⌈

**[SWS\_StbM\_00263]** ⌈

*Service ID[hex]:* 0x14

⌋ (SRS\_StbM\_20003)

**[SWS\_StbM\_00264]**⌈

is not configured or

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

is not configured or

83 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-119-0)** ) is set to TRUE, StbM\_GetTimeBaseStatus() shall report to DET the development error

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-119-0) is set to TRUE, StbM\_GetTimeBaseStatus() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

StbM\_SynchronizedTimeBaseType timeBaseId,

customerId Status of the Synchronized Time Base

E\_NOT\_OK: failed *Description:* Sets a time value, which the Time Base value is compared against

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-119-0)** ) is set to TRUE, StbM\_StartTimer() shall report to DET the development error STBM\_E\_PARAM, if

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-119-0)** ) is set to TRUE, StbM\_StartTimer() shall report to DET the development error STBM\_E\_PARAM, if

expireTime Time value relative to current Time Base value of the Notification

Customer, when the Timer shall expire

 StbM\_CustomerIdType customerId, const StbM\_TimeStampType\* expireTime

timeBaseId Time Base reference

syncTimeBaseStatus or offsetTimeBaseStatus.

*Syntax:* Std\_ReturnType StbM\_StartTimer(

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**[SWS\_StbM\_00386]**⌈

**8.1.3.17 StbM\_StartTimer**

*Service name:* StbM\_StartTimer

)

None

*Return value:* Std\_ReturnType E\_OK: successful

called with a parameter timeBaseId, which

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

called with a parameter customerId, which is not configured.

**[SWS\_StbM\_00272]** ⌈

*Service ID[hex]:* 0x15

*Parameters (out):* None

⌋ (SRS\_StbM\_20056)

**[SWS\_StbM\_00296]**⌈

**[SWS\_StbM\_00406]**⌈

**[SWS\_StbM\_00298]**⌈

is not configured or

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

84 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-119-0) is set to TRUE, StbM\_StartTimer() shall report to DET the development error

E\_NOT\_OK: Table contains no data or access invalid

STBM\_E\_PARAM\_POINTER, if called with an invalid pointer of parameter

StbM\_SynchronizedTimeBaseType timeBaseId,

*Description:* Accesses to the recorded snapshot data Header of the table belonging to the

The function StbM\_GetSyncTimeRecordHead() shall be pre compile time configurable ON/OFF by the configuration parameter:

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-119-0)** ) is set to TRUE, StbM\_GetSyncTimeRecordHead() shall report to DET the development error

StbM\_SyncRecordTableHeadType\* syncRecordTableHead

expireTime.

**[SWS\_StbM\_00319]** ⌈

*Service ID[hex]:* 0x16

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00320]**⌈

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00394]**⌈

**[SWS\_StbM\_00405]**⌈

syncRecordTableHead.

is not configured or

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.18 StbM\_GetSyncTimeRecordHead**

*Service name:* StbM\_GetSyncTimeRecordHead

)

None

*Syntax:* Std\_ReturnType StbM\_GetSyncTimeRecordHead(

*Parameters (in):* timeBaseId Time Base reference

*Parameters (out):* syncRecordTableHead Header of the table

Synchronized Time Base.

StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-120-0)** ).

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

refers to a Pure Local or a Offset Time Base or

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

*Return value:* Std\_ReturnType E\_OK: Table access done

85 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-119-0) is set to TRUE, GetSyncTimeRecordHead shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with an invalid pointer of parameter

E\_NOT\_OK: Table contains no data or access invalid

**8.1.3.19 StbM\_GetOffsetTimeRecordHead**

*Service name:* StbM\_GetOffsetTimeRecordHead

)

None

*Syntax:* Std\_ReturnType StbM\_GetOffsetTimeRecordHead(

*Parameters (in):* timeBaseId Time Base reference

*Parameters (out):* offsetRecordTableHead Header of the table

Offset Time Base.

configurable ON/OFF by the configuration parameter:

StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-120-0)** ) .

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

refers to a Pure Local or a Synchronized Time Base or

*Syntax:* Std\_ReturnType StbM\_TriggerTimeTransmission(

*Return value:* Std\_ReturnType E\_OK: Table access done

StbM\_SynchronizedTimeBaseType timeBaseId,

*Description:* Accesses to the recorded snapshot data Header of the table belonging to the

The function StbM\_GetOffsetTimeRecordHead() shall be pre compile time

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-119-0) is set to TRUE, StbM\_GetOffsetTimeRecordHead() shall report to DET the development error

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-119-0) is set to TRUE, GetOffsetTimeRecordHead shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with an invalid pointer of parameter

StbM\_OffsetRecordTableHeadType\* offsetRecordTableHead

**[SWS\_StbM\_00325]** ⌈

*Service ID[hex]:* 0x17

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00326]**⌈

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00327]**⌈

**[SWS\_StbM\_00404]**⌈

**[SWS\_StbM\_00346]** ⌈

is not configured or

offsetRecordTableHead.

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.20 StbM\_TriggerTimeTransmission**

*Service name:* StbM\_TriggerTimeTransmission

)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

86 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

StbM\_SynchronizedTimeBaseType timeBaseId

E\_NOT\_OK: Operation not successful

*Service ID[hex]:* 0x1c

*Parameters (out):* None

⌋ (SRS\_StbM\_20064)

**[SWS\_StbM\_00349]**⌈

**[SWS\_StbM\_00347]** ⌈

*Service ID[hex]:* 0x1b

*Parameters (out):* None

⌋ (SRS\_StbM\_20064)

**[SWS\_StbM\_00348]**⌈

is not configured or

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

is not configured or

 refers to a Pure Local Time Base or is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.21 StbM\_GetTimeBaseUpdateCounter**

*Service name:* StbM\_GetTimeBaseUpdateCounter

*Parameters (in):* timeBaseId Time Base reference

 refers to a Pure Local Time Base or is within the reserved value range.

None

)

*Syntax:* uint8 StbM\_GetTimeBaseUpdateCounter(

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

None

*Parameters (in):* timeBaseId Time Base reference

*Return value:* Std\_ReturnType E\_OK: Operation successful

timeBaseUpdateCounter[timeBaseId]

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

*Description:* Called by the <Upper Layer> to force the Timesync Modules to transmit the current Time Base again due to an incremented

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-119-0)** ) is set to TRUE, StbM\_TriggerTimeTransmission() shall report to DET the development error

StbM\_SynchronizedTimeBaseType timeBaseId

*Return value:* uint8 Counter value belonging to the Time Base, that indicates a Time Base update to the Timesync Modules

transmitted immediately in the subsequent <Bus>TSyn\_MainFunction() cycle.

*Description:* Allows the Timesync Modules to detect, whether a Time Base should be

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

87 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-119-0)** ) is set to TRUE, StbM\_GetTimeBaseUpdateCounter() shall report to DET the development error

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

<span id="page-87-1"></span>**8.1.3.22 StbM\_GetMasterConfig**

*Service name:* StbM\_GetMasterConfig

)

None

*Syntax:* Std\_ReturnType StbM\_GetMasterConfig(

*Parameters (in):* timeBaseId Time Base reference

*Return value:* Std\_ReturnType E\_OK: successful

StbM\_SynchronizedTimeBaseType timeBaseId,

*Parameters (out):* masterConfig Indicates, if system wide master functionality is supported

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-119-0)** ) is set to TRUE, StbM\_GetMasterConfig() shall report to DET the development error

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-119-0)** ) is set to TRUE, StbM\_GetMasterConfig() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

for a given Time Base is available or not.

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

E\_NOT\_OK: failed *Description:* Indicates if the functionality for a system wide master (e.g. StbM\_SetGlobalTime)

StbM\_MasterConfigType\* masterConfig

**[SWS\_StbM\_91002]** ⌈

*Service ID[hex]:* 0x1d

⌋ (SRS\_StbM\_20023)

**[SWS\_StbM\_00415]**⌈

**[SWS\_StbM\_00416]**⌈

masterConfig.

is not configured or

**8.1.4 Scheduled functions**

**8.1.4.1 StbM\_MainFunction**

*Service name:* StbM\_MainFunction

)

*Syntax:* void StbM\_MainFunction( void

**[SWS\_StbM\_00057]** ⌈

 is within the reserved value range. ⌋( SRS\_BSW\_00386, SRS\_BSW\_00323)

<span id="page-87-0"></span>⌋( SRS\_BSW\_00386, SRS\_BSW\_00323)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

88 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description:* This function will be called cyclically by a task body provided by the BSW

The frequency of invocations of StbM\_MainFunction is determined by the

If OS is configured as triggered customer, the function StbM\_MainFunction shall

This is a list of functions provided for other modules. The function prototypes of the

It will invoke the triggered customers and synchronize the referenced OS

*Service ID[hex]:* 0x04

**[SWS\_StbM\_00407]**⌈

⌋ (SRS\_BSW\_00172)

**[SWS\_StbM\_00107]**⌈

**8.1.5 Callback Functions**

**8.1.5.1 StbM\_TimerCallback**

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* StbM\_TimerCallback

)

None

*Syntax:* void StbM\_TimerCallback( void

**[SWS\_StbM\_00257]** ⌈

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

<span id="page-88-1"></span>⌋ (SRS\_StbM\_20056)

**8.1.6 Expected Interfaces**

**8.1.6.1 Mandatory Interfaces**

the Synchronized Time-Base Manager.

*Parameters (inout):*

Schedule.

⌋ (SRS\_BSW\_00172, SRS\_BSW\_00373)

ScheduleTables.

configuration parameter StbMMainFunctionPeriod.

callback functions shall be provided in the file StbM\_Cbk.h

synchronize the referenced OS ScheduleTable.

<span id="page-88-0"></span>⌋ (SRS\_StbM\_20002, SRS\_BSW\_00333)

89 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

This chapter defines all interfaces which are required to fulfill the core functionality of

*Description:* Notifies the StbM, that the GPT timer, which is used to trigger the StbM\_TimeNotificationCallback has expired.

In this chapter all interfaces required from other modules are listed.

of the HW. Is the HW resolution is lower than the Eth\_TimeStampType

the hardware timer ticks if counter is driven by hardware or the software

resolution resp. range, the remaining bits will be filled with 0.

**[SWS\_StbM\_00058]** ⌈

**[SWS\_StbM\_00059]** ⌈

**8.1.6.2 Optional Interfaces**

*API function Description*

⌋ (SRS\_BSW\_00301, SRS\_BSW\_00339)

of the Synchronized Time-Base Manager.

⌋ (SRS\_BSW\_00301, SRS\_BSW\_00339)

**8.1.6.3 Configurable Interfaces**

**[SWS\_StbM\_00322]** ⌈

**8.1.6.3.1 SyncTimeRecordBlockCallback**

)

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* SyncTimeRecordBlockCallback<TimeBase>

syncRecordTableBlock

*Parameters (in):* syncRecordTableBlock Block of the table

*API function Description*

Det\_ReportError Service to report development errors.

This chapter defines all interfaces which are required to fulfill an optional functionality

EthIf\_GetCurrentTime Returns a time value out of the HW registers according to the capability

GetCounterValue This service reads the current count value of a counter (returning either

GetElapsedValue This service gets the number of ticks between the current tick value and

GetScheduleTableStatus This service queries the state of a schedule table (also with respect to

StartScheduleTableAbs This service starts the processing of a schedule table at an absolute value "Start" on the underlying counter. StartScheduleTableRel This service starts the processing of a schedule table at "Offset" relative to the "Now" value on the underlying counter.

StopScheduleTable This service cancels the processing of a schedule table immediately at any point while the schedule table is running. SyncScheduleTable This service provides the schedule table with a synchronization count

NextScheduleTable This service switches the processing from one schedule table to another

ticks when user drives counter).

a previously read tick value.

synchronization).

schedule table.

synchronously.

SetScheduletableAsync This service stops synchronization of a schedule table.

StartScheduleTableSynchron This service starts an explicitly synchronized schedule table

and start synchronization.

90 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Syntax:* Std\_ReturnType SyncTimeRecordBlockCallback<TimeBase>( const StbM\_SyncRecordTableBlockType\*

E\_NOT\_OK: Table contains no data or access

E\_NOT\_OK: Table contains no data or access

Std\_ReturnType E\_OK: Table access done

The function SyncTimeRecordBlockCallback<timeBaseId>()shall be set by the parameter StbMSyncTimeRecordBlockCallback (**[ECUC\\_StbM\\_00060 :](#page-133-1)** ).

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-119-0)** ) is set to TRUE, SyncTimeRecordBlockCallback shall report to DET the development error

*Syntax:* Std\_ReturnType OffsetTimeRecordBlockCallback<TimeBase>( const StbM\_OffsetRecordTableBlockType\*

Std\_ReturnType E\_OK: Table access done

The function OffsetTimeRecordBlockCallback<timeBaseId> shall set by the parameter StbMOffsetTimeRecordBlockCallback (**[ECUC\\_StbM\\_00061 :](#page-133-2)** ).

*Description:* Provides a recorded snapshot data block of the measurement data table

invalid

STBM\_E\_PARAM\_POINTER, if called with an invalid pointer of parameter

*Description:* Provides a recorded snapshot data block of the measurement data table

belonging to the Synchronized Time Base.

invalid

*Parameters (inout):*

*Return value:*

*Parameters (out):* None

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00323]**⌈

⌋ (SRS\_StbM\_20057)

syncRecordTableBlock.

**[SWS\_StbM\_00328]** ⌈

*Parameters (out):* None

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00329]**⌈

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00402]{OBSOLETE}**⌈

*Parameters (inout):*

*Return value:*

**[SWS\_StbM\_00403]{OBSOLETE}**⌈

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

*Service name:* OffsetTimeRecordBlockCallback<TimeBase>

offsetRecordTableBlock

*Parameters (in):* offsetRecordTableBlock Block of the table

belonging to the Offset Time Base.

**8.1.6.3.2 OffsetTimeRecordBlockCallback**

)

None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

None

91 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-119-0)** ) is set to TRUE, OffsetTimeRecordBlockCallback shall report to DET the development error

STBM\_E\_PARAM\_POINTER, if called with an invalid pointer of parameter

*Syntax:* Std\_ReturnType StatusNotificationCallback<TimeBase>(

events

which is enabled by the notification mask

The status notification callback function shall be set by the parameter StbMStatusNotificationCallback (**[ECUC\\_StbM\\_00046 :](#page-123-0)** ).

is no callback configured in StbM which belongs to a SW-C.

*Service name:* <Customer>\_TimeNotificationCallback<TimeBase>

**8.1.6.3.4 <Customer>\_TimeNotificationCallback**

*Syntax:* Std\_ReturnType

)

None

*Return value:* Std\_ReturnType E\_OK: successful

StbM\_TimeBaseNotificationType eventNotification

*Parameters (in):* eventNotification Holds the notification bits for the different Time Base related

E\_NOT\_OK: failed *Description:* The callback notifies the customers, when a <TimeBase> related event occurs,

**Note:** The event notification callback might be called in interrupt context only, if there

<Customer>\_TimeNotificationCallback<TimeBase>(

StbM\_TimeDiffType deviationTime

set by StbM\_StartTimer for the <TimeBase>

⌋ (SRS\_StbM\_20001, SRS\_StbM\_20054, SRS\_BSW\_00457, SRS\_BSW\_00360,

offsetRecordTableBlock.

**8.1.6.3.3 StatusNotificationCallback**

)

None

**[SWS\_StbM\_00285]** ⌈

*Service ID[hex]:* 0x19

*Parameters (out):* None

SRS\_BSW\_00333)

**[SWS\_StbM\_00299]**⌈

⌋ (SRS\_StbM\_20054)

**[SWS\_StbM\_00273]** ⌈

*Service ID[hex]:* 0x18

*Parameters (out):* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

*Service name:* StatusNotificationCallback<TimeBase>

*Return value:* Std\_ReturnType E\_OK: successful

92 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

E\_NOT\_OK: failed *Description:* This callback notifies the <Customer>, when a Time Base reaches the time value

*Parameters (in):* deviationTime Difference time value when callback is called by StbM.

⌋ (SRS\_StbM\_20056, SRS\_BSW\_00457 , SRS\_BSW\_00360, SRS\_BSW\_00333)

This chapter defines the AUTOSAR Interfaces and Ports of the AUTOSAR Service

The interfaces and ports described here will be visible on the VFB and are used to generate the RTE between application software components and the Synchronized

The event notification callback function shall be set by the parameter

Kind ProvidedPort Interface GlobalTime\_Master\_{Name}

Type StbM\_SynchronizedTimeBaseType

== TRUE ) ||({ecuc(StbM/StbMSynchronizedTimeBase/

Kind ProvidedPort Interface GlobalTime\_Slave\_{Name}

Value {ecuc(StbM/StbMSynchronizedTimeBase/

StbMSynchronizedTimeBaseIdentifier.value)}

(({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)}

StbMAllowSystemWideGlobalTimeMaster)} == TRUE ))&&({ecuc(StbM/ StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 128)

Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

⌋ (SRS\_StbM\_20003, SRS\_StbM\_20010, SRS\_StbM\_20023, SRS\_StbM\_20026,

StbMTimeNotificationCallback (**[ECUC\\_StbM\\_00064 :](#page-136-1)** .)

**[SWS\_StbM\_00274]**⌈

⌋ (SRS\_StbM\_20056)

<span id="page-92-1"></span>Time-Base Manager.

**8.2.1 Provided Ports**

**[SWS\_StbM\_00244]** ⌈

Description --

Port Defined Argument Value(s)

Variation

**8.2.1.1 GlobalTime\_Master**

Name GlobalTime\_Master\_{Name}

SRS\_StbM\_20028, SRS\_StbM\_20030)

Name GlobalTime\_Slave\_{Name}

**8.2.1.2 GlobalTime\_Slave**

**[SWS\_StbM\_00248]** ⌈

Description --

<span id="page-92-0"></span>**8.2 Service Interfaces**

"Synchronized Time-base Manager" (StbM).

93 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Type StbM\_SynchronizedTimeBaseType

Variation Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

⌋ (SRS\_StbM\_20003, SRS\_StbM\_20010, SRS\_StbM\_20029)

Kind ProvidedPort Interface StatusNotification

Kind ProvidedPort Interface StartTimer

Type StbM\_CustomerIdType

{ecuc(StbM/StbMSynchronizedTimeBase/ StbMSynchronizedTimeBaseIdentifier)} < 128

StbMNotificationCustomer.SHORT-NAME)}

Type StbM\_SynchronizedTimeBaseType

Value {ecuc(StbM/StbMSynchronizedTimeBase/

Value {ecuc(StbM/StbMSynchronizedTimeBase/

Customer = {ecuc(StbM/StbMSynchronizedTimeBase/

StbMSynchronizedTimeBaseIdentifier.value)}

TimeBase = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

StbMNotificationCustomer/StbMNotificationCustomerId.value)}

Variation ({ecuc(StbM/StbMSynchronizedTimeBase/StbMStatusNotificationCallback)} != NULL) TBName = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

Value {ecuc(StbM/StbMSynchronizedTimeBase/

StbMSynchronizedTimeBaseIdentifier.value)}

Port Defined Argument Value(s)

**8.2.1.3 GlobalTime\_StatusEvent**

Name GlobalTime\_StatusEvent\_{TBName}

⌋ (SRS\_StbM\_20010, SRS\_StbM\_20054)

Name StartTimer\_{TimeBase}\_{Customer}

**[SWS\_StbM\_00290]** ⌈

Description --

**8.2.1.4 StartTimer**

**[SWS\_StbM\_91004]** ⌈

Description --

Port Defined Argument Value(s)

Variation

⌋ (SRS\_StbM\_20056)

94 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-94-0"></span>**8.2.2 Required Ports**

**[SWS\_StbM\_00276]** ⌈

Description --

Variation

**8.2.2.1 GlobalTime\_TimeEvent**

NAME)}

⌋ (SRS\_StbM\_20010, SRS\_StbM\_20056)

Name MeasurementNotification\_{TBName}

**8.2.2.2 GlobalTime\_Measurement**

**8.2.3 Sender-Receiver Interfaces**

Comment Notification about a Time Base related status change

**[SWS\_StbM\_00387]** ⌈

<span id="page-94-1"></span>⌋ (SRS\_StbM\_20057)

**8.2.3.1 StatusNotification**

Name StatusNotification

128

eventNotification

**[SWS\_StbM\_00286]** ⌈

IsService false

Data Elements

Description --

Variation

Name GlobalTime\_TimeEvent\_{TBName}\_{CName}

StbMTimeNotificationCallback)}!=NULL)

Kind RequiredPort Interface TimeNotification

({ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationCustomer/

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

Kind RequiredPort Interface MeasurementNotification\_{TB\_Name}

CName={ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationCustomer.SHORT-

({ecuc(StbM/StbMGeneral/StbMTimeRecordingSupport)} == True) &&({ecuc(StbM/

StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 32) TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

95 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Type StbM\_TimeBaseNotificationType

Variation {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} <

(({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} ==

StbMAllowSystemWideGlobalTimeMaster)} == TRUE ))&& ({ecuc(StbM/ StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 128)

Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

Comments Indicates in postbuild use case, if the StbM is actually configured as system wide

Comment --

Variation --

E\_OK Operation successful

E\_NOT\_OK Operation failed

Direction OUT

Variation {ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTimeMaster)}

Type StbM\_MasterConfigType

TRUE ) || ({ecuc(StbM/StbMSynchronizedTimeBase/

Variation --

⌋ (SRS\_StbM\_20010, SRS\_StbM\_20054)

<span id="page-95-0"></span>**8.2.4 Client-Server-Interfaces**

Name GlobalTime\_Master\_{Name}

0 E\_OK

1 E\_NOT\_OK

**8.2.4.1 GlobalTime\_Master**

**[SWS\_StbM\_00240]** ⌈

Comment --

Variation

Possible Errors

Operations

Possible Errors

SetGlobalTime

Comments

GetMasterConfig

master

!= NULL

Parameters masterConfig

IsService true

96 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Allows the Customers to set the Global Time that will be sent to the buses and modify HW registers behind the providers, if supported. This function will be used if a Time Master is present in this ECU. Using SetGlobalTimecan lead to an immediate

transmission of the Global Time.

Comment --

Variation --

Direction IN

Comment --

Variation --

Direction IN

Comments Allows the Customers and the Timesync Modules to set the Offset Time.

Comment --

Variation --

Direction IN

Comment --

Variation --

Direction IN

E\_OK Operation successful

E\_NOT\_OK Operation failed

E\_OK Operation successful

E\_NOT\_OK Operation failed

Type StbM\_TimeStampType

Type StbM\_UserDataType

{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} > 15 &&{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} <

Type StbM\_TimeStampType

Type StbM\_UserDataType

Variation --

timeStamp

userData

Parameters

Possible Errors

SetOffset

Variation

Parameters

Possible Errors

SetRateCorrection

32

timeStamp

userData

Base or not).

97 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Comments Allows to set the rate of a Synchronized Time Base (being either a Pure Local Time

Comment Value of the applied rate deviation

Type StbM\_RateDeviationType

Variation --

Direction IN

Comments Allows the Customers to set the User Data that will be sent to the buses.

Variation --

Direction IN

Comments Allows the Customers to force the Timesync Modules to transmit the current Time

Variation {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 32

Allows the Customers to set the Global Time that will be sent to the buses and modify HW registers behind the providers, if supported. This function will be used if a Time

Using UpdateGlobalTime will not lead to an immediate transmission of the Global

Base due to an incremented timeBaseUpdateCounter

Comment New user data

Type StbM\_UserDataType

E\_OK Operation successful

E\_OK Operation successful

E\_OK Operation successful

E\_NOT\_OK Operation failed

Master is present in this ECU.

Parameters timeStamp Comment --

E\_NOT\_OK Operation failed

E\_NOT\_OK Operation failed

Variation --

Possible Errors

SetUserData

Variation --

Possible Errors

Possible Errors

Comments

Variation --

UpdateGlobalTime

Time.

Parameters userData

TriggerTimeTransmission

Parameters rateDeviation

98 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Type StbM\_TimeStampType

Type StbM\_UserDataType

{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} <

Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

Comments Returns a time value (Local Time Base derived from Global Time Base) in standard

Comment --

Variation --

Direction OUT

Type StbM\_TimeStampType

Variation --

Direction IN

Comment --

Variation --

Direction IN

⌋ (SRS\_StbM\_20003, SRS\_StbM\_20010, SRS\_StbM\_20026, SRS\_StbM\_20028,

E\_OK Operation successful

E\_NOT\_OK Operation failed

userData

SRS\_StbM\_20030, SRS\_StbM\_20064)

Name GlobalTime\_Slave\_{Name}

128

format.

timeStamp

0 E\_OK

1 E\_NOT\_OK

**8.2.4.2 GlobalTime\_Slave**

**[SWS\_StbM\_00247]** ⌈

Comment --

Variation

Possible Errors

Operations

GetCurrentTime

Variation --

Parameters

IsService true

Possible Errors

99 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

userData Comment --

Type StbM\_UserDataType

Type StbM\_TimeStampExtendedType

Type StbM\_UserDataType

Variation --

Comments Returns a time value (Local Time Base derived from Global Time Base) in extended

Comment --

Variation --

Comment --

Variation --

Comments Reads the header of the table with recorded measurement data belonging to the Offset

{ecuc(StbM/StbMGeneral/StbMTimeRecordingSupport)} == True &&{ecuc(StbM/ StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} > 15

&&{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} <

Comment Header of the table

Type StbM\_OffsetRecordTableHeadType

Direction OUT

Direction OUT

E\_OK Operation successful

Variation {ecuc(StbM/StbMGeneral/StbMGetCurrentTimeExtendedAvailable)}

E\_OK Operation successful

E\_NOT\_OK Operation failed

E\_NOT\_OK Operation failed

Possible Errors

Parameters

Possible Errors

Variation

GetCurrentTimeExtended

format.

timeStamp

userData

GetOffsetTimeRecordHead

32

Parameters offsetRecordTableHead

Possible E\_OK Operation successful

Time Base

Direction OUT

100 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Variation --

Direction OUT

Comment Value of the current rate deviation of a Time

Base

Comment Header of the table

Type StbM\_SyncRecordTableHeadType

Comment Status of the Synchronized Time Base

Type StbM\_TimeBaseStatusType

Variation --

Comments Reads the header of the table with recorded measurement data belonging to the

Variation ({ecuc(StbM/StbMGeneral/StbMTimeRecordingSupport)} == True) &&({ecuc(StbM/ StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16)

Variation --

E\_OK Record head read successfully.

E\_NOT\_OK Read access to record head failed.

Direction OUT

Returns detailed status information for a Synchronized Time Base and, if called for an Offset Time Base, for the Offset Time Base and the underlying Synchronized Time

Direction OUT

Type StbM\_RateDeviationType

Errors E\_NOT\_OK Operation failed

Comments Returns value of the current rate deviation of a Time Base

E\_OK Operation successful

E\_NOT\_OK Operation failed

Synchronized Time Base

GetRateDeviation

Variation --

Possible Errors

Possible Errors

Comments

Variation --

GetTimeBaseStatus

Parameters rateDeviation

GetSyncTimeRecordHead

Parameters syncRecordTableHead

Base

Parameters syncTimeBaseStatus

101 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Variation --

Comment Status of the Offset Time Base.

Type StbM\_TimeBaseStatusType

Direction OUT

Variation --

Variation {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 32

Variation --

⌋ (SRS\_StbM\_20003, SRS\_StbM\_20010, SRS\_StbM\_20029, SRS\_StbM\_20056,

Direction OUT

Comment Time leap value

Type StbM\_TimeDiffType

E\_OK Operation successful

E\_OK Operation successful

E\_NOT\_OK Operation failed

Comment Interface, which starts a timer for a Time Base

0 E\_OK

1 E\_NOT\_OK

E\_NOT\_OK Operation failed

Direction OUT

offsetTimeBaseStatus

Comments Returns value of time leap.

Possible Errors

GetTimeLeap

Possible Errors

Parameters timeJump

SRS\_StbM\_20057)

**8.2.4.3 StartTimer**

IsService true

Possible Errors

Operations

StartTimer

128

**[SWS\_StbM\_00409]** ⌈ Name StartTimer

102 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Variation {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} <

Comments Starts a StbM internal timer, which expires at the given expireTime and which triggers

Comment --

Variation --

Direction IN

Comment Notification, which indicates, that the timer has expired, which has been set by

Comments Notification, which indicates, that the timer has expired, which has been set by

Comment --

Variation --

Direction IN

Type StbM\_TimeDiffType

Variation {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} <

E\_OK Operation successful

E\_NOT\_OK Operation failed

Type StbM\_TimeStampType

a time notification callback.

Variation --

Possible Errors

Parameters expireTime

⌋ (SRS\_StbM\_20056)

**8.2.4.4 TimeNotification**

Name TimeNotification

StartTimer

0 E\_OK

StbM\_StartTimer

1 E\_NOT\_OK

128

**[SWS\_StbM\_00275]** ⌈

IsService true

Possible Errors

Operations

NotifyTime

Possible Errors

Variation --

Parameters deviationTime

103 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

E\_OK Operation successful

E\_NOT\_OK Operation failed

⌋ (SRS\_StbM\_20010, SRS\_StbM\_20056)

Name MeasurementNotification\_{TB\_Name}

0 E\_OK

1 E\_NOT\_OK

the Time Base.

Comment Notifies about the availability of a new recorded measurement data block belonging to

Comments Provides to the recorded snapshot data Block of the table belonging to the Offset Time

Variation --

Direction IN

E\_NOT\_OK Measurement data access failed

E\_OK Measurement data access completed successfully

{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} > 15 &&{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} <

Comment Header of the table

Type StbM\_OffsetRecordTableBlockType

(ecuc(StbM/StbMGeneral/StbMTimeRecordingSupport)} == True) &&({ecuc(StbM/ StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 32) TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

**8.2.4.5 MeasurementNotification**

**[SWS\_StbM\_00339]** ⌈

IsService true

Variation

Possible Errors

Operations

Variation

Possible Errors

SetOffsetTimeRecordTable

Base.

32

SetSyncTimeRecordTable

Parameters offsetRecordTableBlock

Time Base.

Parameters syncRecordTableBlock

104 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Comments Provides the recorded snapshot data Block of the table belonging to the Synchronized

Variation {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16

Comment Block of the table

Type StbM\_SyncRecordTableBlockType

Variation --

Direction IN

E\_NOT\_OK Measurement data access failed

interfaces for accessing the Synchronized Time-Base Manager service.

into the implementation header StbM.h. The implementation header defines

This chapter specifies the data types which will be used for the service port

These data types are included via the application types header Rte\_StbM\_Type.h

additionally those data types, which are listed in chapter [8.1.2,](#page-70-0) if not included by the

Description Variables of this type are used to represent the kind of synchronized time-base.

⌋ (SRS\_BSW\_00305, SRS\_StbM\_20003, SRS\_StbM\_20002, SRS\_StbM\_20010)

Range 0..2^16-1 --

Kind Name Mask Description

bit TIMEOUT 0x01 Bit 0 (LSB):

E\_OK Measurement data access completed successfully

Possible Errors

<span id="page-104-0"></span>⌋ (SRS\_StbM\_20057)

application types header.

**[SWS\_StbM\_00142]** ⌈

Kind Type

Derived from uint16

Variation --

**[SWS\_StbM\_00239]** ⌈

Kind Bitfield

from uint8

Derived

Elements

**8.2.5 Implementation Data Types**

**8.2.5.1 StbM\_SynchronizedTimeBaseType**

Name StbM\_SynchronizedTimeBaseType

**8.2.5.2 StbM\_TimeBaseStatusType**

Name StbM\_TimeBaseStatusType

105 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

0x00: No Timeout on receiving

Synchronisation Messages 0x01: Timeout on receiving Synchronisation Messages

Global Time Master

Time Master

bit Reserved 0x02 Bit 1: Always 0 (reserved for future usage)

Bit 2

Bit 3

time

Bit 4

Bit 5

bit SYNC\_TO\_GATEWAY 0x04

bit GLOBAL\_TIME\_BASE 0x08

bit TIMELEAP\_FUTURE 0x10

bit TIMELEAP\_PAST 0x20

the GLOBAL\_TIME\_BASE bit is set.

Bit 6 and 7 are always 0 (reserved for future usage)

Variables of this type are used to express if and how a Local Time Base is

although not every combination is possible, i.e. any of the bits TIMEOUT,

synchronized to the Global Time Master. The type is a bitfield of individual status bits,

TIMELEAP\_FUTURE, TIMELEAP\_PAST and SYNC\_TO\_GATEWAY can only be set if

Description

⌋ (SRS\_StbM\_20025)

**[SWS\_StbM\_00241]** ⌈

Kind Structure

Elements

**8.2.5.3 StbM\_TimeStampType**

Name StbM\_TimeStampType

106 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

timeBaseStatus StbM\_TimeBaseStatusType Status of the Time Base

seconds uint32 32 bit LSB of the 48 bits

nanoseconds uint32 Nanoseconds part of the time

AUTOSAR CP Release 4.3.1

0x00: Local Time Base is synchronous to

0x04: Local Time Base updates are based on a Time Gateway below the Global

0x00: Local Time Base is based on Local Time Base reference clock only (never synchronized with Global Time Base) 0x08: Local Time Base was at least synchronized with Global Time Base one

0x00: No leap into the future within the

0x10: Leap into the future within the received time for Time Base exceeds a

0x00: No leap into the past within the

received time for Time Base

received time for Time Base 0x20: Leap into the past within the received time for Time Base exceeds a

configured threshold

configured threshold

secondsHi uint16 16 bit MSB of the 48 bits

absolute calendar time. The absolute time starts from 1970-01-01. 0 to 281474976710655s == 3257812230d [0xFFFF FFFF FFFF]

invalid value in nanoseconds: [0x3B9A CA00] to [0x3FFF FFFF]

**Note:** Start of absolute time (1970-01-01) is according to [\[17\],](#page-20-2) Annex C/C1 (refer to

Variables of this type are used for expressing time stamps including relative time and

timeBaseStatus StbM\_TimeBaseStatusType Status of the Time Base

nanoseconds uint32 Nanoseconds part of the

seconds uint64 48 bit Seconds part of the

Description Variables of this type are used for expressing time stamps including relative time and absolute calendar time. The absolute time starts from 1970-01-01.

**Note**: Start of absolute time (1970-01-01) is according to [\[17\],](#page-20-2) Annex C/C1 (refer to

time

time

Description

Variation --

⌋ (SRS\_StbM\_20012)

**[SWS\_StbM\_00242]** ⌈

Kind Structure

Elements

Variation --

⌋ (SRS\_StbM\_20012)

**8.2.5.5 StbM\_TimeDiffType**

Name StbM\_TimeDiffType

**[SWS\_StbM\_00300]** ⌈

Kind Type

Derived sint32

0 to 999999999ns [0x3B9A C9FF]

parameter "approximate epoch" for PTP)

**8.2.5.4 StbM\_TimeStampExtendedType**

Name StbM\_TimeStampExtendedType

<span id="page-106-0"></span>parameter "approximate epoch" for PTP)

Bit 30 and 31 reserved, default: 0

107 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

Seconds part of the time

Seconds part of the time

(-2147483647 .. 2147483647)

(-32000..32000)

Description Variables of this type are used to express time differences / offsets as signed values in

from

Variation --

⌋ (SRS\_StbM\_20056)

**[SWS\_StbM\_00301]** ⌈

Kind Type

Derived from sint16

Variation --

⌋ (SRS\_StbM\_20056)

**[SWS\_StbM\_00243]** ⌈

Variation --

Elements

Kind Structure

**8.2.5.7 StbM\_UserDataType**

Name StbM\_UserDataType

Description Current user data of the Time Base

⌋ (SRS\_StbM\_20029, SRS\_StbM\_20030)

in nanoseconds

**8.2.5.6 StbM\_RateDeviationType**

Name StbM\_RateDeviationType

Range -2147483647..2147483647 nanoseconds

Description Variables of this type are used to express a rate deviation in ppm.

Range -32000..32000 parts per million

108 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

userDataLength uint8 User Data Length in bytes

userByte0 uint8 User Byte 0

userByte1 uint8 User Byte 1

userByte2 uint8 User Byte 2

**8.2.5.8 StbM\_CustomerIdType**

Name StbM\_CustomerIdType

**8.2.5.9 StbM\_TimeBaseNotificationType**

Name StbM\_TimeBaseNotificationType

Description unique identifier of a notification customer

Range 0..255 (0x00..0xFF)

⌋ (SRS\_StbM\_20010, SRS\_StbM\_20054, SRS\_StbM\_20056)

**[SWS\_StbM\_00288]** ⌈

Kind Type

Derived from uint16

Variation --

**[SWS\_StbM\_00287]** ⌈

Kind Bitfield

from uint32

Derived

Elements

109 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Kind Name Mask Description

bit EV\_GLOBAL\_TIME 0x01

bit EV\_TIMEOUT\_OCCURRED 0x02

bit EV\_TIMEOUT\_REMOVED 0x04

bit EV\_TIMELEAP\_FUTURE 0x08

bit EV\_TIMELEAP\_FUTURE\_REMOVED 0x10

AUTOSAR CP Release 4.3.1

Bit 0 (LSB):

Bit 1:

Bit 2

Bit 3

Bit 4

from 0 to 1 0: otherwise

from 1 to 0 0: otherwise

from 0 to 1 0: otherwise

1: TIMEOUT bit in

1: TIMEOUT bit in

0: synchronization to global time master not changed 1: GLOBAL\_TIME\_BASE in StbM\_TimeBaseStatusType has changed from 0 to 1

timeBaseStatus has changed

timeBaseStatus has changed

1: TIMELEAP\_FUTURE bit in timeBaseStatus has changed

1: TIMELEAP\_FUTURE bit in timeBaseStatus has changed

bit EV\_TIMELEAP\_PAST 0x20

bit EV\_TIMELEAP\_PAST\_REMOVED 0x40

bit EV\_SYNC\_TO\_SUBDOMAIN 0x80

bit EV\_SYNC\_TO\_GLOBAL\_MASTER 0x100

bit EV\_RESYNC 0x0200

bit EV\_RATECORRECTION 0x0400

subset of events for which an interrupt request shall be raised.

Description

**[SWS\_StbM\_00331]** ⌈

Kind Structure

⌋ (SRS\_StbM\_20010, SRS\_StbM\_20054)

**8.2.5.10 StbM\_SyncRecordTableHeadType**

Name StbM\_SyncRecordTableHeadType

110 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Elements SynchronizedTimeDomain uint8 Time Domain 0..15

The StbM\_TimeBaseNotificationType type defines a number of global time related events. The type definition is used for storing the events in the status variable

NotificationEvents and for setting the mask variable NotificationMask which defines a

AUTOSAR CP Release 4.3.1

1: TIMELEAP\_PAST bit in timeBaseStatus has changed

1: TIMELEAP\_PAST bit in timeBaseStatus has changed

1: SYNC\_TO\_GATEWAY bit in timeBaseStatus has changed from 0 to 1

1: SYNC\_TO\_GATEWAY bit of Time Domain changes

1: A synchronization of the local time to the valid Global Time value has occured 0: No resynchronization

1: a valid rate correction has been calculated (not beyond

0: No rate correction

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

HWfrequency uint32 HW Frequency in Hz

HWprescaler uint32 Prescaler value

Description Synchronized Time Base Record Table Header

**8.2.5.11 StbM\_SyncRecordTableBlockType**

Name StbM\_SyncRecordTableBlockType

GlbSeconds uint32

GlbNanoSeconds uint32

HWcounter uint32

LocSeconds uint32

LocNanoSeconds uint32

Description Synchronized Time Base Record Table Block

TimeBaseStatus StbM\_TimeBaseStatusType

Variation --

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00332]** ⌈

Kind Structure

Elements

Variation --

⌋ (SRS\_StbM\_20057)

111 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

Seconds of the Local Time Base directly after synchronization with the

Nanoseconds of the Local Time Base directly after synchronization

Time Base Status of the Local Time Base directly after synchronization

HW counter reference value directly after synchronization with the Global

after rate deviation measurement

Seconds of the Local Time Base directly before synchronization with

Nanoseconds of the Local Time Base directly before synchronization

with the Global Time Base

the Global Time Base

nanoseconds

with the Global Time Base

with the Global Time Base

Global Time Base

Time Base

RateDeviation StbM\_RateDeviationType Calculated Rate Deviation directly

PathDelay uint32 Current propagation delay in

**8.2.5.12 StbM\_OffsetRecordTableHeadType**

Name StbM\_OffsetRecordTableHeadType

Description Offset Time Base Record Table Header

**8.2.5.13 StbM\_OffsetRecordTableBlockType**

TimeBaseStatus StbM\_TimeBaseStatusType

Name StbM\_OffsetRecordTableBlockType

Description Offset Time Base Record Table Block

**8.2.5.14 StbM\_MasterConfigType**

Base is available or not.

Name StbM\_MasterConfigType

Elements OffsetTimeDomain uint8 Time Domain 16..31

GlbSeconds uint32 Seconds of the Offset Time Base

GlbNanoSeconds uint32 Nanoseconds of the Offset Time

Base

Time Base Status of the Local Time Base directly after synchronization

Wide Master

with the Global Time Base

**[SWS\_StbM\_00333]** ⌈

Variation -- ⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_00334]** ⌈

Kind Structure

Elements

Variation --

⌋ (SRS\_StbM\_20057)

**[SWS\_StbM\_91001]** ⌈

Kind Type

from uint8

Derived

Kind Structure

112 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Range STBM\_ SYSTEM\_WIDE\_MASTER\_DISABLED 0x00 not configured as System

Description This type indicates if an ECU is configured for a system wide master for a given Time

STBM\_SYSTEM\_WIDE\_MASTER\_ENABLED 0x01 configured as System

Variation --

⌋ (SRS\_StbM\_20023)

113 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

Wide Master

<span id="page-113-0"></span>**9 Sequence diagrams**

Synchronized Time-Base Manager.

«module» EcuM

**Figure 15: StbM schedule table synchronization sequence**

**9.1 StbM\_Init** 

<span id="page-113-1"></span>to ease understanding of the specification.

The sequence diagrams in this chapter show the basic operations of the

Please note that the sequence diagrams are an extension for illustrational purposes

StbM\_Init()

StbM\_Init()

114 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

«module» StbM

<span id="page-114-0"></span>**9.2 Immediate Time Synchronisation**

115 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

StbM\_UserDataType\*, const StbM\_MeasurementType\*)

<Bus>TSyn\_MainFunction()

[timeBaseUpdateCounter[timeBaseId]++ changed]:

(syncTimeBaseStatusPtr | offsetTimeBaseStatusPtr) &= 0x08

<BusTSyn> specific calculations

[GLOBAL\_TIME\_BASE was set once]:

TransmitMessage()

«module» :StbM <UpperLayer> <Bus>TSyn

StbM\_SetGlobalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, const StbM\_TimeStampType\*, const StbM\_UserDataType\*)

timeBaseUpdateCounter[timeBaseId]++

timeBaseUpdateCounter[timeBaseId]++

StbM\_BusSetGlobalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, const StbM\_TimeStampType\*, const

timeBaseUpdateCounter[timeBaseId]++

StbM\_GetTimeBaseUpdateCounter(uint8, StbM\_SynchronizedTimeBaseType)

opt Immediate Synchronization [<Bus>TSynImmediateTimeSynch==On]

StbM\_GetTimeBaseStatus(Std\_ReturnType, StbM\_SynchronizedTimeBaseType,

**Figure 16: Immediate time synchronization sequence (StbM API)**

StbM\_TimeBaseStatusType\*, StbM\_TimeBaseStatusType\*)

StbM\_TriggerTimeTransmission(Std\_ReturnType,

StbM\_SynchronizedTimeBaseType)

116 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

<Bus>

SyncScheduleTable(ScheduleTableType, GlobalTimeTickType)

SyncScheduleTable()

<span id="page-116-0"></span>**9.3 Explicit synchronization of OS ScheduleTable**

BSW Task (OS task or cyclic call)

StbM\_MainFunction()

StbM\_MainFunction()

**Figure 17: Explicit synchronization of OS Schedule Table**

«module» StbM

117 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

«module» Os

<span id="page-117-0"></span>**10 Configuration specification**

<span id="page-117-1"></span>the module Synchronized Time-Base Manager.

*SWS Item* **ECUC\_StbM\_00065 :** 

*Container Name Multiplicity Scope / Dependency* 

*Module Name StbM*

*Post-Build Variant Support* false

StbMTriggeredCustomer 0..\*

**10.2Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-34-0) and Chapter [8.](#page-69-0)

selectable configuration sets), but not post-build loadable configuration.

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**10.1 How to read this chapter**

comprehension.

<span id="page-117-2"></span>*SWS\_BSWGeneral.*

<span id="page-117-3"></span>configuration time.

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

118 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

StbMDevErrorDetect : EcucBooleanParamDef

StbMVersionInfoApi : EcucBooleanParamDef

StbMMainFunctionPeriod : EcucFloatParamDef

StbMGetCurrentTimeExtendedAvailable : EcucBooleanParamDef

> StbMTimeRecordingSupport : EcucBooleanParamDef

StbMGptTimerRef : EcucSymbolicNameReferenceDef

+reference +destination

StbMCustomerHeaderInclude : EcucStringParamDef

function prototype for the notification customer of the reference Time Base.

defaultValue = false

defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

*Description* This container holds the general parameters of the Synchronized Time-

*Description* Defines the header file, which has the declaration of the the callback

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = INF

StbM :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

<span id="page-118-0"></span>**10.2.2 StbMGeneral**

*Configuration Parameters* 

*SWS Item* **ECUC\_StbM\_00002 :** 

*SWS Item* **ECUC\_StbM\_00040 :** 

*Type* EcucStringParamDef

*Name* StbMCustomerHeaderInclude

base Manager

*Container Name* StbMGeneral

*Parent Container* StbMGeneral

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant* false

+container

+container

StbMSynchronizedTimeBase : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

*(from StbMSynchronizedTimeBase)* StbMTriggeredCustomer : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* *(from StbMTriggeredCustomer)* StbMGeneral : EcucParamConfContainerDef

119 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

GptChannelConfiguration : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 *(from GPT)*

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-119-0"></span>*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

GetCurrentTime with a 64 bit argument is provided.

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* StbMGetCurrentTimeExtendedAvailable

*Link time* -- *Post-build time* --

*Description* This allows to define whether an additional variant of the API

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Schedule period of the main function StbM\_MainFunction. Unit: [s].

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 

*Class* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* StbMGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* StbMGeneral

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* StbMGeneral

*Range* ]0 .. INF[

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_StbM\_00027 :**  *Name* StbMMainFunctionPeriod

*Type* EcucFloatParamDef

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_StbM\_00012 :**  *Name* StbMDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_StbM\_00032 :** 

*Type* EcucBooleanParamDef

*Multiplicity Configuration* 

120 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

deactivated.

*Value Configuration Class Pre-compile time* X All Variants

Customer is configured.

*Type* Symbolic name reference to [ GptChannelConfiguration ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

one micro second.

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-120-1"></span>*Link time* -- *Post-build time* --

*Scope / Dependency* scope: local

*Parent Container* StbMGeneral

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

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

*SWS Item* **ECUC\_StbM\_00038 :**  *Name* StbMTimeRecordingSupport

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_StbM\_00013 :**  *Name* StbMVersionInfoApi *Parent Container* StbMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_StbM\_00039 :**  *Name* StbMGptTimerRef *Parent Container* StbMGeneral

<span id="page-120-0"></span>*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Activate/Deactivate the version information API (StbM\_GetVersionInfo).

*Description* This represents an optional sub-container in case any Time Notification

*Pre-compile time* X All Variants

*Description* Enables/Disables the usage of the recording functionality for Synchronized

and Offset timebases for Global Time precision measurement purpose.

True: version information API activated False: version information API

The designated GPT timer has to be configured to have a tick duration of

121 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-121-0"></span>**10.2.3 StbMSynchronizedTimeBase**

*Post-Build Variant* 

*Class* 

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*SWS Item* **ECUC\_StbM\_00066 :** 

*Type* EcucBooleanParamDef

*Parent Container* StbMSynchronizedTimeBase

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_StbM\_00003 :** 

*SWS Item* **ECUC\_StbM\_00043 :** 

*Type* EcucBooleanParamDef

*Name* StbMAllowMasterRateCorrection *Parent Container* StbMSynchronizedTimeBase

*Container Name* StbMSynchronizedTimeBase

*Description* Synchronized time.base collects the information about a specific time-base

*Pre-compile time* X All Variants

*Description* This attribute describes whether the rate correction value of a Time Base can be set by StbM\_SetRateCorrection():

StbM\_SetRateCorrection()

StbM\_SetRateCorrection()

*Pre-compile time* X All Variants

*Description* For postbuild variant of the StbM this parameter has to be set to true for a

StbMIsSystemWideGlobalTimeMaster.

has to be enabled/disabled separately via parameter

Global Time Master that may act as a system-wide source of time. Otherwise no corresponding service ports/interfaces is provided.

The Global Time Master functionality behind the service ports/interfaces

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* StbMAllowSystemWideGlobalTimeMaster

false: the rate correction value can not be set by

true: the rate correction value can be set by

<span id="page-121-1"></span>provider within the system.

<span id="page-121-2"></span>*Link time* -- *Post-build time* --

122 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Description* This attribute describes the required number of updates to the Time Base

*Pre-compile time* X All Variants

*Description* This parameter shall be set to true for a Global Time Master that acts as a

on different buses it is connected to.

*Link time* -- *Post-build time* --

system-wide source of time information with respect to Global Time. It is possible that several Global Time Masters exist that have set this parameter set to true because the Global Time Masters exist once per Global Time Domain and one ECU may own several Global Time Domains

deviation value to be set by StbM\_SetRateCorrection() [unit: ppm].

*Link time* -- *Post-build time* --

<span id="page-122-0"></span>*Link time* -- *Post-build time* --

where the time difference to the previous value has to remain below StbMTimeLeapPastThreshold/StbMTimeLeapFutureThreshold until the TIMELEAP\_PAST/TIMELEAP\_FUTURE bit within timeBaseStatus of the

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

Time Base is cleared.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* StbMIsSystemWideGlobalTimeMaster

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* 1

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00036 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_StbM\_00044 :** 

*Type* EcucIntegerParamDef

*Name* StbMMasterRateDeviationMax *Parent Container* StbMSynchronizedTimeBase

*Parent Container* StbMSynchronizedTimeBase

*SWS Item* **ECUC\_StbM\_00037 :**  *Name* StbMClearTimeleapCount *Parent Container* StbMSynchronizedTimeBase

*Type* EcucIntegerParamDef

*Class* 

123 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* This attribute describes the maximum allowed absolute value of the rate

*Pre-compile time* X All Variants

*Description* Name of the customer specific status notification callback function, which

*Pre-compile time* X All Variants

*Description* The parameter defines the initial value for NotificationMask mask, which

defines the events for which the event notification callback function shall

*Link time* -- *Post-build time* --

<span id="page-123-1"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

be called.

shall be called, if a non-masked status event occurs.

*Link time* -- *Post-build time* --

<span id="page-123-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Range* 0 .. 32000

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* 0

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_StbM\_00045 :**  *Name* StbMStatusNotificationMask *Parent Container* StbMSynchronizedTimeBase

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_StbM\_00046 :** 

*Type* EcucFunctionNameDef

*Name* StbMStatusNotificationCallback *Parent Container* StbMSynchronizedTimeBase

*Default value* 0

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

124 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_StbM\_00031 :** 

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* ]0 .. INF[

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00028 :**  *Name* StbMSyncLossTimeout *Parent Container* StbMSynchronizedTimeBase

*Type* EcucFloatParamDef

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Name* StbMStoreTimebaseNonVolatile *Parent Container* StbMSynchronizedTimeBase

*Type* EcucEnumerationParamDef

<span id="page-124-1"></span>scope: local

*SWS Item* **ECUC\_StbM\_00021 :** 

*Parent Container* StbMSynchronizedTimeBase

*Name* StbMSynchronizedTimeBaseIdentifier

Range:

*Value Configuration Class Pre-compile time* X All Variants

*Range* NO\_STORAGE --

*Description* This allows for specifying that the Time Base shall be stored in the NvRam.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

 0 .. 15: Synchronized Time Bases 16 .. 31: Offset Time Bases 32 .. 127: Pure Local Time Bases

STORAGE\_AT\_SHUTDOWN --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Identification of a Synchronized TimeBase via a unique identifier.

128 .. 65535: Reserved

<span id="page-124-0"></span>*Link time* -- *Post-build time* --

*Description* This attribute describes the timeout for the situation that the time

synchronization gets lost in the scope of the time domain. Unit: seconds

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

125 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X All Variants

received Global Time Base value and the current Local Time Base value

current Local Time Base value and a newly received Global Time Base

*Post-build time* --

<span id="page-125-2"></span>*Link time* -- *Post-build time* --

*Description* This represents the maximum allowed positive difference between a newly

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-125-3"></span>*Link time* -- *Post-build time* --

*Description* This represents the maximum allowed negative difference between the

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-125-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

[unit: seconds].

*Value Configuration Class Pre-compile time* X All Variants

value [unit: seconds].

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ StbMSynchronizedTimeBase ]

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

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF[

*Scope / Dependency* scope: local

*Multiplicity* 0..1

<span id="page-125-1"></span>*SWS Item* **ECUC\_StbM\_00030 :**  *Name* StbMOffsetTimeBase

*Parent Container* StbMSynchronizedTimeBase

*SWS Item* **ECUC\_StbM\_00042 :** 

*Type* EcucFloatParamDef

*Name* StbMTimeLeapPastThreshold *Parent Container* StbMSynchronizedTimeBase

*SWS Item* **ECUC\_StbM\_00041 :** 

*Type* EcucFloatParamDef

*Name* StbMTimeLeapFutureThreshold *Parent Container* StbMSynchronizedTimeBase

126 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* This is the reference to the Synchronized Time-Base this Offset Time-Base is based on. This reference makes the containing StbMSynchronizedTimeBase an Offset Time-Base.

This container holds the configuration of a notification

customer, which is notified is informed about the occurance of

*Pre-compile time* X All Variants

StbMLocalTimeClock 0..1 References the hardware reference clock of this Synchronized

a Time-base related event.

correction of a Time Base.

precision measurement of a Time Base.

Time Base.

StbMTimeCorrection 0..1 Collects the information relevant for the rate- and offset

StbMTimeRecording 0..1 Collects the information relevant for configuration of the

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

StbMNotificationCustomer 0..\*

*Multiplicity Configuration* 

127 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

+literal

+literal

NO\_STORAGE : EcucEnumerationLiteralDef *(from StbM)* STORAGE\_AT\_SHUTDOWN : EcucEnumerationLiteralDef *(from StbM)*

StbMSynchronizedTimeBaseIdentifier : EcucIntegerParamDef

StbMTimeLeapFutureThreshold : EcucFloatParamDef

*(from StbM)*

StbMStoreTimebaseNonVolatile : EcucEnumerationParamDef

StbMSyncLossTimeout :EcucFloatParamDef

EcucBooleanParamDef

StbMOffsetTimeBase :EcucReferenceDef

StbMStatusNotificationMask :EcucIntegerParamDef

StbMClearTimeleapCount :EcucIntegerParamDef

StbMNotificationCustomer : EcucParamConfContainerDef

StbMStatusNotificationCallback : EcucFunctionNameDef

min = 1 max = 65535 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

+subContainer

min = 0 max = 65535 symbolicNameValue = true

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference +destination

+parameter

+parameter

+parameter

+parameter

min = 0 max = 4294967295 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

StbMSynchronizedTimeBase : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

128 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

StbMTimeCorrection :EcucParamConfContainerDef upperMultiplicity = 1

+subContainer

+subContainer

AUTOSAR CP Release 4.3.1

StbMIsSystemWideGlobalTimeMaster : EcucBooleanParamDef

*(from StbM)*

StbMAllowSystemWideGlobalTimeMaster : EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

> StbMLocalTimeClock : EcucParamConfContainerDef

StbMTimeRecording : EcucParamConfContainerDef

lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = 1

StbMTimeLeapPastThreshold : EcucFloatParamDef

StbMMasterRateDeviationMax : EcucIntegerParamDef

min = 0 max = INF lowerMultiplicity = 0

min = 0 max = 32000 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

upperMultiplicity = 1 StbMAllowMasterRateCorrection :

+parameter

+parameter

+parameter

+parameter

<span id="page-128-0"></span>**10.2.4 StbMTimeCorrection**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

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

*SWS Item* **ECUC\_StbM\_00056 :** 

*Parent Container* StbMTimeCorrection

*Type* EcucFloatParamDef

*Name* StbMOffsetCorrectionJumpThreshold

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_StbM\_00048 :**  *Container Name* StbMTimeCorrection

*SWS Item* **ECUC\_StbM\_00057 :** 

*Parent Container* StbMTimeCorrection

*Type* EcucFloatParamDef

Time Base.

*Name* StbMOffsetCorrectionAdaptionInterval

*Description* Collects the information relevant for the rate- and offset correction of a

<span id="page-128-2"></span>*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* Defines the interval during which the adaptive rate correction cancels out the rate- and time deviation [unit: seconds].

*Pre-compile time* X All Variants

*Description* Threshold for the correction method. Deviations below this value will be

time- and rate in form of a jump [unit: seconds].

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

corrected by a linear reduction over a defined timespan. Values equal- and greater than this value will be corrected by immediately setting the correct

*Link time* -- *Post-build time* --

<span id="page-128-1"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

129 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* 1

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF[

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

<span id="page-129-0"></span>*SWS Item* **ECUC\_StbM\_00054 :** 

*Parent Container* StbMTimeCorrection

*Type* EcucFloatParamDef

*Name* StbMRateCorrectionMeasurementDuration

*Description* Definition of the time span [s] which is used to calculate the rate deviation.

*Pre-compile time* X All Variants

*Description* Number of simultaneous rate measurements to determine the current rate

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-129-1"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* StbMRateCorrectionsPerMeasurementDuration

*Value Configuration Class Pre-compile time* X All Variants

deviation.

130 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

StbMRateCorrectionMeasurementDuration : EcucFloatParamDef

StbMRateCorrectionsPerMeasurementDuration : EcucIntegerParamDef

> StbMOffsetCorrectionJumpThreshold : EcucFloatParamDef

StbMOffsetCorrectionAdaptionInterval : EcucFloatParamDef

min = 0.0 max = INF

min = 1 max = 65535 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0.0 max = INF

min = 0.0 max = INF

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = 1.0 lowerMultiplicity = 0 upperMultiplicity = 1

StbMSynchronizedTimeBase : EcucParamConfContainerDef

StbMTimeCorrection : EcucParamConfContainerDef

<span id="page-130-0"></span>**10.2.5 StbMLocalTimeClock**

*SWS Item* **ECUC\_StbM\_00047 :**  *Container Name* StbMLocalTimeClock

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

131 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* References the hardware reference clock of this Synchronized Time Base.

*Pre-compile time* X All Variants

*Description* Represents the frequency [Hz] of the HW reference clock used by the

<span id="page-131-1"></span>*Link time* -- *Post-build time* --

*Post-Build Variant* 

*Class* 

*Multiplicity* false

*SWS Item* **ECUC\_StbM\_00051 :**  *Name* StbMClockFrequency *Parent Container* StbMLocalTimeClock

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_StbM\_00052 :**  *Name* StbMClockPrescaler *Parent Container* StbMLocalTimeClock

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_StbM\_00053 :**  *Name* StbMLocalTimeHardware *Parent Container* StbMLocalTimeClock

StbM.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Type* Choice reference to [ EthTSynGlobalTimeDomain ,

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the local time hardware.

<span id="page-131-2"></span>*Link time* -- *Post-build time* --

*Description* Represents the prescaler to calculate the resulting frequency of the HW

reference clock used by the StbM.

<span id="page-131-0"></span>*Link time* -- *Post-build time* --

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity Configuration* 

*No Included Containers* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

132 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

GptChannelConfiguration , OsCounter ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

StbMSynchronizedTimeBase : EcucParamConfContainerDef

StbMLocalTimeClock : EcucParamConfContainerDef

<span id="page-132-0"></span>**10.2.6 StbMTimeRecording**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_StbM\_00049 :**  *Container Name* StbMTimeRecording

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

133 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Description* Collects the information relevant for configuration of the precision measurement of a Time Base.

> *Link time* -- *Post-build time* --

StbMClockFrequency : EcucIntegerParamDef

StbMClockPrescaler : EcucIntegerParamDef

StbMLocalTimeHardware : EcucChoiceReferenceDef

lowerMultiplicity = 1 upperMultiplicity = 1

max = 4294967295

max = 4294967295

min = 0

min = 0

+parameter

+parameter

+reference

AUTOSAR CP Release 4.3.1

OsCounter : EcucParamConfContainerDef

EthTSynGlobalTimeDomain : EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = \* *(from EthTSyn)*

GptChannelConfiguration : EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 1 *(from GPT)*

+destination

+destination

+destination

lowerMultiplicity = 0 upperMultiplicity = \* *(from OS)*

*SWS Item* **ECUC\_StbM\_00061 :** 

*Parent Container* StbMTimeRecording

*Type* EcucFunctionNameDef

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

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*Name* StbMOffsetTimeRecordBlockCallback

*Description* Name of the customer specific callback function, which shall be called, if a

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-133-0"></span>*Link time* -- *Post-build time* --

*Description* Represents the number of Blocks used for queing time measurement events for the Offset Time Base Record Table.

*Value Configuration Class Pre-compile time* X All Variants

*Name* StbMOffsetTimeRecordTableBlockCount

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-133-1"></span>*Link time* -- *Post-build time* --

<span id="page-133-2"></span>measurement data for a Offset Time Base are available.

134 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Link time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Name of the customer specific callback function, which shall be called, if a

measurement data for a Synchronized Time Base are available.

<span id="page-134-0"></span>*Post-build time* --

*Link time* -- *Post-build time* --

*Description* Represents the number of Blocks used for queing time measurement

events for the Synchronized Time Base Record Table.

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00058 :** 

*Parent Container* StbMTimeRecording

*Type* EcucIntegerParamDef

*Name* StbMSyncTimeRecordTableBlockCount

*Value Configuration Class Pre-compile time* X All Variants

135 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

StbMSyncTimeRecordTableBlockCount : EcucIntegerParamDef

StbMOffsetTimeRecordTableBlockCount : EcucIntegerParamDef

StbMSyncTimeRecordBlockCallback : EcucFunctionNameDef

StbMOffsetTimeRecordBlockCallback : EcucFunctionNameDef

min = 0 max = 65535

min = 0 max = 65535

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

notified is informed about the occurance of a Time-base related event.

StbMSynchronizedTimeBase : EcucParamConfContainerDef

StbMTimeRecording : EcucParamConfContainerDef

<span id="page-135-0"></span>**10.2.7 StbMNotificationCustomer**

*Post-Build Variant* 

*Class* 

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*SWS Item* **ECUC\_StbM\_00050 :**  *Container Name* StbMNotificationCustomer

*SWS Item* **ECUC\_StbM\_00062 :**  *Name* StbMNotificationCustomerId *Parent Container* StbMNotificationCustomer

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

136 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

<span id="page-136-0"></span>*Link time* -- *Post-build time* --

*Description* This interval defines, when a GPT Timer shall be started for Time

running [unit: seconds].

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Name of the customer specific notification callback function, which shall be

called, if the time previously set by the customer is reached.

Notification Customers for which the corresponding Customer Timer is

<span id="page-136-1"></span>*Link time* -- *Post-build time* --

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*No Included Containers* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00064 :** 

*Type* EcucFunctionNameDef

*SWS Item* **ECUC\_StbM\_00063 :**  *Name* StbMTimerStartThreshold *Parent Container* StbMNotificationCustomer

*Type* EcucFloatParamDef

*Name* StbMTimeNotificationCallback *Parent Container* StbMNotificationCustomer

137 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

StbMSynchronizedTimeBase : EcucParamConfContainerDef

StbMNotificationCustomer : EcucParamConfContainerDef

<span id="page-137-0"></span>**10.2.8 StbMTriggeredCustomer**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Description* 

*Class* 

*Post-Build Variant* 

*SWS Item* **ECUC\_StbM\_00004 :**  *Container Name* StbMTriggeredCustomer

*SWS Item* **ECUC\_StbM\_00020 :** 

*Name* StbMTriggeredCustomerPeriod *Parent Container* StbMTriggeredCustomer

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

138 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The period is documented in microseconds.

*Pre-compile time* X All Variants

of time and passage of time.

<span id="page-137-2"></span>*Link time* -- *Post-build time* --

*Description* The triggering period of the triggered customer, called by the

StbM\_MainFunction.

+parameter

+parameter

+parameter

AUTOSAR CP Release 4.3.1

StbMNotificationCustomerId : EcucIntegerParamDef

symbolicNameValue = true

StbMTimerStartThreshold : EcucFloatParamDef

StbMTimeNotificationCallback : EcucFunctionNameDef

min = 0 max = 65535

min = 0.0 max = INF

<span id="page-137-1"></span>The triggered customer is directly triggered by the Synchronized Timebase Manager by getting synchronized with the current (global) definition

lowerMultiplicity = 0 upperMultiplicity = 1

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

<span id="page-138-1"></span>*SWS Item* **ECUC\_StbM\_00007 :**  *Name* StbMOSScheduleTableRef *Parent Container* StbMTriggeredCustomer

*Type* Reference to [ OsScheduleTable ]

*Name* StbMSynchronizedTimeBaseRef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ StbMSynchronizedTimeBase ]

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-138-0"></span>*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Mandatory reference to the required synchronized time-base.

*Link time* -- *Post-build time* --

> StbMOSScheduleTableRef : EcucReferenceDef

+reference +destination

+reference +destination

StbMSynchronizedTimeBaseRef : EcucReferenceDef

StbMTriggeredCustomerPeriod : EcucIntegerParamDef

min = 0 max = 4294967295

+parameter

*Description* Mandatory reference to synchronized OS ScheduleTable, which will be explicitly synchronized by the StbM.

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

StbMTriggeredCustomer : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00010 :** 

*Parent Container* StbMTriggeredCustomer

*Scope / Dependency* scope: local

139 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

OsScheduleTable : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0 *(from OS)*

StbMSynchronizedTimeBase : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from StbMSynchronizedTimeBase)*

If variant is VARIANT-POST-BUILD, StbMAllowSystemWideGlobalTimeMaster

If variant is VARIANT-POST-BUILD, StbMIsSystemWideGlobalTimeMaster can

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

only be set to TRUE, if StbMAllowSystemWideGlobalTimeMaster is set to

<span id="page-139-0"></span>**10.3Constraints**

shall be mandatory.

<span id="page-139-1"></span>TRUE.

**[SWS\_StbM\_CONSTR\_00001]**

**[SWS\_StbM\_CONSTR\_00002]**

**10.4Published Information**

140 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-140-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00453)

**[SWS\_StbM\_00140]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00304, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00334, SRS\_BSW\_00336, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00344, SRS\_BSW\_00347, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00371, SRS\_BSW\_00375, SRS\_BSW\_00378, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00412, SRS\_BSW\_00413, SRS\_BSW\_00415, SRS\_BSW\_00416,SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00439, SRS\_BSW\_00440,

141 of 141 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -