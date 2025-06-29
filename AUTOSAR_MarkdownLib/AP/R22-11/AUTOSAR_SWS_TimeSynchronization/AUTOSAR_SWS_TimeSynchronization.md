• Support for restorage of Global Time from persistent memory added • Several minor clarifications and

• Document clean-up, Title changed • Chapter "9 Sequence diagrams" temporarily deleted for clean-up

• Review findings (terminology, typos,

• Document adapted to new template • Terminology clarification and cleanup

• Requirements traceability changed to

**Document Title** Specification of Time

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 880

Synchronization

**Document Change History**

corrections

purposes

• Uptraces updated

etc.) resolved

Documents

specification

1 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

• Add Time Validation

Final to published

• TSYNC API redesign and requirments updates

• Harmomized with CP and RS

Foundation RS TimeSync

• Changed Document Status from

• Functional description detached from

• Class design changed to ensure type

• API related sections moved from

chapter 7 to chapter 8 • Minor changes and bugfixes

• Improved resource discovery

• Minor changes and bugfixes

actual API

safety

• Initial release

2 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

• Editorial changes

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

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

[5 Dependencies to other Functional Clusters](#page-12-0) 13

[6 Requirements Tracing](#page-13-0) 14

[7 Functional specification](#page-16-0) 17

4 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

[7.1 General Overview of TS](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.1 Base functionality of every Time Base](#page-17-0) . . . . . . . . . . . . . 18 [7.1.1.1 Time Base Status](#page-17-1) . . . . . . . . . . . . . . . . . . . . 18 [7.1.1.2 Rate Deviation](#page-17-2) . . . . . . . . . . . . . . . . . . . . . 18 [7.1.1.3 Clock Time Value](#page-17-3) . . . . . . . . . . . . . . . . . . . . 18 [7.1.2 Status Flags of TBRs](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.3 Time Synchronization and Protocols](#page-18-1) . . . . . . . . . . . . . . 19 [7.2 Functional cluster life cycle](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.1 Startup](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.1.1 Default values](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.2 Shutdown](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3 Normal Operation](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.1 Introduction](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.1.1 Time Base Manifestations](#page-21-0) . . . . . . . . . . . . . . . 22 [7.3.2 Roles of the Time Base Resources](#page-21-1) . . . . . . . . . . . . . . 22 [7.3.2.1 Global Time Master](#page-21-2) . . . . . . . . . . . . . . . . . . 22 [7.3.2.2 Time Slave](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.3 Time Base Resources](#page-21-4) . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.3.1 Slave Time Bases](#page-21-5) . . . . . . . . . . . . . . . . . . . 22

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10 [3.2 Further applicable specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Known limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.1 Configuration](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.2 Time Gateway](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.3 Out of Scope](#page-10-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.4 Security](#page-10-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-6) . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.3 Recommendation](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[2.1 Acronyms and Abbreviations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2 Definitions](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2.1 ara::core::SteadyClock](#page-8-1) . . . . . . . . . . . . . . . . . . . . . 9 [2.2.2 Time Base Application](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[7.3.4 Immediate Time Synchronization](#page-22-0) . . . . . . . . . . . . . . . . 23 [7.3.5 User Data](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3.6 Time Correction](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.3.6.1 Rate Correction for Time Slaves](#page-23-1) . . . . . . . . . . . 24 [7.3.6.2 Offset Correction for Time Consumer](#page-25-0) . . . . . . . . . 26 [7.3.6.3 Rate Correction for Global Time Masters](#page-26-0) . . . . . . . 27 [7.3.7 Notifications of Time Base Consumer](#page-27-0) . . . . . . . . . . . . . 28 [7.3.7.1 Status flags notification](#page-27-1) . . . . . . . . . . . . . . . . 28 [7.3.7.2 Synchronization status notification](#page-27-2) . . . . . . . . . . 28 [7.3.7.3 LeapJump notification](#page-27-3) . . . . . . . . . . . . . . . . . 28 [7.3.8 Global Time Precision Measurement Support](#page-27-4) . . . . . . . . . 28 [7.3.9 Global Time Validation Measurement Support](#page-28-0) . . . . . . . . 29

[8 API specification](#page-31-0) 32

5 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

[8.1 API Common Data Types](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.1.1 Timestamp](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.1.2 TimeBase struct](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.1.2.1 rep](#page-31-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.1.2.2 period](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.1.2.3 duration](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.1.2.4 time\\_point](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.1.2.5 is\\_steady](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.1.3 LeapJump](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.1.4 SynchronizationStatus](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . 35 [8.2 Common Function Definition of Time Bases Provider](#page-34-1) . . . . . . . . . . 35 [8.2.1 SynchronizedTimeBaseProvider](#page-34-2) . . . . . . . . . . . . . . . . 35 [8.2.1.1 Special member functions](#page-34-3) . . . . . . . . . . . . . . . 35 [8.2.1.2 SetTime](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.2.1.3 UpdateTime](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . 38 [8.2.1.4 GetCurrentTime](#page-37-1) . . . . . . . . . . . . . . . . . . . . 38 [8.2.1.5 SetRateCorrection](#page-38-0) . . . . . . . . . . . . . . . . . . . 39 [8.2.1.6 GetRateCorrection](#page-38-1) . . . . . . . . . . . . . . . . . . . 39 [8.2.1.7 SetUserData](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . 39 [8.2.1.8 GetUserData](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . 40 [8.2.1.9 RegisterTimeValidationNotification](#page-39-1) . . . . . . . . . . 40 [8.2.1.10 UnregisterTimeValidationNotification](#page-40-0) . . . . . . . . . 41 [8.2.2 OffsetTimeBaseProvider](#page-40-1) . . . . . . . . . . . . . . . . . . . . 41 [8.2.2.1 Special member functions](#page-40-2) . . . . . . . . . . . . . . . 41 [8.2.2.2 SetOffsetTime](#page-42-0) . . . . . . . . . . . . . . . . . . . . . 43 [8.2.2.3 GetCurrentTime](#page-42-1) . . . . . . . . . . . . . . . . . . . . 43 [8.2.2.4 SetRateCorrection](#page-43-0) . . . . . . . . . . . . . . . . . . . 44 [8.2.2.5 GetRateCorrection](#page-43-1) . . . . . . . . . . . . . . . . . . . 44 [8.2.2.6 SetUserData](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . 44 [8.2.2.7 GetUserData](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . 45 [8.2.2.8 RegisterTimeValidationNotification](#page-44-1) . . . . . . . . . . 45 [8.2.2.9 UnregisterTimeValidationNotification](#page-45-0) . . . . . . . . . 46

[8.3 Common Function Definition of Time Bases Consumer](#page-45-1) . . . . . . . . . 46 [8.3.1 SynchronizedTimeBaseConsumer](#page-45-2) . . . . . . . . . . . . . . . 46 [8.3.1.1 Special member functions](#page-45-3) . . . . . . . . . . . . . . . 46 [8.3.1.2 GetCurrentTime](#page-47-0) . . . . . . . . . . . . . . . . . . . . 48 [8.3.1.3 GetRateDeviation](#page-48-0) . . . . . . . . . . . . . . . . . . . . 49 [8.3.1.4 GetTimeWithStatus](#page-48-1) . . . . . . . . . . . . . . . . . . . 49 [8.3.1.5 RegisterStatusChangeNotifier](#page-48-2) . . . . . . . . . . . . . 49 [8.3.1.6 UnregisterStatusChangeNotifier](#page-49-0) . . . . . . . . . . . . 50 [8.3.1.7 RegisterSynchronizationStateChangeNotifier](#page-49-1) . . . . 50 [8.3.1.8 UnregisterSynchronizationStateChangeNotifier](#page-50-0) . . . 51 [8.3.1.9 RegisterTimeLeapNotifier](#page-50-1) . . . . . . . . . . . . . . . 51 [8.3.1.10 UnregisterTimeLeapNotifier](#page-51-0) . . . . . . . . . . . . . . 52 [8.3.1.11 RegisterTimeValidationNotification](#page-51-1) . . . . . . . . . . 52 [8.3.1.12 UnregisterTimeValidationNotification](#page-51-2) . . . . . . . . . 52 [8.3.1.13 RegisterTimePrecisionMeasurementNotifier](#page-52-0) . . . . . 53 [8.3.1.14 UnregisterTimePrecisionMeasurementNotifier](#page-52-1) . . . . 53 [8.3.2 SynchronizedTimeBaseStatus](#page-53-0) . . . . . . . . . . . . . . . . . 54 [8.3.2.1 Special member functions](#page-53-1) . . . . . . . . . . . . . . . 54 [8.3.2.2 GetCreationTime](#page-55-0) . . . . . . . . . . . . . . . . . . . . 56 [8.3.2.3 GetSynchronizationStatus](#page-55-1) . . . . . . . . . . . . . . . 56 [8.3.2.4 GetLeapJump](#page-55-2) . . . . . . . . . . . . . . . . . . . . . . 56 [8.3.2.5 GetUserData](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . 57

[8.4 C++ Time Validation Interface](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . 57 [8.4.1 Type definitions](#page-56-2) . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.4.1.1 TimeMasterMeasurementType](#page-56-3) . . . . . . . . . . . . 57 [8.4.1.2 TimeSlaveMeasurementType](#page-57-0) . . . . . . . . . . . . . 58 [8.4.1.3 PdelayInitiatorMeasurementType](#page-59-0) . . . . . . . . . . . 60 [8.4.1.4 PdelayResponderMeasurementType](#page-62-0) . . . . . . . . . 63 [8.4.2 Provider TimeBase Validation Notification](#page-63-0) . . . . . . . . . . . 64 [8.4.2.1 SetPdelayResponderData](#page-64-0) . . . . . . . . . . . . . . . 65 [8.4.2.2 SetMasterTimingData](#page-64-1) . . . . . . . . . . . . . . . . . 65 [8.4.3 Consumer TimeBase Provider Notification](#page-64-2) . . . . . . . . . . 65 [8.4.3.1 SetPdelayInitiatorData](#page-65-0) . . . . . . . . . . . . . . . . . 66 [8.4.3.2 SetSlaveTimingData](#page-65-1) . . . . . . . . . . . . . . . . . . 66

[8.5 C++ Time Precision Interface](#page-65-2) . . . . . . . . . . . . . . . . . . . . . . . 66 [8.5.1 Type definitions](#page-65-3) . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.5.1.1 TimePrecisionMeasurement type](#page-65-4) . . . . . . . . . . . 66

[A Mentioned Class Tables](#page-69-0) 70

[B Interfaces to other Functional Clusters \(informative\)](#page-73-0) 74

6 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

[B.1 Overview](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [B.2 Interface Tables](#page-73-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74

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

7 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

fication [\[2\]](#page-9-4) (from now on referred to as StbM). The classification is the following:

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

<span id="page-7-1"></span>**2.1 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

[\[4\]](#page-9-6).

The glossary below includes acronyms, abbreviations and definitions relevant to the Time Synchronization module that are not included in the [\[3,](#page-9-5) AUTOSAR glossary] or in

<span id="page-7-2"></span>backupTimestamp Value of the Global Time which is stored into persistent memory

<span id="page-7-3"></span>Clock Update Counter Counter value belonging to the Time Base, that indicates a Time

DST Daylight Saving Time, also know as Day Light Saving (abbre-

Base.

gPTP Generalized Precision Time Protocol

NTP Network Time Protocol OS Operating System

PTP Precision Time Protocol

TBR Time Base Resource

TS Time Synchronization

Current Offset of the Offset Time Base given as function parame-

ter TOStop

StbM Synchronized Time Base Manager

<span id="page-7-6"></span>TCorrInt OffsetCorrectionAdaptionInterval TG Received value of the Global Time.

Base update.

Pdelay Propagation/path delay as given in IEEE 802.1AS

roc Rate for time offset elimination via Rate Adaption.

TGStart Current time of the global Time Base Time Master. TGStop Current time of the Global Time Base Time Master.

sages).

eter.

TSP A bus specific Time Synchronization Provider.

rrc Current rate for correcting the local instance of the Time Base.

Timesync Time Synchronization (Refers to the action of Synchronizing

<span id="page-7-5"></span>TLSync Value of the local instance of the Time Base before the new value of the Global Time is applied. TOStart Current corrected time provided by the local instance of the as-

<span id="page-7-4"></span>TSStart Current corrected time provided by the local instance of the as-

8 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

sociated Time Base.

sociated Time Base.

PdelayReq Propagation / path delay request message PdelayResp Propagation / path delay response message PdelayRespF ollowUp Propagation / path delay Follow-Up message Sync Time synchronization message (Sync)

and used at startup for calculating the initial value of the Time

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

TSStop Current corrected time provided by the local instance of the as-

TVStart Current time of the Virtual Local Time of the associated Time

TVStop Current time of the Virtual Local Time of the associated Time

**Definition:** TS is using ara::core::SteadyClock as the basis for its interfaces and for synchronization with the daemon process realizing the time-sync protocol.

• To update the Time Base maintained by a TBR, according to application

sociated Time Base.

<span id="page-8-3"></span>TV Current value of the Virtual Local Time.

Base.

Base.

This kind of Application autonomously calls the TS either:

This feature will be provided at a later release/version of the TS.

9 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

• To read time information from the TBRs

TVSync Value of the Virtual Local Time UTC Coordinated Universal Time

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_TimeSync

AUTOSAR\_RS\_General

<http://www.iso.org>

<span id="page-9-13"></span>[11] Specification of Manifest

<span id="page-9-6"></span>[4] Requirements on Time Synchronization

<span id="page-9-8"></span>[6] Specification of Adaptive Platform Core AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-9-9"></span>[7] List of Adaptive Platform Functional Clusters

(POSIX(R)) Base Specifications, Issue 7

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-9-2"></span>**3.2 Further applicable specification**

AUTOSAR\_TR\_FunctionalClusterShortnames

<http://pubs.opengroup.org/onlinepubs/9699919799/>

<span id="page-9-12"></span>[10] Specification of Time Synchronization over Ethernet AUTOSAR\_SWS\_TimeSyncOverEthernet

<span id="page-9-10"></span>[8] ISO/IEC 14882:2011, Information technology – Programming languages – C++

<span id="page-9-11"></span>[9] Standard for Information Technology–Portable Operating System Interface

NOTE: [\[5,](#page-9-7) RS-RSGeneral] is listed here as an input document because it applies to SWS TimeSync as well as to all SWS documents of the Adaptive Platform. Since it

AUTOSAR provides a core specification [\[6,](#page-9-8) SWS AdaptiveCore] which is also applicable for Time Synchronization. The chapter "General requirements for all Functional Clusters" of this specification shall be considered as an additional and required

10 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

includes only non-functional requirements the tracing is not necessary.

specification for implementation of Time Synchronization.

<span id="page-9-5"></span>[3] Glossary

<span id="page-9-3"></span>[1] Time Synchronization Protocol Specification AUTOSAR\_PRS\_TimeSyncProtocol

<span id="page-9-4"></span>[2] Specification of Synchronized Time-Base Manager AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-9-7"></span>[5] General Requirements specific to Adaptive Platform

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-10-0"></span>**4 Constraints and assumptions**

Please refer to the corresponding model elements.

modules) are out of the scope of this module.

<span id="page-10-6"></span>**4.2 Applicability to car domains**

The Time Synchronization module is bound to Adaptive Platform Systems.

Time Gateway functionality is currently not in scope of the Time Synchronization mod-

Errors, which occurred during Global Time establishment and which are not caused by the module itself (i.e. loss of PTP global time is not an issue of the TS but of the TSP

Secured Time Synchronization using the AUTOSAR Sub-TLV: Time Authenticated (see

**Note:** Secured Time Synchronization messages received in AP ECUs works without verifying the security measures (i.e., AUTOSAR Sub-TLV:Time Authenticated is

The concept is targeted at supporting time-critical automotive applications. This does not mean that the concept has all that is required by such systems though, but crucial timing-related features which cannot be deferred to implementation are considered.

11 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

PRS-TimeSync [\[1\]](#page-9-3)) is currently not supported for the Adaptive Platform.

<span id="page-10-1"></span>**4.1 Known limitations**

<span id="page-10-2"></span>**4.1.1 Configuration**

<span id="page-10-3"></span>**4.1.2 Time Gateway**

<span id="page-10-4"></span>**4.1.3 Out of Scope**

<span id="page-10-5"></span>**4.1.4 Security**

ignored).

ule for the Adaptive Platform.

In the case where the TSP is based on Ethernet, the protocol to be used is defined in

12 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-11-0"></span>**4.3 Recommendation**

the PRS (see [\[1\]](#page-9-3)).

...

<span id="page-12-0"></span>**5 Dependencies to other Functional Clusters**

13 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

TS is part of the ara::tsync [\[7\]](#page-9-9) namespace.

[\[SWS\\_TS\\_01251\]](#page-31-5) [\[SWS\\_TS\\_01260\]](#page-31-6) [\[SWS\\_TS\\_01261\]](#page-31-7) [\[SWS\\_TS\\_01262\]](#page-32-2) [\[SWS\\_TS\\_01263\]](#page-32-3) [\[SWS\\_TS\\_01264\]](#page-33-3)

[\[SWS\\_TS\\_00041\]](#page-23-2) [\[SWS\\_TS\\_00042\]](#page-23-3)

[\[SWS\\_TS\\_01007\]](#page-47-1) [\[SWS\\_TS\\_01109\]](#page-37-2) [\[SWS\\_TS\\_01208\]](#page-42-2) [\[SWS\\_TS\\_01251\]](#page-31-5) [\[SWS\\_TS\\_01260\]](#page-31-6) [\[SWS\\_TS\\_01261\]](#page-31-7) [\[SWS\\_TS\\_01262\]](#page-32-2) [\[SWS\\_TS\\_01263\]](#page-32-3) [\[SWS\\_TS\\_01264\]](#page-33-3) [\[SWS\\_TS\\_01265\]](#page-33-4)

[\[SWS\\_TS\\_00007\]](#page-19-3) [\[SWS\\_TS\\_00011\]](#page-22-2) [\[SWS\\_TS\\_00027\]](#page-21-6) [\[SWS\\_TS\\_00028\]](#page-22-3) [\[SWS\\_TS\\_00030\]](#page-22-4) [\[SWS\\_TS\\_00032\]](#page-22-5) [\[SWS\\_TS\\_00033\]](#page-22-6) [\[SWS\\_TS\\_00064\]](#page-22-7) [\[SWS\\_TS\\_00139\]](#page-21-7) [\[SWS\\_TS\\_00140\]](#page-21-8) [\[SWS\\_TS\\_00141\]](#page-21-9) [\[SWS\\_TS\\_00702\]](#page-27-5) [\[SWS\\_TS\\_01050\]](#page-34-4) [\[SWS\\_TS\\_01051\]](#page-33-5)

[\[SWS\\_TS\\_01107\]](#page-36-1) [\[SWS\\_TS\\_01108\]](#page-37-3)

[\[SWS\\_TS\\_00055\]](#page-25-1) [\[SWS\\_TS\\_00056\]](#page-25-2) [\[SWS\\_TS\\_00057\]](#page-25-3) [\[SWS\\_TS\\_00058\]](#page-25-4) [\[SWS\\_TS\\_00059\]](#page-26-1) [\[SWS\\_TS\\_00060\]](#page-26-2)

[\[SWS\\_TS\\_01265\]](#page-33-4)

[\[SWS\\_TS\\_00213\]](#page-19-2)

[\[SWS\\_TS\\_00042\]](#page-23-3)

[\[SWS\\_TS\\_01108\]](#page-37-3)

[\[SWS\\_TS\\_01207\]](#page-42-3)

[\[SWS\\_TS\\_01108\]](#page-37-3)

<span id="page-13-0"></span>**6 Requirements Tracing**

Synchronization [\[4\]](#page-9-6) and links to the fulfillment of these.

that this requirement is not fulfilled by this document.

environment.

its own Time Base

<span id="page-13-6"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform

<span id="page-13-3"></span>**[RS\_TS\_00002]** The Implementation of Time

<span id="page-13-1"></span>**[RS\_TS\_00004]** The Implementation of Time

<span id="page-13-7"></span>**[RS\_TS\_00005]** The Implementation of Time

<span id="page-13-4"></span>**[RS\_TS\_00007]** The Implementation of Time

<span id="page-13-2"></span>**[RS\_TS\_00009]** The Implementation of Time

<span id="page-13-8"></span>**[RS\_TS\_00010]** The Implementation of Time

<span id="page-13-9"></span>**[RS\_TS\_00011]** The Implementation of Time

<span id="page-13-5"></span>**[RS\_TS\_00013]** The Implementation of Time

Time Base

**Requirement Description Satisfied by**

shall represent a rich and modern programming

Synchronization shall maintain

independently of the acting role.

Synchronization shall initialize the Global Time Base with a configurable startup value.

Synchronization shall allow customers to have access to the Synchronized Time Base

synchronize the Time Base of a Time Slave, on reception of a

Synchronization shall maintain the synchronization status of a

Synchronization shall allow customer on master side to set

Synchronization shall allow customers on master side to trigger time transmission by the

Synchronization shall allow the customers and TSP modules to set the offset value of an Offset

14 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

the Global Time

TSP module

Master Time Base

Synchronization shall

Time Master value

The following tables reference the requirements specified in the Requirements on Time

Please note that if column "Satisfied by" is empty for a specific requirement this means

[\[SWS\\_TS\\_00120\]](#page-56-4) [\[SWS\\_TS\\_01056\]](#page-56-5) [\[SWS\\_TS\\_01113\]](#page-39-2) [\[SWS\\_TS\\_01212\]](#page-44-2)

[\[SWS\\_TS\\_01112\]](#page-38-3) [\[SWS\\_TS\\_01211\]](#page-43-3)

[\[SWS\\_TS\\_00041\]](#page-23-2) [\[SWS\\_TS\\_00042\]](#page-23-3) [\[SWS\\_TS\\_00043\]](#page-23-4) [\[SWS\\_TS\\_00044\]](#page-23-5) [\[SWS\\_TS\\_00045\]](#page-24-0) [\[SWS\\_TS\\_00046\]](#page-24-1) [\[SWS\\_TS\\_00047\]](#page-24-2) [\[SWS\\_TS\\_00048\]](#page-24-3) [\[SWS\\_TS\\_00049\]](#page-24-4) [\[SWS\\_TS\\_00050\]](#page-24-5) [\[SWS\\_TS\\_00051\]](#page-24-6) [\[SWS\\_TS\\_00052\]](#page-24-7) [\[SWS\\_TS\\_00053\]](#page-24-8) [\[SWS\\_TS\\_00054\]](#page-24-9) [\[SWS\\_TS\\_00061\]](#page-26-3) [\[SWS\\_TS\\_00062\]](#page-26-4) [\[SWS\\_TS\\_00063\]](#page-26-5) [\[SWS\\_TS\\_00070\]](#page-24-10) [\[SWS\\_TS\\_00071\]](#page-24-11) [\[SWS\\_TS\\_00202\]](#page-17-4) [\[SWS\\_TS\\_01008\]](#page-48-3) [\[SWS\\_TS\\_01110\]](#page-38-4) [\[SWS\\_TS\\_01111\]](#page-38-5) [\[SWS\\_TS\\_01209\]](#page-43-4)

[\[SWS\\_TS\\_00042\]](#page-23-3) [\[SWS\\_TS\\_00045\]](#page-24-0) [\[SWS\\_TS\\_00050\]](#page-24-5) [\[SWS\\_TS\\_00051\]](#page-24-6) [\[SWS\\_TS\\_00052\]](#page-24-7) [\[SWS\\_TS\\_00054\]](#page-24-9) [\[SWS\\_TS\\_00056\]](#page-25-2) [\[SWS\\_TS\\_00057\]](#page-25-3) [\[SWS\\_TS\\_00058\]](#page-25-4) [\[SWS\\_TS\\_00071\]](#page-24-11)

[\[SWS\\_TS\\_00120\]](#page-56-4) [\[SWS\\_TS\\_00127\]](#page-54-0) [\[SWS\\_TS\\_00129\]](#page-54-1) [\[SWS\\_TS\\_00131\]](#page-54-2) [\[SWS\\_TS\\_00701\]](#page-27-6) [\[SWS\\_TS\\_01009\]](#page-48-4) [\[SWS\\_TS\\_01052\]](#page-53-2) [\[SWS\\_TS\\_01053\]](#page-55-3) [\[SWS\\_TS\\_01054\]](#page-55-4) [\[SWS\\_TS\\_01055\]](#page-55-5) [\[SWS\\_TS\\_01056\]](#page-56-5) [\[SWS\\_TS\\_01057\]](#page-53-3) [\[SWS\\_TS\\_01058\]](#page-53-4) [\[SWS\\_TS\\_01059\]](#page-54-3) [\[SWS\\_TS\\_01060\]](#page-54-4) [\[SWS\\_TS\\_01113\]](#page-39-2) [\[SWS\\_TS\\_01212\]](#page-44-2) [\[SWS\\_TS\\_01403\]](#page-66-0)

[\[SWS\\_TS\\_01001\]](#page-45-4) [\[SWS\\_TS\\_01002\]](#page-46-0) [\[SWS\\_TS\\_01003\]](#page-46-1) [\[SWS\\_TS\\_01004\]](#page-46-2) [\[SWS\\_TS\\_01005\]](#page-47-2) [\[SWS\\_TS\\_01006\]](#page-47-3) [\[SWS\\_TS\\_01101\]](#page-34-5) [\[SWS\\_TS\\_01102\]](#page-35-0) [\[SWS\\_TS\\_01103\]](#page-35-1) [\[SWS\\_TS\\_01104\]](#page-35-2) [\[SWS\\_TS\\_01105\]](#page-36-2) [\[SWS\\_TS\\_01106\]](#page-36-3) [\[SWS\\_TS\\_01201\]](#page-40-3) [\[SWS\\_TS\\_01202\]](#page-41-0) [\[SWS\\_TS\\_01203\]](#page-41-1) [\[SWS\\_TS\\_01205\]](#page-41-2)

[\[SWS\\_TS\\_00212\]](#page-19-4) [\[SWS\\_TS\\_00213\]](#page-19-2) [\[SWS\\_TS\\_00214\]](#page-19-5) [\[SWS\\_TS\\_00215\]](#page-19-6)

[\[SWS\\_TS\\_01210\]](#page-43-5)

[\[SWS\\_TS\\_01206\]](#page-41-3)

**Requirement Description Satisfied by**

Synchronization shall allow customers to read User Data propagated via the TSP

Synchronization shall allow customers to set User Data propagated via the TSP

Synchronization shall support

Synchronization shall support damping offset correction

Synchronization shall provide interfaces to query the synchronization status

Synchronization shall offer interfaces able to handle std::chrono data types.

Synchronization shall support storage of the Time Base value at shutdown if configured as

15 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-14-6"></span>**[RS\_TS\_00014]** The Implementation of Time

<span id="page-14-5"></span>**[RS\_TS\_00015]** The Implementation of Time

<span id="page-14-0"></span>**[RS\_TS\_00018]** The Implementation of Time

<span id="page-14-2"></span>**[RS\_TS\_00019]** The Implementation of Time

<span id="page-14-3"></span>**[RS\_TS\_00021]** The Implementation of Time

<span id="page-14-4"></span>**[RS\_TS\_00023]** The Implementation of Time

<span id="page-14-1"></span>**[RS\_TS\_00024]** The Implementation of Time

Time Master

modules.

modules.

rate correction

[\[SWS\\_TS\\_01007\]](#page-47-1) [\[SWS\\_TS\\_01107\]](#page-36-1) [\[SWS\\_TS\\_01108\]](#page-37-3) [\[SWS\\_TS\\_01109\]](#page-37-2) [\[SWS\\_TS\\_01110\]](#page-38-4) [\[SWS\\_TS\\_01112\]](#page-38-3) [\[SWS\\_TS\\_01207\]](#page-42-3) [\[SWS\\_TS\\_01208\]](#page-42-2) [\[SWS\\_TS\\_01209\]](#page-43-4) [\[SWS\\_TS\\_01211\]](#page-43-3)

[\[SWS\\_TS\\_00419\]](#page-63-1) [\[SWS\\_TS\\_00421\]](#page-64-3) [\[SWS\\_TS\\_00423\]](#page-64-4) [\[SWS\\_TS\\_01108\]](#page-37-3) [\[SWS\\_TS\\_01110\]](#page-38-4) [\[SWS\\_TS\\_01112\]](#page-38-3) [\[SWS\\_TS\\_01209\]](#page-43-4) [\[SWS\\_TS\\_01211\]](#page-43-3)

[\[SWS\\_TS\\_00420\]](#page-65-5) [\[SWS\\_TS\\_00422\]](#page-65-6) [\[SWS\\_TS\\_00428\]](#page-64-5) [\[SWS\\_TS\\_01000\]](#page-45-5) [\[SWS\\_TS\\_01016\]](#page-51-3) [\[SWS\\_TS\\_01017\]](#page-51-4) [\[SWS\\_TS\\_01100\]](#page-34-6) [\[SWS\\_TS\\_01114\]](#page-39-3) [\[SWS\\_TS\\_01115\]](#page-40-4) [\[SWS\\_TS\\_01200\]](#page-40-5) [\[SWS\\_TS\\_01213\]](#page-44-3) [\[SWS\\_TS\\_01214\]](#page-45-6)

[\[SWS\\_TS\\_01251\]](#page-31-5) [\[SWS\\_TS\\_01260\]](#page-31-6) [\[SWS\\_TS\\_01261\]](#page-31-7) [\[SWS\\_TS\\_01262\]](#page-32-2) [\[SWS\\_TS\\_01263\]](#page-32-3) [\[SWS\\_TS\\_01264\]](#page-33-3)

[\[SWS\\_TS\\_00414\]](#page-56-6) [\[SWS\\_TS\\_00415\]](#page-57-1) [\[SWS\\_TS\\_00416\]](#page-59-1) [\[SWS\\_TS\\_00417\]](#page-62-1) [\[SWS\\_TS\\_00419\]](#page-63-1) [\[SWS\\_TS\\_00420\]](#page-65-5) [\[SWS\\_TS\\_00421\]](#page-64-3) [\[SWS\\_TS\\_00422\]](#page-65-6) [\[SWS\\_TS\\_00423\]](#page-64-4) [\[SWS\\_TS\\_00424\]](#page-29-0) [\[SWS\\_TS\\_00425\]](#page-29-1) [\[SWS\\_TS\\_00426\]](#page-29-2) [\[SWS\\_TS\\_00427\]](#page-30-0) [\[SWS\\_TS\\_00428\]](#page-64-5) [\[SWS\\_TS\\_00703\]](#page-27-7) [\[SWS\\_TS\\_00800\]](#page-28-1) [\[SWS\\_TS\\_00801\]](#page-28-2) [\[SWS\\_TS\\_00803\]](#page-28-3) [\[SWS\\_TS\\_01010\]](#page-48-5) [\[SWS\\_TS\\_01011\]](#page-49-2) [\[SWS\\_TS\\_01012\]](#page-49-3) [\[SWS\\_TS\\_01013\]](#page-50-2) [\[SWS\\_TS\\_01014\]](#page-50-3) [\[SWS\\_TS\\_01015\]](#page-51-5) [\[SWS\\_TS\\_01016\]](#page-51-3) [\[SWS\\_TS\\_01017\]](#page-51-4) [\[SWS\\_TS\\_01018\]](#page-52-2) [\[SWS\\_TS\\_01019\]](#page-52-3) [\[SWS\\_TS\\_01114\]](#page-39-3) [\[SWS\\_TS\\_01115\]](#page-40-4) [\[SWS\\_TS\\_01213\]](#page-44-3) [\[SWS\\_TS\\_01214\]](#page-45-6) [\[SWS\\_TS\\_01400\]](#page-65-7) [\[SWS\\_TS\\_01401\]](#page-66-1) [\[SWS\\_TS\\_01402\]](#page-66-2) [\[SWS\\_TS\\_01403\]](#page-66-0) [\[SWS\\_TS\\_01404\]](#page-67-0) [\[SWS\\_TS\\_01405\]](#page-67-1) [\[SWS\\_TS\\_01406\]](#page-67-2) [\[SWS\\_TS\\_01407\]](#page-68-0) [\[SWS\\_TS\\_01408\]](#page-68-1) [\[SWS\\_TS\\_14140\]](#page-57-2) [\[SWS\\_TS\\_14141\]](#page-57-3) [\[SWS\\_TS\\_14142\]](#page-57-4) [\[SWS\\_TS\\_14150\]](#page-58-0) [\[SWS\\_TS\\_14151\]](#page-58-1) [\[SWS\\_TS\\_14152\]](#page-58-2) [\[SWS\\_TS\\_14153\]](#page-58-3) [\[SWS\\_TS\\_14154\]](#page-59-2) [\[SWS\\_TS\\_14155\]](#page-59-3) [\[SWS\\_TS\\_14156\]](#page-59-4) [\[SWS\\_TS\\_14160\]](#page-60-0) [\[SWS\\_TS\\_14161\]](#page-60-1) [\[SWS\\_TS\\_14162\]](#page-60-2) [\[SWS\\_TS\\_14163\]](#page-60-3) [\[SWS\\_TS\\_14164\]](#page-61-0) [\[SWS\\_TS\\_14165\]](#page-61-1) [\[SWS\\_TS\\_14166\]](#page-61-2) [\[SWS\\_TS\\_14167\]](#page-61-3) [\[SWS\\_TS\\_14170\]](#page-62-2) [\[SWS\\_TS\\_14171\]](#page-62-3) [\[SWS\\_TS\\_14172\]](#page-62-4) [\[SWS\\_TS\\_14173\]](#page-63-2) [\[SWS\\_TS\\_14174\]](#page-63-3)

[\[SWS\\_TS\\_01265\]](#page-33-4)

**Requirement Description Satisfied by**

Synchronization shall provide to the customers a specific API per type of Time Base Resource

Synchronization implementation shall allow the implementation to behave as a (vehicle wide) Time

Synchronization implementation shall allow the implementation to

Synchronization shall use a time format with a resolution of 1 ns

Synchronization shall provide measurement data to the

16 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

behave as a Time Slave

<span id="page-15-3"></span>**[RS\_TS\_00026]** The Implementation of Time

<span id="page-15-4"></span>**[RS\_TS\_00029]** The configuration of the Time

Master

<span id="page-15-2"></span>**[RS\_TS\_00030]** The configuration of the Time

<span id="page-15-1"></span>**[RS\_TS\_00033]** The Implementation of Time

<span id="page-15-0"></span>**[RS\_TS\_00034]** The Implementation of Time

application

<span id="page-16-0"></span>**7 Functional specification**

• Construction Behavior (Initialization)

• Startup Behavior

• Shutdown Behavior

• Normal Operation

• Error Classification

<span id="page-16-1"></span>**7.1 General Overview of TS**

• StbM of the Classic Platform

• The Time posix interface [\[9\]](#page-9-11)

API and their equivalent interface in StbM.

timeLeap (attribute of the TimeBase Status

class)

*Time Synchronization API - AP StbM - CP*

[GetCurrentTime](#page-47-4) StbM\_GetCurrentTime [SetTime](#page-36-4) StbM\_SetGlobalTime updateTime StbM\_UpdateGlobalTime

setUserData StbM\_SetUserData setOffset StbM\_SetOffset getOffset StbM\_GetOffset

getRateDeviation StbM\_GetRateDeviation setRateCorrection StbM\_SetRateCorrection

getTimeBaseStatus StbM\_GetTimeBaseStatus

5

17 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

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

<span id="page-17-4"></span>**[SWS\_TS\_00202]** d[ara::tsync::SynchronizedTimeBaseConsumer::Ge](#page-48-6)[tRateDeviation](#page-48-6) shall return the calculated rate deviation of its TBR against the time source it is synchronized to. In case there is no rate deviation calculated yet, the

**Note:** For more information of how rate deviation is calculated see: [7.3.6](#page-23-0) Time Correc-

Reading the clock's time value is very likely the most commonly performed operation

18 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

needs to be a way, how applications can access this information.

initial rate deviation of 1 shall be returned.c*[\(RS\\_TS\\_00018\)](#page-14-0)*

Every Time Base has to provide a minimum set of functionality, as listed below:

updateCounter (attribute of the TimeBase

This information is accessible via the Status

<span id="page-17-0"></span>**7.1.1 Base functionality of every Time Base**

• creating a snapshot of its parameters

<span id="page-17-1"></span>**7.1.1.1 Time Base Status**

<span id="page-17-2"></span>**7.1.1.2 Rate Deviation**

<span id="page-17-3"></span>**7.1.1.3 Clock Time Value**

by the applications interacting with TS.

Resource), etc.

tion.

• offer possibility to obtain the current timestamp

behavior of these core methods are given in chapter [8.](#page-31-0)

Status class)

flags

To ensure type safe handling of time values, the timepoint is provided as std::chrono

More detailed information on how this is implemented is given in the further chapters

Time Synchronization defines a set of status flags that are used to express specific status conditions of a TBR. Status flags can be queried by an application through a [ara::tsync::SynchronizedTimeBaseConsumer::GetTimeWithStatus](#page-48-7).

• [kNotSynchronizedUntilStartup](#page-34-7): Indicates whether a synchronization of a

• [kTimeOut](#page-34-8): Indicates whether a synchronization of a time base to its correspond-

• [kSynchronized](#page-34-9): Indicates if the time base of the corresponding TBR has been

• [kSynchToGateway](#page-34-10): Indicates if the corresponding TBR updates are based on

The status if a leap jump happend since the last status request through a [GetTime-](#page-48-7)

• [kTimeLeapFuture](#page-33-7): Indicates if there has been a jump in time to the future.

Time Synchronization mechanisms and protocols (i.e. [\[10\]](#page-9-12) are out of the Scope of this

This chapter describes the necessary initializations, which are performed by the entity that has control over the Time Base Resources, in order to prepare the TS module for

19 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

• [kTimeLeapPast](#page-33-8): Indicates if there has been a jump in time to the past.

time base to its corresponding TBR happend until start-up (initial state)

successfully synchronized at least once against its time source.

Synchronization status [GetSynchronizationStatus](#page-55-6) includes:

a Time Gateway below the Global Time Master.

• [kTimeLeapNone](#page-33-6): Indicates that no leap jump happend

document, for protocol specification please refer to the PRS (see [\[1\]](#page-9-3)).

[WithStatus](#page-48-7) could be retrieved via [GetLeapJump:](#page-55-7)

<span id="page-18-1"></span>**7.1.3 Time Synchronization and Protocols**

<span id="page-18-2"></span>**7.2 Functional cluster life cycle**

<span id="page-18-3"></span>**7.2.1 Startup**

structure.

and in chapter [8.](#page-31-0)

<span id="page-18-0"></span>**7.1.2 Status Flags of TBRs**

ing TBR is lost or delayed.

normal operation. After its initialization, the module is expected to provide all synchro-

<span id="page-19-2"></span>**[SWS\_TS\_00213]**{DRAFT} dFor each TBR configured as Time Master for which storage to persistent memory is activated, i.e. a '[TimeBaseProvider-](#page-69-1)[ToPersistencyMapping](#page-69-1).[timeBaseProvider](#page-69-2)' is present, the value of Global Time shall be restored from persistent memory such that the value of [backupTimestamp](#page-7-2) is used to initialize the Time Base. Immediately after successfully loading the stored [backupTimestamp](#page-7-2), the Time Master shall store a new backupTimestamp (= loaded(old)backupT imestamp + [TimeBaseProviderToPersistencyMapping](#page-69-1).[cyclicBackupInterval](#page-69-3))c*[\(RS\\_-](#page-14-1)*

<span id="page-19-5"></span>**[SWS\_TS\_00214]**{DRAFT} dIn case the restore from persistent memory is not suc-

<span id="page-19-6"></span>**[SWS\_TS\_00215]**{DRAFT} dFor each TBR configured as Time Slave, [Clock Update](#page-7-3)

When the system starts up, the TBRs have to be set to known default values so that

<span id="page-19-3"></span>**[SWS\_TS\_00007]**{DRAFT} dCharacteristics of Time Base Resources shall be initial-

<span id="page-19-4"></span>**[SWS\_TS\_00212]**{DRAFT} dFor each TBR configured as Time Master for which storage to persistent memory is activated, i.e a '[TimeBaseProviderToPersisten](#page-69-1)[cyMapping](#page-69-1).[timeBaseProvider](#page-69-2)' is present, first the current value of the Global Time shall be read every '[TimeBaseProviderToPersistencyMapping](#page-69-1).[cyclicBack](#page-69-3)[upInterval](#page-69-3)'. Then the value of the '[TimeBaseProviderToPersistencyMap](#page-69-1)[ping](#page-69-1).[cyclicBackupInterval](#page-69-3)' itself shall be added and this check-pointed value of the Global Time shall then be stored into persistent memory '[TimeBaseProvider-](#page-69-1)[ToPersistencyMapping](#page-69-1).[timeBaseProvider](#page-69-2)' (see [\[11\]](#page-9-13)) as [backupTimestamp](#page-7-2) if persistent storage is required. The initial value of [backupTimestamp](#page-7-2) shall be set to

20 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

cessful, the Time Base shall start with zero.c*[\(RS\\_TS\\_00024\)](#page-14-1)*

[Counter](#page-7-3) shall be initialized with zero.c*[\(RS\\_TS\\_00024\)](#page-14-1)*

• Active Status Flags shall be invalidated.

• Time Leap information shall be reset.

• The User Data is to be deleted.

nized time services to the applications.

*[TS\\_00024,](#page-14-1) [RS\\_TS\\_00004\)](#page-13-1)*

<span id="page-19-0"></span>**7.2.1.1 Default values**

ized as follows:

c*[\(RS\\_TS\\_00009\)](#page-13-2)*

<span id="page-19-1"></span>**7.2.2 Shutdown**

0.

their behavior is well defined.

Upon a graceful shutdown the Global Time shall be stored without applying another '[TimeBaseProviderToPersistencyMapping](#page-69-1).[cyclicBackupInterval](#page-69-3)'

**Note:** Regardless of the exact shutdown event, the last stored value of [backupTi-](#page-7-2)

A Global Time network consists of a Time Master and at least one Time Slave. For each Time Domain, the Time Master is distributing the Global Time Base to the connected Time Slaves via Time Synchronization messages. The Time Slave corrects the received Global Time Base taking into account the Time Stamp at the transmitter side

The local time of a Slave Time Base will be maintained autonomously and updated

**Figure 7.1: Global Time Base Distribution.**

21 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

whenever a new time value is received from its associated Master Time Base.

[mestamp](#page-7-2) will be restored during the next startup (see [7.2.1\)](#page-18-3).

as back-off.c*[\(RS\\_TS\\_00024\)](#page-14-1)*

<span id="page-20-0"></span>**7.3 Normal Operation**

and the own generated receiver Time Stamp.

<span id="page-20-1"></span>**7.3.1 Introduction**

<span id="page-21-0"></span>**7.3.1.1 Time Base Manifestations**

<span id="page-21-1"></span>**7.3.2 Roles of the Time Base Resources**

<span id="page-21-2"></span>**7.3.2.1 Global Time Master**

<span id="page-21-4"></span>**7.3.3 Time Base Resources**

[dUntilStartup](#page-34-7)).c*[\(RS\\_TS\\_00009\)](#page-13-2)*

<span id="page-21-5"></span>**7.3.3.1 Slave Time Bases**

*[00009\)](#page-13-2)*

*[\(RS\\_TS\\_00009\)](#page-13-2)*

<span id="page-21-3"></span>**7.3.2.2 Time Slave**

Offset Time Bases.

From the Time Domain point of view, Time Bases are classified in Synchronized and

The number of Synchronized Time Bases and Offset Time Bases is not limited by the TS functionality, but by the functional needs of the system to be fulfilled (i.e. the TS does not define a limit of Offset/Synchronized Time Bases identifiers in the system).

A TBR can act as a Global Time Master, in which case it is the system wide origin for

In the role of a Time Slave, the TBR updates its internally-maintained local time to a value of a Global Time Base, which is provided by the corresponding TSP module.

<span id="page-21-7"></span>**[SWS\_TS\_00139]** dMonitoring of time leaps to the future shall only be enabled, if a [timeLeapFutureThreshold](#page-72-0) is other than zero and [ara::tsync::Syn](#page-34-11)[chronizationStatus](#page-34-11) unequal to [kNotSynchronizedUntilStartup](#page-34-7).c*[\(RS\\_TS\\_-](#page-13-2)*

<span id="page-21-8"></span>**[SWS\_TS\_00140]** dMonitoring of time leaps to the past shall only be enabled, if a [timeLeapPastThreshold](#page-72-1) is other than zero and [ara::tsync::Synchroniza](#page-34-11)[tionStatus](#page-34-11) unequal to [kNotSynchronizedUntilStartup](#page-34-7).c*[\(RS\\_TS\\_00009\)](#page-13-2)*

<span id="page-21-9"></span>**[SWS\_TS\_00141]** dA check for time leaps shall be performed on every successful synchronization with the master clock, but only after the clock has been synchronized once ([ara::tsync::SynchronizationStatus](#page-34-11) unequal to [kNotSynchronize-](#page-34-7)

<span id="page-21-6"></span>**[SWS\_TS\_00027]** dIf the adjustment made by the resynchronization exceeded the specified threshold values, the corresponding [ara::tsync::LeapJump](#page-33-9) status shall be set to [kTimeLeapNone](#page-33-6) if no leap jump occurred. [kTimeLeapFuture](#page-33-7): if jump occured in time to the future greater than [timeLeapFutureThreshold](#page-72-0). [kTimeLeap-](#page-33-8)[Past](#page-33-8): if jump occured in time to the past greater than [timeLeapPastThreshold](#page-72-1).c

22 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

a given time value that is then distributed via the network to the Time Slaves.

<span id="page-22-7"></span>**[SWS\_TS\_00064]**{DRAFT} dThe initial value of [ara::tsync::LeapJump](#page-33-9) shall be

<span id="page-22-3"></span>**[SWS\_TS\_00028]** dActive Time Leap Status [ara::tsync::LeapJump](#page-33-9) shall be set to [kTimeLeapNone](#page-33-6), if a consecutive number [timeLeapHealingCounter](#page-72-2) of synchronizations were all below the Time Leap Future and Past Thresholds.c*[\(RS\\_TS\\_00009\)](#page-13-2)*

<span id="page-22-4"></span>**[SWS\_TS\_00030]** dEach instance of [ara::tsync::SynchronizedTimeBaseCon](#page-45-7)[sumer](#page-45-7) shall independently monitor for a synchronization timeout by measuring the time since that last update and a specified timeout duration in [syncLossTimeout](#page-71-0).c*[\(RS\\_-](#page-13-2)*

<span id="page-22-5"></span>**[SWS\_TS\_00032]** dIn case of a monitored timeout (refer [\[SWS\\_TS\\_00030\]](#page-22-4)) the [ara:-](#page-34-11) [:tsync::SynchronizationStatus](#page-34-11) shall be set to [kTimeOut](#page-34-8).c*[\(RS\\_TS\\_00009\)](#page-13-2)*

<span id="page-22-2"></span>**[SWS\_TS\_00011]** dIf the update of the Time Base is successful and SYNC\_TO\_GATEWAY bit is set, the [ara::tsync::SynchronizationStatus](#page-34-11)

<span id="page-22-6"></span>**[SWS\_TS\_00033]** dIf the update of the Time Base is successful and the SYNC\_TO\_GATEWAY bit is NOT set, the [ara::tsync::SynchronizationSta-](#page-34-11)

All TSP Modules are working independently of the TS regarding the handling of the bus-specific Time Synchronization protocol (i.e. autonomous transmission of Timesync

Time information is passed from a TSP to the TBR. Implementation details as well as the interaction of such a TSP with the TBR are outside of the scope of this specifica-

User Data is part of each Time Base. User Data is set by the Global Time Master of

User Data can be used to characterize the Time Base, e.g., regarding the quality of the

User Data consists of a vector of bytes. Due to the frame format of various Timesync messages it might not be possible to transmit the complete vector on every bus system. It is the responsibility of the system designer to use only those User Data bytes in the

23 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

each Time Base and distributed as part of the Timesync messages.

underlying clock source or regarding the progress of time.

vector that can be distributed inside the vehicle network.

[kTimeLeapNone](#page-33-6).c*[\(RS\\_TS\\_00009\)](#page-13-2)*

shall be set to [kSynchToGateway](#page-34-10).c*[\(RS\\_TS\\_00009\)](#page-13-2)*

[tus](#page-34-11) shall be set to [kSynchronized](#page-34-9).c*[\(RS\\_TS\\_00009\)](#page-13-2)*

<span id="page-22-0"></span>**7.3.4 Immediate Time Synchronization**

tion(for protocol specification please refer to [\[1\]](#page-9-3)).

messages on the bus).

<span id="page-22-1"></span>**7.3.5 User Data**

*[TS\\_00009\)](#page-13-2)*

TS provides the ability for Time Slaves to perform Rate and Offset Correction of the

For Global Time Masters, the TS provides the ability to perform Rate Correction of their

Rate Correction detects and eliminates rate deviations of local instances of Time Bases and of Offset Time Bases. Rate Correction determines the rate deviation in the scope of a measurement. This rate deviation is used as correction factor which the TBR uses to correct the Time Base's time whenever it is read (e.g. in the scope of [ara::-](#page-47-4)

<span id="page-23-2"></span>**[SWS\_TS\_00041]**{DRAFT} dThe TBR shall perform Rate Correction measurements to determine its rate deviation if [ara::tsync::SynchronizationStatus](#page-34-11) is set to

<span id="page-23-3"></span>**[SWS\_TS\_00042]**{DRAFT} dThe TBR shall perform Rate Correction measurements continuously. The end of a measurement marks the start of the next measurement.

The start and end of measurements is always triggered by (and aligned to) the reception of time values for Synchronized or Offset Time Bases.c*[\(RS\\_TS\\_00002,](#page-13-3) [RS\\_TS\\_-](#page-13-4)*

**Figure 7.2: Visualization of two parallel measurements.**

<span id="page-23-4"></span>**[SWS\_TS\_00043]**{DRAFT} dDuring runtime, the Synchronized TBR shall determine the timespan of a Rate Correction measurement on the basis of clock ara::core:-

<span id="page-23-5"></span>**[SWS\_TS\_00044]**{DRAFT} dThe TBR shall perform as many simultaneous Rate Correction measurements as configured by the parameter '[TimeSyncCorrection](#page-69-4)[.](#page-69-5)

24 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

[rateCorrectionsPerMeasurementDuration](#page-69-5)'.c*[\(RS\\_TS\\_00018\)](#page-14-0)*

Synchronized TBR and Rate Correction of an Offset Time Base.

Time correction can be configured individually for each Time Base.

[tsync::SynchronizedTimeBaseConsumer::GetCurrentTime](#page-47-4)).

<span id="page-23-1"></span>**7.3.6.1 Rate Correction for Time Slaves**

[kSynchronized](#page-34-9).c*[\(RS\\_TS\\_00002,](#page-13-3) [RS\\_TS\\_00018\)](#page-14-0)*

*[00007,](#page-13-4) [RS\\_TS\\_00018,](#page-14-0) [RS\\_TS\\_00019\)](#page-14-2)*

:SteadyClock.c*[\(RS\\_TS\\_00018\)](#page-14-0)*

<span id="page-23-0"></span>**7.3.6 Time Correction**

Time Base(s).

<span id="page-24-0"></span>**[SWS\_TS\_00045]**{DRAFT} dSimultaneous Rate Correction measurements shall be started with a defined offset (ton) to yield Rate Corrections evenly distributed over the measurement duration. The value will be calculated according to the following formula: to<sup>n</sup> = n \* (rateDeviationMeasurementDuration / rateCorrection-PerMeasurementDuration) (where 'n' is the zero-based index of the current

<span id="page-24-1"></span>**[SWS\_TS\_00046]**{DRAFT} dAt the start of a Rate Correction measurement, the Synchronized TBR shall take the time-snapshots TGStart and TOStart in the scope of

<span id="page-24-2"></span>**[SWS\_TS\_00047]**{DRAFT} dAt the start of a Rate correction measurement, the Offset TBR, shall take the following time-snapshots in the scope of TSP:c*[\(RS\\_TS\\_00018\)](#page-14-0)*

<span id="page-24-3"></span>**[SWS\_TS\_00048]**{DRAFT} dAt the end of the Rate Correction measurement, the Synchronized TBR shall take the time-snapshots TGStop and TVStop in the scope TSP.c

<span id="page-24-4"></span>**[SWS\_TS\_00049]**{DRAFT} dAt the end of the Rate Correction measurement, the Offset TBR shall take the following time-snapshots in the scope TSP:c*[\(RS\\_TS\\_00018\)](#page-14-0)*

<span id="page-24-5"></span>**[SWS\_TS\_00050]**{DRAFT} dAt the end of a Rate Correction measurement, the Synchronized TBR shall calculate the resulting correction rate (rrc) according to the follow-

**Note:** To determine the resulting rate deviation the value 1 has to be subtracted from

<span id="page-24-6"></span>**[SWS\_TS\_00051]**{DRAFT} dThe last rrc value has to be used until a new value is

<span id="page-24-7"></span>**[SWS\_TS\_00052]**{DRAFT} dOffset TBRs shall not perform yet another rate correction, because this is done by the underlying TBR already.c*[\(RS\\_TS\\_00018,](#page-14-0) [RS\\_TS\\_00019\)](#page-14-2)*

<span id="page-24-8"></span>**[SWS\_TS\_00053]**{DRAFT} dOn invocation of [ara::tsync::SynchronizedTime-](#page-48-6)[BaseConsumer::GetRateDeviation](#page-48-6) the TBR shall return the calculated rate devi-

<span id="page-24-10"></span>**[SWS\_TS\_00070]**{DRAFT} dIf no rate deviation rrc has yet been calculated, [ara:-](#page-48-6) [:tsync::SynchronizedTimeBaseConsumer::GetRateDeviation](#page-48-6) shall return

<span id="page-24-9"></span>**[SWS\_TS\_00054]**{DRAFT} dIf a valid correction rate (rrc) has been calculated, the Synchronized TBR shall apply a Rate Correction.c*[\(RS\\_TS\\_00018,](#page-14-0) [RS\\_TS\\_00019\)](#page-14-2)*

<span id="page-24-11"></span>**[SWS\_TS\_00071]**{DRAFT} dIf a valid correction rate (roc) has been calculated, the

25 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Offset TBR shall apply a Rate Correction.c*[\(RS\\_TS\\_00018,](#page-14-0) [RS\\_TS\\_00019\)](#page-14-2)*

rrc = (TGStop - TGStart) / (TVStop- TVStart)c*[\(RS\\_TS\\_00018,](#page-14-0) [RS\\_TS\\_00019\)](#page-14-2)*

measurement)c*[\(RS\\_TS\\_00018,](#page-14-0) [RS\\_TS\\_00019\)](#page-14-2)*

calculated.c*[\(RS\\_TS\\_00018,](#page-14-0) [RS\\_TS\\_00019\)](#page-14-2)*

ation (i.e. rrc-1).c*[\(RS\\_TS\\_00018\)](#page-14-0)*

0.0.c*[\(RS\\_TS\\_00018\)](#page-14-0)*

TSP.c*[\(RS\\_TS\\_00018\)](#page-14-0)*

• [TSStart](#page-7-4)

• [TOStart](#page-7-5)

*[\(RS\\_TS\\_00018\)](#page-14-0)*

ing formula:

rrc.

<span id="page-25-0"></span>**7.3.6.2 Offset Correction for Time Consumer**

the TLSync and TVSync.c*[\(RS\\_TS\\_00013\)](#page-13-5)*

roc = (TG - TLSync) / (TCorrInt) + 1

TL = TLSync + (rrc \* [\(TV](#page-8-3) - TVSync) \* roc )

c*[\(RS\\_TS\\_00013,](#page-13-5) [RS\\_TS\\_00019\)](#page-14-2)*

c*[\(RS\\_TS\\_00013,](#page-13-5) [RS\\_TS\\_00019\)](#page-14-2)*

following formula:

scope of TSP.

following formula:

instance of the Time Base.

**Note:**

**Note:**

Offset Correction eliminates time offsets of local instances of Synchronized Time Bases. This correction takes place whenever the current time is read (e.g. in the scope of [ara::tsync::SynchronizedTimeBaseConsumer::GetCurrentTime](#page-47-4)). The offset is measured when the local instance of the Time Base is synchronized in the

<span id="page-25-1"></span>**[SWS\_TS\_00055]**{DRAFT} dFor Synchronized TBRs, it shall be measured the offset between its local instance of the Time Base and the Global Time Base whenever the Time Base is synchronized in the scope of the function TSP by taking a snapshot of

<span id="page-25-2"></span>**[SWS\_TS\_00056]**{DRAFT} dIf the absolute value of the time offset between Global Time Base and local instance of the Time Base (abs(TG - TLSync)) is equal or greater than '[TimeSyncCorrection](#page-69-4).[offsetCorrectionJumpThreshold](#page-69-6)', the TBR shall calculate the corrected time (TL) of its local instance of the Time Base according to the

This correction will be done whenever the time is read in the scope of e.g. the function

This correction will be done when the TBR needs to determine the time of the local

<span id="page-25-3"></span>**[SWS\_TS\_00057]**{DRAFT} dThe TBR shall correct absolute time offsets between the Global Time Base and the local instance of the Time Base (abs(TG - TLSync)), which are smaller than the value given by '[TimeSyncCorrection](#page-69-4).[offsetCorrection-](#page-69-6)[JumpThreshold](#page-69-6)' by temporarily applying an additional rate (roc) to rrc. This rate shall be used for the duration defined by parameter '[TimeSyncCorrection](#page-69-4).[offsetCor](#page-69-7)[rectionAdaptionInterval](#page-69-7)'. roc is calculated according to the following formula:

<span id="page-25-4"></span>**[SWS\_TS\_00058]**{DRAFT} dIf the absolute time offset between Global Time Base and local instance of the Time Base (abs([TG](#page-7-6) - TLSync)) is smaller than '[TimeSync-](#page-69-4)[Correction](#page-69-4).[offsetCorrectionJumpThreshold](#page-69-6)', the TBR shall calculate the corrected time (TL) of its local instance of the Time Base **within** the period of ['](#page-69-4) [TimeSyncCorrection](#page-69-4).[offsetCorrectionAdaptionInterval](#page-69-7)' according to the

26 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

[ara::tsync::SynchronizedTimeBaseConsumer::GetCurrentTime](#page-47-4).

TL = [TG](#page-7-6) + [\(TV](#page-8-3) - TVSync) \* rrcc*[\(RS\\_TS\\_00013,](#page-13-5) [RS\\_TS\\_00019\)](#page-14-2)*

This correction will be done whenever the time is read in the scope of e.g. the function

This correction will be done when the TBR needs to determine the time of the local

<span id="page-26-1"></span>**[SWS\_TS\_00059]**{DRAFT} dIf the absolute time offset between the Global Time Base and the local instance of the Time Base (abs(TG - TL)) is smaller than [TimeSyncCorrection](#page-69-4).[offsetCorrectionJumpThreshold](#page-69-6), the TBR shall calculate the corrected time (TL) of its local instance of the Time Base **after** the period of [TimeSyncCorrection](#page-69-4).[offsetCorrectionAdaptionInterval](#page-69-7) as specified in

<span id="page-26-2"></span>**[SWS\_TS\_00060]**{DRAFT} dIf [TimeSyncCorrection](#page-69-4).[offsetCorrection-](#page-69-6)[JumpThreshold](#page-69-6) is set to 0, Offset Correction shall be performed by Jump Correction

Rate correction in Global Time Masters can be applied to Synchronized and Offset

Rate correction is applied by setting a correction factor which the TBR uses to correct the Time Base's time whenever it is transmitted over the network. This happens

<span id="page-26-3"></span>**[SWS\_TS\_00061]**{DRAFT} dIf '[TimeSyncCorrection](#page-69-4).[allowProviderRateCor](#page-69-8)[rection](#page-69-8)' equals *true*, an invocation of [ara::tsync::SynchronizedTimeBase-](#page-38-6)[Provider::SetRateCorrection](#page-38-6) shall set the rate correction value. Otherwise [ara::tsync::SynchronizedTimeBaseProvider::SetRateCorrection](#page-38-6) shall

<span id="page-26-4"></span>**[SWS\_TS\_00062]**{DRAFT} dThe TBR shall apply rate correction, if [allowProvider-](#page-69-8)[RateCorrection](#page-69-8) equals TRUE and a valid rate correction value has been set by [ara::tsync::SynchronizedTimeBaseProvider::SetRateCorrection](#page-38-6).c

<span id="page-26-5"></span>**[SWS\_TS\_00063]**{DRAFT} dIf the absolute value of the rate correction parameter rateCorrection, which is passed to SetRateCorrection(), is greater than MasterRateDeviationMax, SetRateCorrection() shall set the actually applied rate correction value to either (MasterRateDeviationMax) or (- MasterRateDeviationMax)(depending on sign of rateCorrection).c*[\(RS\\_TS\\_-](#page-14-0)*

**Note:** The actual applied resulting rate will be the passed deviation value + 1. If aligning the rate of one Time Base to the rate of another one, it is possible to use [ara::](#page-38-7) [tsync::SynchronizedTimeBaseProvider::GetRateDeviation](#page-38-7) and pass the

27 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

[ara::tsync::SynchronizedTimeBaseConsumer::GetCurrentTime](#page-47-4).

**Note:**

**Note:**

instance of the Time Base.

only.c*[\(RS\\_TS\\_00013\)](#page-13-5)*

Time Bases Resources.

*[\(RS\\_TS\\_00018\)](#page-14-0)*

*[00018\)](#page-14-0)*

[\[SWS\\_TS\\_00056\]](#page-25-2)c*[\(RS\\_TS\\_00013\)](#page-13-5)*

<span id="page-26-0"></span>**7.3.6.3 Rate Correction for Global Time Masters**

independent of the rate correction done by the slave.

do nothing and return the error kLimitsExceededc*[\(RS\\_TS\\_00018\)](#page-14-0)*

value as argument to [ara::tsync::SynchronizedTimeBaseProvider::Se-](#page-38-6)

The Application might request to be notified of dedicated events for a specific TBR.

A change in the StatusFlags of the [ara::tsync::SynchronizedTimeBaseStatus](#page-53-5)

<span id="page-27-6"></span>**[SWS\_TS\_00701]** dA registered notifier via [ara::tsync::SynchronizedTime-](#page-48-8)[BaseConsumer::RegisterStatusChangeNotifier](#page-48-8) shall be invoked, if one of the following content is changed: [ara::tsync::SynchronizationStatus](#page-34-11), [ara::-](#page-33-9)

A change in the StatusFlags of the [ara::tsync::SynchronizationStatus](#page-34-11) (e.g.

<span id="page-27-5"></span>**[SWS\_TS\_00702]** dA registered notifier via [ara::tsync::SynchronizedTime-](#page-49-4)[BaseConsumer::RegisterSynchronizationStateChangeNotifier](#page-49-4) shall be invoked, if [ara::tsync::SynchronizationStatus](#page-34-11) is changed.c*[\(RS\\_TS\\_00009\)](#page-13-2)*

<span id="page-27-7"></span>**[SWS\_TS\_00703]** dA registered notifier via [ara::tsync::SynchronizedTime-](#page-50-4)[BaseConsumer::RegisterTimeLeapNotifier](#page-50-4) shall be invoked, if [ara::-](#page-33-9)

To verify the precision of each Local Time Base compared to the Global Time Base a recording mechanism shall be optionally supported for Time Slaves and Time Gateways. In principle, a snapshot is taken of all required data at the point in time, where a synchronization event takes place. Access is provided to those values by an actively pushed API function on each successful assembled data block. An Off-Board Tester collects each block and calculates the precision afterwards and maintains a history of

28 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

[tRateCorrection](#page-38-6).

can be notified.

<span id="page-27-0"></span>**7.3.7 Notifications of Time Base Consumer**

[tsync::LeapJump](#page-33-9) or the user data.c*[\(RS\\_TS\\_00021\)](#page-14-3)*

<span id="page-27-2"></span>**7.3.7.2 Synchronization status notification**

if the timebase is in Timeout) can be notified.

[tsync::LeapJump](#page-33-9) is changed.c*[\(RS\\_TS\\_00034\)](#page-15-0)*

<span id="page-27-4"></span>**7.3.8 Global Time Precision Measurement Support**

<span id="page-27-3"></span>**7.3.7.3 LeapJump notification**

A leap jump can be notified.

<span id="page-27-1"></span>**7.3.7.1 Status flags notification**

recorded blocks and their elements accordingly. How and by which protocol the data

<span id="page-28-3"></span>**[SWS\_TS\_00803]**{DRAFT} dA registration via [ara::tsync::SynchronizedTime-](#page-52-4)[BaseConsumer::RegisterTimePrecisionMeasurementNotifier](#page-52-4) shall only be possible for Synchronized Time Bases and Offset Time Bases, for which [isSys-](#page-71-1)

<span id="page-28-1"></span>**[SWS\_TS\_00800]** dFor Synchronized Time Bases, a registered TimePrecisionMeasurement notifier (via [ara::tsync::SynchronizedTimeBaseConsumer::Reg](#page-52-4)[isterTimePrecisionMeasurementNotifier](#page-52-4)) shall write the block elements

to the related measurement recording table after updating the Main Time Tuple (i.e., after updating the Local Time Base by the Global Time Base). GlbSeconds, Glb-NanoSeconds are the elements of the Global Time part of the Received Time Tuple (i.e., TGRx); VirtualLocalTimeLow is the nanosecondsLo element of the Virtual Local

<span id="page-28-2"></span>**[SWS\_TS\_00801]** dFor Offset Time Bases, a registered TimePrecisionMeasurement notifier (via [ara::tsync::SynchronizedTimeBaseConsumer::Regis](#page-52-4)[terTimePrecisionMeasurementNotifier](#page-52-4)) shall only write the block elements GlbSeconds, GlbNanoSeconds and TimeBaseStatus to the related measurement

A Time Slave collects information on the time synchronization process, to predict e.g. the Sync Ingress based on its local instance of Global Time and check whether Master and Slave agree upon the current time. The prediction itself will be locally analyzed by a separate Adaptive Application to detect any existing impairments. Furthermore, information on the time synchronization process from Time Masters and Slaves is also shared with a Validator Adaptive Application which may run anywhere in the network,

29 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Time part of the Received Time Tuple (i.e., TVRx).c*[\(RS\\_TS\\_00034\)](#page-15-0)*

Figure [7.3](#page-29-3) outlines the basic concept of the Time Validation feature.

<span id="page-28-0"></span>**7.3.9 Global Time Validation Measurement Support**

will be transferred to the Off-Board Tester will be specified by the Application.

[temWideGlobalTimeMaster](#page-71-1) is set to FALSE.c*[\(RS\\_TS\\_00034\)](#page-15-0)*

• [glbSeconds](#page-66-3)

• [glbNanoSeconds](#page-66-4)

• [timeBaseStatus](#page-66-5)

• [rateDeviation](#page-67-4)

• [locNanoSeconds](#page-68-2)

recording table.c*[\(RS\\_TS\\_00034\)](#page-15-0)*

e.g. on the owner of Global Time.

• [locSeconds](#page-67-5)

• [pathDelay](#page-68-3)

• [virtualLocalTimeLow](#page-67-3)

Responder/Master Initiator/Slave Slave Application

Follow\_Up message

Pdelay\_Resp\_Follow\_Up SetPdelayInitiatorData SetPdelayResponderData

pDelayRequest pDelayResponse User defined Feedback Message

Sync message

The Validator uses the information on the time synchronization process received from the Time Master and Time Slave Entities via a user defined feedback channel to reconstruct the whole synchronization process and check that a coherent time base is

The Time Validation feature only provides API to the Adaptive Application. The feedback channel and the actual validation performed by the respective Adaptive Application is not standardized in AUTOSAR. It is done in a user defined way on application

SetMasterTimingData

<span id="page-29-3"></span>**Figure 7.3: Time Validation mechanism**

For an optional validation of the Timesync and Pdelay mechanisms, the Time Synchro-

<span id="page-29-0"></span>**[SWS\_TS\_00424]**{DRAFT} dEverytime a Follow\_Up message is received, all parameters defined by [ara::tsync::TimeSlaveMeasurementType](#page-57-5) shall be updated and the function [ara::tsync::ConsumerTimeBaseValidationNotifi-](#page-65-8)

<span id="page-29-1"></span>**[SWS\_TS\_00425]**{DRAFT} dEverytime a Sync message is transmitted, all parameters defined by [ara::tsync::TimeMasterMeasurementType](#page-56-7) shall be updated and the function [ara::tsync::ProviderTimeBaseValidationNotification::-](#page-64-6)

<span id="page-29-2"></span>**[SWS\_TS\_00426]**{DRAFT} dAfter the current Pdelay measurement is finished, i.e., upon reception of the Pdelay\_Resp\_Follow\_Up message, all parameters defined by [ara::tsync::PdelayInitiatorMeasurementType](#page-59-5) shall be updated and

30 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

nization functional cluster provides the following functionality.

[SetMasterTimingData](#page-64-6) shall be invoked.c*[\(RS\\_TS\\_00034\)](#page-15-0)*

[cation::SetSlaveTimingData](#page-65-8) shall be invoked.c*[\(RS\\_TS\\_00034\)](#page-15-0)*

established among all peers.

Master Application

/ Valdiator

level.

AUTOSAR AP R22-11

SetSlaveTimingData

the function [ara::tsync::ConsumerTimeBaseValidationNotification::-](#page-65-9)

<span id="page-30-0"></span>**[SWS\_TS\_00427]**{DRAFT} dAfter the current Pdelay measurement is finished, i.e., upon transmission of the Pdelay\_Resp\_Follow\_Up, all parameters defined by [ara::tsync::PdelayResponderMeasurementType](#page-62-5) shall be updated and the function [ara::tsync::ProviderTimeBaseValidationNotification::-](#page-64-7)

**Note:** Please note that there is a decoupling between reception and transmission of

31 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

the respective PTP event messages and the forwarding of measurement data.

[SetPdelayInitiatorData](#page-65-9) shall be invoked.c*[\(RS\\_TS\\_00034\)](#page-15-0)*

[SetPdelayResponderData](#page-64-7) shall be invoked.c*[\(RS\\_TS\\_00034\)](#page-15-0)*

<span id="page-31-0"></span>**8 API specification**

<span id="page-31-5"></span>**[SWS\_TS\_01251]**{DRAFT} d

*Kind:* type alias *Symbol:* Timestamp

<span id="page-31-3"></span>**8.1.2 TimeBase struct**

<span id="page-31-6"></span>**[SWS\_TS\_01260]**{DRAFT} d

<span id="page-31-7"></span>**[SWS\_TS\_01261]**{DRAFT} d

*Kind:* type alias *Symbol:* rep

*Derived from:* std::int64\_t

*Scope:* [struct ara::tsync::TimeBase](#page-31-8)

*Scope:* namespace ara::tsync

*Header file:* #include "ara/tsync/timestamp.h" *Description:* The class TimeBase is a pseudo-clock.

*Kind:* struct *Symbol:* TimeBase

<span id="page-31-4"></span>**8.1.2.1 rep**

<span id="page-31-2"></span>**8.1.1 Timestamp**

<span id="page-31-1"></span>**8.1 API Common Data Types**

*Scope:* namespace ara::tsync

*Header file:* #include "ara/tsync/timestamp.h"

c*[\(RS\\_AP\\_00130,](#page-13-6) [RS\\_TS\\_00033,](#page-15-1) [RS\\_TS\\_00005\)](#page-13-7)*

*Syntax:* struct ara::tsync::TimeBase {...};

c*[\(RS\\_AP\\_00130,](#page-13-6) [RS\\_TS\\_00033,](#page-15-1) [RS\\_TS\\_00005\)](#page-13-7)*

not-yet-specified timeBaseResource.

*Syntax:* using ara::tsync::TimeBase::rep = std::int64\_t;

5

32 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Derived from:* std::chrono::time\_point<TimeBase, std::chrono::nanoseconds>

<span id="page-31-9"></span>std::chrono::nanoseconds>;

*Description:* Standard timestamp type as alias of a generic time\_point .

*Syntax:* using ara::tsync::Timestamp = std::chrono::time\_point<TimeBase,

<span id="page-31-8"></span>The class TimeBase is a pseudo-clock that is used as the first template argument to std::chrono::time\_point to indicate that the time point represents local time with respect of a

4

*Description:* required type declaration to fullfill the C++ Clock requirements representing the number of ticks

*Description:* required type declaration to fullfill the C++ Clock requirements representing the tick period of

*Syntax:* using ara::tsync::TimeBase::duration = std::chrono::duration<rep,

*Description:* required type declaration to fullfill the C++ Clock requirements used to measure the time since

33 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Header file:* #include "ara/tsync/timestamp.h"

<span id="page-32-0"></span>**8.1.2.2 period**

<span id="page-32-1"></span>**8.1.2.3 duration**

<span id="page-32-2"></span>**[SWS\_TS\_01262]**{DRAFT} d

*Kind:* type alias *Symbol:* period

*Derived from:* std::nano

<span id="page-32-3"></span>**[SWS\_TS\_01263]**{DRAFT} d

*Kind:* type alias *Symbol:* duration

*Scope:* [struct ara::tsync::TimeBase](#page-31-8) *Derived from:* std::chrono::duration<rep, period>

period>; *Header file:* #include "ara/tsync/timestamp.h"

c*[\(RS\\_AP\\_00130,](#page-13-6) [RS\\_TS\\_00033,](#page-15-1) [RS\\_TS\\_00005\)](#page-13-7)*

epoch

*Scope:* [struct ara::tsync::TimeBase](#page-31-8)

*Header file:* #include "ara/tsync/timestamp.h"

the duration

c*[\(RS\\_AP\\_00130,](#page-13-6) [RS\\_TS\\_00033,](#page-15-1) [RS\\_TS\\_00005\)](#page-13-7)*

*Syntax:* using ara::tsync::TimeBase::period = std::nano;

c*[\(RS\\_AP\\_00130,](#page-13-6) [RS\\_TS\\_00033,](#page-15-1) [RS\\_TS\\_00005\)](#page-13-7)*

<span id="page-33-0"></span>**8.1.2.4 time\_point**

<span id="page-33-1"></span>**8.1.2.5 is\_steady**

<span id="page-33-2"></span>**8.1.3 LeapJump**

<span id="page-33-5"></span>**[SWS\_TS\_01051]** d

*Values:*

c*[\(RS\\_TS\\_00009\)](#page-13-2)*

*Kind:* enumeration *Symbol:* LeapJump

*Underlying type:* std::uint32\_t

*Scope:* namespace ara::tsync

<span id="page-33-4"></span>**[SWS\_TS\_01265]**{DRAFT} d

*Kind:* variable *Symbol:* is\_steady

*Type:* static bool

*Scope:* [struct ara::tsync::TimeBase](#page-31-8)

*Header file:* #include "ara/tsync/timestamp.h"

c*[\(RS\\_AP\\_00130,](#page-13-6) [RS\\_TS\\_00033,](#page-15-1) [RS\\_TS\\_00005\)](#page-13-7)*

<span id="page-33-3"></span>**[SWS\_TS\_01264]**{DRAFT} d

*Kind:* type alias *Symbol:* time\_point

*Scope:* [struct ara::tsync::TimeBase](#page-31-8)

*Derived from:* std::chrono::time\_point<TimeBase>

Base>; *Header file:* #include "ara/tsync/timestamp.h" *Description:* represents a point in time

c*[\(RS\\_AP\\_00130,](#page-13-6) [RS\\_TS\\_00033,](#page-15-1) [RS\\_TS\\_00005\)](#page-13-7)*

*Syntax:* using ara::tsync::TimeBase::time\_point = std::chrono::time\_point<Time

*Syntax:* constexpr static bool ara::tsync::TimeBase::is\_steady = false;

<span id="page-33-9"></span><span id="page-33-6"></span>kTimeLeapNone= 0 No adjustment back or greater than a certain

<span id="page-33-7"></span>kTimeLeapFuture= 1 An adjustment greater than a certain threshold has been made.

<span id="page-33-8"></span>kTimeLeapPast= 2 An adjustment back in time greater than a certain

threshold has been made.

threshold has been made.

*Description:* required constant to fullfill the C++ Clock requirements as steady clock

*Syntax:* enum class LeapJump : std::uint32\_t {...};

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h"

*Description:* Enumeration that is used to express the leap jump of a time base. .

34 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-34-0"></span>**8.1.4 SynchronizationStatus**

*Kind:* enumeration

*Underlying type:* std::uint32\_t

*Symbol:* SynchronizationStatus *Scope:* namespace ara::tsync

<span id="page-34-2"></span>**8.2.1 SynchronizedTimeBaseProvider**

*Symbol:* SynchronizedTimeBaseProvider

user data

*Scope:* namespace ara::tsync

<span id="page-34-3"></span>**8.2.1.1 Special member functions**

<span id="page-34-5"></span>**[SWS\_TS\_01101]**{DRAFT} d

*Kind:* function

<span id="page-34-6"></span>**[SWS\_TS\_01100]**{DRAFT} d

*Kind:* class

c*[\(RS\\_TS\\_00030\)](#page-15-2)*

*Syntax:* enum class SynchronizationStatus : std::uint32\_t {...};

*Description:* Enumeration that is used to express the communication state of a time base. .

<span id="page-34-1"></span>**8.2 Common Function Definition of Time Bases Provider**

*Syntax:* class ara::tsync::SynchronizedTimeBaseProvider final {...};

*Symbol:* SynchronizedTimeBaseProvider(const ara::core::InstanceSpecifier &specifier)

5

35 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Description:* Class SynchronizedTimeBaseProvider is the access to the synchronized timebase referenced

It allows to get the current time\_point, the rate deviation, the current status and the received

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

<span id="page-34-12"></span>by the IntstanceSpecifier.

*Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-34-12)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h"

<span id="page-34-11"></span><span id="page-34-8"></span><span id="page-34-7"></span>kNotSynchronizedUntilStartup= 0 The TB is not synchronized until startup (inital state) kTimeOut= 0x1 The TB was not synchronized within a certain time frame.

<span id="page-34-9"></span>kSynchronized= 0x2 The TB is in sync with the time master.

<span id="page-34-10"></span>kSynchToGateway= 0x3 The TB is in sync with the gateway.

<span id="page-34-4"></span>**[SWS\_TS\_01050]** d

*Values:*

c*[\(RS\\_TS\\_00009\)](#page-13-2)*

4 *Syntax:* explicit ara::tsync::SynchronizedTimeBaseProvider::SynchronizedTime

*Parameters (in):* specifier InstanceSpecifier to an PortPrototype of an Time

*Syntax:* ara::tsync::SynchronizedTimeBaseProvider::SynchronizedTimeBaseProvider (SynchronizedTimeBaseProvider &&stbc) noexcept; *Parameters (in):* stbc The SynchronizedTimeBaseProvider object to be

*Syntax:* [SynchronizedTimeBaseProvider&](#page-34-12) ara::tsync::SynchronizedTimeBase

*Parameters (in):* stbc The SynchronizedTimeBaseProvider object to be

*Return value:* SynchronizedTimeBaseProvider & The moved SynchronizedTimeBaseProvider object.

*Syntax:* ara::tsync::SynchronizedTimeBaseProvider::SynchronizedTimeBaseProvider (const SynchronizedTimeBaseProvider &)=delete; 5

36 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

*Symbol:* SynchronizedTimeBaseProvider(SynchronizedTimeBaseProvider &&stbc)

*Description:* SynchronizedTimeBaseProvider constructor.

*Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-34-12)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Description:* Move constructor for SynchronizedTimeBaseProvider.

*Symbol:* operator=(SynchronizedTimeBaseProvider &&stbc) *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-34-12)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Description:* Move assignment operator for SynchronizedTimeBaseProvider.

*Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-34-12)

*Symbol:* SynchronizedTimeBaseProvider(const SynchronizedTimeBaseProvider &)

*Exception Safety:* noexcept

<span id="page-35-0"></span>**[SWS\_TS\_01102]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-35-1"></span>**[SWS\_TS\_01103]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-35-2"></span>**[SWS\_TS\_01104]**{DRAFT} d

*Kind:* function

c*[\(RS\\_TS\\_00023\)](#page-14-4)*

c*[\(RS\\_TS\\_00023\)](#page-14-4)*

c*[\(RS\\_TS\\_00023\)](#page-14-4)*

BaseProvider (const ara::core::InstanceSpecifier &specifier) noexcept;

moved.

Provider::operator= [\(SynchronizedTimeBaseProvider](#page-34-12) &&stbc) & noexcept;

moved.

SynchronizationInterface

4

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

*Symbol:* operator=(const SynchronizedTimeBaseProvider &) *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-34-12)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

c*[\(RS\\_TS\\_00023\)](#page-14-4)*

c*[\(RS\\_TS\\_00023\)](#page-14-4)*

c*[\(RS\\_TS\\_00023\)](#page-14-4)*

<span id="page-36-0"></span>**8.2.1.2 SetTime**

<span id="page-36-2"></span>**[SWS\_TS\_01105]**{DRAFT} d

*Kind:* function

<span id="page-36-3"></span>**[SWS\_TS\_01106]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-36-1"></span>**[SWS\_TS\_01107]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* ~SynchronizedTimeBaseProvider()

*Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-34-12)

*Description:* Destructor for SynchronizedTimeBaseProvider.

<span id="page-36-4"></span>Data={})

*Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-34-12)

*Return value:* ara::core::Result< void > –

Provider () noexcept;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

*Description:* The copy constructor for SynchronizedTimeBaseProvider shall not be used.

*Syntax:* [SynchronizedTimeBaseProvider&](#page-34-12) ara::tsync::SynchronizedTimeBase

*Description:* The copy assignment operator for SynchronizedTimeBaseProvider shall not be used.

*Syntax:* ara::tsync::SynchronizedTimeBaseProvider::~SynchronizedTimeBase

*Symbol:* SetTime(ara::tsync::Timestamp timePoint, ara::core::Span< const ara::core::Byte > user

ara::core::Byte > userData={}) noexcept;

*Errors:* TsyncErrc::kTimeCannotSet the action cannot be executed, because the

*Parameters (in):* timePoint The time information to be set.

*Syntax:* ara::core::Result<void> ara::tsync::SynchronizedTimeBaseProvider::Set

userData The user data to be set.

5

37 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Time [\(ara::tsync::Timestamp](#page-31-9) timePoint, ara::core::Span< const

connection to time sync daemon is currently lost

Provider::operator= (const [SynchronizedTimeBaseProvider](#page-34-12) &)=delete;

4

Setting a new time also triggers transmission on the bus.

*Symbol:* UpdateTime(ara::tsync::Timestamp, ara::core::Span< const ara::core::Byte > userData={})

Provider::UpdateTime [\(ara::tsync::Timestamp,](#page-31-9) ara::core::Span< const

parameter.

The clock value is only updated locally, transmission on the bus will happen in the next cycle.

connection to time sync daemon is currently lost

*Syntax:* ara::core::Result<void> ara::tsync::SynchronizedTimeBase

*Parameters (in):* userData The user data to be set.

ara::tsync::Timestamp –

ara::core::Byte > userData={}) noexcept; *Template param:* Duration The duration type of the time point passed as

*Errors:* TsyncErrc::kDaemonConnectionLost the action cannot be executed, because the

c*[\(RS\\_TS\\_00010,](#page-13-8) [RS\\_TS\\_00011,](#page-13-9) [RS\\_TS\\_00029,](#page-15-4) [RS\\_TS\\_00026,](#page-15-3) [RS\\_TS\\_00009\)](#page-13-2)*

*Syntax:* [ara::tsync::Timestamp](#page-31-9) ara::tsync::SynchronizedTimeBaseProvider::Get

38 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Return value:* ara::tsync::Timestamp The current time as clock specific time point.

CurrentTime () const noexcept;

*Description:* Method to obtain the current time (regardless of the current sync status).

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Description:* A method that can be used to set a new time value for the clock.

*Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-34-12)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Description:* A method that can be used to set a new time value for the clock.

*Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-34-12)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

c*[\(RS\\_TS\\_00010,](#page-13-8) [RS\\_TS\\_00026\)](#page-15-3)*

<span id="page-37-0"></span>**8.2.1.3 UpdateTime**

*DIRECTION NOT DEFINED*

<span id="page-37-3"></span>**[SWS\_TS\_01108]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-37-1"></span>**8.2.1.4 GetCurrentTime**

<span id="page-37-2"></span>**[SWS\_TS\_01109]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00026,](#page-15-3) [RS\\_TS\\_00005\)](#page-13-7)*

*Symbol:* GetCurrentTime()

<span id="page-38-6"></span>slower, whilst 2.0 is 2 times faster.

<span id="page-38-0"></span>**8.2.1.5 SetRateCorrection**

<span id="page-38-4"></span>**[SWS\_TS\_01110]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-38-1"></span>**8.2.1.6 GetRateCorrection**

<span id="page-38-5"></span>**[SWS\_TS\_01111]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00018\)](#page-14-0)*

<span id="page-38-2"></span>**8.2.1.7 SetUserData**

<span id="page-38-3"></span>**[SWS\_TS\_01112]**{DRAFT} d

*Kind:* function

*Symbol:* GetRateDeviation()

*Symbol:* SetRateCorrection(double rateCorrection) *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-34-12)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

*Errors:* ara::tsync::TsyncErrorDomain::Errc::k LimitsExceeded

c*[\(RS\\_TS\\_00029,](#page-15-4) [RS\\_TS\\_00026,](#page-15-3) [RS\\_TS\\_00018\)](#page-14-0)*

*Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-34-12)

<span id="page-38-7"></span>const noexcept;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Description:* Method to obtain the current rate deviation of the clock.

*Symbol:* SetUserData(ara::core::Span< const ara::core::Byte > userData)

*Parameters (in):* userData The user data to be set.

*Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-34-12)

*Return value:* double The current rate deviation.

*Syntax:* ara::core::Result<void> ara::tsync::SynchronizedTimeBaseProvider::Set RateCorrection (double rateCorrection) noexcept; *Parameters (in):* rateCorrection The rate correction to be applied. 0.5 is two times

*Description:* This method can be used to set the rate correction that will be applied to time values.

*Syntax:* double ara::tsync::SynchronizedTimeBaseProvider::GetRateDeviation ()

*Syntax:* ara::core::Result<void> ara::tsync::SynchronizedTimeBaseProvider::Set

5

39 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

UserData (ara::core::Span< const ara::core::Byte > userData) noexcept;

–

A vector of bytes holding the user data that was set

during the creation of the status.

4

*Syntax:* ara::core::Span<const ara::core::Byte> ara::tsync::SynchronizedTime BaseProvider::GetUserData () const noexcept;

*Symbol:* RegisterTimeValidationNotification(ProviderTimeBaseValidationNotification &timeBase

*Description:* Method that can be used by time provider applications to receive time sync parameters.

40 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

ValidationNotification) noexcept;

timeBaseValidationNotification –

*Syntax:* void ara::tsync::SynchronizedTimeBaseProvider::RegisterTimeValidation

Notification [\(ProviderTimeBaseValidationNotification](#page-63-4) &timeBase

A maximum of one notifier can be registered. Every further registration overwrites the current

*Return value:* ara::core::Result< void > –

*Description:* Method that can be used to set user data.

c*[\(RS\\_TS\\_00029,](#page-15-4) [RS\\_TS\\_00026,](#page-15-3) [RS\\_TS\\_00015\)](#page-14-5)*

*Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-34-12)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Description:* A method to return the user defined data of the time base.

*Return value:* ara::core::Span< const ara::core::Byte >

<span id="page-39-1"></span>**8.2.1.9 RegisterTimeValidationNotification**

ValidationNotification) *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-34-12)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

registration.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

*Exception Safety:* noexcept

<span id="page-39-0"></span>**8.2.1.8 GetUserData**

<span id="page-39-2"></span>**[SWS\_TS\_01113]**{DRAFT} d

*Kind:* function *Symbol:* GetUserData()

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00021,](#page-14-3) [RS\\_TS\\_00014\)](#page-14-6)*

<span id="page-39-3"></span>**[SWS\_TS\_01114]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_TS\\_00034,](#page-15-0) [RS\\_TS\\_00030\)](#page-15-2)*

*DIRECTION NOT DEFINED*

<span id="page-40-0"></span>**8.2.1.10 UnregisterTimeValidationNotification**

*Symbol:* UnregisterTimeValidationNotification()

*Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-34-12)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

*Syntax:* void ara::tsync::SynchronizedTimeBaseProvider::UnregisterTime ValidationNotification () noexcept;

*Description:* Method that can be used by time provider applications to receive time sync parameters.

*Syntax:* class ara::tsync::OffsetTimeBaseProvider final {...};

*Symbol:* OffsetTimeBaseProvider(const ara::core::InstanceSpecifier &specifier)

*Syntax:* explicit ara::tsync::OffsetTimeBaseProvider::OffsetTimeBaseProvider

*Parameters (in):* specifier InstanceSpecifier to an PortPrototype of an Time

41 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

(const ara::core::InstanceSpecifier &specifier) noexcept;

SynchronizationInterface

*Description:* Class OffsetTimeBaseProvider is the access to the offset timebase referenced by the Intstance

It allows to get the current time\_point, the rate deviation, the current status and the received

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

<span id="page-40-6"></span>Specifier.

user data

*Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-40-6)

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

*Description:* OffsetTimeBaseProvider constructor.

<span id="page-40-4"></span>**[SWS\_TS\_01115]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_TS\\_00034,](#page-15-0) [RS\\_TS\\_00030\)](#page-15-2)*

<span id="page-40-1"></span>**8.2.2 OffsetTimeBaseProvider**

*Symbol:* OffsetTimeBaseProvider *Scope:* namespace ara::tsync

<span id="page-40-2"></span>**8.2.2.1 Special member functions**

<span id="page-40-3"></span>**[SWS\_TS\_01201]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00023\)](#page-14-4)*

<span id="page-40-5"></span>**[SWS\_TS\_01200]**{DRAFT} d

*Kind:* class

c*[\(RS\\_TS\\_00030\)](#page-15-2)*

<span id="page-41-0"></span>**[SWS\_TS\_01202]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-41-1"></span>**[SWS\_TS\_01203]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-41-2"></span>**[SWS\_TS\_01205]**{DRAFT} d

*Kind:* function

<span id="page-41-3"></span>**[SWS\_TS\_01206]**{DRAFT} d

*Kind:* function

*Symbol:* ~OffsetTimeBaseProvider()

*Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-40-6)

c*[\(RS\\_TS\\_00023\)](#page-14-4)*

c*[\(RS\\_TS\\_00023\)](#page-14-4)*

c*[\(RS\\_TS\\_00023\)](#page-14-4)*

*Symbol:* OffsetTimeBaseProvider(OffsetTimeBaseProvider &&stbc)

BaseProvider &&stbc) noexcept;

*Syntax:* ara::tsync::OffsetTimeBaseProvider::OffsetTimeBaseProvider (OffsetTime

*Parameters (in):* stbc The OffsetTimeBaseProvider object to be moved.

*Syntax:* [OffsetTimeBaseProvider&](#page-40-6) ara::tsync::OffsetTimeBaseProvider::operator= [\(OffsetTimeBaseProvider](#page-40-6) &&stbc) & noexcept; *Parameters (in):* stbc The OffsetTimeBaseProvider object to be moved. *Return value:* OffsetTimeBaseProvider & The moved OffsetTimeBaseProvider object.

*Syntax:* [OffsetTimeBaseProvider&](#page-40-6) ara::tsync::OffsetTimeBaseProvider::operator= (const [OffsetTimeBaseProvider](#page-40-6) &)=delete;

5

42 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Description:* The copy assignment operator for OffsetTimeBaseProvider shall not be used.

*Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-40-6)

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Description:* Move constructor for OffsetTimeBaseProvider.

*Symbol:* operator=(OffsetTimeBaseProvider &&stbc) *Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-40-6)

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Description:* Move assignment operator for OffsetTimeBaseProvider.

*Symbol:* operator=(const OffsetTimeBaseProvider &) *Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-40-6)

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

connection to time sync daemon is currently lost

4

*Symbol:* SetOffsetTime(ara::tsync::Timestamp timePoint, ara::core::Span< const ara::core::Byte > user

*Syntax:* ara::core::Result<void> ara::tsync::OffsetTimeBaseProvider::SetOffset

userData The user data to be set.

*Description:* A method that can be used to set a new offset time value for the clock. Setting a new time also

*Syntax:* [ara::tsync::Timestamp](#page-31-9) ara::tsync::OffsetTimeBaseProvider::GetCurrent

43 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Return value:* ara::tsync::Timestamp The current time of the synchronized clock.

ara::core::Byte > userData={}) noexcept;

*Errors:* TsyncErrc::kTimeCannotSet the action cannot be executed, because the

*Parameters (in):* timePoint The time information to be set.

Time [\(ara::tsync::Timestamp](#page-31-9) timePoint, ara::core::Span< const

*Syntax:* ara::tsync::OffsetTimeBaseProvider::~OffsetTimeBaseProvider ()

noexcept;

*Description:* Destructor for OffsetTimeBaseProvider.

Data={}) *Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-40-6)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

triggers. transmission on the bus.

Time () const noexcept;

*Description:* Method to obtain the current time (regardless of the current sync status).

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

*Exception Safety:* noexcept *Thread Safety:* no

c*[\(RS\\_TS\\_00023\)](#page-14-4)*

<span id="page-42-0"></span>**8.2.2.2 SetOffsetTime**

<span id="page-42-3"></span>**[SWS\_TS\_01207]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00010,](#page-13-8) [RS\\_TS\\_00026\)](#page-15-3)*

<span id="page-42-1"></span>**8.2.2.3 GetCurrentTime**

<span id="page-42-2"></span>**[SWS\_TS\_01208]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00026,](#page-15-3) [RS\\_TS\\_00005\)](#page-13-7)*

*Symbol:* GetCurrentTime()

*Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-40-6)

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

slower, whilst 2.0 is 2 times faster.

<span id="page-43-0"></span>**8.2.2.4 SetRateCorrection**

<span id="page-43-4"></span>**[SWS\_TS\_01209]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-43-1"></span>**8.2.2.5 GetRateCorrection**

<span id="page-43-5"></span>**[SWS\_TS\_01210]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00018\)](#page-14-0)*

<span id="page-43-2"></span>**8.2.2.6 SetUserData**

<span id="page-43-3"></span>**[SWS\_TS\_01211]**{DRAFT} d

*Kind:* function

*Symbol:* GetRateDeviation()

*Symbol:* SetRateCorrection(double rateCorrection) *Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-40-6)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

*Errors:* ara::tsync::TsyncErrorDomain::Errc::k LimitsExceeded

c*[\(RS\\_TS\\_00029,](#page-15-4) [RS\\_TS\\_00026,](#page-15-3) [RS\\_TS\\_00018\)](#page-14-0)*

*Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-40-6)

noexcept;

*Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-40-6)

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Description:* Method to obtain the current rate deviation of the clock.

*Syntax:* ara::core::Result<void> ara::tsync::OffsetTimeBaseProvider::SetRate Correction (double rateCorrection) noexcept; *Parameters (in):* rateCorrection The rate correction to be applied. 0.5 is two times

*Description:* This method can be used to set the rate correction that will be applied to time values.

*Syntax:* double ara::tsync::OffsetTimeBaseProvider::GetRateDeviation () const

*Syntax:* ara::core::Result<void> ara::tsync::OffsetTimeBaseProvider::SetUser

5

44 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Data (ara::core::Span< const ara::core::Byte > userData) noexcept;

*Return value:* double The current rate deviation.

*Symbol:* SetUserData(ara::core::Span< const ara::core::Byte > userData)

*Parameters (in):* userData The user data to be set.

–

User data transported with the timesync protocol.

4

*Syntax:* ara::core::Span<const ara::core::Byte> ara::tsync::OffsetTimeBase Provider::GetUserData () const noexcept;

*Symbol:* RegisterTimeValidationNotification(ProviderTimeBaseValidationNotification &timeBase

*Syntax:* void ara::tsync::OffsetTimeBaseProvider::RegisterTimeValidation

*Description:* Method that can be used by time provider applications to receive time sync parameters.

45 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

ValidationNotification) noexcept;

timeBaseValidationNotification –

Notification [\(ProviderTimeBaseValidationNotification](#page-63-4) &timeBase

A maximum of one notifier can be registered. Every further registration overwrites the current

*Return value:* ara::core::Result< void > –

c*[\(RS\\_TS\\_00029,](#page-15-4) [RS\\_TS\\_00026,](#page-15-3) [RS\\_TS\\_00015\)](#page-14-5)*

*Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-40-6)

*Return value:* ara::core::Span< const ara::core::Byte >

<span id="page-44-1"></span>**8.2.2.8 RegisterTimeValidationNotification**

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

ValidationNotification)

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

registration.

*Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-40-6)

*Description:* A method to return the user defined data of the time base.

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Description:* Method that can be used to set user data.

*Exception Safety:* noexcept

<span id="page-44-0"></span>**8.2.2.7 GetUserData**

<span id="page-44-2"></span>**[SWS\_TS\_01212]**{DRAFT} d

*Kind:* function *Symbol:* GetUserData()

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00021,](#page-14-3) [RS\\_TS\\_00014\)](#page-14-6)*

<span id="page-44-3"></span>**[SWS\_TS\_01213]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_TS\\_00034,](#page-15-0) [RS\\_TS\\_00030\)](#page-15-2)*

*DIRECTION NOT DEFINED*

<span id="page-45-0"></span>**8.2.2.9 UnregisterTimeValidationNotification**

*Symbol:* UnregisterTimeValidationNotification() *Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-40-6)

*Syntax:* void ara::tsync::OffsetTimeBaseProvider::UnregisterTimeValidation

*Description:* Method that can be used by time provider applications to receive time sync parameters. .

<span id="page-45-1"></span>**8.3 Common Function Definition of Time Bases Consumer**

*Syntax:* class ara::tsync::SynchronizedTimeBaseConsumer final {...};

*Symbol:* SynchronizedTimeBaseConsumer(const ara::core::InstanceSpecifier &specifier)

*Syntax:* explicit ara::tsync::SynchronizedTimeBaseConsumer::SynchronizedTime

*Parameters (in):* specifier InstanceSpecifier to an PortPrototype of an Time

5

46 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Description:* Class SynchronizedTimeBaseConsumer is the access to the synchronized timebase

It allows to get the current time\_point, the rate deviation, the current status and the received

BaseConsumer (const ara::core::InstanceSpecifier &specifier) noexcept;

SynchronizationInterface

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

<span id="page-45-7"></span>referenced by the IntstanceSpecifier.

Notification () noexcept;

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

<span id="page-45-6"></span>**[SWS\_TS\_01214]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

<span id="page-45-5"></span>**[SWS\_TS\_01000]** d

c*[\(RS\\_TS\\_00030\)](#page-15-2)*

*Kind:* class

c*[\(RS\\_TS\\_00034,](#page-15-0) [RS\\_TS\\_00030\)](#page-15-2)*

<span id="page-45-2"></span>**8.3.1 SynchronizedTimeBaseConsumer**

*Symbol:* SynchronizedTimeBaseConsumer

user data

*Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-45-7)

*Scope:* namespace ara::tsync

<span id="page-45-3"></span>**8.3.1.1 Special member functions**

<span id="page-45-4"></span>**[SWS\_TS\_01001]**{DRAFT} d

*Kind:* function

4

*Syntax:* ara::tsync::SynchronizedTimeBaseConsumer::~SynchronizedTimeBase

*Symbol:* SynchronizedTimeBaseConsumer(SynchronizedTimeBaseConsumer &&stbc)

*Syntax:* [SynchronizedTimeBaseConsumer&](#page-45-7) ara::tsync::SynchronizedTimeBase

*Parameters (in):* stbc The SynchronizedTimeBaseConsumer object to be

47 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Return value:* SynchronizedTimeBaseConsumer & The moved SynchronizedTimeBaseConsumer

*Syntax:* ara::tsync::SynchronizedTimeBaseConsumer::SynchronizedTimeBaseConsumer (SynchronizedTimeBaseConsumer &&stbc) noexcept; *Parameters (in):* stbc The SynchronizedTimeBaseConsumer object to be

moved.

Consumer::operator= [\(SynchronizedTimeBaseConsumer](#page-45-7) &&stbc) & noexcept;

moved.

object.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

*Description:* SynchronizedTimeBaseConsumer constructor.

*Symbol:* ~SynchronizedTimeBaseConsumer()

*Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-45-7)

*Description:* SynchronizedTimeBaseConsumer destructor.

*Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-45-7)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Description:* Move constructor for SynchronizedTimeBaseConsumer.

*Symbol:* operator=(SynchronizedTimeBaseConsumer &&stbc) *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-45-7)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Description:* Move assignment operator for SynchronizedTimeBaseConsumer.

Consumer () noexcept;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

*Exception Safety:* noexcept

<span id="page-46-0"></span>**[SWS\_TS\_01002]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-46-1"></span>**[SWS\_TS\_01003]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-46-2"></span>**[SWS\_TS\_01004]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

\*

c*[\(RS\\_TS\\_00023\)](#page-14-4)*

c*[\(RS\\_TS\\_00023\)](#page-14-4)*

c*[\(RS\\_TS\\_00023\)](#page-14-4)*

c*[\(RS\\_TS\\_00023\)](#page-14-4)*

c*[\(RS\\_TS\\_00023\)](#page-14-4)*

c*[\(RS\\_TS\\_00023\)](#page-14-4)*

<span id="page-47-2"></span>**[SWS\_TS\_01005]**{DRAFT} d

*Kind:* function

<span id="page-47-3"></span>**[SWS\_TS\_01006]**{DRAFT} d

*Kind:* function

<span id="page-47-0"></span>**8.3.1.2 GetCurrentTime**

<span id="page-47-1"></span>**[SWS\_TS\_01007]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00026,](#page-15-3) [RS\\_TS\\_00005\)](#page-13-7)*

*Symbol:* GetCurrentTime()

*Symbol:* SynchronizedTimeBaseConsumer(const SynchronizedTimeBaseConsumer &)

*Description:* The copy constructor for SynchronizedTimeBaseConsumer shall not be used.

*Syntax:* [SynchronizedTimeBaseConsumer&](#page-45-7) ara::tsync::SynchronizedTimeBase

*Description:* The copy assignment operator for SynchronizedTimeBaseConsumer shall not be used.

*Syntax:* [Timestamp](#page-31-9) ara::tsync::SynchronizedTimeBaseConsumer::GetCurrentTime ()

48 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Return value:* Timestamp The current time of the synchronized clock.

Consumer::operator= (const [SynchronizedTimeBaseConsumer](#page-45-7) &)=delete;

*Syntax:* ara::tsync::SynchronizedTimeBaseConsumer::SynchronizedTimeBaseConsumer (const SynchronizedTimeBaseConsumer &)=delete;

*Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-45-7)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

*Symbol:* operator=(const SynchronizedTimeBaseConsumer &) *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-45-7)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

*Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-45-7)

<span id="page-47-4"></span>const noexcept;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

*Description:* Method to obtain the current time (regardless of the current sync status).

<span id="page-48-0"></span>**8.3.1.3 GetRateDeviation**

*Kind:* function

*Exception Safety:* noexcept

<span id="page-48-1"></span>**8.3.1.4 GetTimeWithStatus**

<span id="page-48-4"></span>**[SWS\_TS\_01009]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00021\)](#page-14-3)*

<span id="page-48-5"></span>**[SWS\_TS\_01010]** d

*Kind:* function

*Symbol:* GetTimeWithStatus()

*Symbol:* GetRateDeviation()

*Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-45-7)

<span id="page-48-6"></span>const noexcept;

*Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-45-7)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Description:* Method to obtain a snapshot of the current state of the clock.

object.

<span id="page-48-2"></span>**8.3.1.5 RegisterStatusChangeNotifier**

<span id="page-48-8"></span>notifier)

*Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-45-7)

notifier) noexcept;

*Syntax:* [SynchronizedTimeBaseStatus](#page-53-5) ara::tsync::SynchronizedTimeBase

Consumer::GetTimeWithStatus () const noexcept; *Return value:* SynchronizedTimeBaseStatus A clock specific TimeBaseStatus that contains all

*Symbol:* RegisterStatusChangeNotifier(std::function< void(const SynchronizedTimeBaseStatus &)>

*Syntax:* void ara::tsync::SynchronizedTimeBaseConsumer::RegisterStatusChange

5

49 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-48-7"></span>the relevant clock information.

This includes status flags, clock configuration and the actual time value of the created status

Notifier (std::function< void(const [SynchronizedTimeBaseStatus](#page-53-5) &)>

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Description:* Method to obtain the current rate deviation of the clock.

*Return value:* double The current rate deviation.

*Syntax:* double ara::tsync::SynchronizedTimeBaseConsumer::GetRateDeviation ()

<span id="page-48-3"></span>**[SWS\_TS\_01008]** d

c*[\(RS\\_TS\\_00018\)](#page-14-0)*

4

*Description:* Register a notifier function which is called if a StatusFlag is changed (i.e. synchronization state,

*Syntax:* void ara::tsync::SynchronizedTimeBaseConsumer::UnregisterStatusChange

*Description:* Unregister a notifier function which is called if a StatusFlag is changed (i.e. synchronization

*Symbol:* RegisterSynchronizationStateChangeNotifier(std::function< void(const SynchronizationStatus

*Syntax:* void ara::tsync::SynchronizedTimeBaseConsumer::RegisterSynchronization

5

50 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

StateChangeNotifier (std::function< void(const [SynchronizationStatus](#page-34-11)

A maximum of one notifier can be registered. Every further registration overwrites the current

notifier –

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

time leap or userdata).

registration.

<span id="page-49-0"></span>**8.3.1.6 UnregisterStatusChangeNotifier**

*Symbol:* UnregisterStatusChangeNotifier()

*Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-45-7)

Notifier () noexcept;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

state, time leap or userdata). .

<span id="page-49-1"></span>**8.3.1.7 RegisterSynchronizationStateChangeNotifier**

<span id="page-49-4"></span>&)> notifier)

*Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-45-7)

&)> notifier) noexcept; *Parameters (in):* notifier The function to unregister.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

*DIRECTION NOT DEFINED*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

*Return value:* None *Exception Safety:* noexcept

<span id="page-49-2"></span>**[SWS\_TS\_01011]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

<span id="page-49-3"></span>**[SWS\_TS\_01012]** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

4

A maximum of one notifier can be registered. Every further registration overwrites the current

*Description:* Register a notifier function which is called if a synchronization state is changed.

*Syntax:* void ara::tsync::SynchronizedTimeBaseConsumer::Unregister

*Description:* Unregister a notifier function which is called if a synchronization state is changed. .

SynchronizationStateChangeNotifier () noexcept;

*Symbol:* RegisterTimeLeapNotifier(std::function< void(const SynchronizedTimeBaseStatus &)> notifier)

*Parameters (in):* notifier The function to be called if the TimeBaseStatus has

51 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Notifier (std::function< void(const [SynchronizedTimeBaseStatus](#page-53-5) &)>

<span id="page-50-4"></span>changed.

A maximum of one notifier can be registered. Every further registration overwrites the current

*Syntax:* void ara::tsync::SynchronizedTimeBaseConsumer::RegisterTimeLeap

registration.

<span id="page-50-0"></span>**8.3.1.8 UnregisterSynchronizationStateChangeNotifier**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

*Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-45-7)

notifier) noexcept;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Description:* Register a notifier function which is called if a time leap happend.

registration.

*Symbol:* UnregisterSynchronizationStateChangeNotifier() *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-45-7)

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

<span id="page-50-2"></span>**[SWS\_TS\_01013]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

<span id="page-50-1"></span>**8.3.1.9 RegisterTimeLeapNotifier**

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

<span id="page-50-3"></span>**[SWS\_TS\_01014]** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

<span id="page-51-0"></span>**8.3.1.10 UnregisterTimeLeapNotifier**

*Symbol:* UnregisterTimeLeapNotifier()

<span id="page-51-1"></span>**8.3.1.11 RegisterTimeValidationNotification**

ValidationNotification) *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-45-7)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

registration.

<span id="page-51-2"></span>**8.3.1.12 UnregisterTimeValidationNotification**

*Symbol:* UnregisterTimeValidationNotification()

*Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-45-7)

*Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-45-7)

Notifier () noexcept;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

*Description:* Unregister a notifier function which is called if a time leap happend. .

*Syntax:* void ara::tsync::SynchronizedTimeBaseConsumer::UnregisterTimeLeap

*Symbol:* RegisterTimeValidationNotification(ConsumerTimeBaseValidationNotification &timeBase

ValidationNotification) noexcept;

timeBaseValidationNotification –

*Syntax:* void ara::tsync::SynchronizedTimeBaseConsumer::RegisterTimeValidation

*Description:* Method that can be used by time consumer applications to receive time sync parameters.

*Syntax:* void ara::tsync::SynchronizedTimeBaseConsumer::UnregisterTime ValidationNotification () noexcept;

5

52 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Notification [\(ConsumerTimeBaseValidationNotification](#page-64-8) &timeBase

A maximum of one notifier can be registered. Every further registration overwrites the current

<span id="page-51-5"></span>**[SWS\_TS\_01015]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

<span id="page-51-3"></span>**[SWS\_TS\_01016]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_TS\\_00034,](#page-15-0) [RS\\_TS\\_00030\)](#page-15-2)*

<span id="page-51-4"></span>**[SWS\_TS\_01017]**{DRAFT} d

*Kind:* function

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

*DIRECTION NOT DEFINED*

4

*Description:* Method that can be used by time consumer applications to receive time sync parameters. .

*Symbol:* RegisterTimePrecisionMeasurementNotifier(std::function< void(const TimePrecision

[Measurement](#page-65-10) &)> notifier) noexcept;

*Parameters (in):* notifier The function to be called.

*Syntax:* void ara::tsync::SynchronizedTimeBaseConsumer::RegisterTimePrecision

*Description:* Register a notifier function which is called if a new time precision snapshot is available.

*Syntax:* void ara::tsync::SynchronizedTimeBaseConsumer::UnregisterTimePrecision

*Description:* Unregister a notifier function which is called if a new time precision snapshot is available. .

53 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

MeasurementNotifier () noexcept;

<span id="page-52-4"></span>MeasurementNotifier (std::function< void(const [TimePrecision](#page-65-10)

A maximum of one notifier can be registered. Every further registration overwrites the current registration. The Tsync will not do any queuing. If needed it has to be done within the notifier.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

<span id="page-52-0"></span>**8.3.1.13 RegisterTimePrecisionMeasurementNotifier**

Measurement &)> notifier) *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-45-7)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

<span id="page-52-1"></span>**8.3.1.14 UnregisterTimePrecisionMeasurementNotifier**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

*Symbol:* UnregisterTimePrecisionMeasurementNotifier() *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-45-7)

*Return value:* None *Exception Safety:* noexcept

<span id="page-52-2"></span>**[SWS\_TS\_01018]** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

<span id="page-52-3"></span>**[SWS\_TS\_01019]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034,](#page-15-0) [RS\\_TS\\_00030\)](#page-15-2)*

<span id="page-53-0"></span>**8.3.2 SynchronizedTimeBaseStatus**

<span id="page-53-5"></span>*Symbol:* SynchronizedTimeBaseStatus

*Syntax:* class ara::tsync::SynchronizedTimeBaseStatus final {...};

*Description:* This class represents a snapshot of a time point including his states. .

*Symbol:* SynchronizedTimeBaseStatus(SynchronizedTimeBaseStatus &&)

SynchronizedTimeBaseStatus && –

*Symbol:* SynchronizedTimeBaseStatus(const SynchronizedTimeBaseStatus &)

const SynchronizedTimeBaseStatus & –

*Description:* Copy constructor of SynchronizedTimeBaseStatus (needed for return by value)

*Syntax:* ara::tsync::SynchronizedTimeBaseStatus::SynchronizedTimeBaseStatus (SynchronizedTimeBaseStatus &&) noexcept;

*Syntax:* ara::tsync::SynchronizedTimeBaseStatus::SynchronizedTimeBaseStatus (const SynchronizedTimeBaseStatus &) noexcept;

54 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-53-5)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Description:* Move constructor of SynchronizedTimeBaseStatus.

*Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-53-5)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h"

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h"

*Scope:* namespace ara::tsync

<span id="page-53-1"></span>**8.3.2.1 Special member functions**

<span id="page-53-3"></span>**[SWS\_TS\_01057]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-53-4"></span>**[SWS\_TS\_01058]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-53-2"></span>**[SWS\_TS\_01052]** d

c*[\(RS\\_TS\\_00021\)](#page-14-3)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_TS\\_00021\)](#page-14-3)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_TS\\_00021\)](#page-14-3)*

*Kind:* class

<span id="page-54-3"></span>**[SWS\_TS\_01059]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-54-4"></span>**[SWS\_TS\_01060]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*DIRECTION NOT DEFINED*

c*[\(RS\\_TS\\_00021\)](#page-14-3)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_TS\\_00021\)](#page-14-3)*

*Symbol:* operator=(SynchronizedTimeBaseStatus &&) *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-53-5)

*Return value:* SynchronizedTimeBaseStatus & –

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Description:* Move assignment operator of SynchronizedTimeBaseStatus.

*Symbol:* operator=(const SynchronizedTimeBaseStatus &) *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-53-5)

*Return value:* SynchronizedTimeBaseStatus & –

sponds to, shall be identical.c*[\(RS\\_TS\\_00021\)](#page-14-3)*

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Description:* Copy assignment operator of SynchronizedTimeBaseStatus.

*Syntax:* [SynchronizedTimeBaseStatus&](#page-53-5) ara::tsync::SynchronizedTimeBase

*Syntax:* [SynchronizedTimeBaseStatus&](#page-53-5) ara::tsync::SynchronizedTimeBase

<span id="page-54-0"></span>**[SWS\_TS\_00127]**{DRAFT} dFor objects that correspond to a Synchronized TBR, this method shall return a copy of the same object this method belongs to.c*[\(RS\\_TS\\_00021\)](#page-14-3)*

<span id="page-54-1"></span>**[SWS\_TS\_00129]**{DRAFT} dFor objects that correspond to an Offset TBR, the object returned by this method shall contain the related information of the Synchronized TBR

<span id="page-54-2"></span>**[SWS\_TS\_00131]**{DRAFT} dThe creation time of the Offset TBR's object and the creation time of the Synchronized TBR associated to the Offset TBR this object corre-

55 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

associated to the Offset TBR this object corresponds to.c*[\(RS\\_TS\\_00021\)](#page-14-3)*

const SynchronizedTimeBaseStatus & –

SynchronizedTimeBaseStatus && –

Status::operator= [\(SynchronizedTimeBaseStatus](#page-53-5) &&) & noexcept;

Status::operator= (const [SynchronizedTimeBaseStatus](#page-53-5) &) noexcept;

Time point is expressed in context of the clock that

<span id="page-55-6"></span>created this object.

<span id="page-55-0"></span>**8.3.2.2 GetCreationTime**

<span id="page-55-5"></span>**[SWS\_TS\_01055]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-55-3"></span>**[SWS\_TS\_01053]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00021\)](#page-14-3)*

<span id="page-55-2"></span>**8.3.2.4 GetLeapJump**

<span id="page-55-4"></span>**[SWS\_TS\_01054]**{DRAFT} d

*Kind:* function *Symbol:* GetLeapJump()

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00021\)](#page-14-3)*

*Symbol:* GetCreationTime()

<span id="page-55-1"></span>**8.3.2.3 GetSynchronizationStatus**

*Symbol:* GetSynchronizationStatus()

*Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-53-5)

*Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-53-5)

*Return value:* LeapJump LeapJump

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h"

*Description:* Method that can be used to determin the direction of a leap jump.

<span id="page-55-7"></span>noexcept;

*Return value:* SynchronizationStatus SynchronizationStatus

*Description:* Method that return the synchronization state the object was created.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h"

*Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-53-5)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Description:* A method to obtain the creation time of this object.

*Syntax:* [ara::tsync::Timestamp](#page-31-9) ara::tsync::SynchronizedTimeBaseStatus::Get

*Syntax:* [SynchronizationStatus](#page-34-11) ara::tsync::SynchronizedTimeBaseStatus::Get SynchronizationStatus () const noexcept;

*Syntax:* [LeapJump](#page-33-9) ara::tsync::SynchronizedTimeBaseStatus::GetLeapJump () const

Only the jump until the previous object creation is included.

56 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Return value:* ara::tsync::Timestamp The point in time at which this object was created.

CreationTime () const noexcept;

<span id="page-56-8"></span>A vector of bytes holding the user data that was set during the creation of the status. A size of zero indicates that no user data is available.

c*[\(RS\\_TS\\_00021\)](#page-14-3)*

<span id="page-56-0"></span>**8.3.2.5 GetUserData**

<span id="page-56-5"></span>**[SWS\_TS\_01056]**{DRAFT} d

*Kind:* function *Symbol:* GetUserData()

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00021,](#page-14-3) [RS\\_TS\\_00014\)](#page-14-6)*

*[\(RS\\_TS\\_00014,](#page-14-6) [RS\\_TS\\_00021\)](#page-14-3)*

<span id="page-56-2"></span>**8.4.1 Type definitions**

<span id="page-56-6"></span>**[SWS\_TS\_00414]**{DRAFT} d

*Kind:* struct

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

<span id="page-56-1"></span>**8.4 C++ Time Validation Interface**

<span id="page-56-3"></span>**8.4.1.1 TimeMasterMeasurementType**

<span id="page-56-7"></span>*Symbol:* TimeMasterMeasurementType

*Scope:* namespace ara::tsync

*Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-53-5)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Description:* A method to return the user defined data of the time base.

*Return value:* ara::core::Span< const ara::core::Byte >

*Syntax:* ara::core::Span<const ara::core::Byte> ara::tsync::SynchronizedTime BaseStatus::GetUserData () const noexcept;

<span id="page-56-4"></span>**[SWS\_TS\_00120]**{DRAFT} dIn case there are no User Data stored, [ara::tsync:-](#page-56-8) [:SynchronizedTimeBaseStatus::GetUserData](#page-56-8) shall return an empty vector.c

*Syntax:* struct ara::tsync::TimeMasterMeasurementType final {...};

57 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* Structure with detailed data for validation of the Time Master .

<span id="page-57-2"></span>**[SWS\_TS\_14140]**{DRAFT} d

*Kind:* variable

<span id="page-57-3"></span>**[SWS\_TS\_14141]**{DRAFT} d

*Kind:* variable

*Type:* std::uint64\_t

<span id="page-57-4"></span>**[SWS\_TS\_14142]**{DRAFT} d

*Kind:* variable *Symbol:* sequenceId

*Type:* std::uint16\_t

<span id="page-57-1"></span>**[SWS\_TS\_00415]**{DRAFT} d

*Kind:* struct

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

*Symbol:* preciseOriginTimestamp

*Type:* [ara::tsync::Timestamp](#page-31-9)

*Symbol:* syncEgressTimestamp

*Scope:* [struct ara::tsync::TimeMasterMeasurementType](#page-56-7)

OriginTimestamp; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Description:* egress timestamp of Sync frame in Global Time

*Scope:* [struct ara::tsync::TimeMasterMeasurementType](#page-56-7)

*Scope:* [struct ara::tsync::TimeMasterMeasurementType](#page-56-7)

*Description:* sequence Id of sent Ethernet frame

<span id="page-57-0"></span>**8.4.1.2 TimeSlaveMeasurementType**

<span id="page-57-5"></span>*Symbol:* TimeSlaveMeasurementType *Scope:* namespace ara::tsync

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

Timestamp;

*Description:* egress timestamp of Sync frame

*Syntax:* ara::tsync::Timestamp ara::tsync::TimeMasterMeasurementType::precise

*Syntax:* std::uint64\_t ara::tsync::TimeMasterMeasurementType::syncEgress

*Syntax:* std::uint16\_t ara::tsync::TimeMasterMeasurementType::sequenceId;

*Syntax:* struct ara::tsync::TimeSlaveMeasurementType final {...};

58 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* Structure with detailed data for validation of the Time Slave .

<span id="page-58-0"></span>**[SWS\_TS\_14150]**{DRAFT} d

*Kind:* variable

<span id="page-58-1"></span>**[SWS\_TS\_14151]**{DRAFT} d

*Kind:* variable

<span id="page-58-2"></span>**[SWS\_TS\_14152]**{DRAFT} d

*Kind:* variable

*Type:* std::uint64\_t

<span id="page-58-3"></span>**[SWS\_TS\_14153]**{DRAFT} d

*Kind:* variable *Symbol:* correctionField

*Type:* std::int64\_t

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

*Symbol:* preciseOriginTimestamp

*Type:* [ara::tsync::Timestamp](#page-31-9)

*Symbol:* referenceGlobalTimestamp

*Type:* [ara::tsync::Timestamp](#page-31-9)

*Symbol:* syncIngressTimestamp

*Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-57-5)

*Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-57-5)

*Description:* SyncLocal Time Tuple (Global Time part) .

*Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-57-5)

Timestamp;

*Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-57-5)

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* correctionField taken from the received Follow\_Up frame

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* ingress timestamp of Sync frame converted to Virtual Local Time

GlobalTimestamp; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

OriginTimestamp; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* preciseOriginTimestamp taken from the received Follow\_Up frame

*Syntax:* ara::tsync::Timestamp ara::tsync::TimeSlaveMeasurementType::precise

*Syntax:* ara::tsync::Timestamp ara::tsync::TimeSlaveMeasurementType::reference

*Syntax:* std::uint64\_t ara::tsync::TimeSlaveMeasurementType::syncIngress

*Syntax:* std::int64\_t ara::tsync::TimeSlaveMeasurementType::correctionField;

59 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-59-2"></span>**[SWS\_TS\_14154]**{DRAFT} d

*Kind:* variable

*Type:* std::uint64\_t

<span id="page-59-3"></span>**[SWS\_TS\_14155]**{DRAFT} d

*Kind:* variable *Symbol:* pDelay

*Type:* std::uint32\_t

<span id="page-59-4"></span>**[SWS\_TS\_14156]**{DRAFT} d

*Kind:* variable *Symbol:* sequenceId

*Type:* std::uint16\_t

<span id="page-59-1"></span>**[SWS\_TS\_00416]**{DRAFT} d

*Kind:* struct

*Description:* currently valid pDelay value

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

*Symbol:* referenceLocalTimestamp

*Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-57-5)

Timestamp;

*Description:* SyncLocal Time Tuple (Virtual Local Time part) .

*Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-57-5)

*Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-57-5)

*Description:* sequence Id of received Sync frame

<span id="page-59-0"></span>**8.4.1.3 PdelayInitiatorMeasurementType**

<span id="page-59-5"></span>*Symbol:* PdelayInitiatorMeasurementType

*Scope:* namespace ara::tsync

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* Structure with detailed timing data for the pDelay Initiator .

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Syntax:* std::uint64\_t ara::tsync::TimeSlaveMeasurementType::referenceLocal

*Syntax:* std::uint32\_t ara::tsync::TimeSlaveMeasurementType::pDelay;

*Syntax:* std::uint16\_t ara::tsync::TimeSlaveMeasurementType::sequenceId;

*Syntax:* struct ara::tsync::PdelayInitiatorMeasurementType final {...};

60 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-60-0"></span>**[SWS\_TS\_14160]**{DRAFT} d

*Kind:* variable

*Type:* std::uint64\_t

<span id="page-60-1"></span>**[SWS\_TS\_14161]**{DRAFT} d

*Kind:* variable

*Type:* std::uint64\_t

<span id="page-60-2"></span>**[SWS\_TS\_14162]**{DRAFT} d

*Kind:* variable

<span id="page-60-3"></span>**[SWS\_TS\_14163]**{DRAFT} d

*Kind:* variable

*Symbol:* requestReceiptTimestamp

*Symbol:* responseOriginTimestamp

*Type:* [ara::tsync::Timestamp](#page-31-9)

*Type:* [ara::tsync::Timestamp](#page-31-9)

*Symbol:* responseReceiptTimestamp

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

*Symbol:* requestOriginTimestamp

*Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-59-5)

OriginTimestamp; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* egress timestamp of Pdelay\_Req in Virtual Local Time

*Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-59-5)

ReceiptTimestamp; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* ingress timestamp of Pdelay\_Resp in Virtual Local Time

*Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-59-5)

*Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-59-5)

Follow\_Up

*Syntax:* std::uint64\_t ara::tsync::PdelayInitiatorMeasurementType::request

*Syntax:* std::uint64\_t ara::tsync::PdelayInitiatorMeasurementType::response

*Syntax:* ara::tsync::Timestamp ara::tsync::PdelayInitiatorMeasurement

*Syntax:* ara::tsync::Timestamp ara::tsync::PdelayInitiatorMeasurement

*Description:* egress timestamp of Pdelay\_Resp in Global Time taken from the received Pdelay\_Resp\_

61 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Type::responseOriginTimestamp;

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Description:* ingress timestamp of Pdelay\_Req in Global Time taken from the received Pdelay\_Resp

Type::requestReceiptTimestamp;

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

<span id="page-61-0"></span>**[SWS\_TS\_14164]**{DRAFT} d

*Kind:* variable

*Type:* std::uint64\_t

<span id="page-61-1"></span>**[SWS\_TS\_14165]**{DRAFT} d

*Kind:* variable

<span id="page-61-2"></span>**[SWS\_TS\_14166]**{DRAFT} d

*Kind:* variable *Symbol:* pDelay

*Type:* std::uint32\_t

<span id="page-61-3"></span>**[SWS\_TS\_14167]**{DRAFT} d

*Kind:* variable *Symbol:* sequenceId

*Type:* std::uint16\_t

*Description:* currently valid pDelay value

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

*Symbol:* referenceLocalTimestamp

*Symbol:* referenceGlobalTimestamp

*Type:* [ara::tsync::Timestamp](#page-31-9)

*Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-59-5)

LocalTimestamp;

*Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-59-5)

*Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-59-5)

*Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-59-5)

*Description:* sequence Id of sent Pdelay\_Req frame

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* value of the Virtual Local Time of the reference Global Time Tuple

*Syntax:* std::uint64\_t ara::tsync::PdelayInitiatorMeasurementType::reference

*Syntax:* ara::tsync::Timestamp ara::tsync::PdelayInitiatorMeasurement Type::referenceGlobalTimestamp;

*Description:* value of the local instance of the Global Time of the reference Global Time Tuple

*Syntax:* std::uint32\_t ara::tsync::PdelayInitiatorMeasurementType::pDelay;

*Syntax:* std::uint16\_t ara::tsync::PdelayInitiatorMeasurementType::sequenceId;

62 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-62-0"></span>**8.4.1.4 PdelayResponderMeasurementType**

<span id="page-62-5"></span>*Symbol:* PdelayResponderMeasurementType

*Syntax:* struct ara::tsync::PdelayResponderMeasurementType final {...};

*Syntax:* std::uint64\_t ara::tsync::PdelayResponderMeasurementType::request

*Syntax:* std::uint64\_t ara::tsync::PdelayResponderMeasurementType::response

*Syntax:* std::uint64\_t ara::tsync::PdelayResponderMeasurementType::reference

*Description:* value of the Virtual Local Time of the reference Global Time Tuple used to convert request ReceiptTimestamp and responseOriginTimestamp into Global Time

63 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* Structure with detailed timing data for the pDelay Responder .

*Scope:* [struct ara::tsync::PdelayResponderMeasurementType](#page-62-5)

ReceiptTimestamp; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* ingress timestamp of Pdelay\_Req converted to Virtual Local Time

*Scope:* [struct ara::tsync::PdelayResponderMeasurementType](#page-62-5)

OriginTimestamp; *Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Description:* egress timestamp of Pdelay\_Resp converted to Virtual Local Time

*Scope:* [struct ara::tsync::PdelayResponderMeasurementType](#page-62-5)

LocalTimestamp;

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Scope:* namespace ara::tsync

*Symbol:* requestReceiptTimestamp

*Symbol:* responseOriginTimestamp

*Symbol:* referenceLocalTimestamp

<span id="page-62-1"></span>**[SWS\_TS\_00417]**{DRAFT} d

<span id="page-62-2"></span>**[SWS\_TS\_14170]**{DRAFT} d

*Kind:* variable

*Type:* std::uint64\_t

<span id="page-62-3"></span>**[SWS\_TS\_14171]**{DRAFT} d

*Kind:* variable

*Type:* std::uint64\_t

<span id="page-62-4"></span>**[SWS\_TS\_14172]**{DRAFT} d

*Kind:* variable

*Type:* std::uint64\_t

*Kind:* struct

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

<span id="page-63-2"></span>**[SWS\_TS\_14173]**{DRAFT} d

*Kind:* variable

<span id="page-63-3"></span>**[SWS\_TS\_14174]**{DRAFT} d

*Kind:* variable *Symbol:* sequenceId

*Type:* std::uint16\_t

<span id="page-63-1"></span>**[SWS\_TS\_00419]**{DRAFT} d

*Scope:* namespace ara::tsync

c*[\(RS\\_TS\\_00034,](#page-15-0) [RS\\_TS\\_00029\)](#page-15-4)*

*Kind:* class

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

*Symbol:* referenceGlobalTimestamp

*Type:* [ara::tsync::Timestamp](#page-31-9)

*Scope:* [struct ara::tsync::PdelayResponderMeasurementType](#page-62-5)

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Scope:* [struct ara::tsync::PdelayResponderMeasurementType](#page-62-5)

*Description:* sequence Id of received Pdelay\_Req frame

<span id="page-63-0"></span>**8.4.2 Provider TimeBase Validation Notification**

*Symbol:* ProviderTimeBaseValidationNotification

gfddfgfdg

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Syntax:* ara::tsync::Timestamp ara::tsync::PdelayResponderMeasurement Type::referenceGlobalTimestamp;

*Description:* value of the local instance of the Global Time of the reference Global Time Tuple used to

*Syntax:* std::uint16\_t ara::tsync::PdelayResponderMeasurementType::sequenceId;

*Syntax:* class ara::tsync::ProviderTimeBaseValidationNotification {...};

*Description:* Callback interface to notify (Validator) Application about the availability of a new data block

64 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Header file:* #include "ara/tsync/provider\_time\_base\_validation\_notification.h"

<span id="page-63-4"></span>recorded for the Time Base.

convert requestReceiptTimestamp and responseOriginTimestamp into Global Time

<span id="page-64-0"></span>**8.4.2.1 SetPdelayResponderData**

*Symbol:* SetPdelayResponderData(const PdelayResponderMeasurementType &measurementData)

*Syntax:* virtual void ara::tsync::ProviderTimeBaseValidationNotification::Set

*Parameters (in):* measurementData Detailed timing data for the pDelay Responder

<span id="page-64-7"></span>PdelayResponderData (const [PdelayResponderMeasurementType](#page-62-5) &measurement

<span id="page-64-6"></span>MasterTimingData (const [TimeMasterMeasurementType](#page-56-7) &measurementData)=0;

*Scope:* [class ara::tsync::ProviderTimeBaseValidationNotification](#page-63-4)

*Header file:* #include "ara/tsync/provider\_time\_base\_validation\_notification.h"

*Description:* Provide the recorded data block for the pPelay Responder of the Time Base.

*Symbol:* SetMasterTimingData(const TimeMasterMeasurementType &measurementData)

*Syntax:* virtual void ara::tsync::ProviderTimeBaseValidationNotification::Set

*Parameters (in):* measurementData Detailed data for validation of the Time Master

*Syntax:* class ara::tsync::ConsumerTimeBaseValidationNotification {...};

*Description:* Callback interface to notify Consumer Application about the availability of a new data block

65 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Header file:* #include "ara/tsync/consumer\_time\_base\_validation\_notification.h"

<span id="page-64-8"></span>recorded for the Time Base. .

*Scope:* [class ara::tsync::ProviderTimeBaseValidationNotification](#page-63-4)

<span id="page-64-2"></span>**8.4.3 Consumer TimeBase Provider Notification**

*Symbol:* ConsumerTimeBaseValidationNotification

*Header file:* #include "ara/tsync/provider\_time\_base\_validation\_notification.h" *Description:* Provide the recorded data block for the Time Master of the Time Base.

Data)=0;

<span id="page-64-4"></span>**[SWS\_TS\_00423]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_TS\\_00034,](#page-15-0) [RS\\_TS\\_00029\)](#page-15-4)*

<span id="page-64-1"></span>**8.4.2.2 SetMasterTimingData**

<span id="page-64-3"></span>**[SWS\_TS\_00421]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_TS\\_00034,](#page-15-0) [RS\\_TS\\_00029\)](#page-15-4)*

<span id="page-64-5"></span>**[SWS\_TS\_00428]**{DRAFT} d

*Scope:* namespace ara::tsync

c*[\(RS\\_TS\\_00034,](#page-15-0) [RS\\_TS\\_00030\)](#page-15-2)*

*Kind:* class

<span id="page-65-0"></span>**8.4.3.1 SetPdelayInitiatorData**

*Symbol:* SetPdelayInitiatorData(const PdelayInitiatorMeasurementType &measurementData)

*Parameters (in):* measurementData Detailed timing data for the pDelay Initiator

*Symbol:* SetSlaveTimingData(const TimeSlaveMeasurementType &measurementData)

*Syntax:* virtual void ara::tsync::ConsumerTimeBaseValidationNotification::Set

*Parameters (in):* measurementData Detailed data for validation of the Time Slave

*Scope:* [class ara::tsync::ConsumerTimeBaseValidationNotification](#page-64-8)

*Header file:* #include "ara/tsync/consumer\_time\_base\_validation\_notification.h" *Description:* Provide the recorded data block for the Time Slave of the Time Base.

*Syntax:* struct ara::tsync::TimePrecisionMeasurement final {...};

<span id="page-65-10"></span>5

66 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Syntax:* virtual void ara::tsync::ConsumerTimeBaseValidationNotification::Set

<span id="page-65-9"></span>PdelayInitiatorData (const [PdelayInitiatorMeasurementType](#page-59-5) &measurement

<span id="page-65-8"></span>SlaveTimingData (const [TimeSlaveMeasurementType](#page-57-5) &measurementData)=0;

*Scope:* [class ara::tsync::ConsumerTimeBaseValidationNotification](#page-64-8)

*Header file:* #include "ara/tsync/consumer\_time\_base\_validation\_notification.h" *Description:* Provide the recorded data block for the pPelay Initiator of the Time Base.

Data)=0;

<span id="page-65-6"></span>**[SWS\_TS\_00422]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_TS\\_00034,](#page-15-0) [RS\\_TS\\_00030\)](#page-15-2)*

<span id="page-65-1"></span>**8.4.3.2 SetSlaveTimingData**

<span id="page-65-5"></span>**[SWS\_TS\_00420]**{DRAFT} d

*Kind:* function

*Return value:* None

<span id="page-65-3"></span>**8.5.1 Type definitions**

*Kind:* struct

<span id="page-65-7"></span>**[SWS\_TS\_01400]** d

c*[\(RS\\_TS\\_00034,](#page-15-0) [RS\\_TS\\_00030\)](#page-15-2)*

<span id="page-65-2"></span>**8.5 C++ Time Precision Interface**

<span id="page-65-4"></span>**8.5.1.1 TimePrecisionMeasurement type**

*Symbol:* TimePrecisionMeasurement *Scope:* namespace ara::tsync

4

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

*Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-65-10)

*Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-65-10)

*Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-65-10)

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

Range: 0..999999999 (4 Byte)

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

<span id="page-66-4"></span><span id="page-66-3"></span>Range: 0..4294967295 (4 Byte)

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

<span id="page-66-2"></span>**[SWS\_TS\_01402]** d

*Kind:* variable

*Symbol:* glbNanoSeconds

*Type:* std::uint32\_t

<span id="page-66-0"></span>**[SWS\_TS\_01403]**{DRAFT} d

*Kind:* variable *Symbol:* timeBaseStatus

*Type:* std::uint8\_t

<span id="page-66-1"></span>**[SWS\_TS\_01401]** d

*Kind:* variable *Symbol:* glbSeconds

*Type:* std::uint32\_t

*Description:* Structure with detailed data for precision measurement of the Time Slave .

*Syntax:* std::uint32\_t ara::tsync::TimePrecisionMeasurement::glbSeconds;

*Description:* Seconds of the Local Time Base directly after synchronization with the Global Time Base.

*Syntax:* std::uint32\_t ara::tsync::TimePrecisionMeasurement::glbNanoSeconds;

*Syntax:* std::uint8\_t ara::tsync::TimePrecisionMeasurement::timeBaseStatus;

<span id="page-66-5"></span>5

67 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Description:* Nanoseconds of the Local Time Base directly after synchronization with the Global Time Base.

4 *Description:* TimeBaseStatus Time Base Status of the Local Time Base directly after synchronization with

*Syntax:* std::uint32\_t ara::tsync::TimePrecisionMeasurement::virtualLocalTime

*Description:* Least significant 32 bit of the Virtual Local Time directly after synchronization with the Global

*Syntax:* std::int16\_t ara::tsync::TimePrecisionMeasurement::rateDeviation;

<span id="page-67-5"></span>5

68 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

GLOBAL\_TIME\_BASE bit is set. .

c*[\(RS\\_TS\\_00034,](#page-15-0) [RS\\_TS\\_00021\)](#page-14-3)*

*Symbol:* virtualLocalTimeLow

*Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-65-10)

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

<span id="page-67-4"></span>Range: 0..4294967295 (4 Byte)

<span id="page-67-3"></span>Low;

Time Base.

*Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-65-10)

*Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-65-10)

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

Range: 0..+-32000 (2 Byte)

*Description:* Calculated Rate Deviation directly after rate deviation measurement.

<span id="page-67-0"></span>**[SWS\_TS\_01404]** d

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

<span id="page-67-2"></span>**[SWS\_TS\_01406]** d

*Kind:* variable *Symbol:* locSeconds

<span id="page-67-1"></span>**[SWS\_TS\_01405]** d

*Kind:* variable *Symbol:* rateDeviation

*Type:* std::int16\_t

*Kind:* variable

*Type:* std::uint32\_t

the Global Time Base TIMEOUT 0x01 Bit 0 (LSB): 0x00: No Timeout on receiving

status bits, although not every combination is possible, i.e. any of the bits TIMEOUT, TIMELEAP\_FUTURE, TIMELEAP\_PAST and SYNC\_TO\_GATEWAY can only be set if the

Synchronisation Messages 0x01: Timeout on receiving Synchronisation Messages SYNC\_TO\_ GATEWAY 0x04 Bit 2 0x00: Local Time Base is synchronous to Global Time Master 0x04: Local Time Base updates are based on a Time Gateway below the Global Time Master GLOBAL\_TIME\_BASE 0x08 Bit 3 0x00: Local Time Base is based on Local Time Base reference clock only (never synchronized with Global Time Base) 0x08: Local Time Base was at least synchronized with Global Time Base one time TIMELEAP\_FUTURE 0x10 Bit 4 0x00: No leap into the future within the received time for Time Base 0x10: Leap into the future within the received time for Time Base exceeds a configured threshold TIMELEAP\_PAST 0x20 Bit 5 0x00: No leap into the past within the received time for Time Base 0x20: Leap into the past within the received time for Time Base exceeds a configured threshold Description Bit 1, 6, and 7 are always 0 (reserved for future usage) Variables of this type are used to express if and how a Local Time Base is synchronized to the Global Time Master. The type is a bitfield of individual

4

*Syntax:* std::uint32\_t ara::tsync::TimePrecisionMeasurement::locSeconds;

*Description:* Seconds of the Local Time Base directly before synchronization with the Global Time Base.

*Syntax:* std::uint32\_t ara::tsync::TimePrecisionMeasurement::locNanoSeconds;

*Description:* Nanoseconds of the Local Time Base directly before synchronization with the Global Time

*Syntax:* std::uint32\_t ara::tsync::TimePrecisionMeasurement::pathDelay;

69 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

*Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-65-10)

*Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-65-10)

*Description:* Current propagation delay in nanoseconds.

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

Range: 0..4294967295 (4 Byte)

Base.

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

<span id="page-68-3"></span>Range: 0..999999999 (4 Byte)

<span id="page-68-2"></span>Range: 0..4294967295 (4 Byte)

*Type:* std::uint32\_t

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

c*[\(RS\\_TS\\_00034\)](#page-15-0)*

<span id="page-68-1"></span>**[SWS\_TS\_01408]** d

*Kind:* variable *Symbol:* pathDelay

*Type:* std::uint32\_t

<span id="page-68-0"></span>**[SWS\_TS\_01407]** d

*Kind:* variable

*Symbol:* locNanoSeconds

*Type:* std::uint32\_t

can be set by means of the method setRateCorrection(). false: rate correction cannot be set by method setRate

true: rate correction can be set by method setRate

correction cancels out the rate and time deviation. Unit:

this value will be corrected by a linear reduction over a defined timespan. Values equal and greater than this value will be corrected by immediately setting the correct

time and rate in form of a jump. Unit: seconds.

<span id="page-69-0"></span>**A Mentioned Class Tables**

*Class* **TimeSyncCorrection**

*Base ARObject*

allowProvider RateCorrection

offsetCorrection AdaptionInterval

offsetCorrection JumpThreshold

rateCorrections

<span id="page-69-5"></span>Measurement Duration

rateDeviation Measurement Duration

<span id="page-69-3"></span>cyclicBackup Interval

persistency Deployment Element

<span id="page-69-2"></span>timeBase Provider

Per

classes mentioned in the context of this document.

*Aggregated by* SynchronizedTimeBaseProvider.timeSyncCorrection *Attribute Type Mult. Kind Note*

*Class* **TimeBaseProviderToPersistencyMapping**

*Attribute Type Mult. Kind Note*

PersistencyDeployment

SynchronizedTimeBase

*Aggregated by* ARPackage.element

Element

Provider

For the sake of completeness, this chapter contains class tables representing meta-

<span id="page-69-8"></span><span id="page-69-4"></span>Boolean 0..1 attr Defines whether the rate correction value of a Time Base

Correction().

Correction().

seconds.

PositiveInteger 0..1 attr Number of simultaneous rate measurements to determine

TimeValue 0..1 attr Time span used to calculate the rate deviation. Unit: seconds.

<span id="page-69-1"></span>**Table A.1: TimeSyncCorrection**

PersistencyDeploymentElement for the purpose of storing and retrieving the time value.

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadablePackageElement*

TimeValue 0..1 attr Time interval in seconds to store the time base value

retrieved from.

Provider.

periodically to persistence.

0..1 ref This reference represents the PersistencyDeployment

0..1 ref This reference represents the mapped TimeBase

Element where the time value shall be stored in and

*Base ARElement*, *ARObject*, *CollectableElement*, *FunctionalClusterInteractsWithFunctionalClusterMapping*,

**Table A.2: TimeBaseProviderToPersistencyMapping**

70 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::TimeSync

**Tags:**atp.recommendedPackage=FCInteractions

*Note* This meta-class represents the ability to define a mapping between a TimeBaseProvider and a

the current rate deviation.

<span id="page-69-6"></span>TimeValue 0..1 attr Threshold for the correction method. Deviations below

<span id="page-69-7"></span>TimeValue 0..1 attr Defines the interval during which the adaptive rate

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::TimeSync *Note* This meta-class represents the attributes used for the correction of time synchronization.

*Class* **GlobalTimeDomain**

*Aggregated by* ARPackage.element

globalTime CorrectionProps

globalTime Domain Property

<span id="page-70-1"></span>globalTime Master

globalTimeSub Domain

network SegmentId

offsetTime Domain

*Package* M2::AUTOSARTemplates::SystemTemplate::GlobalTime *Note* This represents the ability to define a global time domain.

*Attribute Type Mult. Kind Note*

*Element*, *Referrable*

GlobalTimeCorrection

AbstractGlobalTime DomainProps

NetworkSegment Identification

Props

<span id="page-70-0"></span>**Tags:**atp.recommendedPackage=GlobalTimeDomains

*Base ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

debounceTime TimeValue 0..1 attr Defines the minimum amount of time between two time

domainId PositiveInteger 1 attr This represents the ID of the GlobalTimeDomain used in

gateway GlobalTimeGateway \* aggr A GlobalTimeGateway may exist in the context of a

sync messages are transmitted.

management.

Point.shortLabel

another.

**Tags:**

**Tags:**

[GlobalTimeMaster](#page-71-2) 0..1 aggr This represents the single master of a GlobalTime

receiver.

**Tags:**

[GlobalTimeDomain](#page-70-0) \* ref By this means it is possible to create a hierarchy of sub

**Tags:**

domain.

5

71 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

[GlobalTimeDomain](#page-70-0) 0..1 ref Reference to a synchronized time domain this offset time

time domain.

the network messages sent on behalf of global time

GlobalTimeDomain to actively update the global time information as it is routed from one GlobalTimeDomain to

atp.Splitkey=gateway.shortName, gateway.variation

atp.Splitkey=globalTimeDomainProperty, globalTime

Domain. A GlobalTimeDomain may have no GlobalTime Domain.master, e.g. when it gets its time from a GPS

atp.Splitkey=globalTimeMaster.shortName, globalTime

Domains where one global time domain can declare one or more other global time domains as its subDomains.

atp.Splitkey=globalTimeSubDomain.globalTimeDomain, globalTimeSubDomain.variationPoint.shortLabel

domain is based on. The reference source is the offset time domain. The reference target is the synchronized

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

DomainProperty.variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

0..1 aggr Defines the numerical identification of a GlobalTime sub

vh.latestBindingTime=postBuild

0..1 aggr Defintion of attributes for rate and offset correction.

0..1 aggr Additional properties of the GlobalTimeDomain.

vh.latestBindingTime=postBuild

Master.variationPoint.shortLabel vh.latestBindingTime=postBuild

vh.latestBindingTime=postBuild

time information from a GlobalTimeMaster to a the

associated GlobalTimeSlaves.

directly to sub domains.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

1 ref The GlobalTimeMaster is bound to the Communication

message and the next periodic message.

as the root of global time information.

1 ref The GlobalTimeSlave is bound to the Communication

vh.latestBindingTime=postBuild

Triggering.variationPoint.shortLabel vh.latestBindingTime=postBuild

atp.Splitkey=pduTriggering.pduTriggering, pdu

TimeDomain. A GlobalTimeDomain may have no Global TimeDomain.slaves, e.g. when it propagates its time

atp.Splitkey=slave.shortName, slave.variationPoint.short

the time synchronization gets lost in the scope of the time

4

**Tags:**

**Tags:**

Label

TimeValue 0..1 attr This attribute describes the timeout for the situation that

domain.

Connector.

Boolean 1 attr If set to TRUE, the GlobalTimeMaster is supposed to act

Connector.

TimeValue 0..1 attr Defines the minimum time between an "immediate"

<span id="page-71-2"></span>**Table A.3: GlobalTimeDomain**

*Subclasses* GlobalTimeCanMaster, GlobalTimeEthMaster, GlobalTimeFrMaster, UserDefinedGlobalTimeMaster

syncPeriod TimeValue 1 attr This represents the period. Unit: seconds

*Subclasses* GlobalTimeCanSlave, GlobalTimeEthSlave, GlobalTimeFrSlave, UserDefinedGlobalTimeSlave

5

72 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-71-3"></span>**Table A.4: GlobalTimeMaster**

pduTriggering PduTriggering 0..1 ref This PduTriggering will be taken to transmit the global

<span id="page-71-4"></span>slave [GlobalTimeSlave](#page-71-3) \* aggr This represents the collections of slaves of the Global

*Class* **GlobalTimeDomain**

*Class GlobalTimeMaster* (abstract)

*Aggregated by* [GlobalTimeDomain.](#page-70-0)[globalTimeMaster](#page-70-1)

Communication Connector

*Class GlobalTimeSlave* (abstract)

*Aggregated by* [GlobalTimeDomain.](#page-70-0)[slave](#page-71-4)

Communication Connector

*Package* M2::AUTOSARTemplates::SystemTemplate::GlobalTime *Note* This represents the generic concept of a global time master. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::GlobalTime *Note* This represents the generic concept of a global time slave. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

<span id="page-71-0"></span>syncLoss Timeout

communication Connector

<span id="page-71-1"></span>isSystemWide GlobalTime Master

communication Connector

immediate ResumeTime

between the current Local Time Base value and a newly

where the time difference to the previous received value has to remain within the bounds of timeLeapFuture Threshold and timeLeapPastThreshold until that Time

between the current Local Time Base value and a newly

received Global Time Base value.

received Global Time Base value.

Base is considered healed.

4

TimeValue 0..1 attr Rx timeout for the follow-up message.

TimeValue 0..1 attr Defines the maximum allowed positive difference

TimeValue 0..1 attr Defines the maximum allowed negative difference

**Table A.5: GlobalTimeSlave**

73 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-72-2"></span>PositiveInteger 0..1 attr Defines the required number of updates to the Time Base

*Class GlobalTimeSlave* (abstract)

followUp TimeoutValue

timeLeap HealingCounter

<span id="page-72-1"></span>timeLeapPast Threshold

<span id="page-72-0"></span>timeLeapFuture Threshold

<span id="page-73-0"></span>**B Interfaces to other Functional Clusters (informative)**

**Note:** This is chapter is created in the scope of the new SWS document template and

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapters [8](#page-31-0) can also be used for

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

74 of 74 Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

provider. Additional interfaces, parameters and return values can be added.

in the current version is not applicable.

interaction between Functional Clusters.

<span id="page-73-2"></span>**B.2 Interface Tables**

might depend e.g. on the used Operating System.

<span id="page-73-1"></span>**B.1 Overview**