Specification of Time

Platform

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Synchronization for Adaptive

• Minor changes and bugfixes

• Class design changed to ensure type

• API related sections moved from

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

chapter 7 to chapter 8 • Minor changes and bugfixes

• Editorial changes

safety

• Initial release

**Document Title**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 880

**Document Status** Final

**Part of Standard Release** 18-10

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

1 of 69

Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 69

writing from the publisher.

Platform

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-14-0) 15

[4 Constraints and assumptions](#page-15-0) 16

[5 Dependencies to other modules](#page-16-0) 17

[6 Requirements Tracing](#page-17-0) 18

[7 Functional specification](#page-21-0) 22

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

[7.1 General Overview of TS](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.1 Base functionality of every Time Base class](#page-23-0) . . . . . . . . . . 24 [7.1.1.1 getType method](#page-24-0) . . . . . . . . . . . . . . . . . . . . . 25 [7.1.1.2 getRateDeviation method](#page-24-1) . . . . . . . . . . . . . . . 25 [7.1.1.3 now method](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . 25

[3.1 Input documents & related standards and norms](#page-14-1) . . . . . . . . . . . . 15 [3.2 Related specification](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[4.1 Limitations](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.1.1 Configuration](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.1.2 Time Gateway](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.1.3 Out of Scope](#page-15-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.2 Applicability to car domains](#page-15-5) . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.3 Recommendation](#page-15-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[2.1 Acronyms and Abbreviations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2 Definitions](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2.1 Clock](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2.2 Global Time Master](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.3 Time Base](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.4 Synchronized Time Base](#page-9-2) . . . . . . . . . . . . . . . . . . . . 10 [2.2.5 Offset Time Base](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2.6 Time Base Provider](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2.7 Time Communication Port](#page-10-2) . . . . . . . . . . . . . . . . . . . 11 [2.2.8 Time Communication Service](#page-11-0) . . . . . . . . . . . . . . . . . . 12 [2.2.9 Time Base Application](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.10 Time Domain](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.11 Time Gateway](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.12 Time Hierarchy](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.13 Time Master](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.14 Time Slave](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.15 Time Sub-domain](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.2.16 Timesync ECU](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.2.17 TSP Module](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

**Table of Contents**

3 of 69

Platform

[7.1.1.4 getTimeBaseStatus method](#page-24-3) . . . . . . . . . . . . . . 25 [7.1.2 Status Flags of the TBRs](#page-25-0) . . . . . . . . . . . . . . . . . . . . 26 [7.1.3 TS and Synchronization](#page-26-0) . . . . . . . . . . . . . . . . . . . . . 27 [7.2 Startup behavior](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.1 Construction behavior](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . 27 [7.3 Shutdown behavior](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.4 Normal Operation](#page-26-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.4.1 Introduction](#page-26-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.4.1.1 Time Base Resources in the system](#page-27-0) . . . . . . . . . 28 [7.4.1.2 Types of Time Bases](#page-28-0) . . . . . . . . . . . . . . . . . . 29 [7.4.2 Roles of the Time Base Resources](#page-28-1) . . . . . . . . . . . . . . 29 [7.4.2.1 Global Time Master](#page-28-2) . . . . . . . . . . . . . . . . . . 29 [7.4.2.2 Time Slave](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . 29 [7.4.3 Synchronized Time Base Resources](#page-29-0) . . . . . . . . . . . . . . 30 [7.4.3.1 Synchronized Master Time Base](#page-29-1) . . . . . . . . . . . 30 [7.4.3.2 Synchronized Slave Time Base](#page-29-2) . . . . . . . . . . . . 30 [7.4.4 Offset Time Base Resources](#page-29-3) . . . . . . . . . . . . . . . . . . 30 [7.4.4.1 Offset Master Time Base](#page-29-4) . . . . . . . . . . . . . . . 30 [7.4.4.2 Offset Slave Time Base](#page-30-0) . . . . . . . . . . . . . . . . 31 [7.4.4.3 Pure Local Time Base](#page-30-1) . . . . . . . . . . . . . . . . . 31 [7.4.5 Synchronization State](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . 32 [7.4.5.1 Slave Time Bases](#page-31-1) . . . . . . . . . . . . . . . . . . . 32 [7.4.6 Immediate Time Synchronization](#page-32-0) . . . . . . . . . . . . . . . . 33 [7.4.7 User Data](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.4.8 Time Correction](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.4.8.1 Rate Correction for Time Slaves](#page-33-2) . . . . . . . . . . . 34 [7.4.8.2 Offset Correction for Time Slaves](#page-36-0) . . . . . . . . . . . 37 [7.4.8.3 Rate Correction for Global Time Masters](#page-37-0) . . . . . . . 38 [7.4.9 Notification of Applications](#page-38-0) . . . . . . . . . . . . . . . . . . . 39 [7.4.9.1 Time Notifications](#page-38-1) . . . . . . . . . . . . . . . . . . . 39 [7.4.9.2 Status Notifications](#page-39-0) . . . . . . . . . . . . . . . . . . . 40 [7.4.10 Triggering Application](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . 40 [7.4.11 Global Time Precision Measurement Support](#page-39-2) . . . . . . . . . 40 [7.5 Error Handling](#page-39-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.6 Error Classification](#page-39-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.7 Version Check](#page-39-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[8 API specification](#page-40-0) 41

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

4 of 69

[8.1 Type definitions](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.1.1 TimebaseType](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.1.2 StatusFlag](#page-40-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.1.3 Identities](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.1.4 Chrono Clock Paradigm](#page-41-1) . . . . . . . . . . . . . . . . . . . . . 42 [8.1.5 Underlying Time Bases](#page-42-0) . . . . . . . . . . . . . . . . . . . . . 43 [8.1.5.1 Master/Slave/PureLocalTB::referenceClock](#page-42-1) . . . . . 43 [8.1.5.2 OffsetSlaveTB::synchSlaveTimebase](#page-42-2) . . . . . . . . . 43

Platform

[8.1.5.3 OffsetMasterTB::synchMasterTimebase](#page-43-0) . . . . . . . 44 [8.1.5.4 TimeBaseStatus::timeBase](#page-43-1) . . . . . . . . . . . . . . 44

[8.2 Function definitions](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.2.1 findResource Function Definition](#page-43-3) . . . . . . . . . . . . . . . . 44 [8.2.1.1 methods::StartTimer](#page-44-0) . . . . . . . . . . . . . . . . . . 45 [8.2.2 Common Function Definition of Time Bases](#page-45-0) . . . . . . . . . . 46 [8.2.2.1 getRateDeviation](#page-45-1) . . . . . . . . . . . . . . . . . . . . 46 [8.2.2.2 getTimeBaseStatus](#page-45-2) . . . . . . . . . . . . . . . . . . 46 [8.2.2.3 getType](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.2.2.4 setTime](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.2.2.5 updateTime](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . 48 [8.2.2.6 setRateCorrection](#page-48-0) . . . . . . . . . . . . . . . . . . . 49 [8.2.2.7 setUserData](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . 50 [8.2.2.8 configure](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.2.3 Specific Function Definition of Time Bases](#page-49-2) . . . . . . . . . . 50 [8.2.3.1 OffsetSlaveTB::OffsetSlaveTB](#page-50-0) . . . . . . . . . . . . . 51 [8.2.3.2 OffsetSlaveTB::now](#page-50-1) . . . . . . . . . . . . . . . . . . 51 [8.2.3.3 OffsetSlaveTB::setOffset](#page-51-0) . . . . . . . . . . . . . . . . 52 [8.2.3.4 OffsetSlaveTB::getOffset](#page-51-1) . . . . . . . . . . . . . . . . 52 [8.2.3.5 SynchSlaveTB::SynchSlaveTB](#page-51-2) . . . . . . . . . . . . 52 [8.2.3.6 SynchSlaveTB::calculateTimeDiff](#page-52-0) . . . . . . . . . . . 53 [8.2.3.7 SynchSlaveTB::now](#page-52-1) . . . . . . . . . . . . . . . . . . 53 [8.2.3.8 PureLocalTB::PureLocalTB](#page-53-0) . . . . . . . . . . . . . . 54 [8.2.3.9 PureLocalTB::now](#page-53-1) . . . . . . . . . . . . . . . . . . . 54 [8.2.3.10 OffsetMasterTB::OffsetMasterTB](#page-54-0) . . . . . . . . . . . 55 [8.2.3.11 OffsetMasterTB::setOffset](#page-54-1) . . . . . . . . . . . . . . . 55 [8.2.3.12 OffsetMasterTB::getOffset](#page-55-0) . . . . . . . . . . . . . . . 56 [8.2.3.13 OffsetMasterTB::now](#page-55-1) . . . . . . . . . . . . . . . . . . 56 [8.2.3.14 SynchMasterTB::SynchMasterTB](#page-56-0) . . . . . . . . . . . 57 [8.2.3.15 SynchMasterTB::now](#page-56-1) . . . . . . . . . . . . . . . . . 57 [8.2.4 TimeBaseStatus](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . 58 [8.2.4.1 TimeBaseStatus::isStatusFlagActive](#page-57-1) . . . . . . . . . 58 [8.2.4.2 TimeBaseStatus::getUserData](#page-58-0) . . . . . . . . . . . . 59 [8.2.4.3 TimeBaseStatus::getUpdateCounter](#page-58-1) . . . . . . . . . 59 [8.2.4.4 TimeBaseStatus::getCreationTime](#page-59-0) . . . . . . . . . . 60 [8.2.4.5 TimeBaseStatus::getTimeLeap](#page-59-1) . . . . . . . . . . . . 60 [8.2.4.6 TimeBaseStatus::getTimeZone](#page-59-2) . . . . . . . . . . . . 60 [8.2.4.7 TimeBaseStatusImpl::getSynchStatus](#page-60-0) . . . . . . . . 61 [8.2.4.8 TimeBaseStatus::operator TB::time\\_point\(\)](#page-61-0) . . . . . 62 [8.2.4.9 TimeBaseStatus::TimeBaseStatus](#page-61-1) . . . . . . . . . . 62

[9 Sequence diagrams](#page-63-0) 64

— AUTOSAR CONFIDENTIAL —

5 of 69

[9.1 Application "finds" a resource.](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . 64 [9.2 Application starts a Timer with the instantiated proxy of a Handle](#page-63-2) . . . 64 [9.2.1 Querying for the Future<T>.valid\(\) method of the returned](#page-64-0)

[object.](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Platform

[9.2.2 Querying for the Future<T>.wait\\_for\(\) method of the returned](#page-64-1)

[9.3 Interaction with Offset Time Bases](#page-65-0) . . . . . . . . . . . . . . . . . . . . 66

[9.5 Application request status of an Offset TBR](#page-67-0) . . . . . . . . . . . . . . . 68

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

[information from such status.](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . 67

[9.4 Application request status of a Synchronized TBR - and then takes](#page-66-0)

6 of 69

[object.](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65

Platform

<span id="page-6-0"></span>**1 Introduction and functional overview**

retrieve the time information synchronized with other Entities / ECUs.

AUTOSAR Time synchronization Protocol (see [\[1\]](#page-14-3)).

via a pre-build configuration.

• Synchronized Master Time Base

• Synchronized Slave Time Base

with the exception of the Pure Local Time Bases.

service proxy pattern, omitting the skeleton part.

ods pattern also adhering to the asynchronous Future pattern.

the asynchronous behavior of the design pattern of the ara::com API.

• Offset Master Time Base

• Offset Slave Time Base

• Pure Local Time Base

each TBR.

7 of 69

time.

Time Synchronization between different applications and/or ECUs is of paramount importance when correlation of different events across a distributed system is needed, either to be able to track such events in time or to trigger them at an accurate point in

For this reason, a Time Synchronization API is offered to the Application, so it can

For the format, message sequences and semantics of the time synchronization protocols to use, please refer to the Protocol Requirements Specicification (PRS) of the

The Time Synchronization functionality is then offered by means of different "Time Base Resources" (from now on referred to as TBR) which are present in the system

These TBRs are classified in different types. These types have an equivalent design to the types of the time bases offered in the Synchronized Time Base Manager speci-

As in StbM, the TBRs offered by the Time Synchronization module (TS from now on), are also synchronized with other Time Bases on other nodes of a distributed system,

The Application will have access to a different specialized class implementation for

The TBRs are offered as resources through services as described in ara::com [\[3\]](#page-14-5) design and therefore it is adopting the following architectural design patterns of ara::com:

• proxy: Similar to the ara::com Service proxy skeleton pattern, TS provides a

• proxy Methods: Similar to the ara::com proxy Methods pattern, TS uses a Meth-

This architectural design puts the Time Synchronization design apparently in a frontal conflict when talking about avoiding latencies, since the latter are inherently added by

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

fication [\[2\]](#page-14-4) (from now on referred to as StbM). The classification is the following:

Platform

To avoid having the latency present, yet being consistent with the ara::com design pattern, instead of offering a remote resource handler, a local handler will be provided.

From this handle, the Application will be able to inquire about the type of Time Base offered (which shall be one of the five types presented above) to then obtain a specialized class implementation for that type of Time Base. From this handle, the Application

The TS module itself does not provide means to synchronize TBRs to Time Bases on other nodes and/or ECUs like network time protocols or time agreement protocols.

An implementation of TBRs may have a dedicated cyclic functionality, which retrieves the time information from the Time Synchronization Ethernet module or alike to syn-

The Application consumes the time information provided and managed by the TBRs. Therefore, the TBRs serve as Time Base brokers, offering access to Synchronized Time Bases. By doing so, the TS module abstracts from the "real" Time Base provider.

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

will also be able to create a timer directly.

chronize the TBRs.

8 of 69

Platform

the Time by means of a time synchronization protocol/bus/mes-

viated DST), is the practice of advancing clocks during summer months so that evening daylight lasts longer, while sacrificing normal sunrise times. Typically, regions that use daylight saving time adjust clocks forward one hour close to the start of spring and ad-

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

just them backward in the autumn to standard time

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

<span id="page-8-1"></span>**2.1 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

TS Time Synchronization TBR Time Base Resource NTP Network Time Protocol PTP Precision Time Protocol

The glossary below includes acronyms and abbreviations relevant to the Time Syn-

Timesync Time Synchronization (Refers to the action of Synchronizing

DLS Day Light Saving, also know as Daylight Saving Time (abbre-

**Definition:** A Clock refers to the unit conformed by the combination of a Time Base (either synchronized against an external source or not) and a hardware capable of changing cyclically the electric state of its output (e.g. toggling between two different voltage levels). The frequency of such electric state changes can be adjustable. This hardware could be e.g. part of a microcontroller, or an external electronic component. Likewise the Synchronized Time Base information can be acquired from an external

Therefore when talking about a Clock we may refer to either its quality (e.g. rate, accuracy, etc.) or to the Time Base it holds (e.g. time information relative to the Global

— AUTOSAR CONFIDENTIAL —

Position, daylight, etc.) depending on the context that holds the term.

chronization module that are not included in the [\[4,](#page-14-6) AUTOSAR glossary].

StbM Synchronized Time Base Manager

gPTP Generalized Precision Time Protocol

UTC Coordinated Universal Time

OS Operating System

source like a RTC, GPS, Ethernet, etc.

<span id="page-8-2"></span>**2.2 Definitions**

<span id="page-8-3"></span>**2.2.1 Clock**

9 of 69

sages) TSP A bus specific Time Synchronization Provider Platform

**Definition:** A Global Time Master is the global owner and origin for a certain Time

• Progression of time, which denotes how time progresses, i.e. the rate (which for instance, might be derived from a local quartz oscillator) and absolute changes of the time value at certain point in times (e.g. effects of offset correction in NTP).

• Ownership, which denotes who is the owner of the Time Base. A distributed NTP Time Base e.g. has multiple owners and the progression of time with respect to

• Reference to the physical world, i.e. whether the Time Base is a relative Time Base counting local operation time of an ECU or representing an absolute time like UTC. A Time Base can have more than one reference, e.g. it can be a relative time which, in combination with an offset value, also represents an absolute time.

• Relative, which represents the accumulated overall operating time of a vehicle, i.e. this Time Base does not start with a value of zero whenever the vehicle starts

A Pure Local Time Base is a Time Base with a local scope as it is neither propagated to other nodes nor received from other nodes. A Pure Local Time Base will only locally be set and read. It is therefore possible to have multiple Pure Local Time Bases with the same Time Domain number in various nodes in parallel. A Pure Local Time Base behaves like a Synchronized Time Base since it progresses in time, however it is not synchronized via TSP modules. Pure Local Time Bases behaving like an Offset Time

**Definition:** A Synchronized Time Base is a Time Base existing at a processing entity (actor / processor / node of a distributed system) that is synchronized with Time Bases

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

rate and offset corrections is a result of involving a subset of NTP nodes.

Base and on the top of the Time Base hierarchy for that Time Base.

**Definition:** A Time Base is a unique time entity characterized by:

<span id="page-9-0"></span>**2.2.2 Global Time Master**

Examples of Time Bases in vehicles are:

A Time Base implies the availability of a Clock.

**Special case "Pure Local Time Base":**

• Absolute, which is based on a GPS based time.

• Relative, starting at zero when the ECU begins its operation.

<span id="page-9-1"></span>**2.2.3 Time Base**

operating.

Bases are not supported.

10 of 69

<span id="page-9-2"></span>**2.2.4 Synchronized Time Base**

Platform

at different processing entities. A Synchronized Time Base can be achieved by time protocols or time agreement protocols that derive the Synchronized Time Base in a defined way from one or more physical Time Bases (e.g. Network Time Protocol (NTP)). The synchronization will apply to the clock rate and optionally also to the Time Base

A Synchronized Time Base allows synchronized action of the processing units. Syn-

More than one Synchronized Time Base can exist at one processing unit, e.g. a NTP node will have the Synchronized Time Base retrieved from NTP in the network cluster but might also have a Synchronized Time Base derived from the time provided by a UTC time server (which is based on a set of atomic clocks). Both Synchronized Time Bases will probably have slightly different rates, and there is no relationship defined

**Definition:** An Offset Time Base is a Time Base existing at a processing entity (actor / processor / node of a distributed system). An Offset Time Base depends on one particular Synchronized Time Base, therefore it is synchronized with the same Time

An Offset Time Base holds an offset value relative to the Time Base of its underlying Synchronized TBR. Therefore, it provides to the Application a time base with a value of its underlying Synchronized TBR plus the Offset value it holds. Since an Offset Time Base receives its time value from the same TSP as its underlying Synchronized TBR,

**Definition:** A Time Base Provider is the role that a TSP module takes for a given Time Base. Therefore a TSP module can contain one or more Time Base providers. Time Base providers are either of type importer or exporter, whereas an importer acts as Time Slave and an exporter acts as Time Master. A Time Gateway consists of one Time Base importer and one or more Time Base exporters for a given Time Base. In order to limit the terminology, importers are denoted as slaves and exporters are

**Definition:** A Time Communication Port is a physical communication interface (in Classic Platform coverable by the item: Physical Connector) at an ECU which is used to

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

it will present the same rate deviation and correction properties.

chronized Time Bases are often called "Global Time".

absolute value.

between their absolute values.

Base Source as its underlying TBR.

<span id="page-10-1"></span>**2.2.6 Time Base Provider**

denoted as masters.

<span id="page-10-2"></span>**2.2.7 Time Communication Port**

transport time information.

11 of 69

<span id="page-10-0"></span>**2.2.5 Offset Time Base**

Platform

**Definition:** A Time Communication Service is an interaction between Time Bases which is performed by Time Base providers. Time communication services are message based between a Time Master and one or more Time Slaves or between one

The following figure shows a network topology example and the related terminology.

**Figure 2.1: Terminology Example**

• To update the Time Base maintained by a TBR, according to application

This kind of Application autonomously calls the TS either:

This feature will be provided at a later release/version of the TS.

This feature will be provided at a later release/version of the TS.

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

• To read time information from the TBRs

<span id="page-11-0"></span>**2.2.8 Time Communication Service**

Time Slave and his Time Master.

<span id="page-11-1"></span>**2.2.9 Time Base Application**

information.

2. **Triggered Application**

3. **Notification Application**

12 of 69

1. **Active Application**

Platform

**Definition:** A Time Domain denotes which components (e.g. nodes, communication systems) are linked to a certain Time Base. A Time Domain can contain zero or more Time Sub-Domains. If the timing hierarchy of a Time Domain contains no Time Gateways, i.e. all nodes are connected to the same bus system, then there is no dedicated

**Definition:** A Time Gateway is a set of entities where one entity is acting as Time Slave for a certain Time Base. The other (one or more) entities are acting as Time Masters which are distributing this Time Base to sets of Time Slaves. A Timesync ECU can

**Definition:** The Time Hierarchy describes how a certain Time Base is distributed, starting at the Global Time Master and being distributed across various Time Gateways

**Definition:** A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain segment of a

If a Time Master is also the owner of the Time Base then he is the Global Time Master. A Time Gateway typically consists of one Time Slave and one or more Time Masters. When mapping time entities to real ECUs it has to be noted, that an ECU could be Time Master (or even Global Time Master) for one Time Base and Time Slave for another

A Pure Local Time Master is an entity which is the master of a Pure Local Time Base

**Definition:** A Time Slave is an entity, which is the recipient for a certain Time Base within a certain segment of a communication network, being a consumer for this Time

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

and which therefore does not propagate this Time Base to any Time Slave.

communication network, being a source for this Time Base.

Time Sub-Domain which otherwise would be equal to the Time Domain itself.

<span id="page-12-0"></span>**2.2.10 Time Domain**

<span id="page-12-1"></span>**2.2.11 Time Gateway**

<span id="page-12-2"></span>**2.2.12 Time Hierarchy**

<span id="page-12-3"></span>**2.2.13 Time Master**

Time Base.

Base.

13 of 69

<span id="page-12-4"></span>**2.2.14 Time Slave**

contain multiple Time Gateways.

(if present) to various Time Slaves.

**Special case "Pure Local Time Master":**

Platform

**Definition:** A Time Sub-Domain denotes which components (e.g. nodes) are linked to

**Definition:** A Timesync ECU is an ECU which is part of a Time Domain by containing

**Definition:** TSP modules are bus specific modules to receive or transmit time information on bus systems by applying bus specific mechanisms. A Timesync module can

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

a certain Time Base, whereas the scope is limited to one communication bus.

<span id="page-13-0"></span>**2.2.15 Time Sub-domain**

<span id="page-13-1"></span>**2.2.16 Timesync ECU**

<span id="page-13-2"></span>**2.2.17 TSP Module**

14 of 69

one or more Time Slaves or Time Masters.

serve multiple communication buses of the same type.

Platform

<span id="page-14-0"></span>**3 Related documentation**

AUTOSAR\_PRS\_TimeSync

<span id="page-14-5"></span>[3] Explanation of ara::com API

AUTOSAR\_TR\_Glossary

<span id="page-14-6"></span>[4] Glossary

AUTOSAR\_EXP\_ARAComAPI

AUTOSAR\_SWS\_BSWGeneral

<span id="page-14-8"></span>[6] Functional Cluster Shortnames

AUTOSAR\_RS\_TimeSync

<span id="page-14-2"></span>**3.2 Related specification**

General], which is also valid for TS.

quired specification for TS.

15 of 69

<http://www.iso.org>

<span id="page-14-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-14-4"></span>[2] Specification of Synchronized Time-Base Manager AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-14-7"></span>[5] General Specification of Basic Software Modules

AUTOSAR\_TR\_FunctionalClusterShortnames

(POSIX(R)) Base Specifications, Issue 7

<span id="page-14-13"></span>[11] Specification of Communication Management

<http://pubs.opengroup.org/onlinepubs/9699919799/>

<span id="page-14-12"></span>[10] Specification of Time Synchronization over Ethernet AUTOSAR\_SWS\_TimeSyncOverEthernet

AUTOSAR\_SWS\_CommunicationManagement

<span id="page-14-9"></span>[7] Requirements on Time Synchronization for Adaptive Platform

<span id="page-14-10"></span>[8] ISO/IEC 14882:2011, Information technology – Programming languages – C++

<span id="page-14-11"></span>[9] Standard for Information Technology–Portable Operating System Interface

AUTOSAR provides a General Specification on Basic Software modules [\[5,](#page-14-7) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-14-3"></span>[1] Protocol Requirements on Time Synchronization for Adaptive Platform

Platform

<span id="page-15-0"></span>**4 Constraints and assumptions**

Please refer to the corresponding model elements.

modules) are out of the scope of this module.

<span id="page-15-5"></span>**4.2 Applicability to car domains**

The Time Synchronization module is bound to Adaptive Platform Systems.

Applications should not get any handle for Time Base Resources).

For the TS, it is necessary that at least there is one TBR in the system, otherwise no functionality can be provided to the Adaptive Applications (i.e. the Adaptive

API design is not fully compliant to Adaptive Platform Design Rules which request the

Time Gateway functionality is currently not in scope of the Time Synchronization mod-

Errors, which occurred during Global Time establishment and which are not caused by the module itself (i.e. loss of PTP global time is not an issue of the TS but of the TSP

The concept is targeted at supporting time-critical automotive applications. This does not mean that the concept has all that is required by such systems though, but crucial timing-related features which cannot be deferred to implementation are considered.

In the case where the TSP is based on Ethernet, the protocol to be used is defined in

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-15-1"></span>**4.1 Limitations**

usage of UpperCamelCase.

<span id="page-15-2"></span>**4.1.1 Configuration**

<span id="page-15-3"></span>**4.1.2 Time Gateway**

<span id="page-15-4"></span>**4.1.3 Out of Scope**

ule for the Adaptive Platform.

<span id="page-15-6"></span>**4.3 Recommendation**

the PRS (see [\[1\]](#page-14-3)).

16 of 69

Platform

<span id="page-16-0"></span>**5 Dependencies to other modules**

TS is part of the ara::tsync [\[6\]](#page-14-8) namespace.

17 of 69

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Platform

The following tables reference the requirements specified in the Requirements on Time

Please note that if column "Satisfied by" is empty for a specific requirement this means

Synchronization for Adaptive Platform [\[7\]](#page-14-9) and links to the fulfillment of these.

<span id="page-17-0"></span>**6 Requirements Tracing**

that this requirement is not fulfilled by this document.

<span id="page-17-1"></span>**[RS\_TS\_00001]** The configuration shall allow the

<span id="page-17-6"></span>**[RS\_TS\_00002]** The Implementation of Time

Base

<span id="page-17-2"></span>**[RS\_TS\_00003]** The Implementation of Time

startup

<span id="page-17-3"></span>**[RS\_TS\_00004]** The Implementation of Time

<span id="page-17-4"></span>**[RS\_TS\_00005]** The Implementation of Time

<span id="page-17-5"></span>**[RS\_TS\_00007]** The Implementation of Time

18 of 69

**Requirement Description Satisfied by**

roles for a Time Base

TS module to support different

Synchronization, independently of the Role it is acting as, shall always maintain its own Time

Synchronization shall initialize the Local Time Base with zero at

Synchronization shall initialize the Global Time Base with a configurable startup value.

Synchronization shall allow customers to have access to the Synchronized Time Base

synchronize the Time Base of a Time Slave, on reception of a

— AUTOSAR CONFIDENTIAL —

Synchronization shall

Time Master value

Platform

AUTOSAR AP Release 18-10

[\[SWS\\_TS\\_00001\]](#page-44-1) [\[SWS\\_TS\\_00008\]](#page-28-4) [\[SWS\\_TS\\_00009\]](#page-28-5) [\[SWS\\_TS\\_00088\]](#page-49-3) [\[SWS\\_TS\\_00091\]](#page-53-2) [\[SWS\\_TS\\_00092\]](#page-50-2) [\[SWS\\_TS\\_00094\]](#page-42-3) [\[SWS\\_TS\\_00103\]](#page-47-1) [\[SWS\\_TS\\_00104\]](#page-48-1) [\[SWS\\_TS\\_00105\]](#page-48-2) [\[SWS\\_TS\\_00106\]](#page-48-3) [\[SWS\\_TS\\_00107\]](#page-48-4) [\[SWS\\_TS\\_00109\]](#page-48-5) [\[SWS\\_TS\\_00110\]](#page-48-6) [\[SWS\\_TS\\_00112\]](#page-54-2) [\[SWS\\_TS\\_00113\]](#page-55-2) [\[SWS\\_TS\\_00114\]](#page-55-3) [\[SWS\\_TS\\_00115\]](#page-43-4) [\[SWS\\_TS\\_00132\]](#page-24-4) [\[SWS\\_TS\\_00133\]](#page-30-2) [\[SWS\\_TS\\_00134\]](#page-30-3) [\[SWS\\_TS\\_00150\]](#page-54-3) [\[SWS\\_TS\\_00152\]](#page-56-2) [\[SWS\\_TS\\_00154\]](#page-57-2)

[\[SWS\\_TS\\_00023\]](#page-30-4) [\[SWS\\_TS\\_00029\]](#page-33-3) [\[SWS\\_TS\\_00037\]](#page-33-4) [\[SWS\\_TS\\_00038\]](#page-33-5) [\[SWS\\_TS\\_00039\]](#page-33-6) [\[SWS\\_TS\\_00040\]](#page-33-7) [\[SWS\\_TS\\_00041\]](#page-34-0) [\[SWS\\_TS\\_00042\]](#page-34-1) [\[SWS\\_TS\\_00091\]](#page-53-2) [\[SWS\\_TS\\_00092\]](#page-50-2) [\[SWS\\_TS\\_00097\]](#page-52-2) [\[SWS\\_TS\\_00102\]](#page-47-2) [\[SWS\\_TS\\_00108\]](#page-47-3) [\[SWS\\_TS\\_00150\]](#page-54-3) [\[SWS\\_TS\\_00152\]](#page-56-2) [\[SWS\\_TS\\_00154\]](#page-57-2)

[\[SWS\\_TS\\_00002\]](#page-44-2) [\[SWS\\_TS\\_00014\]](#page-29-5) [\[SWS\\_TS\\_00022\]](#page-30-5) [\[SWS\\_TS\\_00031\]](#page-52-3) [\[SWS\\_TS\\_00090\]](#page-50-3) [\[SWS\\_TS\\_00128\]](#page-53-3) [\[SWS\\_TS\\_00151\]](#page-55-4) [\[SWS\\_TS\\_00153\]](#page-56-3)

[\[SWS\\_TS\\_00019\]](#page-29-6) [\[SWS\\_TS\\_00037\]](#page-33-4)

[\[SWS\\_TS\\_00006\]](#page-26-6)

[\[SWS\\_TS\\_00135\]](#page-26-7)

[\[SWS\\_TS\\_00168\]](#page-43-5)

[\[SWS\\_TS\\_00042\]](#page-34-1)

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

[\[SWS\\_TS\\_00141\]](#page-31-7)

[\[SWS\\_TS\\_00114\]](#page-55-3)

[\[SWS\\_TS\\_00113\]](#page-55-2)

[\[SWS\\_TS\\_00144\]](#page-23-1)

**Requirement Description Satisfied by**

Synchronization shall maintain the synchronization status of a

Synchronization shall allow customer on master side to set

Synchronization shall allow customers on master side to trigger time transmission by the

Synchronization shall allow customers and TSP modules to read the offset value of an Offset

Synchronization shall allow the customers and TSP modules to set the offset value of an Offset

Synchronization shall allow customers to read User Data propagated via the TSP

Synchronization shall allow customers to set User Data propagated via the TSP

Synchronization shall notify customers about status events

Synchronization shall notify customers about elapsed pre-defined time span.

— AUTOSAR CONFIDENTIAL —

the Global Time

<span id="page-18-1"></span>**[RS\_TS\_00009]** The Implementation of Time

<span id="page-18-2"></span>**[RS\_TS\_00010]** The Implementation of Time

<span id="page-18-8"></span>**[RS\_TS\_00011]** The Implementation of Time

<span id="page-18-4"></span>**[RS\_TS\_00012]** The Implementation of Time

<span id="page-18-3"></span>**[RS\_TS\_00013]** The Implementation of Time

<span id="page-18-0"></span>**[RS\_TS\_00014]** The Implementation of Time

<span id="page-18-5"></span>**[RS\_TS\_00015]** The Implementation of Time

<span id="page-18-6"></span>**[RS\_TS\_00016]** The Implementation of Time

<span id="page-18-7"></span>**[RS\_TS\_00017]** The Implementation of Time

19 of 69

modules.

modules.

TSP module

Time Base

Master Time Base

Time Base

Platform

AUTOSAR AP Release 18-10

[\[SWS\\_TS\\_00007\]](#page-26-8) [\[SWS\\_TS\\_00011\]](#page-32-1) [\[SWS\\_TS\\_00012\]](#page-29-7) [\[SWS\\_TS\\_00020\]](#page-32-2) [\[SWS\\_TS\\_00024\]](#page-30-6) [\[SWS\\_TS\\_00025\]](#page-30-7) [\[SWS\\_TS\\_00027\]](#page-31-2) [\[SWS\\_TS\\_00028\]](#page-31-3) [\[SWS\\_TS\\_00030\]](#page-31-4) [\[SWS\\_TS\\_00032\]](#page-32-3) [\[SWS\\_TS\\_00033\]](#page-32-4) [\[SWS\\_TS\\_00034\]](#page-32-5) [\[SWS\\_TS\\_00035\]](#page-32-6) [\[SWS\\_TS\\_00036\]](#page-32-7) [\[SWS\\_TS\\_00067\]](#page-40-4) [\[SWS\\_TS\\_00087\]](#page-46-2) [\[SWS\\_TS\\_00139\]](#page-31-5) [\[SWS\\_TS\\_00140\]](#page-31-6)

[\[SWS\\_TS\\_00013\]](#page-29-8) [\[SWS\\_TS\\_00018\]](#page-29-9) [\[SWS\\_TS\\_00098\]](#page-46-3) [\[SWS\\_TS\\_00099\]](#page-47-4) [\[SWS\\_TS\\_00100\]](#page-47-5) [\[SWS\\_TS\\_00101\]](#page-47-6) [\[SWS\\_TS\\_00102\]](#page-47-2) [\[SWS\\_TS\\_00103\]](#page-47-1) [\[SWS\\_TS\\_00104\]](#page-48-1) [\[SWS\\_TS\\_00105\]](#page-48-2) [\[SWS\\_TS\\_00106\]](#page-48-3) [\[SWS\\_TS\\_00107\]](#page-48-4) [\[SWS\\_TS\\_00108\]](#page-47-3) [\[SWS\\_TS\\_00110\]](#page-48-6)

[\[SWS\\_TS\\_00103\]](#page-47-1) [\[SWS\\_TS\\_00104\]](#page-48-1) [\[SWS\\_TS\\_00105\]](#page-48-2) [\[SWS\\_TS\\_00106\]](#page-48-3) [\[SWS\\_TS\\_00107\]](#page-48-4) [\[SWS\\_TS\\_00110\]](#page-48-6)

[\[SWS\\_TS\\_00017\]](#page-29-10) [\[SWS\\_TS\\_00095\]](#page-50-4)

[\[SWS\\_TS\\_00016\]](#page-29-11) [\[SWS\\_TS\\_00055\]](#page-36-1) [\[SWS\\_TS\\_00056\]](#page-36-2) [\[SWS\\_TS\\_00057\]](#page-36-3) [\[SWS\\_TS\\_00058\]](#page-37-1) [\[SWS\\_TS\\_00059\]](#page-37-2) [\[SWS\\_TS\\_00060\]](#page-37-3) [\[SWS\\_TS\\_00112\]](#page-54-2)

[\[SWS\\_TS\\_00119\]](#page-58-2) [\[SWS\\_TS\\_00120\]](#page-58-3)

[\[SWS\\_TS\\_00021\]](#page-30-8) [\[SWS\\_TS\\_00088\]](#page-49-3)

[\[SWS\\_TS\\_00064\]](#page-39-6) [\[SWS\\_TS\\_00068\]](#page-44-3)

[\[SWS\\_TS\\_00064\]](#page-39-6) [\[SWS\\_TS\\_00068\]](#page-44-3)

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

[\[SWS\\_TS\\_00142\]](#page-34-6)

[\[SWS\\_TS\\_00195\]](#page-51-3)

**Requirement Description Satisfied by**

Synchronization shall support

Synchronization shall support damping offset correction

Synchronization shall provide interfaces to query the synchronization status

Synchronization shall support

Synchronization shall offer interfaces able to handle std::chrono data types.

Synchronization shall provide to the customers a specific API per type of Time Base Resource

— AUTOSAR CONFIDENTIAL —

<span id="page-19-4"></span>**[RS\_TS\_00018]** The Implementation of Time

<span id="page-19-5"></span>**[RS\_TS\_00019]** The Implementation of Time

<span id="page-19-0"></span>**[RS\_TS\_00021]** The Implementation of Time

<span id="page-19-1"></span>**[RS\_TS\_00022]** The Implementation of Time

<span id="page-19-2"></span>**[RS\_TS\_00023]** The Implementation of Time

<span id="page-19-3"></span>**[RS\_TS\_00026]** The Implementation of Time

20 of 69

custom clocks

rate correction

Platform

AUTOSAR AP Release 18-10

[\[SWS\\_TS\\_00029\]](#page-33-3) [\[SWS\\_TS\\_00037\]](#page-33-4) [\[SWS\\_TS\\_00038\]](#page-33-5) [\[SWS\\_TS\\_00039\]](#page-33-6) [\[SWS\\_TS\\_00040\]](#page-33-7) [\[SWS\\_TS\\_00041\]](#page-34-0) [\[SWS\\_TS\\_00042\]](#page-34-1) [\[SWS\\_TS\\_00043\]](#page-34-2) [\[SWS\\_TS\\_00044\]](#page-34-3) [\[SWS\\_TS\\_00045\]](#page-34-4) [\[SWS\\_TS\\_00046\]](#page-34-5) [\[SWS\\_TS\\_00047\]](#page-35-0) [\[SWS\\_TS\\_00048\]](#page-35-1) [\[SWS\\_TS\\_00049\]](#page-35-2) [\[SWS\\_TS\\_00050\]](#page-35-3) [\[SWS\\_TS\\_00051\]](#page-35-4) [\[SWS\\_TS\\_00052\]](#page-35-5) [\[SWS\\_TS\\_00053\]](#page-35-6) [\[SWS\\_TS\\_00054\]](#page-35-7) [\[SWS\\_TS\\_00061\]](#page-37-4) [\[SWS\\_TS\\_00062\]](#page-37-5) [\[SWS\\_TS\\_00063\]](#page-38-2) [\[SWS\\_TS\\_00070\]](#page-35-8) [\[SWS\\_TS\\_00071\]](#page-35-9) [\[SWS\\_TS\\_00084\]](#page-45-3) [\[SWS\\_TS\\_00109\]](#page-48-5)

[\[SWS\\_TS\\_00042\]](#page-34-1) [\[SWS\\_TS\\_00045\]](#page-34-4) [\[SWS\\_TS\\_00050\]](#page-35-3) [\[SWS\\_TS\\_00051\]](#page-35-4) [\[SWS\\_TS\\_00052\]](#page-35-5) [\[SWS\\_TS\\_00054\]](#page-35-7) [\[SWS\\_TS\\_00056\]](#page-36-2) [\[SWS\\_TS\\_00057\]](#page-36-3) [\[SWS\\_TS\\_00058\]](#page-37-1) [\[SWS\\_TS\\_00071\]](#page-35-9)

[\[SWS\\_TS\\_00005\]](#page-23-2) [\[SWS\\_TS\\_00035\]](#page-32-6) [\[SWS\\_TS\\_00086\]](#page-45-4) [\[SWS\\_TS\\_00118\]](#page-57-3) [\[SWS\\_TS\\_00119\]](#page-58-2) [\[SWS\\_TS\\_00120\]](#page-58-3) [\[SWS\\_TS\\_00121\]](#page-58-4) [\[SWS\\_TS\\_00122\]](#page-59-3) [\[SWS\\_TS\\_00123\]](#page-59-4) [\[SWS\\_TS\\_00124\]](#page-43-6) [\[SWS\\_TS\\_00125\]](#page-59-5) [\[SWS\\_TS\\_00126\]](#page-60-1) [\[SWS\\_TS\\_00127\]](#page-60-2) [\[SWS\\_TS\\_00129\]](#page-60-3) [\[SWS\\_TS\\_00130\]](#page-61-2) [\[SWS\\_TS\\_00131\]](#page-60-4) [\[SWS\\_TS\\_00136\]](#page-31-8) [\[SWS\\_TS\\_00137\]](#page-31-9) [\[SWS\\_TS\\_00138\]](#page-31-10) [\[SWS\\_TS\\_00143\]](#page-61-3) [\[SWS\\_TS\\_00145\]](#page-61-4) [\[SWS\\_TS\\_00149\]](#page-59-6)

[\[SWS\\_TS\\_00001\]](#page-44-1) [\[SWS\\_TS\\_00078\]](#page-41-2) [\[SWS\\_TS\\_00132\]](#page-24-4) [\[SWS\\_TS\\_00188\]](#page-49-4)

[\[SWS\\_TS\\_00014\]](#page-29-5) [\[SWS\\_TS\\_00015\]](#page-29-12) [\[SWS\\_TS\\_00078\]](#page-41-2) [\[SWS\\_TS\\_00157\]](#page-24-5)

[\[SWS\\_TS\\_00031\]](#page-52-3) [\[SWS\\_TS\\_00065\]](#page-39-7) [\[SWS\\_TS\\_00066\]](#page-40-5) [\[SWS\\_TS\\_00069\]](#page-39-8) [\[SWS\\_TS\\_00072\]](#page-39-9) [\[SWS\\_TS\\_00085\]](#page-45-5) [\[SWS\\_TS\\_00088\]](#page-49-3) [\[SWS\\_TS\\_00090\]](#page-50-3) [\[SWS\\_TS\\_00093\]](#page-46-4) [\[SWS\\_TS\\_00094\]](#page-42-3) [\[SWS\\_TS\\_00096\]](#page-51-4) [\[SWS\\_TS\\_00098\]](#page-46-3) [\[SWS\\_TS\\_00099\]](#page-47-4) [\[SWS\\_TS\\_00100\]](#page-47-5) [\[SWS\\_TS\\_00101\]](#page-47-6) [\[SWS\\_TS\\_00102\]](#page-47-2) [\[SWS\\_TS\\_00103\]](#page-47-1) [\[SWS\\_TS\\_00104\]](#page-48-1) [\[SWS\\_TS\\_00105\]](#page-48-2) [\[SWS\\_TS\\_00106\]](#page-48-3) [\[SWS\\_TS\\_00107\]](#page-48-4) [\[SWS\\_TS\\_00108\]](#page-47-3) [\[SWS\\_TS\\_00109\]](#page-48-5) [\[SWS\\_TS\\_00110\]](#page-48-6)

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

21 of 69

Platform

AUTOSAR AP Release 18-10

[\[SWS\\_TS\\_00111\]](#page-53-4) [\[SWS\\_TS\\_00112\]](#page-54-2) [\[SWS\\_TS\\_00113\]](#page-55-2) [\[SWS\\_TS\\_00114\]](#page-55-3) [\[SWS\\_TS\\_00115\]](#page-43-4) [\[SWS\\_TS\\_00116\]](#page-54-4) [\[SWS\\_TS\\_00117\]](#page-56-4) [\[SWS\\_TS\\_00124\]](#page-43-6) [\[SWS\\_TS\\_00128\]](#page-53-3) [\[SWS\\_TS\\_00133\]](#page-30-2) [\[SWS\\_TS\\_00134\]](#page-30-3) [\[SWS\\_TS\\_00151\]](#page-55-4) [\[SWS\\_TS\\_00153\]](#page-56-3) [\[SWS\\_TS\\_00188\]](#page-49-4)

<span id="page-21-0"></span>**7 Functional specification**

• Construction Behavior (Initialization)

• Startup Behavior

• Shutdown Behavior

• Normal Operation

• Error Classification

<span id="page-21-1"></span>**7.1 General Overview of TS**

• StbM of the Classic Platform

• The Time posix interface [\[9\]](#page-14-11)

API and their equivalent interface in StbM.

*Time Synchronization API - AP StbM - CP*

now StbM\_GetCurrentTime calculateTimeDiff StbM\_GetCurrentTimeDiff setTime StbM\_SetGlobalTime updateTime StbM\_UpdateGlobalTime

setUserData StbM\_SetUserData setOffset StbM\_SetOffset getOffset StbM\_GetOffset

• Error Handling

• Version Check

std::chrono like flavor.

22 of 69

The functional behavior is described under the following specific contexts:

For the Adaptive Platform, three different technologies were considered to fulfill such

After an analysis of the interfaces of these modules and the Time Synchronization features they cover, the motivation is to design a Time Synchronization API that provides a functionality wrapped around the StbM module of the Classic Platform, but with a

The following table shows the interfaces provided to the Application by means of this

5

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Time Synchronization requirements. These technologies were:

• Library chrono - either std::chrono (C++11) or boost::chrono [\[8\]](#page-14-10)

Platform

StbM\_GetTimeBaseUpdateCounter

StbM\_GetTimeLeap

StbM\_GetMasterConfig

4

**Table 7.1: Interface comparison between TS and STBM**

The TS design offers five different Time Base interfaces to the Application. Each Time Base interface is corresponding to a particular Time Base type. Time Base types can

The TS design provides the Application with a specific set of interfaces, according to the type of TBR. In this way, each type of TBR offers specific functionality that is not offered by other TBR or -where applies- it overrides certain functionality according to

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

getRateDeviation StbM\_GetRateDeviation setRateCorrection StbM\_SetRateCorrection

getTimeBaseStatus StbM\_GetTimeBaseStatus

Time Synchronization functionality is offered via the different TBRs.

specific needs or requirements to be fulfilled by the given type of TBR.

[Figure](#page-23-3) [7.1](#page-23-3) depicts the Class Diagram of the Time Base Resources:

startTimer (under methods namespace) StbM\_StartTimer

timeLeap (attribute of the TimeBase Status

updateCounter (attribute of the TimeBase

This information is accessible via the Status

• Master Time Bases

• Slave Time Bases

**–** Offset Master

**–** Offset Slave

• Pure Local Time Base

**–** Synchronized Master

**–** Synchronized Slave

be any of the following - as explained in [chapter](#page-6-0) [1:](#page-6-0)

class)

flags

23 of 69

Status class)

Platform

<span id="page-23-3"></span>**Figure 7.1: Class Diagram of the Time Base Resources.**

<span id="page-23-2"></span>**[SWS\_TS\_00005]** d Every Time Base Resource present in the system shall be able to generate a Status object to be passed to the Application under request. (i.e. Time-

This TimeBaseStatus object contains information relevant to the Time Base Resource it is related to, like status flags, counter of the times the TBR has been updated, time leap information (possibly generated during the last synchronization of the Time

The method isStatusFlagActive() of the class TimeBaseStatus returns the state of the flag that corresponds to the enumeration parameter. The StatusFlag

<span id="page-23-1"></span>**[SWS\_TS\_00144]** d In case the Application wants to retrieve the User Data, it shall do it by means of the getUserData() method of a TimeBaseStatus instance. Please

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

refer to figure 4, as well as to section 7.1.1.1. c*[\(RS\\_TS\\_00014\)](#page-18-0)*

<span id="page-23-0"></span>**7.1.1 Base functionality of every Time Base class**

Each TimeBase provides at least four member functions:

BaseStatus object). c*[\(RS\\_TS\\_00021\)](#page-19-0)*

enum provides the semantical meaning.

Base Resource), etc.

• getType

• now

24 of 69

• getRateDeviation

• getTimeBaseStatus

Platform

This chapter describes briefly the general functionality provided by these methods. Details about the usage and / or behavior of these core methods are given in following

<span id="page-24-4"></span>For any type of TBR, the Application might be interested in querying for the TBR's type.

**[SWS\_TS\_00132]** d For all types of TBR, the getType method shall return a TimeBaseType enumeration value, which denotes its TBR type. c*[\(RS\\_TS\\_00001,](#page-17-1)*

The getRateDeviation method returns, if already calculated, the rate deviation of a

More detailed information about this method is given in the following chapters and in

The now method is very likely the most commonly used by the Applications that interact with TS. This method returns the *time\_point* of a TBR at the time at which it is called.

**[SWS\_TS\_00157]** d An application, obtaining *time\_points* from different TBRs, shall

More detailed information about this method is given in the further chapters and on

The getTimeBaseStatus method provides an instance of a TimeBaseStatus class, which contains all the status-related information at time of calling. The Time-BaseStatus instance and the information it offers, are bound to the type of the TBR from which this method has been called. To be able to have a TimeBaseStatus bound to the type of the TBR, this method has to be templated, and therefore it has to

Additionally to this and since the class TimeBaseStatus contains status information and *time\_point* strictly bounded to a specific type of TBR, this class is implemented

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-24-5"></span>The *time\_point* information returned by this method should be type safe.

not be able to perform arithmetic operations on them. c*[\(RS\\_TS\\_00023\)](#page-19-2)*

be defined and implemented on each of the classes of the different TBRs.

chapters.

*[RS\\_TS\\_00022\)](#page-19-1)*

[chapter](#page-40-0) [8.](#page-40-0)

Chapter 8.

25 of 69

<span id="page-24-2"></span>**7.1.1.3 now method**

<span id="page-24-0"></span>**7.1.1.1 getType method**

<span id="page-24-1"></span>**7.1.1.2 getRateDeviation method**

<span id="page-24-3"></span>**7.1.1.4 getTimeBaseStatus method**

given TBR against the time source it is synchronized to.

Platform

as a template. As a reference to the class, see [Figure](#page-23-3) [7.1](#page-23-3) and for the methods of this

**Figure 7.2: Status Flags Enumeration.**

The status of the TBRs will be encapsulated within an instance of a TimeBaseStatus

• kTimeOut: Indicate whether a synchronization of the time base of the corre-

• kSynchronized: Indicates if the time base of the corresponding TBR has been

• kSyncToGateway: Indicates if the corresponding TBR updates are based on a

• kTimeLeapFuture: Indicates if there has been a time leap jump into the future.

• kDLSActive: Indicates if the DLS is considered in the time base provided by the

The enumeration values serve the only purpose of allowing the Adaptive Applica-

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

• kTimeLeapPast: Indicates if there has been a time leap jump into the past.

• kHasDLS: Indicates if the time base of the corresponding TBR have DLS.

The Application can query for specific status information by means of these flags.

successfully synchronized at least once against its time source.

The meaning of these internal flags (when they are set) are:

Time Gateway below the Global Time Master.

tion to refer to a specific status flag, when querying for its value.

sponding TBR is lost / delayed.

corresponding TBR.

class please refer to [chapter](#page-40-0) [8.](#page-40-0)

<span id="page-25-0"></span>**7.1.2 Status Flags of the TBRs**

class.

26 of 69

TS defines the following status flags.

Platform

Time Synchronization mechanisms and protocols (i.e. [\[10\]](#page-14-12) are out of the Scope of this

This chapter describes the initialization performed by the constructor of the Time Base Resources, in order to prepare the TS module for normal behavior - in other words, to prepare the module for providing to the application developer the synchronized time

When the system starts-up, the TBRs have to set the conditions necessary to start

**[SWS\_TS\_00006]** d The clock of a Time Base and of a Time Base Resource shall be

**[SWS\_TS\_00007]** d Internal elements of Time Base Resources shall be initialized as

<span id="page-26-7"></span>**[SWS\_TS\_00135]** d A clock shall return default values until it is configured the first

A Global Time network consists of a Time Master and at least one Time Slave. For each Time Domain, its Time Master is distributing the Global Time Base to the con-

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Specification, for protocol specification please refer to the PRS (see [\[1\]](#page-14-3)).

<span id="page-26-0"></span>**7.1.3 TS and Synchronization**

<span id="page-26-1"></span>**7.2 Startup behavior**

<span id="page-26-2"></span>**7.2.1 Construction behavior**

<span id="page-26-8"></span>initialized with a configurable value. c*[\(RS\\_TS\\_00003\)](#page-17-2)*

• Status Flags shall be set to zero

• User Data shall be set to zero

• Its clock shall be set to zero.

• Update Counter shall be set to zero

• Time Leap information shall be set to zero

<span id="page-26-6"></span>working with the TBR.

services.

follows:

c*[\(RS\\_TS\\_00009\)](#page-18-1)*

time. c*[\(RS\\_TS\\_00004\)](#page-17-3)*

<span id="page-26-5"></span>**7.4.1 Introduction**

27 of 69

<span id="page-26-3"></span>**7.3 Shutdown behavior**

<span id="page-26-4"></span>**7.4 Normal Operation**

Platform

nected Time Slaves via Time Synchronization messages. The Time Slave corrects the received Global Time Base by considering the Time Stamp at the transmitter side and

The local time of a Slave Time Base will be maintained autonomously up to the point

**Figure 7.3: Global Time Base Distribution.**

The TBRs are present in the System according to a prebuild configuration, which spec-

This prebuild configuration specifies also the type of TBR and in case of Offset Time Base types, it should also specify the Synchronized Time Base Resource they are

The Application gets access to the modeled TBRs in the system by means of a find

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

when it is updated with a new time value from its associated Master Time Base.

the own generated receiver Time Stamp.

<span id="page-27-0"></span>**7.4.1.1 Time Base Resources in the system**

based on.

28 of 69

resources mechanism.

ifies the number of TBRs to be available in the system.

Platform

From the Time Domain point of view, Time Bases are classified in Synchronized, Offset

As already mentioned, TBRs are configured previously to a build. This means that it is not possible to dynamically add new clock types to an already compiled Adaptive Application. It is also not possible to change from one clock type to another one without recompiling, but it is possible to change the underlying resource of a clock during runtime. If there are for instance two SynchSlaveTBs defined in an Adaptive Application, it is not possible to add a third one without recompiling. But these two SynchSlaveTBs can be configured to represent any SynchSlaveTBR in the system

The number of Synchronized Time Bases and Offset Time Bases is not limited by the TS functionality, but by the functional needs of the system to be fulfilled (i.e. the TS does not define a limit of Offset/Synchronized Time Bases identifiers in the system).

<span id="page-28-4"></span>**[SWS\_TS\_00008]** d One Offset Time Base shall depend only on one Synchronized

<span id="page-28-5"></span>**[SWS\_TS\_00009]** d For a Synchronized Time Base it shall be possible to be referenced

Therefore, having an Offset Time Base in the system without a dependency to a Syn-

Pure Local Time Bases will be set and read locally; they behave like Synchronized Time Bases since they progress in time, but they are not synchronized via any TSP

Additionally to the Type of Time Bases, a TBR can act as a Global Time Master, in which case it is the system wide origin for a given Time Base and its values are dis-

In the role of a Time Slave, the TBR updates its internally-maintained local time based on Global Time Base values, which are provided by the corresponding TSP module.

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

The only requirement in regards of the existence of Offset Time Bases states:

during runtime. During compile time the TBRs don't have to be known.

<span id="page-28-0"></span>**7.4.1.2 Types of Time Bases**

Time Base. c*[\(RS\\_TS\\_00001\)](#page-17-1)*

<span id="page-28-2"></span>**7.4.2.1 Global Time Master**

<span id="page-28-3"></span>**7.4.2.2 Time Slave**

29 of 69

module.

chronized Time Base is not possible.

by multiple Offset Time Bases. c*[\(RS\\_TS\\_00001\)](#page-17-1)*

<span id="page-28-1"></span>**7.4.2 Roles of the Time Base Resources**

tributed then via the network to other Time Slaves.

and Pure Local.

Platform

<span id="page-29-0"></span>**7.4.3 Synchronized Time Base Resources**

<span id="page-29-1"></span>**7.4.3.1 Synchronized Master Time Base**

<span id="page-29-2"></span>**7.4.3.2 Synchronized Slave Time Base**

c*[\(RS\\_TS\\_00005,](#page-17-4) [RS\\_TS\\_00023\)](#page-19-2)*

patible to std::chrono. c*[\(RS\\_TS\\_00023\)](#page-19-2)*

<span id="page-29-3"></span>**7.4.4 Offset Time Base Resources**

<span id="page-29-6"></span>exception if such status flag is not set. c*[\(RS\\_TS\\_00010\)](#page-18-2)*

<span id="page-29-4"></span>**7.4.4.1 Offset Master Time Base**

<span id="page-29-10"></span>Time Base. c*[\(RS\\_TS\\_00013\)](#page-18-3)*

Time Base. c*[\(RS\\_TS\\_00012\)](#page-18-4)*

<span id="page-29-12"></span>best suits its requirements.

based on).

30 of 69

*[\(RS\\_TS\\_00010\)](#page-18-2)*

<span id="page-29-7"></span>already received a Global Time Base value or not.

The Synchronized TBRs maintain their local time autonomously, regardless if they have

**[SWS\_TS\_00012]** d If a Synchronized TBR has already received a Global Time Base

<span id="page-29-8"></span>**[SWS\_TS\_00013]** d On a valid invocation of setTime() or updateTime() the Synchronized Master TBR shall update the local time of the corresponding Time Base. c

<span id="page-29-5"></span>**[SWS\_TS\_00014]** d On a valid invocation of now(), a Synchronized TBR shall offer the current Time Base by means of a *time\_point* data type compatible to std::chrono.

In this way, the Application is able to cast the returned *time\_point* to the resolution that

**[SWS\_TS\_00015]** d calculateTimeDiff() shall return a 'duration' data type com-

The calculation of this duration is the result of subtracting the given time point (as parameter) from the referenced Time Base (i.e. the Synchronized TBR this TBR is

<span id="page-29-11"></span>**[SWS\_TS\_00016]** d setOffset() shall update the Offset Time of the corresponding

**[SWS\_TS\_00017]** d getOffset() shall return the Offset Time of the corresponding

<span id="page-29-9"></span>**[SWS\_TS\_00018]** d On invocation of setTime() or updateTime() shall check the kSynchronized status flag of the underlying Synchronized TBR and shall raise an

**[SWS\_TS\_00019]** d If during a call to setTime() or updateTime(), the kSynchronized flag is set, the Offset Master TBR, shall calculate the Offset Time by

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

value its kSynchronized status flag shall be set. c*[\(RS\\_TS\\_00009\)](#page-18-1)*

Platform

obtaining the actual Time Base value of the underlying Synchronized TBR and subtract that from the time point which is passed as parameter. The resulting calculation (e.g. Offset Time) shall be used to maintain the internal clock of the according TBR. c

**[SWS\_TS\_00021]** d The Application that interacts with an Offset Master TBR shall set the User Data whenever it is more convenient by means of the setUserData()

**Note:** For information about the retrieving of the User Data, please refer to section

**[SWS\_TS\_00133]** d The underlying Synchronized TBR can be accessed via the mem-

<span id="page-30-5"></span>**[SWS\_TS\_00022]** d For an Offset Slave TBR, the now() method shall return a time point calculated by adding its offset to the current Time Base of the referenced Time

<span id="page-30-3"></span>**[SWS\_TS\_00134]** d The underlying Synchronized TBR can be accessed via the mem-

**[SWS\_TS\_00023]** d A Pure Local TBR shall maintain the Time Base autonomously. c

Until the setTime() method was called for the first time, a Pure Local TBR will return

**[SWS\_TS\_00024]** d Once the Pure Local TBR has been updated with a new Time

<span id="page-30-7"></span>**[SWS\_TS\_00025]** d For Pure Local TBRs all status flags shall be set to zero, except for the kSynchronized, which shall be set to 1 by a valid invocation of set-Time() or updateTime() and only set to zero during its constructor execution. c

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Base value, its kSynchronized status flag shall be set. c*[\(RS\\_TS\\_00009\)](#page-18-1)*

ber type SynchMasterTimebase. c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00001\)](#page-17-1)*

ber type SynchMasterTimebase. c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00001\)](#page-17-1)*

<span id="page-30-4"></span>Pure Local TBR behaving like an Offset TBR is not supported.

<span id="page-30-8"></span>*[\(RS\\_TS\\_00007\)](#page-17-5)*

<span id="page-30-2"></span>[section](#page-21-1) [7.1.](#page-21-1)

method. c*[\(RS\\_TS\\_00015\)](#page-18-5)*

<span id="page-30-0"></span>**7.4.4.2 Offset Slave Time Base**

<span id="page-30-1"></span>**7.4.4.3 Pure Local Time Base**

<span id="page-30-6"></span>a *time\_point* with duration set to zero.

*[\(RS\\_TS\\_00002\)](#page-17-6)*

*[\(RS\\_TS\\_00009\)](#page-18-1)*

31 of 69

Domain (i.e. Synchronized TBR). c*[\(RS\\_TS\\_00005\)](#page-17-4)*

Platform

<span id="page-31-8"></span>**[SWS\_TS\_00136]** d For any type of TBR, the method getTimeBaseStatus() shall return a new instance of class TimeBaseStatus containing a copy of the status flags

For Offset TBRs, the method getTimeBaseStatus() shall additionally obtain a TimeBaseStatus instance of its underlying Synchronized TBR, adhering to the same

**[SWS\_TS\_00137]** d For Offset TBRs, the method getSynchStatus() of the Time-BaseStatus object associated shall return a copy of another TimeBaseStatus object; the later corresponding to the underlying Synchronized TBR of the associated

<span id="page-31-10"></span>**[SWS\_TS\_00138]** d For Synchronized TBRs, the TimeBaseStatus object associated shall return a copy of itself upon a call of its method getSynchStatus(). c

Usually a Slave Time Base starts its local Time Base from zero. So, after initialization the 1st check against the 'timeLeapFutureThreshold' or the 'timeLeapPastThreshold' would most likely always fail and the kTimeLeapFuture or the kTimeLeapPast status flag would always be set. To avoid this, threshold monitoring should be deactivated.

<span id="page-31-5"></span>**[SWS\_TS\_00139]** d Time leap future monitoring shall be enabled only if time 'time-LeapFutureThreshold' is set different than zero and if the kSynchronized status flag

<span id="page-31-6"></span>**[SWS\_TS\_00140]** d Time leap past monitoring shall be enabled only if time 'timeLeap-PastThreshold' is set different than zero and if the kSynchronized status flag is set.

**[SWS\_TS\_00141]** d If at least one Time Base value has been successfully received (i.e. if the flag kSynchronized is set), then it shall be checked during the update of the Global Time if the time difference between the current and the updated Time Base value exceeds the configured threshold of 'timeLeapFutureThreshold' or 'TimeLeap-

**[SWS\_TS\_00027]** d In case of the new Time Base value exceeding either the 'time-LeapFutureThreshold' or the 'timeLeapPastThreshold', then the corresponding status flag (i.e. kTimeLeapFuture or kTimeLeapPast) shall be set. c*[\(RS\\_TS\\_00009\)](#page-18-1)*

<span id="page-31-3"></span>**[SWS\_TS\_00028]** d If the next number of updates of Time Base values, as defined by parameter 'clearTimeleapCount', are within the threshold of 'timeLeapFutureThreshold' of 'timeLeapPastThreshold' (depending on the case), then the corresponding status flag (i.e. kTimeLeapFuture or kTimeLeapPast) shall be cleared. c

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

and other status information at the point of time of its creation.

<span id="page-31-0"></span>**7.4.5 Synchronization State**

<span id="page-31-9"></span>creation time. c*[\(RS\\_TS\\_00021\)](#page-19-0)*

Offset TBR. c*[\(RS\\_TS\\_00021\)](#page-19-0)*

<span id="page-31-1"></span>**7.4.5.1 Slave Time Bases**

is set. c*[\(RS\\_TS\\_00009\)](#page-18-1)*

<span id="page-31-2"></span>PastThreshold'. c*[\(RS\\_TS\\_00009\)](#page-18-1)*

<span id="page-31-7"></span>c*[\(RS\\_TS\\_00009\)](#page-18-1)*

<span id="page-31-4"></span>*[\(RS\\_TS\\_00009\)](#page-18-1)*

32 of 69

*[\(RS\\_TS\\_00021\)](#page-19-0)*

Platform

**[SWS\_TS\_00030]** d A timeout 'syncLossTimeout' shall be monitored by each Time Slave. The timeout 'SyncLossTimeout' shall be measured from the last update of the

<span id="page-32-3"></span>**[SWS\_TS\_00032]** d If the synchronization loss timeout takes place, the TBR shall set

<span id="page-32-1"></span>**[SWS\_TS\_00011]** d If the synchronization loss timeout takes place, and the TBR in question is updated against a Time Gateway, the TBR shall set the kSyncToGateway

<span id="page-32-4"></span>**[SWS\_TS\_00033]** d The kTimeOut status flag shall be cleared on a successful update of the Time Base (i.e. successful synchronization with/from TSP). c*[\(RS\\_TS\\_00009\)](#page-18-1)*

<span id="page-32-2"></span>**[SWS\_TS\_00020]** d The kSyncToGateway status flag shall be set on every successful update of the Time Base (i.e. successful synchronization with/from TSP), if such update is done against a Time Gateway and it should be cleared otherwise. c

**[SWS\_TS\_00034]** d If the Time Base of a Time Slave is updated, the status flag kSyn-

All TSP Modules are working independently of the TS regarding the handling of the bus-specific Time Synchronization protocol (i.e. autonomous transmission of Timesync

Time information is passed from a TSP to the TBR. Implementation details as well as the interaction of such a TSP with the TBR are outside of the scope of this specifica-

Nevertheless, it might be necessary, that the TBRs provide an interface, based on an updateCounter, to allow the TSP Binding Entity to detect if a TBR has been updated or not and thus may perform an immediate transmission of Timesync messages in

**[SWS\_TS\_00035]** d The updateCounter of a TBR shall have the value range 0 to 255.

**[SWS\_TS\_00036]** d On a valid invocation of setTime, or a valid update of the Time Base, the TBR shall increment its updateCounter by 1. At 255 it shall wrap around to

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Time Base (i.e. last synchronization with/from TSP). c*[\(RS\\_TS\\_00009\)](#page-18-1)*

the kTimeOut status flag. c*[\(RS\\_TS\\_00009\)](#page-18-1)*

chronized shall be set. c*[\(RS\\_TS\\_00009\)](#page-18-1)*

<span id="page-32-0"></span>**7.4.6 Immediate Time Synchronization**

tion(, for protocol specification please refer to [\[1\]](#page-14-3)).

<span id="page-32-6"></span>order to speed up re-synchronization.

<span id="page-32-7"></span>c*[\(RS\\_TS\\_00009,](#page-18-1) [RS\\_TS\\_00021\)](#page-19-0)*

0. c*[\(RS\\_TS\\_00009\)](#page-18-1)*

33 of 69

Note: Once the status flag is set, it will never be cleared.

status flag. c*[\(RS\\_TS\\_00009\)](#page-18-1)*

<span id="page-32-5"></span>*[\(RS\\_TS\\_00009\)](#page-18-1)*

messages on the bus).

Platform

User Data is part of each Time Base. User Data is set by the Global Time Master of

User Data can be used to characterize the Time Base, e.g., regarding the quality of the

User Data consists of a vector of bytes. Due to the frame format of various Timesync messages it might not be possible to transmit the complete vector on every bus system. It is the responsibility of the system designer to use only those User Data bytes in the

TS provides the ability for Time Slaves to perform Rate and Offset Correction of the

For Global Time Masters, the TS provides the ability to perform Rate Correction of their

Rate Correction detects and eliminates rate deviations of local instances of Time Bases and of Offset Time Bases. Rate Correction determines the rate deviation in the scope of a measurement. This rate deviation is used as correction factor which the TBR uses

**[SWS\_TS\_00037]** d The TBR shall not perform Rate Correction if the measurement duration parameter 'RateDevMeasurementDuration' is *false*. c*[\(RS\\_TS\\_00002,](#page-17-6)*

**[SWS\_TS\_00038]** d For Rate Correction measurements, the TBR shall evaluate state changes of the kTimeLeapFuture and the kTimeLeapPast status flags during measurements. The TBR shall discard the measurement if any of these flags state

<span id="page-33-3"></span>**[SWS\_TS\_00029]** d For Rate Correction measurements, the TBR shall evaluate state changes of the kSyncToGateway flag during measurements. The TBR shall discard the measurement if the state of this flag changes. c*[\(RS\\_TS\\_00002,](#page-17-6) [RS\\_TS\\_00018\)](#page-19-4)*

<span id="page-33-6"></span>**[SWS\_TS\_00039]** d For Rate Correction measurements, the TBR shall evaluate state changes of the kTimeOut status flag during measurements. The TBR shall discard

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-33-7"></span>the measurement if the flag state changes. c*[\(RS\\_TS\\_00002,](#page-17-6) [RS\\_TS\\_00018\)](#page-19-4)*

<span id="page-33-4"></span>to correct the Time Base's time whenever it is read (e.g. in the scope of now()).

each Time Base and distributed as part of the Timesync messages.

underlying clock source or regarding the progress of time.

vector that can be distributed inside the vehicle network.

Synchronized TBR and Rate Correction of an Offset Time Base.

Time correction can be configured individually for each Time Base.

<span id="page-33-2"></span>**7.4.8.1 Rate Correction for Time Slaves**

changes. c*[\(RS\\_TS\\_00002,](#page-17-6) [RS\\_TS\\_00018\)](#page-19-4)*

<span id="page-33-5"></span>*[RS\\_TS\\_00007,](#page-17-5) [RS\\_TS\\_00018\)](#page-19-4)*

<span id="page-33-0"></span>**7.4.7 User Data**

<span id="page-33-1"></span>**7.4.8 Time Correction**

Time Base(s).

34 of 69

Platform

**[SWS\_TS\_00040]** d For Rate Correction measurements, the TBR shall evaluate the kTimeLeapFuture and the kTimeLeapPast status flags during the start of a measurement. The TBR shall not start a Rate Correction measurement when any of these

**[SWS\_TS\_00041]** d The TBR shall perform Rate Correction measurements to deter-

<span id="page-34-1"></span>**[SWS\_TS\_00042]** d The TBR shall perform Rate Correction measurements continu-

The start and end of measurements is always triggered by (and aligned to) the reception of time values for Synchronized or Offset Time Bases. c*[\(RS\\_TS\\_00002,](#page-17-6)*

**Figure 7.4: Visualization of two parallel measurements.**

<span id="page-34-2"></span>**[SWS\_TS\_00043]** d During runtime, the Synchronized TBR shall determine the timespan of a Rate Correction measurement on the basis of its own clock. c*[\(RS\\_TS\\_00018\)](#page-19-4)*

<span id="page-34-6"></span>**[SWS\_TS\_00142]** d During runtime, the Offset TBR shall determine the timespan of a Rate Correction measurement on the basis of its associated Synchronized TBR's

**[SWS\_TS\_00044]** d The TBR shall perform as many simultaneous Rate Correction measurements as configured by the parameter 'RateCorrectionsPerMeasurementDu-

**[SWS\_TS\_00045]** d Simultaneous Rate Correction measurements shall be started with a defined offset (ton) to yield Rate Corrections evenly distributed over the measurement duration. The value will be calculated according to the following formula: to<sup>n</sup> = n \* (rateDevMeasurementDuration / RateCorrectionPerMeasurementDuration) (where 'n' is the zero-based index of the current measurement)

**[SWS\_TS\_00046]** d At the start of a Rate Correction measurement, the Synchronized TBR shall take the following time-snapshots in the scope of TSP: c*[\(RS\\_TS\\_00018\)](#page-19-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

• TGStart - Current time of the global Time Base Time Master

ously. The end of a measurement marks the start of the next measurement.

<span id="page-34-0"></span>status flags are set. c*[\(RS\\_TS\\_00002,](#page-17-6) [RS\\_TS\\_00018\)](#page-19-4)*

*[RS\\_TS\\_00007,](#page-17-5) [RS\\_TS\\_00018,](#page-19-4) [RS\\_TS\\_00019\)](#page-19-5)*

<span id="page-34-3"></span>clock. c*[\(RS\\_TS\\_00018\)](#page-19-4)*

<span id="page-34-4"></span>ration'. c*[\(RS\\_TS\\_00018\)](#page-19-4)*

35 of 69

<span id="page-34-5"></span>c*[\(RS\\_TS\\_00018,](#page-19-4) [RS\\_TS\\_00019\)](#page-19-5)*

mine its rate deviation. c*[\(RS\\_TS\\_00002,](#page-17-6) [RS\\_TS\\_00018\)](#page-19-4)*

Platform

• TVStart - Current time of the Virtual Local Time of the associated Time Base.

<span id="page-35-0"></span>**[SWS\_TS\_00047]** d At the start of a Rate correction measurement, the Offset TBR,

• TSStart - Current corrected time provided by the local instance of the associated

• TOStart - Current Offset of the Offset Time Base given as function parameter.

<span id="page-35-1"></span>**[SWS\_TS\_00048]** d At the end of the Rate Correction measurement, the Synchronized

• TVStop - Current time of the Virtual Local Time of the associated Time Base.

<span id="page-35-2"></span>**[SWS\_TS\_00049]** d At the end of the Rate Correction measurement, the Offset TBR

• TSStop - Current corrected time provided by the local instance of the associated

• TOStop - Current Offset of the Offset Time Base given as function parameter.

<span id="page-35-3"></span>**[SWS\_TS\_00050]** d At the end of a Rate Correction measurement, the Synchronized TBR shall calculate the resulting correction rate (rrc) according to the following formula: rrc = (TGStop - TGStart) / (TVStop- TVStart) c*[\(RS\\_TS\\_00018,](#page-19-4) [RS\\_TS\\_00019\)](#page-19-5)*

**Note:** To determine the resulting rate deviation the value 1 has to be subtracted from

**[SWS\_TS\_00051]** d The last rrc value has to be used until a new value is calculated. c

**[SWS\_TS\_00052]** d Offset TBRs shall not perform yet another rate correction, because

<span id="page-35-6"></span>**[SWS\_TS\_00053]** d On invocation of getRateDeviation() the TBR shall return the cal-

<span id="page-35-8"></span>**[SWS\_TS\_00070]** d If no rate deviation has yet been calculated, getRateDeviation()

**[SWS\_TS\_00054]** d If a valid correction rate (rrc) has been calculated, the Synchro-

**[SWS\_TS\_00071]** d If a valid correction rate (rorc) has been calculated, the Offset TBR

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

this is done by the underlying TBR already. c*[\(RS\\_TS\\_00018,](#page-19-4) [RS\\_TS\\_00019\)](#page-19-5)*

<span id="page-35-9"></span>nized TBR shall apply a Rate Correction. c*[\(RS\\_TS\\_00018,](#page-19-4) [RS\\_TS\\_00019\)](#page-19-5)*

shall apply a Rate Correction. c*[\(RS\\_TS\\_00018,](#page-19-4) [RS\\_TS\\_00019\)](#page-19-5)*

TBR shall take the following time-snapshots in the scope TSP: c*[\(RS\\_TS\\_00018\)](#page-19-4)*

• TGStop - Current time of the Global Time Base Time Master

shall take the following time-snapshots in the scope TSP: c*[\(RS\\_TS\\_00018\)](#page-19-4)*

shall take the following time-snapshots in the scope of TSP: c*[\(RS\\_TS\\_00018\)](#page-19-4)*

Time Base

Time Base

<span id="page-35-5"></span>*[\(RS\\_TS\\_00018,](#page-19-4) [RS\\_TS\\_00019\)](#page-19-5)*

<span id="page-35-7"></span>shall return 0.0. c*[\(RS\\_TS\\_00018\)](#page-19-4)*

culated rate deviation (i.e. rrc-1). c*[\(RS\\_TS\\_00018\)](#page-19-4)*

<span id="page-35-4"></span>rrc.

36 of 69

Platform

Offset Correction eliminates time offsets of local instances of Synchronized Time Bases. This correction takes place whenever the current time is read (e.g. in the scope of now()). The offset is measured when the local instance of the Time Base is

**[SWS\_TS\_00055]** d For Synchronized TBRs, it shall be measured the offset between its local instance of the Time Base and the Global Time Base whenever the Time Base is synchronized in the scope of the function TSP by taking a snapshot of the following

• TLSync = Value of the local instance of the Time Base before the new value of the

<span id="page-36-2"></span>**[SWS\_TS\_00056]** d If the absolute value of the time offset between Global Time Base and local instance of the Time Base (abs(TG - TLSync)) is equal or greater than 'OffsetCorrectionJumpThreshold', the TBR shall calculate the corrected time

- rrc = Most current rate for correcting the local instance of the Time Base c

This correction shall be done whenever the time is read in the scope of the now()

This correction shall be done when the TBR needs to determine the time of the local

**[SWS\_TS\_00057]** d The TBR shall correct absolute time offsets between the Global Time Base and the local instance of the Time Base (abs(TG - TLSync)), which are smaller than the value given by 'OffsetCorrectionJumpThreshold' by temporarily applying an additional rate (roc) to rrc. This rate shall be used for the duration defined by parameter 'OffsetCorrectionAdaptionInterval'. roc is calculated according

- TLSync = Value of the local instance of the Time Base before the new value of the

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

(TL) of its local instance of the Time Base according to the following formula:

<span id="page-36-0"></span>**7.4.8.2 Offset Correction for Time Slaves**

<span id="page-36-1"></span>synchronized in the scope of TSP.

Global Time is applied

TL = TG + (TV - TVSync) \* rrc

*[\(RS\\_TS\\_00013,](#page-18-3) [RS\\_TS\\_00019\)](#page-19-5)*

<span id="page-36-3"></span>instance of the Time Base.

to the following formula:

Global Time is applied

37 of 69

roc = (TG - TLSync) / (TCorrInt) + 1

- TCorrInt = OffsetCorrectionAdaptionInterval

**Note:**

**Note:**

method.

- TV = Current value of the Virtual Local Time

- TVSync = Value of the Virtual Local Time

- TG = Received value of the Global Time

• TVSync = Value of the Virtual Local Time

values: c*[\(RS\\_TS\\_00013\)](#page-18-3)*

Platform

- TG = Received value of the Global Time c*[\(RS\\_TS\\_00013,](#page-18-3) [RS\\_TS\\_00019\)](#page-19-5)*

'OffsetCorrectionAdaptionInterval' according to the following formula:

- TLSync = Corrected current value of the local instance of the Time Base

- TV = Current value of the Virtual Local Time of the Time Base

- rrc = Actual rate for correcting the local instance of the Time Base

TL = TLSync + (rrc \* (TV - TVSync) \* roc )

- TVSync = Value of the Virtual Local Time

*[RS\\_TS\\_00019\)](#page-19-5)*

<span id="page-37-2"></span>instance of the Time Base.

Time Bases Resources.

38 of 69

[\[SWS\\_TS\\_00056\]](#page-36-2) c*[\(RS\\_TS\\_00013\)](#page-18-3)*

**Note:**

now().

**Note:**

<span id="page-37-1"></span>**[SWS\_TS\_00058]** d If the absolute time offset between Global Time Base and local instance of the Time Base (abs(TG - TLSync)) is smaller than 'OffsetCorrectionJumpThreshold', the TBR shall calculate the corrected time (TL) of its local instance of the Time Base **within** the period of

- roc = Rate for time offset elimination via Rate Adaption c*[\(RS\\_TS\\_00013,](#page-18-3)*

This correction shall be done whenever the time is read in the scope of these function

This correction shall be done when the TBR needs to determine the time of the local

**[SWS\_TS\_00059]** d If the absolute time offset between the Global Time Base and the local instance of the Time Base (abs(TG - TL)) is smaller than OffsetCorrection-JumpThreshold, the TBR shall calculate the corrected time (TL) of its local instance of the Time Base **after** the period of OffsetCorrectionAdaptionInterval as specified in

<span id="page-37-3"></span>**[SWS\_TS\_00060]** d If OffsetCorrectionJumpThreshold is set to 0, Offset Cor-

Rate correction in Global Time Masters can be applied to Synchronized and Offset

Rate correction is applied by setting a correction factor which the TBR uses to correct the Time Base's time whenever it is transmitted over the network. This happens

<span id="page-37-4"></span>**[SWS\_TS\_00061]** d If 'AllowMasterRateCorrection' equals *true*, an invocation of setRateCorrection() shall set the rate correction value. Otherwise setRateCor-

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

rection shall be performed by Jump Correction only. c*[\(RS\\_TS\\_00013\)](#page-18-3)*

<span id="page-37-5"></span>rection() shall do nothing and throw an exception. c*[\(RS\\_TS\\_00018\)](#page-19-4)*

<span id="page-37-0"></span>**7.4.8.3 Rate Correction for Global Time Masters**

independent of the rate correction done by the slave.

Platform

**[SWS\_TS\_00062]** d The TBR shall apply rate correction, if AllowMasterRateCorrection equals TRUE and a valid rate correction value has been set by setRate-

<span id="page-38-2"></span>**[SWS\_TS\_00063]** d If the absolute value of the rate correction parameter rateCorrection, which is passed to setRateCorrection(), is greater than MasterRateDeviationMax, setRateCorrection() shall set the actually applied rate correction value to either (MasterRateDeviationMax) or (-MasterRateDeviationMax)(depending on sign of rateCorrection). c

**Note:** The actual applied resulting rate will be the passed deviation value + 1. If aligning the rate of one Time Base to the rate of another one, it is possible to use getRateDeviation() and pass the value as argument to setRateCorrection().

*The Application might either request to be notified of status change events for a specific TBR, or request to be notified when a timer, which has been previously set by the*

*Note: Notifications to Application about changes in the status of the Time Base Re-*

The TS allows Notification to Applications to set a Timer using the Method Start-Timer of the methods namespace of a modeled ServiceProxy. The Application uses this method passing as parameter the duration of the timer and a 'callID'.

The method returns Future<> object corresponding to the callID set by the Application. The callID on the Future<> object will be available upon the expiration of the timer. This allows the Application to check for the status of the timer by inquiring

Additionally, the callID available in a Future<> object denotes or identifies which of

Application TimeBaseServiceProxy

**Figure 7.5: Mechanism of Time Notification.**

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

StartTimer(std::chrono::duration<Rep,Period>,uint32 t) std::future<std::uint32-t>

the availability of the callID on the Future<> object.

the possibly multiple timers set by the Application has expired.

*sources is a feature considered to be offered in future version/releases of TS.*

Correction(). c*[\(RS\\_TS\\_00018\)](#page-19-4)*

<span id="page-38-0"></span>**7.4.9 Notification of Applications**

*[\(RS\\_TS\\_00018\)](#page-19-4)*

*Application, expires.*

39 of 69

<span id="page-38-1"></span>**7.4.9.1 Time Notifications**

Platform

<span id="page-39-6"></span>**[SWS\_TS\_00064]** d On invocation of StartTimer() for a Time Notification Application of a Time Base Resource, a measurement of the 'expireTime' (a period of time expressed as a duration data type) shall be performed. c*[\(RS\\_TS\\_00016,](#page-18-6)*

*Note: Notification to Application about changes in the status of the Time Base Re-*

*It is considered to offer Triggering Application functionality in a future version / release*

*It is considered to offer Global Time Precision Measurement Support in a future version*

<span id="page-39-7"></span>**[SWS\_TS\_00065]** d If the application could not obtain a handle during the creation of a TimeBaseConfig via a *findResource*, an exception shall be fired. This can happen, because either no such TB was configured or due to communication errors.c

**[SWS\_TS\_00072]** d An exception shall be fired, if the TimeBaseType of the configuration does not match the one of the TB. E.g. trying to use a SynchSlaveTB config to

**[SWS\_TS\_00069]** d If the Application tries to get a specialized implementation, which do not correspond to the type of TBR, an exception shall be fired.c*[\(RS\\_TS\\_00026\)](#page-19-3)*

*It is considered to offer a Version Check feature in future version / release of TS.*

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*sources is a feature considered to be offered in future version/releases of TS.*

<span id="page-39-2"></span>**7.4.11 Global Time Precision Measurement Support**

*[RS\\_TS\\_00017\)](#page-18-7)*

*of TS.*

*/ release of TS.*

<span id="page-39-9"></span>*[\(RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-39-3"></span>**7.5 Error Handling**

<span id="page-39-8"></span>configure a PureLocalTB. c*[\(RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-39-4"></span>**7.6 Error Classification**

<span id="page-39-5"></span>**7.7 Version Check**

40 of 69

<span id="page-39-0"></span>**7.4.9.2 Status Notifications**

<span id="page-39-1"></span>**7.4.10 Triggering Application**

Platform

1 kSynchSlaveTBType –> Synchronized Slave TB 2 kOffsetMasterTBType –> Offset Master TB 3 kOffsetSlaveTBType –> Offset Slave TB 4 kPureLocalTBType –> Pure Local TB

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

TS defines seven enumeration classes. One enumeration for the Adaptive Application to identify the type of TBRs and one enumeration to classify the status flags of the TBRs. Furthermore there is a specific Identity-enum for every TB to enable

**Figure 8.1: Enumeration defined in the scope of ara::tsync**

<span id="page-40-5"></span>**[SWS\_TS\_00066]** d TimebaseType shall be defined as described in table [8.1.](#page-40-6) c

*Range:* 0 .. 4 0 kSynchMasterTBType –> Synchronized Master TB

TB it is working with or which type of TB reference a particular handle

**Table 8.1: TimeBaseType**

**Figure 8.2: Status Flag enumeration**

— AUTOSAR CONFIDENTIAL —

*Description:* Each value of this enumeration lets the application know which type of

distinction between multiple manifestations of the same clock type.

<span id="page-40-0"></span>**8 API specification**

<span id="page-40-1"></span>**8.1 Type definitions**

<span id="page-40-2"></span>**8.1.1 TimebaseType**

*[\(RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-40-3"></span>**8.1.2 StatusFlag**

<span id="page-40-4"></span>41 of 69

<span id="page-40-6"></span>*Name:* TimeBaseType *Type:* Enumeration

contains.

Platform

**[SWS\_TS\_00067]** d StatusFlag shall be defined as described in table [8.2.](#page-41-3) c

*Description:* Each enumeration represents a flag in the status of a TBR. These flags

kSynchronized kSynchToGateway kTimeLeapFuture kTimeLeapPast kHasDLS kDLSActive

will be set or cleared according to the behavior described in [chapter](#page-21-0) [7](#page-21-0) for

**Table 8.2: StatusFlag**

Time Base Identities are used to locally distinguish between multiple manifestations of the same clock type. Otherwise having for instance two SynchSlaveTBs would be potentially harmful, because the developer could confuse them. By default there is only one enumeral defined. More identities can be defined by static\_casting an integer to the identity (e.g. static\_cast<std::underlying\_type<SynchSlaveIdentity>::type>(1))

**Figure 8.3: Time Base Identities**

In order to be able to rely on std::chrono functionality, the clocks need to be compatible to the std::chrono-clock paradigm. This can be achieved by four member using

**[SWS\_TS\_00078]** d Member type aliases duration, rep, period, time\_point shall be defined as described in table [8.3,](#page-42-4) [8.4,](#page-42-5) [8.5](#page-42-6) and [8.6.](#page-42-7) c

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*[\(RS\\_TS\\_00009\)](#page-18-1)*

<span id="page-41-0"></span>**8.1.3 Identities**

<span id="page-41-1"></span>**8.1.4 Chrono Clock Paradigm**

*[\(RS\\_TS\\_00022,](#page-19-1) [RS\\_TS\\_00023\)](#page-19-2)*

<span id="page-41-2"></span>declaratives.

42 of 69

<span id="page-41-3"></span>*Name:* StatusFlag *Type:* Enumeration

*Range:* 0 .. n 0 kTimeOut

each type of TBR.

Platform

*Syntax:* using duration = std::chrono::duration<Rep,Period>

**Table 8.3: Type alias definition - duration**

*Description:* This member type alias defines the datatype used to store the duration

**Table 8.4: Type alias definition - rep**

*Description:* This member type alias defines the resolution of the stored duration

**Table 8.5: Type alias definition - period**

*Description:* This member type alias defines the time\_point, specific to the clock type.

**Table 8.6: Type alias definition - time\_point**

*Description:* This member type alias refers to the clock that this TB will use to obtain

**Table 8.7: Type alias definition - referenceClock**

<span id="page-42-3"></span>**[SWS\_TS\_00094]** d Member type alias synchSlaveTimebase shall be defined as

*Description:* This member type alias refers to the Synchronized Slave TB this Offset

**Table 8.8: Type alias definition - synchSlaveTimebase**

— AUTOSAR CONFIDENTIAL —

the local time. The default value shall be std::chrono::steady\_clock.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Syntax:* using time\_point = std::chrono::time\_point<Clock,

*Description:* This member type alias defines the resolution of the clock.

*Syntax:* using rep = duration::rep

*Syntax:* using period = duration::period

duration>;

<span id="page-42-1"></span>**8.1.5.1 Master/Slave/PureLocalTB::referenceClock**

<span id="page-42-2"></span>**8.1.5.2 OffsetSlaveTB::synchSlaveTimebase**

<span id="page-42-8"></span>*Type alias name:* synchSlaveTimebase

43 of 69

described in table [8.8.](#page-42-8) c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00001\)](#page-17-1)*

*Syntax:* using referenceClock = ReferenceClock

*Syntax:* using synchSlaveTimebase = SynchSlaveType

Slave TB is based on.

value.

value.

<span id="page-42-4"></span>*Type alias name:* duration

<span id="page-42-5"></span>*Type alias name:* rep

<span id="page-42-6"></span>*Type alias name:* period

<span id="page-42-7"></span>*Type alias name:* time\_point

<span id="page-42-0"></span>**8.1.5 Underlying Time Bases**

*Type alias name:* referenceClock

Platform

<span id="page-43-0"></span>**8.1.5.3 OffsetMasterTB::synchMasterTimebase**

<span id="page-43-7"></span>*Type alias name:* synchMasterTimebase

<span id="page-43-1"></span>**8.1.5.4 TimeBaseStatus::timeBase**

<span id="page-43-8"></span>*Type alias name:* timeBase

<span id="page-43-2"></span>**8.2 Function definitions**

<span id="page-43-9"></span>*Method name:* findResource

*Sync/Async:* Asynchronous

**Parameters (in):** none

**Parameters (out):** none

**Parameters (in-**

**/out):**

44 of 69

methods of the Proxies that are not static.

<span id="page-43-3"></span>**8.2.1 findResource Function Definition**

fined as described in table [8.11.](#page-43-9) c*[\(RS\\_TS\\_00005\)](#page-17-4)*

none

the proxy.

*Syntax:* template <typename ServiceProxy>

table [8.10.](#page-43-8) c*[\(RS\\_TS\\_00021,](#page-19-0) [RS\\_TS\\_00026\)](#page-19-3)*

*Syntax:* using timeBase = TB

on.

described in table [8.9.](#page-43-7) c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-43-4"></span>**[SWS\_TS\_00115]** d Member type alias synchMasterTimebase shall be defined as

*Description:* This member type alias refers to the Synchronized Master TB this Offset

**Table 8.9: Type alias definition - synchMasterTimebase**

<span id="page-43-6"></span>**[SWS\_TS\_00124]** d Member type alias timeBase shall be defined as described in

*Description:* This member type alias refers to the TB this TimeBaseStatus is based

**Table 8.10: Type alias definition - timeBase**

The TS covers the complete set of interfaces of the TBRs and part of the interfaces provided in the Time Base Resource Proxies, the methods namespace as well as the

<span id="page-43-5"></span>**[SWS\_TS\_00168]** d Function findResource in namespace ara::tsync shall be de-

ara::tsync::TimeBaseConfig findResource()

**Return value:** TimeBaseConfig A TimeBaseConfig object that can be used to con-

*Description:* The findResource function takes a ServiceProxy type and returns a Time-

— AUTOSAR CONFIDENTIAL —

figure a local TB type.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

BaseConfig object, which is constructed using the values of the fields of

*Syntax:* using synchMasterTimebase = SynchMasterType

Master TB is based on.

Platform

**Table 8.11: Function definition - findResource**

<span id="page-44-1"></span>**[SWS\_TS\_00001]** d The different TBR types shall be identified by a *TimeBaseType*

**[SWS\_TS\_00002]** d Configurations for TBs, configuring a locally defined type to use a certain TBR, can be obtained by the Application by means of calling *FindResource* on a modeled proxy dedicated for one single Time Base Resource. c*[\(RS\\_TS\\_00005\)](#page-17-4)*

This section includes the Functor within the "methods" namespace. This namespace

For a more detailed information, and only as an explanatory reference of the methods

**Figure 8.4: The "methods" namespace.**

<span id="page-44-3"></span>**[SWS\_TS\_00068]** d Method StartTimer shall be defined as described in table [8.12.](#page-44-4)

*Syntax:* Future<uint32\_t> StartTimer ( std::chrono::duration<Rep, Period> expireTime, uint32\_t callID)

**Parameters (in):** expireTime Duration as defined in C++11 Standard. This rep-

**Return value:** Future<uint32\_t> The timer ID set by the Application will be returned

**Table 8.12: Method definition - StartTimer**

— AUTOSAR CONFIDENTIAL —

*Description:* Once the timer expires, the callID set by Application will be returned, so

expire.

Application).

Asynchronously.

the Application could distinguish by callID, which of the possible multiple

CallID ID assigned to this timer (should be unique to the

resents the amount of time after which the timer will

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

and the mechanics of *FindResource*, please refer to [Figure](#page-63-3) [9.1.](#page-63-3)

<span id="page-44-2"></span>enumeration. c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00022\)](#page-19-1)*

<span id="page-44-0"></span>**8.2.1.1 methods::StartTimer**

c*[\(RS\\_TS\\_00016,](#page-18-6) [RS\\_TS\\_00017\)](#page-18-7)*

*Sync/Async:* Asynchronous

none

timers is expiring.

<span id="page-44-4"></span>*Method name:* StartTimer

**Parameters (in-**

**Parameters (out):** none

**/out):**

45 of 69

is in the scope of ara::tsync.

Platform

<span id="page-45-0"></span>**8.2.2 Common Function Definition of Time Bases**

*Syntax:* static double getRateDeviation()

<span id="page-45-1"></span>**8.2.2.1 getRateDeviation**

table [8.13.](#page-45-6) c*[\(RS\\_TS\\_00018\)](#page-19-4)*

<span id="page-45-6"></span>*Method name:* getRateDeviation

none

<span id="page-45-5"></span>calTB, because it maintains its own time base.

*Sync/Async:* Synchronous

**Parameters (in):** none

**Parameters (out):** none

**Parameters (in-**

*[\(RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-45-2"></span>**8.2.2.2 getTimeBaseStatus**

table [8.14.](#page-45-7) c*[\(RS\\_TS\\_00021\)](#page-19-0)*

<span id="page-45-7"></span>*Method name:* getTimeBaseStatus

*Sync/Async:* Synchronous

**Parameters (in):** none

**Parameters (out):** none

**Parameters (in-**

**/out):**

46 of 69

LocalTB

none

**/out):**

The function definitions in this chapter are to be implemented by every Time Base

specific class/method, please refer to [Figure](#page-23-3) [7.1](#page-23-3) and to [section](#page-21-1) [7.1.](#page-21-1)

For more information on the classes of the Time Bases design and/or to consult a

<span id="page-45-3"></span>**[SWS\_TS\_00084]** d Method getRateDeviation shall be defined as described in

**Return value:** double Value of the current rate deviation of the TBR.

**Table 8.13: Method definition - getRateDeviation**

It is intended, that all the TBRs implement this method. One exception is the PureLo-

**[SWS\_TS\_00085]** d The Pure Local TBRs shall not implement this method. c

<span id="page-45-4"></span>**[SWS\_TS\_00086]** d Method getTimeBaseStatus shall be defined as described in

TimeBaseStatus<TB1, TB2> getTimeBaseStatus()

**Return value:** TimeBaseStatus<TB1,TB2> A TimeBaseStatus object bounded to a spe-

— AUTOSAR CONFIDENTIAL —

cific type of TBR - contains all the status infor-

mation of the TBR.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Syntax:* template<typename TB1, typename TB2 = TB1> static

*Implemented by:* SynchMasterTB, OffsetMasterTB, SynchSlaveTB, OffsetSlaveTB, Pure-

*Implemented by:* SynchMasterTB, OffsetMasterTB, SynchSlaveTB, OffsetSlaveTB

*Description:* Returns a value of the current rate deviation of the TBR

Platform

*Description:* Upon the call of this Method, the TBR will create an object of this class,

• Populate this newly created object with the status information of the TBR

<span id="page-46-4"></span>**[SWS\_TS\_00093]** d Method getType shall be defined as described in table [8.15.](#page-46-5) c

*Implemented by:* SynchMasterTB, OffsetMasterTB, SynchSlaveTB, OffsetSlaveTB, Pure-

*Description:* This Method returns a TimebaseType enumeration value corresponding

**Table 8.15: Method definition - getType**

<span id="page-46-3"></span>**[SWS\_TS\_00098]** d Method setTime shall be defined as described in table [8.16.](#page-46-6) c

— AUTOSAR CONFIDENTIAL —

setTime( std::chrono::time\_point<Clock, Duration>

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Syntax:* template <typename Duration = duration> static void

**Return value:** TimebaseType TimebaseType enumeration value

to the type of the TBR in question.

• Return this newly created -and populated- object to the Application

**Table 8.14: Method definition - getTimeBaseStatus**

the Application.

• create an object of type TimeBaseStatus

c*[\(RS\\_TS\\_00009\)](#page-18-1)*

<span id="page-46-0"></span>**8.2.2.3 getType**

*[\(RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-46-5"></span>*Method name:* getType

**Parameters (in):** none

**Parameters (out):** none

**Parameters (in-**

<span id="page-46-1"></span>**8.2.2.4 setTime**

**/out):**

47 of 69

*Sync/Async:* Synchronous

*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00026\)](#page-19-3)*

*Sync/Async:* Synchronous

<span id="page-46-6"></span>*Method name:* setTime

<span id="page-46-2"></span>**[SWS\_TS\_00087]** d Upon the call of this method, every TBR shall:

*Syntax:* static constexpr TimebaseType getType()

LocalTB

none

timePoint)

*Implemented by:* SynchMasterTB, OffsetMasterTB, PureLocalTB

**Parameters (in):** timePoint New time stamp

which will be bounded to the type of the calling TBR and it will populate all the status information on this newly created object to then return it to

Platform

**Parameters (in-**

<span id="page-47-5"></span>*[RS\\_TS\\_00026\)](#page-19-3)*

**Parameters (out):** none **Return value:** void

c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00010\)](#page-18-2)*

<span id="page-47-0"></span>**8.2.2.5 updateTime**

**Parameters (in-**

**Parameters (out):** none **Return value:** void

**/out):**

48 of 69

<span id="page-47-7"></span>*Method name:* updateTime

*Sync/Async:* Synchronous

none

*Description:* Allows the Application to set the new global time that has to be valid for

**Table 8.16: Method definition - setTime**

<span id="page-47-4"></span>**[SWS\_TS\_00099]** d This method shall have its own implementation in class OffsetMasterTB, SynchMasterTB and in class OffsetMasterTB. c*[\(RS\\_TS\\_00010,](#page-18-2)*

**[SWS\_TS\_00100]** d Implementation of setTime() method in the OffsetMasterTB shall check if the TBR is configured to act as Global Time Base and in case it is, it shall calculate the Offset Time by obtaining the actual Time Base value of the underlying Synchronized Time Base and subtract that from the Absolute Time value which is

<span id="page-47-6"></span>**[SWS\_TS\_00101]** d Implementation of setTime() method in the OffsetMasterTB and in the SynchMasterTB shall check if the TBR is configured to act as a Global Time Base and in case it is not, it shall return to the application without any return type.

<span id="page-47-2"></span>**[SWS\_TS\_00102]** d Implementation of setTime() method in the SynchMasterTB shall check if the TBR is configured to act as Global Time Base and in case it is, it shall update its internal clock according to the value which is passed as parameter in this

**[SWS\_TS\_00108]** d Implementation of setTime() method in the PureLocalTB shall update its internal clock according to the value which is passed as parameter in this

<span id="page-47-1"></span>**[SWS\_TS\_00103]** d Method updateTime shall be defined as described in table [8.17.](#page-47-7)

— AUTOSAR CONFIDENTIAL —

updateTime( std::chrono::time\_point<Clock, Duration>

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Syntax:* template <typename Duration = duration> static void

the system, which will be sent to the TSP.

passed as parameter in this method. c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00010\)](#page-18-2)*

<span id="page-47-3"></span>Method. c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00002\)](#page-17-6)*

Method. c*[\(RS\\_TS\\_00002,](#page-17-6) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00010\)](#page-18-2)*

timePoint)

none

c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00011,](#page-18-8) [RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026\)](#page-19-3)*

*Implemented by:* SynchMasterTB, OffsetMasterTB, PureLocalTB

**Parameters (in):** timePoint New time stamp

**/out):**

Platform

*Description:* Allows the Application to set the new global time that has to be valid for

**Table 8.17: Method definition - updateTime**

<span id="page-48-1"></span>**[SWS\_TS\_00104]** d This method shall be implemented in class OffsetMasterTB, SynchMasterTB and in class PureLocalTB. c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00011,](#page-18-8)*

<span id="page-48-2"></span>**[SWS\_TS\_00105]** d Implementation of updateTime() method in the OffsetMasterTB shall check if the TBR is configured to act as Global Time Base and in case it is, it shall calculate the Offset Time by obtaining the actual Time Base value of the underlying Synchronized Time Base and subtract that from the Absolute Time value which is passed as parameter in this Method. c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00011,](#page-18-8) [RS\\_TS\\_00001,](#page-17-1)*

**[SWS\_TS\_00106]** d Implementation of updateTime() method in the OffsetMasterTB and in the SynchMasterTB shall check if the TBR is configured to act as a Global Time Base and in case it is not, it shall return to the application without any

**[SWS\_TS\_00107]** d Implementation of updateTime() method in the SynchMasterTB shall check if the TBR is configured to act as Global Time Base and in case it is, it shall update its internal clock according to the value which is passed as parameter in this Method. c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00011,](#page-18-8) [RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-48-6"></span>**[SWS\_TS\_00110]** d Implementation of updateTime() method in the PureLocalTB shall update its internal clock according to the value which is passed as parameter in

<span id="page-48-5"></span>**[SWS\_TS\_00109]** d Method setRateCorrection shall be defined as described in

**Parameters (in):** rateCorrection Rate correction that shall be applied during time cal-

**Table 8.18: Method definition - setRateCorrection**

— AUTOSAR CONFIDENTIAL —

culation.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Syntax:* static void setRateCorrection( double rateCorrection)

this Method. c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00011,](#page-18-8) [RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026\)](#page-19-3)*

table [8.18.](#page-48-7) c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00018\)](#page-19-4)*

*Description:* Set the rate correction for a synchronized time base.

<span id="page-48-4"></span>return type. c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00011,](#page-18-8) [RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026\)](#page-19-3)*

immediate transmission of the Global Time.

*[RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-48-0"></span>**8.2.2.6 setRateCorrection**

<span id="page-48-7"></span>*Method name:* setRateCorrection

*Sync/Async:* Synchronous

**Parameters (in-**

**Parameters (out):** none **Return value:** void

**/out):**

49 of 69

*Implemented by:* SynchMasterTB, OffsetMasterTB

none

<span id="page-48-3"></span>*[RS\\_TS\\_00026\)](#page-19-3)*

the system, which will be sent to the TSP. This method will not lead to an

Platform

<span id="page-49-3"></span>**[SWS\_TS\_00088]** d Method setUserData shall be defined as described in table [8.19.](#page-49-5)

*Syntax:* static void setUserData ( ara::core::Vector<std::uint8\_t>&

**Parameters (in):** userData Vector of bytes containing the new User Data.

*Description:* Allows the Application to set the new User Data that has to be valid for the system, which will be sent to the busses.

**Table 8.19: Method definition - setUserData**

<span id="page-49-4"></span>**[SWS\_TS\_00188]** d Method configure shall be defined as described in table [8.20.](#page-49-6) c

*Syntax:* static void configure(const TimeBaseConfig& time-

*Implemented by:* SynchMasterTB, SynchSlaveTB, OffsetMasterTB, OffsetSlaveTB, Pure-

*Description:* Allows the Application to configure/map a locally defined TB using a

**Parameters (in):** timeBaseConfig A TimeBaseConfig object that contains all the nec-

**Table 8.20: Method definition - configure**

The function definitions on this chapter are those of the different Time Base classes.

For more information on the classes of the Time Base design and/or to consult a spe-

— AUTOSAR CONFIDENTIAL —

essary information to configure the TB.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-49-0"></span>**8.2.2.7 setUserData**

**Parameters (in-**

<span id="page-49-1"></span>**8.2.2.8 configure**

**Parameters (in-**

**Parameters (out):** none **Return value:** void

**/out):**

50 of 69

**Parameters (out):** none **Return value:** void

**/out):**

<span id="page-49-5"></span>*Method name:* setUserData

*Sync/Async:* Synchronous

*[\(RS\\_TS\\_00022,](#page-19-1) [RS\\_TS\\_00026\)](#page-19-3)*

*Sync/Async:* Synchronous

<span id="page-49-6"></span>*Method name:* configure

c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00015\)](#page-18-5)*

userData )

BaseConfig)

TimeBaseConfig.

<span id="page-49-2"></span>**8.2.3 Specific Function Definition of Time Bases**

cific class/method, please refer to [Figure](#page-23-3) [7.1](#page-23-3) and to [section](#page-21-1) [7.1.](#page-21-1)

LocalTB

none

none

*Implemented by:* SynchMasterTB, OffsetMasterTB, PureLocalTB

Platform

**Figure 8.5: Class Diagram of the OffsetSlaveTB.**

<span id="page-50-4"></span>**[SWS\_TS\_00095]** d Constructor OffsetSlaveTB shall be defined as described in

**Table 8.21: Constructor definition - OffsetSlaveTB**

<span id="page-50-3"></span>**[SWS\_TS\_00090]** d Method now shall be defined as described in table [8.22.](#page-50-6) c

*Description:* Returns the point in time at which this method was called. The *time\_point*

**Table 8.22: Method definition - now**

<span id="page-50-2"></span>**[SWS\_TS\_00092]** d The time point offered shall be relative to the epoch of the Offset-

— AUTOSAR CONFIDENTIAL —

SlaveTB, from which this method is called. c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00002\)](#page-17-6)*

std::chrono::time\_point<OffsetSlaveTB, Duration>

represents a "Duration" interval relative to the start of the Clock's epoch.

The point in time at which this method was called.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Syntax:* template <typename Duration = duration> static

<span id="page-50-0"></span>**8.2.3.1 OffsetSlaveTB::OffsetSlaveTB**

table [8.21.](#page-50-5) c*[\(RS\\_TS\\_00012\)](#page-18-4)*

**Parameters (in):** none

**Parameters (out):** none

<span id="page-50-1"></span>**8.2.3.2 OffsetSlaveTB::now**

*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00005\)](#page-17-4)*

*Sync/Async:* Synchronous

<span id="page-50-6"></span>*Method name:* now

**Parameters (in):** none

**Parameters (out):** none

**Parameters (in-**

**/out):**

51 of 69

**Parameters (in-**

**Return value:**

**/out):**

<span id="page-50-5"></span>*Method name:* OffsetSlaveTB

*Sync/Async:* Synchronous

*Syntax:* OffsetSlaveTB () = delete

*Description:* Explicitly deleted constructor to prevent instantiation.

none

now ()

none

<OffsetSlaveTB, Duration>

**Return value:** std::chrono::time\_point

Platform

<span id="page-51-3"></span>**[SWS\_TS\_00195]** d Method setOffset shall be defined as described in table [8.23.](#page-51-5) c

*Syntax:* static void setOffset(std::chrono::nanoseconds off-

*Description:* This Method sets the offset, that will be applied to the clock value of the

*Syntax:* static std::chrono::nanoseconds getOffset()

underlying SyncSlaveTB when calling OffsetSlaveTB::now().

**Table 8.23: Method definition - setOffset**

**Return value:** std::chrono::nanoseconds Current Offset relative to the underlying Synchro-

**Table 8.24: Method definition - getOffset**

**Figure 8.6: Class Diagram of the SynchSlaveTB.**

<span id="page-51-4"></span>**[SWS\_TS\_00096]** d Constructor SynchSlaveTB shall be defined as described in table

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Description:* Returns the Offset of this TBR in relation to the underlying Synchronized

nized TB.

setTimestamp)

offsetTimestamp

<span id="page-51-0"></span>**8.2.3.3 OffsetSlaveTB::setOffset**

<span id="page-51-5"></span>*Method name:* setOffset

*Sync/Async:* Synchronous

<span id="page-51-1"></span>**8.2.3.4 OffsetSlaveTB::getOffset**

*Method name:* getOffset

**Parameters (in):** none

**Parameters (out):** none

<span id="page-51-6"></span>[8.25.](#page-51-6) c*[\(RS\\_TS\\_00026\)](#page-19-3)*

52 of 69

**Parameters (in-**

**/out):**

*Sync/Async:* Synchronous

none

TB.

<span id="page-51-2"></span>**8.2.3.5 SynchSlaveTB::SynchSlaveTB**

**Parameters (in):** std::chrono::nanoseconds

none

*[\(RS\\_TS\\_00022\)](#page-19-1)*

**Parameters (in-**

**Parameters (out):** none **Return value:** void

**/out):**

Platform

AUTOSAR AP Release 18-10

The offset in nanoseconds, that shall be added to the clock value of the underlying SyncSlaveTB.

*Method name:* SynchSlaveTB

*Sync/Async:* Synchronous

**Parameters (in):** none

**Parameters (out):** none

table [8.26.](#page-52-4) c*[\(RS\\_TS\\_00002\)](#page-17-6)*

<span id="page-52-4"></span>*Method name:* calculateTimeDiff

*Sync/Async:* Synchronous

**Parameters (in-**

**Parameters (out):** none

<span id="page-52-1"></span>**8.2.3.7 SynchSlaveTB::now**

*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00005\)](#page-17-4)*

*Sync/Async:* Synchronous

()

none

<span id="page-52-5"></span>*Method name:* now

**Parameters (in):** none

**Parameters (out):** none

**Parameters (in-**

**/out):**

53 of 69

**/out):**

**Parameters (in-**

**Return value:**

**/out):**

*Syntax:* SynchSlaveTB () = delete

*Description:* Explicitly deleted constructor to prevent instantiation.

**Table 8.25: Constructor definition - SynchSlaveTB**

<span id="page-52-2"></span>**[SWS\_TS\_00097]** d Method calculateTimeDiff shall be defined as described in

tion calculateTimeDiff(time\_point timeStamp)

which this method was called.

stamp passed as parameter.

method was called) minus given time, by using a most accurate time

std::chrono::time\_point<SynchSlaveTB, Duration> now

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

in time where this method is called) minus the time

**Parameters (in):** timeStamp A *time\_point* to be subtracted from the time point at

**Return value:** duration The difference of current time stamp (at the point

**Table 8.26: Method definition - calculateTimeDiff**

<span id="page-52-3"></span>**[SWS\_TS\_00031]** d Method now shall be defined as described in table [8.27.](#page-52-5) c

— AUTOSAR CONFIDENTIAL —

*Syntax:* template <typename Duration = duration> static

*Description:* Returns the time difference of current time (at point in time where this

*Syntax:* template <typename Duration = duration> static Dura-

none

<span id="page-52-0"></span>**8.2.3.6 SynchSlaveTB::calculateTimeDiff**

none

source.

Platform

The point in time at which this method was called.

**Return value:** std::chrono::time\_point

<span id="page-53-0"></span>**8.2.3.8 PureLocalTB::PureLocalTB**

[8.28.](#page-53-5) c*[\(RS\\_TS\\_00026\)](#page-19-3)*

**Parameters (in):** none

**Parameters (out):** none **Return value:** void

<span id="page-53-1"></span>**8.2.3.9 PureLocalTB::now**

<span id="page-53-6"></span>*Method name:* now

**Parameters (in):** none

*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00005\)](#page-17-4)*

*Sync/Async:* Synchronous

**Parameters (in-**

**/out):**

54 of 69

<span id="page-53-5"></span>*Method name:* PureLocalTB

*Sync/Async:* Synchronous

*Syntax:* PureLocalTB () = delete

none

*Description:* Explicitly deleted constructor to prevent instantiation.

<SynchSlaveTB, Duration>

*Description:* Returns the point in time at which this method was called. The *time\_point*

**Table 8.27: Method definition - now**

<span id="page-53-2"></span>**[SWS\_TS\_00091]** d The time point offered shall be relative to the epoch of the Synch-

**Figure 8.7: Class Diagram of the PureLocalTB.**

<span id="page-53-4"></span>**[SWS\_TS\_00111]** d Constructor PureLocalTB shall be defined as described in table

**Table 8.28: Constructor definition - PureLocalTB**

<span id="page-53-3"></span>**[SWS\_TS\_00128]** d Method now shall be defined as described in table [8.29.](#page-53-6) c

— AUTOSAR CONFIDENTIAL —

std::chrono::time\_point<PureLocalTB, Duration> now()

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Syntax:* template <typename Duration = duration> static

SlaveTB, from which this method is called. c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00002\)](#page-17-6)*

represents a "Duration" interval relative to the start of the Clock's epoch.

Platform

The point in time at which this method was called.

**Parameters (in-**

**Parameters (out):** none

table [8.30.](#page-54-5) c*[\(RS\\_TS\\_00026\)](#page-19-3)*

**Parameters (in):** none

**Parameters (out):** none

**Parameters (in-**

**Return value:**

**/out):**

55 of 69

<span id="page-54-5"></span>*Method name:* OffsetMasterTB

*Sync/Async:* Synchronous

*Syntax:* OffsetMasterTB () = delete

*Description:* Explicitly deleted constructor to prevent instantiation.

none

<span id="page-54-1"></span>**8.2.3.11 OffsetMasterTB::setOffset**

<span id="page-54-6"></span>*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00013\)](#page-18-3)*

none

<span id="page-54-0"></span>**8.2.3.10 OffsetMasterTB::OffsetMasterTB**

<PureLocalTB, Duration>

*Description:* Returns the point in time at which this method was called. The *time\_point*

**Table 8.29: Method definition - now**

<span id="page-54-3"></span>**[SWS\_TS\_00150]** d The time point offered shall be relative to the clock of the PureLo-

**Figure 8.8: Class Diagram of the OffsetMasterTB.**

<span id="page-54-4"></span>**[SWS\_TS\_00116]** d Constructor OffsetMasterTB shall be defined as described in

**Table 8.30: Constructor definition - OffsetMasterTB**

<span id="page-54-2"></span>**[SWS\_TS\_00112]** d Method setOffset shall be defined as described in table [8.31.](#page-54-6) c

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

calTB, from which this method is called. c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00002\)](#page-17-6)*

represents a "Duration" interval relative to the start of the Clock's epoch.

**Return value:** std::chrono::time\_point

**/out):**

Platform

*Syntax:* static void setOffset( std::chrono::nanoseconds off-

*Description:* Allows the Application and the TSP Modules to set the Offset Time.

**Parameters (in):** offsetDuration Offset against the Synchronized TB this TBR is

**Table 8.31: Method definition - setOffset**

<span id="page-55-2"></span>**[SWS\_TS\_00113]** d Implementation of setOffset() method in the OffsetMasterTB shall check if the TBR is configured to act as Global Time Base and in case it is, it shall set the Offset which will be relative to the underlying Synchronized TB. c

<span id="page-55-3"></span>**[SWS\_TS\_00114]** d Method getOffset shall be defined as described in table [8.32.](#page-55-5) c

**Return value:** duration Current Offset relative to the underlying Synchro-

**Table 8.32: Method definition - getOffset**

<span id="page-55-4"></span>**[SWS\_TS\_00151]** d Method now shall be defined as described in table [8.33.](#page-55-6) c

— AUTOSAR CONFIDENTIAL —

*Syntax:* template <typename Duration = duration> static

*Description:* Returns the Offset of this TBR in relation to the underlying Synchronized

nized TB.

std::chrono::time\_point<OffsetMasterTB, Duration>

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Syntax:* static std::chrono::nanoseconds getOffset()

based on.

setDuration )

none

*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00013\)](#page-18-3)*

*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00012\)](#page-18-4)*

none

TB.

now()

<span id="page-55-0"></span>**8.2.3.12 OffsetMasterTB::getOffset**

<span id="page-55-5"></span>*Method name:* getOffset

**Parameters (in):** none

**Parameters (out):** none

**Parameters (in-**

**/out):**

*Sync/Async:* Synchronous

<span id="page-55-1"></span>**8.2.3.13 OffsetMasterTB::now**

*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00005\)](#page-17-4)*

*Sync/Async:* Synchronous

<span id="page-55-6"></span>*Method name:* now

*Remarks:*

56 of 69

*Method name:* setOffset

**Parameters (in-**

**Parameters (out):** none **Return value:** void

**/out):**

*Sync/Async:* Synchronous

Platform

The point in time at which this method was called.

**Parameters (in):** none

**Parameters (out):** none

table [8.34.](#page-56-5) c*[\(RS\\_TS\\_00026\)](#page-19-3)*

**Parameters (in):** none

**Parameters (out):** none

**Parameters (in-**

**Return value:**

**/out):**

57 of 69

<span id="page-56-5"></span>*Method name:* SynchMasterTB

*Sync/Async:* Synchronous

<span id="page-56-1"></span>**8.2.3.15 SynchMasterTB::now**

<span id="page-56-6"></span>*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00005\)](#page-17-4)*

*Syntax:* SynchMasterTB () = delete

*Description:* Explicitly deleted constructor to prevent instantiation.

none

none

<OffsetMasterTB,

*Description:* Returns the point in time at which this method was called. The *time\_point*

**Table 8.33: Method definition - now**

<span id="page-56-2"></span>**[SWS\_TS\_00152]** d The time point offered shall be relative to the clock of the Offset-

**Figure 8.9: Class Diagram of the SynchMasterTB.**

<span id="page-56-4"></span>**[SWS\_TS\_00117]** d Constructor SynchMasterTB shall be defined as described in

**Table 8.34: Constructor definition - SynchMasterTB**

<span id="page-56-3"></span>**[SWS\_TS\_00153]** d Method now shall be defined as described in table [8.35.](#page-56-6) c

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

MasterTB, from which this method is called. c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00002\)](#page-17-6)*

represents a "Duration" interval relative to the start of the Clock's epoch.

Duration>

<span id="page-56-0"></span>**8.2.3.14 SynchMasterTB::SynchMasterTB**

**Return value:** std::chrono::time\_point

**Parameters (in-**

**/out):**

Platform

The point in time at which this method was called.

*Method name:* now

**Parameters (in):** none

**Parameters (out):** none

<span id="page-57-0"></span>**8.2.4 TimeBaseStatus**

**Parameters (in-**

**/out):**

[8.1.4.](#page-41-1)

58 of 69

*Sync/Async:* Synchronous

now()

none

<SynchMasterTB,

Duration>

<span id="page-57-1"></span>**8.2.4.1 TimeBaseStatus::isStatusFlagActive**

table [8.36.](#page-57-4) c*[\(RS\\_TS\\_00021\)](#page-19-0)*

<span id="page-57-4"></span>*Method name:* isStatusFlagActive

*Sync/Async:* Synchronous

**Return value:** std::chrono::time\_point

*Syntax:* template <typename Duration = duration> static

*Description:* Returns the point in time at which this method was called. The *time\_point*

**Table 8.35: Method definition - now**

<span id="page-57-2"></span>**[SWS\_TS\_00154]** d The time point offered shall be relative to the clock of the Synch-

TimeBaseStatus is a templated class, that takes two template arguments. The first one, TB, is the TB-type that is creating the TimeBaseStatus. The second one, STB, is the type of the underlying TB. Both types need to follow the chrono clock paradigm

**Figure 8.10: TimeBaseStatus and StatusFlags**

<span id="page-57-3"></span>**[SWS\_TS\_00118]** d Method isStatusFlagActive shall be defined as described in

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Syntax:* bool isStatusFlagActive( StatusFlag flag) const

**Parameters (in):** flag Value of the StatusFlag enumeration

MasterTB, from which this method is called. c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00002\)](#page-17-6)*

std::chrono::time\_point<SynchMasterTB, Duration>

represents a "Duration" interval relative to the start of the Clock's epoch.

Platform

False: inquired flag is not set

**Parameters (in-**

**Parameters (out):** none

none

set or not.

<span id="page-58-0"></span>**8.2.4.2 TimeBaseStatus::getUserData**

none

be returned. c*[\(RS\\_TS\\_00014,](#page-18-0) [RS\\_TS\\_00021\)](#page-19-0)*

<span id="page-58-1"></span>**8.2.4.3 TimeBaseStatus::getUpdateCounter**

none

*Syntax:* uint8\_t getUpdateCounter () const

c*[\(RS\\_TS\\_00021,](#page-19-0) [RS\\_TS\\_00014\)](#page-18-0)*

<span id="page-58-5"></span>*Method name:* getUserData

*Sync/Async:* Synchronous

**Parameters (in):** none

**Parameters (out):** none

table [8.38.](#page-58-6) c*[\(RS\\_TS\\_00021\)](#page-19-0)*

**Parameters (in):** none

**Parameters (out):** none

**Parameters (in-**

**/out):**

59 of 69

<span id="page-58-6"></span>*Method name:* getUpdateCounter

*Sync/Async:* Synchronous

**Parameters (in-**

**/out):**

**Return value:** bool True: inquired flag is set

*Description:* Returns a Boolean indicating whether the flag passed as parameter is

**Table 8.36: Method definition - isStatusFlagActive**

<span id="page-58-2"></span>**[SWS\_TS\_00119]** d Method getUserData shall be defined as described in table [8.37.](#page-58-5)

*Syntax:* ara::core::Vector<uint8\_t> getUserData () const

**Return value:** ara::core::Vector<uint8\_t> Vector containing the current User Data *Description:* Returns a vector containing the current User Data as it was set by the

**Table 8.37: Method definition - getUserData**

<span id="page-58-3"></span>**[SWS\_TS\_00120]** d In case the TBR has no User Data stored, an empty vector shall

<span id="page-58-4"></span>**[SWS\_TS\_00121]** d Method getUpdateCounter shall be defined as described in

**Return value:** uint8\_t Value of the update counter of this TBR *Description:* Returns the value of the update counter of this TBR. Value of the counter

to [subsection](#page-32-0) [7.4.6](#page-32-0) for additional information.

**Table 8.38: Method definition - getUpdateCounter**

— AUTOSAR CONFIDENTIAL —

is not particularly of interest. This counter serves to the purpose of giving a notion of whether the TBR is being synchronized or not. Please refer

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

method "setUserData()".

**/out):**

Platform

<span id="page-59-0"></span>**8.2.4.4 TimeBaseStatus::getCreationTime**

none

ated.

<span id="page-59-1"></span>**8.2.4.5 TimeBaseStatus::getTimeLeap**

const

none

**Return value:** std::chrono::duration<Rep, Period>

<span id="page-59-2"></span>**8.2.4.6 TimeBaseStatus::getTimeZone**

<span id="page-59-9"></span>*Method name:* getTimeZone

old flag is set.

*Syntax:* ara::core::string getTimeZone () const

<span id="page-59-8"></span>*Method name:* getTimeLeap

*Sync/Async:* Synchronous

**Parameters (in):** none

**Parameters (out):** none

**Parameters (in-**

c*[\(RS\\_TS\\_00021\)](#page-19-0)*

60 of 69

**/out):**

is based on as well as on its resolution. c*[\(RS\\_TS\\_00021\)](#page-19-0)*

*Syntax:* template <typename Rep, typename Period>

[8.39.](#page-59-7) c*[\(RS\\_TS\\_00021\)](#page-19-0)*

**Parameters (in):** none

**Parameters (out):** none

**Parameters (in-**

c*[\(RS\\_TS\\_00021\)](#page-19-0)*

**/out):**

<span id="page-59-7"></span>*Method name:* getCreationTime

*Sync/Async:* Synchronous

<span id="page-59-3"></span>**[SWS\_TS\_00122]** d Method getCreationTime shall be defined as described in table

**Return value:** TB::time\_point Point in time bounded to the specific type of TBR

**Table 8.39: Method definition - getCreationTime**

<span id="page-59-4"></span>**[SWS\_TS\_00123]** d The return *time\_point* value shall be based on the Clock its TBR

<span id="page-59-5"></span>**[SWS\_TS\_00125]** d Method getTimeLeap shall be defined as described in table [8.40.](#page-59-8)

*Description:* Returns the duration of the current leap - if the corresponding leap thresh-

**Table 8.40: Method definition - getTimeLeap**

<span id="page-59-6"></span>**[SWS\_TS\_00149]** d Method getTimeZone shall be defined as described in table [8.41.](#page-59-9)

— AUTOSAR CONFIDENTIAL —

std::chrono::duration<Rep, Period> getTimeLeap ()

Time Leap value

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Description:* Returns the point in time at which this "TimeBaseStatus" object was cre-

template argument "TB".

*Syntax:* TB::time\_point getCreationTime() const

Platform

*Sync/Async:* Synchronous

none

<span id="page-60-0"></span>**8.2.4.7 TimeBaseStatusImpl::getSynchStatus**

**Return value:** ara::core::string The time zone this time base adheres to. *Description:* Returns the information of the time zone as a ara::core::string.

**Table 8.41: Method definition - getTimeZone**

<span id="page-60-1"></span>**[SWS\_TS\_00126]** d Method getSynchStatus shall be defined as described in table

common implementation for TimeBaseStatus<TB,TB> and TimeBaseStatus<TB,STB>. Please have a look at the demonstra-

template <typename TB, typename STB> struct TimeBaseStatusImpl

tatus" object corresponding to the Synch TBR this Offset TBR is based

*Remarks:* TimeBaseStatusImpl is a helper that is used to achieve one

tor code to see how it needs to be implemented. *Syntax:* TimeBaseStatus<STB, STB> getSynchStatus () const *Implemented by:* template <typename TB> struct TimeBaseStatusImpl<TB, TB>

*Description:* In the Offset TBRs, this method returns a copy of a local "TimeBaseS-

**Table 8.42: Method definition - getSynchStatus**

<span id="page-60-2"></span>**[SWS\_TS\_00127]** d For TimeBaseStatus objects that correspond to a Synchronized TBR, this method shall return a copy of the same TimeBaseStatus object this method

<span id="page-60-3"></span>**[SWS\_TS\_00129]** d For TimeBaseStatus objects that correspond to an Offset TBR, the TimeBaseStatus object returned by this method shall contain the related information of the Synchronized TBR associated to the Offset TBR this TimeBaseStatus

<span id="page-60-4"></span>**[SWS\_TS\_00131]** d The creation time of the Offset TBR's TimeBaseStatus object and the creation time of the Sinchronized TBR associated to the Offset TBR this Time-

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

BaseStatus object corresponds to, shall be identical. c*[\(RS\\_TS\\_00021\)](#page-19-0)*

**Return value:** TimeBaseStatus "TimeBaseStatus" object

**Parameters (in):** none

**Parameters (out):** none

[8.42.](#page-60-5) c*[\(RS\\_TS\\_00021\)](#page-19-0)*

<span id="page-60-5"></span>*Method name:* getSynchStatus

*Sync/Async:* Synchronous

none

on.

object corresponds to. c*[\(RS\\_TS\\_00021\)](#page-19-0)*

**Parameters (in):** none

**Parameters (out):** none

belongs to. c*[\(RS\\_TS\\_00021\)](#page-19-0)*

**Parameters (in-**

**/out):**

61 of 69

**Parameters (in-**

**/out):**

Platform

<span id="page-61-0"></span>**8.2.4.8 TimeBaseStatus::operator TB::time\_point()**

*Syntax:* operator typename TB::time\_point ()

<span id="page-61-5"></span>*Method name:* operator TB::time\_point()

none

Time()).

<span id="page-61-1"></span>**8.2.4.9 TimeBaseStatus::TimeBaseStatus**

none

scribed in table [8.44.](#page-61-6) c*[\(RS\\_TS\\_00021\)](#page-19-0)*

scribed in table [8.45.](#page-61-7) c*[\(RS\\_TS\\_00021\)](#page-19-0)*

none

terTB itself.

<span id="page-61-7"></span>*Method name:* TimeBaseStatus

*Sync/Async:* Synchronous

<span id="page-61-6"></span>*Method name:* TimeBaseStatus *Syntax:* TimeBaseStatus()

*Sync/Async:* Synchronous

**Parameters (in):** none

**Parameters (out):** none

**Parameters (in-**

**Parameters (in-**

**Parameters (out):** none

**/out):**

62 of 69

**Return value:**

**/out):**

*Sync/Async:* Synchronous

**Parameters (in):** none

**Parameters (out):** none

**Parameters (in-**

**/out):**

*[\(RS\\_TS\\_00021\)](#page-19-0)*

<span id="page-61-2"></span>**[SWS\_TS\_00130]** d operator shall be defined as described in table [8.43.](#page-61-5) c

**Return value:** TB::time\_point Point in time relative to a given clock TB. *Description:* In the Offset TBRs, this method returns a *time\_point* providing the point

**Table 8.43: Method definition - operator**

<span id="page-61-3"></span>**[SWS\_TS\_00143]** d One constructor for TimeBaseStatus shall be defined as de-

*Description:* Constructor of the "TimeBaseStatus". To be used by the OffsetSlaveTB,

**Table 8.44: Constructor definition - TimeBaseStatus**

**Parameters (in):** updateCounter Value of the updateCounter, passed by the Offset-

MasterTB.

because all the information is stored in the underlying SynchMasterTB, except the updateCounter that has to be maintained by the OffsetMas-

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-61-4"></span>**[SWS\_TS\_00145]** d One constructor for TimeBaseStatus shall be defined as de-

*Syntax:* explicit TimeBaseStatus(std::uint8\_t updateCounter)

*Description:* Constructor of the "TimeBaseStatus". To be used by the OffsetMasterTB,

— AUTOSAR CONFIDENTIAL —

because all the information is stored in the underlying SynchSlaveTB.

in time when this object was created (same as the method getCreation-

Platform

**Table 8.45: Constructor definition - TimeBaseStatus**

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

63 of 69

Platform

The following diagrams intend to depict the usage of the TS API, specifically when it is required that some internal interaction between different Time Bases takes place.

The following diagram shows how the application finds a TBR as well as how the TBR proxy is instantiated to then interact with it (i.e. starting a timer or obtaining the TBR's

Application :: TimeBaseServiceProxy AnyTimeBase

StartFindService(callback) TimeBaseProxyConfigHandle

StopFindService(FindServiceHandle) TimeBaseProxyConfigHandle

configure(findResource<AnyTimeBase>()) return

<span id="page-63-3"></span>**Figure 9.1: Application finds a TBR**

<span id="page-63-2"></span>**9.2 Application starts a Timer with the instantiated proxy of a Han-**

The following diagrams show how the application can "subscribe" itself for the timer

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

startTimer(std::chrono::duration,uint32 t) future<uint32 t>

feature and how it then can be triggered, once the time has expired.

These sequence diagrams should be taken as illustrational purposes only.

<span id="page-63-0"></span>**9 Sequence diagrams**

specialized interface from it.

opt [ Start timer ]

**dle**

64 of 69

findResource<AnyTimeBase>

<span id="page-63-1"></span>**9.1 Application "finds" a resource.**

Platform

The figures below depict a use case in which the user polls for the Future object to inquire for the status of the timer. For more information about the Future Objects and the possibilities that they offer, to make their asynchronous value available, please refer

This diagram shows how the application can query for the status of the timer by means

This diagram shows how the application can query for the status of the timer by means of the wait\_for method of the future object. The duration specified in StartTimer is independent of the configured TBs and will potentially be using a different underlying

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-64-1"></span>**9.2.2 Querying for the Future<T>.wait\_for() method of the returned object.**

<span id="page-64-0"></span>**9.2.1 Querying for the Future<T>.valid() method of the returned object.**

of the valid method of the future object it was returned to it.

to [\[11\]](#page-14-13).

clock.

65 of 69

Platform

Application Future TimeBaseServiceProxy TSP Module

<< create >>

{std::chrono::duration}

{std::chrono::duration}

**Figure 9.2: StartTimer - query for valid**

This diagram shows the mechanism used to provide the current time of an Offset TBR. It also shows how the Application can query for its underlying Synchronized TBR.

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

StartTimer(std::chrono::duration<Rep,Period>,uint32 t)

std::future<std::uint32-t>

wait for(std::chrono::duration)

alt depending on status of timer [ Timer has not expired yet ]

false

valid() false

wait for(std::chrono::duration)

true

valid() true

get() :uint32 t

66 of 69

<span id="page-65-0"></span>**9.3 Interaction with Offset Time Bases**

[ timer has expired ]

Platform

AUTOSAR AP Release 18-10

setUp()

now() SynchSlaveTB::time point

Application OffsetSlaveTB SynchSlaveTB

applyOffset()

now()

OffsetSlaveTB::time point

**takes information from such status.**

specifics of a TBR Status in the same way on any Type of TBR.

a copy of the same TimeBaseStatus object.

67 of 69

OffsetSlaveTB::SynchSlaveTimebase ::now()

alt [ Accessing the underlying SyncSlaveTB via the member typedef ]

SynchSlaveTB::time point

**Figure 9.3: Offset Time Base Handling.**

<span id="page-66-0"></span>**9.4 Application request status of a Synchronized TBR - and then**

This diagram shows how the application queries for the status of a Synchronized TBR and how it can then get specific status information. The application queries for the

For Synchronized Time Base resources, the method getSynchStatus() will return

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Platform

create

Application SynchSlaveTB TimeBaseStatus

getCreationTime() SynchSlaveTB::time point

getSynchStatus()

TimeBaseStatus<SynchSlaveTB>

**Figure 9.4: Request time base status of SynchTB.**

This diagram shows how the application queries for the status of an Offset TBR.

For Offset Time Base resources, the method getSynchStatus() will return a copy of the underlying Synchronized TBR of the Offset TBR in question. The Application will then be able to query for specifics on both the TimeBaseStatus objects of the Offset

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

getTimeBaseStatus()

TimeBaseStatus<SynchSlaveTB>

alt [ Obtain creation time of the status object ]

alt [ Obtain status of the underlying time base ]

<span id="page-67-0"></span>**9.5 Application request status of an Offset TBR**

TB as well as its underlying Synchronized TB.

68 of 69

Platform

AUTOSAR AP Release 18-10

<SynchSlaveTB>

return \*this

getTimeBaseStatus()

TimeBaseStatus <SynchMasterTB2>

return

**Figure 9.5: Request time base status of OffsetTB**

— AUTOSAR CONFIDENTIAL —

TimeBaseStatus <SynchMasterTB2>

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

TimeBaseStatus <OffsetMasterTB1, synchMasterTimebase>

create

Application OffsetMasterTB1

getTimeBaseStatus()

TimeBaseStatus <OffsetMasterTB1, synchMasterTimebase>

69 of 69

getCreationTime() OffsetMasterTB1::time point

getSynchStatus()

TimeBaseStatus<SynchMasterTB2>

alt [ Obtain creation time of the status object ]

alt [ Obtain status of the underlying time base ]

Platform

<SynchMasterTB2>

AUTOSAR AP Release 18-10

SynchMasterTB2 TimeBaseStatus

create