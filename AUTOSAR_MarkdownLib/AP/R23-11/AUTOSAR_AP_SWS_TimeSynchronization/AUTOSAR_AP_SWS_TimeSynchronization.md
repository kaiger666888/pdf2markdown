• Start of transmission of sync message

• List of Adaptive Platform Functional

• Support for restorage of Global Time from persistent memory added

• Several minor clarifications and

• Document clean-up, Title changed

• Review findings (terminology, typos, etc.)

• TSYNC API redesign and requirments

• Document adapted to new template

• Terminology clarification and cleanup

• Harmomized with CP and RS

• Chapter "9 Sequence diagrams" temporarily deleted for clean-up

**Document Title** Specification of Time

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 880

Synchronization

**Document Change History**

updated

Clusters added

corrections

purposes

resolved

updates

5

1 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

Documents

• Uptraces updated

• Application errors added

• Requirements traceability changed to Foundation RS TimeSync specification

• Changed Document Status from Final to

• Functional description detached from

• Class design changed to ensure type

• API related sections moved from chapter

• Improved resource discovery

• Minor changes and bugfixes

• Minor changes and bugfixes

• Add Time Validation

published

actual API

• Editorial changes

7 to chapter 8

• Initial release

2 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

safety

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other Functional Clusters](#page-13-0) 14

[6 Requirements Tracing](#page-16-0) 17

[7 Functional specification](#page-20-0) 21

4 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[7.1 General Overview of TS](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.1 Base functionality of every Time Base](#page-21-0) . . . . . . . . . . . . . . 22 [7.1.1.1 Time Base Status](#page-21-1) . . . . . . . . . . . . . . . . . . . . . 22 [7.1.1.2 Rate Deviation](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.1.3 Clock Time Value](#page-21-3) . . . . . . . . . . . . . . . . . . . . . 22 [7.1.2 Status Flags of TBRs](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.3 Time Synchronization and Protocols](#page-22-1) . . . . . . . . . . . . . . . 23 [7.2 Functional cluster life cycle](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.1 Startup](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.1.1 Default values](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.2 Shutdown](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.3 Normal Operation](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3.1 Introduction](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3.1.1 Time Base Manifestations](#page-25-0) . . . . . . . . . . . . . . . . 26 [7.3.2 Roles of the Time Base Resources](#page-25-1) . . . . . . . . . . . . . . . 26 [7.3.2.1 Global Time Master](#page-25-2) . . . . . . . . . . . . . . . . . . . 26

[5.1 Provided Interfaces](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2 Required Interfaces](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . . 11 [3.2 Further applicable specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Known limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.1.1 Configuration](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.1.2 Time Gateway](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.1.3 Out of Scope](#page-11-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.1.4 Security](#page-11-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.1.5 Offset Time Bases](#page-11-6) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.3 Recommendation](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[2.1 Acronyms and Abbreviations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2 Definitions](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.1 ara::core::SteadyClock](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.2 Time Base Application](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[7.3.2.2 Time Slave](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.3.3 Time Base Resources](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . 27 [7.3.3.1 Slave Time Bases](#page-26-2) . . . . . . . . . . . . . . . . . . . . 27 [7.3.4 Immediate Time Synchronization](#page-27-0) . . . . . . . . . . . . . . . . . 28 [7.3.5 User Data](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.3.6 Time Correction](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.3.6.1 Rate Correction for Time Slaves](#page-27-3) . . . . . . . . . . . . 28 [7.3.6.2 Offset Correction for Time Consumer](#page-29-0) . . . . . . . . . . 30 [7.3.6.3 Rate Correction for Global Time Masters](#page-31-0) . . . . . . . . 32 [7.3.7 Notifications of Time Base Consumer](#page-31-1) . . . . . . . . . . . . . . 32 [7.3.7.1 Status flags notification](#page-31-2) . . . . . . . . . . . . . . . . . 32 [7.3.7.2 Synchronization status notification](#page-32-0) . . . . . . . . . . . 33 [7.3.7.3 LeapJump notification](#page-32-1) . . . . . . . . . . . . . . . . . . 33 [7.3.8 Global Time Precision Measurement Support](#page-32-2) . . . . . . . . . . 33 [7.3.9 Global Time Validation Measurement Support](#page-33-0) . . . . . . . . . 34

[8 API specification](#page-36-0) 37

5 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[8.1 API Common Data Types](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.1.1 Timestamp](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.1.2 TimeBase struct](#page-36-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.1.2.1 rep](#page-36-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.1.2.2 period](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.1.2.3 duration](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.1.2.4 time\\_point](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.1.2.5 is\\_steady](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.1.3 LeapJump](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.1.4 SynchronizationStatus](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . 39 [8.2 Common Function Definition of Time Bases Provider](#page-39-0) . . . . . . . . . . . 40 [8.2.1 SynchronizedTimeBaseProvider](#page-39-1) . . . . . . . . . . . . . . . . . 40 [8.2.1.1 Special member functions](#page-39-2) . . . . . . . . . . . . . . . . 40 [8.2.1.2 SetTime](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.2.1.3 UpdateTime](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.2.1.4 GetCurrentTime](#page-42-1) . . . . . . . . . . . . . . . . . . . . . 43 [8.2.1.5 SetRateCorrection](#page-43-0) . . . . . . . . . . . . . . . . . . . . 44 [8.2.1.6 GetRateCorrection](#page-43-1) . . . . . . . . . . . . . . . . . . . . 44 [8.2.1.7 SetUserData](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . 44 [8.2.1.8 GetUserData](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . 45 [8.2.1.9 RegisterTimeValidationNotification](#page-44-1) . . . . . . . . . . . 45 [8.2.1.10 UnregisterTimeValidationNotification](#page-45-0) . . . . . . . . . . 46 [8.2.2 OffsetTimeBaseProvider](#page-45-1) . . . . . . . . . . . . . . . . . . . . . 46 [8.2.2.1 Special member functions](#page-46-0) . . . . . . . . . . . . . . . . 47 [8.2.2.2 SetOffsetTime](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . 48 [8.2.2.3 GetCurrentTime](#page-48-0) . . . . . . . . . . . . . . . . . . . . . 49 [8.2.2.4 SetRateCorrection](#page-48-1) . . . . . . . . . . . . . . . . . . . . 49 [8.2.2.5 GetRateCorrection](#page-49-0) . . . . . . . . . . . . . . . . . . . . 50 [8.2.2.6 SetUserData](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . 50

[8.2.2.7 GetUserData](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . 51 [8.2.2.8 RegisterTimeValidationNotification](#page-50-1) . . . . . . . . . . . 51 [8.2.2.9 UnregisterTimeValidationNotification](#page-51-0) . . . . . . . . . . 52

[8.3 Common Function Definition of Time Bases Consumer](#page-51-1) . . . . . . . . . . 52 [8.3.1 SynchronizedTimeBaseConsumer](#page-51-2) . . . . . . . . . . . . . . . . 52 [8.3.1.1 Special member functions](#page-51-3) . . . . . . . . . . . . . . . . 52 [8.3.1.2 GetCurrentTime](#page-53-0) . . . . . . . . . . . . . . . . . . . . . 54 [8.3.1.3 GetRateDeviation](#page-54-0) . . . . . . . . . . . . . . . . . . . . . 55 [8.3.1.4 GetTimeWithStatus](#page-54-1) . . . . . . . . . . . . . . . . . . . . 55 [8.3.1.5 RegisterStatusChangeNotifier](#page-55-0) . . . . . . . . . . . . . . 56 [8.3.1.6 UnregisterStatusChangeNotifier](#page-55-1) . . . . . . . . . . . . . 56 [8.3.1.7 RegisterSynchronizationStateChangeNotifier](#page-56-0) . . . . . 57 [8.3.1.8 UnregisterSynchronizationStateChangeNotifier](#page-56-1) . . . . 57 [8.3.1.9 RegisterTimeLeapNotifier](#page-56-2) . . . . . . . . . . . . . . . . 57 [8.3.1.10 UnregisterTimeLeapNotifier](#page-57-0) . . . . . . . . . . . . . . . 58 [8.3.1.11 RegisterTimeValidationNotification](#page-57-1) . . . . . . . . . . . 58 [8.3.1.12 UnregisterTimeValidationNotification](#page-58-0) . . . . . . . . . . 59 [8.3.1.13 RegisterTimePrecisionMeasurementNotifier](#page-58-1) . . . . . . 59 [8.3.1.14 UnregisterTimePrecisionMeasurementNotifier](#page-59-0) . . . . . 60 [8.3.2 SynchronizedTimeBaseStatus](#page-59-1) . . . . . . . . . . . . . . . . . . 60 [8.3.2.1 Special member functions](#page-59-2) . . . . . . . . . . . . . . . . 60 [8.3.2.2 GetCreationTime](#page-62-0) . . . . . . . . . . . . . . . . . . . . . 63 [8.3.2.3 GetSynchronizationStatus](#page-62-1) . . . . . . . . . . . . . . . . 63 [8.3.2.4 GetLeapJump](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . . 63 [8.3.2.5 GetUserData](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . 64

[8.4 Errors](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [8.4.1 Time Synchronization error codes](#page-63-2) . . . . . . . . . . . . . . . . 64 [8.4.2 TsyncException class](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . 65 [8.4.2.1 TsyncException::TsyncException](#page-64-1) . . . . . . . . . . . . 65 [8.4.3 GetTsyncErrorDomain function](#page-65-0) . . . . . . . . . . . . . . . . . . 66 [8.4.4 MakeErrorCode function](#page-65-1) . . . . . . . . . . . . . . . . . . . . . 66 [8.4.5 TsyncErrorDomain class](#page-65-2) . . . . . . . . . . . . . . . . . . . . . 66 [8.4.5.1 TsyncErrorDomain::TsyncErrorDomain](#page-66-0) . . . . . . . . . 67 [8.4.5.2 TsyncErrorDomain::Name](#page-66-1) . . . . . . . . . . . . . . . . 67 [8.4.5.3 TsyncErrorDomain::Message](#page-67-0) . . . . . . . . . . . . . . 68 [8.4.5.4 TsyncErrorDomain::ThrowAsException](#page-67-1) . . . . . . . . . 68

[8.5 C++ Time Validation Interface](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.5.1 Type definitions](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.5.1.1 TimeMasterMeasurementType](#page-68-2) . . . . . . . . . . . . . 69 [8.5.1.2 TimeSlaveMeasurementType](#page-69-0) . . . . . . . . . . . . . . 70 [8.5.1.3 PdelayInitiatorMeasurementType](#page-71-0) . . . . . . . . . . . . 72 [8.5.1.4 PdelayResponderMeasurementType](#page-74-0) . . . . . . . . . . 75 [8.5.2 Provider TimeBase Validation Notification](#page-76-0) . . . . . . . . . . . . 77 [8.5.2.1 SetPdelayResponderData](#page-76-1) . . . . . . . . . . . . . . . . 77 [8.5.2.2 SetMasterTimingData](#page-77-0) . . . . . . . . . . . . . . . . . . 78 [8.5.3 Consumer TimeBase Provider Notification](#page-77-1) . . . . . . . . . . . 78

6 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[8.5.3.1 SetPdelayInitiatorData](#page-78-0) . . . . . . . . . . . . . . . . . . 79 [8.5.3.2 SetSlaveTimingData](#page-78-1) . . . . . . . . . . . . . . . . . . . 79

[8.6 C++ Time Precision Interface](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.6.1 Type definitions](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.6.1.1 TimePrecisionMeasurement type](#page-79-2) . . . . . . . . . . . . 80

[A Mentioned Class Tables](#page-82-0) 83

[B Interfaces to other Functional Clusters \(informative\)](#page-86-0) 87

[C Change history of AUTOSAR traceable items](#page-87-0) 88

7 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[C.1 Traceable item history of this document according to AUTOSAR Re-](#page-87-1)

[B.1 Overview](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [B.2 Interface Tables](#page-86-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87

[lease R23-11](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [C.1.1 Added Specification Items in R23-11](#page-87-2) . . . . . . . . . . . . . . . 88 [C.1.2 Changed Specification Items in R23-11](#page-87-3) . . . . . . . . . . . . . 88 [C.1.3 Deleted Specification Items in R23-11](#page-87-4) . . . . . . . . . . . . . . 88

<span id="page-7-0"></span>**1 Introduction and functional overview**

retrieve the time information synchronized with other entities / ECUs.

AUTOSAR Time synchronization Protocol (see [\[1\]](#page-10-3)).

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

8 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

fication [\[2\]](#page-10-4) (from now on referred to as StbM). The classification is the following:

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

<span id="page-8-1"></span>**2.1 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

[\[4\]](#page-10-6).

The glossary below includes acronyms, abbreviations and definitions relevant to the Time Synchronization module that are not included in the [\[3,](#page-10-5) AUTOSAR glossary] or in

<span id="page-8-2"></span>backupTimestamp Value of the Global Time which is stored into persistent memory

<span id="page-8-3"></span>Clock Update Counter Counter value belonging to the Time Base, that indicates a Time

DST Daylight Saving Time, also know as Day Light Saving (abbre-

Base.

gPTP Generalized Precision Time Protocol

NTP Network Time Protocol OS Operating System

PTP Precision Time Protocol

TBR Time Base Resource

TS Time Synchronization

StbM Synchronized Time Base Manager

<span id="page-8-8"></span>TCorrInt OffsetCorrectionAdaptionInterval TG Received value of the Global Time.

sages).

<span id="page-8-9"></span>TSP A bus specific Time Synchronization Provider. TV Current value of the Virtual Local Time.

Base update.

Pdelay Propagation/path delay as given in IEEE 802.1AS

roc Rate for time offset elimination via Rate Adaption.

rrc Current rate for correcting the local instance of the Time Base.

<span id="page-8-6"></span><span id="page-8-4"></span>TGStart Global Time part of the Updated Rx Time Tuple taken at the start of a Rate Correction measurement. TGStop Global Time part of the Updated Rx Time Tuple taken at the end of a Rate Correction measurement. Timesync Time Synchronization (Refers to the action of Synchronizing

TLSync Value of the local instance of the Time Base before the new value of the Global Time is applied.

<span id="page-8-5"></span>TVStart Virtual Local Time part of the Updated Rx Time Tuple taken at

<span id="page-8-7"></span>TVStop Virtual Local Time part of the Updated Rx Time Tuple taken at

9 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

the start of a Rate Correction measurement.

the end of a Rate Correction measurement.

PdelayReq Propagation / path delay request message PdelayResp Propagation / path delay response message PdelayRespF ollowUp Propagation / path delay Follow-Up message Sync Time synchronization message (Sync)

and used at startup for calculating the initial value of the Time

viated DLS), is the practice of advancing clocks during summer months so that evening daylight lasts longer, while sacrificing normal sunrise times. Typically, regions that use daylight saving time adjust clocks forward one hour close to the start of spring and ad-

the Time by means of a time synchronization protocol/bus/mes-

just them backward in the autumn to standard time.

**Abbreviation / Acronym: Description:**

<span id="page-9-0"></span>**2.2 Definitions**

<span id="page-9-1"></span>**2.2.1 ara::core::SteadyClock**

<span id="page-9-2"></span>**2.2.2 Time Base Application**

information.

2. **Notification Application**

1. **Active Application**

TVSync Value of the Virtual Local Time UTC Coordinated Universal Time

**Definition:** TS is using ara::core::SteadyClock as the basis for its interfaces and for synchronization with the daemon process realizing the time-sync protocol.

• To update the Time Base maintained by a TBR, according to application

This kind of Application autonomously calls the TS either:

This feature will be provided at a later release/version of the TS.

10 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

• To read time information from the TBRs

<span id="page-10-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_AP\_RS\_General

AUTOSAR\_AP\_SWS\_Core

<https://www.iso.org>

<span id="page-10-13"></span>[11] Specification of Manifest

<span id="page-10-6"></span>[4] Requirements on Time Synchronization AUTOSAR\_FO\_RS\_TimeSync

<span id="page-10-8"></span>[6] Specification of Adaptive Platform Core

AUTOSAR\_AP\_EXP\_SWArchitecture

(POSIX(R)) Base Specifications, Issue 7

<span id="page-10-5"></span>[3] Glossary

<span id="page-10-3"></span>[1] Time Synchronization Protocol Specification AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-10-4"></span>[2] Specification of Synchronized Time-Base Manager

<span id="page-10-7"></span>[5] General Requirements specific to Adaptive Platform

<span id="page-10-9"></span>[7] Explanation of Adaptive Platform Software Architecture

<http://pubs.opengroup.org/onlinepubs/9699919799/>

<span id="page-10-12"></span>[10] Specification of Time Synchronization over Ethernet AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

AUTOSAR\_AP\_TPS\_ManifestSpecification

<span id="page-10-2"></span>**3.2 Further applicable specification**

<span id="page-10-10"></span>[8] ISO/IEC 14882:2011, Information technology – Programming languages – C++

<span id="page-10-11"></span>[9] Standard for Information Technology–Portable Operating System Interface

NOTE: [\[5,](#page-10-7) RS-RSGeneral] is listed here as an input document because it applies to SWS TimeSync as well as to all SWS documents of the Adaptive Platform. Since it

AUTOSAR provides a core specification [\[6,](#page-10-8) SWS AdaptiveCore] which is also applicable for Time Synchronization. The chapter "General requirements for all Functional Clusters" of this specification shall be considered as an additional and required

11 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

includes only non-functional requirements the tracing is not necessary.

specification for implementation of Time Synchronization.

AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-0"></span>**4 Constraints and assumptions**

Please refer to the corresponding model elements.

modules) are out of the scope of this module.

The Time Synchronization module is bound to Adaptive Platform Systems.

Time Gateway functionality is currently not in scope of the Time Synchronization mod-

Errors, which occurred during Global Time establishment and which are not caused by the module itself (i.e. loss of PTP global time is not an issue of the TS but of the TSP

Secured Time Synchronization using the AUTOSAR Sub-TLV: Time Authenticated (see

**Note:** Secured Time Synchronization messages received in AP ECUs works without verifying the security measures (i.e., AUTOSAR Sub-TLV:Time Authenticated is

The Time Synchronization module of the Adaptive Platform does not support rate cor-

12 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

PRS-TimeSync [\[1\]](#page-10-3)) is currently not supported for the Adaptive Platform.

<span id="page-11-1"></span>**4.1 Known limitations**

<span id="page-11-2"></span>**4.1.1 Configuration**

<span id="page-11-3"></span>**4.1.2 Time Gateway**

<span id="page-11-4"></span>**4.1.3 Out of Scope**

<span id="page-11-5"></span>**4.1.4 Security**

<span id="page-11-6"></span>**4.1.5 Offset Time Bases**

rection for Offset Time Bases.

ignored).

ule for the Adaptive Platform.

<span id="page-12-0"></span>**4.2 Applicability to car domains**

<span id="page-12-1"></span>**4.3 Recommendation**

the PRS (see [\[1\]](#page-10-3)).

...

The concept is targeted at supporting time-critical automotive applications. This does not mean that the concept has all that is required by such systems though, but crucial timing-related features which cannot be deferred to implementation are considered.

In the case where the TSP is based on Ethernet, the protocol to be used is defined in

13 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

«aapFunctionalCluster» Vehicle Update and Configuration Management

> «use» «aapRequiredPort»

Adaptive Intrusion Detection System Manager shall use this interface to determine timestamps of security

daemon-based

<span id="page-13-0"></span>**5 Dependencies to other Functional Clusters**

provided in [\[7\]](#page-10-9).

<span id="page-13-1"></span>**5.1 Provided Interfaces**

«aapFunctionalCluster» Log and Trace

<span id="page-13-2"></span>daemon-based

Platform.

[SynchronizedTime](#page-51-4) [BaseConsumer](#page-51-4)

+ GetCurrentTime() + GetRateDeviation()

+ RegisterStatusChangeNotifier()

«use» «aapRequiredPort»

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

daemon-based

«aapFunctionalCluster» Intrusion Detection System Manager

> «use» «aapRequiredPort»

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

<span id="page-13-3"></span>*Interface Functional Cluster Purpose*

Manager

Intrusion Detection System

This chapter provides an overview of the dependencies to other Functional Clusters in the AUTOSAR Adaptive Platform. Section [5.1](#page-13-1) ["Provided Interfaces"](#page-13-1) lists the interfaces provided by Time Synchronization to other Functional Clusters. Section [5.2](#page-14-0) ["Required Interfaces"](#page-14-0) lists the interfaces required by Time Synchronization.

A detailed technical architecture documentation of the AUTOSAR Adaptive Platform is

«aapFunctionalCluster» Persistency

«aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

«use» «aapRequiredPort»

daemon-based

«aapFunctionalCluster» Update and Configuration Management

> «use» «aapRequiredPort»

«aapFunctionalCluster» Time Synchronization

**Figure 5.1: Interfaces provided by TimeSynchronization to other Functional Clusters**

Figure [5.1](#page-13-2) shows the interfaces provided by Time Synchronization to other Functional Clusters within the AUTOSAR Adaptive Platform. [Table](#page-13-3) [5.1](#page-13-3) provides a complete list of interfaces provided to other Functional Clusters within the AUTOSAR Adaptive

5

14 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

events.

timestamps that are associated with log messages.

timestamps included in the meta-information of files, e.g.,

Update and Configuration Management shall use

Vehicle Update and Configuration Management

4

**Table 5.1: Interfaces provided to other Functional Clusters**

«aapFunctionalCluster»

«use» «use» «use»

«aapAPI,aapNativeInterf... Log and Trace::Logger

«aapFunctionalClust... Log and Trace

<span id="page-14-1"></span>**Figure 5.2: Interfaces required by Time Synchronization from other Functional Clusters**

Figure [5.2](#page-14-1) shows the interfaces required by Time Synchronization from other Functional Clusters within the AUTOSAR Adaptive Platform. [Table](#page-14-2) [5.2](#page-14-2) provides a complete list of required interfaces from other Functional Clusters within the AUTOSAR

Log and Trace Logger Time Synchronization shall use this interface to log

Persistency KeyValueStorageOperations Time Synchronization should use this interface to

5

15 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

ExecutionClient Time Synchronization shall use this interface to

startup.

standardized messages.

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

Time Synchronization daemon-based

Log and Trace Log and Trace shall use this interface to determine the

modification timestamp.

this interface to get latest timestamp.

«aapAPI,aapPortInterface» Persistency::KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«aapFunctionalClust... Persistency

report the state of its daemon process.

persist the last received timestamp to enable a faster

shall use this interface to get latest timestamp.

Persistency Persistency should use this interface to determine

*Interface Functional Cluster Purpose*

Update and Configuration

Vehicle Update and Configuration

Management

Management

Operating System

<span id="page-14-2"></span>*Functional Cluster Interface Purpose*

«aapInternal» Raw Socket API

<span id="page-14-0"></span>**5.2 Required Interfaces**

Adaptive Platform.

Execution Management

persist the last received timestamp to enable a faster

enable supervision of its daemon process by Platform

4

**Table 5.2: Interfaces required from other Functional Clusters**

16 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

startup.

SupervisedEntity Time Synchronization should use this interface to

Health Management

Persistency KeyValueStorage Time Synchronization should use this interface to

*Functional Cluster Interface Purpose*

Platform Health Management

[\[SWS\\_TS\\_00906\]](#page-66-3) [\[SWS\\_TS\\_00907\]](#page-67-2) [\[SWS\\_TS\\_00908\]](#page-67-3) [\[SWS\\_TS\\_00909\]](#page-65-3)

[\[SWS\\_TS\\_00908\]](#page-67-3) [\[SWS\\_TS\\_00910\]](#page-65-4)

[\[SWS\\_TS\\_00901\]](#page-63-3) [\[SWS\\_TS\\_00902\]](#page-64-3) [\[SWS\\_TS\\_00903\]](#page-64-2) [\[SWS\\_TS\\_00904\]](#page-66-4) [\[SWS\\_TS\\_00905\]](#page-66-2) [\[SWS\\_TS\\_00906\]](#page-66-3) [\[SWS\\_TS\\_00907\]](#page-67-2) [\[SWS\\_TS\\_00908\]](#page-67-3) [\[SWS\\_TS\\_00909\]](#page-65-3) [\[SWS\\_TS\\_00910\]](#page-65-4) [\[SWS\\_TS\\_01251\]](#page-36-5) [\[SWS\\_TS\\_01260\]](#page-36-6) [\[SWS\\_TS\\_01261\]](#page-36-7) [\[SWS\\_TS\\_01262\]](#page-37-3) [\[SWS\\_TS\\_01263\]](#page-37-4) [\[SWS\\_TS\\_01264\]](#page-37-5)

[\[SWS\\_TS\\_00906\]](#page-66-3) [\[SWS\\_TS\\_00907\]](#page-67-2) [\[SWS\\_TS\\_00909\]](#page-65-3) [\[SWS\\_TS\\_00910\]](#page-65-4)

[\[SWS\\_TS\\_00902\]](#page-64-3) [\[SWS\\_TS\\_00904\]](#page-66-4)

[\[SWS\\_TS\\_00904\]](#page-66-4) [\[SWS\\_TS\\_00909\]](#page-65-3)

[\[SWS\\_TS\\_00041\]](#page-28-0) [\[SWS\\_TS\\_00042\]](#page-28-1)

[\[SWS\\_TS\\_01007\]](#page-53-1) [\[SWS\\_TS\\_01109\]](#page-42-2) [\[SWS\\_TS\\_01208\]](#page-48-2) [\[SWS\\_TS\\_01251\]](#page-36-5) [\[SWS\\_TS\\_01260\]](#page-36-6) [\[SWS\\_TS\\_01261\]](#page-36-7) [\[SWS\\_TS\\_01262\]](#page-37-3) [\[SWS\\_TS\\_01263\]](#page-37-4) [\[SWS\\_TS\\_01264\]](#page-37-5) [\[SWS\\_TS\\_01265\]](#page-38-3)

[\[SWS\\_TS\\_00910\]](#page-65-4)

[\[SWS\\_TS\\_00904\]](#page-66-4)

[\[SWS\\_TS\\_00904\]](#page-66-4)

[\[SWS\\_TS\\_01265\]](#page-38-3)

[\[SWS\\_TS\\_00910\]](#page-65-4)

[\[SWS\\_TS\\_00213\]](#page-23-2)

[\[SWS\\_TS\\_00042\]](#page-28-1)

<span id="page-16-0"></span>**6 Requirements Tracing**

Synchronization [\[4\]](#page-10-6) and links to the fulfillment of these.

that this requirement is not fulfilled by this document.

<span id="page-16-4"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform shall

<span id="page-16-9"></span>**[RS\_AP\_00150]** Provide only interfaces that are

<span id="page-16-2"></span>**[RS\_TS\_00002]** The Implementation of Time

<span id="page-16-1"></span>**[RS\_TS\_00004]** The Implementation of Time

<span id="page-16-5"></span>**[RS\_TS\_00005]** The Implementation of Time

<span id="page-16-3"></span>**[RS\_TS\_00007]** The Implementation of Time

Clusters.

acting role.

startup value.

**Requirement Description Satisfied by**

represent a rich and modern programming environment.

intended to be used by AUTOSAR applications and other Functional

Synchronization shall maintain its own Time Base independently of the

Synchronization shall initialize the Global Time Base with a configurable

Synchronization shall synchronize the Time Base of a Time Slave, on reception of a Time Master value

5

17 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

Synchronization shall allow customers to have access to the Synchronized Time Base

The following tables reference the requirements specified in the Requirements on Time

Please note that if column "Satisfied by" is empty for a specific requirement this means

<span id="page-16-10"></span>**[RS\_AP\_00120]** Method and Function names. [\[SWS\\_TS\\_00903\]](#page-64-2) [\[SWS\\_TS\\_00905\]](#page-66-2)

<span id="page-16-11"></span>**[RS\_AP\_00121]** Parameter names. [\[SWS\\_TS\\_00903\]](#page-64-2) [\[SWS\\_TS\\_00907\]](#page-67-2)

<span id="page-16-6"></span>**[RS\_AP\_00122]** Type names. [\[SWS\\_TS\\_00901\]](#page-63-3) [\[SWS\\_TS\\_00902\]](#page-64-3)

<span id="page-16-7"></span>**[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_TS\\_00901\]](#page-63-3) [\[SWS\\_TS\\_00902\]](#page-64-3)

<span id="page-16-12"></span>**[RS\_AP\_00132]** noexcept behavior of API functions [\[SWS\\_TS\\_00903\]](#page-64-2) [\[SWS\\_TS\\_00905\]](#page-66-2)

<span id="page-16-8"></span>**[RS\_AP\_00154]** Internal namespaces. [\[SWS\\_TS\\_00901\]](#page-63-3) [\[SWS\\_TS\\_00902\]](#page-64-3)

[\[SWS\\_TS\\_00007\]](#page-23-3) [\[SWS\\_TS\\_00011\]](#page-26-3) [\[SWS\\_TS\\_00027\]](#page-26-4) [\[SWS\\_TS\\_00028\]](#page-26-5) [\[SWS\\_TS\\_00030\]](#page-26-6) [\[SWS\\_TS\\_00032\]](#page-26-7) [\[SWS\\_TS\\_00033\]](#page-27-4) [\[SWS\\_TS\\_00064\]](#page-26-8) [\[SWS\\_TS\\_00139\]](#page-26-9) [\[SWS\\_TS\\_00140\]](#page-26-10) [\[SWS\\_TS\\_00141\]](#page-26-11) [\[SWS\\_TS\\_00702\]](#page-32-3) [\[SWS\\_TS\\_01050\]](#page-38-4) [\[SWS\\_TS\\_01051\]](#page-38-5)

[\[SWS\\_TS\\_01107\]](#page-41-1) [\[SWS\\_TS\\_01108\]](#page-42-3)

[\[SWS\\_TS\\_00055\]](#page-29-1) [\[SWS\\_TS\\_00056\]](#page-30-0) [\[SWS\\_TS\\_00057\]](#page-30-1) [\[SWS\\_TS\\_00058\]](#page-30-2) [\[SWS\\_TS\\_00059\]](#page-30-3) [\[SWS\\_TS\\_00060\]](#page-31-3)

[\[SWS\\_TS\\_00120\]](#page-63-4) [\[SWS\\_TS\\_01056\]](#page-63-5) [\[SWS\\_TS\\_01113\]](#page-44-2) [\[SWS\\_TS\\_01212\]](#page-50-2)

[\[SWS\\_TS\\_01112\]](#page-43-3) [\[SWS\\_TS\\_01211\]](#page-49-2)

[\[SWS\\_TS\\_00041\]](#page-28-0) [\[SWS\\_TS\\_00042\]](#page-28-1) [\[SWS\\_TS\\_00043\]](#page-28-2) [\[SWS\\_TS\\_00044\]](#page-28-3) [\[SWS\\_TS\\_00045\]](#page-28-4) [\[SWS\\_TS\\_00046\]](#page-28-5) [\[SWS\\_TS\\_00047\]](#page-28-6) [\[SWS\\_TS\\_00048\]](#page-29-2) [\[SWS\\_TS\\_00049\]](#page-29-3) [\[SWS\\_TS\\_00050\]](#page-29-4) [\[SWS\\_TS\\_00051\]](#page-29-5) [\[SWS\\_TS\\_00052\]](#page-29-6) [\[SWS\\_TS\\_00053\]](#page-29-7) [\[SWS\\_TS\\_00054\]](#page-29-8) [\[SWS\\_TS\\_00061\]](#page-31-4) [\[SWS\\_TS\\_00062\]](#page-31-5) [\[SWS\\_TS\\_00063\]](#page-31-6) [\[SWS\\_TS\\_00070\]](#page-29-9) [\[SWS\\_TS\\_00071\]](#page-29-10) [\[SWS\\_TS\\_00202\]](#page-21-4) [\[SWS\\_TS\\_01008\]](#page-54-2) [\[SWS\\_TS\\_01110\]](#page-43-4) [\[SWS\\_TS\\_01111\]](#page-43-5) [\[SWS\\_TS\\_01209\]](#page-48-3)

[\[SWS\\_TS\\_00042\]](#page-28-1) [\[SWS\\_TS\\_00045\]](#page-28-4) [\[SWS\\_TS\\_00050\]](#page-29-4) [\[SWS\\_TS\\_00051\]](#page-29-5) [\[SWS\\_TS\\_00052\]](#page-29-6) [\[SWS\\_TS\\_00054\]](#page-29-8) [\[SWS\\_TS\\_00056\]](#page-30-0) [\[SWS\\_TS\\_00057\]](#page-30-1) [\[SWS\\_TS\\_00058\]](#page-30-2) [\[SWS\\_TS\\_00071\]](#page-29-10)

[\[SWS\\_TS\\_00120\]](#page-63-4) [\[SWS\\_TS\\_00127\]](#page-61-0) [\[SWS\\_TS\\_00129\]](#page-61-1) [\[SWS\\_TS\\_00131\]](#page-61-2) [\[SWS\\_TS\\_00701\]](#page-32-4) [\[SWS\\_TS\\_01009\]](#page-54-3) [\[SWS\\_TS\\_01052\]](#page-59-3) [\[SWS\\_TS\\_01053\]](#page-62-3) [\[SWS\\_TS\\_01054\]](#page-62-4) [\[SWS\\_TS\\_01055\]](#page-62-5) [\[SWS\\_TS\\_01056\]](#page-63-5) [\[SWS\\_TS\\_01057\]](#page-59-4) [\[SWS\\_TS\\_01058\]](#page-60-0) [\[SWS\\_TS\\_01059\]](#page-60-1) [\[SWS\\_TS\\_01060\]](#page-60-2) [\[SWS\\_TS\\_01113\]](#page-44-2) [\[SWS\\_TS\\_01212\]](#page-50-2) [\[SWS\\_TS\\_01403\]](#page-80-0)

[\[SWS\\_TS\\_01210\]](#page-49-3)

[\[SWS\\_TS\\_01108\]](#page-42-3)

[\[SWS\\_TS\\_01207\]](#page-47-1)

[\[SWS\\_TS\\_01108\]](#page-42-3)

4

**Requirement Description Satisfied by**

Synchronization shall maintain the synchronization status of a Time

Synchronization shall allow customer on master side to set the Global Time

Synchronization shall allow customers on master side to trigger time transmission by the TSP module

Synchronization shall allow the customers and TSP modules to set the offset value of an Offset Master

Synchronization shall allow customers to read User Data propagated via the TSP modules.

Synchronization shall allow customers to set User Data propagated via the TSP modules.

Synchronization shall support rate

Synchronization shall support damping offset correction

Synchronization shall provide interfaces to query the synchronization status

5

18 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-17-1"></span>**[RS\_TS\_00009]** The Implementation of Time

<span id="page-17-5"></span>**[RS\_TS\_00010]** The Implementation of Time

<span id="page-17-6"></span>**[RS\_TS\_00011]** The Implementation of Time

<span id="page-17-3"></span>**[RS\_TS\_00013]** The Implementation of Time

<span id="page-17-8"></span>**[RS\_TS\_00014]** The Implementation of Time

<span id="page-17-7"></span>**[RS\_TS\_00015]** The Implementation of Time

<span id="page-17-0"></span>**[RS\_TS\_00018]** The Implementation of Time

<span id="page-17-2"></span>**[RS\_TS\_00019]** The Implementation of Time

<span id="page-17-4"></span>**[RS\_TS\_00021]** The Implementation of Time

correction

Time Base

Base

[\[SWS\\_TS\\_01003\]](#page-52-1) [\[SWS\\_TS\\_01004\]](#page-52-2) [\[SWS\\_TS\\_01005\]](#page-53-2) [\[SWS\\_TS\\_01006\]](#page-53-3) [\[SWS\\_TS\\_01101\]](#page-39-3) [\[SWS\\_TS\\_01102\]](#page-40-0) [\[SWS\\_TS\\_01103\]](#page-40-1) [\[SWS\\_TS\\_01104\]](#page-40-2) [\[SWS\\_TS\\_01105\]](#page-41-2) [\[SWS\\_TS\\_01106\]](#page-41-3) [\[SWS\\_TS\\_01201\]](#page-46-1) [\[SWS\\_TS\\_01202\]](#page-46-2) [\[SWS\\_TS\\_01203\]](#page-46-3) [\[SWS\\_TS\\_01204\]](#page-47-2) [\[SWS\\_TS\\_01205\]](#page-47-3) [\[SWS\\_TS\\_01206\]](#page-47-4)

[\[SWS\\_TS\\_00212\]](#page-23-4) [\[SWS\\_TS\\_00213\]](#page-23-2) [\[SWS\\_TS\\_00214\]](#page-23-5) [\[SWS\\_TS\\_00215\]](#page-23-6)

[\[SWS\\_TS\\_01007\]](#page-53-1) [\[SWS\\_TS\\_01107\]](#page-41-1) [\[SWS\\_TS\\_01108\]](#page-42-3) [\[SWS\\_TS\\_01109\]](#page-42-2) [\[SWS\\_TS\\_01110\]](#page-43-4) [\[SWS\\_TS\\_01112\]](#page-43-3) [\[SWS\\_TS\\_01207\]](#page-47-1) [\[SWS\\_TS\\_01208\]](#page-48-2) [\[SWS\\_TS\\_01209\]](#page-48-3) [\[SWS\\_TS\\_01211\]](#page-49-2)

[\[SWS\\_TS\\_00419\]](#page-76-2) [\[SWS\\_TS\\_00421\]](#page-77-2) [\[SWS\\_TS\\_00423\]](#page-76-3) [\[SWS\\_TS\\_01108\]](#page-42-3) [\[SWS\\_TS\\_01110\]](#page-43-4) [\[SWS\\_TS\\_01112\]](#page-43-3) [\[SWS\\_TS\\_01209\]](#page-48-3) [\[SWS\\_TS\\_01211\]](#page-49-2)

[\[SWS\\_TS\\_00420\]](#page-78-2) [\[SWS\\_TS\\_00422\]](#page-78-3) [\[SWS\\_TS\\_00428\]](#page-77-3) [\[SWS\\_TS\\_01000\]](#page-51-6) [\[SWS\\_TS\\_01016\]](#page-57-2) [\[SWS\\_TS\\_01017\]](#page-58-2) [\[SWS\\_TS\\_01100\]](#page-39-4) [\[SWS\\_TS\\_01114\]](#page-44-3) [\[SWS\\_TS\\_01115\]](#page-45-2) [\[SWS\\_TS\\_01200\]](#page-45-3) [\[SWS\\_TS\\_01213\]](#page-50-3) [\[SWS\\_TS\\_01214\]](#page-51-7) [\[SWS\\_TS\\_01300\]](#page-77-4) [\[SWS\\_TS\\_01301\]](#page-76-4)

[\[SWS\\_TS\\_01251\]](#page-36-5) [\[SWS\\_TS\\_01260\]](#page-36-6) [\[SWS\\_TS\\_01261\]](#page-36-7) [\[SWS\\_TS\\_01262\]](#page-37-3) [\[SWS\\_TS\\_01263\]](#page-37-4) [\[SWS\\_TS\\_01264\]](#page-37-5)

[\[SWS\\_TS\\_00414\]](#page-68-3) [\[SWS\\_TS\\_00415\]](#page-69-1) [\[SWS\\_TS\\_00416\]](#page-71-1) [\[SWS\\_TS\\_00417\]](#page-74-1) [\[SWS\\_TS\\_00419\]](#page-76-2) [\[SWS\\_TS\\_00420\]](#page-78-2) [\[SWS\\_TS\\_00421\]](#page-77-2) [\[SWS\\_TS\\_00422\]](#page-78-3) [\[SWS\\_TS\\_00423\]](#page-76-3) [\[SWS\\_TS\\_00424\]](#page-34-0) [\[SWS\\_TS\\_00425\]](#page-34-1) [\[SWS\\_TS\\_00426\]](#page-34-2) [\[SWS\\_TS\\_00427\]](#page-34-3) [\[SWS\\_TS\\_00428\]](#page-77-3) [\[SWS\\_TS\\_00703\]](#page-32-5) [\[SWS\\_TS\\_00800\]](#page-32-6) [\[SWS\\_TS\\_00801\]](#page-33-1) [\[SWS\\_TS\\_00803\]](#page-32-7) [\[SWS\\_TS\\_01010\]](#page-55-2) [\[SWS\\_TS\\_01011\]](#page-55-3) [\[SWS\\_TS\\_01012\]](#page-56-3) [\[SWS\\_TS\\_01013\]](#page-56-4) [\[SWS\\_TS\\_01014\]](#page-56-5) [\[SWS\\_TS\\_01015\]](#page-57-3) [\[SWS\\_TS\\_01016\]](#page-57-2) [\[SWS\\_TS\\_01017\]](#page-58-2) [\[SWS\\_TS\\_01018\]](#page-58-3) [\[SWS\\_TS\\_01019\]](#page-59-5) [\[SWS\\_TS\\_01114\]](#page-44-3) [\[SWS\\_TS\\_01115\]](#page-45-2) [\[SWS\\_TS\\_01213\]](#page-50-3) [\[SWS\\_TS\\_01214\]](#page-51-7) [\[SWS\\_TS\\_01300\]](#page-77-4) [\[SWS\\_TS\\_01301\]](#page-76-4) [\[SWS\\_TS\\_01400\]](#page-79-3) [\[SWS\\_TS\\_01401\]](#page-79-4) [\[SWS\\_TS\\_01402\]](#page-79-5) [\[SWS\\_TS\\_01403\]](#page-80-0) [\[SWS\\_TS\\_01404\]](#page-80-1) [\[SWS\\_TS\\_01405\]](#page-80-2) [\[SWS\\_TS\\_01406\]](#page-81-0) [\[SWS\\_TS\\_01407\]](#page-81-1) [\[SWS\\_TS\\_01408\]](#page-81-2) [\[SWS\\_TS\\_14140\]](#page-68-4) [\[SWS\\_TS\\_14141\]](#page-68-5) [\[SWS\\_TS\\_14142\]](#page-69-2) [\[SWS\\_TS\\_14150\]](#page-69-3) [\[SWS\\_TS\\_14151\]](#page-70-0) [\[SWS\\_TS\\_14152\]](#page-70-1) [\[SWS\\_TS\\_14153\]](#page-70-2) [\[SWS\\_TS\\_14154\]](#page-70-3) [\[SWS\\_TS\\_14155\]](#page-71-2) [\[SWS\\_TS\\_14156\]](#page-71-3) [\[SWS\\_TS\\_14160\]](#page-72-0)

5

[\[SWS\\_TS\\_01265\]](#page-38-3)

5

19 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

4

<span id="page-18-4"></span>**[RS\_TS\_00023]** No description [\[SWS\\_TS\\_01001\]](#page-51-5) [\[SWS\\_TS\\_01002\]](#page-52-0)

Synchronization shall support storage of the Time Base value at shutdown if

Synchronization shall provide to the customers a specific API per type of

Synchronization implementation shall allow the implementation to behave as a (vehicle wide) Time Master

Synchronization implementation shall allow the implementation to behave

Synchronization shall use a time format with a resolution of 1 ns

Synchronization shall provide measurement data to the application

configured as Time Master

Time Base Resource

as a Time Slave

**Requirement Description Satisfied by**

<span id="page-18-0"></span>**[RS\_TS\_00024]** The Implementation of Time

<span id="page-18-5"></span>**[RS\_TS\_00026]** The Implementation of Time

<span id="page-18-6"></span>**[RS\_TS\_00029]** The configuration of the Time

<span id="page-18-3"></span>**[RS\_TS\_00030]** The configuration of the Time

<span id="page-18-2"></span>**[RS\_TS\_00033]** The Implementation of Time

<span id="page-18-1"></span>**[RS\_TS\_00034]** The Implementation of Time

4

[\[SWS\\_TS\\_14161\]](#page-72-1) [\[SWS\\_TS\\_14162\]](#page-72-2) [\[SWS\\_TS\\_14163\]](#page-72-3) [\[SWS\\_TS\\_14164\]](#page-73-0) [\[SWS\\_TS\\_14165\]](#page-73-1) [\[SWS\\_TS\\_14166\]](#page-73-2) [\[SWS\\_TS\\_14167\]](#page-73-3) [\[SWS\\_TS\\_14170\]](#page-74-2) [\[SWS\\_TS\\_14171\]](#page-74-3) [\[SWS\\_TS\\_14172\]](#page-75-0) [\[SWS\\_TS\\_14173\]](#page-75-1) [\[SWS\\_TS\\_14174\]](#page-75-2)

[\[SWS\\_TS\\_14175\]](#page-23-7)

[\[SWS\\_TS\\_14175\]](#page-23-7)

4

**Table 6.1: RequirementsTracing**

20 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**Requirement Description Satisfied by**

shall trigger Time Base Synchronization transmission

shall provide the precision of Synchronized Time Bases

<span id="page-19-0"></span>**[RS\_TS\_20047]** The Timesync over Ethernet module

<span id="page-19-1"></span>**[RS\_TS\_20058]** The Timesync over Ethernet module

<span id="page-20-0"></span>**7 Functional specification**

• Construction Behavior (Initialization)

• Startup Behavior

• Shutdown Behavior

• Normal Operation

• Error Classification

<span id="page-20-1"></span>**7.1 General Overview of TS**

• StbM of the Classic Platform

• The Time posix interface [\[9\]](#page-10-11)

API and their equivalent interface in StbM.

timeLeap (attribute of the TimeBase Status

class)

*Time Synchronization API - AP StbM - CP*

[GetCurrentTime](#page-53-4) StbM\_GetCurrentTime [SetTime](#page-41-4) StbM\_SetGlobalTime updateTime StbM\_UpdateGlobalTime

setUserData StbM\_SetUserData setOffset StbM\_SetOffset getOffset StbM\_GetOffset

getRateDeviation StbM\_GetRateDeviation setRateCorrection StbM\_SetRateCorrection

getTimeBaseStatus StbM\_GetTimeBaseStatus

5

21 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

n/a StbM\_StartTimer

• Error Handling

• Version Check

The functional behavior is described under the following specific contexts:

For the Adaptive Platform, three different technologies were considered to fulfill such

The following table shows the interfaces provided to the Application by means of this

StbM\_GetTimeLeap

Time Synchronization requirements. These technologies were:

• Library chrono - either std::chrono (C++11) or boost::chrono [\[8\]](#page-10-10)

StbM\_GetTimeBaseUpdateCounter

StbM\_GetMasterConfig

4

**Table 7.1: Interface comparison between TS and STBM**

This chapter briefly describes these functionalities. Details on how to use and the exact

This TimeBaseStatus is a snapshot of all the information of a Time Base Resource it is related to, like status flags, amount of times the TBR has been updated, time leap information (possibly generated during the last synchronization of the Time Base

Applications will have different thresholds for acceptable time drift values. Hence there

<span id="page-21-4"></span>**[SWS\_TS\_00202]** d[ara::tsync::SynchronizedTimeBaseConsumer::Ge](#page-54-4)[tRateDeviation](#page-54-4) shall return the calculated rate deviation of its TBR against the time source it is synchronized to. In case there is no rate deviation calculated yet, the

**Note:** For more information of how rate deviation is calculated see: [7.3.6](#page-27-2) Time Correc-

Reading the clock's time value is very likely the most commonly performed operation

22 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

needs to be a way, how applications can access this information.

initial rate deviation of 0.0 shall be returned.c*[\(RS\\_TS\\_00018\)](#page-17-0)*

Every Time Base has to provide a minimum set of functionality, as listed below:

updateCounter (attribute of the TimeBase

This information is accessible via the Status

<span id="page-21-0"></span>**7.1.1 Base functionality of every Time Base**

• creating a snapshot of its parameters

<span id="page-21-1"></span>**7.1.1.1 Time Base Status**

<span id="page-21-2"></span>**7.1.1.2 Rate Deviation**

<span id="page-21-3"></span>**7.1.1.3 Clock Time Value**

by the applications interacting with TS.

Resource), etc.

tion.

• offer possibility to obtain the current timestamp

behavior of these core methods are given in chapter [8.](#page-36-0)

Status class)

flags

To ensure type safe handling of time values, the timepoint is provided as std::chrono

More detailed information on how this is implemented is given in the further chapters

Time Synchronization defines a set of status flags that are used to express specific status conditions of a TBR. Status flags can be queried by an application through a [ara::tsync::SynchronizedTimeBaseConsumer::GetTimeWithStatus](#page-54-5).

• [kNotSynchronizedUntilStartup](#page-39-5): Indicates whether a synchronization of a

• [kTimeOut](#page-39-6): Indicates whether a synchronization of a time base to its correspond-

• [kSynchronized](#page-39-7): Indicates if the time base of the corresponding TBR has been

• [kSynchToGateway](#page-39-8): Indicates if the corresponding TBR updates are based on

The status if a leap jump happend since the last status request through a [GetTime-](#page-54-5)

• [kTimeLeapFuture](#page-38-7): Indicates if there has been a jump in time to the future.

Time Synchronization mechanisms and protocols (i.e. [\[10\]](#page-10-12) are out of the Scope of this

This chapter describes the necessary initializations, which are performed by the entity that has control over the Time Base Resources, in order to prepare the TS module for

23 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

• [kTimeLeapPast](#page-38-8): Indicates if there has been a jump in time to the past.

time base to its corresponding TBR happend until start-up (initial state)

successfully synchronized at least once against its time source.

Synchronization status [GetSynchronizationStatus](#page-62-6) includes:

a Time Gateway below the Global Time Master.

• [kTimeLeapNone](#page-38-6): Indicates that no leap jump happend

document, for protocol specification please refer to the PRS (see [\[1\]](#page-10-3)).

[WithStatus](#page-54-5) could be retrieved via [GetLeapJump:](#page-62-7)

<span id="page-22-1"></span>**7.1.3 Time Synchronization and Protocols**

<span id="page-22-2"></span>**7.2 Functional cluster life cycle**

<span id="page-22-3"></span>**7.2.1 Startup**

structure.

and in chapter [8.](#page-36-0)

<span id="page-22-0"></span>**7.1.2 Status Flags of TBRs**

ing TBR is lost or delayed.

normal operation. After its initialization, the module is expected to provide all synchro-

<span id="page-23-7"></span>**[SWS\_TS\_14175]**{DRAFT} dA TBR configured as Time Master shall start the transmission of sync message only if the network is available (link is up) and in one of the

<span id="page-23-2"></span>**[SWS\_TS\_00213]**{DRAFT} dFor each TBR configured as Time Master for which storage to persistent memory is activated, i.e. a '[TimeBaseProvider-](#page-82-1)[ToPersistencyMapping](#page-82-1).[timeBaseProvider](#page-82-2)' is present, the value of Global Time shall be restored from persistent memory such that the value of [backupTimestamp](#page-8-2) is used to initialize the Time Base. Immediately after successfully loading the stored [backupTimestamp](#page-8-2), the Time Master shall store a new backupTimestamp (= loaded(old)backupT imestamp + [TimeBaseProviderToPersistencyMapping](#page-82-1).[cyclicBackupInterval](#page-82-3))c*[\(RS\\_-](#page-18-0)*

<span id="page-23-5"></span>**[SWS\_TS\_00214]**{DRAFT} dIn case the restore from persistent memory is not suc-

<span id="page-23-6"></span>**[SWS\_TS\_00215]**{DRAFT} dFor each TBR configured as Time Slave, [Clock Update](#page-8-3)

When the system starts up, the TBRs have to be set to known default values so that

<span id="page-23-3"></span>**[SWS\_TS\_00007]**{DRAFT} dCharacteristics of Time Base Resources shall be initial-

<span id="page-23-4"></span>**[SWS\_TS\_00212]**{DRAFT} dFor each TBR configured as Time Master for which stor[a](#page-82-1)ge to persistent memory is activated, i.e a '[TimeBaseProviderToPersisten-](#page-82-1)

24 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

• the backupTimeStamp is successfully restored from persistent memory

nized time services to the applications.

c*[\(RS\\_TS\\_20047,](#page-19-0) [RS\\_TS\\_20058\)](#page-19-1)*

*[TS\\_00024,](#page-18-0) [RS\\_TS\\_00004\)](#page-16-1)*

<span id="page-23-0"></span>**7.2.1.1 Default values**

ized as follows:

c*[\(RS\\_TS\\_00009\)](#page-17-1)*

<span id="page-23-1"></span>**7.2.2 Shutdown**

their behavior is well defined.

• a valid time is set or updated by the application or

cessful, the Time Base shall start with zero.c*[\(RS\\_TS\\_00024\)](#page-18-0)*

[Counter](#page-8-3) shall be initialized with zero.c*[\(RS\\_TS\\_00024\)](#page-18-0)*

• Active Status Flags shall be invalidated.

• Time Leap information shall be reset.

• The User Data is to be deleted.

following conditions:

[cyMapping](#page-82-1).[timeBaseProvider](#page-82-2)' is present, first the current value of the Global Time shall be read every '[TimeBaseProviderToPersistencyMapping](#page-82-1).[cyclicBack](#page-82-3)[upInterval](#page-82-3)'. Then the value of the '[TimeBaseProviderToPersistencyMap](#page-82-1)[ping](#page-82-1).[cyclicBackupInterval](#page-82-3)' itself shall be added and this check-pointed value of the Global Time shall then be stored into persistent memory '[TimeBaseProvider-](#page-82-1)[ToPersistencyMapping](#page-82-1).[timeBaseProvider](#page-82-2)' (see [\[11\]](#page-10-13)) as [backupTimestamp](#page-8-2) if persistent storage is required. The initial value of [backupTimestamp](#page-8-2) shall be set to

Upon a graceful shutdown the Global Time shall be stored without applying another '[TimeBaseProviderToPersistencyMapping](#page-82-1).[cyclicBackupInterval](#page-82-3)'

**Note:** Regardless of the exact shutdown event, the last stored value of [backupTi-](#page-8-2)

A Global Time network consists of a Time Master and at least one Time Slave. For each Time Domain, the Time Master is distributing the Global Time Base to the connected Time Slaves via Time Synchronization messages. The Time Slave corrects the received Global Time Base taking into account the Time Stamp at the transmitter side

The local time of a Slave Time Base will be maintained autonomously and updated

25 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

whenever a new time value is received from its associated Master Time Base.

[mestamp](#page-8-2) will be restored during the next startup (see [7.2.1\)](#page-22-3).

0.

as back-off.c*[\(RS\\_TS\\_00024\)](#page-18-0)*

<span id="page-24-0"></span>**7.3 Normal Operation**

and the own generated receiver Time Stamp.

<span id="page-24-1"></span>**7.3.1 Introduction**

**Figure 7.1: Global Time Base Distribution.**

From the Time Domain point of view, Time Bases are classified in Synchronized and

The number of Synchronized Time Bases and Offset Time Bases is not limited by the TS functionality, but by the functional needs of the system to be fulfilled (i.e. the TS does not define a limit of Offset/Synchronized Time Bases identifiers in the system).

A TBR can act as a Global Time Master, in which case it is the system wide origin for

26 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

a given time value that is then distributed via the network to the Time Slaves.

<span id="page-25-0"></span>**7.3.1.1 Time Base Manifestations**

<span id="page-25-1"></span>**7.3.2 Roles of the Time Base Resources**

<span id="page-25-2"></span>**7.3.2.1 Global Time Master**

Offset Time Bases.

In the role of a Time Slave, the TBR updates its internally-maintained local time to a value of a Global Time Base, which is provided by the corresponding TSP module.

<span id="page-26-9"></span>**[SWS\_TS\_00139]** dMonitoring of time leaps to the future shall only be enabled, if a [timeLeapFutureThreshold](#page-85-0) is other than zero and [ara::tsync::Syn](#page-38-9)[chronizationStatus](#page-38-9) unequal to [kNotSynchronizedUntilStartup](#page-39-5).c*[\(RS\\_TS\\_-](#page-17-1)*

<span id="page-26-10"></span>**[SWS\_TS\_00140]** dMonitoring of time leaps to the past shall only be enabled, if a [timeLeapPastThreshold](#page-85-1) is other than zero and [ara::tsync::Synchroniza](#page-38-9)[tionStatus](#page-38-9) unequal to [kNotSynchronizedUntilStartup](#page-39-5).c*[\(RS\\_TS\\_00009\)](#page-17-1)*

<span id="page-26-11"></span>**[SWS\_TS\_00141]** dA check for time leaps shall be performed on every successful synchronization with the master clock, but only after the clock has been synchronized once ([ara::tsync::SynchronizationStatus](#page-38-9) unequal to [kNotSynchronize-](#page-39-5)

<span id="page-26-4"></span>**[SWS\_TS\_00027]** dIf the adjustment made by the resynchronization exceeded the specified threshold values, the corresponding [ara::tsync::LeapJump](#page-38-10) status shall be set to [kTimeLeapNone](#page-38-6) if no leap jump occurred. [kTimeLeapFuture](#page-38-7): if jump occured in time to the future greater than [timeLeapFutureThreshold](#page-85-0). [kTimeLeap-](#page-38-8)[Past](#page-38-8): if jump occured in time to the past greater than [timeLeapPastThreshold](#page-85-1).c

<span id="page-26-8"></span>**[SWS\_TS\_00064]** dThe initial value of [ara::tsync::LeapJump](#page-38-10) shall be [kTime-](#page-38-6)

<span id="page-26-5"></span>**[SWS\_TS\_00028]** dActive Time Leap Status [ara::tsync::LeapJump](#page-38-10) shall be set to [kTimeLeapNone](#page-38-6), if a consecutive number [timeLeapHealingCounter](#page-85-2) of synchronizations were all below the Time Leap Future and Past Thresholds.c*[\(RS\\_TS\\_00009\)](#page-17-1)*

<span id="page-26-6"></span>**[SWS\_TS\_00030]** dEach instance of [ara::tsync::SynchronizedTimeBaseCon](#page-51-4)[sumer](#page-51-4) shall independently monitor for a synchronization timeout by measuring the time since that last update and a specified timeout duration in [syncLossTimeout](#page-84-0).c*[\(RS\\_-](#page-17-1)*

<span id="page-26-7"></span>**[SWS\_TS\_00032]** dIn case of a monitored timeout (refer [\[SWS\\_TS\\_00030\]](#page-26-6)) the [ara::](#page-38-9) [tsync::SynchronizationStatus](#page-38-9) shall be set to [kTimeOut](#page-39-6).c*[\(RS\\_TS\\_00009\)](#page-17-1)*

<span id="page-26-3"></span>**[SWS\_TS\_00011]** dIf the update of the Time Base is successful and SYNC\_TO\_GATEWAY bit is set, the [ara::tsync::SynchronizationStatus](#page-38-9)

27 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

shall be set to [kSynchToGateway](#page-39-8).c*[\(RS\\_TS\\_00009\)](#page-17-1)*

<span id="page-26-0"></span>**7.3.2.2 Time Slave**

<span id="page-26-1"></span>**7.3.3 Time Base Resources**

[dUntilStartup](#page-39-5)).c*[\(RS\\_TS\\_00009\)](#page-17-1)*

<span id="page-26-2"></span>**7.3.3.1 Slave Time Bases**

*[00009\)](#page-17-1)*

*[\(RS\\_TS\\_00009\)](#page-17-1)*

*[TS\\_00009\)](#page-17-1)*

[LeapNone](#page-38-6).c*[\(RS\\_TS\\_00009\)](#page-17-1)*

<span id="page-27-4"></span>**[SWS\_TS\_00033]** dIf the update of the Time Base is successful and the SYNC\_TO\_GATEWAY bit is NOT set, the [ara::tsync::SynchronizationSta-](#page-38-9)

All TSP Modules are working independently of the TS regarding the handling of the bus-specific Time Synchronization protocol (i.e. autonomous transmission of Timesync

Time information is passed from a TSP to the TBR. Implementation details as well as the interaction of such a TSP with the TBR are outside of the scope of this specifica-

User Data is part of each Time Base. User Data is set by the Global Time Master of

User Data can be used to characterize the Time Base, e.g., regarding the quality of the

User Data consists of a vector of bytes. Due to the frame format of various Timesync messages it might not be possible to transmit the complete vector on every bus system. It is the responsibility of the system designer to use only those User Data bytes in the

TS provides the ability for Time Slaves to perform Rate and Offset Correction of the

For Global Time Masters, the TS provides the ability to perform Rate Correction of their

Rate Correction detects and eliminates rate deviations of local instances of Time Bases and of Offset Time Bases. Rate Correction determines the rate deviation in the scope of a measurement. This rate deviation is used as correction factor which the TBR uses to correct the Time Base's time whenever it is read (e.g. in the scope of [ara::](#page-53-4)

28 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

each Time Base and distributed as part of the Timesync messages.

underlying clock source or regarding the progress of time.

vector that can be distributed inside the vehicle network.

Synchronized TBR and Rate Correction of an Offset Time Base.

Time correction can be configured individually for each Time Base.

[tsync::SynchronizedTimeBaseConsumer::GetCurrentTime](#page-53-4)).

<span id="page-27-3"></span>**7.3.6.1 Rate Correction for Time Slaves**

[tus](#page-38-9) shall be set to [kSynchronized](#page-39-7).c*[\(RS\\_TS\\_00009\)](#page-17-1)*

<span id="page-27-0"></span>**7.3.4 Immediate Time Synchronization**

tion(for protocol specification please refer to [\[1\]](#page-10-3)).

messages on the bus).

<span id="page-27-1"></span>**7.3.5 User Data**

<span id="page-27-2"></span>**7.3.6 Time Correction**

Time Base(s).

<span id="page-28-0"></span>**[SWS\_TS\_00041]**{DRAFT} dThe TBR shall perform Rate Correction measurements to determine its rate deviation if [ara::tsync::SynchronizationStatus](#page-38-9) is set to

<span id="page-28-1"></span>**[SWS\_TS\_00042]**{DRAFT} dThe TBR shall perform Rate Correction measurements continuously. The end of a measurement marks the start of the next measurement.

The start and end of measurements is always triggered by (and aligned to) the reception of time values for Synchronized.c*[\(RS\\_TS\\_00002,](#page-16-2) [RS\\_TS\\_00007,](#page-16-3) [RS\\_TS\\_00018,](#page-17-0)*

**Figure 7.2: Visualization of two parallel measurements.**

<span id="page-28-2"></span>**[SWS\_TS\_00043]**{DRAFT} dDuring runtime, the Synchronized TBR shall determine the timespan of a Rate Correction measurement on the basis of clock ara::core::

<span id="page-28-3"></span>**[SWS\_TS\_00044]**{DRAFT} dThe TBR shall perform as many simultaneous Rate Correction measurements as configured by the parameter '[TimeSyncCorrection](#page-82-4)[.](#page-82-5)

<span id="page-28-4"></span>**[SWS\_TS\_00045]**{DRAFT} dSimultaneous Rate Correction measurements shall be started with a defined offset (ton) to yield Rate Corrections evenly distributed over the measurement duration. The value will be calculated according to the following formula: to<sup>n</sup> = n \* (rateDeviationMeasurementDuration / rateCorrection-PerMeasurementDuration) (where 'n' is the zero-based index of the current

<span id="page-28-5"></span>**[SWS\_TS\_00046]**{DRAFT} dAt the start of a Rate Correction measurement, the Synchronized TBR shall take the time-snapshots [TGStart](#page-8-4) and [TVStart](#page-8-5) in the scope of

<span id="page-28-6"></span>**[SWS\_TS\_00047]**{DRAFT} dAt the start of a Rate correction measurement, the Offset

29 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[rateCorrectionsPerMeasurementDuration](#page-82-5)'.c*[\(RS\\_TS\\_00018\)](#page-17-0)*

TBR, shall take the following time-snapshots in the scope of TSP:

[kSynchronized](#page-39-7).c*[\(RS\\_TS\\_00002,](#page-16-2) [RS\\_TS\\_00018\)](#page-17-0)*

*[RS\\_TS\\_00019\)](#page-17-2)*

SteadyClock.c*[\(RS\\_TS\\_00018\)](#page-17-0)*

TSP.c*[\(RS\\_TS\\_00018\)](#page-17-0)*

• TSStart

• TOStart

c*[\(RS\\_TS\\_00018\)](#page-17-0)*

measurement)c*[\(RS\\_TS\\_00018,](#page-17-0) [RS\\_TS\\_00019\)](#page-17-2)*

<span id="page-29-2"></span>**[SWS\_TS\_00048]**{DRAFT} dAt the end of the Rate Correction measurement, the Synchronized TBR shall take the time-snapshots [TGStop](#page-8-6) and [TVStop](#page-8-7) in the scope TSP.c

<span id="page-29-3"></span>**[SWS\_TS\_00049]**{OBSOLETE} dAt the end of the Rate Correction measurement, the Offset TBR shall take the following time-snapshots in the scope TSP:c*[\(RS\\_TS\\_00018\)](#page-17-0)*

<span id="page-29-4"></span>**[SWS\_TS\_00050]**{DRAFT} dAt the end of a Rate Correction measurement, the Synchronized TBR shall calculate the resulting correction rate (rrc) according to the follow-

**Note:** To determine the resulting rate deviation the value 1 has to be subtracted from

<span id="page-29-5"></span>**[SWS\_TS\_00051]**{DRAFT} dThe last rrc value has to be used until a new value is

<span id="page-29-6"></span>**[SWS\_TS\_00052]**{DRAFT} dOffset TBRs shall not perform yet another rate correction, because this is done by the underlying Synchronized TBR already.c*[\(RS\\_TS\\_00018,](#page-17-0)*

<span id="page-29-7"></span>**[SWS\_TS\_00053]**{DRAFT} dOn invocation of [ara::tsync::SynchronizedTime-](#page-54-4)[BaseConsumer::GetRateDeviation](#page-54-4) the TBR shall return the calculated rate devi-

<span id="page-29-9"></span>**[SWS\_TS\_00070]**{DRAFT} dIf no rate correction rrc has yet been calculated, [ara::](#page-54-4) [tsync::SynchronizedTimeBaseConsumer::GetRateDeviation](#page-54-4) shall return

<span id="page-29-8"></span>**[SWS\_TS\_00054]**{DRAFT} dIf a valid correction rate (rrc) has been calculated, the Synchronized TBR shall apply a Rate Correction.c*[\(RS\\_TS\\_00018,](#page-17-0) [RS\\_TS\\_00019\)](#page-17-2)*

<span id="page-29-10"></span>**[SWS\_TS\_00071]**{OBSOLETE} dIf a valid correction rate (roc) has been calculated, the

Offset Correction eliminates time offsets of local instances of Synchronized Time Bases. This correction takes place whenever the current time is read (e.g. in the scope of [ara::tsync::SynchronizedTimeBaseConsumer::GetCurrentTime](#page-53-4)). The offset is measured when the local instance of the Time Base is synchronized in the

<span id="page-29-1"></span>**[SWS\_TS\_00055]**{DRAFT} dFor Synchronized TBRs, it shall be measured the offset between its local instance of the Time Base and the Global Time Base whenever the Time Base is synchronized in the scope of the function TSP by taking a snapshot of

30 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

Offset TBR shall apply a Rate Correction.c*[\(RS\\_TS\\_00018,](#page-17-0) [RS\\_TS\\_00019\)](#page-17-2)*

rrc = (TGStop - TGStart) / (TVStop- TVStart)c*[\(RS\\_TS\\_00018,](#page-17-0) [RS\\_TS\\_00019\)](#page-17-2)*

*[\(RS\\_TS\\_00018\)](#page-17-0)*

ing formula:

*[RS\\_TS\\_00019\)](#page-17-2)*

0.0.c*[\(RS\\_TS\\_00018\)](#page-17-0)*

scope of TSP.

calculated.c*[\(RS\\_TS\\_00018,](#page-17-0) [RS\\_TS\\_00019\)](#page-17-2)*

<span id="page-29-0"></span>**7.3.6.2 Offset Correction for Time Consumer**

the TLSync and TVSync.c*[\(RS\\_TS\\_00013\)](#page-17-3)*

ation (i.e. rrc-1).c*[\(RS\\_TS\\_00018\)](#page-17-0)*

rrc.

<span id="page-30-0"></span>**[SWS\_TS\_00056]**{DRAFT} dIf the absolute value of the time offset between Global Time Base and local instance of the Time Base (abs(TG - TLSync)) is equal or greater than '[TimeSyncCorrection](#page-82-4).[offsetCorrectionJumpThreshold](#page-82-6)', the TBR shall calculate the corrected time (TL) of its local instance of the Time Base according to the

This correction will be done whenever the time is read in the scope of e.g. the function

This correction will be done when the TBR needs to determine the time of the local

<span id="page-30-1"></span>**[SWS\_TS\_00057]**{DRAFT} dThe TBR shall correct absolute time offsets between the Global Time Base and the local instance of the Time Base (abs(TG - TLSync)), which are smaller than the value given by '[TimeSyncCorrection](#page-82-4).[offsetCorrection-](#page-82-6)[JumpThreshold](#page-82-6)' by temporarily applying an additional rate (roc) to rrc. This rate shall be used for the duration defined by parameter '[TimeSyncCorrection](#page-82-4).[offsetCor](#page-82-7)[rectionAdaptionInterval](#page-82-7)'. roc is calculated according to the following formula:

<span id="page-30-2"></span>**[SWS\_TS\_00058]**{DRAFT} dIf the absolute time offset between Global Time Base and local instance of the Time Base (abs([TG](#page-8-8) - TLSync)) is smaller than '[TimeSync-](#page-82-4)[Correction](#page-82-4).[offsetCorrectionJumpThreshold](#page-82-6)', the TBR shall calculate the corrected time (TL) of its local instance of the Time Base **within** the period of ['](#page-82-4) [TimeSyncCorrection](#page-82-4).[offsetCorrectionAdaptionInterval](#page-82-7)' according to the

This correction will be done whenever the time is read in the scope of e.g. the function

This correction will be done when the TBR needs to determine the time of the local

<span id="page-30-3"></span>**[SWS\_TS\_00059]**{DRAFT} dIf the absolute time offset between the Global Time Base and the local instance of the Time Base (abs(TG - TL)) is smaller than [TimeSyncCorrection](#page-82-4).[offsetCorrectionJumpThreshold](#page-82-6), the TBR shall calculate the corrected time (TL) of its local instance of the Time Base **after** the period of [TimeSyncCorrection](#page-82-4).[offsetCorrectionAdaptionInterval](#page-82-7) as specified in

31 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[ara::tsync::SynchronizedTimeBaseConsumer::GetCurrentTime](#page-53-4).

[ara::tsync::SynchronizedTimeBaseConsumer::GetCurrentTime](#page-53-4).

TL = [TG](#page-8-8) + [\(TV](#page-8-9) - TVSync) \* rrcc*[\(RS\\_TS\\_00013,](#page-17-3) [RS\\_TS\\_00019\)](#page-17-2)*

following formula:

instance of the Time Base.

roc = (TG - TLSync) / (TCorrInt) + 1

TL = TLSync + (rrc \* [\(TV](#page-8-9) - TVSync) \* roc )

c*[\(RS\\_TS\\_00013,](#page-17-3) [RS\\_TS\\_00019\)](#page-17-2)*

c*[\(RS\\_TS\\_00013,](#page-17-3) [RS\\_TS\\_00019\)](#page-17-2)*

instance of the Time Base.

[\[SWS\\_TS\\_00056\]](#page-30-0)c*[\(RS\\_TS\\_00013\)](#page-17-3)*

following formula:

**Note:**

**Note:**

**Note:**

**Note:**

<span id="page-31-3"></span>**[SWS\_TS\_00060]**{DRAFT} dIf [TimeSyncCorrection](#page-82-4).[offsetCorrection-](#page-82-6)[JumpThreshold](#page-82-6) is set to 0, Offset Correction shall be performed by Jump Correction

Rate correction in Global Time Masters can be applied to Synchronized and Offset

Rate correction is applied by setting a correction factor which the TBR uses to correct the Time Base's time whenever it is transmitted over the network. This happens

<span id="page-31-4"></span>**[SWS\_TS\_00061]**{DRAFT} dIf '[TimeSyncCorrection](#page-82-4).[allowProviderRateCor](#page-82-8)[rection](#page-82-8)' equals *true*, an invocation of [ara::tsync::SynchronizedTimeBase-](#page-43-6)[Provider::SetRateCorrection](#page-43-6) shall set the rate correction value. Otherwise [ara::tsync::SynchronizedTimeBaseProvider::SetRateCorrection](#page-43-6) shall

<span id="page-31-5"></span>**[SWS\_TS\_00062]**{DRAFT} dThe TBR shall apply rate correction, if [allowProvider-](#page-82-8)[RateCorrection](#page-82-8) equals TRUE and a valid rate correction value has been set by [ara::tsync::SynchronizedTimeBaseProvider::SetRateCorrection](#page-43-6).c

<span id="page-31-6"></span>**[SWS\_TS\_00063]**{DRAFT} dIf the absolute value of the rate correction parameter rateCorrection, which is passed to SetRateCorrection(), is greater than MasterRateDeviationMax, SetRateCorrection() shall set the actually applied rate correction value to either (MasterRateDeviationMax) or (- MasterRateDeviationMax)(depending on sign of rateCorrection).c*[\(RS\\_TS\\_-](#page-17-0)*

**Note:** The actual applied resulting rate will be the passed deviation value + 1. If aligning the rate of one Time Base to the rate of another one, it is possible to use [ara::](#page-43-7) [tsync::SynchronizedTimeBaseProvider::GetRateDeviation](#page-43-7) and pass the value as argument to [ara::tsync::SynchronizedTimeBaseProvider::Se-](#page-43-6)

The Application might request to be notified of dedicated events for a specific TBR.

A change in the StatusFlags of the [ara::tsync::SynchronizedTimeBaseStatus](#page-59-6)

32 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

only.c*[\(RS\\_TS\\_00013\)](#page-17-3)*

Time Bases Resources.

*[\(RS\\_TS\\_00018\)](#page-17-0)*

[tRateCorrection](#page-43-6).

can be notified.

<span id="page-31-1"></span>**7.3.7 Notifications of Time Base Consumer**

<span id="page-31-2"></span>**7.3.7.1 Status flags notification**

*[00018\)](#page-17-0)*

<span id="page-31-0"></span>**7.3.6.3 Rate Correction for Global Time Masters**

independent of the rate correction done by the slave.

do nothing and return the error kLimitsExceededc*[\(RS\\_TS\\_00018\)](#page-17-0)*

<span id="page-32-4"></span>**[SWS\_TS\_00701]** dA registered notifier via [ara::tsync::SynchronizedTime-](#page-55-4)[BaseConsumer::RegisterStatusChangeNotifier](#page-55-4) shall be invoked, if one of the following content is changed: [ara::tsync::SynchronizationStatus](#page-38-9), [ara::](#page-38-10)

A change in the StatusFlags of the [ara::tsync::SynchronizationStatus](#page-38-9) (e.g.

<span id="page-32-3"></span>**[SWS\_TS\_00702]** dA registered notifier via [ara::tsync::SynchronizedTime-](#page-56-6)[BaseConsumer::RegisterSynchronizationStateChangeNotifier](#page-56-6) shall be invoked, if [ara::tsync::SynchronizationStatus](#page-38-9) is changed.c*[\(RS\\_TS\\_00009\)](#page-17-1)*

<span id="page-32-5"></span>**[SWS\_TS\_00703]** dA registered notifier via [ara::tsync::SynchronizedTime-](#page-57-4)[BaseConsumer::RegisterTimeLeapNotifier](#page-57-4) shall be invoked, if [ara::](#page-38-10)

To verify the precision of each Local Time Base compared to the Global Time Base a recording mechanism shall be optionally supported for Time Slaves and Time Gateways. In principle, a snapshot is taken of all required data at the point in time, where a synchronization event takes place. Access is provided to those values by an actively pushed API function on each successful assembled data block. An Off-Board Tester collects each block and calculates the precision afterwards and maintains a history of recorded blocks and their elements accordingly. How and by which protocol the data

<span id="page-32-7"></span>**[SWS\_TS\_00803]** dA registration via [ara::tsync::SynchronizedTimeBaseCon](#page-58-4)[sumer::RegisterTimePrecisionMeasurementNotifier](#page-58-4) shall only be possible for Synchronized Time Bases and Offset Time Bases, for which [isSystemWideGlob-](#page-84-1)

<span id="page-32-6"></span>**[SWS\_TS\_00800]** dFor Synchronized Time Bases, a registered TimePrecisionMeasurement notifier (via [ara::tsync::SynchronizedTimeBaseConsumer::Reg](#page-58-4)[isterTimePrecisionMeasurementNotifier](#page-58-4)) shall write the block elements

33 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

will be transferred to the Off-Board Tester will be specified by the Application.

[tsync::LeapJump](#page-38-10) or the user data.c*[\(RS\\_TS\\_00021\)](#page-17-4)*

<span id="page-32-0"></span>**7.3.7.2 Synchronization status notification**

if the timebase is in Timeout) can be notified.

[tsync::LeapJump](#page-38-10) is changed.c*[\(RS\\_TS\\_00034\)](#page-18-1)*

[alTimeMaster](#page-84-1) is set to FALSE.c*[\(RS\\_TS\\_00034\)](#page-18-1)*

<span id="page-32-2"></span>**7.3.8 Global Time Precision Measurement Support**

<span id="page-32-1"></span>**7.3.7.3 LeapJump notification**

A leap jump can be notified.

• [glbSeconds](#page-79-6)

• [glbNanoSeconds](#page-79-7)

• [timeBaseStatus](#page-80-3)

• [rateDeviation](#page-80-5)

• [locNanoSeconds](#page-81-4)

recording table.c*[\(RS\\_TS\\_00034\)](#page-18-1)*

e.g. on the owner of Global Time.

established among all peers.

level.

• [locSeconds](#page-81-3)

• [pathDelay](#page-81-5)

• [virtualLocalTimeLow](#page-80-4)

to the related measurement recording table after updating the Main Time Tuple (i.e., after updating the Local Time Base by the Global Time Base). GlbSeconds, Glb-NanoSeconds are the elements of the Global Time part of the Received Time Tuple (i.e., TGRx); VirtualLocalTimeLow is the nanosecondsLo element of the Virtual Local

<span id="page-33-1"></span>**[SWS\_TS\_00801]** dFor Offset Time Bases, a registered TimePrecisionMeasurement notifier (via [ara::tsync::SynchronizedTimeBaseConsumer::Regis](#page-58-4)[terTimePrecisionMeasurementNotifier](#page-58-4)) shall only write the block elements GlbSeconds, GlbNanoSeconds and TimeBaseStatus to the related measurement

A Time Slave collects information on the time synchronization process, to predict e.g. the Sync Ingress based on its local instance of Global Time and check whether Master and Slave agree upon the current time. The prediction itself will be locally analyzed by a separate Adaptive Application to detect any existing impairments. Furthermore, information on the time synchronization process from Time Masters and Slaves is also shared with a Validator Adaptive Application which may run anywhere in the network,

The Validator uses the information on the time synchronization process received from the Time Master and Time Slave Entities via a user defined feedback channel to reconstruct the whole synchronization process and check that a coherent time base is

The Time Validation feature only provides API to the Adaptive Application. The feedback channel and the actual validation performed by the respective Adaptive Application is not standardized in AUTOSAR. It is done in a user defined way on application

34 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

Time part of the Received Time Tuple (i.e., TVRx).c*[\(RS\\_TS\\_00034\)](#page-18-1)*

Figure [7.3](#page-34-4) outlines the basic concept of the Time Validation feature.

<span id="page-33-0"></span>**7.3.9 Global Time Validation Measurement Support**

Responder/Master Initiator/Slave Slave Application

Follow\_Up message

Pdelay\_Resp\_Follow\_Up SetPdelayInitiatorData SetPdelayResponderData

pDelayRequest pDelayResponse User defined Feedback Message

Sync message

Master Application

SetMasterTimingData

<span id="page-34-4"></span>**Figure 7.3: Time Validation mechanism**

For an optional validation of the Timesync and Pdelay mechanisms, the Time Synchro-

<span id="page-34-0"></span>**[SWS\_TS\_00424]**{DRAFT} dEverytime a Follow\_Up message is received, all parameters defined by [ara::tsync::TimeSlaveMeasurementType](#page-69-4) shall be updated and the function [ara::tsync::ConsumerTimeBaseValidationNotifi-](#page-78-4)

<span id="page-34-1"></span>**[SWS\_TS\_00425]**{DRAFT} dEverytime a Sync message is transmitted, all parameters defined by [ara::tsync::TimeMasterMeasurementType](#page-68-6) shall be updated and the function [ara::tsync::ProviderTimeBaseValidationNotifi-](#page-77-5)

<span id="page-34-2"></span>**[SWS\_TS\_00426]**{DRAFT} dAfter the current Pdelay measurement is finished, i.e., upon reception of the Pdelay\_Resp\_Follow\_Up message, all parameters defined by [ara::tsync::PdelayInitiatorMeasurementType](#page-71-4) shall be updated and the function [ara::tsync::ConsumerTimeBaseValidationNotifi-](#page-78-5)

<span id="page-34-3"></span>**[SWS\_TS\_00427]**{DRAFT} dAfter the current Pdelay measurement is finished, i.e., upon transmission of the Pdelay\_Resp\_Follow\_Up, all parameters defined by [ara::tsync::PdelayResponderMeasurementType](#page-74-4) shall be updated and the function [ara::tsync::ProviderTimeBaseValidationNotification::Set-](#page-76-5)

35 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

nization functional cluster provides the following functionality.

[cation::SetSlaveTimingData](#page-78-4) shall be invoked.c*[\(RS\\_TS\\_00034\)](#page-18-1)*

[cation::SetMasterTimingData](#page-77-5) shall be invoked.c*[\(RS\\_TS\\_00034\)](#page-18-1)*

[cation::SetPdelayInitiatorData](#page-78-5) shall be invoked.c*[\(RS\\_TS\\_00034\)](#page-18-1)*

[PdelayResponderData](#page-76-5) shall be invoked.c*[\(RS\\_TS\\_00034\)](#page-18-1)*

/ Valdiator

AUTOSAR AP R23-11

SetSlaveTimingData

**Note:** Please note that there is a decoupling between reception and transmission of

36 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

the respective PTP event messages and the forwarding of measurement data.

<span id="page-36-0"></span>**8 API specification**

*Kind:* type alias

<span id="page-36-9"></span>*Symbol:* Timestamp

<span id="page-36-3"></span>**8.1.2 TimeBase struct**

*Kind:* struct

*Symbol:* TimeBase

*Kind:* type alias

*Symbol:* rep

<span id="page-36-4"></span>**8.1.2.1 rep**

<span id="page-36-2"></span>**8.1.1 Timestamp**

<span id="page-36-1"></span>**8.1 API Common Data Types**

*Header file:* #include "ara/tsync/timestamp.h"

c*[\(RS\\_AP\\_00130,](#page-16-4) [RS\\_TS\\_00033,](#page-18-2) [RS\\_TS\\_00005\)](#page-16-5)*

*Header file:* #include "ara/tsync/timestamp.h" *Forwarding header file:* #include "ara/tsync/tsync\_fwd.h"

*Syntax:* struct TimeBase {...};

*Description:* The class TimeBase is a pseudo-clock.

c*[\(RS\\_AP\\_00130,](#page-16-4) [RS\\_TS\\_00033,](#page-18-2) [RS\\_TS\\_00005\)](#page-16-5)*

*Header file:* #include "ara/tsync/timestamp.h" *Scope:* [struct ara::tsync::TimeBase](#page-36-8)

*Syntax:* using rep = std::int64\_t;

not-yet-specified timeBaseResource.

*Scope:* namespace ara::tsync

*Scope:* namespace ara::tsync

<span id="page-36-5"></span>**[SWS\_TS\_01251]**{DRAFT} **Definition of API type ara::tsync::Timestamp** d

<span id="page-36-6"></span>**[SWS\_TS\_01260]**{DRAFT} **Definition of API class ara::tsync::TimeBase** d

<span id="page-36-7"></span>**[SWS\_TS\_01261]**{DRAFT} **Definition of API type ara::tsync::TimeBase::rep** d

*Description:* required type declaration to fullfill the C++ Clock requirements representing the number of ticks

37 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-36-8"></span>The class TimeBase is a pseudo-clock that is used as the first template argument to std::chrono::time\_point to indicate that the time point represents local time with respect of a

*Syntax:* using Timestamp = std::chrono::time\_point<TimeBase, std::chrono::nanoseconds>; *Description:* Standard timestamp type as alias of a generic time\_point .

c*[\(RS\\_AP\\_00130,](#page-16-4) [RS\\_TS\\_00033,](#page-18-2) [RS\\_TS\\_00005\)](#page-16-5)*

*Header file:* #include "ara/tsync/timestamp.h" *Scope:* [struct ara::tsync::TimeBase](#page-36-8)

*Syntax:* using period = std::nano;

*Header file:* #include "ara/tsync/timestamp.h" *Scope:* [struct ara::tsync::TimeBase](#page-36-8)

epoch

*Header file:* #include "ara/tsync/timestamp.h" *Scope:* [struct ara::tsync::TimeBase](#page-36-8)

c*[\(RS\\_AP\\_00130,](#page-16-4) [RS\\_TS\\_00033,](#page-18-2) [RS\\_TS\\_00005\)](#page-16-5)*

*Description:* represents a point in time

c*[\(RS\\_AP\\_00130,](#page-16-4) [RS\\_TS\\_00033,](#page-18-2) [RS\\_TS\\_00005\)](#page-16-5)*

duration

c*[\(RS\\_AP\\_00130,](#page-16-4) [RS\\_TS\\_00033,](#page-18-2) [RS\\_TS\\_00005\)](#page-16-5)*

<span id="page-37-3"></span>**[SWS\_TS\_01262]**{DRAFT} **Definition of API type ara::tsync::TimeBase::period** d

*Description:* required type declaration to fullfill the C++ Clock requirements representing the tick period of the

<span id="page-37-4"></span>**[SWS\_TS\_01263]**{DRAFT} **Definition of API type ara::tsync::TimeBase::duration**

*Description:* required type declaration to fullfill the C++ Clock requirements used to measure the time since

<span id="page-37-5"></span>**[SWS\_TS\_01264]**{DRAFT} **Definition of API type ara::tsync::TimeBase::time\_**

38 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Syntax:* using duration = std::chrono::duration<rep, period>;

*Syntax:* using time\_point = std::chrono::time\_point<TimeBase>;

<span id="page-37-0"></span>**8.1.2.2 period**

*Kind:* type alias

*Symbol:* period

<span id="page-37-1"></span>**8.1.2.3 duration**

*Kind:* type alias

*Symbol:* duration

<span id="page-37-2"></span>**8.1.2.4 time\_point**

*Kind:* type alias

*Symbol:* time\_point

**point** d

d

<span id="page-38-3"></span>**[SWS\_TS\_01265]**{DRAFT} **Definition of API variable ara::tsync::TimeBase::is\_**

<span id="page-38-0"></span>**8.1.2.5 is\_steady**

<span id="page-38-1"></span>**8.1.3 LeapJump**

*Values:*

c*[\(RS\\_TS\\_00009\)](#page-17-1)*

*Kind:* variable

*Symbol:* is\_steady *Type:* bool

*Kind:* enumeration

*Symbol:* LeapJump *Underlying type:* std::uint32\_t

<span id="page-38-2"></span>**8.1.4 SynchronizationStatus**

*Kind:* enumeration

*Underlying type:* std::uint32\_t

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h"

*Scope:* namespace ara::tsync *Symbol:* SynchronizationStatus

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h"

*Scope:* namespace ara::tsync

*Header file:* #include "ara/tsync/timestamp.h" *Scope:* [struct ara::tsync::TimeBase](#page-36-8)

*Syntax:* static constexpr bool is\_steady = false;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h"

*Syntax:* enum class LeapJump : std::uint32\_t {...};

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h"

*Description:* Enumeration that is used to express the leap jump of a time base. .

c*[\(RS\\_AP\\_00130,](#page-16-4) [RS\\_TS\\_00033,](#page-18-2) [RS\\_TS\\_00005\)](#page-16-5)*

*Description:* required constant to fullfill the C++ Clock requirements as steady clock

<span id="page-38-5"></span>**[SWS\_TS\_01051] Definition of API enum ara::tsync::LeapJump** d

<span id="page-38-10"></span>kTimeLeapNone= 0 No adjustment back or greater than a certain threshold has been

kTimeLeapFuture= 1 An adjustment greater than a certain threshold has been made.

kTimeLeapPast= 2 An adjustment back in time greater than a certain threshold has

<span id="page-38-7"></span><span id="page-38-6"></span>made.

<span id="page-38-4"></span>**[SWS\_TS\_01050] Definition of API enum ara::tsync::SynchronizationStatus** d

<span id="page-38-9"></span>5

39 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-38-8"></span>been made.

**steady** d

<span id="page-39-8"></span><span id="page-39-7"></span><span id="page-39-6"></span>The TB is not synchronized until startup (inital state)

4

kSynchronized= 0x2 The TB is in sync with the time master.

<span id="page-39-4"></span>**[SWS\_TS\_01100]**{DRAFT} **Definition of API class ara::tsync::SynchronizedTime**

*Description:* Class SynchronizedTimeBaseProvider is the access to the synchronized timebase referenced

<span id="page-39-3"></span>**[SWS\_TS\_01101]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

It allows to get the current time\_point, the rate deviation, the current status and the received user

kSynchToGateway= 0x3 The TB is in sync with the gateway.

kTimeOut= 0x1 The TB was not synchronized within a certain time frame.

*Syntax:* enum class SynchronizationStatus : std::uint32\_t {...};

*Description:* Enumeration that is used to express the communication state of a time base. .

<span id="page-39-0"></span>**8.2 Common Function Definition of Time Bases Provider**

kNotSynchronizedUntil

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

<span id="page-39-9"></span>by the IntstanceSpecifier.

**TimeBaseProvider::SynchronizedTimeBaseProvider** d

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-39-9)

*Description:* SynchronizedTimeBaseProvider constructor.

*Symbol:* SynchronizedTimeBaseProvider(const ara::core::InstanceSpecifier &specifier)

Specifier &specifier) noexcept;

*Syntax:* explicit SynchronizedTimeBaseProvider (const ara::core::Instance

*Parameters (in):* specifier InstanceSpecifier to an PortPrototype of an TimeSynchronization Interface

40 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Syntax:* class SynchronizedTimeBaseProvider final {...};

<span id="page-39-5"></span>Startup= 0

<span id="page-39-1"></span>**8.2.1 SynchronizedTimeBaseProvider**

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h"

*Symbol:* SynchronizedTimeBaseProvider

data

<span id="page-39-2"></span>**8.2.1.1 Special member functions**

*Kind:* function

*Exception Safety:* noexcept

*Scope:* namespace ara::tsync

*Values:*

c*[\(RS\\_TS\\_00009\)](#page-17-1)*

**BaseProvider** d

c*[\(RS\\_TS\\_00030\)](#page-18-3)*

*Kind:* class

<span id="page-40-0"></span>**[SWS\_TS\_01102]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

*Syntax:* SynchronizedTimeBaseProvider (SynchronizedTimeBaseProvider &&stbc)

<span id="page-40-1"></span>**[SWS\_TS\_01103]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

*Syntax:* [SynchronizedTimeBaseProvider](#page-39-9) & operator= [\(SynchronizedTimeBaseProvider](#page-39-9)

<span id="page-40-2"></span>**[SWS\_TS\_01104]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

The moved SynchronizedTimeBaseProvider object.

*Parameters (in):* stbc The SynchronizedTimeBaseProvider object to be moved.

*Parameters (in):* stbc The SynchronizedTimeBaseProvider object to be moved.

**TimeBaseProvider::SynchronizedTimeBaseProvider** d

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-39-9)

*Description:* Move constructor for SynchronizedTimeBaseProvider.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-39-9) *Symbol:* operator=(SynchronizedTimeBaseProvider &&stbc)

&&stbc) & noexcept;

*Description:* Move assignment operator for SynchronizedTimeBaseProvider.

**TimeBaseProvider::SynchronizedTimeBaseProvider** d

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-39-9)

&)=delete;

*Symbol:* SynchronizedTimeBaseProvider(const SynchronizedTimeBaseProvider &)

*Description:* The copy constructor for SynchronizedTimeBaseProvider shall not be used.

*Syntax:* SynchronizedTimeBaseProvider (const SynchronizedTimeBaseProvider

41 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

noexcept;

*Symbol:* SynchronizedTimeBaseProvider(SynchronizedTimeBaseProvider &&stbc)

c*[\(RS\\_TS\\_00023\)](#page-18-4)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

**TimeBaseProvider::operator=** d

*Return value:* SynchronizedTimeBase

Provider &

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Kind:* function

c*[\(RS\\_TS\\_00023\)](#page-18-4)*

c*[\(RS\\_TS\\_00023\)](#page-18-4)*

c*[\(RS\\_TS\\_00023\)](#page-18-4)*

<span id="page-41-2"></span>**[SWS\_TS\_01105]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

*Syntax:* [SynchronizedTimeBaseProvider](#page-39-9) & operator= (const [SynchronizedTimeBase](#page-39-9)

<span id="page-41-3"></span>**[SWS\_TS\_01106]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

<span id="page-41-1"></span>**[SWS\_TS\_01107]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

*Symbol:* SetTime(ara::tsync::Timestamp timePoint, ara::core::Span< const ara::core::Byte > userData={}) *Syntax:* ara::core::Result< void > SetTime [\(ara::tsync::Timestamp](#page-36-9) timePoint,

userData The user data to be set.

Setting a new time also triggers transmission on the bus.

42 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

ara::core::Span< const ara::core::Byte > userData={}) noexcept;

sync daemon is currently lost

<span id="page-41-4"></span>the action cannot be executed, because the connection to time

*Description:* The copy assignment operator for SynchronizedTimeBaseProvider shall not be used.

**TimeBaseProvider::operator=** d

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-39-9) *Symbol:* operator=(const SynchronizedTimeBaseProvider &)

[Provider](#page-39-9) &)=delete;

**TimeBaseProvider::~SynchronizedTimeBaseProvider** d

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-39-9)

*Syntax:* ~SynchronizedTimeBaseProvider () noexcept;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-39-9)

*Parameters (in):* timePoint The time information to be set.

*Description:* A method that can be used to set a new time value for the clock.

*Description:* Destructor for SynchronizedTimeBaseProvider.

*Symbol:* ~SynchronizedTimeBaseProvider()

*Kind:* function

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

**TimeBaseProvider::SetTime** d

*Return value:* ara::core::Result< void > –

ConnectionLost

*Errors:* TsyncErrc::kDaemon

c*[\(RS\\_TS\\_00010,](#page-17-5) [RS\\_TS\\_00026\)](#page-18-5)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00023\)](#page-18-4)*

c*[\(RS\\_TS\\_00023\)](#page-18-4)*

<span id="page-41-0"></span>**8.2.1.2 SetTime**

<span id="page-42-3"></span>**[SWS\_TS\_01108]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

*Symbol:* UpdateTime(ara::tsync::Timestamp, ara::core::Span< const ara::core::Byte > userData={})

c*[\(RS\\_TS\\_00010,](#page-17-5) [RS\\_TS\\_00011,](#page-17-6) [RS\\_TS\\_00029,](#page-18-6) [RS\\_TS\\_00026,](#page-18-5) [RS\\_TS\\_00009\)](#page-17-1)*

<span id="page-42-2"></span>**[SWS\_TS\_01109]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

43 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

ara::core::Span< const ara::core::Byte > userData={}) noexcept;

sync daemon is currently lost

The clock value is only updated locally, transmission on the bus will happen in the next cycle.

the action cannot be executed, because the connection to time

*Syntax:* ara::core::Result< void > UpdateTime [\(ara::tsync::Timestamp,](#page-36-9)

*Template param:* Duration The duration type of the time point passed as parameter.

<span id="page-42-0"></span>**8.2.1.3 UpdateTime**

*Kind:* function

*Exception Safety:* noexcept

<span id="page-42-1"></span>**8.2.1.4 GetCurrentTime**

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* GetCurrentTime()

c*[\(RS\\_TS\\_00026,](#page-18-5) [RS\\_TS\\_00005\)](#page-16-5)*

*DIRECTION NOT DEFINED*

**TimeBaseProvider::UpdateTime** d

*Return value:* ara::core::Result< void > –

**TimeBaseProvider::GetCurrentTime** d

*Errors:* TsyncErrc::kDaemon

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-39-9)

*Parameters (in):* userData The user data to be set.

ConnectionLost

ara::tsync::Timestamp –

*Description:* A method that can be used to set a new time value for the clock.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-39-9)

*Syntax:* [ara::tsync::Timestamp](#page-36-9) GetCurrentTime () const noexcept; *Return value:* ara::tsync::Timestamp The current time as clock specific time point.

*Description:* Method to obtain the current time (regardless of the current sync status).

<span id="page-43-4"></span>**[SWS\_TS\_01110]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

*Syntax:* ara::core::Result< void > SetRateCorrection (double rateCorrection)

<span id="page-43-6"></span>–

*Description:* This method can be used to set the rate correction that will be applied to time values.

*Parameters (in):* rateCorrection The rate correction to be applied. 0.5 is two times slower, whilst 2.0 is 2 times faster.

<span id="page-43-5"></span>**[SWS\_TS\_01111]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

<span id="page-43-3"></span>**[SWS\_TS\_01112]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

5

44 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-43-0"></span>**8.2.1.5 SetRateCorrection**

*Kind:* function

*Exception Safety:* noexcept

<span id="page-43-1"></span>**8.2.1.6 GetRateCorrection**

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00018\)](#page-17-0)*

<span id="page-43-2"></span>**8.2.1.7 SetUserData**

*Kind:* function

<span id="page-43-7"></span>*Symbol:* GetRateDeviation()

**TimeBaseProvider::SetUserData** d

*Errors:* TsyncErrc::kLimits

**TimeBaseProvider::SetRateCorrection** d

noexcept;

Exceeded

c*[\(RS\\_TS\\_00029,](#page-18-6) [RS\\_TS\\_00026,](#page-18-5) [RS\\_TS\\_00018\)](#page-17-0)*

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-39-9)

*Syntax:* double GetRateDeviation () const noexcept; *Return value:* double The current rate deviation.

*Description:* Method to obtain the current rate deviation of the clock.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-39-9)

*Return value:* ara::core::Result< void > –

**TimeBaseProvider::GetRateDeviation** d

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-39-9) *Symbol:* SetRateCorrection(double rateCorrection)

A vector of bytes holding the user data that was set during the

4

<span id="page-44-2"></span>**[SWS\_TS\_01113]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

creation of the status.

<span id="page-44-3"></span>**[SWS\_TS\_01114]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

*Symbol:* RegisterTimeValidationNotification(ProviderTimeBaseValidationNotification &timeBaseValidation

5

45 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[Notification](#page-76-6) &timeBaseValidationNotification) noexcept;

*Syntax:* void RegisterTimeValidationNotification [\(ProviderTimeBaseValidation](#page-76-6)

–

*Syntax:* ara::core::Span< const ara::core::Byte > GetUserData () const

*Syntax:* ara::core::Result< void > SetUserData (ara::core::Span< const ara::core::Byte > userData) noexcept;

*Symbol:* SetUserData(ara::core::Span< const ara::core::Byte > userData)

*Parameters (in):* userData The user data to be set.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-39-9)

*Description:* A method to return the user defined data of the time base.

**TimeBaseProvider::RegisterTimeValidationNotification** d

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-39-9)

*Return value:* ara::core::Result< void > –

**TimeBaseProvider::GetUserData** d

*Return value:* ara::core::Span< const

c*[\(RS\\_TS\\_00021,](#page-17-4) [RS\\_TS\\_00014\)](#page-17-8)*

*Description:* Method that can be used to set user data.

c*[\(RS\\_TS\\_00029,](#page-18-6) [RS\\_TS\\_00026,](#page-18-5) [RS\\_TS\\_00015\)](#page-17-7)*

noexcept;

<span id="page-44-1"></span>**8.2.1.9 RegisterTimeValidationNotification**

Notification)

timeBaseValidation Notification

ara::core::Byte >

*Exception Safety:* noexcept

<span id="page-44-0"></span>**8.2.1.8 GetUserData**

*Kind:* function

*Symbol:* GetUserData()

*Exception Safety:* noexcept

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*DIRECTION NOT DEFINED*

4

<span id="page-45-2"></span>**[SWS\_TS\_01115]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

A maximum of one notifier can be registered. Every further registration overwrites the current

*Description:* Method that can be used by time provider applications to receive time sync parameters.

registration.

<span id="page-45-0"></span>**8.2.1.10 UnregisterTimeValidationNotification**

*Symbol:* UnregisterTimeValidationNotification()

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h"

*Syntax:* class OffsetTimeBaseProvider final {...};

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h"

<span id="page-45-4"></span>Specifier.

data

*Scope:* namespace ara::tsync *Symbol:* OffsetTimeBaseProvider

**TimeBaseProvider::UnregisterTimeValidationNotification** d

*Syntax:* void UnregisterTimeValidationNotification () noexcept;

*Description:* Method that can be used by time provider applications to receive time sync parameters.

<span id="page-45-3"></span>**[SWS\_TS\_01200]**{DRAFT} **Definition of API class ara::tsync::OffsetTimeBase**

*Description:* Class OffsetTimeBaseProvider is the access to the offset timebase referenced by the Intstance

46 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

It allows to get the current time\_point, the rate deviation, the current status and the received user

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-39-9)

c*[\(RS\\_TS\\_00034,](#page-18-1) [RS\\_TS\\_00030\)](#page-18-3)*

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*Kind:* class

c*[\(RS\\_TS\\_00030\)](#page-18-3)*

**Provider** d

c*[\(RS\\_TS\\_00034,](#page-18-1) [RS\\_TS\\_00030\)](#page-18-3)*

<span id="page-45-1"></span>**8.2.2 OffsetTimeBaseProvider**

<span id="page-46-0"></span>**8.2.2.1 Special member functions**

**Provider::OffsetTimeBaseProvider** d

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-45-4)

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-45-4)

*Description:* Move constructor for OffsetTimeBaseProvider.

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-45-4) *Symbol:* operator=(OffsetTimeBaseProvider &&stbc)

*Description:* Move assignment operator for OffsetTimeBaseProvider.

noexcept;

*Return value:* OffsetTimeBaseProvider &

*Symbol:* OffsetTimeBaseProvider(OffsetTimeBaseProvider &&stbc)

*Description:* OffsetTimeBaseProvider constructor.

**Provider::OffsetTimeBaseProvider** d

&specifier) noexcept;

*Symbol:* OffsetTimeBaseProvider(const ara::core::InstanceSpecifier &specifier)

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

c*[\(RS\\_TS\\_00023\)](#page-18-4)*

**Provider::operator=** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

c*[\(RS\\_TS\\_00023\)](#page-18-4)*

c*[\(RS\\_TS\\_00023\)](#page-18-4)*

<span id="page-46-1"></span>**[SWS\_TS\_01201]**{DRAFT} **Definition of API function ara::tsync::OffsetTimeBase**

*Syntax:* explicit OffsetTimeBaseProvider (const ara::core::InstanceSpecifier

*Parameters (in):* specifier InstanceSpecifier to an PortPrototype of an TimeSynchronization Interface

<span id="page-46-2"></span>**[SWS\_TS\_01202]**{DRAFT} **Definition of API function ara::tsync::OffsetTimeBase**

*Syntax:* OffsetTimeBaseProvider (OffsetTimeBaseProvider &&stbc) noexcept;

<span id="page-46-3"></span>**[SWS\_TS\_01203]**{DRAFT} **Definition of API function ara::tsync::OffsetTimeBase**

*Syntax:* [OffsetTimeBaseProvider](#page-45-4) & operator= [\(OffsetTimeBaseProvider](#page-45-4) &&stbc) &

47 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

The moved OffsetTimeBaseProvider object.

*Parameters (in):* stbc The OffsetTimeBaseProvider object to be moved.

*Parameters (in):* stbc The OffsetTimeBaseProvider object to be moved.

<span id="page-47-2"></span>**[SWS\_TS\_01204]**{DRAFT} **Definition of API function ara::tsync::OffsetTimeBase**

<span id="page-47-3"></span>**[SWS\_TS\_01205]**{DRAFT} **Definition of API function ara::tsync::OffsetTimeBase**

*Syntax:* OffsetTimeBaseProvider (const OffsetTimeBaseProvider &)=delete;

*Syntax:* [OffsetTimeBaseProvider](#page-45-4) & operator= (const [OffsetTimeBaseProvider](#page-45-4)

<span id="page-47-4"></span>**[SWS\_TS\_01206]**{DRAFT} **Definition of API function ara::tsync::OffsetTimeBase**

<span id="page-47-1"></span>**[SWS\_TS\_01207]**{DRAFT} **Definition of API function ara::tsync::OffsetTimeBase**

5

48 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Description:* The copy assignment operator for OffsetTimeBaseProvider shall not be used.

**Provider::OffsetTimeBaseProvider** d

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-45-4)

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-45-4) *Symbol:* operator=(const OffsetTimeBaseProvider &)

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-45-4)

*Syntax:* ~OffsetTimeBaseProvider () noexcept;

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-45-4)

*Description:* Destructor for OffsetTimeBaseProvider.

&)=delete;

**Provider::~OffsetTimeBaseProvider** d

*Symbol:* ~OffsetTimeBaseProvider()

*Symbol:* OffsetTimeBaseProvider(const OffsetTimeBaseProvider &)

*Description:* The copy constructor for OffsetTimeBaseProvider shall not be used.

*Kind:* function

c*[\(RS\\_TS\\_00023\)](#page-18-4)*

c*[\(RS\\_TS\\_00023\)](#page-18-4)*

c*[\(RS\\_TS\\_00023\)](#page-18-4)*

<span id="page-47-0"></span>**8.2.2.2 SetOffsetTime**

**Provider::SetOffsetTime** d

*Kind:* function

**Provider::operator=** d

*Kind:* function

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

4 *Symbol:* SetOffsetTime(ara::tsync::Timestamp timePoint, ara::core::Span< const ara::core::Byte > user

Point, ara::core::Span< const ara::core::Byte > userData={}) noexcept;

sync daemon is currently lost

the action cannot be executed, because the connection to time

*Syntax:* ara::core::Result< void > SetOffsetTime [\(ara::tsync::Timestamp](#page-36-9) time

*Description:* A method that can be used to set a new offset time value for the clock. Setting a new time also

<span id="page-48-2"></span>**[SWS\_TS\_01208]**{DRAFT} **Definition of API function ara::tsync::OffsetTimeBase**

<span id="page-48-3"></span>**[SWS\_TS\_01209]**{DRAFT} **Definition of API function ara::tsync::OffsetTimeBase**

*Syntax:* ara::core::Result< void > SetRateCorrection (double rateCorrection)

*Parameters (in):* rateCorrection The rate correction to be applied. 0.5 is two times slower, whilst 2.0 is 2 times faster.

5

49 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

userData The user data to be set.

Data={})

ConnectionLost

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-45-4)

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-45-4) *Symbol:* SetRateCorrection(double rateCorrection)

noexcept;

*Return value:* ara::core::Result< void > –

*Syntax:* [ara::tsync::Timestamp](#page-36-9) GetCurrentTime () const noexcept; *Return value:* ara::tsync::Timestamp The current time of the synchronized clock.

*Description:* Method to obtain the current time (regardless of the current sync status).

*Return value:* ara::core::Result< void > –

*Errors:* TsyncErrc::kDaemon

c*[\(RS\\_TS\\_00010,](#page-17-5) [RS\\_TS\\_00026\)](#page-18-5)*

*Exception Safety:* noexcept

<span id="page-48-0"></span>**8.2.2.3 GetCurrentTime**

**Provider::GetCurrentTime** d

*Symbol:* GetCurrentTime()

c*[\(RS\\_TS\\_00026,](#page-18-5) [RS\\_TS\\_00005\)](#page-16-5)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-48-1"></span>**8.2.2.4 SetRateCorrection**

**Provider::SetRateCorrection** d

*Kind:* function

*Parameters (in):* timePoint The time information to be set.

triggers. transmission on the bus.

4

<span id="page-49-3"></span>**[SWS\_TS\_01210]**{DRAFT} **Definition of API function ara::tsync::OffsetTimeBase**

<span id="page-49-2"></span>**[SWS\_TS\_01211]**{DRAFT} **Definition of API function ara::tsync::OffsetTimeBase**

50 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

–

*Description:* This method can be used to set the rate correction that will be applied to time values.

*Exception Safety:* noexcept

<span id="page-49-0"></span>**8.2.2.5 GetRateCorrection**

**Provider::GetRateDeviation** d

*Symbol:* GetRateDeviation()

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00018\)](#page-17-0)*

<span id="page-49-1"></span>**8.2.2.6 SetUserData**

**Provider::SetUserData** d

*Kind:* function

*Exception Safety:* noexcept

*Errors:* TsyncErrc::kLimits

Exceeded

c*[\(RS\\_TS\\_00029,](#page-18-6) [RS\\_TS\\_00026,](#page-18-5) [RS\\_TS\\_00018\)](#page-17-0)*

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-45-4)

*Syntax:* double GetRateDeviation () const noexcept; *Return value:* double The current rate deviation.

*Description:* Method to obtain the current rate deviation of the clock.

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-45-4)

*Parameters (in):* userData The user data to be set.

*Return value:* ara::core::Result< void > –

*Description:* Method that can be used to set user data.

c*[\(RS\\_TS\\_00029,](#page-18-6) [RS\\_TS\\_00026,](#page-18-5) [RS\\_TS\\_00015\)](#page-17-7)*

*Symbol:* SetUserData(ara::core::Span< const ara::core::Byte > userData)

*Syntax:* ara::core::Result< void > SetUserData (ara::core::Span< const ara::core::Byte > userData) noexcept;

<span id="page-50-2"></span>**[SWS\_TS\_01212]**{DRAFT} **Definition of API function ara::tsync::OffsetTimeBase**

<span id="page-50-3"></span>**[SWS\_TS\_01213]**{DRAFT} **Definition of API function ara::tsync::OffsetTimeBase**

*Symbol:* RegisterTimeValidationNotification(ProviderTimeBaseValidationNotification &timeBaseValidation

[Notification](#page-76-6) &timeBaseValidationNotification) noexcept;

A maximum of one notifier can be registered. Every further registration overwrites the current

*Syntax:* void RegisterTimeValidationNotification [\(ProviderTimeBaseValidation](#page-76-6)

–

*Description:* Method that can be used by time provider applications to receive time sync parameters.

51 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

User data transported with the timesync protocol.

*Syntax:* ara::core::Span< const ara::core::Byte > GetUserData () const

<span id="page-50-0"></span>**8.2.2.7 GetUserData**

**Provider::GetUserData** d

*Kind:* function

*Symbol:* GetUserData()

*Exception Safety:* noexcept

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_TS\\_00034,](#page-18-1) [RS\\_TS\\_00030\)](#page-18-3)*

*DIRECTION NOT DEFINED*

*Return value:* ara::core::Span< const

c*[\(RS\\_TS\\_00021,](#page-17-4) [RS\\_TS\\_00014\)](#page-17-8)*

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-45-4)

noexcept;

<span id="page-50-1"></span>**8.2.2.8 RegisterTimeValidationNotification**

**Provider::RegisterTimeValidationNotification** d

Notification)

registration.

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-45-4)

> timeBaseValidation Notification

ara::core::Byte >

*Description:* A method to return the user defined data of the time base.

<span id="page-51-0"></span>**8.2.2.9 UnregisterTimeValidationNotification**

**Provider::UnregisterTimeValidationNotification** d

*Header file:* #include "ara/tsync/offset\_time\_base\_provider.h" *Scope:* [class ara::tsync::OffsetTimeBaseProvider](#page-45-4) *Symbol:* UnregisterTimeValidationNotification()

*Syntax:* void UnregisterTimeValidationNotification () noexcept;

*Description:* Method that can be used by time provider applications to receive time sync parameters. .

<span id="page-51-1"></span>**8.3 Common Function Definition of Time Bases Consumer**

<span id="page-51-6"></span>**[SWS\_TS\_01000] Definition of API class ara::tsync::SynchronizedTimeBaseCon-**

*Description:* Class SynchronizedTimeBaseConsumer is the access to the synchronized timebase referenced

<span id="page-51-5"></span>**[SWS\_TS\_01001]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

5

52 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

It allows to get the current time\_point, the rate deviation, the current status and the received user

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*Kind:* class

c*[\(RS\\_TS\\_00030\)](#page-18-3)*

**sumer** d

c*[\(RS\\_TS\\_00034,](#page-18-1) [RS\\_TS\\_00030\)](#page-18-3)*

<span id="page-51-2"></span>**8.3.1 SynchronizedTimeBaseConsumer**

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h"

*Symbol:* SynchronizedTimeBaseConsumer

data

<span id="page-51-3"></span>**8.3.1.1 Special member functions**

*Kind:* function

*Scope:* namespace ara::tsync

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

*Syntax:* class SynchronizedTimeBaseConsumer final {...};

<span id="page-51-4"></span>by the IntstanceSpecifier.

**TimeBaseConsumer::SynchronizedTimeBaseConsumer** d

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-51-4)

<span id="page-51-7"></span>**[SWS\_TS\_01214]**{DRAFT} **Definition of API function ara::tsync::OffsetTimeBase**

4

*Parameters (in):* specifier InstanceSpecifier to an PortPrototype of an TimeSynchronization Interface

<span id="page-52-0"></span>**[SWS\_TS\_01002]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

<span id="page-52-1"></span>**[SWS\_TS\_01003]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

*Symbol:* SynchronizedTimeBaseConsumer(const ara::core::InstanceSpecifier &specifier) *Syntax:* explicit SynchronizedTimeBaseConsumer (const ara::core::Instance

Specifier &specifier) noexcept;

**TimeBaseConsumer::~SynchronizedTimeBaseConsumer** d

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-51-4)

*Syntax:* ~SynchronizedTimeBaseConsumer () noexcept;

**TimeBaseConsumer::SynchronizedTimeBaseConsumer** d

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-51-4)

*Description:* Move constructor for SynchronizedTimeBaseConsumer.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-51-4) *Symbol:* operator=(SynchronizedTimeBaseConsumer &&stbc)

&&stbc) & noexcept;

*Symbol:* SynchronizedTimeBaseConsumer(SynchronizedTimeBaseConsumer &&stbc)

*Syntax:* SynchronizedTimeBaseConsumer (SynchronizedTimeBaseConsumer &&stbc)

*Parameters (in):* stbc The SynchronizedTimeBaseConsumer object to be moved.

<span id="page-52-2"></span>**[SWS\_TS\_01004]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

*Syntax:* [SynchronizedTimeBaseConsumer](#page-51-4) & operator= [\(SynchronizedTimeBaseConsumer](#page-51-4)

5

53 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Description:* SynchronizedTimeBaseConsumer constructor.

*Symbol:* ~SynchronizedTimeBaseConsumer()

*Description:* SynchronizedTimeBaseConsumer destructor.

noexcept;

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Kind:* function

**TimeBaseConsumer::operator=** d

c*[\(RS\\_TS\\_00023\)](#page-18-4)*

c*[\(RS\\_TS\\_00023\)](#page-18-4)*

c*[\(RS\\_TS\\_00023\)](#page-18-4)*

The moved SynchronizedTimeBaseConsumer object.

4

<span id="page-53-2"></span>**[SWS\_TS\_01005]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

*Parameters (in):* stbc The SynchronizedTimeBaseConsumer object to be moved.

*Return value:* SynchronizedTimeBase

\*

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Kind:* function

**TimeBaseConsumer::operator=** d

*Kind:* function

<span id="page-53-0"></span>**8.3.1.2 GetCurrentTime**

*Kind:* function

*Symbol:* GetCurrentTime()

**TimeBaseConsumer::GetCurrentTime** d

c*[\(RS\\_TS\\_00023\)](#page-18-4)*

c*[\(RS\\_TS\\_00023\)](#page-18-4)*

c*[\(RS\\_TS\\_00023\)](#page-18-4)*

Consumer &

*Description:* Move assignment operator for SynchronizedTimeBaseConsumer.

**TimeBaseConsumer::SynchronizedTimeBaseConsumer** d

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-51-4)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-51-4) *Symbol:* operator=(const SynchronizedTimeBaseConsumer &)

[Consumer](#page-51-4) &)=delete;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-51-4)

*Syntax:* [Timestamp](#page-36-9) GetCurrentTime () const noexcept;

&)=delete;

*Symbol:* SynchronizedTimeBaseConsumer(const SynchronizedTimeBaseConsumer &)

*Description:* The copy constructor for SynchronizedTimeBaseConsumer shall not be used.

*Syntax:* SynchronizedTimeBaseConsumer (const SynchronizedTimeBaseConsumer

<span id="page-53-3"></span>**[SWS\_TS\_01006]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

*Syntax:* [SynchronizedTimeBaseConsumer](#page-51-4) & operator= (const [SynchronizedTimeBase](#page-51-4)

<span id="page-53-1"></span>**[SWS\_TS\_01007]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

<span id="page-53-4"></span>5

54 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Description:* The copy assignment operator for SynchronizedTimeBaseConsumer shall not be used.

4

<span id="page-54-2"></span>**[SWS\_TS\_01008] Definition of API function ara::tsync::SynchronizedTimeBase**

<span id="page-54-3"></span>**[SWS\_TS\_01009]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

information.

55 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

This includes status flags, clock configuration and the actual time value of the created status

<span id="page-54-5"></span>A clock specific TimeBaseStatus that contains all the relevant clock

*Syntax:* [SynchronizedTimeBaseStatus](#page-59-6) GetTimeWithStatus () const noexcept;

*Return value:* Timestamp The current time of the synchronized clock.

*Description:* Method to obtain the current time (regardless of the current sync status).

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-51-4)

*Syntax:* double GetRateDeviation () const noexcept; *Return value:* double The current rate deviation.

*Description:* Method to obtain the current rate deviation of the clock.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-51-4)

*Description:* Method to obtain a snapshot of the current state of the clock.

*Exception Safety:* noexcept

<span id="page-54-0"></span>**8.3.1.3 GetRateDeviation**

*Kind:* function

*Exception Safety:* noexcept

<span id="page-54-1"></span>**8.3.1.4 GetTimeWithStatus**

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00021\)](#page-17-4)*

*Symbol:* GetTimeWithStatus()

*Return value:* SynchronizedTimeBase

Status

object.

**TimeBaseConsumer::GetTimeWithStatus** d

c*[\(RS\\_TS\\_00018\)](#page-17-0)*

c*[\(RS\\_TS\\_00026,](#page-18-5) [RS\\_TS\\_00005\)](#page-16-5)*

**Consumer::GetRateDeviation** d

<span id="page-54-4"></span>*Symbol:* GetRateDeviation()

<span id="page-55-0"></span>**8.3.1.5 RegisterStatusChangeNotifier**

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

**Consumer::RegisterStatusChangeNotifier** d

<span id="page-55-4"></span>notifier)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-51-4)

notifier –

time leap or userdata).

**TimeBaseConsumer::UnregisterStatusChangeNotifier** d

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-51-4)

state, time leap or userdata). .

*Syntax:* void UnregisterStatusChangeNotifier () noexcept;

registration.

<span id="page-55-1"></span>**8.3.1.6 UnregisterStatusChangeNotifier**

*Symbol:* UnregisterStatusChangeNotifier()

<span id="page-55-2"></span>**[SWS\_TS\_01010] Definition of API function ara::tsync::SynchronizedTimeBase**

*Symbol:* RegisterStatusChangeNotifier(std::function< void(const SynchronizedTimeBaseStatus &)>

[SynchronizedTimeBaseStatus](#page-59-6) &)> notifier) noexcept;

*Description:* Register a notifier function which is called if a StatusFlag is changed (i.e. synchronization state,

<span id="page-55-3"></span>**[SWS\_TS\_01011]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

*Description:* Unregister a notifier function which is called if a StatusFlag is changed (i.e. synchronization

56 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

A maximum of one notifier can be registered. Every further registration overwrites the current

*Syntax:* void RegisterStatusChangeNotifier (std::function< void(const

<span id="page-56-0"></span>**8.3.1.7 RegisterSynchronizationStateChangeNotifier**

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*Kind:* function

<span id="page-56-2"></span>**8.3.1.9 RegisterTimeLeapNotifier**

**Consumer::RegisterTimeLeapNotifier** d

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

**Consumer::RegisterSynchronizationStateChangeNotifier** d

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-51-4)

*Parameters (in):* notifier The function to unregister.

<span id="page-56-1"></span>**8.3.1.8 UnregisterSynchronizationStateChangeNotifier**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-51-4) *Symbol:* UnregisterSynchronizationStateChangeNotifier()

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-51-4)

<span id="page-56-6"></span>&)> notifier)

registration.

<span id="page-56-3"></span>**[SWS\_TS\_01012] Definition of API function ara::tsync::SynchronizedTimeBase**

*Symbol:* RegisterSynchronizationStateChangeNotifier(std::function< void(const SynchronizationStatus

<span id="page-56-4"></span>**[SWS\_TS\_01013]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

**TimeBaseConsumer::UnregisterSynchronizationStateChangeNotifier** d

*Syntax:* void UnregisterSynchronizationStateChangeNotifier () noexcept;

*Description:* Unregister a notifier function which is called if a synchronization state is changed. .

<span id="page-56-5"></span>**[SWS\_TS\_01014] Definition of API function ara::tsync::SynchronizedTimeBase**

5

57 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

void(const [SynchronizationStatus](#page-38-9) &)> notifier) noexcept;

A maximum of one notifier can be registered. Every further registration overwrites the current

*Syntax:* void RegisterSynchronizationStateChangeNotifier (std::function<

*Description:* Register a notifier function which is called if a synchronization state is changed.

4 *Symbol:* RegisterTimeLeapNotifier(std::function< void(const SynchronizedTimeBaseStatus &)> notifier) *Syntax:* void RegisterTimeLeapNotifier (std::function< void(const [Synchronized](#page-59-6)

<span id="page-57-4"></span>[TimeBaseStatus](#page-59-6) &)> notifier) noexcept;

*Description:* Register a notifier function which is called if a time leap happend.

registration.

**TimeBaseConsumer::UnregisterTimeLeapNotifier** d

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-51-4)

*Syntax:* void UnregisterTimeLeapNotifier () noexcept;

**TimeBaseConsumer::RegisterTimeValidationNotification** d

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-51-4)

ValidationNotification)

timeBaseValidation Notification

*Description:* Unregister a notifier function which is called if a time leap happend. .

<span id="page-57-0"></span>**8.3.1.10 UnregisterTimeLeapNotifier**

*Symbol:* UnregisterTimeLeapNotifier()

<span id="page-57-1"></span>**8.3.1.11 RegisterTimeValidationNotification**

*Return value:* None *Exception Safety:* noexcept

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

*Parameters (in):* notifier The function to be called if the TimeBaseStatus has changed.

<span id="page-57-3"></span>**[SWS\_TS\_01015]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

<span id="page-57-2"></span>**[SWS\_TS\_01016]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

*Symbol:* RegisterTimeValidationNotification(ConsumerTimeBaseValidationNotification &timeBase

*Syntax:* void RegisterTimeValidationNotification [\(ConsumerTimeBaseValidation](#page-77-6)

5

58 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

–

[Notification](#page-77-6) &timeBaseValidationNotification) noexcept;

A maximum of one notifier can be registered. Every further registration overwrites the current

4

<span id="page-58-2"></span>**[SWS\_TS\_01017]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

*Description:* Method that can be used by time consumer applications to receive time sync parameters. .

<span id="page-58-3"></span>**[SWS\_TS\_01018] Definition of API function ara::tsync::SynchronizedTimeBase**

void(const [TimePrecisionMeasurement](#page-79-8) &)> notifier) noexcept;

A maximum of one notifier can be registered. Every further registration overwrites the current registration. The Tsync will not do any queuing. If needed it has to be done within the notifier.

*Symbol:* RegisterTimePrecisionMeasurementNotifier(std::function< void(const TimePrecision

*Syntax:* void RegisterTimePrecisionMeasurementNotifier (std::function<

*Description:* Register a notifier function which is called if a new time precision snapshot is available.

59 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

A maximum of one notifier can be registered. Every further registration overwrites the current

*Description:* Method that can be used by time consumer applications to receive time sync parameters.

registration.

<span id="page-58-0"></span>**8.3.1.12 UnregisterTimeValidationNotification**

*Symbol:* UnregisterTimeValidationNotification()

**TimeBaseConsumer::UnregisterTimeValidationNotification** d

*Syntax:* void UnregisterTimeValidationNotification () noexcept;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-51-4)

<span id="page-58-1"></span>**8.3.1.13 RegisterTimePrecisionMeasurementNotifier**

**Consumer::RegisterTimePrecisionMeasurementNotifier** d

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-51-4)

<span id="page-58-4"></span>Measurement &)> notifier)

*Parameters (in):* notifier The function to be called.

c*[\(RS\\_TS\\_00034,](#page-18-1) [RS\\_TS\\_00030\)](#page-18-3)*

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034,](#page-18-1) [RS\\_TS\\_00030\)](#page-18-3)*

<span id="page-59-0"></span>**8.3.1.14 UnregisterTimePrecisionMeasurementNotifier**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-51-4) *Symbol:* UnregisterTimePrecisionMeasurementNotifier()

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h"

**TimeBaseStatus::SynchronizedTimeBaseStatus** d

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-59-6)

SynchronizedTimeBase

*Description:* Move constructor of SynchronizedTimeBaseStatus.

Status &&

*Symbol:* SynchronizedTimeBaseStatus(SynchronizedTimeBaseStatus &&)

*Syntax:* class SynchronizedTimeBaseStatus final {...};

*Description:* This class represents a snapshot of a time point including his states. .

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*Kind:* class

c*[\(RS\\_TS\\_00021\)](#page-17-4)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_TS\\_00021\)](#page-17-4)*

<span id="page-59-1"></span>**8.3.2 SynchronizedTimeBaseStatus**

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h"

<span id="page-59-6"></span>*Symbol:* SynchronizedTimeBaseStatus

*Scope:* namespace ara::tsync

<span id="page-59-2"></span>**8.3.2.1 Special member functions**

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

**tus** d

<span id="page-59-5"></span>**[SWS\_TS\_01019]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

**TimeBaseConsumer::UnregisterTimePrecisionMeasurementNotifier** d

*Syntax:* void UnregisterTimePrecisionMeasurementNotifier () noexcept;

*Description:* Unregister a notifier function which is called if a new time precision snapshot is available. .

<span id="page-59-3"></span>**[SWS\_TS\_01052] Definition of API class ara::tsync::SynchronizedTimeBaseSta-**

<span id="page-59-4"></span>**[SWS\_TS\_01057]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

*Syntax:* SynchronizedTimeBaseStatus (SynchronizedTimeBaseStatus &&) noexcept;

60 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

–

<span id="page-60-0"></span>**[SWS\_TS\_01058]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

**TimeBaseStatus::SynchronizedTimeBaseStatus** d

noexcept;

BaseStatus &

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-59-6)

const SynchronizedTime

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-59-6) *Symbol:* operator=(SynchronizedTimeBaseStatus &&)

SynchronizedTimeBase

*Description:* Move assignment operator of SynchronizedTimeBaseStatus.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-59-6) *Symbol:* operator=(const SynchronizedTimeBaseStatus &)

[Status](#page-59-6) &) noexcept;

const SynchronizedTime

*Description:* Copy assignment operator of SynchronizedTimeBaseStatus.

BaseStatus &

Status &

*Return value:* SynchronizedTimeBase

& noexcept;

Status &&

Status &

*Return value:* SynchronizedTimeBase

*Symbol:* SynchronizedTimeBaseStatus(const SynchronizedTimeBaseStatus &)

*Syntax:* SynchronizedTimeBaseStatus (const SynchronizedTimeBaseStatus &)

–

<span id="page-60-1"></span>**[SWS\_TS\_01059]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

*Syntax:* [SynchronizedTimeBaseStatus](#page-59-6) & operator= [\(SynchronizedTimeBaseStatus](#page-59-6) &&)

<span id="page-60-2"></span>**[SWS\_TS\_01060]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

*Syntax:* [SynchronizedTimeBaseStatus](#page-59-6) & operator= (const [SynchronizedTimeBase](#page-59-6)

–

–

61 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

–

–

*Description:* Copy constructor of SynchronizedTimeBaseStatus (needed for return by value)

*Kind:* function

*Exception Safety:* noexcept

**TimeBaseStatus::operator=** d

*Kind:* function

*Exception Safety:* noexcept

**TimeBaseStatus::operator=** d

*Kind:* function

*Exception Safety:* noexcept

*DIRECTION NOT DEFINED*

c*[\(RS\\_TS\\_00021\)](#page-17-4)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_TS\\_00021\)](#page-17-4)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_TS\\_00021\)](#page-17-4)*

<span id="page-61-3"></span>**[SWS\_TS\_01061]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

<span id="page-61-4"></span>**[SWS\_TS\_01062]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

<span id="page-61-0"></span>**[SWS\_TS\_00127]**{DRAFT} dFor [ara::tsync::SynchronizedTimeBaseStatus](#page-59-6) objects that correspond to a Synchronized TBR, this method shall return a copy of the same [ara::tsync::SynchronizedTimeBaseStatus](#page-59-6) object this method belongs

<span id="page-61-1"></span>**[SWS\_TS\_00129]**{DRAFT} dFor [ara::tsync::SynchronizedTimeBaseStatus](#page-59-6) objects that correspond to an Offset TBR, the [ara::tsync::SynchronizedTime-](#page-59-6)[BaseStatus](#page-59-6) object returned by this method shall contain the related information of the Synchronized TBR associated to the Offset TBR this [ara::tsync::Synchro-](#page-59-6)

<span id="page-61-2"></span>**[SWS\_TS\_00131]**{DRAFT} dThe creation time of the Offset TBR's [ara::tsync::](#page-59-6) [SynchronizedTimeBaseStatus](#page-59-6) object and the creation time of the Synchronized TBR associated to the Offset TBR this [ara::tsync::SynchronizedTimeBaseS-](#page-59-6)

62 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**TimeBaseStatus::SynchronizedTimeBaseStatus** d

*Symbol:* SynchronizedTimeBaseStatus()

*Symbol:* ~SynchronizedTimeBaseStatus()

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-59-6)

*Syntax:* SynchronizedTimeBaseStatus ()=delete;

**TimeBaseStatus::~SynchronizedTimeBaseStatus** d

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-59-6)

*Syntax:* ~SynchronizedTimeBaseStatus ()=default;

[nizedTimeBaseStatus](#page-59-6) object corresponds to.c*[\(RS\\_TS\\_00021\)](#page-17-4)*

[tatus](#page-59-6) object corresponds to, shall be identical.c*[\(RS\\_TS\\_00021\)](#page-17-4)*

*Description:* Destructor of SynchronizedTimeBaseStatus.

*Description:* Constructor of SynchronizedTimeBaseStatus cannot be used.

*Kind:* function

*Kind:* function

to.c*[\(RS\\_TS\\_00021\)](#page-17-4)*

c*()*

c*()*

expressed in context of the clock that created this object.

<span id="page-62-5"></span>**[SWS\_TS\_01055]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

*Return value:* ara::tsync::Timestamp The point in time at which this object was created. Time point is

<span id="page-62-3"></span>**[SWS\_TS\_01053]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

*Syntax:* [SynchronizationStatus](#page-38-9) GetSynchronizationStatus () const noexcept;

<span id="page-62-4"></span>**[SWS\_TS\_01054]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

<span id="page-62-7"></span>5

63 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-62-0"></span>**8.3.2.2 GetCreationTime**

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

<span id="page-62-2"></span>**8.3.2.4 GetLeapJump**

*Kind:* function

*Symbol:* GetLeapJump()

**TimeBaseStatus::GetLeapJump** d

c*[\(RS\\_TS\\_00021\)](#page-17-4)*

c*[\(RS\\_TS\\_00021\)](#page-17-4)*

**TimeBaseStatus::GetCreationTime** d

*Symbol:* GetCreationTime()

<span id="page-62-1"></span>**8.3.2.3 GetSynchronizationStatus**

<span id="page-62-6"></span>*Symbol:* GetSynchronizationStatus()

**TimeBaseStatus::GetSynchronizationStatus** d

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-59-6)

*Return value:* SynchronizationStatus SynchronizationStatus

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-59-6)

*Syntax:* [LeapJump](#page-38-10) GetLeapJump () const noexcept;

*Return value:* LeapJump LeapJump

*Description:* Method that return the synchronization state the object was created.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-59-6)

*Description:* A method to obtain the creation time of this object.

*Syntax:* [ara::tsync::Timestamp](#page-36-9) GetCreationTime () const noexcept;

A vector of bytes holding the user data that was set during the creation of the status. A size of zero indicates that no user data is

4

<span id="page-63-5"></span>**[SWS\_TS\_01056]**{DRAFT} **Definition of API function ara::tsync::Synchronized**

available.

<span id="page-63-4"></span>**[SWS\_TS\_00120]**{DRAFT} dIn case there are no User Data stored, [ara::tsync::](#page-63-6) [SynchronizedTimeBaseStatus::GetUserData](#page-63-6) shall return an empty vector.c

The Time Synchronization cluster implements an error handling based on ara::core::Result. The errors supported by the Time Synchronization clus-

5

64 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-63-3"></span>**[SWS\_TS\_00901]**{DRAFT} **Definition of API enum ara::tsync::TsyncErrc** d

*Syntax:* ara::core::Span< const ara::core::Byte > GetUserData () const

Only the jump until the previous object creation is included.

*Description:* Method that can be used to determin the direction of a leap jump.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-59-6)

*Description:* A method to return the user defined data of the time base.

<span id="page-63-6"></span>noexcept;

ara::core::Byte >

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00021\)](#page-17-4)*

<span id="page-63-0"></span>**8.3.2.5 GetUserData**

*Kind:* function

*Symbol:* GetUserData()

*Exception Safety:* noexcept

c*[\(RS\\_TS\\_00021,](#page-17-4) [RS\\_TS\\_00014\)](#page-17-8)*

*[\(RS\\_TS\\_00014,](#page-17-8) [RS\\_TS\\_00021\)](#page-17-4)*

ter are listed in section [8.4.1.](#page-63-2)

*Kind:* enumeration

<span id="page-63-2"></span>**8.4.1 Time Synchronization error codes**

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h"

*Header file:* #include "ara/tsync/tsync\_error\_domain.h"

<span id="page-63-1"></span>**8.4 Errors**

*Return value:* ara::core::Span< const

**TimeBaseStatus::GetUserData** d

The action cannot be executed, because the connection to time

4

sync daemon is currently lost.

kLimitsExceeded= 2 The action is not allowed because rate correction limit is exceeded.

*Syntax:* enum class TsyncErrc : ara::core::ErrorDomain::CodeType {...};

<span id="page-64-3"></span>**[SWS\_TS\_00902]**{DRAFT} **Definition of API class ara::tsync::TsyncException** d

*Syntax:* class TsyncException : public ara::core::Exception {...}; *Description:* Defines a class for exceptions to be thrown by the Time Synchronization.

c*[\(RS\\_AP\\_00130,](#page-16-4) [RS\\_AP\\_00122,](#page-16-6) [RS\\_AP\\_00127,](#page-16-7) [RS\\_AP\\_00154,](#page-16-8) [RS\\_AP\\_00150\)](#page-16-9)*

<span id="page-64-2"></span>**[SWS\_TS\_00903]**{DRAFT} **Definition of API function ara::tsync::TsyncExcep-**

*Syntax:* explicit TsyncException (ara::core::ErrorCode errorCode) noexcept;

65 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Description:* Defines an enumeration class for the Time Synchronization error codes.

c*[\(RS\\_AP\\_00130,](#page-16-4) [RS\\_AP\\_00122,](#page-16-6) [RS\\_AP\\_00127,](#page-16-7) [RS\\_AP\\_00154\)](#page-16-8)*

*Scope:* namespace ara::tsync

*Underlying type:* ara::core::ErrorDomain::CodeType

Lost= 1

*Header file:* #include "ara/tsync/tsync\_error\_domain.h"

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h"

<span id="page-64-1"></span>**8.4.2.1 TsyncException::TsyncException**

*Header file:* #include "ara/tsync/tsync\_error\_domain.h"

*Symbol:* TsyncException(ara::core::ErrorCode errorCode)

*Description:* Constructs a new TsyncException object containing an error code.

c*[\(RS\\_AP\\_00120,](#page-16-10) [RS\\_AP\\_00121,](#page-16-11) [RS\\_AP\\_00130,](#page-16-4) [RS\\_AP\\_00132\)](#page-16-12)*

*Parameters (in):* errorCode The error code.

*Scope:* [class ara::tsync::TsyncException](#page-64-4)

<span id="page-64-4"></span>*Scope:* namespace ara::tsync *Symbol:* TsyncException *Base class:* ara::core::Exception

<span id="page-64-5"></span>kDaemonConnection

*Symbol:* TsyncErrc

<span id="page-64-0"></span>**8.4.2 TsyncException class**

*Kind:* class

**tion::TsyncException** d

*Kind:* function

*Exception Safety:* noexcept

*Values:*

Return a reference to the global TsyncErrorDomain object.

<span id="page-65-0"></span>**8.4.3 GetTsyncErrorDomain function**

*Header file:* #include "ara/tsync/tsync\_error\_domain.h"

Domain &

*Header file:* #include "ara/tsync/tsync\_error\_domain.h"

*Parameters (in):* code Error code number.

*Return value:* ara::core::ErrorCode An ErrorCode object.

check the errors returned via ara::core::Result.

*Description:* Creates an instance of ErrorCode.

*Description:* Returns a reference to the global TsyncErrorDomain object.

c*[\(RS\\_AP\\_00120,](#page-16-10) [RS\\_AP\\_00130,](#page-16-4) [RS\\_AP\\_00132,](#page-16-12) [RS\\_AP\\_00154\)](#page-16-8)*

**Domain** d

d

*Kind:* function

*Exception Safety:* noexcept

*Scope:* namespace ara::tsync *Symbol:* GetTsyncErrorDomain()

*Return value:* const ara::core::Error

<span id="page-65-1"></span>**8.4.4 MakeErrorCode function**

*Scope:* namespace ara::tsync

*Kind:* function

*Exception Safety:* noexcept

<span id="page-65-2"></span>**8.4.5 TsyncErrorDomain class**

<span id="page-65-3"></span>**[SWS\_TS\_00909]**{DRAFT} **Definition of API function ara::tsync::GetTsyncError**

<span id="page-65-4"></span>**[SWS\_TS\_00910]**{DRAFT} **Definition of API function ara::tsync::MakeErrorCode**

*Symbol:* MakeErrorCode(ara::tsync::TsyncErrc code, ara::core::ErrorDomain::SupportDataType data) *Syntax:* ara::core::ErrorCode MakeErrorCode [\(ara::tsync::TsyncErrc](#page-64-5) code,

c*[\(RS\\_AP\\_00120,](#page-16-10) [RS\\_AP\\_00121,](#page-16-11) [RS\\_AP\\_00130,](#page-16-4) [RS\\_AP\\_00132,](#page-16-12) [RS\\_AP\\_00154\)](#page-16-8)*

The error handling requires an ara::core::ErrorDomain, which can be used to

66 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

ara::core::ErrorDomain::SupportDataType data) noexcept;

data Vendor defined data associated with the error.

*Syntax:* const ara::core::ErrorDomain & GetTsyncErrorDomain () noexcept;

<span id="page-66-4"></span>**[SWS\_TS\_00904]**{DRAFT} **Definition of API class ara::tsync::TsyncErrorDomain**

*Syntax:* class TsyncErrorDomain final : public ara::core::ErrorDomain {...};

c*[\(RS\\_AP\\_00130,](#page-16-4) [RS\\_AP\\_00122,](#page-16-6) [RS\\_AP\\_00127,](#page-16-7) [RS\\_AP\\_00154,](#page-16-8) [RS\\_AP\\_00150\)](#page-16-9)*

<span id="page-66-2"></span>**[SWS\_TS\_00905]**{DRAFT} **Definition of API function ara::tsync::TsyncErrorDo-**

<span id="page-66-3"></span>**[SWS\_TS\_00906]**{DRAFT} **Definition of API function ara::tsync::TsyncErrorDo-**

67 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Description:* Defines a class representing the Time Synchronization error domain.

d

*Kind:* class

*Header file:* #include "ara/tsync/tsync\_error\_domain.h"

<span id="page-66-0"></span>**8.4.5.1 TsyncErrorDomain::TsyncErrorDomain**

*Header file:* #include "ara/tsync/tsync\_error\_domain.h" *Scope:* [class ara::tsync::TsyncErrorDomain](#page-66-5)

*Syntax:* TsyncErrorDomain () noexcept;

*Description:* Constructs a new TsyncErrorDomain object.

c*[\(RS\\_AP\\_00120,](#page-16-10) [RS\\_AP\\_00130,](#page-16-4) [RS\\_AP\\_00132\)](#page-16-12)*

*Header file:* #include "ara/tsync/tsync\_error\_domain.h" *Scope:* [class ara::tsync::TsyncErrorDomain](#page-66-5)

*Return value:* const char \* "Tsync"

c*[\(RS\\_AP\\_00120,](#page-16-10) [RS\\_AP\\_00130,](#page-16-4) [RS\\_AP\\_00132\)](#page-16-12)*

*Syntax:* const char \* Name () const noexcept override;

*Description:* Returns a string constant associated with TsyncErrorDomain.

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h"

<span id="page-66-5"></span>*Scope:* namespace ara::tsync *Symbol:* TsyncErrorDomain *Base class:* ara::core::ErrorDomain

*Unique ID:* 0x8000'0000'0000'0901

**main::TsyncErrorDomain** d

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Symbol:* Name()

*Exception Safety:* noexcept

**main::Name** d

*Symbol:* TsyncErrorDomain()

<span id="page-66-1"></span>**8.4.5.2 TsyncErrorDomain::Name**

<span id="page-67-0"></span>**8.4.5.3 TsyncErrorDomain::Message**

*Header file:* #include "ara/tsync/tsync\_error\_domain.h" *Scope:* [class ara::tsync::TsyncErrorDomain](#page-66-5) *Symbol:* Message(CodeType errorCode)

*Parameters (in):* errorCode The error code number.

*Description:* Returns the message associated with errorCode.

<span id="page-67-1"></span>**8.4.5.4 TsyncErrorDomain::ThrowAsException**

*Header file:* #include "ara/tsync/tsync\_error\_domain.h" *Scope:* [class ara::tsync::TsyncErrorDomain](#page-66-5)

*Parameters (in):* errorCode The error to throw.

c*[\(RS\\_AP\\_00120,](#page-16-10) [RS\\_AP\\_00121,](#page-16-11) [RS\\_AP\\_00130\)](#page-16-4)*

*Symbol:* ThrowAsException(const ara::core::ErrorCode &errorCode)

noexcept(false) override;

**main::Message** d

*Kind:* function

*Exception Safety:* noexcept

**main::ThrowAsException** d

*Kind:* function

*Return value:* None

*Exception Safety:* noexcept(false)

<span id="page-67-2"></span>**[SWS\_TS\_00907]**{DRAFT} **Definition of API function ara::tsync::TsyncErrorDo-**

*Syntax:* const char \* Message (CodeType errorCode) const noexcept override;

<span id="page-67-3"></span>**[SWS\_TS\_00908]**{DRAFT} **Definition of API function ara::tsync::TsyncErrorDo-**

*Syntax:* void ThrowAsException (const ara::core::ErrorCode &errorCode) const

*Description:* Creates a new instance of TsyncException from errorCode and throws it as a C++ exception.

68 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Return value:* const char \* The message associated with the error code.

c*[\(RS\\_AP\\_00120,](#page-16-10) [RS\\_AP\\_00121,](#page-16-11) [RS\\_AP\\_00130,](#page-16-4) [RS\\_AP\\_00132\)](#page-16-12)*

<span id="page-68-0"></span>**8.5 C++ Time Validation Interface**

<span id="page-68-2"></span>**8.5.1.1 TimeMasterMeasurementType**

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h"

<span id="page-68-6"></span>*Symbol:* TimeMasterMeasurementType

**surementType::preciseOriginTimestamp** d

*Symbol:* preciseOriginTimestamp *Type:* [ara::tsync::Timestamp](#page-36-9)

**surementType::syncEgressTimestamp** d

*Description:* egress timestamp of Sync frame

*Symbol:* syncEgressTimestamp

*Scope:* namespace ara::tsync

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Syntax:* struct TimeMasterMeasurementType final {...}; *Description:* Structure with detailed data for validation of the Time Master .

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Syntax:* ara::tsync::Timestamp preciseOriginTimestamp;

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Scope:* [struct ara::tsync::TimeMasterMeasurementType](#page-68-6)

*Syntax:* std::uint64\_t syncEgressTimestamp;

*Scope:* [struct ara::tsync::TimeMasterMeasurementType](#page-68-6)

*Description:* egress timestamp of Sync frame in Global Time

<span id="page-68-3"></span>**[SWS\_TS\_00414]**{DRAFT} **Definition of API class ara::tsync::TimeMasterMea-**

<span id="page-68-4"></span>**[SWS\_TS\_14140]**{DRAFT} **Definition of API variable ara::tsync::TimeMasterMea-**

<span id="page-68-5"></span>**[SWS\_TS\_14141]**{DRAFT} **Definition of API variable ara::tsync::TimeMasterMea-**

69 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-68-1"></span>**8.5.1 Type definitions**

*Kind:* struct

**surementType** d

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

*Kind:* variable

*Kind:* variable

*Type:* std::uint64\_t

<span id="page-69-2"></span>**[SWS\_TS\_14142]**{DRAFT} **Definition of API variable ara::tsync::TimeMasterMea-**

<span id="page-69-1"></span>**[SWS\_TS\_00415]**{DRAFT} **Definition of API class ara::tsync::TimeSlaveMeasure-**

<span id="page-69-3"></span>**[SWS\_TS\_14150]**{DRAFT} **Definition of API variable ara::tsync::TimeSlaveMea-**

70 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Syntax:* struct TimeSlaveMeasurementType final {...}; *Description:* Structure with detailed data for validation of the Time Slave .

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Syntax:* ara::tsync::Timestamp preciseOriginTimestamp; *Description:* preciseOriginTimestamp taken from the received Follow\_Up frame

*Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-69-4)

*Scope:* [struct ara::tsync::TimeMasterMeasurementType](#page-68-6)

*Syntax:* std::uint16\_t sequenceId; *Description:* sequence Id of sent Ethernet frame

<span id="page-69-0"></span>**8.5.1.2 TimeSlaveMeasurementType**

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h"

**surementType::preciseOriginTimestamp** d

*Symbol:* preciseOriginTimestamp *Type:* [ara::tsync::Timestamp](#page-36-9)

<span id="page-69-4"></span>*Scope:* namespace ara::tsync *Symbol:* TimeSlaveMeasurementType

**surementType::sequenceId** d

*Kind:* variable

*Symbol:* sequenceId *Type:* std::uint16\_t

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

**mentType** d

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

*Kind:* variable

*Kind:* struct

<span id="page-70-0"></span>**[SWS\_TS\_14151]**{DRAFT} **Definition of API variable ara::tsync::TimeSlaveMea-**

<span id="page-70-1"></span>**[SWS\_TS\_14152]**{DRAFT} **Definition of API variable ara::tsync::TimeSlaveMea-**

<span id="page-70-2"></span>**[SWS\_TS\_14153]**{DRAFT} **Definition of API variable ara::tsync::TimeSlaveMea-**

<span id="page-70-3"></span>**[SWS\_TS\_14154]**{DRAFT} **Definition of API variable ara::tsync::TimeSlaveMea-**

71 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**surementType::referenceGlobalTimestamp** d

*Symbol:* referenceGlobalTimestamp *Type:* [ara::tsync::Timestamp](#page-36-9)

*Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-69-4)

*Description:* SyncLocal Time Tuple (Global Time part) .

**surementType::syncIngressTimestamp** d

*Symbol:* syncIngressTimestamp

**surementType::correctionField** d

*Kind:* variable

*Kind:* variable

*Type:* std::uint64\_t

*Symbol:* correctionField *Type:* std::int64\_t

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Syntax:* ara::tsync::Timestamp referenceGlobalTimestamp;

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Description:* ingress timestamp of Sync frame converted to Virtual Local Time

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Description:* correctionField taken from the received Follow\_Up frame

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-69-4)

*Syntax:* std::uint64\_t referenceLocalTimestamp; *Description:* SyncLocal Time Tuple (Virtual Local Time part) .

*Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-69-4)

*Syntax:* std::int64\_t correctionField;

**surementType::referenceLocalTimestamp** d

*Symbol:* referenceLocalTimestamp

*Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-69-4)

*Syntax:* std::uint64\_t syncIngressTimestamp;

*Kind:* variable

*Kind:* variable

*Type:* std::uint64\_t

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

<span id="page-71-2"></span>**[SWS\_TS\_14155]**{DRAFT} **Definition of API variable ara::tsync::TimeSlaveMea-**

<span id="page-71-3"></span>**[SWS\_TS\_14156]**{DRAFT} **Definition of API variable ara::tsync::TimeSlaveMea-**

<span id="page-71-1"></span>**[SWS\_TS\_00416]**{DRAFT} **Definition of API class ara::tsync::PdelayInitiatorMea-**

72 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Description:* Structure with detailed timing data for the pDelay Initiator .

*Syntax:* struct PdelayInitiatorMeasurementType final {...};

*Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-69-4)

*Syntax:* std::uint16\_t sequenceId; *Description:* sequence Id of received Sync frame

<span id="page-71-0"></span>**8.5.1.3 PdelayInitiatorMeasurementType**

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h"

<span id="page-71-4"></span>*Symbol:* PdelayInitiatorMeasurementType

*Scope:* namespace ara::tsync

*Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-69-4)

*Syntax:* std::uint32\_t pDelay; *Description:* currently valid pDelay value

**surementType::pDelay** d

*Kind:* variable

*Symbol:* pDelay *Type:* std::uint32\_t

**surementType::sequenceId** d

*Kind:* variable

*Symbol:* sequenceId *Type:* std::uint16\_t

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

**surementType** d

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

*Kind:* struct

<span id="page-72-0"></span>**[SWS\_TS\_14160]**{DRAFT} **Definition of API variable ara::tsync::PdelayInitiator**

<span id="page-72-1"></span>**[SWS\_TS\_14161]**{DRAFT} **Definition of API variable ara::tsync::PdelayInitiator**

<span id="page-72-2"></span>**[SWS\_TS\_14162]**{DRAFT} **Definition of API variable ara::tsync::PdelayInitiator**

*Description:* ingress timestamp of Pdelay\_Req in Global Time taken from the received Pdelay\_Resp

<span id="page-72-3"></span>**[SWS\_TS\_14163]**{DRAFT} **Definition of API variable ara::tsync::PdelayInitiator**

*Description:* egress timestamp of Pdelay\_Resp in Global Time taken from the received Pdelay\_Resp\_

73 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**MeasurementType::requestOriginTimestamp** d

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-71-4)

*Syntax:* std::uint64\_t requestOriginTimestamp; *Description:* egress timestamp of Pdelay\_Req in Virtual Local Time

**MeasurementType::responseReceiptTimestamp** d

*Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-71-4)

*Syntax:* std::uint64\_t responseReceiptTimestamp; *Description:* ingress timestamp of Pdelay\_Resp in Virtual Local Time

**MeasurementType::requestReceiptTimestamp** d

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Syntax:* ara::tsync::Timestamp requestReceiptTimestamp;

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Syntax:* ara::tsync::Timestamp responseOriginTimestamp;

*Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-71-4)

Follow\_Up

*Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-71-4)

**MeasurementType::responseOriginTimestamp** d

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Kind:* variable

*Type:* std::uint64\_t

*Kind:* variable

*Type:* std::uint64\_t

*Kind:* variable

*Kind:* variable

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

*Symbol:* requestOriginTimestamp

*Symbol:* responseReceiptTimestamp

*Symbol:* requestReceiptTimestamp *Type:* [ara::tsync::Timestamp](#page-36-9)

*Symbol:* responseOriginTimestamp *Type:* [ara::tsync::Timestamp](#page-36-9)

<span id="page-73-0"></span>**[SWS\_TS\_14164]**{DRAFT} **Definition of API variable ara::tsync::PdelayInitiator**

<span id="page-73-1"></span>**[SWS\_TS\_14165]**{DRAFT} **Definition of API variable ara::tsync::PdelayInitiator**

<span id="page-73-2"></span>**[SWS\_TS\_14166]**{DRAFT} **Definition of API variable ara::tsync::PdelayInitiator**

<span id="page-73-3"></span>**[SWS\_TS\_14167]**{DRAFT} **Definition of API variable ara::tsync::PdelayInitiator**

5

74 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**MeasurementType::referenceLocalTimestamp** d

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Description:* value of the Virtual Local Time of the reference Global Time Tuple

*Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-71-4)

*Syntax:* std::uint64\_t referenceLocalTimestamp;

**MeasurementType::referenceGlobalTimestamp** d

*Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-71-4)

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Syntax:* ara::tsync::Timestamp referenceGlobalTimestamp;

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-71-4)

*Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-71-4)

*Description:* value of the local instance of the Global Time of the reference Global Time Tuple

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

*Kind:* variable

*Type:* std::uint64\_t

*Kind:* variable

**MeasurementType::pDelay** d

*Kind:* variable

*Symbol:* pDelay *Type:* std::uint32\_t

*Symbol:* referenceLocalTimestamp

*Symbol:* referenceGlobalTimestamp *Type:* [ara::tsync::Timestamp](#page-36-9)

*Syntax:* std::uint32\_t pDelay; *Description:* currently valid pDelay value

**MeasurementType::sequenceId** d

*Kind:* variable

*Symbol:* sequenceId *Type:* std::uint16\_t

<span id="page-74-4"></span>4

<span id="page-74-1"></span>**[SWS\_TS\_00417]**{DRAFT} **Definition of API class ara::tsync::PdelayResponder**

<span id="page-74-2"></span>**[SWS\_TS\_14170]**{DRAFT}**Definition of API variable ara::tsync::PdelayResponder**

<span id="page-74-3"></span>**[SWS\_TS\_14171]**{DRAFT}**Definition of API variable ara::tsync::PdelayResponder**

75 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Syntax:* std::uint16\_t sequenceId; *Description:* sequence Id of sent Pdelay\_Req frame

<span id="page-74-0"></span>**8.5.1.4 PdelayResponderMeasurementType**

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h"

*Symbol:* PdelayResponderMeasurementType

**MeasurementType::requestReceiptTimestamp** d

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::PdelayResponderMeasurementType](#page-74-4)

*Description:* ingress timestamp of Pdelay\_Req converted to Virtual Local Time

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::PdelayResponderMeasurementType](#page-74-4)

*Description:* egress timestamp of Pdelay\_Resp converted to Virtual Local Time

*Syntax:* std::uint64\_t responseOriginTimestamp;

*Syntax:* std::uint64\_t requestReceiptTimestamp;

**MeasurementType::responseOriginTimestamp** d

*Scope:* namespace ara::tsync

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Syntax:* struct PdelayResponderMeasurementType final {...}; *Description:* Structure with detailed timing data for the pDelay Responder .

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

**MeasurementType** d

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

*Kind:* variable

*Type:* std::uint64\_t

*Kind:* variable

*Type:* std::uint64\_t

*Symbol:* requestReceiptTimestamp

*Symbol:* responseOriginTimestamp

*Kind:* struct

<span id="page-75-0"></span>**[SWS\_TS\_14172]**{DRAFT}**Definition of API variable ara::tsync::PdelayResponder**

*Description:* value of the Virtual Local Time of the reference Global Time Tuple used to convert request ReceiptTimestamp and responseOriginTimestamp into Global Time

<span id="page-75-1"></span>**[SWS\_TS\_14173]**{DRAFT}**Definition of API variable ara::tsync::PdelayResponder**

*Description:* value of the local instance of the Global Time of the reference Global Time Tuple used to convert requestReceiptTimestamp and responseOriginTimestamp into Global Time

<span id="page-75-2"></span>**[SWS\_TS\_14174]**{DRAFT}**Definition of API variable ara::tsync::PdelayResponder**

76 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**MeasurementType::referenceLocalTimestamp** d

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::PdelayResponderMeasurementType](#page-74-4)

*Syntax:* std::uint64\_t referenceLocalTimestamp;

**MeasurementType::referenceGlobalTimestamp** d

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::PdelayResponderMeasurementType](#page-74-4)

*Syntax:* ara::tsync::Timestamp referenceGlobalTimestamp;

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::PdelayResponderMeasurementType](#page-74-4)

*Kind:* variable

*Type:* std::uint64\_t

*Kind:* variable

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

*Symbol:* referenceLocalTimestamp

*Symbol:* referenceGlobalTimestamp *Type:* [ara::tsync::Timestamp](#page-36-9)

**MeasurementType::sequenceId** d

*Syntax:* std::uint16\_t sequenceId;

*Description:* sequence Id of received Pdelay\_Req frame

*Kind:* variable

*Symbol:* sequenceId *Type:* std::uint16\_t

<span id="page-76-0"></span>**8.5.2 Provider TimeBase Validation Notification**

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h"

*Symbol:* ProviderTimeBaseValidationNotification

gfddfgfdg

*Scope:* namespace ara::tsync

c*[\(RS\\_TS\\_00034,](#page-18-1) [RS\\_TS\\_00029\)](#page-18-6)*

*Kind:* function

*Description:* Destructor .

*Kind:* function

*Return value:* None

*Exception Safety:* not exception safe

c*[\(RS\\_TS\\_00034,](#page-18-1) [RS\\_TS\\_00029\)](#page-18-6)*

c*[\(RS\\_TS\\_00034,](#page-18-1) [RS\\_TS\\_00030\)](#page-18-3)*

<span id="page-76-1"></span>**8.5.2.1 SetPdelayResponderData**

*Header file:* #include "ara/tsync/provider\_time\_base\_validation\_notification.h"

*Syntax:* class ProviderTimeBaseValidationNotification {...};

*Header file:* #include "ara/tsync/provider\_time\_base\_validation\_notification.h"

*Scope:* [class ara::tsync::ProviderTimeBaseValidationNotification](#page-76-6)

**BaseValidationNotification::SetPdelayResponderData** d

*Scope:* [class ara::tsync::ProviderTimeBaseValidationNotification](#page-76-6)

*Header file:* #include "ara/tsync/provider\_time\_base\_validation\_notification.h"

<span id="page-76-5"></span>[Type](#page-74-4) &measurementData)=0;

*Parameters (in):* measurementData Detailed timing data for the pDelay Responder

*Description:* Provide the recorded data block for the pPelay Responder of the Time Base.

*Symbol:* ~ProviderTimeBaseValidationNotification()

<span id="page-76-6"></span>recorded for the Time Base.

**ValidationNotification** d

*Kind:* class

<span id="page-76-2"></span>**[SWS\_TS\_00419]**{DRAFT} **Definition of API class ara::tsync::ProviderTimeBase**

*Description:* Callback interface to notify (Validator) Application about the availability of a new data block

<span id="page-76-4"></span>**[SWS\_TS\_01301]**{DRAFT} **Definition of API function ara::tsync::ProviderTime**

<span id="page-76-3"></span>**[SWS\_TS\_00423]**{DRAFT} **Definition of API function ara::tsync::ProviderTime**

*Symbol:* SetPdelayResponderData(const PdelayResponderMeasurementType &measurementData) *Syntax:* virtual void SetPdelayResponderData (const [PdelayResponderMeasurement](#page-74-4)

77 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**BaseValidationNotification::~ProviderTimeBaseValidationNotification** d

*Syntax:* virtual ~ProviderTimeBaseValidationNotification ()=default;

<span id="page-77-2"></span>**[SWS\_TS\_00421]**{DRAFT} **Definition of API function ara::tsync::ProviderTime**

<span id="page-77-3"></span>**[SWS\_TS\_00428]**{DRAFT}**Definition of API class ara::tsync::ConsumerTimeBase**

*Description:* Callback interface to notify Consumer Application about the availability of a new data block

<span id="page-77-4"></span>**[SWS\_TS\_01300]**{DRAFT} **Definition of API function ara::tsync::ConsumerTime**

78 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**BaseValidationNotification::~ConsumerTimeBaseValidationNotification** d

*Syntax:* virtual ~ConsumerTimeBaseValidationNotification ()=default;

<span id="page-77-0"></span>**8.5.2.2 SetMasterTimingData**

*Kind:* function

*Return value:* None

**ValidationNotification** d

*Kind:* class

*Exception Safety:* not exception safe

c*[\(RS\\_TS\\_00034,](#page-18-1) [RS\\_TS\\_00029\)](#page-18-6)*

**BaseValidationNotification::SetMasterTimingData** d

*Header file:* #include "ara/tsync/provider\_time\_base\_validation\_notification.h"

*Symbol:* SetMasterTimingData(const TimeMasterMeasurementType &measurementData) *Syntax:* virtual void SetMasterTimingData (const [TimeMasterMeasurementType](#page-68-6)

*Parameters (in):* measurementData Detailed data for validation of the Time Master

*Description:* Provide the recorded data block for the Time Master of the Time Base.

*Header file:* #include "ara/tsync/consumer\_time\_base\_validation\_notification.h"

*Syntax:* class ConsumerTimeBaseValidationNotification {...};

*Header file:* #include "ara/tsync/consumer\_time\_base\_validation\_notification.h"

*Scope:* [class ara::tsync::ConsumerTimeBaseValidationNotification](#page-77-6)

*Symbol:* ~ConsumerTimeBaseValidationNotification()

<span id="page-77-6"></span>recorded for the Time Base. .

*Scope:* [class ara::tsync::ProviderTimeBaseValidationNotification](#page-76-6)

<span id="page-77-5"></span>&measurementData)=0;

<span id="page-77-1"></span>**8.5.3 Consumer TimeBase Provider Notification**

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h"

*Symbol:* ConsumerTimeBaseValidationNotification

*Scope:* namespace ara::tsync

c*[\(RS\\_TS\\_00034,](#page-18-1) [RS\\_TS\\_00030\)](#page-18-3)*

*Kind:* function

*Description:* Destructor .

c*[\(RS\\_TS\\_00034,](#page-18-1) [RS\\_TS\\_00030\)](#page-18-3)*

<span id="page-78-3"></span>**[SWS\_TS\_00422]**{DRAFT} **Definition of API function ara::tsync::ConsumerTime**

<span id="page-78-0"></span>**8.5.3.1 SetPdelayInitiatorData**

*Kind:* function

*Return value:* None

*Exception Safety:* not exception safe

c*[\(RS\\_TS\\_00034,](#page-18-1) [RS\\_TS\\_00030\)](#page-18-3)*

<span id="page-78-1"></span>**8.5.3.2 SetSlaveTimingData**

*Kind:* function

*Return value:* None

*Exception Safety:* not exception safe

c*[\(RS\\_TS\\_00034,](#page-18-1) [RS\\_TS\\_00030\)](#page-18-3)*

**BaseValidationNotification::SetPdelayInitiatorData** d

**BaseValidationNotification::SetSlaveTimingData** d

*Header file:* #include "ara/tsync/consumer\_time\_base\_validation\_notification.h"

*Symbol:* SetPdelayInitiatorData(const PdelayInitiatorMeasurementType &measurementData)

*Syntax:* virtual void SetPdelayInitiatorData (const [PdelayInitiatorMeasurement](#page-71-4)

<span id="page-78-2"></span>**[SWS\_TS\_00420]**{DRAFT} **Definition of API function ara::tsync::ConsumerTime**

79 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Scope:* [class ara::tsync::ConsumerTimeBaseValidationNotification](#page-77-6)

<span id="page-78-5"></span>[Type](#page-71-4) &measurementData)=0;

*Parameters (in):* measurementData Detailed timing data for the pDelay Initiator

*Description:* Provide the recorded data block for the pPelay Initiator of the Time Base.

*Header file:* #include "ara/tsync/consumer\_time\_base\_validation\_notification.h"

*Symbol:* SetSlaveTimingData(const TimeSlaveMeasurementType &measurementData) *Syntax:* virtual void SetSlaveTimingData (const [TimeSlaveMeasurementType](#page-69-4)

*Parameters (in):* measurementData Detailed data for validation of the Time Slave

*Description:* Provide the recorded data block for the Time Slave of the Time Base.

*Scope:* [class ara::tsync::ConsumerTimeBaseValidationNotification](#page-77-6)

<span id="page-78-4"></span>&measurementData)=0;

<span id="page-79-0"></span>**8.6 C++ Time Precision Interface**

<span id="page-79-2"></span>**8.6.1.1 TimePrecisionMeasurement type**

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h"

<span id="page-79-8"></span>*Scope:* namespace ara::tsync *Symbol:* TimePrecisionMeasurement

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

*Syntax:* struct TimePrecisionMeasurement final {...};

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

<span id="page-79-6"></span>Range: 0..4294967295 (4 Byte)

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

<span id="page-79-7"></span>Range: 0..999999999 (4 Byte)

*Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-79-8)

*Syntax:* std::uint32\_t glbNanoSeconds;

*Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-79-8)

*Syntax:* std::uint32\_t glbSeconds;

*Description:* Structure with detailed data for precision measurement of the Time Slave .

<span id="page-79-3"></span>**[SWS\_TS\_01400] Definition of API class ara::tsync::TimePrecisionMeasurement**

<span id="page-79-4"></span>**[SWS\_TS\_01401] Definition of API variable ara::tsync::TimePrecisionMeasure-**

*Description:* Seconds of the Local Time Base directly after synchronization with the Global Time Base.

<span id="page-79-5"></span>**[SWS\_TS\_01402] Definition of API variable ara::tsync::TimePrecisionMeasure-**

*Description:* Nanoseconds of the Local Time Base directly after synchronization with the Global Time Base.

80 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-79-1"></span>**8.6.1 Type definitions**

*Kind:* struct

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

**ment::glbSeconds** d

*Kind:* variable

*Symbol:* glbSeconds *Type:* std::uint32\_t

**ment::glbNanoSeconds** d

*Kind:* variable

*Symbol:* glbNanoSeconds *Type:* std::uint32\_t

d

<span id="page-80-0"></span>**[SWS\_TS\_01403]**{DRAFT} **Definition of API variable ara::tsync::TimePrecision**

*Description:* TimeBaseStatus Time Base Status of the Local Time Base directly after synchronization with the

<span id="page-80-3"></span>Global Time Base TIMEOUT 0x01 Bit 0 (LSB): 0x00: No Timeout on receiving Synchronisation Messages 0x01: Timeout on receiving Synchronisation Messages SYNC\_TO\_GATEWAY 0x04 Bit 2 0x00: Local Time Base is synchronous to Global Time Master 0x04: Local Time Base updates are based on a Time Gateway below the Global Time Master GLOBAL\_TIME\_BASE 0x08 Bit 3 0x00: Local Time Base is based on Local Time Base reference clock only (never synchronized with Global Time Base) 0x08: Local Time Base was at least synchronized with Global Time Base one time TIMELEAP\_FUTURE 0x10 Bit 4 0x00: No leap into the future within the received time for Time Base 0x10: Leap into the future within the received time for Time Base exceeds a configured threshold TIMELEAP\_PAST 0x20 Bit 5 0x00: No leap into the past within the received time for Time Base 0x20: Leap into the past within the received time for Time Base exceeds a configured threshold Description Bit 1, 6, and 7 are always 0 (reserved for future usage) Variables of this type are used to express if and how a Local Time Base is synchronized to the Global Time Master. The type is a bitfield of individual status bits, although not every combination is possible, i.e. any of the bits TIMEOUT, TIMELEAP\_FUTURE, TIMELEAP\_PAST

and SYNC\_TO\_GATEWAY can only be set if the GLOBAL\_TIME\_BASE bit is set. .

<span id="page-80-1"></span>**[SWS\_TS\_01404] Definition of API variable ara::tsync::TimePrecisionMeasure-**

*Description:* Least significant 32 bit of the Virtual Local Time directly after synchronization with the Global

<span id="page-80-2"></span>**[SWS\_TS\_01405] Definition of API variable ara::tsync::TimePrecisionMeasure-**

81 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**Measurement::timeBaseStatus** d

*Symbol:* timeBaseStatus *Type:* std::uint8\_t

c*[\(RS\\_TS\\_00034,](#page-18-1) [RS\\_TS\\_00021\)](#page-17-4)*

**ment::virtualLocalTimeLow** d

*Symbol:* virtualLocalTimeLow

*Type:* std::uint32\_t

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

**ment::rateDeviation** d

*Kind:* variable

*Symbol:* rateDeviation *Type:* std::int16\_t

*Kind:* variable

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

Range: 0..4294967295 (4 Byte)

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

<span id="page-80-5"></span>Range: 0..+-32000 (2 Byte)

*Description:* Calculated Rate Deviation directly after rate deviation measurement.

*Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-79-8)

*Syntax:* std::int16\_t rateDeviation;

*Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-79-8)

*Syntax:* std::uint32\_t virtualLocalTimeLow;

<span id="page-80-4"></span>Time Base.

*Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-79-8)

*Syntax:* std::uint8\_t timeBaseStatus;

*Kind:* variable

<span id="page-81-0"></span>**[SWS\_TS\_01406] Definition of API variable ara::tsync::TimePrecisionMeasure-**

*Description:* Seconds of the Local Time Base directly before synchronization with the Global Time Base.

<span id="page-81-1"></span>**[SWS\_TS\_01407] Definition of API variable ara::tsync::TimePrecisionMeasure-**

*Description:* Nanoseconds of the Local Time Base directly before synchronization with the Global Time Base.

<span id="page-81-2"></span>**[SWS\_TS\_01408] Definition of API variable ara::tsync::TimePrecisionMeasure-**

82 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

<span id="page-81-3"></span>Range: 0..4294967295 (4 Byte)

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

<span id="page-81-4"></span>Range: 0..999999999 (4 Byte)

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

<span id="page-81-5"></span>Range: 0..4294967295 (4 Byte)

*Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-79-8)

*Description:* Current propagation delay in nanoseconds.

*Syntax:* std::uint32\_t pathDelay;

*Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-79-8)

*Syntax:* std::uint32\_t locNanoSeconds;

*Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-79-8)

*Syntax:* std::uint32\_t locSeconds;

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

**ment::pathDelay** d

c*[\(RS\\_TS\\_00034\)](#page-18-1)*

*Kind:* variable

*Symbol:* pathDelay *Type:* std::uint32\_t

**ment::locSeconds** d

*Kind:* variable

*Symbol:* locSeconds *Type:* std::uint32\_t

**ment::locNanoSeconds** d

*Kind:* variable

*Symbol:* locNanoSeconds *Type:* std::uint32\_t

can be set by means of the method setRateCorrection(). false: rate correction cannot be set by method setRate

true: rate correction can be set by method setRate

correction cancels out the rate and time deviation. Unit:

this value will be corrected by a linear reduction over a defined timespan. Values equal and greater than this value will be corrected by immediately setting the correct

time and rate in form of a jump. Unit: seconds.

<span id="page-82-0"></span>**A Mentioned Class Tables**

*Class* **TimeSyncCorrection**

*Base ARObject*

allowProvider RateCorrection

offsetCorrection AdaptionInterval

offsetCorrection JumpThreshold

rateCorrections

<span id="page-82-5"></span>Measurement Duration

rateDeviation Measurement Duration

<span id="page-82-3"></span>cyclicBackup Interval

persistency Deployment Element

<span id="page-82-2"></span>timeBase Provider

Per

classes mentioned in the context of this document.

*Aggregated by* SynchronizedTimeBaseProvider.timeSyncCorrection *Attribute Type Mult. Kind Note*

*Class* **TimeBaseProviderToPersistencyMapping**

*Aggregated by* ARPackage.element

Element

Provider

For the sake of completeness, this chapter contains class tables representing meta-

<span id="page-82-8"></span><span id="page-82-4"></span>Boolean 0..1 attr Defines whether the rate correction value of a Time Base

Correction().

Correction().

seconds.

PositiveInteger 0..1 attr Number of simultaneous rate measurements to determine

TimeValue 0..1 attr Time span used to calculate the rate deviation. Unit: seconds.

<span id="page-82-1"></span>**Table A.1: TimeSyncCorrection**

PersistencyDeploymentElement for the purpose of storing and retrieving the time value.

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDeployment*

TimeValue 0..1 attr Time interval in seconds to store the time base value

retrieved from.

Provider.

periodically to persistence.

0..1 ref This reference represents the PersistencyDeployment

0..1 ref This reference represents the mapped TimeBase

Element where the time value shall be stored in and

*Base ARElement*, *ARObject*, *CollectableElement*, *FunctionalClusterInteractsWithFunctionalClusterMapping*,

**Table A.2: TimeBaseProviderToPersistencyMapping**

83 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::TimeSync

**Tags:** atp.recommendedPackage=FCInteractions

*Element*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

PersistencyDeployment

SynchronizedTimeBase

*Note* This meta-class represents the ability to define a mapping between a TimeBaseProvider and a

the current rate deviation.

<span id="page-82-6"></span>TimeValue 0..1 attr Threshold for the correction method. Deviations below

<span id="page-82-7"></span>TimeValue 0..1 attr Defines the interval during which the adaptive rate

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::TimeSync *Note* This meta-class represents the attributes used for the correction of time synchronization.

*Class* **GlobalTimeDomain**

*Aggregated by* ARPackage.element

globalTime CorrectionProps

globalTime Domain Property

<span id="page-83-1"></span>globalTime Master

globalTimeSub Domain

network SegmentId

offsetTime Domain

*Package* M2::AUTOSARTemplates::SystemTemplate::GlobalTime *Note* This represents the ability to define a global time domain.

*Attribute Type Mult. Kind Note*

GlobalTimeCorrection

AbstractGlobalTime DomainProps

NetworkSegment Identification

Props

<span id="page-83-0"></span>**Tags:** atp.recommendedPackage=GlobalTimeDomains

*Base ARElement*, *ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*,

debounceTime TimeValue 0..1 attr Defines the minimum amount of time between two time

domainId PositiveInteger 0..1 attr This represents the ID of the GlobalTimeDomain used in

gateway GlobalTimeGateway \* aggr A GlobalTimeGateway may exist in the context of a

*PackageableElement*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

sync messages are transmitted.

management.

Point.shortLabel

another.

**Tags:**

**Tags:**

[GlobalTimeMaster](#page-84-2) 0..1 aggr This represents the single master of a GlobalTime

receiver.

**Tags:**

[GlobalTimeDomain](#page-83-0) \* ref By this means it is possible to create a hierarchy of sub

**Tags:**

domain.

5

84 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[GlobalTimeDomain](#page-83-0) 0..1 ref Reference to a synchronized time domain this offset time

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

vh.latestBindingTime=postBuild

0..1 ref The GlobalTimeMaster is bound to the Communication

message and the next periodic message.

as the root of global time information.

0..1 ref The GlobalTimeSlave is bound to the Communication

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

Boolean 0..1 attr If set to TRUE, the GlobalTimeMaster is supposed to act

Connector.

TimeValue 0..1 attr Defines the minimum time between an "immediate"

<span id="page-84-2"></span>**Table A.3: GlobalTimeDomain**

*Subclasses* GlobalTimeCanMaster, GlobalTimeEthMaster, GlobalTimeFrMaster, UserDefinedGlobalTimeMaster

syncPeriod TimeValue 0..1 attr This represents the period. Unit: seconds

*Subclasses* GlobalTimeCanSlave, GlobalTimeEthSlave, GlobalTimeFrSlave, UserDefinedGlobalTimeSlave

5

85 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-84-3"></span>**Table A.4: GlobalTimeMaster**

pduTriggering PduTriggering 0..1 ref This PduTriggering will be taken to transmit the global

<span id="page-84-4"></span>slave [GlobalTimeSlave](#page-84-3) \* aggr This represents the collections of slaves of the Global

*Class* **GlobalTimeDomain**

*Class GlobalTimeMaster* (abstract)

*Aggregated by* [GlobalTimeDomain.](#page-83-0)[globalTimeMaster](#page-83-1)

Communication Connector

*Class GlobalTimeSlave* (abstract)

*Aggregated by* [GlobalTimeDomain.](#page-83-0)[slave](#page-84-4)

Communication Connector

*Package* M2::AUTOSARTemplates::SystemTemplate::GlobalTime *Note* This represents the generic concept of a global time master. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::GlobalTime *Note* This represents the generic concept of a global time slave. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

<span id="page-84-0"></span>syncLoss Timeout

communication Connector

<span id="page-84-1"></span>isSystemWide GlobalTime Master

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

86 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-85-2"></span>PositiveInteger 0..1 attr Defines the required number of updates to the Time Base

*Class GlobalTimeSlave* (abstract)

followUp TimeoutValue

timeLeap HealingCounter

<span id="page-85-1"></span>timeLeapPast Threshold

<span id="page-85-0"></span>timeLeapFuture Threshold

<span id="page-86-0"></span>**B Interfaces to other Functional Clusters (informative)**

**Note:** This is chapter is created in the scope of the new SWS document template and

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapters [8](#page-36-0) can also be used for

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

87 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

provider. Additional interfaces, parameters and return values can be added.

in the current version is not applicable.

interaction between Functional Clusters.

<span id="page-86-2"></span>**B.2 Interface Tables**

No content.

might depend e.g. on the used Operating System.

<span id="page-86-1"></span>**B.1 Overview**

<span id="page-87-0"></span>**C Change history of AUTOSAR traceable items**

links in the document.

**AUTOSAR Release R23-11**

<span id="page-87-2"></span>**C.1.1 Added Specification Items in R23-11**

[TS\\_01300\]](#page-77-4) [\[SWS\\_TS\\_01301\]](#page-76-4) [\[SWS\\_TS\\_14175\]](#page-23-7)

<span id="page-87-3"></span>**C.1.2 Changed Specification Items in R23-11**

<span id="page-87-4"></span>**C.1.3 Deleted Specification Items in R23-11**

none

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-87-1"></span>**C.1 Traceable item history of this document according to**

[\[SWS\\_TS\\_00901\]](#page-63-3) [\[SWS\\_TS\\_00902\]](#page-64-3) [\[SWS\\_TS\\_00903\]](#page-64-2) [\[SWS\\_TS\\_00904\]](#page-66-4) [\[SWS\\_-](#page-66-2) [TS\\_00905\]](#page-66-2) [\[SWS\\_TS\\_00906\]](#page-66-3) [\[SWS\\_TS\\_00907\]](#page-67-2) [\[SWS\\_TS\\_00908\]](#page-67-3) [\[SWS\\_TS\\_00909\]](#page-65-3) [\[SWS\\_TS\\_00910\]](#page-65-4) [\[SWS\\_TS\\_01061\]](#page-61-3) [\[SWS\\_TS\\_01062\]](#page-61-4) [\[SWS\\_TS\\_01204\]](#page-47-2) [\[SWS\\_-](#page-77-4)

[\[SWS\\_TS\\_00042\]](#page-28-1) [\[SWS\\_TS\\_00047\]](#page-28-6) [\[SWS\\_TS\\_00049\]](#page-29-3) [\[SWS\\_TS\\_00052\]](#page-29-6) [\[SWS\\_-](#page-30-2) [TS\\_00058\]](#page-30-2) [\[SWS\\_TS\\_00064\]](#page-26-8) [\[SWS\\_TS\\_00070\]](#page-29-9) [\[SWS\\_TS\\_00071\]](#page-29-10) [\[SWS\\_TS\\_00202\]](#page-21-4) [\[SWS\\_TS\\_00420\]](#page-78-2) [\[SWS\\_TS\\_00421\]](#page-77-2) [\[SWS\\_TS\\_00422\]](#page-78-3) [\[SWS\\_TS\\_00423\]](#page-76-3) [\[SWS\\_-](#page-32-7) [TS\\_00803\]](#page-32-7) [\[SWS\\_TS\\_01001\]](#page-51-5) [\[SWS\\_TS\\_01002\]](#page-52-0) [\[SWS\\_TS\\_01003\]](#page-52-1) [\[SWS\\_TS\\_01004\]](#page-52-2) [\[SWS\\_TS\\_01005\]](#page-53-2) [\[SWS\\_TS\\_01006\]](#page-53-3) [\[SWS\\_TS\\_01101\]](#page-39-3) [\[SWS\\_TS\\_01102\]](#page-40-0) [\[SWS\\_-](#page-40-1) [TS\\_01103\]](#page-40-1) [\[SWS\\_TS\\_01104\]](#page-40-2) [\[SWS\\_TS\\_01105\]](#page-41-2) [\[SWS\\_TS\\_01106\]](#page-41-3) [\[SWS\\_TS\\_01107\]](#page-41-1) [\[SWS\\_TS\\_01110\]](#page-43-4) [\[SWS\\_TS\\_01201\]](#page-46-1) [\[SWS\\_TS\\_01202\]](#page-46-2) [\[SWS\\_TS\\_01203\]](#page-46-3) [\[SWS\\_-](#page-47-3)

88 of 88 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[TS\\_01205\]](#page-47-3) [\[SWS\\_TS\\_01206\]](#page-47-4) [\[SWS\\_TS\\_01207\]](#page-47-1) [\[SWS\\_TS\\_01209\]](#page-48-3)