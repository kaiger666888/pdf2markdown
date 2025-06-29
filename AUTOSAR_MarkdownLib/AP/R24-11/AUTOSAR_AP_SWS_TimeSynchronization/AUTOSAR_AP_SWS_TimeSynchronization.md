• Offset Time Base feature removed

• Start of transmission of sync message

• List of Adaptive Platform Functional

• Support for restorage of Global Time from persistent memory added

• Several minor clarifications and

• Document clean-up, Title changed

• Review findings (terminology, typos, etc.)

• Chapter "9 Sequence diagrams" temporarily deleted for clean-up

<span id="page-0-0"></span>**Document Title** Specification of Time

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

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

5

1 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

• Uptraces updated

• Application errors added

• TSYNC API redesign and requirments

• Document adapted to new template

• Terminology clarification and cleanup

• Requirements traceability changed to Foundation RS TimeSync specification

• Changed Document Status from Final to

• Functional description detached from

• Class design changed to ensure type

• API related sections moved from chapter

• Improved resource discovery

• Minor changes and bugfixes

• Minor changes and bugfixes

• Harmomized with CP and RS

4

updates

Documents

• Add Time Validation

published

actual API

• Editorial changes

7 to chapter 8

• Initial release

2 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

safety

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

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

[5 Dependencies to other Functional Clusters](#page-12-0) 13

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-19-0) 20

4 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[7.1 General Overview of TS](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.1 Base functionality of every Time Base](#page-20-0) . . . . . . . . . . . . . 21 [7.1.1.1 Time Base Status](#page-20-1) . . . . . . . . . . . . . . . . . . . . 21 [7.1.1.2 Rate Deviation](#page-20-2) . . . . . . . . . . . . . . . . . . . . . 21 [7.1.1.3 Clock Time Value](#page-20-3) . . . . . . . . . . . . . . . . . . . . 21 [7.1.2 Status Flags of TBRs](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.3 Time Synchronization and Protocols](#page-21-1) . . . . . . . . . . . . . . 22 [7.2 Normal Operation](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.1 Introduction](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.1.1 Time Base Manifestations](#page-22-0) . . . . . . . . . . . . . . . 23 [7.2.2 Roles of the Time Base Resources](#page-22-1) . . . . . . . . . . . . . . 23 [7.2.2.1 Global Time Master](#page-22-2) . . . . . . . . . . . . . . . . . . 23 [7.2.2.2 Time Slave](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.3 Time Base Resources](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.3.1 Slave Time Bases](#page-23-1) . . . . . . . . . . . . . . . . . . . 24 [7.2.4 Immediate Time Synchronization](#page-25-0) . . . . . . . . . . . . . . . . 26

[5.1 Provided Interfaces](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 Required Interfaces](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Further applicable specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Known limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.1.1 Configuration](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.1.2 Time Gateway](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.1.3 Out of Scope](#page-11-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-5) . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Recommendation](#page-11-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[2.1 Acronyms and Abbreviations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2 Definitions](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.1 ara::core::SteadyClock](#page-9-1) . . . . . . . . . . . . . . . . . . . . . 10 [2.2.2 Time Base Application](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.3 Rate Correction](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.4 Rate Deviation](#page-9-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[7.2.5 User Data](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.6 Time Correction](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.6.1 Rate Correction for Time Slaves](#page-26-1) . . . . . . . . . . . 27 [7.2.6.2 Offset Correction for Time Consumer](#page-28-0) . . . . . . . . . 29 [7.2.6.3 Rate Correction for Global Time Masters](#page-30-0) . . . . . . . 31 [7.2.7 Notifications of Time Base Consumer](#page-31-0) . . . . . . . . . . . . . 32 [7.2.7.1 Status flags notification](#page-32-0) . . . . . . . . . . . . . . . . 33 [7.2.7.2 Synchronization status notification](#page-32-1) . . . . . . . . . . 33 [7.2.7.3 LeapJump notification](#page-32-2) . . . . . . . . . . . . . . . . . 33 [7.2.8 Global Time Precision Measurement Support](#page-33-0) . . . . . . . . . 34 [7.2.9 Global Time Validation Measurement Support](#page-34-0) . . . . . . . . 35 [7.2.10 Secure Time Synchronization](#page-35-0) . . . . . . . . . . . . . . . . . . 36 [7.2.10.1 Freshness value](#page-35-1) . . . . . . . . . . . . . . . . . . . . 36 [7.2.10.2 Configuration of Secure TimeSync](#page-36-0) . . . . . . . . . . 37 [7.2.10.3 Time Master](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . 38 [7.2.10.4 Time Slave](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . 38

[7.3 Functional cluster life cycle](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.3.1 Startup](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.3.1.1 Default values](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . 40 [7.3.2 Shutdown](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.3.3 Daemon crash](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.4 Reporting](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.4.1 Security Events](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.4.2 Log Messages](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 44

[8 API specification](#page-45-0) 46

[8.1 Header: ara/tsync/consumer\\_time\\_base\\_validation\\_notification.h](#page-46-0) . . . 47 [8.1.1 Class: ConsumerTimeBaseValidationNotification](#page-46-1) . . . . . . . 47 [8.1.1.1 Public Member Functions](#page-46-2) . . . . . . . . . . . . . . . 47

[8.2 Header: ara/tsync/provider\\_time\\_base\\_validation\\_notification.h](#page-48-0) . . . . 49 [8.2.1 Class: ProviderTimeBaseValidationNotification](#page-48-1) . . . . . . . . 49 [8.2.1.1 Public Member Functions](#page-48-2) . . . . . . . . . . . . . . . 49

[8.3 Header: ara/tsync/synchronized\\_time\\_base\\_consumer.h](#page-50-0) . . . . . . . . 51 [8.3.1 Class: SynchronizedTimeBaseConsumer](#page-50-1) . . . . . . . . . . . 51 [8.3.1.1 Public Member Functions](#page-50-2) . . . . . . . . . . . . . . . 51

[8.4 Header: ara/tsync/synchronized\\_time\\_base\\_provider.h](#page-59-0) . . . . . . . . . 60 [8.4.1 Class: SynchronizedTimeBaseProvider](#page-59-1) . . . . . . . . . . . . 60 [8.4.1.1 Public Member Functions](#page-60-0) . . . . . . . . . . . . . . . 61

[8.5 Header: ara/tsync/synchronized\\_time\\_base\\_status.h](#page-68-0) . . . . . . . . . . 69 [8.5.1 Non-Member Types](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . 69 [8.5.1.1 Enumeration: LeapJump](#page-68-2) . . . . . . . . . . . . . . . . 69 [8.5.1.2 Enumeration: SynchronizationStatus](#page-68-3) . . . . . . . . . 69 [8.5.2 Class: SynchronizedTimeBaseStatus](#page-69-0) . . . . . . . . . . . . . 70 [8.5.2.1 Public Member Functions](#page-69-1) . . . . . . . . . . . . . . . 70

[8.6 Header: ara/tsync/time\\_precision\\_measurement\\_type.h](#page-75-0) . . . . . . . . 76 [8.6.1 Struct: TimePrecisionMeasurement](#page-75-1) . . . . . . . . . . . . . . 76

5 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[8.6.1.1 Public Member Variables](#page-76-0) . . . . . . . . . . . . . . . . 77

[8.7 Header: ara/tsync/time\\_validation\\_measurement\\_types.h](#page-80-0) . . . . . . . 81 [8.7.1 Struct: PdelayInitiatorMeasurementType](#page-80-1) . . . . . . . . . . . 81 [8.7.1.1 Public Member Variables](#page-80-2) . . . . . . . . . . . . . . . . 81 [8.7.2 Struct: PdelayResponderMeasurementType](#page-84-0) . . . . . . . . . 85 [8.7.2.1 Public Member Variables](#page-85-0) . . . . . . . . . . . . . . . . 86 [8.7.3 Struct: TimeMasterMeasurementType](#page-87-0) . . . . . . . . . . . . . 88 [8.7.3.1 Public Member Variables](#page-88-0) . . . . . . . . . . . . . . . . 89 [8.7.4 Struct: TimeSlaveMeasurementType](#page-89-0) . . . . . . . . . . . . . . 90 [8.7.4.1 Public Member Variables](#page-90-0) . . . . . . . . . . . . . . . . 91

[8.8 Header: ara/tsync/timestamp.h](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . 94 [8.8.1 Non-Member Types](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . 94 [8.8.1.1 Type Alias: Timestamp](#page-93-2) . . . . . . . . . . . . . . . . . 94 [8.8.2 Struct: TimeBase](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . 95 [8.8.2.1 Public Member Types](#page-94-1) . . . . . . . . . . . . . . . . . 95 [8.8.2.2 Public Member Variables](#page-96-0) . . . . . . . . . . . . . . . . 97

[8.9 Header: ara/tsync/tsync\\_error\\_domain.h](#page-97-0) . . . . . . . . . . . . . . . . . 98 [8.9.1 Non-Member Types](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . 98 [8.9.1.1 Enumeration: TsyncErrc](#page-97-2) . . . . . . . . . . . . . . . . 98 [8.9.2 Non-Member Functions](#page-97-3) . . . . . . . . . . . . . . . . . . . . . 98 [8.9.2.1 Other](#page-97-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [8.9.3 Class: TsyncErrorDomain](#page-98-0) . . . . . . . . . . . . . . . . . . . . 99

[9 Service Interfaces](#page-103-0) 104

[10 Configuration](#page-104-0) 105

[A Mentioned Manifest Elements](#page-105-0) 106

[B Demands and constraints on Base Software \(normative\)](#page-111-0) 112

[C Interfaces to other Functional Clusters \(informative\)](#page-112-0) 113

[C.1 Header: apext/tsync/fvm.h](#page-112-1) . . . . . . . . . . . . . . . . . . . . . . . . . 113 [C.1.1 Struct: FVContainer](#page-112-2) . . . . . . . . . . . . . . . . . . . . . . . 113 [C.1.1.1 Public Member Variables](#page-112-3) . . . . . . . . . . . . . . . . 113 [C.1.2 Class: FVM](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [C.1.2.1 Public Member Functions](#page-114-0) . . . . . . . . . . . . . . . 115

[C.2 Header: apext/tsync/fvm\\_error\\_domain.h](#page-116-0) . . . . . . . . . . . . . . . . 117 [C.2.1 Non-Member Types](#page-116-1) . . . . . . . . . . . . . . . . . . . . . . . 117 [C.2.1.1 Enumeration: FvmErrc](#page-116-2) . . . . . . . . . . . . . . . . . 117 [C.2.2 Non-Member Functions](#page-116-3) . . . . . . . . . . . . . . . . . . . . . 117

6 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[10.1 Default Values](#page-104-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [10.2 Semantic Constraints](#page-104-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105

[8.9.3.1 Public Member Types](#page-99-0) . . . . . . . . . . . . . . . . . 100 [8.9.3.2 Public Member Functions](#page-100-0) . . . . . . . . . . . . . . . 101 [8.9.4 Class: TsyncException](#page-102-0) . . . . . . . . . . . . . . . . . . . . . 103 [8.9.4.1 Public Member Functions](#page-102-1) . . . . . . . . . . . . . . . 103

[C.2.2.1 Other](#page-116-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 117 [C.2.3 Class: FvmErrorDomain](#page-117-0) . . . . . . . . . . . . . . . . . . . . . 118 [C.2.3.1 Public Member Types](#page-118-0) . . . . . . . . . . . . . . . . . 119 [C.2.3.2 Public Member Functions](#page-119-0) . . . . . . . . . . . . . . . 120 [C.2.4 Class: FvmException](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . 122 [C.2.4.1 Public Member Functions](#page-122-0) . . . . . . . . . . . . . . . 123

[D Change History](#page-123-0) 124

[R23-11](#page-123-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [D.1.1 Added Specification Items in R23-11](#page-123-2) . . . . . . . . . . . . . . 124 [D.1.2 Changed Specification Items in R23-11](#page-124-0) . . . . . . . . . . . . 125 [D.1.3 Deleted Specification Items in R23-11](#page-125-0) . . . . . . . . . . . . . 126

[R24-11](#page-125-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 126 [D.2.1 Added Specification Items in R24-11](#page-125-2) . . . . . . . . . . . . . . 126 [D.2.2 Changed Specification Items in R24-11](#page-127-0) . . . . . . . . . . . . 128 [D.2.3 Deleted Specification Items in R24-11](#page-132-0) . . . . . . . . . . . . . 133 [D.2.4 Added Constraints in R24-11](#page-133-0) . . . . . . . . . . . . . . . . . . 134 [D.2.5 Changed Constraints in R24-11](#page-133-1) . . . . . . . . . . . . . . . . 134 [D.2.6 Deleted Constraints in R24-11](#page-133-2) . . . . . . . . . . . . . . . . . 134

[D.1 Change History of this document according to AUTOSAR Release](#page-123-1)

[D.2 Change History of this document according to AUTOSAR Release](#page-125-1)

7 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-7-0"></span>**1 Introduction and functional overview**

retrieve the time information synchronized with other entities / ECUs.

AUTOSAR Time synchronization Protocol (see [\[1\]](#page-10-3)).

Base Resources" (from now on referred to as TBR).

• Synchronized Master Time Base

• Synchronized Slave Time Base

time.

network.

Time Synchronization between different applications and/or ECUs is of paramount importance when correlation of different events across a distributed system is needed, either to be able to track such events in time or to trigger them at an accurate point in

For this reason, a Time Synchronization API is offered to the Application, so it can

For the format, message sequences and semantics of the time synchronization protocols to use, please refer to the Protocol Requirements Specicification (PRS) of the

The Time Synchronization functionality is then offered by means of different "Time

These TBRs are classified in different types. These types have an equivalent design to the types of the time bases offered in the Synchronized Time Base Manager speci-

As in StbM, the TBRs offered by the Time Synchronization module (TS from now on), are also synchronized with other Time Bases on other nodes of a distributed system.

The Application consumes the time information provided and managed by the TBRs. Therefore, the TBRs serve as Time Base brokers, offering access to Synchronized Time Bases. By doing so, the TS module abstracts from the "real" Time Base provider.

The TS module supports securing of the Time Synchronization messages sent via

8 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

fication [\[2\]](#page-10-4) (from now on referred to as StbM). The classification is the following:

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

<span id="page-8-1"></span>**2.1 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations that are only relevant within

<span id="page-8-8"></span>backupTimestamp Value of the Global Time which is stored into persistent memory

<span id="page-8-9"></span>Clock Update Counter Counter value belonging to the Time Base, that indicates a Time

DST Daylight Saving Time, also know as Day Light Saving (abbre-

Base.

FVM Freshness Value Manager

gPTP Generalized Precision Time Protocol

<span id="page-8-7"></span>FV Freshness Value

<span id="page-8-6"></span>ICV Integrity Check Value NTP Network Time Protocol OS Operating System

PTP Precision Time Protocol

TBR Time Base Resource

TS Time Synchronization

StbM Synchronized Time Base Manager Sync Time synchronization message (Sync)

<span id="page-8-4"></span>TCorrInt OffsetCorrectionAdaptionInterval TG Received value of the Global Time.

sages).

TLV Type, Length, Value field (acc. to IEEE 802.1AS)

<span id="page-8-5"></span>TSP A bus specific Time Synchronization Provider. TV Current value of the Virtual Local Time.

Base update.

Pdelay Propagation/path delay as given in IEEE 802.1AS

roc Rate for time offset elimination via Rate Adaption.

rrc Current rate for correcting the local instance of the Time Base.

<span id="page-8-3"></span><span id="page-8-2"></span>TGStart Global Time part of the Updated Rx Time Tuple taken at the start of a Rate Correction measurement. TGStop Global Time part of the Updated Rx Time Tuple taken at the end of a Rate Correction measurement. Timesync Time Synchronization (Refers to the action of Synchronizing

TLSync Value of the local instance of the Time Base before the new value of the Global Time is applied.

9 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

PdelayReq Propagation / path delay request message PdelayResp Propagation / path delay response message PdelayRespF ollowUp Propagation / path delay Follow-Up message

and used at startup for calculating the initial value of the Time

viated DLS), is the practice of advancing clocks during summer months so that evening daylight lasts longer, while sacrificing normal sunrise times. Typically, regions that use daylight saving time adjust clocks forward one hour close to the start of spring and ad-

the Time by means of a time synchronization protocol/bus/mes-

just them backward in the autumn to standard time.

this specification. A general list of acronyms and abbreviations is available in [\[3\]](#page-10-5).

**Abbreviation / Acronym: Description:**

<span id="page-9-0"></span>**2.2 Definitions**

<span id="page-9-1"></span>**2.2.1 ara::core::SteadyClock**

<span id="page-9-2"></span>**2.2.2 Time Base Application**

information.

2. **Notification Application**

<span id="page-9-3"></span>**2.2.3 Rate Correction**

typically close to 1.0.

<span id="page-9-4"></span>**2.2.4 Rate Deviation**

close to 0.0.

1. **Active Application**

TVSync Value of the Virtual Local Time UTC Coordinated Universal Time

<span id="page-9-5"></span>TVStart Virtual Local Time part of the Updated Rx Time Tuple taken at

<span id="page-9-6"></span>TVStop Virtual Local Time part of the Updated Rx Time Tuple taken at

**Table 2.1: Acronyms and Abbreviations**

**Definition:** TS is using ara::core::SteadyClock as the basis for its interfaces and for synchronization with the daemon process realizing the time-sync protocol.

• To update the Time Base maintained by a TBR, according to application

This kind of Application autonomously calls the TS either:

This feature will be provided at a later release/version of the TS.

**Definition:** A factor that is applied to the Local Time to correct the Rate Deviation between the Local Clock's frequency and the Master Clock frequency. The value is

**Definition:** Positive or negative rate offset to an rate ratio of 1.0 betweeen the Local Clock's frequency and the Master Clock's frequency, i.e., how much the frequency of the Local Clock deviates from that of the Master clock. The value should typically be

10 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

• To read time information from the TBRs

the start of a Rate Correction measurement.

the end of a Rate Correction measurement.

<span id="page-10-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_AP\_SWS\_Core

AUTOSAR\_AP\_RS\_General

<https://www.iso.org>

<span id="page-10-13"></span>[11] Specification of Manifest

cluster.

<span id="page-10-6"></span>[4] Specification of Adaptive Platform Core

AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-10-8"></span>[6] Requirements on Time Synchronization AUTOSAR\_FO\_RS\_TimeSync

(POSIX(R)) Base Specifications, Issue 7

<span id="page-10-5"></span>[3] Glossary

<span id="page-10-3"></span>[1] Time Synchronization Protocol Specification AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-10-4"></span>[2] Specification of Synchronized Time-Base Manager

AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-10-7"></span>[5] Explanation of Adaptive Platform Software Architecture

<span id="page-10-9"></span>[7] General Requirements specific to Adaptive Platform

<http://pubs.opengroup.org/onlinepubs/9699919799/>

<span id="page-10-12"></span>[10] Specification of Time Synchronization over Ethernet AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

AUTOSAR\_AP\_TPS\_ManifestSpecification

<span id="page-10-2"></span>**3.2 Further applicable specification**

<span id="page-10-10"></span>[8] ISO/IEC 14882:2011, Information technology – Programming languages – C++

<span id="page-10-11"></span>[9] Standard for Information Technology–Portable Operating System Interface

AUTOSAR provides a core specification [\[4\]](#page-10-6) which is also applicable for this functional cluster. The chapter "General requirements for all Functional Clusters" of [\[4\]](#page-10-6) shall be considered an additional and required specification for implementing this functional

11 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-0"></span>**4 Constraints and assumptions**

Please refer to the corresponding model elements.

modules) are out of the scope of this module.

<span id="page-11-5"></span>**4.2 Applicability to car domains**

The Time Synchronization module is bound to Adaptive Platform Systems.

Time Gateway functionality is currently not in scope of the Time Synchronization mod-

Errors, which occurred during Global Time establishment and which are not caused by the module itself (i.e. loss of PTP global time is not an issue of the TS but of the TSP

The concept is targeted at supporting time-critical automotive applications. This does not mean that the concept has all that is required by such systems though, but crucial timing-related features which cannot be deferred to implementation are considered.

In the case where the TSP is based on Ethernet, the protocol to be used is defined in

12 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-11-1"></span>**4.1 Known limitations**

<span id="page-11-2"></span>**4.1.1 Configuration**

<span id="page-11-3"></span>**4.1.2 Time Gateway**

<span id="page-11-4"></span>**4.1.3 Out of Scope**

ule for the Adaptive Platform.

<span id="page-11-6"></span>**4.3 Recommendation**

the PRS (see [\[1\]](#page-10-3)).

...

<span id="page-12-0"></span>**5 Dependencies to other Functional Clusters**

of the overall AUTOSAR Adaptive Platform is provided in [\[5\]](#page-10-7).

«aapFunctionalCluster» Intrusion Detection System Manager

> «use» «aapRequiredPort»

<span id="page-12-1"></span>**5.1 Provided Interfaces**

«aapFunctionalCluster» Log and Trace

<span id="page-12-2"></span>daemon-based

vides a rationale.

+ GetRateDeviation()

+ RegisterStatusChangeNotifier()

«use» «aapRequiredPort»

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

daemon-based

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

This chapter defines the dependencies of this functional cluster to other functional clusters. AUTOSAR decided not to standardize interfaces which are exclusively used between functional clusters to allow efficient implementations which might depend e.g., on the used operating system. The goal of this chapter is to provide an informative guideline for the interactions between functional clusters without specifying syntactical details. This ensures compatibility between documents specifying different functional clusters and supports parallel implementation of different functional clusters. Details of internal interfaces are up to the platform provider. Additional internal interfaces, parameters, and return values can be added. A detailed technical architecture documentation

This section provides an overview of the public interfaces provided by this functional cluster towards other functional clusters.

> «aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

daemon-based

«aapFunctionalCluster» Update and Configuration Management

> «use» «aapRequiredPort»

«aapFunctionalCluster» Vehicle Update and Configuration Management

> «use» «aapRequiredPort»

daemon-based

«aapFunctionalCluster» Persistency

«aapFunctionalCluster» Time Synchronization

**Figure 5.1: Interfaces provided by TimeSynchronization to other Functional Clusters**

[Figure](#page-12-2) [5.1](#page-12-2) shows the interfaces provided by Time Synchronization to other functional clusters within the AUTOSAR Adaptive Platform. [Table](#page-0-0) [5.1](#page-0-0) lists the interfaces provided to other functional clusters within the AUTOSAR Adaptive Platform and pro-

13 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

Adaptive Intrusion Detection System Manager shall use this interface to determine timestamps of security

timestamps that are associated with log messages.

Update and Configuration Management shall use

Vehicle Update and Configuration Management

«aapAPI,aapNativeInterf... CryptoStack

«aapFunctionalClust... Cryptography daemon-based

generate / verify checksums (MAC).

report the state of its daemon process.

ExecutionClient Time Synchronization shall use this interface to

synchronized global time for IEEE1722-based

shall use this interface to get latest timestamp.

this interface to get latest timestamp.

events.

Raw Data Stream This interface is used to determine the current

**Table 5.1: Interfaces provided to other Functional Clusters**

This section provides an overview of the public interfaces required by this functional cluster from other functional clusters.

«aapFunctionalCluster»

«aapRequiredPort» «use» «use»

«aapAPI,aapPortInterface» KeyValueStorage + DiscardPendingChanges() + GetAllKeys() + GetCurrentValueSize() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«use»

«aapFunctionalClust... Persistency

**Figure 5.2: Interfaces required by Time Synchronization from other Functional Clusters**

[Figure](#page-13-1) [5.2](#page-13-1) shows the interfaces required by Time Synchronization from other functional clusters within the AUTOSAR Adaptive Platform. [Table](#page-0-0) [5.2](#page-0-0) lists the interfaces required from other functional clusters within the AUTOSAR Adaptive Platform

Cryptography CryptoStack Time Synchronization shall use this interface to

5

14 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

Log and Trace Log and Trace shall use this interface to determine the

communication.

*Interface Functional Cluster Purpose* Intrusion Detection System

Update and Configuration

Vehicle Update and Configuration

Time Synchronization daemon-based

«aapAPI,aapNativeInterf... Logger + IsEnabled(): bool + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«use»

«aapFunctionalClust... Log and Trace

*Functional Cluster Interface Purpose*

Management

Management

<span id="page-13-0"></span>**5.2 Required Interfaces**

<span id="page-13-1"></span>Operating System

and provides a rationale.

Execution Management

«aapInternal» Raw Socket API

Manager

[SynchronizedTime](#page-50-3) [BaseConsumer](#page-50-3)

enable supervision of its daemon process by Platform

4

Log and Trace Logger Time Synchronization shall use this interface to log

**Table 5.2: Interfaces required from other Functional Clusters**

15 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

Persistency KeyValueStorage Used to store the last received timestamp to enable a

standardized messages.

Health Management

faster startup.

SupervisedEntity Time Synchronization should use this interface to

*Functional Cluster Interface Purpose*

Platform Health Management

[\[SWS\\_TS\\_00906\]](#page-101-0) [\[SWS\\_TS\\_00907\]](#page-100-2) [\[SWS\\_TS\\_00908\]](#page-101-1) [\[SWS\\_TS\\_00909\]](#page-97-5) [\[SWS\\_TS\\_00910\]](#page-98-1) [\[SWS\\_TS\\_01266\]](#page-99-1)

[\[SWS\\_TS\\_00908\]](#page-101-1) [\[SWS\\_TS\\_00910\]](#page-98-1)

[\[SWS\\_TS\\_00901\]](#page-97-6) [\[SWS\\_TS\\_00902\]](#page-102-3) [\[SWS\\_TS\\_00903\]](#page-102-2) [\[SWS\\_TS\\_00904\]](#page-98-2) [\[SWS\\_TS\\_00905\]](#page-100-1) [\[SWS\\_TS\\_00906\]](#page-101-0) [\[SWS\\_TS\\_00907\]](#page-100-2) [\[SWS\\_TS\\_00908\]](#page-101-1) [\[SWS\\_TS\\_00909\]](#page-97-5) [\[SWS\\_TS\\_00910\]](#page-98-1) [\[SWS\\_TS\\_01251\]](#page-93-3) [\[SWS\\_TS\\_01260\]](#page-94-2) [\[SWS\\_TS\\_01261\]](#page-95-0) [\[SWS\\_TS\\_01262\]](#page-95-1) [\[SWS\\_TS\\_01263\]](#page-94-3) [\[SWS\\_TS\\_01264\]](#page-96-1) [\[SWS\\_TS\\_01265\]](#page-96-2) [\[SWS\\_TS\\_01266\]](#page-99-1)

[\[SWS\\_TS\\_00902\]](#page-102-3) [\[SWS\\_TS\\_00904\]](#page-98-2)

[\[SWS\\_TS\\_00904\]](#page-98-2) [\[SWS\\_TS\\_00909\]](#page-97-5)

[\[SWS\\_TS\\_14216\]](#page-42-1) [\[SWS\\_TS\\_14217\]](#page-43-1)

[\[SWS\\_TS\\_00041\]](#page-26-2) [\[SWS\\_TS\\_00042\]](#page-26-3)

[\[SWS\\_TS\\_01001\]](#page-53-0) [\[SWS\\_TS\\_01002\]](#page-52-0) [\[SWS\\_TS\\_01003\]](#page-51-0) [\[SWS\\_TS\\_01004\]](#page-52-1) [\[SWS\\_TS\\_01005\]](#page-50-4) [\[SWS\\_TS\\_01006\]](#page-51-1) [\[SWS\\_TS\\_01101\]](#page-62-0) [\[SWS\\_TS\\_01102\]](#page-60-1) [\[SWS\\_TS\\_01103\]](#page-61-0) [\[SWS\\_TS\\_01104\]](#page-60-2) [\[SWS\\_TS\\_01105\]](#page-61-1) [\[SWS\\_TS\\_01106\]](#page-62-1) [\[SWS\\_TS\\_01109\]](#page-63-0) [\[SWS\\_TS\\_01251\]](#page-93-3) [\[SWS\\_TS\\_01260\]](#page-94-2) [\[SWS\\_TS\\_01261\]](#page-95-0) [\[SWS\\_TS\\_01262\]](#page-95-1) [\[SWS\\_TS\\_01263\]](#page-94-3) [\[SWS\\_TS\\_01264\]](#page-96-1) [\[SWS\\_TS\\_01265\]](#page-96-2)

[\[SWS\\_TS\\_01267\]](#page-99-2)

[\[SWS\\_TS\\_00904\]](#page-98-2)

[\[SWS\\_TS\\_00904\]](#page-98-2)

[\[SWS\\_TS\\_01267\]](#page-99-2)

[\[SWS\\_TS\\_00910\]](#page-98-1)

[\[SWS\\_TS\\_14220\]](#page-41-3)

[\[SWS\\_TS\\_00213\]](#page-39-1)

<span id="page-15-0"></span>**6 Requirements Tracing**

requirement is not fulfilled by this document.

<span id="page-15-5"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform shall

<span id="page-15-11"></span>**[RS\_AP\_00150]** Provide only interfaces that are

<span id="page-15-1"></span>**[RS\_TS\_00002]** The Implementation of Time

<span id="page-15-2"></span>**[RS\_TS\_00004]** The Implementation of Time

<span id="page-15-4"></span>**[RS\_TS\_00005]** The Implementation of Time

acting role.

startup value.

**Requirement Description Satisfied by**

represent a rich and modern programming environment

intended to be used by AUTOSAR Applications and Functional Clusters

Synchronization shall maintain its own Time Base independently of the

Synchronization shall initialize the Global Time Base with a configurable

Synchronization shall allow customers to have access to the Synchronized Time Base

<span id="page-15-9"></span>**[RS\_AP\_00120]** Method and Function names [\[SWS\\_TS\\_00903\]](#page-102-2) [\[SWS\\_TS\\_00905\]](#page-100-1)

<span id="page-15-10"></span>**[RS\_AP\_00121]** Parameter names [\[SWS\\_TS\\_00903\]](#page-102-2) [\[SWS\\_TS\\_00907\]](#page-100-2)

<span id="page-15-6"></span>**[RS\_AP\_00122]** Type names [\[SWS\\_TS\\_00901\]](#page-97-6) [\[SWS\\_TS\\_00902\]](#page-102-3)

<span id="page-15-7"></span>**[RS\_AP\_00127]** Usage of ara::core types [\[SWS\\_TS\\_00901\]](#page-97-6) [\[SWS\\_TS\\_00902\]](#page-102-3)

<span id="page-15-8"></span>**[RS\_AP\_00154]** Internal namespaces [\[SWS\\_TS\\_00901\]](#page-97-6) [\[SWS\\_TS\\_00902\]](#page-102-3)

<span id="page-15-3"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_TS\\_14214\]](#page-41-2) [\[SWS\\_TS\\_14215\]](#page-42-0)

5

16 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

The following tables reference the requirements specified in Time Synchronization [\[6\]](#page-10-8) and the AUTOSAR RS General [\[7\]](#page-10-9), and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this

[\[SWS\\_TS\\_00042\]](#page-26-3) [\[SWS\\_TS\\_00055\]](#page-29-0)

[\[SWS\\_TS\\_00007\]](#page-40-2) [\[SWS\\_TS\\_00011\]](#page-24-0) [\[SWS\\_TS\\_00027\]](#page-23-2) [\[SWS\\_TS\\_00028\]](#page-23-3) [\[SWS\\_TS\\_00030\]](#page-24-1) [\[SWS\\_TS\\_00032\]](#page-24-2) [\[SWS\\_TS\\_00033\]](#page-24-3) [\[SWS\\_TS\\_00055\]](#page-29-0) [\[SWS\\_TS\\_00064\]](#page-23-4) [\[SWS\\_TS\\_00139\]](#page-23-5) [\[SWS\\_TS\\_00140\]](#page-23-6) [\[SWS\\_TS\\_00141\]](#page-23-7) [\[SWS\\_TS\\_00702\]](#page-32-3) [\[SWS\\_TS\\_01050\]](#page-68-4) [\[SWS\\_TS\\_01051\]](#page-68-5) [\[SWS\\_TS\\_01108\]](#page-67-0)

[\[SWS\\_TS\\_01107\]](#page-65-0) [\[SWS\\_TS\\_01108\]](#page-67-0)

[\[SWS\\_TS\\_00120\]](#page-25-2) [\[SWS\\_TS\\_01056\]](#page-75-2) [\[SWS\\_TS\\_01113\]](#page-64-0) [\[SWS\\_TS\\_14219\]](#page-26-4)

[\[SWS\\_TS\\_00041\]](#page-26-2) [\[SWS\\_TS\\_00042\]](#page-26-3) [\[SWS\\_TS\\_00043\]](#page-27-0) [\[SWS\\_TS\\_00044\]](#page-27-1) [\[SWS\\_TS\\_00045\]](#page-27-2) [\[SWS\\_TS\\_00046\]](#page-27-3) [\[SWS\\_TS\\_00048\]](#page-27-4) [\[SWS\\_TS\\_00050\]](#page-28-1) [\[SWS\\_TS\\_00051\]](#page-28-2) [\[SWS\\_TS\\_00053\]](#page-28-3) [\[SWS\\_TS\\_00054\]](#page-28-4) [\[SWS\\_TS\\_00061\]](#page-30-2) [\[SWS\\_TS\\_00062\]](#page-31-1) [\[SWS\\_TS\\_00063\]](#page-31-2) [\[SWS\\_TS\\_00070\]](#page-28-5) [\[SWS\\_TS\\_00202\]](#page-20-4) [\[SWS\\_TS\\_01008\]](#page-53-1) [\[SWS\\_TS\\_01110\]](#page-65-1)

[\[SWS\\_TS\\_00042\]](#page-26-3) [\[SWS\\_TS\\_00045\]](#page-27-2) [\[SWS\\_TS\\_00050\]](#page-28-1) [\[SWS\\_TS\\_00051\]](#page-28-2) [\[SWS\\_TS\\_00054\]](#page-28-4) [\[SWS\\_TS\\_00055\]](#page-29-0) [\[SWS\\_TS\\_00056\]](#page-29-1) [\[SWS\\_TS\\_00057\]](#page-29-2) [\[SWS\\_TS\\_00058\]](#page-29-3) [\[SWS\\_TS\\_00059\]](#page-30-3)

[\[SWS\\_TS\\_00120\]](#page-25-2) [\[SWS\\_TS\\_00127\]](#page-25-3) [\[SWS\\_TS\\_00701\]](#page-32-4) [\[SWS\\_TS\\_01009\]](#page-54-0) [\[SWS\\_TS\\_01052\]](#page-69-2) [\[SWS\\_TS\\_01053\]](#page-74-0) [\[SWS\\_TS\\_01054\]](#page-74-1) [\[SWS\\_TS\\_01055\]](#page-73-0) [\[SWS\\_TS\\_01056\]](#page-75-2) [\[SWS\\_TS\\_01057\]](#page-69-3) [\[SWS\\_TS\\_01058\]](#page-70-0) [\[SWS\\_TS\\_01059\]](#page-71-0) [\[SWS\\_TS\\_01060\]](#page-71-1) [\[SWS\\_TS\\_01061\]](#page-70-1) [\[SWS\\_TS\\_01062\]](#page-72-0) [\[SWS\\_TS\\_01113\]](#page-64-0) [\[SWS\\_TS\\_01403\]](#page-79-0) [\[SWS\\_TS\\_14176\]](#page-73-1)

[\[SWS\\_TS\\_00212\]](#page-40-3) [\[SWS\\_TS\\_00213\]](#page-39-1) [\[SWS\\_TS\\_00214\]](#page-39-2) [\[SWS\\_TS\\_00215\]](#page-39-3)

[\[SWS\\_TS\\_00060\]](#page-30-1)

[\[SWS\\_TS\\_14218\]](#page-24-4)

[\[SWS\\_TS\\_01108\]](#page-67-0)

[\[SWS\\_TS\\_01112\]](#page-66-0)

[\[SWS\\_TS\\_01111\]](#page-63-1)

[\[SWS\\_TS\\_14219\]](#page-26-4)

4

**Requirement Description Satisfied by**

Synchronization shall synchronize the Time Base of a Time Slave, on reception of a Time Master value

Synchronization shall maintain the synchronization status of a Time

Synchronization shall allow customer on master side to set the Global Time

Synchronization shall allow customers on master side to trigger time transmission by the TSP module

Synchronization shall allow customers to read User Data propagated via the TSP modules.

Synchronization shall allow customers to set User Data propagated via the TSP modules.

Synchronization shall support rate

Synchronization shall support damping offset correction

Synchronization shall provide interfaces to query the synchronization status

Synchronization shall support storage of the Time Base value at shutdown if

5

17 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

configured as Time Master

<span id="page-16-4"></span>**[RS\_TS\_00007]** The Implementation of Time

<span id="page-16-1"></span>**[RS\_TS\_00009]** The Implementation of Time

<span id="page-16-7"></span>**[RS\_TS\_00010]** The Implementation of Time

<span id="page-16-9"></span>**[RS\_TS\_00011]** The Implementation of Time

<span id="page-16-3"></span>**[RS\_TS\_00014]** The Implementation of Time

<span id="page-16-8"></span>**[RS\_TS\_00015]** The Implementation of Time

<span id="page-16-0"></span>**[RS\_TS\_00018]** The Implementation of Time

<span id="page-16-5"></span>**[RS\_TS\_00019]** The Implementation of Time

<span id="page-16-2"></span>**[RS\_TS\_00021]** The Implementation of Time

<span id="page-16-6"></span>**[RS\_TS\_00024]** The Implementation of Time

correction

Base

[\[SWS\\_TS\\_01107\]](#page-65-0) [\[SWS\\_TS\\_01108\]](#page-67-0) [\[SWS\\_TS\\_01109\]](#page-63-0) [\[SWS\\_TS\\_01110\]](#page-65-1)

[\[SWS\\_TS\\_00419\]](#page-48-3) [\[SWS\\_TS\\_00421\]](#page-49-0) [\[SWS\\_TS\\_00423\]](#page-49-1) [\[SWS\\_TS\\_01108\]](#page-67-0) [\[SWS\\_TS\\_01110\]](#page-65-1) [\[SWS\\_TS\\_01112\]](#page-66-0)

[\[SWS\\_TS\\_00420\]](#page-47-0) [\[SWS\\_TS\\_00422\]](#page-47-1) [\[SWS\\_TS\\_00428\]](#page-46-3) [\[SWS\\_TS\\_01000\]](#page-50-5) [\[SWS\\_TS\\_01016\]](#page-56-0) [\[SWS\\_TS\\_01017\]](#page-59-2) [\[SWS\\_TS\\_01100\]](#page-59-3) [\[SWS\\_TS\\_01114\]](#page-64-1) [\[SWS\\_TS\\_01115\]](#page-66-1) [\[SWS\\_TS\\_01300\]](#page-46-4)

[\[SWS\\_TS\\_00414\]](#page-87-1) [\[SWS\\_TS\\_00415\]](#page-89-1) [\[SWS\\_TS\\_00416\]](#page-80-3) [\[SWS\\_TS\\_00417\]](#page-84-1) [\[SWS\\_TS\\_00419\]](#page-48-3) [\[SWS\\_TS\\_00420\]](#page-47-0) [\[SWS\\_TS\\_00421\]](#page-49-0) [\[SWS\\_TS\\_00422\]](#page-47-1) [\[SWS\\_TS\\_00423\]](#page-49-1) [\[SWS\\_TS\\_00424\]](#page-35-2) [\[SWS\\_TS\\_00425\]](#page-35-3) [\[SWS\\_TS\\_00426\]](#page-35-4) [\[SWS\\_TS\\_00427\]](#page-35-5) [\[SWS\\_TS\\_00428\]](#page-46-3) [\[SWS\\_TS\\_00703\]](#page-32-5) [\[SWS\\_TS\\_00800\]](#page-33-1) [\[SWS\\_TS\\_00803\]](#page-33-2) [\[SWS\\_TS\\_01010\]](#page-54-1) [\[SWS\\_TS\\_01011\]](#page-57-0) [\[SWS\\_TS\\_01012\]](#page-55-0) [\[SWS\\_TS\\_01013\]](#page-57-1) [\[SWS\\_TS\\_01014\]](#page-55-1) [\[SWS\\_TS\\_01015\]](#page-58-0) [\[SWS\\_TS\\_01016\]](#page-56-0) [\[SWS\\_TS\\_01017\]](#page-59-2) [\[SWS\\_TS\\_01018\]](#page-56-1) [\[SWS\\_TS\\_01019\]](#page-58-1) [\[SWS\\_TS\\_01114\]](#page-64-1) [\[SWS\\_TS\\_01115\]](#page-66-1) [\[SWS\\_TS\\_01300\]](#page-46-4) [\[SWS\\_TS\\_01301\]](#page-48-4) [\[SWS\\_TS\\_01400\]](#page-75-3) [\[SWS\\_TS\\_01401\]](#page-76-1) [\[SWS\\_TS\\_01402\]](#page-76-2) [\[SWS\\_TS\\_01403\]](#page-79-0) [\[SWS\\_TS\\_01404\]](#page-79-1) [\[SWS\\_TS\\_01405\]](#page-78-0) [\[SWS\\_TS\\_01406\]](#page-77-0) [\[SWS\\_TS\\_01407\]](#page-77-1) [\[SWS\\_TS\\_01408\]](#page-78-1) [\[SWS\\_TS\\_14140\]](#page-88-1) [\[SWS\\_TS\\_14141\]](#page-89-2) [\[SWS\\_TS\\_14142\]](#page-88-2) [\[SWS\\_TS\\_14150\]](#page-91-0) [\[SWS\\_TS\\_14151\]](#page-91-1) [\[SWS\\_TS\\_14152\]](#page-93-4) [\[SWS\\_TS\\_14153\]](#page-90-1) [\[SWS\\_TS\\_14154\]](#page-92-0) [\[SWS\\_TS\\_14155\]](#page-90-2) [\[SWS\\_TS\\_14156\]](#page-92-1) [\[SWS\\_TS\\_14160\]](#page-82-0) [\[SWS\\_TS\\_14161\]](#page-83-0) [\[SWS\\_TS\\_14162\]](#page-82-1) [\[SWS\\_TS\\_14163\]](#page-83-1) [\[SWS\\_TS\\_14164\]](#page-81-0) [\[SWS\\_TS\\_14165\]](#page-81-1) [\[SWS\\_TS\\_14166\]](#page-80-4) [\[SWS\\_TS\\_14167\]](#page-84-2) [\[SWS\\_TS\\_14170\]](#page-86-0) [\[SWS\\_TS\\_14171\]](#page-86-1) [\[SWS\\_TS\\_14172\]](#page-85-1) [\[SWS\\_TS\\_14173\]](#page-85-2)

[\[SWS\\_TS\\_01112\]](#page-66-0)

[\[SWS\\_TS\\_01301\]](#page-48-4)

[\[SWS\\_TS\\_14174\]](#page-87-2)

[\[SWS\\_TS\\_14175\]](#page-39-4)

[\[SWS\\_TS\\_14175\]](#page-39-4)

5

18 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

4

**Requirement Description Satisfied by**

Time Base Resource

as a Time Slave

Synchronization shall provide to the customers a specific API per type of

Synchronization implementation shall allow the implementation to behave as a (vehicle wide) Time Master

Synchronization implementation shall allow the implementation to behave

Synchronization shall provide measurement data to the application

<span id="page-17-5"></span>**[RS\_TS\_00026]** The Implementation of Time

<span id="page-17-4"></span>**[RS\_TS\_00029]** The configuration of the Time

<span id="page-17-3"></span>**[RS\_TS\_00030]** The configuration of the Time

<span id="page-17-0"></span>**[RS\_TS\_00034]** The Implementation of Time

<span id="page-17-1"></span>**[RS\_TS\_20047]** The Timesync over Ethernet module

<span id="page-17-2"></span>**[RS\_TS\_20058]** The Timesync over Ethernet module

shall trigger Time Base Synchronization transmission

shall provide the precision of Synchronized Time Bases

[\[SWS\\_TS\\_14178\]](#page-36-1) [\[SWS\\_TS\\_14179\]](#page-36-2) [\[SWS\\_TS\\_14180\]](#page-36-3) [\[SWS\\_TS\\_14181\]](#page-36-4) [\[SWS\\_TS\\_14182\]](#page-36-5) [\[SWS\\_TS\\_14183\]](#page-37-2) [\[SWS\\_TS\\_14184\]](#page-37-3) [\[SWS\\_TS\\_14185\]](#page-37-4) [\[SWS\\_TS\\_14186\]](#page-38-2) [\[SWS\\_TS\\_14187\]](#page-41-4) [\[SWS\\_TS\\_14188\]](#page-42-2) [\[SWS\\_TS\\_14189\]](#page-42-3) [\[SWS\\_TS\\_14190\]](#page-43-2) [\[SWS\\_TS\\_14191\]](#page-43-3) [\[SWS\\_TS\\_14192\]](#page-44-0) [\[SWS\\_TS\\_14193\]](#page-44-1) [\[SWS\\_TS\\_14194\]](#page-112-4) [\[SWS\\_TS\\_14195\]](#page-112-5) [\[SWS\\_TS\\_14196\]](#page-113-1) [\[SWS\\_TS\\_14197\]](#page-113-2) [\[SWS\\_TS\\_14198\]](#page-114-1) [\[SWS\\_TS\\_14199\]](#page-114-2) [\[SWS\\_TS\\_14200\]](#page-115-0) [\[SWS\\_TS\\_14201\]](#page-119-1) [\[SWS\\_TS\\_14202\]](#page-116-5) [\[SWS\\_TS\\_14203\]](#page-121-1) [\[SWS\\_TS\\_14204\]](#page-122-1) [\[SWS\\_TS\\_14205\]](#page-117-1) [\[SWS\\_TS\\_14206\]](#page-118-1) [\[SWS\\_TS\\_14207\]](#page-118-2) [\[SWS\\_TS\\_14208\]](#page-119-2) [\[SWS\\_TS\\_14209\]](#page-120-0) [\[SWS\\_TS\\_14210\]](#page-120-1) [\[SWS\\_TS\\_14211\]](#page-121-2) [\[SWS\\_TS\\_14212\]](#page-116-6) [\[SWS\\_TS\\_14213\]](#page-117-2)

4

**Table 6.1: Requirements Tracing**

19 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**Requirement Description Satisfied by**

shall support means to secure the Time Synchronization protocol

<span id="page-18-0"></span>**[RS\_TS\_20072]** The Timesync over Ethernet module

<span id="page-19-0"></span>**7 Functional specification**

• Construction Behavior (Initialization)

• Startup Behavior

• Shutdown Behavior

• Normal Operation

• Error Classification

<span id="page-19-1"></span>**7.1 General Overview of TS**

• StbM of the Classic Platform

• The Time posix interface [\[9\]](#page-10-11)

API and their equivalent interface in StbM.

timeLeap (attribute of the TimeBase Status

updateCounter (attribute of the TimeBase

This information is accessible via the Status

class)

flags

Status class)

*Time Synchronization API - AP StbM - CP*

[GetTimeWithStatus](#page-54-2) StbM\_GetCurrentTime [SetTime](#page-65-2) StbM\_SetGlobalTime updateTime StbM\_UpdateGlobalTime

setUserData StbM\_SetUserData getRateDeviation StbM\_GetRateDeviation setRateCorrection StbM\_SetRateCorrection

n/a StbM\_StartTimer

getTimeBaseStatus StbM\_GetTimeBaseStatus

• Error Handling

• Version Check

The functional behavior is described under the following specific contexts:

For the Adaptive Platform, three different technologies were considered to fulfill such

The following table shows the interfaces provided to the Application by means of this

**Table 7.1: Interface comparison between TS and STBM**

20 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

StbM\_GetTimeLeap

StbM\_GetMasterConfig

StbM\_GetTimeBaseUpdateCounter

Time Synchronization requirements. These technologies were:

• Library chrono - either std::chrono (C++11) or boost::chrono [\[8\]](#page-10-10)

<span id="page-20-0"></span>**7.1.1 Base functionality of every Time Base**

• creating a snapshot of its parameters

<span id="page-20-1"></span>**7.1.1.1 Time Base Status**

<span id="page-20-2"></span>**7.1.1.2 Rate Deviation**

*Upstream requirements:* [RS\\_TS\\_00018](#page-16-0)

<span id="page-20-4"></span>**[SWS\_TS\_00202]**

shall be returned.c

<span id="page-20-3"></span>**7.1.1.3 Clock Time Value**

by the applications interacting with TS.

tion.

structure.

and in chapter [8.](#page-45-0)

Resource), etc.

• offer possibility to obtain the current timestamp

behavior of these core methods are given in chapter [8.](#page-45-0)

Every Time Base has to provide a minimum set of functionality, as listed below:

This chapter briefly describes these functionalities. Details on how to use and the exact

This TimeBaseStatus is a snapshot of all the information of a Time Base Resource it is related to, like status flags, amount of times the TBR has been updated, time leap information (possibly generated during the last synchronization of the Time Base

Applications will have different thresholds for acceptable time drift values. Hence there

d[ara::tsync::SynchronizedTimeBaseConsumer::GetRateDeviation](#page-53-2) shall return the calculated rate deviation of its TBR against the time source it is synchronized to. In case there is no rate deviation calculated yet, the initial rate deviation of 0.0

**Note:** For more information of how rate deviation is calculated see: [7.2.6](#page-26-0) Time Correc-

Reading the clock's time value is very likely the most commonly performed operation

To ensure type safe handling of time values, the timepoint is provided as std::chrono

More detailed information on how this is implemented is given in the further chapters

21 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

needs to be a way, how applications can access this information.

Time Synchronization defines a set of status flags that are used to express specific status conditions of a TBR. Status flags can be queried by an application through a [ara::tsync::SynchronizedTimeBaseConsumer::GetTimeWithStatus](#page-54-2).

• [kNotSynchronizedUntilStartup](#page-68-6): Indicates whether a synchronization of a

• [kTimeOut](#page-68-7): Indicates whether a synchronization of a time base to its correspond-

• [kSynchronized](#page-69-4): Indicates if the time base of the corresponding TBR has been

• [kSynchToGateway](#page-69-5): Indicates if the corresponding TBR updates are based on

The status if a leap jump happend since the last status request through a [GetTime-](#page-54-2)

• [kTimeLeapFuture](#page-68-9): Indicates if there has been a jump in time to the future.

Time Synchronization mechanisms and protocols (i.e. [\[10\]](#page-10-12) are out of the Scope of this

A Global Time network consists of a Time Master and at least one Time Slave. For each Time Domain, the Time Master is distributing the Global Time Base to the connected Time Slaves via Time Synchronization messages. The Time Slave corrects the received Global Time Base taking into account the Time Stamp at the transmitter side

The local time of a Slave Time Base will be maintained autonomously and updated

22 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

whenever a new time value is received from its associated Master Time Base.

• [kTimeLeapPast](#page-68-10): Indicates if there has been a jump in time to the past.

time base to its corresponding TBR happend until start-up (initial state)

successfully synchronized at least once against its time source.

Synchronization status [GetSynchronizationStatus](#page-74-2) includes:

a Time Gateway below the Global Time Master.

• [kTimeLeapNone](#page-68-8): Indicates that no leap jump happend

document, for protocol specification please refer to the PRS (see [\[1\]](#page-10-3)).

[WithStatus](#page-54-2) could be retrieved via [GetLeapJump](#page-74-3):

<span id="page-21-1"></span>**7.1.3 Time Synchronization and Protocols**

and the own generated receiver Time Stamp.

<span id="page-21-2"></span>**7.2 Normal Operation**

<span id="page-21-3"></span>**7.2.1 Introduction**

<span id="page-21-0"></span>**7.1.2 Status Flags of TBRs**

ing TBR is lost or delayed.

**Figure 7.1: Global Time Base Distribution.**

The number of Synchronized Time Bases is not limited by the TS functionality, but by the functional needs of the system to be fulfilled (i.e. the TS does not define a limit of

A TBR can act as a Global Time Master, in which case it is the system wide origin for

In the role of a Time Slave, the TBR updates its internally-maintained local time to a value of a Global Time Base, which is provided by the corresponding TSP module.

23 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

a given time value that is then distributed via the network to the Time Slaves.

<span id="page-22-0"></span>**7.2.1.1 Time Base Manifestations**

Synchronized Time Bases identifiers in the system).

<span id="page-22-1"></span>**7.2.2 Roles of the Time Base Resources**

<span id="page-22-2"></span>**7.2.2.1 Global Time Master**

<span id="page-22-3"></span>**7.2.2.2 Time Slave**

<span id="page-23-0"></span>**7.2.3 Time Base Resources**

*Upstream requirements:* [RS\\_TS\\_00009](#page-16-1)

*Upstream requirements:* [RS\\_TS\\_00009](#page-16-1)

*Upstream requirements:* [RS\\_TS\\_00009](#page-16-1)

*Upstream requirements:* [RS\\_TS\\_00009](#page-16-1)

*Upstream requirements:* [RS\\_TS\\_00009](#page-16-1)

*Upstream requirements:* [RS\\_TS\\_00009](#page-16-1)

low the Time Leap Future and Past Thresholds.c

unequal to [kNotSynchronizedUntilStartup](#page-68-6).c

equal to [kNotSynchronizedUntilStartup](#page-68-6).c

dMonitoring of time leaps to the future shall only be enabled, if a [timeLeapFu](#page-107-0)[tureThreshold](#page-107-0) is other than zero and [ara::tsync::SynchronizationStatus](#page-68-11)

dMonitoring of time leaps to the past shall only be enabled, if a [timeLeapPast-](#page-107-1)[Threshold](#page-107-1) is other than zero and [ara::tsync::SynchronizationStatus](#page-68-11) un-

dA check for time leaps shall be performed on every successful synchronization with the master clock, but only after the clock has been synchronized once ([ara::tsync::](#page-68-11) [SynchronizationStatus](#page-68-11) unequal to [kNotSynchronizedUntilStartup](#page-68-6)).c

dIf the adjustment made by the resynchronization exceeded the specified threshold values, the corresponding [ara::tsync::LeapJump](#page-68-12) status shall be set to [kTime-](#page-68-8)[LeapNone](#page-68-8) if no leap jump occurred. [kTimeLeapFuture](#page-68-9): if jump occured in time to the future greater than [timeLeapFutureThreshold](#page-107-0). [kTimeLeapPast](#page-68-10): if jump

dActive Time Leap Status [ara::tsync::LeapJump](#page-68-12) shall be set to [kTimeLeapNone](#page-68-8), if a consecutive number [timeLeapHealingCounter](#page-107-2) of synchronizations were all be-

24 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

occured in time to the past greater than [timeLeapPastThreshold](#page-107-1).c

dThe initial value of [ara::tsync::LeapJump](#page-68-12) shall be [kTimeLeapNone](#page-68-8).c

<span id="page-23-1"></span>**7.2.3.1 Slave Time Bases**

<span id="page-23-5"></span>**[SWS\_TS\_00139]**

<span id="page-23-6"></span>**[SWS\_TS\_00140]**

<span id="page-23-7"></span>**[SWS\_TS\_00141]**

<span id="page-23-2"></span>**[SWS\_TS\_00027]**

<span id="page-23-4"></span>**[SWS\_TS\_00064]**

<span id="page-23-3"></span>**[SWS\_TS\_00028]**

<span id="page-24-1"></span>**[SWS\_TS\_00030]**

<span id="page-24-2"></span>**[SWS\_TS\_00032]**

<span id="page-24-0"></span>**[SWS\_TS\_00011]**

<span id="page-24-3"></span>**[SWS\_TS\_00033]**

[nized](#page-69-4).c

i.e.,

*Upstream requirements:* [RS\\_TS\\_00009](#page-16-1)

*Upstream requirements:* [RS\\_TS\\_00009](#page-16-1)

*Upstream requirements:* [RS\\_TS\\_00009](#page-16-1)

*Upstream requirements:* [RS\\_TS\\_00009](#page-16-1)

<span id="page-24-4"></span>**[SWS\_TS\_14218] Get Time With Status**

• the current synchronization status

• the current time leap status

• the current user data

• the current Global Time (synchronized time)

• the current Local Time (ara::core::SteadyClock)

and return this information as a GetSynchronizationStatus object.c

*Upstream requirements:* [RS\\_TS\\_00009](#page-16-1)

[chronizationStatus](#page-68-11) shall be set to [kTimeOut](#page-68-7).c

dEach instance of [ara::tsync::SynchronizedTimeBaseConsumer](#page-50-3) shall independently monitor for a synchronization timeout by measuring the time since that last

dIn case of a monitored timeout (refer [\[SWS\\_TS\\_00030\]](#page-24-1)) the [ara::tsync::Syn-](#page-68-11)

dIf the update of the Time Base is successful and SYNC\_TO\_GATEWAY bit is set, the [ara::tsync::SynchronizationStatus](#page-68-11) shall be set to [kSynchToGateway](#page-69-5).c

dIf the update of the Time Base is successful and the SYNC\_TO\_GATEWAY bit is NOT set, the [ara::tsync::SynchronizationStatus](#page-68-11) shall be set to [kSynchro-](#page-69-4)

dWhen [ara::tsync::SynchronizedTimeBaseConsumer::GetTimeWithSta](#page-54-2)[tus](#page-54-2) is called for a Time Base, then [ara::tsync::SynchronizedTimeBaseCon](#page-54-2)[sumer::GetTimeWithStatus](#page-54-2) shall sample the current Time Base time and status,

25 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

update and a specified timeout duration in [syncLossTimeout](#page-106-0).c

<span id="page-25-3"></span>**[SWS\_TS\_00127]**

messages on the bus).

<span id="page-25-1"></span>**7.2.5 User Data**

<span id="page-25-2"></span>**[SWS\_TS\_00120]**

*Upstream requirements:* [RS\\_TS\\_00021](#page-16-2)

[TimeBaseStatus](#page-69-6) object this method belongs to.c

<span id="page-25-0"></span>**7.2.4 Immediate Time Synchronization**

tion(for protocol specification please refer to [\[1\]](#page-10-3)).

User Data are used for application specific purposes e.g. :

from non-volatile memory after reset).

• for debugging purposes during integration

• and/or to characterize the Time Base, e.g.,

*Upstream requirements:* [RS\\_TS\\_00014,](#page-16-3) [RS\\_TS\\_00021](#page-16-2)

[tatus::GetUserData](#page-75-4) shall return an empty vector.c

dFor [ara::tsync::SynchronizedTimeBaseStatus](#page-69-6) objects that correspond to a Synchronized TBR, [ara::tsync::SynchronizedTimeBaseConsumer::Get-](#page-54-2)[TimeWithStatus](#page-54-2) shall return a copy of the same [ara::tsync::Synchronized-](#page-69-6)

All TSP Modules are working independently of the TS regarding the handling of the bus-specific Time Synchronization protocol (i.e. autonomous transmission of Timesync

Time information is passed from a TSP to the TBR. Implementation details as well as the interaction of such a TSP with the TBR are outside of the scope of this specifica-

User Data is part of each Time Base. User Data are set by the system-wide Time

**–** or regarding the progress of time (e.g., if Global Time has been restored

Note, that the status information, if contained in the user data, is from the Time Master's point of view, whereas the StatusFlag ([ara::tsync::SynchronizedTimeBaseS-](#page-69-6)

dIn case there are no User Data stored, [ara::tsync::SynchronizedTimeBaseS-](#page-75-4)

26 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[tatus](#page-69-6)) refers to the status of the Time Base from a Time Slave's point of view.

Master of each Time Base and distributed as part of the Timesync messages.

**–** regarding the quality of the underlying clock source

<span id="page-26-4"></span>**[SWS\_TS\_14219] No user data available**

<span id="page-26-0"></span>**7.2.6 Time Correction**

Synchronized TBR.

<span id="page-26-2"></span>**[SWS\_TS\_00041]**

<span id="page-26-3"></span>**[SWS\_TS\_00042]**

Time Base(s).

*Upstream requirements:* [RS\\_TS\\_00014,](#page-16-3) [RS\\_TS\\_00021](#page-16-2)

[BaseProvider](#page-59-4) shall return an empty Vector.c

<span id="page-26-1"></span>**7.2.6.1 Rate Correction for Time Slaves**

[TimeBaseConsumer::GetTimeWithStatus](#page-54-2)).

*Upstream requirements:* [RS\\_TS\\_00002,](#page-15-1) [RS\\_TS\\_00018](#page-16-0)

measurement marks the start of the next measurement.

tion of time values for Synchronized.c

dIn case there are no User Data available, [ara::tsync::SynchronizedTime-](#page-59-4)

TS provides the ability for Time Slaves to perform Rate and Offset Correction of the

For Global Time Masters, the TS provides the ability to perform Rate Correction of their

Rate Correction detects and eliminates rate deviations of local instances of Time Bases. Rate Correction determines the rate deviation in the scope of a measurement. This rate deviation is used as correction factor which the TBR uses to correct the Time Base's time whenever it is read (e.g. in the scope of [ara::tsync::Synchronized-](#page-54-2)

dThe TBR shall perform Rate Correction measurements to determine its rate deviation

dThe TBR shall perform Rate Correction measurements continuously. The end of a

The start and end of measurements is always triggered by (and aligned to) the recep-

27 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

if [ara::tsync::SynchronizationStatus](#page-68-11) is set to [kSynchronized](#page-69-4).c

*Upstream requirements:* [RS\\_TS\\_00002,](#page-15-1) [RS\\_TS\\_00007,](#page-16-4) [RS\\_TS\\_00018,](#page-16-0) [RS\\_TS\\_00019](#page-16-5)

Time correction can be configured individually for each Time Base.

**Figure 7.2: Visualization of two parallel measurements.**

dDuring runtime, the Synchronized TBR shall determine the timespan of a Rate Cor-

dThe TBR shall perform as many simultaneous Rate Correction measurements as configured by the parameter '[TimeSyncCorrection](#page-110-0).[rateCorrectionsPerMeasure-](#page-110-1)

dSimultaneous Rate Correction measurements shall be started with a defined offset (ton) to yield Rate Corrections evenly distributed over the measurement duration. The

to<sup>n</sup> = n \* (rateDeviationMeasurementDuration / rateCorrection-PerMeasurementDuration) (where 'n' is the zero-based index of the current

dAt the start of a Rate Correction measurement, the Synchronized TBR shall take the

dAt the end of the Rate Correction measurement, the Synchronized TBR shall take the

28 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

rection measurement on the basis of clock ara::core::SteadyClock.c

<span id="page-27-0"></span>**[SWS\_TS\_00043]**

<span id="page-27-1"></span>**[SWS\_TS\_00044]**

[mentDuration](#page-110-1)'.c

<span id="page-27-2"></span>**[SWS\_TS\_00045]**

measurement)c

<span id="page-27-3"></span>**[SWS\_TS\_00046]**

<span id="page-27-4"></span>**[SWS\_TS\_00048]**

*Upstream requirements:* [RS\\_TS\\_00018](#page-16-0)

*Upstream requirements:* [RS\\_TS\\_00018](#page-16-0)

*Upstream requirements:* [RS\\_TS\\_00018](#page-16-0)

*Upstream requirements:* [RS\\_TS\\_00018](#page-16-0)

*Upstream requirements:* [RS\\_TS\\_00018,](#page-16-0) [RS\\_TS\\_00019](#page-16-5)

value will be calculated according to the following formula:

time-snapshots [TGStart](#page-8-2) and [TVStart](#page-9-5) in the scope of TSP.c

time-snapshots [TGStop](#page-8-3) and [TVStop](#page-9-6) in the scope TSP.c

<span id="page-28-1"></span>**[SWS\_TS\_00050]**

<span id="page-28-2"></span>**[SWS\_TS\_00051]**

<span id="page-28-3"></span>**[SWS\_TS\_00053]**

<span id="page-28-5"></span>**[SWS\_TS\_00070]**

<span id="page-28-4"></span>**[SWS\_TS\_00054]**

a Rate Correction.c

nized in the scope of TSP.

rrc.

*Upstream requirements:* [RS\\_TS\\_00018,](#page-16-0) [RS\\_TS\\_00019](#page-16-5)

rrc = (TGStop - TGStart) / (TVStop- TVStart)c

*Upstream requirements:* [RS\\_TS\\_00018,](#page-16-0) [RS\\_TS\\_00019](#page-16-5)

*Upstream requirements:* [RS\\_TS\\_00018](#page-16-0)

*Upstream requirements:* [RS\\_TS\\_00018](#page-16-0)

the resulting correction rate (rrc) according to the following formula:

dThe last rrc value has to be used until a new value is calculated.c

[TimeBaseConsumer::GetRateDeviation](#page-53-2) shall return 0.0.c

*Upstream requirements:* [RS\\_TS\\_00018,](#page-16-0) [RS\\_TS\\_00019](#page-16-5)

<span id="page-28-0"></span>**7.2.6.2 Offset Correction for Time Consumer**

dAt the end of a Rate Correction measurement, the Synchronized TBR shall calculate

**Note:** To determine the resulting rate deviation the value 1 has to be subtracted from

dOn invocation of [ara::tsync::SynchronizedTimeBaseConsumer::GetRat-](#page-53-2)

dIf no rate correction rrc has yet been calculated, [ara::tsync::Synchronized-](#page-53-2)

dIf a valid correction rate (rrc) has been calculated, the Synchronized TBR shall apply

Offset Correction eliminates time offsets of local instances of Synchronized Time Bases. This correction takes place whenever the current time is read (e.g. in the scope of [ara::tsync::SynchronizedTimeBaseConsumer::GetTimeWith-](#page-54-2)[Status](#page-54-2)). The offset is measured when the local instance of the Time Base is synchro-

29 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[eDeviation](#page-53-2) the TBR shall return the calculated rate deviation (i.e. rrc-1).c

<span id="page-29-0"></span>**[SWS\_TS\_00055]**

<span id="page-29-1"></span>**[SWS\_TS\_00056]**

**Note:**

**Note:**

c

*Upstream requirements:* [RS\\_TS\\_00019](#page-16-5)

TL = [TG](#page-8-4) + [\(TV](#page-8-5) - TVSync) \* rrcc

*Upstream requirements:* [RS\\_TS\\_00019](#page-16-5)

roc = (TG - TLSync) / (TCorrInt) + 1

*Upstream requirements:* [RS\\_TS\\_00019](#page-16-5)

instance of the Time Base.

<span id="page-29-2"></span>**[SWS\_TS\_00057]**

<span id="page-29-3"></span>**[SWS\_TS\_00058]**

*Upstream requirements:* [RS\\_TS\\_00007,](#page-16-4) [RS\\_TS\\_00009,](#page-16-1) [RS\\_TS\\_00019](#page-16-5)

dFor Synchronized TBRs, it shall be measured the offset between its local instance of the Time Base and the Global Time Base whenever the Time Base is synchronized in

dIf the absolute value of the time offset between Global Time Base and local instance of the Time Base (abs(TG - TLSync)) is equal or greater than '[TimeSyncCorrec](#page-110-0)[tion](#page-110-0).[offsetCorrectionJumpThreshold](#page-110-2)', the TBR shall calculate the corrected time (TL) of its local instance of the Time Base according to the following formula:

This correction will be done whenever the time is read in the scope of e.g. the function [ara::tsync::SynchronizedTimeBaseConsumer::GetTimeWithStatus](#page-54-2).

This correction will be done when the TBR needs to determine the time of the local

dThe TBR shall correct absolute time offsets between the Global Time Base and the local instance of the Time Base (abs(TG - TLSync)), which are smaller than the value given by '[TimeSyncCorrection](#page-110-0).[offsetCorrectionJumpThreshold](#page-110-2)' by temporarily applying an additional rate (roc) to rrc. This rate shall be used for the duration defined by parameter '[TimeSyncCorrection](#page-110-0).[offsetCorrectionAdap-](#page-110-3)

dIf the absolute time offset between Global Time Base and local instance of the Time Base (abs([TG](#page-8-4) - TLSync)) is smaller than '[TimeSyncCorrection](#page-110-0).[offset-](#page-110-2)[CorrectionJumpThreshold](#page-110-2)', the TBR shall calculate the corrected time (TL) of its local instance of the Time Base **within** the period of '[TimeSyncCorrection](#page-110-0)[.](#page-110-3)

30 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[offsetCorrectionAdaptionInterval](#page-110-3)' according to the following formula:

[tionInterval](#page-110-3)'. roc is calculated according to the following formula:

the scope of the function TSP by taking a snapshot of the TLSync and TVSync.c

TL = TLSync + (rrc \* [\(TV](#page-8-5) - TVSync) \* roc )

This correction will be done whenever the time is read in the scope of e.g. the function [ara::tsync::SynchronizedTimeBaseConsumer::GetTimeWithStatus](#page-54-2).

This correction will be done when the TBR needs to determine the time of the local

dIf the absolute time offset between the Global Time Base and the local instance of the Time Base (abs(TG - TL)) is smaller than [TimeSyncCorrection](#page-110-0).[offsetCor](#page-110-2)[rectionJumpThreshold](#page-110-2), the TBR shall calculate the corrected time (TL) of its local instance of the Time Base **after** the period of [TimeSyncCorrection](#page-110-0).[offsetCor-](#page-110-3)

dIf [TimeSyncCorrection](#page-110-0).[offsetCorrectionJumpThreshold](#page-110-2) is set to 0, Offset

Rate correction is applied by setting a correction factor which the TBR uses to correct the Time Base's time whenever it is transmitted over the network. This happens

If [TimeSyncCorrection](#page-110-0).[allowProviderRateCorrection](#page-110-4) equals *true*, and the rate deviation (= rateCorrection - 1.0) is within the valid range [-[TimeSyncCorrection](#page-110-0).MasterRateDeviationMax .. [TimeSyncCorrec](#page-110-0)[tion](#page-110-0).MasterRateDeviationMax] , when [ara::tsync::SynchronizedTime-](#page-65-3)[BaseProvider::SetRateCorrection](#page-65-3) is called, TS shall set the rate correction

31 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[rectionAdaptionInterval](#page-110-3) as specified in [\[SWS\\_TS\\_00056\]](#page-29-1)c

Correction shall be performed by Jump Correction only.c

<span id="page-30-0"></span>**7.2.6.3 Rate Correction for Global Time Masters**

independent of the rate correction done by the slave.

value to the value of parameter rateCorrection.

c

**Note:**

**Note:**

instance of the Time Base.

*Upstream requirements:* [RS\\_TS\\_00019](#page-16-5)

*Upstream requirements:* [RS\\_TS\\_00007](#page-16-4)

*Upstream requirements:* [RS\\_TS\\_00018](#page-16-0)

<span id="page-30-3"></span>**[SWS\_TS\_00059]**

<span id="page-30-1"></span>**[SWS\_TS\_00060]**

<span id="page-30-2"></span>**[SWS\_TS\_00061]**

d

If [TimeSyncCorrection](#page-110-0).[allowProviderRateCorrection](#page-110-4) equals false, [ara::](#page-65-3) [tsync::SynchronizedTimeBaseProvider::SetRateCorrection](#page-65-3) TS shall not set a new rate correction value and shall return error code kFunctionNotSup-

**Note:** Refer [\[SWS\\_TS\\_00063\]](#page-31-2) for handling of out of range rateCorrection values.

dThe TBR shall apply rate correction, if [allowProviderRateCorrection](#page-110-4) equals TRUE and a valid rate correction value has been set by [ara::tsync::Synchro-](#page-65-3)

dIf [allowProviderRateCorrection](#page-110-4) equals TRUE, and the rate correction greater than 1.0 + [TimeSyncCorrection](#page-110-0).providerRateDeviationMax, when [ara::tsync::SynchronizedTimeBaseProvider::SetRateCorrection](#page-65-3)

is called, TS shall set the rate correction value to 1.0 + [TimeSyncCorrec](#page-110-0)[tion](#page-110-0).providerRateDeviationMax and [ara::tsync::SynchronizedTime-](#page-65-3)

If [allowProviderRateCorrection](#page-110-4) equals TRUE, and the rateCorrection is less than 1.0 -[TimeSyncCorrection](#page-110-0).providerRateDeviationMax, when [ara::tsync::SynchronizedTimeBaseProvider::SetRateCorrection](#page-65-3)

is called, TS shall set the rate correction value to 1.0 - [TimeSyncCorrec](#page-110-0)[tion](#page-110-0).providerRateDeviationMax and SetRateCorrection shall return

**Note:** When aligning the rate of one Time Base to the rate of another one, first read the rate deviation of the source Time Base via [ara::tsync::SynchronizedTime-](#page-63-2)[BaseProvider::GetRateDeviation](#page-63-2) and then pass the value (rate deviation + 1.0) as rateCorrection argument to [ara::tsync::SynchronizedTimeBase-](#page-65-3)

The Application might request to be notified of dedicated events for a specific TBR.

32 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[BaseProvider::SetRateCorrection](#page-65-3) shall return kLimitsExceeded.

[Provider::SetRateCorrection](#page-65-3) of the destination Time Base.

<span id="page-31-0"></span>**7.2.7 Notifications of Time Base Consumer**

ported.c

<span id="page-31-1"></span>**[SWS\_TS\_00062]**

<span id="page-31-2"></span>**[SWS\_TS\_00063]**

kLimitsExceeded.c

*Upstream requirements:* [RS\\_TS\\_00018](#page-16-0)

*Upstream requirements:* [RS\\_TS\\_00018](#page-16-0)

[nizedTimeBaseProvider::SetRateCorrection](#page-65-3).c

<span id="page-32-0"></span>**7.2.7.1 Status flags notification**

*Upstream requirements:* [RS\\_TS\\_00021](#page-16-2)

<span id="page-32-1"></span>**7.2.7.2 Synchronization status notification**

if the timebase is in Timeout) can be notified.

[tsync::SynchronizationStatus](#page-68-11) is changed.c

*Upstream requirements:* [RS\\_TS\\_00009](#page-16-1)

<span id="page-32-2"></span>**7.2.7.3 LeapJump notification**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

A leap jump can be notified.

<span id="page-32-5"></span>**[SWS\_TS\_00703]**

changed.c

can be notified.

<span id="page-32-4"></span>**[SWS\_TS\_00701]**

or the user data.c

<span id="page-32-3"></span>**[SWS\_TS\_00702]**

A change in the StatusFlags of the [ara::tsync::SynchronizedTimeBaseStatus](#page-69-6)

dA registered notifier via [ara::tsync::SynchronizedTimeBaseConsumer::](#page-54-3) [RegisterStatusChangeNotifier](#page-54-3) shall be invoked, if one of the following content is changed: [ara::tsync::SynchronizationStatus](#page-68-11), [ara::tsync::LeapJump](#page-68-12)

A change in the StatusFlags of the [ara::tsync::SynchronizationStatus](#page-68-11) (e.g.

dA registered notifier via [ara::tsync::SynchronizedTimeBaseConsumer::](#page-55-2) [RegisterSynchronizationStateChangeNotifier](#page-55-2) shall be invoked, if [ara::](#page-68-11)

dA registered notifier via [ara::tsync::SynchronizedTimeBaseConsumer::](#page-55-3) [RegisterTimeLeapNotifier](#page-55-3) shall be invoked, if [ara::tsync::LeapJump](#page-68-12) is

33 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-33-0"></span>**7.2.8 Global Time Precision Measurement Support**

<span id="page-33-2"></span>**[SWS\_TS\_00803]**

<span id="page-33-1"></span>**[SWS\_TS\_00800]**

• [glbSeconds](#page-76-3)

• [glbNanoSeconds](#page-76-4)

• [timeBaseStatus](#page-79-2)

• [rateDeviation](#page-78-2)

• [locNanoSeconds](#page-77-3)

• [locSeconds](#page-77-2)

• [pathDelay](#page-78-3)

• [virtualLocalTimeLow](#page-79-3)

Time part of the Received Time Tuple (i.e., TVRx).c

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

To verify the precision of each Local Time Base compared to the Global Time Base a recording mechanism shall be optionally supported for Time Slaves and Time Gateways. In principle, a snapshot is taken of all required data at the point in time, where a synchronization event takes place. Access is provided to those values by an actively pushed API function on each successful assembled data block. An Off-Board Tester collects each block and calculates the precision afterwards and maintains a history of recorded blocks and their elements accordingly. How and by which protocol the data

dA registration via [ara::tsync::SynchronizedTimeBaseConsumer::Regis](#page-56-2)[terTimePrecisionMeasurementNotifier](#page-56-2) shall only be possible for Synchronized Time Bases, for which [isSystemWideGlobalTimeMaster](#page-107-3) is set to FALSE.c

dFor Synchronized Time Bases, a registered TimePrecisionMeasurement notifier (via [ara::tsync::SynchronizedTimeBaseConsumer::RegisterTimePreci-](#page-56-2)

to the related measurement recording table after updating the Main Time Tuple (i.e., after updating the Local Time Base by the Global Time Base). GlbSeconds, Glb-NanoSeconds are the elements of the Global Time part of the Received Time Tuple (i.e., TGRx); VirtualLocalTimeLow is the nanosecondsLo element of the Virtual Local

34 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[sionMeasurementNotifier](#page-56-2)) shall write the block elements

will be transferred to the Off-Board Tester will be specified by the Application.

Responder/Master Initiator/Slave Slave Application

SetSlaveTimingData

Follow\_Up message

Pdelay\_Resp\_Follow\_Up SetPdelayInitiatorData SetPdelayResponderData

pDelayRequest pDelayResponse User defined Feedback Message

Sync message

<span id="page-34-0"></span>**7.2.9 Global Time Validation Measurement Support**

Master Application

/ Valdiator

e.g. on the owner of Global Time.

established among all peers.

level.

Figure [7.3](#page-34-1) outlines the basic concept of the Time Validation feature.

A Time Slave collects information on the time synchronization process, to predict e.g. the Sync Ingress based on its local instance of Global Time and check whether Master and Slave agree upon the current time. The prediction itself will be locally analyzed by a separate Adaptive Application to detect any existing impairments. Furthermore, information on the time synchronization process from Time Masters and Slaves is also shared with a Validator Adaptive Application which may run anywhere in the network,

The Validator uses the information on the time synchronization process received from the Time Master and Time Slave Entities via a user defined feedback channel to reconstruct the whole synchronization process and check that a coherent time base is

The Time Validation feature only provides API to the Adaptive Application. The feedback channel and the actual validation performed by the respective Adaptive Application is not standardized in AUTOSAR. It is done in a user defined way on application

SetMasterTimingData

<span id="page-34-1"></span>**Figure 7.3: Time Validation mechanism**

For an optional validation of the Timesync and Pdelay mechanisms, the Time Synchro-

35 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

nization functional cluster provides the following functionality.

<span id="page-35-2"></span>**[SWS\_TS\_00424]**

[Data](#page-47-2) shall be invoked.c

<span id="page-35-3"></span>**[SWS\_TS\_00425]**

be invoked.c

<span id="page-35-4"></span>**[SWS\_TS\_00426]**

<span id="page-35-5"></span>**[SWS\_TS\_00427]**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

[layInitiatorData](#page-47-3) shall be invoked.c

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

[layResponderData](#page-49-3) shall be invoked.c

<span id="page-35-0"></span>**7.2.10 Secure Time Synchronization**

<span id="page-35-1"></span>**7.2.10.1 Freshness value**

appendix C.

dEverytime a Follow\_Up message is received, all parameters defined by [ara::](#page-89-3) [tsync::TimeSlaveMeasurementType](#page-89-3) shall be updated and the function [ara::](#page-47-2) [tsync::ConsumerTimeBaseValidationNotification::SetSlaveTiming-](#page-47-2)

dEverytime a Sync message is transmitted, all parameters defined by [ara::tsync::](#page-87-3) [TimeMasterMeasurementType](#page-87-3) shall be updated and the function [ara::tsync::](#page-49-2) [ProviderTimeBaseValidationNotification::SetMasterTimingData](#page-49-2) shall

dAfter the current Pdelay measurement is finished, i.e., upon reception of the Pdelay\_Resp\_Follow\_Up message, all parameters defined by [ara::](#page-80-5) [tsync::PdelayInitiatorMeasurementType](#page-80-5) shall be updated and the function [ara::tsync::ConsumerTimeBaseValidationNotification::SetPde-](#page-47-3)

dAfter the current Pdelay measurement is finished, i.e., upon transmission of the Pdelay\_Resp\_Follow\_Up, all parameters defined by [ara::](#page-84-3) [tsync::PdelayResponderMeasurementType](#page-84-3) shall be updated and the function [ara::tsync::ProviderTimeBaseValidationNotification::SetPde-](#page-49-3)

**Note:** Please note that there is a decoupling between reception and transmission of

The Freshness Value (FV) refers to a monotonic counter that is used to ensure freshness of the authenticated time synchronization messages. Freshness Values are to be derived from a Freshness Value Manager (FVM). FVM interface is defined by the

36 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

the respective PTP event messages and the forwarding of measurement data.

<span id="page-36-1"></span>**[SWS\_TS\_14178] Initialization of the FVM**

<span id="page-36-0"></span>**7.2.10.2 Configuration of Secure TimeSync**

the description of GlobalTimeDomain in [\[11\]](#page-10-13)).c

<span id="page-36-3"></span>**[SWS\_TS\_14180] Usage of Freshness Value**

SEV\_TSYN\_ETH\_FRESHNESS\_NOT\_AVAILABLE.c

SEV\_TSYN\_ETH\_FRESHNESS\_NOT\_AVAILABLE.c

<span id="page-36-5"></span>**[SWS\_TS\_14182] Algorithm of ICV generation**

to the description of GlobalTimeDomain in [\[11\]](#page-10-13)).c

<span id="page-36-4"></span>**[SWS\_TS\_14181] Check the configuration of Freshness Value**

<span id="page-36-2"></span>**[SWS\_TS\_14179] Usage of Secure Time Synchronization**

dFreshness Value Manager shall be initialized prior to its usage by calling the [apext::](#page-115-1)

dSecure Time Synchronization shall be used if a SecOcSecureComProps instance is referenced in the role icvSecureComProps by a GlobalTimeDomain instance (refer to

dIf the attribute GlobalTimeDomain.icvFreshnessValueId is set, the Freshness Value shall be used for the [ICV](#page-8-6) calculation by Time Master. Time Slave shall check the attribute to verify if the received message is built properly, discard it in case its structure does not correspond to the configuration, and generate the security event

dTime Slave shall check the status of the '[ICV](#page-8-6) with [FV](#page-8-7)' bit of the AUTOSAR Sub-TLV:Time Authenticated of the TimeSync message (refer to PRS [\[1\]](#page-10-3)). In case the Freshness Value shall be used, but the '[ICV](#page-8-6) with [FV](#page-8-7)' bit is not set, Time Slave shall discard the message and generate the security event

dThe usage of the cryptographic algorithm for the [ICV](#page-8-6) generation is defined by the icvSecureComProps.authentication element of the GlobalTimeDomain element (refer

37 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

[tsync::FVM::Initialize](#page-115-1).c

<span id="page-37-0"></span>**7.2.10.3 Time Master**

[ICV](#page-8-6) (see [\[1\]](#page-10-3)).

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

Follow\_Up message.

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

following steps shall be performed:

c

c

maintained:

retried

<span id="page-37-1"></span>**7.2.10.4 Time Slave**

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

following additional steps shall be performed:

• calculate the [ICV](#page-8-6) using the obtained (optional) [FV](#page-8-7)

<span id="page-37-2"></span>**[SWS\_TS\_14183] Secure Time Synchronization message sending**

and only the least significant bits shall be used in the message.

<span id="page-37-3"></span>**[SWS\_TS\_14184] Secure Time Synchronization message build attempts**

dThe Secured Time Synchronization message shall be sent according to [\[1\]](#page-10-3). The

• if the attribute icvFreshnessValueId is defined, obtain the [FV](#page-8-7) by calling [apext::](#page-115-2) [tsync::FVM::GetTxFreshness](#page-115-2) and passing the configured freshnessValueId

• if the attribute icvFreshnessValueTxLength is defined, the [FV](#page-8-7) shall be truncated

• construct the AUTOSAR TLV Sub-TLV: Time Authenticated with (optional) [FV](#page-8-7) and

dFor every message to be sent and secured, an Authentication Build Counter shall be

• the Authentication Build Counter shall be set to 0 if the operation was successful

• if the query of the FV [apext::tsync::FVM::GetTxFreshness](#page-115-2) returns a recoverable error kFVNotAvailable, or an error occurs during calculation of the ICV, the Authentication Build Counter is incremented and the ICV generation will be

• if the Authentication Build Counter has reached the value of the parameter authenticationBuildAttempts, the Time Master shall stop the ICV generation and accordingly set the ICV\_flags in AUTOSAR TLV Sub-TLV: Time Authenticated of

<span id="page-37-4"></span>**[SWS\_TS\_14185] Secure Time Synchronization message receiving**

dThe Secured Time Synchronization message shall be verified according to [\[1\]](#page-10-3). The

38 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

• if the '[ICV](#page-8-6) with [FV](#page-8-7)' bit is set in ICV\_flags of the received Follow\_Up message, and the attribute freshnessValueTxLength is defined, the FV shall be calculated by calling [apext::tsync::FVM::GetRxFreshness](#page-114-3) with FreshnessValueId and the extracted truncated FV from the message, otherwise the FV shall be extracted

• verify the message by calculating the ICV using the extracted (optional) FV, and

dFor every message received and secured, an ICV verification attempt counter shall

• the ICV verification attempt counter shall be set to 0 if the operation was success-

• if the query of the FV by [apext::tsync::FVM::GetRxFreshness](#page-114-3) call returns a recoverable error kFVNotAvailable, or an error occurs during calculation of the ICV, the ICV verification attempt counter shall be incremented and the process of

• if the counter has reached the value of the parameter authenticationVerifyAttempts, the verification shall be stopped, the received message shall be discarded

• if the calculation of the ICV was successful but the verification failed, the message

This section defines behavior of this functional cluster during its life-cycle. Please note that there is a general behavior for ara::core::Initialize and ara::core::Deinitialize

This chapter describes the necessary initializations, which are performed by the entity that has control over the Time Base Resources, in order to prepare the TS module for

39 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

defined in [\[4\]](#page-10-6) by [SWS\_CORE\_90021] and [SWS\_CORE\_90022].

<span id="page-38-2"></span>**[SWS\_TS\_14186] Secure Time Synchronization verification attempts**

from the message itself.

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

message verification will be retried

<span id="page-38-0"></span>**7.3 Functional cluster life cycle**

shall be discarded

c

c

be maintained:

ful

<span id="page-38-1"></span>**7.3.1 Startup**

• the full ICV shall be extracted from the message

comparing the result with received ICV

normal operation. After its initialization, the module is expected to provide all synchro-

dA TBR configured as Time Master shall start the transmission of sync message only

dFor each TBR configured as Time Master for which storage to persistent memory is activated, i.e. a '[TimeBaseProviderToPersistencyMapping](#page-109-0).[timeBase-](#page-109-1)[Provider](#page-109-1)' is present, the value of Global Time shall be restored from persistent memory such that the value of [backupTimestamp](#page-8-8) is used to initialize the Time Base. Immediately after successfully loading the stored [backupTimestamp](#page-8-8), the Time Master shall store a new backupTimestamp (= loaded(old)backupT imestamp+

dIn case the restore from persistent memory is not successful, the Time Base shall

dFor each TBR configured as Time Slave, [Clock Update Counter](#page-8-9) shall be initial-

When the system starts up, the TBRs have to be set to known default values so that

40 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[TimeBaseProviderToPersistencyMapping](#page-109-0).[cyclicBackupInterval](#page-109-2))c

if the network is available (link is up) and in one of the following conditions:

• the backupTimeStamp is successfully restored from persistent memory

nized time services to the applications.

*Upstream requirements:* [RS\\_TS\\_20047,](#page-17-1) [RS\\_TS\\_20058](#page-17-2)

*Upstream requirements:* [RS\\_TS\\_00024,](#page-16-6) [RS\\_TS\\_00004](#page-15-2)

• a valid time is set or updated by the application or

<span id="page-39-4"></span>**[SWS\_TS\_14175]**

<span id="page-39-1"></span>**[SWS\_TS\_00213]**

<span id="page-39-2"></span>**[SWS\_TS\_00214]**

start with zero.c

<span id="page-39-3"></span>**[SWS\_TS\_00215]**

ized with zero.c

<span id="page-39-0"></span>**7.3.1.1 Default values**

their behavior is well defined.

*Upstream requirements:* [RS\\_TS\\_00024](#page-16-6)

*Upstream requirements:* [RS\\_TS\\_00024](#page-16-6)

c

<span id="page-40-2"></span>**[SWS\_TS\_00007]**

<span id="page-40-0"></span>**7.3.2 Shutdown**

<span id="page-40-3"></span>**[SWS\_TS\_00212]**

as back-off.c

<span id="page-40-1"></span>**7.3.3 Daemon crash**

c

*Upstream requirements:* [RS\\_TS\\_00009](#page-16-1)

• The User Data is to be deleted.

*Upstream requirements:* [RS\\_TS\\_00024](#page-16-6)

• Active Status Flags shall be invalidated.

• Time Leap information shall be reset.

dCharacteristics of Time Base Resources shall be initialized as follows:

dFor each TBR configured as Time Master for which storage to persistent memory is activated, i.e a '[TimeBaseProviderToPersistencyMapping](#page-109-0).[timeBase-](#page-109-1)[Provider](#page-109-1)' is present, first the current value of the Global Time shall be read every '[TimeBaseProviderToPersistencyMapping](#page-109-0).[cyclicBackupInterval](#page-109-2)'. Then the value of the '[TimeBaseProviderToPersistencyMapping](#page-109-0).[cyclicBackupIn](#page-109-2)[terval](#page-109-2)' itself shall be added and this check-pointed value of the Global Time shall then be stored into persistent memory '[TimeBaseProviderToPersistencyMap](#page-109-0)[ping](#page-109-0).[timeBaseProvider](#page-109-1)' (see [\[11\]](#page-10-13)) as [backupTimestamp](#page-8-8) if persistent storage is

Upon a graceful shutdown the Global Time shall be stored without applying another '[TimeBaseProviderToPersistencyMapping](#page-109-0).[cyclicBackupInterval](#page-109-2)'

**Note:** Regardless of the exact shutdown event, the last stored value of [backupTi-](#page-8-8)

A crash of the daemon will either be handled by the error code [ara::tsync::](#page-97-7) [TsyncErrc](#page-97-7).[kDaemonConnectionLost](#page-97-8) (mainly for Setter-APIs) or similar to mes-

41 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

sage loss (resulting in [ara::tsync::SynchronizationStatus](#page-68-11).[kTimeOut](#page-68-7)).

required. The initial value of [backupTimestamp](#page-8-8) shall be set to 0.

[mestamp](#page-8-8) will be restored during the next startup (see [7.3.1\)](#page-38-1).

Failed to get freshness value from FvM. 75

the TimeMaster within (EthTSynGlobalTimeFollowUp

<span id="page-41-0"></span>**7.4 Reporting**

d

c

d

c

AVAILABLE

<span id="page-41-1"></span>**7.4.1 Security Events**

*Status:* DRAFT

SEV\_TSYN\_ETH\_FRESHNESS\_NOT\_

*Upstream requirements:* [RS\\_Ids\\_00810](#page-15-3)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

**GENERATION\_FAILED**

*ID* 73

*Context Data Version* 1

GlobalTimeDomainId uint8

*Status:* DRAFT

*Upstream requirements:* [RS\\_Ids\\_00810](#page-15-3)

*SEV Name SEV\_TSYN\_ETH\_ICV\_GENERATION\_FAILED*

*Description* ICV generation for a Follow\_Up message failed.

*Context Data Data Type Allowed Values*

This chapter contains all standardized Security Events of this Functional Cluster.

*Name Description ID* SEV\_TSYN\_ETH\_ICV\_GENERATION\_FAILED ICV generation for a Follow\_Up message failed. 73 SEV\_TSYN\_ETH\_ICV\_VERIFICATION\_FAILED ICV verification of a received Follow\_Up message failed. 74

SEV\_TSYN\_ETH\_MSG\_SEQUENCE\_ERROR Failed to receive correct sequence of SYNC and FUP from

<span id="page-41-4"></span>**[SWS\_TS\_14187] Authentication Build Counter reached the threshold**

security event SEV\_TSYN\_ETH\_ICV\_GENERATION\_FAILED to IdsM.c

dIf the Time Master is unable to generate the ICV and the Authentication Build Counter has reached the implementation specific threshold, the Time Master shall report the

<span id="page-41-2"></span>**[SWS\_TS\_14214] Security event context data definition: SEV\_TSYN\_ETH\_ICV\_**

42 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

Timeout).

<span id="page-41-3"></span>**[SWS\_TS\_14220] Security events for Time Synchronization (TS)**

AUTOSAR AP R24-11

76

<span id="page-42-2"></span>**[SWS\_TS\_14188] Authentication Verify Counter reached the threshold**

dIf the Time Slave is unable to verify the ICV and the ICV verification attempt counter has reached the value of the parameter authenticationVerifyAttempts, the Time Slave shall report the security event SEV\_TSYN\_ETH\_ICV\_VERIFICATION\_FAILED

<span id="page-42-0"></span>**[SWS\_TS\_14215] Security event context data definition: SEV\_TSYN\_ETH\_ICV\_**

dIf the query of the FV [apext::tsync::FVM::GetTxFreshness](#page-115-2) returns a recoverable error kFVNotAvailable, the Time Master shall report the security event

<span id="page-42-1"></span>**[SWS\_TS\_14216] Security event context data definition: SEV\_TSYN\_ETH\_**

43 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

to IdsM.c

d

c

d

c

**VERIFICATION\_FAILED**

*ID* 74

*Context Data Version* 1

GlobalTimeDomainId uint8

*Status:* DRAFT

*Upstream requirements:* [RS\\_Ids\\_00810](#page-15-3)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

**FRESHNESS\_NOT\_AVAILABLE** *Status:* DRAFT

*ID* 75

*Context Data Version* 1

GlobalTimeDomainId uint8

*Upstream requirements:* [RS\\_Ids\\_00810](#page-15-3)

*SEV Name SEV\_TSYN\_ETH\_ICV\_VERIFICATION\_FAILED*

*Context Data Data Type Allowed Values*

*Description* ICV verification of a received Follow\_Up message failed.

<span id="page-42-3"></span>**[SWS\_TS\_14189] Freshness Value Manager is not available**

SEV\_TSYN\_ETH\_FRESHNESS\_NOT\_AVAILABLE to IdsM.c

*SEV Name SEV\_TSYN\_ETH\_FRESHNESS\_NOT\_AVAILABLE*

*Context Data Data Type Allowed Values*

*Description* Failed to get freshness value from FvM.

<span id="page-43-2"></span>**[SWS\_TS\_14190] RxDebounceCounter value is greater than 0**

SEV\_TSYN\_ETH\_MSG\_SEQUENCE\_ERROR to IdsM.c

*SEV Name SEV\_TSYN\_ETH\_MSG\_SEQUENCE\_ERROR*

*Context Data Data Type Allowed Values*

GlobalTimeFollowUpTimeout).

dIf RxDebounceCounter is greater than 0 upon receiving the next TimeSync message, the Time Slave shall report the security event

<span id="page-43-1"></span>**[SWS\_TS\_14217] Security event context data definition: SEV\_TSYN\_ETH\_MSG\_**

*Description* Failed to receive correct sequence of SYNC and FUP from the TimeMaster within (EthTSyn

This chapter contains all Log Messages (i.e. DLT messages) of this Functional Cluster.

<span id="page-43-3"></span>**[SWS\_TS\_14191] LogMessage Authentication Build Counter has reached the**

dWhenever the Authentication Build Counter has reached the value of the parameter authenticationBuildAttempts (see [\[SWS\\_TS\\_14184\]](#page-37-3)), Time Synchronization shall log a

• AuthenticationBuildCounter\_value\_reached: the value of the Authen-

44 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

DltMessage of type FailedSecureTSynBuildAttempt with arguments set to:

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

**SEQUENCE\_ERROR**

d

c

c

*Status:* DRAFT

*ID* 76

*Context Data Version* 1

<span id="page-43-0"></span>**7.4.2 Log Messages**

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

tication Build Counter.

**threshold value**

GlobalTimeDomainId uint8

*Upstream requirements:* [RS\\_Ids\\_00810](#page-15-3)

<span id="page-44-0"></span>**[SWS\_TS\_14192] LogMessage ICV verification attempt counter has reached the**

dWhenever the ICV verification attempt counter has reached the value of the parameter authenticationVerifyAttempts (see [\[SWS\\_TS\\_14186\]](#page-38-2)), Time Synchronization shall log

• AuthenticationVerifyCounter\_value\_reached: the value of the ICV

dWhenever the verification of ICV failed (see [\[SWS\\_TS\\_14186\]](#page-38-2)), Time Synchronization

45 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

a DltMessage of type FailedSecureTSynVerifyAttempt with arguments set to:

<span id="page-44-1"></span>**[SWS\_TS\_14193] LogMessage Verification of ICV failed**

shall log a DltMessage of type FailedSecureTSynVerification.c

**threshold value**

c

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

verification attempt counter.

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

This chapter provides a reference of the APIs defined by this functional cluster. The API is described in the following chapters in tables. Table [8.1](#page-0-0) explains the content that

*Kind:* Defines the kind of the declaration that this API table describes. The following values are

• function (Declaration of a member or non-member function)

*Scope:* Defines the scope that may be a namespace (in case of a class or non-member function) or a

*Exception Safety:* Defines whether a function is exception-safe, not exception safe or conditionally exception safe

*Errors:* Error type (0..\*) List of defined error codes that may be returned by the function with

**Table 8.1: Explanation of an API table**

46 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Thread Safety:* Defines whether a function is thread-safe, not thread-safe, or conditional according to [SWS\_CORE\_13200] and [SWS\_CORE\_13202]

Defines the forwarding header file to be included according to [SWS\_CORE\_90001]

Template parameter(s) used to parametrize the template

their recoverability class defined in [RS\_AP\_00160]. APIs can be extended with vendor-specific error codes. These are not part of

Parameter(s) that are passed to the function

Parameter(s) that are returned to the caller

the AUTOSAR SWS specifications

<span id="page-45-0"></span>**8 API specification**

is described in such an API table.

*Forwarding Header*

*Symbol:* Entity name

*Syntax:* Description of C++ syntax *Template Param:* Template parameter

*Parameters (in):* Parameter declaration

*Parameters (out):* Parameter declaration

(0..\*)

(0..\*)

(0..\*)

*Description:* Brief description of the function

*File:*

supported:

• class (Declaration of a class)

• struct (Declaration of a structure) • type alias (Declaration of a type alias) • enumeration (Declaration of an enumeration)

• variable (Declaration of a variable) *Header File:* Defines the header file to be included according to [SWS\_CORE\_90001]

class declaration (in case of a member)

*Return Value:* Return type Type of the value that the function returns

*Exceptions:* List of exceptions that may be thrown from the function

*Violations:* List of violations that may occur in the function

<span id="page-46-0"></span>**8.1 Header: ara/tsync/consumer\_time\_base\_validation\_notifica-**

<span id="page-46-3"></span>**[SWS\_TS\_00428] Definition of API class ara::tsync::ConsumerTimeBaseValida-**

<span id="page-46-1"></span>**8.1.1 Class: ConsumerTimeBaseValidationNotification**

*Header file:* #include "ara/tsync/consumer\_time\_base\_validation\_notification.h"

*Syntax:* class ConsumerTimeBaseValidationNotification {...};

**dationNotification::~ConsumerTimeBaseValidationNotification**

*Header file:* #include "ara/tsync/consumer\_time\_base\_validation\_notification.h"

*Scope:* [class ara::tsync::ConsumerTimeBaseValidationNotification](#page-46-5)

*Upstream requirements:* [RS\\_TS\\_00034,](#page-17-0) [RS\\_TS\\_00030](#page-17-3)

<span id="page-46-5"></span>recorded for the Time Base. .

*Description:* Callback interface to notify Consumer Application about the availability of a new data block

<span id="page-46-4"></span>**[SWS\_TS\_01300] Definition of API function ara::tsync::ConsumerTimeBaseVali-**

*Syntax:* virtual ~ConsumerTimeBaseValidationNotification () noexcept=default;

47 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Upstream requirements:* [RS\\_TS\\_00034,](#page-17-0) [RS\\_TS\\_00030](#page-17-3)

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h" *Scope:* namespace ara::tsync

<span id="page-46-2"></span>**8.1.1.1 Public Member Functions**

**8.1.1.1.1.1 Destructor**

*Kind:* function

*Exception Safety:* exception safe

*Description:* Destructor .

*Thread Safety:* implementation defined

**8.1.1.1.1 Special Member Functions**

*Symbol:* ConsumerTimeBaseValidationNotification

**tion.h**

**tionNotification**

*Kind:* class

d

c

d

c

**8.1.1.1.2 Member Functions**

*Kind:* function

*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

**8.1.1.1.2.2 SetSlaveTimingData**

*Kind:* function

*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

**dationNotification::SetSlaveTimingData**

*Upstream requirements:* [RS\\_TS\\_00034,](#page-17-0) [RS\\_TS\\_00030](#page-17-3)

*Header file:* #include "ara/tsync/consumer\_time\_base\_validation\_notification.h"

<span id="page-47-2"></span>&measurementData) noexcept=0; *Parameters (in):* measurementData Detailed data for validation of the Time Slave

*Description:* Provide the recorded data block for the Time Slave of the Time Base.

*Scope:* [class ara::tsync::ConsumerTimeBaseValidationNotification](#page-46-5)

*Syntax:* virtual void SetSlaveTimingData (const [TimeSlaveMeasurementType](#page-89-3)

48 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

d

c

d

c

**8.1.1.1.2.1 SetPdelayInitiatorData**

**dationNotification::SetPdelayInitiatorData**

*Upstream requirements:* [RS\\_TS\\_00034,](#page-17-0) [RS\\_TS\\_00030](#page-17-3)

*Header file:* #include "ara/tsync/consumer\_time\_base\_validation\_notification.h"

*Scope:* [class ara::tsync::ConsumerTimeBaseValidationNotification](#page-46-5)

<span id="page-47-3"></span>[Type](#page-80-5) &measurementData) noexcept=0; *Parameters (in):* measurementData Detailed timing data for the pDelay Initiator

*Description:* Provide the recorded data block for the pPelay Initiator of the Time Base.

<span id="page-47-1"></span>**[SWS\_TS\_00422] Definition of API function ara::tsync::ConsumerTimeBaseVali-**

*Syntax:* virtual void SetPdelayInitiatorData (const [PdelayInitiatorMeasurement](#page-80-5)

<span id="page-47-0"></span>**[SWS\_TS\_00420] Definition of API function ara::tsync::ConsumerTimeBaseVali-**

<span id="page-48-0"></span>**8.2 Header: ara/tsync/provider\_time\_base\_validation\_notifica-**

<span id="page-48-3"></span>**[SWS\_TS\_00419] Definition of API class ara::tsync::ProviderTimeBaseValidation**

<span id="page-48-1"></span>**8.2.1 Class: ProviderTimeBaseValidationNotification**

*Header file:* #include "ara/tsync/provider\_time\_base\_validation\_notification.h"

*Syntax:* class ProviderTimeBaseValidationNotification {...};

<span id="page-48-5"></span>recorded for the Time Base.

**tionNotification::~ProviderTimeBaseValidationNotification**

*Header file:* #include "ara/tsync/provider\_time\_base\_validation\_notification.h"

*Scope:* [class ara::tsync::ProviderTimeBaseValidationNotification](#page-48-5)

*Upstream requirements:* [RS\\_TS\\_00034,](#page-17-0) [RS\\_TS\\_00030](#page-17-3)

*Description:* Callback interface to notify (Validator) Application about the availability of a new data block

<span id="page-48-4"></span>**[SWS\_TS\_01301] Definition of API function ara::tsync::ProviderTimeBaseValida-**

*Syntax:* virtual ~ProviderTimeBaseValidationNotification () noexcept=default;

49 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Upstream requirements:* [RS\\_TS\\_00034,](#page-17-0) [RS\\_TS\\_00029](#page-17-4)

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h" *Scope:* namespace ara::tsync

*Symbol:* ProviderTimeBaseValidationNotification

gfddfgfdg

<span id="page-48-2"></span>**8.2.1.1 Public Member Functions**

**8.2.1.1.1.1 Destructor**

*Kind:* function

*Exception Safety:* exception safe

*Description:* Destructor .

*Thread Safety:* implementation defined

**8.2.1.1.1 Special Member Functions**

**tion.h**

*Kind:* class

**Notification**

d

c

d

c

**8.2.1.1.2 Member Functions**

*Kind:* function

*Return value:* None

*Kind:* function

*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

**8.2.1.1.2.2 SetPdelayResponderData**

**tionNotification::SetPdelayResponderData**

*Upstream requirements:* [RS\\_TS\\_00034,](#page-17-0) [RS\\_TS\\_00029](#page-17-4)

*Header file:* #include "ara/tsync/provider\_time\_base\_validation\_notification.h"

*Scope:* [class ara::tsync::ProviderTimeBaseValidationNotification](#page-48-5)

<span id="page-49-3"></span>[Type](#page-84-3) &measurementData) noexcept=0; *Parameters (in):* measurementData Detailed timing data for the pDelay Responder

*Description:* Provide the recorded data block for the pPelay Responder of the Time Base.

d

c

d

c

**8.2.1.1.2.1 SetMasterTimingData**

**tionNotification::SetMasterTimingData**

*Upstream requirements:* [RS\\_TS\\_00034,](#page-17-0) [RS\\_TS\\_00029](#page-17-4)

*Header file:* #include "ara/tsync/provider\_time\_base\_validation\_notification.h"

<span id="page-49-2"></span>&measurementData) noexcept=0; *Parameters (in):* measurementData Detailed data for validation of the Time Master

*Description:* Provide the recorded data block for the Time Master of the Time Base.

*Scope:* [class ara::tsync::ProviderTimeBaseValidationNotification](#page-48-5)

*Syntax:* virtual void SetMasterTimingData (const [TimeMasterMeasurementType](#page-87-3)

<span id="page-49-1"></span>**[SWS\_TS\_00423] Definition of API function ara::tsync::ProviderTimeBaseValida-**

*Syntax:* virtual void SetPdelayResponderData (const [PdelayResponderMeasurement](#page-84-3)

50 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-49-0"></span>**[SWS\_TS\_00421] Definition of API function ara::tsync::ProviderTimeBaseValida-**

<span id="page-50-0"></span>**8.3 Header: ara/tsync/synchronized\_time\_base\_consumer.h**

<span id="page-50-5"></span>**[SWS\_TS\_01000] Definition of API class ara::tsync::SynchronizedTimeBaseCon-**

*Description:* Class SynchronizedTimeBaseConsumer is the access to the synchronized timebase referenced

<span id="page-50-4"></span>**[SWS\_TS\_01005] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* SynchronizedTimeBaseConsumer (const SynchronizedTimeBaseConsumer

51 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Description:* The copy constructor for SynchronizedTimeBaseConsumer shall not be used.

It allows to get the current time\_point, the rate deviation, the current status and the received user

<span id="page-50-1"></span>**8.3.1 Class: SynchronizedTimeBaseConsumer**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h"

*Syntax:* class SynchronizedTimeBaseConsumer final {...};

<span id="page-50-3"></span>by the IntstanceSpecifier.

*Upstream requirements:* [RS\\_TS\\_00030](#page-17-3)

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h" *Scope:* namespace ara::tsync *Symbol:* SynchronizedTimeBaseConsumer

data

<span id="page-50-2"></span>**8.3.1.1 Public Member Functions**

**8.3.1.1.1.1 Copy Constructor**

**8.3.1.1.1 Special Member Functions**

*Upstream requirements:* [RS\\_TS\\_00005](#page-15-4)

*Kind:* function

**Consumer::SynchronizedTimeBaseConsumer**

&)=delete;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-50-3)

*Kind:* class

**sumer**

d

c

d

c

<span id="page-51-0"></span>**[SWS\_TS\_01003] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* SynchronizedTimeBaseConsumer (SynchronizedTimeBaseConsumer &&stbc)

*Parameters (in):* stbc The SynchronizedTimeBaseConsumer object to be moved.

<span id="page-51-1"></span>**[SWS\_TS\_01006] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* [SynchronizedTimeBaseConsumer](#page-50-3) & operator= (const [SynchronizedTimeBase](#page-50-3)

52 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Description:* The copy assignment operator for SynchronizedTimeBaseConsumer shall not be used.

**8.3.1.1.1.2 Move Constructor**

*Upstream requirements:* [RS\\_TS\\_00005](#page-15-4)

*Kind:* function

*Exception Safety:* exception safe

**Consumer::operator=**

*Kind:* function

*Thread Safety:* implementation defined

**8.3.1.1.1.3 Copy Assignment Operator**

*Upstream requirements:* [RS\\_TS\\_00005](#page-15-4)

d

c

d

c

**Consumer::SynchronizedTimeBaseConsumer**

noexcept;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-50-3)

*Description:* Move constructor for SynchronizedTimeBaseConsumer.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-50-3)

[Consumer](#page-50-3) &)=delete;

**8.3.1.1.1.4 Move Assignment Operator**

*Upstream requirements:* [RS\\_TS\\_00005](#page-15-4)

*Return value:* SynchronizedTimeBase

\*

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

**8.3.1.1.1.5 Destructor**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-50-3)

&&stbc) & noexcept;

*Description:* Move assignment operator for SynchronizedTimeBaseConsumer.

Consumer &

**Consumer::~SynchronizedTimeBaseConsumer**

*Description:* SynchronizedTimeBaseConsumer destructor.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-50-3) *Syntax:* ~SynchronizedTimeBaseConsumer () noexcept;

*Upstream requirements:* [RS\\_TS\\_00005](#page-15-4)

**Consumer::operator=**

*Kind:* function

d

c

d

c

<span id="page-52-1"></span>**[SWS\_TS\_01004] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* [SynchronizedTimeBaseConsumer](#page-50-3) & operator= [\(SynchronizedTimeBaseConsumer](#page-50-3)

<span id="page-52-0"></span>**[SWS\_TS\_01002] Definition of API function ara::tsync::SynchronizedTimeBase**

53 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

The moved SynchronizedTimeBaseConsumer object.

*Parameters (in):* stbc The SynchronizedTimeBaseConsumer object to be moved.

**8.3.1.1.2 Constructors**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**8.3.1.1.3 Member Functions**

**8.3.1.1.3.1 GetRateDeviation**

**Consumer::GetRateDeviation**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Upstream requirements:* [RS\\_TS\\_00018](#page-16-0)

*Violations:* PortInterfaceMap-

d

c

d

c

**8.3.1.1.2.1 SynchronizedTimeBaseConsumer**

**Consumer::SynchronizedTimeBaseConsumer**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-50-3)

pingViolation

*Description:* SynchronizedTimeBaseConsumer constructor.

<span id="page-53-2"></span>*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-50-3) *Syntax:* double GetRateDeviation () const noexcept; *Return value:* double The current rate deviation.

*Description:* Method to obtain the current rate deviation of the clock.

Specifier &specifier) noexcept;

*Upstream requirements:* [RS\\_TS\\_00005](#page-15-4)

<span id="page-53-0"></span>**[SWS\_TS\_01001] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* explicit SynchronizedTimeBaseConsumer (const ara::core::Instance

*Parameters (in):* specifier InstanceSpecifier to a PortPrototype typed by a SynchronizedTime

<span id="page-53-1"></span>**[SWS\_TS\_01008] Definition of API function ara::tsync::SynchronizedTimeBase**

54 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

BaseConsumerInterface

A [PortPrototype](#page-108-0) that is referenced by a

[TimeSyncPortPrototypeToTimeBaseMapping](#page-110-5) needs to be typed by a [SynchronizedTimeBaseConsumerInterface](#page-109-3).

<span id="page-54-2"></span>A clock specific TimeBaseStatus that contains all the relevant clock

**8.3.1.1.3.2 GetTimeWithStatus**

**Consumer::GetTimeWithStatus** *Upstream requirements:* [RS\\_TS\\_00021](#page-16-2)

*Return value:* SynchronizedTimeBase

*Exception Safety:* exception safe *Thread Safety:* thread-safe

Status

**8.3.1.1.3.3 RegisterStatusChangeNotifier**

**Consumer::RegisterStatusChangeNotifier**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-50-3)

time leap or userdata).

registration.

*Parameters (in):* notifier The notifier function to be registered.

*Syntax:* void RegisterStatusChangeNotifier (std::function< void(const

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Kind:* function

*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

*Kind:* function

d

c

d

c

<span id="page-54-0"></span>**[SWS\_TS\_01009] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* [SynchronizedTimeBaseStatus](#page-69-6) GetTimeWithStatus () const noexcept;

information.

configuration and the actual time value (local and synchronized) of the created status object.

*Description:* Method to obtain a snapshot of the current state of the clock. This includes status flags, clock

<span id="page-54-1"></span>**[SWS\_TS\_01010] Definition of API function ara::tsync::SynchronizedTimeBase**

<span id="page-54-3"></span>[SynchronizedTimeBaseStatus](#page-69-6) &)> notifier) noexcept;

*Description:* Register a notifier function which is called if a StatusFlag is changed (i.e. synchronization state,

55 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

A maximum of one notifier can be registered. Every further registration overwrites the current

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-50-3)

**8.3.1.1.3.4 RegisterSynchronizationStateChangeNotifier**

**Consumer::RegisterSynchronizationStateChangeNotifier**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-50-3)

*Parameters (in):* notifier The function to unregister.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-50-3)

*Description:* Register a notifier function which is called if a time leap happend.

registration.

registration.

**8.3.1.1.3.5 RegisterTimeLeapNotifier**

**Consumer::RegisterTimeLeapNotifier** *Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Kind:* function

*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Kind:* function

*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

d

c

d

c

<span id="page-55-0"></span>**[SWS\_TS\_01012] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* void RegisterSynchronizationStateChangeNotifier (std::function<

*Description:* Register a notifier function which is called if a synchronization state is changed.

<span id="page-55-2"></span>void(const [SynchronizationStatus](#page-68-11) &)> notifier) noexcept;

<span id="page-55-1"></span>**[SWS\_TS\_01014] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* void RegisterTimeLeapNotifier (std::function< void(const [Synchronized](#page-69-6)

56 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

A maximum of one notifier can be registered. Every further registration overwrites the current

*Parameters (in):* notifier The function to be called if the TimeBaseStatus has changed.

<span id="page-55-3"></span>[TimeBaseStatus](#page-69-6) &)> notifier) noexcept;

A maximum of one notifier can be registered. Every further registration overwrites the current

**8.3.1.1.3.6 RegisterTimePrecisionMeasurementNotifier**

**Consumer::RegisterTimePrecisionMeasurementNotifier**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-50-3)

*Parameters (in):* notifier The function to be called.

**8.3.1.1.3.7 RegisterTimeValidationNotification**

**Consumer::RegisterTimeValidationNotification** *Upstream requirements:* [RS\\_TS\\_00034,](#page-17-0) [RS\\_TS\\_00030](#page-17-3)

Notification

registration.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-50-3)

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Kind:* function

*Return value:* None

*Kind:* function

*Return value:* None

*Parameters (in):* timeBaseValidation

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

d

c

d

c

<span id="page-56-1"></span>**[SWS\_TS\_01018] Definition of API function ara::tsync::SynchronizedTimeBase**

<span id="page-56-2"></span>void(const [TimePrecisionMeasurement](#page-75-5) &)> notifier) noexcept;

A maximum of one notifier can be registered. Every further registration overwrites the current registration. The Tsync will not do any queuing. If needed it has to be done within the notifier.

*Syntax:* void RegisterTimePrecisionMeasurementNotifier (std::function<

*Description:* Register a notifier function which is called if a new time precision snapshot is available.

<span id="page-56-0"></span>**[SWS\_TS\_01016] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* void RegisterTimeValidationNotification [\(ConsumerTimeBaseValidation](#page-46-5)

Base

*Description:* Method that can be used by time consumer applications to receive time sync parameters.

57 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[Notification](#page-46-5) &timeBaseValidationNotification) noexcept;

A maximum of one notifier can be registered. Every further registration overwrites the current

time consumer application notification object that will be notified about the availability of a new data block recorded for the Time

**8.3.1.1.3.8 UnregisterStatusChangeNotifier**

**Consumer::UnregisterStatusChangeNotifier**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-50-3) *Syntax:* void UnregisterStatusChangeNotifier () noexcept;

state, time leap or userdata). .

**8.3.1.1.3.9 UnregisterSynchronizationStateChangeNotifier**

**Consumer::UnregisterSynchronizationStateChangeNotifier**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-50-3)

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Kind:* function

*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Kind:* function

*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

d

c

d

c

<span id="page-57-0"></span>**[SWS\_TS\_01011] Definition of API function ara::tsync::SynchronizedTimeBase**

*Description:* Unregister a notifier function which is called if a StatusFlag is changed (i.e. synchronization

<span id="page-57-1"></span>**[SWS\_TS\_01013] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* void UnregisterSynchronizationStateChangeNotifier () noexcept;

*Description:* Unregister a notifier function which is called if a synchronization state is changed. .

58 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**8.3.1.1.3.10 UnregisterTimeLeapNotifier**

**Consumer::UnregisterTimeLeapNotifier**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-50-3) *Syntax:* void UnregisterTimeLeapNotifier () noexcept;

*Description:* Unregister a notifier function which is called if a time leap happend. .

**8.3.1.1.3.11 UnregisterTimePrecisionMeasurementNotifier**

**Consumer::UnregisterTimePrecisionMeasurementNotifier**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-50-3)

*Syntax:* void UnregisterTimePrecisionMeasurementNotifier () noexcept;

*Description:* Unregister a notifier function which is called if a new time precision snapshot is available. .

59 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Kind:* function

*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Kind:* function

*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

d

c

d

c

<span id="page-58-0"></span>**[SWS\_TS\_01015] Definition of API function ara::tsync::SynchronizedTimeBase**

<span id="page-58-1"></span>**[SWS\_TS\_01019] Definition of API function ara::tsync::SynchronizedTimeBase**

**8.3.1.1.3.12 UnregisterTimeValidationNotification**

**Consumer::UnregisterTimeValidationNotification** *Upstream requirements:* [RS\\_TS\\_00034,](#page-17-0) [RS\\_TS\\_00030](#page-17-3)

<span id="page-59-1"></span>**8.4.1 Class: SynchronizedTimeBaseProvider**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h"

<span id="page-59-4"></span>by the IntstanceSpecifier.

*Syntax:* class SynchronizedTimeBaseProvider final {...};

*Upstream requirements:* [RS\\_TS\\_00030](#page-17-3)

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h" *Scope:* namespace ara::tsync *Symbol:* SynchronizedTimeBaseProvider

data

*Kind:* class

*Header file:* #include "ara/tsync/synchronized\_time\_base\_consumer.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseConsumer](#page-50-3)

*Syntax:* void UnregisterTimeValidationNotification () noexcept;

*Description:* Method that can be used by time consumer applications to receive time sync parameters. .

<span id="page-59-0"></span>**8.4 Header: ara/tsync/synchronized\_time\_base\_provider.h**

<span id="page-59-3"></span>**[SWS\_TS\_01100] Definition of API class ara::tsync::SynchronizedTimeBase**

*Description:* Class SynchronizedTimeBaseProvider is the access to the synchronized timebase referenced

60 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

It allows to get the current time\_point, the rate deviation, the current status and the received user

d

c

**Provider**

d

c

*Kind:* function

*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

<span id="page-59-2"></span>**[SWS\_TS\_01017] Definition of API function ara::tsync::SynchronizedTimeBase**

<span id="page-60-0"></span>**8.4.1.1 Public Member Functions**

**8.4.1.1.1.1 Move Constructor**

**8.4.1.1.1 Special Member Functions**

**Provider::SynchronizedTimeBaseProvider**

noexcept;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-59-4)

*Description:* Move constructor for SynchronizedTimeBaseProvider.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-59-4)

&)=delete;

*Upstream requirements:* [RS\\_TS\\_00005](#page-15-4)

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

**8.4.1.1.1.2 Copy Constructor**

**Provider::SynchronizedTimeBaseProvider**

*Upstream requirements:* [RS\\_TS\\_00005](#page-15-4)

*Kind:* function

d

c

d

c

<span id="page-60-1"></span>**[SWS\_TS\_01102] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* SynchronizedTimeBaseProvider (SynchronizedTimeBaseProvider &&stbc)

<span id="page-60-2"></span>**[SWS\_TS\_01104] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* SynchronizedTimeBaseProvider (const SynchronizedTimeBaseProvider

61 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Description:* The copy constructor for SynchronizedTimeBaseProvider shall not be used.

*Parameters (in):* stbc The SynchronizedTimeBaseProvider object to be moved.

**8.4.1.1.1.3 Copy Assignment Operator**

*Upstream requirements:* [RS\\_TS\\_00005](#page-15-4)

**8.4.1.1.1.4 Move Assignment Operator**

*Upstream requirements:* [RS\\_TS\\_00005](#page-15-4)

*Return value:* SynchronizedTimeBase

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

Provider &

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-59-4)

[Provider](#page-59-4) &)=delete;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-59-4)

&&stbc) & noexcept;

*Description:* Move assignment operator for SynchronizedTimeBaseProvider.

**Provider::operator=**

**Provider::operator=**

*Kind:* function

*Kind:* function

d

c

d

c

<span id="page-61-1"></span>**[SWS\_TS\_01105] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* [SynchronizedTimeBaseProvider](#page-59-4) & operator= (const [SynchronizedTimeBase](#page-59-4)

<span id="page-61-0"></span>**[SWS\_TS\_01103] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* [SynchronizedTimeBaseProvider](#page-59-4) & operator= [\(SynchronizedTimeBaseProvider](#page-59-4)

62 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

The moved SynchronizedTimeBaseProvider object.

*Parameters (in):* stbc The SynchronizedTimeBaseProvider object to be moved.

*Description:* The copy assignment operator for SynchronizedTimeBaseProvider shall not be used.

<span id="page-62-1"></span>**[SWS\_TS\_01106] Definition of API function ara::tsync::SynchronizedTimeBase**

<span id="page-62-0"></span>**[SWS\_TS\_01101] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* explicit SynchronizedTimeBaseProvider (const ara::core::Instance

*Parameters (in):* specifier InstanceSpecifier to an PortPrototype of a PortPrototype typed by a

63 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

SynchronizedTimeBaseProviderInterface

A [PortPrototype](#page-108-0) that is referenced by a

[TimeSyncPortPrototypeToTimeBaseMapping](#page-110-5) needs to be typed by a [SynchronizedTimeBaseProviderInterface](#page-109-4).

Specifier &specifier) noexcept;

**8.4.1.1.1.5 Destructor**

*Kind:* function

**8.4.1.1.2 Constructors**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Violations:* PortInterfaceMap-

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

d

c

d

c

**Provider::~SynchronizedTimeBaseProvider**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-59-4) *Syntax:* ~SynchronizedTimeBaseProvider () noexcept;

*Description:* Destructor for SynchronizedTimeBaseProvider.

**8.4.1.1.2.1 SynchronizedTimeBaseProvider**

**Provider::SynchronizedTimeBaseProvider**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-59-4)

pingViolation

*Description:* SynchronizedTimeBaseProvider constructor.

*Upstream requirements:* [RS\\_TS\\_00005](#page-15-4)

*Upstream requirements:* [RS\\_TS\\_00005](#page-15-4)

<span id="page-63-0"></span>**[SWS\_TS\_01109] Definition of API function ara::tsync::SynchronizedTimeBase**

<span id="page-63-1"></span>**[SWS\_TS\_01111] Definition of API function ara::tsync::SynchronizedTimeBase**

64 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**8.4.1.1.3 Member Functions**

**8.4.1.1.3.1 GetCurrentTime**

**Provider::GetCurrentTime**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**8.4.1.1.3.2 GetRateDeviation**

**Provider::GetRateDeviation**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Upstream requirements:* [RS\\_TS\\_00018](#page-16-0)

d

c

d

c

*Upstream requirements:* [RS\\_TS\\_00026,](#page-17-5) [RS\\_TS\\_00005](#page-15-4)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-59-4)

<span id="page-63-2"></span>*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-59-4) *Syntax:* double GetRateDeviation () const noexcept; *Return value:* double The current rate deviation.

*Description:* Method to obtain the current rate deviation of the clock.

*Syntax:* [ara::tsync::Timestamp](#page-93-5) GetCurrentTime () const noexcept; *Return value:* ara::tsync::Timestamp The current time as clock specific time point.

*Description:* Method to obtain the current time (regardless of the current sync status).

<span id="page-64-0"></span>**[SWS\_TS\_01113] Definition of API function ara::tsync::SynchronizedTimeBase**

<span id="page-64-1"></span>**[SWS\_TS\_01114] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* void RegisterTimeValidationNotification [\(ProviderTimeBaseValidation](#page-48-5)

Base

*Description:* Method that can be used by time provider applications to receive time sync parameters.

65 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[Notification](#page-48-5) &timeBaseValidationNotification) noexcept;

A maximum of one notifier can be registered. Every further registration overwrites the current

time provider application notification object that will be notified about the availability of a new data block recorded for the Time

**8.4.1.1.3.3 GetUserData**

**Provider::GetUserData**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Kind:* function

*Return value:* None

*Parameters (in):* timeBaseValidation

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

d

c

d

c

*Upstream requirements:* [RS\\_TS\\_00021,](#page-16-2) [RS\\_TS\\_00014](#page-16-3)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-59-4)

*Description:* A method to return the user defined data of the time base.

**8.4.1.1.3.4 RegisterTimeValidationNotification**

**Provider::RegisterTimeValidationNotification** *Upstream requirements:* [RS\\_TS\\_00034,](#page-17-0) [RS\\_TS\\_00030](#page-17-3)

Notification

registration.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-59-4)

*Return value:* UserData The current user data of the Time Base.

*Syntax:* UserData GetUserData () const noexcept;

smaller than 1.0 slows down the local clock by that factor, a value

greater than 1.0 speeds up the clock.

<span id="page-65-1"></span>**[SWS\_TS\_01110] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* ara::core::Result< void > SetRateCorrection (double rateCorrection)

*Parameters (in):* rateCorrection Rate correction factor applied to the local clock value. A factor

Exceeded The value exceeds valid value range

<span id="page-65-0"></span>**[SWS\_TS\_01107] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* ara::core::Result< void > SetTime [\(ara::tsync::Timestamp](#page-93-5) timePoint,

<span id="page-65-2"></span>5

66 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

DataSize The length of the user data exceeded the limit defined in UserData

const &UserData userData) noexcept;

userData The user data to be set.

*Description:* This method can be used to set the rate correction that will be applied to time values.

*Upstream requirements:* [RS\\_TS\\_00029,](#page-17-4) [RS\\_TS\\_00026,](#page-17-5) [RS\\_TS\\_00018](#page-16-0)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-59-4)

*Errors:* TsyncErrc::kLimits no\_rollback\_semantics

*Upstream requirements:* [RS\\_TS\\_00010,](#page-16-7) [RS\\_TS\\_00026](#page-17-5)

*Return value:* ara::core::Result< void > -

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-59-4)

*Parameters (in):* timePoint The time information to be set.

*Errors:* TsyncErrc::kInvalidUser no\_rollback\_semantics

<span id="page-65-3"></span>noexcept;

*Return value:* ara::core::Result< void > -

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

**8.4.1.1.3.6 SetTime**

**Provider::SetTime**

*Kind:* function

**8.4.1.1.3.5 SetRateCorrection**

**Provider::SetRateCorrection**

*Kind:* function

d

c

d

4

<span id="page-66-0"></span>**[SWS\_TS\_01112] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* ara::core::Result< void > SetUserData (const &UserData userData)

<span id="page-66-1"></span>**[SWS\_TS\_01115] Definition of API function ara::tsync::SynchronizedTimeBase**

5

67 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

DataSize The length of the user data exceeded the limit defined in UserData

Setting a new time also triggers transmission on the bus.

*Description:* A method that can be used to set a new time value for the clock.

*Upstream requirements:* [RS\\_TS\\_00029,](#page-17-4) [RS\\_TS\\_00026,](#page-17-5) [RS\\_TS\\_00015](#page-16-8)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-59-4)

*Parameters (in):* userData The user data to be set.

*Errors:* TsyncErrc::kInvalidUser no\_rollback\_semantics

noexcept;

*Description:* Method that can be used to set user data.

**8.4.1.1.3.8 UnregisterTimeValidationNotification**

**Provider::UnregisterTimeValidationNotification** *Upstream requirements:* [RS\\_TS\\_00034,](#page-17-0) [RS\\_TS\\_00030](#page-17-3)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-59-4)

*Syntax:* void UnregisterTimeValidationNotification () noexcept;

*Return value:* ara::core::Result< void > -

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

*Kind:* function

c

d

c

d

**8.4.1.1.3.7 SetUserData**

**Provider::SetUserData**

*Kind:* function

4

<span id="page-67-0"></span>**[SWS\_TS\_01108] Definition of API function ara::tsync::SynchronizedTimeBase**

*Upstream requirements:* [RS\\_TS\\_00010,](#page-16-7) [RS\\_TS\\_00011,](#page-16-9) [RS\\_TS\\_00029,](#page-17-4) [RS\\_TS\\_00026,](#page-17-5) [RS\\_-](#page-16-1)

*Syntax:* ara::core::Result< void > UpdateTime [\(ara::tsync::Timestamp](#page-93-5) timePoint,

68 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

DataSize The length of the user data exceeded the limit defined in UserData

The clock value is only updated locally, transmission on the bus will happen in the next cycle.

const &UserData userData) noexcept;

*Template param:* Duration The duration type of the time point passed as parameter.

userData The user data to be set.

[TS\\_00009](#page-16-1)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_provider.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseProvider](#page-59-4)

*Parameters (in):* timePoint The time information to be set.

*Description:* A method that can be used to set a new time value for the clock.

*Errors:* TsyncErrc::kInvalidUser no\_rollback\_semantics

*Return value:* ara::core::Result< void > -

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

*Description:* Method that can be used by time provider applications to receive time sync parameters.

*Return value:* None

**8.4.1.1.3.9 UpdateTime**

**Provider::UpdateTime**

*Kind:* function

c

d

c

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

<span id="page-68-0"></span>**8.5 Header: ara/tsync/synchronized\_time\_base\_status.h**

<span id="page-68-5"></span>**[SWS\_TS\_01051] Definition of API enum ara::tsync::LeapJump**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h"

*Syntax:* enum class LeapJump : std::uint32\_t {...};

*Description:* Enumeration that is used to express the leap jump of a time base. .

<span id="page-68-12"></span>kTimeLeapNone= 0 No adjustment back or greater than a certain threshold has been

kTimeLeapFuture= 1 An adjustment greater than a certain threshold has been made.

kTimeLeapPast= 2 An adjustment back in time greater than a certain threshold has

<span id="page-68-9"></span><span id="page-68-8"></span>made.

<span id="page-68-4"></span>**[SWS\_TS\_01050] Definition of API enum ara::tsync::SynchronizationStatus**

*Syntax:* enum class SynchronizationStatus : std::uint32\_t {...};

*Values:* The TB is not synchronized until startup (inital state)

<span id="page-68-11"></span>5

69 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-68-7"></span>kTimeOut= 0x1 The TB was not synchronized within a certain time frame.

<span id="page-68-10"></span>been made.

<span id="page-68-1"></span>**8.5.1 Non-Member Types**

d

*Values:*

c

d

<span id="page-68-2"></span>**8.5.1.1 Enumeration: LeapJump**

*Upstream requirements:* [RS\\_TS\\_00009](#page-16-1)

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h" *Scope:* namespace ara::tsync

<span id="page-68-3"></span>**8.5.1.2 Enumeration: SynchronizationStatus**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h"

kNotSynchronizedUntil

<span id="page-68-6"></span>Startup= 0

*Upstream requirements:* [RS\\_TS\\_00009](#page-16-1)

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h" *Scope:* namespace ara::tsync *Symbol:* SynchronizationStatus

*Kind:* enumeration

*Underlying type:* std::uint32\_t

*Kind:* enumeration

*Symbol:* LeapJump *Underlying type:* std::uint32\_t

<span id="page-69-5"></span><span id="page-69-4"></span>4 kSynchronized= 0x2 The TB is in sync with the time master. kSynchToGateway= 0x3 The TB is in sync with the gateway.

<span id="page-69-2"></span>**[SWS\_TS\_01052] Definition of API class ara::tsync::SynchronizedTimeBaseSta-**

<span id="page-69-3"></span>**[SWS\_TS\_01057] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* SynchronizedTimeBaseStatus (SynchronizedTimeBaseStatus &&) noexcept; 5

70 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Description:* Enumeration that is used to express the communication state of a time base. .

<span id="page-69-0"></span>**8.5.2 Class: SynchronizedTimeBaseStatus**

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h"

<span id="page-69-6"></span>*Syntax:* class SynchronizedTimeBaseStatus final {...};

*Description:* This class represents a snapshot of a time point including his states. .

*Upstream requirements:* [RS\\_TS\\_00021](#page-16-2)

<span id="page-69-1"></span>**8.5.2.1 Public Member Functions**

**8.5.2.1.1.1 Move Constructor**

*Kind:* function

**8.5.2.1.1 Special Member Functions**

**Status::SynchronizedTimeBaseStatus** *Upstream requirements:* [RS\\_TS\\_00021](#page-16-2)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-69-6)

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h" *Scope:* namespace ara::tsync *Symbol:* SynchronizedTimeBaseStatus

*Kind:* class

c

**tus**

d

c

d

4

<span id="page-70-0"></span>**[SWS\_TS\_01058] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* SynchronizedTimeBaseStatus (const SynchronizedTimeBaseStatus &)

--

<span id="page-70-1"></span>**[SWS\_TS\_01061] Definition of API function ara::tsync::SynchronizedTimeBase**

5

71 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Description:* Copy constructor of SynchronizedTimeBaseStatus (needed for return by value)

--

SynchronizedTimeBase

*Description:* Move constructor of SynchronizedTimeBaseStatus.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-69-6)

const SynchronizedTime

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-69-6)

*Syntax:* SynchronizedTimeBaseStatus ()=delete;

noexcept;

BaseStatus &

Status &&

*Exception Safety:* exception safe

**8.5.2.1.1.2 Copy Constructor**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

**8.5.2.1.1.3 Default Constructor**

*Kind:* function

**Status::SynchronizedTimeBaseStatus** *Upstream requirements:* [RS\\_TS\\_00021](#page-16-2)

*DIRECTION NOT DEFINED*

**Status::SynchronizedTimeBaseStatus** *Upstream requirements:* [RS\\_TS\\_00021](#page-16-2)

*Thread Safety:* implementation defined

*DIRECTION NOT DEFINED*

c

d

c

d

4

<span id="page-71-0"></span>**[SWS\_TS\_01059] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* [SynchronizedTimeBaseStatus](#page-69-6) & operator= [\(SynchronizedTimeBaseStatus](#page-69-6) &&)

moved object

<span id="page-71-1"></span>**[SWS\_TS\_01060] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* [SynchronizedTimeBaseStatus](#page-69-6) & operator= (const [SynchronizedTimeBase](#page-69-6)

5

72 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

--

*Description:* Constructor of SynchronizedTimeBaseStatus cannot be used.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-69-6)

SynchronizedTimeBase

*Description:* Move assignment operator of SynchronizedTimeBaseStatus.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-69-6)

[Status](#page-69-6) &) noexcept;

& noexcept;

Status &&

Status &

**8.5.2.1.1.5 Copy Assignment Operator**

*Upstream requirements:* [RS\\_TS\\_00021](#page-16-2)

**8.5.2.1.1.4 Move Assignment Operator**

*Upstream requirements:* [RS\\_TS\\_00021](#page-16-2)

*Return value:* SynchronizedTimeBase

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

c

d

c

d

**Status::operator=**

*DIRECTION NOT DEFINED*

**Status::operator=**

*Kind:* function

*Kind:* function

4

copied object

<span id="page-72-0"></span>**[SWS\_TS\_01062] Definition of API function ara::tsync::SynchronizedTimeBase**

73 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

--

const SynchronizedTime

*Description:* Copy assignment operator of SynchronizedTimeBaseStatus.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-69-6) *Syntax:* ~SynchronizedTimeBaseStatus () noexcept=default;

*Description:* Destructor of SynchronizedTimeBaseStatus.

BaseStatus &

Status &

**Status::~SynchronizedTimeBaseStatus**

*Upstream requirements:* [RS\\_TS\\_00021](#page-16-2)

*Return value:* SynchronizedTimeBase

*Exception Safety:* exception safe *Thread Safety:* non\_threadsafe

**8.5.2.1.1.6 Destructor**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

*DIRECTION NOT DEFINED*

c

d

c

**8.5.2.1.2 Member Functions**

**Status::GetCreationLocalTime**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**8.5.2.1.2.2 GetCreationTime**

*Upstream requirements:* [RS\\_TS\\_00021](#page-16-2)

*Return value:* ara::core::Optional<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**Status::GetCreationTime**

*Kind:* function

d

c

d

c

**8.5.2.1.2.1 GetCreationLocalTime**

*Upstream requirements:* [RS\\_TS\\_00021](#page-16-2)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-69-6)

*Description:* A method to obtain the local time when this object was created.

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-69-6)

ara::tsync::Timestamp >

*Description:* A method to obtain the creation time of this object.

noexcept;

<span id="page-73-1"></span>**[SWS\_TS\_14176] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* [ara::tsync::Timestamp](#page-93-5) GetCreationLocalTime () const noexcept;

*Return value:* ara::tsync::Timestamp The point in time at which this object was created. Time point is

<span id="page-73-0"></span>**[SWS\_TS\_01055] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* ara::core::Optional< [ara::tsync::Timestamp](#page-93-5) > GetCreationTime () const

74 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

expressed in local clock (ara::core::SteadyClock)

The point in time at which this object was created. Time point is expressed in synchronized time. If time was never synchronized (SynchronizationStatus = kNotSynchronizedUntilStartup), the

returned optional is empty (i.e., no valid value).

<span id="page-74-1"></span>**[SWS\_TS\_01054] Definition of API function ara::tsync::SynchronizedTimeBase**

**8.5.2.1.2.3 GetLeapJump**

*Upstream requirements:* [RS\\_TS\\_00021](#page-16-2)

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-69-6) *Syntax:* [LeapJump](#page-68-12) GetLeapJump () const noexcept;

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-69-6)

*Return value:* SynchronizationStatus SynchronizationStatus

*Description:* Method that return the synchronization state the object was created.

*Description:* Method that can be used to determin the direction of a leap jump.

<span id="page-74-3"></span><span id="page-74-2"></span>Only the jump until the previous object creation is included.

<span id="page-74-0"></span>**[SWS\_TS\_01053] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* [SynchronizationStatus](#page-68-11) GetSynchronizationStatus () const noexcept;

75 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Return value:* LeapJump LeapJump

**8.5.2.1.2.4 GetSynchronizationStatus**

**Status::GetSynchronizationStatus** *Upstream requirements:* [RS\\_TS\\_00021](#page-16-2)

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**Status::GetLeapJump**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

d

c

d

c

The current user data received from Time Master of the Time Base.

<span id="page-75-2"></span>**[SWS\_TS\_01056] Definition of API function ara::tsync::SynchronizedTimeBase**

*Syntax:* ara::core::Span< const ara::core::Byte > GetUserData () const

<span id="page-75-0"></span>**8.6 Header: ara/tsync/time\_precision\_measurement\_type.h**

<span id="page-75-3"></span>**[SWS\_TS\_01400] Definition of API class ara::tsync::TimePrecisionMeasurement**

76 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**8.5.2.1.2.5 GetUserData**

*Kind:* function

*Upstream requirements:* [RS\\_TS\\_00021,](#page-16-2) [RS\\_TS\\_00014](#page-16-3)

<span id="page-75-4"></span>noexcept;

<span id="page-75-1"></span>**8.6.1 Struct: TimePrecisionMeasurement**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h" *Scope:* namespace ara::tsync *Symbol:* TimePrecisionMeasurement

*Kind:* struct

ara::core::Byte >

*Return value:* ara::core::Span< const

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Header file:* #include "ara/tsync/synchronized\_time\_base\_status.h" *Scope:* [class ara::tsync::SynchronizedTimeBaseStatus](#page-69-6)

*Description:* A method to return the user defined data of the time base.

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h"

<span id="page-75-5"></span>*Syntax:* struct TimePrecisionMeasurement final {...};

*Description:* Structure with detailed data for precision measurement of the Time Slave .

**Status::GetUserData**

d

c

d

c

<span id="page-76-0"></span>**8.6.1.1 Public Member Variables**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h" *Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-75-5)

<span id="page-76-4"></span>Range: 0..999999999 (4 Byte)

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h" *Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-75-5)

<span id="page-76-3"></span>Range: 0..4294967295 (4 Byte)

*Syntax:* std::uint32\_t glbNanoSeconds;

<span id="page-76-2"></span>**[SWS\_TS\_01402] Definition of API variable ara::tsync::TimePrecisionMeasure-**

*Description:* Nanoseconds of the Local Time Base directly after synchronization with the Global Time Base.

<span id="page-76-1"></span>**[SWS\_TS\_01401] Definition of API variable ara::tsync::TimePrecisionMeasure-**

*Description:* Seconds of the Local Time Base directly after synchronization with the Global Time Base.

77 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**8.6.1.1.1 glbNanoSeconds**

**ment::glbNanoSeconds**

*Kind:* variable

**8.6.1.1.2 glbSeconds**

*Kind:* variable

*Symbol:* glbSeconds *Type:* std::uint32\_t

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Syntax:* std::uint32\_t glbSeconds;

**ment::glbSeconds**

*Symbol:* glbNanoSeconds *Type:* std::uint32\_t

d

c

d

c

<span id="page-77-1"></span>**[SWS\_TS\_01407] Definition of API variable ara::tsync::TimePrecisionMeasure-**

*Description:* Nanoseconds of the Local Time Base directly before synchronization with the Global Time Base.

<span id="page-77-0"></span>**[SWS\_TS\_01406] Definition of API variable ara::tsync::TimePrecisionMeasure-**

*Description:* Seconds of the Local Time Base directly before synchronization with the Global Time Base.

78 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**8.6.1.1.3 locNanoSeconds**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h" *Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-75-5)

<span id="page-77-3"></span>Range: 0..999999999 (4 Byte)

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h" *Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-75-5)

<span id="page-77-2"></span>Range: 0..4294967295 (4 Byte)

*Syntax:* std::uint32\_t locNanoSeconds;

**ment::locNanoSeconds**

*Kind:* variable

**8.6.1.1.4 locSeconds**

*Kind:* variable

*Symbol:* locSeconds *Type:* std::uint32\_t

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Syntax:* std::uint32\_t locSeconds;

**ment::locSeconds**

*Symbol:* locNanoSeconds *Type:* std::uint32\_t

d

c

d

c

<span id="page-78-1"></span>**[SWS\_TS\_01408] Definition of API variable ara::tsync::TimePrecisionMeasure-**

<span id="page-78-0"></span>**[SWS\_TS\_01405] Definition of API variable ara::tsync::TimePrecisionMeasure-**

79 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**8.6.1.1.5 pathDelay**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Syntax:* std::uint32\_t pathDelay;

*Description:* Current propagation delay in nanoseconds.

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h" *Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-75-5)

<span id="page-78-3"></span>Range: 0..4294967295 (4 Byte)

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h" *Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-75-5)

<span id="page-78-2"></span>Range: 0..+-32000 (2 Byte)

*Description:* Calculated Rate Deviation directly after rate deviation measurement.

*Kind:* variable

*Symbol:* pathDelay *Type:* std::uint32\_t

**8.6.1.1.6 rateDeviation**

*Kind:* variable

*Symbol:* rateDeviation *Type:* std::int16\_t

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Syntax:* std::int16\_t rateDeviation;

**ment::rateDeviation**

**ment::pathDelay**

d

c

d

c

<span id="page-79-0"></span>**[SWS\_TS\_01403] Definition of API variable ara::tsync::TimePrecisionMeasure-**

*Description:* TimeBaseStatus Time Base Status of the Local Time Base directly after synchronization with the

<span id="page-79-2"></span>Global Time Base TIMEOUT 0x01 Bit 0 (LSB): 0x00: No Timeout on receiving Synchronisation Messages 0x01: Timeout on receiving Synchronisation Messages SYNC\_TO\_GATEWAY 0x04 Bit 2 0x00: Local Time Base is synchronous to Global Time Master 0x04: Local Time Base updates are based on a Time Gateway below the Global Time Master GLOBAL\_TIME\_BASE 0x08 Bit 3 0x00: Local Time Base is based on Local Time Base reference clock only (never synchronized with Global Time Base) 0x08: Local Time Base was at least synchronized with Global Time Base one time TIMELEAP\_FUTURE 0x10 Bit 4 0x00: No leap into the future within the received time for Time Base 0x10: Leap into the future within the received time for Time Base exceeds a configured threshold TIMELEAP\_PAST 0x20 Bit 5 0x00: No leap into the past within the received time for Time Base 0x20: Leap into the past within the received time for Time Base exceeds a configured threshold Description Bit 1, 6, and 7 are always 0 (reserved for future usage) Variables of this type are used to express if and how a Local Time Base is synchronized to the Global Time Master. The type is a bitfield of individual status bits, although not every combination is possible, i.e. any of the bits TIMEOUT, TIMELEAP\_FUTURE, TIMELEAP\_PAST

and SYNC\_TO\_GATEWAY can only be set if the GLOBAL\_TIME\_BASE bit is set. .

<span id="page-79-1"></span>**[SWS\_TS\_01404] Definition of API variable ara::tsync::TimePrecisionMeasure-**

<span id="page-79-3"></span>5

80 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**8.6.1.1.7 timeBaseStatus**

*Upstream requirements:* [RS\\_TS\\_00034,](#page-17-0) [RS\\_TS\\_00021](#page-16-2)

*Syntax:* std::uint8\_t timeBaseStatus;

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h" *Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-75-5)

**ment::timeBaseStatus**

*Kind:* variable

*Symbol:* timeBaseStatus *Type:* std::uint8\_t

**8.6.1.1.8 virtualLocalTimeLow**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Symbol:* virtualLocalTimeLow *Type:* std::uint32\_t

*Header file:* #include "ara/tsync/time\_precision\_measurement\_type.h" *Scope:* [struct ara::tsync::TimePrecisionMeasurement](#page-75-5)

*Syntax:* std::uint32\_t virtualLocalTimeLow;

**ment::virtualLocalTimeLow**

*Kind:* variable

d

c

d

4 *Description:* Least significant 32 bit of the Virtual Local Time directly after synchronization with the Global

<span id="page-80-0"></span>**8.7 Header: ara/tsync/time\_validation\_measurement\_types.h**

<span id="page-80-3"></span>**[SWS\_TS\_00416] Definition of API class ara::tsync::PdelayInitiatorMeasurement**

<span id="page-80-4"></span>**[SWS\_TS\_14166] Definition of API variable ara::tsync::PdelayInitiatorMeasure-**

5

81 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

Time Base.

<span id="page-80-1"></span>**8.7.1 Struct: PdelayInitiatorMeasurementType**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

<span id="page-80-2"></span>**8.7.1.1 Public Member Variables**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

**8.7.1.1.1 pDelay**

**mentType::pDelay**

*Kind:* variable

*Symbol:* pDelay

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h" *Scope:* namespace ara::tsync *Symbol:* PdelayInitiatorMeasurementType

*Kind:* struct

c

**Type**

d

c

d

Range: 0..4294967295 (4 Byte)

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Description:* Structure with detailed timing data for the pDelay Initiator .

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-80-5)

<span id="page-80-5"></span>*Syntax:* struct PdelayInitiatorMeasurementType final {...};

4

<span id="page-81-1"></span>**[SWS\_TS\_14165] Definition of API variable ara::tsync::PdelayInitiatorMeasure-**

*Type:* std::uint32\_t

c

d

c

d

c

*Syntax:* std::uint32\_t pDelay; *Description:* currently valid pDelay value

**8.7.1.1.2 referenceGlobalTimestamp**

**mentType::referenceGlobalTimestamp** *Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Symbol:* referenceGlobalTimestamp *Type:* [ara::tsync::Timestamp](#page-93-5)

**8.7.1.1.3 referenceLocalTimestamp**

**mentType::referenceLocalTimestamp** *Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Symbol:* referenceLocalTimestamp

*Type:* std::uint64\_t

*Kind:* variable

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-80-5)

*Syntax:* ara::tsync::Timestamp referenceGlobalTimestamp;

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-80-5)

*Description:* value of the Virtual Local Time of the reference Global Time Tuple

*Syntax:* std::uint64\_t referenceLocalTimestamp;

*Description:* value of the local instance of the Global Time of the reference Global Time Tuple

<span id="page-81-0"></span>**[SWS\_TS\_14164] Definition of API variable ara::tsync::PdelayInitiatorMeasure-**

82 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Kind:* variable

**8.7.1.1.4 requestOriginTimestamp**

**mentType::requestOriginTimestamp** *Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Symbol:* requestOriginTimestamp *Type:* std::uint64\_t

**8.7.1.1.5 requestReceiptTimestamp**

**mentType::requestReceiptTimestamp** *Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Symbol:* requestReceiptTimestamp *Type:* [ara::tsync::Timestamp](#page-93-5)

*Kind:* variable

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-80-5)

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-80-5)

*Syntax:* ara::tsync::Timestamp requestReceiptTimestamp;

*Description:* ingress timestamp of Pdelay\_Req in Global Time taken from the received Pdelay\_Resp

83 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Syntax:* std::uint64\_t requestOriginTimestamp; *Description:* egress timestamp of Pdelay\_Req in Virtual Local Time

*Kind:* variable

d

c

d

c

<span id="page-82-0"></span>**[SWS\_TS\_14160] Definition of API variable ara::tsync::PdelayInitiatorMeasure-**

<span id="page-82-1"></span>**[SWS\_TS\_14162] Definition of API variable ara::tsync::PdelayInitiatorMeasure-**

**8.7.1.1.6 responseOriginTimestamp**

**mentType::responseOriginTimestamp** *Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Symbol:* responseOriginTimestamp *Type:* [ara::tsync::Timestamp](#page-93-5)

**8.7.1.1.7 responseReceiptTimestamp**

**mentType::responseReceiptTimestamp**

*Symbol:* responseReceiptTimestamp

*Type:* std::uint64\_t

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Kind:* variable

Follow\_Up

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-80-5)

*Syntax:* ara::tsync::Timestamp responseOriginTimestamp;

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-80-5)

*Syntax:* std::uint64\_t responseReceiptTimestamp; *Description:* ingress timestamp of Pdelay\_Resp in Virtual Local Time

*Kind:* variable

d

c

d

c

<span id="page-83-1"></span>**[SWS\_TS\_14163] Definition of API variable ara::tsync::PdelayInitiatorMeasure-**

*Description:* egress timestamp of Pdelay\_Resp in Global Time taken from the received Pdelay\_Resp\_

<span id="page-83-0"></span>**[SWS\_TS\_14161] Definition of API variable ara::tsync::PdelayInitiatorMeasure-**

84 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-84-2"></span>**[SWS\_TS\_14167] Definition of API variable ara::tsync::PdelayInitiatorMeasure-**

<span id="page-84-1"></span>**[SWS\_TS\_00417] Definition of API class ara::tsync::PdelayResponderMeasure-**

85 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**8.7.1.1.8 sequenceId**

**mentType::sequenceId**

*Kind:* variable

*Symbol:* sequenceId *Type:* std::uint16\_t

d

c

d

c

**mentType**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Syntax:* std::uint16\_t sequenceId; *Description:* sequence Id of sent Pdelay\_Req frame

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h" *Scope:* namespace ara::tsync

<span id="page-84-3"></span>*Symbol:* PdelayResponderMeasurementType

*Kind:* struct

<span id="page-84-0"></span>**8.7.2 Struct: PdelayResponderMeasurementType**

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

*Syntax:* struct PdelayResponderMeasurementType final {...}; *Description:* Structure with detailed timing data for the pDelay Responder .

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::PdelayInitiatorMeasurementType](#page-80-5)

<span id="page-85-0"></span>**8.7.2.1 Public Member Variables**

**8.7.2.1.1 referenceGlobalTimestamp**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Symbol:* referenceGlobalTimestamp *Type:* [ara::tsync::Timestamp](#page-93-5)

**8.7.2.1.2 referenceLocalTimestamp**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Symbol:* referenceLocalTimestamp

*Type:* std::uint64\_t

*Kind:* variable

**surementType::referenceLocalTimestamp**

*Kind:* variable

d

c

d

c

**surementType::referenceGlobalTimestamp**

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::PdelayResponderMeasurementType](#page-84-3)

*Syntax:* ara::tsync::Timestamp referenceGlobalTimestamp;

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::PdelayResponderMeasurementType](#page-84-3)

*Syntax:* std::uint64\_t referenceLocalTimestamp;

<span id="page-85-2"></span>**[SWS\_TS\_14173] Definition of API variable ara::tsync::PdelayResponderMea-**

*Description:* value of the local instance of the Global Time of the reference Global Time Tuple used to convert requestReceiptTimestamp and responseOriginTimestamp into Global Time

<span id="page-85-1"></span>**[SWS\_TS\_14172] Definition of API variable ara::tsync::PdelayResponderMea-**

*Description:* value of the Virtual Local Time of the reference Global Time Tuple used to convert request ReceiptTimestamp and responseOriginTimestamp into Global Time

86 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**8.7.2.1.3 requestReceiptTimestamp**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Symbol:* requestReceiptTimestamp

**8.7.2.1.4 responseOriginTimestamp**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Symbol:* responseOriginTimestamp

*Type:* std::uint64\_t

*Kind:* variable

**surementType::responseOriginTimestamp**

*Type:* std::uint64\_t

*Kind:* variable

d

c

d

c

**surementType::requestReceiptTimestamp**

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::PdelayResponderMeasurementType](#page-84-3)

*Description:* ingress timestamp of Pdelay\_Req converted to Virtual Local Time

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::PdelayResponderMeasurementType](#page-84-3)

*Description:* egress timestamp of Pdelay\_Resp converted to Virtual Local Time

*Syntax:* std::uint64\_t responseOriginTimestamp;

*Syntax:* std::uint64\_t requestReceiptTimestamp;

<span id="page-86-0"></span>**[SWS\_TS\_14170] Definition of API variable ara::tsync::PdelayResponderMea-**

<span id="page-86-1"></span>**[SWS\_TS\_14171] Definition of API variable ara::tsync::PdelayResponderMea-**

87 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-87-2"></span>**[SWS\_TS\_14174] Definition of API variable ara::tsync::PdelayResponderMea-**

<span id="page-87-1"></span>**[SWS\_TS\_00414] Definition of API class ara::tsync::TimeMasterMeasurement**

88 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**8.7.2.1.5 sequenceId**

d

c

**Type**

d

c

**surementType::sequenceId**

*Kind:* variable

*Symbol:* sequenceId *Type:* std::uint16\_t

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Syntax:* std::uint16\_t sequenceId;

*Description:* sequence Id of received Pdelay\_Req frame

<span id="page-87-0"></span>**8.7.3 Struct: TimeMasterMeasurementType**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h" *Scope:* namespace ara::tsync *Symbol:* TimeMasterMeasurementType

*Kind:* struct

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::PdelayResponderMeasurementType](#page-84-3)

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

<span id="page-87-3"></span>*Syntax:* struct TimeMasterMeasurementType final {...}; *Description:* Structure with detailed data for validation of the Time Master .

<span id="page-88-0"></span>**8.7.3.1 Public Member Variables**

**8.7.3.1.1 preciseOriginTimestamp**

**Type::preciseOriginTimestamp**

*Kind:* variable

**8.7.3.1.2 sequenceId**

*Kind:* variable

*Symbol:* sequenceId *Type:* std::uint16\_t

**Type::sequenceId**

d

c

d

c

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Symbol:* preciseOriginTimestamp *Type:* [ara::tsync::Timestamp](#page-93-5)

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Syntax:* std::uint16\_t sequenceId; *Description:* sequence Id of sent Ethernet frame

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::TimeMasterMeasurementType](#page-87-3)

*Syntax:* ara::tsync::Timestamp preciseOriginTimestamp;

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::TimeMasterMeasurementType](#page-87-3)

*Description:* egress timestamp of Sync frame in Global Time

<span id="page-88-1"></span>**[SWS\_TS\_14140] Definition of API variable ara::tsync::TimeMasterMeasurement**

<span id="page-88-2"></span>**[SWS\_TS\_14142] Definition of API variable ara::tsync::TimeMasterMeasurement**

89 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**8.7.3.1.3 syncEgressTimestamp**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Symbol:* syncEgressTimestamp *Type:* std::uint64\_t

*Description:* egress timestamp of Sync frame

<span id="page-89-0"></span>**8.7.4 Struct: TimeSlaveMeasurementType**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h" *Scope:* namespace ara::tsync *Symbol:* TimeSlaveMeasurementType

*Kind:* struct

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::TimeMasterMeasurementType](#page-87-3)

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h"

<span id="page-89-3"></span>*Syntax:* struct TimeSlaveMeasurementType final {...}; *Description:* Structure with detailed data for validation of the Time Slave .

*Syntax:* std::uint64\_t syncEgressTimestamp;

**Type::syncEgressTimestamp**

*Kind:* variable

d

c

d

c

<span id="page-89-2"></span>**[SWS\_TS\_14141] Definition of API variable ara::tsync::TimeMasterMeasurement**

<span id="page-89-1"></span>**[SWS\_TS\_00415] Definition of API class ara::tsync::TimeSlaveMeasurementType**

90 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-90-0"></span>**8.7.4.1 Public Member Variables**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-89-3)

*Description:* correctionField taken from the received Follow\_Up frame

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-89-3)

*Syntax:* std::int64\_t correctionField;

<span id="page-90-1"></span>**[SWS\_TS\_14153] Definition of API variable ara::tsync::TimeSlaveMeasurement**

<span id="page-90-2"></span>**[SWS\_TS\_14155] Definition of API variable ara::tsync::TimeSlaveMeasurement**

91 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**8.7.4.1.1 correctionField**

**Type::correctionField**

*Kind:* variable

**8.7.4.1.2 pDelay**

**Type::pDelay**

*Symbol:* correctionField *Type:* std::int64\_t

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Kind:* variable

*Symbol:* pDelay

*Type:* std::uint32\_t

*Syntax:* std::uint32\_t pDelay; *Description:* currently valid pDelay value

d

c

d

c

**8.7.4.1.3 preciseOriginTimestamp**

**Type::preciseOriginTimestamp**

*Kind:* variable

d

c

d

c

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Symbol:* preciseOriginTimestamp *Type:* [ara::tsync::Timestamp](#page-93-5)

**8.7.4.1.4 referenceGlobalTimestamp**

**Type::referenceGlobalTimestamp** *Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Symbol:* referenceGlobalTimestamp *Type:* [ara::tsync::Timestamp](#page-93-5)

*Description:* SyncLocal Time Tuple (Global Time part) .

*Kind:* variable

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-89-3)

*Syntax:* ara::tsync::Timestamp preciseOriginTimestamp; *Description:* preciseOriginTimestamp taken from the received Follow\_Up frame

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-89-3)

*Syntax:* ara::tsync::Timestamp referenceGlobalTimestamp;

<span id="page-91-0"></span>**[SWS\_TS\_14150] Definition of API variable ara::tsync::TimeSlaveMeasurement**

<span id="page-91-1"></span>**[SWS\_TS\_14151] Definition of API variable ara::tsync::TimeSlaveMeasurement**

92 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**8.7.4.1.5 referenceLocalTimestamp**

*Symbol:* referenceLocalTimestamp

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Syntax:* std::uint16\_t sequenceId; *Description:* sequence Id of received Sync frame

*Type:* std::uint64\_t

**Type::referenceLocalTimestamp** *Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Kind:* variable

**8.7.4.1.6 sequenceId**

*Kind:* variable

*Symbol:* sequenceId *Type:* std::uint16\_t

**Type::sequenceId**

d

c

d

c

<span id="page-92-0"></span>**[SWS\_TS\_14154] Definition of API variable ara::tsync::TimeSlaveMeasurement**

<span id="page-92-1"></span>**[SWS\_TS\_14156] Definition of API variable ara::tsync::TimeSlaveMeasurement**

93 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-89-3)

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-89-3)

*Syntax:* std::uint64\_t referenceLocalTimestamp; *Description:* SyncLocal Time Tuple (Virtual Local Time part) .

**8.7.4.1.7 syncIngressTimestamp**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-0)

*Symbol:* syncIngressTimestamp *Type:* std::uint64\_t

*Header file:* #include "ara/tsync/time\_validation\_measurement\_types.h" *Scope:* [struct ara::tsync::TimeSlaveMeasurementType](#page-89-3)

*Description:* ingress timestamp of Sync frame converted to Virtual Local Time

<span id="page-93-3"></span>**[SWS\_TS\_01251] Definition of API type ara::tsync::Timestamp**

*Syntax:* using Timestamp = std::chrono::time\_point<TimeBase, std::chrono::nanoseconds>; *Description:* Standard timestamp type as alias of a generic time\_point .

94 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Syntax:* std::uint64\_t syncIngressTimestamp;

<span id="page-93-0"></span>**8.8 Header: ara/tsync/timestamp.h**

*Upstream requirements:* [RS\\_AP\\_00130,](#page-15-5) [RS\\_TS\\_00005](#page-15-4)

*Header file:* #include "ara/tsync/timestamp.h" *Scope:* namespace ara::tsync

**Type::syncIngressTimestamp**

*Kind:* variable

<span id="page-93-1"></span>**8.8.1 Non-Member Types**

*Kind:* type alias

<span id="page-93-5"></span>*Symbol:* Timestamp

<span id="page-93-2"></span>**8.8.1.1 Type Alias: Timestamp**

d

c

d

c

<span id="page-93-4"></span>**[SWS\_TS\_14152] Definition of API variable ara::tsync::TimeSlaveMeasurement**

<span id="page-94-0"></span>**8.8.2 Struct: TimeBase**

*Kind:* struct

*Symbol:* TimeBase

<span id="page-94-1"></span>**8.8.2.1 Public Member Types**

**8.8.2.1.1 Type Alias: duration**

*Kind:* type alias

*Symbol:* duration

d

c

d

c

<span id="page-94-2"></span>**[SWS\_TS\_01260] Definition of API class ara::tsync::TimeBase**

not-yet-specified timeBaseResource.

<span id="page-94-3"></span>**[SWS\_TS\_01263] Definition of API type ara::tsync::TimeBase::duration**

*Syntax:* using duration = std::chrono::duration<rep, period>;

*Description:* required type declaration to fulfill the C++ Clock requirements used to measure the time since

95 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-94-4"></span>The class TimeBase is a pseudo-clock that is used as the first template argument to std::chrono::time\_point to indicate that the time point represents local time with respect of a

*Upstream requirements:* [RS\\_AP\\_00130,](#page-15-5) [RS\\_TS\\_00005](#page-15-4)

*Header file:* #include "ara/tsync/timestamp.h" *Forwarding header file:* #include "ara/tsync/tsync\_fwd.h" *Scope:* namespace ara::tsync

*Syntax:* struct TimeBase {...};

*Description:* The class TimeBase is a pseudo-clock.

*Upstream requirements:* [RS\\_AP\\_00130,](#page-15-5) [RS\\_TS\\_00005](#page-15-4)

*Header file:* #include "ara/tsync/timestamp.h" *Scope:* [struct ara::tsync::TimeBase](#page-94-4)

epoch

**8.8.2.1.2 Type Alias: period**

*Kind:* type alias

*Symbol:* period

**8.8.2.1.3 Type Alias: rep**

*Kind:* type alias

*Symbol:* rep

d

c

d

c

<span id="page-95-1"></span>**[SWS\_TS\_01262] Definition of API type ara::tsync::TimeBase::period**

<span id="page-95-0"></span>**[SWS\_TS\_01261] Definition of API type ara::tsync::TimeBase::rep**

*Description:* required type declaration to fulfill the C++ Clock requirements representing the tick period of the

*Description:* required type declaration to fulfill the C++ Clock requirements representing the number of ticks

96 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Upstream requirements:* [RS\\_AP\\_00130,](#page-15-5) [RS\\_TS\\_00005](#page-15-4)

*Header file:* #include "ara/tsync/timestamp.h" *Scope:* [struct ara::tsync::TimeBase](#page-94-4)

*Syntax:* using period = std::nano;

duration

*Upstream requirements:* [RS\\_AP\\_00130,](#page-15-5) [RS\\_TS\\_00005](#page-15-4)

*Header file:* #include "ara/tsync/timestamp.h" *Scope:* [struct ara::tsync::TimeBase](#page-94-4)

*Syntax:* using rep = std::int64\_t;

**8.8.2.1.4 Type Alias: time\_point**

*Kind:* type alias

*Symbol:* time\_point

d

c

d

c

*Upstream requirements:* [RS\\_AP\\_00130,](#page-15-5) [RS\\_TS\\_00005](#page-15-4)

*Header file:* #include "ara/tsync/timestamp.h" *Scope:* [struct ara::tsync::TimeBase](#page-94-4)

*Description:* represents a point in time

<span id="page-96-0"></span>**8.8.2.2 Public Member Variables**

*Upstream requirements:* [RS\\_AP\\_00130,](#page-15-5) [RS\\_TS\\_00005](#page-15-4)

*Syntax:* static constexpr bool is\_steady = false;

*Description:* required constant to fulfill the C++ Clock requirements as steady clock

*Header file:* #include "ara/tsync/timestamp.h" *Scope:* [struct ara::tsync::TimeBase](#page-94-4)

**8.8.2.2.1 is\_steady**

*Kind:* variable

*Symbol:* is\_steady *Type:* bool

<span id="page-96-1"></span>**[SWS\_TS\_01264] Definition of API type ara::tsync::TimeBase::time\_point**

*Syntax:* using time\_point = std::chrono::time\_point<TimeBase>;

<span id="page-96-2"></span>**[SWS\_TS\_01265] Definition of API variable ara::tsync::TimeBase::is\_steady**

97 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

The action cannot be executed, because the connection to time

<span id="page-97-0"></span>**8.9 Header: ara/tsync/tsync\_error\_domain.h**

<span id="page-97-6"></span>**[SWS\_TS\_00901] Definition of API enum ara::tsync::TsyncErrc**

*Upstream requirements:* [RS\\_AP\\_00130,](#page-15-5) [RS\\_AP\\_00122,](#page-15-6) [RS\\_AP\\_00127,](#page-15-7) [RS\\_AP\\_00154](#page-15-8)

*Syntax:* enum class TsyncErrc : ara::core::ErrorDomain::CodeType {...};

kLimitsExceeded= 2 The value exceeds valid value range

<span id="page-97-5"></span>**[SWS\_TS\_00909] Definition of API function ara::tsync::GetTsyncErrorDomain**

*Syntax:* const ara::core::ErrorDomain & GetTsyncErrorDomain () noexcept;

5

98 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Upstream requirements:* [RS\\_AP\\_00120,](#page-15-9) [RS\\_AP\\_00130,](#page-15-5) [RS\\_AP\\_00154](#page-15-8)

*Header file:* #include "ara/tsync/tsync\_error\_domain.h"

*Scope:* namespace ara::tsync

sync daemon is currently lost.

The requested function is not supported

kInvalidUserDataSize= 4 The length of the user data exceeded the limit defined in UserData

<span id="page-97-1"></span>**8.9.1 Non-Member Types**

*Kind:* enumeration

*Symbol:* TsyncErrc

*Header file:* #include "ara/tsync/tsync\_error\_domain.h"

<span id="page-97-7"></span>kDaemonConnection

kFunctionNotSupported=

*Description:* Defines an enumeration class for the Time Synchronization error codes.

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h" *Scope:* namespace ara::tsync

*Underlying type:* ara::core::ErrorDomain::CodeType

<span id="page-97-8"></span>Lost= 1

3

<span id="page-97-3"></span>**8.9.2 Non-Member Functions**

**8.9.2.1.1 GetTsyncErrorDomain**

*Kind:* function

<span id="page-97-4"></span>**8.9.2.1 Other**

d

*Values:*

c

d

<span id="page-97-2"></span>**8.9.1.1 Enumeration: TsyncErrc**

Return a reference to the global TsyncErrorDomain object.

4

*Return value:* const ara::core::Error

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**8.9.2.1.2 MakeErrorCode**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-98-0"></span>**8.9.3 Class: TsyncErrorDomain**

*Kind:* class

c

d

c

d

Domain &

*Header file:* #include "ara/tsync/tsync\_error\_domain.h"

*Parameters (in):* code Error code number.

*Return value:* ara::core::ErrorCode An ErrorCode object.

[AP\\_00150](#page-15-11)

*Header file:* #include "ara/tsync/tsync\_error\_domain.h"

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h" *Scope:* namespace ara::tsync

*Scope:* namespace ara::tsync

*Description:* Creates an instance of ErrorCode.

*Description:* Returns a reference to the global TsyncErrorDomain object.

<span id="page-98-1"></span>**[SWS\_TS\_00910] Definition of API function ara::tsync::MakeErrorCode** *Upstream requirements:* [RS\\_AP\\_00120,](#page-15-9) [RS\\_AP\\_00121,](#page-15-10) [RS\\_AP\\_00130,](#page-15-5) [RS\\_AP\\_00154](#page-15-8)

*Syntax:* ara::core::ErrorCode MakeErrorCode [\(ara::tsync::TsyncErrc](#page-97-7) code,

<span id="page-98-2"></span>**[SWS\_TS\_00904] Definition of API class ara::tsync::TsyncErrorDomain**

*Upstream requirements:* [RS\\_AP\\_00130,](#page-15-5) [RS\\_AP\\_00122,](#page-15-6) [RS\\_AP\\_00127,](#page-15-7) [RS\\_AP\\_00154,](#page-15-8) [RS\\_-](#page-15-11)

5

99 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

ara::core::ErrorDomain::SupportDataType data) noexcept;

data Vendor defined data associated with the error.

<span id="page-99-3"></span>4

*Syntax:* class TsyncErrorDomain final : public ara::core::ErrorDomain {...};

<span id="page-99-1"></span>**[SWS\_TS\_01266] Definition of API type ara::tsync::TsyncErrorDomain::Errc**

<span id="page-99-2"></span>**[SWS\_TS\_01267] Definition of API type ara::tsync::TsyncErrorDo-**

100 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Unique ID:* As per [ara::tsync::TsyncErrorDomain](#page-99-3) in [SWS\_CORE\_90023] *Description:* Defines a class representing the Time Synchronization error domain.

*Symbol:* TsyncErrorDomain *Base class:* ara::core::ErrorDomain

<span id="page-99-0"></span>**8.9.3.1 Public Member Types**

*Upstream requirements:* [RS\\_AP\\_00120,](#page-15-9) [RS\\_AP\\_00130](#page-15-5)

*Header file:* #include "ara/tsync/tsync\_error\_domain.h" *Scope:* [class ara::tsync::TsyncErrorDomain](#page-99-3)

*Description:* Alias for the error code value enumeration

*Upstream requirements:* [RS\\_AP\\_00120,](#page-15-9) [RS\\_AP\\_00130](#page-15-5)

*Header file:* #include "ara/tsync/tsync\_error\_domain.h" *Scope:* [class ara::tsync::TsyncErrorDomain](#page-99-3)

*Syntax:* using Exception = TsyncException;

*Description:* Alias for the exception base class

*Syntax:* using Errc = TsyncErrc;

**8.9.3.1.2 Type Alias: Exception**

**8.9.3.1.1 Type Alias: Errc**

*Kind:* type alias

*Symbol:* Errc

**main::Exception**

*Kind:* type alias

*Symbol:* Exception

c

d

c

d

c

<span id="page-100-0"></span>**8.9.3.2 Public Member Functions**

**8.9.3.2.1.1 Default Constructor**

**main::TsyncErrorDomain**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**8.9.3.2.2 Member Functions**

**8.9.3.2.2.1 Message**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**main::Message**

d

c

d

c

**8.9.3.2.1 Special Member Functions**

*Upstream requirements:* [RS\\_AP\\_00120,](#page-15-9) [RS\\_AP\\_00130](#page-15-5)

*Header file:* #include "ara/tsync/tsync\_error\_domain.h" *Scope:* [class ara::tsync::TsyncErrorDomain](#page-99-3) *Syntax:* TsyncErrorDomain () noexcept;

*Description:* Constructs a new TsyncErrorDomain object.

<span id="page-100-1"></span>**[SWS\_TS\_00905] Definition of API function ara::tsync::TsyncErrorDo-**

<span id="page-100-2"></span>**[SWS\_TS\_00907] Definition of API function ara::tsync::TsyncErrorDo-**

*Syntax:* const char \* Message (CodeType errorCode) const noexcept override;

101 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Return value:* const char \* The message associated with the error code.

*Upstream requirements:* [RS\\_AP\\_00120,](#page-15-9) [RS\\_AP\\_00121,](#page-15-10) [RS\\_AP\\_00130](#page-15-5)

*Header file:* #include "ara/tsync/tsync\_error\_domain.h" *Scope:* [class ara::tsync::TsyncErrorDomain](#page-99-3)

*Parameters (in):* errorCode The error code number.

*Description:* Returns the message associated with errorCode.

<span id="page-101-0"></span>**[SWS\_TS\_00906] Definition of API function ara::tsync::TsyncErrorDo-**

<span id="page-101-1"></span>**[SWS\_TS\_00908] Definition of API function ara::tsync::TsyncErrorDo-**

*Syntax:* void ThrowAsException (const ara::core::ErrorCode &errorCode) const

*Description:* Creates a new instance of TsyncException from errorCode and throws it as a C++ exception. As

102 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

exceptions are disabled in the compiler toolchain.

per SWS\_CORE\_10304 this function does not participate in overload resolution when C++

**8.9.3.2.2.2 Name**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**8.9.3.2.2.3 ThrowAsException**

**main::ThrowAsException**

*Kind:* function

*Return value:* None

*Exception Safety:* not exception safe *Thread Safety:* thread-safe

*Upstream requirements:* [RS\\_AP\\_00120,](#page-15-9) [RS\\_AP\\_00130](#page-15-5)

*Header file:* #include "ara/tsync/tsync\_error\_domain.h" *Scope:* [class ara::tsync::TsyncErrorDomain](#page-99-3)

*Return value:* const char \* "Tsync"

*Syntax:* const char \* Name () const noexcept override;

*Description:* Returns a string constant associated with TsyncErrorDomain.

*Upstream requirements:* [RS\\_AP\\_00120,](#page-15-9) [RS\\_AP\\_00121,](#page-15-10) [RS\\_AP\\_00130](#page-15-5)

noexcept(false) override;

*Header file:* #include "ara/tsync/tsync\_error\_domain.h" *Scope:* [class ara::tsync::TsyncErrorDomain](#page-99-3)

*Parameters (in):* errorCode The error to throw.

**main::Name**

d

c

d

c

<span id="page-102-0"></span>**8.9.4 Class: TsyncException**

*Kind:* class

*Symbol:* TsyncException *Base class:* ara::core::Exception

<span id="page-102-1"></span>**8.9.4.1 Public Member Functions**

**8.9.4.1.1 Constructors**

**Exception**

d

c

**8.9.4.1.1.1 TsyncException**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

d

c

<span id="page-102-3"></span>**[SWS\_TS\_00902] Definition of API class ara::tsync::TsyncException**

*Syntax:* class TsyncException : public ara::core::Exception {...}; *Description:* Defines a class for exceptions to be thrown by the Time Synchronization.

<span id="page-102-4"></span>[AP\\_00150](#page-15-11)

*Header file:* #include "ara/tsync/tsync\_error\_domain.h"

*Forwarding header file:* #include "ara/tsync/tsync\_fwd.h" *Scope:* namespace ara::tsync

*Upstream requirements:* [RS\\_AP\\_00130,](#page-15-5) [RS\\_AP\\_00122,](#page-15-6) [RS\\_AP\\_00127,](#page-15-7) [RS\\_AP\\_00154,](#page-15-8) [RS\\_-](#page-15-11)

<span id="page-102-2"></span>**[SWS\_TS\_00903] Definition of API function ara::tsync::TsyncException::Tsync**

*Syntax:* explicit TsyncException (ara::core::ErrorCode errorCode) noexcept;

103 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Upstream requirements:* [RS\\_AP\\_00120,](#page-15-9) [RS\\_AP\\_00121,](#page-15-10) [RS\\_AP\\_00130](#page-15-5)

*Description:* Constructs a new TsyncException object containing an error code.

*Header file:* #include "ara/tsync/tsync\_error\_domain.h" *Scope:* [class ara::tsync::TsyncException](#page-102-4)

*Parameters (in):* errorCode The error code.

<span id="page-103-0"></span>**9 Service Interfaces**

This functional cluster does not define any provided or required service interfaces.

104 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

The configuration model of this functional cluster is defined in [\[11\]](#page-10-13). This chapter defines the default values for attributes and semantic constraints for elements specified in [\[11\]](#page-10-13)

This functional cluster does not define any default values for attributes specified in

<span id="page-104-3"></span>**[SWS\_TS\_CONSTR\_00001] Configurable Namespace for TimeSynchronization** dConfigurable Namespace for TimeSynchronization [AbstractSynchronizedTime-](#page-105-1)

105 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

that are part of the configuration model of this functional cluster.

<span id="page-104-0"></span>**10 Configuration**

<span id="page-104-1"></span>**10.1 Default Values**

<span id="page-104-2"></span>**10.2 Semantic Constraints**

[BaseInterface](#page-105-1).[namespace](#page-108-1) shall never exist.c

[\[11\]](#page-10-13).

<span id="page-105-0"></span>**A Mentioned Manifest Elements**

*Class AbstractSynchronizedTimeBaseInterface* (abstract)

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::SystemTemplate::GlobalTime *Note* This represents the ability to define a global time domain.

*Attribute Type Mult. Kind Note*

GlobalTimeCorrection

AbstractGlobalTime DomainProps

Props

**Tags:** atp.recommendedPackage=GlobalTimeDomains

<span id="page-105-1"></span>Synchronization.

This chapter is generated.

*Aggregated by* ARPackage.element

*Class* **GlobalTimeDomain**

*Aggregated by* ARPackage.element

globalTime CorrectionProps

globalTime Domain Property

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Subclasses* [SynchronizedTimeBaseConsumerInterface,](#page-109-3) [SynchronizedTimeBaseProviderInterface](#page-109-4)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This meta-class provides the abstract ability to define a PortInterface for the interaction with Time

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-107-4)*, *Referrable*

<span id="page-105-2"></span>**Table A.1: AbstractSynchronizedTimeBaseInterface**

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

5

106 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

the network messages sent on behalf of global time

GlobalTimeDomain to actively update the global time information as it is routed from one GlobalTimeDomain to

atp.Splitkey=gateway.shortName, gateway.variation

atp.Splitkey=globalTimeDomainProperty, globalTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

DomainProperty.variationPoint.shortLabel

vh.latestBindingTime=postBuild

0..1 aggr Defintion of attributes for rate and offset correction.

0..1 aggr Additional properties of the GlobalTimeDomain.

vh.latestBindingTime=postBuild

Domain. A GlobalTimeDomain may have no GlobalTime Domain.master, e.g. when it gets its time from a GPS

atp.Splitkey=globalTimeMaster.shortName, globalTime

Domains where one global time domain can declare one or more other global time domains as its subDomains.

atp.Splitkey=globalTimeSubDomain.globalTimeDomain, globalTimeSubDomain.variationPoint.shortLabel

Integrity Check Value (ICV) calculation and verification.

atp.Splitkey=icvSecureComProps.secOcSecureCom Props, icvSecureComProps.variationPoint.shortLabel

between local time and fallback time of the time base in

time information from a GlobalTimeMaster to a the

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

0..1 ref Reference to a SecureComProps definition to be used for the Integrity Check Value (ICV) calculation and

**Stereotypes:** atpSplitable; atpVariation

0..1 aggr Defines the numerical identification of a GlobalTime sub

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

Triggering.variationPoint.shortLabel vh.latestBindingTime=postBuild

atp.Splitkey=pduTriggering.pduTriggering, pdu

TimeDomain. A GlobalTimeDomain may have no Global TimeDomain.slaves, e.g. when it propagates its time

atp.Splitkey=slave.shortName, slave.variationPoint.short

the time synchronization gets lost in the scope of the time

vh.latestBindingTime=postBuild

associated GlobalTimeSlaves.

directly to sub domains.

Master.variationPoint.shortLabel vh.latestBindingTime=postBuild

vh.latestBindingTime=postBuild

4

[GlobalTimeMaster](#page-107-5) 0..1 aggr This represents the single master of a GlobalTime

receiver.

**Tags:**

[GlobalTimeDomain](#page-105-2) \* ref By this means it is possible to create a hierarchy of sub

**Tags:**

PositiveInteger 0..1 attr This attribute defines the Id of the Freshness Value for the

verification.

**Tags:**

TimeValue 0..1 attr This attribute defines the maximum allowed difference

seconds.

domain.

**Tags:**

**Tags:**

Label

TimeValue 0..1 attr This attribute describes the timeout for the situation that

domain.

**Table A.2: GlobalTimeDomain**

107 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

pduTriggering PduTriggering 0..1 ref This PduTriggering will be taken to transmit the global

<span id="page-106-2"></span>slave [GlobalTimeSlave](#page-107-6) \* aggr This represents the collections of slaves of the Global

*Class* **GlobalTimeDomain**

SecOcSecureCom

NetworkSegment Identification

Props

<span id="page-106-1"></span>globalTime Master

globalTimeSub Domain

icvFreshness ValueId

icvSecureCom Props

maxProgression Mismatch Threshold

network SegmentId

<span id="page-106-0"></span>syncLoss Timeout

<span id="page-107-5"></span>0..1 ref The GlobalTimeMaster is bound to the Communication

message and the next periodic message.

as the root of global time information.

0..1 ref The GlobalTimeSlave is bound to the Communication

received Global Time Base value.

received Global Time Base value.

Base is considered healed.

between the current Local Time Base value and a newly

where the time difference to the previous received value has to remain within the bounds of timeLeapFuture Threshold and timeLeapPastThreshold until that Time

between the current Local Time Base value and a newly

Connector.

Boolean 0..1 attr If set to TRUE, the GlobalTimeMaster is supposed to act

Connector.

<span id="page-107-2"></span>PositiveInteger 0..1 attr Defines the required number of updates to the Time Base

TimeValue 0..1 attr Defines the maximum allowed positive difference

TimeValue 0..1 attr Defines the maximum allowed negative difference

<span id="page-107-4"></span>**Table A.4: GlobalTimeSlave**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

5

108 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

TimeValue 0..1 attr Defines the minimum time between an "immediate"

*Class GlobalTimeMaster* (abstract)

communication Connector

<span id="page-107-3"></span>isSystemWide GlobalTime Master

communication Connector

<span id="page-107-0"></span>timeLeapFuture Threshold

followUp TimeoutValue

timeLeap HealingCounter

<span id="page-107-1"></span>timeLeapPast Threshold

immediate ResumeTime

*Aggregated by* [GlobalTimeDomain.](#page-105-2)[globalTimeMaster](#page-106-1)

Communication Connector

*Class GlobalTimeSlave* (abstract)

*Aggregated by* [GlobalTimeDomain.](#page-105-2)[slave](#page-106-2)

*Class PortInterface* (abstract)

Communication Connector

*Package* M2::AUTOSARTemplates::SystemTemplate::GlobalTime *Note* This represents the generic concept of a global time master. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::GlobalTime *Note* This represents the generic concept of a global time slave. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Subclasses* GlobalTimeCanMaster, GlobalTimeEthMaster, GlobalTimeFrMaster, UserDefinedGlobalTimeMaster

syncPeriod TimeValue 0..1 attr This represents the period. Unit: seconds

*Subclasses* GlobalTimeCanSlave, GlobalTimeEthSlave, GlobalTimeFrSlave, UserDefinedGlobalTimeSlave

TimeValue 0..1 attr Rx timeout for the follow-up message.

<span id="page-107-6"></span>**Table A.3: GlobalTimeMaster**

of a hierarchical namespace applicable for the generation of code artifacts out of the definition of a ServiceInterface.

4

<span id="page-108-0"></span>**Table A.5: PortInterface**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

**Table A.6: PortPrototype**

109 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

*CryptoInterface*, *DataInterface*, *DiagnosticPortInterface*, FirewallStateSwitchInterface, *IdsmAbstractPort Interface*, LogAndTraceInterface, ModeSwitchInterface, NetworkManagementPortInterface, *Persistency Interface*, *PlatformHealthManagementInterface*, ServiceInterface, *StateManagementPortInterface*,

<span id="page-108-1"></span>SymbolProps \* aggr This represents the SymbolProps used for the definition

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

qualification of the semantics of a PortPrototype.

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=namespace.shortName

*Subclasses AbstractRawDataStreamInterface*, *[AbstractSynchronizedTimeBaseInterface](#page-105-1)*, ClientServerInterface,

*Class PortInterface* (abstract)

*Aggregated by* ARPackage.element

*Class PortPrototype* (abstract)

existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

Annotation

IoHwAbstractionServer

namespace (ordered)

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

portPrototype Props

senderReceiver Annotation

triggerPort Annotation TriggerInterface

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*Class* **SynchronizedTimeBaseConsumerInterface**

<span id="page-109-3"></span>Synchronization Consumer.

*[PortInterface](#page-107-4)*, *Referrable*

*Class* **SynchronizedTimeBaseProviderInterface**

Synchronization Provider.

*[PortInterface](#page-107-4)*, *Referrable*

*Class* **TimeBaseProviderToPersistencyMapping**

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note* – – – – –

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

Element

Provider

<span id="page-109-2"></span>cyclicBackup Interval

persistency Deployment Element

<span id="page-109-1"></span>timeBase Provider

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Note* This meta-class provides the ability to define a PortInterface for the interaction with a Time

**Tags:** atp.recommendedPackage=TimeSynchronizationInterfaces

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::TimeSync

**Tags:** atp.recommendedPackage=FCInteractions

*Element*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

PersistencyDeployment

SynchronizedTimeBase

*Note* This meta-class represents the ability to define a mapping between a TimeBaseProvider and a

*Note* This meta-class provides the ability to define a PortInterface for the interaction with a Time

*Base ARElement*, *ARObject*, *[AbstractSynchronizedTimeBaseInterface](#page-105-1)*, *AtpBlueprint*, *AtpBlueprintable*, *Atp*

<span id="page-109-4"></span>**Table A.7: SynchronizedTimeBaseConsumerInterface**

*Base ARElement*, *ARObject*, *[AbstractSynchronizedTimeBaseInterface](#page-105-1)*, *AtpBlueprint*, *AtpBlueprintable*, *Atp*

**Table A.8: SynchronizedTimeBaseProviderInterface**

PersistencyDeploymentElement for the purpose of storing and retrieving the time value.

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDeployment*

TimeValue 0..1 attr Time interval in seconds to store the time base value

retrieved from.

Provider.

<span id="page-109-0"></span>periodically to persistence.

0..1 ref This reference represents the PersistencyDeployment

0..1 ref This reference represents the mapped TimeBase

Element where the time value shall be stored in and

*Base ARElement*, *ARObject*, *CollectableElement*, *FunctionalClusterInteractsWithFunctionalClusterMapping*,

**Table A.9: TimeBaseProviderToPersistencyMapping**

110 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Classifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*,

*Classifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*,

**Tags:** atp.recommendedPackage=TimeSynchronizationInterfaces

can be set by means of the method setRateCorrection(). false: rate correction cannot be set by method setRate

true: rate correction can be set by method setRate

correction cancels out the rate and time deviation. Unit:

this value will be corrected by a linear reduction over a defined timespan. Values equal and greater than this value will be corrected by immediately setting the correct

time and rate in form of a jump. Unit: seconds.

value of the rate deviation value [unit: ppm].

by a AbstractSynchronizedTimeBaseInterface. **InstanceRef implemented by:** PPortPrototypeIn

by a AbstractSynchronizedTimeBaseInterface. **InstanceRef implemented by:** RPortPrototypeIn

*Class* **TimeSyncCorrection**

*Base ARObject*

allowProvider RateCorrection

offsetCorrection AdaptionInterval

offsetCorrection JumpThreshold

providerRate DeviationMax

rateCorrections

<span id="page-110-1"></span>Measurement Duration

rateDeviation Measurement Duration

timeBase Resource

timeSyncPPort Prototype

timeSyncRPort Prototype

Per

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::TimeSync *Note* This meta-class represents the attributes used for the correction of time synchronization.

<span id="page-110-4"></span><span id="page-110-0"></span>Boolean 0..1 attr Defines whether the rate correction value of a Time Base

Correction().

Correction().

seconds.

<span id="page-110-2"></span>TimeValue 0..1 attr Threshold for the correction method. Deviations below

PositiveInteger 0..1 attr This attribute describes the maximum allowed absolute

TimeValue 0..1 attr Time span used to calculate the rate deviation. Unit: seconds.

**Table A.10: TimeSyncCorrection**

*Note* This meta-class provides the ability to map a PortPrototype typed by a AbstractSynchronizedTimeBase

**Tags:** atp.recommendedPackage=TimeSyncPortPrototypeToTimeBaseMappings *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

process Process 0..1 ref Reference to the context Process this mapping applies to.

**Table A.11: TimeSyncPortPrototypeToTimeBaseMapping**

111 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

TimeBaseResource 0..1 ref Reference to the mapped TimeBaseResource.

PPortPrototype 0..1 iref Instance reference to the mapped PPortPrototype typed

RPortPrototype 0..1 iref Instance reference to the mapped RPortPrototype typed

ExecutableInstanceRef

ExecutableInstanceRef

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::TimeSync

Interface to a TimeBaseResource in the context of a Process.

PositiveInteger 0..1 attr Number of simultaneous rate measurements to determine

<span id="page-110-5"></span>the current rate deviation.

<span id="page-110-3"></span>TimeValue 0..1 attr Defines the interval during which the adaptive rate

*Aggregated by* SynchronizedTimeBaseProvider.timeSyncCorrection *Attribute Type Mult. Kind Note*

*Class* **TimeSyncPortPrototypeToTimeBaseMapping**

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

<span id="page-111-0"></span>**B Demands and constraints on Base Software**

This functional cluster defines no demands or constraints for the Base Software on which the AUTOSAR Adaptive Platform is running on (usually a POSIX-compatible

112 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**(normative)**

operating system).

<span id="page-112-0"></span>**C Interfaces to other Functional Clusters (informative)**

This chapter provides a reference of the Platform Extension Interfaces defined by this functional cluster. Platform Extension Interfaces are intended to be used/provided by an OEM or Integrator to extend the functionality of the AUTOSAR Adaptive Platform.

*Description:* A freshness value container to hold the length of freshness value in bits and the freshness value

<span id="page-112-5"></span>**[SWS\_TS\_14195] Definition of API variable apext::tsync::FVContainer::length**

5

113 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-112-4"></span>**[SWS\_TS\_14194] Definition of API class apext::tsync::FVContainer**

<span id="page-112-1"></span>**C.1 Header: apext/tsync/fvm.h**

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Header file:* #include "apext/tsync/fvm.h" *Forwarding header file:* #include "apext/tsync/tsync\_fwd.h" *Scope:* namespace apext::tsync

*Syntax:* struct FVContainer {...};

<span id="page-112-6"></span>itself as vector.

<span id="page-112-2"></span>**C.1.1 Struct: FVContainer**

*Kind:* struct

*Symbol:* FVContainer

<span id="page-112-3"></span>**C.1.1.1 Public Member Variables**

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Header file:* #include "apext/tsync/fvm.h"

*Syntax:* std::uint64\_t length;

*Scope:* [struct apext::tsync::FVContainer](#page-112-6)

*Kind:* variable

*Symbol:* length

*Type:* std::uint64\_t

**C.1.1.1.1 length**

d

c

d

4

<span id="page-113-1"></span>**[SWS\_TS\_14196] Definition of API variable apext::tsync::FVContainer::value**

*Description:* Vector of bytes containing the freshness value. Depending on whether the container is used as

114 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

an input or returning value by the method it will contain either the full freshness or truncated

*Description:* Length in bits of the freshness value passed in [apext::tsync::FVContainer](#page-112-6).

c

d

c

d

c

**C.1.1.1.2 value**

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Header file:* #include "apext/tsync/fvm.h"

*Scope:* [struct apext::tsync::FVContainer](#page-112-6)

*Type:* ara::core::Vector< std::uint8\_t > *Syntax:* ara::core::Vector<std::uint8\_t> value;

<span id="page-113-2"></span>**[SWS\_TS\_14197] Definition of API class apext::tsync::FVM**

*Description:* A freshness value management interface for ara::tsync.

values.

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Header file:* #include "apext/tsync/fvm.h" *Forwarding header file:* #include "apext/tsync/tsync\_fwd.h" *Scope:* namespace apext::tsync

*Syntax:* class FVM {...};

*Kind:* variable

*Symbol:* value

<span id="page-113-0"></span>**C.1.2 Class: FVM**

*Kind:* class

<span id="page-113-3"></span>*Symbol:* FVM

<span id="page-114-0"></span>**C.1.2.1 Public Member Functions**

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Header file:* #include "apext/tsync/fvm.h" *Scope:* [class apext::tsync::FVM](#page-113-3)

Value

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**C.1.2.1.1.2 GetTxFreshness**

*Kind:* function

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Header file:* #include "apext/tsync/fvm.h" *Scope:* [class apext::tsync::FVM](#page-113-3)

TruncatedFreshness

FVContainer >

*Errors:* FvmErrc::kFVNot rollback\_semantics

<span id="page-114-1"></span>**[SWS\_TS\_14198] Definition of API function apext::tsync::FVM::GetRxFreshness**

FreshnessValueID, const [FVContainer](#page-112-6) &TruncatedFreshnessValue,

received Secured message.

AuthVerifyAttempts the number of authentication verify attempts of this message since

<span id="page-114-3"></span>the [apext::tsync::FVContainer](#page-112-6) with the values from the

an ara::core::Result containing a ara::core::Result:: value\_type containing a [apext::tsync::FVContainer](#page-112-6) that holds the freshness value to be used for the calculation of the

the last reception. The value is 0 for the first attempt and incremented on every unsuccessful verification attempt.

authenticator by TimeSync, or recoverable error.

*Syntax:* ara::core::Result< [FVContainer](#page-112-6) > GetRxFreshness (std::uint16\_t

std::uint16\_t AuthVerifyAttempts) noexcept; FreshnessValueID the identifier of the freshness value.

Available the Freshness Value is not available.

<span id="page-114-2"></span>**[SWS\_TS\_14199] Definition of API function apext::tsync::FVM::GetTxFreshness**

5

115 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Description:* Used by TimeSync to obtain the current freshness value for received messages.

**C.1.2.1.1 Member Functions**

**C.1.2.1.1.1 GetRxFreshness**

*Kind:* function

*Parameters (in):*

d

c

d

an ara::core::Result containing a ara::core::Result:: value\_type containing a [apext::tsync::FVContainer](#page-112-6) that holds the freshness value to be used for the calculation of the

<span id="page-115-1"></span>value\_type containing a void, kFVInitializeFailed otherwise.

authenticator by TimeSync, or recoverable error.

<span id="page-115-2"></span>4

Available the Freshness Value is not available.

*Description:* Used by TimeSync to obtain the current freshness value for transmitted messages.

<span id="page-115-0"></span>**[SWS\_TS\_14200] Definition of API function apext::tsync::FVM::Initialize**

*Return value:* ara::core::Result< void > an ara::core::Result containing a ara::core::Result::

116 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Syntax:* ara::core::Result< void > Initialize () noexcept;

Failed Initialization fails

*Errors:* FvmErrc::kFVInitialize rollback\_semantics

*Syntax:* ara::core::Result< [FVContainer](#page-112-6) > GetTxFreshness (std::uint16\_t

FreshnessValueID) noexcept; *Parameters (in):* FreshnessValueID the identifier of the freshness value.

FVContainer >

*Errors:* FvmErrc::kFVNot rollback\_semantics

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**C.1.2.1.1.3 Initialize**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Description:* Initializes FVM

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Header file:* #include "apext/tsync/fvm.h" *Scope:* [class apext::tsync::FVM](#page-113-3)

c

d

c

<span id="page-116-0"></span>**C.2 Header: apext/tsync/fvm\_error\_domain.h**

<span id="page-116-5"></span>**[SWS\_TS\_14202] Definition of API enum apext::tsync::FvmErrc**

*Syntax:* enum class FvmErrc : ara::core::ErrorDomain::CodeType {...};

*Values:* kFVNotAvailable= 1 Recoverable Error meaning the Freshness Value is not available.

<span id="page-116-6"></span>**[SWS\_TS\_14212] Definition of API function apext::tsync::GetFvmErrorDomain**

*Syntax:* constexpr const ara::core::ErrorDomain & GetFvmErrorDomain ()

object.

5

117 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

not be used. *Description:* The enumeration class defines the error codes for the [apext::tsync::FvmErrorDomain](#page-117-3).

<span id="page-116-7"></span>kFVInitializeFailed= 2 Unrecoverable Error meaning the Freshness Value Manager could

A reference to the global [apext::tsync::FvmErrorDomain](#page-117-3)

<span id="page-116-1"></span>**C.2.1 Non-Member Types**

d

c

d

<span id="page-116-2"></span>**C.2.1.1 Enumeration: FvmErrc**

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Header file:* #include "apext/tsync/fvm\_error\_domain.h"

*Forwarding header file:* #include "apext/tsync/tsync\_fwd.h" *Scope:* namespace apext::tsync

*Underlying type:* ara::core::ErrorDomain::CodeType

*Kind:* enumeration

*Symbol:* FvmErrc

<span id="page-116-3"></span>**C.2.2 Non-Member Functions**

**C.2.2.1.1 GetFvmErrorDomain**

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Scope:* namespace apext::tsync

*Return value:* const ara::core::Error

*Exception Safety:* exception safe

*Header file:* #include "apext/tsync/fvm\_error\_domain.h"

noexcept;

Domain &

*Kind:* function

<span id="page-116-4"></span>**C.2.2.1 Other**

4

*Description:* Returns a reference to the global [apext::tsync::FvmErrorDomain](#page-117-3) object.

<span id="page-117-2"></span>**[SWS\_TS\_14213] Definition of API function apext::tsync::MakeErrorCode**

*Syntax:* constexpr ara::core::ErrorCode MakeErrorCode [\(FvmErrc](#page-116-7) code,

<span id="page-117-1"></span>**[SWS\_TS\_14205] Definition of API class apext::tsync::FvmErrorDomain**

*Syntax:* class FvmErrorDomain : public ara::core::ErrorDomain {...};

118 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Description:* Defines a class representing the Freshness Value Manager error domain.

*Return value:* ara::core::ErrorCode An ara::core::ErrorCode object.

ara::core::ErrorDomain::SupportDataType data) noexcept;

data Vendor defined data associated with the error.

*Thread Safety:* thread-safe

**C.2.2.1.2 MakeErrorCode**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-117-0"></span>**C.2.3 Class: FvmErrorDomain**

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

<span id="page-117-3"></span>*Symbol:* FvmErrorDomain *Base class:* ara::core::ErrorDomain

*Header file:* #include "apext/tsync/fvm\_error\_domain.h"

*Forwarding header file:* #include "apext/tsync/tsync\_fwd.h" *Scope:* namespace apext::tsync

*Kind:* class

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Scope:* namespace apext::tsync

*Header file:* #include "apext/tsync/fvm\_error\_domain.h"

*Parameters (in):* code The error to throw.

*Description:* Creates an instance of ara::core::ErrorCode.

c

d

c

d

c

<span id="page-118-0"></span>**C.2.3.1 Public Member Types**

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Syntax:* using Errc = FvmErrc;

**C.2.3.1.2 Type Alias: Exception**

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Kind:* type alias

*Symbol:* Exception

*Header file:* #include "apext/tsync/fvm\_error\_domain.h" *Scope:* [class apext::tsync::FvmErrorDomain](#page-117-3)

*Description:* Alias for the error code value enumeration.

*Header file:* #include "apext/tsync/fvm\_error\_domain.h" *Scope:* [class apext::tsync::FvmErrorDomain](#page-117-3)

*Syntax:* using Exception = FvmException; *Description:* Alias for the exception base class.

<span id="page-118-1"></span>**[SWS\_TS\_14206] Definition of API type apext::tsync::FvmErrorDomain::Errc**

<span id="page-118-2"></span>**[SWS\_TS\_14207] Definition of API type apext::tsync::FvmErrorDo-**

119 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**C.2.3.1.1 Type Alias: Errc**

*Kind:* type alias

*Symbol:* Errc

**main::Exception**

d

c

d

c

<span id="page-119-0"></span>**C.2.3.2 Public Member Functions**

**C.2.3.2.1.1 Default Constructor**

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Header file:* #include "apext/tsync/fvm\_error\_domain.h" *Scope:* [class apext::tsync::FvmErrorDomain](#page-117-3) *Syntax:* constexpr FvmErrorDomain () noexcept;

*Description:* Constructs a new [apext::tsync::FvmErrorDomain](#page-117-3) object.

*Kind:* function

**C.2.3.2.1.2 Destructor**

**main::~FvmErrorDomain**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Header file:* #include "apext/tsync/fvm\_error\_domain.h" *Scope:* [class apext::tsync::FvmErrorDomain](#page-117-3)

*Syntax:* virtual ~FvmErrorDomain () noexcept=default;

*Description:* Destructor of [apext::tsync::FvmErrorDomain](#page-117-3).

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**ErrorDomain**

d

c

d

c

**C.2.3.2.1 Special Member Functions**

<span id="page-119-2"></span>**[SWS\_TS\_14208] Definition of API function apext::tsync::FvmErrorDomain::Fvm**

<span id="page-119-1"></span>**[SWS\_TS\_14201] Definition of API function apext::tsync::FvmErrorDo-**

120 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

<span id="page-120-1"></span>**[SWS\_TS\_14210] Definition of API function apext::tsync::FvmErrorDo-**

*Syntax:* const char \* Message (CodeType errorCode) const noexcept override;

<span id="page-120-0"></span>**[SWS\_TS\_14209] Definition of API function apext::tsync::FvmErrorDo-**

*Return value:* const char \* The message associated with the [errorCode](#page-121-3).

**C.2.3.2.2 Member Functions**

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Header file:* #include "apext/tsync/fvm\_error\_domain.h" *Scope:* [class apext::tsync::FvmErrorDomain](#page-117-3)

*Parameters (in):* errorCode The error code number.

*Description:* Returns the message associated with the [errorCode](#page-121-3).

**C.2.3.2.2.1 Message**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Header file:* #include "apext/tsync/fvm\_error\_domain.h" *Scope:* [class apext::tsync::FvmErrorDomain](#page-117-3)

*Return value:* const char \* "Fvm"

*Syntax:* const char \* Name () const noexcept override;

*Description:* Returns a string constant associated with the [apext::tsync::FvmErrorDomain](#page-117-3).

121 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

**C.2.3.2.2.2 Name**

**main::Name**

**main::Message**

d

c

d

c

<span id="page-121-2"></span>**[SWS\_TS\_14211] Definition of API function apext::tsync::FvmErrorDo-**

*Syntax:* void ThrowAsException (const ara::core::ErrorCode &errorCode) const

*Description:* Creates a new instance of [apext::tsync::FvmException](#page-121-4) from [errorCode](#page-121-3) and throws it.

exceptions are disabled in the compiler toolchain.

<span id="page-121-1"></span>**[SWS\_TS\_14203] Definition of API class apext::tsync::FvmException**

*Syntax:* class FvmException : public ara::core::Exception {...}; *Description:* Defines a class for exceptions to be thrown by the Freshness Value Manager.

122 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

As per [SWS\_CORE\_10304], this function does not participate in overload resolution when C++

**C.2.3.2.2.3 ThrowAsException**

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Header file:* #include "apext/tsync/fvm\_error\_domain.h" *Scope:* [class apext::tsync::FvmErrorDomain](#page-117-3)

*Parameters (in):* errorCode The error to throw.

<span id="page-121-3"></span>noexcept(false) override;

**main::ThrowAsException**

*Kind:* function

*Return value:* None

*Exception Safety:* not exception safe *Thread Safety:* thread-safe

<span id="page-121-0"></span>**C.2.4 Class: FvmException**

*Kind:* class

<span id="page-121-4"></span>*Symbol:* FvmException *Base class:* ara::core::Exception

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Header file:* #include "apext/tsync/fvm\_error\_domain.h"

*Forwarding header file:* #include "apext/tsync/tsync\_fwd.h" *Scope:* namespace apext::tsync

d

c

d

c

<span id="page-122-0"></span>**C.2.4.1 Public Member Functions**

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-0)

*Header file:* #include "apext/tsync/fvm\_error\_domain.h" *Scope:* [class apext::tsync::FvmException](#page-121-4)

*Parameters (in):* errorCode The error code.

<span id="page-122-1"></span>**[SWS\_TS\_14204] Definition of API function apext::tsync::FvmException::FvmEx-**

*Syntax:* explicit FvmException (ara::core::ErrorCode errorCode) noexcept;

*Description:* Constructs a new [apext::tsync::FvmException](#page-121-4) object containing an error code.

123 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**C.2.4.1.1 Constructors**

**ception**

d

c

**C.2.4.1.1.1 FvmException**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-123-1"></span>**D.1 Change History of this document according to AUTOSAR Re-**

[\[SWS\\_TS\\_00903\]](#page-102-2) Definition of API function ara::tsync::TsyncException::TsyncException

[\[SWS\\_TS\\_00906\]](#page-101-0) Definition of API function ara::tsync::TsyncErrorDomain::Name [\[SWS\\_TS\\_00907\]](#page-100-2) Definition of API function ara::tsync::TsyncErrorDomain::Message

[\[SWS\\_TS\\_00909\]](#page-97-5) Definition of API function ara::tsync::GetTsyncErrorDomain

Status::SynchronizedTimeBaseStatus

Status::~SynchronizedTimeBaseStatus

[SWS\_TS\_01204] Definition of API function ara::tsync::OffsetTimeBaseProvider::OffsetTime

Notification::~ConsumerTimeBaseValidationNotification

Notification::~ProviderTimeBaseValidationNotification

**Table D.1: Added Specification Items in R23-11**

124 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[\[SWS\\_TS\\_00910\]](#page-98-1) Definition of API function ara::tsync::MakeErrorCode

BaseProvider

[\[SWS\\_TS\\_00905\]](#page-100-1) Definition of API function ara::tsync::TsyncErrorDomain::TsyncErrorDomain

[\[SWS\\_TS\\_00908\]](#page-101-1) Definition of API function ara::tsync::TsyncErrorDomain::ThrowAsException

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::ConsumerTimeBaseValidation

Definition of API function ara::tsync::ProviderTimeBaseValidation

<span id="page-123-0"></span>**D Change History**

**lease R23-11**

**Number Heading**

[\[SWS\\_TS\\_01061\]](#page-70-1)

[\[SWS\\_TS\\_01062\]](#page-72-0)

[\[SWS\\_TS\\_01300\]](#page-46-4)

[\[SWS\\_TS\\_01301\]](#page-48-4)

[\[SWS\\_TS\\_14175\]](#page-39-4)

appear as hyperlinks in the document.

<span id="page-123-2"></span>**D.1.1 Added Specification Items in R23-11**

[\[SWS\\_TS\\_00901\]](#page-97-6) Definition of API enum ara::tsync::TsyncErrc [\[SWS\\_TS\\_00902\]](#page-102-3) Definition of API class ara::tsync::TsyncException

[\[SWS\\_TS\\_00904\]](#page-98-2) Definition of API class ara::tsync::TsyncErrorDomain

Definition of API function ara::tsync::ConsumerTimeBaseValidation

Definition of API function ara::tsync::ProviderTimeBaseValidation

Definition of API function ara::tsync::ConsumerTimeBaseValidation

Definition of API function ara::tsync::ProviderTimeBaseValidation

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

5

125 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

Notification::SetSlaveTimingData

Notification::SetMasterTimingData

Notification::SetPdelayInitiatorData

Notification::SetPdelayResponderData

Consumer::SynchronizedTimeBaseConsumer

Consumer::~SynchronizedTimeBaseConsumer

Consumer::SynchronizedTimeBaseConsumer

Consumer::SynchronizedTimeBaseConsumer

Provider::SynchronizedTimeBaseProvider

Provider::SynchronizedTimeBaseProvider

Provider::SynchronizedTimeBaseProvider

Consumer::operator=

Consumer::operator=

Provider::operator=

Provider::operator=

<span id="page-124-0"></span>**D.1.2 Changed Specification Items in R23-11**

**Number Heading**

[\[SWS\\_TS\\_00042\]](#page-26-3) [SWS\_TS\_00047] [SWS\_TS\_00049] [SWS\_TS\_00052] [\[SWS\\_TS\\_00058\]](#page-29-3) [\[SWS\\_TS\\_00064\]](#page-23-4) [\[SWS\\_TS\\_00070\]](#page-28-5) [SWS\_TS\_00071] [\[SWS\\_TS\\_00202\]](#page-20-4)

[\[SWS\\_TS\\_00420\]](#page-47-0)

[\[SWS\\_TS\\_00421\]](#page-49-0)

[\[SWS\\_TS\\_00422\]](#page-47-1)

[\[SWS\\_TS\\_00423\]](#page-49-1)

[\[SWS\\_TS\\_00803\]](#page-33-2)

[\[SWS\\_TS\\_01001\]](#page-53-0)

[\[SWS\\_TS\\_01002\]](#page-52-0)

[\[SWS\\_TS\\_01003\]](#page-51-0)

[\[SWS\\_TS\\_01004\]](#page-52-1)

[\[SWS\\_TS\\_01005\]](#page-50-4)

[\[SWS\\_TS\\_01006\]](#page-51-1)

[\[SWS\\_TS\\_01101\]](#page-62-0)

[\[SWS\\_TS\\_01102\]](#page-60-1)

[\[SWS\\_TS\\_01103\]](#page-61-0)

[\[SWS\\_TS\\_01104\]](#page-60-2)

[\[SWS\\_TS\\_01105\]](#page-61-1)

4

Provider::~SynchronizedTimeBaseProvider

[SWS\_TS\_01201] Definition of API function ara::tsync::OffsetTimeBaseProvider::OffsetTime

[SWS\_TS\_01202] Definition of API function ara::tsync::OffsetTimeBaseProvider::OffsetTime

[SWS\_TS\_01203] Definition of API function ara::tsync::OffsetTimeBaseProvider::operator= [SWS\_TS\_01205] Definition of API function ara::tsync::OffsetTimeBaseProvider::operator= [SWS\_TS\_01206] Definition of API function ara::tsync::OffsetTimeBaseProvider::~OffsetTime

[SWS\_TS\_01207] Definition of API function ara::tsync::OffsetTimeBaseProvider::SetOffset

[SWS\_TS\_01209] Definition of API function ara::tsync::OffsetTimeBaseProvider::SetRate

**Table D.2: Changed Specification Items in R23-11**

<span id="page-125-1"></span>**D.2 Change History of this document according to AUTOSAR Re-**

5

126 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

Definition of API function ara::tsync::SynchronizedTimeBaseStatus::Get

[\[SWS\\_TS\\_01266\]](#page-99-1) Definition of API type ara::tsync::TsyncErrorDomain::Errc

CreationLocalTime

[\[SWS\\_TS\\_14181\]](#page-36-4) Check the configuration of Freshness Value

[\[SWS\\_TS\\_14179\]](#page-36-2) Usage of Secure Time Synchronization

[\[SWS\\_TS\\_01267\]](#page-99-2) Definition of API type ara::tsync::TsyncErrorDomain::Exception

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBaseProvider::Set

Definition of API function ara::tsync::SynchronizedTimeBaseProvider::Set

**Number Heading**

Time

RateCorrection

BaseProvider

BaseProvider

BaseProvider

Time

<span id="page-125-0"></span>**D.1.3 Deleted Specification Items in R23-11**

<span id="page-125-2"></span>**D.2.1 Added Specification Items in R24-11**

[\[SWS\\_TS\\_14178\]](#page-36-1) Initialization of the FVM

[\[SWS\\_TS\\_14180\]](#page-36-3) Usage of Freshness Value

**lease R24-11**

**Number Heading**

[\[SWS\\_TS\\_14176\]](#page-73-1)

Correction

[\[SWS\\_TS\\_01106\]](#page-62-1)

[\[SWS\\_TS\\_01107\]](#page-65-0)

[\[SWS\\_TS\\_01110\]](#page-65-1)

none

4

[\[SWS\\_TS\\_14191\]](#page-43-3) LogMessage Authentication Build Counter has reached the threshold value

[\[SWS\\_TS\\_14201\]](#page-119-1) Definition of API function apext::tsync::FvmErrorDomain::~FvmErrorDomain

[\[SWS\\_TS\\_14208\]](#page-119-2) Definition of API function apext::tsync::FvmErrorDomain::FvmErrorDomain

[\[SWS\\_TS\\_14211\]](#page-121-2) Definition of API function apext::tsync::FvmErrorDomain::ThrowAsException

5

127 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

Security event context data definition: SEV\_TSYN\_ETH\_ICV\_

Security event context data definition: SEV\_TSYN\_ETH\_ICV\_

Security event context data definition: SEV\_TSYN\_ETH\_FRESHNESS\_

[\[SWS\\_TS\\_14204\]](#page-122-1) Definition of API function apext::tsync::FvmException::FvmException

[\[SWS\\_TS\\_14207\]](#page-118-2) Definition of API type apext::tsync::FvmErrorDomain::Exception

[\[SWS\\_TS\\_14209\]](#page-120-0) Definition of API function apext::tsync::FvmErrorDomain::Name [\[SWS\\_TS\\_14210\]](#page-120-1) Definition of API function apext::tsync::FvmErrorDomain::Message

[\[SWS\\_TS\\_14212\]](#page-116-6) Definition of API function apext::tsync::GetFvmErrorDomain [\[SWS\\_TS\\_14213\]](#page-117-2) Definition of API function apext::tsync::MakeErrorCode

GENERATION\_FAILED

VERIFICATION\_FAILED

NOT\_AVAILABLE

LogMessage ICV verification attempt counter has reached the threshold

**Number Heading**

[\[SWS\\_TS\\_14192\]](#page-44-0)

[\[SWS\\_TS\\_14214\]](#page-41-2)

[\[SWS\\_TS\\_14215\]](#page-42-0)

[\[SWS\\_TS\\_14216\]](#page-42-1)

[\[SWS\\_TS\\_14182\]](#page-36-5) Algorithm of ICV generation

[\[SWS\\_TS\\_14183\]](#page-37-2) Secure Time Synchronization message sending

[\[SWS\\_TS\\_14189\]](#page-42-3) Freshness Value Manager is not available [\[SWS\\_TS\\_14190\]](#page-43-2) RxDebounceCounter value is greater than 0

value

[\[SWS\\_TS\\_14193\]](#page-44-1) LogMessage Verification of ICV failed

[\[SWS\\_TS\\_14197\]](#page-113-2) Definition of API class apext::tsync::FVM

[\[SWS\\_TS\\_14194\]](#page-112-4) Definition of API class apext::tsync::FVContainer

[\[SWS\\_TS\\_14195\]](#page-112-5) Definition of API variable apext::tsync::FVContainer::length [\[SWS\\_TS\\_14196\]](#page-113-1) Definition of API variable apext::tsync::FVContainer::value

[\[SWS\\_TS\\_14198\]](#page-114-1) Definition of API function apext::tsync::FVM::GetRxFreshness [\[SWS\\_TS\\_14199\]](#page-114-2) Definition of API function apext::tsync::FVM::GetTxFreshness

[\[SWS\\_TS\\_14200\]](#page-115-0) Definition of API function apext::tsync::FVM::Initialize

[\[SWS\\_TS\\_14205\]](#page-117-1) Definition of API class apext::tsync::FvmErrorDomain [\[SWS\\_TS\\_14206\]](#page-118-1) Definition of API type apext::tsync::FvmErrorDomain::Errc

[\[SWS\\_TS\\_14202\]](#page-116-5) Definition of API enum apext::tsync::FvmErrc [\[SWS\\_TS\\_14203\]](#page-121-1) Definition of API class apext::tsync::FvmException

[\[SWS\\_TS\\_14184\]](#page-37-3) Secure Time Synchronization message build attempts [\[SWS\\_TS\\_14185\]](#page-37-4) Secure Time Synchronization message receiving [\[SWS\\_TS\\_14186\]](#page-38-2) Secure Time Synchronization verification attempts [\[SWS\\_TS\\_14187\]](#page-41-4) Authentication Build Counter reached the threshold [\[SWS\\_TS\\_14188\]](#page-42-2) Authentication Verify Counter reached the threshold

4

**Table D.3: Added Specification Items in R24-11**

5

128 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

SEQUENCE\_ERROR

[\[SWS\\_TS\\_14220\]](#page-41-3) Security events for Time Synchronization (TS)

Security event context data definition: SEV\_TSYN\_ETH\_MSG\_

**Number Heading**

**Number Heading**

[\[SWS\\_TS\\_14218\]](#page-24-4) Get Time With Status [\[SWS\\_TS\\_14219\]](#page-26-4) No user data available

<span id="page-127-0"></span>**D.2.2 Changed Specification Items in R24-11**

[\[SWS\\_TS\\_14217\]](#page-43-1)

[\[SWS\\_TS\\_00007\]](#page-40-2) [\[SWS\\_TS\\_00041\]](#page-26-2) [\[SWS\\_TS\\_00042\]](#page-26-3) [\[SWS\\_TS\\_00043\]](#page-27-0) [\[SWS\\_TS\\_00044\]](#page-27-1) [\[SWS\\_TS\\_00045\]](#page-27-2) [\[SWS\\_TS\\_00046\]](#page-27-3) [\[SWS\\_TS\\_00048\]](#page-27-4) [\[SWS\\_TS\\_00050\]](#page-28-1) [\[SWS\\_TS\\_00051\]](#page-28-2) [\[SWS\\_TS\\_00053\]](#page-28-3) [\[SWS\\_TS\\_00054\]](#page-28-4) [\[SWS\\_TS\\_00055\]](#page-29-0) [\[SWS\\_TS\\_00056\]](#page-29-1) [\[SWS\\_TS\\_00057\]](#page-29-2) [\[SWS\\_TS\\_00058\]](#page-29-3) [\[SWS\\_TS\\_00059\]](#page-30-3) [\[SWS\\_TS\\_00060\]](#page-30-1) [\[SWS\\_TS\\_00061\]](#page-30-2) [\[SWS\\_TS\\_00062\]](#page-31-1) [\[SWS\\_TS\\_00063\]](#page-31-2) [\[SWS\\_TS\\_00070\]](#page-28-5) [\[SWS\\_TS\\_00120\]](#page-25-2) [\[SWS\\_TS\\_00127\]](#page-25-3) [\[SWS\\_TS\\_00212\]](#page-40-3) [\[SWS\\_TS\\_00213\]](#page-39-1) [\[SWS\\_TS\\_00214\]](#page-39-2)

4

Definition of API function ara::tsync::ConsumerTimeBaseValidation

Definition of API function ara::tsync::ProviderTimeBaseValidation

Definition of API function ara::tsync::ConsumerTimeBaseValidation

Definition of API function ara::tsync::ProviderTimeBaseValidation

[\[SWS\\_TS\\_00414\]](#page-87-1) Definition of API class ara::tsync::TimeMasterMeasurementType [\[SWS\\_TS\\_00415\]](#page-89-1) Definition of API class ara::tsync::TimeSlaveMeasurementType [\[SWS\\_TS\\_00416\]](#page-80-3) Definition of API class ara::tsync::PdelayInitiatorMeasurementType [\[SWS\\_TS\\_00417\]](#page-84-1) Definition of API class ara::tsync::PdelayResponderMeasurementType [\[SWS\\_TS\\_00419\]](#page-48-3) Definition of API class ara::tsync::ProviderTimeBaseValidationNotification

Notification::SetSlaveTimingData

Notification::SetMasterTimingData

Notification::SetPdelayInitiatorData

[\[SWS\\_TS\\_00901\]](#page-97-6) Definition of API enum ara::tsync::TsyncErrc [\[SWS\\_TS\\_00902\]](#page-102-3) Definition of API class ara::tsync::TsyncException

[\[SWS\\_TS\\_00904\]](#page-98-2) Definition of API class ara::tsync::TsyncErrorDomain

Notification::SetPdelayResponderData

[\[SWS\\_TS\\_00428\]](#page-46-3) Definition of API class ara::tsync::ConsumerTimeBaseValidationNotification

[\[SWS\\_TS\\_00903\]](#page-102-2) Definition of API function ara::tsync::TsyncException::TsyncException

[\[SWS\\_TS\\_00906\]](#page-101-0) Definition of API function ara::tsync::TsyncErrorDomain::Name [\[SWS\\_TS\\_00907\]](#page-100-2) Definition of API function ara::tsync::TsyncErrorDomain::Message

[\[SWS\\_TS\\_00909\]](#page-97-5) Definition of API function ara::tsync::GetTsyncErrorDomain

[\[SWS\\_TS\\_00910\]](#page-98-1) Definition of API function ara::tsync::MakeErrorCode

Consumer::operator=

[\[SWS\\_TS\\_00905\]](#page-100-1) Definition of API function ara::tsync::TsyncErrorDomain::TsyncErrorDomain

[\[SWS\\_TS\\_00908\]](#page-101-1) Definition of API function ara::tsync::TsyncErrorDomain::ThrowAsException

Consumer::SynchronizedTimeBaseConsumer

Consumer::~SynchronizedTimeBaseConsumer

Consumer::SynchronizedTimeBaseConsumer

Consumer::SynchronizedTimeBaseConsumer 5

129 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

**Number Heading**

[\[SWS\\_TS\\_00215\]](#page-39-3)

[\[SWS\\_TS\\_00420\]](#page-47-0)

[\[SWS\\_TS\\_00421\]](#page-49-0)

[\[SWS\\_TS\\_00422\]](#page-47-1)

[\[SWS\\_TS\\_00423\]](#page-49-1)

[\[SWS\\_TS\\_00424\]](#page-35-2) [\[SWS\\_TS\\_00425\]](#page-35-3) [\[SWS\\_TS\\_00426\]](#page-35-4) [\[SWS\\_TS\\_00427\]](#page-35-5)

[\[SWS\\_TS\\_00803\]](#page-33-2)

[\[SWS\\_TS\\_01001\]](#page-53-0)

[\[SWS\\_TS\\_01002\]](#page-52-0)

[\[SWS\\_TS\\_01003\]](#page-51-0)

[\[SWS\\_TS\\_01004\]](#page-52-1)

[\[SWS\\_TS\\_01005\]](#page-50-4)

4

Consumer::operator=

RateDeviation

TimeWithStatus

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase Consumer::RegisterSynchronizationStateChangeNotifier

Definition of API function ara::tsync::SynchronizedTimeBase Consumer::UnregisterSynchronizationStateChangeNotifier

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase Consumer::RegisterTimePrecisionMeasurementNotifier

Definition of API function ara::tsync::SynchronizedTimeBase Consumer::UnregisterTimePrecisionMeasurementNotifier

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

5

130 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

Status::SynchronizedTimeBaseStatus

Status::SynchronizedTimeBaseStatus

Status::SynchronizedTimeBaseStatus

Definition of API function ara::tsync::SynchronizedTimeBaseStatus::Get

Definition of API function ara::tsync::SynchronizedTimeBaseStatus::Get

Definition of API function ara::tsync::SynchronizedTimeBaseStatus::GetLeap

Definition of API function ara::tsync::SynchronizedTimeBaseStatus::GetUser

Consumer::RegisterStatusChangeNotifier

Consumer::UnregisterStatusChangeNotifier

Consumer::RegisterTimeLeapNotifier

Consumer::UnregisterTimeLeapNotifier

SynchronizationStatus

Jump

Data

CreationTime

Status::operator=

Status::operator=

Consumer::RegisterTimeValidationNotification

Consumer::UnregisterTimeValidationNotification

Definition of API function ara::tsync::SynchronizedTimeBaseConsumer::Get

Definition of API function ara::tsync::SynchronizedTimeBaseConsumer::Get

**Number Heading**

[\[SWS\\_TS\\_01006\]](#page-51-1)

[\[SWS\\_TS\\_01008\]](#page-53-1)

[\[SWS\\_TS\\_01009\]](#page-54-0)

[\[SWS\\_TS\\_01010\]](#page-54-1)

[\[SWS\\_TS\\_01011\]](#page-57-0)

[\[SWS\\_TS\\_01012\]](#page-55-0)

[\[SWS\\_TS\\_01013\]](#page-57-1)

[\[SWS\\_TS\\_01014\]](#page-55-1)

[\[SWS\\_TS\\_01015\]](#page-58-0)

[\[SWS\\_TS\\_01016\]](#page-56-0)

[\[SWS\\_TS\\_01017\]](#page-59-2)

[\[SWS\\_TS\\_01018\]](#page-56-1)

[\[SWS\\_TS\\_01019\]](#page-58-1)

[\[SWS\\_TS\\_01053\]](#page-74-0)

[\[SWS\\_TS\\_01054\]](#page-74-1)

[\[SWS\\_TS\\_01055\]](#page-73-0)

[\[SWS\\_TS\\_01056\]](#page-75-2)

[\[SWS\\_TS\\_01057\]](#page-69-3)

[\[SWS\\_TS\\_01058\]](#page-70-0)

[\[SWS\\_TS\\_01059\]](#page-71-0)

[\[SWS\\_TS\\_01060\]](#page-71-1)

[\[SWS\\_TS\\_01061\]](#page-70-1)

4

Status::~SynchronizedTimeBaseStatus [\[SWS\\_TS\\_01100\]](#page-59-3) Definition of API class ara::tsync::SynchronizedTimeBaseProvider

Provider::SynchronizedTimeBaseProvider

Provider::SynchronizedTimeBaseProvider

Provider::SynchronizedTimeBaseProvider

Provider::~SynchronizedTimeBaseProvider

Provider::operator=

Provider::operator=

Provider::UpdateTime

CurrentTime

RateCorrection

RateDeviation

UserData

UserData

[\[SWS\\_TS\\_01251\]](#page-93-3) Definition of API type ara::tsync::Timestamp [\[SWS\\_TS\\_01260\]](#page-94-2) Definition of API class ara::tsync::TimeBase [\[SWS\\_TS\\_01261\]](#page-95-0) Definition of API type ara::tsync::TimeBase::rep [\[SWS\\_TS\\_01262\]](#page-95-1) Definition of API type ara::tsync::TimeBase::period [\[SWS\\_TS\\_01263\]](#page-94-3) Definition of API type ara::tsync::TimeBase::duration [\[SWS\\_TS\\_01264\]](#page-96-1) Definition of API type ara::tsync::TimeBase::time\_point [\[SWS\\_TS\\_01265\]](#page-96-2) Definition of API variable ara::tsync::TimeBase::is\_steady

Time

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::SynchronizedTimeBase

Definition of API function ara::tsync::ConsumerTimeBaseValidation

Definition of API function ara::tsync::ProviderTimeBaseValidation

Notification::~ConsumerTimeBaseValidationNotification

Notification::~ProviderTimeBaseValidationNotification 5

131 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

Provider::RegisterTimeValidationNotification

Provider::UnregisterTimeValidationNotification

Definition of API function ara::tsync::SynchronizedTimeBaseProvider::Set

Definition of API function ara::tsync::SynchronizedTimeBaseProvider::Get

Definition of API function ara::tsync::SynchronizedTimeBaseProvider::Set

Definition of API function ara::tsync::SynchronizedTimeBaseProvider::Get

Definition of API function ara::tsync::SynchronizedTimeBaseProvider::Set

Definition of API function ara::tsync::SynchronizedTimeBaseProvider::Get

**Number Heading**

[\[SWS\\_TS\\_01062\]](#page-72-0)

[\[SWS\\_TS\\_01101\]](#page-62-0)

[\[SWS\\_TS\\_01102\]](#page-60-1)

[\[SWS\\_TS\\_01103\]](#page-61-0)

[\[SWS\\_TS\\_01104\]](#page-60-2)

[\[SWS\\_TS\\_01105\]](#page-61-1)

[\[SWS\\_TS\\_01106\]](#page-62-1)

[\[SWS\\_TS\\_01107\]](#page-65-0)

[\[SWS\\_TS\\_01108\]](#page-67-0)

[\[SWS\\_TS\\_01109\]](#page-63-0)

[\[SWS\\_TS\\_01110\]](#page-65-1)

[\[SWS\\_TS\\_01111\]](#page-63-1)

[\[SWS\\_TS\\_01112\]](#page-66-0)

[\[SWS\\_TS\\_01113\]](#page-64-0)

[\[SWS\\_TS\\_01114\]](#page-64-1)

[\[SWS\\_TS\\_01115\]](#page-66-1)

[\[SWS\\_TS\\_01300\]](#page-46-4)

[\[SWS\\_TS\\_01301\]](#page-48-4)

4

Definition of API variable ara::tsync::TimePrecisionMeasurement::timeBase

Definition of API variable ara::tsync::TimeMasterMeasurementType::precise

Definition of API variable ara::tsync::TimeMasterMeasurementType::sync

Definition of API variable ara::tsync::TimeSlaveMeasurementType::precise

Definition of API variable ara::tsync::TimeSlaveMeasurementType::reference

Definition of API variable ara::tsync::TimeSlaveMeasurementType::reference

Definition of API variable ara::tsync::TimeSlaveMeasurementType::sequence

Definition of API variable ara::tsync::TimeSlaveMeasurementType::sync

Definition of API variable ara::tsync::TimeMasterMeasurement

Definition of API variable ara::tsync::TimeSlaveMeasurement

Definition of API variable ara::tsync::PdelayInitiatorMeasurement

Definition of API variable ara::tsync::PdelayInitiatorMeasurement

Definition of API variable ara::tsync::PdelayInitiatorMeasurement

Definition of API variable ara::tsync::PdelayInitiatorMeasurement

Definition of API variable ara::tsync::PdelayInitiatorMeasurement

Definition of API variable ara::tsync::PdelayInitiatorMeasurement

Definition of API variable ara::tsync::PdelayInitiatorMeasurement

Definition of API variable ara::tsync::PdelayResponderMeasurement

Definition of API variable ara::tsync::PdelayResponderMeasurement

Definition of API variable ara::tsync::PdelayResponderMeasurement

5

132 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

Definition of API variable ara::tsync::PdelayInitiatorMeasurementType::p

[\[SWS\\_TS\\_14155\]](#page-90-2) Definition of API variable ara::tsync::TimeSlaveMeasurementType::pDelay

**Number Heading**

Status

OriginTimestamp

EgressTimestamp

Type::sequenceId

OriginTimestamp

GlobalTimestamp

IngressTimestamp

Type::correctionField

Type::requestOriginTimestamp

Type::responseReceiptTimestamp

Type::requestReceiptTimestamp

Type::responseOriginTimestamp

Type::referenceLocalTimestamp

Type::referenceGlobalTimestamp

Type::requestReceiptTimestamp

Type::responseOriginTimestamp

Type::referenceLocalTimestamp

LocalTimestamp

Id

Delay

Type::sequenceId

[\[SWS\\_TS\\_01403\]](#page-79-0)

[\[SWS\\_TS\\_14140\]](#page-88-1)

[\[SWS\\_TS\\_14141\]](#page-89-2)

[\[SWS\\_TS\\_14142\]](#page-88-2)

[\[SWS\\_TS\\_14150\]](#page-91-0)

[\[SWS\\_TS\\_14151\]](#page-91-1)

[\[SWS\\_TS\\_14152\]](#page-93-4)

[\[SWS\\_TS\\_14153\]](#page-90-1)

[\[SWS\\_TS\\_14154\]](#page-92-0)

[\[SWS\\_TS\\_14156\]](#page-92-1)

[\[SWS\\_TS\\_14160\]](#page-82-0)

[\[SWS\\_TS\\_14161\]](#page-83-0)

[\[SWS\\_TS\\_14162\]](#page-82-1)

[\[SWS\\_TS\\_14163\]](#page-83-1)

[\[SWS\\_TS\\_14164\]](#page-81-0)

[\[SWS\\_TS\\_14165\]](#page-81-1)

[\[SWS\\_TS\\_14166\]](#page-80-4)

[\[SWS\\_TS\\_14167\]](#page-84-2)

[\[SWS\\_TS\\_14170\]](#page-86-0)

[\[SWS\\_TS\\_14171\]](#page-86-1)

[\[SWS\\_TS\\_14172\]](#page-85-1)

4

**Table D.4: Changed Specification Items in R24-11**

Type::referenceGlobalTimestamp

[SWS\_TS\_01200] Definition of API class ara::tsync::OffsetTimeBaseProvider

Type::sequenceId

<span id="page-132-0"></span>**D.2.3 Deleted Specification Items in R24-11**

[SWS\_TS\_01007] Definition of API function

[SWS\_TS\_01201] Definition of API function

[SWS\_TS\_01202] Definition of API function

[SWS\_TS\_01204] Definition of API function

[SWS\_TS\_01206] Definition of API function

[SWS\_TS\_01207] Definition of API function

[SWS\_TS\_01208] Definition of API function

[SWS\_TS\_01209] Definition of API function

[SWS\_TS\_01210] Definition of API function

Definition of API variable ara::tsync::PdelayResponderMeasurement

Definition of API variable ara::tsync::PdelayResponderMeasurement

ara::tsync::SynchronizedTimeBaseConsumer::GetCurrentTime

ara::tsync::OffsetTimeBaseProvider::OffsetTimeBaseProvider

ara::tsync::OffsetTimeBaseProvider::OffsetTimeBaseProvider

ara::tsync::OffsetTimeBaseProvider::OffsetTimeBaseProvider

ara::tsync::OffsetTimeBaseProvider::~OffsetTimeBaseProvider

[SWS\_TS\_01203] Definition of API function ara::tsync::OffsetTimeBaseProvider::operator=

[SWS\_TS\_01205] Definition of API function ara::tsync::OffsetTimeBaseProvider::operator=

ara::tsync::OffsetTimeBaseProvider::SetOffsetTime

ara::tsync::OffsetTimeBaseProvider::GetCurrentTime

ara::tsync::OffsetTimeBaseProvider::SetRateCorrection

ara::tsync::OffsetTimeBaseProvider::GetRateDeviation [SWS\_TS\_01211] Definition of API function ara::tsync::OffsetTimeBaseProvider::SetUserData 5

133 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

**Number Heading**

**Number Heading**

[\[SWS\\_TS\\_14173\]](#page-85-2)

[\[SWS\\_TS\\_14174\]](#page-87-2)

[\[SWS\\_TS\\_14175\]](#page-39-4)

[SWS\_TS\_00047] [SWS\_TS\_00049] [SWS\_TS\_00052] [SWS\_TS\_00071] [SWS\_TS\_00129] [SWS\_TS\_00131] [SWS\_TS\_00801]

4

[SWS\_TS\_01212] Definition of API function ara::tsync::OffsetTimeBaseProvider::GetUserData

**Table D.5: Deleted Specification Items in R24-11**

**Table D.6: Added Constraints in R24-11**

134 of 134 Document ID 880: AUTOSAR\_AP\_SWS\_TimeSynchronization

[\[SWS\\_TS\\_CONSTR\\_00001\]](#page-104-3) Configurable Namespace for TimeSynchronization

ara::tsync::OffsetTimeBaseProvider::RegisterTimeValidationNotification

ara::tsync::OffsetTimeBaseProvider::UnregisterTimeValidationNotification

**Number Heading**

[SWS\_TS\_01213] Definition of API function

[SWS\_TS\_01214] Definition of API function

<span id="page-133-0"></span>**D.2.4 Added Constraints in R24-11**

**Number Heading**

<span id="page-133-1"></span>**D.2.5 Changed Constraints in R24-11**

<span id="page-133-2"></span>**D.2.6 Deleted Constraints in R24-11**

none

none