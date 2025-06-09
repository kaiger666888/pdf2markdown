Support for CAN HW timestamping

 API for cloning of timebases added Rate correction of the sync reception

Several minor clarifications and

added to pDelay data

Update for Time Validation feature -

support for time gateways - ring buffer

Set/GetBusProtocolParam added to access bus specific protocol parameters

MeasurementNotification and DET Error from StbM\_BusGetCurrentTime() and StbM\_BusSetGlobalTime() APIs

Attribute "Variation" of the R-Port

Timesync definitions moved to

 Multicore Distribution support (draft) Clarification regarding behavior when Time Stamp or User Data is invalid Clarification on StbM 'Time Notifications'

Changed Document Status from Final to

**Document Title** Specification of Synchronized

**Document Change History**

added

delay added

corrections

New interface

corrected

Feature

published

RS\_TimeSync

Time Validation (draft)

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11 AUTOSAR

2020-11-30 R21-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

**Document Identification No** 421

Time-Base Manager

1 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Additional minor corrections /

details please refer to the ChangeDocumentation

apply rate correction

Time Leap behavior

Rate Correction added

added

added

StbM\_Init

userDataPtr

by pointer

uint32

Additional minor corrections /

details please refer to the ChangeDocumentation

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

StbM\_BusSetGlobalTime allow NULL as

'const' added to input arguments passed

Debugging support marked as obsolete

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

 Concept "Global Time Synchronization" incorporated to replace (and by that improve) original functionality and to

support new functionality, e.g.:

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

support of CAN and Ethernet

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

3 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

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

4 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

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

5 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-7-0"></span>**1 Introduction and Functional Overview**

Synchronized Time-Base Manager (StbM) module.

<span id="page-7-1"></span>bases on other nodes of a distributed system.

**Synchronization of RunnableEntities**

same point in time).

software components.

and progression of it.

required.

<span id="page-7-2"></span>**1.2 Functional Overview**

modules.

**1.1 Use Cases**

This document specifies the functionality, API and the configuration of the

The purpose of the Synchronized Time-Base Manager is to provide Synchronized Time Bases to its customers, i.e., time bases, which are synchronized with time

An arbitrary number of RunnableEntities must be executed synchronously. Synchronous means that they shall start with a well-defined and guaranteed relative offset (e.g. relative offset "0", means the execution shall occur at the

Such a requirement can be specified by the AUTOSAR Timing Extensions [\[10\]](#page-12-2) and must be fulfilled independently of the actual deployment of the

Typcial examples of this use case are the sensor data read out or

The application (and other BSW modules) shall provide a central module that is responsible for the provision of information about absolute or relative time

Sensor data fusion: Data from various sensor systems like radar or

 Event data recording: In some cases, e.g. crash, it is desirable to store data about the events and the internal state of different ECUs. For a temporal correlation of these events and states a common time base is

Access to synchronized calendar time for diagnostic events storage.

stereo multi-purpose cameras can be temporally correlated.

Two main use cases are supported by the Synchronized Time-Base Manager:

synchronous actuator triggering by different RunnableEntities.

**Provision of absolute or relative time value**

Typical examples of this use case are:

8 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

[Figure 1](#page-8-0) illustrates how the Synchronized Time-Base Manager interacts with other

<<Notificaiton Customer>> **SW-C**

The Synchronized Time-Base Manager itself does not provide means like network time protocols or time agreement protocols to synchronize its (local) Time Bases to Time Bases on other nodes. It interacts with the <Bus>TSyn modules of the BSW to achieve such synchronization. Those modules take as shown in [Figure 1](#page-8-0) the role of

With the information retrieved from the provider modules, the Synchronized Time-Base Manager is able to synchronize its Time Bases to Time Bases on other nodes.

BSW modules and SW-C, which take the role of a customer, consume the time information provided and managed by the Synchronized Time-Base Manager. Three

**Synchronized Time-base Manager**

<<Active Customer>> **S W-C**

> <<Time Base Provider>> **<bus>TSyn**

a Time Base Provider and support above mentioned time protocols.

For a detailed description of those three types refer to chapter [2.2.1.](#page-10-3)

Time-Base Manager abstracts from the "real" Time Base provider.

<span id="page-8-0"></span>**Figure 1: Synchronized Time-Base Manager as broker**

types of customers may be distingushed:

a) Triggered customer b) Active customer c) Notification customer

9 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Thus, the Synchronized Time-Base Manager acts as Time Base broker by offering the customers access to Synchronized Time Bases. Doing so, the Synchronized

Providing access to Synchronized Time Bases between the updates of the Time Base Providers is usually realized by using a Hardware Reference Clock; often in combination with a Software Counter which keeps track of the Hardware Reference Clock's overflows. Together Software Counter and Hardware Reference clock form

AUTOSAR CP R21-11

<<Triggered Customer>> **OS**

**Rate Deviation**

**Offset**

**Conversion Clock Rate**

**Rate**

the Virtual Local Time (despite the name the Virtual Local Time is an actually

This time is subsequently used to drive the time of the Time Bases, taking account

their Rate Deviations and Offsets to the underlying Virtual Local Time.

<<Customer>> **OS / SW-C**

**Correction**

**Local Instance of Synchronized Time Base**

**Virtual Local Time**

**Software Counter Hardware Reference Clock (GPT)**

**Figure 2: Abstract Working Principle of the Synchronized Time-Base Manager**

software components as well as to other BSW modules:

specified in chapter [8.1.3.](#page-92-0)

AUTOSAR interfaces are specified in chapter [8.2.](#page-130-0)

realized implementation).

**BusSetGlobalTime Time Progression-/**

10 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

The API for accessing the Synchronized Time Bases is provided to application

For the interaction with application software components, standardized

For the interaction with other BSW modules, respective interfaces are

<span id="page-10-0"></span>**2 Acronyms, Abbreviations, and Definitions**

<Bus>TSyn A bus specific Time Synchronization Provider module

CanTSyn Time Synchronization Provider module for CAN

EthTSyn Time Synchronization Provider module for Ethernet

FrTSyn Time Synchronization Provider module for FlexRay FUP message Follow-Up message for a Synchronized Time Base

the nanosecond part of the time)

OFS message Time Synchronization message for an Offset Time Base

SYNC message Time Synchronization message for a Synchronized Time Base

OFNS message Time Synchronization message for an Offset Time Base (containing

**2.1 Acronyms and Abbreviations**

(G)TD (Global) Time Domain (G)TM (Global)Time Master

AVB Audio Video Bridging

DET Default Error Tracer ECU Electronic Control Unit

FRC Free running counter

GM(C) Grand Master (Clock)

PTP Precision Time Protocol

Timesync Time Synchronization

TSD Time Sub-domain

TG Time Gateway

TS Time Slave

<span id="page-10-3"></span>**2.2.1 Time Base Customer**

**2.2 Definitions**

**a) Active Customer**

either

GTS Global Time Synchronization

StbM Synchronized Time-Base Manager

<span id="page-10-2"></span>TSP Time Synchronization Provider

ETH Ethernet

FR FlexRay

**Description**

BMCA Best Master Clock Algorithm CAN Controller Area Network

<span id="page-10-1"></span>glossary.

**Abbreviation / Acronym:**

Acronyms, abbreviations, and definitions, which have a StbM local scope and therefore are not contained in the AUTOSAR glossary or in [\[1\],](#page-12-3) appear in this local

11 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

This kind of customer autonomously calls the Synchronized Time-Base Manager

 to read time information from the Synchronized Time-Base Manager or to update the Time Base maintained by the Synchronized Time-Base

This kind of customer is triggered by the Synchronized Time-Base Manager. Thus, the Synchronized Time-Base Manager itself is aware of the required functionality of the customer and uses the defined interface of the customer to

This kind of customer is notified by the Synchronized Time-Base Manager, if the

Time Base status has changed (e.g. a timeout has occurred for a Time

Time Base value has reached a given value, which has been previously

This functionality is currently limited to synchronization of OS ScheduleTables.

Manager according to application information.

**b) Triggered Customer**

**c) Notification Customer**

Base)

following Time Base related events occur:

set by the customer.

access it.

12 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-12-0"></span>**3 Related documentation**

[2] Layered Software Architecture

[3] Specification of ECU Configuration

<span id="page-12-5"></span>[4] Specification of Operating System AUTOSAR\_SWS\_OS.pdf

[5] Specification of FlexRay Interface

[6] Specification of CAN Interface

AUTOSAR\_EXP\_VFB.pdf

[8] Software Component Template

<span id="page-12-2"></span>[10] Specification of TimingExtensions

AUTOSAR\_SWS\_RTE.pdf

[7] Virtual Functional Bus

[15] Specification of RTE

<span id="page-12-6"></span>[17] System Template

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_FlexRayInterface.pdf

AUTOSAR\_SWS\_CANInterface.pdf

[9] Basic Software Module Description Template

AUTOSAR\_TPS\_TimingExtensions.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_TPS\_SystemTemplate

[13] General Requirements on Basic Software Modules

<span id="page-12-4"></span>[14] General Specification of Basic Software Modules

<span id="page-12-7"></span>[16] Complex Driver design and integration guideline

AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline.pdf

<span id="page-12-3"></span>[1] Requirements on Time Synchronization AUTOSAR\_RS\_TimeSync.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-12-1"></span>**3.1 Input documents** 

13 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-13-2"></span>[19] Guide to BSW Distribution

<span id="page-13-1"></span>**3.3 Related specification**

<span id="page-13-0"></span>**3.2 Related standards and norms**

AUTOSAR\_EXP\_BSWDistributionGuide.pdf

<span id="page-13-3"></span>[18] IEEE Standard 802.1AS™- 30 of March 2011

<http://standards.ieee.org/getieee802/download/802.1AS-2011.pdf>

BSW General), which is also valid for the Synchronized Time-Base Manager.

required specification for the Synchronized Time-Base Manager.

AUTOSAR provides a General Specification on Basic Software modules [\[14\]](#page-12-4) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

14 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

The current module proposal has a number of limitations for the application of the

The Synchronized Time-Base Manager shall perform the functionality of synchronizing OS ScheduleTables with a respective Synchronized Time Base. However, the StbM considers only the case when the targeted OS ScheduleTable is **explicitly** synchronized. The **implicit** synchronization does not affect the StbM, because the synchronization mechanism bypasses the module (for more information about the difference between explicit and implicit synchronization, please refer to [\[4\]\)](#page-12-5). Thus, when talking in the following about synchronization of OS

The StbMSynchronizedTimeBaseIdentifier range (128 .. 65535) is currently reserved and might still be used by legacy applications (implementing Triggered Customers). The ID range will however be reassigned to new features in the next

The Synchronized Time-Base Manager does not deal with mode switches during

 Postbuild configuration of the StbM is limited to enabling or disabling the functionality of a system wide Global Time Master for a Time Base (refer to

 Errors, which occurred during Global Time establishment and which are not caused by the module itself (e.g. loss of FlexRay global time is a FlexRay

Example: Calling the explicit OS ScheduleTable synchronization may cause an exception, because the delta between the submitted parameter "counterValue" and the OS internal counter is higher than the tolerance range

issue and is not an issue of the Synchronized Time-Base Manager).

Errors, which occurred during interaction with *customers*.

<span id="page-14-2"></span>Synchronized Time-Base Manager within an AUTOSAR system.

<span id="page-14-0"></span>**4 Constraints and assumptions**

<span id="page-14-3"></span>ScheduleTables, always the explicit one is meant.

<span id="page-14-4"></span>release. Legacy applications will then no longer be supported.

**4.1.2 Synchronized Time Base Identifier**

<span id="page-14-1"></span>**4.1 Limitations**

**4.1.1 OS ScheduleTable**

**4.1.3 Mode switches**

**4.1.4 Configuration**

<span id="page-14-6"></span>**4.1.5 Out of scope**

**[ECUC\\_StbM\\_00036 :](#page-179-0)** ).

<span id="page-14-5"></span>runtime.

15 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

of affected expiry points. Dealing with this exception is an OS issue, not an

The concept is targeted at supporting time-critical and safety-related automotive applications such as airbag systems and braking systems. This doesn't mean that the concept has all that is required by such systems though, but crucial timing-

<span id="page-15-1"></span>related features that cannot be deferred to implementation are considered.

issue of the Synchronized Time-Base Manager.

<span id="page-15-0"></span>**4.2 Applicability to car domains**

**4.3 Conflicts**

None.

16 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-16-0"></span>**5 Dependencies to other modules**

<span id="page-16-2"></span>For details refer to the chapter 5.1.6 "Code file structure" in SWS BSW General [\[14\]](#page-12-4)

For details, refer to the section 5.1.7 " Header file structure" of the SWS BSW

In addition to the files defined in section 5.1.7 "Header file structure" of the SWS BSW General, the StbM needs to include the file Os.h, CanIf.h, EthIf.h and Gpt.h.

If a triggered customer is configured (refer to **[ECUC\\_StbM\\_00004 :](#page-195-1)**  StbMTriggeredCustomer), StbM.c shall include Os.h to have access to the

If time stamping via Ethernet shall be supported (refer to EthIfGlobalTimeSupport, which is referenced via StbMLocalTimeHardware **[ECUC\\_StbM\\_00053 : ,](#page-189-1)** if set to EthTSynGlobalTimeDomain), StbM.c shall

If CAN hardware timestamping is supported (refer to configuration parameter

shall include CanIf.h to have access to the interface of the CanIf module.

CanIfGlobalTimeSupport in CanIf, which is referenced via **[ECUC\\_StbM\\_00053](#page-189-1)  [:](#page-189-1)** StbMLocalTimeHardware**,** if set to CanTSynGlobalTimeDomain), StbM.c

If time stamping via GPT shall be supported (which is referenced via StbMLocalTimeHardware (**[ECUC\\_StbM\\_00053 :](#page-189-1)** ), if set to GptChannelConfiguration), StbM.c shall include Gpt.h to have access to the

include EthIf.h to have access to the interface of the EthIf module.

<span id="page-16-1"></span>**5.1 Code file structure**

**5.2 Header file structure**

schedule table interface of the OS.

General [\[14\].](#page-12-4)

**[SWS\_StbM\_00065]**⌈

⌋ (SRS\_BSW\_00384)

**[SWS\_StbM\_00246]**⌈

⌋(SRS\_BSW\_00384)

[**SWS\_StbM\_00426]**⌈

interface of the GPT module. ⌋ (RS\_TS\_00017, RS\_TS\_00002)

**[SWS\_StbM\_00538]** {DRAFT} ⌈

⌋(SRS\_BSW\_00384, RS\_TS\_20070)

17 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

SWS\_StbM\_00178, SWS\_StbM\_00180, SWS\_StbM\_00342, SWS\_StbM\_00413, SWS\_StbM\_00426, SWS\_StbM\_00433,

SWS\_StbM\_00142, SWS\_StbM\_00173, SWS\_StbM\_00195, SWS\_StbM\_00200, SWS\_StbM\_00240, SWS\_StbM\_00244, SWS\_StbM\_00247, SWS\_StbM\_00248, SWS\_StbM\_00261, SWS\_StbM\_00262, SWS\_StbM\_00263, SWS\_StbM\_00267, SWS\_StbM\_00434, SWS\_StbM\_00435, SWS\_StbM\_00436, SWS\_StbM\_91005

SWS\_StbM\_00173, SWS\_StbM\_00195, SWS\_StbM\_00434, SWS\_StbM\_00435, SWS\_StbM\_00436, SWS\_StbM\_00437, SWS\_StbM\_91005, SWS\_StbM\_91006

SWS\_StbM\_00179, SWS\_StbM\_00233, SWS\_StbM\_00393, SWS\_StbM\_00438, SWS\_StbM\_00439, SWS\_StbM\_00528,

SWS\_StbM\_00178, SWS\_StbM\_00180, SWS\_StbM\_00413, SWS\_StbM\_00433, SWS\_StbM\_00437, SWS\_StbM\_00512, SWS\_StbM\_00515, SWS\_StbM\_00539,

SWS\_StbM\_00179, SWS\_StbM\_00181, SWS\_StbM\_00182, SWS\_StbM\_00183, SWS\_StbM\_00184, SWS\_StbM\_00185, SWS\_StbM\_00187, SWS\_StbM\_00239, SWS\_StbM\_00305, SWS\_StbM\_00393, SWS\_StbM\_00399, SWS\_StbM\_00425, SWS\_StbM\_00438, SWS\_StbM\_00439, SWS\_StbM\_00528, SWS\_StbM\_00529,

SWS\_StbM\_00213, SWS\_StbM\_00240, SWS\_StbM\_00244, SWS\_StbM\_00300, SWS\_StbM\_00342, SWS\_StbM\_00385

SWS\_StbM\_00240, SWS\_StbM\_00344, SWS\_StbM\_00346, SWS\_StbM\_00347, SWS\_StbM\_00350, SWS\_StbM\_00351,

SWS\_StbM\_00512

SWS\_StbM\_00170

SWS\_StbM\_00171

SWS\_StbM\_00529

SWS\_StbM\_91006

SWS\_StbM\_91003

<span id="page-17-0"></span>**6 Requirements traceability**

RS\_TS\_00002 The Implementation of Time

role.

RS\_TS\_00003 The TS shall initialize the

RS\_TS\_00004 The Implementation of Time

RS\_TS\_00005 The Implementation of Time

RS\_TS\_00006 The Implementation of Time

modules

RS\_TS\_00007 The Implementation of Time

RS\_TS\_00008 The Implementation of Time

RS\_TS\_00009 The Implementation of Time

RS\_TS\_00010 The Implementation of Time

RS\_TS\_00011 The Implementation of Time

Synchronization shall maintain its own Time Base independently of the acting

Local Time Base with a configurable startup value

Synchronization shall initialize the Global Time Base with a configurable startup value.

Synchronization shall allow customers to have access to the Synchronized Time Base

Synchronization shall provide time information to TSP

synchronize the Time Base of a Time Slave, on reception of

Synchronization shall

a Time Master value

Synchronization shall continuously maintain its Time Bases based on a Time

Base reference clock

Synchronization shall maintain the synchronization

status of a Time Base

Synchronization shall allow customer on master side to

Synchronization shall allow customers on master side to

set the Global Time

**Requirement Description Satisfied by**

18 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

SWS\_StbM\_00191, SWS\_StbM\_00193,

SWS\_StbM\_00177, SWS\_StbM\_00190, SWS\_StbM\_00191, SWS\_StbM\_00192, SWS\_StbM\_00193, SWS\_StbM\_00223, SWS\_StbM\_00240, SWS\_StbM\_00244,

SWS\_StbM\_00173, SWS\_StbM\_00192, SWS\_StbM\_00195, SWS\_StbM\_00200, SWS\_StbM\_00243, SWS\_StbM\_00247, SWS\_StbM\_00248, SWS\_StbM\_00434, SWS\_StbM\_00435, SWS\_StbM\_00436,

SWS\_StbM\_00190, SWS\_StbM\_00218, SWS\_StbM\_00240, SWS\_StbM\_00243, SWS\_StbM\_00244, SWS\_StbM\_00381, SWS\_StbM\_00398, SWS\_StbM\_00427

SWS\_StbM\_00277, SWS\_StbM\_00279, SWS\_StbM\_00280, SWS\_StbM\_00284, SWS\_StbM\_00285, SWS\_StbM\_00286, SWS\_StbM\_00287, SWS\_StbM\_00288, SWS\_StbM\_00290, SWS\_StbM\_00299, SWS\_StbM\_00345, SWS\_StbM\_00526

SWS\_StbM\_00247, SWS\_StbM\_00270, SWS\_StbM\_00271, SWS\_StbM\_00272, SWS\_StbM\_00273, SWS\_StbM\_00274, SWS\_StbM\_00275, SWS\_StbM\_00276, SWS\_StbM\_00288, SWS\_StbM\_00301, SWS\_StbM\_00335, SWS\_StbM\_00336, SWS\_StbM\_00337, SWS\_StbM\_00409, SWS\_StbM\_00421, SWS\_StbM\_00426, SWS\_StbM\_00432, SWS\_StbM\_91004

SWS\_StbM\_00352, SWS\_StbM\_00353, SWS\_StbM\_00355, SWS\_StbM\_00356, SWS\_StbM\_00359, SWS\_StbM\_00360, SWS\_StbM\_00361, SWS\_StbM\_00362, SWS\_StbM\_00364, SWS\_StbM\_00366, SWS\_StbM\_00367, SWS\_StbM\_00368, SWS\_StbM\_00370, SWS\_StbM\_00371, SWS\_StbM\_00372, SWS\_StbM\_00373, SWS\_StbM\_00374, SWS\_StbM\_00375, SWS\_StbM\_00376, SWS\_StbM\_00377, SWS\_StbM\_00378, SWS\_StbM\_00390, SWS\_StbM\_00395, SWS\_StbM\_00396, SWS\_StbM\_00397, SWS\_StbM\_00400, SWS\_StbM\_00411, SWS\_StbM\_00412, SWS\_StbM\_00422, SWS\_StbM\_00424, SWS\_StbM\_00431, SWS\_StbM\_00440, SWS\_StbM\_00441, SWS\_StbM\_00442,

SWS\_StbM\_00414

SWS\_StbM\_00228

SWS\_StbM\_00304

SWS\_StbM\_91005

trigger time transmission by

Synchronization shall allow customers and TSP modules to read the offset value of an

Synchronization shall allow the customers and TSP modules to set the offset value of an Offset Master

Synchronization shall allow customers to read User Data propagated via the TSP

Synchronization shall allow customers to set User Data propagated via the TSP

Synchronization shall notify customers about status

Synchronization shall notify customers about elapsed pre-

Synchronization shall support

defined time span.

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

rate correction

19 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

SWS\_StbM\_00443, SWS\_StbM\_00527

SWS\_StbM\_00031, SWS\_StbM\_00183, SWS\_StbM\_00187, SWS\_StbM\_00199

SWS\_StbM\_00195, SWS\_StbM\_00213, SWS\_StbM\_00223, SWS\_StbM\_00228, SWS\_StbM\_00244, SWS\_StbM\_00408, SWS\_StbM\_00490, SWS\_StbM\_00491, SWS\_StbM\_00492, SWS\_StbM\_91001, SWS\_StbM\_91002, SWS\_StbM\_91005

SWS\_StbM\_00195, SWS\_StbM\_00233, SWS\_StbM\_00248, SWS\_StbM\_00484, SWS\_StbM\_00485, SWS\_StbM\_00486

SWS\_StbM\_00195, SWS\_StbM\_00228, SWS\_StbM\_00233, SWS\_StbM\_00248, SWS\_StbM\_00484, SWS\_StbM\_00485, SWS\_StbM\_00486, SWS\_StbM\_00490, SWS\_StbM\_00491, SWS\_StbM\_00492,

SWS\_StbM\_00020, SWS\_StbM\_00022, SWS\_StbM\_00077, SWS\_StbM\_00084, SWS\_StbM\_00092, SWS\_StbM\_00093, SWS\_StbM\_00107, SWS\_StbM\_00142, SWS\_StbM\_00302, SWS\_StbM\_00303

SWS\_StbM\_00233, SWS\_StbM\_00247, SWS\_StbM\_00306, SWS\_StbM\_00307, SWS\_StbM\_00308, SWS\_StbM\_00309, SWS\_StbM\_00310, SWS\_StbM\_00311, SWS\_StbM\_00312, SWS\_StbM\_00313, SWS\_StbM\_00314, SWS\_StbM\_00315, SWS\_StbM\_00316, SWS\_StbM\_00317, SWS\_StbM\_00318, SWS\_StbM\_00319, SWS\_StbM\_00320, SWS\_StbM\_00322, SWS\_StbM\_00323, SWS\_StbM\_00325, SWS\_StbM\_00326, SWS\_StbM\_00328, SWS\_StbM\_00329, SWS\_StbM\_00331, SWS\_StbM\_00332, SWS\_StbM\_00333,

SWS\_StbM\_91005

SWS\_StbM\_00437

SWS\_StbM\_00356

SWS\_StbM\_00262

SWS\_StbM\_00172

RS\_TS\_00019 The Implementation of Time

RS\_TS\_00021 The Implementation of Time

RS\_TS\_00024 The Implementation of Time

RS\_TS\_00025 The Implementation of Time

RS\_TS\_00029 The configuration of the Time Synchronization

RS\_TS\_00030 The configuration of the Time Synchronization

a Time Slave

a Time Gateway

RS\_TS\_00031 The configuration of the Time Synchronization

RS\_TS\_00032 The Implementation of Time

RS\_TS\_00033 The Implementation of Time

of 1 ns

RS\_TS\_00034 The Implementation of Time

application

Synchronization shall support damping offset correction

Synchronization shall provide interfaces to query the synchronization status

Synchronization shall support storage of the Time Base value at shutdown if configured as Time Master

Synchronization shall provide fault detection mechanisms

implementation shall allow the implementation to behave as a (vehicle wide) Time Master

implementation shall allow the implementation to behave as

implementation shall allow the implementation to behave as

Synchronization shall trigger

Synchronization shall use a time format with a resolution

Synchronization shall provide measurement data to the

registered customers

20 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

SWS\_StbM\_00334, SWS\_StbM\_00339, SWS\_StbM\_00382, SWS\_StbM\_00383, SWS\_StbM\_00384, SWS\_StbM\_00387, SWS\_StbM\_00388, SWS\_StbM\_00428, SWS\_StbM\_00458, SWS\_StbM\_00459, SWS\_StbM\_00460, SWS\_StbM\_00461, SWS\_StbM\_00462, SWS\_StbM\_00463, SWS\_StbM\_00465, SWS\_StbM\_00466, SWS\_StbM\_00467, SWS\_StbM\_00468, SWS\_StbM\_00469, SWS\_StbM\_00470, SWS\_StbM\_00471, SWS\_StbM\_00472, SWS\_StbM\_00473, SWS\_StbM\_00474, SWS\_StbM\_00475, SWS\_StbM\_00476, SWS\_StbM\_00477, SWS\_StbM\_00478, SWS\_StbM\_00479, SWS\_StbM\_00480, SWS\_StbM\_00481, SWS\_StbM\_00482, SWS\_StbM\_00483, SWS\_StbM\_00484, SWS\_StbM\_00485, SWS\_StbM\_00486, SWS\_StbM\_00487, SWS\_StbM\_00490, SWS\_StbM\_00491, SWS\_StbM\_00492, SWS\_StbM\_00493, SWS\_StbM\_00496, SWS\_StbM\_00497, SWS\_StbM\_00500, SWS\_StbM\_00501, SWS\_StbM\_00503, SWS\_StbM\_00504, SWS\_StbM\_00505, SWS\_StbM\_00506, SWS\_StbM\_00507, SWS\_StbM\_00508, SWS\_StbM\_00509, SWS\_StbM\_00510, SWS\_StbM\_00511, SWS\_StbM\_00522, SWS\_StbM\_00523, SWS\_StbM\_00524, SWS\_StbM\_00525

SWS\_StbM\_00142, SWS\_StbM\_00240, SWS\_StbM\_00244, SWS\_StbM\_00247, SWS\_StbM\_00248, SWS\_StbM\_00275, SWS\_StbM\_00276, SWS\_StbM\_00286, SWS\_StbM\_00287, SWS\_StbM\_00288,

SWS\_StbM\_00241, SWS\_StbM\_00242

SWS\_StbM\_00020, SWS\_StbM\_00022, SWS\_StbM\_00093, SWS\_StbM\_00277, SWS\_StbM\_00278, SWS\_StbM\_00279, SWS\_StbM\_00282, SWS\_StbM\_00285, SWS\_StbM\_00303, SWS\_StbM\_00526

SWS\_StbM\_00530, SWS\_StbM\_00531, SWS\_StbM\_00532, SWS\_StbM\_00533, SWS\_StbM\_00534, SWS\_StbM\_00535, SWS\_StbM\_00536, SWS\_StbM\_91011

SWS\_StbM\_00290

SWS\_StbM\_00140

SWS\_StbM\_00140

21 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

RS\_TS\_00035 The Implementation of Time

applications

RS\_TS\_00036 The Implementation of Time

interface

RS\_TS\_00037 The configuration of the Time Synchronization

of customers

user request

transmission

RS\_TS\_00038 The Implementation of Time

RS\_TS\_20031 The Timesync over CAN

RS\_TS\_20032 The Timesync over CAN

Synchronization shall provide a system service interface to

Synchronization shall provide a bus independent customer

implementation shall allow the interaction with different types

Synchronization shall copy Time Base information upon

module shall trigger Time Base Synchronization

module shall provide the Time Base after reception of a valid Timesync/TS messages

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

RS\_TS\_20033 The Timesync over CAN

RS\_TS\_20034 The Timesync over CAN

RS\_TS\_20035 The Timesync over CAN

RS\_TS\_20036 The Timesync over CAN

value

RS\_TS\_20037 The Timesync over CAN

RS\_TS\_20038 The Timesync over CAN

module shall support means

to protect the Time synchronization protocol

errors in the Time Synchronization protocol

module shall detect and handle timeout and integrity

module shall support a protocol for precise time measurement and synchronization over CAN

module shall use the time

synchronization protocol to transmit and receive an offset

module shall support user specific data within the time

module configuration shall allow the Implementation of Time Synchronization for CAN to support different roles

module shall trigger Time Base Synchronization

module shall provide a Time Base after reception of a valid

module shall support means

protocol information

to protect the Time Synchronization protocol

errors in the Time Synchronization protocol

module shall detect and handle timeout and integrity

module shall support a protocol for precise time measurement and

synchronization over FlexRay

RS\_TS\_20044 The Timesync over FlexRay SWS\_StbM\_00140

measurement and

measurement and synchronization protocol

for a Time Base

RS\_TS\_20039 The Timesync over FlexRay

RS\_TS\_20040 The Timesync over FlexRay

RS\_TS\_20041 The Timesync over FlexRay

RS\_TS\_20042 The Timesync over FlexRay

RS\_TS\_20043 The Timesync over FlexRay

transmission

22 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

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

module shall use the time

synchronization protocol to transmit and receive an offset

module shall support user specific data within the time

synchronization over FlexRay shall allow the FlexRay Time Synchronization module to support different roles for a

module shall trigger Time Base Synchronization

module shall support IEEE

module shall detect and

synchronization protocol /

Synchronization over Ethernet module shall allow the module to work as a Time

Synchronization over Ethernet module shall allow the module to work as a Time

Time Synchronization shall evaluate and propagate Time Gateway relevant information

module shall provide the precision of Synchronized

module shall access all communication ports belonging to Time Synchronization

module shall provide a Time

802.1AS as well as AUTOSAR extensions

handle errors in

communication

RS\_TS\_20052 The configuration of the Time

Master

Slave

RS\_TS\_20054 The Implementation of the

RS\_TS\_20058 The Timesync over Ethernet

Time Bases

RS\_TS\_20059 The Timesync over Ethernet

RS\_TS\_20060 The Timesync over Ethernet

RS\_TS\_20053 The configuration of the Time

measurement and

measurement and synchronization protocol

value RS\_TS\_20045 The Timesync over FlexRay

RS\_TS\_20046 The configuration for Time

Time Base

transmission

RS\_TS\_20047 The Timesync over Ethernet

RS\_TS\_20048 The Timesync over Ethernet

RS\_TS\_20051 The Timesync over Ethernet

23 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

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

SWS\_StbM\_00240, SWS\_StbM\_00247, SWS\_StbM\_00516, SWS\_StbM\_00517, SWS\_StbM\_91007, SWS\_StbM\_91008, SWS\_StbM\_91009, SWS\_StbM\_91010

SWS\_StbM\_00538, SWS\_StbM\_00539

Base after reception of a valid

module shall support means

module shall support user specific data within the time

module shall use the Time Synchronization protocol for Synchronized Time Bases to transmit and receive Offset

module shall support a static (pre)configuration of IEEE

module shall support classic

module shall provide read / write access to bus protocol

protocol information

to protect the Time Synchronization protocol

measurement and synchronization protocol

RS\_TS\_20061 The Timesync over Ethernet

RS\_TS\_20062 The Timesync over Ethernet

RS\_TS\_20063 The Timesync over Ethernet

Time Bases

802.1AS Pdelay

CAN and CAN FD

specific parameters

module shall support hardware and software

Abstraction Layer (MCAL) may not have hard coded horizontal interfaces

modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler dependent.

in C language shall conform to the MISRA C 2012

be documented according to

all Basic SW Modules shall be documented for a defined configuration for all supported

a common standard.

timestamping

SRS\_BSW\_00006 The source code of software

SRS\_BSW\_00007 All Basic SW Modules written

Standard.

SRS\_BSW\_00009 All Basic SW Modules shall

SRS\_BSW\_00010 The memory consumption of

platforms.

RS\_TS\_20066 The Timesync over Ethernet

RS\_TS\_20068 The Timesync over CAN

RS\_TS\_20070 The Timesync over CAN

SRS\_BSW\_00005 Modules of the µC

RS\_TS\_20069 The TimeSync over Ethernet

24 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

SWS\_StbM\_00052

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00059

SWS\_StbM\_00140

SWS\_StbM\_00142

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00057, SWS\_StbM\_00407

SWS\_StbM\_00051, SWS\_StbM\_00058,

SRS\_BSW\_00101 The Basic Software Module

SRS\_BSW\_00160 Configuration files of

SRS\_BSW\_00161 The AUTOSAR Basic

SRS\_BSW\_00162 The AUTOSAR Basic

SRS\_BSW\_00164 The Implementation of

modules

demands

SRS\_BSW\_00172 The scheduling strategy that

SRS\_BSW\_00301 All AUTOSAR Basic Software

SRS\_BSW\_00304 All AUTOSAR Basic Software

convention

SRS\_BSW\_00307 Global variables naming convention

SRS\_BSW\_00308 AUTOSAR Basic Software

SRS\_BSW\_00305 Data types naming

SRS\_BSW\_00168 SW components shall be

SW

SRS\_BSW\_00170 The AUTOSAR SW

beings

shall be able to initialize variables and hardware in a separate initialization function

Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

Software shall provide a hardware abstraction layer

interrupt service routines shall be done by the Operating System, complex drivers or

tested by a function defined in a common API in the Basis-

Components shall provide information about their dependency from faults, signal qualities, driver

is built inside the Basic Software Modules shall be compatible with the strategy

Modules shall only import the

used in the system

necessary information

Modules shall use only AUTOSAR data types instead

of native C data types

Modules shall not define global data in their header files, but in the C file

SRS\_BSW\_00309 All AUTOSAR Basic Software SWS\_StbM\_00140

AUTOSAR Basic SW module shall be readable for human

25 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

SWS\_StbM\_00041, SWS\_StbM\_00196, SWS\_StbM\_00197, SWS\_StbM\_00201, SWS\_StbM\_00202, SWS\_StbM\_00214, SWS\_StbM\_00215, SWS\_StbM\_00219, SWS\_StbM\_00220, SWS\_StbM\_00224, SWS\_StbM\_00225, SWS\_StbM\_00229, SWS\_StbM\_00230, SWS\_StbM\_00234, SWS\_StbM\_00235, SWS\_StbM\_00264, SWS\_StbM\_00268, SWS\_StbM\_00269, SWS\_StbM\_00296, SWS\_StbM\_00298, SWS\_StbM\_00327, SWS\_StbM\_00340, SWS\_StbM\_00341, SWS\_StbM\_00348, SWS\_StbM\_00349, SWS\_StbM\_00379, SWS\_StbM\_00380, SWS\_StbM\_00386, SWS\_StbM\_00391, SWS\_StbM\_00392, SWS\_StbM\_00394, SWS\_StbM\_00404, SWS\_StbM\_00405, SWS\_StbM\_00406, SWS\_StbM\_00415, SWS\_StbM\_00416, SWS\_StbM\_00444, SWS\_StbM\_00445, SWS\_StbM\_00446, SWS\_StbM\_00447, SWS\_StbM\_00448, SWS\_StbM\_00449, SWS\_StbM\_00451, SWS\_StbM\_00452, SWS\_StbM\_00453, SWS\_StbM\_00454, SWS\_StbM\_00455, SWS\_StbM\_00456, SWS\_StbM\_00457, SWS\_StbM\_00488, SWS\_StbM\_00489, SWS\_StbM\_00494, SWS\_StbM\_00495, SWS\_StbM\_00498, SWS\_StbM\_00499, SWS\_StbM\_00502, SWS\_StbM\_00503, SWS\_StbM\_00518, SWS\_StbM\_00519, SWS\_StbM\_00520, SWS\_StbM\_00521, SWS\_StbM\_00537

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00041

SWS\_StbM\_00140

SWS\_StbM\_00285

SWS\_StbM\_00140

SWS\_StbM\_00107, SWS\_StbM\_00273,

Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword

shall separate the interrupt frame definition from the

Modules shall check passed API parameters for validity

SRS\_BSW\_00312 Shared code shall be reentrant

SRS\_BSW\_00314 All internal driver modules

service routine

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00325 The runtime of interrupt

SRS\_BSW\_00327 Error values naming

convention

SRS\_BSW\_00328 All AUTOSAR Basic Software

SRS\_BSW\_00333 For each callback function it

SRS\_BSW\_00334 All Basic Software Modules

service routines and functions that are running in interrupt context shall be kept short

Modules shall avoid the duplication of code

shall be specified if it is called from interrupt context or not

shall provide an XML file that contains the meta data

26 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

SWS\_StbM\_00041, SWS\_StbM\_00094

SWS\_StbM\_00058, SWS\_StbM\_00059

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00052

SWS\_StbM\_00140

SWS\_StbM\_00057

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00538

SWS\_StbM\_00273, SWS\_StbM\_00285

SWS\_StbM\_00065, SWS\_StbM\_00246,

SRS\_BSW\_00336 Basic SW module shall be

SRS\_BSW\_00339 Reporting of production

SRS\_BSW\_00337 Classification of development errors

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00342 It shall be possible to create

SRS\_BSW\_00344 BSW Modules shall support

SRS\_BSW\_00353 All integer type definitions of

header

SRS\_BSW\_00360 AUTOSAR Basic Software

SRS\_BSW\_00361 All mappings of not

parameters

keyword header

SRS\_BSW\_00373 The main processing function

convention

SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type

SRS\_BSW\_00384 The Basic Software Module

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00347 A Naming seperation of

informations

able to shutdown

relevant error status

contains all needed

an AUTOSAR ECU out of modules provided as source code and modules provided as object code, even mixed

link-time configuration

different instances of BSW drivers shall be in place

target and compiler specific scope shall be placed and organized in a single type

functions implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and

of each AUTOSAR Basic Software Module shall be named according the defined

report wake-up reasons

specifications shall specify at least in the description which other modules they require

SRS\_BSW\_00385 List possible error SWS\_StbM\_00041

are allowed to have

27 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

SWS\_StbM\_00041, SWS\_StbM\_00094, SWS\_StbM\_00196, SWS\_StbM\_00197, SWS\_StbM\_00201, SWS\_StbM\_00202, SWS\_StbM\_00214, SWS\_StbM\_00215, SWS\_StbM\_00219, SWS\_StbM\_00220, SWS\_StbM\_00224, SWS\_StbM\_00225, SWS\_StbM\_00229, SWS\_StbM\_00230, SWS\_StbM\_00234, SWS\_StbM\_00235, SWS\_StbM\_00264, SWS\_StbM\_00268, SWS\_StbM\_00269, SWS\_StbM\_00296, SWS\_StbM\_00298, SWS\_StbM\_00327, SWS\_StbM\_00340, SWS\_StbM\_00341, SWS\_StbM\_00348, SWS\_StbM\_00349, SWS\_StbM\_00379, SWS\_StbM\_00380, SWS\_StbM\_00386, SWS\_StbM\_00391, SWS\_StbM\_00392, SWS\_StbM\_00394, SWS\_StbM\_00404, SWS\_StbM\_00405, SWS\_StbM\_00406, SWS\_StbM\_00415, SWS\_StbM\_00416, SWS\_StbM\_00444, SWS\_StbM\_00445, SWS\_StbM\_00446, SWS\_StbM\_00447, SWS\_StbM\_00448, SWS\_StbM\_00449, SWS\_StbM\_00451, SWS\_StbM\_00452, SWS\_StbM\_00453, SWS\_StbM\_00454, SWS\_StbM\_00455, SWS\_StbM\_00456, SWS\_StbM\_00457, SWS\_StbM\_00488, SWS\_StbM\_00489, SWS\_StbM\_00494, SWS\_StbM\_00495, SWS\_StbM\_00498, SWS\_StbM\_00499, SWS\_StbM\_00502, SWS\_StbM\_00503, SWS\_StbM\_00518, SWS\_StbM\_00519, SWS\_StbM\_00520, SWS\_StbM\_00521,

notifications

configuration for detecting an

SRS\_BSW\_00386 The BSW shall specify the

SRS\_BSW\_00398 The link-time configuration is

SRS\_BSW\_00399 Parameter-sets shall be

achieved on object code basis in the stage after compiling and before linking

located in a separate

from multiple sets of parameters after code has been loaded and started

post-build configuration

multiple configuration sets

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

provide a function to read out

after the code

SRS\_BSW\_00400 Parameter shall be selected

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00405 BSW Modules shall support

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module shall

segment and shall be loaded

error

28 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

SWS\_StbM\_00537

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00140

SWS\_StbM\_00066

SWS\_StbM\_00100, SWS\_StbM\_00121

SWS\_StbM\_00052, SWS\_StbM\_00249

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

the version information of a

dedicated module implementation

the instances of BSW modules shall be done

pointer to a configuration structure as single parameter

exclusively for one module shall be separated into a dedicated header file

the SW-C shall report error events only after the DEM is

status information is done

data consistency of data which is shared between

and documented in the BSW module description template

executed in a specific order or

separate main processing functions for read/receive and write/transmit data path

only allowed to be called from task bodies provided by the

provide the possibility to define RAM segments which are not to be initialized during

defined in a structure

SRS\_BSW\_00439 Enable BSW modules to SWS\_StbM\_00140

SRS\_BSW\_00429 Access to OS is restricted SWS\_StbM\_00020, SWS\_StbM\_00092

be initialized shall be

SRS\_BSW\_00413 An index-based accessing of

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00415 Interfaces which are provided

SRS\_BSW\_00416 The sequence of modules to

SRS\_BSW\_00417 Software which is not part of

SRS\_BSW\_00422 Pre-de-bouncing of error

SRS\_BSW\_00426 BSW Modules shall ensure

configurable

fully operational.

within the DEM

BSW modules

its main processing function(s) has to be

SRS\_BSW\_00427 ISR functions shall be defined

SRS\_BSW\_00428 A BSW module shall state if

sequence

SRS\_BSW\_00433 Main processing functions are

BSW Scheduler

SRS\_BSW\_00432 Modules should have

SRS\_BSW\_00437 Memory mapping shall

startup

SRS\_BSW\_00438 Configuration data shall be

29 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

SWS\_StbM\_00273, SWS\_StbM\_00285

SWS\_StbM\_00513, SWS\_StbM\_00514

SWS\_StbM\_00140

SWS\_StbM\_00140

handle interrupts

invocation by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call

SRS\_BSW\_00440 The callback function

API

SRS\_BSW\_00453 BSW Modules shall be

SRS\_BSW\_00457 Callback functions of

SRS\_BSW\_00459 It shall be possible to

harmonized

Application software

concurrently execute a service offered by a BSW module in different partitions

by the Basis SW

components shall be invoked

30 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

This chapter describes the actions, which shall be performed during StbM\_Init(). StbM\_Init() shall establish the initial state of the module to prepare the module

Required basic software modules for the Synchronized Time-Base Manager must be available (running) before the Synchronized Time-Base Manager accesses them.

If StbM relies on the GPT driver, assumption is, that GPT is initialized by GPT driver before StbM\_Init(). StbM\_Init starts the GPT timer, which is selected by StbMLocalTimeHardware (**[ECUC\\_StbM\\_00053 :](#page-189-1)** ) and configured in GPT\_CH\_MODE\_CONTINUOUS mode with GptChannelTickValueMax as target time. Timer overflows are counted by the notification function Gpt\_Notification for updating the Virtual Local Time. This timer is not stopped/reconfigured before

On invocation of StbM\_Init() each configured Time Base (refer to StbMSynchronizedTimeBase, **[ECUC\\_StbM\\_00003 :](#page-178-1)** ) shall be initialized with

For each Time Base the StbM shall initialize the corresponding event status

For each Time Base the StbM shall initialize the corresponding update counter

zero and its synchronization status timeBaseStatus shall be set to 0x00.

<span id="page-30-2"></span>for the actual functionality of providing Global Time Bases to the *customers*.

Details of StbM initialization are considered implementation specific.

<span id="page-30-0"></span>**7 Functional specification**

<span id="page-30-1"></span>**7.1 Startup behavior**

**7.1.1 Preconditions**

<span id="page-30-3"></span>ECU shutdown.

**7.1.2 Initialization**

**[SWS\_StbM\_00170]**⌈

⌋(RS\_TS\_00003)

⌋(RS\_TS\_00016)

⌋(RS\_TS\_00011)

**[SWS\_StbM\_00345]**⌈

**[SWS\_StbM\_00344]**⌈

**[SWS\_StbM\_00171]**⌈

Base shall start with zero.

NotificationEvents with 0.

timeBaseUpdateCounter with 0.

31 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

For each Time Base configured to be stored non-volatile (StbMStoreTimebaseNonVolatile == STORAGE\_AT\_SHUTDOWN), the Time Base value shall be loaded from NvM. In case the restore is not successful, the Time

**Note:** The further details on the NvM handling is intentionally left open. The implementer could choose e.g. between the ReadAll/WriteAll functionality from NvM; or explicit NvM-Block configuration and synchronization; also block restore via

If StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-176-0)** ) is set to TRUE, the StbM shall initialize all Block Elements of the measurement recording table with zero (refer

For each Time Base the StbM shall initialize all of the corresponding User Data bytes

For each Time Base configured to be stored non-volatile (StbMStoreTimebaseNonVolatile == STORAGE\_AT\_SHUTDOWN), the value

A Global Time network contains of a Time Master and at least one Time Slave. The Time Master is distributing via Time Synchronization messages the Global Time Base to the connected Time Slaves for each Time Domain. For CAN and Ethernet, the Time Slave corrects the received Global Time Base by considering the Time Stamp at the transmitter side and the own generated receiver Time Stamp. For FlexRay, the Time Synchronization mechanism is based on the local time of the

The local instance of the Time Base (derived from a HW reference clock) will be updated with the latest received valid value of the Global Time Base and runs

autonomously until the next value of the Global Time Base is received.

⌋(RS\_TS\_00004)

callback or via constant.

to [7.3.12.3.1](#page-79-0) [Record Tables](#page-79-0) ).

**7.2 Shutdown behavior**

**7.3 Normal operation**

<span id="page-31-2"></span>**7.3.1 Introduction**

FlexRay bus.

shall be stored to NvM latest at shutdown.

**[SWS\_StbM\_00306]**⌈

⌋(RS\_TS\_00034)

<span id="page-31-0"></span>⌋(RS\_TS\_00015)

with 0.

[**SWS\_StbM\_00427**]⌈

**[SWS\_StbM\_00172]**⌈

<span id="page-31-1"></span>⌋(RS\_TS\_00024)

32 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

TimesyncMsg

init

update

update

33 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Virtual Local Time Bases is derived from a hardware reference clock (see Figure 2).

Time Stamp

**Time Master**

Time Base Reference Clock

Time Stamp

Local Time Base Raw

If StbMLocalTimeHardware **[ECUC\\_StbM\\_00053 :](#page-189-1)** references a Gpt Channel as local time source for a Synchronized Time Base, the StbM shall derive the Virtual

• Ethernet freerunning counter (used for ingress and egress timestamping)

It is possible to use different Virtual Local Time Bases in parallel.

Local Time from the value of the corresponding GPT timer.

The elapsed timer value shall be read via Gpt\_GetTimeElapsed().

**Figure 3: Global Time Base Distribution**

TimesyncMsg

init

update

The following hardware reference clocks are supported:

**7.3.1.1 Virtual Local Time**

**[SWS\_StbM\_00512]**⌈

**[SWS\_StbM\_00352]**⌈

⌋(RS\_TS\_00008, RS\_TS\_00002)

• OS counter • GPT counter

Global Time Synchronized / Offset

Global Time Base per Time Domain

r/w access

Global Time Base Raw

update

AUTOSAR CP R21-11

Global Time Synchronized / Offset

**Time Slave**

Time Base Reference Clock

Local Time Base per Time Domain

read access

The StbM shall use the factor (StbMClockPrescaler/StbMClockFrequency) to convert the time of its local hardware reference clock to the actual time of the Virtual Local Time (refer to StbM\_VirtualLocalTimeType), if the Virtual Local Time is derived from a GPT or OsCounter (refer to **[ECUC\\_StbM\\_00053 :](#page-189-1)** 

**Note:** Rationale is that a tick duration of the hardware reference clock does not

If the range of the corresponding HW reference counter is less than that of the Virtual Local Time (refer to StbM\_VirtualLocalTimeType), the StbM shall extend

**Note:** Depending on the HW reference clock one way of extending the range is to

If EthIfGlobalTimeSupport (referenced via StbMLocalTimeHardware **[ECUC\\_StbM\\_00053 : ,](#page-189-1)** if set to EthTSynGlobalTimeDomain) is set to TRUE for a Synchronized Time Base, the StbM shall derive the current value of the Virtual Local Time (see StbM\_VirtualLocalTimeType) from the freerunning HW counter from

If EthIf\_GetCurrentTime() returns either ETH\_UNCERTAIN or ETH\_INVALID for parameter timeQualPtr, the time value returned by

If CanIfGlobalTimeSupport (referenced via StbMLocalTimeHardware **[ECUC\\_StbM\\_00053 : ,](#page-189-1)** if set to CanTSynGlobalTimeDomain) is set to TRUE for a Synchronized Time Base, the StbM shall derive the current value of the Virtual Local Time (see StbM\_VirtualLocalTimeType) from the freerunning HW counter from

If CanIf\_GetCurrentTime() returns E\_NOT\_OK the time value returned by

**Note:** If CanIf\_GetCurrentTime() or EthIf\_GetCurrentTime() fail, this means the corresponding Virtual Local Time is not available. Hence, related Time Bases cannot be interpolated anymore. APIs for Time Bases, which depend on that

the corresponding Ethernet Controller via EthIf\_GetCurrentTime().

the corresponding CAN Controller via CanIf\_GetCurrentTime().

necessarily have to match the resolution of the Virtual Local Time.

StbMLocalTimeHardware).

⌋(RS\_TS\_00018)

**[SWS\_StbM\_00515**]⌈

the range accordingly. ⌋(RS\_TS\_00008)

**[SWS\_StbM\_00178]**⌈

count overflows of the HW reference clock.

EthIf\_GetCurrentTime() shall be ignored.

CanIf\_GetCurrentTime() shall be ignored.

Virtual Local Time, would return E\_NOT\_OK.

⌋(RS\_TS\_00008, RS\_TS\_00002)

**[SWS\_StbM\_00539]** {DRAFT} ⌈

⌋(RS\_TS\_20070, RS\_TS\_00008)

**[SWS\_StbM\_00437]**⌈

34 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

StbM\_GetCurrentVirtualLocalTime() shall return the value of the Virtual

For Offset Time Bases the Virtual Local Time of the referenced Synchronized Time

If the Virtual Local Time could not be determined (e.g., the underlying hardware counter has not been activated yet), StbM\_GetCurrentVirtualLocalTime()

**Note:** StbM\_GetCurrentVirtualLocalTime() is called by the Timesync

The Time Domains 16 to 31 are Offset Time Bases. An Offset Time Base is linked to

Local Time of the associated Time Base.

⌋(RS\_TS\_00006, RS\_TS\_00008, RS\_TS\_00033)

**7.3.1.2.1 Synchronized and Offset Time Bases**

modules with an established protection against interruptions.

The Time Domains 0 to 15 are Synchronized Time Bases.

a Synchronized Time Base only by system wide configuration.

**Figure 4: Offset Time Base to Synchronized Time Base relationship**

Base shall be returned.

shall return E\_NOT\_OK.

**Example**:

**7.3.1.2 Types of Time Bases**

35 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Base might have leaps in time, e.g. after GPS time becomes available.

For an Offset Time Base with Time Domain number 17 the OFFSET Timesync messages on CAN and FR always contain 17-16 = 1 in the Time Domain field. However, the underlying Synchronized Time Base could have Time Domain number 0, i.e., SYNC and FUP Timesync messages contain 0 in the Time Domain field. Another Offset Time Base with Time Domain number 18 (2 in the Time Domain field), may also based on the underlying Synchronized Time Base 0. An Offset Time

**7.3.1.2.2 Pure Local Time Bases**

**7.3.1.3 Roles of the StbM**

Global Time Master

a Time Base:

 Time Slave Time Gateway

For details of Pure Local Time Bases refer to [7.3.4.](#page-45-0)

In each role specific functionality is supported or not supported.

Depending on its configuration the StbM may take one of the following three roles for

36 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Parameter:** FrTSynGlobalTimeDomainId

**Container**: FrTSynGlobalTimeDomain 1

…

…

**Configuration**

**FrTSyn**

Symbolic name reference

**Parameter:** FrTSynSynchronizedTimeBaseRef

**Container**: FrTSynGlobalTimeSlaver

37 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

If Time Base "StbMSynchronizedTimeBase1" would have been referenced by only

**Example:** In [Figure 5](#page-36-0) the Time Base "StbMSynchronizedTimeBase1" is referenced

"FrTSynGlobalTimeDomain 1" from within a CanTSyn and a FrTSyn Timesync module, respectively. "CanTSynGlobalTimeDomain 1" is configured as a Time Master and "FrTSynGlobalTimeDomain 1" as a Time Slave. This makes the StbM a

<span id="page-36-0"></span>**Figure 5: Configuration of the StbM Role per Time Base**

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

StbM\_GetMasterConfig() shall return the value of the configuration parameter StbMIsSystemWideGlobalTimeMaster (**[ECUC\\_StbM\\_00036 :](#page-179-0)** ) for the Time Base timeBaseId. This is to check, if the StbM is configured as system wide Global

In the role of a Time Slave the StbM updates its internally maintained local Time Base based on Global Time Base values, which are provided by the corresponding

A Time Gateway in the StbM is a Time Base which is referenced by one Time Slave and one or more Time Masters. The Time Slave, which references a StbM Time Gateway receives Timesync messages on the corresponding bus and passes the received Time Base values to the StbM (refer to [7.3.1](#page-31-2) "Introduction" for the basic mechanisms). Every Time Master referencing the Time Gateway retrieves the Gateway Time Base values from the StbM and transmits those on the bus. Depending on configuration the reception on slave side can or cannot automatically

So, Timesync messages are not routed directly through an AUTOSAR Time

The Synchronized Time-Base Manager has to interpolate the local instance of the

Gateway. This is because routing delays need to be compensated.

from the Timesync Modules (for a Time Slave) and

Interpolation is done in principle according to the formula

derived from some kind of HW counter (refer to **ECUC\_StbM\_00047**).

Time Slave for Time Base "StbMSynchronizedTimeBase1", respectively.

AUTOSAR global time synchronization") in [\[17\]](#page-12-6)

values are distributed via the network to the Time Slaves.

**7.3.1.3.1 Global Time Master**

Time Master for a specific Time Base.

trigger the transmission on the master side.

**7.3.1.4 Interpolating the Global Time**

Global Time Base between the updates

from the application (for a Time Master)

**[SWS\_StbM\_00408]**⌈

⌋(RS\_TS\_00029)

**7.3.1.3.2 Time Slave**

Timesync module.

**7.3.1.3.3 Time Gateway**

38 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Interpolation is done based on the Virtual Local Time, which is a local time reference

TL = TGSync + (TV – TVSync) \* r

 TL: Current value of the local instance of the Global Time TGSync: Global Time value (part of the Main Time Tuple)

TVSync: Virtual Local Time value (part of the Main Time Tuple)

Synchronized Time Bases and 0 for Offset Time Bases

r: optional Rate and Offset-By-Rate correction – if not used set to 1 for

For every Time Base there is more than one Time Tuple but there is only one Time Tuple which is used to interpolate the local instance of the Time Base. This Time

for a Time Master or Time Gateway: how is it processed and transmitted by

for a Time Slave or Time Gateway: how is it received and processed by the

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

the Timesync Modules

Timesync Modules

correction value is small.

application

too often.

With

39 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Once a new Time Tuple (denoted as **Rx Time Tuple** [TGRx;TVRx]) is obtained from a Timesync Module (i.e., after reception of Timesync message(s)), and which is then updated to become the Updated Rx Time Tuple, the StbM determines a Time Tuple (denoted as **Synclocal Time Tuple** [TLSync;TVSync]) of the local instance of the

Global Time by using the Virtual Local Time of the Updated Rx Time Tuple as

reference (i.e., TV = TVURx). Refer to [Figure 6](#page-39-0) for an example.

Sync Ingress (N) @TVIngress(N) = TVRx(N)

FUP Ingress (N-1) FUP Ingress (N)

; TV Rx ]

**Rx Time Tuple** [TGRx

**Main Time Tuple** [TGSync(N-1); TVSync(N-1)]

= TVIngress

with • TVRx

Latest update of

• TGRx

Follow-up Reception Delay (TFRD = TVSync(N) - TVRx(N))

= originTimestamp + correctionField + T

@TVSync(N-1) @TVSync(N-1) = TVRx + TFRD

<span id="page-39-0"></span>**Figure 6: Example for Rx Time Tuple (sent by EthTSyn) processing**

updated, TVSync has to be updated as well and vice versa.

update (refer to **[\[SWS\\_StbM\\_00433\]](#page-39-1)**).

the Time Tuple structure:

Sync Ingress (N-1) @TVIngress(N-1)

to the StbM

<span id="page-39-1"></span>**[SWS\_StbM\_00433]**⌈

40 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

In case of actually performing Offset Correction By Rate Adaption (i.e., the mechanism is enabled and the prerequisites are fulfilled), the Main Time Tuple is not overwritten by the Updated Rx Time Tuple, instead the Main Time Tuple is overwritten by the Synclocal Time Tuple of the local instance of the Global Time.

SRD

StbM\_BusSetGlobalTime(TGRx

[TGSync(N-1) + r \* (TVSync(N) – TVSync(N-1)); TVSync(N)] =

**Synclocal Time Tuple** 

**Updated Rx Time Tuple**  [(TGRx + r\*TFRD); (TVRx + TFRD)]

[TLSync(N); TVSync(N)]

[TGURx; TVURx]

; TVRx ),

**StbM**

**EthTSyn**

The Main Time Tuple can be updated if a certain time has elapsed since the last

The Main Time Tuple [TGSync;TVSync] is managed by the StbM. Each time TGSync is

Below the application, in the BSW, the Time of a Time Base is always managed via

Timesync Modules obtain the Global Time to transmit as a Time Tuple

Tuple by adding the current value of the Virtual Local Time

It is essential to always adhere to the integrity of the Time Tuple.

Timesync Modules provide the received Global Time in form of a Time Tuple

A Global Time value set by the application is immediately extended to a Time

Otherwise, the Main Time Tuple is overwritten by the Updated Rx Time Tuple.

after setting a new Global Time or a new Rate Correction value by the

after obtaining a Rx Time Tuple (i.e., a new Time Tuple) from a Timesync

after the Offset Correction By Rate Adaption interval (see

However, the Main Time Tuple may be updated if there has been no update for more

**Note:** The 3s interval is derived from the value range of 32 bit results (e.g., when calculating the Virtual Local Time difference, i.e., 4.29 sec) with some safety margin. This is to prevent too frequent updates of the Main Time Tuple, which would lead to

After initialization the StbM shall maintain the Local Time of each Time Base autonomously via a hardware reference clock (referenced by

**Note:** While no Global Time Base value has yet been set/received (GLOBAL\_TIME\_BASE bit is not yet set), the StbM shall maintain the Local Time of each Time Base (i.e., progress the time) starting at the value restored from NvM or

**Note:** Progressing the time means that the Virtual Local Time as part of the Main Time Tuple needs to be retrieved once the Global Time part of the Main Time Tuple

For Time Domains 0 to 15 StbM\_GetCurrentTime() and StbM\_GetCurrentTimeExtended() shall return for the requested Time Domain the time of the Time Base, the related Status and the User Data. The current time of the Time Base shall be derived from the associated Virtual Local Time, which is derived from either the referenced OS counter, a GPT or a referenced Ethernet

at value 0 (depending on setting of StbMStoreTimebaseNonVolatile).

was either set to 0 or to the value restored from NvM.

controller (refer to StbMLocalTimeHardware). ⌋(RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00014)

The Main Time Tuple shall only be updated

**[\[SWS\\_StbM\\_00353\]](#page-59-0)**)

⌋(RS\_TS\_00008, RS\_TS\_00002)

<span id="page-40-0"></span>accumulation of rounding errors.

**[SWS\_StbM\_00180]**⌈

**[SWS\_StbM\_00173]**⌈

**[SWS\_StbM\_00434]**⌈

retrieved.

StbMLocalTimeClock).

⌋(RS\_TS\_00008, RS\_TS\_00002)

**7.3.2 Synchronized Time Bases**

application

Module

than 3s.

41 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

For Time Domains 0 to 15 StbM\_GetCurrentTime(), StbM\_GetCurrentTimeExtended(), and StbM\_BusGetCurrentTime()shall return E\_NOT\_OK if the value of the associated Virtual Local Time could not be

⌋(RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00014)

related hardware counter was not yet activated.

⌋(RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00014)

⌋(RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00014)

**[SWS\_StbM\_00435]**⌈

**[SWS\_StbM\_00436]**⌈

StbMLocalTimeHardware).

**[\[SWS\\_StbM\\_00433\]](#page-39-1)** are met.

**7.3.2.1 Global Time Master**

corresponding Synchronized Time Base.

⌋(RS\_TS\_00010, RS\_TS\_00002)

<span id="page-41-0"></span>**[SWS\_StbM\_00342]**⌈

**[SWS\_StbM\_00516]**⌈

If

**Note:** Retrieving a Virtual Local Time value may fail for several reasons, e.g., if the

For Time Base 0 to 15 StbM\_BusGetCurrentTime() shall return for the requested Time Domain the Time Tuple [TL;TV] of the Time Base, the related Status and the User Data. The current time of the Time Base shall be derived from the associated Virtual Local Time, which is derived from either the referenced OS counter, a GPT or a referenced Ethernet controller (refer to

Although the retrieved value of the Virtual Local Time and the time which is returned by StbM\_GetCurrentTime(), StbM\_GetCurrentTimeExtended(), and StbM\_BusGetCurrentTime() form a new Time Tuple [TL;TV], this tuple shall only replace the Main Time Tuple if the requirements as specified in

**Note:** Prohibiting the update of the Main Time Tuple after e.g. every invocation of StbM\_BusGetCurrentTime() and StbM\_GetCurrentTime() prevents

On a valid invocation of StbM\_SetGlobalTime() or StbM\_UpdateGlobalTime() the StbM shall update the Main Time Tuple of the

Within the functions StbM\_SetGlobalTime() and StbM\_UpdateGlobalTime() the StbM shall retrieve the value of the Virtual Local Time (as part of the Local Time

**Note:** In order to improve precision further it may be beneficial for applications to call StbM\_SetGlobalTime() or StbM\_UpdateGlobalTime() with locked interrupts.

On invocation of StbM\_SetBusProtocolParam() for a Time Master of Time Bases 0 to 15, the StbM shall forward the values provided in argument

tuple) **as soon as possible** in order to improve precision of the Time Base.

protocolParam by calling EthTSyn\_SetProtocolParam().

the corresponding Time Base is not mapped to Ethernet or

worsening the precision of the requested Time Base due to rounding errors.

42 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

member protocolType of argument protocolParam is not set to

For Time Bases 0 to 15 each invocation of StbM\_BusSetGlobalTime() shall

2. Calculate the time interval TFRD = TVRx - TVsync based on the Local Virtual Time value of the *Rx Time Tuple* (TVRx ) as provided by input parameter

3. Apply the current rate value of the Synchronized Time Base r = rrc to the time

4. Add the rate corrected interval r\*TFRD to the Global Time of the Rx Time Tuple

For Time Bases 0 to 15 each invocation of StbM\_BusSetGlobalTime() shall update the corresponding Main Time Tuple and set the User Data and the Time

**Note:** To update the Main Time Tuple does not mean to automatically overwrite the

The StbM shall determine for Time Bases 0 to 15 on each invocation of StbM\_BusSetGlobalTime() the Synclocal Time Tuple [TLSync;TVSync] by using the value of the Virtual Local Time of the Updated Rx Time Tuple as reference (i.e., TVRx is used for TV when calculating TL in **[\[SWS\\_StbM\\_00355\]\)](#page-58-0)**. The Synclocal Time Tuple shall be determined using the Main Time Tuple before the Main Time Tuple

The resulting Time Tuple [TGRx + r\*TFRD; TVsync] is denoted as *Updated Rx Time* 

update the *Rx Time Tuple* [TGRx; TVRx] as follows (refer to [Figure 6\)](#page-39-0): 1. Retrieve the current Virtual Local Time value as TVsync

(TGRx) as provided by input parameter globalTimePtr

*Tuple* [TGURx; TVURx] of the Synchronized Time Base.

Main Time Tuple with the Updated Rx Time Tuple.

protocolParam is set to STBM\_TIMESYNC\_ETHERNET.

STBM\_TIMESYNC\_ETHERNET

⌋(RS\_TS\_20069)

**7.3.2.2 Time Slave**

**[SWS\_StbM\_00529]**⌈

localTimePtr.

⌋(RS\_TS\_00007, RS\_TS\_00009)

⌋(RS\_TS\_00007, RS\_TS\_00009)

⌋(RS\_TS\_00007, RS\_TS\_00009)

interval TFRD

**[SWS\_StbM\_00179]**⌈

Base Status accordingly.

<span id="page-42-0"></span>**[SWS\_StbM\_00438]**⌈

itself is updated.

**[SWS\_StbM\_00517]**⌈

StbM\_SetBusProtocolParam() shall return E\_NOT\_OK.

43 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

On invocation of StbM\_GetBusProtocolParam() for Time Bases 0 to 15, the StbM shall read the structure values referenced by argument protocolParam by calling EthTSyn\_GetProtocolParam(), if member protocolType of argument

the corresponding Time Base is not mapped to Ethernet or

StbM\_GetBusProtocolParam() shall return E\_NOT\_OK.

STBM\_TIMESYNC\_ETHERNET

member protocolType of argument protocolParam is not set to

An Offset Time Base only exists in combination with its underlying Synchronized

The **Absolute Time** value of an Offset Time Base is given by adding the **Offset Time** value of an Offset Time Base to the time value of the underlying Synchronized

StbM\_SetOffset() and StbM\_GetOffset() shall only accept Offset Time

For Time Bases 16 to 31 the StbM\_GetCurrentTime() and StbM\_GetCurrentTimeExtended() shall return for the requested Time Base an absolute time value calculated by adding the given offset to the current Time Base of

Configuration Constraint: The parameter StbMOffsetTimeBase shall only be valid

Each valid invocation of StbM\_SetOffset() shall update the Main Time Tuple of the corresponding Offset Time Base. The Offset Time value and the User Data shall

the referenced Time Base via StbMOffsetTimeBase (**[ECUC\\_StbM\\_00030 :](#page-182-0)** ).

for StbMSynchronizedTimeBaseIdentifier 16 to 31.

If

<span id="page-43-0"></span>⌋(RS\_TS\_20069)

Time Base.

Time Base.

**[SWS\_StbM\_00191]**⌈

**[SWS\_StbM\_00177]**⌈

⌋(RS\_TS\_00013)

**[SWS\_StbM\_00193]**⌈

<span id="page-43-1"></span>**[SWS\_StbM\_00190]**⌈

be set accordingly.

**[SWS\_StbM\_00192]**⌈

⌋(RS\_TS\_00012, RS\_TS\_00013)

⌋(RS\_TS\_00013, RS\_TS\_00015)

⌋(RS\_TS\_00013, RS\_TS\_00014)

User Data of the corresponding Offset Time Base.

**7.3.3.1 Global Time Master**

Bases with a timeBaseId 16 to 31. ⌋(RS\_TS\_00012, RS\_TS\_00013)

**7.3.3 Offset Time Bases**

44 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Each invocation of StbM\_GetOffset() shall return the Offset Time value and the

On invocation of StbM\_SetGlobalTime() or StbM\_UpdateGlobalTime() for Time Bases 16 to 31 the StbM shall check the GLOBAL\_TIME\_BASE bit within timeBaseStatus of the underlying Synchronized Time Base and shall return

1. the StbM shall calculate the Offset Time by obtaining the actual Time Base value of the underlying Synchronized Time Base and subtract that from the Absolute Time value which is passed by StbM\_SetGlobalTime() or

a) if the calculated Offset Time value is equal or greater than zero, the StbM shall update the corresponding Offset Time Base with the calculated Offset Time value and the User Data that was passed by

b) otherwise (calculated Offset Time value is less than zero) the StbM shall return E\_NOT\_OK via StbM\_SetGlobalTime() or

StbM\_SetGlobalTime() or StbM\_UpdateGlobalTime(),

For Time Bases 16 to 31 each invocation of StbM\_BusSetGlobalTime() shall

2. Calculate the time interval TFRD = TVRx - TVsync based on the Local Virtual Time value of the *Rx Time Tuple* (TVRx ) as provided by input parameter

3. Apply the current rate value of the Offset Time Base r = (rroc – 1) to the time

The resulting Time Tuple [TGRx + r\*TFRD; TVsync] is denoted as *Updated Rx Time* 

**Note:** The calculation of the *Updated Rx Time Tuple* [TGURx; TVURx] ensures, that the delay between the ingress of the SYNC/OFS Message and the actual processing in the StbM is rate corrected. Otherwise, precision could be significantly impaired.

4. Add the rate corrected interval r\*TFRD to the Global Time of the Rx Time Tuple

StbM\_UpdateGlobalTime(), respectively.

update the *Rx Time Tuple* [TGRx; TVRx] as follows (refer to [Figure 6\)](#page-39-0): 1. Retrieve the current Virtual Local Time value as TVsync

(TGRx) as provided by input parameter globalTimePtr

*Tuple* [TGURx; TVURx] of the Offset Time Base.

<span id="page-44-0"></span>**[SWS\_StbM\_00304]**⌈

E\_NOT\_OK if is not set.

2.

⌋(RS\_TS\_00013)

**7.3.3.2 Time Slave**

**[SWS\_StbM\_00528]**⌈

localTimePtr

interval TFRD

**[SWS\_StbM\_00393]**⌈

Base Status accordingly.

⌋(RS\_TS\_00007, RS\_TS\_00009)

⌋(RS\_TS\_00007, RS\_TS\_00009)

If the GLOBAL\_TIME\_BASE bit is set:

StbM\_UpdateGlobalTime()

45 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

For Time Bases 16 to 31 each invocation of StbM\_BusSetGlobalTime() shall update the corresponding Main Time Tuple and set the User Data and the Time

**Note:** To update the Main Time Tuple does not mean to automatically overwrite the

The StbM shall determine for Time Bases 16 to 31 on each invocation of StbM\_BusSetGlobalTime() the Synclocal Time Tuple [TLSync;TVSync] by using the value of the Virtual Local Time of the Updated Rx Time Tuple as reference (i.e., TVRx is used for TV when calculating TL in **[\[SWS\\_StbM\\_00355\]](#page-58-0)**). The Synclocal Time Tuple shall be determined using the Main Time Tuple before the Main Time Tuple is

A Pure Local Time Base will only locally be set and read. A Pure Local Time Base behaves like a Synchronized Time Base since it progresses in time, however it is not synchronized via Timesync modules. So, only a subset of APIs is supported by Pure Local Time Base. Pure Local Time Bases behaving like an Offset Time Bases are

After initialization the StbM shall maintain the Time of each Pure Local Time Base autonomously via a hardware reference clock (referenced by

**Note:** While no Time Base value has yet been set (GLOBAL\_TIME\_BASE bit is not yet set), the StbM shall maintain the time value of each Pure Local Time Base (i.e.,

For Pure Local Time Bases StbM\_GetCurrentTime() and StbM\_GetCurrentTimeExtended() shall return the User Data as set by StbM\_SetGlobalTime(), StbM\_UpdateGlobalTime() or

For Pure Local Time Bases all bits of the Time Base status timeBaseStatus shall

GLOBAL\_TIME\_BASE shall be set to 1, by a valid invocation of StbM\_SetGlobalTime() or StbM\_UpdateGlobalTime() and only set to 0 by

StbM\_SetUserData() by the local Pure Local Time Master.

Main Time Tuple with the Updated Rx Time Tuple.

<span id="page-45-2"></span>**[SWS\_StbM\_00439]**⌈

⌋(RS\_TS\_00007, RS\_TS\_00009)

<span id="page-45-0"></span>**7.3.4 Pure Local Time Bases**

updated.

not supported.

**[SWS\_StbM\_00413]**⌈

**[SWS\_StbM\_00398]**⌈

⌋(RS\_TS\_00015)

StbM\_Init(). ⌋(RS\_TS\_00009)

<span id="page-45-1"></span>**[SWS\_StbM\_00399]**⌈

StbMLocalTimeClock).

⌋(RS\_TS\_00008, RS\_TS\_00002)

progress the time) starting at the value 0.

be set to 0, except for bit GLOBAL\_TIME\_BASE.

46 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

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

⌋(RS\_TS\_00005)

**[SWS\_StbM\_00262]**⌈

syncTimeBaseStatus and 0 via offsetTimeBaseStatus

StbMOffsetTimeBase (**[ECUC\\_StbM\\_00030 :](#page-182-0)** ):

**Position**

(LSB)

**[SWS\_StbM\_00261]**⌈

47 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

the status of the corresponding Synchronized Time Base via

For Synchronized Time Bases StbM\_GetTimeBaseStatus() shall return

For Offset Time Bases StbM\_GetTimeBaseStatus() shall return

[ECUC\\_StbM\\_00030 : \)](#page-182-1) via syncTimeBaseStatus.

For Pure Local Time Bases StbM\_GetTimeBaseStatus() shall return

offsetTimeBaseStatus and

syncTimeBaseStatus and 0 via offsetTimeBaseStatus

⌋(RS\_TS\_00005, RS\_TS\_00021)

**7.3.5.1 Global Time Master**

**[SWS\_StbM\_00181]**⌈

⌋(RS\_TS\_00009)

received.

With:

**7.3.5.2 Time Slaves**

**[SWS\_StbM\_00182]**⌈

the status of the corresponding Offset Time Base via

the status of the related Synchronized Time Base (referenced by

the status of the corresponding Time Base (refer to **[\[SWS\\_StbM\\_00399\]](#page-45-1)**) via

On a valid invocation of StbM\_SetGlobalTime(), StbM\_UpdateGlobalTime(), or StbM\_SetOffset() the StbM shall set the GLOBAL\_TIME\_BASE bit within

Usually, a Time Slave starts its local Time Base from 0. So, after initialization the 1st check against StbMTimeLeapFutureThreshold / StbMTimeLeapPastThreshold would most likely always fail and the TIMELEAP\_FUTURE / TIMELEAP\_PAST bit would be always set. To avoid this, threshold monitoring will start only after a first valid Time Base value has been

For Synchronized and Offset Time Bases for which the StbM is configured as Time Slave or Time Gateway, an invocation of StbM\_BusSetGlobalTime() shall check, if the Global Time difference between the Updated Received Time (i.e., the updated Time Base value) and the Synclocal Time (i.e., the current Time Base value) exceeds the configured threshold of StbMTimeLeapFutureThreshold (**[ECUC\\_StbM\\_00041 :](#page-182-2)** ), i.e., TGRx - TLSync > StbMTimeLeapFutureThreshold, if

at least one Time Base value has been successfully received before.

 TLSync = Global Time part of the Synclocal Time Tuple TGRx = Global Time part of the Updated Rx Time Tuple

within timeBaseStatus of the Time Base.

timeBaseStatus of the corresponding Time Base and shall clear all other bits.

48 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

In case the threshold is exceeded the StbM shall set the TIMELEAP\_FUTURE bit

If the next StbMClearTimeleapCount updates are within the threshold of StbMTimeLeapFutureThreshold the StbM shall clear the TIMELEAP\_FUTURE bit

For Synchronized and Offset Time Bases for which the StbM is configured as Time Slave or Time Gateway, an invocation of StbM\_BusSetGlobalTime() shall check, if the Global Time difference between the Synclocal Time (i.e., the current Time Base value) and the Received Time (i.e., the updated Time Base value) exceeds the configured threshold of StbMTimeLeapPastThreshold (**[ECUC\\_StbM\\_00042 :](#page-182-3)** ), i.e., TLSync - TGRx > StbMTimeLeapPastThreshold, if at least one Time Base

In case the threshold is exceeded the StbM shall set the TIMELEAP\_PAST bit within

If the next StbMClearTimeleapCount updates are within the threshold of StbMTimeLeapPastThreshold the StbM shall clear the TIMELEAP\_PAST bit

**Note**: After a longer timeout a time leap is likely to be detected (either StbMTimeLeapFutureThreshold or StbMTimeLeapPastThreshold is exceeded), although the time drift was within the acceptable range. A time leap could also occur if a Time Slaves continues operating while a Time Master performs a

Additional measures could be taken on application level to cope with those

**Note**: If set, a TIMELEAP\_FUTURE/TIMELEAP\_PAST bit remains set while a timeout is active (i.e., while the TIMEOUT bit is set) and also beyond, if StbMClearTimeleapCount updates within the threshold of StbMTimeLeapFutureThreshold/StbMTimeLeapPastThreshold have not yet

within timeBaseStatus of the Time Base.

A threshold of 0 shall deactivate this check.

value has been successfully received before.

timeBaseStatus of the Time Base.

within timeBaseStatus of the Time Base.

A threshold of 0 shall deactivate this check.

 TLSync = Global Time part of the Synclocal Time Tuple TGRx = Global Time part of the Updated Rx Time Tuple

⌋(RS\_TS\_00009)

⌋(RS\_TS\_00009)

restart.

situations.

happened.

**[SWS\_StbM\_00425]**⌈

With:

**[SWS\_StbM\_00305]**⌈

49 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

For Synchronized and Offset Time Bases for which the StbM is configured as Time Slave or Time Gateway StbM\_GetTimeLeap() shall return the Global Time

difference between the Updated Received Time and the Synclocal Time, i.e., TGRx - TLSync, which is calculated upon each, except the very first, valid invocation of

If the calculated time difference exceeds the value range of the timeJump parameter of StbM\_GetTimeLeap() the returned time difference shall be limited to either the maximum negative or the maximum positive value of the type of

StbM\_GetTimeLeap() shall return E\_NOT\_OK until the second valid invocation of

For Synchronized and Offset Time Bases for which the StbM is configured as Time Slave or Time Gateway, the StbM shall observe the timeout StbMSyncLossTimeout (**[ECUC\\_StbM\\_00028 :](#page-181-0)** ). The timeout shall be measured

If the timeout occurs, the StbM shall set the TIMEOUT bit within timeBaseStatus

**Note:** Refer to notes beneath **[\[SWS\\_StbM\\_00187\]](#page-49-0)** for suitable time references for

For Synchronized and Offset Time Bases for which the StbM is configured as Time Gateway, the StbM shall set the SYNC\_TO\_GATEWAY bit within timeBaseStatus of

**Note:** The Global Time is only suitable as a time reference for determining the StbMSyncLossTimeout (**[ECUC\\_StbM\\_00028 :](#page-181-0)** ) timeout, if time leap detection is configured appropriately - otherwise time leaps may shorten or lengthen the time

Instead the timeout StbMSyncLossTimeout (**[ECUC\\_StbM\\_00028 :](#page-181-0)** ) should be

An invocation of StbM\_BusSetGlobalTime() shall clear the TIMEOUT bit.

determining the StbMSyncLossTimeout (**[ECUC\\_StbM\\_00028 :](#page-181-0)** ) timeout.

the Time Base when a timeout occurs (refer to **[\[SWS\\_StbM\\_00183\]](#page-49-1)**).

StbM\_BusSetGlobalTime() for the corresponding Time Base.

 TLSync = Global Time part of the Synclocal Time Tuple TGRx = Global Time part of the Updated Rx Time Tuple

StbM\_BusSetGlobalTime() for the corresponding Time Base.

from last invocation of StbM\_BusSetGlobalTime().

timeJump (refer to [StbM\\_TimeDiffType\)](#page-153-0).

With

⌋(RS\_TS\_00009)

of the Time Base.

<span id="page-49-0"></span>**[SWS\_StbM\_00187]**⌈

interval unacceptably.

measured either

⌋(RS\_TS\_00025, RS\_TS\_00009)

⌋(RS\_TS\_00025, RS\_TS\_00009)

based on the Virtual Local Time or

<span id="page-49-1"></span>**[SWS\_StbM\_00183]**⌈

50 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

by counting invocations of the main function StbM\_MainFunction()

In case of time span measurement based on the Virtual Local Time, the StbM shall check for a timeout condition of a Time Base within StbM\_MainFunction() and all API functions, which return the Time Base Status (e.g.

In case of time span measurement based on counting invocations of the StbM\_MainFunction the StbM shall check for a timeout condition of a Time Base within StbM\_MainFunction(). When determining the number of invocations based on StbMMainFunctionPeriod (**[ECUC\\_StbM\\_00027 :](#page-176-1)** ) and StbMSyncLossTimeout (**[ECUC\\_StbM\\_00028 :](#page-181-0)** ), it has to be ensured, that the

Every invocation of StbM\_BusSetGlobalTime() shall set the SYNC\_TO\_GATEWAY bit within timeBaseStatus of the Time Base to the value of the SYNC\_TO\_GATEWAY bit within timeBaseStatus of the timeStampPtr argument

For Synchronized and Offset Time Bases for which the StbM is configured as Time Slave or Time Gateway, an invocation of StbM\_BusSetGlobalTime() shall set the GLOBAL\_TIME\_BASE bit within timeBaseStatus of the Time Base. Once set,

All Timesync Modules are working independently of the StbM regarding the handling of the bus-specific Time Synchronization protocol (i.e. autonomous transmission of

Nevertheless it is necessary, that the StbM provides an interface, based on a timeBaseUpdateCounter, to allow the Timesync Modules to detect, if a Time Base has been updated or not and thus may perform an immediate transmission of

StbM\_GetTimeBaseUpdateCounter() allows the Timesync Modules to detect, whether a Time Base should be transmitted immediately in the subsequent

StbM\_GetTimeBaseUpdateCounter() shall return the value of the

StbM\_GetTimeBaseStatus() or StbM\_GetCurrentTime().

resulting timespan is not shorter than StbMSyncLossTimeout.

**[SWS\_StbM\_00184]**⌈

⌋(RS\_TS\_00009)

**[SWS\_StbM\_00185]**⌈

the bit is never cleared.

<span id="page-50-0"></span>⌋(RS\_TS\_00009)

passed to StbM\_BusSetGlobalTime().

**7.3.6 Immediate Time Synchronization**

Timesync messages, e.g. to speed up re-synchronization.

timeBaseUpdateCounter of the corresponding Time Base.

Timesync messages on the bus).

<Bus>TSyn\_MainFunction() cycle.

**[SWS\_StbM\_00414]**⌈

**[SWS\_StbM\_00351]**⌈

⌋(RS\_TS\_00011)

51 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

For Synchronized and Offset Time Bases, the timeBaseUpdateCounter of a

 For Synchronized and Offset Time Bases on a valid invocation of StbM\_SetGlobalTime(), StbM\_BusSetGlobalTime(), or

the StbM shall increment the timeBaseUpdateCounter of the corresponding

**Note:** For Offset Time Bases the term "corresponding Time Base" refers to the

**Note:** StbM\_UpdateGlobalTime() can be used instead of StbM\_SetGlobalTime(), if the StbM shall not increment the

User Data is part of each Global Time Base. User Data is set by the Global Time

User Data can be used to characterize the Time Base, e.g., regarding the quality of

User Data consists of up to three bytes. Due to the frame format of various Timesync messages it is not possible to transmit all three bytes on every bus system. It is the responsibility of the system designer to only use those User Data bytes that can be

All functions that are setting User Data shall only set as many User Data bytes as defined within the userDataLength element of the StbM\_UserDataType

If userDataLength is equal to 0, no User Data bytes shall be set. User Data bytes

Master of each Time Base and distributed as part of the Timesync messages.

for Offset Time Bases on a valid invocation of StbM\_SetOffset(),

Offset Time Base only and not to the underlying Synchronized Time Base.

At 255 the timeBaseUpdateCounter shall wrap around to 0.

timeBaseUpdateCounter of the corresponding Time Base.

the underlying clock source or regarding the progress of time.

distributed inside the vehicle network.

that are not set shall remain at their previous value.

Time Base shall have the value range 0 to 255.

StbM\_TriggerTimeTransmission() and

⌋(RS\_TS\_00011)

**[SWS\_StbM\_00350]**⌈

Time Base by 1 (one).

⌋(RS\_TS\_00011)

<span id="page-51-0"></span>**7.3.7 User Data**

**[SWS\_StbM\_00381]**⌈

<span id="page-51-1"></span>⌋(RS\_TS\_00015)

**7.3.8 Time Correction**

perform Rate and Offset Correction.

structure.

52 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

The Synchronized Time-Base Manager provides the ability for Time Slaves to

For Global Time Masters the StbM provides the ability to perform Rate Correction of

Rate Correction detects and eliminates rate deviations of local instances of Time Bases. Rate Correction determines the rate deviation in the scope of a measurement. This rate deviation is used as correction factor which the StbM uses to correct the Time Base's time whenever it is determined (e.g., in the scope of

**Note:** Applying rate correction is inaccurate for short intervals (and for small rate

Time Correction can be configured individually for each Time Base.

StbM\_GetCurrentTime() or StbM\_BusGetCurrentTime()).

**7.3.8.1 Rate Correction Measurement (for Time Slaves)**

their Time Base(s).

deviation values).

**Figure 7: Rate Correction**

<span id="page-52-0"></span>**[SWS\_StbM\_00377]**⌈

**[SWS\_StbM\_00376]**⌈

measurement, if any of the flags equals "Set".

⌋(RS\_TS\_00018)

⌋(RS\_TS\_00018)

zero.

53 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

The StbM shall not perform Rate Correction when the measurement duration StbMRateCorrectionMeasurementDuration (**[ECUC\\_StbM\\_00054 :](#page-186-0)** ) is set to

For Rate Correction measurements, the StbM shall evaluate the TIMELEAP\_FUTURE and TIMELEAP\_PAST flags during measurements. The StbM shall discard the

For Rate Correction measurements, the StbM shall evaluate state changes of the SYNC\_TO\_GATEWAY flag during measurements. The StbM shall discard the

For Rate Correction measurements, the StbM shall evaluate the TIMEOUT flag. The

For Rate Correction, the StbM shall evaluate the TIMELEAP\_FUTURE/ TIMELEAP\_PAST flags at the start of a measurement. The StbM shall not start a

The StbM shall perform Rate Correction measurements to determine the rate

The StbM shall perform Rate Correction measurements continuously. The end of a

The start and end of measurements are always triggered by and aligned to the

n n+1 n+2

n n+1 n+2

Measurement

BusSetGlobalTime()

Rate Correction measurement when the state of any of the flags equals "Set".

StbM shall discard the measurement, if the flag equals "Set".

**[SWS\_StbM\_00375]**⌈

**[SWS\_StbM\_00374]**⌈

**[SWS\_StbM\_00373]**⌈

**[SWS\_StbM\_00372]**⌈

<span id="page-53-1"></span>**[SWS\_StbM\_00371]**⌈

⌋(RS\_TS\_00018)

⌋(RS\_TS\_00018)

⌋(RS\_TS\_00018)

⌋(RS\_TS\_00018)

⌋(RS\_TS\_00018)

<span id="page-53-0"></span>**[SWS\_StbM\_00370]**⌈

⌋(RS\_TS\_00018)

**Measurement #**

measurement if the flag state changes.

deviation of each configured Time Base.

StbMRateCorrectionMeasurementDuration

**Figure 8: Visualization of two parallel measurements**

measurement on the basis of the Virtual Local Time.

measurement marks the start of the next measurement.

reception of time values for Synchronized or Offset Time Bases.

54 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Note:** Simply counting StbM\_BusSetGlobalTime() calls (caused by incoming Timesync messages) and deriving the timespan, which has passed from the cycle

During runtime the StbM shall determine the timespan of a Rate Correction

AUTOSAR CP R21-11

**t**

time, may lead to incorrect results, because the Timesync cycle time is allowed to

The Global Time is only suitable as a time reference for determining the timespan of a Rate Correction measurement, if time leap detection is configured appropriately -

otherwise time leaps may shorten or lengthen the time interval unacceptably.

by counting invocations of the main function StbM\_MainFunction()

In the latter case, when determining the number of invocations based on StbMMainFunctionPeriod (**[ECUC\\_StbM\\_00027 :](#page-176-1)** ) and StbMRateCorrectionMeasurementDuration (**[ECUC\\_StbM\\_00054 :](#page-186-0)** ), it has to be ensured, that the resulting timespan is not shorter than

**Note:** For implementation details of the timespan measurement refer to Note after

The StbM shall perform as many simultaneous Rate Correction measurements as configured by parameter: StbMRateCorrectionsPerMeasurementDuration

Simultaneous Rate Correction measurements shall be started with a defined offset (ton) to yield Rate Corrections evenly distributed over the measurement duration.

to<sup>n</sup> = n \* (StbMRateCorrectionMeasurementDuration / StbMRateCorrectionsPerMeasurementDuration) (where 'n' is the zero-based

**Note:** If a Rate Correction measurement start is delayed e.g. due to a late reception of time values for Synchronized or Offset Time Bases (refer also to **[\[SWS\\_StbM\\_00371\]](#page-53-1)**) such, that it would coincide with the start of a later simultaneous Rate Correction measurement, then the delayed measurement should be discarded and only the most recent one should be started. That is, only one of the simultaneous measurements is started at any reception of time values for

Instead the timespan should be determined either based on the Virtual Local Time or

StbMRateCorrectionMeasurementDuration.

**[\[SWS\\_StbM\\_00370\]](#page-53-0)**.

**[SWS\_StbM\_00368]**⌈

(**[ECUC\\_StbM\\_00055 :](#page-187-0)** ).

**[SWS\_StbM\_00367]**⌈

index of the current measurement).

Synchronized or Offset Time Bases.

⌋(RS\_TS\_00018)

⌋(RS\_TS\_00018)

**[SWS\_StbM\_00366]**⌈

vary.

55 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

At the start of a Rate Correction measurement, the StbM shall store the Updated Rx Time Tuple. The elements of the stored Time Tuple have the following denotation:

**Note:** The implementation can, e.g., be realized by storing the relevant time snapshots in chained lists. Alternatively, measurements can be seen as objects,

which store their relevant data and can be used independently.

TGStart – Global Time part of the Updated Rx Time Tuple

TGStop – Global Time part of the Updated Rx Time Tuple

correction rate (rrc) for Synchronized Time Bases as shown:

correction rate (rorc) for Offset Time Bases as shown:

rorc = (TGStop - TGStart) / (TVStop - TVStart) + 1

TVStop – Virtual Local Time part of the Updated Rx Time Tuple

⌋(RS\_TS\_00018)

**[SWS\_StbM\_00364]**⌈

[TGRx;TVRx]

denotation:

[TGRx;TVRx]

⌋(RS\_TS\_00018)

<span id="page-55-0"></span>**[SWS\_StbM\_00361]**⌈

⌋(RS\_TS\_00018)

**[SWS\_StbM\_00362]**⌈

**[SWS\_StbM\_00360]**⌈

⌋(RS\_TS\_00018)

rrc.

calculated.

calculations.

⌋(RS\_TS\_00018)

rrc = (TGStop – TGStart) / (TVStop- TVStart)

TVStart – Virtual Local Time part of the Updated Rx Time Tuple

**Note:** This is equivalent to an atomic Time Tuple assigment: [TGStart;TVStart] =

At the end of the Rate Correction measurement, the StbM shall store the Updated Rx Time Tuple. The elements of the stored Time Tuple have the following

**Note:** This is equivalent to an atomic Time Tuple assigment: [TGStop;TVStop] =

At the end of a Rate Correction measurement, the StbM shall calculate the resulting

**Note:** To determine the resulting rate deviation the value 1 has to be subtracted from

The StbM shall use the same value for rrc and rorc until a new value has been

**Note:** A newly calculated Rate Correction rrc or rorc is only applied to following time

At the end of a Rate Correction measurement, the StbM shall calculate the resulting

56 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Note:** TGStop and TGStart refer to the Offset value of the Offset Time Base at the end and start of the measurement respectively, not to the corresponding absolute values

of the Offset Time Base (i.e., Offset value + value of underlying Synchronized Time Base). Since the Offset value is almost constant over time, TGStop - TGStart is close to

The rate for Offset Time Bases (rorc) would therefore be close to 0, while rrc for Synchronized Time Bases is close to 1 (refer to **[\[SWS\\_StbM\\_00361\]](#page-55-0)**), if +1 was not added. By adding +1 in the formula for rorc value ranges for rate correction rorc and rrc and the corresponding rate deviation values can be aligned which allows for more

However, when doing the actual rate correction for Offset Time Bases the extra +1

For Time Bases with StbMSynchronizedTimeBaseIdentifier 0 to 31 (**[ECUC\\_StbM\\_00021 :](#page-181-1)** ) and StbMIsSystemWideGlobalTimeMaster = False (**[ECUC\\_StbM\\_00036 :](#page-179-0)** ), the StbM shall return on invocation of StbM\_GetRateDeviation() the rate deviation rDev, which has been calculated for

If no rate deviation has been calculated, StbM\_GetRateDeviation() shall return

For a Synchronized Time Base the StbM shall use rrc = 1, if a valid correction rate (rrc) has not yet been calculated or is not being calculated (refer

For an Offset Time Base the StbM shall use rorc = 1, if a valid correction rate (rorc) has not yet been calculated or is not being calculated (refer **[\[SWS\\_StbM\\_00377\]](#page-52-0)**)

**7.3.8.2 Time Interpolation, Rate and Offset Correction (for Time Slaves)**

**[\[SWS\\_StbM\\_00377\]](#page-52-0)**) but shall be applied (refer to [7.3.8.2\)](#page-56-0).

needs to be ignored (refer to **[\[SWS\\_StbM\\_00441\]](#page-58-1)** and **[\[SWS\\_StbM\\_00424\]](#page-61-0)**)

0 for Offset Time Bases.

**[SWS\_StbM\_00527]**⌈

**[SWS\_StbM\_00397]**⌈

⌋(RS\_TS\_00018)

that Time Base.

⌋(RS\_TS\_00018)

<span id="page-56-0"></span>⌋(RS\_TS\_00018)

**[SWS\_StbM\_00412]**⌈

but shall be applied (refer to [7.3.8.2\)](#page-56-0).

E\_NOT\_OK.

generic expressions, e.g. in **[\[SWS\\_StbM\\_00355\]](#page-58-0)**.

The StbM shall calculate the rate deviation rDev as rrc -1 for Synchronized Time Bases and

rorc - 1 for Offset Time Bases.

57 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Time interpolation happens whenever the current value of the local instance of a Time Base shall be determined. The calculation is based on the Main Time Tuple.

If Rate Correction is enabled for a given Time Base the calculation includes the Calculated Rate Correction value (rrc for Synchronized Time Bases, rorc for Offset

Whenever a new Global Time Tuple is received, there is a difference between the received Global Time and the Global Time of the Synclocal Time Tuple (see **[\[SWS\\_StbM\\_00438\]](#page-42-0)**, **[\[SWS\\_StbM\\_00439\]](#page-45-2)**). This difference is denoted as offset.

 Offset Correction By Jump: the Main Time Tuple is overwritten by the Updated Rx Time Tuple, i.e., the time of the local instance of the Time Base jumps to the value of the received Global Time (refer ot [Figure 9\)](#page-57-0).

 Offset Correction By Rate Adaption: the Main Time Tuple is not overwritten by the Updated Rx Time Tuple, instead the applied Rate Correction is adapted such that the existing offset is steadily reduced to zero within a configured time span. Offset Correction By Rate Adaption can only be applied if Rate

Correction is enabled, of course (refer ot [Figure 10\)](#page-57-1).

Time Bases).

Offset Correction can be done in two ways:

<span id="page-57-0"></span>**Figure 9: Offset Jump Correction**

**Figure 10: Offset Rate Adaption**

<span id="page-57-1"></span>58 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

The StbM shall calculate the Global Time offset (i.e., difference) between the Received Time and the Synclocal Time upon each, except the very first, valid invocation of StbM\_BusSetGlobalTime(). The elements of the Time Tuples used

The StbM shall calculate the current value of a Time Base based on the Main Tuple

for calculating the Global Time offset have the following denotation:

 TLSync = Global Time part of the Synclocal Time Tuple TGRx = Global Time part of the Updated Rx Time Tuple

and the current rate correction term according to:

TL = Current value of the Time Base

TV = Current value of the Virtual Local Time

shall use the factor rrc for the rate correction term r:

shall use the factor rorc for the rate correction term r:

**[\[SWS\\_StbM\\_00356\]](#page-59-1)** or **[\[SWS\\_StbM\\_00353\]](#page-59-0)**.

TVSync = Virtual Local Time part of the Main Time Tuple

r = Current rate for correcting the local instance of the Time Base

Base (i.e., Offset value + value of underlying Synchronized Time Base)

**Note:** For Offset Time Bases TGSync and TL refer to the Offset values of the Offset Time Base respectively, not to the corresponding absolute values of the Offset Time

For Synchronized Time Bases and if rate correction is enabled (see **[\[SWS\\_StbM\\_00377\]\)](#page-52-0)** and if the absolute value of the time offset between the Received Time and the Synclocal Time (abs(TGRx - TLSync)) is equal or greater than StbMOffsetCorrectionJumpThreshold (**[ECUC\\_StbM\\_00056 :](#page-186-1)** ), the StbM

Otherwise r shall be set to 1, unless r shall be set accordingly to

For Offset Time Bases and if rate correction is enabled (see **[\[SWS\\_StbM\\_00377\]\)](#page-52-0)** and if the absolute value of the time offset between the Received Time and the Synclocal Time (abs(TGRx - TLSync)) is equal or greater than StbMOffsetCorrectionJumpThreshold (**[ECUC\\_StbM\\_00056 :](#page-186-1)** ), the StbM

TGSync = Global Time part of the Main Time Tuple

**[SWS\_StbM\_00359]**⌈

⌋(RS\_TS\_00018)

⌋(RS\_TS\_00018)

<span id="page-58-2"></span>**[SWS\_StbM\_00440]**⌈

r = rrc

⌋(RS\_TS\_00018)

<span id="page-58-1"></span>**[SWS\_StbM\_00441]**⌈

r = rorc - 1

With:

<span id="page-58-0"></span>**[SWS\_StbM\_00355]**⌈

TL = TGSync + (TV - TVSync) \* r

59 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Otherwise r shall be set to 0, unless r shall be set accordlingly to

If rate correction is enabled (see **[\[SWS\\_StbM\\_00377\]\)](#page-52-0)** and if the absolute value of the time offset between the Received Time and the Synclocal Time (abs(TGRx - TLSync)) is smaller than StbMOffsetCorrectionJumpThreshold (**[ECUC\\_StbM\\_00056 :](#page-186-1)** ), the StbM shall correct the time offset by temporarily

This rate correction term shall be applied for the duration defined by parameter StbMOffsetCorrectionAdaptionInterval (**[ECUC\\_StbM\\_00057 :](#page-186-2)** ), starting when obtaining the Updated Rx Time Tuple (i.e., it shall be applied as long as (TV - TVSync) (see **[\[SWS\\_StbM\\_00355\]](#page-58-0)**) is smaller than

**[\[SWS\\_StbM\\_00356\]](#page-59-1)** or **[\[SWS\\_StbM\\_00353\]](#page-59-0)**.

r = rrc + roc (for Synchronized Time Bases) r = (rorc – 1) + roc (for Offset Time Bases)

StbMOffsetCorrectionAdaptionInterval).

formula in **[\[SWS\\_StbM\\_00355\]](#page-58-0)** with

r = rrc + roc (for Synchronized Time Bases) r = (rorc – 1) + roc (for Offset Time Bases) TLTemp shall be set to the resulting value TL

 TCorrInt = StbMOffsetCorrectionAdaptionInterval TLSync = Global Time part of the Synclocal Time Tuple TGRx = Global Time part of the Updated Time Tuple

⌋(RS\_TS\_00018)

<span id="page-59-1"></span>**[SWS\_StbM\_00356]**⌈

applying an additional rate (roc) to r:

roc shall be calculated as shown:

⌋(RS\_TS\_00018, RS\_TS\_00019)

<span id="page-59-0"></span>**[SWS\_StbM\_00353]**⌈

**[SWS\_StbM\_00355]:**

roc = (TGRx – TLSync) / (TCorrInt)

With:

60 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

operation to the values of the temporary Time Tuple [TLTemp;TVTemp].

If an additional rate has been applied (Offset Correction By Rate Adaption according to **[\[SWS\\_StbM\\_00356\]](#page-59-1)**), the StbM shall **after** the period of StbMOffsetCorrectionAdaptionInterval (i.e., (TV - TVSync) (see **[\[SWS\\_StbM\\_00355\]](#page-58-0)**) is larger or equal than StbMOffsetCorrectionAdaptionInterval) insert the following two steps if it needs to calculate the current value of a Time Base as defined by

1. It shall first calculate a temporary Time Tuple [TLTemp;TVTemp] using the

TV = TVTemp = TVSync + StbMOffsetCorrectionAdaptionInterval

2. Afterwards the Main Time Tuple [TGSync;TVSync] shall be set by an atomic

Then, the calculation in **[\[SWS\\_StbM\\_00355\]](#page-58-0)** shall be done by using the updated Main Time Tuple, the current value of the Virtual Local Time and r = rrc or,

**Note:** It is possible for the StbM to perform the first two steps (i.e., to update the Main Time Tuple) in its Main Function after expiration of StbMOffsetCorrectionAdaptionInterval without being requested to calculate the current time. However, since a request to calculate the current time might occur after expiration of StbMOffsetCorrectionAdaptionInterval but before the next Main Function invocation, it is not possible to always decouple the

If StbMOffsetCorrectionJumpThreshold (**[ECUC\\_StbM\\_00056 :](#page-186-1)** ) is set to 0,

Rate correction in Global Time Masters can be applied to Synchronized and Offset

Use cases are setting the rate of a Pure Local Time Base to the rate of a received Synchronized Time Base or adjusting the rate of Synchronized Time Bases to

Rate correction is applied by setting a correction factor which the StbM uses to correct the Time Base's time whenever it is read (e.g., in the scope of

The interpolation of the Time Base is based on the Main Time Tuple, the current

If StbMAllowMasterRateCorrection equals TRUE, an invocation of StbM\_SetRateCorrection() shall set the rate correction value. Otherwise

The StbM shall apply rate correction to a Time Base, if StbMAllowMasterRateCorrection (**[ECUC\\_StbM\\_00043 :](#page-185-1)** ) equals TRUE and a

**7.3.8.3 Time Interpolation and Rate Correction for Global Time Masters**

Offset Correction shall be performed by Jump Correction only.

StbM\_GetCurrentTime() or StbM\_BusGetCurrentTime()).

value of the Virtual Local Time and the current Rate Correction value.

StbM\_SetRateCorrection() shall do nothing and return E\_NOT\_OK.

valid rate correction value has been set by StbM\_SetRateCorrection().

Time Bases (including Pure Local Time Bases).

respectively, r = (rorc – 1).

first two steps from the last one.

external time sources (e.g., GPS).

**[SWS\_StbM\_00395]**⌈

**[SWS\_StbM\_00411]**⌈

⌋(RS\_TS\_00018)

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00396]**⌈

**[SWS\_StbM\_00400]**⌈

⌋(RS\_TS\_00018)

⌋(RS\_TS\_00018)

61 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

If the absolute value of the rate correction parameter rateDeviation, which is passed to StbM\_SetRateCorrection(), is greater than StbMMasterRateDeviationMax, StbM\_SetRateCorrection shall set the actually applied rate correction value to either (StbMMasterRateDeviationMax) or (-StbMMasterRateDeviationMax)(depending on sign of rateDeviation).

• for Synchronized Time Bases: rateDeviation + 1 (= rrc as given in

with rateDeviation: deviation value passed to

If aligning the rate of one Time Base to the rate of another one, it is possible to use StbM\_GetRateDeviation() and pass the value as argument to

The StbM shall calculate the (rate corrected) time (TL) of its local instance of the

If StbMAllowMasterRateCorrection (**[ECUC\\_StbM\\_00043 :](#page-185-1)** ) equals FALSE

• for Offset Time Bases: rateDeviation (= rorc – 1 as given in

⌋ (RS\_TS\_00018)

**Note:** The actual applied resulting rate will be

**[\[SWS\\_StbM\\_00424\]](#page-61-0)**)

**[\[SWS\\_StbM\\_00424\]](#page-61-0)**)

TV = Current value of the Virtual Local Time

 r = Rate for correcting the Time Base with r = rrc for Synchronized Time Bases r = rorc -1 for Offset Time Bases

**Note:** TL and TV form a new temporary Time Tuple.

1 for Synchronized Time Bases

 0 for Offset Time Bases (i.e., no rate correction is applied).

TVSync = Virtual Local Time part of the Main Time Tuple

TGSync = Global Time part of the Main Time Tuple

StbM\_SetRateCorrection()

StbM\_SetRateCorrection().

TL = TGSync + (TV - TVSync) \* r

<span id="page-61-0"></span>**[SWS\_StbM\_00424]**⌈

Time Base as:

r shall be set to

⌋ (RS\_TS\_00018)

**[SWS\_StbM\_00442]**⌈

With:

62 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Note:** For Offset Time Bases TGSync and TL refer to the Offset values of the Offset Time Base respectively, not to the corresponding absolute values of the Offset Time

Base (i.e., Offset value + value of underlying Synchronized Time Base)

For Synchronized Time Bases the Main Time Tuple shall be updated according to

Upon invocation of StbM\_SetRateCorrection() the StbM shall calculate a temporary Time Tuple according to **[\[SWS\\_StbM\\_00424\]](#page-61-0)** and replace the Main Time Tuple by this temporary Time Tuple. For calculation of the temporary Time Tuple StbM shall use the r value, which is valid before it is updated by current call of

For Offset Time Bases the Main Time Tuple shall be updated according to

Upon invocation of StbM\_SetRateCorrection() the StbM shall calculate a temporary Time Tuple according to **[\[SWS\\_StbM\\_00424\]](#page-61-0)** and replace the Main Time Tuple by this temporary Time Tuple. For calculation of the temporary Time Tuple StbM shall use the r value, which is valid before it is updated by current call of

For Time Bases with StbMSynchronizedTimeBaseIdentifier 32 to 127

 for Time Bases with StbMSynchronizedTimeBaseIdentifier 0 to 31 and StbMIsSystemWideGlobalTimeMaster equals True (**[ECUC\\_StbM\\_00036 :](#page-179-0)** 

the StbM shall return on invocation of StbM\_GetRateDeviation() the rate deviation that has been set by StbM\_SetRateCorrection() for that Time Base.

If no rate deviation has been set, StbM\_GetRateDeviation() shall return

For the Time Master of a Synchronized Time Base the StbM shall use rrc = 1, if a

For the Time Master of an Offset Time Base the StbM shall use rorc = 1, if a valid

**[\[SWS\\_StbM\\_00441\]](#page-58-1)**, **[\[SWS\\_StbM\\_00190\]](#page-43-1)** and **[\[SWS\\_StbM\\_00304\]](#page-44-0)**.

**[\[SWS\\_StbM\\_00440\]](#page-58-2)** and **[\[SWS\\_StbM\\_00342\]](#page-41-0)**.

StbM\_SetRateCorrection().

StbM\_SetRateCorrection().

(**[ECUC\\_StbM\\_00021 :](#page-181-1)** ) and

valid correction rate (rrc) has not yet been set.

correction rate (rorc) has not yet been set.

⌋ (RS\_TS\_00018)

⌋ (RS\_TS\_00018)

)

E\_NOT\_OK.

⌋(RS\_TS\_00018)

<span id="page-62-0"></span>⌋(RS\_TS\_00018)

**7.3.9 Time Base Cloning**

**[SWS\_StbM\_00431]**⌈

**[SWS\_StbM\_00422]**⌈

**[SWS\_StbM\_00443]**⌈

63 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

The StbM provides an API to clone a Time Base (denoted as Source Time Base) by

(denoted as Destination Time Base). The cloning API avoids loss of precision when

copying its current value, User Data and rate correction to another Time Base

copying the Time Bases. Possible use cases for cloning are fallback scenarios as

The StbM will clone the Time Base only if the Source Time Base's current status

The StbM supports cloning for Synchronized and Pure Local Time Bases. Offset

For Synchronized Time Bases and Pure Local Time Bases upon invocation of

o the Source Time Base (given by configuration parameter

and then derive a [Source;Destination] time tuple from the Time Bases

replace any pending deferred clone request of the same [Source;Destination]

remove any pending deferred clone request of the same [Source;Destination]

For Synchronized Time Bases and Pure Local Time Bases, the StbM shall check on every change of the TIMEOUT bit in the timeBaseStatus if a pending deferred clone request exists for which the Source part of the [Source;Destination] tuple is the

If such a pending deferred clone request exists it shall be removed.

If the Source Time Base is already in TIMEOUT state when

store the clone request together with the parameters passed by

and then check the DEFERRED\_COPY flag in cloneCfg.

o the Destination Time Base (given by input parameter timeBaseId)

StbMSourceTimeBase of the given Destination Time Base (refer to

matches certain criteria (e.g., if no timeleap or timeout is present).

well as redundancy.

**[SWS\_StbM\_00530]**⌈

first determine

return E\_OK.

tuple

⌋(RS\_TS\_00038)

⌋(RS\_TS\_00038)

**[SWS\_StbM\_00531]**⌈

same as the respective Time Base.

Source Time Base enters TIMEOUT state.

Time Bases are not supported.

and

StbM\_CloneTimeBase(), the StbM shall

**[ECUC\\_StbM\\_00074 :](#page-183-0)** ))

If the DEFERRED\_COPY flag is set, the StbM shall

StbM\_CloneTimeBase()as 'deferred'

tuple by the actual deferred clone request

If the DEFERRED\_COPY flag is not set, the StbM shall

immediately process the clone request.

64 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

StbM\_CloneTimeBase() is invoked with the DEFERRED\_COPY flag being set, then

**Note:** As a result any pending deferred clone request is removed when the related

the effect of removing the request when leaving the TIMEOUT state later on is

every invocation of StbM\_BusSetGlobalTime()if a pending deferred clone

If such a pending deferred clone request exists it shall be processed once

After processing the pending deferred clone request it shall be removed.

For Synchronized Time Bases and Pure Local Time Bases, the StbM shall check on

request exists for which the Source part of the [Source;Destination] tuple is the same

StbM\_BusSetGlobalTime() has been processed completely, i.e., the Time Base Status has been updated, the Updated Rx Time Tuple has been subject to rate correction calculations and the Main Time Tuple has been overwritten by the

To process an immediate or deferred clone request the StbM shall first mask (logical AND) the current Time Base Status with the statusMask parameter of the clone

If the masked value is equal to the statusValue parameter of the clone request,

StbM\_CloneTimeBase(), the StbM shall return E\_OK if the clone request was

When performing the clone operation the StbM shall copy the Time Base value and

If both, Source and Destination Time Base, are using the same Virtual Local Time

• retrieve the current Virtual Local Time TVSource for the Source Time Base • retrieve the current Virtual Local Time TVDestination for the Destination Time

• establish a protection against interruptions and run the next two steps directly

Source, then the Main Time Tuple shall be copied, otherwise the StbM shall

• the protection against interruptions can be removed now • determine a temporary Time Tuple [TLSource;TVSource]

Tuple of the Destination Time Base.

equivalent to not storing the pending deferred clone request at all.

**[SWS\_StbM\_00532]**⌈

⌋(RS\_TS\_00038)

⌋(RS\_TS\_00038)

<span id="page-64-0"></span>**[SWS\_StbM\_00534]**⌈

the Time Base User Bytes.

afterwards:

Base

⌋(RS\_TS\_00038)

**[SWS\_StbM\_00535]**⌈

request.

**[SWS\_StbM\_00533]**⌈

as the respective Time Base.

Updated Rx Time Tuple (refer to chapter [7.3.8.2\)](#page-56-0).

the StbM shall perform the clone operation.

When processing an immediate clone request in the course of

successfully performed, otherwise the StbM shall return E\_NOT\_OK.

65 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

• create a Time Tuple [TLSource;TVDestination] which then replaces the Main Time

When performing the clone operation the StbM shall check the flag APPLY\_RATE of

If the flag is set, the StbM shall copy the Rate Correction value of the Source Time

When performing the clone operation the StbM shall check the flag IMMEDIATE\_TX

For a Pure Local Time Base the IMMEDIATE\_TX flag has no effect since Pure Local

The StbM allows Notification Customers (i.e., SW-Cs or other BSW modules) either to register to be notified of status change events for a Time Base or to be notified if

The StbM allows Notification Customers to register to be notified if a Customer

**Note:** The Destination Time Base will apply the Rate Correction value only if StbMAllowMasterRateCorrection (**[ECUC\\_StbM\\_00043 :](#page-185-1)** ) is set to True.

If the flag is set, StbM shall increment the timeBaseUpdateCounter of the Destination Time Base after having copied the Time Base value and User Data to the Destination Time Base (refer to **[\[SWS\\_StbM\\_00534\]](#page-64-0)**) to force an immediate

**Note:** If IMMEDIATE\_TX flag is not set, the Destination Time Base will be transmitted on the bus with the next cyclic transmission of the corresponding

the cloneCfg parameter of the clone request.

of the cloneCfg parameter of the clone request.

<span id="page-65-0"></span>Time Bases don't have a timeBaseUpdateCounter.

transmission of the Time Base on the bus.

**7.3.10 Notification of Customers**

**7.3.10.1 Time Notifications**

Base to the Destination Time Base.

⌋(RS\_TS\_00038)

**[SWS\_StbM\_00536]**⌈

⌋(RS\_TS\_00038)

Timesync module(s).

an alarm expires.

specific alarm expires.

66 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Time Notification

StbM\_StartTimer

x <Customer>\_TimeNotificationCallback<TimeBase>

**[ECUC\\_StbM\\_00039 :](#page-178-2)** ), which is not used for other purposes.

CustomerTimerExpireTime

**Figure 11: Basic mechanism of Time Notification**

T

StbMTimerStartThreshold

**[SWS\_StbM\_00421]**⌈

**[SWS\_StbM\_00270]**⌈

⌋(RS\_TS\_00017)

E\_NOT\_OK.

⌋(RS\_TS\_00017)

⌋ (RS\_TS\_00017)

<span id="page-66-0"></span>**[SWS\_StbM\_00335]**⌈

'CustomerTimerExpireTime'.

by StbM\_BusSetGlobalTime().

Customer StbM GPT

StbM\_TimerCallback

Trigger High Priority Task

StbM\_BusSetGlobalTime

StbM\_BusSetGlobalTime

ISR

Main Function / Task High Priority Task

Gpt\_StartTimer

If any StbMNotificationCustomer (**[ECUC\\_StbM\\_00050 :](#page-194-1)** ) is configured, the StbM shall use one additional GPT source (referenced by StbMGptTimerRef

On invocation of StbM\_StartTimer for a Time Notification Customer of a Time Base the StbM shall calculate the time CustomerTimerExpireTime when that Customer Timer will expire based on the corresponding Time Base. If a Customer Timer for the same Customer is already running, StbM\_StartTimer shall return

For currently active Time Notification Customers the StbM shall cyclically calculate and monitor in its StbM\_MainFunction the difference between the current value of the corresponding Time Base and the expiration time

67 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Note:** Cyclic recalculation accounts for asynchronous updates of the Time Base e.g.

AUTOSAR CP R21-11

<bus>TSyn

A time interval StbMTimerStartThreshold (**[ECUC\\_StbM\\_00063 :](#page-177-0)** ) before a Customer Timer expires, the StbM shall calculate the time difference between CustomerTimerExpireTime and the current value of the corresponding Time

The StbM shall then start a GPT timer (**[ECUC\\_StbM\\_00039 :](#page-178-2)** ) via

**Note:** StbMTimerStartThreshold should be set to a value greater than StbMMainFunctionPeriod to account for the jitter of the StbM\_MainFunction.

If the GPT timer expires for a Time Notification Customer, StbM\_TimerCallback is

Upon invocation of StbM\_TimerCallback, the StbM shall calculate the time difference between CustomerTimerExpireTime and the current value of the

If the calculated time difference exceeds the value range of the deviationTime parameter of <Customer>\_TimeNotificationCallback() the returned time difference shall be limited to either the maximum negative or the maximum positive

value of the type of deviationTime (refer to [StbM\\_TimeDiffType\)](#page-153-0).

GlobalTime\_TimeEvent\_{TBName}\_{CName}

calculated time difference in the parameter deviationTime.

(StbM\_TimerCallback) is declared via Gpt header.

If StbMTimeNotificationCallback (**[ECUC\\_StbM\\_00064 :](#page-194-2)** ) is not NULL,

<Customer>\_TimeNotificationCallback<TimeBase>()

the StbM shall call the service operation NotifyTime of the required port

to inform the corresponding Time Notification Customer and return the value of the

**Note:** StbM\_TimerCallback() is called in interrupt context. The operation NotifyTime may however only be called from task context. Therefore, the StbM has to decouple the interrupt context from the task context (e.g. by triggering an ExternalTriggerOccurredEvent). The details are considered to be

Gpt\_StartTimer() to be notified, when the time difference has elapsed.

**[SWS\_StbM\_00336]**⌈

⌋(RS\_TS\_00017)

called by the GPT.

**[SWS\_StbM\_00271]**⌈

corresponding Time Base.

the StbM shall call the function

Base.

else

⌋(RS\_TS\_00017)

implementation specific.

68 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Note:** The StbM\_TimerCallback notification function, which is implemented by the StbM and called by the Gpt, conforms to the <Gpt\_Notification\_<channel>> prototype. The configured notification function

When the StbM detects for an active customer, while monitoring the difference to

**Note:** This can happen, if the Time Base jumps over the expiration time (i.e., CustomerTimerExpireTime) due to an invocation of StbM\_BusSetGlobalTime

**Note:** If GPT timer is already running, StbM will call

If multiple Customer Timers run and expire within the same interval StbMTimerStartThreshold, the StbM shall calculate all expiry points within the StbMTimerStartThreshold interval and re-start the same GPT timer for next

**Caveat:** If a StbM\_BusSetGlobalTime function call occurs and updates the Time Base, for which a GPT timer is running, the newly received Global Time value could be in the future relative to the Local Time of the Time Base. Depending on how far, that value is in the future, it could mean, that the timer expires too late (based on the

The StbM allows Notification Customers to register to be notified of status change events for a Time Base. The StbM tracks for each registered Notification Customer the occurence of various Time Base related events. Notification Customers can configure the StbM such, that they will be informed by a notification callback, if one

 If parameter StbMNotificationInterface (**[ECUC\\_StbM\\_00068 :](#page-179-1)** ) is set to either SR\_INTERFACE or CALLBACK\_AND\_SR\_INTERFACE, the StbM shall

 If parameter StbMNotificationInterface is set to either CALLBACK or CALLBACK\_AND\_SR\_INTERFACE, the StbM shall use the callback StatusNotificationCallback<TimeBase> to notify a CDD about status

If parameter StbMNotificationInterface is set to NO\_NOTIFICATION

notify the application via the StatusNotification service interface.

the CustomerTimerExpireTime has already been passed and

the StbM shall call StbM\_TimeNotificationCallback() immediately.

StbM\_TimeNotificationCallback() only when GPT timer expires.

expiry point after the previous expiry point has been reached.

For Synchronized, Offset and Pure Local Time Bases:

CustomerTimerExpireTime (see **[\[SWS\\_StbM\\_00335\]](#page-66-0)**), that

the GPT timer has not yet been started,

but the GPT timer was not yet started.

**[SWS\_StbM\_00432]**⌈

⌋ (RS\_TS\_00017)

**[SWS\_StbM\_00337]**⌈

⌋(RS\_TS\_00017)

new Global Time).

or more events occur.

**[SWS\_StbM\_00277]**⌈

related events.

**7.3.10.2 Status Notifications**

69 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

the notification mechanism shall be disabled for the given Time Base.

The callback StatusNotificationCallback<TimeBase> shall be set via configuration parameter StbMStatusNotificationCallback

The StbM shall call the Status Notification callback from StbM\_MainFunction().

**Note:** Since a Status Notification is triggered inside StbM\_MainFunction(), the other functions like e.g StbM\_GetTimeBaseStatus() might detect a timeout condition sooner than the corresponding Status Notification is actually triggered.

For each Time Base the StbM has a configurable mask StbMStatusNotificationMask (**[ECUC\\_StbM\\_00045 :](#page-180-1)** ), which allows to mask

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

Such a delayed Status Notification is considered acceptable.

**Status Event Name Status Event Set Condition**

EV\_TIMELEAP\_FUTURE 1: TIMELEAP\_FUTURE bit in

EV\_TIMELEAP\_FUTURE\_REMOVED 1: TIMELEAP\_FUTURE bit in

EV\_SYNC\_TO\_SUBDOMAIN 1: SYNC\_TO\_GATEWAY bit in

(**[ECUC\\_StbM\\_00046 :](#page-180-0)** ).

**[SWS\_StbM\_00526]**⌈

**[SWS\_StbM\_00279]**⌈

<span id="page-69-0"></span>**[SWS\_StbM\_00284]**⌈

⌋ (RS\_TS\_00037, RS\_TS\_00016)

⌋(RS\_TS\_00037, RS\_TS\_00016)

individually status event notifications. ⌋ (RS\_TS\_00037, RS\_TS\_00016)

The StbM shall detect the following status events:

70 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

timeBaseStatus has changed from 1 to 0

0: otherwise

0: otherwise EV\_RESYNC 1: resynchronization has occurred and a new

0: otherwise EV\_RATECORRECTION 1: a valid rate correction has been calculated

0: otherwise

For Synchronized and Offset Time Bases the StbM shall use a variable NotificationEvents of type StbM\_TimeBaseNotificationType to keep track, if any status event (refer to **[\[SWS\\_StbM\\_00284\]](#page-69-0)**) for the referenced Time

If any status event occurs and the corresponding bit in the NotificationMask mask is set, the corresponding bit in the NotificationEvents variable is set , i.e., NotificationEvents can only contain bits for the events, which are enabled

If any status event (refer to **[\[SWS\\_StbM\\_00284\]](#page-69-0)**) occurs and the corresponding bit in the NotificationMask mask is set, the StbM shall report the value of the

via the callback function StatusNotificationCallback<TimeBase>

via StatusNotification service interface (refer to data element

depending on the setting of parameter StbMNotificationInterface

If multiple status events occur simultaneously for the same Time Base, the StbM shall trigger the callback function StatusNotificationCallback<TimeBase>

**Note:** If e.g. a (re)synchronization takes place several of the following events may occur simultaneously: EV\_RESYNC, EV\_TIMEOUT\_REMOVED, EV\_GLOBAL\_TIME\_BASE, EV\_TIMELEAP\_FUTURE, EV\_TIMELEAP\_PAST, EV\_TIMELEAP\_FUTURE\_REMOVED / EV\_TIMELEAP\_PAST\_REMOVED, EV\_RATECORRECTION, EV\_SYNC\_TO\_SUBDOMAIN and

within the NotificationMask mask (refer to **[\[SWS\\_StbM\\_00284\]](#page-69-0)**).

(refer to parameter eventNotifications) and/or

and the StatusNotification service interface only once.

(not beyond limits)

time value has been applied

EV\_SYNC\_TO\_GLOBAL\_MASTER 1: SYNC\_TO\_GATEWAY bit in

⌋(RS\_TS\_00016)

Base occurs.

⌋(RS\_TS\_00037)

**[SWS\_StbM\_00282]**⌈

(**[ECUC\\_StbM\\_00068 :](#page-179-1)** ).

⌋ (RS\_TS\_00037)

NotificationEvents variable

eventNotification)

EV\_SYNC\_TO\_GLOBAL\_MASTER.

**[SWS\_StbM\_00278]**⌈

71 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

After reporting a status event via the StatusNotificationCallback<TimeBase> API and the StatusNotification service interface the StbM shall reset

The OS provides the API SyncScheduleTable() to synchronize a schedule table

The Synchronized Time-Base Manager must be able to interact with the OS as Triggered Customer. The module calls the OS API for synchronizing OS

The Synchronized Time-Base Manager shall provide means to configure the Time Base to which the OS ScheduleTable should be synchronized (see container

The schedule table to be synchronized is given by StbMOSScheduleTableRef (refer to **[ECUC\\_StbM\\_00007 :](#page-196-0)** ) and the Time Base, which synchronizes the

It is configurable at pre-compile time if an OS ScheduleTable shall be synchronized

Customers of type Triggered Customer shall be invoked periodically by the

If a Triggered Customer is configured (refer to **[ECUC\\_StbM\\_00004 :](#page-195-1)**  StbMTriggeredCustomer), the Synchronized Time-Base Manager shall monitor

the cyclic execution of the StbM\_MainFunction() (see section [8.1.3.23\)](#page-115-0).

**[ECUC\\_StbM\\_00020 :](#page-196-1)** ) shall be configurable for each Triggered Customer.

This is to guarantee cyclic synchronization of OS schedule tables.

**[SWS\_StbM\_00280]**⌈

<span id="page-71-0"></span>⌋ (RS\_TS\_00016)

to a counter value.

ScheduleTables.

**[SWS\_StbM\_00020]**⌈

**[SWS\_StbM\_00022]**⌈

⌋(RS\_TS\_00037, RS\_TS\_00032)

with a Synchronized Time Base.

Synchronized Time-Base Manager.

**[SWS\_StbM\_00084]**⌈

**[SWS\_StbM\_00031]**⌈

⌋(RS\_TS\_00032)

⌋(RS\_TS\_00025)

**[SWS\_StbM\_00093]**⌈

NotificationEvents to 0.

**7.3.11 Triggering Customers**

⌋(SRS\_BSW\_00429, RS\_TS\_00037, RS\_TS\_00032)

**[ECUC\\_StbM\\_00004 :](#page-195-1)** StbMTriggeredCustomer).

schedule table, is given by StbMSynchronizedTimeBaseRef.

72 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

The triggering period StbMTriggeredCustomerPeriod (refer to

Based on the configuration, the Synchronized Time-Base Manager synchronizes the

The StbM shall set the synchronization count of the OS ScheduleTable via

The Synchronized Time-Base Manager is not responsible for starting and stopping

The StbM shall derive the synchronization count of the OS ScheduleTable in microseconds by calculating the modulus of the current Time Base value (converted to microseconds) and OsScheduleTableDuration (see OsScheduleTable

**Note:** This requires, that the ticks of an OS counter, which drives a schedule table,

The Synchronized Time-Base Manager shall synchronize OS ScheduleTables only

The Synchronized Time-Base Manager shall check the OS for the status of the OS ScheduleTable by calling GetScheduleTableStatus() before performing the

The Synchronized Time-Base Manager shall synchronize only OS ScheduleTables that are in one of the states SCHEDULETABLE\_WAITING,

**Note:** The Synchronized Time-Base Manager should ignore possible errors caused by the sequential execution of a) getting OS ScheduleTable status and b) performing the synchronization (e.g., someone else might have called a service to stop the OS

SCHEDULETABLE\_RUNNING or SCHEDULETABLE\_RUNNING\_SYNCHRONOUS.

when the associated Synchronized Time Base is synchronized, i.e., if

⌋(RS\_TS\_00037, RS\_TS\_00032)

**[SWS\_StbM\_00302]**⌈

**[SWS\_StbM\_00303]**⌈

have a duration of 1 us.

**[SWS\_StbM\_00077]**⌈

⌋(RS\_TS\_00032)

synchronization.

**[SWS\_StbM\_00092]**⌈

TIMEOUT = 0 and

TIMELEAP\_PAST = 0

⌋(SRS\_BSW\_00429, RS\_TS\_00032)

ScheduleTable in the meantime).

⌋(RS\_TS\_00032)

SyncScheduleTable().

the execution of OS ScheduleTables.

⌋(RS\_TS\_00037, RS\_TS\_00032)

GLOBAL\_TIME\_BASE = 1 and

 SYNC\_TO\_GATEWAY = 0 and TIMELEAP\_FUTURE = 0 and

container referenced by **[ECUC\\_StbM\\_00007 :](#page-196-2)** ).

OS counter value of the associated OS ScheduleTable.

73 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

The StbM shall support the Global Time precision measurement for a Time Base, if

To verify the precision of each Local Time Base compared to the Global Time Base a recording mechanism shall be optionally supported for Time Slaves and Time

In principle, the StbM takes a snapshot of all required data at the point in time, where a synchronization event takes place. The StbM provides access to those values by an actively pushed API function on each successful assembled data block. An Off-Board Tester collects each block and calculates the precision afterwards and

How and by which protocol the data will be transferred to the Off-Board Tester will be

StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-176-0)** ) is set to TRUE.

maintains a history of recorded blocks and their elements accordingly.

**7.3.12.2 Global Time Precision Measurement Support**

<span id="page-73-0"></span>**7.3.12 Time Recording**

**7.3.12.1 General**

<span id="page-73-2"></span>**[SWS\_StbM\_00307]**⌈

specified by the Application.

<span id="page-73-1"></span>**[SWS\_StbM\_00428]**⌈

⌋(RS\_TS\_00034)

Gateways.

74 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Figure 12: Simplified view how the recorded Time Base related snapshot data are taken**

**Range Bytes Type / Unit**

The StbM shall do Global Time precision measurement only for Synchronized Time Bases and Offset Time Bases, for which StbMIsSystemWideGlobalTimeMaster

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-73-1)** and **[\[SWS\\_StbM\\_00307\]](#page-73-2)**) for the Time Base, the StbM shall establish a table to record

values depending on the Synchronized Time Base with the following structure:

**plicity**

SynchronizedTimeDomain 1 0..15 1 uint8

HWprescaler 1 0..4294967295 4 uint32

HWfrequency 1 0..4294967295 4 uint32 / Hz

VirtualLocalTimeLow 1 0..4294967295 4 uint32 / nanoseconds

PathDelay 1 0..4294967295 4 uint32 / nanoseconds

(**[ECUC\\_StbM\\_00036 :](#page-179-0) :** ) is set to FALSE.

**Record Table Element Multi-**

**7.3.12.2.1 Synchronized Time Base Record Table**

**Header** 1 9

**Block 0** 1 27

GlbSeconds 1 0..4294967295 4

GlbNanoSeconds 1 0..999999999 4

TimeBaseStatus 1 0..255 1

RateDeviation 1 0..+-32000 2

LocSeconds 1 0..4294967295 4

LocNanoSeconds 1 0..999999999 4

⌋ (RS\_TS\_00034)

**[SWS\_StbM\_00308]**⌈

**Block 1** …

…

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00309]**⌈

**… Block** (Block-Count-1)

75 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-73-1)** and **[\[SWS\\_StbM\\_00307\]](#page-73-2)**) for the Time Base, StbMClockfrequency (**[ECUC\\_StbM\\_00051 :](#page-189-2)** ) shall be mapped to the Header Element HWfrequency of the table belonging to the Synchronized Time Base unless the Virtual Local Time for

AUTOSAR CP R21-11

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

the Time Base is provided by a Timesync module. In this case, HWfrequency shall

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-73-1)** and **[\[SWS\\_StbM\\_00307\]](#page-73-2)**) for the Time Base, StbMClockprescaler (**[ECUC\\_StbM\\_00052 :](#page-189-3)** ) shall be mapped to the Header Element HWprescaler of the table belonging to the Synchronized Time Base unless the Virtual Local Time for the Time Base is provided by a Timesync module. In this case, HWprescaler shall

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-73-1)** and **[\[SWS\\_StbM\\_00307\]](#page-73-2)**) for the Time Base, the Synchronized Time Base Record Table shall contain a history of as many blocks as configured by

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-73-1)** and **[\[SWS\\_StbM\\_00307\]](#page-73-2)**) for the Time Base, the StbM shall establish a table to record

**Range Bytes Type / Unit**

StbM\_TimeStampType.

StbM\_TimeStampType.

StbM\_TimeStampType. StbM\_TimeBaseStatusType

seconds

nanoseconds

StbMSyncTimeRecordTableBlockCount (**[ECUC\\_StbM\\_00058 :](#page-192-0)** ).

values depending on the Offset Time Base with the following structure:

OffsetTimeDomain 1 16..31 1 uint8

**Multiplicity**

GlbSeconds 1 0..4294967295 4

GlbNanoSeconds 1 0..999999999 4

TimeBaseStatus 1 0..255 1

**Header** 1 1

**Block 0** 1 9

**7.3.12.2.2 Offset Time Base Record Table**

be set to 1000000000.

**[SWS\_StbM\_00310]**⌈

⌋(RS\_TS\_00034)

be set to 1.

⌋(RS\_TS\_00034)

⌋(RS\_TS\_00034)

**Block 1** …

…

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00383]**⌈

**Table 1: Offset Time Base Record Table**

**… Block** (Block-Count-1)

**[SWS\_StbM\_00311]**⌈

**Record Table Element**

**[SWS\_StbM\_00382]**⌈

76 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-73-1)**) for the Time Base, the Offset Time Base Record Table shall contain a history of as many blocks as configured by StbMOffsetTimeRecordTableBlockCount

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-73-1)** for the Time Base, on an invocation of StbM\_BusSetGlobalTime() the StbM shall

has yet occurred to pass all blocks with their elements to the application, the StbM shall again overwrite the block containing the oldest measurement data with the

**Note:** From the implementation point of view, this mechanism belongs to a ring

For Synchronized Time Bases, if Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-73-1)** and **[\[SWS\\_StbM\\_00307\]](#page-73-2)**) for the Time Base, on an invocation of StbM\_BusSetGlobalTime() the StbM shall write the block elements

to the related measurement recording table before updating the Main Time Tuple (i.e., updating the Local Time Base by the Global Time Base). LocSeconds and LocNanoSeconds are the elements of the Global Time part of the Synclocal Time

For Synchronized Time Bases, if Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-73-1)** and **[\[SWS\\_StbM\\_00307\]](#page-73-2)**) for the Time Base, on an invocation of StbM\_BusSetGlobalTime() the StbM shall write the block elements

buffer concept in case data cannot be forwarded to the Application fast enough.

(**[ECUC\\_StbM\\_00059 :](#page-191-1)** ).

**[SWS\_StbM\_00312]**⌈

incoming measurement data.

 LocSeconds and LocNanoSeconds

Tuple (i.e., TLSync , see **[\[SWS\\_StbM\\_00438\]](#page-42-0)**).

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00313]**⌈

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00314]**⌈

GlbSeconds,

GlbNanoSeconds,

 RateDeviation, TimeBaseStatus

PathDelay

VirtualLocalTimeLow,

**7.3.12.2.3 Snapshot Conditions**

update all elements of the block of the recording table.

If all blocks have been written and no notification via

 SyncTimeRecordBlockCallback<TimeBase> or OffsetTimeRecordBlockCallback<TimeBase>

⌋(RS\_TS\_00034)

77 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

after updating the Local Time Base by the Global Time Base).

to the related measurement recording table after updating the Main Time Tuple (i.e.,

GlbSeconds, GlbNanoSeconds are the elements of the Global Time part of the Updated Rx Time Tuple (i.e., TGRx); VirtualLocalTimeLow is the nanosecondsLo element of the Virtual Local Time part of the Updated Rx Time

**Note:** PathDelay will be retrieved from the <Bus>TSyn module as PathDelay

For Offset Time Bases, if Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-73-1)** and **[\[SWS\\_StbM\\_00307\]](#page-73-2)**) for the Time Base, on an invocation of StbM\_BusSetGlobalTime() the StbM shall write the block elements GlbSeconds, GlbNanoSeconds and TimeBaseStatus to the related

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-73-1)** and **[\[SWS\\_StbM\\_00307\]](#page-73-2)**) for the Time Base, the application collects the contents of the header of the Synchronized Time Base Record Table by calling

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-73-1)** and **[\[SWS\\_StbM\\_00307\]](#page-73-2)**) for the Time Base, the application collects the contents of the header of the Offset Time Base Record Table by calling

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-73-1)** and **[\[SWS\\_StbM\\_00307\]](#page-73-2)**) for the Time Base, the StbM shall notify the Application by calling SyncTimeRecordBlockCallback<TimeBase> in the next StbM\_MainFunction() call cycle block by block (i.e., repeatedly) for all unread blocks (i.e., containing data that has yet not been passed to the Application), starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order), the block containing the newest data

member of parameter measureDataPtr of StbM\_BusSetGlobalTime().

Tuple (i.e., TVRx). ⌋(RS\_TS\_00034)

**[SWS\_StbM\_00388]**⌈

⌋(RS\_TS\_00034)

⌋(RS\_TS\_00034)

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00317]**⌈

shall be passed last.

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00318]**⌈

processed by the Application.

**[SWS\_StbM\_00316]**⌈

**[SWS\_StbM\_00315]**⌈

measurement recording table.

StbM\_GetSyncTimeRecordHead().

StbM\_GetOffsetTimeRecordHead().

78 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

The StbM shall ensure data integrity: a block shall not be passed if it currently being overwritten and a block that is passed shall be prevented from being overwritten until

If Global Time Precision Measurement is enabled (refer to **[\[SWS\\_StbM\\_00428\]](#page-73-1)** and **[\[SWS\\_StbM\\_00307\]](#page-73-2)**) for the Time Base, the StbM shall notify the Application by calling OffsetTimeRecordBlockCallback<TimeBase> in the next StbM\_MainFunction() call cycle block by block (i.e., repeatedly) for all unread blocks (i.e., containing data that has yet not been passed to the Application), starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order), the block containing the newest data

The StbM shall ensure data integrity: a block shall not be passed if it currently being overwritten and a block that is passed shall be prevented from being overwritten until

[Figure 13](#page-79-1) outlines the basic concept of the "Time Validation" feature. Time Slaves, Time Masters and Time Gateways collect information on the time synchronization process from the corresponding Timesync modules, to allow for, e.g. predicting the Global Time of Sync ingress events based on their local instance of the Global Time

(by using the Synclocal Time Tuple) and make this information available to the application (i.e. to an SWC). In doing so one application can check peer-wise whether a Master and a neighboring Slave agree upon the current Global Time.

The predictions, etc. may be locally analyzed by the application to detect any

in the "Time Validation" is also shared with a Validator SWC which may run

time base is established among all peers or not. The Validator constitutes

information from all entities via a user defined feedback channel.

impairments quickly with the desired safety integrity. Furthermore, information on the time synchronization process between all Time Masters and Slaves that participate

anywhere in the network, e.g. on the Global Time Master. The Validator SWC has therefore global system view which allows the Validator to check whether a coherent

simultaneously a single authorization instance that can assess the safety integrity of the overall system with the desired ASIL. The Validator receives the necessary

The Time Validation feature only provides service interfaces to the application. The feedback channel and the actual validation performed by the respective SWCs is not standardized in AUTOSAR. It is done in a user defined way on application level.

shall be passed last.

⌋(RS\_TS\_00034)

processed by the Application.

**7.3.12.3 Time Validation Support**

79 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Ingress

TimeBaseProviderNotification\_<bus>.SetSlaveTimingData()

**Type Description**

Sample Slave's Local Time (Local Instance of Global Time) at Sync

Reveive Global Time at Sync Egress (from Master)

Time Slave (StbM + <bus>TSyn>)

Send Slave Timing Information to Validator Local Time at Sync Ingress and received Global Time

The StbM shall record timing data for Time Validation for Synchronized Time Bases (refer to **[ECUC\\_StbM\\_00021 :](#page-181-1)** StbMSynchronizedTimeBase), which have Time Validation enabled (i.e., **[ECUC\\_StbM\\_00072 :](#page-193-1)** SbMTimeValidation is

 which has Time Validation enabled (refer to **[\[SWS\\_StbM\\_00465\]](#page-79-2)**) and which is mapped to a Slave Communication Port in a Timesync module the StbM shall manage a Time Slave Validation Record table with the following

**sd StbM Time Validation Concept**

Time Master (StbM + <bus>TSyn)

Validator Slave Application

AUTOSAR Sync Message()

AUTOSAR Followup Message()

Master Application

Sample Master's Local Time (= Global Time) at Sync Egress

TimeBaseProviderNotification\_<bus>.SetMasterTimingData()

Compare Time Slave Timing Information to corresponding Time Master Timing

<span id="page-79-1"></span>**Figure 13 : Concept of Time Validation**

Information

<span id="page-79-2"></span>**[SWS\_StbM\_00465]**⌈

configured).

structure:

**…**

**Block**

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00466]**⌈ For each Time Base,

<span id="page-79-0"></span>**7.3.12.3.1 Record Tables**

**7.3.12.3.1.1 Time Slave/Master**

**Block Structure** 

**Block 0** <bus>SlaveTimingData StbM\_<bus>TimeSlaveMeasure

**Block 1** <bus>SlaveTimingData StbM\_<bus>TimeSlaveMeasure

**Element**

User Defined Message()

Send Master Timing Information to Validator Local Time at Sync Egress and corresponding Global Time

User Defined Message()

80 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

mentType

mentType

AUTOSAR CP R21-11

Do a local plausibility check by comparing received Global Time (from Master) to corresponding Local Time at Sync Ingress on Time Slave side

Bus specific structure to capture Time Slave Validation recording

data

(of block in the Time Slave Validation Record Table)

StbM\_CanTimeSlaveMeasurementType

StbM\_FrTimeSlaveMeasurementType

StbM\_EthTimeSlaveMeasurementType

**Type Description**

Bus specific structure to capture Time Master

Master

Validation recording data of a Time

(StbMTime-Validation-RecordTable-BlockCount

⌋**(RS\_TS\_00034)**

**Timesync Module**

⌋(RS\_TS\_00034) **[SWS\_StbM\_00468]**⌈ For each Time Base,

CanTSyn

FrTSyn

EthTSyn

structure:

**… Block** (StbMTime-Validation-RecordTable-BlockCount -

1)

**[SWS\_StbM\_00467]**⌈

(which provides timing record data)

(by StbM\_CanSetSlaveTimingData())

(by StbM\_FrSetSlaveTimingData())

(by StbM\_EthSetSlaveTimingData())

<span id="page-80-0"></span>**Table 2: Time Slave Validation Record Table**

Validation Record Table of the corresponding Time Base.

**Table 3:Type Mapping for Time Slave Validation Record Table**

**Block Structure** 

**Element**

<span id="page-80-1"></span>**Table 4:Time Master Validatioin Record Table**

-1)

81 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

The type of the blocks in the Time Slave Validation Record Table [\(Table 2\)](#page-80-0) shall depend on the Timesync Module, which provides the data for the Time Slave

**Type** 

 which has Time Validation enabled (refer to **[\[SWS\\_StbM\\_00465\]](#page-79-2)**) and which is mapped to a Master Communication Port in a Timesync module the StbM shall manage a Time Master Validation Record Table with the following

mentType

mentType

**Block 0** <bus>MasterTimingData StbM\_<bus>TimeMasterMeasure

**Block 1** <bus>MasterTimingData StbM\_<bus>TimeMasterMeasure

(of block in the Time Master Validation Record Table)

StbM\_CanTimeMasterMeasurementType

StbM\_FrTimeMasterMeasurementType

StbM\_EthTimeMasterMeasurementType

The type of the blocks in the Time Master Validation Record Table [\(Table 4\)](#page-80-1) shall depend on the Timesync Module, which provides the data for the Time Master

**Type** 

**Note:** The <bus>TSynSynchronizedTimeBaseRef parameter in the configuration of the Timesync Modules defines, which Timesync module is linked to which Time Base in the StbM, and hence determines which Timesync Module provides the data for Time Master/Slave Validation Record Table of the Time Base.

**Note:** If the StbM is configured to be a Time Gateway for a Time Base with Time Validation enabled, one Time Slave Validation Record Table and one Time Master

Validation Record Tables are maintained for that Time Base by the StbM.

has Time Validation enabled (refer to **[\[SWS\\_StbM\\_00465\]](#page-79-2)**) and

**Block 0** pdelayInitiatorData StbM\_PdelayInitiatorMeasur

**Block 1** pdelayInitiatorData StbM\_PdelayInitiatorMeasur

 is mapped to a Slave Communication Port on an Ethernet Time Domain the StbM shall manage a Pdelay Initiator Time Validation Record Table with the

**Block Structure Element Type Description**

ementType

ementType

Validation Record Table of the corresponding Time Base.

**Table 5:Type Mapping for Time Master Validation Record Table**

⌋(RS\_TS\_00034)

**Timesync Module**

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00522]**⌈

following structure:

**… Block** (StbMTime-Validation-RecordTable-

For each Time Base, which

CanTSyn

FrTSyn

EthTSyn

**[SWS\_StbM\_00469]**⌈

(which provides timing record data)

(by StbM\_CanSetMasterTimingData())

(by StbM\_FrSetMasterTimingData())

(by StbM\_EthSetMasterTimingData())

**7.3.12.3.1.2 Pdelay Initiator/Responder**

82 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

AUTOSAR CP R21-11

Structure to capture Time Validation recording data of a PdelayInitiator

BlockCount -1)

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00523]**⌈

following structure:

⌋(RS\_TS\_00034)

**7.3.12.3.1.3 Common**

**[SWS\_StbM\_00470]**⌈

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00471]**⌈

**7.3.12.3.2.1 Time Slave/Master**

**… Block** (StbMTime-Validation-RecordTable-BlockCount -1)

Each

For each Time Base, which

<span id="page-82-0"></span>**Table 6: Pdelay Initiator Validation Record Table**

has Time Validation enabled (refer to **[\[SWS\\_StbM\\_00465\]](#page-79-2)**) and

**Block 0** pdelayResponderData StbM\_PdelayResponderMea

**Block 1** pdelayResponderData StbM\_PdelayResponderMea

 Time Slave Validation Record Table [\(Table 2\)](#page-80-0) and Time Master Validation Record Table [\(Table 4\)](#page-80-1) Pdelay Initiator Validation Record Table [\(Table 6\)](#page-82-0) Pdelay Responder Validation Record Table [\(Table 7\)](#page-82-1)

**7.3.12.3.2 Time Validation Snapshot Conditions**

<span id="page-82-1"></span>**Table 7: Pdelay Responder Validation Record Table**

 is mapped to a Master Communication Port on an Ethernet Time Domain the StbM shall manage a Pdelay Responder Validation Record Table with the

**Block Structure Element Type Description**

surementType

surementType

83 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

If Time Validation is enabled for a Time Base (refer to **[SWS\_StbM\_00464]** and **[\[SWS\\_StbM\\_00465\]](#page-79-2)**), upon invocation of StbM\_<bus>SetSlaveTimingData()

shall contain as many blocks as configured by

StbMTimeVadidationRecordTableBlockCount (**[ECUC\\_StbM\\_00073 :](#page-193-2)** ).

AUTOSAR CP R21-11

Structure to capture Time Validation recording data of a PdelayResponder

the StbM shall copy the content of the structure, which is passed by parameter measureDataPtr, to the next free <bus>SlaveTimingData block of the Time

<bus>SlaveTimingData.referenceGlobalTimestamp as TLSync (refer

<bus>SlaveTimingData.referenceLocalTimestamp as TVSyn (refer to

(i.e., to the value of the Synclocal Time Tuple as set by the preceding call of

If no free block is available in the Time Slave Validation Record Table of a Time Base (i.e., all blocks have been written and no notification via operation SetSlaveTimingData of port TimeBaseProviderNotification\_{bus}\_{TimeBase} has yet occurred to pass all blocks to the application), the StbM shall overwrite the block containing the oldest measurement data upon invocation of

If Time Validation is enabled for a Time Base (refer to **SWS\_StbM\_00464**,**[SWS\\_StbM\\_00465](#page-79-2)**), upon invocation of StbM\_<bus>SetMasterTimingData() the StbM shall copy the content of the structure, which is passed by parameter measureDataPtr, to the next free block <bus>MasterTimingData of the Time Master Validation Record Table [\(Table 4\)](#page-80-1) of

If no free block is available in a Time Master Validation Record Table of a Time Base (i.e., all blocks have been written and no notification via SetMasterTimingData of port TimeBaseProviderNotification\_{bus}\_{TB\_Name} has yet occurred to pass all blocks to the application), the StbM shall overwrite the block containing the oldest measurement data upon invocation of

Slave Validation Record Table [\(Table 2\)](#page-80-0) of that Time Base.

The StbM shall then shall set the value of the block element

to **[\[SWS\\_StbM\\_00438\]](#page-42-0)**) and

StbM\_<bus>SetSlaveTimingData().

StbM\_<bus>SetMasterTimingData().

**[\[SWS\\_StbM\\_00438\]](#page-42-0)**).

StbM\_BusSetGlobalTime()).

⌋(RS\_TS\_00034)

⌋(RS\_TS\_00034)

that Time Base. ⌋(RS\_TS\_00034)

**[SWS\_StbM\_00474]**⌈

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00475]**⌈ For each Time Base,

**[SWS\_StbM\_00473]**⌈

**[SWS\_StbM\_00472]**⌈

84 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Note:** From the implementation point of view, this mechanism belongs to a ring

buffer concept in case data cannot be forwarded to the application fast enough.

 which has Time Validation enabled (refer to **[SWS\\_StbM\\_00465](#page-79-2)**) and for which the StbM is configured as a Time Slave or Time Gateway

the StbM shall check within each StbM\_MainFunction() call, if new blocks (i.e., containing data that has not yet been passed to the application) have been written in

If so, the StbM shall pass all new blocks to the application by (repeatedly, block by block) calling operation SetSlaveTimingData of port

The StbM shall pass the blocks starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order).

 which has Time Validation enabled (refer to **[SWS\\_StbM\\_00465](#page-79-2)**) and for which the StbM is configured as a Time Master or Time Gateway

the StbM shall check within each StbM\_MainFunction(), if new blocks (i.e., containing data that has not yet been passed to the application) have been written to

If so, the StbM shall pass all new blocks to the application by (repeatedly, block by block) calling operation SetMasterTimingData of port

The StbM shall pass the blocks starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order).

If Time Validation is enabled for a Time Base (refer to **[SWS\\_StbM\\_00465](#page-79-2)**), upon invocation of StbM\_EthSetPdelayInitiatorData() the StbM shall write the content of the structure, which is passed by parameter measureDataPtr, to the next free block pdelayInitiatorData of the corresponding Pdelay Initiator

the Time Slave Validation Record Table [\(Table 2\)](#page-80-0).

TimeBaseProviderNotification\_{bus}\_{TimeBase}.

The block containing the newest data shall be passed last.

the Time Master Validation Record Table [\(Table 4\)](#page-80-1).

TimeBaseProviderNotification\_{bus}\_{TimeBase}.

The block containing the newest data shall be passed last.

Validation Record Table [\(Table 6\)](#page-82-0) of that Time Base.

**7.3.12.3.2.2 Pdelay Initiator/Responder**

SetPdelayInitiatorData of port

⌋(RS\_TS\_00034)

⌋(RS\_TS\_00034)

⌋(RS\_TS\_00034)

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00524]**⌈

**[SWS\_StbM\_00478]**⌈

**[SWS\_StbM\_00476]**⌈ For each Time Base,

85 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

If no free block is available in the Pdelay Initiator Validation Record Table of a Time

TimeBaseProviderNotification\_Eth\_{TimeBase} has yet occurred to pass all blocks to the application), the StbM shall overwrite the block containing the oldest measurement data upon invocation of StbM\_EthSetPdelayInitiatorData().

Base (i.e., all blocks have been written and no notification via operation

**[SWS\_StbM\_00479]**⌈

**[SWS\_StbM\_00480]**⌈

⌋(RS\_TS\_00034)

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00481]**⌈

For each Time Base, which

**[SWS\_StbM\_00525]**⌈

Table [\(Table 7\)](#page-82-1) of that Time Base.

For each Time Base, which

has Time Validation enabled (refer to **[SWS\\_StbM\\_00465](#page-79-2)**) and

block containing the newest data shall be passed last. ⌋(RS\_TS\_00034)

the Pdelay Initiator Validation Record Table [\(Table 6\)](#page-82-0).

If Time Validation is enabled for a Time Base (refer to

**SWS\_StbM\_00464**,**[SWS\\_StbM\\_00465](#page-79-2)**), upon invocation of

TimeBaseProviderNotification\_Eth\_{TimeBase}.

 is mapped to a Slave Communication Port on an Ethernet Time Domain, the StbM shall check within each StbM\_MainFunction(), if new blocks (i.e., containing data that has not yet been passed to the application) have been written to

If so, the StbM shall pass all new blocks to the application by (repeatedly, block by block) calling operation SetPdelayInitiatorData of port

The StbM shall pass the blocks starting with the block containing the oldest data and followed by the blocks in ascending order regarding their age (i.e., FIFO order). The

StbM\_EthSetPdelayResponderData() the StbM shall write the content of the structure, which is passed by parameter measureDataPtr, to the next free block PdelayResponderData of the corresponding Pdelay Responder Validation Record

If no free block is available in the Pdelay Responder Validation Record Table of a Time Base (i.e., all blocks have been written and no notification via operation SetPdelayResponderData of port TimeBaseProviderNotification\_Eth\_{TimeBase} has yet occurred to pass all blocks to the application), the StbM shall overwrite the block containing the oldest measurement data upon invocation of StbM\_EthSetPdelayResponderData().

has Time Validation enabled (refer to **[SWS\\_StbM\\_00465](#page-79-2)**) and

the Pdelay Responder Validation Record Table [\(Table 7\)](#page-82-1).

TimeBaseProviderNotification\_Eth\_{TimeBase}.

86 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

If so, the StbM shall pass all new blocks to the application by (repeatedly, block by block) calling operation SetPdelayResponderData of port

 is mapped to a Master Communication Port on an Ethernet Time Domain, the StbM shall check within each StbM\_MainFunction(), if new blocks (i.e., containing data that has not yet been passed to the application) have been written to

The StbM shall pass the blocks starting with the block containing the oldest data and followed by the blocks in ascending order regarding their age (i.e., FIFO order). The

If a block is currently being overwritten, it shall not be passed to the application.

If a block is currently passed to the application, it shall not be overwritten until

User defined Time Base Providers are implemented by a CDD module. Details of the interaction between the StbM and such a CDD module are described in section

The StbM needs to ensure the precision of Synchronized Time Bases (i.e. the Global Time). Therefore, it needs to ensure processing APIs reporting current timestamps

The StbM module shall apply appropriate mechanisms to allow calls of its APIs from

according to [\[19\].](#page-13-2) This is only possible in a synchronous processing directly in the caller context. Means all these APIs are executed in different context and StbM needs to protect the access to according data with multi-core capable means.

without any delay, even so APIs need to support Master/Satellite-approach

other partitions than its main function, e.g. by providing a StbM satellite.

they are called in other partitions than StbM module is assigned to.

partition, which the StbM/main function is allocated to.

Parameter **[ECUC\\_StbM\\_00069 :](#page-177-1)** StbMEcucPartitionRef references the

block containing the newest data shall be passed last.

The StbM shall ensure data integrity of the blocks in the

 Time Slave Validation Record Table [\(Table 2\)](#page-80-0) and Time Master Validation Record Table [\(Table 4\)](#page-80-1) and Pdelay Initiator Validation Record Table [\(Table 6\)](#page-82-0) and Pdelay Responder Validation Record Table [\(Table 7\)](#page-82-1).

<span id="page-86-0"></span>**7.3.13 Interaction with User Defined Timesync Module (CDD)** 

⌋(RS\_TS\_00034)

**7.3.12.3.2.3 Common**

**[SWS\_StbM\_00477]**⌈

processed by the application.

<span id="page-86-1"></span>"Interfacing with StbM module" of [\[16\].](#page-12-7)

**7.4 Multicore Distribution**

**[SWS\_StbM\_00513]**⌈

⌋(SRS\_BSW\_00459)

**[SWS\_StbM\_00514]**⌈

**Note:** 

⌋(RS\_TS\_00034)

87 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

The StbM module shall ensure to keep the synchronous contract of its APIs, even so

For any StbM API service other than StbM\_Init() and StbM\_GetVersion() all out parameters shall remain untouched, if an error occurs during execution of that

**Note:** For further details refer to the chapter 7.2 "Error Handling" in

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[14\]](#page-12-4) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value*

API called with invalid time base ID STBM\_E\_PARAM 0x0A

API called while StbM is not initialized STBM\_E\_UNINIT 0x0B

API called with invalid pointer in parameter list STBM\_E\_PARAM\_POINTER 0x10

StbM\_Init called with an invalid configuration pointer STBM\_E\_INIT\_FAILED 0x11

API disabled by configuration STBM\_E\_SERVICE\_DISABLED 0x12

API called with invalid timestamp STBM\_E\_PARAM\_TIMESTAMP 0x25

API called with invalid user data STBM\_E\_PARAM\_USERDATA 0x26

⌋(SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00327,

<span id="page-87-1"></span>*SWS\_BSWGeneral* and chapter [8](#page-89-0) for API specific error handling.

<span id="page-87-0"></span>⌋(SRS\_BSW\_00459)

**7.5 Error Handling**

**7.6 Error Classification**

may occur in BSW modules.

<span id="page-87-2"></span>the respective subsections below.

**7.6.1 Development Errors**

**[SWS\_StbM\_00041]**⌈

SRS\_BSW\_00323)

<span id="page-87-3"></span>**7.6.2 Runtime Errors**

There are no runtime errors.

**[SWS\_StbM\_00199]**⌈

API service.

⌋(RS\_TS\_00025)

88 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-88-0"></span>**7.6.3 Transient Faults**

<span id="page-88-1"></span>There are no transient faults.

**7.6.4 Production Errors**

**7.7 Version Check**

<span id="page-88-2"></span>There are no production errors.

**7.6.5 Extended Production Errors**

<span id="page-88-3"></span>There are no extended production errors.

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

89 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-89-0"></span>**8 API specification**

<span id="page-89-2"></span>**8.1.1 Imported types** 

**[SWS\_StbM\_00051]**⌈

In this chapter, all types included from the following modules are listed:

Can Can\_GeneralTypes.h Can\_TimeStampType (draft)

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

<span id="page-89-1"></span>**8.1 API**

Eth

Gpt

Os

Std

⌋(SRS\_BSW\_00301)

90 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-90-0"></span>**8.1.2 Type definitions**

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

91 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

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

92 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-92-0"></span>**8.1.3 Function definitions**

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

93 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

const StbM\_ConfigType\* ConfigPtr

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* StbM.h

0 before any APIs of the StbM are called.

function has been called.

**[SWS\_StbM\_00100]**⌈

⌋(SRS\_BSW\_00406)

**[SWS\_StbM\_00121]**⌈

⌋(SRS\_BSW\_00406)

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

94 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

timeStamp Current time stamp that is valid at this time

E\_NOT\_OK: failed

Returns a time value (Local Time Base derived from Global Time Base) in standard

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

userData User data of the Time Base

⌋(RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00029, RS\_TS\_00030, RS\_TS\_00031,

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_GetCurrentTime() shall report to DET the development error

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_GetCurrentTime() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp

STBM\_E\_PARAM, if called with a parameter timeBaseId, which is

*Return value* Std\_ReturnType E\_OK: successful

format.

function call).

 within the reserved value range. ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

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

95 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Std\_ReturnType StbM\_GetCurrentTimeExtended ( StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_TimeStampExtendedType\* timeStamp,

StbM\_UserDataType\* userData

*Reentrancy* Non Reentrant

*(in)* timeBaseId time base reference

*Return value* Std\_ReturnType E\_OK: successful

extended format.

function call).

 within the reserved value range. ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.5 StbM\_GetCurrentVirtualLocalTime**

)

*Service Name* StbM\_GetCurrentVirtualLocalTime

⌋(RS\_TS\_00005, RS\_TS\_00014)

timeStamp Current time stamp that is valid at this time

E\_NOT\_OK: failed

Returns a time value (Local Time Base derived from Global Time Base) in

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_GetCurrentTimeExtended() shall report to DET the development error

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_GetCurrentTimeExtended() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp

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

96 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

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

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x0b

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**[SWS\_StbM\_00444]**⌈

localTimePtr.

⌋(RS\_TS\_00006, RS\_TS\_00008)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

 is within the reserved value range. ⌋ ( SRS\_BSW\_00386, SRS\_BSW\_00323)

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

*Parameters (out)* localTimePtr Current Virtual Local Time value

*Description* Returns the Virtual Local Time of the referenced Time Base.

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_GetCurrentVirtualLocalTime () shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

**[SWS\_StbM\_00445]**⌈If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012](#page-175-1) :** ) is set to TRUE, StbM\_GetCurrentVirtualLocalTime () shall report to DET the development error STBM\_E\_PARAM, if called with a parameter timeBaseId, which

Std\_ReturnType StbM\_SetGlobalTime (

 StbM\_SynchronizedTimeBaseType timeBaseId, const StbM\_TimeStampType\* timeStamp, const StbM\_UserDataType\* userData

timeBaseId time base reference

timeStamp New time stamp

97 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

userData New user data (if not NULL)

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_SetGlobalTime() shall report to DET the development error

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_SetGlobalTime() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp.

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_SetGlobalTime() shall report to DET the development error STBM\_E\_PARAM\_TIMESTAMP, if called with a parameter timeStamp that contains

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_SetGlobalTime() shall report to DET the development error STBM\_E\_PARAM\_USERDATA, if called with an invalid value of parameter userData,

E\_NOT\_OK: failed

Allows the Customers to set the new global time that has to be valid for the system, which will be sent to the busses. This function will be used if a Time Master is

*Return value* Std\_ReturnType E\_OK: successful

STBM\_E\_PARAM, if called with a parameter timeBaseId, which is

invalid elements (e.g., nanoseconds part > 999999999 ns).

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

 within the reserved value range. ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋( SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋( SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(RS\_TS\_00029, RS\_TS\_00010)

98 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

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

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_UpdateGlobalTime() shall report to DET the development error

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

 within the reserved value range. ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(RS\_TS\_00010)

*(in)*

*[hex]* 0x10

99 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_UpdateGlobalTime() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp.

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_UpdateGlobalTime() shall report to DET the development error STBM\_E\_PARAM\_TIMESTAMP, if called with a parameter timeStamp that contains

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_UpdateGlobalTime() shall report to DET the development error STBM\_E\_PARAM\_USERDATA, if called with an invalid value of parameter userData,

Std\_ReturnType StbM\_SetUserData (

const StbM\_UserDataType\* userData

StbM\_SynchronizedTimeBaseType timeBaseId,

timeBaseId Time Base reference

userData New User Data

*Description* Allows the Customers to set the new User Data that has to be valid for the

*Return value* Std\_ReturnType E\_OK: successful

system, which will be sent to the busses.

invalid elements (e.g., nanoseconds part > 999999999 ns).

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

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

100 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

E\_NOT\_OK: failed

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_SetUserData() shall report to DET the development error STBM\_E\_PARAM,

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_SetUserData() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter userData.

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_SetUserData() shall report to DET the development error STBM\_E\_PARAM\_USERDATA, if called with an invalid value of parameter userData,

Std\_ReturnType StbM\_SetOffset (

timeBaseId time base reference

*Return value* Std\_ReturnType E\_OK: successful

timeStamp New offset time stamp

 StbM\_SynchronizedTimeBaseType timeBaseId, const StbM\_TimeStampType\* timeStamp, const StbM\_UserDataType\* userData

if called with a parameter timeBaseId, which

 is within the reserved value range. ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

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

101 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

E\_NOT\_OK: failed

*Description* Allows the Customers and the Timesync Modules to set the Offset Time and the

userData New User Data (Or NULL if no new user data is provided)

User Data.

called with a parameter timeBaseId, which

 is within the reserved value range. ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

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

102 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

StbM\_SynchronizedTimeBaseType timeBaseId,

Std\_ReturnType StbM\_GetOffset (

 StbM\_TimeStampType\* timeStamp, StbM\_UserDataType\* userData

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_SetOffset() shall report to DET the development error STBM\_E\_PARAM, if

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_SetOffset() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp.

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_SetOffset() shall report to DET the development error STBM\_E\_PARAM\_TIMESTAMP, if called with a parameter timeStamp that contains

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_SetOffset() shall report to DET the development error STBM\_E\_PARAM\_USERDATA, if called with an invalid value of parameter userData,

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

 is within the reserved value range. ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.11 StbM\_BusGetCurrentTime**

*Service Name* StbM\_BusGetCurrentTime

)

timeStamp Current Offset Time value

userData Current User Data

*Description* Allows the Timesync Modules to get the current Offset Time and User Data.

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_GetOffset() shall report to DET the development error STBM\_E\_PARAM, if

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_GetOffset() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeStamp

103 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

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

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_BusGetCurrentTime() shall report to DET the development error

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_BusGetCurrentTime() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

userData User data of the Time Base

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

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

is not configured or

*Parameters (in)* timeBaseId Time Base reference

globalTime

Ptr

Type

 refers to an Offset Time Base or refers to a Pure Local Time Base or

 is within the reserved value range. ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

globalTimePtr, localTimePtr or userData.

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.12 StbM\_BusSetGlobalTime**

*Service Name* StbM\_BusSetGlobalTime

104 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Std\_ReturnType StbM\_BusSetGlobalTime ( StbM\_SynchronizedTimeBaseType timeBaseId, const StbM\_TimeStampType\* globalTimePtr,

const StbM\_UserDataType\* userDataPtr,

timeBaseId Time Base reference

globalTimePtr New Global Time value

measureDataPtr New measurement data

Time

E\_NOT\_OK: failed

*Description* Allows the Time Base Provider Modules to forward a new Global Time tuple (i.e.,

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_BusSetGlobalTime() shall report to DET the development error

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

globalTimePtr

**Note:**

is not configured or

*Return value* Std\_ReturnType E\_OK: successful

refers to a Pure Local Time Base or

 is within the reserved value range ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

Rx Time Tuple) to the StbM.

⌋(RS\_TS\_00007, RS\_TS\_00030, RS\_TS\_00031, RS\_TS\_00034)

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

 const StbM\_MeasurementType\* measureDataPtr, const StbM\_VirtualLocalTimeType\* localTimePtr

105 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_BusSetGlobalTime() shall report to DET the development error

A parameter timeBaseId within the reserved value range indicates legacy use.

STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_BusSetGlobalTime() shall report to DET the development error STBM\_E\_PARAM\_TIMESTAMP, if called with a parameter timeStamp that contains

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_BusSetGlobalTime() shall report to DET the development error STBM\_E\_PARAM\_USERDATA, if called with an invalid value of parameter userData,

> Std\_ReturnType StbM\_GetRateDeviation ( StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_RateDeviationType\* rateDeviation

 measureDataPtr localTimePtr

**[SWS\_StbM\_00455]**⌈

**[SWS\_StbM\_00456]**⌈

**[SWS\_StbM\_00378]**⌈

*Service ID [hex]* 0x11

*Parameters (inout)* None

*Available via* StbM.h

⌋(RS\_TS\_00018)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

i.e., userDataLength > 3.

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

*Service Name* StbM\_GetRateDeviation

)

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

**8.1.3.13 StbM\_GetRateDeviation**

invalid elements (e.g., nanoseconds part > 999999999 ns).

106 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Parameters (out)* rateDeviation Value of the current rate deviation of a Time Base

*Description* Returns value of the current rate deviation of a Time Base

E\_NOT\_OK: failed

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_GetRateDeviation() shall report to DET the development error

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_GetRateDeviation() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

> Std\_ReturnType StbM\_SetRateCorrection ( StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_RateDeviationType rateDeviation

timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

Time Base or not).

rateDeviation Value of the applied rate deviation

E\_NOT\_OK: failed

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

**[SWS\_StbM\_00379]**⌈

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

*Reentrancy* Non Reentrant

*Syntax*

is not configured or

 is within the reserved value range. ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.14 StbM\_SetRateCorrection**

*Service Name* StbM\_SetRateCorrection

)

107 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Description* Allows to set the rate of a Synchronized Time Base (being either a Pure Local

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_SetRateCorrection() shall report to DET the development error

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_SetRateCorrection() shall report to DET the development error STBM\_E\_SERVICE\_DISABLED, if StbMAllowMasterRateCorrection is set to FALSE for the corresponding Time Base, i.e., it is not allowed to call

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

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

*Service Name* StbM\_GetTimeLeap

)

*Description* Returns value of Time Leap.

if called with a parameter timeBaseId, which

**[SWS\_StbM\_00392]**⌈

 is within the reserved value range. ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

108 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-175-1) is set to TRUE, StbM\_GetTimeLeap() shall report to DET the development error STBM\_E\_PARAM,

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-175-1) is set to TRUE, StbM\_GetTimeLeap() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter timeJump.

> Std\_ReturnType StbM\_GetTimeBaseStatus ( StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_TimeBaseStatusType\* syncTimeBaseStatus, StbM\_TimeBaseStatusType\* offsetTimeBaseStatus

*(in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

Synchronized Time Base.

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

 refers to a Pure Local Time Base or is within the reserved value range. ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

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

109 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_GetTimeBaseStatus() shall report to DET the development error

syncTimeBaseStatus Status of the Synchronized (or Pure Local) Time Base

Returns detailed status information for a Synchronized (or Pure Local) Time Base and, if called for an Offset Time Base, for the Offset Time Base and the underlying

E\_NOT\_OK: failed

offsetTimeBaseStatus Status of the Offset Time Base

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-175-1) is set to TRUE, StbM\_GetTimeBaseStatus() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

is not configured or

**[SWS\_StbM\_00386]**⌈

**[SWS\_StbM\_91012]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*(in)*

*[hex]* 0x2b

 is within the reserved value range. ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.17 StbM\_CloneTimeBase**

*Service Name* StbM\_CloneTimeBase

)

*Reentrancy* Non Reentrant

*Sync/Async* Depends on Configuration

*Return value* Std\_ReturnType E\_OK: successful

syncTimeBaseStatus or offsetTimeBaseStatus.

Std\_ReturnType StbM\_CloneTimeBase (

 StbM\_CloneConfigType cloneCfg, StbM\_TimeBaseStatusType statusMask, StbM\_TimeBaseStatusType statusValue

StbM\_SynchronizedTimeBaseType timeBaseId,

timeBaseId Destination Time Base for cloning

cloneCfg Refines how source Time Base is cloned to destination

statusMask Status flags mask for definition of relevant status flags

statusValue Status flags value define whether cloning shall take place

Copies Time Base data (current time, user data, rate corrction) from Source Time Base to Destination Time Base. The Source Time Base is identified by the

Stb?M\_?CloneTimeBase behaves synchronuously (immediate copy of Time Base) if DEFERRED\_COPY flag of parameter cloneCfg is set to true, otherwise it behaves

Note: Even, if configured to behave synchronuously (immediate copy of Time Base), actual transmission of cloned Time Base value on the bus occurs asynchronuously.

110 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

E\_NOT\_OK: failed

parameter StbMSourceTimeBase (ECUC\_StbM\_00074).

asynchronuously (deferred copy of Time Base).

If the switch StbMDevErrorDetect (ECUC\_StbM\_00012) is set to TRUE,

StbM\_CloneTimeBase() shall report to DET the development error

Std\_ReturnType StbM\_StartTimer (

 StbM\_CustomerIdType customerId, const StbM\_TimeStampType\* expireTime

timeBaseId Time Base reference

StbM\_SynchronizedTimeBaseType timeBaseId,

customerId Status of the Synchronized Time Base

E\_OK: successful E\_NOT\_OK: failed

*Description* Sets a time value, which the Time Base value is compared against

expireTime Time value relative to current Time Base value of the Notification

Customer, when the Timer shall expire

STBM\_E\_PARAM, if called with a parameter TimeBaseId, which

*Available via* StbM.h

**[SWS\_StbM\_00537]**⌈

• is not configured or

**8.1.3.18 StbM\_StartTimer**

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

• refers to an Offset Time Base or • is within the reserved value range. ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋()

111 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_StartTimer() shall report to DET the development error STBM\_E\_PARAM, if

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_StartTimer() shall report to DET the development error STBM\_E\_PARAM, if

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-175-1) is set to TRUE, StbM\_StartTimer() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with an invalid pointer of parameter

> Std\_ReturnType StbM\_GetSyncTimeRecordHead ( StbM\_SynchronizedTimeBaseType timeBaseId,

StbM\_SyncRecordTableHeadType\* syncRecordTableHead

E\_NOT\_OK: Table contains no data or access invalid

called with a parameter timeBaseId, which

 is within the reserved value range. ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.19 StbM\_GetSyncTimeRecordHead**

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

*Reentrancy* Reentrant

expireTime.

*Syntax*

*Parameters* 

112 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Description* Accesses to the recorded snapshot data Header of the table belonging to the

The function StbM\_GetSyncTimeRecordHead() shall be pre compile time configurable ON/OFF by the configuration parameter:

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_GetSyncTimeRecordHead() shall report to DET the development error

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-175-1) is set to TRUE, GetSyncTimeRecordHead shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with an invalid pointer of parameter

> Std\_ReturnType StbM\_GetOffsetTimeRecordHead ( StbM\_SynchronizedTimeBaseType timeBaseId,

StbM\_OffsetRecordTableHeadType\* offsetRecordTableHead

E\_NOT\_OK: Table contains no data or access invalid

StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-176-0)** ).

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

refers to a Pure Local or a Offset Time Base or

 is within the reserved value range. ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.20 StbM\_GetOffsetTimeRecordHead**

*Service Name* StbM\_GetOffsetTimeRecordHead

*Parameters (in)* timeBaseId Time Base reference

*Parameters (out)* offsetRecordTableHead Header of the table

*Return value* Std\_ReturnType E\_OK: Table access done

)

⌋(RS\_TS\_00034)

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00394]**⌈

**[SWS\_StbM\_00405]**⌈

**[SWS\_StbM\_00325]**⌈

*Service ID [hex]* 0x17

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Syntax*

*Parameters* 

syncRecordTableHead.

is not configured or

**[SWS\_StbM\_00320]**⌈

113 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Description* Accesses to the recorded snapshot data Header of the table belonging to the

Offset Time Base.

configurable ON/OFF by the configuration parameter:

StbMTimeRecordingSupport (**[ECUC\\_StbM\\_00038 :](#page-176-0)** ) .

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

refers to a Pure Local or a Synchronized Time Base or

The function StbM\_GetOffsetTimeRecordHead() shall be pre compile time

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-175-1) is set to TRUE, StbM\_GetOffsetTimeRecordHead() shall report to DET the development error

If the switch StbMDevErrorDetect [\(ECUC\\_StbM\\_00012 : \)](#page-175-1) is set to TRUE, GetOffsetTimeRecordHead shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with an invalid pointer of parameter

> Std\_ReturnType StbM\_TriggerTimeTransmission ( StbM\_SynchronizedTimeBaseType timeBaseId

*Available via* StbM.h

⌋(RS\_TS\_00034)

⌋(RS\_TS\_00034)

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

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.21 StbM\_TriggerTimeTransmission**

*(in)* timeBaseId Time Base reference

*Service Name* StbM\_TriggerTimeTransmission

)

 is within the reserved value range. ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

**[SWS\_StbM\_00326]**⌈

114 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

E\_NOT\_OK: Operation not successful

*(out)*

*Available via* StbM.h

**[SWS\_StbM\_00349]**⌈

**[SWS\_StbM\_00347]**⌈

*[hex]* 0x1b

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Available via* StbM.h

)

timeBase

Id Time Base reference

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

is not configured or

 refers to a Pure Local Time Base or is within the reserved value range. ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.22 StbM\_GetTimeBaseUpdateCounter**

*Service Name* StbM\_GetTimeBaseUpdateCounter

⌋(RS\_TS\_00011)

*Return value* Std\_ReturnType E\_OK: Operation successful

STBM\_E\_PARAM, if called with a parameter timeBaseId, which

uint8 StbM\_GetTimeBaseUpdateCounter ( StbM\_SynchronizedTimeBaseType timeBaseId

*Description* Called by the <Upper Layer> to force the Timesync Modules to transmit the current

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_TriggerTimeTransmission() shall report to DET the development error

Time Base again due to an incremented timeBaseUpdateCounter[timeBaseId]

115 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Return value* uint8 Counter value belonging to the Time Base, that indicates a Time Base update to the Timesync Modules

transmitted immediately in the subsequent <Bus>TSyn\_MainFunction() cycle.

*Description* Allows the Timesync Modules to detect, whether a Time Base should be

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_GetTimeBaseUpdateCounter() shall report to DET the development error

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

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

*Parameters* 

is not configured or

<span id="page-115-0"></span>**8.1.3.23 StbM\_GetMasterConfig**

*Service Name* StbM\_GetMasterConfig

)

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

 refers to a Pure Local Time Base or is within the reserved value range. ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

116 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_GetMasterConfig() shall report to DET the development error

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_GetMasterConfig() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

> Std\_ReturnType StbM\_CanSetSlaveTimingData ( StbM\_SynchronizedTimeBaseType timeBaseId,

timeBaseId Time Base reference

*Description* Allows the CanTSyn Module to forward CAN specific details to the StbM.

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

⌋(RS\_TS\_00030, RS\_TS\_00031, RS\_TS\_00034)

*Service Name* StbM\_FrSetSlaveTimingData (draft)

**8.1.3.25 StbM\_ FrSetSlaveTimingData**

measureDataPtr New measurement data

const StbM\_CanTimeSlaveMeasurementType\* measureDataPtr

E\_NOT\_OK: failed

⌋ ( SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋ ( SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.24 StbM\_CanSetSlaveTimingData**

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

117 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Syntax* Std\_ReturnType StbM\_FrSetSlaveTimingData (

StbM\_SynchronizedTimeBaseType timeBaseId,

timeBaseId Time Base reference

*Description* Allows the FrTSyn Module to forward Flexray specific details to the StbM.

Std\_ReturnType StbM\_EthSetSlaveTimingData ( StbM\_SynchronizedTimeBaseType timeBaseId,

const StbM\_EthTimeSlaveMeasurementType\* measureDataPtr

E\_NOT\_OK: failed

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

⌋(RS\_TS\_00030, RS\_TS\_00031, RS\_TS\_00034)

**8.1.3.26 StbM\_EthSetSlaveTimingData**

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

118 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Return value* Std\_ReturnType E\_OK: successful

timeBaseId Time Base reference

measureDataPtr New measurement data

*Description* Allows the EthTSyn Module to forward Ethernet specific details to the StbM.

The function StbM\_<bus>SetSlaveTimingData() shall be pre compile time configurable ON/OFF. If the corresponding <bus>TSyn module is configured with Time Validation Support enabled (refer to parameter <bus>TSynTimeValidationSupport in <bus>TSyn module)

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_<bus>SetSlaveTimingData() shall report to DET the development error STBM\_E\_PARAM, if called with a parameter timeBaseId, which does not refer to a

A parameter timeBaseId within the reserved value range indicates legacy use.

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_<bus>SetSlaveTimingData() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

StbM\_<bus>SetSlaveTimingData() shall be ON, otherwise OFF.

**Tags:** atp.Status=draft

⌋(RS\_TS\_00030, RS\_TS\_00031, RS\_TS\_00034)

*Available via* StbM\_EthTSyn.h

**[SWS\_StbM\_00487]**⌈

⌋(RS\_TS\_00034)

**Note:**

*Syntax*

**[SWS\_StbM\_00488]**⌈

Synchronized Time Base.

**[SWS\_StbM\_00489]**⌈

measureDataPtr.

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

)

**[SWS\_StbM\_00490]**{DRAFT} ⌈

*Service ID [hex]* 0x20

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**8.1.3.27 StbM\_CanSetMasterTimingData**

*Service Name* StbM\_CanSetMasterTimingData (draft)

119 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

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

**Tags:** atp.Status=draft

⌋(RS\_TS\_00029, RS\_TS\_00031, RS\_TS\_00034)

const StbM\_FrTimeMasterMeasurementType\* measureDataPtr

E\_NOT\_OK: failed

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

⌋(RS\_TS\_00029, RS\_TS\_00031, RS\_TS\_00034)

*Service Name* StbM\_FrSetMasterTimingData (draft)

**8.1.3.28 StbM\_FrSetMasterTimingData**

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

*Available via* StbM\_FrTSyn.h

)

*Syntax*

120 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**8.1.3.29 StbM\_EthSetMasterTimingData**

*Service Name* StbM\_EthSetMasterTimingData (draft)

Std\_ReturnType StbM\_EthSetMasterTimingData ( StbM\_SynchronizedTimeBaseType timeBaseId,

timeBaseId Time Base reference

measureDataPtr Measurement data

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

⌋(RS\_TS\_00029, RS\_TS\_00031, RS\_TS\_00034)

const StbM\_EthTimeMasterMeasurementType\* measureDataPtr

E\_NOT\_OK: failed

Provides Ethernet Timesyn module specific data for a Time Master to the Stb

**[SWS\_StbM\_00492]**{DRAFT} ⌈

*Service ID [hex]* 0x22

*(inout)* None

*Parameters (out)* None

**[SWS\_StbM\_00493]**⌈

⌋(RS\_TS\_00034)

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

121 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_<bus>SetMasterTimingData() shall report to DET the development error

The function StbM\_<bus>SetMasterTimingData() shall be pre compile time configurable ON/OFF. If the corresponding <bus>TSyn module is configured with Time Validation Support enabled (refer to parameter <bus>TSynTimeValidationSupport in <bus>TSyn module),

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_<bus>SetMasterTimingData () shall report to DET the development error STBM\_E\_PARAM, if called with a parameter timeBaseId, which does not refer

StbM\_<bus>SetMasterTimingData() shall be ON, otherwise OFF.

to a Synchronized Time Base ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

Std\_ReturnType StbM\_EthSetPdelayInitiatorData ( StbM\_SynchronizedTimeBaseType timeBaseId,

timeBaseId Time Base reference

measureDataPtr Measurement data

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

const StbM\_PdelayInitiatorMeasurementType\* measureData

E\_NOT\_OK: failed

measureDataPtr.⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.30 StbM\_EthSetPdelayInitiatorData**

Ptr )

*Service Name* StbM\_EthSetPdelayInitiatorData (draft)

**[SWS\_StbM\_00496]**{DRAFT} ⌈

*Service ID [hex]* 0x23

*(inout)* None

*Parameters (out)* None

*Description* --

⌋(RS\_TS\_00034)

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00498]**⌈

OFF.

**[SWS\_StbM\_00497]**⌈

*Available via* StbM\_EthTSyn.h

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

122 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_EthSetPdelayInitiatorData() shall report to DET the development

The function StbM\_EthSetPdelayInitiatorData() shall be pre compile time configurable ON/OFF. If the EthTSyn module is configured with Time Validation Support enabled (refer to parameter EthTSynTimeValidationSupport in EthTSyn module), StbM\_EthSetPdelayInitiatorData() shall be ON, otherwise

error STBM\_E\_PARAM, if called with a parameter timeBaseId, which does not refer

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_EthSetPdelayInitiatorData() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

> Std\_ReturnType StbM\_EthSetPdelayResponderData ( StbM\_SynchronizedTimeBaseType timeBaseId,

timeBaseId Time Base reference

measureDataPtr Measurement data

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

const StbM\_PdelayResponderMeasurementType\* measureData

E\_NOT\_OK: failed

to a Synchronized Time Base ⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

**[SWS\_StbM\_00499]**⌈

measureDataPtr.

*Syntax*

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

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

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**8.1.3.31 StbM\_EthSetPdelayResponderData**

*Service Name* StbM\_EthSetPdelayResponderData (draft)

123 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

The function StbM\_EthSetPdelayResponderData() shall be pre compile time configurable ON/OFF. If the EthTSyn module is configured with Time Validation Support enabled (refer to parameter EthTSynTimeValidationSupport in EthTSyn module), StbM\_EthSetPdelayResponderData() shall be ON, otherwise

If the switch StbMDevErrorDetect (**[ECUC\\_StbM\\_00012 :](#page-175-1)** ) is set to TRUE, StbM\_EthSetPdelayResponderData () shall report to DET the development error STBM\_E\_PARAM, if called with a parameter timeBaseId, which does not refer

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_EthSetPdelayResponderData () shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

> Std\_ReturnType StbM\_GetBusProtocolParam ( StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_ProtocolParamType\* protocolParam

*Parameters (out)* protocolParam structure to store received Follow\_Up information TLV parameters

> E\_OK: successful E\_NOT\_OK: failed

*Description* This API is used to get bus specific parameters from received Follow\_Up

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00502]**⌈

**[SWS\_StbM\_00503]**⌈

measureDataPtr

**[SWS\_StbM\_91007]**⌈

*Service ID [hex]* 0x29

*(inout)* None

*Return value* Std\_Return-

*Available via* StbM.h

⌋(RS\_TS\_20069)

**[SWS\_StbM\_00518]**⌈

Type

message

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

to a Synchronized Time Base

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.32 StbM\_GetBusProtocolParam**

*Service Name* StbM\_GetBusProtocolParam

)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323, RS\_TS\_00034)

*Parameters (in)* timeBaseId Id of referenced Time Base

124 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_GetBusProtocolParam() shall report to DET the development error STBM\_E\_PARAM, if called with a parameter timeBaseId, which is not referring to a

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_GetBusProtocolParam() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

> Std\_ReturnType StbM\_SetBusProtocolParam ( StbM\_SynchronizedTimeBaseType timeBaseId, const StbM\_ProtocolParamType\* protocolParam

timeBaseId Id of referenced Time Base

*Description* This API is used to set bus specific parameters of a Time Master

E\_NOT\_OK: failed

protocolParam structure with Follow\_Up information TLV parameters

Synchronized Time Base.

**[SWS\_StbM\_00519]**⌈

protocolParam.

**[SWS\_StbM\_91008]**⌈

*Service ID [hex]* 0x2a

*Parameters (inout)* None

*Parameters (out)* None

*Available via* StbM.h

⌋(RS\_TS\_20069)

**[SWS\_StbM\_00520]**⌈

Synchronized Time Base.

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

**8.1.3.33 StbM\_SetBusProtocolParam**

*Service Name* StbM\_SetBusProtocolParam

)

*Return value* Std\_ReturnType E\_OK: successful

125 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_SetBusProtocolParam() shall report to DET the development error STBM\_E\_PARAM, if called with a parameter timeBaseId, which is not referring to a

If the switch StbMDevErrorDetect ([ECUC\\_StbM\\_00012 :](#page-175-1) ) is set to TRUE, StbM\_SetBusProtocolParam() shall report to DET the development error STBM\_E\_PARAM\_POINTER, if called with a NULL pointer for parameter

> This function will be called cyclically by a task body provided by the BSW Schedule. It will invoke the triggered customers and synchronize the referenced OS Schedule

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

⌋(SRS\_BSW\_00386, SRS\_BSW\_00323)

<span id="page-125-0"></span>**8.1.4 Scheduled functions**

**8.1.4.1 StbM\_MainFunction**

*Name* StbM\_MainFunction

 void )

Tables.

⌋(SRS\_BSW\_00172, SRS\_BSW\_00373)

*Available via* SchM\_StbM.h

**[SWS\_StbM\_00407]**⌈

⌋(SRS\_BSW\_00172)

**[SWS\_StbM\_00107]**⌈

void StbM\_MainFunction (

configuration parameter StbMMainFunctionPeriod.

synchronize the referenced OS ScheduleTable.

⌋(RS\_TS\_00032, SRS\_BSW\_00333)

<span id="page-125-1"></span>**8.1.5 Expected Interfaces**

**[SWS\_StbM\_00057]**⌈

*Service* 

*Syntax*

*Service ID* 

*Description*

*[hex]* 0x04

**[SWS\_StbM\_00521]**⌈

protocolParam.

126 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

In this chapter all interfaces required from other modules are listed.

The frequency of invocations of StbM\_MainFunction is determined by the

If OS is configured as triggered customer, the function StbM\_MainFunction shall

This API is used to read FollowUp information TLV parameters from

This API is used to set FollowUp information TLV parameters of a Follow\_Up message prior transmission. The API is called within StbM\_ SetBusProtocolParam which provides the content of the structure

This service calls the corresponding CAN Driver service to retrieve the

Returns a time value out of the HW registers according to the capability of the HW. Is the HW resolution is lower than the Eth\_TimeStampType

This service reads the current count value of a counter (returning either the hardware timer ticks if counter is driven by hardware or the software

resolution resp. range, the remaining bits will be filled with 0. Important Note: EthIf\_GetCurrentTime may be called within an

This chapter defines all interfaces which are required to fulfill the core functionality of

This chapter defines all interfaces which are required to fulfill an optional functionality

current time value out of the HW registers.

**Tags:** atp.Status=draft

ticks when user drives counter).

a previously read tick value.

exclusive area.

synchronization).

Elapsed Gpt.h Returns the time already elapsed.

Gpt\_StartTimer Gpt.h Starts a timer channel.

**8.1.5.1 Mandatory Interfaces**

Eth TSyn.h

Eth TSyn.h

**8.1.5.2 Optional Interfaces**

**[SWS\_StbM\_00059]**⌈

*API Function Header* 

CurrentTime EthIf.h

Value Os.h

CanIf\_Get-CurrentTime (draft)

EthIf\_Get-

GetCounter-

GetElapsed-

GetSchedule-

Gpt\_GetTime-

⌋(SRS\_BSW\_00301, SRS\_BSW\_00339)

of the Synchronized Time-Base Manager.

CanIf.h

*File Description*

**[SWS\_StbM\_00058]**⌈

*API Function Header* 

Det\_Report-

EthTSyn\_Get-ProtocolParam

EthTSyn\_Set-ProtocolParam

the Synchronized Time-Base Manager.

*File Description*

Error Det.h Service to report development errors.

protocolParam.

received Follow\_Up message.

127 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Value Os.h This service gets the number of ticks between the current tick value and

TableStatus Os.h This service queries the state of a schedule table (also with respect to

E\_NOT\_OK: Table contains no data or access invalid

Table Os.h This service provides the schedule table with a synchronization count

**Note:** The return value of the callback C-APIs is defined as Std\_ReturnType to follow the signature of the corresponding service APIs. According to the SWS BSW General [\[14\]](#page-12-4) (chapter 8.4) the caller, i.e. the StbM, can assume, that the callback will

> Std\_ReturnType SyncTimeRecordBlockCallback<TimeBase> ( const StbM\_SyncRecordTableBlockType\* syncRecordTableBlock

and start synchronization.

SyncSchedule-

⌋(SRS\_BSW\_00301, SRS\_BSW\_00339)

**8.1.5.3.1 SyncTimeRecordBlockCallback**

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Available via* StbM\_Externals.h

**8.1.5.3.2 OffsetTimeRecordBlockCallback**

*Service Name* OffsetTimeRecordBlockCallback<TimeBase>

*Service Name* SyncTimeRecordBlockCallback<TimeBase>

*Parameters (in)* syncRecordTableBlock Block of the table

*Return value* Std\_ReturnType E\_OK: Table access done

*Description* Provides a recorded snapshot data block of the measurement data table

belonging to the Synchronized Time Base.

**8.1.5.3 Configurable Interfaces**

always return E\_OK.

**[SWS\_StbM\_00322]**⌈

*Syntax*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

⌋(RS\_TS\_00034)

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00323]**⌈

**[SWS\_StbM\_00328]**⌈

128 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

The function SyncTimeRecordBlockCallback<timeBaseId>()shall be set by the parameter StbMSyncTimeRecordBlockCallback (**[ECUC\\_StbM\\_00060 :](#page-191-2)** ).

E\_NOT\_OK: Table contains no data or access invalid

Std\_ReturnType OffsetTimeRecordBlockCallback<TimeBase> ( const StbM\_OffsetRecordTableBlockType\* offsetRecordTable

*Syntax*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

⌋(RS\_TS\_00034)

⌋(RS\_TS\_00034)

*Syntax*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

**[SWS\_StbM\_00329]**⌈

**[SWS\_StbM\_00285]**⌈

Block )

*Parameters (in)* offsetRecordTableBlock Block of the table

*Return value* Std\_ReturnType E\_OK: Table access done

belonging to the Offset Time Base.

*Description* Provides a recorded snapshot data block of the measurement data table

The function OffsetTimeRecordBlockCallback<timeBaseId> shall set by the parameter StbMOffsetTimeRecordBlockCallback (**[ECUC\\_StbM\\_00061 :](#page-191-3)** ).

> Std\_ReturnType StatusNotificationCallback<TimeBase> ( StbM\_TimeBaseNotificationType eventNotification

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Available via* StbM\_Externals.h

**8.1.5.3.3 StatusNotificationCallback**

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service Name* StatusNotificationCallback<TimeBase>

*Return value* Std\_ReturnType E\_OK: successful

129 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

E\_NOT\_OK: failed

*Parameters (in)* eventNotification Holds the notification bits for the different Time Base related

events

*Description* The callback notifies the customers, when a <TimeBase> related event occurs,

**Note:** The event notification callback might be called in interrupt context only, if there

Std\_ReturnType <Customer>\_TimeNotificationCallback<Time

which is enabled by the notification mask

⌋(RS\_TS\_00037, RS\_TS\_00016, SRS\_BSW\_00457, SRS\_BSW\_00360,

The status notification callback function shall be set by the parameter StbMStatusNotificationCallback (**[ECUC\\_StbM\\_00046 :](#page-180-0)** ).

is no callback configured in StbM which belongs to a SW-C.

*Service Name* <Customer>\_TimeNotificationCallback<TimeBase>

StbM\_TimeDiffType deviationTime

*Parameters (in)* deviationTime Difference time value when callback is called by StbM.

E\_NOT\_OK: failed

*Description* This callback notifies the <Customer>, when a Time Base reaches the time value

set by StbM\_StartTimer for the <TimeBase>

The event notification callback function shall be set by the parameter

StbMTimeNotificationCallback (**[ECUC\\_StbM\\_00064 :](#page-194-2)** .)

⌋(RS\_TS\_00017, SRS\_BSW\_00457, SRS\_BSW\_00360, SRS\_BSW\_00333)

**8.1.5.3.4 <Customer>\_TimeNotificationCallback**

*Return value* Std\_ReturnType E\_OK: successful

Base> (

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Available via* StbM\_Externals.h

*Available via* StbM\_Externals.h

SRS\_BSW\_00333)

⌋(RS\_TS\_00016)

**[SWS\_StbM\_00299]**⌈

**[SWS\_StbM\_00273]**⌈

*Syntax*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

**[SWS\_StbM\_00274]**⌈

⌋(RS\_TS\_00017)

130 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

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

(({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTime Master)} == TRUE ) ||({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllow SystemWideGlobalTimeMaster)} == TRUE ))&& ({ecuc(StbM/StbMSynchronized

<span id="page-130-0"></span>**8.2 Service Interfaces**

<span id="page-130-1"></span>Time-Base Manager.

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

131 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Variation* Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

⌋(RS\_TS\_00005, RS\_TS\_00030, RS\_TS\_00031, RS\_TS\_00035, RS\_TS\_00014)

*Type* StbM\_SynchronizedTimeBaseType

**8.2.1.3 GlobalTime\_StatusEvent**

⌋(RS\_TS\_00035, RS\_TS\_00016)

*Kind* Provided

*Name* GlobalTime\_StatusEvent\_{TBName}

*Name* StartTimer\_{TimeBase}\_{Customer}

Identifier)} < 128

*Name* GlobalTime\_TimeEvent\_{TBName}\_{CName}

Customer.SHORT-NAME)}

*Kind* ProvidedPort *Interface* StatusNotification

Base/StbMSynchronizedTimeBaseIdentifier)} < 128)

(({ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationInterface)} == SR\_ INTERFACE || {ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationInterface)} == CALLBACK\_AND\_SR\_INTERFACE)) && ({ecuc(StbM/StbMSynchronizedTime

Port *Interface* StartTimer

*Value* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronized

*Value* {ecuc(StbM/StbMSynchronizedTimeBase/StbMNotification Customer/StbMNotificationCustomerId.value)}

{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

TimeBase = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)} Customer = {ecuc(StbM/StbMSynchronizedTimeBase/StbMNotification

*Type* StbM\_SynchronizedTimeBaseType

*Type* StbM\_CustomerIdType

TimeBaseIdentifier.value)}

TBName = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

**[SWS\_StbM\_00290]**⌈

*Description* --

**8.2.1.4 StartTimer**

**[SWS\_StbM\_91004]**⌈

*Description* --

*Port Defined Argument Value(s)*

*Variation*

<span id="page-131-0"></span>⌋(RS\_TS\_00017)

**8.2.2 Required Ports**

**[SWS\_StbM\_00276]**⌈

**8.2.2.1 GlobalTime\_TimeEvent**

*Variation*

132 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Kind* RequiredPort *Interface* TimeNotification

MSynchronizedTimeBaseIdentifier)} < 128)

({ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationCustomer/StbMTime NotificationCallback)}==NULL) && ({ecuc(StbM/StbMSynchronizedTimeBase/Stb

CName={ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationCustomer.SHORT-

(({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == FALSE) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobal TimeMaster)} == FALSE)) && ({ecuc(StbM/StbMGeneral/StbMTimeRecording Support)} == True) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronized TimeBaseIdentifier)} < 32) && (({ecuc(StbM/StbMSynchronizedTimeBase/StbMTime Recording/StbMSyncTimeRecordBlockCallback)}==NULL) && ({ecuc(StbM/Stb MSynchronizedTimeBase/StbMTimeRecording/StbMOffsetTimeRecordBlock

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Kind* RequiredPort *Interface* MeasurementNotification\_{TB\_Name}

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Kind* RequiredPort *Interface* TimeBaseProviderNotification\_Eth\_{TB\_-

Name}

({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) && ({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(EthTSyn/EthTSynGlobal TimeDomain/EthTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}))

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

Callback)}==NULL))

**8.2.2.3 TimeBaseProviderNotification\_Eth**

**Tags:** atp.Status=draft

*Name* TimeBaseProviderNotification\_Eth\_{TB\_Name} (draft)

**[SWS\_StbM\_00458]**{DRAFT} ⌈

*Variation*

133 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

**8.2.2.4 TimeBaseProviderNotification\_Fr**

**Tags:** atp.Status=draft

**8.2.2.5 TimeBaseProviderNotification\_Can**

**Tags:** atp.Status=draft

*Name* TimeBaseProviderNotification\_Can\_{TB\_Name} (draft)

**[SWS\_StbM\_00460]**{DRAFT} ⌈

Base)})

**8.2.3 Sender-Receiver Interfaces**

*Name* StatusNotification

**8.2.3.1 StatusNotification**

*IsService* false

*Variation* --

**[SWS\_StbM\_00286]**⌈

*Name* TimeBaseProviderNotification\_Fr\_{TB\_Name} (draft)

*Kind* RequiredPort *Interface* TimeBaseProviderNotification\_Fr\_{TB\_Name}

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Kind* RequiredPort *Interface* TimeBaseProviderNotification\_Can\_{TB\_-

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

Name}

{ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) && ({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(CanTSyn/CanTSyn GlobalTimeDomain/CanTSynSynchronizedTimeBaseRef->StbMSynchronizedTime

({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) && ({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(FrTSyn/FrTSynGlobal TimeDomain/FrTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)})

**[SWS\_StbM\_00459]**{DRAFT} ⌈

*Description* --

⌋(RS\_TS\_00034)

*Description* --

<span id="page-133-0"></span>⌋(RS\_TS\_00034)

*Variation*

*Variation*

134 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* Notification about a Time Base related status change

*Data Elements*

<span id="page-134-0"></span>⌋(RS\_TS\_00035, RS\_TS\_00016)

**8.2.4 Client-Server-Interfaces**

*Name* GlobalTime\_Master\_{Name}

Identifier)} > 31)

*Direction* IN

*Variation* --

*Direction* IN

cloneCfg

statusMask

**8.2.4.1 GlobalTime\_Master**

**[SWS\_StbM\_00240]**⌈

*Comment* --

*Variation*

*Possible Errors*

*Comment*

*Variation*

*Parameters*

*Operation* Clone

*IsService* true

eventNotification

*Variation* --

MSynchronizedTimeBaseIdentifier)} < 128)

*Type* StbM\_TimeBaseNotificationType

(({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == TRUE ) || ({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobal TimeMaster)} == TRUE )) && ({ecuc(StbM/StbMSynchronizedTimeBase/Stb

Copies Time Base data (current time, user data, rate correction) from Source Time Base to Destination Time Base. The Source Time Base is identified by the parameter

({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) || ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

StbMSourceTimeBase (ECUC\_StbM\_00074)

*Type* StbM\_CloneConfigType

*Type* StbM\_TimeBaseStatusType

135 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* Refines how source Time Base is cloned to destination

*Comment* Status flags mask for definition of relevant status flags

*Comment* Status flags value define whether cloning shall take place

*Comment* Indicates in postbuild use case, if the StbM is actually configured as system wide

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTime

*Type* StbM\_MasterConfigType

*Comment* Operation is used to set bus specific parameters for a Time Master

*Type* StbM\_ProtocolParamType

*Variation* --

*Direction* IN

*Variation* --

Master)} != NULL

*Direction* OUT

*Comment* --

*Variation* --

masterConfig

*Type* StbM\_TimeBaseStatusType

statusValue

E\_OK E\_NOT\_OK

*Operation* GetMasterConfig

master

E\_OK E\_NOT\_OK

protocolParams

*Direction* IN

*Variation* --

*Operation* SetBusProtocolParam

E\_OK E\_NOT\_OK

*Possible Errors*

*Parameters*

*Possible Errors*

*Variation*

*Parameters*

*Possible Errors*

136 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* Structure with Follow\_Up information TLV parameters

({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) &&({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(EthTSyn/EthTSynGlobal TimeDomain/EthTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}))

Allows the Customers to set the Global Time that will be sent to the buses and modify HW registers behind the providers, if supported. This function will be used if a

Using SetGlobalTimecan lead to an immediate transmission of the Global Time.

*Operation* SetGlobalTime

timeStamp

userData

E\_OK E\_NOT\_OK

Identifier)} < 32

timeStamp

userData

*Operation* SetOffset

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

{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} > 15 && {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

*Comment*

*Variation* --

*Parameters*

*Possible Errors*

*Variation*

*Parameters*

137 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* Allows to set the rate of a Synchronized Time Base (being either a Pure Local Time

*Type* StbM\_RateDeviationType

*Comment* Value of the applied rate deviation

*Comment* Allows the Customers to set the User Data that will be sent to the buses.

*Type* StbM\_UserDataType

*Comment* New user data

Base due to an incremented timeBaseUpdateCounter

*Direction* IN

*Variation* --

*Possible Errors*

*Variation* --

*Parameters*

*Possible Errors*

E\_OK E\_NOT\_OK

*Operation* SetRateCorrection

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

*Direction* IN

*Variation* --

138 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* Allows the Customers to set the Global Time that will be sent to the buses and

*Comment* Allows the Customers to force the Timesync Modules to transmit the current Time

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} <

modify HW registers behind the providers, if supported. This function will be used if a

Using UpdateGlobalTime will not lead to an immediate transmission of the Global

Time Master is present in this ECU.

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Type* StbM\_TimeStampType

*Type* StbM\_UserDataType

⌋(RS\_TS\_00005, RS\_TS\_00035, RS\_TS\_00010, RS\_TS\_00013, RS\_TS\_00015,

Time.

timeStamp

userData

E\_OK E\_NOT\_OK

RS\_TS\_00011, RS\_TS\_20069)

*Name* GlobalTime\_Slave\_{Name}

< 128

*Operation* GetBusProtocolParam

**8.2.4.2 GlobalTime\_Slave**

**[SWS\_StbM\_00247]**⌈

*Comment* --

*Variation*

*Possible Errors*

*IsService* true

*Variation* --

*Parameters*

*Possible Errors*

139 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} <

*Comment* Operation is used to get bus specific parameters for a Time Master or Time Slave

{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)}

16) &&({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(EthTSyn/EthTSynGlobal

Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

TimeDomain/EthTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}))

*Comment* Structure with Follow\_Up information TLV parameters

*Comment* Returns a time value (Local Time Base derived from Global Time Base) in

*Type* StbM\_TimeStampType

*Type* StbM\_UserDataType

*Comment* Returns a time value (Local Time Base derived from Global Time Base) in

*Type* StbM\_TimeStampExtendedType

*Variation* {ecuc(StbM/StbMGeneral/StbMGetCurrentTimeExtendedAvailable)}

*Direction* OUT

*Comment* --

*Variation* --

*Direction* OUT

*Comment* --

*Variation* --

*Parameters*

*Possible Errors*

*Variation* --

*Parameters*

*Possible Errors*

*Parameters*

protocolParams

*Direction* OUT

*Variation* --

standard format.

timeStamp

userData

E\_OK E\_NOT\_OK

*Operation* GetCurrentTimeExtended

extended format.

*Direction* OUT

*Comment* --

timeStamp

E\_OK E\_NOT\_OK

*Operation* GetCurrentTime

*Type* StbM\_ProtocolParamType

140 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Variation* --

*Direction* OUT

*Comment* --

*Variation* --

MSynchronizedTimeBaseIdentifier)} < 32

*Comment* Header of the table

*Comment* Returns value of the current rate deviation of a Time Base

*Type* StbM\_RateDeviationType

*Type* StbM\_UserDataType

*Comment* Reads the header of the table with recorded measurement data belonging to the

*Type* StbM\_OffsetRecordTableHeadType

(({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == FALSE) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWide GlobalTimeMaster)} == FALSE)) && ({ecuc(StbM/StbMGeneral/StbMTimeRecording Support)} == True) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronized

TimeBaseIdentifier)} > 15) && {ecuc(StbM/StbMSynchronizedTimeBase/Stb

userData

E\_OK E\_NOT\_OK

*Operation* GetOffsetTimeRecordHead

Offset Time Base

offsetRecordTableHead

*Direction* OUT

*Variation* --

rateDeviation

*Direction* OUT

*Variation* --

E\_NOT\_OK

E\_OK E\_NOT\_OK

*Variation* --

*Possible Errors* E\_OK

*Operation* GetRateDeviation

*Possible Errors*

*Variation*

*Parameters*

*Possible Errors*

*Parameters*

141 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* Value of the current rate deviation of a Time Base

*Comment* Reads the header of the table with recorded measurement data belonging to the

*Type* StbM\_SyncRecordTableHeadType

(({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == FALSE) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWide GlobalTimeMaster)} == FALSE)) && ({ecuc(StbM/StbMGeneral/StbMTimeRecording Support)} == True) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronized

Returns detailed status information for a Synchronized (or Pure Local) Time Base and, if called for an Offset Time Base, for the Offset Time Base and the underlying

*Comment* Status of the Synchronized (or Pure Local) Time Base

*Operation* GetSyncTimeRecordHead

*Variation*

*Parameters*

*Possible Errors*

*Comment*

*Parameters*

*Possible Errors*

*Variation* --

Synchronized Time Base

TimeBaseIdentifier)} < 16)

*Direction* OUT

*Variation* --

Synchronized Time Base.

*Direction* OUT

*Variation* --

offsetTimeBaseStatus

*Direction* OUT

*Variation* --

E\_OK E\_NOT\_OK

*Operation* GetTimeLeap

syncTimeBaseStatus

E\_OK E\_NOT\_OK

*Operation* GetTimeBaseStatus

*Comment* Header of the table

*Type* StbM\_TimeBaseStatusType

*Type* StbM\_TimeBaseStatusType

*Comment* Status of the Offset Time Base.

syncRecordTableHead

142 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)}

*Type* StbM\_TimeDiffType

⌋(RS\_TS\_00005, RS\_TS\_00035, RS\_TS\_00014, RS\_TS\_00017, RS\_TS\_00034,

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Comment* Starts a StbM internal timer, which expires at the given expireTime and which

*Type* StbM\_TimeStampType

*Comment* Time leap value

*Direction* OUT

*Variation* --

*Comment* Interface, which starts a timer for a Time Base

triggers a time notification callback.

*Direction* IN

*Comment* --

*Variation* --

*Comment* Returns value of time leap.

timeJump

< 32

E\_OK E\_NOT\_OK

*Name* StartTimer

*IsService* true

*Variation* --

*Operation* StartTimer

expireTime

E\_OK E\_NOT\_OK

*Parameters*

*Possible Errors*

RS\_TS\_20069)

*Possible Errors*

*Variation* --

*Parameters*

*Possible Errors*

**8.2.4.3 StartTimer**

**[SWS\_StbM\_00409]**⌈

143 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

⌋(RS\_TS\_00017)

**8.2.4.4 TimeNotification**

*Name* TimeNotification

StartTimer

M\_StartTimer

deviationTime

E\_OK E\_NOT\_OK

⌋(RS\_TS\_00035, RS\_TS\_00017)

**8.2.4.5 MeasurementNotification**

*Name* MeasurementNotification\_{TB\_Name}

the Time Base.

**[SWS\_StbM\_00339]**⌈

*IsService* true

**[SWS\_StbM\_00275]**⌈

*IsService* true

*Operation* NotifyTime

*Variation* --

*Variation* --

*Parameters*

*Possible Errors*

*Possible Errors*

144 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Variation* (ecuc(StbM/StbMGeneral/StbMTimeRecordingSupport)} == True) && ({ecuc(StbM/ StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 32)

*Comment* Notifies about the availability of a new recorded measurement data block belonging to

*Comment* Notification, which indicates, that the timer has expired, which has been set by

0 E\_OK Operation successful

*Comment* Notification, which indicates, that the timer has expired, which has been set by Stb

1 E\_NOT\_OK Operation failed

*Type* StbM\_TimeDiffType

*Direction* IN

*Comment* --

*Variation* --

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Comment* Provides to the recorded snapshot data Block of the table belonging to the Offset

*Type* StbM\_OffsetRecordTableBlockType

*Comment* Provides the recorded snapshot data Block of the table belonging to the

*Type* StbM\_SyncRecordTableBlockType

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} <

{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} > 15 && {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Possible Errors*

*Variation*

*Parameters*

*Possible Errors*

*Parameters*

*Possible Errors*

⌋(RS\_TS\_00034)

*Operation* SetOffsetTimeRecordTable

Time Base.

Identifier)} < 32

E\_OK E\_NOT\_OK

16

E\_OK E\_NOT\_OK

**[SWS\_StbM\_00461]**{DRAFT} ⌈

*Operation* SetSyncTimeRecordTable

offsetRecordTableBlock

*Direction* IN

*Variation* --

Synchronized Time Base.

syncRecordTableBlock

*Direction* IN

*Variation* --

**8.2.4.6 TimeBaseProviderNotification\_Eth**

*Name* TimeBaseProviderNotification\_Eth\_{TB\_Name} (draft)

*Comment* Block of the table

*Comment* Header of the table

145 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Notifies about the availability of a new Ethernet specific data block recorded for the

({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) && ({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(EthTSyn/EthTSynGlobal TimeDomain/EthTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)})

TB\_Name ={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

0 E\_OK Operation successful

*Comment* Provides the recorded data block for the Time Master of the Time Base.

*Variation* ({ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTime

*Type* StbM\_EthTimeMasterMeasurementType

*Comment* Provides the recorded data block for the pDelay Initiator of the Time Base.

*Variation* (({ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobal

*Type* StbM\_PdelayInitiatorMeasurementType

1 E\_NOT\_OK Operation failed

*Comment*

*Variation*

*Possible Errors*

*Parameters*

*Possible Errors*

*Parameters*

*Possible Errors*

*IsService* true

Time Base.

*Operation* SetMasterTimingData

Master)}!=NULL)

measurementData

*Direction* IN

*Variation* --

TimeSlave)}!=NULL)

*Direction* IN

*Variation* --

*Comment* Block of the table

measurementData

E\_OK E\_NOT\_OK

*Operation* SetPdelayInitiatorData

E\_OK E\_NOT\_OK

*Operation* SetPdelayResponderData

*Comment* Block of the table

**Tags:** atp.Status=draft

146 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* Provides the recorded data block for the pDelay Responder of the Time Base.

*Variation* (({ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobal

*Type* StbM\_PdelayResponderMeasurementType

TimeMaster)}!=NULL)

*Direction* IN

*Variation* --

Slave)}!=NULL)

measurementData

*Direction* IN

*Variation* --

E\_OK E\_NOT\_OK

**[SWS\_StbM\_00462]**{DRAFT} ⌈

Base.

**8.2.4.7 TimeBaseProviderNotification\_Fr**

**Tags:** atp.Status=draft

*Name* TimeBaseProviderNotification\_Fr\_{TB\_Name} (draft)

*Comment* Block of the table

E\_OK E\_NOT\_OK

*Operation* SetSlaveTimingData

*Comment* Block of the table

*Comment* Provides the recorded data block for the Time Slave of the Time Base.

*Variation* ({ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTime

*Type* StbM\_EthTimeSlaveMeasurementType

measurementData

*Parameters*

*Possible Errors*

*Parameters*

*Possible Errors*

*Comment*

*Variation*

*IsService* true

⌋(RS\_TS\_00034)

147 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) && ({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(FrTSyn/FrTSynGlobal TimeDomain/FrTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)})

Notifies about the availability of a new Flexray specific data block recorded for the Time

TB\_Name ={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

0 E\_OK Operation successful

*Comment* Provides the recorded data block for the Time Master of the Time Base.

*Comment* Provides the recorded data block for the Time Slave of the Time Base.

*Variation* ({ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeSlave)}!=NULL)

*Type* StbM\_FrTimeSlaveMeasurementType

*Variation* ({ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeMaster)}!=NULL)

*Type* StbM\_FrTimeMasterMeasurementType

1 E\_NOT\_OK Operation failed

*Possible Errors*

*Parameters*

*Parameters*

*Possible Errors* E\_OK

⌋(RS\_TS\_00034)

*Possible Errors* E\_OK

*Operation* SetMasterTimingData

measurementData

*Direction* IN

*Variation* --

measurementData

*Direction* IN

*Variation* --

E\_NOT\_OK

**8.2.4.8 TimeBaseProviderNotification\_Can**

*Name* TimeBaseProviderNotification\_Can\_{TB\_Name} (draft)

**[SWS\_StbM\_00463]**{DRAFT} ⌈

Base.

*Comment* Block of the table

E\_NOT\_OK

*Operation* SetSlaveTimingData

*Comment* Block of the table

148 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* Notifies about the availability of a new CAN specific data block recorded for the Time

({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) && ({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(CanTSyn/CanTSynGlobal TimeDomain/CanTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)})

TB\_Name ={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

0 E\_OK Operation successful

*Comment* Provides the recorded data block for the Time Master of the Time Base.

*Type* StbM\_CanTimeMasterMeasurementType

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTime

*Comment* Provides the recorded data block for the Time Slave of the Time Base.

*Type* StbM\_CanTimeSlaveMeasurementType

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTime

1 E\_NOT\_OK Operation failed

**Tags:** atp.Status=draft

*Operation* SetMasterTimingData

Master)}!=NULL)

measurementData

*Direction* IN

*Variation* --

Slave)}!=NULL)

measurementData

*Direction* IN

*Variation* --

E\_OK E\_NOT\_OK

*Comment* Block of the table

E\_OK E\_NOT\_OK

*Operation* SetSlaveTimingData

*Comment* Block of the table

*IsService* true

*Variation*

*Possible Errors*

*Parameters*

*Possible Errors*

*Parameters*

*Possible Errors*

⌋(RS\_TS\_00034)

149 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

This chapter specifies the data types which will be used for the service port

The implementation header defines additionally those data types, which are listed in

interfaces for accessing the Synchronized Time-Base Manager service.

chapter [8.1.2,](#page-90-0) if not included by the application types header.

*Type* uint64

*Type* uint16

*Description* Structure which contains port identity data

**8.2.5.2 StbM\_SynchronizedTimeBaseType**

*Name* StbM\_SynchronizedTimeBaseType

*Comment* ClockIdentity of the clock

*Comment* Number of Ethernet port

*Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

<span id="page-149-0"></span>**8.2.5 Implementation Data Types**

**8.2.5.1 StbM\_PortIdType**

*Name* StbM\_PortIdType

*Available via* Rte\_StbM\_Type.h

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00142]**⌈

*Kind* Type

*Derived from* uint16

*Variation* --

*Available via* Rte\_StbM\_Type.h

clockIdentity

portNumber

**[SWS\_StbM\_00483]**⌈

*Kind* Structure

*Elements*

150 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Range* 0..2^16-1 -- --

⌋(SRS\_BSW\_00305, RS\_TS\_00005, RS\_TS\_00032, RS\_TS\_00035)

*Description* Variables of this type are used to represent the kind of synchronized time-base.

Bit 0 (LSB): 0x00: No Timeout on receiving Synchronisation Messages 0x01: Timeout on

Bit 2 0x00: Local Time Base is synchronous to Global Time Master 0x04: Local Time Base updates are based on a Time Gateway below the Global

Bit 3 0x00: Local Time Base is based on Local Time Base reference clock only (never synchronized with Global Time Base) 0x08: Local Time Base was at least synchronized with Global Time Base one time

Bit 4 0x00: No leap into the future within the received time for Time Base 0x10: Leap into the future within

Bit 5 0x00: No leap into the past within the received time for Time Base 0x20: Leap into the past within the received time for Time Base exceeds a

the received time for Time Base exceeds a

receiving Synchronisation Messages

Time Master

configured threshold

configured threshold

synchronized to the Global Time Master. The type is a bitfield of individual status bits, although not every combination is possible, i.e. any of the bits TIMEOUT, TIMELEAP\_ FUTURE, TIMELEAP\_PAST and SYNC\_TO\_GATEWAY can only be set if the

Variables of this type are used to express if and how a Local Time Base is

**8.2.5.3 StbM\_TimeBaseStatusType**

*Name* StbM\_TimeBaseStatusType

*Kind Name Mask Description*

bit TIMEOUT 0x01

GATEWAY 0x04

TIME\_BASE 0x08

FUTURE 0x10

PAST 0x20

GLOBAL\_TIME\_BASE bit is set.

Bit 1, 6, and 7 are always 0 (reserved for future usage)

bit SYNC\_TO\_

bit GLOBAL\_

bit TIMELEAP\_

bit TIMELEAP\_

**[SWS\_StbM\_00239]**⌈

*Kind* Bitfield

*from* uint8

*Derived* 

*Elements*

*Description*

*Variation* --

⌋(RS\_TS\_00009)

*via* Rte\_StbM\_Type.h

**8.2.5.4 StbM\_TimeStampShortType**

*Available* 

151 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**[SWS\_StbM\_00482]**⌈

*Kind* Structure

*Elements*

*Description*

*Available* 

*Variation* --

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00241]**⌈

*Kind* Structure

*Elements*

*via* Rte\_StbM\_Type.h

**8.2.5.5 StbM\_TimeStampType**

*Name* StbM\_TimeStampType

timeBaseStatus

nanoseconds

seconds

secondsHi

*Type* uint32

*Type* uint32

*Name* StbM\_TimeStampShortType

nanoseconds

seconds

*Type* uint32

*Type* uint32

*Comment* Nanoseconds part of the time

1970-01-01. 0 to 4.294.967.295 s ~ 136 years

[0x3FFF FFFF] Bit 30 and 31 reserved, default: 0

*Type* StbM\_TimeBaseStatusType

*Comment* Nanoseconds part of the time

*Comment* Status of the Time Base

*Comment* 32 bit LSB of the 48 bits Seconds part of the time

Variables of this type are used for expressing time stamps with a limited range including relative time and absolute calendar time. The absolute time starts from

0 to 999999999ns [0x3B9A C9FF] invalid value in nanoseconds: [0x3B9A CA00] to

152 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* 32 bit LSB of the 48 bits Seconds part of the time

*Comment* 16 bit MSB of the 48 bits Seconds part of the time

absolute calendar time. The absolute time starts from 1970-01-01. 0 to

**Note:** Start of absolute time (1970-01-01) is according to [\[18\],](#page-13-3) Annex C/C1 (refer to

*Type* StbM\_TimeBaseStatusType

*Comment* Nanoseconds part of the time

*Comment* 48 bit Seconds part of the time

*Comment* Status of the Time Base

Variables of this type are used for expressing time stamps including relative time and

[0x3B9A C9FF] invalid value in nanoseconds: [0x3B9A CA00] to [0x3FFF FFFF] Bit 30

281474976710655s == 3257812230d [0xFFFF FFFF FFFF] 0 to 999999999ns

*Type* uint16

and 31 reserved, default: 0

parameter "approximate epoch" for PTP)

**8.2.5.6 StbM\_TimeStampExtendedType**

*Name* StbM\_TimeStampExtendedType

timeBaseStatus

nanoseconds

seconds

*via* Rte\_StbM\_Type.h

*Type* uint32

*Type* uint64

*Description*

*Variation* --

⌋(RS\_TS\_00036)

**[SWS\_StbM\_00242]**⌈

*Kind* Structure

*Elements*

*Variation* --

⌋(RS\_TS\_00036)

*Available* 

*via* Rte\_StbM\_Type.h

*Available* 

153 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Description* Variables of this type are used for expressing time stamps including relative time and absolute calendar time. The absolute time starts from 1970-01-01.

**Note**: Start of absolute time (1970-01-01) is according to [\[18\],](#page-13-3) Annex C/C1 (refer to

*Range* -2147483647..2147483647 -- nanoseconds (-2147483647 .. 2147483647)

*Description* Variables of this type are used to express time differences / offsets as signed values

<span id="page-153-0"></span>parameter "approximate epoch" for PTP)

in in nanoseconds

**8.2.5.7 StbM\_TimeDiffType**

*Name* StbM\_TimeDiffType

*via* Rte\_StbM\_Type.h

**8.2.5.8 StbM\_RateDeviationType**

*Available via* Rte\_StbM\_Type.h

**8.2.5.9 StbM\_CloneConfigType**

*Name* StbM\_CloneConfigType

*Name* StbM\_RateDeviationType

**[SWS\_StbM\_00300]**⌈

*Kind* Type

*from* sint32

*Variation* --

⌋(RS\_TS\_00010)

**[SWS\_StbM\_00301]**⌈

*Kind* Type

*Derived from* sint16

*Variation* --

⌋(RS\_TS\_00017)

**[SWS\_StbM\_91011]**⌈

*Kind* Bitfield

*Available* 

*Derived* 

154 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Range* -32000..32000 -- parts per million (-32000..32000)

*Description* Variables of this type are used to express a rate deviation in ppm.

True: copy of time information to destination is deferred until Source Time base is updated next time by <bus>TSyn module False: time information copied

True: time information is transmitted on destination bus immediately after cloning False: time information is transmitted on destination bus only on next cyclic

immediately to Destination Time Base

shall be applied to Destination Time Base

transmission after cloning

bit APPLY\_RATE 0x04 True: Rate correction value of SOurce Time Base

*Derived* 

*Elements*

*Variation* --

⌋(RS\_TS\_00038)

**[SWS\_StbM\_00243]**⌈

*Kind* Structure

*via* Rte\_StbM\_Type.h

**8.2.5.10 StbM\_UserDataType**

*Name* StbM\_UserDataType

userDataLength

userByte0

userByte1

userByte2

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Comment* User Byte 0

*Comment* User Byte 1

*Comment* User Byte 2

*Available* 

*Elements*

*from* uint8

*Kind Name Mask Description*

COPY 0x01

TX 0x02

Bit 3 .. 7 are always 0 (reserved for future usage).

bit DEFERRED\_

bit IMMEDIATE\_

*Description* Bitfield to configure the cloning process.

155 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* User Data Length in bytes, value range: 0..3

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

**8.2.5.11 StbM\_CustomerIdType**

*Name* StbM\_CustomerIdType

*Available via* Rte\_StbM\_Type.h

⌋(RS\_TS\_00035, RS\_TS\_00016, RS\_TS\_00017)

**8.2.5.12 StbM\_TimeBaseNotificationType**

bit EV\_TIMEOUT\_

bit EV\_TIMEOUT\_

bit EV\_TIMELEAP\_

*Name* StbM\_TimeBaseNotificationType

*Range* 0..65535 -- (0x00..0xFFFF)

*Description* unique identifier of a notification customer

156 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Kind Name Mask Description*

bit EV\_GLOBAL\_TIME 0x01

FUTURE 0x08

AUTOSAR CP R21-11

Bit 0 (LSB): 0: synchronization to global time master not changed 1: GLOBAL\_ TIME\_BASE in StbM\_TimeBaseStatus

has changed from 0 to 1 0: otherwise

has changed from 1 to 0 0: otherwise

Bit 3 1: TIMELEAP\_FUTURE bit in time BaseStatus has changed from 0 to 1 0:

Type has changed from 0 to 1

OCCURRED 0x02 Bit 1: 1: TIMEOUT bit in timeBaseStatus

REMOVED 0x04 Bit 2 1: TIMEOUT bit in timeBaseStatus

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

**8.2.5.13 StbM\_SyncRecordTableHeadType**

*Name* StbM\_SyncRecordTableHeadType

HWfrequency

SynchronizedTimeDomain

*Type* uint8

157 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* Time Domain 0..15

AUTOSAR CP R21-11

Bit 4 1: TIMELEAP\_FUTURE bit in time BaseStatus has changed from 1 to 0 0:

Bit 5 1: TIMELEAP\_PAST bit in time BaseStatus has changed from 0 to 1 0:

Bit 6 1: TIMELEAP\_PAST bit in time BaseStatus has changed from 1 to 0 0:

Bit 7 1: SYNC\_TO\_GATEWAY bit in timeBaseStatus has changed from 0 to 1

Bit 8 1: SYNC\_TO\_GATEWAY bit of Time Domain changes from 1 to 0 0:

Bit 9: 1: A synchronization of the local time to the valid Global Time value has occured 0: No resynchronization event

Bit 10 1: a valid rate correction has been calculated (not beyond limits) 0: No rate

*Type* uint32

*Type* uint32

HWprescaler

**8.2.5.14 StbM\_SyncRecordTableBlockType**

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

*Type* StbM\_RateDeviationType

*Comment* HW Frequency in Hz

*Comment* Prescaler value

158 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* Least significant 32 bit of the Virtual Local Time directly after synchronization with the Global Time Base

*Comment* Seconds of the Local Time Base directly after synchronization with the

*Comment* Nanoseconds of the Local Time Base directly after synchronization with

*Comment* Time Base Status of the Local Time Base directly after synchronization

*Comment* Calculated Rate Deviation directly after rate deviation measurement

*Comment* Seconds of the Local Time Base directly before synchronization with the

*Comment* Nanoseconds of the Local Time Base directly before synchronization

LocSeconds

*Type* uint32

LocNanoSeconds

*Type* uint32

*Type* uint32

*Description* Synchronized Time Base Record Table Block

**8.2.5.15 StbM\_OffsetRecordTableHeadType**

*Name* StbM\_OffsetRecordTableHeadType

OffsetTimeDomain

*Description* Offset Time Base Record Table Header

*Type* uint8

*Comment* Time Domain 16..31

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

Global Time Base

with the Global Time Base

*Comment* Current propagation delay in nanoseconds

159 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**8.2.5.16 StbM\_OffsetRecordTableBlockType**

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

**8.2.5.17 StbM\_MasterConfigType**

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

160 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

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

**8.2.5.18 StbM\_EthTimeMasterMeasurementType**

*Type* StbM\_PortIdType

*Comment* sequenceId of sent Ethernet frame

*Comment* sourcePortId of sending Ethernet port

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_TimeStampShortType

*Comment* Egress timestamp of Sync frame

*Comment* the preciseOriginTime as copied to the Follow\_Up frame

*Comment* the correctionField as copied to the Follow\_Up frame

*Description* Structure with detailed data for Time Validation of the Time Master on Ethernet

*Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

*Name* StbM\_EthTimeMasterMeasurementType

*Type* uint16

syncEgressTimestamp

preciseOriginTimestamp

correctionField

*Available via* Rte\_StbM\_Type.h

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00505]**⌈

*Type* sint64

**8.2.5.19 StbM\_FrTimeMasterMeasurementType**

sequenceId

sourcePortId

161 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Name* StbM\_FrTimeMasterMeasurementType

sequenceCounter

*Type* uint16

referenceTimestamp

preciseOriginTimestamp

segmentId

currentCycle

*Type* uint8

currentMacroticks

*Type* uint16

macrotickDuration

*Type* uint16

*Type* uint32

cycleLength

*via* Rte\_StbM\_Type.h

*Type* uint8

*Comment* sequence counter of sent Sync frame

value of the Time Base

*Comment* (future) time value of the Time Base in Global Time

*Comment* Retrieved reference Virtual Local Time used to calculate (future) time

*Comment* network segment id of the physical channel on which the Sync message

*Comment* Value of current?Cycle upon transmission of the Sync message

*Comment* Value of Current?Macroticks upon transmission of the Sync message

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_TimeStampShortType

has been sent

*Comment* Duration of one Macrotick in ns

*Comment* Flexray cycle length in nanoseconds

*Description* Structure with detailed data for Time Validation of the Time Master on Flexray

*Variation* ({ecuc(FrTSyn/FrTSynGeneral/FrTSynTimeValidationSupport)} == True)

*Kind* Structure

*Elements*

*Available* 

162 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00511]**⌈

*Kind* Structure

*Elements*

*Available* 

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00506]**⌈

*Kind* Structure

*Elements* sequenceId

**8.2.5.20 StbM\_CanTimeMasterMeasurementType**

*Comment* Sequence counter of sent CAN frame

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_TimeStampShortType

has been sent

**8.2.5.21 StbM\_EthTimeSlaveMeasurementType**

*Name* StbM\_EthTimeSlaveMeasurementType

*Comment* Egress timestamp of Sync frame

*Comment* preciseOriginTimestamp as sent in the Follow up frame

*Description* Structure with detailed data for Time Validation of the Time Master on CAN

*Variation* ({ecuc(CanTSyn/CanTSynGeneral/CanTSynTimeValidationSupport)} == True)

*Comment* network segment id of the physical channel on which the Sync message

*Name* StbM\_CanTimeMasterMeasurementType

sequenceCounter

*Type* uint16

syncEgressTimestamp

preciseOriginTimestamp

segmentId

*via* Rte\_StbM\_Type.h

*Type* uint8

163 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Type* uint16

*Type* StbM\_PortIdType

syncIngressTimestamp

preciseOriginTimestamp

correctionField

pDelay

*Available via* Rte\_StbM\_Type.h

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00507]**⌈

*Type* sint64

*Type* uint32

referenceLocalTimestamp

referenceGlobalTimestamp

**8.2.5.22 StbM\_FrTimeSlaveMeasurementType**

sourcePortId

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

*Comment* SyncLocal Time Tuple (Virtual Local Time part)

*Comment* SyncLocal Time Tuple (Global Time part)

*Description* Structure with detailed data for Time Validation of the Time Slave on Ethernet

*Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

164 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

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

*Type* uint32

referenceLocalTimestamp

cycleLength

FCNT

*Comment* Sequence counter of received Sync frame

*Comment* Retrieved reference Virtual Local Time used to calculate (future) time

*Comment* Value of currentCycle used to update the Time Slave's local instance of

*Comment* Value of CurrentMacroticks used to update the Time Slave's local

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_TimeStampShortType

the Time Base

instance of the Time Base

*Comment* FCNT of received Sync frame

*Comment* Duration of one Macrotick in ns

*Comment* Flexray cycle length in nanoseconds

*Type* StbM\_VirtualLocalTimeType

value of the Time Base

*Comment* Timestamp contained in received Sync frame

*Kind* Structure

*Elements*

165 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* SyncLocal Time Tuple (Virtual Local Time part)

referenceGlobalTimestampSec

segmentId

*via* Rte\_StbM\_Type.h

*Available* 

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00510]**⌈

*Kind* Structure

*Elements*

*Type* uint8

*Type* StbM\_TimeStampShortType

has been received

**8.2.5.23 StbM\_CanTimeSlaveMeasurementType**

*Name* StbM\_CanTimeSlaveMeasurementType

sequenceCounter

*Type* uint16

syncIngressTimestamp

preciseOriginTimestamp

referenceLocalTimestamp

referenceGlobalTimestamp

*Comment* SyncLocal Time Tuple (Global Time part)

*Description* Structure with detailed data for Time Validation of the Time Slave on Flexray

*Variation* ({ecuc(FrTSyn/FrTSynGeneral/FrTSynTimeValidationSupport)} == True)

*Comment* sequence counter of received Sync frame

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_TimeStampShortType

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_TimeStampShortType

*Comment* Ingress timestamp of Sync frame

*Comment* network segment id of the physical channel on which the Sync message

166 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* SyncLocal Time Tuple (Virtual Local Time part)

*Comment* preciseOriginTimestamp taken from the received Follow\_Up frame

*Comment* network segment id of the physical channel on which the Sync message

*Comment* SyncLocal Time Tuple (Global Time part)

has been received

*Description* Structure with detailed timing data for the Time Slave on CAN

**8.2.5.24 StbM\_PdelayInitiatorMeasurementType**

*Comment* Sequence Id of sent Pdelay\_Req frame

*Comment* sourcePortId of sent Pdelay\_Req frame

*Comment* sourcePortId of received Pdelay\_Resp frame

*Name* StbM\_PdelayInitiatorMeasurementType

sequenceId

requestPortId

responsePortId

*Type* uint16

*Type* StbM\_PortIdType

*Type* StbM\_PortIdType

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_VirtualLocalTimeType

requestOriginTimestamp

responseReceiptTimestamp

requestReceiptTimestamp

*Variation* ({ecuc(CanTSyn/CanTSynGeneral/CanTSynTimeValidationSupport)} == True)

segmentId

*via* Rte\_StbM\_Type.h

*Available* 

⌋(RS\_TS\_00034)

**[SWS\_StbM\_00508]**⌈

*Kind* Structure

*Elements*

*Type* uint8

167 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* Ingress timestamp of Pdelay\_Resp in Virtual Local Time

*Comment* Egress timestamp of Pdelay\_Req in Virtual Local Time

*Type* StbM\_TimeStampShortType

*Type* StbM\_TimeStampShortType

*Type* StbM\_VirtualLocalTimeType

*Type* StbM\_TimeStampShortType

*Comment* Currently valid Pdelay value

*Description* Structure with detailed timing data for the pDelay Initiator

**8.2.5.25 StbM\_PdelayResponderMeasurementType**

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

*Type* uint16

*Type* uint32

received Pdelay\_Resp

received Pdelay\_Resp\_Follow\_Up

*Comment* Ingress timestamp of Pdelay\_Req in Global Time taken from the

*Comment* Egress timestamp of Pdelay\_Resp in Global Time taken from the

*Comment* Value of the Virtual Local Time of the reference Global Time Tuple

*Comment* Value of the local instance of the Global Time of the reference Global

168 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* sequenceId of received Pdelay\_Req frame

*Comment* sourcePortId of received Pdelay\_Req frame

responsePortId

*Type* StbM\_PortIdType

requestReceiptTimestamp

responseOriginTimestamp

referenceLocalTimestamp

referenceGlobalTimestamp

*Comment*

*Comment*

*via* Rte\_StbM\_Type.h

**8.2.5.26 StbM\_TimeSyncType**

STBM\_TIMESYNC\_

*Name* StbM\_TimeSyncType

*Available* 

*Range*

⌋(RS\_TS\_00034)

**[SWS\_StbM\_91009]**⌈

*Kind* Enumeration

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

169 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

ETHERNET 0x01 Indicates Time Synchronization on

STBM\_TIMESYNC\_CAN 0x02 Indicates Time Synchronization on CAN

STBM\_TIMESYNC\_FLEXRAY 0x03 Indicates Time Synchronization on Flexray

Ethernet

*Description* Indicates the underlying Time Sync module

*Variation* --

⌋(RS\_TS\_20069)

**[SWS\_StbM\_91010]**⌈

*Kind* Structure

*Elements*

*Variation* --

*via* Rte\_StbM\_Type.h

*Available* 

*via* Rte\_StbM\_Type.h

**8.2.5.27 StbM\_ProtocolParamType**

*Name* StbM\_ProtocolParamType

protocolType

*Type* StbM\_TimeSyncType

IEEE 802.1AS

802.1AS

IEEE 802.1AS

cumulativeScaledRateOffset

*Type* sint32

gmTimeBaseIndicator

*Type* uint16

lastGmPhaseChange

*Type* sint32

scaledLastGmFreqChange

*Type* uint32

*Comment* Indicates the underlying Time Sync module.

*Comment* The cumulative rate offset of the Time Master acc. to IEEE 802.1AS

*Comment* The time base indicator of the current Global Time Master acc. to

*Comment* The phase change of the current Global Time Master acc. to IEEE

*Comment* The scaled last frequency change of the Global Time Master acc. to

individual TimeSync modules (only EthTSyn specific parameters are known so far)

*Available* 

170 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Description* This structure defines TimeSync protocol specific parameters relevant for the

⌋(RS\_TS\_20069)

171 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-171-0"></span>**9 Sequence diagrams**

Synchronized Time-Base Manager.

**9.1 StbM Initialization**

**Figure 14: StbM Initialization**

<span id="page-171-1"></span>to ease understanding of the specification.

«module» EcuM

The sequence diagrams in this chapter show the basic operations of the

Please note that the sequence diagrams are an extension for illustrational purposes

StbM\_Init()

StbM\_Init()

172 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

AUTOSAR CP R21-11

«module» StbM

<span id="page-172-0"></span>**9.2 Immediate Time Synchronisation**

173 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Figure 15: Immediate time synchronization sequence (StbM API)**

[ScheduleStatus == SCHEDULETABLE\_WAITING or SCHEDULETABLE\_RUNNING or SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS]

SyncScheduleTable(ScheduleTableType, GlobalTimeTickType)

SyncScheduleTable()

GetScheduleTableStatus(StatusType, ScheduleTableType, ScheduleTableStatusRefType\*)

<span id="page-173-0"></span>**9.3 Explicit synchronization of OS ScheduleTable**

«module» StbM

BSW Task (OS task or cyclic call)

alt

[else]

StbM\_MainFunction()

**Figure 16: Explicit synchronization of OS Schedule Table**

StbM\_MainFunction()

174 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

AUTOSAR CP R21-11

«module» Os

<span id="page-174-0"></span>**10 Configuration specification**

<span id="page-174-1"></span>the module Synchronized Time-Base Manager.

*SWS Item* **ECUC\_StbM\_00065 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

*Module Name StbM*

*Post-Build Variant Support* true

StbMTriggeredCustomer 0..\*

**10.2Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-30-0) and Chapter [8.](#page-89-0)

selectable configuration sets), but not post-build loadable configuration.

**10.1 How to read this chapter**

comprehension.

<span id="page-174-2"></span>*SWS\_BSWGeneral.*

<span id="page-174-3"></span>configuration time.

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

175 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

StbMDevErrorDetect: EcucBooleanParamDef defaultValue = false

StbMVersionInfoApi: EcucBooleanParamDef defaultValue = false

> StbMMainFunctionPeriod: EcucFloatParamDef

StbMGetCurrentTimeExtendedAvailable: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> StbMTimeRecordingSupport: EcucBooleanParamDef

StbMGptTimerRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference +destination

StbMTimerStartThreshold: EcucFloatParamDef

StbMEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0.0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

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

StbMGeneral: EcucParamConfContainerDef

+container

<span id="page-175-0"></span>**10.2.2 StbMGeneral**

*Configuration Parameters* 

*SWS Item* **ECUC\_StbM\_00002 :** 

*SWS Item* **ECUC\_StbM\_00012 :**  *Name* StbMDevErrorDetect

<span id="page-175-1"></span>base Manager

*Container Name* StbMGeneral

*Parent Container* StbMGeneral

*Parent Container* StbM

+container

+container

176 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

true: detection and notification is enabled.

*Description* Switches the development error detection and notification on or off.

*Description* This container holds the general parameters of the Synchronized Time-

AUTOSAR CP R21-11

GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

false: detection and notification is disabled.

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

<span id="page-176-1"></span>*Link time* -- *Post-build time* --

*Description* Schedule period of the main function StbM\_MainFunction. Unit: [s].

<span id="page-176-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

GetCurrentTime with a 64 bit argument is provided.

*Pre-compile time* X All Variants

177 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Link time* --

*Description* Enables/Disables the usage of the recording functionality for Synchronized

and Offset timebases for Global Time precision measurement purpose.

Notification Customers for which the corresponding Customer Timer is

True: version information API activated False: version information API

<span id="page-177-0"></span>*Post-build time* --

*Description* This interval defines, when a GPT Timer shall be started for Time

*Pre-compile time* X All Variants

*Description* Activate/Deactivate the version information API (StbM\_GetVersionInfo).

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

deactivated.

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-177-1"></span>*Link time* -- *Post-build time* --

*Description* Reference to EcucPartition, where StbM module is assigned to.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

running [unit: seconds].

*Scope / Dependency* scope: local

*Parent Container* StbMGeneral

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* StbMGeneral

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00013 :**  *Name* StbMVersionInfoApi *Parent Container* StbMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_StbM\_00069 :**  *Name* StbMEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*SWS Item* **ECUC\_StbM\_00063 :**  *Name* StbMTimerStartThreshold

*Type* EcucFloatParamDef

178 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Pre-compile time* X All Variants

The designated GPT timer has to be configured to have a tick duration of

*Description* This represents an optional sub-container in case any Time Notification

*Pre-compile time* X All Variants

*Description* Synchronized time.base collects the information about a specific time-base

*Pre-compile time* X All Variants

*Description* For postbuild variant of the StbM this parameter has to be set to true for a

StbMIsSystemWideGlobalTimeMaster.

has to be enabled/disabled separately via parameter

Global Time Master that may act as a system-wide source of time. Otherwise no corresponding service ports/interfaces is provided.

The Global Time Master functionality behind the service ports/interfaces

<span id="page-178-1"></span>provider within the system.

*Link time* -- *Post-build time* --

<span id="page-178-2"></span>Customer is configured.

*Type* Symbolic name reference to [ GptChannelConfiguration ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

one micro second.

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_StbM\_00039 :**  *Name* StbMGptTimerRef *Parent Container* StbMGeneral

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

<span id="page-178-0"></span>**10.2.3 StbMSynchronizedTimeBase**

*Parent Container* StbM

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_StbM\_00003 :** 

*SWS Item* **ECUC\_StbM\_00066 :** 

*Type* EcucBooleanParamDef

*Parent Container* StbMSynchronizedTimeBase

*Name* StbMAllowSystemWideGlobalTimeMaster

*Container Name* StbMSynchronizedTimeBase

*No Included Containers* 

*Post-Build Variant* 

*Class* 

179 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Link time* --

*Pre-compile time* X All Variants

*Post-build time* --

*Link time* -- *Post-build time* --

*Description* This attribute describes the required number of updates to the Time Base

*Pre-compile time* X All Variants

*Description* This parameter shall be set to true for a Global Time Master that acts as a

on different buses it is connected to.

*Link time* -- *Post-build time* --

system-wide source of time information with respect to Global Time. It is possible that several Global Time Masters exist that have set this parameter set to true because the Global Time Masters exist once per Global Time Domain and one ECU may own several Global Time Domains

*Link time* -- *Post-build time* --

<span id="page-179-0"></span>*Link time* -- *Post-build time* --

where the time difference to the previous value has to remain below StbMTimeLeapPastThreshold/StbMTimeLeapFutureThreshold until the TIMELEAP\_PAST/TIMELEAP\_FUTURE bit within timeBaseStatus of the

*Value Configuration Class Pre-compile time* X All Variants

Time Base is cleared.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* StbMIsSystemWideGlobalTimeMaster

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* 1

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00068 :**  *Name* StbMNotificationInterface *Parent Container* StbMSynchronizedTimeBase

<span id="page-179-1"></span>a status event.

*Range* CALLBACK --

*Type* EcucEnumerationParamDef

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00036 :** 

*Type* EcucBooleanParamDef

*Parent Container* StbMSynchronizedTimeBase

*SWS Item* **ECUC\_StbM\_00037 :**  *Name* StbMClearTimeleapCount *Parent Container* StbMSynchronizedTimeBase

*Type* EcucIntegerParamDef

180 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

CALLBACK\_AND\_SR\_INTERFACE --

*Description* The parameter defines what type of interface shall be used to notify a customer of

NO\_NOTIFICATION -- SR\_INTERFACE --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-180-0"></span>scope: local

*SWS Item* **ECUC\_StbM\_00046 :** 

*Type* EcucFunctionNameDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* 0

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_StbM\_00045 :**  *Name* StbMStatusNotificationMask *Parent Container* StbMSynchronizedTimeBase

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Name* StbMStatusNotificationCallback *Parent Container* StbMSynchronizedTimeBase

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Name of the customer specific status notification callback function, which

*Pre-compile time* X All Variants

dependency: StbMStatusNotificationCallback shall be available, if and only

defines the events for which the event notification callback function shall

if StbMNotificationInterface is set to either CALLBACK or

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-180-1"></span>CALLBACK\_AND\_SR\_INTERFACE.

*Description* The parameter defines the initial value for NotificationMask mask, which

*Value Configuration Class Pre-compile time* X All Variants

be called.

shall be called, if a non-masked status event occurs.

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

181 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* --

*Range* ]0 .. INF[

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00028 :**  *Name* StbMSyncLossTimeout *Parent Container* StbMSynchronizedTimeBase

*Type* EcucFloatParamDef

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_StbM\_00031 :** 

*Name* StbMStoreTimebaseNonVolatile *Parent Container* StbMSynchronizedTimeBase

*Type* EcucEnumerationParamDef

<span id="page-181-1"></span>scope: local

*SWS Item* **ECUC\_StbM\_00021 :** 

*Parent Container* StbMSynchronizedTimeBase

*Name* StbMSynchronizedTimeBaseIdentifier

Range:

*Value Configuration Class Pre-compile time* X All Variants

*Range* NO\_STORAGE --

*Link time* -- *Post-build time* --

*Description* This allows for specifying that the Time Base shall be stored in the NvRam.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

STORAGE\_AT\_SHUTDOWN --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Identification of a Synchronized TimeBase via a unique identifier.

128 .. 65535: Reserved

<span id="page-181-0"></span>*Link time* -- *Post-build time* --

*Description* This attribute describes the timeout for the situation that the time

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

 0 .. 15: Synchronized Time Bases 16 .. 31: Offset Time Bases 32 .. 127: Pure Local Time Bases

182 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

synchronization gets lost in the scope of the time domain. Unit: seconds

*Pre-compile time* X All Variants

*Description* This represents the maximum allowed positive difference between a newly

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-182-3"></span>*Link time* -- *Post-build time* --

*Description* This represents the maximum allowed negative difference between the

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-182-0"></span>*Link time* -- *Post-build time* --

received Global Time Base value and the current Local Time Base value

current Local Time Base value and a newly received Global Time Base

*Link time* -- *Post-build time* --

<span id="page-182-2"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

[unit: seconds].

*Value Configuration Class Pre-compile time* X All Variants

value [unit: seconds].

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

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

<span id="page-182-1"></span>*SWS Item* **ECUC\_StbM\_00030 :**  *Name* StbMOffsetTimeBase

*Parent Container* StbMSynchronizedTimeBase

*SWS Item* **ECUC\_StbM\_00042 :** 

*Type* EcucFloatParamDef

*Name* StbMTimeLeapPastThreshold *Parent Container* StbMSynchronizedTimeBase

*SWS Item* **ECUC\_StbM\_00041 :** 

*Type* EcucFloatParamDef

*Name* StbMTimeLeapFutureThreshold *Parent Container* StbMSynchronizedTimeBase

*Multiplicity Configuration* 

183 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Description* This is the reference to the Synchronized Time-Base this Offset Time-Base is based on. This reference makes the containing StbMSynchronizedTimeBase an Offset Time-Base.

*Pre-compile time* X All Variants

*Description* This is a reference to a Time Base, which the current Time Base is cloned

*Pre-compile time* X All Variants

StbMLocalTimeClock 0..1 References the hardware reference clock of this Synchronized

a Time-base related event.

correction of a Time Base.

precision measurement of a Time Base.

Time Base.

StbMTimeCorrection 0..1 Collects the information relevant for the rate- and offset

StbMTimeRecording 0..1 Collects the information relevant for configuration of the

StbMTimeValidation 0..1 Container with Time Validation configuration for Time Base.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

from. This makes the referenced Time Base the source Time Base for cloning and the current Time the destination Time Base for cloning.

This container holds the configuration of a notification

customer, which is notified is informed about the occurance of

*Link time* -- *Post-build time* --

<span id="page-183-0"></span>*Link time* -- *Post-build time* --

*Type* Reference to [ StbMSynchronizedTimeBase ]

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ StbMSynchronizedTimeBase ]

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

StbMNotificationCustomer 0..\*

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*SWS Item* **ECUC\_StbM\_00074 :**  *Name* StbMSourceTimeBase *Parent Container* StbMSynchronizedTimeBase

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

184 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

+literal

+literal

StbMSynchronizedTimeBaseIdentifier: EcucIntegerParamDef

StbMTimeLeapFutureThreshold: EcucFloatParamDef

StbMStoreTimebaseNonVolatile: EcucEnumerationParamDef

StbMSyncLossTimeout: EcucFloatParamDef

StbMOffsetTimeBase: EcucReferenceDef

StbMSourceTimeBase: EcucReferenceDef

StbMClearTimeleapCount: EcucIntegerParamDef

EcucParamConfContainerDef

EcucParamConfContainerDef

EcucFunctionNameDef

StbMNotificationInterface: EcucEnumerationParamDef

min = 1 max = 65535 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535 symbolicNameValue = true

+parameter

+parameter

+destination

+destination

+reference

+reference

+parameter

+parameter

+parameter

+parameter

+subContainer

+parameter

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

185 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

AUTOSAR CP R21-11

NO\_STORAGE: EcucEnumerationLiteralDef

STORAGE\_AT\_SHUTDOWN: EcucEnumerationLiteralDef

> min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295 defaultValue = 0 lowerMultiplicity = 0

upperMultiplicity = 1 StbMStatusNotificationCallback:

+parameter

+parameter

+parameter

+parameter

+literal

+literal

+literal

+literal

upperMultiplicity = 1 SR\_INTERFACE:

upperMultiplicity = 1 StbMTimeCorrection:

upperMultiplicity = 1 StbMTimeRecording:

+subContainer

+subContainer

+subContainer

StbMNotificationCustomer: upperMultiplicity = 1

StbMIsSystemWideGlobalTimeMaster: EcucBooleanParamDef

StbMAllowSystemWideGlobalTimeMaster: EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

> StbMStatusNotificationMask: EcucIntegerParamDef

> StbMLocalTimeClock: EcucParamConfContainerDef

EcucEnumerationLiteralDef

CALLBACK\_AND\_SR\_INTERFACE: EcucEnumerationLiteralDef

NO\_NOTIFICATION: EcucEnumerationLiteralDef

CALLBACK: EcucEnumerationLiteralDef

EcucParamConfContainerDef

StbMTimeValidation: EcucParamConfContainerDef

lowerMultiplicity = 0

lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = 1

StbMTimeLeapPastThreshold: EcucFloatParamDef

<span id="page-185-0"></span>**10.2.4 StbMTimeCorrection**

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

<span id="page-185-1"></span>*Link time* -- *Post-build time* --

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

186 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Link time* -- *Post-build time* --

*Link time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* This attribute describes the maximum allowed absolute value of the rate

deviation value to be set by StbM\_SetRateCorrection() [unit: ppm].

<span id="page-186-2"></span>*Post-build time* --

*Description* Defines the interval during which the adaptive rate correction cancels out the rate- and time deviation [unit: seconds].

*Pre-compile time* X All Variants

*Description* Threshold for the correction method. Deviations below this value will be

time- and rate in form of a jump [unit: seconds].

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-186-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* StbMRateCorrectionMeasurementDuration

corrected by a linear reduction over a defined timespan. Values equal- and greater than this value will be corrected by immediately setting the correct

*Link time* -- *Post-build time* --

<span id="page-186-1"></span>*Link time* -- *Post-build time* --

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

187 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Description* Definition of the time span [s] which is used to calculate the rate deviation.

*Pre-compile time* X All Variants

*Description* Number of simultaneous rate measurements to determine the current rate

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-187-0"></span>*Link time* -- *Post-build time* --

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

188 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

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

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMTimeCorrection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

189 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

min = 0 max = 32000 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

<span id="page-189-0"></span>**10.2.5 StbMLocalTimeClock**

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

*Type* Choice reference to [ CanTSynGlobalTimeDomain ,

*Description* Reference to the local time hardware.

<span id="page-189-3"></span>*Link time* -- *Post-build time* --

*Description* Represents the prescaler to calculate the resulting frequency of the HW

reference clock used by the StbM.

<span id="page-189-1"></span>*Link time* -- *Post-build time* --

*Parent Container* StbMSynchronizedTimeBase

*Description* References the hardware reference clock of this Synchronized Time Base.

*Pre-compile time* X All Variants

*Description* Represents the frequency [Hz] of the HW reference clock used by the

<span id="page-189-2"></span>*Link time* -- *Post-build time* --

190 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

EthTSynGlobalTimeDomain , GptChannelConfiguration , OsCounter ]

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

> StbMClockFrequency: EcucIntegerParamDef

StbMClockPrescaler: EcucIntegerParamDef

StbMLocalTimeHardware: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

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

+subContainer

*Scope / Dependency* scope: local

*Class* 

191 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

AUTOSAR CP R21-11

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

+destination

+destination

+destination

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-191-0"></span>**10.2.6 StbMTimeRecording**

*Multiplicity* false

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

*Name* StbMSyncTimeRecordBlockCallback

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_StbM\_00049 :**  *Container Name* StbMTimeRecording

*SWS Item* **ECUC\_StbM\_00061 :** 

*Parent Container* StbMTimeRecording

*Type* EcucFunctionNameDef

*Name* StbMOffsetTimeRecordBlockCallback

*Parent Container* StbMSynchronizedTimeBase

*Description* Collects the information relevant for configuration of the precision measurement of a Time Base.

> <span id="page-191-3"></span>*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* Name of the customer specific callback function, which shall be called, if a

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-191-1"></span>*Link time* -- *Post-build time* --

*Description* Represents the number of Blocks used for queing time measurement events for the Offset Time Base Record Table.

*Value Configuration Class Pre-compile time* X All Variants

*Name* StbMOffsetTimeRecordTableBlockCount

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-191-2"></span>*Link time* -- *Post-build time* --

measurement data for a Offset Time Base are available.

192 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Description* Name of the customer specific callback function, which shall be called, if a

measurement data for a Synchronized Time Base are available.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-192-0"></span>*Link time* -- *Post-build time* --

*Description* Represents the number of Blocks used for queing time measurement

events for the Synchronized Time Base Record Table.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Name* StbMSyncTimeRecordTableBlockCount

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

*Type* EcucFunctionNameDef

193 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

StbMSyncTimeRecordTableBlockCount: EcucIntegerParamDef

StbMOffsetTimeRecordTableBlockCount: EcucIntegerParamDef

StbMSyncTimeRecordBlockCallback: EcucFunctionNameDef

StbMOffsetTimeRecordBlockCallback: EcucFunctionNameDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535

min = 0 max = 65535

+parameter

+parameter

*Description* Container with Time Validation configuration for Time Base.

<span id="page-193-2"></span>*Link time* -- *Post-build time* --

*Description* Size of record table for Time Validation (number of blocks).

*Name* StbMTimeValidationRecordTableBlockCount

+parameter

+parameter

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMTimeRecording: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-193-0"></span>**10.2.7 StbMTimeValidation**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* --

*Range* 0 .. 65535

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_StbM\_00072 :**  *Container Name* StbMTimeValidation

*SWS Item* **ECUC\_StbM\_00073 :** 

*Parent Container* StbMTimeValidation

*Type* EcucIntegerParamDef

*Parent Container* StbMSynchronizedTimeBase

+subContainer

194 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-193-1"></span>*Pre-compile time* X All Variants

StbMTimeValidationRecordTableBlockCount: EcucIntegerParamDef

<span id="page-194-1"></span>notified is informed about the occurance of a Time-base related event.

min = 0 max = 65535

*Description* This container holds the configuration of a notification customer, which is

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Identification of a event notification customer.

*Value Configuration Class Pre-compile time* X All Variants

+parameter

*Post-Build Variant Value* false

*No Included Containers* 

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMTimeValidation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-194-0"></span>**10.2.8 StbMNotificationCustomer**

*SWS Item* **ECUC\_StbM\_00050 :**  *Container Name* StbMNotificationCustomer *Parent Container* StbMSynchronizedTimeBase

*SWS Item* **ECUC\_StbM\_00062 :**  *Name* StbMNotificationCustomerId *Parent Container* StbMNotificationCustomer

+subContainer

*Post-Build Variant* 

*Class* 

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00064 :** 

*Name* StbMTimeNotificationCallback

*Scope / Dependency* scope: local

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

195 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-194-2"></span>*Link time* -- *Post-build time* --

StbMNotificationCustomerId: EcucIntegerParamDef

symbolicNameValue = true

StbMTimeNotificationCallback: EcucFunctionNameDef

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535

<span id="page-195-1"></span>The triggered customer is directly triggered by the Synchronized Timebase Manager by getting synchronized with the current (global) definition

+parameter

+parameter

*Description* Name of the customer specific notification callback function, which shall be

called, if the time previously set by the customer is reached.

*Parent Container* StbMNotificationCustomer

*Type* EcucFunctionNameDef

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

+subContainer

*Scope / Dependency* scope: local

StbMSynchronizedTimeBase: EcucParamConfContainerDef

StbMNotificationCustomer: EcucParamConfContainerDef

<span id="page-195-0"></span>**10.2.9 StbMTriggeredCustomer**

*Parent Container* StbM

*Post-Build Variant* false

*Description* 

*SWS Item* **ECUC\_StbM\_00004 :**  *Container Name* StbMTriggeredCustomer

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = \*

196 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

of time and passage of time.

*Pre-compile time* X All Variants

The period is documented in microseconds.

<span id="page-196-1"></span>*Link time* -- *Post-build time* --

*Description* The triggering period of the triggered customer, called by the

<span id="page-196-0"></span>*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Mandatory reference to the required synchronized time-base.

*Link time* -- *Post-build time* --

*Description* Mandatory reference to synchronized OS ScheduleTable, which will be explicitly synchronized by the StbM.

StbM\_MainFunction.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ StbMSynchronizedTimeBase ]

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 

*Class* 

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00010 :** 

*Parent Container* StbMTriggeredCustomer

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_StbM\_00020 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

<span id="page-196-2"></span>*SWS Item* **ECUC\_StbM\_00007 :**  *Name* StbMOSScheduleTableRef *Parent Container* StbMTriggeredCustomer

*Type* Reference to [ OsScheduleTable ]

*Name* StbMSynchronizedTimeBaseRef

*Name* StbMTriggeredCustomerPeriod *Parent Container* StbMTriggeredCustomer

197 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

+destination

StbMOSScheduleTableRef: EcucReferenceDef

+destination +reference

StbMSynchronizedTimeBaseRef: EcucReferenceDef

StbMTriggeredCustomerPeriod: EcucIntegerParamDef

If variant is VARIANT-POST-BUILD, StbMAllowSystemWideGlobalTimeMaster

If variant is VARIANT-POST-BUILD, StbMIsSystemWideGlobalTimeMaster can

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

only be set to TRUE, if StbMAllowSystemWideGlobalTimeMaster is set to

min = 0 max = 4294967295

+parameter

+reference

StbMTriggeredCustomer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-197-0"></span>**10.3Constraints**

shall be mandatory.

<span id="page-197-1"></span>TRUE.

**[SWS\_StbM\_CONSTR\_00001]**

**[SWS\_StbM\_CONSTR\_00002]**

**10.4Published Information**

198 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

AUTOSAR CP R21-11

OsScheduleTable: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-198-0"></span>**11 Not applicable requirements**

**[SWS\_StbM\_00140]** ⌈These requirements are not applicable to this specification.⌋ (RS\_TS\_20031, RS\_TS\_20032, RS\_TS\_20033, RS\_TS\_20034, RS\_TS\_20035, RS\_TS\_20036, RS\_TS\_20037, RS\_TS\_20038, RS\_TS\_20039, RS\_TS\_20040, RS\_TS\_20041, RS\_TS\_20042, RS\_TS\_20043, RS\_TS\_20044, RS\_TS\_20045, RS\_TS\_20046, RS\_TS\_20047, RS\_TS\_20048, RS\_TS\_20051, RS\_TS\_20052, RS\_TS\_20053, RS\_TS\_20054, RS\_TS\_20058, RS\_TS\_20059, RS\_TS\_20060, RS\_TS\_20061, RS\_TS\_20062, RS\_TS\_20063, RS\_TS\_20066, RS\_TS\_20068, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00304, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00334, SRS\_BSW\_00336, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00344, SRS\_BSW\_00347, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00375, SRS\_BSW\_00378, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00413, SRS\_BSW\_00415, SRS\_BSW\_00416,SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437,

SRS\_BSW\_00438, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_BSW\_00453)

199 of 199 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager