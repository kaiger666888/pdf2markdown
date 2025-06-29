• Document clean-up, Title changed • Chapter "9 Sequence diagrams" temporarily deleted for clean-up

• Review findings (terminology, typos,

• Document adapted to new template • Terminology clarification and cleanup

• Requirements traceability changed to

• Functional description detached from

**Document Title** Specification of Time

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 880

Synchronization

**Document Change History**

purposes

• Uptraces updated

etc.) resolved

Documents

specification

actual API

1 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

• Editorial changes

• Add Time Validation

Final to published

• TSYNC API redesign and requirments updates

• Harmomized with CP and RS

Foundation RS TimeSync

• Changed Document Status from

• Improved resource discovery

• Minor changes and bugfixes

• Class design changed to ensure type

• API related sections moved from

chapter 7 to chapter 8 • Minor changes and bugfixes

safety

• Initial release

2 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

2018-03-29 18-03

2017-10-27 17-10

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other Functional Clusters](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-15-0) 16

4 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

[7.1 General Overview of TS](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.1 Base functionality of every Time Base](#page-16-0) . . . . . . . . . . . . . 17 [7.1.1.1 Time Base Status](#page-16-1) . . . . . . . . . . . . . . . . . . . . 17 [7.1.1.2 Rate Deviation](#page-16-2) . . . . . . . . . . . . . . . . . . . . . 17 [7.1.1.3 Clock Time Value](#page-16-3) . . . . . . . . . . . . . . . . . . . . 17 [7.1.2 Status Flags of TBRs](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.3 Time Synchronization and Protocols](#page-17-1) . . . . . . . . . . . . . . 18 [7.2 Functional cluster life cycle](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.1 Startup](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.1.1 Default values](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.2 Shutdown](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3 Normal Operation](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3.1 Introduction](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3.1.1 Time Base Manifestations](#page-19-0) . . . . . . . . . . . . . . . 20 [7.3.2 Roles of the Time Base Resources](#page-19-1) . . . . . . . . . . . . . . 20 [7.3.2.1 Global Time Master](#page-19-2) . . . . . . . . . . . . . . . . . . 20 [7.3.2.2 Time Slave](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.3 Time Base Resources](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.3.1 Slave Time Bases](#page-20-2) . . . . . . . . . . . . . . . . . . . 21 [7.3.4 Immediate Time Synchronization](#page-21-0) . . . . . . . . . . . . . . . . 22

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10 [3.2 Further applicable specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Known limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.1 Configuration](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.2 Time Gateway](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.3 Out of Scope](#page-10-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-5) . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.3 Recommendation](#page-10-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[2.1 Acronyms and Abbreviations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2 Definitions](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2.1 ara::core::SteadyClock](#page-8-1) . . . . . . . . . . . . . . . . . . . . . 9 [2.2.2 Time Base Application](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

[7.3.5 User Data](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.6 Time Correction](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.6.1 Rate Correction for Time Slaves](#page-21-3) . . . . . . . . . . . 22 [7.3.6.2 Offset Correction for Time Consumer](#page-23-0) . . . . . . . . . 24 [7.3.6.3 Rate Correction for Global Time Masters](#page-25-0) . . . . . . . 26 [7.3.7 Notifications of Time Base Consumer](#page-25-1) . . . . . . . . . . . . . 26 [7.3.7.1 Status flags notification](#page-25-2) . . . . . . . . . . . . . . . . 26 [7.3.7.2 Synchronization status notification](#page-26-0) . . . . . . . . . . 27 [7.3.7.3 LeapJump notification](#page-26-1) . . . . . . . . . . . . . . . . . 27 [7.3.8 Global Time Precision Measurement Support](#page-26-2) . . . . . . . . . 27 [7.3.9 Global Time Validation Measurement Support](#page-27-0) . . . . . . . . 28

[8 API specification](#page-30-0) 31

[8.1 API Common Data Types](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.1.1 Timestamp](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.1.2 TimeBase struct](#page-30-3) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.1.2.1 rep](#page-30-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.1.2.2 period](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.1.2.3 duration](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.1.2.4 time\\_point](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.1.2.5 is\\_steady](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.1.3 LeapJump](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.1.4 SynchronizationStatus](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . 34 [8.2 Common Function Definition of Time Bases Provider](#page-33-1) . . . . . . . . . . 34 [8.2.1 SynchronizedTimeBaseProvider](#page-33-2) . . . . . . . . . . . . . . . . 34 [8.2.1.1 Special member functions](#page-33-3) . . . . . . . . . . . . . . . 34 [8.2.1.2 SetTime](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.2.1.3 UpdateTime](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . 37 [8.2.1.4 GetCurrentTime](#page-36-1) . . . . . . . . . . . . . . . . . . . . 37 [8.2.1.5 SetRateCorrection](#page-37-0) . . . . . . . . . . . . . . . . . . . 38 [8.2.1.6 GetRateCorrection](#page-37-1) . . . . . . . . . . . . . . . . . . . 38 [8.2.1.7 SetUserData](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . 39 [8.2.1.8 GetUserData](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . 39 [8.2.1.9 RegisterTimeValidationNotification](#page-38-2) . . . . . . . . . . 39 [8.2.1.10 UnregisterTimeValidationNotification](#page-39-0) . . . . . . . . . 40 [8.2.2 OffsetTimeBaseProvider](#page-39-1) . . . . . . . . . . . . . . . . . . . . 40 [8.2.2.1 Special member functions](#page-40-0) . . . . . . . . . . . . . . . 41 [8.2.2.2 SetOffsetTime](#page-41-0) . . . . . . . . . . . . . . . . . . . . . 42 [8.2.2.3 GetCurrentTime](#page-42-0) . . . . . . . . . . . . . . . . . . . . 43 [8.2.2.4 SetRateCorrection](#page-42-1) . . . . . . . . . . . . . . . . . . . 43 [8.2.2.5 GetRateCorrection](#page-42-2) . . . . . . . . . . . . . . . . . . . 43 [8.2.2.6 SetUserData](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . 44 [8.2.2.7 GetUserData](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . 44 [8.2.2.8 RegisterTimeValidationNotification](#page-44-0) . . . . . . . . . . 45 [8.2.2.9 UnregisterTimeValidationNotification](#page-44-1) . . . . . . . . . 45

[8.3 Common Function Definition of Time Bases Consumer](#page-44-2) . . . . . . . . . 45

5 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

[8.3.1 SynchronizedTimeBaseConsumer](#page-44-3) . . . . . . . . . . . . . . . 45 [8.3.1.1 Special member functions](#page-45-0) . . . . . . . . . . . . . . . 46 [8.3.1.2 GetCurrentTime](#page-47-0) . . . . . . . . . . . . . . . . . . . . 48 [8.3.1.3 GetRateDeviation](#page-47-1) . . . . . . . . . . . . . . . . . . . . 48 [8.3.1.4 GetTimeWithStatus](#page-48-0) . . . . . . . . . . . . . . . . . . . 49 [8.3.1.5 RegisterStatusChangeNotifier](#page-48-1) . . . . . . . . . . . . . 49 [8.3.1.6 UnregisterStatusChangeNotifier](#page-48-2) . . . . . . . . . . . . 49 [8.3.1.7 RegisterSynchronizationStateChangeNotifier](#page-49-0) . . . . 50 [8.3.1.8 UnregisterSynchronizationStateChangeNotifier](#page-49-1) . . . 50 [8.3.1.9 RegisterTimeLeapNotifier](#page-50-0) . . . . . . . . . . . . . . . 51 [8.3.1.10 UnregisterTimeLeapNotifier](#page-50-1) . . . . . . . . . . . . . . 51 [8.3.1.11 RegisterTimeValidationNotification](#page-50-2) . . . . . . . . . . 51 [8.3.1.12 UnregisterTimeValidationNotification](#page-51-0) . . . . . . . . . 52 [8.3.1.13 RegisterTimePrecisionMeasurementNotifier](#page-51-1) . . . . . 52 [8.3.1.14 UnregisterTimePrecisionMeasurementNotifier](#page-52-0) . . . . 53 [8.3.2 SynchronizedTimeBaseStatus](#page-52-1) . . . . . . . . . . . . . . . . . 53 [8.3.2.1 Special member functions](#page-52-2) . . . . . . . . . . . . . . . 53 [8.3.2.2 GetCreationTime](#page-54-0) . . . . . . . . . . . . . . . . . . . . 55 [8.3.2.3 GetSynchronizationStatus](#page-54-1) . . . . . . . . . . . . . . . 55 [8.3.2.4 GetLeapJump](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . 56 [8.3.2.5 GetUserData](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . 56

[8.4 C++ Time Validation Interface](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . 57 [8.4.1 Type definitions](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.4.1.1 TimeMasterMeasurementType](#page-56-2) . . . . . . . . . . . . 57 [8.4.1.2 TimeSlaveMeasurementType](#page-57-0) . . . . . . . . . . . . . 58 [8.4.1.3 PdelayInitiatorMeasurementType](#page-59-0) . . . . . . . . . . . 60 [8.4.1.4 PdelayResponderMeasurementType](#page-61-0) . . . . . . . . . 62 [8.4.2 Provider TimeBase Validation Notification](#page-63-0) . . . . . . . . . . . 64 [8.4.2.1 SetPdelayResponderData](#page-63-1) . . . . . . . . . . . . . . . 64 [8.4.2.2 SetMasterTimingData](#page-64-0) . . . . . . . . . . . . . . . . . 65 [8.4.3 Consumer TimeBase Provider Notification](#page-64-1) . . . . . . . . . . 65 [8.4.3.1 SetPdelayInitiatorData](#page-65-0) . . . . . . . . . . . . . . . . . 66 [8.4.3.2 SetSlaveTimingData](#page-65-1) . . . . . . . . . . . . . . . . . . 66

[8.5 C++ Time Precision Interface](#page-65-2) . . . . . . . . . . . . . . . . . . . . . . . 66 [8.5.1 Type definitions](#page-65-3) . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.5.1.1 TimePrecisionMeasurement type](#page-65-4) . . . . . . . . . . . 66

[A Mentioned Class Tables](#page-69-0) 70

[B Interfaces to other Functional Clusters \(informative\)](#page-72-0) 73

6 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

[B.1 Overview](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [B.2 Interface Tables](#page-72-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73

<span id="page-6-0"></span>**1 Introduction and functional overview**

retrieve the time information synchronized with other entities / ECUs.

AUTOSAR Time synchronization Protocol (see [\[1\]](#page-9-3)).

Base Resources" (from now on referred to as TBR).

• Synchronized Master Time Base

• Synchronized Slave Time Base

• Offset Master Time Base

• Offset Slave Time Base

time.

Time Synchronization between different applications and/or ECUs is of paramount importance when correlation of different events across a distributed system is needed, either to be able to track such events in time or to trigger them at an accurate point in

For this reason, a Time Synchronization API is offered to the Application, so it can

For the format, message sequences and semantics of the time synchronization protocols to use, please refer to the Protocol Requirements Specicification (PRS) of the

The Time Synchronization functionality is then offered by means of different "Time

These TBRs are classified in different types. These types have an equivalent design to the types of the time bases offered in the Synchronized Time Base Manager speci-

As in StbM, the TBRs offered by the Time Synchronization module (TS from now on), are also synchronized with other Time Bases on other nodes of a distributed system.

The Application consumes the time information provided and managed by the TBRs. Therefore, the TBRs serve as Time Base brokers, offering access to Synchronized Time Bases. By doing so, the TS module abstracts from the "real" Time Base provider.

7 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

fication [\[2\]](#page-9-4) (from now on referred to as StbM). The classification is the following:

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

<span id="page-7-1"></span>**2.1 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

gPTP Generalized Precision Time Protocol

Pdelay Propagation/path delay as given in IEEE 802.1AS

roc Rate for time offset elimination via Rate Adaption.

TGStart Current time of the global Time Base Time Master. TGStop Current time of the Global Time Base Time Master.

sages).

eter.

<span id="page-7-5"></span>TV Current value of the Virtual Local Time.

Base.

TSP A bus specific Time Synchronization Provider.

rrc Current rate for correcting the local instance of the Time Base.

Timesync Time Synchronization (Refers to the action of Synchronizing

<span id="page-7-3"></span>TLSync Value of the local instance of the Time Base before the new value of the Global Time is applied. TOStart Current corrected time provided by the local instance of the as-

<span id="page-7-2"></span>TSStart Current corrected time provided by the local instance of the as-

TSStop Current corrected time provided by the local instance of the as-

TVStart Current time of the Virtual Local Time of the associated Time

8 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

sociated Time Base.

sociated Time Base.

sociated Time Base.

PdelayReq Propagation / path delay request message PdelayResp Propagation / path delay response message PdelayRespF ollowUp Propagation / path delay Follow-Up message Sync Time synchronization message (Sync)

NTP Network Time Protocol OS Operating System

PTP Precision Time Protocol

TBR Time Base Resource

TS Time Synchronization

Current Offset of the Offset Time Base given as function parame-

ter TOStop

StbM Synchronized Time Base Manager

<span id="page-7-4"></span>TCorrInt OffsetCorrectionAdaptionInterval TG Received value of the Global Time.

[\[4\]](#page-9-6).

The glossary below includes acronyms, abbreviations and definitions relevant to the Time Synchronization module that are not included in the [\[3,](#page-9-5) AUTOSAR glossary] or in

DST Daylight Saving Time, also know as Day Light Saving (abbre-

viated DLS), is the practice of advancing clocks during summer months so that evening daylight lasts longer, while sacrificing normal sunrise times. Typically, regions that use daylight saving time adjust clocks forward one hour close to the start of spring and ad-

the Time by means of a time synchronization protocol/bus/mes-

Current Offset of the Offset Time Base given as function param-

just them backward in the autumn to standard time.

**Abbreviation / Acronym: Description:**

<span id="page-8-0"></span>**2.2 Definitions**

<span id="page-8-1"></span>**2.2.1 ara::core::SteadyClock**

<span id="page-8-2"></span>**2.2.2 Time Base Application**

information.

2. **Notification Application**

1. **Active Application**

TVStop Current time of the Virtual Local Time of the associated Time

**Definition:** TS is using ara::core::SteadyClock as the basis for its interfaces and for synchronization with the daemon process realizing the time-sync protocol.

• To update the Time Base maintained by a TBR, according to application

Base.

This kind of Application autonomously calls the TS either:

This feature will be provided at a later release/version of the TS.

9 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

• To read time information from the TBRs

TVSync Value of the Virtual Local Time UTC Coordinated Universal Time

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_TimeSync

AUTOSAR\_RS\_General

<span id="page-9-9"></span>[7] Functional Cluster Shortnames

<http://www.iso.org>

<span id="page-9-13"></span>[11] Specification of Manifest

<span id="page-9-6"></span>[4] Requirements on Time Synchronization

<span id="page-9-8"></span>[6] Specification of Adaptive Platform Core AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-9-5"></span>[3] Glossary

<span id="page-9-3"></span>[1] Time Synchronization Protocol Specification AUTOSAR\_PRS\_TimeSyncProtocol

<span id="page-9-4"></span>[2] Specification of Synchronized Time-Base Manager AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-9-7"></span>[5] General Requirements specific to Adaptive Platform

AUTOSAR\_TR\_FunctionalClusterShortnames

<http://pubs.opengroup.org/onlinepubs/9699919799/>

<span id="page-9-12"></span>[10] Specification of Time Synchronization over Ethernet AUTOSAR\_SWS\_TimeSyncOverEthernet

(POSIX(R)) Base Specifications, Issue 7

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-9-2"></span>**3.2 Further applicable specification**

<span id="page-9-10"></span>[8] ISO/IEC 14882:2011, Information technology – Programming languages – C++

<span id="page-9-11"></span>[9] Standard for Information Technology–Portable Operating System Interface

NOTE: [\[5,](#page-9-7) RS-RSGeneral] is listed here as an input document because it applies to SWS TimeSync as well as to all SWS documents of the Adaptive Platform. Since it

AUTOSAR provides a core specification [\[6,](#page-9-8) SWS AdaptiveCore] which is also applicable for Time Synchronization. The chapter "General requirements for all Functional Clusters" of this specification shall be considered as an additional and required

10 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

includes only non-functional requirements the tracing is not necessary.

specification for implementation of Time Synchronization.

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-10-0"></span>**4 Constraints and assumptions**

Please refer to the corresponding model elements.

modules) are out of the scope of this module.

<span id="page-10-5"></span>**4.2 Applicability to car domains**

The Time Synchronization module is bound to Adaptive Platform Systems.

Time Gateway functionality is currently not in scope of the Time Synchronization mod-

Errors, which occurred during Global Time establishment and which are not caused by the module itself (i.e. loss of PTP global time is not an issue of the TS but of the TSP

The concept is targeted at supporting time-critical automotive applications. This does not mean that the concept has all that is required by such systems though, but crucial timing-related features which cannot be deferred to implementation are considered.

In the case where the TSP is based on Ethernet, the protocol to be used is defined in

11 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-10-1"></span>**4.1 Known limitations**

<span id="page-10-2"></span>**4.1.1 Configuration**

<span id="page-10-3"></span>**4.1.2 Time Gateway**

<span id="page-10-4"></span>**4.1.3 Out of Scope**

ule for the Adaptive Platform.

<span id="page-10-6"></span>**4.3 Recommendation**

the PRS (see [\[1\]](#page-9-3)).

...

<span id="page-11-0"></span>**5 Dependencies to other Functional Clusters**

12 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

TS is part of the ara::tsync [\[7\]](#page-9-9) namespace.

[\[SWS\\_TS\\_01251\]](#page-30-5) [\[SWS\\_TS\\_01260\]](#page-30-6) [\[SWS\\_TS\\_01261\]](#page-30-7) [\[SWS\\_TS\\_01262\]](#page-31-3) [\[SWS\\_TS\\_01263\]](#page-31-4) [\[SWS\\_TS\\_01264\]](#page-31-5)

[\[SWS\\_TS\\_00041\]](#page-22-0) [\[SWS\\_TS\\_00042\]](#page-22-1)

[\[SWS\\_TS\\_01007\]](#page-47-2) [\[SWS\\_TS\\_01109\]](#page-36-2) [\[SWS\\_TS\\_01208\]](#page-42-3) [\[SWS\\_TS\\_01251\]](#page-30-5) [\[SWS\\_TS\\_01260\]](#page-30-6) [\[SWS\\_TS\\_01261\]](#page-30-7) [\[SWS\\_TS\\_01262\]](#page-31-3) [\[SWS\\_TS\\_01263\]](#page-31-4) [\[SWS\\_TS\\_01264\]](#page-31-5) [\[SWS\\_TS\\_01265\]](#page-32-2)

[\[SWS\\_TS\\_00007\]](#page-18-4) [\[SWS\\_TS\\_00011\]](#page-20-3) [\[SWS\\_TS\\_00027\]](#page-20-4) [\[SWS\\_TS\\_00028\]](#page-20-5) [\[SWS\\_TS\\_00030\]](#page-20-6) [\[SWS\\_TS\\_00032\]](#page-20-7) [\[SWS\\_TS\\_00033\]](#page-21-4) [\[SWS\\_TS\\_00064\]](#page-20-8) [\[SWS\\_TS\\_00139\]](#page-20-9) [\[SWS\\_TS\\_00140\]](#page-20-10) [\[SWS\\_TS\\_00141\]](#page-20-11) [\[SWS\\_TS\\_00702\]](#page-26-3) [\[SWS\\_TS\\_01050\]](#page-33-4) [\[SWS\\_TS\\_01051\]](#page-32-3)

[\[SWS\\_TS\\_01107\]](#page-35-1) [\[SWS\\_TS\\_01108\]](#page-36-3)

[\[SWS\\_TS\\_00055\]](#page-23-1) [\[SWS\\_TS\\_00056\]](#page-24-0) [\[SWS\\_TS\\_00057\]](#page-24-1) [\[SWS\\_TS\\_00058\]](#page-24-2) [\[SWS\\_TS\\_00059\]](#page-24-3) [\[SWS\\_TS\\_00060\]](#page-25-3)

[\[SWS\\_TS\\_00120\]](#page-56-3) [\[SWS\\_TS\\_01056\]](#page-55-2) [\[SWS\\_TS\\_01113\]](#page-38-3) [\[SWS\\_TS\\_01212\]](#page-43-2)

[\[SWS\\_TS\\_01265\]](#page-32-2)

[\[SWS\\_TS\\_00042\]](#page-22-1)

[\[SWS\\_TS\\_01108\]](#page-36-3)

[\[SWS\\_TS\\_01207\]](#page-41-1)

[\[SWS\\_TS\\_01108\]](#page-36-3)

<span id="page-12-0"></span>**6 Requirements Tracing**

that this requirement is not fulfilled by this document.

environment.

its own Time Base

<span id="page-12-5"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform

<span id="page-12-2"></span>**[RS\_TS\_00002]** The Implementation of Time

<span id="page-12-6"></span>**[RS\_TS\_00005]** The Implementation of Time

<span id="page-12-3"></span>**[RS\_TS\_00007]** The Implementation of Time

<span id="page-12-1"></span>**[RS\_TS\_00009]** The Implementation of Time

<span id="page-12-7"></span>**[RS\_TS\_00010]** The Implementation of Time

<span id="page-12-8"></span>**[RS\_TS\_00011]** The Implementation of Time

<span id="page-12-4"></span>**[RS\_TS\_00013]** The Implementation of Time

<span id="page-12-9"></span>**[RS\_TS\_00014]** The Implementation of Time

modules.

Time Base

**Requirement Description Satisfied by**

shall represent a rich and modern programming

Synchronization shall maintain

independently of the acting role.

synchronize the Time Base of a Time Slave, on reception of a

Synchronization shall maintain the synchronization status of a

Synchronization shall allow customer on master side to set

Synchronization shall allow customers on master side to trigger time transmission by the

Synchronization shall allow the customers and TSP modules to set the offset value of an Offset

Synchronization shall allow customers to read User Data propagated via the TSP

13 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

the Global Time

TSP module

Master Time Base

Synchronization shall allow customers to have access to the Synchronized Time Base

Synchronization shall

Time Master value

The following tables reference the requirements specified in the Requirements on Time

Please note that if column "Satisfied by" is empty for a specific requirement this means

Synchronization for Adaptive Platform [\[4\]](#page-9-6) and links to the fulfillment of these.

[\[SWS\\_TS\\_01112\]](#page-38-4) [\[SWS\\_TS\\_01211\]](#page-43-3)

[\[SWS\\_TS\\_00041\]](#page-22-0) [\[SWS\\_TS\\_00042\]](#page-22-1) [\[SWS\\_TS\\_00043\]](#page-22-2) [\[SWS\\_TS\\_00044\]](#page-22-3) [\[SWS\\_TS\\_00045\]](#page-22-4) [\[SWS\\_TS\\_00046\]](#page-22-5) [\[SWS\\_TS\\_00047\]](#page-22-6) [\[SWS\\_TS\\_00048\]](#page-23-2) [\[SWS\\_TS\\_00049\]](#page-23-3) [\[SWS\\_TS\\_00050\]](#page-23-4) [\[SWS\\_TS\\_00051\]](#page-23-5) [\[SWS\\_TS\\_00052\]](#page-23-6) [\[SWS\\_TS\\_00053\]](#page-23-7) [\[SWS\\_TS\\_00054\]](#page-23-8) [\[SWS\\_TS\\_00061\]](#page-25-4) [\[SWS\\_TS\\_00062\]](#page-25-5) [\[SWS\\_TS\\_00063\]](#page-25-6) [\[SWS\\_TS\\_00070\]](#page-23-9) [\[SWS\\_TS\\_00071\]](#page-23-10) [\[SWS\\_TS\\_00202\]](#page-16-4) [\[SWS\\_TS\\_01008\]](#page-47-3) [\[SWS\\_TS\\_01110\]](#page-37-2) [\[SWS\\_TS\\_01111\]](#page-37-3) [\[SWS\\_TS\\_01209\]](#page-42-4)

[\[SWS\\_TS\\_00042\]](#page-22-1) [\[SWS\\_TS\\_00045\]](#page-22-4) [\[SWS\\_TS\\_00050\]](#page-23-4) [\[SWS\\_TS\\_00051\]](#page-23-5) [\[SWS\\_TS\\_00052\]](#page-23-6) [\[SWS\\_TS\\_00054\]](#page-23-8) [\[SWS\\_TS\\_00056\]](#page-24-0) [\[SWS\\_TS\\_00057\]](#page-24-1) [\[SWS\\_TS\\_00058\]](#page-24-2) [\[SWS\\_TS\\_00071\]](#page-23-10)

[\[SWS\\_TS\\_00120\]](#page-56-3) [\[SWS\\_TS\\_00127\]](#page-54-2) [\[SWS\\_TS\\_00129\]](#page-54-3) [\[SWS\\_TS\\_00131\]](#page-54-4) [\[SWS\\_TS\\_00701\]](#page-26-4) [\[SWS\\_TS\\_01009\]](#page-48-3) [\[SWS\\_TS\\_01052\]](#page-52-3) [\[SWS\\_TS\\_01053\]](#page-54-5) [\[SWS\\_TS\\_01054\]](#page-55-3) [\[SWS\\_TS\\_01055\]](#page-54-6) [\[SWS\\_TS\\_01056\]](#page-55-2) [\[SWS\\_TS\\_01057\]](#page-52-4) [\[SWS\\_TS\\_01058\]](#page-53-0) [\[SWS\\_TS\\_01059\]](#page-53-1) [\[SWS\\_TS\\_01060\]](#page-53-2) [\[SWS\\_TS\\_01113\]](#page-38-3) [\[SWS\\_TS\\_01212\]](#page-43-2) [\[SWS\\_TS\\_01403\]](#page-66-0)

[\[SWS\\_TS\\_01001\]](#page-45-1) [\[SWS\\_TS\\_01002\]](#page-45-2) [\[SWS\\_TS\\_01003\]](#page-45-3) [\[SWS\\_TS\\_01004\]](#page-46-0) [\[SWS\\_TS\\_01005\]](#page-46-1) [\[SWS\\_TS\\_01006\]](#page-46-2) [\[SWS\\_TS\\_01101\]](#page-33-5) [\[SWS\\_TS\\_01102\]](#page-34-0) [\[SWS\\_TS\\_01103\]](#page-34-1) [\[SWS\\_TS\\_01104\]](#page-34-2) [\[SWS\\_TS\\_01105\]](#page-35-2) [\[SWS\\_TS\\_01106\]](#page-35-3) [\[SWS\\_TS\\_01201\]](#page-40-1) [\[SWS\\_TS\\_01202\]](#page-40-2) [\[SWS\\_TS\\_01203\]](#page-40-3) [\[SWS\\_TS\\_01205\]](#page-40-4)

[\[SWS\\_TS\\_01007\]](#page-47-2) [\[SWS\\_TS\\_01107\]](#page-35-1) [\[SWS\\_TS\\_01108\]](#page-36-3) [\[SWS\\_TS\\_01109\]](#page-36-2) [\[SWS\\_TS\\_01110\]](#page-37-2) [\[SWS\\_TS\\_01112\]](#page-38-4) [\[SWS\\_TS\\_01207\]](#page-41-1) [\[SWS\\_TS\\_01208\]](#page-42-3) [\[SWS\\_TS\\_01209\]](#page-42-4) [\[SWS\\_TS\\_01211\]](#page-43-3)

[\[SWS\\_TS\\_01210\]](#page-42-5)

[\[SWS\\_TS\\_01206\]](#page-41-2)

[\[SWS\\_TS\\_00212\]](#page-18-5)

**Requirement Description Satisfied by**

Synchronization shall allow customers to set User Data propagated via the TSP

Synchronization shall support

Synchronization shall support damping offset correction

Synchronization shall provide interfaces to query the synchronization status

Synchronization shall offer interfaces able to handle std::chrono data types.

Synchronization shall support storage of the Time Base value at shutdown if configured as

Synchronization shall provide to the customers a specific API per type of Time Base Resource

14 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-13-6"></span>**[RS\_TS\_00015]** The Implementation of Time

<span id="page-13-0"></span>**[RS\_TS\_00018]** The Implementation of Time

<span id="page-13-2"></span>**[RS\_TS\_00019]** The Implementation of Time

<span id="page-13-3"></span>**[RS\_TS\_00021]** The Implementation of Time

<span id="page-13-4"></span>**[RS\_TS\_00023]** The Implementation of Time

<span id="page-13-1"></span>**[RS\_TS\_00024]** The Implementation of Time

<span id="page-13-5"></span>**[RS\_TS\_00026]** The Implementation of Time

Time Master

modules.

rate correction

[\[SWS\\_TS\\_00419\]](#page-63-2) [\[SWS\\_TS\\_00421\]](#page-64-2) [\[SWS\\_TS\\_00423\]](#page-63-3) [\[SWS\\_TS\\_01108\]](#page-36-3) [\[SWS\\_TS\\_01110\]](#page-37-2) [\[SWS\\_TS\\_01112\]](#page-38-4) [\[SWS\\_TS\\_01209\]](#page-42-4) [\[SWS\\_TS\\_01211\]](#page-43-3)

[\[SWS\\_TS\\_00420\]](#page-65-5) [\[SWS\\_TS\\_00422\]](#page-65-6) [\[SWS\\_TS\\_00428\]](#page-64-3) [\[SWS\\_TS\\_01000\]](#page-44-4) [\[SWS\\_TS\\_01016\]](#page-50-3) [\[SWS\\_TS\\_01017\]](#page-51-2) [\[SWS\\_TS\\_01100\]](#page-33-6) [\[SWS\\_TS\\_01114\]](#page-38-5) [\[SWS\\_TS\\_01115\]](#page-39-2) [\[SWS\\_TS\\_01200\]](#page-39-3) [\[SWS\\_TS\\_01213\]](#page-44-5) [\[SWS\\_TS\\_01214\]](#page-44-6)

[\[SWS\\_TS\\_01251\]](#page-30-5) [\[SWS\\_TS\\_01260\]](#page-30-6) [\[SWS\\_TS\\_01261\]](#page-30-7) [\[SWS\\_TS\\_01262\]](#page-31-3) [\[SWS\\_TS\\_01263\]](#page-31-4) [\[SWS\\_TS\\_01264\]](#page-31-5)

[\[SWS\\_TS\\_00414\]](#page-56-4) [\[SWS\\_TS\\_00415\]](#page-57-1) [\[SWS\\_TS\\_00416\]](#page-59-1) [\[SWS\\_TS\\_00417\]](#page-61-1) [\[SWS\\_TS\\_00419\]](#page-63-2) [\[SWS\\_TS\\_00420\]](#page-65-5) [\[SWS\\_TS\\_00421\]](#page-64-2) [\[SWS\\_TS\\_00422\]](#page-65-6) [\[SWS\\_TS\\_00423\]](#page-63-3) [\[SWS\\_TS\\_00424\]](#page-28-0) [\[SWS\\_TS\\_00425\]](#page-28-1) [\[SWS\\_TS\\_00426\]](#page-28-2) [\[SWS\\_TS\\_00427\]](#page-28-3) [\[SWS\\_TS\\_00428\]](#page-64-3) [\[SWS\\_TS\\_00703\]](#page-26-5) [\[SWS\\_TS\\_00800\]](#page-26-6) [\[SWS\\_TS\\_00801\]](#page-27-1) [\[SWS\\_TS\\_00803\]](#page-26-7) [\[SWS\\_TS\\_01010\]](#page-48-4) [\[SWS\\_TS\\_01011\]](#page-48-5) [\[SWS\\_TS\\_01012\]](#page-49-2) [\[SWS\\_TS\\_01013\]](#page-49-3) [\[SWS\\_TS\\_01014\]](#page-50-4) [\[SWS\\_TS\\_01015\]](#page-50-5) [\[SWS\\_TS\\_01016\]](#page-50-3) [\[SWS\\_TS\\_01017\]](#page-51-2) [\[SWS\\_TS\\_01018\]](#page-51-3) [\[SWS\\_TS\\_01019\]](#page-52-5) [\[SWS\\_TS\\_01114\]](#page-38-5) [\[SWS\\_TS\\_01115\]](#page-39-2) [\[SWS\\_TS\\_01213\]](#page-44-5) [\[SWS\\_TS\\_01214\]](#page-44-6) [\[SWS\\_TS\\_01400\]](#page-65-7) [\[SWS\\_TS\\_01401\]](#page-66-1) [\[SWS\\_TS\\_01402\]](#page-66-2) [\[SWS\\_TS\\_01403\]](#page-66-0) [\[SWS\\_TS\\_01404\]](#page-67-0) [\[SWS\\_TS\\_01405\]](#page-67-1) [\[SWS\\_TS\\_01406\]](#page-67-2) [\[SWS\\_TS\\_01407\]](#page-68-0) [\[SWS\\_TS\\_01408\]](#page-68-1) [\[SWS\\_TS\\_14140\]](#page-56-5) [\[SWS\\_TS\\_14141\]](#page-56-6) [\[SWS\\_TS\\_14142\]](#page-56-7) [\[SWS\\_TS\\_14150\]](#page-57-2) [\[SWS\\_TS\\_14151\]](#page-57-3) [\[SWS\\_TS\\_14152\]](#page-58-0) [\[SWS\\_TS\\_14153\]](#page-58-1) [\[SWS\\_TS\\_14154\]](#page-58-2) [\[SWS\\_TS\\_14155\]](#page-58-3) [\[SWS\\_TS\\_14156\]](#page-59-2) [\[SWS\\_TS\\_14160\]](#page-59-3) [\[SWS\\_TS\\_14161\]](#page-60-0) [\[SWS\\_TS\\_14162\]](#page-60-1) [\[SWS\\_TS\\_14163\]](#page-60-2) [\[SWS\\_TS\\_14164\]](#page-60-3) [\[SWS\\_TS\\_14165\]](#page-61-2) [\[SWS\\_TS\\_14166\]](#page-61-3) [\[SWS\\_TS\\_14167\]](#page-61-4) [\[SWS\\_TS\\_14170\]](#page-62-0) [\[SWS\\_TS\\_14171\]](#page-62-1) [\[SWS\\_TS\\_14172\]](#page-62-2) [\[SWS\\_TS\\_14173\]](#page-62-3) [\[SWS\\_TS\\_14174\]](#page-63-4)

[\[SWS\\_TS\\_01265\]](#page-32-2)

**Requirement Description Satisfied by**

Synchronization implementation shall allow the implementation to behave as a (vehicle wide) Time

Synchronization implementation shall allow the implementation to

Synchronization shall use a time format with a resolution of 1 ns

Synchronization shall provide measurement data to the

15 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

behave as a Time Slave

<span id="page-14-3"></span>**[RS\_TS\_00029]** The configuration of the Time

Master

<span id="page-14-2"></span>**[RS\_TS\_00030]** The configuration of the Time

<span id="page-14-1"></span>**[RS\_TS\_00033]** The Implementation of Time

<span id="page-14-0"></span>**[RS\_TS\_00034]** The Implementation of Time

application

<span id="page-15-0"></span>**7 Functional specification**

• Construction Behavior (Initialization)

• Startup Behavior

• Shutdown Behavior

• Normal Operation

• Error Classification

<span id="page-15-1"></span>**7.1 General Overview of TS**

• StbM of the Classic Platform

• The Time posix interface [\[9\]](#page-9-11)

API and their equivalent interface in StbM.

timeLeap (attribute of the TimeBase Status

class)

*Time Synchronization API - AP StbM - CP*

[GetCurrentTime](#page-47-4) StbM\_GetCurrentTime [SetTime](#page-35-4) StbM\_SetGlobalTime updateTime StbM\_UpdateGlobalTime

setUserData StbM\_SetUserData setOffset StbM\_SetOffset getOffset StbM\_GetOffset

getRateDeviation StbM\_GetRateDeviation setRateCorrection StbM\_SetRateCorrection

getTimeBaseStatus StbM\_GetTimeBaseStatus

5

16 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

n/a StbM\_StartTimer

• Error Handling

• Version Check

The functional behavior is described under the following specific contexts:

For the Adaptive Platform, three different technologies were considered to fulfill such

The following table shows the interfaces provided to the Application by means of this

StbM\_GetTimeLeap

Time Synchronization requirements. These technologies were:

• Library chrono - either std::chrono (C++11) or boost::chrono [\[8\]](#page-9-10)

StbM\_GetTimeBaseUpdateCounter

StbM\_GetMasterConfig

4

**Table 7.1: Interface comparison between TS and STBM**

This chapter briefly describes these functionalities. Details on how to use and the exact

This TimeBaseStatus is a snapshot of all the information of a Time Base Resource it is related to, like status flags, amount of times the TBR has been updated, time leap information (possibly generated during the last synchronization of the Time Base

Applications will have different thresholds for acceptable time drift values. Hence there

<span id="page-16-4"></span>**[SWS\_TS\_00202]** d[ara::tsync::SynchronizedTimeBaseConsumer::Ge](#page-47-5)[tRateDeviation](#page-47-5) shall return the calculated rate deviation of its TBR against the time source it is synchronized to. In case there is no rate deviation calculated yet, the

**Note:** For more information of how rate deviation is calculated see: [7.3.6](#page-21-2) Time Correc-

Reading the clock's time value is very likely the most commonly performed operation

17 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

needs to be a way, how applications can access this information.

initial rate deviation of 1 shall be returned.c*[\(RS\\_TS\\_00018\)](#page-13-0)*

Every Time Base has to provide a minimum set of functionality, as listed below:

updateCounter (attribute of the TimeBase

This information is accessible via the Status

<span id="page-16-0"></span>**7.1.1 Base functionality of every Time Base**

• creating a snapshot of its parameters

<span id="page-16-1"></span>**7.1.1.1 Time Base Status**

<span id="page-16-2"></span>**7.1.1.2 Rate Deviation**

<span id="page-16-3"></span>**7.1.1.3 Clock Time Value**

by the applications interacting with TS.

Resource), etc.

tion.

• offer possibility to obtain the current timestamp

behavior of these core methods are given in chapter [8.](#page-30-0)

Status class)

flags

To ensure type safe handling of time values, the timepoint is provided as std::chrono

More detailed information on how this is implemented is given in the further chapters

Time Synchronization defines a set of status flags that are used to express specific status conditions of a TBR. Status flags can be queried by an application through a [ara::tsync::SynchronizedTimeBaseConsumer::GetTimeWithStatus](#page-48-6).

• [kNotSynchronizedUntilStartup](#page-33-7): Indicates whether a synchronization of a

• [kTimeOut](#page-33-8): Indicates whether a synchronization of a time base to its correspond-

• [kSynchronized](#page-33-9): Indicates if the time base of the corresponding TBR has been

• [kSynchToGateway](#page-33-10): Indicates if the corresponding TBR updates are based on

The status if a leap jump happend since the last status request through a [GetTime-](#page-48-6)

• [kTimeLeapFuture](#page-32-5): Indicates if there has been a jump in time to the future.

Time Synchronization mechanisms and protocols (i.e. [\[10\]](#page-9-12) are out of the Scope of this

This chapter describes the necessary initializations, which are performed by the entity that has control over the Time Base Resources, in order to prepare the TS module for

18 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

• [kTimeLeapPast](#page-32-6): Indicates if there has been a jump in time to the past.

time base to its corresponding TBR happend until start-up (initial state)

successfully synchronized at least once against its time source.

Synchronization status [GetSynchronizationStatus](#page-55-4) includes:

a Time Gateway below the Global Time Master.

• [kTimeLeapNone](#page-32-4): Indicates that no leap jump happend

document, for protocol specification please refer to the PRS (see [\[1\]](#page-9-3)).

[WithStatus](#page-48-6) could be retrieved via [GetLeapJump:](#page-55-5)

<span id="page-17-1"></span>**7.1.3 Time Synchronization and Protocols**

<span id="page-17-2"></span>**7.2 Functional cluster life cycle**

<span id="page-17-3"></span>**7.2.1 Startup**

structure.

and in chapter [8.](#page-30-0)

<span id="page-17-0"></span>**7.1.2 Status Flags of TBRs**

ing TBR is lost or delayed.

normal operation. After its initialization, the module is expected to provide all synchro-

When the system starts up, the TBRs have to be set to known default values so that

<span id="page-18-4"></span>**[SWS\_TS\_00007]**{DRAFT} dCharacteristics of Time Base Resources shall be initial-

<span id="page-18-5"></span>**[SWS\_TS\_00212]**{DRAFT} dFor each Time Base configured as Time Master the value of Global Time shall be stored into persistent memory ('[TimeBaseProviderToPer](#page-69-1)[sistencyMapping](#page-69-1).[timeBaseProvider](#page-70-0)') (see [\[11\]](#page-9-13)) if persistent storage is required

A Global Time network consists of a Time Master and at least one Time Slave. For each Time Domain, the Time Master is distributing the Global Time Base to the connected Time Slaves via Time Synchronization messages. The Time Slave corrects the received Global Time Base taking into account the Time Stamp at the transmitter side

The local time of a Slave Time Base will be maintained autonomously and updated

19 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

whenever a new time value is received from its associated Master Time Base.

nized time services to the applications.

• Active Status Flags shall be invalidated.

• Time Leap information shall be reset.

by configuration parameter.c*[\(RS\\_TS\\_00024\)](#page-13-1)*

and the own generated receiver Time Stamp.

<span id="page-18-2"></span>**7.3 Normal Operation**

<span id="page-18-3"></span>**7.3.1 Introduction**

• The User Data is to be deleted.

• Clock Update Counter shall be set to zero.

<span id="page-18-0"></span>**7.2.1.1 Default values**

ized as follows:

c*[\(RS\\_TS\\_00009\)](#page-12-1)*

<span id="page-18-1"></span>**7.2.2 Shutdown**

their behavior is well defined.

**Figure 7.1: Global Time Base Distribution.**

From the Time Domain point of view, Time Bases are classified in Synchronized and

The number of Synchronized Time Bases and Offset Time Bases is not limited by the TS functionality, but by the functional needs of the system to be fulfilled (i.e. the TS does not define a limit of Offset/Synchronized Time Bases identifiers in the system).

A TBR can act as a Global Time Master, in which case it is the system wide origin for

20 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

a given time value that is then distributed via the network to the Time Slaves.

<span id="page-19-0"></span>**7.3.1.1 Time Base Manifestations**

<span id="page-19-1"></span>**7.3.2 Roles of the Time Base Resources**

<span id="page-19-2"></span>**7.3.2.1 Global Time Master**

Offset Time Bases.

In the role of a Time Slave, the TBR updates its internally-maintained local time to a value of a Global Time Base, which is provided by the corresponding TSP module.

<span id="page-20-9"></span>**[SWS\_TS\_00139]** dMonitoring of time leaps to the future shall only be enabled, if a [timeLeapFutureThreshold](#page-71-0) is other than zero and [ara::tsync::Syn](#page-33-11)[chronizationStatus](#page-33-11) unequal to [kNotSynchronizedUntilStartup](#page-33-7).c*[\(RS\\_TS\\_-](#page-12-1)*

<span id="page-20-10"></span>**[SWS\_TS\_00140]** dMonitoring of time leaps to the past shall only be enabled, if a [timeLeapPastThreshold](#page-71-1) is other than zero and [ara::tsync::Synchroniza](#page-33-11)[tionStatus](#page-33-11) unequal to [kNotSynchronizedUntilStartup](#page-33-7).c*[\(RS\\_TS\\_00009\)](#page-12-1)*

<span id="page-20-11"></span>**[SWS\_TS\_00141]** dA check for time leaps shall be performed on every successful synchronization with the master clock, but only after the clock has been synchronized once ([ara::tsync::SynchronizationStatus](#page-33-11) unequal to [kNotSynchronize-](#page-33-7)

<span id="page-20-4"></span>**[SWS\_TS\_00027]** dIf the adjustment made by the resynchronization exceeded the specified threshold values, the corresponding [ara::tsync::LeapJump](#page-32-7) status shall be set to [kTimeLeapNone](#page-32-4) if no leap jump occurred. [kTimeLeapFuture](#page-32-5): if jump occured in time to the future greater than [timeLeapFutureThreshold](#page-71-0). [kTimeLeap-](#page-32-6)[Past](#page-32-6): if jump occured in time to the past greater than [timeLeapPastThreshold](#page-71-1).c

<span id="page-20-8"></span>**[SWS\_TS\_00064]**{DRAFT} dThe initial value of [ara::tsync::LeapJump](#page-32-7) shall be

<span id="page-20-5"></span>**[SWS\_TS\_00028]** dActive Time Leap Status [ara::tsync::LeapJump](#page-32-7) shall be set to [kTimeLeapNone](#page-32-4), if a consecutive number [timeLeapHealingCounter](#page-71-2) of synchronizations were all below the Time Leap Future and Past Thresholds.c*[\(RS\\_TS\\_00009\)](#page-12-1)*

<span id="page-20-6"></span>**[SWS\_TS\_00030]** dEach instance of [ara::tsync::SynchronizedTimeBaseCon](#page-45-4)[sumer](#page-45-4) shall independently monitor for a synchronization timeout by measuring the time since that last update and a specified timeout duration in [syncLossTimeout](#page-71-3).c*[\(RS\\_-](#page-12-1)*

<span id="page-20-7"></span>**[SWS\_TS\_00032]** dIn case of a monitored timeout (refer [\[SWS\\_TS\\_00030\]](#page-20-6)) the [ara:-](#page-33-11) [:tsync::SynchronizationStatus](#page-33-11) shall be set to [kTimeOut](#page-33-8).c*[\(RS\\_TS\\_00009\)](#page-12-1)*

<span id="page-20-3"></span>**[SWS\_TS\_00011]** dIf the update of the Time Base is successful and SYNC\_TO\_GATEWAY bit is set, the [ara::tsync::SynchronizationStatus](#page-33-11)

21 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-20-0"></span>**7.3.2.2 Time Slave**

<span id="page-20-1"></span>**7.3.3 Time Base Resources**

[dUntilStartup](#page-33-7)).c*[\(RS\\_TS\\_00009\)](#page-12-1)*

[kTimeLeapNone](#page-32-4).c*[\(RS\\_TS\\_00009\)](#page-12-1)*

shall be set to [kSynchToGateway](#page-33-10).c*[\(RS\\_TS\\_00009\)](#page-12-1)*

<span id="page-20-2"></span>**7.3.3.1 Slave Time Bases**

*[00009\)](#page-12-1)*

*[\(RS\\_TS\\_00009\)](#page-12-1)*

*[TS\\_00009\)](#page-12-1)*

<span id="page-21-4"></span>**[SWS\_TS\_00033]** dIf the update of the Time Base is successful and the SYNC\_TO\_GATEWAY bit is NOT set, the [ara::tsync::SynchronizationSta-](#page-33-11)

All TSP Modules are working independently of the TS regarding the handling of the bus-specific Time Synchronization protocol (i.e. autonomous transmission of Timesync

Time information is passed from a TSP to the TBR. Implementation details as well as the interaction of such a TSP with the TBR are outside of the scope of this specifica-

User Data is part of each Time Base. User Data is set by the Global Time Master of

User Data can be used to characterize the Time Base, e.g., regarding the quality of the

User Data consists of a vector of bytes. Due to the frame format of various Timesync messages it might not be possible to transmit the complete vector on every bus system. It is the responsibility of the system designer to use only those User Data bytes in the

TS provides the ability for Time Slaves to perform Rate and Offset Correction of the

For Global Time Masters, the TS provides the ability to perform Rate Correction of their

Rate Correction detects and eliminates rate deviations of local instances of Time Bases and of Offset Time Bases. Rate Correction determines the rate deviation in the scope of a measurement. This rate deviation is used as correction factor which the TBR uses to correct the Time Base's time whenever it is read (e.g. in the scope of [ara::-](#page-47-4)

22 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

each Time Base and distributed as part of the Timesync messages.

underlying clock source or regarding the progress of time.

vector that can be distributed inside the vehicle network.

Synchronized TBR and Rate Correction of an Offset Time Base.

Time correction can be configured individually for each Time Base.

[tsync::SynchronizedTimeBaseConsumer::GetCurrentTime](#page-47-4)).

<span id="page-21-3"></span>**7.3.6.1 Rate Correction for Time Slaves**

[tus](#page-33-11) shall be set to [kSynchronized](#page-33-9).c*[\(RS\\_TS\\_00009\)](#page-12-1)*

<span id="page-21-0"></span>**7.3.4 Immediate Time Synchronization**

tion(for protocol specification please refer to [\[1\]](#page-9-3)).

messages on the bus).

<span id="page-21-1"></span>**7.3.5 User Data**

<span id="page-21-2"></span>**7.3.6 Time Correction**

Time Base(s).

<span id="page-22-0"></span>**[SWS\_TS\_00041]**{DRAFT} dThe TBR shall perform Rate Correction measurements to determine its rate deviation if [ara::tsync::SynchronizationStatus](#page-33-11) is set to

<span id="page-22-1"></span>**[SWS\_TS\_00042]**{DRAFT} dThe TBR shall perform Rate Correction measurements continuously. The end of a measurement marks the start of the next measurement.

The start and end of measurements is always triggered by (and aligned to) the reception of time values for Synchronized or Offset Time Bases.c*[\(RS\\_TS\\_00002,](#page-12-2) [RS\\_TS\\_-](#page-12-3)*

**Figure 7.2: Visualization of two parallel measurements.**

<span id="page-22-2"></span>**[SWS\_TS\_00043]**{DRAFT} dDuring runtime, the Synchronized TBR shall determine the timespan of a Rate Correction measurement on the basis of clock ara::core:-

<span id="page-22-3"></span>**[SWS\_TS\_00044]**{DRAFT} dThe TBR shall perform as many simultaneous Rate Correction measurements as configured by the parameter '[TimeSyncCorrection](#page-69-2)[.](#page-69-3)

<span id="page-22-4"></span>**[SWS\_TS\_00045]**{DRAFT} dSimultaneous Rate Correction measurements shall be started with a defined offset (ton) to yield Rate Corrections evenly distributed over the measurement duration. The value will be calculated according to the following formula: to<sup>n</sup> = n \* (rateDeviationMeasurementDuration / rateCorrection-PerMeasurementDuration) (where 'n' is the zero-based index of the current

<span id="page-22-5"></span>**[SWS\_TS\_00046]**{DRAFT} dAt the start of a Rate Correction measurement, the Synchronized TBR shall take the time-snapshots TGStart and TOStart in the scope of

<span id="page-22-6"></span>**[SWS\_TS\_00047]**{DRAFT} dAt the start of a Rate correction measurement, the Offset TBR, shall take the following time-snapshots in the scope of TSP:c*[\(RS\\_TS\\_00018\)](#page-13-0)*

23 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

[rateCorrectionsPerMeasurementDuration](#page-69-3)'.c*[\(RS\\_TS\\_00018\)](#page-13-0)*

[kSynchronized](#page-33-9).c*[\(RS\\_TS\\_00002,](#page-12-2) [RS\\_TS\\_00018\)](#page-13-0)*

*[00007,](#page-12-3) [RS\\_TS\\_00018,](#page-13-0) [RS\\_TS\\_00019\)](#page-13-2)*

:SteadyClock.c*[\(RS\\_TS\\_00018\)](#page-13-0)*

TSP.c*[\(RS\\_TS\\_00018\)](#page-13-0)*

• [TSStart](#page-7-2)

• [TOStart](#page-7-3)

measurement)c*[\(RS\\_TS\\_00018,](#page-13-0) [RS\\_TS\\_00019\)](#page-13-2)*

<span id="page-23-2"></span>**[SWS\_TS\_00048]**{DRAFT} dAt the end of the Rate Correction measurement, the Synchronized TBR shall take the time-snapshots TGStop and TVStop in the scope TSP.c

<span id="page-23-3"></span>**[SWS\_TS\_00049]**{DRAFT} dAt the end of the Rate Correction measurement, the Offset TBR shall take the following time-snapshots in the scope TSP:c*[\(RS\\_TS\\_00018\)](#page-13-0)*

<span id="page-23-4"></span>**[SWS\_TS\_00050]**{DRAFT} dAt the end of a Rate Correction measurement, the Synchronized TBR shall calculate the resulting correction rate (rrc) according to the follow-

**Note:** To determine the resulting rate deviation the value 1 has to be subtracted from

<span id="page-23-5"></span>**[SWS\_TS\_00051]**{DRAFT} dThe last rrc value has to be used until a new value is

<span id="page-23-6"></span>**[SWS\_TS\_00052]**{DRAFT} dOffset TBRs shall not perform yet another rate correction, because this is done by the underlying TBR already.c*[\(RS\\_TS\\_00018,](#page-13-0) [RS\\_TS\\_-](#page-13-2)*

<span id="page-23-7"></span>**[SWS\_TS\_00053]**{DRAFT} dOn invocation of [ara::tsync::SynchronizedTime-](#page-47-5)[BaseConsumer::GetRateDeviation](#page-47-5) the TBR shall return the calculated rate devi-

<span id="page-23-9"></span>**[SWS\_TS\_00070]**{DRAFT} dIf no rate deviation rrc has yet been calculated, [ara:-](#page-47-5) [:tsync::SynchronizedTimeBaseConsumer::GetRateDeviation](#page-47-5) shall return

<span id="page-23-8"></span>**[SWS\_TS\_00054]**{DRAFT} dIf a valid correction rate (rrc) has been calculated, the Synchronized TBR shall apply a Rate Correction.c*[\(RS\\_TS\\_00018,](#page-13-0) [RS\\_TS\\_00019\)](#page-13-2)*

<span id="page-23-10"></span>**[SWS\_TS\_00071]**{DRAFT} dIf a valid correction rate (roc) has been calculated, the

Offset Correction eliminates time offsets of local instances of Synchronized Time Bases. This correction takes place whenever the current time is read (e.g. in the scope of [ara::tsync::SynchronizedTimeBaseConsumer::GetCurrentTime](#page-47-4)). The offset is measured when the local instance of the Time Base is synchronized in the

<span id="page-23-1"></span>**[SWS\_TS\_00055]**{DRAFT} dFor Synchronized TBRs, it shall be measured the offset between its local instance of the Time Base and the Global Time Base whenever the Time Base is synchronized in the scope of the function TSP by taking a snapshot of

24 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Offset TBR shall apply a Rate Correction.c*[\(RS\\_TS\\_00018,](#page-13-0) [RS\\_TS\\_00019\)](#page-13-2)*

rrc = (TGStop - TGStart) / (TVStop- TVStart)c*[\(RS\\_TS\\_00018,](#page-13-0) [RS\\_TS\\_00019\)](#page-13-2)*

*[\(RS\\_TS\\_00018\)](#page-13-0)*

ing formula:

calculated.c*[\(RS\\_TS\\_00018,](#page-13-0) [RS\\_TS\\_00019\)](#page-13-2)*

<span id="page-23-0"></span>**7.3.6.2 Offset Correction for Time Consumer**

the TLSync and TVSync.c*[\(RS\\_TS\\_00013\)](#page-12-4)*

ation (i.e. rrc-1).c*[\(RS\\_TS\\_00018\)](#page-13-0)*

0.0.c*[\(RS\\_TS\\_00018\)](#page-13-0)*

scope of TSP.

rrc.

*[00019\)](#page-13-2)*

<span id="page-24-0"></span>**[SWS\_TS\_00056]**{DRAFT} dIf the absolute value of the time offset between Global Time Base and local instance of the Time Base (abs(TG - TLSync)) is equal or greater than '[TimeSyncCorrection](#page-69-2).[offsetCorrectionJumpThreshold](#page-69-4)', the TBR shall calculate the corrected time (TL) of its local instance of the Time Base according to the

This correction will be done whenever the time is read in the scope of e.g. the function

This correction will be done when the TBR needs to determine the time of the local

<span id="page-24-1"></span>**[SWS\_TS\_00057]**{DRAFT} dThe TBR shall correct absolute time offsets between the Global Time Base and the local instance of the Time Base (abs(TG - TLSync)), which are smaller than the value given by '[TimeSyncCorrection](#page-69-2).[offsetCorrection-](#page-69-4)[JumpThreshold](#page-69-4)' by temporarily applying an additional rate (roc) to rrc. This rate shall be used for the duration defined by parameter '[TimeSyncCorrection](#page-69-2).[offsetCor](#page-69-5)[rectionAdaptionInterval](#page-69-5)'. roc is calculated according to the following formula:

<span id="page-24-2"></span>**[SWS\_TS\_00058]**{DRAFT} dIf the absolute time offset between Global Time Base and local instance of the Time Base (abs([TG](#page-7-4) - TLSync)) is smaller than '[TimeSync-](#page-69-2)[Correction](#page-69-2).[offsetCorrectionJumpThreshold](#page-69-4)', the TBR shall calculate the corrected time (TL) of its local instance of the Time Base **within** the period of ['](#page-69-2) [TimeSyncCorrection](#page-69-2).[offsetCorrectionAdaptionInterval](#page-69-5)' according to the

This correction will be done whenever the time is read in the scope of e.g. the function

This correction will be done when the TBR needs to determine the time of the local

<span id="page-24-3"></span>**[SWS\_TS\_00059]**{DRAFT} dIf the absolute time offset between the Global Time Base and the local instance of the Time Base (abs(TG - TL)) is smaller than [TimeSyncCorrection](#page-69-2).[offsetCorrectionJumpThreshold](#page-69-4), the TBR shall calculate the corrected time (TL) of its local instance of the Time Base **after** the period of [TimeSyncCorrection](#page-69-2).[offsetCorrectionAdaptionInterval](#page-69-5) as specified in

25 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

[ara::tsync::SynchronizedTimeBaseConsumer::GetCurrentTime](#page-47-4).

[ara::tsync::SynchronizedTimeBaseConsumer::GetCurrentTime](#page-47-4).

TL = [TG](#page-7-4) + [\(TV](#page-7-5) - TVSync) \* rrcc*[\(RS\\_TS\\_00013,](#page-12-4) [RS\\_TS\\_00019\)](#page-13-2)*

following formula:

instance of the Time Base.

roc = (TG - TLSync) / (TCorrInt) + 1

TL = TLSync + (rrc \* [\(TV](#page-7-5) - TVSync) \* roc )

c*[\(RS\\_TS\\_00013,](#page-12-4) [RS\\_TS\\_00019\)](#page-13-2)*

c*[\(RS\\_TS\\_00013,](#page-12-4) [RS\\_TS\\_00019\)](#page-13-2)*

instance of the Time Base.

[\[SWS\\_TS\\_00056\]](#page-24-0)c*[\(RS\\_TS\\_00013\)](#page-12-4)*

following formula:

**Note:**

**Note:**

**Note:**

**Note:**

<span id="page-25-3"></span>**[SWS\_TS\_00060]**{DRAFT} dIf [TimeSyncCorrection](#page-69-2).[offsetCorrection-](#page-69-4)[JumpThreshold](#page-69-4) is set to 0, Offset Correction shall be performed by Jump Correction

Rate correction in Global Time Masters can be applied to Synchronized and Offset

Rate correction is applied by setting a correction factor which the TBR uses to correct the Time Base's time whenever it is transmitted over the network. This happens

<span id="page-25-4"></span>**[SWS\_TS\_00061]**{DRAFT} dIf '[TimeSyncCorrection](#page-69-2).[allowProviderRateCor](#page-69-6)[rection](#page-69-6)' equals *true*, an invocation of [ara::tsync::SynchronizedTimeBase-](#page-37-4)[Provider::SetRateCorrection](#page-37-4) shall set the rate correction value. Otherwise [ara::tsync::SynchronizedTimeBaseProvider::SetRateCorrection](#page-37-4) shall

<span id="page-25-5"></span>**[SWS\_TS\_00062]**{DRAFT} dThe TBR shall apply rate correction, if [allow-](#page-69-6)[ProviderRateCorrection](#page-69-6) equals TRUE and a valid rate correction value has been set by [ara::tsync::SynchronizedTimeBaseProvider::SetRateCor-](#page-37-4)

<span id="page-25-6"></span>**[SWS\_TS\_00063]**{DRAFT} dIf the absolute value of the rate correction parameter rateCorrection, which is passed to SetRateCorrection(), is greater than MasterRateDeviationMax, SetRateCorrection() shall set the actually applied rate correction value to either (MasterRateDeviationMax) or (- MasterRateDeviationMax)(depending on sign of rateCorrection).c*[\(RS\\_TS\\_-](#page-13-0)*

**Note:** The actual applied resulting rate will be the passed deviation value + 1. If aligning the rate of one Time Base to the rate of another one, it is possible to use [ara::](#page-37-5) [tsync::SynchronizedTimeBaseProvider::GetRateDeviation](#page-37-5) and pass the value as argument to [ara::tsync::SynchronizedTimeBaseProvider::Se-](#page-37-4)

The Application might request to be notified of dedicated events for a specific TBR.

A change in the StatusFlags of the [ara::tsync::SynchronizedTimeBaseStatus](#page-52-6)

26 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

only.c*[\(RS\\_TS\\_00013\)](#page-12-4)*

Time Bases Resources.

[rection](#page-37-4).c*[\(RS\\_TS\\_00018\)](#page-13-0)*

[tRateCorrection](#page-37-4).

can be notified.

<span id="page-25-1"></span>**7.3.7 Notifications of Time Base Consumer**

<span id="page-25-2"></span>**7.3.7.1 Status flags notification**

*[00018\)](#page-13-0)*

<span id="page-25-0"></span>**7.3.6.3 Rate Correction for Global Time Masters**

independent of the rate correction done by the slave.

do nothing and return the error kLimitsExceededc*[\(RS\\_TS\\_00018\)](#page-13-0)*

<span id="page-26-4"></span>**[SWS\_TS\_00701]** dA registered notifier via [ara::tsync::SynchronizedTime-](#page-48-7)[BaseConsumer::RegisterStatusChangeNotifier](#page-48-7) shall be invoked, if one of the following content is changed: [ara::tsync::SynchronizationStatus](#page-33-11), [ara::-](#page-32-7)

A change in the StatusFlags of the [ara::tsync::SynchronizationStatus](#page-33-11) (e.g.

<span id="page-26-3"></span>**[SWS\_TS\_00702]** dA registered notifier via [ara::tsync::SynchronizedTime-](#page-49-4)[BaseConsumer::RegisterSynchronizationStateChangeNotifier](#page-49-4) shall be invoked, if [ara::tsync::SynchronizationStatus](#page-33-11) is changed.c*[\(RS\\_TS\\_00009\)](#page-12-1)*

<span id="page-26-5"></span>**[SWS\_TS\_00703]** dA registered notifier via [ara::tsync::SynchronizedTime-](#page-50-6)[BaseConsumer::RegisterTimeLeapNotifier](#page-50-6) shall be invoked, if [ara::-](#page-32-7)

To verify the precision of each Local Time Base compared to the Global Time Base a recording mechanism shall be optionally supported for Time Slaves and Time Gateways. In principle, a snapshot is taken of all required data at the point in time, where a synchronization event takes place. Access is provided to those values by an actively pushed API function on each successful assembled data block. An Off-Board Tester collects each block and calculates the precision afterwards and maintains a history of recorded blocks and their elements accordingly. How and by which protocol the data

<span id="page-26-8"></span><span id="page-26-7"></span>**[SWS\_TS\_00803]**{DRAFT} dA registration via shall only be possible for Synchronized Time Bases and Offset Time Bases, for which [isSystemWideGlobalTimeMaster](#page-71-4)

<span id="page-26-6"></span>**[SWS\_TS\_00800]** dFor Synchronized Time Bases, a registered TimePrecisionMeasurement notifier (via [ara::tsync::SynchronizedTimeBaseConsumer::Reg](#page-26-8)[isterTimePrecisionMeasurementNotifier](#page-26-8)) shall write the block elements

27 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

will be transferred to the Off-Board Tester will be specified by the Application.

[tsync::LeapJump](#page-32-7) or the user data.c*[\(RS\\_TS\\_00021\)](#page-13-3)*

<span id="page-26-0"></span>**7.3.7.2 Synchronization status notification**

if the timebase is in Timeout) can be notified.

[tsync::LeapJump](#page-32-7) is changed.c*[\(RS\\_TS\\_00034\)](#page-14-0)*

<span id="page-26-2"></span>**7.3.8 Global Time Precision Measurement Support**

<span id="page-26-1"></span>**7.3.7.3 LeapJump notification**

is set to FALSE.c*[\(RS\\_TS\\_00034\)](#page-14-0)*

• [glbSeconds](#page-66-3)

• [glbNanoSeconds](#page-66-4)

• [timeBaseStatus](#page-66-5)

A leap jump can be notified.

• [virtualLocalTimeLow](#page-67-3)

to the related measurement recording table after updating the Main Time Tuple (i.e., after updating the Local Time Base by the Global Time Base). GlbSeconds, Glb-NanoSeconds are the elements of the Global Time part of the Received Time Tuple (i.e., TGRx); VirtualLocalTimeLow is the nanosecondsLo element of the Virtual Local

<span id="page-27-1"></span>**[SWS\_TS\_00801]** dFor Offset Time Bases, a registered TimePrecisionMeasurement notifier (via [ara::tsync::SynchronizedTimeBaseConsumer::Regis](#page-26-8)[terTimePrecisionMeasurementNotifier](#page-26-8)) shall only write the block elements GlbSeconds, GlbNanoSeconds and TimeBaseStatus to the related measurement

A Time Slave collects information on the time synchronization process, to predict e.g. the Sync Ingress based on its local instance of Global Time and check whether Master and Slave agree upon the current time. The prediction itself will be locally analyzed by a separate Adaptive Application to detect any existing impairments. Furthermore, information on the time synchronization process from Time Masters and Slaves is also shared with a Validator Adaptive Application which may run anywhere in the network,

The Validator uses the information on the time synchronization process received from the Time Master and Time Slave Entities via a user defined feedback channel to reconstruct the whole synchronization process and check that a coherent time base is

The Time Validation feature only provides API to the Adaptive Application. The feedback channel and the actual validation performed by the respective Adaptive Application is not standardized in AUTOSAR. It is done in a user defined way on application

28 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Time part of the Received Time Tuple (i.e., TVRx).c*[\(RS\\_TS\\_00034\)](#page-14-0)*

Figure [7.3](#page-28-4) outlines the basic concept of the Time Validation feature.

<span id="page-27-0"></span>**7.3.9 Global Time Validation Measurement Support**

• [rateDeviation](#page-67-4)

• [locNanoSeconds](#page-68-2)

recording table.c*[\(RS\\_TS\\_00034\)](#page-14-0)*

e.g. on the owner of Global Time.

established among all peers.

level.

• [locSeconds](#page-67-5)

• [pathDelay](#page-68-3)

Responder/Master Initiator/Slave Slave Application

Follow\_Up message

Pdelay\_Resp\_Follow\_Up SetPdelayInitiatorData SetPdelayResponderData

pDelayRequest pDelayResponse User defined Feedback Message

Sync message

Master Application

SetMasterTimingData

<span id="page-28-4"></span>**Figure 7.3: Time Validation mechanism**

For an optional validation of the Timesync and Pdelay mechanisms, the Time Synchro-

<span id="page-28-0"></span>**[SWS\_TS\_00424]**{DRAFT} dEverytime a Follow\_Up message is received, all parameters defined by [ara::tsync::TimeSlaveMeasurementType](#page-57-4) shall be updated and the function [ara::tsync::ConsumerTimeBaseValidationNotifi-](#page-65-8)

<span id="page-28-1"></span>**[SWS\_TS\_00425]**{DRAFT} dEverytime a Sync message is transmitted, all parameters defined by [ara::tsync::TimeMasterMeasurementType](#page-56-8) shall be updated and the function [ara::tsync::ProviderTimeBaseValidationNotification::-](#page-64-4)

<span id="page-28-2"></span>**[SWS\_TS\_00426]**{DRAFT} dAfter the current Pdelay measurement is finished, i.e., upon reception of the Pdelay\_Resp\_Follow\_Up message, all parameters defined by [ara::tsync::PdelayInitiatorMeasurementType](#page-59-4) shall be updated and the function [ara::tsync::ConsumerTimeBaseValidationNotification::-](#page-65-9)

<span id="page-28-3"></span>**[SWS\_TS\_00427]**{DRAFT} dAfter the current Pdelay measurement is finished, i.e., upon transmission of the Pdelay\_Resp\_Follow\_Up, all parameters defined by [ara::tsync::PdelayResponderMeasurementType](#page-61-5) shall be updated and the function [ara::tsync::ProviderTimeBaseValidationNotification::-](#page-64-5)

29 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

nization functional cluster provides the following functionality.

[SetMasterTimingData](#page-64-4) shall be invoked.c*[\(RS\\_TS\\_00034\)](#page-14-0)*

[SetPdelayInitiatorData](#page-65-9) shall be invoked.c*[\(RS\\_TS\\_00034\)](#page-14-0)*

[SetPdelayResponderData](#page-64-5) shall be invoked.c*[\(RS\\_TS\\_00034\)](#page-14-0)*

[cation::SetSlaveTimingData](#page-65-8) shall be invoked.c*[\(RS\\_TS\\_00034\)](#page-14-0)*

/ Valdiator

AUTOSAR AP R21-11

SetSlaveTimingData

**Note:** Please note that there is a decoupling between reception and transmission of

30 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

the respective PTP event messages and the forwarding of measurement data.

<span id="page-30-0"></span>**8 API specification**

<span id="page-30-5"></span>**[SWS\_TS\_01251]**{DRAFT} d

<span id="page-30-8"></span>*Kind:* type alias *Symbol:* Timestamp

<span id="page-30-3"></span>**8.1.2 TimeBase struct**

*Kind:* struct *Symbol:* TimeBase

<span id="page-30-4"></span>**8.1.2.1 rep**

<span id="page-30-6"></span>**[SWS\_TS\_01260]**{DRAFT} d

<span id="page-30-7"></span>**[SWS\_TS\_01261]**{DRAFT} d

*Kind:* type alias *Symbol:* rep

*Scope:* struct ara::tsync::TimeBase

*Scope:* namespace ara::tsync *Syntax:* struct TimeBase {...}; *Header file:* #include "ara/tsync/timestamp.h" *Description:* The class TimeBase is a pseudo-clock.

<span id="page-30-2"></span>**8.1.1 Timestamp**

<span id="page-30-1"></span>**8.1 API Common Data Types**

*Scope:* namespace ara::tsync

*Header file:* #include "ara/tsync/timestamp.h"

c*[\(RS\\_AP\\_00130,](#page-12-5) [RS\\_TS\\_00033,](#page-14-1) [RS\\_TS\\_00005\)](#page-12-6)*

c*[\(RS\\_AP\\_00130,](#page-12-5) [RS\\_TS\\_00033,](#page-14-1) [RS\\_TS\\_00005\)](#page-12-6)*

*Derived from:* std::chrono::time\_point<TimeBase, std::chrono::nanoseconds> *Syntax:* using Timestamp = std::chrono::time\_point<TimeBase, std::chrono::nanoseconds>;

*Description:* Standard timestamp type as alias of a generic time\_point .

not-yet-specified timeBaseResource.

The class TimeBase is a pseudo-clock that is used as the first template argument to std::chrono::time\_point to indicate that the time point represents local time with respect of a

5

31 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

4

*Description:* required type declaration to fullfill the C++ Clock requirements representing the number of ticks

*Description:* required type declaration to fullfill the C++ Clock requirements representing the tick period of

*Syntax:* using duration = std::chrono::duration<rep, period>;

*Description:* required type declaration to fullfill the C++ Clock requirements used to measure the time since

32 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Derived from:* std::int64\_t

<span id="page-31-3"></span>**[SWS\_TS\_01262]**{DRAFT} d

*Kind:* type alias *Symbol:* period

*Derived from:* std::nano

<span id="page-31-4"></span>**[SWS\_TS\_01263]**{DRAFT} d

*Kind:* type alias *Symbol:* duration

*Scope:* struct ara::tsync::TimeBase *Derived from:* std::chrono::duration<rep, period>

*Header file:* #include "ara/tsync/timestamp.h"

epoch

c*[\(RS\\_AP\\_00130,](#page-12-5) [RS\\_TS\\_00033,](#page-14-1) [RS\\_TS\\_00005\)](#page-12-6)*

*Scope:* struct ara::tsync::TimeBase

*Syntax:* using period = std::nano; *Header file:* #include "ara/tsync/timestamp.h"

the duration

c*[\(RS\\_AP\\_00130,](#page-12-5) [RS\\_TS\\_00033,](#page-14-1) [RS\\_TS\\_00005\)](#page-12-6)*

<span id="page-31-0"></span>**8.1.2.2 period**

<span id="page-31-1"></span>**8.1.2.3 duration**

<span id="page-31-2"></span>**8.1.2.4 time\_point**

<span id="page-31-5"></span>**[SWS\_TS\_01264]**{DRAFT} d

*Syntax:* using rep = std::int64\_t; *Header file:* #include "ara/tsync/timestamp.h"

c*[\(RS\\_AP\\_00130,](#page-12-5) [RS\\_TS\\_00033,](#page-14-1) [RS\\_TS\\_00005\)](#page-12-6)*

*Kind:* type alias *Symbol:* time\_point

<span id="page-32-0"></span>**8.1.2.5 is\_steady**

<span id="page-32-1"></span>**8.1.3 LeapJump**

<span id="page-32-3"></span>**[SWS\_TS\_01051]** d

*Values:*

c*[\(RS\\_TS\\_00009\)](#page-12-1)*

*Kind:* enumeration *Symbol:* LeapJump

*Underlying type:* std::uint32\_t

*Scope:* namespace ara::tsync

<span id="page-32-2"></span>**[SWS\_TS\_01265]**{DRAFT} d

*Scope:* struct ara::tsync::TimeBase

*Header file:* #include "ara/tsync/timestamp.h"

c*[\(RS\\_AP\\_00130,](#page-12-5) [RS\\_TS\\_00033,](#page-14-1) [RS\\_TS\\_00005\)](#page-12-6)*

*Syntax:* constexpr static bool is\_steady = false;

*Syntax:* enum class LeapJump : std::uint32\_t {...};

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h"

*Description:* Enumeration that is used to express the leap jump of a time base. .

33 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-32-7"></span><span id="page-32-4"></span>kTimeLeapNone= 0 No adjustment back or greater than a certain

<span id="page-32-5"></span>kTimeLeapFuture= 1 An adjustment greater than a certain threshold has been made.

<span id="page-32-6"></span>kTimeLeapPast= 2 An adjustment back in time greater than a certain

threshold has been made.

threshold has been made.

*Description:* required constant to fullfill the C++ Clock requirements as steady clock

*Kind:* variable *Symbol:* is\_steady

*Type:* static bool

*Scope:* struct ara::tsync::TimeBase

*Derived from:* std::chrono::time\_point<TimeBase>

*Header file:* #include "ara/tsync/timestamp.h" *Description:* represents a point in time

c*[\(RS\\_AP\\_00130,](#page-12-5) [RS\\_TS\\_00033,](#page-14-1) [RS\\_TS\\_00005\)](#page-12-6)*

*Syntax:* using time\_point = std::chrono::time\_point<TimeBase>;

<span id="page-33-0"></span>**8.1.4 SynchronizationStatus**

*Kind:* enumeration

*Underlying type:* std::uint32\_t

*Symbol:* SynchronizationStatus *Scope:* namespace ara::tsync

<span id="page-33-2"></span>**8.2.1 SynchronizedTimeBaseProvider**

*Symbol:* SynchronizedTimeBaseProvider

user data

*Scope:* namespace ara::tsync

<span id="page-33-3"></span>**8.2.1.1 Special member functions**

<span id="page-33-5"></span>**[SWS\_TS\_01101]**{DRAFT} d

*Kind:* function

<span id="page-33-6"></span>**[SWS\_TS\_01100]**{DRAFT} d

*Kind:* class

c*[\(RS\\_TS\\_00030\)](#page-14-2)*

*Syntax:* enum class SynchronizationStatus : std::uint32\_t {...};

*Description:* Enumeration that is used to express the communication state of a time base. .

<span id="page-33-1"></span>**8.2 Common Function Definition of Time Bases Provider**

*Description:* Class SynchronizedTimeBaseProvider is the access to the synchronized timebase referenced

*Symbol:* SynchronizedTimeBaseProvider(const ara::core::InstanceSpecifier &specifier)

5

34 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

It allows to get the current time\_point, the rate deviation, the current status and the received

*Syntax:* class SynchronizedTimeBaseProvider final {...}; *Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

<span id="page-33-12"></span>by the IntstanceSpecifier.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h"

<span id="page-33-11"></span><span id="page-33-8"></span><span id="page-33-7"></span>kNotSynchronizedUntilStartup= 0 The TB is not synchronized until startup (inital state) kTimeOut= 0x1 The TB was not synchronized within a certain time frame.

<span id="page-33-9"></span>kSynchronized= 0x2 The TB is in sync with the time master.

<span id="page-33-10"></span>kSynchToGateway= 0x3 The TB is in sync with the gateway.

<span id="page-33-4"></span>**[SWS\_TS\_01050]** d

*Values:*

c*[\(RS\\_TS\\_00009\)](#page-12-1)*

SynchronizationInterface

4

*Syntax:* explicit SynchronizedTimeBaseProvider (const ara::core::Instance

*Parameters (in):* specifier InstanceSpecifier to an PortPrototype of an Time

Specifier &specifier) noexcept;

*Symbol:* SynchronizedTimeBaseProvider(SynchronizedTimeBaseProvider &&stbc)

*Syntax:* [SynchronizedTimeBaseProvider](#page-33-12) [\(SynchronizedTimeBaseProvider](#page-33-12) &&stbc)

*Parameters (in):* stbc The SynchronizedTimeBaseProvider object to be

*Syntax:* [SynchronizedTimeBaseProvider&](#page-33-12) operator= [\(SynchronizedTimeBaseProvider](#page-33-12)

*Parameters (in):* stbc The SynchronizedTimeBaseProvider object to be

*Return value:* SynchronizedTimeBaseProvider & The moved SynchronizedTimeBaseProvider object.

35 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

moved.

moved.

*Scope:* class ara::tsync::SynchronizedTimeBaseProvider

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

*Description:* SynchronizedTimeBaseProvider constructor.

*Scope:* class ara::tsync::SynchronizedTimeBaseProvider

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Description:* Move constructor for SynchronizedTimeBaseProvider.

*Symbol:* operator=(SynchronizedTimeBaseProvider &&stbc) *Scope:* class ara::tsync::SynchronizedTimeBaseProvider

&&stbc) &noexcept;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Description:* Move assignment operator for SynchronizedTimeBaseProvider.

noexcept;

*Exception Safety:* noexcept

<span id="page-34-0"></span>**[SWS\_TS\_01102]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-34-1"></span>**[SWS\_TS\_01103]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-34-2"></span>**[SWS\_TS\_01104]**{DRAFT} d

c*[\(RS\\_TS\\_00023\)](#page-13-4)*

c*[\(RS\\_TS\\_00023\)](#page-13-4)*

c*[\(RS\\_TS\\_00023\)](#page-13-4)*

*Kind:* function

<span id="page-35-2"></span>**[SWS\_TS\_01105]**{DRAFT} d

<span id="page-35-3"></span>**[SWS\_TS\_01106]**{DRAFT} d

*Symbol:* ~SynchronizedTimeBaseProvider()

*Scope:* class ara::tsync::SynchronizedTimeBaseProvider *Syntax:* ~SynchronizedTimeBaseProvider () noexcept;

*Description:* Destructor for SynchronizedTimeBaseProvider.

<span id="page-35-4"></span>Data={})

*Scope:* class ara::tsync::SynchronizedTimeBaseProvider

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-35-1"></span>**[SWS\_TS\_01107]**{DRAFT} d

*Kind:* function

*Kind:* function

c*[\(RS\\_TS\\_00023\)](#page-13-4)*

c*[\(RS\\_TS\\_00023\)](#page-13-4)*

c*[\(RS\\_TS\\_00023\)](#page-13-4)*

<span id="page-35-0"></span>**8.2.1.2 SetTime**

*Symbol:* SynchronizedTimeBaseProvider(const SynchronizedTimeBaseProvider &)

*Description:* The copy constructor for SynchronizedTimeBaseProvider shall not be used.

*Syntax:* [SynchronizedTimeBaseProvider](#page-33-12) (const [SynchronizedTimeBaseProvider](#page-33-12)

*Syntax:* [SynchronizedTimeBaseProvider&](#page-33-12) operator= (const [SynchronizedTimeBase](#page-33-12)

*Description:* The copy assignment operator for SynchronizedTimeBaseProvider shall not be used.

*Symbol:* SetTime(ara::tsync::Timestamp timePoint, ara::core::Span< const ara::core::Byte > user

*Syntax:* ara::core::Result<void> SetTime [\(ara::tsync::Timestamp](#page-30-8) timePoint,

5

36 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

ara::core::Span< const ara::core::Byte > userData={}) noexcept;

*Scope:* class ara::tsync::SynchronizedTimeBaseProvider

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

*Symbol:* operator=(const SynchronizedTimeBaseProvider &) *Scope:* class ara::tsync::SynchronizedTimeBaseProvider

[Provider](#page-33-12) &)=delete; *Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

&)=delete;

connection to time sync daemon is currently lost

connection to time sync daemon is currently lost

4

userData The user data to be set.

*Errors:* TsyncErrc::kTimeCannotSet the action cannot be executed, because the

Setting a new time also triggers transmission on the bus.

*Symbol:* UpdateTime(ara::tsync::Timestamp, ara::core::Span< const ara::core::Byte > userData={})

*Template param:* Duration The duration type of the time point passed as

*Errors:* TsyncErrc::kDaemonConnectionLost the action cannot be executed, because the

c*[\(RS\\_TS\\_00010,](#page-12-7) [RS\\_TS\\_00011,](#page-12-8) [RS\\_TS\\_00029,](#page-14-3) [RS\\_TS\\_00026,](#page-13-5) [RS\\_TS\\_00009\)](#page-12-1)*

5

37 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

ara::core::Span< const ara::core::Byte > userData={}) noexcept;

parameter.

The clock value is only updated locally, transmission on the bus will happen in the next cycle.

*Syntax:* ara::core::Result<void> UpdateTime [\(ara::tsync::Timestamp,](#page-30-8)

*Parameters (in):* userData The user data to be set.

ara::tsync::Timestamp –

*Parameters (in):* timePoint The time information to be set.

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Description:* A method that can be used to set a new time value for the clock.

*Scope:* class ara::tsync::SynchronizedTimeBaseProvider

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Description:* A method that can be used to set a new time value for the clock.

*Scope:* class ara::tsync::SynchronizedTimeBaseProvider

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00010,](#page-12-7) [RS\\_TS\\_00026\)](#page-13-5)*

<span id="page-36-3"></span>**[SWS\_TS\_01108]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-36-1"></span>**8.2.1.4 GetCurrentTime**

<span id="page-36-2"></span>**[SWS\_TS\_01109]**{DRAFT} d

*Symbol:* GetCurrentTime()

*Kind:* function

<span id="page-36-0"></span>**8.2.1.3 UpdateTime**

*DIRECTION NOT DEFINED*

<span id="page-37-4"></span>slower, whilst 2.0 is 2 times faster.

4

*Return value:* ara::tsync::Timestamp The current time as clock specific time point.

*Syntax:* ara::core::Result<void> SetRateCorrection (double rateCorrection)

*Description:* This method can be used to set the rate correction that will be applied to time values.

*Parameters (in):* rateCorrection The rate correction to be applied. 0.5 is two times

–

*Syntax:* [ara::tsync::Timestamp](#page-30-8) GetCurrentTime () const noexcept;

*Description:* Method to obtain the current time (regardless of the current sync status).

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

*Symbol:* SetRateCorrection(double rateCorrection) *Scope:* class ara::tsync::SynchronizedTimeBaseProvider

noexcept;

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

*Errors:* ara::tsync::TsyncErrorDomain::Errc::k LimitsExceeded

c*[\(RS\\_TS\\_00029,](#page-14-3) [RS\\_TS\\_00026,](#page-13-5) [RS\\_TS\\_00018\)](#page-13-0)*

*Scope:* class ara::tsync::SynchronizedTimeBaseProvider *Syntax:* double GetRateDeviation () const noexcept;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Description:* Method to obtain the current rate deviation of the clock.

*Return value:* double The current rate deviation.

38 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00026,](#page-13-5) [RS\\_TS\\_00005\)](#page-12-6)*

<span id="page-37-0"></span>**8.2.1.5 SetRateCorrection**

<span id="page-37-2"></span>**[SWS\_TS\_01110]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-37-1"></span>**8.2.1.6 GetRateCorrection**

<span id="page-37-3"></span>**[SWS\_TS\_01111]**{DRAFT} d

<span id="page-37-5"></span>*Symbol:* GetRateDeviation()

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00018\)](#page-13-0)*

A vector of bytes holding the user data that was set

during the creation of the status.

<span id="page-38-0"></span>**8.2.1.7 SetUserData**

<span id="page-38-4"></span>**[SWS\_TS\_01112]**{DRAFT} d

*Symbol:* SetUserData(ara::core::Span< const ara::core::Byte > userData)

*Parameters (in):* userData The user data to be set.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

*Syntax:* ara::core::Result<void> SetUserData (ara::core::Span< const ara::core::Byte > userData) noexcept;

*Syntax:* ara::core::Span<const ara::core::Byte> GetUserData () const noexcept;

*Symbol:* RegisterTimeValidationNotification(ProviderTimeBaseValidationNotification &timeBase

*Syntax:* void RegisterTimeValidationNotification [\(ProviderTimeBaseValidation](#page-63-5)

5

39 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

[Notification](#page-63-5) &timeBaseValidationNotification) noexcept;

*Scope:* class ara::tsync::SynchronizedTimeBaseProvider

*Return value:* ara::core::Result< void > –

*Description:* Method that can be used to set user data.

c*[\(RS\\_TS\\_00029,](#page-14-3) [RS\\_TS\\_00026,](#page-13-5) [RS\\_TS\\_00015\)](#page-13-6)*

*Scope:* class ara::tsync::SynchronizedTimeBaseProvider

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Description:* A method to return the user defined data of the time base.

*Return value:* ara::core::Span< const ara::core::Byte >

<span id="page-38-2"></span>**8.2.1.9 RegisterTimeValidationNotification**

ValidationNotification) *Scope:* class ara::tsync::SynchronizedTimeBaseProvider

*Kind:* function

*Exception Safety:* noexcept

<span id="page-38-1"></span>**8.2.1.8 GetUserData**

<span id="page-38-3"></span>**[SWS\_TS\_01113]**{DRAFT} d

*Kind:* function *Symbol:* GetUserData()

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00021,](#page-13-3) [RS\\_TS\\_00014\)](#page-12-9)*

<span id="page-38-5"></span>**[SWS\_TS\_01114]**{DRAFT} d

*Kind:* function

4

*Description:* Method that can be used by time provider applications to receive time sync parameters.

A maximum of one notifier can be registered. Every further registration overwrites the current

timeBaseValidationNotification –

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

registration.

<span id="page-39-0"></span>**8.2.1.10 UnregisterTimeValidationNotification**

*Symbol:* UnregisterTimeValidationNotification()

*Scope:* class ara::tsync::SynchronizedTimeBaseProvider

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

*Syntax:* class OffsetTimeBaseProvider final {...}; *Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

<span id="page-39-4"></span>Specifier.

user data

*Syntax:* void UnregisterTimeValidationNotification () noexcept;

*Description:* Method that can be used by time provider applications to receive time sync parameters.

*Description:* Class OffsetTimeBaseProvider is the access to the offset timebase referenced by the Intstance

40 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

It allows to get the current time\_point, the rate deviation, the current status and the received

*DIRECTION NOT DEFINED*

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_TS\\_00034,](#page-14-0) [RS\\_TS\\_00030\)](#page-14-2)*

<span id="page-39-2"></span>**[SWS\_TS\_01115]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_TS\\_00034,](#page-14-0) [RS\\_TS\\_00030\)](#page-14-2)*

<span id="page-39-1"></span>**8.2.2 OffsetTimeBaseProvider**

*Symbol:* OffsetTimeBaseProvider *Scope:* namespace ara::tsync

<span id="page-39-3"></span>**[SWS\_TS\_01200]**{DRAFT} d

*Kind:* class

c*[\(RS\\_TS\\_00030\)](#page-14-2)*

SynchronizationInterface

<span id="page-40-0"></span>**8.2.2.1 Special member functions**

*Scope:* class ara::tsync::OffsetTimeBaseProvider

*Symbol:* OffsetTimeBaseProvider(const ara::core::InstanceSpecifier &specifier)

&specifier) noexcept;

*Symbol:* OffsetTimeBaseProvider(OffsetTimeBaseProvider &&stbc)

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

*Description:* OffsetTimeBaseProvider constructor.

*Scope:* class ara::tsync::OffsetTimeBaseProvider

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Description:* Move constructor for OffsetTimeBaseProvider.

*Symbol:* operator=(OffsetTimeBaseProvider &&stbc) *Scope:* class ara::tsync::OffsetTimeBaseProvider

&noexcept;

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Description:* Move assignment operator for OffsetTimeBaseProvider.

*Syntax:* explicit OffsetTimeBaseProvider (const ara::core::InstanceSpecifier

*Parameters (in):* specifier InstanceSpecifier to an PortPrototype of an Time

*Syntax:* [OffsetTimeBaseProvider](#page-39-4) [\(OffsetTimeBaseProvider](#page-39-4) &&stbc) noexcept; *Parameters (in):* stbc The OffsetTimeBaseProvider object to be moved.

*Syntax:* [OffsetTimeBaseProvider&](#page-39-4) operator= [\(OffsetTimeBaseProvider](#page-39-4) &&stbc)

*Parameters (in):* stbc The OffsetTimeBaseProvider object to be moved. *Return value:* OffsetTimeBaseProvider & The moved OffsetTimeBaseProvider object.

41 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-40-1"></span>**[SWS\_TS\_01201]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-40-2"></span>**[SWS\_TS\_01202]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-40-3"></span>**[SWS\_TS\_01203]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-40-4"></span>**[SWS\_TS\_01205]**{DRAFT} d

c*[\(RS\\_TS\\_00023\)](#page-13-4)*

c*[\(RS\\_TS\\_00023\)](#page-13-4)*

c*[\(RS\\_TS\\_00023\)](#page-13-4)*

*Kind:* function

<span id="page-41-2"></span>**[SWS\_TS\_01206]**{DRAFT} d

*Symbol:* ~OffsetTimeBaseProvider()

*Scope:* class ara::tsync::OffsetTimeBaseProvider *Syntax:* ~OffsetTimeBaseProvider () noexcept;

*Description:* Destructor for OffsetTimeBaseProvider.

Data={}) *Scope:* class ara::tsync::OffsetTimeBaseProvider

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

triggers. transmission on the bus.

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

c*[\(RS\\_TS\\_00023\)](#page-13-4)*

c*[\(RS\\_TS\\_00023\)](#page-13-4)*

<span id="page-41-0"></span>**8.2.2.2 SetOffsetTime**

<span id="page-41-1"></span>**[SWS\_TS\_01207]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00010,](#page-12-7) [RS\\_TS\\_00026\)](#page-13-5)*

*Symbol:* operator=(const OffsetTimeBaseProvider &) *Scope:* class ara::tsync::OffsetTimeBaseProvider

&)=delete; *Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

*Syntax:* [OffsetTimeBaseProvider&](#page-39-4) operator= (const [OffsetTimeBaseProvider](#page-39-4)

*Symbol:* SetOffsetTime(ara::tsync::Timestamp timePoint, ara::core::Span< const ara::core::Byte > user

userData The user data to be set.

*Description:* A method that can be used to set a new offset time value for the clock. Setting a new time also

42 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Point, ara::core::Span< const ara::core::Byte > userData={}) noexcept;

connection to time sync daemon is currently lost

*Syntax:* ara::core::Result<void> SetOffsetTime [\(ara::tsync::Timestamp](#page-30-8) time

*Errors:* TsyncErrc::kTimeCannotSet the action cannot be executed, because the

*Parameters (in):* timePoint The time information to be set.

*Description:* The copy assignment operator for OffsetTimeBaseProvider shall not be used.

<span id="page-42-0"></span>**8.2.2.3 GetCurrentTime**

<span id="page-42-3"></span>**[SWS\_TS\_01208]**{DRAFT} d

*Symbol:* GetCurrentTime()

c*[\(RS\\_TS\\_00026,](#page-13-5) [RS\\_TS\\_00005\)](#page-12-6)*

<span id="page-42-1"></span>**8.2.2.4 SetRateCorrection**

<span id="page-42-4"></span>**[SWS\_TS\_01209]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-42-2"></span>**8.2.2.5 GetRateCorrection**

<span id="page-42-5"></span>**[SWS\_TS\_01210]**{DRAFT} d

*Symbol:* GetRateDeviation()

*Kind:* function

*Scope:* class ara::tsync::OffsetTimeBaseProvider

*Symbol:* SetRateCorrection(double rateCorrection) *Scope:* class ara::tsync::OffsetTimeBaseProvider

noexcept;

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

*Errors:* ara::tsync::TsyncErrorDomain::Errc::k LimitsExceeded

c*[\(RS\\_TS\\_00029,](#page-14-3) [RS\\_TS\\_00026,](#page-13-5) [RS\\_TS\\_00018\)](#page-13-0)*

*Scope:* class ara::tsync::OffsetTimeBaseProvider

*Syntax:* double GetRateDeviation () const noexcept;

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

*Syntax:* [ara::tsync::Timestamp](#page-30-8) GetCurrentTime () const noexcept;

*Description:* Method to obtain the current time (regardless of the current sync status).

*Return value:* ara::tsync::Timestamp The current time of the synchronized clock.

*Syntax:* ara::core::Result<void> SetRateCorrection (double rateCorrection)

*Description:* This method can be used to set the rate correction that will be applied to time values.

5

43 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Parameters (in):* rateCorrection The rate correction to be applied. 0.5 is two times

–

slower, whilst 2.0 is 2 times faster.

*Kind:* function

*Exception Safety:* noexcept

User data transported with the timesync protocol.

4

*Return value:* double The current rate deviation.

*Symbol:* SetUserData(ara::core::Span< const ara::core::Byte > userData)

*Parameters (in):* userData The user data to be set.

*Syntax:* ara::core::Result<void> SetUserData (ara::core::Span< const ara::core::Byte > userData) noexcept;

*Syntax:* ara::core::Span<const ara::core::Byte> GetUserData () const noexcept;

44 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Scope:* class ara::tsync::OffsetTimeBaseProvider

*Return value:* ara::core::Result< void > –

c*[\(RS\\_TS\\_00029,](#page-14-3) [RS\\_TS\\_00026,](#page-13-5) [RS\\_TS\\_00015\)](#page-13-6)*

*Scope:* class ara::tsync::OffsetTimeBaseProvider

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

*Description:* A method to return the user defined data of the time base.

*Return value:* ara::core::Span< const ara::core::Byte >

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Description:* Method that can be used to set user data.

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Description:* Method to obtain the current rate deviation of the clock.

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00018\)](#page-13-0)*

<span id="page-43-0"></span>**8.2.2.6 SetUserData**

<span id="page-43-3"></span>**[SWS\_TS\_01211]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-43-1"></span>**8.2.2.7 GetUserData**

<span id="page-43-2"></span>**[SWS\_TS\_01212]**{DRAFT} d

*Kind:* function *Symbol:* GetUserData()

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00021,](#page-13-3) [RS\\_TS\\_00014\)](#page-12-9)*

<span id="page-44-0"></span>**8.2.2.8 RegisterTimeValidationNotification**

ValidationNotification)

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

registration.

<span id="page-44-1"></span>**8.2.2.9 UnregisterTimeValidationNotification**

*Symbol:* UnregisterTimeValidationNotification() *Scope:* class ara::tsync::OffsetTimeBaseProvider

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

*Scope:* class ara::tsync::OffsetTimeBaseProvider

*Symbol:* RegisterTimeValidationNotification(ProviderTimeBaseValidationNotification &timeBase

timeBaseValidationNotification –

*Syntax:* void UnregisterTimeValidationNotification () noexcept;

*Description:* Method that can be used by time provider applications to receive time sync parameters. .

<span id="page-44-2"></span>**8.3 Common Function Definition of Time Bases Consumer**

45 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Syntax:* void RegisterTimeValidationNotification [\(ProviderTimeBaseValidation](#page-63-5)

*Description:* Method that can be used by time provider applications to receive time sync parameters.

[Notification](#page-63-5) &timeBaseValidationNotification) noexcept;

A maximum of one notifier can be registered. Every further registration overwrites the current

<span id="page-44-5"></span>**[SWS\_TS\_01213]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_TS\\_00034,](#page-14-0) [RS\\_TS\\_00030\)](#page-14-2)*

<span id="page-44-6"></span>**[SWS\_TS\_01214]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

<span id="page-44-4"></span>**[SWS\_TS\_01000]** d

c*[\(RS\\_TS\\_00034,](#page-14-0) [RS\\_TS\\_00030\)](#page-14-2)*

<span id="page-44-3"></span>**8.3.1 SynchronizedTimeBaseConsumer**

*DIRECTION NOT DEFINED*

*Kind:* class

c*[\(RS\\_TS\\_00030\)](#page-14-2)*

*Symbol:* SynchronizedTimeBaseConsumer

user data

*Syntax:* class SynchronizedTimeBaseConsumer final {...}; *Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

<span id="page-45-4"></span>referenced by the IntstanceSpecifier.

*Description:* Class SynchronizedTimeBaseConsumer is the access to the synchronized timebase

*Symbol:* SynchronizedTimeBaseConsumer(const ara::core::InstanceSpecifier &specifier)

Specifier &specifier) noexcept;

*Syntax:* explicit SynchronizedTimeBaseConsumer (const ara::core::Instance

*Parameters (in):* specifier InstanceSpecifier to an PortPrototype of an Time

46 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Scope:* class ara::tsync::SynchronizedTimeBaseConsumer

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

*Description:* SynchronizedTimeBaseConsumer constructor.

*Symbol:* ~SynchronizedTimeBaseConsumer()

*Scope:* class ara::tsync::SynchronizedTimeBaseConsumer *Syntax:* ~SynchronizedTimeBaseConsumer () noexcept;

*Description:* SynchronizedTimeBaseConsumer destructor.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

It allows to get the current time\_point, the rate deviation, the current status and the received

SynchronizationInterface

*Scope:* namespace ara::tsync

<span id="page-45-0"></span>**8.3.1.1 Special member functions**

<span id="page-45-1"></span>**[SWS\_TS\_01001]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-45-2"></span>**[SWS\_TS\_01002]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-45-3"></span>**[SWS\_TS\_01003]**{DRAFT} d

c*[\(RS\\_TS\\_00023\)](#page-13-4)*

c*[\(RS\\_TS\\_00023\)](#page-13-4)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-46-0"></span>**[SWS\_TS\_01004]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-46-1"></span>**[SWS\_TS\_01005]**{DRAFT} d

<span id="page-46-2"></span>**[SWS\_TS\_01006]**{DRAFT} d

*Kind:* function

c*[\(RS\\_TS\\_00023\)](#page-13-4)*

c*[\(RS\\_TS\\_00023\)](#page-13-4)*

\*

c*[\(RS\\_TS\\_00023\)](#page-13-4)*

*Symbol:* SynchronizedTimeBaseConsumer(SynchronizedTimeBaseConsumer &&stbc)

*Syntax:* [SynchronizedTimeBaseConsumer](#page-45-4) [\(SynchronizedTimeBaseConsumer](#page-45-4) &&stbc)

*Parameters (in):* stbc The SynchronizedTimeBaseConsumer object to be

*Syntax:* [SynchronizedTimeBaseConsumer&](#page-45-4) operator= [\(SynchronizedTimeBaseConsumer](#page-45-4)

*Parameters (in):* stbc The SynchronizedTimeBaseConsumer object to be

*Return value:* SynchronizedTimeBaseConsumer & The moved SynchronizedTimeBaseConsumer

*Symbol:* SynchronizedTimeBaseConsumer(const SynchronizedTimeBaseConsumer &)

*Description:* The copy constructor for SynchronizedTimeBaseConsumer shall not be used.

*Syntax:* [SynchronizedTimeBaseConsumer](#page-45-4) (const [SynchronizedTimeBaseConsumer](#page-45-4)

47 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

moved.

moved.

object.

*Scope:* class ara::tsync::SynchronizedTimeBaseConsumer

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Description:* Move constructor for SynchronizedTimeBaseConsumer.

*Symbol:* operator=(SynchronizedTimeBaseConsumer &&stbc) *Scope:* class ara::tsync::SynchronizedTimeBaseConsumer

&&stbc) &noexcept;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Description:* Move assignment operator for SynchronizedTimeBaseConsumer.

*Scope:* class ara::tsync::SynchronizedTimeBaseConsumer

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

&)=delete;

noexcept;

*Kind:* function

c*[\(RS\\_TS\\_00023\)](#page-13-4)*

<span id="page-47-0"></span>**8.3.1.2 GetCurrentTime**

<span id="page-47-2"></span>**[SWS\_TS\_01007]**{DRAFT} d

<span id="page-47-4"></span>*Symbol:* GetCurrentTime()

c*[\(RS\\_TS\\_00026,](#page-13-5) [RS\\_TS\\_00005\)](#page-12-6)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-47-1"></span>**8.3.1.3 GetRateDeviation**

*Kind:* function

*Exception Safety:* noexcept

<span id="page-47-5"></span>*Symbol:* GetRateDeviation()

<span id="page-47-3"></span>**[SWS\_TS\_01008]** d

c*[\(RS\\_TS\\_00018\)](#page-13-0)*

*Symbol:* operator=(const SynchronizedTimeBaseConsumer &) *Scope:* class ara::tsync::SynchronizedTimeBaseConsumer

[Consumer](#page-45-4) &)=delete; *Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

*Scope:* class ara::tsync::SynchronizedTimeBaseConsumer *Syntax:* [Timestamp](#page-30-8) GetCurrentTime () const noexcept;

*Scope:* class ara::tsync::SynchronizedTimeBaseConsumer *Syntax:* double GetRateDeviation () const noexcept;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Description:* Method to obtain the current rate deviation of the clock.

*Return value:* double The current rate deviation.

48 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

*Description:* Method to obtain the current time (regardless of the current sync status).

*Syntax:* [SynchronizedTimeBaseConsumer&](#page-45-4) operator= (const [SynchronizedTimeBase](#page-45-4)

*Description:* The copy assignment operator for SynchronizedTimeBaseConsumer shall not be used.

*Return value:* Timestamp The current time of the synchronized clock.

<span id="page-48-6"></span>the relevant clock information.

This includes status flags, clock configuration and the actual time value of the created status

<span id="page-48-0"></span>**8.3.1.4 GetTimeWithStatus**

<span id="page-48-3"></span>**[SWS\_TS\_01009]**{DRAFT} d

*Symbol:* GetTimeWithStatus()

*Scope:* class ara::tsync::SynchronizedTimeBaseConsumer

object.

<span id="page-48-1"></span>**8.3.1.5 RegisterStatusChangeNotifier**

<span id="page-48-7"></span>notifier)

*Scope:* class ara::tsync::SynchronizedTimeBaseConsumer

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

time leap or userdata).

registration.

<span id="page-48-2"></span>**8.3.1.6 UnregisterStatusChangeNotifier**

<span id="page-48-5"></span>**[SWS\_TS\_01011]**{DRAFT} d

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Description:* Method to obtain a snapshot of the current state of the clock.

*Syntax:* [SynchronizedTimeBaseStatus](#page-52-6) GetTimeWithStatus () const noexcept; *Return value:* SynchronizedTimeBaseStatus A clock specific TimeBaseStatus that contains all

*Symbol:* RegisterStatusChangeNotifier(std::function< void(const SynchronizedTimeBaseStatus &)>

[SynchronizedTimeBaseStatus](#page-52-6) &)> notifier) noexcept;

*Description:* Register a notifier function which is called if a StatusFlag is changed (i.e. synchronization state,

49 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

A maximum of one notifier can be registered. Every further registration overwrites the current

*Syntax:* void RegisterStatusChangeNotifier (std::function< void(const

notifier –

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00021\)](#page-13-3)*

<span id="page-48-4"></span>**[SWS\_TS\_01010]** d

*DIRECTION NOT DEFINED*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

<span id="page-49-2"></span>**[SWS\_TS\_01012]** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

<span id="page-49-3"></span>**[SWS\_TS\_01013]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

*Symbol:* UnregisterStatusChangeNotifier()

*Scope:* class ara::tsync::SynchronizedTimeBaseConsumer

*Syntax:* void UnregisterStatusChangeNotifier () noexcept;

*Description:* Unregister a notifier function which is called if a StatusFlag is changed (i.e. synchronization

*Symbol:* RegisterSynchronizationStateChangeNotifier(std::function< void(const SynchronizationStatus

void(const [SynchronizationStatus](#page-33-11) &)> notifier) noexcept;

A maximum of one notifier can be registered. Every further registration overwrites the current

*Syntax:* void RegisterSynchronizationStateChangeNotifier (std::function<

*Description:* Register a notifier function which is called if a synchronization state is changed.

*Syntax:* void UnregisterSynchronizationStateChangeNotifier () noexcept;

5

50 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Parameters (in):* notifier The function to unregister.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

<span id="page-49-1"></span>**8.3.1.8 UnregisterSynchronizationStateChangeNotifier**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

*Symbol:* UnregisterSynchronizationStateChangeNotifier() *Scope:* class ara::tsync::SynchronizedTimeBaseConsumer

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

state, time leap or userdata). .

<span id="page-49-0"></span>**8.3.1.7 RegisterSynchronizationStateChangeNotifier**

<span id="page-49-4"></span>&)> notifier)

registration.

*Scope:* class ara::tsync::SynchronizedTimeBaseConsumer

4

*Symbol:* RegisterTimeLeapNotifier(std::function< void(const SynchronizedTimeBaseStatus &)> notifier)

*Syntax:* void RegisterTimeLeapNotifier (std::function< void(const [Synchronized](#page-52-6)

*Parameters (in):* notifier The function to be called if the TimeBaseStatus has

<span id="page-50-6"></span>changed.

A maximum of one notifier can be registered. Every further registration overwrites the current

[TimeBaseStatus](#page-52-6) &)> notifier) noexcept;

*Description:* Unregister a notifier function which is called if a synchronization state is changed. .

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

<span id="page-50-4"></span>**[SWS\_TS\_01014]** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

<span id="page-50-0"></span>**8.3.1.9 RegisterTimeLeapNotifier**

*Scope:* class ara::tsync::SynchronizedTimeBaseConsumer

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Description:* Register a notifier function which is called if a time leap happend.

registration.

<span id="page-50-1"></span>**8.3.1.10 UnregisterTimeLeapNotifier**

*Symbol:* UnregisterTimeLeapNotifier()

<span id="page-50-2"></span>**8.3.1.11 RegisterTimeValidationNotification**

*Scope:* class ara::tsync::SynchronizedTimeBaseConsumer

*Syntax:* void UnregisterTimeLeapNotifier () noexcept;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

*Description:* Unregister a notifier function which is called if a time leap happend. .

51 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-50-5"></span>**[SWS\_TS\_01015]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

<span id="page-50-3"></span>**[SWS\_TS\_01016]**{DRAFT} d

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_TS\\_00034,](#page-14-0) [RS\\_TS\\_00030\)](#page-14-2)*

<span id="page-51-2"></span>**[SWS\_TS\_01017]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

<span id="page-51-3"></span>**[SWS\_TS\_01018]** d

*Kind:* function

*Return value:* None

c*[\(RS\\_TS\\_00034,](#page-14-0) [RS\\_TS\\_00030\)](#page-14-2)*

*DIRECTION NOT DEFINED*

*Symbol:* RegisterTimeValidationNotification(ConsumerTimeBaseValidationNotification &timeBase

*Syntax:* void RegisterTimeValidationNotification [\(ConsumerTimeBaseValidation](#page-64-6)

*Description:* Method that can be used by time consumer applications to receive time sync parameters.

timeBaseValidationNotification –

[Notification](#page-64-6) &timeBaseValidationNotification) noexcept;

A maximum of one notifier can be registered. Every further registration overwrites the current

ValidationNotification) *Scope:* class ara::tsync::SynchronizedTimeBaseConsumer

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

registration.

<span id="page-51-0"></span>**8.3.1.12 UnregisterTimeValidationNotification**

*Symbol:* UnregisterTimeValidationNotification()

*Scope:* class ara::tsync::SynchronizedTimeBaseConsumer

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

<span id="page-51-1"></span>**8.3.1.13 RegisterTimePrecisionMeasurementNotifier**

Measurement &)> notifier) *Scope:* class ara::tsync::SynchronizedTimeBaseConsumer

*Syntax:* void UnregisterTimeValidationNotification () noexcept;

*Description:* Method that can be used by time consumer applications to receive time sync parameters. .

*Symbol:* RegisterTimePrecisionMeasurementNotifier(std::function< void(const TimePrecision

*Syntax:* void RegisterTimePrecisionMeasurementNotifier (std::function<

5

52 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Parameters (in):* notifier The function to be called.

void(const [TimePrecisionMeasurement](#page-65-10) &)> notifier) noexcept;

4

A maximum of one notifier can be registered. Every further registration overwrites the current registration. The Tsync will not do any queuing. If needed it has to be done within the notifier.

*Description:* Register a notifier function which is called if a new time precision snapshot is available.

*Syntax:* void UnregisterTimePrecisionMeasurementNotifier () noexcept;

*Description:* Unregister a notifier function which is called if a new time precision snapshot is available. .

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

<span id="page-52-0"></span>**8.3.1.14 UnregisterTimePrecisionMeasurementNotifier**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

*Syntax:* class SynchronizedTimeBaseStatus final {...}; *Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h"

*Description:* This class represents a snapshot of a time point including his states. .

53 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Symbol:* UnregisterTimePrecisionMeasurementNotifier() *Scope:* class ara::tsync::SynchronizedTimeBaseConsumer

*Exception Safety:* noexcept

<span id="page-52-5"></span>**[SWS\_TS\_01019]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

<span id="page-52-1"></span>**8.3.2 SynchronizedTimeBaseStatus**

<span id="page-52-6"></span>*Symbol:* SynchronizedTimeBaseStatus

*Scope:* namespace ara::tsync

<span id="page-52-2"></span>**8.3.2.1 Special member functions**

<span id="page-52-4"></span>**[SWS\_TS\_01057]**{DRAFT} d

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

<span id="page-52-3"></span>**[SWS\_TS\_01052]** d

c*[\(RS\\_TS\\_00021\)](#page-13-3)*

*Kind:* class

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-53-0"></span>**[SWS\_TS\_01058]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-53-1"></span>**[SWS\_TS\_01059]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-53-2"></span>**[SWS\_TS\_01060]**{DRAFT} d

*Kind:* function

*DIRECTION NOT DEFINED*

c*[\(RS\\_TS\\_00021\)](#page-13-3)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_TS\\_00021\)](#page-13-3)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_TS\\_00021\)](#page-13-3)*

*Symbol:* SynchronizedTimeBaseStatus(SynchronizedTimeBaseStatus &&)

SynchronizedTimeBaseStatus && –

*Symbol:* SynchronizedTimeBaseStatus(const SynchronizedTimeBaseStatus &)

const SynchronizedTimeBaseStatus & –

*Description:* Copy constructor of SynchronizedTimeBaseStatus (needed for return by value)

SynchronizedTimeBaseStatus && –

*Syntax:* [SynchronizedTimeBaseStatus&](#page-52-6) operator= [\(SynchronizedTimeBaseStatus](#page-52-6) &&)

5

54 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Syntax:* [SynchronizedTimeBaseStatus](#page-52-6) (const [SynchronizedTimeBaseStatus](#page-52-6) &)

*Syntax:* [SynchronizedTimeBaseStatus](#page-52-6) [\(SynchronizedTimeBaseStatus](#page-52-6) &&) noexcept;

*Scope:* class ara::tsync::SynchronizedTimeBaseStatus

*Scope:* class ara::tsync::SynchronizedTimeBaseStatus

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h"

noexcept;

*Symbol:* operator=(SynchronizedTimeBaseStatus &&) *Scope:* class ara::tsync::SynchronizedTimeBaseStatus

&noexcept;

*Return value:* SynchronizedTimeBaseStatus & –

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Description:* Move assignment operator of SynchronizedTimeBaseStatus.

*Symbol:* operator=(const SynchronizedTimeBaseStatus &)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Description:* Move constructor of SynchronizedTimeBaseStatus.

Time point is expressed in context of the clock that

created this object.

4

<span id="page-54-2"></span>**[SWS\_TS\_00127]**{DRAFT} dFor objects that correspond to a Synchronized TBR, this method shall return a copy of the same object this method belongs to.c*[\(RS\\_TS\\_00021\)](#page-13-3)*

<span id="page-54-3"></span>**[SWS\_TS\_00129]**{DRAFT} dFor objects that correspond to an Offset TBR, the object returned by this method shall contain the related information of the Synchronized TBR

<span id="page-54-4"></span>**[SWS\_TS\_00131]**{DRAFT} dThe creation time of the Offset TBR's object and the creation time of the Synchronized TBR associated to the Offset TBR this object corre-

associated to the Offset TBR this object corresponds to.c*[\(RS\\_TS\\_00021\)](#page-13-3)*

*Syntax:* [ara::tsync::Timestamp](#page-30-8) GetCreationTime () const noexcept;

*Return value:* ara::tsync::Timestamp The point in time at which this object was created.

55 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Syntax:* [SynchronizedTimeBaseStatus&](#page-52-6) operator= (const [SynchronizedTimeBase](#page-52-6)

const SynchronizedTimeBaseStatus & –

*Scope:* class ara::tsync::SynchronizedTimeBaseStatus

*Return value:* SynchronizedTimeBaseStatus & –

sponds to, shall be identical.c*[\(RS\\_TS\\_00021\)](#page-13-3)*

*Scope:* class ara::tsync::SynchronizedTimeBaseStatus

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Description:* A method to obtain the creation time of this object.

*DIRECTION NOT DEFINED*

c*[\(RS\\_TS\\_00021\)](#page-13-3)*

*Exception Safety:* noexcept

<span id="page-54-0"></span>**8.3.2.2 GetCreationTime**

<span id="page-54-6"></span>**[SWS\_TS\_01055]**{DRAFT} d

*Symbol:* GetCreationTime()

<span id="page-54-1"></span>**8.3.2.3 GetSynchronizationStatus**

<span id="page-54-5"></span>**[SWS\_TS\_01053]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00021\)](#page-13-3)*

[Status](#page-52-6) &) noexcept;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Description:* Copy assignment operator of SynchronizedTimeBaseStatus.

<span id="page-55-6"></span>A vector of bytes holding the user data that was set during the creation of the status. A size of zero indicates that no user data is available.

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00021\)](#page-13-3)*

<span id="page-55-0"></span>**8.3.2.4 GetLeapJump**

<span id="page-55-3"></span>**[SWS\_TS\_01054]**{DRAFT} d

*Kind:* function *Symbol:* GetLeapJump()

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00021\)](#page-13-3)*

<span id="page-55-1"></span>**8.3.2.5 GetUserData**

<span id="page-55-2"></span>**[SWS\_TS\_01056]**{DRAFT} d

*Kind:* function *Symbol:* GetUserData()

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00021,](#page-13-3) [RS\\_TS\\_00014\)](#page-12-9)*

<span id="page-55-4"></span>*Symbol:* GetSynchronizationStatus()

*Scope:* class ara::tsync::SynchronizedTimeBaseStatus

*Scope:* class ara::tsync::SynchronizedTimeBaseStatus *Syntax:* [LeapJump](#page-32-7) GetLeapJump () const noexcept; *Return value:* LeapJump LeapJump

*Scope:* class ara::tsync::SynchronizedTimeBaseStatus

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Description:* A method to return the user defined data of the time base.

*Return value:* ara::core::Span< const ara::core::Byte >

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h"

*Description:* Method that can be used to determin the direction of a leap jump.

<span id="page-55-5"></span>Only the jump until the previous object creation is included.

*Syntax:* ara::core::Span<const ara::core::Byte> GetUserData () const noexcept;

56 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h"

*Return value:* SynchronizationStatus SynchronizationStatus

*Description:* Method that return the synchronization state the object was created.

*Syntax:* [SynchronizationStatus](#page-33-11) GetSynchronizationStatus () const noexcept;

<span id="page-56-3"></span>**[SWS\_TS\_00120]**{DRAFT} dIn case there are no User Data stored, [ara::tsync:-](#page-55-6) [:SynchronizedTimeBaseStatus::GetUserData](#page-55-6) shall return an empty vector.c

*[\(RS\\_TS\\_00014,](#page-12-9) [RS\\_TS\\_00021\)](#page-13-3)*

<span id="page-56-1"></span>**8.4.1 Type definitions**

<span id="page-56-4"></span>**[SWS\_TS\_00414]**{DRAFT} d

<span id="page-56-5"></span>**[SWS\_TS\_14140]**{DRAFT} d

<span id="page-56-6"></span>**[SWS\_TS\_14141]**{DRAFT} d

*Type:* std::uint64\_t

<span id="page-56-7"></span>**[SWS\_TS\_14142]**{DRAFT} d

*Symbol:* syncEgressTimestamp

*Kind:* variable

*Symbol:* preciseOriginTimestamp

*Type:* ara::tsync::Timestamp

*Scope:* struct ara::tsync::TimeMasterMeasurementType

*Description:* egress timestamp of Sync frame in Global Time

*Scope:* struct ara::tsync::TimeMasterMeasurementType

*Syntax:* std::uint64\_t syncEgressTimestamp;

*Description:* egress timestamp of Sync frame

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

57 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Syntax:* ara::tsync::Timestamp preciseOriginTimestamp; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Kind:* variable

*Kind:* struct

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

<span id="page-56-0"></span>**8.4 C++ Time Validation Interface**

<span id="page-56-2"></span>**8.4.1.1 TimeMasterMeasurementType**

<span id="page-56-8"></span>*Symbol:* TimeMasterMeasurementType

*Syntax:* struct TimeMasterMeasurementType final {...}; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* Structure with detailed data for validation of the Time Master .

*Scope:* namespace ara::tsync

*Kind:* variable *Symbol:* sequenceId

*Type:* std::uint16\_t

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

*Scope:* struct ara::tsync::TimeMasterMeasurementType

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Syntax:* struct TimeSlaveMeasurementType final {...}; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* Structure with detailed data for validation of the Time Slave .

*Syntax:* std::uint16\_t sequenceId;

*Description:* sequence Id of sent Ethernet frame

<span id="page-57-0"></span>**8.4.1.2 TimeSlaveMeasurementType**

<span id="page-57-4"></span>*Symbol:* TimeSlaveMeasurementType *Scope:* namespace ara::tsync

<span id="page-57-1"></span>**[SWS\_TS\_00415]**{DRAFT} d

<span id="page-57-2"></span>**[SWS\_TS\_14150]**{DRAFT} d

<span id="page-57-3"></span>**[SWS\_TS\_14151]**{DRAFT} d

*Symbol:* referenceGlobalTimestamp

*Type:* ara::tsync::Timestamp

*Kind:* variable

*Symbol:* preciseOriginTimestamp

*Type:* ara::tsync::Timestamp

*Scope:* struct ara::tsync::TimeSlaveMeasurementType

*Scope:* struct ara::tsync::TimeSlaveMeasurementType

*Syntax:* ara::tsync::Timestamp referenceGlobalTimestamp; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

5

58 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Syntax:* ara::tsync::Timestamp preciseOriginTimestamp; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* preciseOriginTimestamp taken from the received Follow\_Up frame

*Kind:* variable

*Kind:* struct

4

*Description:* SyncLocal Time Tuple (Global Time part) .

*Scope:* struct ara::tsync::TimeSlaveMeasurementType

*Syntax:* std::uint64\_t syncIngressTimestamp;

*Scope:* struct ara::tsync::TimeSlaveMeasurementType

*Scope:* struct ara::tsync::TimeSlaveMeasurementType

*Syntax:* std::uint64\_t referenceLocalTimestamp; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

5

59 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Description:* SyncLocal Time Tuple (Virtual Local Time part) .

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* correctionField taken from the received Follow\_Up frame

*Syntax:* std::int64\_t correctionField;

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* ingress timestamp of Sync frame converted to Virtual Local Time

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

<span id="page-58-0"></span>**[SWS\_TS\_14152]**{DRAFT} d

*Type:* std::uint64\_t

<span id="page-58-1"></span>**[SWS\_TS\_14153]**{DRAFT} d

*Type:* std::int64\_t

<span id="page-58-2"></span>**[SWS\_TS\_14154]**{DRAFT} d

*Type:* std::uint64\_t

<span id="page-58-3"></span>**[SWS\_TS\_14155]**{DRAFT} d

*Kind:* variable *Symbol:* pDelay

*Symbol:* referenceLocalTimestamp

*Kind:* variable

*Kind:* variable *Symbol:* correctionField

*Symbol:* syncIngressTimestamp

*Kind:* variable

4

*Scope:* struct ara::tsync::TimeSlaveMeasurementType

*Scope:* struct ara::tsync::TimeSlaveMeasurementType

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Syntax:* struct PdelayInitiatorMeasurementType final {...};

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* Structure with detailed timing data for the pDelay Initiator .

*Scope:* struct ara::tsync::PdelayInitiatorMeasurementType

*Syntax:* std::uint64\_t requestOriginTimestamp;

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* egress timestamp of Pdelay\_Req in Virtual Local Time

60 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Syntax:* std::uint16\_t sequenceId;

*Description:* sequence Id of received Sync frame

<span id="page-59-0"></span>**8.4.1.3 PdelayInitiatorMeasurementType**

<span id="page-59-4"></span>*Symbol:* PdelayInitiatorMeasurementType

*Scope:* namespace ara::tsync

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Type:* std::uint32\_t

<span id="page-59-2"></span>**[SWS\_TS\_14156]**{DRAFT} d

*Type:* std::uint16\_t

<span id="page-59-1"></span>**[SWS\_TS\_00416]**{DRAFT} d

<span id="page-59-3"></span>**[SWS\_TS\_14160]**{DRAFT} d

*Type:* std::uint64\_t

*Symbol:* requestOriginTimestamp

*Kind:* variable

*Kind:* struct

*Kind:* variable *Symbol:* sequenceId

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

*Syntax:* std::uint32\_t pDelay;

*Description:* currently valid pDelay value

<span id="page-60-0"></span>**[SWS\_TS\_14161]**{DRAFT} d

*Type:* std::uint64\_t

<span id="page-60-1"></span>**[SWS\_TS\_14162]**{DRAFT} d

<span id="page-60-2"></span>**[SWS\_TS\_14163]**{DRAFT} d

<span id="page-60-3"></span>**[SWS\_TS\_14164]**{DRAFT} d

*Type:* std::uint64\_t

*Symbol:* referenceLocalTimestamp

*Kind:* variable

*Kind:* variable

*Symbol:* requestReceiptTimestamp

*Symbol:* responseOriginTimestamp

*Type:* ara::tsync::Timestamp

*Type:* ara::tsync::Timestamp

*Kind:* variable

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

*Symbol:* responseReceiptTimestamp

*Scope:* struct ara::tsync::PdelayInitiatorMeasurementType

*Syntax:* std::uint64\_t responseReceiptTimestamp; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* ingress timestamp of Pdelay\_Resp in Virtual Local Time

*Scope:* struct ara::tsync::PdelayInitiatorMeasurementType

*Scope:* struct ara::tsync::PdelayInitiatorMeasurementType

*Scope:* struct ara::tsync::PdelayInitiatorMeasurementType

*Syntax:* std::uint64\_t referenceLocalTimestamp; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* value of the Virtual Local Time of the reference Global Time Tuple

Follow\_Up

*Syntax:* ara::tsync::Timestamp responseOriginTimestamp; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Syntax:* ara::tsync::Timestamp requestReceiptTimestamp; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Description:* ingress timestamp of Pdelay\_Req in Global Time taken from the received Pdelay\_Resp

*Description:* egress timestamp of Pdelay\_Resp in Global Time taken from the received Pdelay\_Resp\_

61 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Kind:* variable

<span id="page-61-2"></span>**[SWS\_TS\_14165]**{DRAFT} d

<span id="page-61-3"></span>**[SWS\_TS\_14166]**{DRAFT} d

*Type:* std::uint32\_t

<span id="page-61-4"></span>**[SWS\_TS\_14167]**{DRAFT} d

*Type:* std::uint16\_t

<span id="page-61-1"></span>**[SWS\_TS\_00417]**{DRAFT} d

*Kind:* struct

*Kind:* variable *Symbol:* sequenceId

*Syntax:* std::uint32\_t pDelay;

*Description:* currently valid pDelay value

*Kind:* variable *Symbol:* pDelay

*Symbol:* referenceGlobalTimestamp

*Type:* ara::tsync::Timestamp

*Scope:* struct ara::tsync::PdelayInitiatorMeasurementType

*Scope:* struct ara::tsync::PdelayInitiatorMeasurementType

*Scope:* struct ara::tsync::PdelayInitiatorMeasurementType

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Syntax:* struct PdelayResponderMeasurementType final {...};

<span id="page-61-5"></span>5

62 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Syntax:* std::uint16\_t sequenceId;

*Description:* sequence Id of sent Pdelay\_Req frame

<span id="page-61-0"></span>**8.4.1.4 PdelayResponderMeasurementType**

*Symbol:* PdelayResponderMeasurementType

*Scope:* namespace ara::tsync

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Syntax:* ara::tsync::Timestamp referenceGlobalTimestamp; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Description:* value of the local instance of the Global Time of the reference Global Time Tuple

*Kind:* variable

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

4

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* Structure with detailed timing data for the pDelay Responder .

*Scope:* struct ara::tsync::PdelayResponderMeasurementType

*Syntax:* std::uint64\_t requestReceiptTimestamp; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* ingress timestamp of Pdelay\_Req converted to Virtual Local Time

*Scope:* struct ara::tsync::PdelayResponderMeasurementType

*Syntax:* std::uint64\_t responseOriginTimestamp; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* egress timestamp of Pdelay\_Resp converted to Virtual Local Time

*Scope:* struct ara::tsync::PdelayResponderMeasurementType

*Syntax:* std::uint64\_t referenceLocalTimestamp; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Description:* value of the Virtual Local Time of the reference Global Time Tuple used to convert request ReceiptTimestamp and responseOriginTimestamp into Global Time

63 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

<span id="page-62-0"></span>**[SWS\_TS\_14170]**{DRAFT} d

*Type:* std::uint64\_t

<span id="page-62-1"></span>**[SWS\_TS\_14171]**{DRAFT} d

*Type:* std::uint64\_t

<span id="page-62-2"></span>**[SWS\_TS\_14172]**{DRAFT} d

*Type:* std::uint64\_t

<span id="page-62-3"></span>**[SWS\_TS\_14173]**{DRAFT} d

*Symbol:* referenceLocalTimestamp

*Kind:* variable

*Kind:* variable

*Symbol:* requestReceiptTimestamp

*Symbol:* responseOriginTimestamp

*Kind:* variable

*Kind:* variable

<span id="page-63-4"></span>**[SWS\_TS\_14174]**{DRAFT} d

*Type:* std::uint16\_t

<span id="page-63-2"></span>**[SWS\_TS\_00419]**{DRAFT} d

*Scope:* namespace ara::tsync

c*[\(RS\\_TS\\_00034,](#page-14-0) [RS\\_TS\\_00029\)](#page-14-3)*

<span id="page-63-1"></span>**8.4.2.1 SetPdelayResponderData**

<span id="page-63-3"></span>**[SWS\_TS\_00423]**{DRAFT} d

*Kind:* class

*Kind:* variable *Symbol:* sequenceId

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

*Symbol:* referenceGlobalTimestamp

*Type:* ara::tsync::Timestamp

*Scope:* struct ara::tsync::PdelayResponderMeasurementType

*Scope:* struct ara::tsync::PdelayResponderMeasurementType

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Syntax:* class ProviderTimeBaseValidationNotification {...}; *Header file:* #include "ara/tsync/provider\_time\_base\_validation\_notification.h"

<span id="page-63-5"></span>recorded for the Time Base.

*Description:* Callback interface to notify (Validator) Application about the availability of a new data block

64 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Syntax:* std::uint16\_t sequenceId;

*Description:* sequence Id of received Pdelay\_Req frame

<span id="page-63-0"></span>**8.4.2 Provider TimeBase Validation Notification**

*Symbol:* ProviderTimeBaseValidationNotification

gfddfgfdg

*Syntax:* ara::tsync::Timestamp referenceGlobalTimestamp; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Description:* value of the local instance of the Global Time of the reference Global Time Tuple used to

convert requestReceiptTimestamp and responseOriginTimestamp into Global Time

*Kind:* function

*Return value:* None

c*[\(RS\\_TS\\_00034,](#page-14-0) [RS\\_TS\\_00029\)](#page-14-3)*

<span id="page-64-0"></span>**8.4.2.2 SetMasterTimingData**

<span id="page-64-2"></span>**[SWS\_TS\_00421]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_TS\\_00034,](#page-14-0) [RS\\_TS\\_00029\)](#page-14-3)*

<span id="page-64-3"></span>**[SWS\_TS\_00428]**{DRAFT} d

*Scope:* namespace ara::tsync

c*[\(RS\\_TS\\_00034,](#page-14-0) [RS\\_TS\\_00030\)](#page-14-2)*

*Kind:* class

*Symbol:* SetPdelayResponderData(const PdelayResponderMeasurementType &measurementData)

*Syntax:* virtual void SetPdelayResponderData (const [PdelayResponderMeasurement](#page-61-5)

*Parameters (in):* measurementData Detailed timing data for the pDelay Responder

*Scope:* class ara::tsync::ProviderTimeBaseValidationNotification

<span id="page-64-5"></span>[Type](#page-61-5) &measurementData)=0;

*Header file:* #include "ara/tsync/provider\_time\_base\_validation\_notification.h"

*Description:* Provide the recorded data block for the pPelay Responder of the Time Base.

*Symbol:* SetMasterTimingData(const TimeMasterMeasurementType &measurementData)

*Syntax:* virtual void SetMasterTimingData (const [TimeMasterMeasurementType](#page-56-8)

*Parameters (in):* measurementData Detailed data for validation of the Time Master

*Scope:* class ara::tsync::ProviderTimeBaseValidationNotification

<span id="page-64-4"></span>&measurementData)=0;

<span id="page-64-1"></span>**8.4.3 Consumer TimeBase Provider Notification**

*Symbol:* ConsumerTimeBaseValidationNotification

*Header file:* #include "ara/tsync/provider\_time\_base\_validation\_notification.h" *Description:* Provide the recorded data block for the Time Master of the Time Base.

*Syntax:* class ConsumerTimeBaseValidationNotification {...}; *Header file:* #include "ara/tsync/consumer\_time\_base\_validation\_notification.h"

<span id="page-64-6"></span>recorded for the Time Base. .

*Description:* Callback interface to notify Consumer Application about the availability of a new data block

65 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-65-0"></span>**8.4.3.1 SetPdelayInitiatorData**

*Symbol:* SetPdelayInitiatorData(const PdelayInitiatorMeasurementType &measurementData)

*Parameters (in):* measurementData Detailed timing data for the pDelay Initiator

*Symbol:* SetSlaveTimingData(const TimeSlaveMeasurementType &measurementData)

*Syntax:* virtual void SetSlaveTimingData (const [TimeSlaveMeasurementType](#page-57-4)

*Parameters (in):* measurementData Detailed data for validation of the Time Slave

<span id="page-65-10"></span>5

66 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Scope:* class ara::tsync::ConsumerTimeBaseValidationNotification

<span id="page-65-8"></span>&measurementData)=0;

*Header file:* #include "ara/tsync/consumer\_time\_base\_validation\_notification.h" *Description:* Provide the recorded data block for the Time Slave of the Time Base.

*Syntax:* virtual void SetPdelayInitiatorData (const [PdelayInitiatorMeasurement](#page-59-4)

*Scope:* class ara::tsync::ConsumerTimeBaseValidationNotification

<span id="page-65-9"></span>[Type](#page-59-4) &measurementData)=0;

*Header file:* #include "ara/tsync/consumer\_time\_base\_validation\_notification.h" *Description:* Provide the recorded data block for the pPelay Initiator of the Time Base.

<span id="page-65-6"></span>**[SWS\_TS\_00422]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_TS\\_00034,](#page-14-0) [RS\\_TS\\_00030\)](#page-14-2)*

<span id="page-65-1"></span>**8.4.3.2 SetSlaveTimingData**

<span id="page-65-5"></span>**[SWS\_TS\_00420]**{DRAFT} d

*Kind:* function

*Return value:* None

<span id="page-65-3"></span>**8.5.1 Type definitions**

*Kind:* struct

<span id="page-65-7"></span>**[SWS\_TS\_01400]** d

c*[\(RS\\_TS\\_00034,](#page-14-0) [RS\\_TS\\_00030\)](#page-14-2)*

<span id="page-65-2"></span>**8.5 C++ Time Precision Interface**

<span id="page-65-4"></span>**8.5.1.1 TimePrecisionMeasurement type**

*Symbol:* TimePrecisionMeasurement *Scope:* namespace ara::tsync

4

*Description:* Seconds of the Local Time Base directly after synchronization with the Global Time Base.

*Description:* Nanoseconds of the Local Time Base directly after synchronization with the Global Time Base.

*Description:* TimeBaseStatus Time Base Status of the Local Time Base directly after synchronization with

5

67 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-66-5"></span>the Global Time Base TIMEOUT 0x01 Bit 0 (LSB): 0x00: No Timeout on receiving

Synchronisation Messages 0x01: Timeout on receiving Synchronisation Messages SYNC\_TO\_ GATEWAY 0x04 Bit 2 0x00: Local Time Base is synchronous to Global Time Master 0x04: Local Time Base updates are based on a Time Gateway below the Global Time Master GLOBAL\_TIME\_BASE 0x08 Bit 3 0x00: Local Time Base is based on Local Time Base 5

*Syntax:* struct TimePrecisionMeasurement final {...}; *Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

*Scope:* struct ara::tsync::TimePrecisionMeasurement

*Scope:* struct ara::tsync::TimePrecisionMeasurement

*Scope:* struct ara::tsync::TimePrecisionMeasurement

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

*Syntax:* std::uint8\_t timeBaseStatus;

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

<span id="page-66-4"></span>Range: 0..999999999 (4 Byte)

*Syntax:* std::uint32\_t glbNanoSeconds;

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

<span id="page-66-3"></span>Range: 0..4294967295 (4 Byte)

*Syntax:* std::uint32\_t glbSeconds;

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

<span id="page-66-2"></span>**[SWS\_TS\_01402]** d

*Kind:* variable

*Symbol:* glbNanoSeconds

*Type:* std::uint32\_t

<span id="page-66-0"></span>**[SWS\_TS\_01403]**{DRAFT} d

*Type:* std::uint8\_t

*Kind:* variable *Symbol:* timeBaseStatus

<span id="page-66-1"></span>**[SWS\_TS\_01401]** d

*Kind:* variable *Symbol:* glbSeconds

*Type:* std::uint32\_t

*Description:* Structure with detailed data for precision measurement of the Time Slave .

4

*Description:* Least significant 32 bit of the Virtual Local Time directly after synchronization with the Global

<span id="page-67-5"></span>5

68 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

GLOBAL\_TIME\_BASE bit is set. .

c*[\(RS\\_TS\\_00034,](#page-14-0) [RS\\_TS\\_00021\)](#page-13-3)*

*Symbol:* virtualLocalTimeLow

*Scope:* struct ara::tsync::TimePrecisionMeasurement

*Syntax:* std::uint32\_t virtualLocalTimeLow;

<span id="page-67-3"></span>Time Base.

*Scope:* struct ara::tsync::TimePrecisionMeasurement

*Scope:* struct ara::tsync::TimePrecisionMeasurement

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

<span id="page-67-4"></span>Range: 0..+-32000 (2 Byte)

*Description:* Calculated Rate Deviation directly after rate deviation measurement.

*Syntax:* std::int16\_t rateDeviation;

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

Range: 0..4294967295 (4 Byte)

<span id="page-67-0"></span>**[SWS\_TS\_01404]** d

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

<span id="page-67-2"></span>**[SWS\_TS\_01406]** d

*Kind:* variable *Symbol:* locSeconds

*Type:* std::uint32\_t

<span id="page-67-1"></span>**[SWS\_TS\_01405]** d

*Kind:* variable *Symbol:* rateDeviation

*Type:* std::int16\_t

*Kind:* variable

*Type:* std::uint32\_t

4 reference clock only (never synchronized with Global Time Base) 0x08: Local Time Base was at least synchronized with Global Time Base one time TIMELEAP\_FUTURE 0x10 Bit 4 0x00: No leap into the future within the received time for Time Base 0x10: Leap into the future within the received time for Time Base exceeds a configured threshold TIMELEAP\_PAST 0x20 Bit 5 0x00: No leap into the past within the received time for Time Base 0x20: Leap into the past within the received time for Time Base exceeds a configured threshold Description Bit 1, 6, and 7 are always 0 (reserved for future usage) Variables of this type are used to express if and how a Local Time Base is synchronized to the Global Time Master. The type is a bitfield of individual

status bits, although not every combination is possible, i.e. any of the bits TIMEOUT, TIMELEAP\_FUTURE, TIMELEAP\_PAST and SYNC\_TO\_GATEWAY can only be set if the

4

*Description:* Seconds of the Local Time Base directly before synchronization with the Global Time Base.

*Description:* Nanoseconds of the Local Time Base directly before synchronization with the Global Time

69 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Syntax:* std::uint32\_t locSeconds;

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-14-0)*

<span id="page-68-1"></span>**[SWS\_TS\_01408]** d

*Kind:* variable *Symbol:* pathDelay

*Type:* std::uint32\_t

<span id="page-68-0"></span>**[SWS\_TS\_01407]** d

*Kind:* variable

*Symbol:* locNanoSeconds

*Type:* std::uint32\_t

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

*Scope:* struct ara::tsync::TimePrecisionMeasurement

*Scope:* struct ara::tsync::TimePrecisionMeasurement

*Description:* Current propagation delay in nanoseconds.

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

<span id="page-68-3"></span>Range: 0..4294967295 (4 Byte)

*Syntax:* std::uint32\_t pathDelay;

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

Range: 0..999999999 (4 Byte)

*Syntax:* std::uint32\_t locNanoSeconds;

<span id="page-68-2"></span>Base.

Range: 0..4294967295 (4 Byte)

can be set by means of the method setRateCorrection(). false: rate correction cannot be set by method setRate

true: rate correction can be set by method setRate

correction cancels out the rate and time deviation. Unit:

this value will be corrected by a linear reduction over a defined timespan. Values equal and greater than this value will be corrected by immediately setting the correct

time and rate in form of a jump. Unit: seconds.

<span id="page-69-0"></span>**A Mentioned Class Tables**

<span id="page-69-2"></span>**Tags:**atp.Status=draft

*Class* **TimeBaseProviderToPersistencyMapping**

atp.recommendedPackage=FCInteractions

*Attribute Type Mult. Kind Note*

PersistencyDeployment

**Tags:**

Element

atp.Status=draft

*Class* **TimeSyncCorrection**

*Base ARObject*

allowProvider RateCorrection

offsetCorrection AdaptionInterval

offsetCorrection JumpThreshold

rateCorrections

<span id="page-69-3"></span>Measurement Duration

rateDeviation Measurement Duration

persistency Deployment Element

Per

classes mentioned in the context of this document.

*Attribute Type Mult. Kind Note*

For the sake of completeness, this chapter contains class tables representing meta-

<span id="page-69-6"></span>Boolean 0..1 attr Defines whether the rate correction value of a Time Base

Correction().

Correction().

<span id="page-69-5"></span>TimeValue 0..1 attr Defines the interval during which the adaptive rate

seconds.

<span id="page-69-4"></span>TimeValue 0..1 attr Threshold for the correction method. Deviations below

PositiveInteger 0..1 attr Number of simultaneous rate measurements to determine

TimeValue 0..1 attr Time span used to calculate the rate deviation. Unit: seconds.

**Table A.1: TimeSyncCorrection**

PersistencyDeploymentElement for the purpose of storing and retrieving the time value.

*Base ARElement*, *ARObject*, *CollectableElement*, *FunctionalClusterInteractsWithFunctionalClusterMapping*,

5

70 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadablePackageElement*

retrieved from. **Tags:**atp.Status=draft

0..1 ref This reference represents the PersistencyDeployment

Element where the time value shall be stored in and

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::TimeSync

*Note* This meta-class represents the ability to define a mapping between a TimeBaseProvider and a

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

<span id="page-69-1"></span>**Tags:**atp.Status=draft

the current rate deviation. **Tags:**atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::TimeSync *Note* This meta-class represents the attributes used for the correction of time synchronization.

0..1 ref This reference represents the mapped TimeBase

sync messages are transmitted.

**Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=postBuild

**Tags:**vh.latestBindingTime=postBuild

**Tags:**vh.latestBindingTime=postBuild

**Tags:**vh.latestBindingTime=postBuild

0..1 aggr Defines the numerical identification of a GlobalTime sub

0..1 aggr Defintion of attributes for rate and offset correction.

0..1 aggr Additional properties of the GlobalTimeDomain. **Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

associated GlobalTimeSlaves. **Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=postBuild

management.

another.

[GlobalTimeMaster](#page-71-5) 0..1 aggr This represents the single master of a GlobalTime

receiver.

[GlobalTimeDomain](#page-70-1) \* ref By this means it is possible to create a hierarchy of sub

domain.

pduTriggering PduTriggering 0..1 ref This PduTriggering will be taken to transmit the global

5

71 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

[GlobalTimeDomain](#page-70-1) 0..1 ref Reference to a synchronized time domain this offset time

time domain.

the network messages sent on behalf of global time

GlobalTimeDomain to actively update the global time information as it is routed from one GlobalTimeDomain to

Domain. A GlobalTimeDomain may have no GlobalTime Domain.master, e.g. when it gets its time from a GPS

Domains where one global time domain can declare one or more other global time domains as its subDomains.

domain is based on. The reference source is the offset time domain. The reference target is the synchronized

time information from a GlobalTimeMaster to a the

**Tags:**atp.Status=draft

4

<span id="page-70-1"></span>**Table A.2: TimeBaseProviderToPersistencyMapping**

*Base ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

debounceTime TimeValue 0..1 attr Defines the minimum amount of time between two time

domainId PositiveInteger 1 attr This represents the ID of the GlobalTimeDomain used in

gateway GlobalTimeGateway \* aggr A GlobalTimeGateway may exist in the context of a

Provider.

*Class* **TimeBaseProviderToPersistencyMapping**

SynchronizedTimeBase

*Element*, *Referrable*

GlobalTimeCorrection

AbstractGlobalTime DomainProps

NetworkSegment Identification

Props

*Package* M2::AUTOSARTemplates::SystemTemplate::GlobalTime *Note* This represents the ability to define a global time domain.

*Attribute Type Mult. Kind Note*

**Tags:**atp.recommendedPackage=GlobalTimeDomains

Provider

*Class* **GlobalTimeDomain**

<span id="page-70-0"></span>timeBase Provider

globalTime CorrectionProps

globalTime Domain Property

globalTime Master

globalTimeSub Domain

network SegmentId

offsetTime Domain

TimeDomain. A GlobalTimeDomain may have no Global TimeDomain.slaves, e.g. when it propagates its time

the time synchronization gets lost in the scope of the time

directly to sub domains. **Stereotypes:** atpVariation

TimeValue 0..1 attr This attribute describes the timeout for the situation that

domain.

Connector.

Boolean 1 attr If set to TRUE, the GlobalTimeMaster is supposed to act

Connector.

<span id="page-71-2"></span>PositiveInteger 0..1 attr Defines the required number of updates to the Time Base

TimeValue 0..1 attr Defines the maximum allowed positive difference

TimeValue 0..1 attr Defines the maximum allowed negative difference

**Table A.5: GlobalTimeSlave**

72 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

TimeValue 0..1 attr Defines the minimum time between an "immediate"

**Tags:**vh.latestBindingTime=postBuild

1 ref The GlobalTimeMaster is bound to the Communication

message and the next periodic message.

as the root of global time information.

1 ref The GlobalTimeSlave is bound to the Communication

received Global Time Base value.

received Global Time Base value.

Base is considered healed.

between the current Local Time Base value and a newly

where the time difference to the previous received value has to remain within the bounds of timeLeapFuture Threshold and timeLeapPastThreshold until that Time

between the current Local Time Base value and a newly

4

<span id="page-71-5"></span>**Table A.3: GlobalTimeDomain**

*Subclasses* GlobalTimeCanMaster, GlobalTimeEthMaster, GlobalTimeFrMaster, UserDefinedGlobalTimeMaster

syncPeriod TimeValue 1 attr This represents the period. Unit: seconds

*Subclasses* GlobalTimeCanSlave, GlobalTimeEthSlave, GlobalTimeFrSlave, UserDefinedGlobalTimeSlave

TimeValue 0..1 attr Rx timeout for the follow-up message.

<span id="page-71-6"></span>**Table A.4: GlobalTimeMaster**

slave [GlobalTimeSlave](#page-71-6) \* aggr This represents the collections of slaves of the Global

*Class* **GlobalTimeDomain**

*Class GlobalTimeMaster* (abstract)

Communication Connector

*Class GlobalTimeSlave* (abstract)

Communication Connector

*Package* M2::AUTOSARTemplates::SystemTemplate::GlobalTime *Note* This represents the generic concept of a global time master. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::GlobalTime *Note* This represents the generic concept of a global time slave. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

<span id="page-71-3"></span>syncLoss Timeout

communication Connector

<span id="page-71-4"></span>isSystemWide GlobalTime Master

communication Connector

<span id="page-71-0"></span>timeLeapFuture Threshold

followUp TimeoutValue

timeLeap HealingCounter

<span id="page-71-1"></span>timeLeapPast Threshold

immediate ResumeTime

<span id="page-72-0"></span>**B Interfaces to other Functional Clusters (informative)**

**Note:** This is chapter is created in the scope of the new SWS document template and

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapters [8](#page-30-0) can also be used for

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

73 of 73 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

provider. Additional interfaces, parameters and return values can be added.

in the current version is not applicable.

interaction between Functional Clusters.

<span id="page-72-2"></span>**B.2 Interface Tables**

might depend e.g. on the used Operating System.

<span id="page-72-1"></span>**B.1 Overview**