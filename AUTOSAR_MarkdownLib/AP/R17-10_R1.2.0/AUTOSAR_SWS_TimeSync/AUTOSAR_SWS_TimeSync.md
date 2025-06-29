Synchronization for Adaptive

Specification of Time

Platform

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

• Initial release

**Document Title**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 880

**Document Status** Final

**Part of Standard Release** 17-10

2017-10-27 17-10

1 of 91

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 91

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-14-0) 15

[4 Constraints and assumptions](#page-15-0) 16

[5 Dependencies to other modules](#page-16-0) 17

[6 Requirements Tracing](#page-17-0) 18

[7 Functional specification](#page-21-0) 22

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

[7.1 General Overview of TS](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.1 Core methods of the " GeneralTimeBase" class](#page-27-0) . . . . . . . . 28 [7.1.1.1 getType method](#page-27-1) . . . . . . . . . . . . . . . . . . . . . 28 [7.1.1.2 getRateDeviation method](#page-27-2) . . . . . . . . . . . . . . . 28 [7.1.2 now method](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.1.2.1 getTimeBaseStatus method](#page-28-1) . . . . . . . . . . . . . . 29

[3.1 Input documents & related standards and norms](#page-14-1) . . . . . . . . . . . . 15 [3.2 Related specification](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[4.1 Limitations](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.1.1 Configuration](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.1.2 Out of Scope](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.2 Applicability to car domains](#page-15-4) . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.3 Recommendation](#page-15-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[2.1 Acronyms and Abbreviations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2 Definitions](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2.1 Clock](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2.2 Global Time Master](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.3 Synchronized Time Base](#page-9-1) . . . . . . . . . . . . . . . . . . . . 10 [2.2.4 Offset Time Base](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.5 Time Base](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.6 Time Base Provider](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2.7 Time Communication Port](#page-11-0) . . . . . . . . . . . . . . . . . . . 12 [2.2.8 Time Communication Service](#page-11-1) . . . . . . . . . . . . . . . . . . 12 [2.2.9 Time Base Application](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.10 Time Domain](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.11 Time Gateway](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.12 Time Hierarchy](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.13 Time Master](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.14 Time Slave](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.2.15 Time Sub-domain](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.2.16 Timesync ECU](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.2.17 TSP Module](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

**Table of Contents**

3 of 91

[7.1.3 Status Flags of the TBRs](#page-28-2) . . . . . . . . . . . . . . . . . . . . 29 [7.1.4 TS and Synchronization](#page-29-0) . . . . . . . . . . . . . . . . . . . . . 30 [7.2 Startup behavior](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.2.1 Constructor behavior](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . 31 [7.3 Shutdown behavior](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.4 Normal Operation](#page-30-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.4.1 Introduction](#page-30-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.4.1.1 Time Base Resources in the system](#page-31-0) . . . . . . . . . 32 [7.4.1.2 Types of Time Bases](#page-32-0) . . . . . . . . . . . . . . . . . . 33 [7.4.2 Roles of the Time Base Resources](#page-32-1) . . . . . . . . . . . . . . 33 [7.4.2.1 Global Time Master](#page-32-2) . . . . . . . . . . . . . . . . . . 33 [7.4.2.2 Time Slave](#page-32-3) . . . . . . . . . . . . . . . . . . . . . . . 33 [7.4.3 Synchronized Time Base Resources](#page-33-0) . . . . . . . . . . . . . . 34 [7.4.3.1 Synchronized Master Time Base](#page-33-1) . . . . . . . . . . . 34 [7.4.3.2 Synchronized Slave Time Base](#page-33-2) . . . . . . . . . . . . 34 [7.4.4 Offset Time Base Resources](#page-33-3) . . . . . . . . . . . . . . . . . . 34 [7.4.4.1 Offset Master Time Base](#page-33-4) . . . . . . . . . . . . . . . 34 [7.4.4.2 Offset Slave Time Base](#page-34-0) . . . . . . . . . . . . . . . . 35 [7.4.4.3 Pure Local Time Base](#page-34-1) . . . . . . . . . . . . . . . . . 35 [7.4.5 Synchronization State](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . 36 [7.4.5.1 Global Master Time Bases](#page-35-1) . . . . . . . . . . . . . . . 36 [7.4.5.2 Slave Time Bases](#page-36-0) . . . . . . . . . . . . . . . . . . . 37 [7.4.6 Immediate Time Synchronization](#page-37-0) . . . . . . . . . . . . . . . . 38 [7.4.7 User Data](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.4.8 Time Correction](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.4.8.1 Rate Correction for Time Slaves](#page-38-0) . . . . . . . . . . . 39 [7.4.8.2 Offset Correction for Time Slaves](#page-40-0) . . . . . . . . . . . 41 [7.4.8.3 Rate Correction for Global Time Masters](#page-42-0) . . . . . . . 43 [7.4.9 Notification of Applications](#page-43-0) . . . . . . . . . . . . . . . . . . . 44 [7.4.9.1 Time Notifications](#page-43-1) . . . . . . . . . . . . . . . . . . . 44 [7.4.9.2 Status Notifications](#page-44-0) . . . . . . . . . . . . . . . . . . . 45 [7.4.10 Triggering Application](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . 45 [7.4.11 Global Time Precision Measurement Support](#page-45-0) . . . . . . . . . 46 [7.5 Error Handling](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.6 Error Classification](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.7 Version Check](#page-45-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46

[8 API specification](#page-46-0) 47

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

4 of 91

[8.1 Type definitions](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.1.1 TimebaseType](#page-46-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.1.2 StatusFlag](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.2 Function definitions](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.2.1 Function Definition of the Time Base Resource Proxy](#page-48-0) . . . . 49 [8.2.1.1 methods::StartTimer](#page-50-0) . . . . . . . . . . . . . . . . . . 51 [8.2.1.2 methods::asSynchMaster](#page-50-1) . . . . . . . . . . . . . . . 51 [8.2.1.3 methods::asSynchSlave](#page-51-0) . . . . . . . . . . . . . . . . 52

[8.2.1.4 methods::asOffsetSlave](#page-51-1) . . . . . . . . . . . . . . . . 52 [8.2.1.5 methods::asOffsetMaster](#page-52-0) . . . . . . . . . . . . . . . 53 [8.2.1.6 methods::asPureLocal](#page-53-0) . . . . . . . . . . . . . . . . . 54 [8.2.1.7 methods::asGeneralTB](#page-53-1) . . . . . . . . . . . . . . . . 54 [8.2.2 Function Definition of Time Base Resources](#page-54-0) . . . . . . . . . 55 [8.2.2.1 GeneralTimeBase::getRateDeviation](#page-54-1) . . . . . . . . . 55 [8.2.2.2 GeneralTimeBase::getTimeBaseStatus](#page-55-0) . . . . . . . 56 [8.2.2.3 GeneralTimeBase::getType](#page-55-1) . . . . . . . . . . . . . . 56 [8.2.2.4 OffsetSlaveTB::getSynchTimebase](#page-56-0) . . . . . . . . . . 57 [8.2.2.5 OffsetSlaveTB::OffsetSlaveTB](#page-56-1) . . . . . . . . . . . . . 57 [8.2.2.6 OffsetSlaveTB::now](#page-56-2) . . . . . . . . . . . . . . . . . . 57 [8.2.2.7 SynchSlaveTB::SynchSlaveTB](#page-57-0) . . . . . . . . . . . . 58 [8.2.2.8 SynchSlaveTB::calculateTimeDiff](#page-57-1) . . . . . . . . . . . 58 [8.2.2.9 SynchSlaveTB::now](#page-58-0) . . . . . . . . . . . . . . . . . . 59

[8.2.2.10 setTime method - common method for SynchMas-](#page-58-1)

[8.2.2.11 updateTime method - common method for Synch-](#page-59-0)

[8.2.2.12 setRateCorrection method - common method for](#page-61-0)

[9 Sequence diagrams](#page-73-0) 74

— AUTOSAR CONFIDENTIAL —

5 of 91

[9.1 Application " finds" a resource.](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . 74

Document ID 880: AUTOSAR\_SWS\_TimeSync

[8.2.2.13 MasterTBase::setUserData](#page-61-1) . . . . . . . . . . . . . . 62 [8.2.2.14 MasterTBase::setUserData](#page-61-2) . . . . . . . . . . . . . . 62 [8.2.2.15 PureLocalTB::PureLocalTB](#page-62-0) . . . . . . . . . . . . . . 63 [8.2.2.16 PureLocalTB::now](#page-62-1) . . . . . . . . . . . . . . . . . . . 63 [8.2.2.17 OffsetMasterTB::setOffset](#page-63-0) . . . . . . . . . . . . . . . 64 [8.2.2.18 OffsetMasterTB::getOffset](#page-63-1) . . . . . . . . . . . . . . . 64 [8.2.2.19 OffsetMasterTB::getSynchTimebase](#page-64-0) . . . . . . . . . 65 [8.2.2.20 OffsetMasterTB::OffsetMasterTB](#page-64-1) . . . . . . . . . . . 65 [8.2.2.21 OffsetMasterTB::now](#page-65-0) . . . . . . . . . . . . . . . . . . 66 [8.2.2.22 SynchMasterTB::SynchMasterTB](#page-65-1) . . . . . . . . . . . 66 [8.2.2.23 SynchMasterTB::now](#page-66-0) . . . . . . . . . . . . . . . . . 67 [8.2.2.24 GeneralTB::GeneralTB](#page-66-1) . . . . . . . . . . . . . . . . . 67 [8.2.2.25 GeneralTB::now](#page-67-0) . . . . . . . . . . . . . . . . . . . . 68 [8.2.2.26 TimeBaseStatus::getStatusFlag](#page-67-1) . . . . . . . . . . . . 68 [8.2.2.27 TimeBaseStatus::getUserData](#page-67-2) . . . . . . . . . . . . 68 [8.2.2.28 TimeBaseStatus::getUpdateCounter](#page-68-0) . . . . . . . . . 69 [8.2.2.29 TimeBaseStatus::getCreationTime](#page-68-1) . . . . . . . . . . 69 [8.2.2.30 TimeBaseStatus::getTimeBase](#page-69-0) . . . . . . . . . . . . 70 [8.2.2.31 TimeBaseStatus::getTimeLeap](#page-69-1) . . . . . . . . . . . . 70 [8.2.2.32 TimeBaseStatus::getTimeZone](#page-70-0) . . . . . . . . . . . . 71 [8.2.2.33 TimeBaseStatus::getSynchStatus](#page-70-1) . . . . . . . . . . . 71 [8.2.2.34 TimeBaseStatus::operator\(\)](#page-71-0) . . . . . . . . . . . . . . 72 [8.2.2.35 TimeBaseStatus::TimeBaseStatus](#page-71-1) . . . . . . . . . . 72

[terTB, OffsetMasterTB and PureLocalTB](#page-58-1) . . . . . . . 59

[MasterTB, OffsetMasterTB and PureLocalTB](#page-59-0) . . . . 60

[SynchMasterTB and OffsetMasterTB](#page-61-0) . . . . . . . . . 62

[object.](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76

[turned object.](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 77

[9.2 Application starts a Timer with the instantiated proxy of a Handle](#page-75-0) . . . 76 [9.2.1 Querying for the Future](#page-75-1)<T>.valid() method of the returned

[9.2.2 Querying for the Future](#page-76-0)<T>.wait\_for() method of the re-

[9.3 Interaction with Offset Time Bases](#page-77-0) . . . . . . . . . . . . . . . . . . . . 78

[9.5 Application request status of an Offset TBR](#page-80-0) . . . . . . . . . . . . . . . 81

[10.1 Containers and configuration parameters](#page-82-1) . . . . . . . . . . . . . . . . . 83 [10.1.1 TS](#page-82-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [10.1.2 SynchMasterTBR](#page-82-3) . . . . . . . . . . . . . . . . . . . . . . . . 83 [10.1.3 SynchSlaveTBR](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . 84 [10.1.4 OffsetMasterTBR](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . 85 [10.1.5 OffsetSlaveTBR](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . 85 [10.1.6 PureLocalTBR](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [10.1.7 TBRGeneralParams](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . . 86 [10.1.8 TimeCorrection](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [10.2 Published Information](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 91

[10 Configuration specification](#page-82-0) 83

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

6 of 91

[information from such status.](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . 79

[9.4 Application request status of a Synchronized TBR - and then takes](#page-78-0)

<span id="page-6-0"></span>**1 Introduction and functional overview**

retrieve the time information -synchronized with other Entities / ECUs.

(from now on referred to as StbM). The classification is the following:

time.

via a pre-build configuration.

• Synchronized Master Time Base

• Synchronized Slave Time Base

with the exception of the Pure Local Time Bases.

Resource proxy pattern, omitting the skeleton part.

proxy Find pattern to provide access to TBRs.

• Offset Master Time Base

• Offset Slave Time Base

• Pure Local Time Base

each TBR.

7 of 91

patterns of ara::com:

Time Synchronization between different applications and/or ECUs is of paramount importance when correlation of different events across a distributed system is needed, either to be able to track such events in time or to trigger them at an accurate point in

For this reason, a Time Synchronization API is offered to the Application, so it can

The Time Synchronization functionality is then offered by means of different " Time Base Resources" (from now on referred to as TBR) which are present in the system

These TBRs are classified in different types. These types have an equivalency to the types of the time bases offered in the Synchronize Time Base Manager specification [\[1\]](#page-14-3)

As in StbM, the TBRs offered by the Time Synchronization module (TS from now on), are also synchronized with other Time Bases on other nodes of a distributed system,

The Application will have access to a different specialized class implementation for

The TBRs are offered as a Resource in a similar way as Services are offered in the ara::com [**?**, ] design and therefore it is adopting the following architectural design

• proxy: Similar to the ara::com Service proxy skeleton pattern, TS provides a

• Find: Similar to the ara::com Service proxy Find pattern, TS provides a Resource

• proxy Methods: Similar to the ara::com proxy Methods pattern, TS uses a Meth-

This architectural design puts the Time Synchronization design apparently in a frontal conflict when talking about avoiding latencies, since the latter are inherently added by

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

ods pattern also adhering to the asynchronous Future pattern.

the asynchronous behavior of the design pattern of the ara::com API.

To avoid having the latency present, yet being consistent with the ara::com design pattern, instead of offering a remote resource handler, a local handler will be provided.

From this handle, the Application will be able to inquire for the type of Time Base offered (which shall be one of the five types presented above) to then obtain a specialized class implementation for that type of Time Base. From this handle, the Application will also

The TS module itself does not provide means to synchronize TBRs to Time Bases on other nodes and/or ECUs like network time protocols or time agreement protocols.

An implementation of TBRs may have a dedicated cyclic functionality, which retrieves the time information from the Time Synchronization Ethernet module or alike to syn-

The Application consumes the time information provided and managed by the TBRs. Therefore, the TBRs serve as Time Base brokers, offering access to Synchronized Time Bases. By doing so, the TS module abstracts from the " real" Time Base provider.

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

be able to create a timer directly.

chronize the TBRs.

8 of 91

therefore inherited to one, some or all of its derived classes

the Time by means of a time synchronization protocol/bus/mes-

DST), is the practice of advancing clocks during summer months so that evening daylight lasts longer, while sacrificing normal sunrise times. Typically, regions that use daylight saving time adjust clocks forward one hour close to the start of spring and adjust

Document ID 880: AUTOSAR\_SWS\_TimeSync

them backward in the autumn to standard time

The glossary below includes acronyms and abbreviations relevant to the Time Syn-

Core Method A method that belongs to the " GeneralTimeBase" Class and it is

Timesync Time Synchronization (Refers to the action of Synchronizing

DLS Day light Saving, also know as Daylight Saving Time (abbreviated

**Definition:** A Clock refers to the unit conformed by the combination of a Time Base (either synchronized against an external source or not) and a hardware capable of changing cyclically the electric state of its output (i.e. toggling between two different voltage levels). The frequency of such electric state changes can be adjustable. This hardware could be i.e. part of a microcontroller, or an external electronic component. Likewise the Synchronized Time Base information can be acquired from an external

Therefore when talking about a Clock we may refer to either its quality (i.e. rate, accuracy, etc.) or to the Time Base it holds (i.e. time information relative to the Global

— AUTOSAR CONFIDENTIAL —

Position, daylight, etc.) depending on the context that holds the term.

chronization module that are not included in the [\[2,](#page-14-4) AUTOSAR glossary].

StbM Synchronized Time Base Manager

gPTP Generalized Precision Time Protocol

sages) TSP A bus specific Time Synchronization Provider

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

<span id="page-8-1"></span>**2.1 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

TS Time Synchronization TBR Time Base Resource

NTP Network Time Protocol PTP Precision Time Protocol

UTC Coordinated Universal Time

OS Operating System

source like a RTC, GPS, Ethernet, etc.

<span id="page-8-2"></span>**2.2 Definitions**

<span id="page-8-3"></span>**2.2.1 Clock**

9 of 91

**Definition:** A Global Time Master is the global owner and origin for a certain Time

**Definition:** A Synchronized Time Base is a Time Base existing at a processing entity (actor / processor / node of a distributed system) that is synchronized with Time Bases at different processing entities. A Synchronized Time Base can be achieved by time protocols or time agreement protocols that derive the Synchronized Time Base in a defined way from one or more physical Time Bases (i.e. Network Time Protocol (NTP)). The synchronization will apply to the clock rate and optionally also to the Time Base

A Synchronized Time Base allows synchronized action of the processing units. Syn-

More than one Synchronized Time Base can exist at one processing unit, e.g. a NTP node will have the Synchronized Time Base retrieved from NTP in the network cluster but might also have a Synchronized Time Base derived from the time provided by a UTC time server (which is based on a set of atomic clocks). Both Synchronized Time Bases will probably have slightly different rates, and there is no relationship defined

**Definition:** An Offset Time Base is a Time Base existing at a processing entity (actor / processor / node of a distributed system). An Offset Time Base depends on one particular Synchronized Time Base, therefore it is synchronized with the same Time

An Offset Time Base holds an offset value relative to the Time Base of its underlying Synchronized TBR. Therefore, it provides to the Application a time base with a value of its underlying Synchronized TBR plus the Offset value it holds. Since an Offset Time Base receives its time value from the same TSP as its underlying Synchronized TBR,

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

it might present as well rate deviation and this might as well be corrected.

**Definition:** A Time Base is a unique time entity characterized by:

Base and on the top of the Time Base hierarchy for that Time Base.

chronized Time Bases are often called " Global Time".

<span id="page-9-0"></span>**2.2.2 Global Time Master**

<span id="page-9-1"></span>**2.2.3 Synchronized Time Base**

between their absolute values.

Base Source as its underlying TBR.

<span id="page-9-2"></span>**2.2.4 Offset Time Base**

<span id="page-9-3"></span>**2.2.5 Time Base**

10 of 91

absolute value.

• Progression of time, which denotes how time progresses, i.e. the rate (which for instance, might be derived from a local quartz oscillator) and absolute changes of the time value at certain point in times (e.g. effects of offset correction in NTP).

• Ownership, which denotes who is the owner of the Time Base. A distributed NTP Time Base e.g. has multiple owners and the progression of time with respect to

• Reference to the physical world, i.e. whether the Time Base is a relative Time Base counting local operation time of an ECU or representing an absolute time like UTC. A Time Base can have more than one reference, e.g. it can be a relative time which, in combination with an offset value, also represents an absolute time.

• Relative, which represents the accumulated overall operating time of a vehicle, i.e. this Time Base does not start with a value of zero whenever the vehicle starts

A Pure Local Time Base is a Time Base with a local scope as it is neither propagated to other nodes nor received from other nodes. A Pure Local Time Base will only locally be set and read. It is therefore possible to have multiple Pure Local Time Bases with the same Time Domain number in various nodes in parallel. A Pure Local Time Base behaves like a Synchronized Time Base since it progresses in time, however it is not synchronized via TSP modules. Pure Local Time Bases behaving like an Offset Time

**Definition:** A Time Base Provider is the role that a TSP module takes for a given Time Base. Therefore a TSP module can contain one or more Time Base providers. Time Base providers are either of type importer or exporter, whereas an importer acts as Time Slave and an exporter acts as Time Master. A Time Gateway consists of one Time Base importer and one or more Time Base exporters for a given Time Base. In order to limit the terminology, importers are denoted as slaves and exporters are

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

rate and offset corrections is a result of involving a subset of NTP nodes.

Examples of Time Bases in vehicles are:

A Time Base implies the availability of a Clock.

**Special case " Pure Local Time Base":**

operating.

Bases are not supported.

<span id="page-10-0"></span>**2.2.6 Time Base Provider**

denoted as masters.

11 of 91

• Absolute, which is based on a GPS based time.

• Relative, starting at zero when the ECU begins its operation.

**Definition:** A Time Communication Port is a physical communication interface (in AUTOSAR coverable by the item: Physical Connector) at an ECU which is used to

**Definition:** A Time Communication Service is an interaction between Time Bases which is performed by Time Base providers. Time communication services are message based between a Time Master and one or more Time Slaves or between one

The following figure shows a network topology example and the related terminology.

**Figure 2.1: Terminology Example**

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

This kind of Application autonomously calls the TS either:

• To read time information from the TBRs

<span id="page-11-0"></span>**2.2.7 Time Communication Port**

<span id="page-11-1"></span>**2.2.8 Time Communication Service**

Time Slave and his Time Master.

<span id="page-11-2"></span>**2.2.9 Time Base Application**

1. **Active Application**

12 of 91

transport time information.

• To update the Time Base maintained by a TBR, according to application

This feature will be provided at a later release/version of the TS.

This feature will be provided at a later release/version of the TS.

Time Sub-Domain which otherwise would be equal to the Time Domain itself.

**Definition:** A Time Domain denotes which components (e.g. nodes, communication systems) are linked to a certain Time Base. A Time Domain can contain zero or more Time Sub-Domains. If the timing hierarchy of a Time Domain contains no Time Gateways, i.e. all nodes are connected to the same bus system, then there is no dedicated

**Definition:** A Time Gateway is a set of entities where one entity is acting as Time Slave for a certain Time Base. The other (one or more) entities are acting as Time Masters which are distributing this Time Base to sets of Time Slaves. A Timesync ECU can

**Definition:** The Time Hierarchy describes how a certain Time Base is distributed, starting at the Global Time Master and being distributed across various Time Gateways

**Definition:** A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain segment of a

If a Time Master is also the owner of the Time Base then he is the Global Time Master. A Time Gateway typically consists of one Time Slave and one or more Time Masters. When mapping time entities to real ECUs it has to be noted, that an ECU could be Time Master (or even Global Time Master) for one Time Base and Time Slave for another

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

communication network, being a source for this Time Base.

**Special Case " Pure Local Time Master":**

information.

2. **Triggered Application**

3. **Notification Application**

<span id="page-12-0"></span>**2.2.10 Time Domain**

<span id="page-12-1"></span>**2.2.11 Time Gateway**

<span id="page-12-2"></span>**2.2.12 Time Hierarchy**

<span id="page-12-3"></span>**2.2.13 Time Master**

Time Base.

13 of 91

contain multiple Time Gateways.

(if present) to various Time Slaves.

A Pure Local Time Master is an entity which is the master of a Pure Local Time Base

**Definition:** A Time Slave is an entity, which is the recipient for a certain Time Base within a certain segment of a communication network, being a consumer for this Time

**Definition:** A Time Sub-Domain denotes which components (e.g. nodes) are linked to

**Definition:** A Timesync ECU is an ECU which is part of a Time Domain by containing

**Definition:** TSP modules are bus specific modules to receive or transmit time information on bus systems by applying bus specific mechanisms. A Timesync module can

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

a certain Time Base, whereas the scope is limited to one communication bus.

and which therefore does not propagate this Time Base to any Time Slave.

<span id="page-13-0"></span>**2.2.14 Time Slave**

<span id="page-13-1"></span>**2.2.15 Time Sub-domain**

<span id="page-13-2"></span>**2.2.16 Timesync ECU**

<span id="page-13-3"></span>**2.2.17 TSP Module**

14 of 91

one or more Time Slaves or Time Masters.

serve multiple communication buses of the same type.

Base.

<span id="page-14-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_TimeSync

<span id="page-14-2"></span>**3.2 Related specification**

General], which is also valid for TS.

quired specification for TS.

15 of 91

<http://www.iso.org>

AUTOSAR\_SWS\_BSWGeneral

<span id="page-14-4"></span>[2] Glossary

<span id="page-14-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-14-6"></span>[4] Requirements on Time Synchronization for Adaptive Platform

<span id="page-14-7"></span>[5] ISO/IEC 14882:2011, Information technology – Programming languages – C++

<span id="page-14-8"></span>[6] Standard for Information Technology–Portable Operating System Interface

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-14-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

<span id="page-14-3"></span>[1] Specification of Synchronized Time-Base Manager AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-14-5"></span>[3] General Specification of Basic Software Modules

(POSIX(R)) Base Specifications, Issue 7

<span id="page-14-9"></span>[7] Specification of Communication Management

AUTOSAR\_SWS\_TimeSyncOverEthernet

AUTOSAR\_SWS\_CommunicationManagement

<span id="page-14-10"></span>[8] Specification of Time Synchronization over Ethernet

<http://pubs.opengroup.org/onlinepubs/9699919799/>

<span id="page-15-0"></span>**4 Constraints and assumptions**

Please refer to the corresponding model elements.

modules) are out of the scope of this module.

<span id="page-15-4"></span>**4.2 Applicability to car domains**

<span id="page-15-5"></span>**4.3 Recommendation**

16 of 91

The Time Synchronization module is bound to Adaptive Platform Systems.

Application should not get any handle for Time Base Resources).

For the TS, it is necessary that at least there is one TBR in the system, otherwise no functionality can be provided to the Adaptive Application (i.e. the Adaptive

Errors, which occurred during Global Time establishment and which are not caused by the module itself (i.e. loss of PTP global time is not an issue of the TS but of the TSP

The concept is targeted at supporting time-critical automotive applications. This does not mean that the concept has all that is required by such systems though, but crucial timing-related features which cannot be deferred to implementation are considered.

In the case where the TSP is based on Ethernet, the protocol to be used should be PTP, as defined in CP. Nevertheless, any assumptions regarding or related to the usage

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

or the existence of static networks should be avoided by any means.

Any other protocol might be supported in the future.

<span id="page-15-1"></span>**4.1 Limitations**

<span id="page-15-2"></span>**4.1.1 Configuration**

<span id="page-15-3"></span>**4.1.2 Out of Scope**

<span id="page-16-0"></span>**5 Dependencies to other modules**

TS is part of the ara::com [**?**, ] namespace.

17 of 91

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

The following tables reference the requirements specified in the Requirements on Time

Please note that if column "Satisfied by" is empty for a specific requirement this means

Synchronization for Adaptive Platform [\[4\]](#page-14-6) and links to the fulfillment of these.

<span id="page-17-0"></span>**6 Requirements Tracing**

that this requirement is not fulfilled by this document.

<span id="page-17-1"></span>**[RS\_TS\_00001]** The configuration shall allow the

<span id="page-17-4"></span>**[RS\_TS\_00002]** The TS instance, independently

Base

<span id="page-17-3"></span>**[RS\_TS\_00003]** The TS shall initialize the Local

<span id="page-17-2"></span>**[RS\_TS\_00005]** The TS shall allow customers to

18 of 91

have access to the Synchronized Time Base

of the Role it is acting like, shall always maintain its own Time

Time Base with zero at startup

**Requirement Description Satisfied by**

roles for a Time Base

TS module to support different

AUTOSAR AP Release 17-10

[\[SWS\\_TS\\_00001\]](#page-23-0) [\[SWS\\_TS\\_00004\]](#page-26-0) [\[SWS\\_TS\\_00008\]](#page-32-4) [\[SWS\\_TS\\_00069\]](#page-50-2) [\[SWS\\_TS\\_00070\]](#page-50-3) [\[SWS\\_TS\\_00071\]](#page-51-2) [\[SWS\\_TS\\_00072\]](#page-51-3) [\[SWS\\_TS\\_00073\]](#page-51-4) [\[SWS\\_TS\\_00074\]](#page-51-5) [\[SWS\\_TS\\_00075\]](#page-51-6) [\[SWS\\_TS\\_00076\]](#page-52-1) [\[SWS\\_TS\\_00077\]](#page-52-2) [\[SWS\\_TS\\_00078\]](#page-52-3) [\[SWS\\_TS\\_00079\]](#page-52-4) [\[SWS\\_TS\\_00080\]](#page-52-5) [\[SWS\\_TS\\_00081\]](#page-53-2) [\[SWS\\_TS\\_00082\]](#page-53-3) [\[SWS\\_TS\\_00083\]](#page-53-4) [\[SWS\\_TS\\_00088\]](#page-61-3) [\[SWS\\_TS\\_00088\]](#page-61-3) [\[SWS\\_TS\\_00091\]](#page-58-2) [\[SWS\\_TS\\_00092\]](#page-57-2) [\[SWS\\_TS\\_00094\]](#page-56-3) [\[SWS\\_TS\\_00103\]](#page-59-1) [\[SWS\\_TS\\_00104\]](#page-60-0) [\[SWS\\_TS\\_00105\]](#page-60-1) [\[SWS\\_TS\\_00106\]](#page-60-2) [\[SWS\\_TS\\_00107\]](#page-60-3) [\[SWS\\_TS\\_00109\]](#page-61-4) [\[SWS\\_TS\\_00110\]](#page-60-4) [\[SWS\\_TS\\_00112\]](#page-63-2) [\[SWS\\_TS\\_00113\]](#page-63-3) [\[SWS\\_TS\\_00114\]](#page-63-4) [\[SWS\\_TS\\_00115\]](#page-64-2) [\[SWS\\_TS\\_00132\]](#page-27-3) [\[SWS\\_TS\\_00133\]](#page-34-2) [\[SWS\\_TS\\_00134\]](#page-34-3) [\[SWS\\_TS\\_00145\]](#page-53-5) [\[SWS\\_TS\\_00146\]](#page-53-6) [\[SWS\\_TS\\_00147\]](#page-54-2) [\[SWS\\_TS\\_00150\]](#page-63-5) [\[SWS\\_TS\\_00152\]](#page-65-2) [\[SWS\\_TS\\_00154\]](#page-66-2) [\[SWS\\_TS\\_00156\]](#page-67-3)

[\[SWS\\_TS\\_00023\]](#page-35-2) [\[SWS\\_TS\\_00029\]](#page-38-1) [\[SWS\\_TS\\_00037\]](#page-38-2) [\[SWS\\_TS\\_00038\]](#page-38-3) [\[SWS\\_TS\\_00039\]](#page-38-4) [\[SWS\\_TS\\_00040\]](#page-38-5) [\[SWS\\_TS\\_00041\]](#page-38-6) [\[SWS\\_TS\\_00042\]](#page-38-7) [\[SWS\\_TS\\_00097\]](#page-57-3) [\[SWS\\_TS\\_00102\]](#page-59-2)

[\[SWS\\_TS\\_00002\]](#page-24-0) [\[SWS\\_TS\\_00003\]](#page-24-1) [\[SWS\\_TS\\_00004\]](#page-26-0) [\[SWS\\_TS\\_00014\]](#page-33-5) [\[SWS\\_TS\\_00022\]](#page-34-4) [\[SWS\\_TS\\_00031\]](#page-58-3) [\[SWS\\_TS\\_00069\]](#page-50-2) [\[SWS\\_TS\\_00070\]](#page-50-3) [\[SWS\\_TS\\_00071\]](#page-51-2) [\[SWS\\_TS\\_00072\]](#page-51-3) [\[SWS\\_TS\\_00073\]](#page-51-4) [\[SWS\\_TS\\_00074\]](#page-51-5) [\[SWS\\_TS\\_00075\]](#page-51-6) [\[SWS\\_TS\\_00076\]](#page-52-1) [\[SWS\\_TS\\_00077\]](#page-52-2) [\[SWS\\_TS\\_00078\]](#page-52-3) [\[SWS\\_TS\\_00079\]](#page-52-4) [\[SWS\\_TS\\_00080\]](#page-52-5) [\[SWS\\_TS\\_00081\]](#page-53-2) [\[SWS\\_TS\\_00082\]](#page-53-3) [\[SWS\\_TS\\_00083\]](#page-53-4) [\[SWS\\_TS\\_00090\]](#page-56-4) [\[SWS\\_TS\\_00128\]](#page-62-2) [\[SWS\\_TS\\_00145\]](#page-53-5) [\[SWS\\_TS\\_00146\]](#page-53-6) [\[SWS\\_TS\\_00147\]](#page-54-2) [\[SWS\\_TS\\_00151\]](#page-65-3) [\[SWS\\_TS\\_00153\]](#page-66-3)

Document ID 880: AUTOSAR\_SWS\_TimeSync

[\[SWS\\_TS\\_00108\]](#page-59-3)

[\[SWS\\_TS\\_00006\]](#page-30-5)

[\[SWS\\_TS\\_00155\]](#page-67-4)

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_TS\\_00042\]](#page-38-7)

[\[SWS\\_TS\\_00156\]](#page-67-3)

**Requirement Description Satisfied by**

information to TSP modules

time base of a Time Slave, on reception of a Time Master value

maintain its Time Bases based on a Time Base reference clock

synchronization status of a Time

master side to set the Global

master side to trigger time transmission by the TSP module

and TSP modules to read the offset value of an Offset Time

customers and TSP modules to set the offset value of an Offset

read User Data propagated via

set User Data propagated via

about elapsed pre-defined time

— AUTOSAR CONFIDENTIAL —

Master Time Base

the TSP modules.

the TSP modules.

about status events

<span id="page-18-10"></span>**[RS\_TS\_00006]** The TS shall provide time

<span id="page-18-7"></span>**[RS\_TS\_00008]** The TS shall continuously

<span id="page-18-1"></span>**[RS\_TS\_00009]** The TS shall maintain the

Base

<span id="page-18-2"></span>**[RS\_TS\_00010]** The TS shall allow customer on

<span id="page-18-11"></span>**[RS\_TS\_00011]** The TS shall allow customers on

<span id="page-18-4"></span>**[RS\_TS\_00012]** The TS shall allow customers

Base

<span id="page-18-0"></span>**[RS\_TS\_00014]** The TS shall allow customers to

<span id="page-18-6"></span>**[RS\_TS\_00015]** The TS shall allow customers to

<span id="page-18-8"></span>**[RS\_TS\_00016]** The TS shall notify customers

<span id="page-18-9"></span>**[RS\_TS\_00017]** The TS shall notify customers

span.

19 of 91

<span id="page-18-3"></span>**[RS\_TS\_00013]** The TS shall allow the

Time

<span id="page-18-5"></span>**[RS\_TS\_00007]** The TS shall synchronize the

AUTOSAR AP Release 17-10

[\[SWS\\_TS\\_00147\]](#page-54-2) [\[SWS\\_TS\\_00155\]](#page-67-4)

[\[SWS\\_TS\\_00019\]](#page-34-5) [\[SWS\\_TS\\_00037\]](#page-38-2)

[\[SWS\\_TS\\_00023\]](#page-35-2) [\[SWS\\_TS\\_00091\]](#page-58-2) [\[SWS\\_TS\\_00092\]](#page-57-2) [\[SWS\\_TS\\_00150\]](#page-63-5) [\[SWS\\_TS\\_00152\]](#page-65-2) [\[SWS\\_TS\\_00154\]](#page-66-2)

[\[SWS\\_TS\\_00007\]](#page-30-6) [\[SWS\\_TS\\_00011\]](#page-36-1) [\[SWS\\_TS\\_00012\]](#page-33-6) [\[SWS\\_TS\\_00020\]](#page-36-2) [\[SWS\\_TS\\_00024\]](#page-35-3) [\[SWS\\_TS\\_00025\]](#page-35-4) [\[SWS\\_TS\\_00026\]](#page-35-5) [\[SWS\\_TS\\_00027\]](#page-36-3) [\[SWS\\_TS\\_00028\]](#page-36-4) [\[SWS\\_TS\\_00030\]](#page-36-5) [\[SWS\\_TS\\_00032\]](#page-36-6) [\[SWS\\_TS\\_00033\]](#page-36-7) [\[SWS\\_TS\\_00034\]](#page-36-8) [\[SWS\\_TS\\_00035\]](#page-37-3) [\[SWS\\_TS\\_00036\]](#page-37-4) [\[SWS\\_TS\\_00067\]](#page-47-2) [\[SWS\\_TS\\_00087\]](#page-55-2) [\[SWS\\_TS\\_00139\]](#page-36-9) [\[SWS\\_TS\\_00140\]](#page-36-10) [\[SWS\\_TS\\_00141\]](#page-36-11)

[\[SWS\\_TS\\_00013\]](#page-33-7) [\[SWS\\_TS\\_00018\]](#page-34-6) [\[SWS\\_TS\\_00098\]](#page-58-4) [\[SWS\\_TS\\_00099\]](#page-59-4) [\[SWS\\_TS\\_00100\]](#page-59-5) [\[SWS\\_TS\\_00101\]](#page-59-6) [\[SWS\\_TS\\_00102\]](#page-59-2) [\[SWS\\_TS\\_00103\]](#page-59-1) [\[SWS\\_TS\\_00104\]](#page-60-0) [\[SWS\\_TS\\_00105\]](#page-60-1) [\[SWS\\_TS\\_00106\]](#page-60-2) [\[SWS\\_TS\\_00107\]](#page-60-3) [\[SWS\\_TS\\_00108\]](#page-59-3) [\[SWS\\_TS\\_00110\]](#page-60-4)

[\[SWS\\_TS\\_00103\]](#page-59-1) [\[SWS\\_TS\\_00104\]](#page-60-0) [\[SWS\\_TS\\_00105\]](#page-60-1) [\[SWS\\_TS\\_00106\]](#page-60-2) [\[SWS\\_TS\\_00107\]](#page-60-3) [\[SWS\\_TS\\_00110\]](#page-60-4)

[\[SWS\\_TS\\_00017\]](#page-34-7) [\[SWS\\_TS\\_00095\]](#page-56-5)

[\[SWS\\_TS\\_00016\]](#page-34-8) [\[SWS\\_TS\\_00055\]](#page-40-1) [\[SWS\\_TS\\_00056\]](#page-41-0) [\[SWS\\_TS\\_00057\]](#page-41-1) [\[SWS\\_TS\\_00058\]](#page-41-2) [\[SWS\\_TS\\_00059\]](#page-42-1) [\[SWS\\_TS\\_00060\]](#page-42-2) [\[SWS\\_TS\\_00112\]](#page-63-2)

[\[SWS\\_TS\\_00119\]](#page-67-5) [\[SWS\\_TS\\_00120\]](#page-68-2)

[\[SWS\\_TS\\_00021\]](#page-34-9) [\[SWS\\_TS\\_00088\]](#page-61-3)

[\[SWS\\_TS\\_00064\]](#page-44-2) [\[SWS\\_TS\\_00068\]](#page-50-4)

[\[SWS\\_TS\\_00064\]](#page-44-2) [\[SWS\\_TS\\_00068\]](#page-50-4)

Document ID 880: AUTOSAR\_SWS\_TimeSync

[\[SWS\\_TS\\_00114\]](#page-63-4)

[\[SWS\\_TS\\_00113\]](#page-63-3)

[\[SWS\\_TS\\_00144\]](#page-27-4)

[\[SWS\\_TS\\_00088\]](#page-61-3)

[\[SWS\\_TS\\_00142\]](#page-39-8)

[\[SWS\\_TS\\_00058\]](#page-41-2)

[\[SWS\\_TS\\_00149\]](#page-70-3)

[\[SWS\\_TS\\_00157\]](#page-28-3)

**Requirement Description Satisfied by**

<span id="page-19-4"></span>**[RS\_TS\_00018]** The TS shall support rate

correction

<span id="page-19-5"></span>**[RS\_TS\_00019]** The TS shall support damping

<span id="page-19-1"></span>**[RS\_TS\_00021]** The TS shall provide interfaces

status

<span id="page-19-0"></span>**[RS\_TS\_00022]** The TS shall support custom clocks

<span id="page-19-2"></span>**[RS\_TS\_00023]** The TS shall offer interfaces

types.

<span id="page-19-3"></span>**[RS\_TS\_00026]** The TS shall provide to the

20 of 91

offset correction

to query the synchronization

able to handle std::chrono data

customers a specific API per type of Time Base Resource

— AUTOSAR CONFIDENTIAL —

AUTOSAR AP Release 17-10

[\[SWS\\_TS\\_00029\]](#page-38-1) [\[SWS\\_TS\\_00037\]](#page-38-2) [\[SWS\\_TS\\_00038\]](#page-38-3) [\[SWS\\_TS\\_00039\]](#page-38-4) [\[SWS\\_TS\\_00040\]](#page-38-5) [\[SWS\\_TS\\_00041\]](#page-38-6) [\[SWS\\_TS\\_00042\]](#page-38-7) [\[SWS\\_TS\\_00043\]](#page-39-0) [\[SWS\\_TS\\_00044\]](#page-39-1) [\[SWS\\_TS\\_00045\]](#page-39-2) [\[SWS\\_TS\\_00046\]](#page-39-3) [\[SWS\\_TS\\_00047\]](#page-39-4) [\[SWS\\_TS\\_00048\]](#page-39-5) [\[SWS\\_TS\\_00049\]](#page-39-6) [\[SWS\\_TS\\_00050\]](#page-39-7) [\[SWS\\_TS\\_00051\]](#page-40-2) [\[SWS\\_TS\\_00052\]](#page-40-3) [\[SWS\\_TS\\_00053\]](#page-40-4) [\[SWS\\_TS\\_00054\]](#page-40-5) [\[SWS\\_TS\\_00061\]](#page-42-3) [\[SWS\\_TS\\_00062\]](#page-42-4) [\[SWS\\_TS\\_00063\]](#page-42-5) [\[SWS\\_TS\\_00084\]](#page-54-3) [\[SWS\\_TS\\_00109\]](#page-61-4)

[\[SWS\\_TS\\_00042\]](#page-38-7) [\[SWS\\_TS\\_00045\]](#page-39-2) [\[SWS\\_TS\\_00050\]](#page-39-7) [\[SWS\\_TS\\_00051\]](#page-40-2) [\[SWS\\_TS\\_00052\]](#page-40-3) [\[SWS\\_TS\\_00054\]](#page-40-5) [\[SWS\\_TS\\_00056\]](#page-41-0) [\[SWS\\_TS\\_00057\]](#page-41-1)

[\[SWS\\_TS\\_00005\]](#page-26-1) [\[SWS\\_TS\\_00035\]](#page-37-3) [\[SWS\\_TS\\_00086\]](#page-55-3) [\[SWS\\_TS\\_00118\]](#page-67-6) [\[SWS\\_TS\\_00119\]](#page-67-5) [\[SWS\\_TS\\_00120\]](#page-68-2) [\[SWS\\_TS\\_00121\]](#page-68-3) [\[SWS\\_TS\\_00122\]](#page-68-4) [\[SWS\\_TS\\_00123\]](#page-69-2) [\[SWS\\_TS\\_00124\]](#page-69-3) [\[SWS\\_TS\\_00125\]](#page-69-4) [\[SWS\\_TS\\_00126\]](#page-70-2) [\[SWS\\_TS\\_00127\]](#page-71-2) [\[SWS\\_TS\\_00129\]](#page-71-3) [\[SWS\\_TS\\_00130\]](#page-71-4) [\[SWS\\_TS\\_00131\]](#page-71-5) [\[SWS\\_TS\\_00136\]](#page-35-6) [\[SWS\\_TS\\_00137\]](#page-35-7) [\[SWS\\_TS\\_00138\]](#page-35-8) [\[SWS\\_TS\\_00143\]](#page-71-6)

[\[SWS\\_TS\\_00001\]](#page-23-0) [\[SWS\\_TS\\_00132\]](#page-27-3)

[\[SWS\\_TS\\_00014\]](#page-33-5) [\[SWS\\_TS\\_00015\]](#page-33-8)

[\[SWS\\_TS\\_00009\]](#page-32-5) [\[SWS\\_TS\\_00010\]](#page-32-6) [\[SWS\\_TS\\_00031\]](#page-58-3) [\[SWS\\_TS\\_00065\]](#page-45-4) [\[SWS\\_TS\\_00066\]](#page-46-3) [\[SWS\\_TS\\_00069\]](#page-50-2) [\[SWS\\_TS\\_00070\]](#page-50-3) [\[SWS\\_TS\\_00071\]](#page-51-2) [\[SWS\\_TS\\_00072\]](#page-51-3) [\[SWS\\_TS\\_00073\]](#page-51-4) [\[SWS\\_TS\\_00074\]](#page-51-5) [\[SWS\\_TS\\_00075\]](#page-51-6) [\[SWS\\_TS\\_00076\]](#page-52-1) [\[SWS\\_TS\\_00077\]](#page-52-2) [\[SWS\\_TS\\_00078\]](#page-52-3) [\[SWS\\_TS\\_00079\]](#page-52-4) [\[SWS\\_TS\\_00080\]](#page-52-5) [\[SWS\\_TS\\_00081\]](#page-53-2) [\[SWS\\_TS\\_00082\]](#page-53-3) [\[SWS\\_TS\\_00083\]](#page-53-4) [\[SWS\\_TS\\_00085\]](#page-54-4) [\[SWS\\_TS\\_00088\]](#page-61-3) [\[SWS\\_TS\\_00088\]](#page-61-3) [\[SWS\\_TS\\_00090\]](#page-56-4)

[\[SWS\\_TS\\_00155\]](#page-67-4)

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

**Requirement Description Satisfied by**

21 of 91

AUTOSAR AP Release 17-10

[\[SWS\\_TS\\_00093\]](#page-55-4) [\[SWS\\_TS\\_00094\]](#page-56-3) [\[SWS\\_TS\\_00096\]](#page-57-4) [\[SWS\\_TS\\_00098\]](#page-58-4) [\[SWS\\_TS\\_00099\]](#page-59-4) [\[SWS\\_TS\\_00100\]](#page-59-5) [\[SWS\\_TS\\_00101\]](#page-59-6) [\[SWS\\_TS\\_00102\]](#page-59-2) [\[SWS\\_TS\\_00103\]](#page-59-1) [\[SWS\\_TS\\_00104\]](#page-60-0) [\[SWS\\_TS\\_00105\]](#page-60-1) [\[SWS\\_TS\\_00106\]](#page-60-2) [\[SWS\\_TS\\_00107\]](#page-60-3) [\[SWS\\_TS\\_00108\]](#page-59-3) [\[SWS\\_TS\\_00109\]](#page-61-4) [\[SWS\\_TS\\_00110\]](#page-60-4) [\[SWS\\_TS\\_00111\]](#page-62-3) [\[SWS\\_TS\\_00112\]](#page-63-2) [\[SWS\\_TS\\_00113\]](#page-63-3) [\[SWS\\_TS\\_00114\]](#page-63-4) [\[SWS\\_TS\\_00115\]](#page-64-2) [\[SWS\\_TS\\_00116\]](#page-64-3) [\[SWS\\_TS\\_00117\]](#page-65-4) [\[SWS\\_TS\\_00124\]](#page-69-3) [\[SWS\\_TS\\_00128\]](#page-62-2) [\[SWS\\_TS\\_00133\]](#page-34-2) [\[SWS\\_TS\\_00134\]](#page-34-3) [\[SWS\\_TS\\_00135\]](#page-35-9) [\[SWS\\_TS\\_00145\]](#page-53-5) [\[SWS\\_TS\\_00146\]](#page-53-6) [\[SWS\\_TS\\_00147\]](#page-54-2) [\[SWS\\_TS\\_00148\]](#page-66-4) [\[SWS\\_TS\\_00151\]](#page-65-3) [\[SWS\\_TS\\_00153\]](#page-66-3)

<span id="page-21-0"></span>**7 Functional specification**

• Constructor Behavior (Initialization)

• Startup Behavior

• Shutdown Behavior

• Normal Operation

• Error Classification

<span id="page-21-1"></span>**7.1 General Overview of TS**

• StbM of the Classic Platform

• The Time posix interface [\[6\]](#page-14-8)

API and their equivalent interface in StbM.

timeLeap (attribute of the TimeBase Status

*Time Synchronization API - AP StbM - CP*

now StbM\_GetCurrentTime calculateTimeDiff StbM\_GetCurrentTimeDiff setTime StbM\_SetGlobalTime updateTime StbM\_UpdateGlobalTime

setUserData StbM\_SetUserData setOffset StbM\_SetOffset getOffset StbM\_GetOffset

getRateDeviation StbM\_GetRateDeviation setRateCorrection StbM\_SetRateCorrection

• Error Handling

• Version Check

std::chrono like flavor.

class)

22 of 91

The functional behavior is described under the following specific contexts:

For the Adaptive Platform, three different technologies were considered to fulfill such

After an analysis of the interfaces of these modules and the Time Synchronization features they cover, the motivation is to design a Time Synchronization API that provides a functionality wrapped around the StbM module of the Classic Platform, but with a

The following table shows the interfaces provided to the Application by means of this

— AUTOSAR CONFIDENTIAL —

StbM\_GetTimeLeap

Document ID 880: AUTOSAR\_SWS\_TimeSync

Time Synchronization requirements. These technologies were:

• Library chrono - either std::chrono (C++11) or boost::chrono [\[5\]](#page-14-7)

StbM\_GetMasterConfig

StbM\_GetTimeBaseUpdateCounter

getTimeBaseStatus StbM\_GetTimeBaseStatus

Time Synchronization functionality is offered via the different TBRs.

The following image shows the Class Diagrams of the TBR Proxies.

proxy (for more detailed information, please refer to [**?**, ]).

**Table 7.1: Interface comparison between TS and STBM**

The TS design offers five different Time Base interfaces to the Application. Each Time Base interface is corresponding to a particular Time Base type. Time Base types can

A reference of the TBRs available in the system are offered to the application by means

The term "Resource Proxy" will be used in this document, and it denotes the usage of a proxy (like described in [\[7\]](#page-14-9)) dedicated to offer Resources available in the system

All the TBRs handles are discovered/retrieved by means of the static methods of a

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

startTimer (under methods namespace) StbM\_StartTimer

updateCount (atribute of the TimeBase

• Master Time Bases

• Slave Time Bases

**–** Offset Master

**–** Offset Slave

• Pure Local Time Base

of the "Resource Proxys" of the TS.

instead of Services.

23 of 91

**–** Synchronized Master

**–** Synchronized Slave

This information is accessible via the Status

be any of the following - as explained in [chapter](#page-6-0) [1:](#page-6-0)

Status class)

flags

**MasterTimeBaseResourceProxy**

+ StartFindResource(handler: HandleType, instance: InstanceIdentifier): FindResourceHandle

**SlaveTimeBaseResourceProxy**

+ StartFindResource(handler: HandleType, instance: InstanceIdentifier): FindResourceHandle

<span id="page-23-1"></span>**Figure 7.1: TBR Proxy Class Diagram**

— AUTOSAR CONFIDENTIAL —

+ StopFindResource(handle: FindResourceHandle): void + FindResource(instance: InstanceIdentifier): HandleType + M asterTimeBaseResourceProxy(handle: HandleType&)

+ StopFindResource(handle: FindResourceHandle): void + FindResource(instance: InstanceIdentifier): HandleType + SlaveTimeBaseResourceProxy(handle: HandleType&)

+ StartTimer: StartTimer + asOffsetM aster: asOffsetMaster + asSynchM aster: asSynchMaster + asPureLocal: asPureLocal + asGeneralTB: asGeneralTB

+ StartTimer: StartTimer + asOffsetSlave: asOffsetSlave + asSynchSlave: asSynchSlave + asPureLocal: asPureLocal + asGeneralTB: asGeneralTB

<span id="page-23-0"></span>24 of 91

+ GetHandle(): HandleType {query} + getType(): TimebaseType {query}

+ GetHandle(): HandleType {query} + getType(): TimebaseType {query}

AUTOSAR AP Release 17-10

«enumeration» **TimebaseType**

Document ID 880: AUTOSAR\_SWS\_TimeSync

kSynchMasterTBType = 0 kSynchSlaveTBType = 1 kOffsetMasterTBType = 2 kOffsetSlaveTBType = 3 kPureLocalTBType = 4

**[SWS\_TS\_00001]** d The different TBR types shall be identified by a " TimebaseType"

<span id="page-24-0"></span>**[SWS\_TS\_00002]** d References of Slave TBRs shall be given to the Application by means of a "Resource Proxy" dedicated for Slave Time Base Resources - more specifically, by the corresponding methods within the proxy " methods" namespace.

<span id="page-24-1"></span>**[SWS\_TS\_00003]** d References of Master TBRs shall be given to the Application by means of a Resource proxy dedicated for Master Time Base Resources - more specifically, by the corresponding methods within the proxy " methods" namespace. c

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

enumeration as shown in Figure [Figure](#page-23-1) [7.1.](#page-23-1) c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00022\)](#page-19-0)*

The Methods namespace within the TBR proxy looks as follows:

c*[\(RS\\_TS\\_00005\)](#page-17-2)*

*[\(RS\\_TS\\_00005\)](#page-17-2)*

25 of 91

**asOffsetMaster** + operator()(): OffsetMasterTB

**asPureLocal**

**asGeneralTB**

+ operator()(): PureLocalTB

+ operator()(): GeneralTB

methods namespace

**StartTimer**

**Figure 7.2: The Methods namespace.**

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

+ operator()(std::chrono::duration< Rep, Period >, uint32\_t): Future<uint32\_t>

**asOffsetSlave** + operator()(): OffsetSlaveTB

**asSynchSlave**

+ operator()(): SynchSlaveTB

26 of 91

**asSynchMaster** + operator()(): SynchMasterTB

The TS design provides the Application with a specific set of interfaces, according to the type of TBR. In this way, each type of TBR offers specific functionality that is not offered by other TBR or -where applies- it overrides certain functionality according to specific needs or requirements to be fulfilled by the given type of TBR. Still, all the TBR

may be referred to as " GeneralTimeBase" objects.

**GeneralTimeBase**

**SynchSlaveTB**

- durati on: typedef std::chrono::duration::nanoseconds

+ calculateTimeDiff(timeStamp: time\_point): duration

- time\_point: typedef std::chrono::time\_point<SynchSlaveTB>

+ getTimeBaseStatus(): TimeBaseStatus<SynchSlaveTB, SynchSlaveTB>

**OffsetSlaveTB** - durati on: typedef std::chrono::duration::nanoseconds

**GeneralTB** - durati on: typedef std::chrono::duration::nanoseconds

- time\_point: typedef std::chrono::time\_point<GeneralTB>

+ getTimeBaseStatus(): TimeBaseStatus<GeneralTB, GeneralTB>

- time\_point: typedef std::chrono::time\_point<OffsetSlaveTB>

+ getTimeBaseStatus(): TimeBaseStatus<OffsetSlaveTB, SynchSlaveTB>

- rep: typedef duration::rep - period: typedef duration::period

Base Resource), etc.

27 of 91

- rep: typedef duration::rep - period: typedef duration::period

- rep: typedef duration::rep - period: typedef duration::period

- GeneralTB() + now(): time\_point

- OffsetSlaveTB() + getSynchTimebase(): SynchSlaveTB + now(): time\_point

- SynchSlaveTB()

+ now(): time\_point

+ getType(): TimebaseType {query} + *getRateDeviation():std::chrono::duration::nanoseconds*

The " GeneralTimeBase" class cannot be used to instantiate objects.

- rep: typedef duration::rep - period: typedef duration::period

+ setTime(time: time\_point): void + updateTime(time: time\_point): void

- PureLocalTB() + now(): time\_point

The following image depicts the Class Diagram of the Time Base Resources:

**PureLocalTB** - durati on: typedef std::chrono::duration::nanoseconds

- time\_point: typedef std::chrono::time\_point<PureLocalTB>

+ getTimeBaseStatus(): TimeBaseStatus<PureLocalTB, PureLocalTB>

AUTOSAR AP Release 17-10

**SynchMasterTB** - durati on: typedef std::chrono::duration::nanoseconds

- time\_point: typedef std::chrono::time\_point<SynchMasterTB>

+ getTimeBaseStatus(): TimeBaseStatus<SynchMasterTB, SynchMasterTB>

«enumeration» **StatusFlags** kTimeOut = 0 kSynchronized = 1 kSyncToGateway = 2 kTimeLeapFuture = 3 kTimeLeapPast = 4 kHasDLS = 5 kDLSActive = 6

**TB :class STB :class**

Document ID 880: AUTOSAR\_SWS\_TimeSync

**TimeBaseStatus** - durati on: typedef std::chrono::duration::nanoseconds

+ getCreationTime(): template<class TB = TB> std::chrono::time\_point<TB> {query} + operator()(): template<class TB = TB> std::chrono::time\_point<TB> {query}

- rep: typedef duration::rep - period: typedef duration::period

+ setTime(time: time\_point): void + updateTime(time: time\_point): void + setRateCorrection(timeDeviation: duration): void

- SynchMasterTB() + now(): time\_point

**OffsetMasterTB** - durati on: typedef std::chrono::duration::nanoseconds

**MasterTBases**

+ *setUserData(userData:std::vector<std::uint8\_t>): void* + *setUserData(userData:std::vector<std::uint8\_t>&): void*

+ getTimeBaseStatus(): TimeBaseStatus<OffsetMasterTB, SynchMasterTB>

- TimeBaseStatus()

+ getStatusFlag(flag: StatusFlags): bool {query} + getUserData(): std::vector<uint8\_t> {query} + getUpdateCounter(): std::uint8\_t {query} + getTimeBase(): TB & {query} + getTimeLeap(): duration {query} + getSynchStatus(): TimeBaseStatus<STB, STB> + getTimeZone(): std::string

- time\_point: typedef std::chrono::time\_point<OffsetMasterTB>

+ setOffset(offsetTimeStamp: duration): void

- rep: typedef duration::rep - period: typedef duration::period

- OffsetMasterTB()

<span id="page-26-2"></span>**Figure 7.3: Class Diagram of the Time Base Resources.**

The " MasterTBase" class cannot be instantiated, and cannot be used to instantiate objects. The " MasterTBase" is a virtual class that provides its methods to the

**[SWS\_TS\_00004]** d Each Time Base type shall be able to be referenced to, as a

<span id="page-26-1"></span>**[SWS\_TS\_00005]** d Every Time Base Resource present in the system shall be able to generate a Status object to be passed to the Application under request. (i.e.

This " TimeBaseStatus" object contains information relevant to the Time Base Resource it is related to, like status flags, counter of the times the TBR has been updated, time leap information (possibly generated during the last synchronization of the Time

— AUTOSAR CONFIDENTIAL —

<span id="page-26-0"></span>" OffsetMasterTB", " PureLocalTB" and the " SynchMasterTB" classes.

General Time Base Class. c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00005\)](#page-17-2)*

" TimeBaseStatus" object). c*[\(RS\\_TS\\_00021\)](#page-19-1)*

+ getOffset(): duration + getSynchTimebase(): SynchMasterTB + now(): time\_point

+ setTime(time: time\_point): void + updateTime(time: time\_point): void + setRateCorrection(timeDeviation: duration): void

The method getStatusFlag() of the class " TimeBaseStatus" returns the state of the flag that corresponds to the enumeration parameter. The " StatusFlag" enum

**[SWS\_TS\_00144]** d In case the Application wants to retrieve the User Data, it shall do it by means of the getUserData() method of a " TimeBaseStatus" instance.

The TBRs inherit their core functionality from the " GeneralTimeBase" class, by

This chapter describes briefly the general functionality provided by these methods. Details about the usage and / or behavior of these core methods are given in further

For any type of TBR, the Application might be interested in querying for the TBR's type. This functionality extends as well to the proxy associated to a TBR, allowing the Application to query for this information (the type of TBR), even before it gets the

**[SWS\_TS\_00132]** d For all types of TBR, the getType method shall return a " TimebaseType" enumeration value, which denotes its TBR type. c*[\(RS\\_TS\\_00001,](#page-17-1)*

The " getRateDeviation" method returns, if already calculated, the rate deviation of

This is a virtual method. More detailed information about this method is given in the

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

Please refer to figure 4, as well as to section 7.1.1.1. c*[\(RS\\_TS\\_00014\)](#page-18-0)*

<span id="page-27-0"></span>**7.1.1 Core methods of the " GeneralTimeBase" class**

The " GeneralTimeBase" class provides two members:

<span id="page-27-4"></span>provides the semantical meaning.

means of the core methods.

• getRateDeviation

<span id="page-27-1"></span>**7.1.1.1 getType method**

<span id="page-27-3"></span>corresponding specialized interface.

<span id="page-27-2"></span>**7.1.1.2 getRateDeviation method**

further chapters and in [chapter](#page-46-0) [8.](#page-46-0)

a given TBR against the time source it is synchronized.

• getType

chapters.

*[RS\\_TS\\_00022\)](#page-19-0)*

28 of 91

The " now" method is very likely the most commonly used by the Applications that interact with TS. However, this method cannot be part of the " GeneralTimeBase".

This method is implemented in each of the different representations that a TBR could have (i.e. in each specialized interface the application can obtain). The rationale of this design decision: the time\_point information returned by this method should be type

**[SWS\_TS\_00157]** d The Application shall not be able to apply arithmetic operations on

More detailed information about this method is given in the further chapters and on

The "getTimeBaseStatus" method provides an instance of a "TimeBaseStatus" class, which contains all the status related information at time of calling. The "TimeBaseStatus" instance and the information it offers, are bound to the type of the TBR from which this method has been called. To be able to have a "TimeBaseStatus" bound to the type of the TBR, this method has to be templated, and therefore it has to

Additionally to this and since the class "TimeBaseStatus" contains status information and time\_points strictly bounded to a specific type of TBR, this class is implemented as a template. As a reference to the class, see [Figure](#page-26-2) [7.3](#page-26-2) and for the methods of this

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

be defined and implemented on each of the classes of the different TBRs.

This method returns the time\_point of a TBR at the time at which it is called.

time\_points obtained from different TBRs. c*[\(RS\\_TS\\_00023\)](#page-19-2)*

<span id="page-28-1"></span>**7.1.2.1 getTimeBaseStatus method**

class please refer to [chapter](#page-46-0) [8.](#page-46-0)

<span id="page-28-2"></span>**7.1.3 Status Flags of the TBRs**

TS defines the following status flags.

<span id="page-28-0"></span>**7.1.2 now method**

<span id="page-28-3"></span>safe.

Chapter 8.

29 of 91

**Figure 7.4: Status Flags Enumeration.**

The status of the TBRs will be encapsulated within an instance of a

• kTimeOut: Indicate whether a synchronization of the time base of the corre-

• kSynchronized: Indicates if the time base of the corresponding TBR has been

• kSyncToGateway: Indicates if the corresponding TBR updates are based on a

• kTimeLeapFuture: Indicates if there has been a time leap jump into the future.

• kDLSActive: Indicates if the DLS is considered in the time base provided by the

The enumeration values serve the only purpose of allowing the Adaptive Applica-

Time Synchronization mechanisms and protocols (i.e. [\[8\]](#page-14-10) are out of the Scope of this Specification, since TS should be protocol agnostic and therefore it defines the API

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

• kTimeLeapPast: Indicates if there has been a time leap jump into the past.

• kHasDLS: Indicates if the time base of the corresponding TBR have DLS.

The Application can query for specific status information by means of these flags.

successfully synchronized at least once against its time source.

The meaning of these internal flags (when they are set) are:

Time Gateway below the Global Time Master.

tion to refer to a specific status flag, when quering for its value.

sponding TBR is lost / delayed.

" TimeBaseStatus" class.

corresponding TBR.

<span id="page-29-0"></span>**7.1.4 TS and Synchronization**

30 of 91

Interfaces towards the AP Applications.

This chapter describes the initialization performed by the constructor of the Time Base Resources, in order to prepare the TS module for normal behavior - in other words, to prepare the module for providing to the application developer the synchronized time

When the system starts-up, the TBRs constructor have to set the conditions necessary

**[SWS\_TS\_00006]** d During the constructor execution of a Time Base Resource, its

<span id="page-30-6"></span>**[SWS\_TS\_00007]** d During the constructor execution of a Time Base Resource, its

A Global Time network consists of a Time Master and at least one Time Slave. For each Time Domain, its Time Master is distributing the Global Time Base to the connected Time Slaves via Time Synchronization messages. The Time Slave corrects the received Global Time Base by considering the Time Stamp at the transmitter side and

The local time of a Slave Time Base will be maintained autonomously up to the point

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

when it is updated with a new time value from its associated Master Time Base.

<span id="page-30-0"></span>**7.2 Startup behavior**

<span id="page-30-1"></span>**7.2.1 Constructor behavior**

<span id="page-30-5"></span>to start working with the TBR.

clock shall be set to zero. c*[\(RS\\_TS\\_00003\)](#page-17-3)*

Status elements shall be set as follows:

• Status Flags shall be set to zero

• User Data shall be set to zero

• Its clock shall be set to zero.

<span id="page-30-2"></span>**7.3 Shutdown behavior**

<span id="page-30-3"></span>**7.4 Normal Operation**

the own generated receiver Time Stamp.

<span id="page-30-4"></span>**7.4.1 Introduction**

31 of 91

c*[\(RS\\_TS\\_00009\)](#page-18-1)*

• Update Counter shall be set to zero

• Time Leap information shall be set to zero

• Its local reference to its TBR shall be set accordingly.

services.

**Figure 7.5: Global Time Base Distribution.**

The TBRs are present in the System according to a prebuild configuration, which spec-

This prebuild configuration specifies also the type of TBR and in case of Offset Time Base types, it should also specify the Synchronized Time Base Resource they are

The Application gets access to the TBRs existing in the system by means of a find resources mechanism. Therefore, the TS also defines the Time Synchronization "Resource Proxy" and the content of its methods namespace (for more detailed informa-

The interface of the Time Synchronization "Resource Proxy" provides the possibility to

By using a unique identifier, the find method should return one particularly mapped Time Base resource. With the "Any" identifier, the find method will return a list of all

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

use a specific, unique time source identifier or to use the "Any" identifier.

<span id="page-31-0"></span>**7.4.1.1 Time Base Resources in the system**

based on.

32 of 91

ifies the number of TBRs to be available in the system.

tion, please refer to [**?**, ] and to the [section](#page-21-1) [7.1](#page-21-1) of TS).

available Time Base Resources.

This allows the application to get a reference to the TBR type it needs by means of the method classes in the " methods" namespace, and to compare and filter the resources,

From the Time Domain point of view, Time Bases are classified in Synchronized, Offset

The number of Synchronized Time Bases and the Offset Time Bases is not limited by the TS functionality, but by the functional needs of the system to be fulfilled (i.e. the TS does not define a limit of Offset/Synchronized Time Bases identifiers in the system).

<span id="page-32-4"></span>**[SWS\_TS\_00008]** d One Offset Time Base shall depend only on one Synchronized Time Base, whereas a Synchronized Time Base may be referenced by multiple Offset

Therefore, having an Offset Time Base in the system without a dependency to a Syn-

Pure Local Time Bases will be set and read locally; they behave like Synchronized Time Bases since they progress in time, but they are not synchronized via any TSP

**[SWS\_TS\_00009]** d If applicable, virtual methods of the " GeneralTimeBase" class

<span id="page-32-6"></span>**[SWS\_TS\_00010]** d If applicable, virtual methods of the " PureLocalTB" class shall

Additionally to the Type of Time Bases, a TBR can act as a Global Time Master, in which case it is the system wide origin for a given Time Base and its values are dis-

In the role of a Time Slave, the TBR updates its internally maintained local time based on Global Time Base values, which are provided by the corresponding TSP module.

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

The only requirement in regards of the existence of Offset Time Bases states:

for example, by their status attributes (e.g. flags, clock resolution, epoch, etc.).

As already mentioned, TBRs are configured previously to a build.

shall be implemented by the derived classes. c*[\(RS\\_TS\\_00026\)](#page-19-3)*

be implemented by the derived classes. c*[\(RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-32-1"></span>**7.4.2 Roles of the Time Base Resources**

tributed then via the network to other Time Slaves.

<span id="page-32-2"></span>**7.4.2.1 Global Time Master**

<span id="page-32-3"></span>**7.4.2.2 Time Slave**

33 of 91

<span id="page-32-0"></span>**7.4.1.2 Types of Time Bases**

Time Bases. c*[\(RS\\_TS\\_00001\)](#page-17-1)*

chronized Time Base is not possible.

and Pure Local.

<span id="page-32-5"></span>module.

The Synchronized TBRs maintain their local time autonomously, regardless if they have

**[SWS\_TS\_00012]** d If a Synchronized TBR has already received a Global Time Base

The class " SynchMasterTB" inherits from the " PureLocalTB" class, which in turn

The class " SynchMasterTB" implements all the virtual core methods as well as all

**[SWS\_TS\_00013]** d On a valid invocation of setTime() or updateTime()the Synchronized Master TBR shall update the local time of the corresponding Time Base. c

**[SWS\_TS\_00014]** d On a valid invocation of now(), a Synchronized TBR shall offer the current Time Base by means of a 'time\_point' data type compatible to std::chrono.

In this way, the Application is able to cast the returned 'time\_point' to the resolution that

<span id="page-33-8"></span>**[SWS\_TS\_00015]** d calculateTimeDiff() shall return a 'duration' data type com-

The calculation of this duration is the result of subtracting the given time point (as parameter) from the referenced Time Base (i.e. the Synchronized TBR this TBR is

The class " OffsetMasterTB" inherits from " PureLocalTB", which in turn inherits

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

value its " kSynchronized" status flag shall be set. c*[\(RS\\_TS\\_00009\)](#page-18-1)*

The class " SynchSlaveTB" inherits from " GeneralTimeBase".

<span id="page-33-5"></span>The class " SynchSlaveTB" implements all the virtual core methods.

<span id="page-33-0"></span>**7.4.3 Synchronized Time Base Resources**

<span id="page-33-1"></span>**7.4.3.1 Synchronized Master Time Base**

inherits from the " GeneralTimeBase" class.

<span id="page-33-7"></span>the virtual methods of " PureLocalTB".

<span id="page-33-2"></span>**7.4.3.2 Synchronized Slave Time Base**

c*[\(RS\\_TS\\_00005,](#page-17-2) [RS\\_TS\\_00023\)](#page-19-2)*

patible to std::chrono. c*[\(RS\\_TS\\_00023\)](#page-19-2)*

<span id="page-33-3"></span>**7.4.4 Offset Time Base Resources**

<span id="page-33-4"></span>**7.4.4.1 Offset Master Time Base**

from the " GeneralTimeBase" class.

best suits its requirements.

based on).

34 of 91

*[\(RS\\_TS\\_00010\)](#page-18-2)*

<span id="page-33-6"></span>already received a Global Time Base value or not.

The class " OffsetMasterTB" implements all the virtual core methods as well as all

**[SWS\_TS\_00016]** d setOffset() shall update the Offset Time of the corresponding

<span id="page-34-7"></span>**[SWS\_TS\_00017]** d getOffset() shall return the Offset Time of the corresponding

<span id="page-34-6"></span>**[SWS\_TS\_00018]** d On invocation of setTime() or updateTime() shall check the " kSynchronized" status flag of the underlying Synchronized TBR and shall raise an

<span id="page-34-5"></span>**[SWS\_TS\_00019]** d If after a call to setTime() or updateTime(), the " kSynchronized" flag is set, the Offset Master TBR, shall calculate the Offset Time by obtaining the actual Time Base value of the underlying Synchronized TBR and subtract that from the time point which is passed as parameter. The resulting calculation (e.g. Offset Time) shall be used to maintain the internal clock of the according TBR. c

**[SWS\_TS\_00021]** d The Application that interacts with an Offset Master TBR shall set the User Data whenever it is more convenient by means of the core method

**Note:** For information about the retrieving of the User Data, please refer to section

**[SWS\_TS\_00133]** d For an Offset Master TBR, the getSynchTimebase() method shall return a reference of the underlying Synchronized TBR. c*[\(RS\\_TS\\_00026,](#page-19-3)*

**[SWS\_TS\_00022]** d For an Offset Slave TBR, the now() method shall return a time point calculated by adding its offset to the current Time Base of the referenced Time

<span id="page-34-3"></span>**[SWS\_TS\_00134]** d For an Offset Slave TBR, the getSynchTimebase() method shall return a reference of the underlying Synchronized TBR. c*[\(RS\\_TS\\_00026,](#page-19-3)*

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

The class " OffsetSlaveTB" inherits from the " GeneralTimeBase" class.

<span id="page-34-4"></span>The class " OffsetSlaveTB" implements all the virtual core methods.

The class " PureLocalTB" inherits from the " GeneralTimeBase" class.

Domain (i.e. Synchronized TBR). c*[\(RS\\_TS\\_00005\)](#page-17-2)*

<span id="page-34-8"></span>the virtual methods of class " PureLocalTB".

exception if such status flag is not set. c*[\(RS\\_TS\\_00010\)](#page-18-2)*

Time Base. c*[\(RS\\_TS\\_00013\)](#page-18-3)*

Time Base. c*[\(RS\\_TS\\_00012\)](#page-18-4)*

setUserData(). c*[\(RS\\_TS\\_00015\)](#page-18-6)*

<span id="page-34-0"></span>**7.4.4.2 Offset Slave Time Base**

<span id="page-34-1"></span>**7.4.4.3 Pure Local Time Base**

<span id="page-34-9"></span>*[\(RS\\_TS\\_00007\)](#page-18-5)*

<span id="page-34-2"></span>[section](#page-21-1) [7.1.](#page-21-1)

*[RS\\_TS\\_00001\)](#page-17-1)*

*[RS\\_TS\\_00001\)](#page-17-1)*

35 of 91

<span id="page-35-9"></span>The class " PureLocalTB" implements all the virtual core methods.

<span id="page-35-3"></span>Pure Local TBR should start. Maintenance of this value is up to the OS.

flags and other status information at the point of time of its creation.

Base value, its " kSynchronized" status flag shall be set. c*[\(RS\\_TS\\_00009\)](#page-18-1)*

Pure Local TBR behaving like an Offset TBR is not supported.

*[\(RS\\_TS\\_00002,](#page-17-4) [RS\\_TS\\_00008\)](#page-18-7)*

<span id="page-35-0"></span>**7.4.5 Synchronization State**

same creation time. c*[\(RS\\_TS\\_00021\)](#page-19-1)*

<span id="page-35-1"></span>**7.4.5.1 Global Master Time Bases**

TBR of the Offset TBR in question. c*[\(RS\\_TS\\_00021\)](#page-19-1)*

c*[\(RS\\_TS\\_00009\)](#page-18-1)*

*[\(RS\\_TS\\_00021\)](#page-19-1)*

36 of 91

**[SWS\_TS\_00135]** d A Pure Local TBR shall implement the core method getRateDeviation(), returning always a duration equal to zero. c*[\(RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-35-2"></span>**[SWS\_TS\_00023]** d A Pure Local TBR shall maintain the Time Base autonomously. c

While no Time Base value has yet been set, it is not defined, at which time value the

**[SWS\_TS\_00024]** d Once the Pure Local TBR has been updated with a new Time

<span id="page-35-4"></span>**[SWS\_TS\_00025]** d For Pure Local TBRs all status flags shall be set to zero, except for the " kSynchronized", which shall be set to 1 by a valid invocation of setTime() or updateTime() and only set to zero during its constructor execution.

<span id="page-35-6"></span>**[SWS\_TS\_00136]** d For any type of TBR, the method getTimeBaseStatus() shall return a new instance of class " TimeBaseStatus" containing a copy of the status

For Offset TBRs, the method getTimeBaseStatus() shall additionally obtain a " TimeBaseStatus" instance of its underlying Synchronized TBR, adhering to the

<span id="page-35-7"></span>**[SWS\_TS\_00137]** d Upon a call of the method " getSynchStatus()" of the " TimeBaseStatus" object associated to an Offset TBR, shall return a copy of another " TimeBaseStatus" object; the later corresponding to the underlying Synchronized

<span id="page-35-8"></span>**[SWS\_TS\_00138]** d The " TimeBaseStatus" object associated to a Synchronized TBR, shall return a copy of itself upon a call of its method " getSynchStatus()". c

<span id="page-35-5"></span>**[SWS\_TS\_00026]** d On a valid invocation of setTime() or updateTime(), the corresponding status flag " kSynchronized" shall be set, and an evaluation and update

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

of the rest of the flags shall be done at this point. c*[\(RS\\_TS\\_00009\)](#page-18-1)*

Usually a Slave Time Base starts its local Time Base from zero. So, after initialization the 1st check against the 'timeLeapFutureThreshold' or the 'timeLeapPastThreshold' would most likely always fail and the " kTimeLeapFuture" or the " kTimeLeapPast" status flag would always be set. To avoid this, threshold monitoring should be deacti-

**[SWS\_TS\_00139]** d Time leap future monitoring shall be enabled only if time 'time-LeapFutureThreshold' is set different than zero and if the " kSynchronized" status

<span id="page-36-10"></span>**[SWS\_TS\_00140]** d Time leap past monitoring shall be enabled only if time 'timeLeap-PastThreshold' is set different than zero and if the " kSynchronized" status flag is

<span id="page-36-11"></span>**[SWS\_TS\_00141]** d If at least one Time Base value has been successfully received (i.e. if the flag " kSynchronized" is set), then it shall be checked during the update of the Global Time if the time difference between the current and the updated Time Base value exceeds the configured threshold of 'timeLeapFutureThreshold' or 'Time-

<span id="page-36-3"></span>**[SWS\_TS\_00027]** d In case of the new Time Base value exceeding either the 'time-LeapFutureThreshold' or the 'timeLeapPastThreshold', then the corresponding status flag (i.e. " kTimeLeapFuture" or " kTimeLeapPast") shall be set. c*[\(RS\\_TS\\_00009\)](#page-18-1)*

<span id="page-36-4"></span>**[SWS\_TS\_00028]** d If the next number of updates of Time Base values, as defined by parameter 'clearTimeleapCount', are within the threshold of 'timeLeapFutureThreshold' of 'timeLeapPastThreshold' (depending on the case), then the corresponding status flag (i.e. " kTimeLeapFuture" or " kTimeLeapPast") shall be cleared. c

**[SWS\_TS\_00030]** d A timeout 'syncLossTimeout' shall be monitored for each Time Slave. The timeout 'SyncLossTimeout' shall be measured from the last update of the

<span id="page-36-6"></span>**[SWS\_TS\_00032]** d If the Timeout takes place, the TBR shall set the " kTimeOut"

**[SWS\_TS\_00011]** d If the Timeout takes place, and the TBR in question is updated against a Time Gateway, the TBR shall set the " kSyncToGateway" status flag. c

**[SWS\_TS\_00033]** d The " kTimeOut" status flag shall be cleared on a successful update of the Time Base (i.e. successful synchronization with/from TSP). c

<span id="page-36-2"></span>**[SWS\_TS\_00020]** d The " kSyncToGateway" status flag shall be set on every successful update of the Time Base (i.e. successful synchronization with/from TSP), if such update is done against a Time Gateway and it should be cleared otherwise. c

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

Time Base (i.e. last synchronization with/from TSP). c*[\(RS\\_TS\\_00009\)](#page-18-1)*

<span id="page-36-0"></span>**7.4.5.2 Slave Time Bases**

flag is set. c*[\(RS\\_TS\\_00009\)](#page-18-1)*

LeapPastThreshold'. c*[\(RS\\_TS\\_00009\)](#page-18-1)*

set. c*[\(RS\\_TS\\_00009\)](#page-18-1)*

<span id="page-36-5"></span>*[\(RS\\_TS\\_00009\)](#page-18-1)*

<span id="page-36-7"></span>*[\(RS\\_TS\\_00009\)](#page-18-1)*

*[\(RS\\_TS\\_00009\)](#page-18-1)*

<span id="page-36-8"></span>*[\(RS\\_TS\\_00009\)](#page-18-1)*

37 of 91

<span id="page-36-1"></span>status flag. c*[\(RS\\_TS\\_00009\)](#page-18-1)*

<span id="page-36-9"></span>vated.

**[SWS\_TS\_00034]** d If the Time Base of a Time Slave is updated, the status flag " kSynchronized" shall be set. Once this flag is set, it will never be cleared. c

All TSP Modules are working independently of the TS regarding the handling of the bus-specific Time Synchronization protocol (i.e. autonomous transmission of Timesync

Time information is passed from a TSP to the TBR. Implementation details as well as the interaction of such a TSP with the TBR are outside of the scope of this specification.

Nevertheless, it might be necessary, that the TBRs provide an interface, based on an updateCounter, to allow the TSP Binding Entity to detect if a TBR has been updated or not and thus may perform an immediate transmission of Timesync messages in

**[SWS\_TS\_00035]** d The updateCounter of a TBR shall have the value range 0 to 255.

<span id="page-37-4"></span>**[SWS\_TS\_00036]** d On a valid invocation of " setTime", or a valid update of the Time

User Data is part of each Time Base. User Data is set by the Global Time Master of

User Data can be used to characterize the Time Base, e.g., regarding the quality of the

User Data consists of a vector of bytes. Due to the frame format of various Timesync messages it might not be possible to transmit the complete vector on every bus system. It is the responsibility of the system designer to use only those User Data bytes in the

TS provides the ability for Time Slaves to perform Rate and Offset Correction of the

For Global Time Masters, the TS provides the ability to perform Rate Correction of their

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

Base, the TBR shall increment its updateCounter. c*[\(RS\\_TS\\_00009\)](#page-18-1)*

each Time Base and distributed as part of the Timesync messages.

underlying clock source or regarding the progress of time.

vector that can be distributed inside the vehicle network.

Synchronized TBR and Rate Correction of an Offset Time Base.

Time correction can be configured individually for each Time Base.

*[\(RS\\_TS\\_00009\)](#page-18-1)*

messages on the bus).

<span id="page-37-1"></span>**7.4.7 User Data**

<span id="page-37-2"></span>**7.4.8 Time Correction**

Time Base(s).

38 of 91

<span id="page-37-0"></span>**7.4.6 Immediate Time Synchronization**

<span id="page-37-3"></span>order to speed up re-synchronization.

c*[\(RS\\_TS\\_00009,](#page-18-1) [RS\\_TS\\_00021\)](#page-19-1)*

Rate Correction detects and eliminates rate deviations of local instances of Time Bases and of Offset Time Bases. Rate Correction determines the rate deviation in the scope of a measurement. This rate deviation is used as correction factor which the TBR uses

**[SWS\_TS\_00037]** d The TBR shall not perform Rate Correction if the measurement duration parameter 'RateDevMeasurementDuration' is *false*. c*[\(RS\\_TS\\_00002,](#page-17-4)*

**[SWS\_TS\_00038]** d For Rate Correction measurements, the TBR shall evaluate state changes of the " kTimeLeapFuture" and the " kTimeLeapPast" status flags during measurements. The TBR shall discard the measurement if any of these flags state

<span id="page-38-1"></span>**[SWS\_TS\_00029]** d For Rate Correction measurements, the TBR shall evaluate state changes of the " kSyncToGateway" flag during measurements. The TBR shall discard the measurement if the state of this flag changes. c*[\(RS\\_TS\\_00002,](#page-17-4) [RS\\_TS\\_00018\)](#page-19-4)*

<span id="page-38-4"></span>**[SWS\_TS\_00039]** d For Rate Correction measurements, the TBR shall evaluate state changes of the " kTimeOut" status flag during measurements. The TBR shall discard

<span id="page-38-5"></span>**[SWS\_TS\_00040]** d For Rate Correction measurements, the TBR shall evaluate the " kTimeLeapFuture" and the " kTimeLeapPast" status flags during the start of a measurement. The TBR shall not start a Rate Correction measurement when any of

<span id="page-38-6"></span>**[SWS\_TS\_00041]** d The TBR shall perform Rate Correction measurements to deter-

<span id="page-38-7"></span>**[SWS\_TS\_00042]** d The TBR shall perform Rate Correction measurements continu-

The start and end of measurements is always triggered by (and aligned to) the reception of time values for Synchronized or Offset Time Bases. c*[\(RS\\_TS\\_00002,](#page-17-4)*

**Figure 7.6: Visualization of two parallel measurements.**

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

ously. The end of a measurement marks the start of the next measurement.

the measurement if the flag state changes. c*[\(RS\\_TS\\_00002,](#page-17-4) [RS\\_TS\\_00018\)](#page-19-4)*

these status flags are set. c*[\(RS\\_TS\\_00002,](#page-17-4) [RS\\_TS\\_00018\)](#page-19-4)*

mine its rate deviation. c*[\(RS\\_TS\\_00002,](#page-17-4) [RS\\_TS\\_00018\)](#page-19-4)*

*[RS\\_TS\\_00007,](#page-18-5) [RS\\_TS\\_00018,](#page-19-4) [RS\\_TS\\_00019\)](#page-19-5)*

39 of 91

<span id="page-38-2"></span>to correct the Time Base's time whenever it is read (e.g. in the scope of now()).

<span id="page-38-0"></span>**7.4.8.1 Rate Correction for Time Slaves**

changes. c*[\(RS\\_TS\\_00002,](#page-17-4) [RS\\_TS\\_00018\)](#page-19-4)*

<span id="page-38-3"></span>*[RS\\_TS\\_00007,](#page-18-5) [RS\\_TS\\_00018\)](#page-19-4)*

<span id="page-39-0"></span>**[SWS\_TS\_00043]** d During runtime, the Synchronized TBR shall determine the timespan of a Rate Correction measurement on the basis of its own clock. c*[\(RS\\_TS\\_00018\)](#page-19-4)*

<span id="page-39-8"></span>**[SWS\_TS\_00142]** d During runtime, the Offset TBR shall determine the timespan of a Rate Correction measurement on the basis of its associated Synchronized TBR's

<span id="page-39-1"></span>**[SWS\_TS\_00044]** d The TBR shall perform as many simultaneous Rate Correction measurements as configured by the parameter 'RateCorrectionsPerMeasurementDu-

<span id="page-39-2"></span>**[SWS\_TS\_00045]** d Simultaneous Rate Correction measurements shall be started with a defined offset (ton) to yield Rate Corrections evenly distributed over the measurement

ton=n \* ('rateDevMeasurementDuration' / 'RateCorrectionPerMeasurementDuration') (where 'n' is the zero-based index of the current measurement). c*[\(RS\\_TS\\_00018,](#page-19-4)*

**[SWS\_TS\_00046]** d At the start of a Rate Correction measurement, the Synchronized

- TVStart - Current time of the Virtual Local Time of the associated Time Base. c

**[SWS\_TS\_00047]** d At the start of a Rate correction measurement, the Offset TBR,

- TSStart - Current corrected time provided by the local instance of the associated Time

- TOStart - Current Offset of the Offset Time Base given as function parameter. c

**[SWS\_TS\_00048]** d At the end of the Rate Correction measurement, the Synchronized

- TVStop - Current time of the Virtual Local Time of the associated Time Base. c

**[SWS\_TS\_00049]** d At the end of the Rate Correction measurement, the Offset TBR

- TSStop - Current corrected time provided by the local instance of the associated Time

- TOStop - Current Offset of the Offset Time Base given as function parameter. c

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

TBR shall take the following time-snapshots in the scope of TSP:

- TGStart - Current time of the global Time Base Time Master

shall take the following time-snapshots in the scope of TSP:

TBR shall take the following time-snapshots in the scope TSP:

- TGStop - Current time of the Global Time Base Time Master

shall take the following time-snapshots in the scope TSP:

clock. c*[\(RS\\_TS\\_00018\)](#page-19-4)*

ration'. c*[\(RS\\_TS\\_00018\)](#page-19-4)*

duration.

<span id="page-39-3"></span>*[RS\\_TS\\_00019\)](#page-19-5)*

<span id="page-39-4"></span>*[\(RS\\_TS\\_00018\)](#page-19-4)*

<span id="page-39-5"></span>*[\(RS\\_TS\\_00018\)](#page-19-4)*

<span id="page-39-6"></span>*[\(RS\\_TS\\_00018\)](#page-19-4)*

<span id="page-39-7"></span>*[\(RS\\_TS\\_00018\)](#page-19-4)*

Base

Base

40 of 91

**[SWS\_TS\_00050]** d At the end of a Rate Correction measurement, the Synchronized

**Note:** To determine the resulting rate deviation the value 1 has to be subtracted from

**[SWS\_TS\_00051]** d The last rrc value has to be used until a new value is calculated. c

**[SWS\_TS\_00052]** d At the end of a Rate Correction measurement, the Offset TBR

- rorc = Rate deviation of the Offset Time Base in regards to the associated Synchro-

- TSStop - Current corrected time provided by the local instance of the associated Time

- TSStart - Corrected time provided by the local instance of the associated Time Base

<span id="page-40-4"></span>**[SWS\_TS\_00053]** d On invocation of getRateDeviation() the TBR shall return the cal-

If no rate deviation has yet been calculated, getRateDeviation() shall return a duration

<span id="page-40-5"></span>**[SWS\_TS\_00054]** d If a valid correction rate (rrc) has been calculated, the Synchro-

If a valid correction rate (rorc) has been calculated, the Offset TBR shall apply a Rate

Offset Correction eliminates time offsets of local instances of Synchronized Time Bases. This correction takes place whenever the current time is read (e.g. in the scope of now()). The offset is measured when the local instance of the Time Base is

**[SWS\_TS\_00055]** d For Synchronized TBRs, it shall be measured the offset between its local instance of the Time Base and the Global Time Base whenever the Time Base

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

- TOStart - Offset value of the Offset Time Base c*[\(RS\\_TS\\_00018,](#page-19-4) [RS\\_TS\\_00019\)](#page-19-5)*

TBR shall calculate the resulting correction rate (rrc) as shown:

rorc = ((TSStop - TSStart) + (TOStop - TOStart) ) / (TSStop - TSStart)

- TOStop - Current Offset value of the Offset Time Base

<span id="page-40-2"></span>rrc.

With:

Base

41 of 91

nized Time Base

<span id="page-40-3"></span>*[\(RS\\_TS\\_00018,](#page-19-4) [RS\\_TS\\_00019\)](#page-19-5)*

culated rate deviation (i.e. rrc-1).

of 999 years. c*[\(RS\\_TS\\_00018\)](#page-19-4)*

nized TBR shall apply a Rate Correction.

Correction. c*[\(RS\\_TS\\_00018,](#page-19-4) [RS\\_TS\\_00019\)](#page-19-5)*

<span id="page-40-0"></span>**7.4.8.2 Offset Correction for Time Slaves**

<span id="page-40-1"></span>synchronized in the scope of TSP.

shall calculate the rate (rorc) as shown:

rrc = (TGStop - TGStart) / (TVStop- TVStart). c*[\(RS\\_TS\\_00018,](#page-19-4) [RS\\_TS\\_00019\)](#page-19-5)*

is synchronized in the scope of the function TSP by taking a snapshot of the following

- TLSync = Value of the local instance of the Time Base before the new value of the

<span id="page-41-0"></span>**[SWS\_TS\_00056]** d If the absolute value of the time offset between Global Time Base and local instance of the Time Base (abs(TG - TLSync)) is equal or greater than 'OffsetCorrectionJumpThreshold', the TBR shall calculate the corrected time

- rrc = Most current rate for correcting the local instance of the Time Base

<span id="page-41-1"></span>local instance of the Time Base. c*[\(RS\\_TS\\_00013,](#page-18-3) [RS\\_TS\\_00019\)](#page-19-5)*

- TCorrInt = OffsetCorrectionAdaptionInterval

'OffsetCorrectionAdaptionInterval' as shown:

TL = TLSync + (rrc \* (TV - TVSync) \* roc )

This correction shall be done whenever the time is read in the scope of the now()

This correction shall also be done when the TBR needs to determine the time of the

**[SWS\_TS\_00057]** d The TBR shall correct absolute time offsets between the Global Time Base and the local instance of the Time Base (abs(TG - TLSync)), which are smaller than the value given by 'OffsetCorrectionJumpThreshold' by temporarily applying an additional rate (roc) to rrc. This rate shall be used for the duration defined by parameter 'OffsetCorrectionAdaptionInterval'. roc is calculated as shown:

- TLSync = Value of the local instance of the Time Base before the new value of the

<span id="page-41-2"></span>**[SWS\_TS\_00058]** d If the absolute time offset between Global Time Base and local instance of the Time Base (abs(TG - TLSync)) is smaller than 'OffsetCorrectionJumpThreshold', the TBR shall calculate the corrected time (TL) of its local instance of the Time Base **within** the period of

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

- TG = Received value of the Global Time c*[\(RS\\_TS\\_00013,](#page-18-3) [RS\\_TS\\_00019\)](#page-19-5)*

- TVSync = Value of the Virtual Local Time c*[\(RS\\_TS\\_00013\)](#page-18-3)*

(TL) of its local instance of the Time Base as shown:

- TV = Current value of the Virtual Local Time

- TVSync = Value of the Virtual Local Time

- TG = Received value of the Global Time

roc = (TG - TLSync) / (TCorrInt) +1

Global Time is applied

values:

(Where:

method.

(Where:

42 of 91

Global Time is applied

TL = TG + (TV - TVSync) \* rrc

- TLSync = Corrected current value of the local instance of the Time Base

This correction shall be done whenever the time is read in the scope of these function

This correction shall also be done when the TBR needs to determine the time of the

<span id="page-42-1"></span>**[SWS\_TS\_00059]** d If the absolute time offset between the Global Time Base and the local instance of the Time Base (abs(TG - TL)) is smaller than OffsetCorrection-JumpThreshold, the TBR shall calculate the corrected time (TL) of its local instance of the Time Base **after** the period of OffsetCorrectionAdaptionInterval as specified in

<span id="page-42-2"></span>**[SWS\_TS\_00060]** d If OffsetCorrectionJumpThreshold is set to 0, Offset Cor-

Rate correction in Global Time Masters can be applied to Synchronized and Offset

Use cases are setting the rate of a Pure Local TBR to the rate of a received Synchronized TBR or adjusting the rate of Synchronized TBR to external time sources (e.g.,

Rate correction is applied by setting a correction factor which the TBR uses to correct

<span id="page-42-3"></span>**[SWS\_TS\_00061]** d If 'AllowMasterRateCorrection' equals *true*, an invocation of setRateCorrection() shall set the rate correction value. Otherwise setRateCorrection() shall do nothing and throw an exception. c*[\(RS\\_TS\\_00018\)](#page-19-4)*

<span id="page-42-4"></span>**[SWS\_TS\_00062]** d The TBR shall apply rate correction, if " AllowMasterRateCorrection" equals TRUE and a valid rate correction val-

<span id="page-42-5"></span>**[SWS\_TS\_00063]** d If the absolute value of the rate correction parameter " rateCorrection", which is passed to setRateCorrection(), is greater than " MasterRateDeviationMax", setRateCorrection() shall set the actually applied rate correction value to either (" MasterRateDeviationMax") or

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

- TV = Current value of the Virtual Local Time of the Time Base

- roc = Rate for time offset elimination via Rate Adaption

- rrc = Actual rate for correcting the local instance of the Time Base

local instance of the Time Base. c*[\(RS\\_TS\\_00013,](#page-18-3) [RS\\_TS\\_00019\)](#page-19-5)*

rection shall be performed by Jump Correction only. c*[\(RS\\_TS\\_00013\)](#page-18-3)*

Time Bases Resources (including Pure Local Time Base Resources).

the Time Base's time whenever it is read (e.g. in the scope of now()).

ue has been set by setRateCorrection(). c*[\(RS\\_TS\\_00018\)](#page-19-4)*

<span id="page-42-0"></span>**7.4.8.3 Rate Correction for Global Time Masters**

- TVSync = Value of the Virtual Local Time

[\[SWS\\_TS\\_00056\]](#page-41-0) c*[\(RS\\_TS\\_00013\)](#page-18-3)*

(Where:

now().

GPS).

43 of 91

(-" MasterRateDeviationMax")(depending on sign of " rateCorrection"). c

**Note:** The actual applied resulting rate will be the passed deviation value + 1. If aligning the rate of one Time Base to the rate of another one, it is possible to use getRateDeviation() and pass the value as argument to setRateCorrection().

*The Application might either request to be notified of status change events for a specific TBR, or request to be notified when a timer, which has been previously set by the*

*Note: Notifications to Application about changes in the status of the Time Base Re-*

The TS allows Notification to Applications to set a Timer using the Method StartTimer of the methods namespace of the MasterTimeBaseResourceProxy and/or SlaveTimeBaseResourceProxy. The Application uses this method passing

The method returns Future<> object corresponding to the callID set by the Application. The callID on the Future<> object will be available upon the expiration of the timer. This allows the Application to check for the status of the timer by inquiring

Additionally, the callID available in a Future<> object denotes or identifies which of

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

*sources is a feature considered to be offered in future version/releases of TS.*

*[\(RS\\_TS\\_00018\)](#page-19-4)*

*Application, expires.*

44 of 91

<span id="page-43-1"></span>**7.4.9.1 Time Notifications**

as parameter the duration of the timer and a 'callID'.

the availability of the callID on the Future<> object.

the possibly multiple timers set by the Application has expired.

<span id="page-43-0"></span>**7.4.9 Notification of Applications**

:Future<uint32\_t> StartTimer()

**Figure 7.7: Mechanism of Time Notification.**

<span id="page-44-2"></span>**[SWS\_TS\_00064]** d On invocation of StartTimer() for a Time Notification Application of a Time Base Resource, a measurement of the 'expiredTime' (a period of time expressed as a duration data type) shall be performed. c*[\(RS\\_TS\\_00016,](#page-18-8)*

*Note: Notification to Application about changes in the status of the Time Base Re-*

*It is considered to offer Triggering Application functionality in a future version / release*

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

*sources is a feature considered to be offered in future version/releases of TS.*

*[RS\\_TS\\_00017\)](#page-18-9)*

*of TS.*

45 of 91

<span id="page-44-0"></span>**7.4.9.2 Status Notifications**

<span id="page-44-1"></span>**7.4.10 Triggering Application**

MasterTimeBaseResourceProxy

Application

<span id="page-45-0"></span>**7.4.11 Global Time Precision Measurement Support**

specialized implementation of the TBR offered by such Handle.

the type of TBR, an exception shall be fired. c*[\(RS\\_TS\\_00026\)](#page-19-3)*

*/ release of TS.*

<span id="page-45-1"></span>**7.5 Error Handling**

<span id="page-45-2"></span>**7.6 Error Classification**

<span id="page-45-3"></span>**7.7 Version Check**

46 of 91

*It is considered to offer Global Time Precision Measurement Support in a future version*

<span id="page-45-4"></span>**[SWS\_TS\_00065]** d Once the Application has received a Handle, it could obtain a

If the Application tries to get a specialized implementation, which do not correspond to

*It is considered to offer a Version Check feature in future version / release of TS.*

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

TS defines two enumerations. One enumeration for the Adaptive Application to identify the type of TBRs, and one enumeration to classify the status flags of the TBRs.

**Figure 8.1: Enumeration defined in the scope of ara::timebase**

**Range:** 0 .. 4 0 kSynchMasterTBType –> Synchronized Master TB

— AUTOSAR CONFIDENTIAL —

TB it is working with or which type of TB reference a particular handle

*Description:* Each value of this enumeration lets the application know which type of

1 kSynchSlaveTBType –> Synchronized Slave TB 2 kOffsetMasterTBType –> Offset Master TB 3 kOffsetSlaveTBType –> Offset Slave TB 4 kPureLocalTBType –> Pure Local TB

Document ID 880: AUTOSAR\_SWS\_TimeSync

<span id="page-46-0"></span>**8 API specification**

<span id="page-46-1"></span>**8.1 Type definitions**

<span id="page-46-2"></span>**8.1.1 TimebaseType**

<span id="page-46-3"></span>**[SWS\_TS\_00066]** d

c*[\(RS\\_TS\\_00026\)](#page-19-3)*

47 of 91

*Name:* TimeBaseType *Type:* Enumeration

contains.

**Figure 8.2: Status Flags enumeration**

*Description:* Each enumeration represents a flag in the status of a TBR. These flags

1 kSynchronized 2 kSynchToGateway 3 kTimeLeapFuture 4 kTimeLeapPast 5 kHasDLS 6 kDLSActive

will be set or cleared according to the behavior described in [chapter](#page-21-0) [7](#page-21-0) for

The TS covers the complete set of interfaces of the TBRs and part of the interfaces provided in the Time Base Resource Proxies -the methods namespace as well as the

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

<span id="page-47-0"></span>**8.1.2 StatusFlag**

<span id="page-47-2"></span>**[SWS\_TS\_00067]** d

c*[\(RS\\_TS\\_00009\)](#page-18-1)*

48 of 91

<span id="page-47-1"></span>**8.2 Function definitions**

methods of the Proxies that are not static.

*Name:* StatusFlag *Type:* Enumeration

**Range:** 0 .. 6 0 kTimeOut

each type of TBR.

<span id="page-48-0"></span>**8.2.1 Function Definition of the Time Base Resource Proxy**

is within the scope of ara::timebase.

49 of 91

This section includes the Functors within the "methods" namespace. This namespace

For a more detailed information, and only as an explanatory reference of the methods

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

and the mechanics that conform a "Resource Proxy", please refer to [**?**, ].

**asOffsetMaster** + operator()(): OffsetMasterTB

**asPureLocal**

**asGeneralTB**

+ operator()(): PureLocalTB

+ operator()(): GeneralTB

methods namespace

**StartTimer**

**Figure 8.3: The "methods" namespace.**

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

+ operator()(std::chrono::duration< Rep, Period >, uint32\_t): Future<uint32\_t>

**asOffsetSlave** + operator()(): OffsetSlaveTB

**asSynchSlave**

+ operator()(): SynchSlaveTB

50 of 91

**asSynchMaster** + operator()(): SynchMasterTB

*Syntax:* Future<uint32\_t> StartTimer ( std::chrono::duration<Rep, Period> expireTime, uint32\_t callID)

**Parameters (in):** expireTime Duration as defined in C++11 Standard. This rep-

**Return value:** Future<uint32\_t> The timer ID set by the Application will be returned

*Description:* Once the timer expires, the callID set by Application will be returned, so

**Return value:** SynchMasterTB& Reference to a TBR of type SynchMasterTB. *Description:* This Functor returns a reference of type "SynchMasterTB". This is a

— AUTOSAR CONFIDENTIAL —

reference to the TBR that belongs to the same proxy this Functor belongs

Document ID 880: AUTOSAR\_SWS\_TimeSync

expire.

Application).

Asynchronously.

the Application could distinguish by callID, which of the possible multiple

CallID ID assigned to this timer (should be unique to the

<span id="page-50-0"></span>**8.2.1.1 methods::StartTimer**

*Method name:* StartTimer *Remarks:* none

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

none

timers is expiring.

*Syntax:* SynchMasterTB& asSynchMaster ()

<span id="page-50-4"></span>**[SWS\_TS\_00068]** d

*Overriden by:*

**Parameters (in-**

<span id="page-50-2"></span>**[SWS\_TS\_00069]** d

*Overriden by:*

**/out):**

51 of 91

**Parameters (in-**

*Remarks:* none

**Parameters (out):** none

**Parameters (out):** none

c*[\(RS\\_TS\\_00016,](#page-18-8) [RS\\_TS\\_00017\)](#page-18-9)*

<span id="page-50-1"></span>**8.2.1.2 methods::asSynchMaster**

*Method name:* asSynchMaster

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

none

none

to.

<span id="page-50-3"></span>c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00005\)](#page-17-2)*

**/out):**

AUTOSAR AP Release 17-10

resents the amount of time after which the timer will

**[SWS\_TS\_00070]** d This Functor shall return a reference to a Synchronized Master TBR that is linked to the same proxy this Functor belongs to. c*[\(RS\\_TS\\_00026,](#page-19-3)*

**[SWS\_TS\_00071]** d If the type of the TBR linked to this Functor's proxy does not match the type of the reference this Functor returns, an exception shall be raised.

**Return value:** SynchSlaveTB& Reference to a TBR of type SynchSlaveTB. *Description:* This Functor returns a reference of type "SynchSlaveTB". This is a ref-

<span id="page-51-4"></span>**[SWS\_TS\_00073]** d This Functor shall return a reference to a Synchronized Slave TBR that is linked to the same proxy this Functor belongs to. c*[\(RS\\_TS\\_00026,](#page-19-3)*

**[SWS\_TS\_00074]** d If the type of the TBR linked to this Functor's proxy does not match the type of the reference this Functor returns, an exception shall be raised.

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

erence to the TBR that belongs to the same proxy this Functor belongs

<span id="page-51-2"></span>*[RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00005\)](#page-17-2)*

<span id="page-51-0"></span>**8.2.1.3 methods::asSynchSlave**

*Method name:* asSynchSlave

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

*Remarks:* none

**Parameters (out):** none

<span id="page-51-5"></span>*[RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00005\)](#page-17-2)*

<span id="page-51-1"></span>**8.2.1.4 methods::asOffsetSlave**

*Method name:* asOffsetSlave

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

*Remarks:* none

<span id="page-51-6"></span>**[SWS\_TS\_00075]** d

*Overriden by:*

52 of 91

<span id="page-51-3"></span>**[SWS\_TS\_00072]** d

*Overriden by:*

**/out):**

**Parameters (in-**

c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00005\)](#page-17-2)*

*Syntax:* SynchSlaveTB& asSynchSlave ()

none

none

to.

c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00005\)](#page-17-2)*

c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00005\)](#page-17-2)*

*Syntax:* OffsetSlaveTB& asOffsetSlave ()

erence to the TBR that belongs to the same proxy this Functor belongs

none

none

to.

<span id="page-52-1"></span>c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00005\)](#page-17-2)*

c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00005\)](#page-17-2)*

*Syntax:* OffsetMaster& asOffsetMaster ()

<span id="page-52-0"></span>**8.2.1.5 methods::asOffsetMaster**

*Method name:* asOffsetMaster

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

none

none

to.

c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00005\)](#page-17-2)*

c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00005\)](#page-17-2)*

**Return value:** OffsetSlaveTB& Reference to a TBR of type OffsetSlaveTB. *Description:* This Functor returns a reference of type "OffsetSlaveTB". This is a ref-

**[SWS\_TS\_00076]** d This Functor shall return a reference to an Offset Slave TBR that is linked to the same proxy this Functor belongs to. c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00001,](#page-17-1)*

**[SWS\_TS\_00077]** d If the type of the TBR linked to this Functor's proxy does not match the type of the reference this Functor returns, an exception shall be raised.

**Return value:** OffsetMaster& Reference to a TBR of type OffsetMaster. *Description:* This Functor returns a reference of type "OffsetMaster". This is a ref-

<span id="page-52-4"></span>**[SWS\_TS\_00079]** d This Functor shall return a reference to an Offset Master TBR that is linked to the same proxy this Functor belongs to. c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00001,](#page-17-1)*

**[SWS\_TS\_00080]** d If the type of the TBR linked to this Functor's proxy does not match the type of the reference this Functor returns, an exception shall be raised.

— AUTOSAR CONFIDENTIAL —

erence to the TBR that belongs to the same proxy this Functor belongs

Document ID 880: AUTOSAR\_SWS\_TimeSync

**Parameters (in-**

<span id="page-52-2"></span>*[RS\\_TS\\_00005\)](#page-17-2)*

<span id="page-52-3"></span>**[SWS\_TS\_00078]** d

*Overriden by:*

**/out):**

**Parameters (in-**

<span id="page-52-5"></span>*[RS\\_TS\\_00005\)](#page-17-2)*

53 of 91

*Remarks:* none

**Parameters (out):** none

**Parameters (out):** none

**/out):**

<span id="page-53-0"></span>**8.2.1.6 methods::asPureLocal**

*Method name:* asPureLocal

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

*Syntax:* PureLocalTB& asPureLocal ()

**Return value:** PureLocalTB& Reference to a TBR of type PureLocalTB. *Description:* This Functor returns a reference of type "PureLocalTB". This is a ref-

**[SWS\_TS\_00082]** d This Functor shall return a reference to a Pure Local TBR that is linked to the same proxy this Functor belongs to. c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00001,](#page-17-1)*

**[SWS\_TS\_00083]** d If the type of the TBR linked to this Functor's proxy does not match the type of the reference this Functor returns, an exception shall be raised.

**Return value:** GeneralTB& Reference to a TBR of type GeneralTB. *Description:* This Functor returns a reference of type "GeneralTB". This is a reference

— AUTOSAR CONFIDENTIAL —

to the TBR that belongs to the same proxy this Functor belongs to.

Document ID 880: AUTOSAR\_SWS\_TimeSync

erence to the TBR that belongs to the same proxy this Functor belongs

none

none

to.

<span id="page-53-3"></span>c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00005\)](#page-17-2)*

c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00005\)](#page-17-2)*

*Syntax:* GeneralTB& asGeneralTB ()

none

none

<span id="page-53-6"></span>c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00005\)](#page-17-2)*

<span id="page-53-1"></span>**8.2.1.7 methods::asGeneralTB**

*Method name:* asGeneralTB

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

*Remarks:* none

**Parameters (out):** none

*Remarks:* none

**Parameters (out):** none

<span id="page-53-2"></span>**[SWS\_TS\_00081]** d

*Overriden by:*

**/out):**

**Parameters (in-**

<span id="page-53-4"></span>*[RS\\_TS\\_00005\)](#page-17-2)*

<span id="page-53-5"></span>**[SWS\_TS\_00145]** d

*Overriden by:*

**/out):**

54 of 91

**Parameters (in-**

**[SWS\_TS\_00146]** d By means of the " asGeneralTB" Functor, the Application shall obtain the most generic representation of the TBR. c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00001,](#page-17-1)*

**[SWS\_TS\_00147]** d The most generic representation of a TBR shall provide only the

If the Application wants to make use of the other core methods, it shall get the specialized interface that correspond to the type of TBR in question. c*[\(RS\\_TS\\_00026,](#page-19-3)*

The function definitions on this chapter are those of the different Time Base classes.

*Syntax:* std::chrono::duration::nanoseconds getRateDeviation() *Overriden by:* SynchMasterTB, OffsetMasterTB, SynchSlaveTB, OffsetSlaveTB, Pure-

*Description:* Returns a value (duration) of the current rate deviation of the TBR

TBR.

This method is a Virtual Pure Method of the " GeneralTimeBase" class. It is intended,

**[SWS\_TS\_00085]** d The Pure Local TBRs shall always return a duration value of zero.

— AUTOSAR CONFIDENTIAL —

consult a specific class/method, please refer to [Figure](#page-26-2) [7.3](#page-26-2) and to [section](#page-21-1) [7.1.](#page-21-1)

For more information on the classes of the Time Base Resources design and/or to

methods now() and the methods getType() and getTimeBaseStatus().

*[RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00005,](#page-17-2) [RS\\_TS\\_00006\)](#page-18-10)*

<span id="page-54-1"></span>**8.2.2.1 GeneralTimeBase::getRateDeviation**

LocalTB

none

::nanoseconds

**Return value:** std::chrono::duration

<span id="page-54-4"></span>that all the TBRs implement this method.

*Method name:* getRateDeviation *Remarks:* pure virtual

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

<span id="page-54-0"></span>**8.2.2 Function Definition of Time Base Resources**

<span id="page-54-2"></span>*[RS\\_TS\\_00005\)](#page-17-2)*

<span id="page-54-3"></span>**[SWS\_TS\_00084]** d

**Parameters (in-**

c*[\(RS\\_TS\\_00018\)](#page-19-4)*

c*[\(RS\\_TS\\_00026\)](#page-19-3)*

55 of 91

**Parameters (out):** none

**/out):**

AUTOSAR AP Release 17-10

Value (duration) of the current rate deviation of the

<span id="page-55-0"></span>**8.2.2.2 GeneralTimeBase::getTimeBaseStatus**

tus ()

none

**Return value:** TimeBaseStatus<class T-

B1, class TB2>

the Application.

• create an object of type " TimeBaseStatus"

<span id="page-55-1"></span>**8.2.2.3 GeneralTimeBase::getType**

*Syntax:* TimebaseType getType ()

none

**[SWS\_TS\_00087]** d Upon the call of this method, every TBR shall:

*Syntax:* TimeBaseStatus<class TB1, class TB2> getTimeBaseSta-

TBR.

which will be bounded to the type of of the calling TBR and it will populate all the status information on this newly created object to then return it to

*Description:* Upon the call of this Method, the TBR will create an object of this class,

• Populate this newly created object with the status information of the TBR

• Return this newly created -and populated- object to the Application

**Return value:** TimebaseType TimebaseType enumeration value

to the type of the TBR in question.

*Description:* This Method returns a TimebaseType enumeration value corresponding

— AUTOSAR CONFIDENTIAL —

*Method name:* getTimeBaseStatus

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

<span id="page-55-3"></span>**[SWS\_TS\_00086]** d

*Overriden by:*

**/out):**

**Parameters (in-**

<span id="page-55-2"></span>c*[\(RS\\_TS\\_00021\)](#page-19-1)*

c*[\(RS\\_TS\\_00009\)](#page-18-1)*

<span id="page-55-4"></span>**[SWS\_TS\_00093]** d

*Overriden by:*

**/out):**

56 of 91

**Parameters (in-**

**Parameters (out):** none

*Method name:* getType *Remarks:* none

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

*Remarks:* none

**Parameters (out):** none

AUTOSAR AP Release 17-10

A TimeBaseStatus object bounded to a specific type of TBR - contains all the status information of the

c*[\(RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-56-3"></span>**[SWS\_TS\_00094]** d

*Overriden by:*

**/out):**

**Parameters (in-**

<span id="page-56-5"></span>**[SWS\_TS\_00095]** d

*Overriden by:*

**Return value:**

c*[\(RS\\_TS\\_00012\)](#page-18-4)*

<span id="page-56-4"></span>**[SWS\_TS\_00090]** d

**/out):**

57 of 91

**Parameters (in-**

**Parameters (out):** none

<span id="page-56-2"></span>**8.2.2.6 OffsetSlaveTB::now**

*Remarks:* none

**Parameters (out):** none

<span id="page-56-0"></span>**8.2.2.4 OffsetSlaveTB::getSynchTimebase**

none

*Syntax:* SynchSlaveTB& getSynchTimebase ()

Slave TB is based on.

**Return value:** SynchSlaveTB & Reference to the Synchronized TB this Offset TB is

*Description:* This Method returns a reference to the Synchronized Slave TB this Offset

*Description:* Private Constructor of the " OffsetSlaveTB". Only callable by friend class-

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

based on.

*Method name:* getSynchTimebase

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00001\)](#page-17-1)*

*Method name:* OffsetSlaveTB *Remarks:* private constructor *Syntax:* OffsetSlaveTB ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

<span id="page-56-1"></span>**8.2.2.5 OffsetSlaveTB::OffsetSlaveTB**

none

es.

*Syntax:* std::chrono::time\_point<Clock, Duration> now ()

*Description:* Returns the point in time at which this method was called. The time\_point

<span id="page-57-2"></span>**[SWS\_TS\_00092]** d The time point offered shall be relative to the clock of the Offset-

*Description:* Private Constructor of the " SynchSlaveTB". Only callable by friend class-

*Syntax:* duration calculateTimeDiff ( time\_point timeStamp)

— AUTOSAR CONFIDENTIAL —

SlaveTB, from which this method is called. c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00008\)](#page-18-7)*

is a value relative to the " Clock" and is offered with a " Duration" resolu-

*Method name:* now

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00005\)](#page-17-2)*

*Method name:* SynchSlaveTB *Remarks:* private constructor *Syntax:* SynchSlaveTB ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

none

tion.

<span id="page-57-0"></span>**8.2.2.7 SynchSlaveTB::SynchSlaveTB**

none

es.

<span id="page-57-1"></span>**8.2.2.8 SynchSlaveTB::calculateTimeDiff**

*Method name:* calculateTimeDiff

<Clock, Duration>

**Return value:** std::chrono::time\_point

*Remarks:*

**/out):**

*Overriden by:*

**Parameters (in-**

<span id="page-57-4"></span>**[SWS\_TS\_00096]** d

*Overriden by:*

**Return value:**

c*[\(RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-57-3"></span>**[SWS\_TS\_00097]** d

*Remarks:* none

**/out):**

58 of 91

**Parameters (in-**

**Parameters (out):** none

**Parameters (out):** none

AUTOSAR AP Release 17-10

The point in time at which this method was called.

which this Method was called.

stamp passed as parameter.

method was called) minus given time, by using a most accurate time

**Parameters (in):** timeStamp A time\_point to be subtracted from the time point at

**Return value:** duration The difference of current time stamp (at the point

*Description:* Returns the time difference of current time (at point in time where this

*Syntax:* std::chrono::time\_point<Clock, Duration> now ()

*Description:* Returns the point in time at which this method was called. The time\_point

<span id="page-58-2"></span>**[SWS\_TS\_00091]** d The time point offered shall be relative to the clock of the Synch-

<span id="page-58-1"></span>**8.2.2.10 setTime method - common method for SynchMasterTB, OffsetMasterT-**

— AUTOSAR CONFIDENTIAL —

SlaveTB, from which this method is called. c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00008\)](#page-18-7)*

is a value relative to the " Clock" and is offered with a " Duration" resolu-

*Overriden by:*

**/out):**

**Parameters (in-**

c*[\(RS\\_TS\\_00002\)](#page-17-4)*

<span id="page-58-3"></span>**[SWS\_TS\_00031]** d

*Remarks:*

**/out):**

*Overriden by:*

**Parameters (in-**

<span id="page-58-4"></span>**[SWS\_TS\_00098]** d

59 of 91

*Method name:* setTime

**Parameters (out):** none

*Method name:* now

**Parameters (out):** none

<span id="page-58-0"></span>**8.2.2.9 SynchSlaveTB::now**

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00005\)](#page-17-2)*

none

tion.

**B and PureLocalTB**

<Clock, Duration>

**Return value:** std::chrono::time\_point

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

none

source.

AUTOSAR AP Release 17-10

in time where this method is called) minus the time

The point in time at which this method was called.

*Syntax:* void setTime ( std::chrono::time\_point<Clock,

*Description:* Allows the Application to set the new global time that has to be valid for

This method is implemented in " SynchMasterTB", " OffsetMasterTB" and

**[SWS\_TS\_00099]** d This method shall have its own implementation (overridden) in class " OffsetMasterTB", " SynchMasterTB" and in class " OffsetMasterTB". c

**[SWS\_TS\_00100]** d Implementation of setTime() method in the " OffsetMasterTB" shall check if the TBR is configured to act as Global Time Base and in case it is, it shall calculate the Offset Time by obtaining the actual Time Base value of the underlying Synchronized Time Base and subtract that from the Absolute Time value which is passed as parameter in this Method. c*[\(RS\\_TS\\_00026,](#page-19-3)*

**[SWS\_TS\_00101]** d Implementation of setTime() method in the " OffsetMasterTB" and in the " SynchMasterTB" shall check if the TBR is configured to act as a Global Time Base and in case it is not, it shall return to the

<span id="page-59-2"></span>**[SWS\_TS\_00102]** d Implementation of setTime() method in the " SynchMasterTB" shall check if the TBR is configured to act as Global Time Base and in case it is, it shall update its internal clock according to the value which is passed as parameter in this

<span id="page-59-3"></span>**[SWS\_TS\_00108]** d Implementation of setTime() method in the " PureLocalTB" shall update its internal clock according to the value which is passed as parameter in

<span id="page-59-0"></span>**8.2.2.11 updateTime method - common method for SynchMasterTB, OffsetMas-**

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

application without any return type. c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00010\)](#page-18-2)*

Method. c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00002\)](#page-17-4)*

**terTB and PureLocalTB**

this Method. c*[\(RS\\_TS\\_00002,](#page-17-4) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00010\)](#page-18-2)*

the system, which will be sent to the TSP.

Duration> time) *Overriden by:* SynchMasterTB, OffsetMasterTB, PureLocalTB

**Parameters (in):** Time New time stamp

<span id="page-59-4"></span>" PureLocalTB" providing the following additional constrains.

none

*Remarks:*

**/out):**

**Parameters (in-**

**Parameters (out):** none **Return value:** void

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-59-5"></span>*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-59-6"></span>*[RS\\_TS\\_00010\)](#page-18-2)*

<span id="page-59-1"></span>**[SWS\_TS\_00103]** d

60 of 91

*Syntax:* void updateTime ( std::chrono::time\_point<Clock,

*Description:* Allows the Application to set the new global time that has to be valid for

<span id="page-60-0"></span>**[SWS\_TS\_00104]** d This method shall have its own implementation (overridden) in class " OffsetMasterTB", " SynchMasterTB" and in class " PureLocalTB". c

<span id="page-60-1"></span>**[SWS\_TS\_00105]** d Implementation of updateTime() method in the " OffsetMasterTB" shall check if the TBR is configured to act as Global Time Base and in case it is, it shall calculate the Offset Time by obtaining the actual Time Base value of the underlying Synchronized Time Base and subtract that from the Absolute Time value which is passed as parameter in this Method. c*[\(RS\\_TS\\_00010,](#page-18-2)*

**[SWS\_TS\_00106]** d Implementation of updateTime() method in the " OffsetMasterTB" and in the " SynchMasterTB" shall check if the TBR is configured to act as a Global Time Base and in case it is not, it shall return to the application without any return type. c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00011,](#page-18-11) [RS\\_TS\\_00001,](#page-17-1)*

<span id="page-60-3"></span>**[SWS\_TS\_00107]** d Implementation of updateTime() method in the " SynchMasterTB" shall check if the TBR is configured to act as Global Time Base and in case it is, it shall update its internal clock according to the value which is passed as parameter in this Method. c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00011,](#page-18-11)*

**[SWS\_TS\_00110]** d Implementation of updateTime() method in the " PureLocalTB" shall update its internal clock according to the value which is passed as parameter in this Method. c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00011,](#page-18-11) [RS\\_TS\\_00001,](#page-17-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

immediate transmission of the Global Time.

c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00011,](#page-18-11) [RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026\)](#page-19-3)*

*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00011,](#page-18-11) [RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026\)](#page-19-3)*

the system, which will be sent to the TSP. This method will not lead to an

Duration> time) *Overriden by:* SynchMasterTB, OffsetMasterTB, PureLocalTB

**Parameters (in):** Time New time stamp

none

<span id="page-60-2"></span>*[RS\\_TS\\_00011,](#page-18-11) [RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026\)](#page-19-3)*

*Method name:* updateTime

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Remarks:*

**/out):**

**Parameters (in-**

*[RS\\_TS\\_00026\)](#page-19-3)*

*[RS\\_TS\\_00026\)](#page-19-3)*

61 of 91

<span id="page-60-4"></span>*[RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026\)](#page-19-3)*

**Parameters (out):** none **Return value:** void

<span id="page-61-0"></span>**8.2.2.12 setRateCorrection method - common method for SynchMasterTB and**

*Syntax:* void setRateCorrection ( std::chrono::duration<Rep,

**Parameters (in):** timeDeviation Time deviation that shall be corrected by means of

*Description:* Set the time deviation which shall be corrected by means of rate correc-

*Syntax:* void setUserData ( std::vector<std::uint8\_t> userDa-

**Parameters (in):** userData Vector of bytes containing the new User Data.

*Description:* Allows the Application to set the new User Data that has to be valid for the system, which will be sent to the busses.

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

rate correction

Period> timeDeviation)

tion for a synchronized time base.

**OffsetMasterTB**

*Method name:* setRateCorrection

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Overriden by:* SynchMasterTB, OffsetMasterTB

none

c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00018\)](#page-19-4)*

<span id="page-61-1"></span>**8.2.2.13 MasterTBase::setUserData**

ta )

none

c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00015\)](#page-18-6)*

<span id="page-61-2"></span>**8.2.2.14 MasterTBase::setUserData**

*Overriden by:* SynchMasterTB, OffsetMasterTB, PureLocalTB

*Method name:* setUserData *Remarks:* pure virtual

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-61-4"></span>**[SWS\_TS\_00109]** d

**Parameters (in-**

<span id="page-61-3"></span>**[SWS\_TS\_00088]** d

**Parameters (in-**

**[SWS\_TS\_00088]** d

**Parameters (out):** none **Return value:** void

**/out):**

62 of 91

**Parameters (out):** none **Return value:** void

*Remarks:*

**/out):**

userData Vector of bytes containing the new User Data.

*Syntax:* void setUserData ( std::vector<std::uint8\_t>& user-

*Description:* Allows the Application to set the new User Data that has to be valid for the system, which will be sent to the busses.

*Description:* Private Constructor of the " PureLocalTB". Only callable by friend class-

*Syntax:* std::chrono::time\_point<Clock, Duration> now ()

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

*Method name:* setUserData *Remarks:* pure virtual

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**Parameters (out):** none **Return value:** void

**Parameters (in): Parameters (in-**

<span id="page-62-3"></span>**[SWS\_TS\_00111]** d

*Overriden by:*

**/out):**

**Parameters (in-**

c*[\(RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-62-2"></span>**[SWS\_TS\_00128]** d

*Remarks:*

63 of 91

*Overriden by:*

*Method name:* now

**Parameters (out):** none **Return value:** void

<span id="page-62-1"></span>**8.2.2.16 PureLocalTB::now**

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

**/out):**

Data)

c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00015\)](#page-18-6)*

<span id="page-62-0"></span>**8.2.2.15 PureLocalTB::PureLocalTB**

*Method name:* PureLocalTB *Remarks:* private constructor *Syntax:* PureLocalTB ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

none

es.

*Overriden by:* SynchMasterTB, OffsetMasterTB, PureLocalTB

**Parameters (in-**

<span id="page-63-2"></span>**[SWS\_TS\_00112]** d

*Overriden by:*

**/out):**

**Parameters (in-**

<span id="page-63-4"></span>**[SWS\_TS\_00114]** d

*Overriden by:*

64 of 91

*Method name:* getOffset *Remarks:* none

*Sync/Async:* Synchronous

**Parameters (out):** none **Return value:** void

*Method name:* setOffset *Remarks:* none

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

none

c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00013\)](#page-18-3)*

<span id="page-63-1"></span>**8.2.2.18 OffsetMasterTB::getOffset**

*Syntax:* duration getOffset ()

**Parameters (out):** none

none

tion.

<Clock, Duration>

*Description:* Returns the point in time at which this method was called. The time\_point

**[SWS\_TS\_00150]** d The time point offered shall be relative to the clock of the PureLo-

**Parameters (in):** offsetTimeStamp Offset against the Synchronized TB this TBR is

*Description:* Allows the Application and the TSP Modules to set the Offset Time.

Synchronized TB. c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00013\)](#page-18-3)*

<span id="page-63-3"></span>**[SWS\_TS\_00113]** d Implementation of setOffset() method in the " OffsetMasterTB" shall check if the TBR is configured to act as Global Time Base and in case it is, it shall set the Offset which will be relative to the underlying

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

based on.

calTB, from which this method is called. c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00008\)](#page-18-7)*

*Syntax:* void setOffset ( duration offsetTimeStamp )

is a value relative to the " Clock" and is offered with a " Duration" resolu-

**Return value:** std::chrono::time\_point

<span id="page-63-5"></span>c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00005\)](#page-17-2)*

<span id="page-63-0"></span>**8.2.2.17 OffsetMasterTB::setOffset**

**/out):**

AUTOSAR AP Release 17-10

The point in time at which this method was called.

**Return value:** duration Current Offset relative to the underlying Synchro-

**Return value:** SynchMasterTB & Reference to the underlying Synchronized Time

*Description:* Returns a reference to the underlying Synchronized Time Base this TBR

— AUTOSAR CONFIDENTIAL —

Base this TBR is based on.

Document ID 880: AUTOSAR\_SWS\_TimeSync

*Description:* Returns the Offset of this TBR in relation to the underlying Synchronized

nized TB.

*Reentrancy:* Reentrant **Parameters (in):** none

**Parameters (out):** none

none

TB.

c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00012\)](#page-18-4)*

<span id="page-64-0"></span>**8.2.2.19 OffsetMasterTB::getSynchTimebase**

*Syntax:* SynchMasterTB & getSynchTimebase ()

*Method name:* getSynchTimebase

none

<span id="page-64-1"></span>**8.2.2.20 OffsetMasterTB::OffsetMasterTB**

none

is based on.

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00026\)](#page-19-3)*

*Method name:* OffsetMasterTB *Remarks:* private constructor *Syntax:* OffsetMasterTB ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

**Parameters (in-**

<span id="page-64-2"></span>**[SWS\_TS\_00115]** d

*Overriden by:*

**/out):**

**Parameters (in-**

<span id="page-64-3"></span>**[SWS\_TS\_00116]** d

*Overriden by:*

**Return value:**

**/out):**

65 of 91

**Parameters (in-**

**Parameters (out):** none

*Remarks:* none

**Parameters (out):** none

**/out):**

*Description:* Private Constructor of the " OffsetMasterTB". Only callable by friend

*Syntax:* std::chrono::time\_point<Clock, Duration> now ()

*Description:* Returns the point in time at which this method was called. The time\_point

**[SWS\_TS\_00152]** d The time point offered shall be relative to the clock of the Offset-

MasterTB, from which this method is called. c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00008\)](#page-18-7)*

*Description:* Private Constructor of the " SynchMasterTB". Only callable by friend

— AUTOSAR CONFIDENTIAL —

is a value relative to the " Clock" and is offered with a " Duration" resolu-

classes.

c*[\(RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-65-3"></span>**[SWS\_TS\_00151]** d

*Remarks:*

**/out):**

*Overriden by:*

**Parameters (in-**

<span id="page-65-4"></span>**[SWS\_TS\_00117]** d

*Overriden by:*

**Return value:**

**/out):**

66 of 91

**Parameters (in-**

**Parameters (out):** none

**Parameters (out):** none

*Method name:* now

<span id="page-65-0"></span>**8.2.2.21 OffsetMasterTB::now**

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

<span id="page-65-2"></span>c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00005\)](#page-17-2)*

*Method name:* SynchMasterTB *Remarks:* private constructor *Syntax:* SynchMasterTB ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

none

tion.

<span id="page-65-1"></span>**8.2.2.22 SynchMasterTB::SynchMasterTB**

none

classes.

<Clock, Duration>

**Return value:** std::chrono::time\_point

AUTOSAR AP Release 17-10

The point in time at which this method was called.

c*[\(RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-66-3"></span>**[SWS\_TS\_00153]** d

*Remarks:*

**/out):**

*Overriden by:*

**Parameters (in-**

**Parameters (out):** none

*Method name:* now

<span id="page-66-0"></span>**8.2.2.23 SynchMasterTB::now**

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00005\)](#page-17-2)*

<span id="page-66-1"></span>**8.2.2.24 GeneralTB::GeneralTB**

*Method name:* GeneralTB

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

*Remarks:* private constructor *Syntax:* GeneralTB ()

none

<span id="page-66-4"></span>**[SWS\_TS\_00148]** d

*Overriden by:*

**Return value:**

c*[\(RS\\_TS\\_00026\)](#page-19-3)*

**/out):**

67 of 91

**Parameters (in-**

**Parameters (out):** none

none

tion.

<Clock, Duration>

**Return value:** std::chrono::time\_point

*Syntax:* std::chrono::time\_point<Clock, Duration> now ()

*Description:* Returns the point in time at which this method was called. The time\_point

<span id="page-66-2"></span>**[SWS\_TS\_00154]** d The time point offered shall be relative to the clock of the Synch-

MasterTB, from which this method is called. c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00008\)](#page-18-7)*

*Description:* Private Constructor of the " GeneralTB". Only callable by friend classes.

— AUTOSAR CONFIDENTIAL —

is a value relative to the " Clock" and is offered with a " Duration" resolu-

AUTOSAR AP Release 17-10

The point in time at which this method was called.

*Syntax:* std::chrono::time\_point<Clock, Duration> now ()

*Description:* Returns the point in time at which this method was called. The time\_point

**[SWS\_TS\_00156]** d The time point offered shall be relative to the clock of the Gener-

alTB, from which this method is called. c*[\(RS\\_TS\\_00001,](#page-17-1) [RS\\_TS\\_00008\)](#page-18-7)*

*Syntax:* bool getStatusFlag ( StatusFlag flag)

**Parameters (in):** flag Value of the StatusFlag enumeration

**Return value:** bool True: inquired flag is setFalse: inquired flag is not set

*Description:* Returns a Boolean indicating whether the flag -passed as parameter- is

— AUTOSAR CONFIDENTIAL —

is a value relative to the " Clock" and is offered with a " Duration" resolu-

<span id="page-67-0"></span>**8.2.2.25 GeneralTB::now**

*Method name:* now

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

none

tion.

<span id="page-67-1"></span>**8.2.2.26 TimeBaseStatus::getStatusFlag**

none

set or not.

<span id="page-67-2"></span>**8.2.2.27 TimeBaseStatus::getUserData**

*Method name:* getStatusFlag

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Remarks:* none

**Parameters (out):** none

<span id="page-67-3"></span>c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00005,](#page-17-2) [RS\\_TS\\_00006\)](#page-18-10)*

<Clock, Duration>

**Return value:** std::chrono::time\_point

<span id="page-67-4"></span>**[SWS\_TS\_00155]** d

*Remarks:*

**/out):**

*Overriden by:*

**Parameters (in-**

<span id="page-67-6"></span>**[SWS\_TS\_00118]** d

*Overriden by:*

**/out):**

68 of 91

**Parameters (in-**

c*[\(RS\\_TS\\_00021\)](#page-19-1)*

<span id="page-67-5"></span>**[SWS\_TS\_00119]** d

**Parameters (out):** none

AUTOSAR AP Release 17-10

The point in time at which this method was called.

*Method name:* getUserData

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

c*[\(RS\\_TS\\_00021,](#page-19-1) [RS\\_TS\\_00014\)](#page-18-0)*

*Method name:* getUpdateCounter

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

none

be returned. c*[\(RS\\_TS\\_00014,](#page-18-0) [RS\\_TS\\_00021\)](#page-19-1)*

<span id="page-68-0"></span>**8.2.2.28 TimeBaseStatus::getUpdateCounter**

*Syntax:* uint8\_t getUpdateCounter ()

none

<span id="page-68-1"></span>**8.2.2.29 TimeBaseStatus::getCreationTime**

*Method name:* getCreationTime

*Syntax:* std::vector<uint8\_t> getUserData ()

**Return value:** std::vector<uint8\_t> Vector containing the current User Data *Description:* Returns a vector containing the current User Data as it was set by the

**Return value:** uint8\_t Value of the update counter of this TBR *Description:* Returns the value of the update counter of this TBR. Value of the counter

to [subsection](#page-37-0) [7.4.6](#page-37-0) for additional information.

— AUTOSAR CONFIDENTIAL —

is not particularly of interest. This counter serves to the purpose of giving a notion of whether the TBR is being synchronized or not. Please refer

Document ID 880: AUTOSAR\_SWS\_TimeSync

method " setUserData()" -inherited from class " MasterTBase".

<span id="page-68-2"></span>**[SWS\_TS\_00120]** d In case the TBR has no User Data stored, an empty vector shall

*Remarks:* none

**Parameters (out):** none

*Overriden by:*

**/out):**

**Parameters (in-**

<span id="page-68-3"></span>**[SWS\_TS\_00121]** d

*Overriden by:*

**/out):**

**Parameters (in-**

c*[\(RS\\_TS\\_00021\)](#page-19-1)*

<span id="page-68-4"></span>**[SWS\_TS\_00122]** d

69 of 91

*Remarks:* none

*Remarks:* none

**Parameters (out):** none

*Syntax:* template<class TB=TB> std::chrono::time\_point<TB>

**Return value:** std::chrono::time\_point<TB>Point in time bounded to the specific type of TBR "TB".

*Description:* Returns the point in time at which this " TimeBaseStatus" object was cre-

<span id="page-69-2"></span>**[SWS\_TS\_00123]** d The return time\_point value shall be based on the Clock its TBR

**Return value:** TB & Reference of type of class to which this

*Description:* Returns a TBR reference of the type which corresponds to the TBR this

*Syntax:* std::chrono::duration<Rep, Period> getTimeLeap ()

— AUTOSAR CONFIDENTIAL —

"TimeBaseStatus" is bounded to.

"TimeBaseStatus" object is bounded to.

Document ID 880: AUTOSAR\_SWS\_TimeSync

getCreationTime ()

*Overriden by:*

**/out):**

**Parameters (in-**

c*[\(RS\\_TS\\_00021\)](#page-19-1)*

<span id="page-69-3"></span>**[SWS\_TS\_00124]** d

*Overriden by:*

**/out):**

**Parameters (in-**

<span id="page-69-4"></span>**[SWS\_TS\_00125]** d

*Overriden by:*

70 of 91

**Parameters (out):** none

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

none

ated.

<span id="page-69-0"></span>**8.2.2.30 TimeBaseStatus::getTimeBase**

*Syntax:* TB & getTimeBase ()

none

*Method name:* getTimeBase

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

c*[\(RS\\_TS\\_00021,](#page-19-1) [RS\\_TS\\_00026\)](#page-19-3)*

*Method name:* getTimeLeap

*Remarks:* none

<span id="page-69-1"></span>**8.2.2.31 TimeBaseStatus::getTimeLeap**

*Remarks:* none

**Parameters (out):** none

is based on as well as on its resolution. c*[\(RS\\_TS\\_00021\)](#page-19-1)*

Time Leap value

*Description:* Returns the duration of the current leap - if the corresponding leap thresh-

**Return value:** std::string The time zone this time base adheres to.

*Description:* Returns the information of the time zone as a std::string.

*Syntax:* TimebaseStatus<STB, STB> getSynchStatus ()

— AUTOSAR CONFIDENTIAL —

" TimebaseStatus" object

Document ID 880: AUTOSAR\_SWS\_TimeSync

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

none

**Return value:** std::chrono::duration<Rep, Period>

<span id="page-70-0"></span>**8.2.2.32 TimeBaseStatus::getTimeZone**

*Syntax:* std::string getTimeZone ()

none

<span id="page-70-1"></span>**8.2.2.33 TimeBaseStatus::getSynchStatus**

none

**Return value:** TimebaseStatus<STB, STB>

*Method name:* getSynchStatus

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

*Method name:* getTimeZone

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

*Remarks:* none

**Parameters (out):** none

old flag is set.

**Parameters (in-**

c*[\(RS\\_TS\\_00021\)](#page-19-1)*

<span id="page-70-3"></span>**[SWS\_TS\_00149]** d

*Overriden by:*

**/out):**

**Parameters (in-**

c*[\(RS\\_TS\\_00021\)](#page-19-1)*

<span id="page-70-2"></span>**[SWS\_TS\_00126]** d

*Overriden by:*

**/out):**

71 of 91

**Parameters (in-**

*Remarks:* none

**Parameters (out):** none

**Parameters (out):** none

**/out):**

Point in time relative to a given clock TB.

Document ID 880: AUTOSAR\_SWS\_TimeSync

" TimebaseStatus" object corresponding to the Synch TBR this Offset

*Description:* In the Offset TBRs, this method returns a copy of a local

**[SWS\_TS\_00127]** d For " TimebaseStatus" objects that correspond to a Synchronized TBR, this method shall return a copy of the same " TimebaseStatus" object

<span id="page-71-3"></span>**[SWS\_TS\_00129]** d For " TimebaseStatus" objects that correspond to an Offset TBR, the TimebaseStatus object returned by this method shall contain the related information of the Synchronized TBR associated to the Offset TBR this

<span id="page-71-5"></span>**[SWS\_TS\_00131]** d The time creation of the Offset TBR's " TimebaseStatus" object and the time creation of the Sinchronized TBR associated to the Offset TBR this

" TimebaseStatus" object corresponds to, shall be identical. c*[\(RS\\_TS\\_00021\)](#page-19-1)*

*Description:* In the Offset TBRs, this method returns a time\_point providing the point

— AUTOSAR CONFIDENTIAL —

in time when this object was created (same as the method getCreation-

TBR is based on.

" TimebaseStatus" object corresponds to. c*[\(RS\\_TS\\_00021\)](#page-19-1)*

this method belongs to. c*[\(RS\\_TS\\_00021\)](#page-19-1)*

<span id="page-71-0"></span>**8.2.2.34 TimeBaseStatus::operator()**

*Syntax:* TimeBaseStatus ()

none

**Return value:** template<class TB=TB>

<TB>

Time()).

<span id="page-71-1"></span>**8.2.2.35 TimeBaseStatus::TimeBaseStatus**

*Method name:* TimeBaseStatus

std::chrono::time\_point

<span id="page-71-2"></span>c*[\(RS\\_TS\\_00021\)](#page-19-1)*

<span id="page-71-4"></span>**[SWS\_TS\_00130]** d

*Overriden by:*

**/out):**

**Parameters (in-**

c*[\(RS\\_TS\\_00021\)](#page-19-1)*

<span id="page-71-6"></span>**[SWS\_TS\_00143]** d

72 of 91

**Parameters (out):** none

*Method name:* operator() *Remarks:* none

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

*Remarks:* private constructor *Syntax:* TimeBaseStatus ()

none

classes.

*Description:* Private Constructor of the " TimeBaseStatus". Only callable by friend

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** none

*Overriden by:*

**Return value:**

c*[\(RS\\_TS\\_00021\)](#page-19-1)*

**/out):**

73 of 91

**Parameters (in-**

**Parameters (out):** none

The following diagrams intend to depict the usage of the TS API, specifically when it is required that some internal interactoin between different Time Bases takes place.

The following diagram shows how the application finds a TBR as well as how the TBR proxy is instantiated to then interact with it (i.e. starting a timer or obtaining the TBR's

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

These sequence diagrams should be taken as illustrational purposes only.

<span id="page-73-0"></span>**9 Sequence diagrams**

specialized interface from it.

74 of 91

<span id="page-73-1"></span>**9.1 Application " finds" a resource.**

MasterTimeBaseResourceProxy

Application

**alt Query for Type of TBR** [Timebase Type not desired]

[Timebase Type desired]

**alt Get specialized interface**

75 of 91

[Requested interface do not correspond the TBR Type]

**breakRequested interface do not corresponds to TBR Type**

asSynchM aster(): SynchMasterTB

:OffsetMaster&

**Figure 9.1: Application find a TBR**

— AUTOSAR CONFIDENTIAL —

asOffsetM aster(): OffsetMasterTB

M asterTimeBaseResourceProxy(HandleType&)

:TimebaseType

getType(): TimebaseType

:Future<uint32\_t> StartTimer(std::chrono::duration<Rep, Period>, uint32\_t): Future<uint32\_t>

FindResource(InstanceIdentifier): HandleType

:HandleType

[Requested interface corresponds to TBR Type]

AUTOSAR AP Release 17-10

**MasterTimeBaseResourceProxy: MasterTimeBaseResourceProxy**

> Sincetherequested interface'stypedoes not matchtothetype of this TBRanexceptionis thrown.

<span id="page-75-0"></span>**9.2 Application starts a Timer with the instantiated proxy of a Han-**

The following diagrams show how the application can " subscribe" itself for the timer

The figures below depict a use case in which the user polls for the Future object to inquire for the status of the timer. For more information about the Future Objects and the possibilities that they offer, to make their asynchronous value available, please refer

This diagram shows how the application can query for the status of the timer by means

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

<span id="page-75-1"></span>**9.2.1 Querying for the Future**<**T**>**.valid() method of the returned object.**

feature and how it then can be triggered, once the time has expired.

of the valid method of the future object it was returned to it.

**dle**

to [\[7\]](#page-14-9).

76 of 91

M asterTimeBaseResourceProxy

**Future<uint32\_t>: Future< T >**

Application

Theobject created "Future <uint32\_t>" isreturned heretotheApplication.

:uint32\_t

**Figure 9.2: StartTimer - query for valid**

<span id="page-76-0"></span>**9.2.2 Querying for the Future**<**T**>**.wait\_for() method of the returned object.**

of the wait\_for method of the future object.

This diagram shows how the application can query for the status of the timer by means

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

get()

:True

valid()

:False

valid()

:Future<uint32\_t>

StartTimer(std::chrono::duration<Rep, Period>, uint32\_t): Future<uint32\_t>

**optDepending on status of Timer ...** [Timer has not expired yet]

[Timer has expired]

77 of 91

AUTOSAR AP Release 17-10

SlaveTimeBaseResourcePro xyimplements the UserCaseofsetting up a timer accordingtothe durationpassed as parameter. Implementationof timer hastoreturnthecallerID oncethetimer has expired.

setUp()

{std::chrono::duration}

Model of Timer Implementation

expires()

SlaveTimeBaseResourceProxy

setUp()

**Future<uint32\_t>: Future< T >**

StartTimer(std::chrono::duration<Rep, Period>, uint32\_t): Future<uint32\_t>

{std::chrono::duration}

**Figure 9.3: StartTimer - query for wait\_for**

This diagram shows the mechanism used to provide the current time of an Offset TBR. It also shows how the Application can query for its underlying Synchronized TBR.

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

{std::chrono::duration}

Application

**altDepending on Status of Timer** [Timer has not expired yet]

[Timer is expired]

78 of 91

Theobject created "Future <uint32\_t>" isreturned heretotheApplication.

get()

:True

wait\_for(std::chrono::duration)

:uint32\_t

<span id="page-77-0"></span>**9.3 Interaction with Offset Time Bases**

:False

wait\_for(std::chrono::duration): bool

AUTOSAR AP Release 17-10

Model of Timer Implementation

> SlaveTimeBaseResource Proxyimplements the UserCaseofsetting up a timer accordingtothe durationpassed as parameter. Implementationof timer hastoreturnthecallerID oncethetimer has expired. {std::chrono::duration}

Thistime\_pointistheresult ofthetime\_pointfromthe underlyingSynchronized TimeBase, plus the algebraicadditionof the offsetthisTB holds.

getSynchTimebase(): SynchSlaveTB

now(): std::chrono::time\_point< Clock, Duration >

:std::chrono::time\_point<Clock, Duration>

Document ID 880: AUTOSAR\_SWS\_TimeSync

This Methodreturns a referenceto the Synchronization TB underlyingthis Offset TB.

**someOffsetTB: OffsetSlaveTB**

**Figure 9.4: Offset Time Base Handling.**

<span id="page-78-0"></span>**9.4 Application request status of a Synchronized TBR - and then**

This diagram shows how the application queries for the status of a Synchronized TBR and how it can then get specific status information. The application queries for the

For Synchronized Time Base resources, the method getSynchStatus() will return

— AUTOSAR CONFIDENTIAL —

**takes information from such status.**

specifics of a TBR Status in the same way on any Type of TBR.

a copy of the same " TimebaseStatus" object.

79 of 91

Application

:SynchSlaveTB &UnderlyingSynchTB

:std::chrono::time\_point<Clock, Duratoin>

getSynchTimebase(): SynchSlaveTB

now(): std::chrono::time\_point< Clock, Duration >

AUTOSAR AP Release 17-10

**UnderlyingSynchTB: SynchSlaveTB**

**someSynchronizedTB: SynchMasterTB**

**SynchTimebaseStatus: TimeBaseStatus**

getTimeBaseStatus(): TimeBaseStatus

:TimebaseStatus

getSynchStatus(): TimeBaseStatus

:time\_point<Clock, Duration>

:timebaseStatus:TimeBaseStatus

**Figure 9.5: Request time base status of SynchTB.**

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

getCreationTime(): std::chrono::time\_point< Clock, Duration >

WhenthetimebaseStatus object correspondstoa Synchronized TB, a call to itsmethodgetSynchStatus willreturna copy of itself.

Application

Thisreturn message providestotheApplication thetimebaseStatus object createdafter the SynchMasterTB received thegetTimeBaseStatus() message.

80 of 91

<span id="page-80-0"></span>**9.5 Application request status of an Offset TBR**

Offset TB as well as its underlying Synchronized TB.

81 of 91

This diagram shows how the application queries for the status of an Offset TBR.

For Offset Time Base resources, the method getSynchStatus() will return a copy of the underlying Synchronized TBR of the Offset TBR in question. The Application will then be able to query for specifics on both the " TimebaseStatus" objects of the

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

This Methodreturns a referenceto the Synchronization TB underlyingthis Offset TB.

getSynchTimebase(): SynchMasterTB

getTimeBaseStatus(): TimeBaseStatus

Whencalledunder an Offset TBcontext, this methodreturnsthe TimebaseStatus object that correspondstounderlying Synchronized Time Base of theOffset TB.

**someOffsetTB: OffsetMasterTB**

**OffsetTimebaseStatus: TimeBaseStatus**

**Figure 9.6: Request time base status of OffsetTB**

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

Thisreturn message providestotheApplication thetimebaseStatus object createdafter the SynchMasterTB received thegetTimeBaseStatus() message.

getTimeBaseStatus(): TimeBaseStatus

Application

82 of 91

Thisreturn message providestotheApplication thetimebaseStatus object createdby the OffsetMasterTB

getSynchStatus(): TimeBaseStatus

:SynchTimebaseStatus:TimebaseStatus

:SynchTimeBaseStatus:TimeBaseStatus

AUTOSAR AP Release 17-10

**SynchTimebaseStatus: TimeBaseStatus**

**UnderlyingSynchTB: SynchMasterTB**

In general, this chapter defines configuration parameters and their clustering into con-

The following chapters summarize all configuration parameters. The detailed meanings

SynchMasterTBR 0 .. \* This container holds all the SynchMaster TBR pa-

SynchSlaveTBR 0 .. \* This container holds all the SynchSlave TBR param-

OffsetMasterTBR 0 .. \* This container holds all the OffsetMaster TBR pa-

OffsetSlaveTBR 0 .. \* This container holds all the SynchSlave TBR param-

PureLocalTBR 0 .. \* This container holds all the PureLocal TBR param-

**Description:** This container holds all the SynchMaster TBR parameters related.

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

**Description:** Identification information assigned to this TBR.

rameters related

rameters related

eters related

eters related

eters related

tainers, as well as Constraints (if it applies) and published Information.

*Description:* Configuration of the Time Synchronization module.

**Container Name: Multiplicity Scope / Dependency**

<span id="page-82-1"></span>**10.1 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-21-0) and Chapter [8.](#page-46-0)

false

<span id="page-82-2"></span>**10.1.1 TS**

*Module name:* TS

<span id="page-82-3"></span>**10.1.2 SynchMasterTBR**

*Configuration Parameters*

83 of 91

**Container Name:** SynchMasterTBR

**Name:** TBRIdentifier

**Multiplicity:** 0 .. 1 **Type:** string

*Post-Build Variant-*

*Multiplicity:*

*Included Containers*

<span id="page-82-0"></span>**10 Configuration specification**

**Range:** string **Default value:** – **Post-Build Variant**

false

false

**Container Name: Multiplicity Scope / Dependency**

**Description:** Identification information assigned to this TBR.

**Description:** The Synchronized TBR associated to this Slave TBR

**Container Name: Multiplicity Scope / Dependency**

TBRGeneralParams 1 General Configuration Parameters of a TBR.

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

TimeCorrection 0 .. 1 Time Correction Parameters.

**Description:** This container holds all the SynchSlave TBR parameters related.

TBRGeneralParams 1 General Configuration Parameters of a TBR.

**Multiplicity:**

**Value:**

**Post-Build Variant**

*Included Containers*

<span id="page-83-0"></span>**10.1.3 SynchSlaveTBR**

*Configuration Parameters*

**Multiplicity:**

**Multiplicity:**

**Value:**

84 of 91

**Value:**

**Post-Build Variant**

**Multiplicity:** 1

**Default value:** – **Post-Build Variant**

**Post-Build Variant**

*Included Containers*

**Container Name:** SynchSlaveTBR

**Name:** TBRIdentifier

false

false

false

false

**Name:** AssociatedSynchTBR

**Type:** TBRIdentifier

**Multiplicity:** 0 .. 1 **Type:** string **Range:** string **Default value:** – **Post-Build Variant**

<span id="page-84-0"></span>**10.1.4 OffsetMasterTBR**

*Configuration Parameters*

**Multiplicity:**

**Value:**

**Post-Build Variant**

*Included Containers*

<span id="page-84-1"></span>**10.1.5 OffsetSlaveTBR**

*Configuration Parameters*

**Multiplicity:**

**Multiplicity:**

85 of 91

**Value:**

**Post-Build Variant**

**Multiplicity:** 1

**Default value:** – **Post-Build Variant**

**Container Name:** OffsetSlaveTBR

**Name:** TBRIdentifier

false

false

false

**Name:** AssociatedSynchTBR

**Type:** TBRIdentifier

**Multiplicity:** 0 .. 1 **Type:** string **Range:** string **Default value:** – **Post-Build Variant**

**Container Name:** OffsetMasterTBR

**Name:** TBRIdentifier

false

false

**Multiplicity:** 0 .. 1 **Type:** string **Range:** string **Default value:** – **Post-Build Variant**

**Description:** This container holds all the OffsetMaster TBR parameters related.

**Description:** Identification information assigned to this TBR.

**Container Name: Multiplicity Scope / Dependency**

**Description:** Identification information assigned to this TBR.

**Description:** The Synchronized TBR associated to this Slave TBR

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

TimeCorrection 0 .. 1 Time Correction Parameters

**Description:** This container holds all the OffsetSlave TBR parameters related.

TBRGeneralParams 1 General Configuration Parameters of a TBR.

**Post-Build Variant**

*Included Containers*

<span id="page-85-0"></span>**10.1.6 PureLocalTBR**

*Configuration Parameters*

**Multiplicity:**

**Value:**

**Post-Build Variant**

*Included Containers*

**Post-Build Variant**

**Post-Build Variant**

*Configuration Parameters*

**Multiplicity:** 0 .. 1 **Type:** float

**Multiplicity:**

**Value:**

86 of 91

<span id="page-85-1"></span>**10.1.7 TBRGeneralParams**

**Container Name:** TBRGeneralParams

**Name:** synchLossTimeout

false

false

**Container Name:** PureLocalTBR

**Name:** TBRIdentifier

false

false

**Multiplicity:** 0 .. 1 **Type:** string **Range:** string **Default value:** – **Post-Build Variant**

false

**Container Name: Multiplicity Scope / Dependency**

**Description:** Identification information assigned to this TBR.

**Container Name: Multiplicity Scope / Dependency**

**Description:** General Configuration Parameters of a TBR.

TimeCorrection 0 .. 1 Time Correction Parameters

TBRGeneralParams 1 General Configuration Parameters of a TBR.

**Description:** Timeout for the situation that the time synchronization gets lost in the scope of the time domain. Resolution given in Seconds.

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

TBRGeneralParams 1 General Configuration Parameters of a TBR.

**Description:** This container holds all the PureLocal TBR parameters related.

**Value:**

**Range:** ]0 .. INF[

false

false

Scope: local

given in seconds.

**Name:** timeLeapFutureThreshold

false

false

Scope: local

given in seconds.

**Name:** timeLeapPastThreshold

false

false

Pre-Compile time All Variants

Pre-Compile time All Variants

**Description:** Maximum allowed positive difference between the current Local Time

Pre-Compile time All Variants

Pre-Compile time All Variants

**Description:** Maximum allowed negative difference between the current Local Time

— AUTOSAR CONFIDENTIAL —

Base value and a newly received Global Time Base value. Resolution

Document ID 880: AUTOSAR\_SWS\_TimeSync

Link Time – Post-build time –

Link Time – Post-build time –

Base value and a newly received Global Time Base value. Resolution

Link Time – Post-build time –

Link Time – Post-build time –

**Default value:** – **Post-Build Variant**

**Post-Build Variant**

**Multiplicity Configuration Class:**

**Value Configura-**

**Scope / Dependen-**

**Multiplicity:** 0 .. 1 **Type:** float **Range:** ]0 .. INF[

**Default value:** – **Post-Build Variant**

**Post-Build Variant**

**Multiplicity Configuration Class:**

**Value Configura-**

**Scope / Dependen-**

**Multiplicity:** 0 .. 1 **Type:** float **Range:** ]0 .. INF[

**Default value:** – **Post-Build Variant**

**Post-Build Variant**

**Multiplicity:**

**Value:**

87 of 91

**Multiplicity:**

**tion Class:**

**cy:**

**Value:**

**Multiplicity:**

**tion Class:**

**cy:**

**Value:**

Pre-Compile time All Variants

Pre-Compile time All Variants

**Description:** Required number of updates to the Time Base where the time d-

Pre-Compile time All Variants

Pre-Compile time All Variants

**Description:** Time span used to calculate the rate deviation. Resolution given in sec-

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

Link Time – Post-build time –

Link Time – Post-build time –

" kTimeLeapPast" status flags of the TBR is cleared.

ifference to the previous value has to remain below TimeLeapFutureThreshold / TimeLeapPastThreshold until the " kTimeLeapFuture" /

Link Time – Post-build time –

Link Time – Post-build time –

Scope: local

**Name:** clearTimeLeapCount

false

false

Scope: local

**Multiplicity Configuration Class:**

**Value Configura-**

**Scope / Dependen-**

**Multiplicity:** 0 .. 1 **Type:** float **Range:** ]0 .. INF[

**Default value:** – **Post-Build Variant**

**Post-Build Variant**

**Multiplicity Configuration Class:**

**Value Configura-**

**Scope / Dependen-**

**Post-Build Variant**

**Post-Build Variant**

*Configuration Parameters*

**Multiplicity:** 0 .. 1 **Type:** float **Range:** ]0 .. INF[

**Multiplicity:**

**Value:**

88 of 91

<span id="page-87-0"></span>**10.1.8 TimeCorrection**

**Container Name:** TimeCorrection

**Description:** TimeCorrection Parameters.

false

false

**Name:** rateDevMeasurementDuration

onds.

**Multiplicity:**

**tion Class:**

**cy:**

**Value:**

**tion Class:**

**cy:**

**Default value:** 1 **Post-Build Variant**

**Post-Build Variant**

**Multiplicity Configuration Class:**

**Value Configura-**

**Scope / Dependen-**

**Multiplicity:** 0 .. 1 **Type:** float **Range:** ]0 .. INF[

**Default value:** 1 **Post-Build Variant**

**Post-Build Variant**

**Multiplicity Configuration Class:**

**Value Configura-**

**Scope / Dependen-**

**Multiplicity:** 0 .. 1 **Type:** integer **Range:** 1 .. 65535

**Default value:** 1 **Post-Build Variant**

**Post-Build Variant**

**Multiplicity Configuration Class:**

**Multiplicity:**

**Value:**

89 of 91

**Multiplicity:**

**tion Class:**

**cy:**

**Value:**

false

false

Scope: local

onds.

false

false

Scope: local

**Name:** rateCorrectionsPerMeasurementDuration

rate deviation

false

false

**Name:** rateCorrectionsPerMeasurementDuration

Pre-Compile time All Variants

Pre-Compile time All Variants

**Description:** Time span used to calculate the rate deviation. Resolution given in sec-

Pre-Compile time All Variants

Pre-Compile time All Variants

**Description:** Number of simultaneous rate measurements to determine the current

Pre-Compile time All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

Link Time –

Link Time – Post-build time –

Link Time – Post-build time –

Link Time – Post-build time –

Link Time – Post-build time –

**Multiplicity:**

**tion Class:**

**cy:**

**Value:**

Post-build time –

Link Time – Post-build time –

Scope: local

**Name:** offsetCorrectionJumpThreshold

false

false

Scope: local

**Name:** offsetCorrectionAdaptionInterval

false

false

Scope: local

Pre-Compile time All Variants

**Description:** Threshold for the correction method. Deviations below this value will be

Pre-Compile time All Variants

Pre-Compile time All Variants

**Description:** Defines the interval during which the adaptive rate correction cancels out

Pre-Compile time All Variants

Pre-Compile time All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

Link Time – Post-build time –

Link Time – Post-build time –

the rate and time deviation. Resolution given in Seconds.

Link Time – Post-build time –

Link Time – Post-build time –

corrected by a linear reduction over a defined timespan. Values equal and greater than this value will be corrected by immediately setting the correct time and rate in form of a jump. Resolution given in Seconds.

**Value Configura-**

**Scope / Dependen-**

**Multiplicity:** 0 .. 1 **Type:** float **Range:** ]0 .. INF[

**Default value:** – **Post-Build Variant**

**Post-Build Variant**

**Multiplicity Configuration Class:**

**Value Configura-**

**Scope / Dependen-**

**Multiplicity:** 0 .. 1 **Type:** float **Range:** ]0 .. INF[

**Default value:** – **Post-Build Variant**

**Post-Build Variant**

**Multiplicity Configuration Class:**

**Value Configura-**

**Scope / Dependen-**

**Multiplicity:**

**tion Class:**

**cy:**

90 of 91

**Value:**

**Multiplicity:**

**tion Class:**

**cy:**

**Value:**

**tion Class:**

**cy:**

**Description:** Describes whether the rate correction value of a Time Base can be set by means of the method setRateCorrection().

Pre-Compile time All Variants

Pre-Compile time All Variants

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSync

Link Time – Post-build time –

Link Time – Post-build time –

• false: rate correction cannot be set by such method. • True: rate correction can be set by such method.

**Name:** allowMasterRateCorrection

false

false

Scope: local

<span id="page-90-0"></span>**10.2 Published Information**

**Multiplicity:** 0 .. 1 **Type:** boolean **Default value:** false

**Post-Build Variant**

**Post-Build Variant**

**Multiplicity Configuration Class:**

**Value Configura-**

**Scope / Dependen-**

**Multiplicity:**

**tion Class:**

**cy:**

91 of 91

**Value:**