**Document Title** Specification of Synchronized

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 421

Time-Base Manager

Time Validation (draft)

to published

 Clarification on StbM 'Time Notifications' Feature

Additional minor corrections /

details please refer to the ChangeDocumentation

apply rate correction

Time Leap behavior

Rate Correction added

added

added

Additional minor corrections /

details please refer to the ChangeDocumentation

 Multicore Distribution support (draft) Clarification regarding behavior when Time Stamp or User Data is invalid

Changed Document Status from Final

 Modifications to enhance the precision of Global Time Synchronization

clarifications / editorial changes; For

Corrections and clarification on how to

Clarifications on Time Base Status and

clarifications / editorial changes; For

Time precision measurement support

Time/status notification mechanism

Various enhancements and corrections

1 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Config parameter argument added to

StbM\_TimeStampRawType changed

StbM\_BusSetGlobalTime allow NULL

'const' added to input arguments

Debugging support marked as

Synchronization" incorporated to

functionality and to support new

 support for gateways to enable time domains spanning several busses Due to deficiencies R4.0/1 content has been removed (e.g. customer API +

polling of time-base providers). Exception: API to synchronize OS

Clarification on Autonomous Time

Parameter StbMMainFunctionPeriod

Requirements StbM\_0030 and 00035

 Restructuring of and clarification w.r.t. Service Interface related chapters Parameters StbMFlexRayClusterRef / StbMTtcanClusterRef set to obsolete

Removed chapter(s) on change

support of CAN and Ethernet

replace (and by that improve) original

**Document Change History**

StbM\_Init

as userDataPtr

passed by pointer

Concept "Global Time

functionality, e.g.:

schedule tables.

Maintenance

added

removed

Editorial changes

documentation

uint32

obsolete

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Added "Known Limitations"

removed

provision

Initial Release

General Rollout

SWS\_BSWGeneral

SWS Documents.

Contradictions in error handling

 Added chapter service interfaces Added Subchapter 3.x due to SWS

Reworked according to the new

Added functionality for absolute time

 Binding character of the Standardized AUTOSAR Interfaces mentioned in the

Missing Port Driver DET Error Codes

SRS\_General: SRS\_BSW\_00004

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

3 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

4 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

10.1 How to read this chapter [..........................................................................162](#page-161-1) 10.2 [Containers and configuration parameters](#page-161-2) ................................................162 10.2.1 [StbM..................................................................................................162](#page-161-3) 10.2.2 [StbMGeneral.....................................................................................163](#page-162-0) 10.2.3 [StbMSynchronizedTimeBase............................................................166](#page-165-0) 10.2.4 StbMTimeCorrection [.........................................................................173](#page-172-0) 10.2.5 StbMLocalTimeClock [........................................................................177](#page-176-0) 10.2.6 StbMTimeRecording [.........................................................................178](#page-177-0) 10.2.7 [StbMNotificationCustomer.................................................................181](#page-180-0) 10.2.8 [StbMTriggeredCustomer...................................................................183](#page-182-0) 10.3 Constraints [...............................................................................................184](#page-183-0) 10.4 [Published Information...............................................................................185](#page-184-0)

11 Not applicable requirements [........................................................................186](#page-185-0)

7 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

8 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

9 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

specified in chapter [8.1.3.](#page-87-0)

AUTOSAR interfaces are specified in chapter [8.2.](#page-122-0)

**BusSetGlobalTime Time Progression-/**

10 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

11 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

12 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

 Relative, which represents the accumulated overall operating time of a vehicle, i.e. this Time Base does not start with a value of zero whenever the vehicle starts

A Pure Local Time Base is a Time Base with a local scope as it is neither propagated to other nodes nor received from other nodes. A Pure Local Time Base will only locally be set and read. It is therefore possible to have multiple Pure Local Time Bases with the same Time Domain number in various nodes in parallel. A Pure Local Time Base behaves like a Synchronized Time Base since it progresses in time, however it is not synchronized via Timesync Modules. Pure Local Time Bases

**Definition:** A Time Base Provider is the role that a <Bus>TSyn module takes for a given Time Base. Therefore a <Bus>TSyn module can contain only one Time Base provider or more than one Time Base provider. Time Base providers are either of type importer or exporter, whereas an importer acts as Time Slave and an exporter acts as Time Master. A Time Gateway consists of one Time Base importer and one or more Time Base exporters for a given Time Base. In order to limit the terminology

**Definition:** A Time Communication Port is a physical communication interface (in AUTOSAR coverable by the item: Physical Connector) at an ECU which is used to

**Definition:** A Time Communication Service is an interaction between Time Bases which is performed by Time Base providers. Time communication services are message based between a Time Master and one or more Time Slaves or between

<span id="page-12-1"></span>importers are denoted as slaves and exporters are denoted as masters.

[Figure 3](#page-13-1) shows a network topology example and the related terminology.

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

13 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

14 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

15 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

16 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

17 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

18 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

19 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

20 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

Time-Base Manager

<span id="page-20-5"></span>[17] System Template

<span id="page-20-7"></span>[19] Guide to BSW Distribution

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_FlexRayInterface.pdf

AUTOSAR\_SWS\_CANInterface.pdf

[9] Basic Software Module Description Template

AUTOSAR\_TPS\_TimingExtensions.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_TPS\_SystemTemplate

[13] General Requirements on Basic Software Modules

<span id="page-20-3"></span>[14] General Specification of Basic Software Modules

[1] Requirements on Time Synchronization AUTOSAR\_RS\_TimeSync.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-20-1"></span>**3.1 Input documents** 

21 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-20-6"></span>[16] Complex Driver design and integration guidelineSpecification of Synchronized

AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline.pdf

AUTOSAR\_EXP\_BSWDistributionGuide.pdf

<span id="page-21-2"></span>[18] IEEE Standard 802.1AS™- 30 of March 2011

<http://standards.ieee.org/getieee802/download/802.1AS-2011.pdf>

BSW General), which is also valid for the Synchronized Time-Base Manager.

required specification for the Synchronized Time-Base Manager.

AUTOSAR provides a General Specification on Basic Software modules [\[14\]](#page-20-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-21-0"></span>**3.2 Related standards and norms**

<span id="page-21-1"></span>**3.3 Related specification**

22 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The current module proposal has a number of limitations for the application of the

The Synchronized Time-Base Manager shall perform the functionality of synchronizing OS ScheduleTables with a respective Synchronized Time Base. However, the StbM considers only the case when the targeted OS ScheduleTable is **explicitly** synchronized. The **implicit** synchronization does not affect the StbM, because the synchronization mechanism bypasses the module (for more information about the difference between explicit and implicit synchronization, please refer to [\[4\]\)](#page-20-4). Thus, when talking in the following about synchronization of OS

The StbMSynchronizedTimeBaseIdentifier range (128 .. 65535) is currently reserved and might still be used by legacy applications (implementing Triggered Customers). The ID range will however be reassigned to new features in the next

The Synchronized Time-Base Manager does not deal with mode switches during

 Postbuild configuration of the StbM is limited to enabling or disabling the functionality of a system wide Global Time Master for a Time Base (refer to

 Time Validation cannot be used with postbuild configuration, i.e., Time Validation has to be switched off when postbuild configuration of Master/Slave

 For each Time Base with Time Validation enabled, if StbM is configured as Time Gateway for that Time Base, only one Master Domain per Timesync

<span id="page-22-2"></span>Synchronized Time-Base Manager within an AUTOSAR system.

<span id="page-22-0"></span>**4 Constraints and assumptions**

<span id="page-22-3"></span>ScheduleTables, always the explicit one is meant.

<span id="page-22-4"></span>release. Legacy applications will then no longer be supported.

**4.1.2 Synchronized Time Base Identifier**

<span id="page-22-1"></span>**4.1 Limitations**

**4.1.1 OS ScheduleTable**

**4.1.3 Mode switches**

**4.1.4 Configuration**

**[ECUC\\_StbM\\_00036 :](#page-166-0)** ).

role of the StbM is used.

Module can be linked to that Time Base.

<span id="page-22-5"></span>runtime.

23 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

 Errors, which occurred during Global Time establishment and which are not caused by the module itself (e.g. loss of FlexRay global time is a FlexRay

Example: Calling the explicit OS ScheduleTable synchronization may cause an exception, because the delta between the submitted parameter "counterValue" and the OS internal counter is higher than the tolerance range of affected expiry points. Dealing with this exception is an OS issue, not an

issue and is not an issue of the Synchronized Time-Base Manager).

The concept is targeted at supporting time-critical and safety-related automotive applications such as airbag systems and braking systems. This doesn't mean that the concept has all that is required by such systems though, but crucial timing-

<span id="page-23-2"></span>related features that cannot be deferred to implementation are considered.

Errors, which occurred during interaction with *customers*.

issue of the Synchronized Time-Base Manager.

<span id="page-23-1"></span>**4.2 Applicability to car domains**

<span id="page-23-0"></span>**4.1.5 Out of scope**

**4.3 Conflicts**

None.

24 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-24-0"></span>**5 Dependencies to other modules**

<span id="page-24-2"></span>For details refer to the chapter 5.1.6 "Code file structure" in SWS BSW General [\[14\]](#page-20-3)

For details, refer to the section 5.1.7 " Header file structure" of the SWS BSW

In addition to the files defined in section 5.1.7 "Header file structure" of the SWS

If a triggered customer is configured (refer to **[ECUC\\_StbM\\_00004 :](#page-182-1)**  StbMTriggeredCustomer), StbM.c shall include Os.h to have access to the

If time stamping via Ethernet shall be supported (refer to EthIfGlobalTimeSupport, which is referenced via StbMLocalTimeHardware **[ECUC\\_StbM\\_00053 : ,](#page-176-1)** if set to EthTSynGlobalTimeDomain), StbM.c shall

If time stamping via GPT shall be supported (which is referenced via StbMLocalTimeHardware (**[ECUC\\_StbM\\_00053 :](#page-176-1)** ), if set to GptChannelConfiguration), StbM.c shall include Gpt.h to have access to the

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

25 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00178, SWS\_StbM\_00180, SWS\_StbM\_00342, SWS\_StbM\_00413, SWS\_StbM\_00426, SWS\_StbM\_00433,

SWS\_StbM\_00142, SWS\_StbM\_00173, SWS\_StbM\_00195, SWS\_StbM\_00200, SWS\_StbM\_00240, SWS\_StbM\_00244, SWS\_StbM\_00247, SWS\_StbM\_00248, SWS\_StbM\_00261, SWS\_StbM\_00262, SWS\_StbM\_00263, SWS\_StbM\_00267, SWS\_StbM\_00434, SWS\_StbM\_00435, SWS\_StbM\_00436, SWS\_StbM\_91005

SWS\_StbM\_00173, SWS\_StbM\_00195, SWS\_StbM\_00434, SWS\_StbM\_00435, SWS\_StbM\_00436, SWS\_StbM\_00437, SWS\_StbM\_91005, SWS\_StbM\_91006

SWS\_StbM\_00179, SWS\_StbM\_00233, SWS\_StbM\_00393, SWS\_StbM\_00438,

SWS\_StbM\_00178, SWS\_StbM\_00180, SWS\_StbM\_00413, SWS\_StbM\_00433, SWS\_StbM\_00437, SWS\_StbM\_00512,

SWS\_StbM\_00179, SWS\_StbM\_00181, SWS\_StbM\_00182, SWS\_StbM\_00183, SWS\_StbM\_00184, SWS\_StbM\_00185, SWS\_StbM\_00187, SWS\_StbM\_00239, SWS\_StbM\_00305, SWS\_StbM\_00393, SWS\_StbM\_00399, SWS\_StbM\_00425, SWS\_StbM\_00438, SWS\_StbM\_00439,

SWS\_StbM\_00213, SWS\_StbM\_00240, SWS\_StbM\_00244, SWS\_StbM\_00300, SWS\_StbM\_00342, SWS\_StbM\_00385

SWS\_StbM\_00512

SWS\_StbM\_00170

SWS\_StbM\_00171

SWS\_StbM\_00439

SWS\_StbM\_91006

SWS\_StbM\_91003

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

set the Global Time

reception of a Time Master

startup value.

Synchronization,

Synchronization shall initialize the Local Time Base with zero at startup

Synchronization shall initialize the Global Time Base with a configurable

Synchronization shall allow customers to have access to the Synchronized Time Base

independently of the Role it is acting as, shall always maintain its own Time Base

**Requirement Description Satisfied by**

26 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

RS\_TS\_00011 The Implementation of Time SWS\_StbM\_00240, SWS\_StbM\_00344,

SWS\_StbM\_00346, SWS\_StbM\_00347, SWS\_StbM\_00350, SWS\_StbM\_00351,

SWS\_StbM\_00191, SWS\_StbM\_00193,

SWS\_StbM\_00177, SWS\_StbM\_00190, SWS\_StbM\_00191, SWS\_StbM\_00192, SWS\_StbM\_00193, SWS\_StbM\_00223, SWS\_StbM\_00240, SWS\_StbM\_00244,

SWS\_StbM\_00173, SWS\_StbM\_00192, SWS\_StbM\_00195, SWS\_StbM\_00200, SWS\_StbM\_00243, SWS\_StbM\_00247, SWS\_StbM\_00248, SWS\_StbM\_00434, SWS\_StbM\_00435, SWS\_StbM\_00436,

SWS\_StbM\_00190, SWS\_StbM\_00218, SWS\_StbM\_00240, SWS\_StbM\_00243, SWS\_StbM\_00244, SWS\_StbM\_00381, SWS\_StbM\_00398, SWS\_StbM\_00427

SWS\_StbM\_00277, SWS\_StbM\_00279, SWS\_StbM\_00280, SWS\_StbM\_00284, SWS\_StbM\_00285, SWS\_StbM\_00286, SWS\_StbM\_00287, SWS\_StbM\_00288, SWS\_StbM\_00290, SWS\_StbM\_00299,

SWS\_StbM\_00247, SWS\_StbM\_00270, SWS\_StbM\_00271, SWS\_StbM\_00272, SWS\_StbM\_00273, SWS\_StbM\_00274, SWS\_StbM\_00275, SWS\_StbM\_00276, SWS\_StbM\_00288, SWS\_StbM\_00301, SWS\_StbM\_00335, SWS\_StbM\_00336, SWS\_StbM\_00337, SWS\_StbM\_00409, SWS\_StbM\_00421, SWS\_StbM\_00426, SWS\_StbM\_00432, SWS\_StbM\_91004

SWS\_StbM\_00352, SWS\_StbM\_00353, SWS\_StbM\_00355, SWS\_StbM\_00356, SWS\_StbM\_00359, SWS\_StbM\_00360, SWS\_StbM\_00361, SWS\_StbM\_00362, SWS\_StbM\_00364, SWS\_StbM\_00366, SWS\_StbM\_00367, SWS\_StbM\_00368, SWS\_StbM\_00370, SWS\_StbM\_00371, SWS\_StbM\_00372, SWS\_StbM\_00373, SWS\_StbM\_00374, SWS\_StbM\_00375, SWS\_StbM\_00376, SWS\_StbM\_00377, SWS\_StbM\_00378, SWS\_StbM\_00390, SWS\_StbM\_00395, SWS\_StbM\_00396, SWS\_StbM\_00397, SWS\_StbM\_00400, SWS\_StbM\_00411, SWS\_StbM\_00412, SWS\_StbM\_00422, SWS\_StbM\_00424,

SWS\_StbM\_00414

SWS\_StbM\_00228

SWS\_StbM\_00304

SWS\_StbM\_91005

SWS\_StbM\_00345

Synchronization shall allow customers on master side to trigger time transmission by

Synchronization shall allow customers and TSP modules to read the offset value of an

Synchronization shall allow the customers and TSP modules to set the offset value of an Offset Master

Synchronization shall allow customers to read User Data propagated via the TSP

Synchronization shall allow customers to set User Data propagated via the TSP

Synchronization shall notify customers about status

Synchronization shall notify customers about elapsed pre-defined time span.

the TSP module

Offset Time Base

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

27 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00431, SWS\_StbM\_00440, SWS\_StbM\_00441, SWS\_StbM\_00442,

SWS\_StbM\_00031, SWS\_StbM\_00183, SWS\_StbM\_00187, SWS\_StbM\_00199

SWS\_StbM\_00195, SWS\_StbM\_00213, SWS\_StbM\_00223, SWS\_StbM\_00228, SWS\_StbM\_00244, SWS\_StbM\_00408, SWS\_StbM\_00490, SWS\_StbM\_00491, SWS\_StbM\_00492, SWS\_StbM\_91001, SWS\_StbM\_91002, SWS\_StbM\_91005

SWS\_StbM\_00195, SWS\_StbM\_00233, SWS\_StbM\_00248, SWS\_StbM\_00484, SWS\_StbM\_00485, SWS\_StbM\_00486

SWS\_StbM\_00195, SWS\_StbM\_00228, SWS\_StbM\_00233, SWS\_StbM\_00248, SWS\_StbM\_00484, SWS\_StbM\_00485, SWS\_StbM\_00486, SWS\_StbM\_00490, SWS\_StbM\_00491, SWS\_StbM\_00492,

SWS\_StbM\_00020, SWS\_StbM\_00022, SWS\_StbM\_00077, SWS\_StbM\_00084, SWS\_StbM\_00092, SWS\_StbM\_00093, SWS\_StbM\_00107, SWS\_StbM\_00142, SWS\_StbM\_00302, SWS\_StbM\_00303

SWS\_StbM\_00233, SWS\_StbM\_00247, SWS\_StbM\_00306, SWS\_StbM\_00307, SWS\_StbM\_00308, SWS\_StbM\_00309, SWS\_StbM\_00310, SWS\_StbM\_00311, SWS\_StbM\_00312, SWS\_StbM\_00313, SWS\_StbM\_00314, SWS\_StbM\_00315, SWS\_StbM\_00316, SWS\_StbM\_00317, SWS\_StbM\_00318, SWS\_StbM\_00319, SWS\_StbM\_00320, SWS\_StbM\_00322, SWS\_StbM\_00323, SWS\_StbM\_00325, SWS\_StbM\_00326, SWS\_StbM\_00328, SWS\_StbM\_00329, SWS\_StbM\_00331, SWS\_StbM\_00332, SWS\_StbM\_00333,

SWS\_StbM\_91005

SWS\_StbM\_00437

SWS\_StbM\_00443

SWS\_StbM\_00356

SWS\_StbM\_00172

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

Synchronization shall trigger

Synchronization shall use a time format with a resolution

registered customers

Synchronization shall provide measurement data

to the application

28 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00334, SWS\_StbM\_00339, SWS\_StbM\_00382, SWS\_StbM\_00383, SWS\_StbM\_00384, SWS\_StbM\_00387, SWS\_StbM\_00388, SWS\_StbM\_00428, SWS\_StbM\_00458, SWS\_StbM\_00459, SWS\_StbM\_00460, SWS\_StbM\_00461, SWS\_StbM\_00462, SWS\_StbM\_00463, SWS\_StbM\_00464, SWS\_StbM\_00465, SWS\_StbM\_00466, SWS\_StbM\_00467, SWS\_StbM\_00468, SWS\_StbM\_00469, SWS\_StbM\_00470, SWS\_StbM\_00471, SWS\_StbM\_00472, SWS\_StbM\_00473, SWS\_StbM\_00474, SWS\_StbM\_00475, SWS\_StbM\_00476, SWS\_StbM\_00477, SWS\_StbM\_00478, SWS\_StbM\_00479, SWS\_StbM\_00480, SWS\_StbM\_00481, SWS\_StbM\_00482, SWS\_StbM\_00483, SWS\_StbM\_00484, SWS\_StbM\_00485, SWS\_StbM\_00486, SWS\_StbM\_00487, SWS\_StbM\_00490, SWS\_StbM\_00491, SWS\_StbM\_00492, SWS\_StbM\_00493, SWS\_StbM\_00496, SWS\_StbM\_00497, SWS\_StbM\_00500, SWS\_StbM\_00501, SWS\_StbM\_00503, SWS\_StbM\_00504, SWS\_StbM\_00505, SWS\_StbM\_00506, SWS\_StbM\_00507, SWS\_StbM\_00508, SWS\_StbM\_00509, SWS\_StbM\_00510,

SWS\_StbM\_00511

SWS\_StbM\_00290

SWS\_StbM\_00303

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00142, SWS\_StbM\_00240, SWS\_StbM\_00244, SWS\_StbM\_00247, SWS\_StbM\_00248, SWS\_StbM\_00275, SWS\_StbM\_00276, SWS\_StbM\_00286, SWS\_StbM\_00287, SWS\_StbM\_00288,

SWS\_StbM\_00241, SWS\_StbM\_00242

SWS\_StbM\_00020, SWS\_StbM\_00022, SWS\_StbM\_00093, SWS\_StbM\_00277, SWS\_StbM\_00278, SWS\_StbM\_00279, SWS\_StbM\_00282, SWS\_StbM\_00285,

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

2012 Standard.

customer interface

types of customers

29 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00052

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00059

SWS\_StbM\_00140

SWS\_StbM\_00057, SWS\_StbM\_00407

SWS\_StbM\_00051, SWS\_StbM\_00058,

SRS\_BSW\_00009 All Basic SW Modules shall

SRS\_BSW\_00010 The memory consumption of

SRS\_BSW\_00101 The Basic Software Module

function

SRS\_BSW\_00160 Configuration files of

SRS\_BSW\_00161 The AUTOSAR Basic

SRS\_BSW\_00162 The AUTOSAR Basic

SRS\_BSW\_00164 The Implementation of

SRS\_BSW\_00168 SW components shall be

SRS\_BSW\_00170 The AUTOSAR SW

SRS\_BSW\_00301 All AUTOSAR Basic

SRS\_BSW\_00304 All AUTOSAR Basic

Basis-SW

demands

SRS\_BSW\_00172 The scheduling strategy that

information

be documented according to

all Basic SW Modules shall be documented for a defined

a common standard.

configuration for all supported platforms.

shall be able to initialize variables and hardware in a separate initialization

AUTOSAR Basic SW module shall be readable for

Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

Software shall provide a hardware abstraction layer

interrupt service routines shall be done by the

drivers or modules

Operating System, complex

tested by a function defined in a common API in the

Components shall provide information about their dependency from faults, signal qualities, driver

is built inside the Basic Software Modules shall be compatible with the strategy

Software Modules shall only import the necessary

Software Modules shall use the following data types instead of native C data

used in the system

human beings

30 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00142

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00041, SWS\_StbM\_00196, SWS\_StbM\_00197, SWS\_StbM\_00201, SWS\_StbM\_00202, SWS\_StbM\_00214, SWS\_StbM\_00215, SWS\_StbM\_00219, SWS\_StbM\_00220, SWS\_StbM\_00224, SWS\_StbM\_00225, SWS\_StbM\_00229, SWS\_StbM\_00230, SWS\_StbM\_00234, SWS\_StbM\_00235, SWS\_StbM\_00264, SWS\_StbM\_00268, SWS\_StbM\_00269, SWS\_StbM\_00296, SWS\_StbM\_00298, SWS\_StbM\_00327, SWS\_StbM\_00340, SWS\_StbM\_00341, SWS\_StbM\_00348, SWS\_StbM\_00349, SWS\_StbM\_00379, SWS\_StbM\_00380, SWS\_StbM\_00386, SWS\_StbM\_00391, SWS\_StbM\_00392, SWS\_StbM\_00394, SWS\_StbM\_00404, SWS\_StbM\_00405, SWS\_StbM\_00406, SWS\_StbM\_00415, SWS\_StbM\_00416, SWS\_StbM\_00444, SWS\_StbM\_00445, SWS\_StbM\_00446, SWS\_StbM\_00447, SWS\_StbM\_00448, SWS\_StbM\_00449, SWS\_StbM\_00451, SWS\_StbM\_00452, SWS\_StbM\_00453, SWS\_StbM\_00454, SWS\_StbM\_00455, SWS\_StbM\_00456, SWS\_StbM\_00457, SWS\_StbM\_00488, SWS\_StbM\_00489, SWS\_StbM\_00494, SWS\_StbM\_00495, SWS\_StbM\_00498, SWS\_StbM\_00499, SWS\_StbM\_00502,

types

SRS\_BSW\_00307 Global variables naming convention

SRS\_BSW\_00308 AUTOSAR Basic Software

keyword

SRS\_BSW\_00314 All internal driver modules

service routine

SRS\_BSW\_00309 All AUTOSAR Basic

SRS\_BSW\_00312 Shared code shall be reentrant

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00325 The runtime of interrupt

kept short

service routines and

functions that are running in interrupt context shall be

Modules shall not define global data in their header files, but in the C file

Software Modules shall indicate all global data with read-only purposes by explicitly assigning the const

shall separate the interrupt frame definition from the

Software Modules shall check passed API parameters for validity

convention

SRS\_BSW\_00305 Data types naming

31 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00503

SWS\_StbM\_00140

SWS\_StbM\_00107, SWS\_StbM\_00273,

SWS\_StbM\_00041, SWS\_StbM\_00094

SWS\_StbM\_00058, SWS\_StbM\_00059

SWS\_StbM\_00041

SWS\_StbM\_00140

SWS\_StbM\_00285

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00052

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00273, SWS\_StbM\_00285

SRS\_BSW\_00327 Error values naming

SRS\_BSW\_00328 All AUTOSAR Basic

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

SRS\_BSW\_00361 All mappings of not

SRS\_BSW\_00371 The passing of function

parameters

keyword header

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

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and

pointers as API parameter is

are allowed to have

Software Modules shall avoid the duplication of code

shall be specified if it is called from interrupt context

shall provide an XML file that contains the meta data

32 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00065, SWS\_StbM\_00246

SWS\_StbM\_00041, SWS\_StbM\_00094, SWS\_StbM\_00196, SWS\_StbM\_00197, SWS\_StbM\_00201, SWS\_StbM\_00202, SWS\_StbM\_00214, SWS\_StbM\_00215, SWS\_StbM\_00219, SWS\_StbM\_00220, SWS\_StbM\_00224, SWS\_StbM\_00225, SWS\_StbM\_00229, SWS\_StbM\_00230, SWS\_StbM\_00234, SWS\_StbM\_00235, SWS\_StbM\_00264, SWS\_StbM\_00268, SWS\_StbM\_00269, SWS\_StbM\_00296, SWS\_StbM\_00298, SWS\_StbM\_00327, SWS\_StbM\_00340, SWS\_StbM\_00341, SWS\_StbM\_00348, SWS\_StbM\_00349, SWS\_StbM\_00379, SWS\_StbM\_00380, SWS\_StbM\_00386, SWS\_StbM\_00391, SWS\_StbM\_00392, SWS\_StbM\_00394, SWS\_StbM\_00404, SWS\_StbM\_00405, SWS\_StbM\_00406, SWS\_StbM\_00415, SWS\_StbM\_00416, SWS\_StbM\_00444, SWS\_StbM\_00445, SWS\_StbM\_00446, SWS\_StbM\_00447, SWS\_StbM\_00448, SWS\_StbM\_00449, SWS\_StbM\_00451, SWS\_StbM\_00452, SWS\_StbM\_00453, SWS\_StbM\_00454, SWS\_StbM\_00455, SWS\_StbM\_00456, SWS\_StbM\_00457, SWS\_StbM\_00488, SWS\_StbM\_00489, SWS\_StbM\_00494, SWS\_StbM\_00495, SWS\_StbM\_00498, SWS\_StbM\_00499, SWS\_StbM\_00502, SWS\_StbM\_00503

SWS\_StbM\_00057

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00041

forbidden for all AUTOSAR Basic Software Modules

function of each AUTOSAR Basic Software Module shall be named according the defined convention

shall report wake-up reasons

specifications shall specify at least in the description which other modules they require

configuration for detecting an

SRS\_BSW\_00373 The main processing

SRS\_BSW\_00375 Basic Software Modules

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type

SRS\_BSW\_00384 The Basic Software Module

notifications

SRS\_BSW\_00386 The BSW shall specify the

SRS\_BSW\_00398 The link-time configuration is

SRS\_BSW\_00399 Parameter-sets shall be

achieved on object code basis in the stage after compiling and before linking

located in a separate

after the code

segment and shall be loaded

SRS\_BSW\_00400 Parameter shall be selected SWS\_StbM\_00140

error

SRS\_BSW\_00385 List possible error

33 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00100, SWS\_StbM\_00121

SWS\_StbM\_00052, SWS\_StbM\_00249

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

SWS\_StbM\_00140

from multiple sets of parameters after code has been loaded and started

post-build configuration

multiple configuration sets

provide a function to read out the version information of

SRS\_BSW\_00412 - SWS\_StbM\_00140

a dedicated module implementation

the instances of BSW modules shall be done

pointer to a configuration structure as single

provided exclusively for one module shall be separated into a dedicated header file

the SW-C shall report error events only after the DEM is

status information is done

data consistency of data which is shared between

defined and documented in the BSW module description

be initialized shall be

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00405 BSW Modules shall support

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00413 An index-based accessing of

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00415 Interfaces which are

parameter

SRS\_BSW\_00416 The sequence of modules to

SRS\_BSW\_00417 Software which is not part of

SRS\_BSW\_00422 Pre-de-bouncing of error

SRS\_BSW\_00426 BSW Modules shall ensure

template

SRS\_BSW\_00428 A BSW module shall state if

or sequence

its main processing function(s) has to be executed in a specific order

SRS\_BSW\_00427 ISR functions shall be

configurable

fully operational.

within the DEM

BSW modules

34 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00273, SWS\_StbM\_00285

SWS\_StbM\_00513, SWS\_StbM\_00514

SRS\_BSW\_00429 Access to OS is restricted SWS\_StbM\_00020, SWS\_StbM\_00092

SRS\_BSW\_00432 Modules should have

SRS\_BSW\_00433 Main processing functions

SRS\_BSW\_00437 Memory mapping shall

separate main processing functions for read/receive and write/transmit data path

are only allowed to be called from task bodies provided by

the BSW Scheduler

during startup

SRS\_BSW\_00438 Configuration data shall be

SRS\_BSW\_00439 Enable BSW modules to

SRS\_BSW\_00440 The callback function

SRS\_BSW\_00453 BSW Modules shall be

SRS\_BSW\_00457 Callback functions of

SRS\_BSW\_00459 It shall be possible to

provide the possibility to define RAM segments which are not to be initialized

defined in a structure

invocation by the BSW module shall follow the signature provided by RTE to invoke servers via

handle interrupts

Rte\_Call API

harmonized

Application software

concurrently execute a service offered by a BSW module in different partitions

by the Basis SW

components shall be invoked

35 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

This chapter describes the actions, which shall be performed during StbM\_Init(). StbM\_Init() shall establish the initial state of the module to prepare the module

<span id="page-35-3"></span>Required basic software modules for the Synchronized Time-Base Manager must be available (running) before the Synchronized Time-Base Manager accesses them.

On invocation of StbM\_Init() each configured Time Base (refer to StbMSynchronizedTimeBase, **[ECUC\\_StbM\\_00003 :](#page-165-1)** ) shall be initialized with

For each Time Base the StbM shall initialize the corresponding event status

For each Time Base the StbM shall initialize the corresponding update counter

For each Time Base configured to be stored non-volatile (StbMStoreTimebaseNonVolatile == STORAGE\_AT\_SHUTDOWN), the Time Base value shall be loaded from NvM. In case the restore is not successful, the Time

**Note:** The further details on the NvM handling is intentionally left open. The implementer could choose e.g. between the ReadAll/WriteAll functionality from NvM; or explicit NvM-Block configuration and synchronization; also block restore via

zero and its synchronization status timeBaseStatus shall be set to 0x00.

<span id="page-35-2"></span>for the actual functionality of providing Global Time Bases to the *customers*.

<span id="page-35-0"></span>**7 Functional specification**

<span id="page-35-1"></span>**7.1 Startup behavior**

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

36 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-163-0)** ) is set to TRUE, the StbM shall initialize all Block Elements of the measurement recording table with zero (refer

For each Time Base the StbM shall initialize all of the corresponding User Data bytes

For each Time Base configured to be stored non-volatile (StbMStoreTimebaseNonVolatile == STORAGE\_AT\_SHUTDOWN), the value

A Global Time network contains of a Time Master and at least one Time Slave. The Time Master is distributing via Time Synchronization messages the Global Time Base to the connected Time Slaves for each Time Domain. For CAN and Ethernet, the Time Slave corrects the received Global Time Base by considering the Time Stamp at the transmitter side and the own generated receiver Time Stamp. For FlexRay, the Time Synchronization mechanism is based on the local time of the

The local instance of the Time Base (derived from a HW reference clock) will be updated with the latest received valid value of the Global Time Base and runs

autonomously until the next value of the Global Time Base is received.

to [7.3.11.3.1](#page-76-0) [Record Tables](#page-76-0) ).

**7.2 Shutdown behavior**

shall be stored to NvM latest at shutdown.

⌋ (RS\_TS\_00034)

<span id="page-36-0"></span>⌋ (RS\_TS\_00015)

**[SWS\_StbM\_00172]**⌈

<span id="page-36-1"></span>⌋ (RS\_TS\_00024)

<span id="page-36-2"></span>**7.3.1 Introduction**

FlexRay bus.

**7.3 Normal operation**

with 0.

[**SWS\_StbM\_00427**]⌈

37 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

TimesyncMsg

init

update

update

38 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

AUTOSAR CP R19-11

Global Time Synchronized / Offset

**Time Slave**

Time Base Reference Clock

Local Time Base per Time Domain

read access

39 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Figure 10: Offset Time Base to Synchronized Time Base relationship**

For an Offset Time Base with Time Domain number 17 the OFFSET Timesync

(Note that the OFS Sub-TLVs within the AUTOSAR TLV on Ethernet always contain 17 in the Time Domain field). However the underlying Synchronized Time Base could have Time Domain number 0, i.e., SYNC and FUP Timesync messages contain 0 in the Time Domain field. Another Offset Time Base with Time Domain number 18 (2 in the Time Domain field), is also based on the underlying Synchronized Time Base 0. An Offset Time Base might have leaps in time, e.g. after

Depending on its configuration the StbM may take one of the following three roles for

messages on CAN and FR always contain 17-16 = 1 in the Time Domain field

**Example**:

GPS time becomes available.

**7.3.1.2 Roles of the StbM**

Global Time Master

a Time Base:

 Time Slave Time Gateway

**7.3.1.1.2 Pure Local Time Bases**

For details of Pure Local Time Bases refer to [7.3.4.](#page-47-0)

In each role specific functionality is supported or not supported.

**Parameter:** FrTSynGlobalTimeDomainId

**Container**: FrTSynGlobalTimeDomain 1

…

…

**Configuration**

**FrTSyn**

Symbolic name reference

**Parameter:** FrTSynSynchronizedTimeBaseRef

**Container**: FrTSynGlobalTimeSlaver

40 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If Time Base "StbMSynchronizedTimeBase1" would have been referenced by only

**Example:** In [Figure 11](#page-39-0) the Time Base "StbMSynchronizedTimeBase1" is referenced

"FrTSynGlobalTimeDomain 1" from within a CanTSyn and a FrTSyn Timesync module, respectively. "CanTSynGlobalTimeDomain 1" is configured as a Time Master and "FrTSynGlobalTimeDomain 1" as a Time Slave. This makes the StbM a

<span id="page-39-0"></span>**Figure 11: Configuration of the StbM Role per Time Base**

**Container**: StbMSynchronizedTimeBase1

**Container**: StbMSynchronizedTimeBase2

**Configuration**

…

**Synchronized Time Base Manager**

**Parameter:** StbMSynchronizedTimeBaseIdentifier

**Parameter:**StbMIsSystemWideGlobalTimeMaster

**Parameter:** StbMSynchronizedTimeBaseIdentifier

**Parameter:** CanTSynGlobalTimeDomainId

**Container**: CanTSynGlobalTimeDomain 1

…

…

**Configuration**

**Parameter: …**

…

**CanTSyn**

**Parameter:** CanTSynSynchronizedTimeBaseRef

**Container**: CanTSynGlobalTimeMaster

by two Time Domains "CanTSynGlobalTimeDomain 1" and

Time Gateway for Time Base "StbMSynchronizedTimeBase1".

one of the Time Domains - "CanTSynGlobalTimeDomain 1" or

"FrTSynGlobalTimeDomain 1"- the StbM would have become a Time Master or a

**Note:** For system level representation of roles refer to figure 9.1 ("Big Picture of

A Global Time Master is the system wide origin for a given Time Base. Its Time Base

StbM\_GetMasterConfig() shall return the value of the configuration parameter StbMIsSystemWideGlobalTimeMaster (**[ECUC\\_StbM\\_00036 :](#page-166-0)** ) for the Time Base timeBaseId. This is to check, if the StbM is configured as system wide Global

In the role of a Time Slave the StbM updates its internally maintained local Time Base based on Global Time Base values, which are provided by the corresponding

A Time Gateway in the StbM is a Time Base which is referenced by one Time Slave and one or more Time Masters. The Time Slave, which references a StbM Time Gateway receives Timesync messages on the corresponding bus and passes the received Time Base values to the StbM (refer to [7.3.1](#page-36-2) "Introduction" for the basic mechanisms). Every Time Master referencing the Time Gateway retrieves the Gateway Time Base values from the StbM and transmits those on the bus. Depending on configuration the reception on slave side can or can not automatically

So, Timesync messages are not routed directly through an AUTOSAR Time

The Synchronized Time-Base Manager has to interpolate the local instance of the

Gateway. This is because routing delays need to be compensated.

from the Timesync Modules (for a Time Slave) and

Interpolation is done in principle according to the formula

derived from some kind of HW counter (refer to **ECUC\_StbM\_00047**).

Time Slave for Time Base "StbMSynchronizedTimeBase1", respectively.

AUTOSAR global time synchronization") in [\[17\]](#page-20-5)

values are distributed via the network to the Time Slaves.

**7.3.1.2.1 Global Time Master**

Time Master for a specific Time Base.

trigger the transmission on the master side.

**7.3.1.3 Interpolating the Global Time**

Global Time Base between the updates

from the application (for a Time Master)

**[SWS\_StbM\_00408]**⌈

⌋ (RS\_TS\_00029)

Timesync module.

**7.3.1.2.3 Time Gateway**

**7.3.1.2.2 Time Slave**

41 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Interpolation is done based on the Virtual Local Time, which is a local time reference

TL = TGSync + (TV – TVSync) \* r

 TL: Current value of the local instance of the Global Time TGSync: Global Time value (part of the Main Time Tuple)

TVSync: Virtual Local Time value (part of the Main Time Tuple)

Synchronized Time Bases and 0 for Offset Time Bases

r: optional Rate and Offset-By-Rate correction – if not used set to 1 for

For every Time Base there is more than one Time Tuple but there is only one Time Tuple which is used to interpolate the local instance of the Time Base. This Time

for a Time Master or Time Gateway: how is it transmitted by the Timesync

for a Time Slave or Time Gateway: how is it received by the Timesync

Regarding the interpolation by the StbM it is obvious that the precision depends on rounding effects and the granularity of the HW counters, e.g., if the Main Time Tuple would be updated in every StbM\_MainFunction() while the applied rate

If requesting a Global Time by the application would always lead to an update of the Main Tuple, the frequency of those requests would influence the precision as well.

It is therefore necessary to ensure that updates of the Main Time Tuple don't happen

after setting a new Global Time or a new Rate Correction value by the

 every time a Global Time value is requested by either StbM\_GetCurrentTime(), StbM\_GetCurrentTimeExtended() or

after obtaining a new Time Tuple from a Timesync Module

on every invocation of StbM\_MainFunction()

The precision of a Time Base depends on the handling of the Main Time Tuple:

TV: Current value of the Virtual Local Time

when and how is it interpolated by the StbM

The Main Time Tuple shall be updated however

The Main Time Tuple shall not be updated:

StbM\_BusGetCurrentTime()

TGSync and TVSync form the Main Time Tuple.

Tuple is denoted as the **Main Time Tuple**.

Modules

Modules

correction value is small.

application

too often.

With

42 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Once a new Time Tuple (denoted as **Received Time Tuple** [TGRx;TVRx]) is obtained from a Timesync Module (i.e., after reception of Timesync message(s)), the StbM determines a Time Tuple (denoted as **Synclocal Time Tuple** [TLSync;TVSync]) of the

local instance of the Global Time by using the Virtual Local Time of the Received

In case of actually performing Offset Correction By Rate Adaption (i.e., the mechanism is enabled and the prerequisites are fulfilled), the Main Time Tuple is not overwritten by the Received Time Tuple, instead the Main Time Tuple is overwritten

The Main Time Tuple can be updated if a certain time has elapsed since the last

The Main Time Tuple [TGSync;TVSync] is managed by the StbM. Each time TGSync is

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

by the Synclocal Time Tuple of the local instance of the Global Time.

updated, TVSync has to be updated as well and vice versa.

Otherwise the Main Time Tuple is overwritten by the Received Time Tuple.

Time Tuple as reference (i.e., TV = TVRx).

update (refer to **[\[SWS\\_StbM\\_00433\]](#page-42-1)**).

The Main Time Tuple shall only be updated

the Time Tuple structure:

to the StbM

<span id="page-42-1"></span>**[SWS\_StbM\_00433]**⌈

application

than 3s.

Timesync Module

**[\[SWS\\_StbM\\_00353\]](#page-60-0)**)

⌋ (RS\_TS\_00008, RS\_TS\_00002)

<span id="page-42-0"></span>accumulation of rounding errors.

**[SWS\_StbM\_00180]**⌈

StbMLocalTimeClock).

**7.3.2 Synchronized Time Bases**

43 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

After initialization the StbM shall maintain the Local Time of each Time Base autonomously via a hardware reference clock (referenced by

**Note:** While no Global Time Base value has yet been set/received (GLOBAL\_TIME\_BASE bit is not yet set), the StbM shall maintain the Local Time of each Time Base (i.e., progress the time) starting at the value restored from NvM or

**Note:** Progressing the time means that the Virtual Local Time as part of the Main Time Tuple needs to be retrieved once the Global Time part of the Main Time Tuple

For Time Domains 0 to 15 StbM\_GetCurrentTime() and StbM\_GetCurrentTimeExtended() shall return for the requested Time Domain the time of the Time Base, the related Status and the User Data. The current time of the Time Base shall be derived from the associated Virtual Local Time, which is derived from either the referenced OS counter, a GPT or a referenced Ethernet

If StbMLocalTimeHardware **[ECUC\\_StbM\\_00053 :](#page-176-1)** references a Gpt Channel as local time source for a Synchronized Time Base, the StbM shall derive the Virtual Local Time from the value of the corresponding GPT timer. The elapsed timer value

If EthIfGlobalTimeSupport (referenced via StbMLocalTimeHardware **[ECUC\\_StbM\\_00053 : ,](#page-176-1)** if set to EthTSynGlobalTimeDomain) is set to TRUE for a Synchronized Time Base, the StbM shall get the current value of the freerunning HW counter from the corresponding Ethernet Controller via EthIf\_GetCurrentTime(). If EthIf\_GetCurrentTime() returns either ETH\_UNCERTAIN or ETH\_INVALID for parameter timeQualPtr, the time value

For Time Domains 0 to 15 StbM\_GetCurrentTime(), StbM\_GetCurrentTimeExtended(), and StbM\_BusGetCurrentTime()shall return E\_NOT\_OK if the value of the associated Virtual Local Time could not be

at value 0 (depending on setting of StbMStoreTimebaseNonVolatile).

was either set to 0 or to the value restored from NvM.

controller (refer to StbMLocalTimeHardware). ⌋ (RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00014)

shall be read via Gpt\_GetTimeElapsed().

returned by EthIf\_GetCurrentTime() shall be ignored.

⌋ (RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00014)

related hardware counter was not yet activated.

⌋ (RS\_TS\_00008, RS\_TS\_00002)

⌋ (RS\_TS\_00008, RS\_TS\_00002)

⌋ (RS\_TS\_00008, RS\_TS\_00002)

**[SWS\_StbM\_00173]**⌈

**[SWS\_StbM\_00512]**⌈

**[SWS\_StbM\_00178]**⌈

**[SWS\_StbM\_00434]**⌈

**[SWS\_StbM\_00435]**⌈

retrieved.

44 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Note:** Retrieving a Virtual Local Time value may fail for several reasons, e.g., if the

For Time Base 0 to 15 StbM\_BusGetCurrentTime() shall return for the requested Time Domain the Time Tuple [TL;TV] of the Time Base, the related Status and the User Data. The current time of the Time Base shall be derived from the associated Virtual Local Time, which is derived from either the referenced OS counter, a GPT or a referenced Ethernet controller (refer to

Although the retrieved value of the Virtual Local Time and the time which is returned by StbM\_GetCurrentTime(), StbM\_GetCurrentTimeExtended(), and StbM\_BusGetCurrentTime() form a new Time Tuple [TL;TV], this tuple shall only replace the Main Time Tuple if the requirements as specified in

**Note:** Prohibiting the update of the Main Time Tuple after e.g. every invocation of StbM\_BusGetCurrentTime() and StbM\_GetCurrentTime() prevents

The StbM shall use the factor (StbMClockPrescaler/StbMClockFrequency) to convert the time of its local hardware reference clock to the actual time of the Virtual Local Time, if the Virtual Local Time is derived from a GPT or OsCounter (refer to

**Note:** Rationale is that a tick duration of the hardware reference clock does not

StbM\_GetCurrentVirtualLocalTime() shall return the value of the Virtual Local Time of the associated Time Base. For Offset Time Bases the Virtual Local

If the Virtual Local Time could not be determined (e.g., the underlying hardware counter was not yet activated), StbM\_GetCurrentVirtualLocalTime() shall

**Note:** StbM\_GetCurrentVirtualLocalTime() is called by the Timesync

worsening the precision of the requested Time Base due to rounding errors.

StbMLocalTimeHardware).

**[\[SWS\\_StbM\\_00433\]](#page-42-1)** are met.

**[SWS\_StbM\_00436]**⌈

**[SWS\_StbM\_00352]**⌈

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00437]**⌈

return E\_NOT\_OK.

**7.3.2.1 Global Time Master**

<span id="page-44-0"></span>**[SWS\_StbM\_00342]**⌈

⌋ (RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00014)

⌋ (RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00014)

**[ECUC\\_StbM\\_00053 :](#page-176-1)** StbMLocalTimeHardware).

⌋ (RS\_TS\_00006, RS\_TS\_00008, RS\_TS\_00033)

modules with an established protection against interruptions.

necessarily have to match the resolution of the Virtual Local Time.

Time of the referenced Synchronized Time Base shall be returned.

45 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

On a valid invocation of StbM\_SetGlobalTime() or StbM\_UpdateGlobalTime() the StbM shall update the Main Time Tuple of the

Within the functions StbM\_SetGlobalTime() and StbM\_UpdateGlobalTime() the StbM shall retrieve the value of the Virtual Local Time (as part of the Local Time

**Note:** In order to improve precision further it may be beneficial for applications to call StbM\_SetGlobalTime() or StbM\_UpdateGlobalTime() with locked interrupts.

For Time Bases 0 to 15 each invocation of StbM\_BusSetGlobalTime() shall update the corresponding Main Time Tuple and set the User Data and the Time

**Note:** To update the Main Time Tuple does not mean to automatically overwrite the

The StbM shall determine for Time Bases 0 to 15 on each invocation of StbM\_BusSetGlobalTime() the Synclocal Time Tuple [TLSync;TVSync] by using the value of the Virtual Local Time of the Received Time Tuple as reference (i.e., TVRx is used for TV when calculating TL in **[\[SWS\\_StbM\\_00355\]\)](#page-59-0)**. The Synclocal Time Tuple shall be determined using the Main Time Tuple before the Main Time Tuple itself is

An Offset Time Base only exists in combination with its underlying Synchronized

The **Absolute Time** value of an Offset Time Base is given by adding the **Offset Time** value of an Offset Time Base to the time value of the underlying Synchronized

StbM\_SetOffset() and StbM\_GetOffset() shall only accept Offset Time

tuple) **as soon as possible** in order to improve precision of the Time Base.

corresponding Synchronized Time Base.

⌋ (RS\_TS\_00010, RS\_TS\_00002)

**7.3.2.2 Time Slave**

**[SWS\_StbM\_00179]**⌈

Base Status accordingly.

<span id="page-45-1"></span>**[SWS\_StbM\_00438]**⌈

updated.

Time Base.

Time Base.

**[SWS\_StbM\_00191]**⌈

Bases with a timeBaseId 16 to 31. ⌋ (RS\_TS\_00012, RS\_TS\_00013)

⌋ (RS\_TS\_00007, RS\_TS\_00009)

⌋ (RS\_TS\_00007, RS\_TS\_00009)

<span id="page-45-0"></span>**7.3.3 Offset Time Bases**

Main Time Tuple with the Received Time Tuple.

46 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For Time Bases 16 to 31 the StbM\_GetCurrentTime() and StbM\_GetCurrentTimeExtended() shall return for the requested Time Base an absolute time value calculated by adding the given offset to the current Time Base of

Configuration Constraint: The parameter StbMOffsetTimeBase shall only be valid

Each valid invocation of StbM\_SetOffset() shall update the Main Time Tuple of the corresponding Offset Time Base. The Offset Time value and the User Data shall

Each invocation of StbM\_GetOffset() shall return the Offset Time value and the

On invocation of StbM\_SetGlobalTime() or StbM\_UpdateGlobalTime() for Time Bases 16 to 31 the StbM shall check the GLOBAL\_TIME\_BASE bit within timeBaseStatus of the underlying Synchronized Time Base and shall return

1. the StbM shall calculate the Offset Time by obtaining the actual Time Base value of the underlying Synchronized Time Base and subtract that from the Absolute Time value which is passed by StbM\_SetGlobalTime() or

a) if the calculated Offset Time value is equal or greater than zero, the StbM shall update the corresponding Offset Time Base with the calculated Offset Time value and the User Data that was passed by

b) otherwise (calculated Offset Time value is less than zero) the StbM shall return E\_NOT\_OK via StbM\_SetGlobalTime() or

the referenced Time Base via StbMOffsetTimeBase (**[ECUC\\_StbM\\_00030 :](#page-170-0)** ).

for StbMSynchronizedTimeBaseIdentifier 16 to 31.

**[SWS\_StbM\_00177]**⌈

⌋ (RS\_TS\_00013)

**[SWS\_StbM\_00193]**⌈

<span id="page-46-0"></span>**[SWS\_StbM\_00190]**⌈

be set accordingly.

**[SWS\_StbM\_00192]**⌈

<span id="page-46-1"></span>**[SWS\_StbM\_00304]**⌈

E\_NOT\_OK if is not set.

2.

⌋ (RS\_TS\_00013)

⌋ (RS\_TS\_00012, RS\_TS\_00013)

⌋ (RS\_TS\_00013, RS\_TS\_00015)

⌋ (RS\_TS\_00013, RS\_TS\_00014)

If the GLOBAL\_TIME\_BASE bit is set:

StbM\_UpdateGlobalTime()

User Data of the corresponding Offset Time Base.

**7.3.3.1 Global Time Master**

47 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

StbM\_SetGlobalTime() or StbM\_UpdateGlobalTime(),

StbM\_UpdateGlobalTime(), respectively.

For Time Bases 16 to 31 each invocation of StbM\_BusSetGlobalTime() shall update the corresponding Main Time Tuple and set the User Data and the Time

**Note:** To update the Main Time Tuple does not mean to automatically overwrite the

The StbM shall determine for Time Bases 16 to 31 on each invocation of StbM\_BusSetGlobalTime() the Synclocal Time Tuple [TLSync;TVSync] by using the value of the Virtual Local Time of the Received Time Tuple as reference (i.e., TVRx is used for TV when calculating TL in **[\[SWS\\_StbM\\_00355\]](#page-59-0)**). The Synclocal Time Tuple shall be determined using the Main Time Tuple before the Main Time Tuple is

A Pure Local Time Base will only locally be set and read. A Pure Local Time Base behaves like a Synchronized Time Base since it progresses in time, however it is not synchronized via Timesync modules. So, only a subset of APIs is supported by Pure Local Time Base. Pure Local Time Bases behaving like an Offset Time Bases are

After initialization the StbM shall maintain the Time of each Pure Local Time Base autonomously via a hardware reference clock (referenced by

**Note:** While no Time Base value has yet been set (GLOBAL\_TIME\_BASE bit is not yet set), the StbM shall maintain the time value of each Pure Local Time Base (i.e.,

For Pure Local Time Bases StbM\_GetCurrentTime() and StbM\_GetCurrentTimeExtended() shall return the User Data as set by StbM\_SetGlobalTime(), StbM\_UpdateGlobalTime() or

StbM\_SetUserData() by the local Pure Local Time Master.

**7.3.3.2 Time Slave**

**[SWS\_StbM\_00393]**⌈

Base Status accordingly.

<span id="page-47-2"></span>**[SWS\_StbM\_00439]**⌈

updated.

not supported.

**[SWS\_StbM\_00413]**⌈

**[SWS\_StbM\_00398]**⌈

⌋ (RS\_TS\_00015)

<span id="page-47-1"></span>**[SWS\_StbM\_00399]**⌈

StbMLocalTimeClock).

⌋ (RS\_TS\_00008, RS\_TS\_00002)

progress the time) starting at the value 0.

⌋ (RS\_TS\_00007, RS\_TS\_00009)

⌋ (RS\_TS\_00007, RS\_TS\_00009)

<span id="page-47-0"></span>**7.3.4 Pure Local Time Bases**

Main Time Tuple with the Received Time Tuple.

48 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

0: No Timeout occurred - neither for Offset nor

1: Timeout occurred for Offset or for referenced

Time Base is synchronous to Global Offset Time

1: Local Offset or referenced Synchronized Time Base updates are based on a Time Gateway below the Global Time Master

Time Base are based on Local Time Base reference clock only (never synchronized with

1: Local Offset and referenced Synchronized Time Base have been synchronized with Global

time for the Offset and referenced Synchronized

1: Leap into the future within the received time for the Offset or referenced Synchronized Time

for the Offset and referenced Synchronized

1: Leap into the past within the received time for

for referenced Synchronized Time Base

Synchronized Time Base

For Pure Local Time Bases all bits of the Time Base status timeBaseStatus shall

GLOBAL\_TIME\_BASE shall be set to 1, by a valid invocation of StbM\_SetGlobalTime() or StbM\_UpdateGlobalTime() and only set to 0 by

For Offset Time Bases StbM\_GetCurrentTime() and StbM\_GetCurrentTimeExtended() shall derive the status timeBaseStatus to be returned with the actual time value as follows from the status of the actual Offset Time Base and the Synchronized Time Base (referenced via parameter

**Description**

Reserved Bit 1 Bit 1: Always 0 (reserved for future usage) SYNC\_TO\_GATEWAY Bit 2 0: Local Offset and referenced Synchronized

Master

GLOBAL\_TIME\_BASE Bit 3 0: Local Offset or referenced Synchronized

Global Time Base)

Time Base at least once

Bit 4 0: No leap into the future within the received

Base exceeds a configured threshold

Bit 5 0: No leap into the past within the received time

be set to 0, except for bit GLOBAL\_TIME\_BASE.

StbMOffsetTimeBase (**[ECUC\\_StbM\\_00030 :](#page-170-0)** ):

**Position**

(LSB)

StbM\_Init(). ⌋ (RS\_TS\_00009)

<span id="page-48-0"></span>**7.3.5 Synchronization State**

**Bit Name Bit** 

TIMEOUT Bit 0

TIMELEAP\_FUTURE

TIMELEAP\_PAST

**[SWS\_StbM\_00261]**⌈

49 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Time Base

Time Base

the Offset or referenced Synchronized Time

Base exceeds a configured threshold

For Synchronized Time Bases StbM\_GetTimeBaseStatus() shall return

For Offset Time Bases StbM\_GetTimeBaseStatus() shall return

[ECUC\\_StbM\\_00030 : \)](#page-170-1) via syncTimeBaseStatus.

For Pure Local Time Bases StbM\_GetTimeBaseStatus() shall return

the status of the corresponding Synchronized Time Base via

the status of the corresponding Offset Time Base via

the status of the related Synchronized Time Base (referenced by

the status of the corresponding Time Base (refer to **[\[SWS\\_StbM\\_00399\]](#page-47-1)**) via

On a valid invocation of StbM\_SetGlobalTime(), StbM\_UpdateGlobalTime(), or StbM\_SetOffset() the StbM shall set the GLOBAL\_TIME\_BASE bit within

Usually a Time Slave starts its local Time Base from 0. So, after initialization the 1st check against StbMTimeLeapFutureThreshold / StbMTimeLeapPastThreshold would most likely always fail and the TIMELEAP\_FUTURE / TIMELEAP\_PAST bit would be always set. To avoid this, threshold monitoring will start only after a first valid Time Base value has been

timeBaseStatus of the corresponding Time Base and shall clear all other bits.

⌋ (RS\_TS\_00005)

⌋ (RS\_TS\_00005)

**[SWS\_StbM\_00181]**⌈

⌋ (RS\_TS\_00009)

**7.3.5.2 Time Slaves**

**[SWS\_StbM\_00182]**⌈

received.

**7.3.5.1 Global Time Master**

**[SWS\_StbM\_00262]**⌈

syncTimeBaseStatus and 0 via offsetTimeBaseStatus

offsetTimeBaseStatus and

syncTimeBaseStatus and 0 via offsetTimeBaseStatus

50 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For Synchronized and Offset Time Bases for which the StbM is configured as Time Slave or Time Gateway, an invocation of StbM\_BusSetGlobalTime() shall check, if the Global Time difference between the Received Time (i.e., the updated Time Base value) and the Synclocal Time (i.e., the current Time Base value) exceeds the configured threshold of StbMTimeLeapFutureThreshold (**[ECUC\\_StbM\\_00041 :](#page-169-0)** 

), i.e., TGRx - TLSync > StbMTimeLeapFutureThreshold, if at least one Time Base

In case the threshold is exceeded the StbM shall set the TIMELEAP\_FUTURE bit

If the next StbMClearTimeleapCount updates are within the threshold of StbMTimeLeapFutureThreshold the StbM shall clear the TIMELEAP\_FUTURE bit

For Synchronized and Offset Time Bases for which the StbM is configured as Time Slave or Time Gateway, an invocation of StbM\_BusSetGlobalTime() shall check, if the Global Time difference between the Synclocal Time (i.e., the current Time Base value) and the Received Time (i.e., the updated Time Base value) exceeds the configured threshold of StbMTimeLeapPastThreshold (**[ECUC\\_StbM\\_00042 :](#page-169-1)** ), i.e., TLSync - TGRx > StbMTimeLeapPastThreshold, if at least one Time Base

In case the threshold is exceeded the StbM shall set the TIMELEAP\_PAST bit within

If the next StbMClearTimeleapCount updates are within the threshold of StbMTimeLeapPastThreshold the StbM shall clear the TIMELEAP\_PAST bit

**Note**: After a longer timeout a time leap is likely to be detected (either StbMTimeLeapFutureThreshold or StbMTimeLeapPastThreshold is exceeded), although the time drift was within the acceptable range. A time leap could also occur if a Time Slaves continues operating while a Time Master performs a

value has been successfully received before.

within timeBaseStatus of the Time Base.

within timeBaseStatus of the Time Base.

A threshold of 0 shall deactivate this check.

value has been successfully received before.

timeBaseStatus of the Time Base.

within timeBaseStatus of the Time Base.

A threshold of 0 shall deactivate this check.

 TLSync = Global Time part of the Synclocal Time Tuple TGRx = Global Time part of the Received Time Tuple

⌋ (RS\_TS\_00009)

⌋ (RS\_TS\_00009)

restart.

situations.

**[SWS\_StbM\_00305]**⌈

 TLSync = Global Time part of the Synclocal Time Tuple TGRx = Global Time part of the Received Time Tuple

With:

With:

51 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Additional measures could be taken on application level to cope with those

**Note**: If set, a TIMELEAP\_FUTURE/TIMELEAP\_PAST bit remains set while a timeout is active (i.e., while the TIMEOUT bit is set) and also beyond, if StbMClearTimeleapCount updates within the threshold of StbMTimeLeapFutureThreshold/StbMTimeLeapPastThreshold have not yet

For Synchronized and Offset Time Bases for which the StbM is configured as Time Slave or Time Gateway StbM\_GetTimeLeap() shall return the Global Time difference between the Received Time and the Synclocal Time, i.e., TGRx - TLSync, which is calculated upon each, except the very first, valid invocation of

If the calculated time difference exceeds the value range of the timeJump parameter of StbM\_GetTimeLeap() the returned time difference shall be limited to either the maximum negative or the maximum positive value of the type of

StbM\_GetTimeLeap() shall return E\_NOT\_OK until the second valid invocation of

For Synchronized and Offset Time Bases for which the StbM is configured as Time Slave or Time Gateway, the StbM shall observe the timeout StbMSyncLossTimeout (**[ECUC\\_StbM\\_00028 :](#page-169-2)** ). The timeout shall be measured

If the timeout occurs, the StbM shall set the TIMEOUT bit within timeBaseStatus

**Note:** Refer to notes beneath **[\[SWS\\_StbM\\_00187\]](#page-51-0)** for suitable time references for

For Synchronized and Offset Time Bases for which the StbM is configured as Time Gateway, the StbM shall set the SYNC\_TO\_GATEWAY bit within timeBaseStatus of

An invocation of StbM\_BusSetGlobalTime() shall clear the TIMEOUT bit.

determining the StbMSyncLossTimeout (**[ECUC\\_StbM\\_00028 :](#page-169-2)** ) timeout.

the Time Base when a timeout occurs (refer to **[\[SWS\\_StbM\\_00183\]](#page-51-1)**).

StbM\_BusSetGlobalTime() for the corresponding Time Base.

 TLSync = Global Time part of the Synclocal Time Tuple TGRx = Global Time part of the Received Time Tuple

StbM\_BusSetGlobalTime() for the corresponding Time Base.

from last invocation of StbM\_BusSetGlobalTime().

timeJump (refer to [StbM\\_TimeDiffType\)](#page-143-0).

happened.

With

**[SWS\_StbM\_00425]**⌈

⌋ (RS\_TS\_00009)

of the Time Base.

<span id="page-51-0"></span>**[SWS\_StbM\_00187]**⌈

⌋ (RS\_TS\_00025, RS\_TS\_00009)

⌋ (RS\_TS\_00025, RS\_TS\_00009)

<span id="page-51-1"></span>**[SWS\_StbM\_00183]**⌈

52 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Note:** The Global Time is only suitable as a time reference for determining the StbMSyncLossTimeout (**[ECUC\\_StbM\\_00028 :](#page-169-2)** ) timeout, if time leap detection is configured appropriately - otherwise time leaps may shorten or lengthen the time

Instead the timeout StbMSyncLossTimeout (**[ECUC\\_StbM\\_00028 :](#page-169-2)** ) should be

In case of time span measurement based on the Virtual Local Time, the StbM shall check for a timeout condition of a Time Base within StbM\_MainFunction() and all API functions, which return the Time Base Status (e.g.

In case of time span measurement based on counting invocations of the StbM\_MainFunction the StbM shall check for a timeout condition of a Time Base within StbM\_MainFunction(). When determining the number of invocations based on StbMMainFunctionPeriod (**[ECUC\\_StbM\\_00027 :](#page-163-1)** ) and StbMSyncLossTimeout (**[ECUC\\_StbM\\_00028 :](#page-169-2)** ), it has to be ensured, that the

Since a Status Notification is triggered inside StbM\_MainFunction(), the other functions like e.g StbM\_GetTimeBaseStatus() might detect a timeout condition sooner than the corresponding Status Notification is actually triggered. Such a

Every invocation of StbM\_BusSetGlobalTime() shall set the SYNC\_TO\_GATEWAY bit within timeBaseStatus of the Time Base to the value of the SYNC\_TO\_GATEWAY bit within timeBaseStatus of the timeStampPtr argument

For Synchronized and Offset Time Bases for which the StbM is configured as Time Slave or Time Gateway, an invocation of StbM\_BusSetGlobalTime() shall set the GLOBAL\_TIME\_BASE bit within timeBaseStatus of the Time Base. Once set,

by counting invocations of the main function StbM\_MainFunction()

StbM\_GetTimeBaseStatus() or StbM\_GetCurrentTime().

resulting timespan is not shorter than StbMSyncLossTimeout.

delayed Status Notification is considered acceptable.

passed to StbM\_BusSetGlobalTime().

<span id="page-52-0"></span>**7.3.6 Immediate Time Synchronization**

Timesync messages on the bus).

interval unacceptably.

**[SWS\_StbM\_00184]**⌈

⌋ (RS\_TS\_00009)

**[SWS\_StbM\_00185]**⌈

the bit is never cleared. ⌋ (RS\_TS\_00009)

based on the Virtual Local Time or

measured either

53 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

All Timesync Modules are working independently of the StbM regarding the handling of the bus-specific Time Synchronization protocol (i.e. autonomous transmission of

Nevertheless it is necessary, that the StbM provides an interface, based on a timeBaseUpdateCounter, to allow the Timesync Modules to detect, if a Time Base has been updated or not and thus may perform an immediate transmission of

StbM\_GetTimeBaseUpdateCounter() allows the Timesync Modules to detect, whether a Time Base should be transmitted immediately in the subsequent

StbM\_GetTimeBaseUpdateCounter() shall return the value of the

For Synchronized and Offset Time Bases, the timeBaseUpdateCounter of a

 For Synchronized and Offset Time Bases on a valid invocation of StbM\_SetGlobalTime(), StbM\_BusSetGlobalTime(), or

the StbM shall increment the timeBaseUpdateCounter of the corresponding

**Note:** For Offset Time Bases the term "corresponding Time Base" refers to the

**Note:** StbM\_UpdateGlobalTime() can be used instead of StbM\_SetGlobalTime(), if the StbM shall not increment the

User Data is part of each Global Time Base. User Data is set by the Global Time

User Data can be used to characterize the Time Base, e.g., regarding the quality of

User Data consists of up to three bytes. Due to the frame format of various Timesync messages it is not possible to transmit all three bytes on every bus system. It is the

Master of each Time Base and distributed as part of the Timesync messages.

for Offset Time Bases on a valid invocation of StbM\_SetOffset(),

Offset Time Base only and not to the underlying Synchronized Time Base.

At 255 the timeBaseUpdateCounter shall wrap around to 0.

<span id="page-53-0"></span>timeBaseUpdateCounter of the corresponding Time Base.

the underlying clock source or regarding the progress of time.

Timesync messages, e.g. to speed up re-synchronization.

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

**[SWS\_StbM\_00351]**⌈

54 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

responsibility of the system designer to only use those User Data bytes that can be

All functions that are setting User Data shall only set as many User Data bytes as defined within the userDataLength element of the StbM\_UserDataType

If userDataLength is equal to 0, no User Data bytes shall be set. User Data bytes

The Synchronized Time-Base Manager provides the ability for Time Slaves to

For Global Time Masters the StbM provides the ability to perform Rate Correction of

Rate Correction detects and eliminates rate deviations of local instances of Time Bases. Rate Correction determines the rate deviation in the scope of a measurement. This rate deviation is used as correction factor which the StbM uses to correct the Time Base's time whenever it is determined (e.g., in the scope of

**Note:** Applying rate correction is inaccurate for short intervals (and for small rate

The StbM shall not perform Rate Correction when the measurement duration StbMRateCorrectionMeasurementDuration (**[ECUC\\_StbM\\_00054 :](#page-173-0)** ) is set to

For Rate Correction measurements, the StbM shall evaluate the TIMELEAP\_FUTURE and TIMELEAP\_PAST flags during measurements. The StbM shall discard the

Time Correction can be configured individually for each Time Base.

StbM\_GetCurrentTime() or StbM\_BusGetCurrentTime()).

**7.3.8.1 Rate Correction Measurement (for Time Slaves)**

distributed inside the vehicle network.

that are not set shall remain at their previous value.

**[SWS\_StbM\_00381]**⌈

<span id="page-54-0"></span>⌋ (RS\_TS\_00015)

their Time Base(s).

deviation values).

⌋ (RS\_TS\_00018)

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00376]**⌈

measurement, if any of the flags equals "Set".

zero.

<span id="page-54-1"></span>**[SWS\_StbM\_00377]**⌈

**7.3.8 Time Correction**

perform Rate and Offset Correction.

structure.

55 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For Rate Correction measurements, the StbM shall evaluate state changes of the SYNC\_TO\_GATEWAY flag during measurements. The StbM shall discard the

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

**[SWS\_StbM\_00375]**⌈

⌋ (RS\_TS\_00018)

⌋ (RS\_TS\_00018)

⌋ (RS\_TS\_00018)

⌋ (RS\_TS\_00018)

⌋ (RS\_TS\_00018)

<span id="page-55-0"></span>**[SWS\_StbM\_00370]**⌈

⌋(RS\_TS\_00018)

**Measurement #**

<span id="page-55-1"></span>**[SWS\_StbM\_00371]**⌈

**[SWS\_StbM\_00372]**⌈

**[SWS\_StbM\_00373]**⌈

**[SWS\_StbM\_00374]**⌈

measurement if the flag state changes.

deviation of each configured Time Base.

StbMRateCorrectionMeasurementDuration

**Figure 12: Visualization of two parallel measurements**

measurement on the basis of the Virtual Local Time.

measurement marks the start of the next measurement.

reception of time values for Synchronized or Offset Time Bases.

56 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Note:** Simply counting StbM\_BusSetGlobalTime() calls (caused by incoming Timesync messages) and deriving the timespan, which has passed from the cycle

During runtime the StbM shall determine the timespan of a Rate Correction

AUTOSAR CP R19-11

**t**

time, may lead to incorrect results, because the Timesync cycle time is allowed to

The Global Time is only suitable as a time reference for determining the timespan of a Rate Correction measurement, if time leap detection is configured appropriately -

otherwise time leaps may shorten or lengthen the time interval unacceptably.

by counting invocations of the main function StbM\_MainFunction()

In the latter case, when determining the number of invocations based on StbMMainFunctionPeriod (**[ECUC\\_StbM\\_00027 :](#page-163-1)** ) and StbMRateCorrectionMeasurementDuration (**[ECUC\\_StbM\\_00054 :](#page-173-0)** ), it has to be ensured, that the resulting timespan is not shorter than

**Note:** For implementation details of the timespan measurement refer to Note after

The StbM shall perform as many simultaneous Rate Correction measurements as configured by parameter: StbMRateCorrectionsPerMeasurementDuration

Simultaneous Rate Correction measurements shall be started with a defined offset (ton) to yield Rate Corrections evenly distributed over the measurement duration.

to<sup>n</sup> = n \* (StbMRateCorrectionMeasurementDuration / StbMRateCorrectionsPerMeasurementDuration) (where 'n' is the zero-based

**Note:** If a Rate Correction measurement start is delayed e.g. due to a late reception of time values for Synchronized or Offset Time Bases (refer also to **[\[SWS\\_StbM\\_00371\]](#page-55-1)**) such, that it would coincide with the start of a later simultaneous Rate Correction measurement, then the delayed measurement should be discarded and only the most recent one should be started. That is, only one of the simultaneous measurements is started at any reception of time values for

Instead the timespan should be determined either based on the Virtual Local Time or

StbMRateCorrectionMeasurementDuration.

**[\[SWS\\_StbM\\_00370\]](#page-55-0)**.

**[SWS\_StbM\_00368]**⌈

(**[ECUC\\_StbM\\_00055 :](#page-174-0)** ).

⌋ (RS\_TS\_00018)

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00366]**⌈

**[SWS\_StbM\_00367]**⌈

index of the current measurement).

Synchronized or Offset Time Bases.

vary.

57 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

At the start of a Rate Correction measurement, the StbM shall store the Received Time Tuple that is passed in the scope of the function

**Note:** The implementation can, e.g., be realized by storing the relevant time snapshots in chained lists. Alternatively, measurements can be seen as objects,

which store their relevant data and can be used independently.

StbM\_BusSetGlobalTime(). The elements of the stored Time Tuple have the

At the end of the Rate Correction measurement, the StbM shall store the Received Time Tuple that is passed in the scope of the function StbM\_BusSetGlobalTime(). The elements of the stored Time Tuple have the

**Note:** This is equivalent to an atomic Time Tuple assigment: [TGStop;TVStop] =

At the end of a Rate Correction measurement, the StbM shall calculate the resulting

**Note:** To determine the resulting rate deviation the value 1 has to be subtracted from

The StbM shall use the same value for rrc and rorc until a new value has been

**Note:** A newly calculated Rate Correction rrc or rorc is only applied to following time

At the end of a Rate Correction measurement, the StbM shall calculate the resulting

**Note:** This is equivalent to an atomic Time Tuple assigment: [TGStart;TVStart] =

 TGStart – Global Time part of the Received Time Tuple TVStart –Virtual Local Time part of the Received Time Tuple

TGStop – Global Time part of the Received Time Tuple

correction rate (rrc) for Synchronized Time Bases as shown:

correction rate (rorc) for Offset Time Bases as shown:

rorc = (TGStop - TGStart) / (TVStop - TVStart) + 1

TVStop – Virtual Local Time part of the Received Time Tuple

following denotation:

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00364]**⌈

following denotation:

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00361]**⌈

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00362]**⌈

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00360]**⌈

⌋ (RS\_TS\_00018)

rrc.

calculated.

calculations.

rrc = (TGStop – TGStart) / (TVStop- TVStart)

[TGRx;TVRx]

[TGRx;TVRx]

58 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Note:** +1 is added for formal reasons in the formula for rorc. This is to have in **[\[SWS\\_StbM\\_00397\]](#page-58-0)** and **[\[SWS\\_StbM\\_00412\]](#page-58-1)** aligned value ranges for rate

For Time Bases with StbMSynchronizedTimeBaseIdentifier 0 to 31 (**[ECUC\\_StbM\\_00021 :](#page-168-0)** ) and StbMIsSystemWideGlobalTimeMaster = False (**[ECUC\\_StbM\\_00036 :](#page-166-0)** ), the StbM shall return on invocation of StbM\_GetRateDeviation() the rate deviation, which has been calculated for that Time Base (i.e., rrc -1 for Synchronized Time Bases or rorc - 1 for Offset Time Bases).

If no rate deviation has been calculated, StbM\_GetRateDeviation() shall return

For a Synchronized Time Base the StbM shall use rrc = 1, if a valid correction rate (rrc) has not yet been calculated or is not being calculated (refer

For an Offset Time Base the StbM shall use rorc = 1, if a valid correction rate (rorc) has not yet been calculated or is not being calculated (refer **[\[SWS\\_StbM\\_00377\]](#page-54-1)**)

Time interpolation happens whenever the current value of the local instance of a Time Base shall be determined. The calculation is based on the Main Time Tuple.

If Rate Correction is enabled for a given Time Base the calculation includes the Calculated Rate Correction value (rrc for Synchronized Time Bases, rorc for Offset

Whenever a new Global Time Tuple is received, there is a difference between the received Global Time and the Global Time of the Synclocal Time Tuple (see **[\[SWS\\_StbM\\_00438\]](#page-45-1)**, **[\[SWS\\_StbM\\_00439\]](#page-47-2)**). This difference is denoted as offset.

 Offset Correction By Jump: the Main Time Tuple is overwritten by the Received Time Tuple, i.e., the time of the local instance of the Time Base

 Offset Correction By Rate Adaption: the Main Time Tuple is not overwritten by the Received Time Tuple, instead the applied Rate Correction is adapted such that the existing offset is steadily reduced to zero within a configured time span. Offset Correction By Rate Adaption can only be applied if Rate

<span id="page-58-2"></span>**7.3.8.2 Time Interpolation, Rate and Offset Correction (for Time Slaves)**

correction rorc and rrc and the corresponding rate deviation values.

**[\[SWS\\_StbM\\_00377\]](#page-54-1)**) but shall be applied (refer to [7.3.8.2\)](#page-58-2).

<span id="page-58-0"></span>**[SWS\_StbM\_00397]**⌈

E\_NOT\_OK.

⌋ (RS\_TS\_00018)

⌋ (RS\_TS\_00018)

Time Bases).

<span id="page-58-1"></span>**[SWS\_StbM\_00412]**⌈

but shall be applied (refer to [7.3.8.2\)](#page-58-2).

Offset Correction can be done in two ways:

Correction is enabled, of course.

jumps to the value of the received Global Time.

59 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The StbM shall calculate the Global Time offset (i.e., difference) between the Received Time and the Synclocal Time upon each, except the very first, valid invocation of StbM\_BusSetGlobalTime(). The elements of the Time Tuples used

The StbM shall calculate the current value of a Time Base based on the Main Tuple

for calculating the Global Time offset have the following denotation:

 TLSync = Global Time part of the Synclocal Time Tuple TGRx = Global Time part of the Received Time Tuple

and the current rate correction term according to:

TL = Current value of the Time Base

TV = Current value of the Virtual Local Time

shall use the factor rrc for the rate correction term r:

shall use the factor rorc for the rate correction term r:

**[\[SWS\\_StbM\\_00356\]](#page-60-1)** or **[\[SWS\\_StbM\\_00355\]](#page-59-0)**.

**[\[SWS\\_StbM\\_00356\]](#page-60-1)** or **[\[SWS\\_StbM\\_00353\]](#page-60-0)**.

TVSync = Virtual Local Time part of the Main Time Tuple

r = Current rate for correcting the local instance of the Time Base

For Synchronized Time Bases and if rate correction is enabled (see **[\[SWS\\_StbM\\_00377\]\)](#page-54-1)** and if the absolute value of the time offset between the Received Time and the Synclocal Time (abs(TGRx - TLSync)) is equal or greater than StbMOffsetCorrectionJumpThreshold (**[ECUC\\_StbM\\_00056 :](#page-173-1)** ), the StbM

Otherwise r shall be set to 1, unless r shall be set accordingly to

For Offset Time Bases and if rate correction is enabled (see **[\[SWS\\_StbM\\_00377\]\)](#page-54-1)** and if the absolute value of the time offset between the Received Time and the Synclocal Time (abs(TGRx - TLSync)) is equal or greater than StbMOffsetCorrectionJumpThreshold (**[ECUC\\_StbM\\_00056 :](#page-173-1)** ), the StbM

TGSync = Global Time part of the Main Time Tuple

**[SWS\_StbM\_00359]**⌈

⌋ (RS\_TS\_00018)

⌋ (RS\_TS\_00018)

r = rrc

⌋ (RS\_TS\_00018)

<span id="page-59-1"></span>**[SWS\_StbM\_00441]**⌈

r = rorc - 1

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00440]**⌈

With:

<span id="page-59-0"></span>**[SWS\_StbM\_00355]**⌈

TL = TGSync + (TV - TVSync) \* r

60 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Otherwise r shall be set to 0, unless r shall be set accordlingly to

If rate correction is enabled (see **[\[SWS\\_StbM\\_00377\]\)](#page-54-1)** and if the absolute value of the time offset between the Received Time and the Synclocal Time (abs(TGRx - TLSync)) is smaller than StbMOffsetCorrectionJumpThreshold (**[ECUC\\_StbM\\_00056 :](#page-173-1)** ), the StbM shall correct the time offset by temporarily

This rate correction term shall be applied for the duration defined by parameter StbMOffsetCorrectionAdaptionInterval (**[ECUC\\_StbM\\_00057 :](#page-173-2)** ), starting when obtaining the Received Time Tuple (i.e., it shall be applied as long as (TV - TVSync) (see **[\[SWS\\_StbM\\_00355\]](#page-59-0)**) is smaller than

If an additional rate has been applied (Offset Correction By Rate Adaption according to **[\[SWS\\_StbM\\_00356\]](#page-60-1)**), the StbM shall **after** the period of StbMOffsetCorrectionAdaptionInterval (i.e., (TV - TVSync) (see **[\[SWS\\_StbM\\_00355\]](#page-59-0)**) is larger or equal than StbMOffsetCorrectionAdaptionInterval) insert the following two steps if it needs to calculate the current value of a Time Base as defined by

1. It shall first calculate a temporary Time Tuple [TLTemp;TVTemp] using the

operation to the values of the temporary Time Tuple [TLTemp;TVTemp].

Then the calculation in **[\[SWS\\_StbM\\_00355\]](#page-59-0)** shall be done by using the updated Main Time Tuple, the current value of the Virtual Local Time and r = rrc respective r =

TV = TVTemp = TVSync + StbMOffsetCorrectionAdaptionInterval

2. Afterwards the Main Time Tuple [TGSync;TVSync] shall be set by an atomic

<span id="page-60-1"></span>**[SWS\_StbM\_00356]**⌈

applying an additional rate (roc) to r:

roc shall be calculated as shown:

⌋ (RS\_TS\_00018, RS\_TS\_00019)

<span id="page-60-0"></span>**[SWS\_StbM\_00353]**⌈

**[SWS\_StbM\_00355]:**

(rorc – 1).

⌋ (RS\_TS\_00018)

roc = (TGRx – TLSync) / (TCorrInt)

With:

r = rrc + roc (for Synchronized Time Bases) r = (rorc – 1) + roc (for Offset Time Bases)

StbMOffsetCorrectionAdaptionInterval).

formula in **[\[SWS\\_StbM\\_00355\]](#page-59-0)** with

r = rrc + roc (for Synchronized Time Bases) r = (rorc – 1) + roc (for Offset Time Bases) TLTemp shall be set to the resulting value TL

 TCorrInt = StbMOffsetCorrectionAdaptionInterval TLSync = Global Time part of the Synclocal Time Tuple TGRx = Global Time part of the Received Time Tuple

61 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Note:** It is possible for the StbM to perform the first two steps (i.e., to update the Main Time Tuple) in its Main Function after expiration of StbMOffsetCorrectionAdaptionInterval without being requested to calculate the current time. However, since a request to calculate the current time might occur after expiration of StbMOffsetCorrectionAdaptionInterval but before the next Main Function invocation, it is not possible to always decouple the

If StbMOffsetCorrectionJumpThreshold (**[ECUC\\_StbM\\_00056 :](#page-173-1)** ) is set to 0,

Rate correction in Global Time Masters can be applied to Synchronized and Offset

Use cases are setting the rate of a Pure Local Time Base to the rate of a received Synchronized Time Base or adjusting the rate of Synchronized Time Bases to

Rate correction is applied by setting a correction factor which the StbM uses to correct the Time Base's time whenever it is read (e.g., in the scope of

The interpolation of the Time Base is based on the Main Time Tuple, the current

If StbMAllowMasterRateCorrection equals TRUE, an invocation of StbM\_SetRateCorrection() shall set the rate correction value. Otherwise

The StbM shall apply rate correction to a Time Base, if StbMAllowMasterRateCorrection (**[ECUC\\_StbM\\_00043 :](#page-172-1)** ) equals TRUE and a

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

**[SWS\_StbM\_00396]**⌈

**[SWS\_StbM\_00411]**⌈

**[SWS\_StbM\_00400]**⌈

⌋ (RS\_TS\_00018)

62 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Note:** The actual applied resulting rate will be

**[\[SWS\\_StbM\\_00424\]](#page-62-0)**)

**[\[SWS\\_StbM\\_00424\]](#page-62-0)**)

TV = Current value of the Virtual Local Time

 r = Rate for correcting the Time Base with r = rrc for Synchronized Time Bases r = rorc -1 for Offset Time Bases

**Note:** TL and TV form a new temporary Time Tuple.

**[\[SWS\\_StbM\\_00441\]](#page-59-1)** and **[\[SWS\\_StbM\\_00342\]](#page-44-0)**.

1 for Synchronized Time Bases

 0 for Offset Time Bases (i.e., no rate correction is applied).

TVSync = Virtual Local Time part of the Main Time Tuple

TGSync = Global Time part of the Main Time Tuple

StbM\_SetRateCorrection()

StbM\_SetRateCorrection().

TL = TGSync + (TV - TVSync) \* r

<span id="page-62-0"></span>**[SWS\_StbM\_00424]**⌈

Time Base as:

r shall be set to

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00442]**⌈

this temporary Time Tuple.

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00443]**⌈

With:

• for Synchronized Time Bases: rateDeviation + 1 (= rrc as given in

with rateDeviation: deviation value passed to

If aligning the rate of one Time Base to the rate of another one, it is possible to use StbM\_GetRateDeviation() and pass the value as argument to

The StbM shall calculate the (rate corrected) time (TL) of its local instance of the

If StbMAllowMasterRateCorrection (**[ECUC\\_StbM\\_00043 :](#page-172-1)** ) equals FALSE

• for Offset Time Bases: rateDeviation (= rorc – 1 as given in

63 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For Offset Time Bases the Main Time Tuple shall be updated according to

**[\[SWS\\_StbM\\_00441\]](#page-59-1)**, **[\[SWS\\_StbM\\_00190\]](#page-46-0)** and **[\[SWS\\_StbM\\_00304\]](#page-46-1)**.

For Synchronized Time Bases the Main Time Tuple shall be updated according to

In case of StbM\_SetRateCorrection() the StbM shall calculate a temporary Time Tuple according to **[\[SWS\\_StbM\\_00424\]](#page-62-0)** and replace the Main Time Tuple by

In case of StbM\_SetRateCorrection() the StbM shall calculate a temporary Time Tuple according to **[\[SWS\\_StbM\\_00424\]](#page-62-0)** and replace the Main Time Tuple by

For Time Bases with StbMSynchronizedTimeBaseIdentifier 32 to 127

 for Time Bases with StbMSynchronizedTimeBaseIdentifier 0 to 31 and StbMIsSystemWideGlobalTimeMaster equals True (**[ECUC\\_StbM\\_00036 :](#page-166-0)** 

the StbM shall return on invocation of StbM\_GetRateDeviation() the rate deviation that has been set by StbM\_SetRateCorrection() for that Time Base.

If no rate deviation has been set, StbM\_GetRateDeviation() shall return

For the Time Master of a Synchronized Time Base the StbM shall use rrc = 1, if a

For the Time Master of an Offset Time Base the StbM shall use rorc = 1, if a valid

The StbM allows Notification Customers (i.e., SW-Cs or other BSW modules) either to register to be notified of status change events for a Time Base or to be notified if

The StbM allows Notification Customers to register to be notified if a Customer

this temporary Time Tuple.

(**[ECUC\\_StbM\\_00021 :](#page-168-0)** ) and

valid correction rate (rrc) has not yet been set.

correction rate (rorc) has not yet been set.

**7.3.9 Notification of Customers**

⌋ (RS\_TS\_00018)

)

E\_NOT\_OK.

⌋ (RS\_TS\_00018)

<span id="page-63-0"></span>⌋ (RS\_TS\_00018)

an alarm expires.

**7.3.9.1 Time Notifications**

specific alarm expires.

**[SWS\_StbM\_00431]**⌈

**[SWS\_StbM\_00422]**⌈

64 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Time Notification

StbM\_StartTimer

<sup>x</sup> <Customer>\_TimeNotificationCallback<TimeBase>

**[ECUC\\_StbM\\_00039 :](#page-165-2)** ), which is not used for other purposes.

CustomerTimerExpireTime

**Figure 13: Basic mechanism of Time Notification**

T

StbMTimerStartThreshold

**[SWS\_StbM\_00421]**⌈

⌋ (RS\_TS\_00017)

E\_NOT\_OK.

⌋ (RS\_TS\_00017)

⌋ (RS\_TS\_00017)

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

If any StbMNotificationCustomer (**[ECUC\\_StbM\\_00050 :](#page-180-1)** ) is configured, the StbM shall use one additional GPT source (referenced by StbMGptTimerRef

On invocation of StbM\_StartTimer for a Time Notification Customer of a Time Base the StbM shall calculate the time CustomerTimerExpireTime when that Customer Timer will expire based on the corresponding Time Base. If a Customer Timer for the same Customer is already running, StbM\_StartTimer shall return

For currently active Time Notification Customers the StbM shall cyclically calculate and monitor in its StbM\_MainFunction the difference between the current value of the corresponding Time Base and the expiration time

65 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Note:** Cyclic recalculation accounts for asynchronous updates of the Time Base e.g.

AUTOSAR CP R19-11

<bus>TSyn

A time interval StbMTimerStartThreshold (**[ECUC\\_StbM\\_00063 :](#page-164-0)** ) before a Customer Timer expires, the StbM shall calculate the time difference between CustomerTimerExpireTime and the current value of the corresponding Time

The StbM shall then start a GPT timer (**[ECUC\\_StbM\\_00039 :](#page-165-2)** ) via

**Note:** StbMTimerStartThreshold should be set to a value greater than StbMMainFunctionPeriod to account for the jitter of the StbM\_MainFunction.

If the GPT timer expires for a Time Notification Customer, StbM\_TimerCallback is

Upon invocation of StbM\_TimerCallback, the StbM shall calculate the time difference between CustomerTimerExpireTime and the current value of the

If the calculated time difference exceeds the value range of the deviationTime parameter of <Customer>\_TimeNotificationCallback() the returned time difference shall be limited to either the maximum negative or the maximum positive

value of the type of deviationTime (refer to [StbM\\_TimeDiffType\)](#page-143-0).

GlobalTime\_TimeEvent\_{TBName}\_{CName}

calculated time difference in the parameter deviationTime.

(StbM\_TimerCallback) is declared via Gpt header.

If StbMTimeNotificationCallback (**[ECUC\\_StbM\\_00064 :](#page-181-0)** ) is not NULL,

<Customer>\_TimeNotificationCallback<TimeBase>()

the StbM shall call the service operation NotifyTime of the required port

to inform the corresponding Time Notification Customer and return the value of the

**Note:** StbM\_TimerCallback() is called in interrupt context. The operation NotifyTime may however only be called from task context. Therefore, the StbM has to decouple the interrupt context from the task context (e.g. by triggering an ExternalTriggerOccurredEvent). The details are considered to be

Gpt\_StartTimer() to be notified, when the time difference has elapsed.

**[SWS\_StbM\_00336]**⌈

⌋ (RS\_TS\_00017)

called by the GPT.

**[SWS\_StbM\_00271]**⌈

corresponding Time Base.

the StbM shall call the function

Base.

else

⌋ (RS\_TS\_00017)

implementation specific.

66 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Note:** The StbM\_TimerCallback notification function, which is implemented by the StbM and called by the Gpt, conforms to the <Gpt\_Notification\_<channel>> prototype. The configured notification function

If the CustomerTimerExpireTime has been already passed, when the StbM checks for the first time if StbMTimerStartThreshold has been reached, the

**Note:** This can happen, if the Time Base jumps over the expiration time (i.e., CustomerTimerExpireTime) due to an invocation of StbM\_BusSetGlobalTime

If multiple Customer Timers run and expire within the same interval StbMTimerStartThreshold, the StbM shall calculate all expiry points within the StbMTimerStartThreshold interval and re-start the same GPT timer for next

**Caveat:** If a StbM\_BusSetGlobalTime function call occurs and updates the Time Base, for which a GPT timer is running, the newly received Global Time value could be in the future relative to the Local Time of the Time Base. Depending on how far, that value is in the future, it could mean, that the timer expires too late (based on the

The StbM allows Notification Customers to register to be notified of status change events for a Time Base. The StbM tracks for each registered Notification Customer the occurence of various Time Base related events. Notification Customers can configure the StbM such, that they will be informed by a notification callback, if one

 If parameter StbMNotificationInterface (**[ECUC\\_StbM\\_00068 :](#page-167-0)** ) is set to either SR\_INTERFACE or CALLBACK\_AND\_SR\_INTERFACE, the StbM shall

 If parameter StbMNotificationInterface is set to either CALLBACK or CALLBACK\_AND\_SR\_INTERFACE, the StbM shall use the callback StatusNotificationCallback<TimeBase> to notify a CDD about status

If parameter StbMNotificationInterface is set to NO\_NOTIFICATION

the notification mechanism shall be disabled for the given Time Base.

notify the application via the StatusNotification service interface.

StbM shall call StbM\_TimeNotificationCallback() immediately.

expiry point after the previous expiry point has been reached.

For Synchronized, Offset and Pure Local Time Bases:

**[SWS\_StbM\_00432]**⌈

⌋ (RS\_TS\_00017)

**[SWS\_StbM\_00337]**⌈

⌋ (RS\_TS\_00017)

new Global Time).

or more events occur.

**[SWS\_StbM\_00277]**⌈

related events.

(**[ECUC\\_StbM\\_00046 :](#page-167-1)** ).

⌋ (RS\_TS\_20001, RS\_TS\_00016)

**7.3.9.2 Status Notifications**

but the GPT timer was not yet started.

67 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The callback StatusNotificationCallback<TimeBase> shall be set via configuration parameter StbMStatusNotificationCallback

timeBaseStatus has changed from 0 to 1

timeBaseStatus has changed from 1 to 0

timeBaseStatus has changed from 0 to 1

timeBaseStatus has changed from 1 to 0

For each Time Base the StbM has a configurable mask StbMStatusNotificationMask (**[ECUC\\_StbM\\_00045 :](#page-168-1)** ), which allows to mask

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

**[SWS\_StbM\_00279]**⌈

<span id="page-67-0"></span>**[SWS\_StbM\_00284]**⌈

⌋(RS\_TS\_00016)

**[SWS\_StbM\_00278]**⌈

individually status event notifications. ⌋ (RS\_TS\_20001, RS\_TS\_00016)

The StbM shall detect the following status events:

**Status Event Name Status Event Set Condition**

EV\_TIMELEAP\_FUTURE 1: TIMELEAP\_FUTURE bit in

EV\_TIMELEAP\_FUTURE\_REMOVED 1: TIMELEAP\_FUTURE bit in

EV\_SYNC\_TO\_SUBDOMAIN 1: SYNC\_TO\_GATEWAY bit in

EV\_SYNC\_TO\_GLOBAL\_MASTER 1: SYNC\_TO\_GATEWAY bit in

68 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For Synchronized and Offset Time Bases the StbM shall use a variable NotificationEvents of type StbM\_TimeBaseNotificationType to keep track, if any status event (refer to **[\[SWS\\_StbM\\_00284\]](#page-67-0)**) for the referenced Time

If any status event occurs and the corresponding bit in the NotificationMask mask is set, the corresponding bit in the NotificationEvents variable is set , i.e., NotificationEvents contains the bits for the events, which are enabled within

If any status event (refer to **[\[SWS\\_StbM\\_00284\]](#page-67-0)**) occurs and the corresponding bit in the NotificationMask mask is set, the StbM shall report the value of the

via the callback function StatusNotificationCallback<TimeBase>

via StatusNotification service interface (refer to data element

depending on the setting of parameter StbMNotificationInterface

If multiple status events occur simultaneously for the same Time Base, the StbM shall trigger the callback function StatusNotificationCallback<TimeBase>

**Note:** If e.g. a (re)synchronization takes place several of the following events may occur simultaneously: EV\_RESYNC, EV\_TIMEOUT\_REMOVED, EV\_GLOBAL\_TIME\_BASE, EV\_TIMELEAP\_FUTURE, EV\_TIMELEAP\_PAST, EV\_TIMELEAP\_FUTURE\_REMOVED / EV\_TIMELEAP\_PAST\_REMOVED, EV\_RATECORRECTION, EV\_SYNC\_TO\_SUBDOMAIN and

After reporting a status event via the StatusNotificationCallback<TimeBase> API and the StatusNotification service interface the StbM shall reset

the NotificationMask mask (refer to **[\[SWS\\_StbM\\_00284\]](#page-67-0)**).

(refer to parameter eventNotifications) and/or

and the StatusNotification service interface only once.

Base occurs.

⌋ (RS\_TS\_20001)

**[SWS\_StbM\_00282]**⌈

(**[ECUC\\_StbM\\_00068 :](#page-167-0)** ).

⌋ (RS\_TS\_20001)

**[SWS\_StbM\_00280]**⌈

⌋ (RS\_TS\_00016)

to a counter value.

**[SWS\_StbM\_00020]**⌈

NotificationEvents variable

eventNotification)

EV\_SYNC\_TO\_GLOBAL\_MASTER.

NotificationEvents to 0.

<span id="page-68-0"></span>**7.3.10 Triggering Customers**

69 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The OS provides the API SyncScheduleTable() to synchronize a schedule table

The Synchronized Time-Base Manager must be able to interact with the OS as Triggered Customer. The module calls the OS API for synchronizing OS

The Synchronized Time-Base Manager shall provide means to configure the Time Base to which the OS ScheduleTable should be synchronized (see container

The schedule table to be synchronized is given by StbMOSScheduleTableRef (refer to **[ECUC\\_StbM\\_00007 :](#page-183-1)** ) and the Time Base, which synchronizes the

It is configurable at pre-compile time if an OS ScheduleTable shall be synchronized

Customers of type Triggered Customer shall be invoked periodically by the

The triggering period StbMTriggeredCustomerPeriod (refer to

Based on the configuration, the Synchronized Time-Base Manager synchronizes the

The StbM shall set the synchronization count of the OS ScheduleTable via

The Synchronized Time-Base Manager is not responsible for starting and stopping

The StbM shall derive the synchronization count of the OS ScheduleTable in microseconds by calculating the modulus of the current Time Base value (converted to microseconds) and OsScheduleTableDuration (see OsScheduleTable

**[ECUC\\_StbM\\_00020 :](#page-182-2)** ) shall be configurable for each Triggered Customer.

⌋ (SRS\_BSW\_00429, RS\_TS\_20001, RS\_TS\_00032)

**[ECUC\\_StbM\\_00004 :](#page-182-1)** StbMTriggeredCustomer).

schedule table, is given by StbMSynchronizedTimeBaseRef.

ScheduleTables.

**[SWS\_StbM\_00022]**⌈

⌋ (RS\_TS\_20001, RS\_TS\_00032)

with a Synchronized Time Base.

Synchronized Time-Base Manager.

⌋ (RS\_TS\_20001, RS\_TS\_00032)

the execution of OS ScheduleTables.

⌋ (RS\_TS\_20001, RS\_TS\_00032)

container referenced by **[ECUC\\_StbM\\_00007 :](#page-183-2)** ).

OS counter value of the associated OS ScheduleTable.

**[SWS\_StbM\_00084]**⌈

⌋ (RS\_TS\_00032)

**[SWS\_StbM\_00093]**⌈

**[SWS\_StbM\_00302]**⌈

⌋ (RS\_TS\_00032)

**[SWS\_StbM\_00303]**⌈

have a duration of 1 us.

SyncScheduleTable().

70 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Note:** This requires, that the ticks of an OS counter, which drives a schedule table,

The Synchronized Time-Base Manager shall synchronize OS ScheduleTables only

The Synchronized Time-Base Manager shall check the OS for the status of the OS ScheduleTable by calling GetScheduleTableStatus() before performing the

The Synchronized Time-Base Manager shall synchronize only OS ScheduleTables that are in one of the states SCHEDULETABLE\_WAITING,

**Note:** The Synchronized Time-Base Manager should ignore possible errors caused by the sequential execution of a) getting OS ScheduleTable status and b) performing the synchronization (e.g., someone else might have called a service to stop the OS

The StbM shall support the Global Time precision measurement, if

To verify the precision of each Local Time Base compared to the Global Time Base a recording mechanism shall be optionally supported for Time Slaves and Time

In principle, the StbM takes a snapshot of all required data at the point in time, where a synchronization event takes place. The StbM provides access to those values by an actively pushed API function on each successful assembled data block. An Off-Board Tester collects each block and calculates the precision afterwards and

How and by which protocol the data will be transferred to the Off-Board Tester will be

StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-163-0)** ) is set to TRUE.

maintains a history of recorded blocks and their elements accordingly.

**7.3.11.2 Global Time Precision Measurement Support**

SCHEDULETABLE\_RUNNING or SCHEDULETABLE\_RUNNING\_SYNCHRONOUS.

when the associated Synchronized Time Base is synchronized.

**[SWS\_StbM\_00077]**⌈

⌋ (RS\_TS\_00032)

synchronization.

**[SWS\_StbM\_00092]**⌈

⌋ (SRS\_BSW\_00429, RS\_TS\_00032)

ScheduleTable in the meantime).

<span id="page-70-0"></span>**7.3.11 Time Recording**

**7.3.11.1 General**

<span id="page-70-1"></span>**[SWS\_StbM\_00307]**⌈

⌋ (RS\_TS\_00034)

Gateways.

specified by the Application.

71 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

72 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**Figure 14: Simplified view how the recorded Time Base related snapshot data are taken**

The StbM shall do Global Time precision measurement only for Synchronized Time Bases and Offset Time Bases, for which StbMIsSystemWideGlobalTimeMaster

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-71-0)** and **[\[SWS\\_StbM\\_00307\]](#page-70-1)**) for the Time Base, the StbM shall establish a table to record

**Range Bytes Type / Unit**

StbM\_TimeStampType.

StbM\_TimeStampType.

StbM\_TimeStampType. StbM\_TimeBaseStatusType

seconds

nanoseconds

values depending on the Synchronized Time Base with the following structure:

**plicity**

SynchronizedTimeDomain 1 0..15 1 uint8

HWprescaler 1 0..4294967295 4 uint32

HWfrequency 1 0..4294967295 4 uint32 / Hz

<span id="page-71-0"></span>**[SWS\_StbM\_00428]**⌈

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00308]**⌈

(**[ECUC\\_StbM\\_00036 :](#page-166-0) :** ) is set to FALSE.

**Record Table Element Multi-**

**7.3.11.2.1 Synchronized Time Base Record Table**

**Header** 1 9

**Block 0** 1 27

GlbSeconds 1 0..4294967295 4

GlbNanoSeconds 1 0..999999999 4

TimeBaseStatus 1 0..255 1

ppm

seconds

nanoseconds

VirtualLocalTimeLow 1 0..4294967295 4 uint32 / nanoseconds

PathDelay 1 0..4294967295 4 uint32 / nanoseconds

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-71-0)** and **[\[SWS\\_StbM\\_00307\]](#page-70-1)**) for the Time Base, StbMClockfrequency (**[ECUC\\_StbM\\_00051 :](#page-176-2)** ) shall be mapped to the Header Element HWfrequency of the table belonging to the Synchronized Time Base unless the Virtual Local Time for the Time Base is provided by a Timesync module. In this case, HWfrequency shall

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-71-0)** and **[\[SWS\\_StbM\\_00307\]](#page-70-1)**) for the Time Base, StbMClockprescaler (**[ECUC\\_StbM\\_00052 :](#page-176-3)** ) shall be mapped to the Header Element HWprescaler of the table belonging to the Synchronized Time Base unless the Virtual Local Time for the Time Base is provided by a Timesync module. In this case, HWprescaler shall

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-71-0)** and **[\[SWS\\_StbM\\_00307\]](#page-70-1)**) for the Time Base, the Synchronized Time Base Record Table shall contain as many blocks as configured by

StbMSyncTimeRecordTableBlockCount (**[ECUC\\_StbM\\_00058 :](#page-179-0)** ).

values depending on the Offset Time Base with the following structure:

**7.3.11.2.2 Offset Time Base Record Table**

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

**[SWS\_StbM\_00311]**⌈

**[SWS\_StbM\_00382]**⌈

**… Block** (Block-Count-1)

73 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-71-0)** and **[\[SWS\\_StbM\\_00307\]](#page-70-1)**) for the Time Base, the StbM shall establish a table to record

AUTOSAR CP R19-11

StbM\_RateDeviationType /

StbM\_TimeStampType.

StbM\_TimeStampType.

**Range Bytes Type / Unit**

**Record Table Element**

**Block 1** …

…

⌋ (RS\_TS\_00034)

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00312]**⌈

incoming measurement data.

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00313]**⌈

**[SWS\_StbM\_00383]**⌈

**Table 1: Offset Time Base Record Table**

**7.3.11.2.3 Snapshot Conditions**

update all elements of the block of the recording table.

If all blocks have been written and no notification via

 SyncTimeRecordBlockCallback<TimeBase> or OffsetTimeRecordBlockCallback<TimeBase>

**… Block** (Block-Count-1)

**[:](#page-178-0)** ).

**Multiplicity**

GlbSeconds 1 0..4294967295 4

GlbNanoSeconds 1 0..999999999 4

TimeBaseStatus 1 0..255 1

OffsetTimeDomain 1 16..31 1 uint8

**Header** 1 1

**Block 0** 1 9

74 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-71-0)**) for the Time Base, the Offset Time Base Record Table shall contain as many blocks as configured by StbMOffsetTimeRecordTableBlockCount (**[ECUC\\_StbM\\_00059](#page-178-0)** 

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-71-0)** for the Time Base, on an invocation of StbM\_BusSetGlobalTime() the StbM shall

has yet occurred to pass all blocks with their elements to the application, the StbM shall again overwrite the block containing the oldest measurement data with the

**Note:** From the implementation point of view, this mechanism belongs to a ring

buffer concept in case data cannot be forwarded to the Application fast enough.

AUTOSAR CP R19-11

StbM\_TimeStampType.

StbM\_TimeStampType.

StbM\_TimeStampType. StbM\_TimeBaseStatusType

seconds

nanoseconds

For Synchronized Time Bases, if Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-71-0)** and **[\[SWS\\_StbM\\_00307\]](#page-70-1)**) for the Time Base, on an invocation of StbM\_BusSetGlobalTime() the StbM shall write the block elements

to the related measurement recording table before updating the Main Time Tuple (i.e., updating the Local Time Base by the Global Time Base). LocSeconds and LocNanoSeconds are the elements of the Global Time part of the Synclocal Time

For Synchronized Time Bases, if Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-71-0)** and **[\[SWS\\_StbM\\_00307\]](#page-70-1)**) for the Time Base, on an invocation of StbM\_BusSetGlobalTime() the StbM shall write the block elements

to the related measurement recording table after updating the Main Time Tuple (i.e.,

GlbSeconds, GlbNanoSeconds are the elements of the Global Time part of the Received Time Tuple (i.e., TGRx); VirtualLocalTimeLow is the nanosecondsLo

**Note:** PathDelay will be retrieved from the <Bus>TSyn module as PathDelay

For Offset Time Bases, if Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-71-0)** and **[\[SWS\\_StbM\\_00307\]](#page-70-1)**) for the Time Base, on an invocation of StbM\_BusSetGlobalTime() the StbM shall write the block elements GlbSeconds, GlbNanoSeconds and TimeBaseStatus to the related

element of the Virtual Local Time part of the Received Time Tuple (i.e., TVRx).

member of parameter measureDataPtr of StbM\_BusSetGlobalTime().

after updating the Local Time Base by the Global Time Base).

 LocSeconds and LocNanoSeconds

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00314]**⌈

GlbSeconds,

GlbNanoSeconds,

 RateDeviation, TimeBaseStatus

PathDelay

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00388]**⌈

⌋ (RS\_TS\_00034)

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00315]**⌈

measurement recording table.

StbM\_GetSyncTimeRecordHead().

VirtualLocalTimeLow,

Tuple (i.e., TLSync , see **[\[SWS\\_StbM\\_00438\]](#page-45-1)**).

75 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-71-0)** and **[\[SWS\\_StbM\\_00307\]](#page-70-1)**) for the Time Base, the application collects the contents of the header of the Synchronized Time Base Record Table by calling

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-71-0)** and **[\[SWS\\_StbM\\_00307\]](#page-70-1)**) for the Time Base, the application collects the contents of the header of the Offset Time Base Record Table by calling

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-71-0)** and **[\[SWS\\_StbM\\_00307\]](#page-70-1)**) for the Time Base, the StbM shall notify the Application by calling SyncTimeRecordBlockCallback<TimeBase> in the next StbM\_MainFunction() call cycle block by block (i.e., repeatedly) for all unread blocks (i.e., containing data that has yet not been passed to the Application), starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order), the block containing the newest data

The StbM shall ensure data integrity: a block shall not be passed if it currently being overwritten and a block that is passed shall be prevented from being overwritten until

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-71-0)** and **[\[SWS\\_StbM\\_00307\]](#page-70-1)**) for the Time Base, the StbM shall notify the Application by calling OffsetTimeRecordBlockCallback<TimeBase> in the next StbM\_MainFunction() call cycle block by block (i.e., repeatedly) for all unread blocks (i.e., containing data that has yet not been passed to the Application), starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order), the block containing the newest data

The StbM shall ensure data integrity: a block shall not be passed if it currently being overwritten and a block that is passed shall be prevented from being overwritten until

**[SWS\_StbM\_00316]**⌈

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00317]**⌈

shall be passed last.

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00318]**⌈

shall be passed last.

⌋ (RS\_TS\_00034)

processed by the Application.

**7.3.11.3 Time Validation Support**

processed by the Application.

StbM\_GetOffsetTimeRecordHead().

76 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

[Figure 15](#page-76-1) outlines the basic concept of the "Time Validation" feature. A Time Slave collects information on the time synchronization process, to predict e.g. the Sync Ingress based on its Local instance of the Global Time and check whether Master and Slave agree upon the current time. This prediction will be locally analyzed by a separate SWC to detect any impairments. Furthermore, information on the time synchronization process from Time Masters and Slaves is also shared with a Validator SWC which may run anywhere in the network, e.g. on the Time Master.

Time Slave (StbM + <bus>TSyn>)

> Sample Slave's Local Time (Local Instance of Global Time) at Sync

Reveive Global Time at Sync Egress (from Master)

> Do a local plausibility check by comparing received Global Time (from Master) to corresponding Local Time at Sync Ingress on Time Slave side

Ingress

TimeBaseProviderNotification\_<bus>.SetSlaveTimingData()

The Validator uses the information on the time synchronization process received from the Time Master and Time Slave Entities via an user defined feedback channel

The Time Validation feature only provides service interfaces to the application. The feedback channel and the actual validation performed by the respective SWCs is not standardized in AUTOSAR. It is done in a user defined way on application level.

AUTOSAR Sync Message()

AUTOSAR Followup Message()

The StbM shall support Time Validation, if StbMTimeValidationSupport

If Time Validation is supported (refer to **[\[SWS\\_StbM\\_00464\]](#page-76-2)**), the StbM shall record timing data for Time Validation for Synchronized Time Bases (refer to **[ECUC\\_StbM\\_00021](#page-168-0) :** StbMSynchronizedTimeBase**[ECUC\\_StbM\\_00021 :](#page-168-0)** ), which have Time Validation enabled (**[ECUC\\_StbM\\_00071](#page-178-1) :** 

Send Slave Timing Information to Validator Local Time at Sync Ingress and received Global Time

to check that a coherent time base is established among all peers.

Time Master (StbM + <bus>TSyn)

Validator Slave Application

Master Application

Sample Master's Local Time (= Global Time) at Sync Egress

TimeBaseProviderNotification\_<bus>.SetMasterTimingData()

Compare Time Slave Timing Information to corresponding Time Master Timing

<span id="page-76-1"></span>**Figure 15 : Concept of Time Validation**

(**[ECUC\\_StbM\\_00070](#page-164-1) :** ) set to TRUE.

StbMEnableTimeValidation set to TRUE).

the StbM shall manage a table with the following structure:

Information

<span id="page-76-2"></span>**[SWS\_StbM\_00464]**⌈

⌋ (RS\_TS\_00034)

⌋ (RS\_TS\_00034)

For each Time Base,

<span id="page-76-0"></span>**7.3.11.3.1 Record Tables**

**[SWS\_StbM\_00466]{DRAFT}**⌈

<span id="page-76-3"></span>**[SWS\_StbM\_00465]**⌈

User Defined Message()

Send Master Timing Information to Validator Local Time at Sync Egress and corresponding Global Time

User Defined Message()

**sd StbM Time Validation Concept**

77 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

 which has Time Validation enabled (refer to **[\[SWS\\_StbM\\_00465\]](#page-76-3)**) and for which the StbM is configured as a Time Slave or Time Gateway,

**Type Description**

(of block in the Timesync Slave Timing Record Table)

StbM\_CanTimeSlaveMeasurementType

StbM\_FrTimeSlaveMeasurementType

StbM\_EthTimeSlaveMeasurementType

**Block 0** <bus>SlaveTimingData StbM\_<bus>TimeSlaveMeasurementType Bus specific

The type of the blocks in the Timesync Slave Timing Record Table [\(Table 2\)](#page-77-0) shall depend on the Timesync Module, which provides the data for the Timesync Slave

**Type** 

 which has Time Validation enabled (refer to **[\[SWS\\_StbM\\_00465\]](#page-76-3)**) and for which the StbM is configured as a Time Master or Time Gateway,

mentType

mentType

**Block Structure Element Type Description**

**Block 1** <bus>SlaveTimingData StbM\_<bus>TimeSlaveMeasurementType

**Block Structure** 

<span id="page-77-0"></span>**Table 2: Timesync Slave Timing Record Table**

Timing Record Table of the Time Base.

**[SWS\_StbM\_00467]{DRAFT}**⌈

(which provides timing record data)

(by StbM\_CanSetSlaveTimingData())

(by StbM\_FrSetSlaveTimingData())

(by StbM\_EthSetSlaveTimingData())

**[SWS\_StbM\_00468]{DRAFT}**⌈

**Table 3:Type Mapping for Timesync Slave Timing Record Table**

the StbM shall manage a table with the following structure:

**Block 0** <bus>MasterTimingData StbM\_<bus>TimeMasterMeasure

**Block 1** <bus>MasterTimingData StbM\_<bus>TimeMasterMeasure

**Element**

**… Block**

(Block-Count-1)

⌋ **(RS\_TS\_00034)**

**Timesync Module**

⌋ (RS\_TS\_00034)

For each Time Base,

CanTSyn

FrTSyn

EthTSyn

**… Block** (Block-

78 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

AUTOSAR CP R19-11

structure to capture Time Validation recording data

Bus specific structure to capture Time Validation recording data of a Time Master

(of block in the Timesync Slave Timing Record Table)

StbM\_CanTimeMasterMeasurementType

StbM\_FrTimeMasterMeasurementType

StbM\_EthTimeMasterMeasurementType

The type of the blocks in the Timesync Master Timing Record Table [\(Table 4\)](#page-78-0) shall depend on the Timesync Module, which provides the data for the Timesync Master

**Type** 

**Note:** The <bus>TSynSynchronizedTimeBaseRef parameter in the configuration of the Timesync Modules defines, which Timesync module is linked to which Time Base in the StbM, and hence determines which Timesync Module provides the data for Timesync Master/Slave Timing Record Table of the Time Base.

**Note:** If the StbM is configured to be a Time Gateway for a Time Base with Time Validation enabled one Timesync Slave Timing Record Table and possibly multiple Timesync Master Timing Record Tables are maintained for that Time Base by the StbM. Time Validation currently allows only one Master Domain per Timesync Module to be linked to that Time Base, i.e., only one Timesync Master Timing

Count-1)

⌋ (RS\_TS\_00034)

**Timesync Module**

⌋ (RS\_TS\_00034)

CanTSyn

FrTSyn

EthTSyn

Each

⌋ (RS\_TS\_00034)

<span id="page-78-0"></span>**Table 4:Timesync Master Timing Record Table**

Timing Record Table of the Time Base.

(by StbM\_CanSetMasterTimingData())

(by StbM\_FrSetMasterTimingData())

(by StbM\_EthSetMasterTimingData())

**[SWS\_StbM\_00470]{DRAFT}**⌈

**[SWS\_StbM\_00471]{DRAFT}**⌈

**Table 5:Type Mapping for Timesync Master Timing Record Table**

Record Table per Timesync Module is supported per Time Base.

 Timesync Slave Timing Record Table [\(Table 2\)](#page-77-0) and Timesync Master Timing Record Table [\(Table 4\)](#page-78-0)

**7.3.11.3.2 Time Validation Snapshot Conditions**

StbMSyncTimeRecordTableBlockCount (**[ECUC\\_StbM\\_00058 :](#page-179-0)** ).

**[SWS\_StbM\_00469]{DRAFT}**⌈

(which provides timing record data)

79 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If Time Validation is enabled for a Time Base (refer to **[\[SWS\\_StbM\\_00464\]](#page-76-2),[\[SWS\\_StbM\\_00465\]](#page-76-3)**), upon invocation of StbM\_<bus>SetSlaveTimingData() the StbM shall copy the content of the structure, which is passed by parameter measureDataPtr, to the next free

shall contain as many blocks as configured by

<bus>SlaveTimingData block of the Timesync Slave Timing Record Table [\(Table](#page-77-0) 

<bus>SlaveTimingData.referenceGlobalTimestamp as TLSync (refer

<bus>SlaveTimingData.referenceLocalTimestamp as TVSyn (refer to

(i.e., to the value of the Synclocal Time Tuple as set by the preceding call of

If no free block is available in the Timesync Slave Timing Record Table of a Time Base (i.e., all blocks have been written and no notification via operation SetSlaveTimingData of port TimeBaseProviderNotification\_{bus}\_{TimeBase} has yet occurred to pass all blocks to the application), the StbM shall overwrite the block containing the oldest measurement data upon invocation of

If Time Validation is enabled for a Time Base (refer to **[SWS\\_StbM\\_00464](#page-76-2)**,**[SWS\\_StbM\\_00465](#page-76-3)**), upon invocation of StbM\_<bus>SetMasterTimingData() the StbM shall copy the content of the structure, which is passed by parameter measureDataPtr, to the next free block <bus>MasterTimingData of the Timesync Master Timing Record Table [\(Table 4\)](#page-78-0)

If no free block is available in the Timesync Master Timing Record Table of a Time Base (i.e., all blocks have been written and no notification via SetMasterTimingData of port TimeBaseProviderNotification\_{bus}\_{TB\_Name} has yet occurred to pass all blocks to the application), the StbM shall overwrite the block containing the oldest measurement data upon invocation of StbM\_<bus>SetMasterTimingData().

**Note:** From the implementation point of view, this mechanism belongs to a ring

buffer concept in case data cannot be forwarded to the Application fast enough.

 which has Time Validation enabled (refer to **[SWS\\_StbM\\_00465](#page-76-3)**) and for which the StbM is configured as a Time Slave or Time Gateway

The StbM shall then shall set the value of the block element

to **[\[SWS\\_StbM\\_00438\]](#page-45-1)**) and

StbM\_<bus>SetSlaveTimingData().

**[\[SWS\\_StbM\\_00438\]](#page-45-1)**).

StbM\_BusSetGlobalTime()).

**[SWS\_StbM\_00472]{DRAFT}**⌈

**[SWS\_StbM\_00473]{DRAFT}**⌈

**[SWS\_StbM\_00474]{DRAFT}**⌈

**[SWS\_StbM\_00475]{DRAFT}**⌈

[2\)](#page-77-0) of that Time Base.

⌋ (RS\_TS\_00034)

⌋ (RS\_TS\_00034)

of that Time Base. ⌋ (RS\_TS\_00034)

⌋ (RS\_TS\_00034)

For each Time Base,

80 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

the StbM shall check within each StbM\_MainFunction() call, if new blocks (i.e., containing data that has not yet been passed to the application) have been written in

If so, the StbM shall pass all new blocks to the application by (repeatedly, block by block) calling operation SetSlaveTimingData of port

The StbM shall pass the blocks starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order).

 which has Time Validation enabled (refer to **[SWS\\_StbM\\_00465](#page-76-3)**) and for which the StbM is configured as a Time Master or Time Gateway

the StbM shall check within each StbM\_MainFunction(), if new blocks (i.e., containing data that has not yet been passed to the application) have been written to

If so, the StbM shall pass all new blocks to the application by (repeatedly, block by block) calling operation SetMasterTimingData of port

The StbM shall pass the blocks starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order).

If a block is currently being overwritten, it shall not be passed to the application.

If a block is currently passed to the application, it shall not be overwritten until

the Timesync Slave Timing Record Table [\(Table 2\)](#page-77-0).

TimeBaseProviderNotification\_{bus}\_{TimeBase}.

The block containing the newest data shall be passed last.

the Timesync Master Timing Record Table [\(Table 4\)](#page-78-0).

TimeBaseProviderNotification\_{bus}\_{TimeBase}.

The block containing the newest data shall be passed last.

The StbM shall ensure data integrity of the blocks in the

 Timesync Slave Timing Record Table [\(Table 2\)](#page-77-0) and Timesync Master Timing Record Table [\(Table 4\)](#page-78-0).

⌋ (RS\_TS\_00034)

For each Time Base,

⌋ (RS\_TS\_00034)

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00477]{DRAFT}**⌈

processed by the application.

**[SWS\_StbM\_00478]{DRAFT}**⌈

Time Base specific buffer.

⌋ (RS\_TS\_00034)

**7.3.11.3.2.1 Pdelay Measurement Data**

**[SWS\_StbM\_00476]{DRAFT}**⌈

81 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If Time Validation is enabled for a Time Base (refer to **[SWS\\_StbM\\_00465](#page-76-3)**), upon invocation of StbM\_EthSetPdelayInitiatorData() the StbM write the content of the structure, which is passed by parameter measureDataPtr, to an internal

**[SWS\_StbM\_00479]{DRAFT}**⌈ For each Time Base, which

**[SWS\_StbM\_00480]{DRAFT}**⌈

**[SWS\_StbM\_00481]{DRAFT}**⌈ For each Time Base, which

<span id="page-81-1"></span>"Interfacing with StbM module" of [\[16\].](#page-20-6)

**7.4 Multicore Distribution**

⌋ (RS\_TS\_00034)

Base specific buffer. ⌋ (RS\_TS\_00034)

⌋ (RS\_TS\_00034)

has Time Validation enabled (refer to **[SWS\\_StbM\\_00465](#page-76-3)**) and

has Time Validation enabled (refer to **[SWS\\_StbM\\_00465](#page-76-3)**) and

is mapped to a Master on an Ethernet Time Domain,

TimeBaseProviderNotification\_Eth\_{TimeBase}.

<span id="page-81-0"></span>**7.3.12 Interaction with User Defined Timesync Module (CDD)** 

the StbM shall check within each StbM\_MainFunction(), if new data has been written by StbM\_EthSetPdelayInitiatorData() to the internal buffer for that Time Base (i.e., the data in the buffer has not yet been passed to the application).

If so, the StbM shall pass the data to the application by calling operation SetPdelayInitiatorData of port

If Time Validation is enabled for a Time Base (refer to **[SWS\\_StbM\\_00464](#page-76-2)**,**[SWS\\_StbM\\_00465](#page-76-3)**), upon invocation of StbM\_EthSetPdelayResponderData() the StbM shall write the content of the structure, which is passed by parameter measureDataPtr, to an internal Time

the StbM shall check within each StbM\_MainFunction(), if new data has been written by StbM\_EthSetPdelayResponderData() to the internal buffer for that Time Base (i.e., the data in the buffer has not yet been passed to the application).

If so, the StbM shall pass the data to the application by calling operation SetPdelayResponderData of port

User defined Time Base Providers are implemented by a CDD module. Details of the interaction between the StbM and such a CDD module are described in section

is mapped to a Slave on an Ethernet Time Domain,

TimeBaseProviderNotification\_Eth\_{TimeBase}.

82 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

according to [\[19\].](#page-20-7) This is only possible in a synchronous processing directly in the

The StbM needs to ensure the precision of Synchronized Time Bases (i.e. the Global Time). Therefore, it needs to ensure processing APIs reporting current timestamps

without any delay, even so APIs need to support Master/Satellite-approach

caller context. Means all these APIs are executed in different context and StbM needs to protect the access to according data with multi-core capable means.

other partitions than its main function, e.g. by providing a StbM satellite.

they are called in other partitions than StbM module is assigned to.

partition, which the StbM/main function is allocated to.

guarantee cyclic synchronization of OS schedule tables.

Parameter **[ECUC\\_StbM\\_00069 :](#page-164-2)** StbMEcucPartitionRef references the

The StbM module shall apply appropriate mechanisms to allow calls of its APIs from

The StbM module shall ensure to keep the synchronous contract of its APIs, even so

If a triggered customer is configured (refer to **[ECUC\\_StbM\\_00004 :](#page-182-1)**  StbMTriggeredCustomer), the Synchronized Time-Base Manager shall monitor the cyclic execution of the StbM\_MainFunction() (see section [8.1.3.22\)](#page-109-0). This is to

For any StbM API service other then StbM\_Init() and StbM\_GetVersion() all out parameters shall remain untouched, if an error occurs during execution of that

For further details refer to the chapter 7.2 "Error Handling" in *SWS\_BSWGeneral* and

**[SWS\_StbM\_00513]{DRAFT}**⌈

**[SWS\_StbM\_00514]{DRAFT}**⌈

⌋ (SRS\_BSW\_00459)

<span id="page-82-0"></span>⌋ (SRS\_BSW\_00459)

**7.5 Error Handling**

**[SWS\_StbM\_00031]**⌈

⌋ (RS\_TS\_00025)

⌋ (RS\_TS\_00025)

<span id="page-82-1"></span>chapter [8](#page-84-0) for API specific error handling.

**7.6 Error Classification**

<span id="page-82-2"></span>**7.6.1 Development Errors**

**[SWS\_StbM\_00041]**⌈

API service.

**[SWS\_StbM\_00199]**⌈

**Note:** 

83 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The following errors and exceptions shall be detectable by the Synchronized Time-

Base Manager depending on its build version (development/production mode).

*Type or error Related error code Value* 

StbM\_Init called with an invalid STBM\_E\_INIT\_FAILED 0x11

AUTOSAR CP R19-11

*[hex]*

STBM\_E\_PARAM\_POINTER 0x10

API called while StbM is not initialized STBM\_E\_UNINIT 0x0B API called with invalid time base ID STBM\_E\_PARAM 0x0A

API disabled by configuration STBM\_E\_SERVICE\_DISABLED 0x12 API called with invalid timestamp STBM\_E\_PARAM\_TIMESTAMP 0x25 API called with invalid user data STBM\_E\_PARAM\_USERDATA 0x26

⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00327,

There exist errors, which are of interest for the user of the Synchronized Time-Base Manager, but the source of failure is somewhere else (e.g., the FlexRay Time Base is not synchronized). Thus, they do not appear in the above-mentioned error list and the Synchronized Time-Base Manager does not perform an error handling for those

configuration pointer

SRS\_BSW\_00323)

<span id="page-83-0"></span>kinds of errors.

**7.6.2 Runtime Errors**

<span id="page-83-1"></span>No Runtime Errors defined.

**7.6.3 Transient Faults**

<span id="page-83-2"></span>No Transient Faults defined.

**7.6.4 Production Errors**

**7.7 Version Check**

<span id="page-83-3"></span>No Production Errors defined.

**7.6.5 Extended Production Errors**

<span id="page-83-4"></span>No Extended Production Errors defined.

**Note:**

parameter list

API called with invalid pointer in

84 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

<span id="page-84-0"></span>**8 API specification**

<span id="page-84-2"></span>**8.1.1 Imported types** 

**[SWS\_StbM\_00051]**⌈

Eth\_GeneralTypes

Gpt

Os

Std

⌋(SRS\_BSW\_00301)

In this chapter, all types included from the following modules are listed:

Eth\_GeneralTypes.h Eth\_TimeStampQualType

Os.h ScheduleTableStatusRefType

Os.h ScheduleTableStatusType

Os.h ScheduleTableType

Os.h StatusType

Os.h TickRefType

Rte\_Os\_Type.h CounterType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Os.h TickType

Eth\_GeneralTypes.h Eth\_TimeStampType

Gpt.h Gpt\_ChannelType

Gpt.h Gpt\_ValueType

*Module Header File Imported Type*

<span id="page-84-1"></span>**8.1 API**

85 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-85-0"></span>**8.1.2 Type definitions**

**8.1.2.1 StbM\_ConfigType**

*Kind* Structure

*Available via* StbM.h

**8.1.2.2 StbM\_VirtualLocalTimeType**

*Name* StbM\_VirtualLocalTimeType

nanosecondsLo

nanosecondsHi

nanoseconds.

*Type* uint32

*Type* uint32

⌋(SRS\_BSW\_00414)

**[SWS\_StbM\_91003]**⌈

*Kind* Structure

*Elements*

*Variation* --

*via* StbM.h

⌋(RS\_TS\_00009)

*Available* 

*Name* StbM\_ConfigType

implementation specific

*Description* Configuration data structure of the StbM module.

*Type* --

*Comment* --

**[SWS\_StbM\_00249]**⌈

*Elements*

86 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Comment* Least significant 32 bits of the 64 bit Virtual Local Time

*Comment* Most significant 32 bits of the 64 bit Virtual Local Time

*Description* Variables of this type store time stamps of the Virtual Local Time. The unit is

**8.1.2.3 StbM\_MeasurementType**

*Name* StbM\_MeasurementType

pathDelay

*Type* uint32

*Description* Structure which contains additional measurement data

*Comment* Propagation delay in nanoseconds

**[SWS\_StbM\_00384]**⌈

*Elements*

*Kind* Structure

*Available via* StbM.h

⌋(RS\_TS\_00034)

87 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-87-0"></span>**8.1.3 Function definitions**

**8.1.3.1 StbM\_GetVersionInfo**

*Service Name* StbM\_GetVersionInfo

)

**[SWS\_StbM\_00066]**⌈

*Service ID [hex]* 0x05

*Parameters (in)* None

*(inout)* None

*Return value* None

*Available via* StbM.h

⌋(SRS\_BSW\_00407)

**[SWS\_StbM\_00094]**⌈

**8.1.3.2 StbM\_Init**

*Syntax*

**[SWS\_StbM\_00052]**⌈

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

This is a list of functions provided for upper layer modules.

void StbM\_GetVersionInfo (

the module.

If development error detection for the StbM module is enabled the function

void StbM\_Init (

)

STBM\_E\_PARAM\_POINTER and return if versioninfo is a NULL pointer (NULL\_PTR).

*Description* Returns the version information of this module.

StbM\_GetVersionInfo shall raise the development error

⌋(SRS\_BSW\_00386, SRS\_BSW\_00337)

*Service Name* StbM\_Init

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to the memory location holding the version information of

88 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

const StbM\_ConfigType\* ConfigPtr

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* StbM.h

0 before any APIs of the StbM are called.

function has been called.

**[SWS\_StbM\_00100]**⌈

⌋ (SRS\_BSW\_00406)

**[SWS\_StbM\_00121]**⌈

⌋ (SRS\_BSW\_00406)

**[SWS\_StbM\_00195]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*[hex]* 0x07

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**8.1.3.3 StbM\_GetCurrentTime**

*Service Name* StbM\_GetCurrentTime

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

*Description* Initializes the Synchronized Time-base Manager

StbM\_Init shall set the static status variable to a value not equal to 0.

Std\_ReturnType StbM\_GetCurrentTime (

 StbM\_TimeStampType\* timeStamp, StbM\_UserDataType\* userData

*(in)* timeBaseId time base reference

StbM\_SynchronizedTimeBaseType timeBaseId,

The ECU State Manager calls the function StbM\_Init() during the startup phase of the ECU in order to initialize the module. The StbM is not functional until this

A static status variable denoting if the StbM is initialized shall be initialized with value

⌋(SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

89 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

timeStamp Current time stamp that is valid at this time

E\_NOT\_OK: failed

Returns a time value (Local Time Base derived from Global Time Base) in standard

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

userData User data of the Time Base

⌋(RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00029, RS\_TS\_00030, RS\_TS\_00031,

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_GetCurrentTime() shall report to DET the development error

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_GetCurrentTime() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp

STBM\_E\_PARAM, if called with a parameter timeBaseId, which is

*Return value* Std\_ReturnType E\_OK: successful

format.

function call).

 within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.4 StbM\_GetCurrentTimeExtended**

*Service Name* StbM\_GetCurrentTimeExtended

)

*Parameters* 

*Parameters* 

*Description*

*Available via* StbM.h

**[SWS\_StbM\_00196]**⌈

**[SWS\_StbM\_00197]**⌈

**[SWS\_StbM\_00200]**⌈

or userData.

*Syntax*

*Service ID* 

*[hex]* 0x08

*Sync/Async* Synchronous

not configured or

RS\_TS\_00014)

*(out)*

*(inout)* None

90 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Std\_ReturnType StbM\_GetCurrentTimeExtended ( StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_TimeStampExtendedType\* timeStamp,

StbM\_UserDataType\* userData

*Reentrancy* Non Reentrant

*(in)* timeBaseId time base reference

*Return value* Std\_ReturnType E\_OK: successful

extended format.

function call).

 within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.5 StbM\_GetCurrentVirtualLocalTime**

)

*Service Name* StbM\_GetCurrentVirtualLocalTime

⌋(RS\_TS\_00005, RS\_TS\_00014)

timeStamp Current time stamp that is valid at this time

E\_NOT\_OK: failed

Returns a time value (Local Time Base derived from Global Time Base) in

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_GetCurrentTimeExtended() shall report to DET the development error

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_GetCurrentTimeExtended() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp

STBM\_E\_PARAM, if called with a parameter timeBaseId, which is

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

userData User data of the Time Base

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Available via* StbM.h

**[SWS\_StbM\_00201]**⌈

**[SWS\_StbM\_00202]**⌈

**[SWS\_StbM\_91006]**⌈

*Service ID [hex]* 0x1e

*Sync/Async* Synchronous

or userData.

*Syntax*

not configured or

*(out)*

*(inout)* None

91 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Std\_ReturnType StbM\_GetCurrentVirtualLocalTime ( StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_VirtualLocalTimeType\* localTimePtr

E\_NOT\_OK: failed

*Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* StbM.h

is not configured or

**8.1.3.6 StbM\_SetGlobalTime**

*Service Name* StbM\_SetGlobalTime

)

**[SWS\_StbM\_00213]**⌈

**[SWS\_StbM\_00444]**⌈

localTimePtr.

which

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x0b

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

⌋(RS\_TS\_00006, RS\_TS\_00008)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

 is within the reserved value range. ⌋ ( SRS\_BSW\_00386, SRS\_BSW\_00323)

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

*Parameters (out)* localTimePtr Current Virtual Local Time value

*Description* Returns the Virtual Local Time of the referenced Time Base.

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_GetCurrentVirtualLocalTime () shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

**[SWS\_StbM\_00445]**⌈ If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012](#page-162-1) :**  ) is set to TRUE, StbM\_GetCurrentVirtualLocalTime () shall report to DET the development error STBM\_E\_PARAM, if called with a parameter timeBaseId,

Std\_ReturnType StbM\_SetGlobalTime (

 StbM\_SynchronizedTimeBaseType timeBaseId, const StbM\_TimeStampType\* timeStamp, const StbM\_UserDataType\* userData

92 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

timeBaseId time base reference

timeStamp New time stamp

userData New user data (if not NULL)

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_SetGlobalTime() shall report to DET the development error

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_SetGlobalTime() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp.

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_SetGlobalTime() shall report to DET the development error STBM\_E\_PARAM\_TIMESTAMP, if called with a parameter timeStamp that contains

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_SetGlobalTime() shall report to DET the development error STBM\_E\_PARAM\_USERDATA, if called with an invalid value of parameter userData,

E\_NOT\_OK: failed

Allows the Customers to set the new global time that has to be valid for the system, which will be sent to the busses. This function will be used if a Time Master is

*Return value* Std\_ReturnType E\_OK: successful

STBM\_E\_PARAM, if called with a parameter timeBaseId, which is

present in this ECU.

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Available via* StbM.h

**[SWS\_StbM\_00214]**⌈

**[SWS\_StbM\_00215]**⌈

**[SWS\_StbM\_00448]**⌈

**[SWS\_StbM\_00449]**⌈

i.e., userDataLength > 3.

not configured or

 within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ ( SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ ( SRS\_BSW\_00386, SRS\_BSW\_00323)

invalid elements (e.g., nanoseconds part > 999999999 ns).

⌋(RS\_TS\_00029, RS\_TS\_00010)

93 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**8.1.3.7 StbM\_UpdateGlobalTime**

*Name* StbM\_UpdateGlobalTime

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Std\_ReturnType StbM\_UpdateGlobalTime ( StbM\_SynchronizedTimeBaseType timeBaseId, const StbM\_TimeStampType\* timeStamp, const StbM\_UserDataType\* userData

timeBaseId time base reference

userData New user data (if not NULL)

E\_NOT\_OK: failed

Allows the Customers to set the Global Time that will be sent to the buses. This function will be used if a Time Master is present in this ECU. Using UpdateGlobal

Time will not lead to an immediate transmission of the Global Time.

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_UpdateGlobalTime() shall report to DET the development error

timeStamp New time stamp

*Return value* Std\_ReturnType E\_OK: successful

STBM\_E\_PARAM, if called with a parameter timeBaseId, which is

**[SWS\_StbM\_00385]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Available via* StbM.h

**[SWS\_StbM\_00340]**⌈

**[SWS\_StbM\_00341]**⌈

not configured or

 within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(RS\_TS\_00010)

*(in)*

*[hex]* 0x10

94 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_UpdateGlobalTime() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp.

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_UpdateGlobalTime() shall report to DET the development error STBM\_E\_PARAM\_TIMESTAMP, if called with a parameter timeStamp that contains

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_UpdateGlobalTime() shall report to DET the development error STBM\_E\_PARAM\_USERDATA, if called with an invalid value of parameter userData,

Std\_ReturnType StbM\_SetUserData (

const StbM\_UserDataType\* userData

StbM\_SynchronizedTimeBaseType timeBaseId,

timeBaseId Time Base reference

userData New User Data

*Description* Allows the Customers to set the new User Data that has to be valid for the

*Return value* Std\_ReturnType E\_OK: successful

system, which will be sent to the busses.

invalid elements (e.g., nanoseconds part > 999999999 ns).

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**[SWS\_StbM\_00451]**⌈

**[SWS\_StbM\_00452]**⌈

i.e., userDataLength > 3.

**8.1.3.8 StbM\_SetUserData**

*Service Name* StbM\_SetUserData

)

**[SWS\_StbM\_00218]**⌈

*Service ID [hex]* 0x0c

*(inout)* None

*(out)* None

*Available via* StbM.h

**[SWS\_StbM\_00219]**⌈

⌋(RS\_TS\_00015)

*Parameters (in)*

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

95 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

E\_NOT\_OK: failed

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_SetUserData() shall report to DET the development error STBM\_E\_PARAM,

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_SetUserData() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter userData.

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_SetUserData() shall report to DET the development error STBM\_E\_PARAM\_USERDATA, if called with an invalid value of parameter userData,

Std\_ReturnType StbM\_SetOffset (

timeBaseId time base reference

*Return value* Std\_ReturnType E\_OK: successful

timeStamp New offset time stamp

 StbM\_SynchronizedTimeBaseType timeBaseId, const StbM\_TimeStampType\* timeStamp, const StbM\_UserDataType\* userData

if called with a parameter timeBaseId, which

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

is not configured or

**[SWS\_StbM\_00220]**⌈

**[SWS\_StbM\_00457]**⌈

i.e., userDataLength > 3.

**8.1.3.9 StbM\_SetOffset**

*Service Name* StbM\_SetOffset

)

**[SWS\_StbM\_00223]**⌈

*Service ID [hex]* 0x0d

*(inout)* None

*Parameters (out)* None

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

96 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

E\_NOT\_OK: failed

*Description* Allows the Customers and the Timesync Modules to set the Offset Time and the

userData New User Data (Or NULL if no new user data is provided)

User Data.

called with a parameter timeBaseId, which

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

refers to a Synchronized or Pure Local Time Base or

invalid elements (e.g., nanoseconds part > 999999999 ns).

*Available via* StbM.h

**[SWS\_StbM\_00224]**⌈

**[SWS\_StbM\_00225]**⌈

**[SWS\_StbM\_00453]**⌈

**[SWS\_StbM\_00454]**⌈

i.e., userDataLength > 3.

**8.1.3.10 StbM\_GetOffset**

*Service Name* StbM\_GetOffset

)

**[SWS\_StbM\_00228]**⌈

*Service ID [hex]* 0x0e

*Syntax*

⌋(RS\_TS\_00029, RS\_TS\_00013)

is not configured or

97 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

StbM\_SynchronizedTimeBaseType timeBaseId,

Std\_ReturnType StbM\_GetOffset (

 StbM\_TimeStampType\* timeStamp, StbM\_UserDataType\* userData

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_SetOffset() shall report to DET the development error STBM\_E\_PARAM, if

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_SetOffset() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp.

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_SetOffset() shall report to DET the development error STBM\_E\_PARAM\_TIMESTAMP, if called with a parameter timeStamp that contains

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_SetOffset() shall report to DET the development error STBM\_E\_PARAM\_USERDATA, if called with an invalid value of parameter userData,

E\_NOT\_OK: failed

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* StbM.h

is not configured or

**[SWS\_StbM\_00229]**⌈

**[SWS\_StbM\_00230]**⌈

**[SWS\_StbM\_91005]**⌈

*Service ID [hex]* 0x1f

or userData.

*Syntax*

*Parameters (out)*

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

refers to a Synchronized or Pure Local Time Base or

⌋(RS\_TS\_00012, RS\_TS\_00029, RS\_TS\_00031)

called with a parameter timeBaseId, which

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.11 StbM\_BusGetCurrentTime**

*Service Name* StbM\_BusGetCurrentTime

)

timeStamp Current Offset Time value

userData Current User Data

*Description* Allows the Timesync Modules to get the current Offset Time and User Data.

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_GetOffset() shall report to DET the development error STBM\_E\_PARAM, if

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_GetOffset() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp

98 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Std\_ReturnType StbM\_BusGetCurrentTime ( StbM\_SynchronizedTimeBaseType timeBaseId,

StbM\_VirtualLocalTimeType\* localTimePtr,

StbM\_TimeStampType\* globalTimePtr,

StbM\_UserDataType\* userData

Value of the local instance of the Global Time, which is sampled

when the function is called

function is called

E\_OK: successful E\_NOT\_OK: failed

*Description* Returns the current Time Tuple, status and User Data of the Time Base.

⌋(RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00029, RS\_TS\_00031, RS\_TS\_00014)

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_BusGetCurrentTime() shall report to DET the development error

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_BusGetCurrentTime() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

userData User data of the Time Base

STBM\_E\_PARAM, if called with a parameter timeBaseId, which is

localTimePtr Value of the Virtual Local Time, which is sampled when the

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

*Return value* Std\_Return-

*Available via* StbM.h

**[SWS\_StbM\_00446]**⌈

**[SWS\_StbM\_00447]**⌈

**[SWS\_StbM\_00233]**⌈

*Syntax*

not configured or

*Parameters (in)* timeBaseId Time Base reference

globalTime

Ptr

Type

referring to an Offset Time Base

 within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.12 StbM\_BusSetGlobalTime**

*Service Name* StbM\_BusSetGlobalTime

globalTimePtr, localTimePtr or userData.

99 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Std\_ReturnType StbM\_BusSetGlobalTime ( StbM\_SynchronizedTimeBaseType timeBaseId, const StbM\_TimeStampType\* globalTimePtr, const StbM\_UserDataType\* userDataPtr,

 const StbM\_MeasurementType\* measureDataPtr, const StbM\_VirtualLocalTimeType\* localTimePtr

timeBaseId Time Base reference

globalTimePtr New Global Time value

measureDataPtr New measurement data

Time

the Received Time Tuple) to the StbM.

⌋(RS\_TS\_00007, RS\_TS\_00030, RS\_TS\_00031, RS\_TS\_00034)

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

E\_NOT\_OK: failed

*Description* Allows the Time Base Provider Modules to forward a new Global Time tuple (i.e.,

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_BusSetGlobalTime() shall report to DET the development error

A parameter timeBaseId within the reserved value range indicates legacy use.

STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

*Return value* Std\_ReturnType E\_OK: successful

userDataPtr New User Data (if not NULL)

localTimePtr Value of the Virtual Local Time associated to the new Global

)

*Service ID [hex]* 0x0f

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* StbM.h

**[SWS\_StbM\_00234]**⌈

**[SWS\_StbM\_00235]**⌈

 globalTimePtr measureDataPtr

**Note:**

is not configured or

 refers to a Pure Local Time Base ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

100 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_BusSetGlobalTime() shall report to DET the development error

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_BusSetGlobalTime() shall report to DET the development error STBM\_E\_PARAM\_TIMESTAMP, if called with a parameter timeStamp that contains

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_BusSetGlobalTime() shall report to DET the development error STBM\_E\_PARAM\_USERDATA, if called with an invalid value of parameter userData,

> Std\_ReturnType StbM\_GetRateDeviation ( StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_RateDeviationType\* rateDeviation

localTimePtr

**[SWS\_StbM\_00455]**⌈

**[SWS\_StbM\_00456]**⌈

**[SWS\_StbM\_00378]**⌈

*Service ID [hex]* 0x11

*Parameters (inout)* None

*Available via* StbM.h

⌋(RS\_TS\_00018)

**[SWS\_StbM\_00379]**⌈

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

i.e., userDataLength > 3.

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

*Service Name* StbM\_GetRateDeviation

)

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

**8.1.3.13 StbM\_GetRateDeviation**

invalid elements (e.g., nanoseconds part > 999999999 ns).

101 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Parameters (out)* rateDeviation Value of the current rate deviation of a Time Base

*Description* Returns value of the current rate deviation of a Time Base

E\_NOT\_OK: failed

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_GetRateDeviation() shall report to DET the development error

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_GetRateDeviation() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

> Std\_ReturnType StbM\_SetRateCorrection ( StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_RateDeviationType rateDeviation

timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

Time Base or not).

rateDeviation Value of the applied rate deviation

E\_NOT\_OK: failed

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

is not configured or

**[SWS\_StbM\_00380]**⌈

rateDeviation.

**[SWS\_StbM\_00390]**⌈

*Service ID [hex]* 0x12

*(inout)* None

*Parameters (out)* None

*Available via* StbM.h

⌋(RS\_TS\_00018)

**[SWS\_StbM\_00391]**⌈

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.14 StbM\_SetRateCorrection**

*Service Name* StbM\_SetRateCorrection

)

102 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* Allows to set the rate of a Synchronized Time Base (being either a Pure Local

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_SetRateCorrection() shall report to DET the development error

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_SetRateCorrection() shall report to DET the development error STBM\_E\_SERVICE\_DISABLED, if StbMAllowMasterRateCorrection is set to FALSE for the corresponding Time Base, i.e., it is not allowed to call

Std\_ReturnType StbM\_GetTimeLeap (

StbM\_TimeDiffType\* timeJump

*Parameters (in)* timeBaseId Time Base reference

*Parameters (out)* timeJump Time leap value

*Return value* Std\_ReturnType E\_OK: successful

StbM\_SynchronizedTimeBaseType timeBaseId,

E\_NOT\_OK: failed

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

is not configured or

StbM\_SetRateCorrection().

**8.1.3.15 StbM\_GetTimeLeap**

*Service ID [hex]* 0x13

*Parameters (inout)* None

*Available via* StbM.h

is not configured or

⌋(RS\_TS\_00005)

**[SWS\_StbM\_00268]**⌈

*Sync/Async* Synchronous

*Reentrancy* Reentrant

**[SWS\_StbM\_00267]**⌈

*Syntax*

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

*Service Name* StbM\_GetTimeLeap

)

*Description* Returns value of Time Leap.

if called with a parameter timeBaseId, which

**[SWS\_StbM\_00392]**⌈

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

103 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-162-1) is set to TRUE, StbM\_GetTimeLeap() shall report to DET the development error STBM\_E\_PARAM,

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-162-1) is set to TRUE, StbM\_GetTimeLeap() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeJump.

> Std\_ReturnType StbM\_GetTimeBaseStatus ( StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_TimeBaseStatusType\* syncTimeBaseStatus, StbM\_TimeBaseStatusType\* offsetTimeBaseStatus

*(in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

Synchronized Time Base.

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

 refers to a Pure Local Time Base or is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.16 StbM\_GetTimeBaseStatus**

*Service Name* StbM\_GetTimeBaseStatus

)

**[SWS\_StbM\_00269]**⌈

**[SWS\_StbM\_00263]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(out)*

*[hex]* 0x14

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Available via* StbM.h

**[SWS\_StbM\_00264]**⌈

⌋(RS\_TS\_00005)

104 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_GetTimeBaseStatus() shall report to DET the development error

syncTimeBaseStatus Status of the Synchronized (or Pure Local) Time Base

Returns detailed status information for a Synchronized (or Pure Local) Time Base and, if called for an Offset Time Base, for the Offset Time Base and the underlying

E\_NOT\_OK: failed

offsetTimeBaseStatus Status of the Offset Time Base

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-162-1) is set to TRUE, StbM\_GetTimeBaseStatus() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

is not configured or

**[SWS\_StbM\_00386]**⌈

**8.1.3.17 StbM\_StartTimer**

*Service Name* StbM\_StartTimer

)

**[SWS\_StbM\_00272]**⌈

*[hex]* 0x15

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* StbM.h

**[SWS\_StbM\_00296]**⌈

⌋(RS\_TS\_00017)

*Return value* Std\_Return-

Type

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

syncTimeBaseStatus or offsetTimeBaseStatus.

Std\_ReturnType StbM\_StartTimer (

 StbM\_CustomerIdType customerId, const StbM\_TimeStampType\* expireTime

timeBaseId Time Base reference

StbM\_SynchronizedTimeBaseType timeBaseId,

customerId Status of the Synchronized Time Base

E\_OK: successful E\_NOT\_OK: failed

*Description* Sets a time value, which the Time Base value is compared against

expireTime Time value relative to current Time Base value of the Notification

Customer, when the Timer shall expire

105 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_StartTimer() shall report to DET the development error STBM\_E\_PARAM, if

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_StartTimer() shall report to DET the development error STBM\_E\_PARAM, if

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-162-1) is set to TRUE, StbM\_StartTimer() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with an invalid pointer of parameter

> Std\_ReturnType StbM\_GetSyncTimeRecordHead ( StbM\_SynchronizedTimeBaseType timeBaseId,

StbM\_SyncRecordTableHeadType\* syncRecordTableHead

E\_NOT\_OK: Table contains no data or access invalid

called with a parameter timeBaseId, which

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.18 StbM\_GetSyncTimeRecordHead**

*Service Name* StbM\_GetSyncTimeRecordHead

*Parameters (in)* timeBaseId Time Base reference

*Parameters (out)* syncRecordTableHead Header of the table

Synchronized Time Base.

*Return value* Std\_ReturnType E\_OK: Table access done

)

called with a parameter customerId, which is not configured.

is not configured or

**[SWS\_StbM\_00406]**⌈

**[SWS\_StbM\_00298]**⌈

**[SWS\_StbM\_00319]**⌈

*Service ID [hex]* 0x16

*(inout)* None

*Available via* StbM.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

expireTime.

*Syntax*

*Parameters* 

106 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* Accesses to the recorded snapshot data Header of the table belonging to the

The function StbM\_GetSyncTimeRecordHead() shall be pre compile time configurable ON/OFF by the configuration parameter:

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_GetSyncTimeRecordHead() shall report to DET the development error

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-162-1) is set to TRUE, GetSyncTimeRecordHead shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with an invalid pointer of parameter

> Std\_ReturnType StbM\_GetOffsetTimeRecordHead ( StbM\_SynchronizedTimeBaseType timeBaseId,

StbM\_OffsetRecordTableHeadType\* offsetRecordTableHead

E\_NOT\_OK: Table contains no data or access invalid

StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-163-0)** ).

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

refers to a Pure Local or a Offset Time Base or

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.19 StbM\_GetOffsetTimeRecordHead**

*Service Name* StbM\_GetOffsetTimeRecordHead

*Parameters (in)* timeBaseId Time Base reference

*Parameters (out)* offsetRecordTableHead Header of the table

*Return value* Std\_ReturnType E\_OK: Table access done

)

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00320]**⌈

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00394]**⌈

**[SWS\_StbM\_00405]**⌈

**[SWS\_StbM\_00325]**⌈

*Service ID [hex]* 0x17

*(inout)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

syncRecordTableHead.

is not configured or

107 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* Accesses to the recorded snapshot data Header of the table belonging to the

Offset Time Base.

configurable ON/OFF by the configuration parameter:

StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-163-0)** ) .

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

refers to a Pure Local or a Synchronized Time Base or

The function StbM\_GetOffsetTimeRecordHead() shall be pre compile time

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-162-1) is set to TRUE, StbM\_GetOffsetTimeRecordHead() shall report to DET the development error

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-162-1) is set to TRUE, GetOffsetTimeRecordHead shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with an invalid pointer of parameter

> Std\_ReturnType StbM\_TriggerTimeTransmission ( StbM\_SynchronizedTimeBaseType timeBaseId

*Available via* StbM.h

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00326]**⌈

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00327]**⌈

**[SWS\_StbM\_00404]**⌈

**[SWS\_StbM\_00346]**⌈

*[hex]* 0x1c

*(inout)* None

*Parameters* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

is not configured or

offsetRecordTableHead.

 is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

*Service Name* StbM\_TriggerTimeTransmission

)

**8.1.3.20 StbM\_TriggerTimeTransmission**

*(in)* timeBaseId Time Base reference

108 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

E\_NOT\_OK: Operation not successful

*(out)*

*Available via* StbM.h

**[SWS\_StbM\_00349]**⌈

**[SWS\_StbM\_00347]**⌈

*[hex]* 0x1b

*(inout)* None

*(out)* None

*Available via* StbM.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

timeBase

Id Time Base reference

)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

is not configured or

 refers to a Pure Local Time Base or is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.21 StbM\_GetTimeBaseUpdateCounter**

*Service Name* StbM\_GetTimeBaseUpdateCounter

⌋(RS\_TS\_00011)

*Return value* Std\_ReturnType E\_OK: Operation successful

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

uint8 StbM\_GetTimeBaseUpdateCounter ( StbM\_SynchronizedTimeBaseType timeBaseId

*Description* Called by the <Upper Layer> to force the Timesync Modules to transmit the current

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_TriggerTimeTransmission() shall report to DET the development error

Time Base again due to an incremented timeBaseUpdateCounter[timeBaseId]

109 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Return value* uint8 Counter value belonging to the Time Base, that indicates a Time Base update to the Timesync Modules

transmitted immediately in the subsequent <Bus>TSyn\_MainFunction() cycle.

*Description* Allows the Timesync Modules to detect, whether a Time Base should be

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_GetTimeBaseUpdateCounter() shall report to DET the development error

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

Std\_ReturnType StbM\_GetMasterConfig (

StbM\_MasterConfigType\* masterConfig

StbM\_SynchronizedTimeBaseType timeBaseId,

*(out)* masterConfig Indicates, if system wide master functionality is supported

E\_NOT\_OK: failed

*Description* Indicates if the functionality for a system wide master (e.g. StbM\_SetGlobalTime)

for a given Time Base is available or not.

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

⌋(RS\_TS\_00011)

**[SWS\_StbM\_00348]**⌈

**[SWS\_StbM\_91002]**⌈

*Service ID [hex]* 0x1d

*(inout)* None

*Available via* StbM.h

**[SWS\_StbM\_00415]**⌈

is not configured or

is within the reserved value range.

⌋(RS\_TS\_00029)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

*Syntax*

*Parameters* 

*Parameters* 

is not configured or

<span id="page-109-0"></span>**8.1.3.22 StbM\_GetMasterConfig**

*Service Name* StbM\_GetMasterConfig

)

 refers to a Pure Local Time Base or is within the reserved value range. ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

110 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_GetMasterConfig() shall report to DET the development error

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_GetMasterConfig() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

> Std\_ReturnType StbM\_CanSetSlaveTimingData ( StbM\_SynchronizedTimeBaseType timeBaseId,

timeBaseId Time Base reference

*Description* Allows the CanTSyn Module to forward CAN specific details to the StbM.

*Return value* Std\_ReturnType E\_OK: successful

**Tags:**atp.Status=draft

⌋(RS\_TS\_00030, RS\_TS\_00031, RS\_TS\_00034)

*Service Name* StbM\_FrSetSlaveTimingData (draft)

**8.1.3.24 StbM\_ FrSetSlaveTimingData**

measureDataPtr New measurement data

const StbM\_CanTimeSlaveMeasurementType\* measureDataPtr

E\_NOT\_OK: failed

⌋ ( SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ ( SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.23 StbM\_CanSetSlaveTimingData**

)

*Service Name* StbM\_CanSetSlaveTimingData (draft)

**[SWS\_StbM\_00484]**{DRAFT} ⌈

*Service ID [hex]* 0x26

*Parameters (inout)* None

*Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Available via* StbM\_CanTSyn.h

**[SWS\_StbM\_00485]**{DRAFT} ⌈

**[SWS\_StbM\_00416]**⌈

masterConfig.

*Syntax*

111 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Syntax* Std\_ReturnType StbM\_FrSetSlaveTimingData (

StbM\_SynchronizedTimeBaseType timeBaseId,

timeBaseId Time Base reference

*Description* Allows the FrTSyn Module to forward Flexray specific details to the StbM.

Std\_ReturnType StbM\_EthSetSlaveTimingData ( StbM\_SynchronizedTimeBaseType timeBaseId,

const StbM\_EthTimeSlaveMeasurementType\* measureDataPtr

E\_NOT\_OK: failed

*Return value* Std\_ReturnType E\_OK: successful

**Tags:**atp.Status=draft

⌋(RS\_TS\_00030, RS\_TS\_00031, RS\_TS\_00034)

**8.1.3.25 StbM\_EthSetSlaveTimingData**

)

*Service Name* StbM\_EthSetSlaveTimingData (draft)

measureDataPtr New measurement data

)

*Service ID [hex]* 0x27

*Parameters (inout)* None

*Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Available via* StbM\_FrTSyn.h

**[SWS\_StbM\_00486]**{DRAFT} ⌈

*Service ID [hex]* 0x28

*Parameters (inout)* None

*Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

const StbM\_FrTimeSlaveMeasurementType\* measureDataPtr

E\_NOT\_OK: failed

112 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Return value* Std\_ReturnType E\_OK: successful

timeBaseId Time Base reference

measureDataPtr New measurement data

*Description* Allows the EthTSyn Module to forward Ethernet specific details to the StbM.

The function StbM\_<bus>SetSlaveTimingData() shall be pre compile time configurable ON/OFF. If the corresponding <bus>TSyn module is configured with Time Validation Support enabled (refer to parameter <bus>TSynTimeValidationSupport in <bus>TSyn module)

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_<bus>SetSlaveTimingData() shall report to DET the development error STBM\_E\_PARAM, if called with a parameter timeBaseId, which does not refer to a

A parameter timeBaseId within the reserved value range indicates legacy use.

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_<bus>SetSlaveTimingData() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

StbM\_<bus>SetSlaveTimingData() shall be ON, otherwise OFF.

**Tags:**atp.Status=draft

⌋(RS\_TS\_00030, RS\_TS\_00031, RS\_TS\_00034)

*Available via* StbM\_EthTSyn.h

**[SWS\_StbM\_00487]**⌈

⌋ (RS\_TS\_00034)

**Note:**

*Syntax*

**[SWS\_StbM\_00488]**⌈

Synchronized Time Base.

**[SWS\_StbM\_00489]**⌈

measureDataPtr.

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**[SWS\_StbM\_00490]**{DRAFT} ⌈

*Service ID [hex]* 0x20

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

**8.1.3.26 StbM\_CanSetMasterTimingData**

*Service Name* StbM\_CanSetMasterTimingData (draft)

113 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Std\_ReturnType StbM\_CanSetMasterTimingData ( StbM\_SynchronizedTimeBaseType timeBaseId,

const StbM\_CanTimeMasterMeasurementType\* measureDataPtr

E\_NOT\_OK: failed

timeBaseId Time Base reference

measureDataPtr Measurement data

*Description* Provides CAN Timesyn module specific data for a Time Master to the StbM.

Std\_ReturnType StbM\_FrSetMasterTimingData ( StbM\_SynchronizedTimeBaseType timeBaseId,

timeBaseId Time Base reference

measureDataPtr Measurement data

*Description* Provides Flexray Timesyn module specific data for a Time Master to the StbM.

*Return value* Std\_ReturnType E\_OK: successful

**Tags:**atp.Status=draft

⌋(RS\_TS\_00029, RS\_TS\_00031, RS\_TS\_00034)

const StbM\_FrTimeMasterMeasurementType\* measureDataPtr

E\_NOT\_OK: failed

*Return value* Std\_ReturnType E\_OK: successful

**Tags:**atp.Status=draft

⌋(RS\_TS\_00029, RS\_TS\_00031, RS\_TS\_00034)

*Service Name* StbM\_FrSetMasterTimingData (draft)

**8.1.3.27 StbM\_FrSetMasterTimingData**

*Parameters (in)*

*Parameters (inout)* None

*Parameters (out)* None

*Available via* StbM\_CanTSyn.h

**[SWS\_StbM\_00491]**{DRAFT} ⌈

*Service ID [hex]* 0x21

*Parameters (inout)* None

*Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Available via* StbM\_EthTSyn.h

)

*Syntax*

114 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

**8.1.3.28 StbM\_EthSetMasterTimingData**

*Service Name* StbM\_EthSetMasterTimingData (draft)

Std\_ReturnType StbM\_EthSetMasterTimingData ( StbM\_SynchronizedTimeBaseType timeBaseId,

timeBaseId Time Base reference

measureDataPtr Measurement data

*Return value* Std\_ReturnType E\_OK: successful

**Tags:**atp.Status=draft

⌋(RS\_TS\_00029, RS\_TS\_00031, RS\_TS\_00034)

const StbM\_EthTimeMasterMeasurementType\* measureDataPtr

E\_NOT\_OK: failed

Provides Ethernet Timesyn module specific data for a Time Master to the Stb

**[SWS\_StbM\_00492]**{DRAFT} ⌈

*Service ID [hex]* 0x22

*(inout)* None

*Parameters (out)* None

**[SWS\_StbM\_00493]**⌈

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00494]**⌈

**[SWS\_StbM\_00495]**⌈

*Parameters (in)*

*Parameters* 

*Description*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

M.

*Available via* StbM\_EthTSyn.h

*Syntax*

115 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_<bus>SetMasterTimingData() shall report to DET the development error

The function StbM\_<bus>SetMasterTimingData() shall be pre compile time configurable ON/OFF. If the corresponding <bus>TSyn module is configured with Time Validation Support enabled (refer to parameter <bus>TSynTimeValidationSupport in <bus>TSyn module),

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_<bus>SetMasterTimingData () shall report to DET the development error STBM\_E\_PARAM, if called with a parameter timeBaseId, which does not refer

StbM\_<bus>SetMasterTimingData() shall be ON, otherwise OFF.

to a Synchronized Time Base ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

Std\_ReturnType StbM\_EthSetPdelayInitiatorData ( StbM\_SynchronizedTimeBaseType timeBaseId,

timeBaseId Time Base reference

measureDataPtr Measurement data

*Return value* Std\_ReturnType E\_OK: successful

**Tags:**atp.Status=draft

const StbM\_PdelayInitiatorMeasurementType\* measureData

E\_NOT\_OK: failed

measureDataPtr.⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.29 StbM\_EthSetPdelayInitiatorData**

Ptr )

*Service Name* StbM\_EthSetPdelayInitiatorData (draft)

**[SWS\_StbM\_00496]**{DRAFT} ⌈

*Service ID [hex]* 0x23

*(inout)* None

*Parameters (out)* None

*Description* --

⌋(RS\_TS\_00034)

OFF.

**[SWS\_StbM\_00497]**⌈

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00498]**⌈

*Available via* StbM\_EthTSyn.h

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

116 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_EthSetPdelayInitiatorData() shall report to DET the development

The function StbM\_EthSetPdelayInitiatorData() shall be pre compile time configurable ON/OFF. If the EthTSyn module is configured with Time Validation Support enabled (refer to parameter EthTSynTimeValidationSupport in EthTSyn module), StbM\_EthSetPdelayInitiatorData() shall be ON, otherwise

error STBM\_E\_PARAM, if called with a parameter timeBaseId, which does not refer

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_EthSetPdelayInitiatorData() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

> Std\_ReturnType StbM\_EthSetPdelayResponderData ( StbM\_SynchronizedTimeBaseType timeBaseId,

timeBaseId Time Base reference

measureDataPtr Measurement data

*Return value* Std\_ReturnType E\_OK: successful

**Tags:**atp.Status=draft

const StbM\_PdelayResponderMeasurementType\* measureData

E\_NOT\_OK: failed

to a Synchronized Time Base ⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

**[SWS\_StbM\_00499]**⌈

measureDataPtr.

*Syntax*

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

Ptr )

**[SWS\_StbM\_00500]**{DRAFT} ⌈

*Service ID [hex]* 0x24

*(inout)* None

*Parameters (out)* None

*Description* --

⌋(RS\_TS\_00034)

OFF.

**[SWS\_StbM\_00501]**⌈

*Available via* StbM\_EthTSyn.h

*Parameters (in)*

*Parameters* 

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

**8.1.3.30 StbM\_EthSetPdelayResponderData**

*Service Name* StbM\_EthSetPdelayResponderData (draft)

117 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The function StbM\_EthSetPdelayResponderData() shall be pre compile time configurable ON/OFF. If the EthTSyn module is configured with Time Validation Support enabled (refer to parameter EthTSynTimeValidationSupport in EthTSyn module), StbM\_EthSetPdelayResponderData() shall be ON, otherwise

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-162-1)** ) is set to TRUE, StbM\_EthSetPdelayResponderData () shall report to DET the development error STBM\_E\_PARAM, if called with a parameter timeBaseId, which does not refer

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-162-1) ) is set to TRUE, StbM\_EthSetPdelayResponderData () shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00502]**⌈

**[SWS\_StbM\_00503]**⌈

measureDataPtr

to a Synchronized Time Base

<span id="page-117-0"></span>**8.1.4 Scheduled functions**

**8.1.4.1 StbM\_MainFunction**

*Name* StbM\_MainFunction

 void )

Tables.

⌋(SRS\_BSW\_00172, SRS\_BSW\_00373)

*Available via* SchM\_StbM.h

**[SWS\_StbM\_00407]**⌈

⌋ (SRS\_BSW\_00172)

**[SWS\_StbM\_00107]**⌈

**[SWS\_StbM\_00057]**⌈

*Service* 

*Syntax*

*Service ID* 

*Description*

*[hex]* 0x04

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ (SRS\_BSW\_00386, SRS\_BSW\_00323, RS\_TS\_00034)

void StbM\_MainFunction (

configuration parameter StbMMainFunctionPeriod.

synchronize the referenced OS ScheduleTable.

118 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If OS is configured as triggered customer, the function StbM\_MainFunction shall

The frequency of invocations of StbM\_MainFunction is determined by the

This function will be called cyclically by a task body provided by the BSW Schedule. It will invoke the triggered customers and synchronize the referenced OS Schedule

⌋ (RS\_TS\_00032, SRS\_BSW\_00333)

In this chapter all interfaces required from other modules are listed.

Det\_ReportError Det.h Service to report development errors.

ticks when user drives counter).

a previously read tick value.

and start synchronization.

synchronization).

Value Os.h This service gets the number of ticks between the current tick value and

TableStatus Os.h This service queries the state of a schedule table (also with respect to

This chapter defines all interfaces which are required to fulfill the core functionality of

This chapter defines all interfaces which are required to fulfill an optional functionality

Returns a time value out of the HW registers according to the capability of the HW. Is the HW resolution is lower than the Eth\_TimeStampType

Important Note: EthIf\_GetCurrentTime may be called within an exclusive

This service reads the current count value of a counter (returning either the hardware timer ticks if counter is driven by hardware or the software

resolution resp. range, the remaining bits will be filled with 0.

<span id="page-118-0"></span>**8.1.5 Expected Interfaces**

**8.1.5.1 Mandatory Interfaces**

**[SWS\_StbM\_00058]**⌈

the Synchronized Time-Base Manager.

⌋(SRS\_BSW\_00301, SRS\_BSW\_00339)

of the Synchronized Time-Base Manager.

*File Description*

area.

Elapsed Gpt.h Returns the time already elapsed.

Timer Gpt.h Starts a timer channel.

**8.1.5.2 Optional Interfaces**

**[SWS\_StbM\_00059]**⌈

*API Function Header* 

CurrentTime EthIf.h

Value Os.h

EthIf\_Get-

GetCounter-

GetElapsed-

GetSchedule-

Gpt\_GetTime-

Gpt\_Start-

Sync-Schedule-

*API Function Header File Description*

119 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Os.h This service provides the schedule table with a synchronization count

E\_NOT\_OK: Table contains no data or access invalid

Std\_ReturnType SyncTimeRecordBlockCallback<TimeBase> ( const StbM\_SyncRecordTableBlockType\* syncRecordTableBlock

Table

*Syntax*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00323]**⌈

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00328]**⌈

*Syntax*

⌋(SRS\_BSW\_00301, SRS\_BSW\_00339)

**8.1.5.3.1 SyncTimeRecordBlockCallback**

*Service Name* SyncTimeRecordBlockCallback<TimeBase>

*Parameters (in)* syncRecordTableBlock Block of the table

*Return value* Std\_ReturnType E\_OK: Table access done

*Description* Provides a recorded snapshot data block of the measurement data table

The function SyncTimeRecordBlockCallback<timeBaseId>()shall be set by the parameter StbMSyncTimeRecordBlockCallback (**[ECUC\\_StbM\\_00060 :](#page-179-1)** ).

belonging to the Synchronized Time Base.

**8.1.5.3 Configurable Interfaces**

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Available via* StbM\_Externals.h

**8.1.5.3.2 OffsetTimeRecordBlockCallback**

Block )

*Sync/Async* Synchronous

*Service Name* OffsetTimeRecordBlockCallback<TimeBase>

**[SWS\_StbM\_00322]**⌈

120 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Std\_ReturnType OffsetTimeRecordBlockCallback<TimeBase> ( const StbM\_OffsetRecordTableBlockType\* offsetRecordTable

E\_NOT\_OK: Table contains no data or access invalid

*Reentrancy* Non Reentrant

*Available via* StbM\_Externals.h

**8.1.5.3.3 StatusNotificationCallback**

)

*Service Name* StatusNotificationCallback<TimeBase>

*Return value* Std\_ReturnType E\_OK: successful

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00329]**⌈

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00285]**⌈

*Service ID [hex]* 0x19

*(inout)* None

*(out)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Available via* StbM\_Externals.h

*Syntax*

*Parameters* 

*Parameters* 

*Parameters (in)* offsetRecordTableBlock Block of the table

*Return value* Std\_ReturnType E\_OK: Table access done

belonging to the Offset Time Base.

*Description* Provides a recorded snapshot data block of the measurement data table

The function OffsetTimeRecordBlockCallback<timeBaseId> shall set by the parameter StbMOffsetTimeRecordBlockCallback (**[ECUC\\_StbM\\_00061 :](#page-178-2)** ).

> Std\_ReturnType StatusNotificationCallback<TimeBase> ( StbM\_TimeBaseNotificationType eventNotification

121 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

E\_NOT\_OK: failed

*Description* The callback notifies the customers, when a <TimeBase> related event occurs,

which is enabled by the notification mask

*Parameters (in)* eventNotification Holds the notification bits for the different Time Base related

events

⌋(RS\_TS\_20001, RS\_TS\_00016, SRS\_BSW\_00457, SRS\_BSW\_00360,

The status notification callback function shall be set by the parameter StbMStatusNotificationCallback (**[ECUC\\_StbM\\_00046 :](#page-167-1)** ).

is no callback configured in StbM which belongs to a SW-C.

*Service Name* <Customer>\_TimeNotificationCallback<TimeBase>

StbM\_TimeDiffType deviationTime

*Parameters (in)* deviationTime Difference time value when callback is called by StbM.

E\_NOT\_OK: failed

*Description* This callback notifies the <Customer>, when a Time Base reaches the time value

set by StbM\_StartTimer for the <TimeBase>

The event notification callback function shall be set by the parameter

StbMTimeNotificationCallback (**[ECUC\\_StbM\\_00064 :](#page-181-0)** .)

⌋(RS\_TS\_00017, SRS\_BSW\_00457, SRS\_BSW\_00360, SRS\_BSW\_00333)

**8.1.5.3.4 <Customer>\_TimeNotificationCallback**

*Return value* Std\_ReturnType E\_OK: successful

Base> (

)

**Note:** The event notification callback might be called in interrupt context only, if there

Std\_ReturnType <Customer>\_TimeNotificationCallback<Time

SRS\_BSW\_00333)

⌋ (RS\_TS\_00016)

**[SWS\_StbM\_00273]**⌈

*[hex]* 0x18

*(inout)* None

*(out)* None

**[SWS\_StbM\_00274]**⌈

⌋ (RS\_TS\_00017)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Available via* StbM\_Externals.h

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

**[SWS\_StbM\_00299]**⌈

122 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

This chapter defines the AUTOSAR Interfaces and Ports of the AUTOSAR Service

The interfaces and ports described here will be visible on the VFB and are used to generate the RTE between application software components and the Synchronized

*Kind* ProvidedPort *Interface* GlobalTime\_Master\_{Name}

*Type* StbM\_SynchronizedTimeBaseType

TimeBaseIdentifier.value)}

TimeBase/StbMSynchronizedTimeBaseIdentifier)} < 128)

⌋(RS\_TS\_00005, RS\_TS\_00035, RS\_TS\_00029, RS\_TS\_00010, RS\_TS\_00013,

Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Value* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronized

Port *Interface* GlobalTime\_Slave\_{Name}

*Value* {ecuc(StbM/StbMSynchronizedTimeBase/Stb

MSynchronizedTimeBaseIdentifier.value)}

(({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTime Master)} == TRUE ) ||({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllow SystemWideGlobalTimeMaster)} == TRUE ))&&({ecuc(StbM/StbMSynchronized

<span id="page-122-0"></span>**8.2 Service Interfaces**

<span id="page-122-1"></span>Time-Base Manager.

**8.2.1 Provided Ports**

**[SWS\_StbM\_00244]**⌈

*Description* --

*Port Defined Argument Value(s)*

*Variation*

RS\_TS\_00015)

**8.2.1.2 GlobalTime\_Slave**

*Kind* Provided

*Description* --

*Port Defined Argument* 

*Value(s)*

*Name* GlobalTime\_Slave\_{Name}

**[SWS\_StbM\_00248]**⌈

**8.2.1.1 GlobalTime\_Master**

*Name* GlobalTime\_Master\_{Name}

"Synchronized Time-base Manager" (StbM).

123 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Variation* Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

⌋(RS\_TS\_00005, RS\_TS\_00030, RS\_TS\_00031, RS\_TS\_00035, RS\_TS\_00014)

*Type* StbM\_SynchronizedTimeBaseType

**8.2.1.3 GlobalTime\_StatusEvent**

⌋(RS\_TS\_00035, RS\_TS\_00016)

*Kind* Provided

*Name* GlobalTime\_StatusEvent\_{TBName}

*Kind* ProvidedPort *Interface* StatusNotification

StbMSynchronizedTimeBaseIdentifier)} < 128)

*Name* StartTimer\_{TimeBase}\_{Customer}

Identifier)} < 128

*Name* GlobalTime\_TimeEvent\_{TBName}\_{CName}

Customer.SHORT-NAME)}

(({ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationInterface)} == SR\_

Port *Interface* StartTimer

*Value* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronized

*Value* {ecuc(StbM/StbMSynchronizedTimeBase/StbMNotification Customer/StbMNotificationCustomerId.value)}

{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

TimeBase = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)} Customer = {ecuc(StbM/StbMSynchronizedTimeBase/StbMNotification

*Type* StbM\_SynchronizedTimeBaseType

*Type* StbM\_CustomerIdType

TimeBaseIdentifier.value)}

TBName = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

INTERFACE|| {ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationInterface)} == CALLBACK\_AND\_SR\_INTERFACE))&& ({ecuc(StbM/StbMSynchronizedTimeBase/

**[SWS\_StbM\_00290]**⌈

*Description* --

**8.2.1.4 StartTimer**

**[SWS\_StbM\_91004]**⌈

*Description* --

*Port Defined Argument Value(s)*

*Variation*

<span id="page-123-0"></span>⌋(RS\_TS\_00017)

**8.2.2 Required Ports**

**[SWS\_StbM\_00276]**⌈

**8.2.2.1 GlobalTime\_TimeEvent**

*Variation*

124 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Kind* RequiredPort *Interface* TimeNotification

MSynchronizedTimeBaseIdentifier)} < 128)

({ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationCustomer/StbMTime NotificationCallback)}==NULL) && ({ecuc(StbM/StbMSynchronizedTimeBase/Stb

CName={ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationCustomer.SHORT-

(({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == FALSE) &&({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobal TimeMaster)} == FALSE)) &&({ecuc(StbM/StbMGeneral/StbMTimeRecordingSupport)} == True) &&({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

Name}

({ecuc(StbM/StbMGeneral/StbMTimeValidationSupport)} == True) &&({ecuc(StbM/Stb MSynchronizedTimeBase/StbMTimeRecording/StbMEnableTimeValidation)} == True) &&({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) &&({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(EthTSyn/EthTSyn GlobalTimeDomain/EthTSynSynchronizedTimeBaseRef->StbMSynchronizedTime

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Kind* RequiredPort *Interface* MeasurementNotification\_{TB\_Name}

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Kind* RequiredPort *Interface* TimeBaseProviderNotification\_Eth\_{TB\_-

*Description* --

NAME)}

⌋(RS\_TS\_00035, RS\_TS\_00017)

**[SWS\_StbM\_00387]**⌈

*Description* --

⌋(RS\_TS\_00034)

*Description* --

⌋(RS\_TS\_00034)

*Variation*

*Variation*

**8.2.2.2 GlobalTime\_Measurement**

*Name* MeasurementNotification\_{TBName}

Identifier)} < 32)

**8.2.2.3 TimeBaseProviderNotification\_Eth**

**Tags:**atp.Status=draft

*Name* TimeBaseProviderNotification\_Eth\_{TB\_Name} (draft)

**[SWS\_StbM\_00458]**{DRAFT} ⌈

Base)}))

*Variation*

125 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

**8.2.2.4 TimeBaseProviderNotification\_Fr**

**Tags:**atp.Status=draft

**8.2.2.5 TimeBaseProviderNotification\_Can**

**Tags:**atp.Status=draft

*Name* TimeBaseProviderNotification\_Can\_{TB\_Name} (draft)

**[SWS\_StbM\_00460]**{DRAFT} ⌈

Base)})

**8.2.3 Sender-Receiver Interfaces**

*Name* StatusNotification

**8.2.3.1 StatusNotification**

*IsService* false

**[SWS\_StbM\_00286]**⌈

*Name* TimeBaseProviderNotification\_Fr\_{TB\_Name} (draft)

*Kind* RequiredPort *Interface* TimeBaseProviderNotification\_Fr\_{TB\_Name}

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Kind* RequiredPort *Interface* TimeBaseProviderNotification\_Can\_{TB\_-

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

Name}

({ecuc(StbM/StbMGeneral/StbMTimeValidationSupport)} == True) &&({ecuc(StbM/Stb MSynchronizedTimeBase/StbMTimeRecording/StbMEnableTimeValidation)} == True) &&({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) &&({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(CanTSyn/CanTSyn GlobalTimeDomain/CanTSynSynchronizedTimeBaseRef->StbMSynchronizedTime

({ecuc(StbM/StbMGeneral/StbMTimeValidationSupport)} == True) &&({ecuc(StbM/Stb MSynchronizedTimeBase/StbMTimeRecording/StbMEnableTimeValidation)} == True) &&({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) &&({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(FrTSyn/FrTSynGlobal TimeDomain/FrTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)})

**[SWS\_StbM\_00459]**{DRAFT} ⌈

*Description* --

⌋(RS\_TS\_00034)

*Description* --

<span id="page-125-0"></span>⌋(RS\_TS\_00034)

*Variation*

*Variation*

126 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Comment* Notification about a Time Base related status change

*Variation* --

<span id="page-126-0"></span>⌋(RS\_TS\_00035, RS\_TS\_00016)

**8.2.4 Client-Server-Interfaces**

*Name* GlobalTime\_Master\_{Name}

**8.2.4.1 GlobalTime\_Master**

*Operation* GetMasterConfig

master

E\_OK E\_NOT\_OK

*Operation* SetGlobalTime

Master)} != NULL

*Direction* OUT

*Comment* --

*Variation* --

masterConfig

**[SWS\_StbM\_00240]**⌈

*Comment* --

*Variation*

*Possible Errors*

*Parameters*

*Possible Errors*

*IsService* true

eventNotification

*Variation* --

MSynchronizedTimeBaseIdentifier)} < 128)

*Type* StbM\_TimeBaseNotificationType

(({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == TRUE ) || ({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobal TimeMaster)} == TRUE ))&& ({ecuc(StbM/StbMSynchronizedTimeBase/Stb

Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Comment* Indicates in postbuild use case, if the StbM is actually configured as system wide

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTime

*Type* StbM\_MasterConfigType

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Data Elements*

127 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Allows the Customers to set the Global Time that will be sent to the buses and modify HW registers behind the providers, if supported. This function will be used if a

Using SetGlobalTimecan lead to an immediate transmission of the Global Time.

Time Master is present in this ECU.

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Type* StbM\_TimeStampType

*Type* StbM\_UserDataType

*Comment* Allows the Customers and the Timesync Modules to set the Offset Time.

*Type* StbM\_TimeStampType

*Type* StbM\_UserDataType

{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} > 15 &&{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

*Comment*

*Variation* --

timeStamp

userData

E\_OK E\_NOT\_OK

Identifier)} < 32

timeStamp

userData

E\_OK E\_NOT\_OK

*Operation* SetOffset

*Parameters*

*Possible Errors*

*Variation*

*Parameters*

*Possible Errors*

128 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Comment* Allows to set the rate of a Synchronized Time Base (being either a Pure Local Time

*Type* StbM\_RateDeviationType

*Comment* Value of the applied rate deviation

*Comment* Allows the Customers to set the User Data that will be sent to the buses.

*Type* StbM\_UserDataType

*Comment* New user data

Base due to an incremented timeBaseUpdateCounter

*Direction* IN

*Variation* --

Time Master is present in this ECU.

*Operation* SetRateCorrection

*Variation* --

*Parameters*

*Possible Errors*

Base or not).

rateDeviation

E\_OK E\_NOT\_OK

userData

E\_NOT\_OK

*Operation* TriggerTimeTransmission

32

*Operation* UpdateGlobalTime

E\_OK E\_NOT\_OK

*Operation* SetUserData

*Variation* --

*Possible Errors* E\_OK

*Parameters*

*Possible Errors*

*Comment*

*Direction* IN

*Variation* --

129 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Allows the Customers to set the Global Time that will be sent to the buses and modify HW registers behind the providers, if supported. This function will be used if a

Using UpdateGlobalTime will not lead to an immediate transmission of the Global

*Comment* Allows the Customers to force the Timesync Modules to transmit the current Time

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} <

Time.

timeStamp

userData

E\_OK E\_NOT\_OK

**8.2.4.2 GlobalTime\_Slave**

*Name* GlobalTime\_Slave\_{Name}

< 128

*Operation* GetCurrentTime

standard format.

**[SWS\_StbM\_00247]**⌈

*Comment* --

*Variation* --

*Parameters* timeStamp

*Variation*

*Possible Errors*

*IsService* true

*Type* StbM\_TimeStampType

*Type* StbM\_UserDataType

⌋(RS\_TS\_00005, RS\_TS\_00035, RS\_TS\_00010, RS\_TS\_00013, RS\_TS\_00015,

{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)}

Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Comment* Returns a time value (Local Time Base derived from Global Time Base) in

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Variation* --

*Parameters*

*Possible Errors*

RS\_TS\_00011)

130 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Type* StbM\_TimeStampType

*Type* StbM\_UserDataType

*Comment* Returns a time value (Local Time Base derived from Global Time Base) in

*Type* StbM\_TimeStampExtendedType

*Variation* {ecuc(StbM/StbMGeneral/StbMGetCurrentTimeExtendedAvailable)}

*Type* StbM\_UserDataType

*Direction* OUT

*Comment* --

*Variation* --

*Direction* OUT

*Comment* --

*Variation* --

userData

E\_OK E\_NOT\_OK

*Operation* GetCurrentTimeExtended

extended format.

*Direction* OUT

*Comment* --

*Variation* --

*Direction* OUT

*Comment* --

*Variation* --

timeStamp

userData

E\_OK E\_NOT\_OK

*Operation* GetOffsetTimeRecordHead

Offset Time Base

*Possible Errors*

*Parameters*

*Possible Errors*

*Variation*

131 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

(({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == FALSE) &&({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWide GlobalTimeMaster)} == FALSE)) &&({ecuc(StbM/StbMGeneral/StbMTimeRecording

*Comment* Reads the header of the table with recorded measurement data belonging to the

Support)} == True) &&({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronized

TimeBaseIdentifier)} > 15) && {ecuc(StbM/StbMSynchronizedTimeBase/Stb

*Type* StbM\_OffsetRecordTableHeadType

MSynchronizedTimeBaseIdentifier)} < 32

*Comment* Header of the table

*Comment* Returns value of the current rate deviation of a Time Base

*Type* StbM\_RateDeviationType

*Comment* Reads the header of the table with recorded measurement data belonging to the

*Type* StbM\_SyncRecordTableHeadType

*Comment* Value of the current rate deviation of a Time Base

(({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == FALSE) &&({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWide GlobalTimeMaster)} == FALSE)) &&({ecuc(StbM/StbMGeneral/StbMTimeRecording Support)} == True) &&({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronized

offsetRecordTableHead

*Direction* OUT

*Variation* --

rateDeviation

*Direction* OUT

*Variation* --

E\_NOT\_OK

Synchronized Time Base

TimeBaseIdentifier)} < 16)

*Direction* OUT

*Variation* --

*Comment* Header of the table

syncRecordTableHead

E\_OK E\_NOT\_OK

*Variation* --

*Possible Errors* E\_OK

*Operation* GetSyncTimeRecordHead

*Operation* GetRateDeviation

*Parameters*

*Possible Errors*

*Parameters*

*Variation*

*Parameters*

*Possible* E\_OK

132 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Returns detailed status information for a Synchronized (or Pure Local) Time Base and, if called for an Offset Time Base, for the Offset Time Base and the underlying

*Comment* Status of the Synchronized (or Pure Local) Time Base

*Errors* E\_NOT\_OK

*Comment*

*Parameters*

*Possible Errors*

*Parameters*

*Possible Errors*

*Variation* --

*Operation* GetTimeBaseStatus

Synchronized Time Base.

*Direction* OUT

*Variation* --

offsetTimeBaseStatus

*Direction* OUT

*Variation* --

E\_OK E\_NOT\_OK

*Comment* Returns value of time leap.

timeJump

< 32

E\_OK E\_NOT\_OK

*Operation* GetTimeLeap

*Type* StbM\_TimeBaseStatusType

*Type* StbM\_TimeBaseStatusType

*Comment* Status of the Offset Time Base.

syncTimeBaseStatus

133 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

⌋(RS\_TS\_00005, RS\_TS\_00035, RS\_TS\_00014, RS\_TS\_00017, RS\_TS\_00034)

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)}

*Type* StbM\_TimeDiffType

*Comment* Time leap value

*Direction* OUT

*Variation* --

**8.2.4.3 StartTimer**

**[SWS\_StbM\_00409]**⌈

*Name* StartTimer

*IsService* true

*Variation* --

*Operation* StartTimer

expireTime

E\_OK E\_NOT\_OK

*Possible Errors*

*Variation* --

*Parameters*

*Possible Errors*

⌋(RS\_TS\_00017)

**8.2.4.4 TimeNotification**

*Name* TimeNotification

StartTimer

**[SWS\_StbM\_00275]**⌈

*IsService* true

*Operation* NotifyTime

*Variation* --

*Possible Errors*

*Comment* Interface, which starts a timer for a Time Base

triggers a time notification callback.

*Direction* IN

*Comment* --

*Variation* --

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Comment* Starts a StbM internal timer, which expires at the given expireTime and which

*Type* StbM\_TimeStampType

134 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Comment* Notification, which indicates, that the timer has expired, which has been set by

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Comment* Notification, which indicates, that the timer has expired, which has been set by Stb

*Comment* Notifies about the availability of a new recorded measurement data block belonging to

MSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 32) TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

0 E\_OK Operation successful

*Comment* Provides to the recorded snapshot data Block of the table belonging to the Offset

*Type* StbM\_OffsetRecordTableBlockType

1 E\_NOT\_OK Operation failed

(ecuc(StbM/StbMGeneral/StbMTimeRecordingSupport)} == True) &&({ecuc(StbM/Stb

{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} > 15 &&{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

*Type* StbM\_TimeDiffType

*Direction* IN

*Comment* --

*Variation* --

M\_StartTimer

deviationTime

E\_OK E\_NOT\_OK

⌋(RS\_TS\_00035, RS\_TS\_00017)

**8.2.4.5 MeasurementNotification**

*Name* MeasurementNotification\_{TB\_Name}

the Time Base.

*Operation* SetOffsetTimeRecordTable

Time Base.

Identifier)} < 32

offsetRecordTableBlock

*Direction* IN

*Comment* Header of the table

**[SWS\_StbM\_00339]**⌈

*IsService* true

*Variation*

*Possible Errors*

*Variation*

*Parameters*

*Variation* --

*Parameters*

*Possible Errors*

135 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Variation* --

Synchronized Time Base.

syncRecordTableBlock

*Direction* IN

*Variation* --

**8.2.4.6 TimeBaseProviderNotification\_Eth**

**Tags:**atp.Status=draft

*Name* TimeBaseProviderNotification\_Eth\_{TB\_Name} (draft)

*Comment* Block of the table

*Comment* Provides the recorded snapshot data Block of the table belonging to the

*Type* StbM\_SyncRecordTableBlockType

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} <

E\_OK E\_NOT\_OK

16

E\_OK E\_NOT\_OK

**[SWS\_StbM\_00461]**{DRAFT} ⌈

Time Base.

*Operation* SetMasterTimingData

*Operation* SetSyncTimeRecordTable

*Possible Errors*

*Parameters*

*Possible Errors*

*Comment*

*Variation*

*Possible Errors*

*IsService* true

⌋(RS\_TS\_00034)

136 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Variation* ({ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynPortConfig/EthTSynPortRole/

TB\_Name ={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

0 E\_OK Operation successful

*Comment* Provides the recorded data block for the Time Master of the Time Base.

1 E\_NOT\_OK Operation failed

Notifies about the availability of a new Ethernet specific data block recorded for the

({ecuc(StbM/StbMGeneral/StbMTimeValidationSupport)} == True) &&({ecuc(StbM/Stb MSynchronizedTimeBase/StbMTimeRecording/StbMEnableTimeValidation)} == True) &&({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) &&({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(EthTSyn/EthTSynGlobal TimeDomain/EthTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)})

EthTSynGlobalTimeMaster)}!=NULL)

*Comment* Block of the table

EthTSynGlobalTimeSlave)}!=NULL)

*Comment* Block of the table

EthTSynGlobalTimeMaster)}!=NULL)

*Comment* Block of the table

*Type* StbM\_EthTimeMasterMeasurementType

*Comment* Provides the recorded data block for the pDelay Initiator of the Time Base.

*Variation* (({ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynPortConfig/EthTSynPortRole/

*Type* StbM\_PdelayInitiatorMeasurementType

*Comment* Provides the recorded data block for the pDelay Responder of the Time Base.

*Variation* (({ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynPortConfig/EthTSynPortRole/

*Type* StbM\_PdelayResponderMeasurementType

measurementData

*Direction* IN

*Variation* --

measurementData

*Direction* IN

*Variation* --

E\_OK E\_NOT\_OK

*Operation* SetPdelayInitiatorData

E\_OK E\_NOT\_OK

*Operation* SetPdelayResponderData

measurementData

*Direction* IN

*Variation* --

E\_OK E\_NOT\_OK

*Operation* SetSlaveTimingData

*Parameters*

*Possible Errors*

*Parameters*

*Possible Errors*

*Parameters*

*Possible Errors*

137 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Comment* Provides the recorded data block for the Time Slave of the Time Base.

EthTSynGlobalTimeSlave)}!=NULL)

*Comment* Block of the table

measurementData

*Direction* IN

*Variation* --

**8.2.4.7 TimeBaseProviderNotification\_Fr**

**Tags:**atp.Status=draft

*Operation* SetMasterTimingData

measurementData

*Direction* IN

*Comment* Block of the table

*Name* TimeBaseProviderNotification\_Fr\_{TB\_Name} (draft)

E\_OK E\_NOT\_OK

**[SWS\_StbM\_00462]**{DRAFT} ⌈

Base.

*Parameters*

*Possible Errors*

*Comment*

*Variation*

*Possible Errors*

*Parameters*

*IsService* true

⌋(RS\_TS\_00034)

*Variation* ({ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynPortConfig/EthTSynPortRole/

*Type* StbM\_EthTimeSlaveMeasurementType

Notifies about the availability of a new Flexray specific data block recorded for the Time

({ecuc(StbM/StbMGeneral/StbMTimeValidationSupport)} == True) &&({ecuc(StbM/Stb MSynchronizedTimeBase/StbMTimeRecording/StbMEnableTimeValidation)} == True) &&({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) &&({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(FrTSyn/FrTSynGlobal TimeDomain/FrTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)})

TB\_Name ={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

0 E\_OK Operation successful

*Comment* Provides the recorded data block for the Time Master of the Time Base.

*Variation* ({ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeMaster)}!=NULL)

*Type* StbM\_FrTimeMasterMeasurementType

1 E\_NOT\_OK Operation failed

138 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Variation* --

measurementData

*Direction* IN

*Variation* --

E\_NOT\_OK

**8.2.4.8 TimeBaseProviderNotification\_Can**

**Tags:**atp.Status=draft

*Name* TimeBaseProviderNotification\_Can\_{TB\_Name} (draft)

*Comment* Block of the table

*Comment* Provides the recorded data block for the Time Slave of the Time Base.

*Variation* ({ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeSlave)}!=NULL)

*Type* StbM\_FrTimeSlaveMeasurementType

Notifies about the availability of a new CAN specific data block recorded for the Time

({ecuc(StbM/StbMGeneral/StbMTimeValidationSupport)} == True) &&({ecuc(StbM/Stb MSynchronizedTimeBase/StbMTimeRecording/StbMEnableTimeValidation)} == True) &&({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) &&({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(CanTSyn/CanTSynGlobal TimeDomain/CanTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)})

E\_NOT\_OK

*Operation* SetSlaveTimingData

*Possible Errors* E\_OK

*Parameters*

*Possible Errors* E\_OK

**[SWS\_StbM\_00463]**{DRAFT} ⌈

Base.

*Operation* SetMasterTimingData

Master)}!=NULL)

⌋(RS\_TS\_00034)

*Comment*

*Variation*

*Possible Errors*

*IsService* true

139 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

TB\_Name ={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

0 E\_OK Operation successful

*Comment* Provides the recorded data block for the Time Master of the Time Base.

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTime

1 E\_NOT\_OK Operation failed

*Parameters*

*Possible Errors*

*Parameters*

*Possible Errors*

<span id="page-139-0"></span>⌋(RS\_TS\_00034)

measurementData

*Direction* IN

*Variation* --

Slave)}!=NULL)

measurementData

*Direction* IN

*Variation* --

E\_OK E\_NOT\_OK

**8.2.5 Implementation Data Types**

**8.2.5.1 StbM\_PortIdType**

*Name* StbM\_PortIdType

clockIdentity

**[SWS\_StbM\_00483]**⌈

*Kind* Structure

*Elements*

*Comment* Block of the table

E\_OK E\_NOT\_OK

*Operation* SetSlaveTimingData

*Comment* Block of the table

*Type* StbM\_CanTimeMasterMeasurementType

*Comment* Provides the recorded data block for the Time Slave of the Time Base.

*Type* StbM\_CanTimeSlaveMeasurementType

This chapter specifies the data types which will be used for the service port

The implementation header defines additionally those data types, which are listed in

interfaces for accessing the Synchronized Time-Base Manager service.

chapter [8.1.2,](#page-85-0) if not included by the application types header.

*Type* uint64

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTime

140 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

-

Bit 0 (LSB): 0x00: No Timeout on receiving Synchronisation Messages 0x01: Timeout on

receiving Synchronisation Messages

*Comment* ClockIdentity of the clock

*Comment* Number of Ethernet port

*Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

*Description* Variables of this type are used to represent the kind of synchronized time-base.

⌋(SRS\_BSW\_00305, RS\_TS\_00005, RS\_TS\_00032, RS\_TS\_00035)

*Kind Name Mask Description*

bit TIMEOUT 0x01

*Type* uint16

*Description* Structure which contains port identity data

**8.2.5.2 StbM\_SynchronizedTimeBaseType**

*Name* StbM\_SynchronizedTimeBaseType

*Range* 0..2^16-1 --

portNumber

*Available via* Rte\_StbM\_Type.h

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00142]**⌈

*Kind* Type

*Derived from* uint16

*Variation* --

**[SWS\_StbM\_00239]**⌈

*Kind* Bitfield

*from* uint8

*Derived* 

*Elements*

*Available via* Rte\_StbM\_Type.h

**8.2.5.3 StbM\_TimeBaseStatusType**

*Name* StbM\_TimeBaseStatusType

141 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

Bit 2 0x00: Local Time Base is synchronous to Global Time Master 0x04: Local Time Base updates are based on a Time Gateway below the Global

Bit 3 0x00: Local Time Base is based on Local Time Base reference clock only (never synchronized with Global Time Base) 0x08: Local Time Base was at least synchronized with Global Time Base one time

Bit 4 0x00: No leap into the future within the received time for Time Base 0x10: Leap into the future within

Bit 5 0x00: No leap into the past within the received time for Time Base 0x20: Leap into the past within the received time for Time Base exceeds a

the received time for Time Base exceeds a

Time Master

configured threshold

configured threshold

synchronized to the Global Time Master. The type is a bitfield of individual status bits, although not every combination is possible, i.e. any of the bits TIMEOUT, TIMELEAP\_ FUTURE, TIMELEAP\_PAST and SYNC\_TO\_GATEWAY can only be set if the

Variables of this type are used to express if and how a Local Time Base is

bit SYNC\_TO\_

bit GLOBAL\_

bit TIMELEAP\_

bit TIMELEAP\_

*Description*

*Variation* --

⌋(RS\_TS\_00009)

**[SWS\_StbM\_00482]**⌈

*Kind* Structure

*Elements*

*via* Rte\_StbM\_Type.h

**8.2.5.4 StbM\_TimeStampShortType**

*Name* StbM\_TimeStampShortType

nanoseconds

seconds

*Type* uint32

*Type* uint32

*Comment* Nanoseconds part of the time

*Available* 

GATEWAY 0x04

TIME\_BASE 0x08

FUTURE 0x10

PAST 0x20

GLOBAL\_TIME\_BASE bit is set.

Bit 1, 6, and 7 are always 0 (reserved for future usage)

142 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

including relative time and absolute calendar time. The absolute time starts from

*Description* Variables of this type are used for expressing time stamps with a limited range

*Comment* 32 bit LSB of the 48 bits Seconds part of the time

0 to 999999999ns [0x3B9A C9FF] invalid value in nanoseconds: [0x3B9A CA00] to

1970-01-01. 0 to 4.294.967.295 s ~ 136 years

*Available* 

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00241]**⌈

*Kind* Structure

*Elements*

*Description*

*Variation* --

⌋(RS\_TS\_00036)

*via* Rte\_StbM\_Type.h

*Available* 

*via* Rte\_StbM\_Type.h

**8.2.5.5 StbM\_TimeStampType**

*Name* StbM\_TimeStampType

timeBaseStatus

nanoseconds

seconds

secondsHi

*Type* uint32

*Type* uint32

*Type* uint16

and 31 reserved, default: 0

[0x3FFF FFFF] Bit 30 and 31 reserved, default: 0

*Variation* ({ecuc(StbM/StbMGeneral/StbMTimeValidationSupport)} == True)

*Type* StbM\_TimeBaseStatusType

*Comment* Nanoseconds part of the time

*Comment* Status of the Time Base

143 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Comment* 32 bit LSB of the 48 bits Seconds part of the time

*Comment* 16 bit MSB of the 48 bits Seconds part of the time

absolute calendar time. The absolute time starts from 1970-01-01. 0 to

Variables of this type are used for expressing time stamps including relative time and

[0x3B9A C9FF] invalid value in nanoseconds: [0x3B9A CA00] to [0x3FFF FFFF] Bit 30

281474976710655s == 3257812230d [0xFFFF FFFF FFFF] 0 to 999999999ns

**Note:** Start of absolute time (1970-01-01) is according to [\[18\],](#page-21-2) Annex C/C1 (refer to

*Type* StbM\_TimeBaseStatusType

*Comment* Nanoseconds part of the time

*Comment* 48 bit Seconds part of the time

*Description* Variables of this type are used for expressing time stamps including relative time and absolute calendar time. The absolute time starts from 1970-01-01.

**Note**: Start of absolute time (1970-01-01) is according to [\[18\],](#page-21-2) Annex C/C1 (refer to

*Comment* Status of the Time Base

parameter "approximate epoch" for PTP)

**8.2.5.6 StbM\_TimeStampExtendedType**

*Name* StbM\_TimeStampExtendedType

timeBaseStatus

nanoseconds

seconds

*via* Rte\_StbM\_Type.h

**8.2.5.7 StbM\_TimeDiffType**

*Name* StbM\_TimeDiffType

**[SWS\_StbM\_00300]**⌈

*Kind* Type

*from* sint32

*Derived* 

<span id="page-143-0"></span>parameter "approximate epoch" for PTP)

*Type* uint32

*Type* uint64

**[SWS\_StbM\_00242]**⌈

*Kind* Structure

*Elements*

*Variation* --

⌋(RS\_TS\_00036)

*Available* 

144 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Range* -2147483647..2147483647 -- nanoseconds (-2147483647 .. 2147483647)

*Description* Variables of this type are used to express time differences / offsets as signed values

in in nanoseconds

*Variation* --

⌋(RS\_TS\_00010)

**[SWS\_StbM\_00301]**⌈

*Kind* Type

*Derived from* sint16

*Variation* --

⌋(RS\_TS\_00017)

**[SWS\_StbM\_00243]**⌈

*Elements*

*via* Rte\_StbM\_Type.h

**8.2.5.8 StbM\_RateDeviationType**

*Available via* Rte\_StbM\_Type.h

**8.2.5.9 StbM\_UserDataType**

*Kind* Structure

*Name* StbM\_UserDataType

userDataLength

userByte0

userByte1

userByte2

*Type* uint8

*Type* uint8

*Type* uint8

*Comment* User Byte 0

*Comment* User Byte 1

*Name* StbM\_RateDeviationType

*Range* -32000..32000 -- parts per million (-32000..32000)

*Description* Variables of this type are used to express a rate deviation in ppm.

*Available* 

145 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Comment* User Data Length in bytes, value range: 0..3

*Type* uint8

*Description* Current user data of the Time Base

*Variation* --

**[SWS\_StbM\_00288]**⌈

*Kind* Type

*Derived from* uint16

*Variation* --

**[SWS\_StbM\_00287]**⌈

*Kind* Bitfield

*from* uint32

*Derived* 

*Elements*

*Available via* Rte\_StbM\_Type.h

⌋(RS\_TS\_00014, RS\_TS\_00015)

**8.2.5.10 StbM\_CustomerIdType**

*Name* StbM\_CustomerIdType

*Available via* Rte\_StbM\_Type.h

⌋(RS\_TS\_00035, RS\_TS\_00016, RS\_TS\_00017)

**8.2.5.11 StbM\_TimeBaseNotificationType**

bit EV\_TIMEOUT\_

bit EV\_TIMEOUT\_

*Name* StbM\_TimeBaseNotificationType

*Comment* User Byte 2

*Range* 0..65535 -- (0x00..0xFFFF)

*Description* unique identifier of a notification customer

146 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Kind Name Mask Description*

bit EV\_GLOBAL\_TIME 0x01

AUTOSAR CP R19-11

Bit 0 (LSB): 0: synchronization to global time master not changed 1: GLOBAL\_ TIME\_BASE in StbM\_TimeBaseStatus

has changed from 0 to 1 0: otherwise

has changed from 1 to 0 0: otherwise

Type has changed from 0 to 1

OCCURRED 0x02 Bit 1: 1: TIMEOUT bit in timeBaseStatus

REMOVED 0x04 Bit 2 1: TIMEOUT bit in timeBaseStatus

bit EV\_TIMELEAP\_ 0x08 Bit 3 1: TIMELEAP\_FUTURE bit in time

FUTURE BaseStatus has changed from 0 to 1 0:

bit EV\_TIMELEAP\_

FUTURE\_REMOVED 0x10

REMOVED 0x40

SUBDOMAIN 0x80

GLOBAL\_MASTER 0x100

bit EV\_RESYNC 0x0200

bit EV\_RATECORRECTION 0x0400

bit EV\_TIMELEAP\_PAST 0x20

bit EV\_TIMELEAP\_PAST\_

bit EV\_SYNC\_TO\_

bit EV\_SYNC\_TO\_

*Description*

*Available* 

*Elements*

*Variation* --

*via* Rte\_StbM\_Type.h

**[SWS\_StbM\_00331]**⌈

*Kind* Structure

⌋(RS\_TS\_00035, RS\_TS\_00016)

**8.2.5.12 StbM\_SyncRecordTableHeadType**

*Name* StbM\_SyncRecordTableHeadType

SynchronizedTimeDomain

*Type* uint8

otherwise

otherwise

otherwise

otherwise

0: otherwise

otherwise

occured

The StbM\_TimeBaseNotificationType type defines a number of global time related events. The type definition is used for storing the events in the status variable

subset of events for which an interrupt request shall be raised.

NotificationEvents and for setting the mask variable NotificationMask which defines a

correction calculated

147 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Comment* Time Domain 0..15

AUTOSAR CP R19-11

Bit 4 1: TIMELEAP\_FUTURE bit in time BaseStatus has changed from 1 to 0 0:

Bit 5 1: TIMELEAP\_PAST bit in time BaseStatus has changed from 0 to 1 0:

Bit 6 1: TIMELEAP\_PAST bit in time BaseStatus has changed from 1 to 0 0:

Bit 7 1: SYNC\_TO\_GATEWAY bit in timeBaseStatus has changed from 0 to 1

Bit 8 1: SYNC\_TO\_GATEWAY bit of Time Domain changes from 1 to 0 0:

Bit 9: 1: A synchronization of the local time to the valid Global Time value has occured 0: No resynchronization event

Bit 10 1: a valid rate correction has been calculated (not beyond limits) 0: No rate

HWfrequency

HWprescaler

**8.2.5.13 StbM\_SyncRecordTableBlockType**

*Name* StbM\_SyncRecordTableBlockType

*Type* uint32

GlbNanoSeconds

*Type* uint32

TimeBaseStatus

VirtualLocalTimeLow

*Type* uint32

RateDeviation

GlbSeconds

*Variation* --

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00332]**⌈

*Kind* Structure

*Elements*

*Available via* Rte\_StbM\_Type.h

*Description* Synchronized Time Base Record Table Header

Global Time Base

the Global Time Base

with the Global Time Base

*Type* StbM\_TimeBaseStatusType

*Type* uint32

*Type* uint32

*Comment* HW Frequency in Hz

*Comment* Prescaler value

148 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Comment* Least significant 32 bit of the Virtual Local Time directly after synchronization with the Global Time Base

*Comment* Seconds of the Local Time Base directly after synchronization with the

*Comment* Nanoseconds of the Local Time Base directly after synchronization with

*Comment* Time Base Status of the Local Time Base directly after synchronization

*Comment* Calculated Rate Deviation directly after rate deviation measurement

*Comment* Seconds of the Local Time Base directly before synchronization with the

*Comment* Nanoseconds of the Local Time Base directly before synchronization

*Type* StbM\_RateDeviationType

Global Time Base

with the Global Time Base

*Comment* Current propagation delay in nanoseconds

LocSeconds

*Type* uint32

LocNanoSeconds

*Type* uint32

*Type* uint32

*Description* Synchronized Time Base Record Table Block

**8.2.5.14 StbM\_OffsetRecordTableHeadType**

*Name* StbM\_OffsetRecordTableHeadType

*Description* Offset Time Base Record Table Header

OffsetTimeDomain

*Type* uint8

PathDelay

*via* Rte\_StbM\_Type.h

*Variation* --

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00333]**⌈

*Kind* Structure

*Variation* --

⌋(RS\_TS\_00034)

*Available via* Rte\_StbM\_Type.h

*Available* 

*Elements*

149 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Comment* Time Domain 16..31

**8.2.5.15 StbM\_OffsetRecordTableBlockType**

*Comment* Seconds of the Offset Time Base

*Comment* Nanoseconds of the Offset Time Base

with the Global Time Base

*Comment* Time Base Status of the Local Time Base directly after synchronization

*Type* StbM\_TimeBaseStatusType

*Name* StbM\_OffsetRecordTableBlockType

*Type* uint32

GlbNanoSeconds

*Type* uint32

TimeBaseStatus

*Description* Offset Time Base Record Table Block

**8.2.5.16 StbM\_MasterConfigType**

STBM\_SYSTEM\_WIDE\_MASTER\_

STBM\_SYSTEM\_WIDE\_MASTER\_

Base is available or not.

*Name* StbM\_MasterConfigType

GlbSeconds

**[SWS\_StbM\_00334]**⌈

*Kind* Structure

*Elements*

*Variation* --

⌋(RS\_TS\_00034)

**[SWS\_StbM\_91001]**⌈

*Kind* Type

*from* uint8

*Variation* --

*Derived* 

*Range*

*via* Rte\_StbM\_Type.h

*Available* 

150 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* This type indicates if an ECU is configured for a system wide master for a given Time

DISABLED 0x00 not configured as System Wide

ENABLED 0x01 configured as System Wide

Master

Master

*Available* 

*Elements*

⌋(RS\_TS\_00029)

**[SWS\_StbM\_00504]**⌈

*Kind* Structure

*via* Rte\_StbM\_Type.h

**8.2.5.17 StbM\_EthTimeMasterMeasurementType**

*Name* StbM\_EthTimeMasterMeasurementType

*Type* uint16

syncEgressTimestamp

preciseOriginTimestamp

**8.2.5.18 StbM\_FrTimeMasterMeasurementType**

*Name* StbM\_FrTimeMasterMeasurementType

*Available via* Rte\_StbM\_Type.h

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00505]**⌈

*Kind* Structure

*Elements* sequenceCounter

*Type* StbM\_PortIdType

*Comment* sequenceId of sent Ethernet frame

*Comment* sourcePortId of sending Ethernet port

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_TimeStampShortType

*Comment* Egress timestamp of Sync frame

*Comment* Egress timestamp of Sync frame in Global Time

*Description* Structure with detailed data for Time Validation of the Time Master on Ethernet

*Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

sequenceId

sourcePortId

151 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Type* uint16

referenceTimestamp

preciseOriginTimestamp

*Available* 

*Elements*

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00511]**⌈

*Kind* Structure

*Available via* Rte\_StbM\_Type.h

*via* Rte\_StbM\_Type.h

*Comment* sequence counter of sent Sync frame

value of the Time Base

*Comment* (future) time value of the Time Base in Global Time

*Description* Structure with detailed data for Time Validation of the Time Master on Flexray

*Variation* ({ecuc(FrTSyn/FrTSynGeneral/FrTSynTimeValidationSupport)} == True)

*Comment* Sequence counter of sent CAN frame

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_TimeStampShortType

*Comment* Egress timestamp of Sync frame

*Comment* Retrieved reference Virtual Local Time used to calculate (future) time

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_TimeStampShortType

**8.2.5.19 StbM\_CanTimeMasterMeasurementType**

*Name* StbM\_CanTimeMasterMeasurementType

sequenceCounter

*Type* uint16

syncEgressTimestamp

preciseOriginTimestamp

152 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Comment* preciseOriginTimestamp as sent in the Follow up frame

*Description* Structure with detailed data for Time Validation of the Time Master on CAN

*Variation* ({ecuc(CanTSyn/CanTSynGeneral/CanTSynTimeValidationSupport)} == True)

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00506]**⌈

*Kind* Structure

*Elements*

**8.2.5.20 StbM\_EthTimeSlaveMeasurementType**

*Type* StbM\_PortIdType

syncIngressTimestamp

preciseOriginTimestamp

correctionField

pDelay

*Type* sint64

*Type* uint32

referenceLocalTimestamp

referenceGlobalTimestamp

*Comment* Sequence Id of received Sync frame

*Comment* sourcePortId from received Sync frame

*Comment* Ingress timestamp of Sync frame converted to Virtual Local Time

*Comment* preciseOriginTimestamp taken from the received Follow\_Up frame

*Comment* correctionField taken from the received Follow\_Up frame

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_TimeStampShortType

*Comment* Currently valid pDelay value

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_TimeStampShortType

*Name* StbM\_EthTimeSlaveMeasurementType

*Type* uint16

sequenceId

sourcePortId

153 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Comment* SyncLocal Time Tuple (Virtual Local Time part)

*Comment* SyncLocal Time Tuple (Global Time part)

*Description* Structure with detailed data for Time Validation of the Time Slave on Ethernet

*Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

*Comment* Sequence counter of received Sync frame

*Comment* Retrieved reference Virtual Local Time used to calculate (future) time

*Comment* Value of currentCycle used to update the Time Slave's local instance of

*Comment* Value of CurrentMacroticks used to update the Time Slave's local

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_TimeStampShortType

the Time Base

instance of the Time Base

*Comment* FCNT of received Sync frame

value of the Time Base

*Comment* Timestamp contained in received Sync frame

*Available via* Rte\_StbM\_Type.h

**8.2.5.21 StbM\_FrTimeSlaveMeasurementType**

*Name* StbM\_FrTimeSlaveMeasurementType

sequenceCounter

*Type* uint16

syncIngressTimestamp

preciseOriginTimestampSec

currentCycle

*Type* uint8

CurrentMacroticks

*Type* uint16

*Type* uint8

macrotickDuration

*Type* uint16

FCNT

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00507]**⌈

*Kind* Structure

*Elements*

154 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Comment* Duration of one Macrotick in ns

*Comment* Flexray cycle length in nanoseconds

*Comment* SyncLocal Time Tuple (Virtual Local Time part)

*Comment* SyncLocal Time Tuple (Global Time part)

*Description* Structure with detailed data for Time Validation of the Time Slave on Flexray

*Variation* ({ecuc(FrTSyn/FrTSynGeneral/FrTSynTimeValidationSupport)} == True)

*Comment* sequence counter of received Sync frame

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_TimeStampShortType

*Type* StbM\_VirtualLocalTimeType

*Comment* Ingress timestamp of Sync frame

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_TimeStampShortType

cycleLength

*Available* 

*Elements*

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00510]**⌈

*Kind* Structure

*via* Rte\_StbM\_Type.h

*Type* uint32

referenceLocalTimestamp

referenceGlobalTimestampSec

**8.2.5.22 StbM\_CanTimeSlaveMeasurementType**

*Name* StbM\_CanTimeSlaveMeasurementType

sequenceCounter

*Type* uint16

syncIngressTimestamp

preciseOriginTimestamp

referenceLocalTimestamp

155 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Comment* preciseOriginTimestamp taken from the received Follow\_Up frame

*Comment* SyncLocal Time Tuple (Virtual Local Time part)

*Comment* SyncLocal Time Tuple (Global Time part)

*Variation* ({ecuc(CanTSyn/CanTSynGeneral/CanTSynTimeValidationSupport)} == True)

referenceGlobalTimestamp

**8.2.5.23 StbM\_PdelayInitiatorMeasurementType**

*Name* StbM\_PdelayInitiatorMeasurementType

sequenceId

requestPortId

responsePortId

*Type* uint16

*Type* StbM\_PortIdType

*Type* StbM\_PortIdType

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_TimeStampShortType

requestOriginTimestamp

responseReceiptTimestamp

requestReceiptTimestamp

*Available via* Rte\_StbM\_Type.h

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00508]**⌈

*Kind* Structure

*Elements*

*Type* StbM\_TimeStampShortType

*Description* Structure with detailed timing data for the Time Slave on CAN

*Comment* Sequence Id of sent Pdelay\_Req frame

*Comment* sourcePortId of sent Pdelay\_Req frame

*Comment* sourcePortId of received Pdelay\_Resp frame

156 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Comment* Egress timestamp of Pdelay\_Req in Virtual Local Time

*Comment* Ingress timestamp of Pdelay\_Resp in Virtual Local Time

*Comment* Ingress timestamp of Pdelay\_Req in Global Time taken from the

*Comment* Egress timestamp of Pdelay\_Resp in Global Time taken from the

*Comment* Value of the Virtual Local Time of the reference Global Time Tuple

*Comment* Value of the local instance of the Global Time of the reference Global

received Pdelay\_Resp

received Pdelay\_Resp\_Follow\_Up

*Type* StbM\_TimeStampShortType

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_TimeStampShortType

*Comment* Currently valid Pdelay value

*Description* Structure with detailed timing data for the pDelay Initiator

**8.2.5.24 StbM\_PdelayResponderMeasurementType**

*Name* StbM\_PdelayResponderMeasurementType

*Type* StbM\_PortIdType

*Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

Time Tuple

responseOriginTimestamp

referenceLocalTimestamp

referenceGlobalTimestamp

pdelay

*via* Rte\_StbM\_Type.h

*Available* 

*Elements*

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00509]**⌈

*Kind* Structure

sequenceId

requestPortId

responsePortId

*Type* uint16

*Type* uint32

157 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Comment* sequenceId of received Pdelay\_Req frame

*Comment* sourcePortId of received Pdelay\_Req frame

*Type* StbM\_PortIdType

requestReceiptTimestamp

responseOriginTimestamp

referenceLocalTimestamp

referenceGlobalTimestamp

*Comment*

*Comment*

*via* Rte\_StbM\_Type.h

*Available* 

⌋(RS\_TS\_00034)

*Comment* sourcePortId of sent Pdelay\_Resp frame

*Comment* Ingress timestamp of Pdelay\_Req converted to Virtual Local Time

*Comment* Egress timestamp of Pdelay\_Resp converted to Virtual Local Time

Value of the Virtual Local Time of the reference Global Time Tuple used to convert requestReceiptTimestamp and responseOriginTimestamp into

Value of the local instance of the Global Time of the reference Global Time Tuple used to convert requestReceiptTimestamp and response

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_VirtualLocalTimeType

Global Time

*Type* StbM\_TimeStampShortType

*Description* Structure with detailed timing data for the pDelay Responder

OriginTimestamp into Global Time

*Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

158 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-158-0"></span>**9 Sequence diagrams**

Synchronized Time-Base Manager.

**9.1 StbM Initialization**

«module» EcuM

**Figure 16: StbM Initialization**

<span id="page-158-1"></span>to ease understanding of the specification.

The sequence diagrams in this chapter show the basic operations of the

StbM\_Init()

StbM\_Init()

Please note that the sequence diagrams are an extension for illustrational purposes

«module» StbM

159 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-159-0"></span>**9.2 Immediate Time Synchronisation**

160 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

[ScheduleStatus == SCHEDULETABLE\_WAITING or SCHEDULETABLE\_RUNNING or SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS]

SyncScheduleTable(ScheduleTableType, GlobalTimeTickType)

SyncScheduleTable()

GetScheduleTableStatus(StatusType, ScheduleTableType, ScheduleTableStatusRefType\*)

<span id="page-160-0"></span>**Figure 17: Immediate time synchronization sequence (StbM API)**

**9.3 Explicit synchronization of OS ScheduleTable**

«module» StbM

BSW Task (OS task or cyclic call)

alt

[else]

StbM\_MainFunction()

**Figure 18: Explicit synchronization of OS Schedule Table**

StbM\_MainFunction()

161 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

AUTOSAR CP R19-11

«module» Os

<span id="page-161-0"></span>**10 Configuration specification**

<span id="page-161-1"></span>the module Synchronized Time-Base Manager.

*SWS Item* **ECUC\_StbM\_00065 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

*Module Name StbM*

*Post-Build Variant Support* true

StbMTriggeredCustomer 0..\*

**10.2Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-35-0) and Chapter [8.](#page-84-0)

selectable configuration sets), but not post-build loadable configuration.

**10.1 How to read this chapter**

comprehension.

<span id="page-161-2"></span>*SWS\_BSWGeneral.*

<span id="page-161-3"></span>configuration time.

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

162 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

StbMDevErrorDetect: EcucBooleanParamDef defaultValue = false

StbMVersionInfoApi: EcucBooleanParamDef defaultValue = false

> StbMMainFunctionPeriod: EcucFloatParamDef

StbMGetCurrentTimeExtendedAvailable: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> StbMTimeRecordingSupport: EcucBooleanParamDef

StbMGptTimerRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

StbMTimerStartThreshold: EcucFloatParamDef

StbMEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> StbMTimeValidationSupport: EcucBooleanParamDef

min = 0.0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF

+parameter

+parameter

+reference

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

StbM: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMTriggeredCustomer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

+container

+container

<span id="page-162-0"></span>**10.2.2 StbMGeneral**

*Configuration Parameters* 

*SWS Item* **ECUC\_StbM\_00002 :** 

*SWS Item* **ECUC\_StbM\_00012 :**  *Name* StbMDevErrorDetect

<span id="page-162-1"></span>base Manager

*Container Name* StbMGeneral

*Parent Container* StbMGeneral

*Parent Container* StbM

StbMGeneral: EcucParamConfContainerDef

163 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* Switches the development error detection and notification on or off.

*Description* This container holds the general parameters of the Synchronized Time-

AUTOSAR CP R19-11

GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

+destination

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

 true: detection and notification is enabled. false: detection and notification is disabled.

GetCurrentTime with a 64 bit argument is provided.

*Pre-compile time* X All Variants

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

*Post-Build Variant* 

*Class* 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_StbM\_00032 :** 

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Name* StbMGetCurrentTimeExtendedAvailable

*Link time* -- *Post-build time* --

*Description* This allows to define whether an additional variant of the API

*Link time* -- *Post-build time* --

<span id="page-163-1"></span>*Link time* -- *Post-build time* --

*Description* Schedule period of the main function StbM\_MainFunction. Unit: [s].

<span id="page-163-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

164 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* Enables/Disables the usage of the recording functionality for Synchronized

and Offset timebases for Global Time precision measurement purpose.

Notification Customers for which the corresponding Customer Timer is

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Parent Container* StbMGeneral

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* StbMGeneral

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00070 :**  *Name* StbMTimeValidationSupport

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_StbM\_00013 :**  *Name* StbMVersionInfoApi *Parent Container* StbMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_StbM\_00069 :** 

*SWS Item* **ECUC\_StbM\_00063 :**  *Name* StbMTimerStartThreshold

*Type* EcucFloatParamDef

<span id="page-164-0"></span>*Link time* -- *Post-build time* --

*Description* This interval defines, when a GPT Timer shall be started for Time

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-164-1"></span>*Link time* -- *Post-build time* --

*Description* Enables/Disables the usage of the time recording functionality for

*Link time* -- *Post-build time* --

Synchronized timebases for Time Validation purpose.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

deactivated.

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-164-2"></span>*Link time* -- *Post-build time* --

running [unit: seconds].

165 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* Activate/Deactivate the version information API (StbM\_GetVersionInfo).

True: version information API activated False: version information API

*Name* StbMEcucPartitionRef

**Tags:**

*Type* Reference to [ EcucPartition ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

Customer is configured.

*Type* Symbolic name reference to [ GptChannelConfiguration ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

one micro second.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to EcucPartition, where StbM module is assigned to.

*Link time* -- *Post-build time* --

<span id="page-165-2"></span>*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* This represents an optional sub-container in case any Time Notification

*Pre-compile time* X All Variants

The designated GPT timer has to be configured to have a tick duration of

*Parent Container* StbMGeneral

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-165-0"></span>**10.2.3 StbMSynchronizedTimeBase**

*Parent Container* StbM

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_StbM\_00003 :** 

*Container Name* StbMSynchronizedTimeBase

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_StbM\_00039 :**  *Name* StbMGptTimerRef *Parent Container* StbMGeneral

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

166 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* Synchronized time.base collects the information about a specific time-base

*Pre-compile time* X All Variants

<span id="page-165-1"></span>provider within the system.

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_StbM\_00066 :** 

*Type* EcucBooleanParamDef

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* 1

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00036 :** 

*Parent Container* StbMSynchronizedTimeBase

*SWS Item* **ECUC\_StbM\_00037 :**  *Name* StbMClearTimeleapCount *Parent Container* StbMSynchronizedTimeBase

*Type* EcucIntegerParamDef

*Post-Build Variant* 

*Class* 

*Parent Container* StbMSynchronizedTimeBase

*Name* StbMAllowSystemWideGlobalTimeMaster

*Description* For postbuild variant of the StbM this parameter has to be set to true for a

StbMIsSystemWideGlobalTimeMaster.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

Time Base is cleared.

*Value Configuration Class Pre-compile time* X All Variants

*Name* StbMIsSystemWideGlobalTimeMaster

has to be enabled/disabled separately via parameter

*Pre-compile time* X All Variants

*Description* This attribute describes the required number of updates to the Time Base

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-166-0"></span>*Link time* -- *Post-build time* --

where the time difference to the previous value has to remain below StbMTimeLeapPastThreshold/StbMTimeLeapFutureThreshold until the TIMELEAP\_PAST/TIMELEAP\_FUTURE bit within timeBaseStatus of the

Global Time Master that may act as a system-wide source of time. Otherwise no corresponding service ports/interfaces is provided.

The Global Time Master functionality behind the service ports/interfaces

167 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

on different buses it is connected to.

*Description* This parameter shall be set to true for a Global Time Master that acts as a

system-wide source of time information with respect to Global Time. It is possible that several Global Time Masters exist that have set this parameter set to true because the Global Time Masters exist once per Global Time Domain and one ECU may own several Global Time Domains

*Type* EcucBooleanParamDef

<span id="page-167-0"></span>status event.

scope: local

*SWS Item* **ECUC\_StbM\_00046 :** 

*Type* EcucFunctionNameDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Name* StbMStatusNotificationCallback *Parent Container* StbMSynchronizedTimeBase

*Type* EcucEnumerationParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Range* CALLBACK --

*Link time* -- *Post-build time* --

CALLBACK\_AND\_SR\_INTERFACE -- NO\_NOTIFICATION -- SR\_INTERFACE --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* The parameter defines what type of interface shall be used to notify a customer of a

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Name of the customer specific status notification callback function, which

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-167-1"></span>shall be called, if a non-masked status event occurs.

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

168 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

CALLBACK\_AND\_SR\_INTERFACE.

if StbMNotificationInterface is set to either CALLBACK or

dependency: StbMStatusNotificationCallback shall be available, if and only

<span id="page-168-1"></span>defines the events for which the event notification callback function shall

*Description* The parameter defines the initial value for NotificationMask mask, which

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This allows for specifying that the Time Base shall be stored in the NvRam.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

STORAGE\_AT\_SHUTDOWN --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Identification of a Synchronized TimeBase via a unique identifier.

128 .. 65535: Reserved

*Value Configuration Class Pre-compile time* X All Variants

*Range* NO\_STORAGE --

*SWS Item* **ECUC\_StbM\_00045 :**  *Name* StbMStatusNotificationMask *Parent Container* StbMSynchronizedTimeBase

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Multiplicity* 0..1

*Default value* 0

*Multiplicity Configuration* 

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00031 :** 

*Name* StbMStoreTimebaseNonVolatile *Parent Container* StbMSynchronizedTimeBase

*Type* EcucEnumerationParamDef

<span id="page-168-0"></span>scope: local

*SWS Item* **ECUC\_StbM\_00021 :** 

*Parent Container* StbMSynchronizedTimeBase

*Name* StbMSynchronizedTimeBaseIdentifier

Range:

*Post-Build Variant* 

*Class* 

be called.

169 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

 0 .. 15: Synchronized Time Bases 16 .. 31: Offset Time Bases 32 .. 127: Pure Local Time Bases

synchronization gets lost in the scope of the time domain. Unit: seconds

received Global Time Base value and the current Local Time Base value

current Local Time Base value and a newly received Global Time Base

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00028 :**  *Name* StbMSyncLossTimeout *Parent Container* StbMSynchronizedTimeBase

*Type* EcucFloatParamDef

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-169-2"></span>*Link time* -- *Post-build time* --

*Description* This attribute describes the timeout for the situation that the time

*Link time* -- *Post-build time* --

<span id="page-169-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

[unit: seconds].

*Value Configuration Class Pre-compile time* X All Variants

value [unit: seconds].

*Pre-compile time* X All Variants

*Description* This represents the maximum allowed positive difference between a newly

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-169-1"></span>*Link time* -- *Post-build time* --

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

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*SWS Item* **ECUC\_StbM\_00042 :** 

*Name* StbMTimeLeapPastThreshold *Parent Container* StbMSynchronizedTimeBase

*SWS Item* **ECUC\_StbM\_00041 :** 

*Type* EcucFloatParamDef

*Name* StbMTimeLeapFutureThreshold *Parent Container* StbMSynchronizedTimeBase

170 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* This represents the maximum allowed negative difference between the

*Pre-compile time* X All Variants

*Description* This is the reference to the Synchronized Time-Base this Offset Time-Base is based on. This reference makes the containing StbMSynchronizedTimeBase an Offset Time-Base.

*Pre-compile time* X All Variants

StbMLocalTimeClock 0..1 References the hardware reference clock of this Synchronized

a Time-base related event.

correction of a Time Base.

precision measurement of a Time Base.

This container holds the configuration of a notification

customer, which is notified is informed about the occurance of

Time Base.

StbMTimeCorrection 0..1 Collects the information relevant for the rate- and offset

StbMTimeRecording 0..1 Collects the information relevant for configuration of the

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-170-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ StbMSynchronizedTimeBase ]

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Type* EcucFloatParamDef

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

<span id="page-170-1"></span>*SWS Item* **ECUC\_StbM\_00030 :**  *Name* StbMOffsetTimeBase

*Parent Container* StbMSynchronizedTimeBase

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

171 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

+literal

StbMSynchronizedTimeBaseIdentifier: EcucIntegerParamDef

StbMTimeLeapFutureThreshold: EcucFloatParamDef

StbMStoreTimebaseNonVolatile: EcucEnumerationParamDef

+parameter +literal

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

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+reference

+parameter

+destination

+parameter

+parameter

+parameter

+parameter

+subContainer

+subContainer

min = 0 max = 4294967295 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

172 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

upperMultiplicity = 1 StbMTimeRecording:

+subContainer

+subContainer

upperMultiplicity = 1 SR\_INTERFACE:

upperMultiplicity = 1 StbMNotificationCustomer:

AUTOSAR CP R19-11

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

<span id="page-172-0"></span>**10.2.4 StbMTimeCorrection**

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

*Parent Container* StbMSynchronizedTimeBase

Time Base.

*Description* Collects the information relevant for the rate- and offset correction of a

<span id="page-172-1"></span>*Link time* -- *Post-build time* --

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

173 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Link time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* This attribute describes the maximum allowed absolute value of the rate

deviation value to be set by StbM\_SetRateCorrection() [unit: ppm].

<span id="page-173-2"></span>*Post-build time* --

*Description* Defines the interval during which the adaptive rate correction cancels out the rate- and time deviation [unit: seconds].

*Pre-compile time* X All Variants

*Description* Threshold for the correction method. Deviations below this value will be

time- and rate in form of a jump [unit: seconds].

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-173-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* StbMRateCorrectionMeasurementDuration

corrected by a linear reduction over a defined timespan. Values equal- and greater than this value will be corrected by immediately setting the correct

*Link time* -- *Post-build time* --

<span id="page-173-1"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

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

*Default value* 1

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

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

*Name* StbMOffsetCorrectionAdaptionInterval

174 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* Definition of the time span [s] which is used to calculate the rate deviation.

*Pre-compile time* X All Variants

*Description* Number of simultaneous rate measurements to determine the current rate

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-174-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* StbMRateCorrectionsPerMeasurementDuration

*Value Configuration Class Pre-compile time* X All Variants

deviation.

*Multiplicity Configuration* 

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

*Class* 

175 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

176 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

min = 0 max = 32000 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

<span id="page-176-0"></span>**10.2.5 StbMLocalTimeClock**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* false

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

<span id="page-176-3"></span>*Link time* -- *Post-build time* --

*Description* Represents the prescaler to calculate the resulting frequency of the HW

reference clock used by the StbM.

<span id="page-176-1"></span>*Link time* -- *Post-build time* --

*Parent Container* StbMSynchronizedTimeBase

*Description* References the hardware reference clock of this Synchronized Time Base.

*Pre-compile time* X All Variants

*Description* Represents the frequency [Hz] of the HW reference clock used by the

<span id="page-176-2"></span>*Link time* -- *Post-build time* --

177 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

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

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMLocalTimeClock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-177-0"></span>**10.2.6 StbMTimeRecording**

*SWS Item* **ECUC\_StbM\_00049 :**  *Container Name* StbMTimeRecording

+subContainer

*Class* 

178 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

AUTOSAR CP R19-11

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

*Parent Container* StbMSynchronizedTimeBase

*SWS Item* **ECUC\_StbM\_00071 :**  *Name* StbMEnableTimeValidation *Parent Container* StbMTimeRecording

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_StbM\_00061 :** 

*Parent Container* StbMTimeRecording

*Type* EcucFunctionNameDef

Base.

*Name* StbMOffsetTimeRecordBlockCallback

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant* 

*Class* 

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00059 :** 

*Parent Container* StbMTimeRecording

*Type* EcucIntegerParamDef

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* --

*Range* 0 .. 65535

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Description* Collects the information relevant for configuration of the precision measurement of a Time Base.

> <span id="page-178-1"></span>*Link time* -- *Post-build time* --

> *Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* Enables/disables time recording for Time Validation for a specific Time

*Description* Name of the customer specific callback function, which shall be called, if a

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-178-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* StbMOffsetTimeRecordTableBlockCount

measurement data for a Offset Time Base are available.

<span id="page-178-2"></span>dependency: Only valid if StbMTimeValidationSupport is TRUE.

179 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Description* Represents the number of Blocks used for queing time measurement events for the Offset Time Base Record Table.

*Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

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

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00060 :** 

*Parent Container* StbMTimeRecording

*Type* EcucFunctionNameDef

*Name* StbMSyncTimeRecordBlockCallback

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-179-1"></span>*Link time* -- *Post-build time* --

*Description* Name of the customer specific callback function, which shall be called, if a

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-179-0"></span>*Link time* -- *Post-build time* --

*Description* Represents the number of Blocks used for queing time measurement

events for the Synchronized Time Base Record Table.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Name* StbMSyncTimeRecordTableBlockCount

measurement data for a Synchronized Time Base are available.

180 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

StbMSyncTimeRecordTableBlockCount: EcucIntegerParamDef

StbMOffsetTimeRecordTableBlockCount: EcucIntegerParamDef

StbMSyncTimeRecordBlockCallback: EcucFunctionNameDef

StbMOffsetTimeRecordBlockCallback: EcucFunctionNameDef

> StbMEnableTimeValidation: EcucBooleanParamDef

min = 0 max = 65535

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 65535

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-180-1"></span>notified is informed about the occurance of a Time-base related event.

StbMSynchronizedTimeBase: EcucParamConfContainerDef

StbMTimeRecording: EcucParamConfContainerDef

<span id="page-180-0"></span>**10.2.7 StbMNotificationCustomer**

*Post-Build Variant* 

*Multiplicity* false

*SWS Item* **ECUC\_StbM\_00050 :**  *Container Name* StbMNotificationCustomer *Parent Container* StbMSynchronizedTimeBase

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

181 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

*Multiplicity Configuration Pre-compile time* X All Variants

*Description* This container holds the configuration of a notification customer, which is

*Class Link time* --

*Description* Identification of a event notification customer.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_StbM\_00062 :**  *Name* StbMNotificationCustomerId *Parent Container* StbMNotificationCustomer

*Configuration Parameters* 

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

*Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Name of the customer specific notification callback function, which shall be

called, if the time previously set by the customer is reached.

<span id="page-181-0"></span>*Link time* -- *Post-build time* --

182 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

StbMNotificationCustomerId: EcucIntegerParamDef

symbolicNameValue = true

StbMTimeNotificationCallback: EcucFunctionNameDef

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535

<span id="page-182-1"></span>The triggered customer is directly triggered by the Synchronized Timebase Manager by getting synchronized with the current (global) definition

+parameter

+parameter

of time and passage of time.

<span id="page-182-2"></span>*Link time* -- *Post-build time* --

*Description* The triggering period of the triggered customer, called by the

*Link time* --

StbM\_MainFunction.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

StbMSynchronizedTimeBase: EcucParamConfContainerDef

StbMNotificationCustomer: EcucParamConfContainerDef

<span id="page-182-0"></span>**10.2.8 StbMTriggeredCustomer**

*Parent Container* StbM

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

183 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

The period is documented in microseconds.

<span id="page-183-1"></span>*Post-build time* --

*Link time* -- *Post-build time* --

*Description* Mandatory reference to the required synchronized time-base.

*Link time* -- *Post-build time* --

> StbMOSScheduleTableRef: EcucReferenceDef

+destination +reference

StbMSynchronizedTimeBaseRef: EcucReferenceDef

StbMTriggeredCustomerPeriod: EcucIntegerParamDef

min = 0 max = 4294967295

+parameter

+reference

*Description* Mandatory reference to synchronized OS ScheduleTable, which will be explicitly synchronized by the StbM.

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

StbMTriggeredCustomer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-183-0"></span>**10.3Constraints**

shall be mandatory.

**[SWS\_StbM\_CONSTR\_00001]**

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00010 :** 

*Parent Container* StbMTriggeredCustomer

<span id="page-183-2"></span>*SWS Item* **ECUC\_StbM\_00007 :**  *Name* StbMOSScheduleTableRef *Parent Container* StbMTriggeredCustomer

*Type* Reference to [ OsScheduleTable ]

*Name* StbMSynchronizedTimeBaseRef

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ StbMSynchronizedTimeBase ]

*Value Configuration Class Pre-compile time* X All Variants

184 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

If variant is VARIANT-POST-BUILD, StbMAllowSystemWideGlobalTimeMaster

AUTOSAR CP R19-11

OsScheduleTable: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

If variant is VARIANT-POST-BUILD, StbMIsSystemWideGlobalTimeMaster can

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

only be set to TRUE, if StbMAllowSystemWideGlobalTimeMaster is set to

**[SWS\_StbM\_CONSTR\_00002]**

**10.4Published Information**

<span id="page-184-0"></span>TRUE.

185 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -

<span id="page-185-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00453)

**[SWS\_StbM\_00140]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00304, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00334, SRS\_BSW\_00336, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00344, SRS\_BSW\_00347, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00371, SRS\_BSW\_00375, SRS\_BSW\_00378, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00412, SRS\_BSW\_00413, SRS\_BSW\_00415, SRS\_BSW\_00416,SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00439, SRS\_BSW\_00440,

186 of 186 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager - AUTOSAR confidential -