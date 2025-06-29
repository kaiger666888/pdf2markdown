• Requirements traceability changed to

• Functional description detached from

• Class design changed to ensure type

• API related sections moved from

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

chapter 7 to chapter 8 • Minor changes and bugfixes

Foundation RS TimeSync

• Changed Document Status from

• Improved resource discovery

• Minor changes and bugfixes

specification

actual API

safety

• Initial release

— AUTOSAR CONFIDENTIAL —

• Editorial changes

• Add Time Validation

Final to published

Specification of Time

Platform

**Document Change History**

Synchronization for Adaptive

**Document Title**

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

1 of 97

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 880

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

2 of 97

writing from the publisher.

Platform

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-13-0) 14

[4 Constraints and assumptions](#page-14-0) 15

[5 Dependencies to other modules](#page-16-0) 17

[6 Requirements Tracing](#page-17-0) 18

[7 Functional specification](#page-21-0) 22

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

[7.1 General Overview of TS](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.1 Base functionality of every Time Base](#page-22-0) . . . . . . . . . . . . . 23 [7.1.1.1 Time Base Status](#page-23-0) . . . . . . . . . . . . . . . . . . . . 24 [7.1.1.2 Time Base Type](#page-23-1) . . . . . . . . . . . . . . . . . . . . 24 [7.1.1.3 Rate Deviation](#page-23-2) . . . . . . . . . . . . . . . . . . . . . 24

[3.1 Input documents & related standards and norms](#page-13-1) . . . . . . . . . . . . 14 [3.2 Related specification](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[4.1 Limitations](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.1.1 Configuration](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.1.2 Time Gateway](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.1.3 Out of Scope](#page-14-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2 Applicability to car domains](#page-14-5) . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.3 Recommendation](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[2.1 Acronyms and Abbreviations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2 Definitions](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2.1 Clock](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2.2 Global Time Master](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2.3 Time Base](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2.4 Synchronized Time Base](#page-8-2) . . . . . . . . . . . . . . . . . . . . 9 [2.2.5 Offset Time Base](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.6 Time Base Provider](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.7 Time Communication Port](#page-9-2) . . . . . . . . . . . . . . . . . . . 10 [2.2.8 Time Communication Service](#page-10-0) . . . . . . . . . . . . . . . . . . 11 [2.2.9 Time Base Application](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . 11 [2.2.10 Time Domain](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.11 Time Gateway](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.12 Time Hierarchy](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.13 Time Master](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.14 Time Slave](#page-11-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.15 Time Sub-domain](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.16 Timesync ECU](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.17 TSP Module](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

**Table of Contents**

3 of 97

Platform

[7.1.1.4 Clock Time Value](#page-23-3) . . . . . . . . . . . . . . . . . . . . 24 [7.1.2 Status Flags of TBRs](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.3 Time Synchronization and Protocols](#page-24-1) . . . . . . . . . . . . . . 25 [7.2 Startup behavior](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.1 Default values](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.3 Shutdown behavior](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.4 Normal Operation](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.4.1 Introduction](#page-25-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.4.1.1 Time Base Manifestations](#page-26-0) . . . . . . . . . . . . . . . 27 [7.4.1.2 Configuration of Time Base Resources](#page-26-1) . . . . . . . . 27 [7.4.2 Roles of the Time Base Resources](#page-27-0) . . . . . . . . . . . . . . 28 [7.4.2.1 Global Time Master](#page-27-1) . . . . . . . . . . . . . . . . . . 28 [7.4.2.2 Time Slave](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . 28 [7.4.3 Synchronized Time Base Resources](#page-27-3) . . . . . . . . . . . . . . 28 [7.4.3.1 Synchronized Master Time Base](#page-28-0) . . . . . . . . . . . 29 [7.4.3.2 Synchronized Slave Time Base](#page-28-1) . . . . . . . . . . . . 29 [7.4.4 Offset Time Base Resources](#page-28-2) . . . . . . . . . . . . . . . . . . 29 [7.4.4.1 Offset Master Time Base](#page-28-3) . . . . . . . . . . . . . . . 29 [7.4.4.2 Offset Slave Time Base](#page-29-0) . . . . . . . . . . . . . . . . 30 [7.4.4.3 Pure Local Time Base](#page-29-1) . . . . . . . . . . . . . . . . . 30 [7.4.5 Synchronization State](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . 31 [7.4.5.1 Slave Time Bases](#page-30-1) . . . . . . . . . . . . . . . . . . . 31 [7.4.6 Immediate Time Synchronization](#page-31-0) . . . . . . . . . . . . . . . . 32 [7.4.7 User Data](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.4.8 Time Correction](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.4.8.1 Rate Correction for Time Slaves](#page-32-1) . . . . . . . . . . . 33 [7.4.8.2 Offset Correction for Time Slaves](#page-34-0) . . . . . . . . . . . 35 [7.4.8.3 Rate Correction for Global Time Masters](#page-36-0) . . . . . . . 37 [7.4.9 Notification of Applications](#page-37-0) . . . . . . . . . . . . . . . . . . . 38 [7.4.9.1 Time Notifications](#page-37-1) . . . . . . . . . . . . . . . . . . . 38 [7.4.9.2 Status Notifications](#page-38-0) . . . . . . . . . . . . . . . . . . . 39 [7.4.10 Triggering Application](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . 39 [7.4.11 Global Time Precision Measurement Support](#page-38-2) . . . . . . . . . 39 [7.4.12 Time Validation](#page-38-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.5 Error Handling](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.6 Error Classification](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.7 Version Check](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41

[8 API specification](#page-41-0) 42

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

4 of 97

[8.1 Type definitions](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.1.1 TimebaseType](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.1.2 StatusFlag](#page-41-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.1.3 Identities](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.1.4 Chrono Clock Paradigm](#page-44-0) . . . . . . . . . . . . . . . . . . . . . 45 [8.1.5 TimeMasterMeasurementType](#page-44-1) . . . . . . . . . . . . . . . . . 45 [8.1.6 TimeSlaveMeasurementType](#page-45-0) . . . . . . . . . . . . . . . . . . 46

Platform

[8.1.7 PdelayInitiatorMeasurementType](#page-48-0) . . . . . . . . . . . . . . . . 49 [8.1.8 PdelayResponderMeasurementType](#page-50-0) . . . . . . . . . . . . . . 51 [8.2 Callable definitions](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.2.1 Common Function Definition of Master Time Bases](#page-52-1) . . . . . 53 [8.2.1.1 GetRateDeviation](#page-52-2) . . . . . . . . . . . . . . . . . . . . 53 [8.2.1.2 SetTime](#page-52-3) . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.2.1.3 UpdateTime](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . 54 [8.2.2 Specific Function Definition of Time Bases](#page-54-0) . . . . . . . . . . 55 [8.2.2.1 PureLocalTB::PureLocalTB](#page-54-1) . . . . . . . . . . . . . . 55 [8.2.2.2 SynchMasterTB::SynchMasterTB](#page-58-0) . . . . . . . . . . . 59 [8.2.2.3 SynchSlaveTB::SynchSlaveTB](#page-64-0) . . . . . . . . . . . . 65 [8.2.2.4 OffsetMasterTB::OffsetMasterTB](#page-69-0) . . . . . . . . . . . 70 [8.2.2.5 OffsetSlaveTB::OffsetSlaveTB](#page-75-0) . . . . . . . . . . . . . 76 [8.2.2.6 Master TimeBase Provider Notification](#page-80-0) . . . . . . . . 81 [8.2.2.7 Slave TimeBase Provider Notification](#page-81-0) . . . . . . . . . 82 [8.2.3 TimeBaseStatus](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . 83

[9 Sequence diagrams](#page-87-0) 88

[9.4 Application request status of a Synchronized TBR - and then takes](#page-90-0)

[9.1 Application "finds" a resource.](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . 88 [9.2 Application starts a Timer](#page-87-2) . . . . . . . . . . . . . . . . . . . . . . . . . 88 [9.2.1 Querying for the Future](#page-88-0) . . . . . . . . . . . . . . . . . . . . . 89 [9.3 Interaction with Offset Time Bases](#page-89-0) . . . . . . . . . . . . . . . . . . . . 90

[9.5 Application request status of an Offset TBR](#page-91-0) . . . . . . . . . . . . . . . 92

[A.1 Added Traceables in R19-11](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . . 93 [A.2 Changed Traceables in R19-11](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . 96 [A.3 Deleted Traceables in R19-11](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . 97

[A Specification Item History of this document compared to AUTOSAR R19-03.](#page-92-0) 93

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

5 of 97

[information from such status.](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . 91

Platform

<span id="page-5-0"></span>**1 Introduction and functional overview**

retrieve the time information synchronized with other entities / ECUs.

AUTOSAR Time synchronization Protocol (see [\[1\]](#page-13-3)).

via a pre-build configuration.

• Synchronized Master Time Base

• Synchronized Slave Time Base

with the exception of the Pure Local Time Bases.

will also be able to create a timer directly.

• Offset Master Time Base

• Offset Slave Time Base

• Pure Local Time Base

each TBR.

chronize the TBRs.

6 of 97

time.

Time Synchronization between different applications and/or ECUs is of paramount importance when correlation of different events across a distributed system is needed, either to be able to track such events in time or to trigger them at an accurate point in

For this reason, a Time Synchronization API is offered to the Application, so it can

For the format, message sequences and semantics of the time synchronization protocols to use, please refer to the Protocol Requirements Specicification (PRS) of the

The Time Synchronization functionality is then offered by means of different "Time Base Resources" (from now on referred to as TBR) which are present in the system

These TBRs are classified in different types. These types have an equivalent design to the types of the time bases offered in the Synchronized Time Base Manager speci-

As in StbM, the TBRs offered by the Time Synchronization module (TS from now on), are also synchronized with other Time Bases on other nodes of a distributed system,

The Application will have access to a different specialized class implementation for

From this handle, the Application will be able to inquire about the type of Time Base offered (which shall be one of the five types presented above) to then obtain a specialized class implementation for that type of Time Base. From this handle, the Application

The TS module itself does not provide means to synchronize TBRs to Time Bases on other nodes and/or ECUs like network time protocols or time agreement protocols.

An implementation of TBRs may have a dedicated cyclic functionality, which retrieves the time information from the Time Synchronization Ethernet module or alike to syn-

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

fication [\[2\]](#page-13-4) (from now on referred to as StbM). The classification is the following:

Platform

The Application consumes the time information provided and managed by the TBRs. Therefore, the TBRs serve as Time Base brokers, offering access to Synchronized Time Bases. By doing so, the TS module abstracts from the "real" Time Base provider.

The current concept on TimeSync is not in line with the port prototype approach. The topic on InstanceSpecifier is not yet finalized. Further changes to be expected in R19-

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

11.

7 of 97

Platform

the Time by means of a time synchronization protocol/bus/mes-

viated DST), is the practice of advancing clocks during summer months so that evening daylight lasts longer, while sacrificing normal sunrise times. Typically, regions that use daylight saving time adjust clocks forward one hour close to the start of spring and ad-

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

just them backward in the autumn to standard time

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

<span id="page-7-1"></span>**2.1 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

TS Time Synchronization TBR Time Base Resource NTP Network Time Protocol PTP Precision Time Protocol

The glossary below includes acronyms and abbreviations relevant to the Time Syn-

Timesync Time Synchronization (Refers to the action of Synchronizing

DLS Day Light Saving, also know as Daylight Saving Time (abbre-

**Definition:** A Clock refers to the unit conformed by the combination of a Time Base (either synchronized against an external source or not) and a hardware capable of changing cyclically the electric state of its output (e.g. toggling between two different voltage levels). The frequency of such electric state changes can be adjustable. This hardware could be e.g. part of a microcontroller, or an external electronic component. Likewise the Synchronized Time Base information can be acquired from an external

Therefore when talking about a Clock we may refer to either its quality (e.g. rate, accuracy, etc.) or to the Time Base it holds (e.g. time information relative to the Global

— AUTOSAR CONFIDENTIAL —

Position, daylight, etc.) depending on the context that holds the term.

chronization module that are not included in the [\[3,](#page-13-5) AUTOSAR glossary].

StbM Synchronized Time Base Manager

gPTP Generalized Precision Time Protocol

UTC Coordinated Universal Time

OS Operating System

source like a RTC, GPS, Ethernet, etc.

<span id="page-7-2"></span>**2.2 Definitions**

<span id="page-7-3"></span>**2.2.1 Clock**

8 of 97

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

<span id="page-8-0"></span>**2.2.2 Global Time Master**

Examples of Time Bases in vehicles are:

A Time Base implies the availability of a Clock.

**Special case "Pure Local Time Base":**

• Absolute, which is based on a GPS based time.

• Relative, starting at zero when the ECU begins its operation.

<span id="page-8-1"></span>**2.2.3 Time Base**

operating.

Bases are not supported.

9 of 97

<span id="page-8-2"></span>**2.2.4 Synchronized Time Base**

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

<span id="page-9-1"></span>**2.2.6 Time Base Provider**

denoted as masters.

<span id="page-9-2"></span>**2.2.7 Time Communication Port**

transport time information.

10 of 97

<span id="page-9-0"></span>**2.2.5 Offset Time Base**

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

<span id="page-10-0"></span>**2.2.8 Time Communication Service**

Time Slave and his Time Master.

<span id="page-10-1"></span>**2.2.9 Time Base Application**

information.

2. **Triggered Application**

3. **Notification Application**

11 of 97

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

<span id="page-11-0"></span>**2.2.10 Time Domain**

<span id="page-11-1"></span>**2.2.11 Time Gateway**

<span id="page-11-2"></span>**2.2.12 Time Hierarchy**

<span id="page-11-3"></span>**2.2.13 Time Master**

Time Base.

Base.

12 of 97

<span id="page-11-4"></span>**2.2.14 Time Slave**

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

<span id="page-12-0"></span>**2.2.15 Time Sub-domain**

<span id="page-12-1"></span>**2.2.16 Timesync ECU**

<span id="page-12-2"></span>**2.2.17 TSP Module**

13 of 97

one or more Time Slaves or Time Masters.

serve multiple communication buses of the same type.

Platform

<span id="page-13-0"></span>**3 Related documentation**

AUTOSAR\_PRS\_TimeSync

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

<span id="page-13-7"></span>[5] Functional Cluster Shortnames

AUTOSAR\_RS\_TimeSync

<span id="page-13-2"></span>**3.2 Related specification**

General], which is also valid for TS.

quired specification for TS.

14 of 97

<http://www.iso.org>

<span id="page-13-5"></span>[3] Glossary

<span id="page-13-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-13-4"></span>[2] Specification of Synchronized Time-Base Manager AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-13-6"></span>[4] General Specification of Basic Software Modules

AUTOSAR\_TR\_FunctionalClusterShortnames

(POSIX(R)) Base Specifications, Issue 7

AUTOSAR\_SWS\_TimeSyncOverEthernet

<span id="page-13-12"></span>[10] Specification of Communication Management

<http://pubs.opengroup.org/onlinepubs/9699919799/>

<span id="page-13-11"></span>[9] Specification of Time Synchronization over Ethernet

AUTOSAR\_SWS\_CommunicationManagement

<span id="page-13-8"></span>[6] Requirements on Time Synchronization for Adaptive Platform

<span id="page-13-9"></span>[7] ISO/IEC 14882:2011, Information technology – Programming languages – C++

<span id="page-13-10"></span>[8] Standard for Information Technology–Portable Operating System Interface

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-13-6) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-13-3"></span>[1] Protocol Requirements on Time Synchronization for Adaptive Platform

Platform

<span id="page-14-0"></span>**4 Constraints and assumptions**

Please refer to the corresponding model elements.

modules) are out of the scope of this module.

<span id="page-14-5"></span>**4.2 Applicability to car domains**

The Time Synchronization module is bound to Adaptive Platform Systems.

Applications should not get any handle for Time Base Resources).

For the TS, it is necessary that at least there is one TBR in the system, otherwise no functionality can be provided to the Adaptive Applications (i.e. the Adaptive

The current concept on TimeSync is not in line with the port prototype approach. The topic on InstanceSpecifier is not yet finalized. Further changes to be expected in R19-

API design is not fully compliant to Adaptive Platform Design Rules which request the

Time Gateway functionality is currently not in scope of the Time Synchronization mod-

Errors, which occurred during Global Time establishment and which are not caused by the module itself (i.e. loss of PTP global time is not an issue of the TS but of the TSP

The concept is targeted at supporting time-critical automotive applications. This does not mean that the concept has all that is required by such systems though, but crucial timing-related features which cannot be deferred to implementation are considered.

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-14-1"></span>**4.1 Limitations**

usage of UpperCamelCase.

<span id="page-14-2"></span>**4.1.1 Configuration**

<span id="page-14-3"></span>**4.1.2 Time Gateway**

<span id="page-14-4"></span>**4.1.3 Out of Scope**

15 of 97

ule for the Adaptive Platform.

11.

Platform

In the case where the TSP is based on Ethernet, the protocol to be used is defined in

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-15-0"></span>**4.3 Recommendation**

the PRS (see [\[1\]](#page-13-3)).

16 of 97

Platform

<span id="page-16-0"></span>**5 Dependencies to other modules**

TS is part of the ara::tsync [\[5\]](#page-13-7) namespace.

17 of 97

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Platform

[\[SWS\\_TS\\_00023\]](#page-29-2) [\[SWS\\_TS\\_00029\]](#page-32-2) [\[SWS\\_TS\\_00037\]](#page-32-3) [\[SWS\\_TS\\_00038\]](#page-32-4) [\[SWS\\_TS\\_00039\]](#page-32-5) [\[SWS\\_TS\\_00040\]](#page-32-6) [\[SWS\\_TS\\_00041\]](#page-32-7) [\[SWS\\_TS\\_00042\]](#page-32-8) [\[SWS\\_TS\\_00091\]](#page-69-1) [\[SWS\\_TS\\_00092\]](#page-80-1) [\[SWS\\_TS\\_00102\]](#page-53-1) [\[SWS\\_TS\\_00108\]](#page-53-2) [\[SWS\\_TS\\_00128\]](#page-57-0) [\[SWS\\_TS\\_00128\]](#page-57-0) [\[SWS\\_TS\\_00150\]](#page-57-1) [\[SWS\\_TS\\_00151\]](#page-74-0) [\[SWS\\_TS\\_00152\]](#page-75-1) [\[SWS\\_TS\\_00154\]](#page-62-0) [\[SWS\\_TS\\_00338\]](#page-56-0) [\[SWS\\_TS\\_00339\]](#page-57-2) [\[SWS\\_TS\\_00339\]](#page-57-2) [\[SWS\\_TS\\_00344\]](#page-55-0) [\[SWS\\_TS\\_00384\]](#page-54-2) [\[SWS\\_TS\\_00413\]](#page-57-3)

[\[SWS\\_TS\\_00135\]](#page-25-5) [\[SWS\\_TS\\_0094\]](#page-77-0)

[\[SWS\\_TS\\_00014\]](#page-28-4) [\[SWS\\_TS\\_00022\]](#page-29-3) [\[SWS\\_TS\\_00031\]](#page-68-0) [\[SWS\\_TS\\_00090\]](#page-79-0) [\[SWS\\_TS\\_00128\]](#page-57-0) [\[SWS\\_TS\\_00153\]](#page-62-1) [\[SWS\\_TS\\_00341\]](#page-56-1) [\[SWS\\_TS\\_00352\]](#page-60-0) [\[SWS\\_TS\\_00373\]](#page-42-1) [\[SWS\\_TS\\_00374\]](#page-42-2) [\[SWS\\_TS\\_00375\]](#page-43-0) [\[SWS\\_TS\\_00376\]](#page-43-1) [\[SWS\\_TS\\_00377\]](#page-43-2) [\[SWS\\_TS\\_00381\]](#page-66-0)

[\[SWS\\_TS\\_00019\]](#page-29-4) [\[SWS\\_TS\\_00037\]](#page-32-3) [\[SWS\\_TS\\_00042\]](#page-32-8) [\[SWS\\_TS\\_00327\]](#page-73-0)

[\[SWS\\_TS\\_00007\]](#page-25-6) [\[SWS\\_TS\\_00011\]](#page-31-2) [\[SWS\\_TS\\_00012\]](#page-27-4) [\[SWS\\_TS\\_00020\]](#page-31-3) [\[SWS\\_TS\\_00024\]](#page-29-5) [\[SWS\\_TS\\_00025\]](#page-29-6) [\[SWS\\_TS\\_00027\]](#page-30-2) [\[SWS\\_TS\\_00028\]](#page-30-3) [\[SWS\\_TS\\_00030\]](#page-30-4) [\[SWS\\_TS\\_00032\]](#page-30-5) [\[SWS\\_TS\\_00033\]](#page-31-4) [\[SWS\\_TS\\_00034\]](#page-31-5) [\[SWS\\_TS\\_00035\]](#page-31-6) [\[SWS\\_TS\\_00036\]](#page-31-7) [\[SWS\\_TS\\_00067\]](#page-41-4) [\[SWS\\_TS\\_00115\]](#page-70-0) [\[SWS\\_TS\\_00139\]](#page-30-6) [\[SWS\\_TS\\_00140\]](#page-30-7) [\[SWS\\_TS\\_00141\]](#page-30-8) [\[SWS\\_TS\\_00324\]](#page-29-7) [\[SWS\\_TS\\_00327\]](#page-73-0) [\[SWS\\_TS\\_00328\]](#page-75-2) [\[SWS\\_TS\\_00339\]](#page-57-2) [\[SWS\\_TS\\_00344\]](#page-55-0)

[\[SWS\\_TS\\_00006\]](#page-25-4)

[\[SWS\\_TS\\_00328\]](#page-75-2)

[\[SWS\\_TS\\_00348\]](#page-63-0)

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

The following tables reference the requirements specified in the Requirements on Time

Please note that if column "Satisfied by" is empty for a specific requirement this means

Synchronization for Adaptive Platform [\[6\]](#page-13-8) and links to the fulfillment of these.

<span id="page-17-0"></span>**6 Requirements Tracing**

that this requirement is not fulfilled by this document.

<span id="page-17-6"></span>**[RS\_TS\_00002]** The Implementation of Time

Base

<span id="page-17-1"></span>**[RS\_TS\_00003]** The Implementation of Time

startup

<span id="page-17-3"></span>**[RS\_TS\_00004]** The Implementation of Time

<span id="page-17-4"></span>**[RS\_TS\_00005]** The Implementation of Time

<span id="page-17-5"></span>**[RS\_TS\_00007]** The Implementation of Time

<span id="page-17-2"></span>**[RS\_TS\_00009]** The Implementation of Time

18 of 97

Time Base

**Requirement Description Satisfied by**

Synchronization, independently of the Role it is acting as, shall always maintain its own Time

Synchronization shall initialize the Local Time Base with zero at

Synchronization shall initialize the Global Time Base with a configurable startup value.

Synchronization shall allow customers to have access to the Synchronized Time Base

Synchronization shall

Time Master value

synchronize the Time Base of a Time Slave, on reception of a

Synchronization shall maintain the synchronization status of a

— AUTOSAR CONFIDENTIAL —

Platform

[\[SWS\\_TS\\_00348\]](#page-63-0)

[\[SWS\\_TS\\_00334\]](#page-78-0)

[\[SWS\\_TS\\_00113\]](#page-72-1)

[\[SWS\\_TS\\_00144\]](#page-23-4)

[\[SWS\\_TS\\_00393\]](#page-68-1)

[\[SWS\\_TS\\_00013\]](#page-28-5) [\[SWS\\_TS\\_00018\]](#page-29-8) [\[SWS\\_TS\\_00099\]](#page-52-4) [\[SWS\\_TS\\_00100\]](#page-52-5) [\[SWS\\_TS\\_00101\]](#page-53-3) [\[SWS\\_TS\\_00102\]](#page-53-1) [\[SWS\\_TS\\_00104\]](#page-53-4) [\[SWS\\_TS\\_00105\]](#page-53-5) [\[SWS\\_TS\\_00106\]](#page-53-6) [\[SWS\\_TS\\_00107\]](#page-53-7) [\[SWS\\_TS\\_00108\]](#page-53-2) [\[SWS\\_TS\\_00110\]](#page-53-8) [\[SWS\\_TS\\_00327\]](#page-73-0) [\[SWS\\_TS\\_00328\]](#page-75-2) [\[SWS\\_TS\\_00339\]](#page-57-2) [\[SWS\\_TS\\_00347\]](#page-62-2)

[\[SWS\\_TS\\_00104\]](#page-53-4) [\[SWS\\_TS\\_00105\]](#page-53-5) [\[SWS\\_TS\\_00106\]](#page-53-6) [\[SWS\\_TS\\_00107\]](#page-53-7) [\[SWS\\_TS\\_00110\]](#page-53-8) [\[SWS\\_TS\\_00328\]](#page-75-2) [\[SWS\\_TS\\_00339\]](#page-57-2) [\[SWS\\_TS\\_00348\]](#page-63-0)

[\[SWS\\_TS\\_00017\]](#page-28-6) [\[SWS\\_TS\\_00114\]](#page-71-0)

[\[SWS\\_TS\\_00016\]](#page-28-7) [\[SWS\\_TS\\_00055\]](#page-35-0) [\[SWS\\_TS\\_00056\]](#page-35-1) [\[SWS\\_TS\\_00057\]](#page-35-2) [\[SWS\\_TS\\_00058\]](#page-35-3) [\[SWS\\_TS\\_00059\]](#page-36-1) [\[SWS\\_TS\\_00060\]](#page-36-2) [\[SWS\\_TS\\_00112\]](#page-72-0)

[\[SWS\\_TS\\_00119\]](#page-84-0) [\[SWS\\_TS\\_00120\]](#page-84-1)

[\[SWS\\_TS\\_00021\]](#page-29-9) [\[SWS\\_TS\\_00342\]](#page-74-1) [\[SWS\\_TS\\_00353\]](#page-63-1) [\[SWS\\_TS\\_00413\]](#page-57-3)

[\[SWS\\_TS\\_00064\]](#page-37-2) [\[SWS\\_TS\\_00201\]](#page-23-5) [\[SWS\\_TS\\_00387\]](#page-71-1) [\[SWS\\_TS\\_00388\]](#page-77-1) [\[SWS\\_TS\\_00389\]](#page-74-2) [\[SWS\\_TS\\_00390\]](#page-79-1) [\[SWS\\_TS\\_00391\]](#page-58-1) [\[SWS\\_TS\\_00392\]](#page-63-2)

[\[SWS\\_TS\\_00064\]](#page-37-2) [\[SWS\\_TS\\_00387\]](#page-71-1) [\[SWS\\_TS\\_00388\]](#page-77-1) [\[SWS\\_TS\\_00389\]](#page-74-2) [\[SWS\\_TS\\_00390\]](#page-79-1) [\[SWS\\_TS\\_00391\]](#page-58-1) [\[SWS\\_TS\\_00392\]](#page-63-2) [\[SWS\\_TS\\_00393\]](#page-68-1)

[\[SWS\\_TS\\_00029\]](#page-32-2) [\[SWS\\_TS\\_00037\]](#page-32-3) [\[SWS\\_TS\\_00038\]](#page-32-4) [\[SWS\\_TS\\_00039\]](#page-32-5) [\[SWS\\_TS\\_00040\]](#page-32-6) [\[SWS\\_TS\\_00041\]](#page-32-7) [\[SWS\\_TS\\_00042\]](#page-32-8) [\[SWS\\_TS\\_00043\]](#page-33-0) [\[SWS\\_TS\\_00044\]](#page-33-1) [\[SWS\\_TS\\_00045\]](#page-33-2) [\[SWS\\_TS\\_00046\]](#page-33-3) [\[SWS\\_TS\\_00047\]](#page-33-4) [\[SWS\\_TS\\_00048\]](#page-34-1) [\[SWS\\_TS\\_00049\]](#page-34-2) [\[SWS\\_TS\\_00050\]](#page-34-3) [\[SWS\\_TS\\_00051\]](#page-34-4) [\[SWS\\_TS\\_00052\]](#page-34-5) [\[SWS\\_TS\\_00053\]](#page-34-6) [\[SWS\\_TS\\_00054\]](#page-34-7) [\[SWS\\_TS\\_00061\]](#page-36-3) [\[SWS\\_TS\\_00062\]](#page-36-4) [\[SWS\\_TS\\_00063\]](#page-36-5) [\[SWS\\_TS\\_00070\]](#page-34-8) [\[SWS\\_TS\\_00071\]](#page-34-9)

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

**Requirement Description Satisfied by**

the Global Time

Synchronization shall allow customer on master side to set

Synchronization shall allow customers on master side to trigger time transmission by the

Synchronization shall allow customers and TSP modules to read the offset value of an Offset

Synchronization shall allow the customers and TSP modules to set the offset value of an Offset

Synchronization shall allow customers to read User Data propagated via the TSP

Synchronization shall allow customers to set User Data propagated via the TSP

Synchronization shall notify customers about status events

Synchronization shall notify customers about elapsed pre-defined time span.

Synchronization shall support

— AUTOSAR CONFIDENTIAL —

<span id="page-18-2"></span>**[RS\_TS\_00010]** The Implementation of Time

<span id="page-18-8"></span>**[RS\_TS\_00011]** The Implementation of Time

<span id="page-18-4"></span>**[RS\_TS\_00012]** The Implementation of Time

<span id="page-18-3"></span>**[RS\_TS\_00013]** The Implementation of Time

<span id="page-18-1"></span>**[RS\_TS\_00014]** The Implementation of Time

<span id="page-18-5"></span>**[RS\_TS\_00015]** The Implementation of Time

<span id="page-18-0"></span>**[RS\_TS\_00016]** The Implementation of Time

<span id="page-18-7"></span>**[RS\_TS\_00017]** The Implementation of Time

<span id="page-18-6"></span>**[RS\_TS\_00018]** The Implementation of Time

19 of 97

rate correction

modules.

modules.

TSP module

Time Base

Master Time Base

Platform

[\[SWS\\_TS\\_00379\]](#page-67-0)

[\[SWS\\_TS\\_00084\]](#page-72-2) [\[SWS\\_TS\\_00142\]](#page-33-5) [\[SWS\\_TS\\_00329\]](#page-72-3) [\[SWS\\_TS\\_00335\]](#page-78-1) [\[SWS\\_TS\\_00349\]](#page-62-3) [\[SWS\\_TS\\_00350\]](#page-61-0)

[\[SWS\\_TS\\_00042\]](#page-32-8) [\[SWS\\_TS\\_00045\]](#page-33-2) [\[SWS\\_TS\\_00050\]](#page-34-3) [\[SWS\\_TS\\_00051\]](#page-34-4) [\[SWS\\_TS\\_00052\]](#page-34-5) [\[SWS\\_TS\\_00054\]](#page-34-7) [\[SWS\\_TS\\_00056\]](#page-35-1) [\[SWS\\_TS\\_00057\]](#page-35-2) [\[SWS\\_TS\\_00058\]](#page-35-3) [\[SWS\\_TS\\_00071\]](#page-34-9)

[\[SWS\\_TS\\_00005\]](#page-23-6) [\[SWS\\_TS\\_00035\]](#page-31-6) [\[SWS\\_TS\\_00118\]](#page-84-2) [\[SWS\\_TS\\_00119\]](#page-84-0) [\[SWS\\_TS\\_00120\]](#page-84-1) [\[SWS\\_TS\\_00121\]](#page-84-3) [\[SWS\\_TS\\_00122\]](#page-83-0) [\[SWS\\_TS\\_00123\]](#page-83-1) [\[SWS\\_TS\\_00125\]](#page-83-2) [\[SWS\\_TS\\_00126\]](#page-83-3) [\[SWS\\_TS\\_00127\]](#page-83-4) [\[SWS\\_TS\\_00129\]](#page-83-5) [\[SWS\\_TS\\_00130\]](#page-85-0) [\[SWS\\_TS\\_00131\]](#page-83-6) [\[SWS\\_TS\\_00136\]](#page-30-9) [\[SWS\\_TS\\_00137\]](#page-30-10) [\[SWS\\_TS\\_00138\]](#page-30-11) [\[SWS\\_TS\\_00330\]](#page-73-1) [\[SWS\\_TS\\_00336\]](#page-78-2) [\[SWS\\_TS\\_00340\]](#page-56-2) [\[SWS\\_TS\\_00351\]](#page-61-1) [\[SWS\\_TS\\_00354\]](#page-85-1) [\[SWS\\_TS\\_00355\]](#page-85-2) [\[SWS\\_TS\\_00356\]](#page-86-0) [\[SWS\\_TS\\_00357\]](#page-86-1) [\[SWS\\_TS\\_00380\]](#page-67-1)

[\[SWS\\_TS\\_00078\]](#page-44-2) [\[SWS\\_TS\\_00132\]](#page-23-7) [\[SWS\\_TS\\_00195\]](#page-80-2) [\[SWS\\_TS\\_00326\]](#page-73-2) [\[SWS\\_TS\\_00333\]](#page-79-2) [\[SWS\\_TS\\_00338\]](#page-56-0) [\[SWS\\_TS\\_00345\]](#page-59-0) [\[SWS\\_TS\\_00346\]](#page-61-2) [\[SWS\\_TS\\_00378\]](#page-65-0) [\[SWS\\_TS\\_00411\]](#page-67-2)

[\[SWS\\_TS\\_00014\]](#page-28-4) [\[SWS\\_TS\\_00015\]](#page-28-8) [\[SWS\\_TS\\_00078\]](#page-44-2) [\[SWS\\_TS\\_00157\]](#page-23-8) [\[SWS\\_TS\\_00203\]](#page-23-9) [\[SWS\\_TS\\_00331\]](#page-77-2) [\[SWS\\_TS\\_00337\]](#page-55-1) [\[SWS\\_TS\\_00343\]](#page-60-1) [\[SWS\\_TS\\_00358\]](#page-70-1) [\[SWS\\_TS\\_00359\]](#page-70-2) [\[SWS\\_TS\\_00360\]](#page-70-3) [\[SWS\\_TS\\_00361\]](#page-76-0) [\[SWS\\_TS\\_00362\]](#page-76-1) [\[SWS\\_TS\\_00363\]](#page-76-2) [\[SWS\\_TS\\_00364\]](#page-54-3) [\[SWS\\_TS\\_00365\]](#page-55-2) [\[SWS\\_TS\\_00366\]](#page-55-3) [\[SWS\\_TS\\_00367\]](#page-65-1) [\[SWS\\_TS\\_00368\]](#page-66-1) [\[SWS\\_TS\\_00369\]](#page-65-2) [\[SWS\\_TS\\_00370\]](#page-59-1) [\[SWS\\_TS\\_00371\]](#page-60-2) [\[SWS\\_TS\\_00372\]](#page-59-2) [\[SWS\\_TS\\_00410\]](#page-66-2)

[\[SWS\\_TS\\_00031\]](#page-68-0) [\[SWS\\_TS\\_00065\]](#page-40-3) [\[SWS\\_TS\\_00066\]](#page-41-5) [\[SWS\\_TS\\_00072\]](#page-40-4) [\[SWS\\_TS\\_00085\]](#page-52-6) [\[SWS\\_TS\\_00090\]](#page-79-0) [\[SWS\\_TS\\_00099\]](#page-52-4) [\[SWS\\_TS\\_00100\]](#page-52-5) [\[SWS\\_TS\\_00101\]](#page-53-3) [\[SWS\\_TS\\_00102\]](#page-53-1) [\[SWS\\_TS\\_00104\]](#page-53-4) [\[SWS\\_TS\\_00105\]](#page-53-5) [\[SWS\\_TS\\_00106\]](#page-53-6) [\[SWS\\_TS\\_00107\]](#page-53-7) [\[SWS\\_TS\\_00108\]](#page-53-2) [\[SWS\\_TS\\_00110\]](#page-53-8) [\[SWS\\_TS\\_00112\]](#page-72-0) [\[SWS\\_TS\\_00113\]](#page-72-1) [\[SWS\\_TS\\_00115\]](#page-70-0) [\[SWS\\_TS\\_00128\]](#page-57-0) [\[SWS\\_TS\\_00133\]](#page-29-10) [\[SWS\\_TS\\_00134\]](#page-29-11) [\[SWS\\_TS\\_00153\]](#page-62-1) [\[SWS\\_TS\\_00327\]](#page-73-0)

[\[SWS\\_TS\\_00412\]](#page-71-2)

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

**Requirement Description Satisfied by**

Synchronization shall support damping offset correction

Synchronization shall provide interfaces to query the synchronization status

Synchronization shall support

Synchronization shall offer interfaces able to handle std::chrono data types.

Synchronization shall provide to the customers a specific API per type of Time Base Resource

— AUTOSAR CONFIDENTIAL —

<span id="page-19-4"></span>**[RS\_TS\_00019]** The Implementation of Time

<span id="page-19-0"></span>**[RS\_TS\_00021]** The Implementation of Time

<span id="page-19-1"></span>**[RS\_TS\_00022]** The Implementation of Time

<span id="page-19-2"></span>**[RS\_TS\_00023]** The Implementation of Time

<span id="page-19-3"></span>**[RS\_TS\_00026]** The Implementation of Time

20 of 97

custom clocks

Platform

[\[SWS\\_TS\\_0094\]](#page-77-0)

[\[SWS\\_TS\\_0094\]](#page-77-0)

[\[SWS\\_TS\\_14174\]](#page-52-7)

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_TS\\_00328\]](#page-75-2) [\[SWS\\_TS\\_00329\]](#page-72-3) [\[SWS\\_TS\\_00339\]](#page-57-2) [\[SWS\\_TS\\_00342\]](#page-74-1) [\[SWS\\_TS\\_00344\]](#page-55-0) [\[SWS\\_TS\\_00347\]](#page-62-2) [\[SWS\\_TS\\_00348\]](#page-63-0) [\[SWS\\_TS\\_00349\]](#page-62-3) [\[SWS\\_TS\\_00353\]](#page-63-1) [\[SWS\\_TS\\_00394\]](#page-27-5) [\[SWS\\_TS\\_00395\]](#page-27-6) [\[SWS\\_TS\\_00396\]](#page-27-7) [\[SWS\\_TS\\_00397\]](#page-27-8) [\[SWS\\_TS\\_00398\]](#page-27-9) [\[SWS\\_TS\\_00399\]](#page-27-10) [\[SWS\\_TS\\_00413\]](#page-57-3)

[\[SWS\\_TS\\_00008\]](#page-28-9) [\[SWS\\_TS\\_00009\]](#page-28-10) [\[SWS\\_TS\\_00104\]](#page-53-4) [\[SWS\\_TS\\_00105\]](#page-53-5) [\[SWS\\_TS\\_00106\]](#page-53-6) [\[SWS\\_TS\\_00107\]](#page-53-7) [\[SWS\\_TS\\_00112\]](#page-72-0) [\[SWS\\_TS\\_00113\]](#page-72-1) [\[SWS\\_TS\\_00115\]](#page-70-0) [\[SWS\\_TS\\_00132\]](#page-23-7) [\[SWS\\_TS\\_00133\]](#page-29-10) [\[SWS\\_TS\\_00151\]](#page-74-0) [\[SWS\\_TS\\_00152\]](#page-75-1) [\[SWS\\_TS\\_00154\]](#page-62-0) [\[SWS\\_TS\\_00326\]](#page-73-2) [\[SWS\\_TS\\_00328\]](#page-75-2) [\[SWS\\_TS\\_00329\]](#page-72-3) [\[SWS\\_TS\\_00342\]](#page-74-1) [\[SWS\\_TS\\_00346\]](#page-61-2) [\[SWS\\_TS\\_00348\]](#page-63-0) [\[SWS\\_TS\\_00349\]](#page-62-3) [\[SWS\\_TS\\_00353\]](#page-63-1) [\[SWS\\_TS\\_00385\]](#page-59-3) [\[SWS\\_TS\\_00386\]](#page-69-2) [\[SWS\\_TS\\_00419\]](#page-80-3) [\[SWS\\_TS\\_00421\]](#page-81-1) [\[SWS\\_TS\\_00423\]](#page-80-4) [\[SWS\\_TS\\_00429\]](#page-64-1)

[\[SWS\\_TS\\_00008\]](#page-28-9) [\[SWS\\_TS\\_00009\]](#page-28-10) [\[SWS\\_TS\\_00091\]](#page-69-1) [\[SWS\\_TS\\_00092\]](#page-80-1) [\[SWS\\_TS\\_00132\]](#page-23-7) [\[SWS\\_TS\\_00134\]](#page-29-11) [\[SWS\\_TS\\_00333\]](#page-79-2) [\[SWS\\_TS\\_00382\]](#page-64-2) [\[SWS\\_TS\\_00383\]](#page-76-3) [\[SWS\\_TS\\_00411\]](#page-67-2) [\[SWS\\_TS\\_00418\]](#page-68-2) [\[SWS\\_TS\\_00420\]](#page-82-1) [\[SWS\\_TS\\_00422\]](#page-81-2) [\[SWS\\_TS\\_00428\]](#page-81-3)

[\[SWS\\_TS\\_00414\]](#page-44-3) [\[SWS\\_TS\\_00415\]](#page-45-1) [\[SWS\\_TS\\_00416\]](#page-48-1) [\[SWS\\_TS\\_00417\]](#page-50-1) [\[SWS\\_TS\\_00418\]](#page-68-2) [\[SWS\\_TS\\_00419\]](#page-80-3) [\[SWS\\_TS\\_00420\]](#page-82-1) [\[SWS\\_TS\\_00421\]](#page-81-1) [\[SWS\\_TS\\_00422\]](#page-81-2) [\[SWS\\_TS\\_00423\]](#page-80-4) [\[SWS\\_TS\\_00424\]](#page-39-0) [\[SWS\\_TS\\_00425\]](#page-39-1) [\[SWS\\_TS\\_00426\]](#page-39-2) [\[SWS\\_TS\\_00427\]](#page-39-3) [\[SWS\\_TS\\_00428\]](#page-81-3) [\[SWS\\_TS\\_00429\]](#page-64-1) [\[SWS\\_TS\\_14140\]](#page-44-4) [\[SWS\\_TS\\_14141\]](#page-45-2) [\[SWS\\_TS\\_14142\]](#page-45-3) [\[SWS\\_TS\\_14150\]](#page-46-0) [\[SWS\\_TS\\_14151\]](#page-46-1) [\[SWS\\_TS\\_14152\]](#page-46-2) [\[SWS\\_TS\\_14153\]](#page-46-3) [\[SWS\\_TS\\_14154\]](#page-47-0) [\[SWS\\_TS\\_14155\]](#page-47-1) [\[SWS\\_TS\\_14156\]](#page-47-2) [\[SWS\\_TS\\_14160\]](#page-48-2) [\[SWS\\_TS\\_14161\]](#page-48-3) [\[SWS\\_TS\\_14162\]](#page-48-4) [\[SWS\\_TS\\_14163\]](#page-49-0) [\[SWS\\_TS\\_14164\]](#page-49-1) [\[SWS\\_TS\\_14165\]](#page-49-2) [\[SWS\\_TS\\_14166\]](#page-50-2) [\[SWS\\_TS\\_14167\]](#page-50-3) [\[SWS\\_TS\\_14170\]](#page-50-4) [\[SWS\\_TS\\_14171\]](#page-51-0) [\[SWS\\_TS\\_14172\]](#page-51-1) [\[SWS\\_TS\\_14173\]](#page-51-2)

**Requirement Description Satisfied by**

Synchronization implementation shall allow the implementation to behave as a (vehicle wide) Time

Synchronization implementation shall allow the implementation to

Synchronization shall provide measurement data to the

behave as a Time Slave

<span id="page-20-0"></span>**[RS\_TS\_00029]** The configuration of the Time

Master

<span id="page-20-1"></span>**[RS\_TS\_00030]** The configuration of the Time

<span id="page-20-2"></span>**[RS\_TS\_00034]** The Implementation of Time

21 of 97

application

Platform

<span id="page-21-0"></span>**7 Functional specification**

• Construction Behavior (Initialization)

• Startup Behavior

• Shutdown Behavior

• Normal Operation

• Error Classification

<span id="page-21-1"></span>**7.1 General Overview of TS**

• StbM of the Classic Platform

• The Time posix interface [\[8\]](#page-13-10)

API and their equivalent interface in StbM.

*Time Synchronization API - AP StbM - CP*

now StbM\_GetCurrentTime calculateTimeDiff StbM\_GetCurrentTimeDiff setTime StbM\_SetGlobalTime updateTime StbM\_UpdateGlobalTime

setUserData StbM\_SetUserData setOffset StbM\_SetOffset getOffset StbM\_GetOffset

• Error Handling

• Version Check

std::chrono like flavor.

22 of 97

The functional behavior is described under the following specific contexts:

For the Adaptive Platform, three different technologies were considered to fulfill such

After an analysis of the interfaces of these modules and the Time Synchronization features they cover, the motivation is to design a Time Synchronization API that provides a functionality wrapped around the StbM module of the Classic Platform, but with a

The following table shows the interfaces provided to the Application by means of this

5

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Time Synchronization requirements. These technologies were:

• Library chrono - either std::chrono (C++11) or boost::chrono [\[7\]](#page-13-9)

Platform

StbM\_GetTimeBaseUpdateCounter

StbM\_GetTimeLeap

StbM\_GetMasterConfig

4

**Table 7.1: Interface comparison between TS and STBM**

The TS design offers five different Time Base interfaces to the Application. Each Time Base interface is corresponding to a particular Time Base type. Time Base types can

The TS design provides the Application with a specific set of interfaces, according to the type of TBR. In this way, each type of TBR offers specific functionality that is not offered by other TBRs or -where applies- it overrides certain functionality according to

getRateDeviation StbM\_GetRateDeviation setRateCorrection StbM\_SetRateCorrection

getTimeBaseStatus StbM\_GetTimeBaseStatus

Time Synchronization functionality is offered via the different TBRs.

specific needs or requirements to be fulfilled by the given type of TBR.

Every Time Base has to provide a minimum set of functionality, as listed below:

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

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

<span id="page-22-0"></span>**7.1.1 Base functionality of every Time Base**

• offer possibility to obtain the current clock value

• providing its own type information

• creating a snapshot of its parameters

be any of the following - as explained in [chapter](#page-5-0) [1:](#page-5-0)

class)

flags

23 of 97

Status class)

Platform

This chapter briefly describes these functionalities. Details on how to use and the exact

<span id="page-23-6"></span>**[SWS\_TS\_00005]**{DRAFT} dEvery Time Base Resource present in the system shall be able to generate a Status object to be passed to the application that requests it. (i.e.

This TimeBaseStatus is a snapshot of all the information of a Time Base Resource it is related to, like status flags, amount of times the TBR has been updated, time leap information (possibly generated during the last synchronization of the Time Base

**[SWS\_TS\_00201]**{DRAFT} dApplications shall be a able to query for StatusFlags via the TimeBaseStatus. A list of possible status flags can be found in section [7.1.1.1.](#page-23-0)c

**[SWS\_TS\_00144]**{DRAFT} dIn addition, the application shall be able to retrieve user defined data through the TimeBaseStatus. UserData is additional clock information, that is not standardized and can therefore be used to handle vendor/OEM specific

<span id="page-23-7"></span>**[SWS\_TS\_00132]**{DRAFT} dApplications might be interested in querying for the TBR's type. Therefore each TBR shall provide the possible to obtain the TB type

Applications will have different thresholds for acceptable time drift values. Hence there

**[SWS\_TS\_00202]**{DRAFT} dIt shall be possible to obtain, if already calculated, the

Reading the clock's time value is very likely the most commonly performed operation

**[SWS\_TS\_00157]**{DRAFT} dIt shall not be possible to mix time points from different

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

rate deviation of a given TBR against the time source it is synchronized to.c*()*

<span id="page-23-9"></span>TBs. Ergo time points need to be specific to one TB.c*[\(RS\\_TS\\_00023\)](#page-19-2)*

information.c*[\(RS\\_TS\\_00029,](#page-20-0) [RS\\_TS\\_00030,](#page-20-1) [RS\\_TS\\_00022\)](#page-19-1)*

needs to be a way, how applications can access this information.

behavior of these core methods are given in chapter [8.](#page-41-0)

TimeBaseStatus object).c*[\(RS\\_TS\\_00021\)](#page-19-0)*

<span id="page-23-0"></span>**7.1.1.1 Time Base Status**

<span id="page-23-5"></span>Resource), etc.

<span id="page-23-4"></span>*[\(RS\\_TS\\_00016\)](#page-18-0)*

data.c*[\(RS\\_TS\\_00014\)](#page-18-1)*

<span id="page-23-1"></span>**7.1.1.2 Time Base Type**

<span id="page-23-2"></span>**7.1.1.3 Rate Deviation**

<span id="page-23-3"></span>**7.1.1.4 Clock Time Value**

24 of 97

<span id="page-23-8"></span>by the applications interacting with TS.

Platform

**[SWS\_TS\_00203]**{DRAFT} dTo ensure type safe handling of time values, they shall

More detailed information on how this is implemented is given in the further chapters

Time Synchronization defines a set of status flags that are used to express specific status conditions of a TBR. Status flags can be queried by an application through a

• Time Out: Indicates whether a synchronization of a time base to its correspond-

• Synchronized: Indicates if the time base of the corresponding TBR has been

• Synchronized To Gateway: Indicates if the corresponding TBR updates are

• Time Leap to Future: Indicates if there has been a jump in time to the future.

• Has Daylight Saving: Indicates if a time base, respectively the correspond-

• Daylight Saving is Active: Indicates if the DLS is already considered in

Time Synchronization mechanisms and protocols (i.e. [\[9\]](#page-13-11) are out of the Scope of this

This chapter describes the necessary initializations, which are performed by the entity that has control over the Time Base Resources, in order to prepare the TS module for normal operation. After its initialization, the module is expected to provide all synchro-

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

• Time Leap to Past: Indicates if there has been a jump in time to the past.

successfully synchronized at least once against its time source.

based on a Time Gateway below the Global Time Master.

the time base provided by the corresponding TBR.

document, for protocol specification please refer to the PRS (see [\[1\]](#page-13-3)).

be provided as std::chrono structures.c*[\(RS\\_TS\\_00023\)](#page-19-2)*

and in chapter [8.](#page-41-0)

TimeBaseStatus.

<span id="page-24-0"></span>**7.1.2 Status Flags of TBRs**

ing TBR is lost or delayed.

ing TBR, makes use of DLS.

<span id="page-24-2"></span>**7.2 Startup behavior**

25 of 97

nized time services to the applications.

<span id="page-24-1"></span>**7.1.3 Time Synchronization and Protocols**

Platform

When the system starts up, the TBRs have to be set to known default values so that

**[SWS\_TS\_00006]**{DRAFT} dThe clock of a Time Base and of a Time Base Resource

**[SWS\_TS\_00007]**{DRAFT} dCharacteristics of Time Base Resources shall be initial-

<span id="page-25-5"></span>**[SWS\_TS\_00135]**{DRAFT} dA clock shall return the default value plus the elapsed

A Global Time network consists of a Time Master and at least one Time Slave. For each Time Domain, the Time Master is distributing the Global Time Base to the connected Time Slaves via Time Synchronization messages. The Time Slave corrects the received Global Time Base taking into account the Time Stamp at the transmitter side

The local time of a Slave Time Base will be maintained autonomously and updated

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

whenever a new time value is received from its associated Master Time Base.

<span id="page-25-6"></span>shall be initialized with a configurable value.c*[\(RS\\_TS\\_00003\)](#page-17-1)*

• Active Status Flags shall be invalidated.

• Time Leap information shall be reset.

• The User Data is to be deleted.

<span id="page-25-1"></span>**7.3 Shutdown behavior**

<span id="page-25-2"></span>**7.4 Normal Operation**

and the own generated receiver Time Stamp.

<span id="page-25-3"></span>**7.4.1 Introduction**

26 of 97

• Clock Update Counter shall be set to zero.

• Its clock shall be set to the specified default value.

This is to be defined in future releases of this specification.

local time, until it is configured for the first time.c*[\(RS\\_TS\\_00004\)](#page-17-3)*

<span id="page-25-0"></span>**7.2.1 Default values**

ized as follows:

c*[\(RS\\_TS\\_00009\)](#page-17-2)*

<span id="page-25-4"></span>their behavior is well defined.

Platform

**Figure 7.1: Global Time Base Distribution.**

From the Time Domain point of view, Time Bases are classified in Synchronized, Offset

As already mentioned, TBRs are configured previously to a build. This means that it is not possible to dynamically add new clock types to an already compiled Adaptive Application. It is also not possible to change from one clock type to another one without recompiling, but it is possible to change the underlying resource of a clock during runtime. If there are for instance two Slave Time Bases defined in an Adaptive Application, it is not possible to add a third one without recompiling. But these two Slave Time Bases can be configured to represent any Slave TBR in the system during

The number of Synchronized Time Bases and Offset Time Bases is not limited by the TS functionality, but by the functional needs of the system to be fulfilled (i.e. the TS does not define a limit of Offset/Synchronized Time Bases identifiers in the system).

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

runtime. During compile time the location of the TBRs don't have to be known.

The TBRs present in the system are specified in a pre-built configuration.

<span id="page-26-0"></span>**7.4.1.1 Time Base Manifestations**

<span id="page-26-1"></span>**7.4.1.2 Configuration of Time Base Resources**

and Pure Local Time Bases.

27 of 97

Platform

This pre-built configuration also contains the TBR type and in case of Offset Time Base

The Application gets access to the modeled TBRs in the system by means of a find

**[SWS\_TS\_00394]**{DRAFT} dTS shall create a *SynchMasterTBR* for each modeled *PortPrototype*, typed by a *TimeSynchronizationMasterInterface*, which has the attribute

**[SWS\_TS\_00395]**{DRAFT} dTS shall create an *OffsetMasterTBR* for each modeled *PortPrototype*, typed by a *TimeSynchronizationMasterInterface*, which has the attribute

<span id="page-27-7"></span>**[SWS\_TS\_00396]**{DRAFT} dTS shall create a *SynchSlaveTBR* for each modeled *PortPrototype*, typed by a *TimeSynchronizationSlaveInterface*, which has the attribute

**[SWS\_TS\_00397]**{DRAFT} dTS shall create an *OffsetSlaveTBR* for each modeled *PortPrototype*, typed by a *TimeSynchronizationSlaveInterface*, which has the attribute

**[SWS\_TS\_00398]**{DRAFT} dTS shall create a *PureLocalTBR* for each modeled *Port-*

**[SWS\_TS\_00399]**{DRAFT} dTBRs shall be identified at run-time by the *shortName* path of the *PortPrototype*, passed as *InstanceSpecifier* to the *FindResource* method.c

A TBR can act as a Global Time Master, in which case it is the system wide origin for

In the role of a Time Slave, the TBR updates its internally-maintained local time to a value of a Global Time Base, which is provided by the corresponding TSP module.

The Synchronized TBRs maintain their local time autonomously, regardless if they have

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

a given time value that is then distributed via the network to the Time Slaves.

<span id="page-27-10"></span>*Prototype*, typed by a *TimeSynchronizationPureLocalInterface*.c*[\(RS\\_TS\\_00026\)](#page-19-3)*

types, it specifies the Synchronized Time Base Resource they are based on.

<span id="page-27-6"></span>*timeBaseKind* set to *synchronized*.c*[\(RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-27-8"></span>*timeBaseKind* set to *synchronized*.c*[\(RS\\_TS\\_00026\)](#page-19-3)*

*timeBaseKind* set to *offset*.c*[\(RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-27-9"></span>*timeBaseKind* set to *offset*.c*[\(RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-27-0"></span>**7.4.2 Roles of the Time Base Resources**

<span id="page-27-3"></span>**7.4.3 Synchronized Time Base Resources**

<span id="page-27-4"></span>already received a Global Time Base value or not.

<span id="page-27-1"></span>**7.4.2.1 Global Time Master**

<span id="page-27-2"></span>**7.4.2.2 Time Slave**

28 of 97

<span id="page-27-5"></span>resources mechanism.

*[\(RS\\_TS\\_00026\)](#page-19-3)*

Platform

**[SWS\_TS\_00012]**{DRAFT} dSynchronized TBRs have to set their synchronization flag on reception of a Global Time Base value and adopt their local time value accordingly.c

**[SWS\_TS\_00009]**{DRAFT} dA Synchronized Time Base can be referenced by multi-

<span id="page-28-5"></span>**[SWS\_TS\_00013]**{DRAFT} dA valid request to update or set the time value of a Synchronized Master TBR shall result in an updated local time of the corresponding Time

<span id="page-28-4"></span>**[SWS\_TS\_00014]**{DRAFT} dTime values of a Synchronized TBR shall be returned to the requester by means of a data type compatible to std::chrono.c*[\(RS\\_TS\\_00005,](#page-17-4)*

Master and slave clocks, although they are synchronized, will always have a time drift. In order to avoid them drifting apart over time, there is the need of periodic resynchronizations. The more alike the master and slave-reference clock are, the longer the time between re-syncs can be, before the time drift reaches a critical level. Some applications might be interested in this adjustment that is made to the mimicked clocks when

**[SWS\_TS\_00015]**{DRAFT} dLatest adjustments to the local clock value shall be re-

<span id="page-28-9"></span>A common requirement with regards to the existence of Offset Time Bases is that **[SWS\_TS\_00008]**{DRAFT} dAn Offset Time Base shall depend only on one Synchro-

<span id="page-28-7"></span>**[SWS\_TS\_00016]**{DRAFT} dThe offset duration value of an Offset Time Base shall

**[SWS\_TS\_00017]**{DRAFT} dIt shall be possible to query for the offset time value of

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

turned as duration via a data type compatible to std::chrono.c*[\(RS\\_TS\\_00023\)](#page-19-2)*

ple Offset Time Bases.c*[\(RS\\_TS\\_00029,](#page-20-0) [RS\\_TS\\_00030\)](#page-20-1)*

<span id="page-28-0"></span>**7.4.3.1 Synchronized Master Time Base**

<span id="page-28-1"></span>**7.4.3.2 Synchronized Slave Time Base**

<span id="page-28-8"></span>they are re-synced with the foreign master clock.

nized Time Base.c*[\(RS\\_TS\\_00029,](#page-20-0) [RS\\_TS\\_00030\)](#page-20-1)*

<span id="page-28-6"></span>be adjustable through an interface.c*[\(RS\\_TS\\_00013\)](#page-18-3)*

an Offset Time Base through an interface.c*[\(RS\\_TS\\_00012\)](#page-18-4)*

<span id="page-28-2"></span>**7.4.4 Offset Time Base Resources**

<span id="page-28-3"></span>**7.4.4.1 Offset Master Time Base**

29 of 97

<span id="page-28-10"></span>*[\(RS\\_TS\\_00009\)](#page-17-2)*

Base.c*[\(RS\\_TS\\_00010\)](#page-18-2)*

*[RS\\_TS\\_00023\)](#page-19-2)*

Platform

The offset duration of an Offset Time Base is automatically calculated when the clock value is set using a time point. Therefore it is required that the underlying Synchronized

**[SWS\_TS\_00018]**{DRAFT} dAn update of the clock value of an Offset Time Base shall only be possible, if the synchronization flag of the underlying TBR has been set. An

<span id="page-29-4"></span>**[SWS\_TS\_00019]**{DRAFT} dIf all preconditions for an update of an Offset Time Base are met, the TBR shall calculate the offset duration by obtaining the actual Time Base value of the underlying Synchronized TBR and subtract that from the time point which is passed as parameter. The result of this calculation shall be used to maintain the

**[SWS\_TS\_00021]**{DRAFT} dIf the Application needs to store additional data along with the time value, it shall be able to do so by setting this user defined data via an

**[SWS\_TS\_00133]**{DRAFT} dFor every Offset Time Base it shall be possible to access

<span id="page-29-3"></span>**[SWS\_TS\_00022]**{DRAFT} dThe time value of an Offset Slave Time Base is calculated by adding the offset duration to the clock value of the underlying Synchronized

<span id="page-29-11"></span>**[SWS\_TS\_00134]**{DRAFT} dFor every Offset Time Base it shall be possible to access

<span id="page-29-2"></span>**[SWS\_TS\_00023]**{DRAFT} dA Pure Local TBR shall maintain its Time Base au-

**[SWS\_TS\_00324]**{DRAFT} dUntil the clock was set for the first time, a Pure Local

<span id="page-29-5"></span>**[SWS\_TS\_00024]**{DRAFT} dOnce the Pure Local TBR has been updated with a new

A Pure Local TB, as the name implies, is not synced to any foreign master clock and therefore most of the status flags that are meaningful for other TBRs can be disre-

**[SWS\_TS\_00025]**{DRAFT} dFor Pure Local TBRs all status flags other than the syn-

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

TBR will return the time since the creation of the resource.c*[\(RS\\_TS\\_00009\)](#page-17-2)*

Time Base value, its synchronization status flag shall be set.c*[\(RS\\_TS\\_00009\)](#page-17-2)*

exception shall be raised, if this is not the case.c*[\(RS\\_TS\\_00010\)](#page-18-2)*

the underlying Synchronized TBR.c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00029\)](#page-20-0)*

the underlying Synchronized TBR.c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00030\)](#page-20-1)*

<span id="page-29-8"></span>TBR is already initialized.

<span id="page-29-10"></span>interface.c*[\(RS\\_TS\\_00015\)](#page-18-5)*

TBR.c*[\(RS\\_TS\\_00005\)](#page-17-4)*

<span id="page-29-0"></span>**7.4.4.2 Offset Slave Time Base**

<span id="page-29-1"></span>**7.4.4.3 Pure Local Time Base**

<span id="page-29-7"></span>tonomously.c*[\(RS\\_TS\\_00002\)](#page-17-6)*

chronization flag are ignored.c*[\(RS\\_TS\\_00009\)](#page-17-2)*

<span id="page-29-6"></span>garded.

30 of 97

<span id="page-29-9"></span>internal clock of the TBR.c*[\(RS\\_TS\\_00007\)](#page-17-5)*

Platform

A clock is not only characterized by its time value, but also by its status flags and user

**[SWS\_TS\_00136]**{DRAFT} dFor any type of TBR it shall be possible to obtain a snapshot of the Time Base Status, containing the current clock time, the status flags and

<span id="page-30-10"></span>**[SWS\_TS\_00137]**{DRAFT} dFor Offset TBRs the Time Base Status shall additionally contain a snapshot of the data of the underlying Synchronized TBR with the same

**[SWS\_TS\_00138]**{DRAFT} dTime Base Statuses for Synchronized TBRs have the same interface as the ones for Offset TBRs. Since the former is not linked to another TBR, its Time Base Status shall return a copy of itself instead of a snapshot of the

Slave Time Bases locally reproduce foreign clocks and will therefore return the time since their creation prior to being synced for the first time. During the incomplete initialization phase it makes no sense to check for time leaps. Threshold monitoring

**[SWS\_TS\_00139]**{DRAFT} dMonitoring of time leaps to the future shall only be enabled, if a Time Leap Future Threshold other than zero was specified and the synchro-

**[SWS\_TS\_00140]**{DRAFT} dMonitoring of time leaps to the past shall only be enabled, if a Time Leap Past Threshold other than zero was specified and the synchro-

<span id="page-30-8"></span>**[SWS\_TS\_00141]**{DRAFT} dA check for time leaps shall be performed on every successful synchronization with the master clock, but only after the clock has been syn-

<span id="page-30-2"></span>**[SWS\_TS\_00027]**{DRAFT} dIf the adjustment made by the resynchronization exceeded the specified threshold values, the corresponding Time Leap Flags shall be

**[SWS\_TS\_00028]**{DRAFT} dActive Time Leap Status flags shall be revoked, if a defined consecutive number of synchronizations were all below the Time Leap Future

<span id="page-30-4"></span>**[SWS\_TS\_00030]**{DRAFT} dEach Slave TSP shall monitor for a synchronization time out by measuring the time since that last update and a specified timeout duration.c

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-30-6"></span>shall be deactivated until the first successful synchronization.

<span id="page-30-7"></span>nization flag of the TBR is already set.c*[\(RS\\_TS\\_00009\)](#page-17-2)*

nization flag of the TBR is already set.c*[\(RS\\_TS\\_00009\)](#page-17-2)*

<span id="page-30-9"></span>data. Hence it is mandatory to evaluate them in the same context, in a snapshot.

<span id="page-30-0"></span>**7.4.5 Synchronization State**

the user data.c*[\(RS\\_TS\\_00021\)](#page-19-0)*

<span id="page-30-11"></span>creation time.c*[\(RS\\_TS\\_00021\)](#page-19-0)*

underlying TBR.c*[\(RS\\_TS\\_00021\)](#page-19-0)*

chronized once.c*[\(RS\\_TS\\_00009\)](#page-17-2)*

and Past Thresholds.c*[\(RS\\_TS\\_00009\)](#page-17-2)*

<span id="page-30-3"></span>set.c*[\(RS\\_TS\\_00009\)](#page-17-2)*

<span id="page-30-5"></span>*[\(RS\\_TS\\_00009\)](#page-17-2)*

31 of 97

<span id="page-30-1"></span>**7.4.5.1 Slave Time Bases**

Platform

**[SWS\_TS\_00032]**{DRAFT} dThe TBR shall set the Timeout Flag, if it detected a syn-

**[SWS\_TS\_00011]**{DRAFT} dIf a synchronization loss timeout takes place and the TBR in question is updated against a Time Gateway, the TBR shall indicate this by

<span id="page-31-4"></span>**[SWS\_TS\_00033]**{DRAFT} dThe Timeout status flag shall be cleared on a successful

**[SWS\_TS\_00020]**{DRAFT} dThe Synchronized to Gateway status flag shall be set on every successful synchronization of the Time Base, if such update is done against a

<span id="page-31-5"></span>**[SWS\_TS\_00034]**{DRAFT} dIf the Time Base of a Time Slave is updated, the Syn-

All TSP Modules are working independently of the TS regarding the handling of the bus-specific Time Synchronization protocol (i.e. autonomous transmission of Timesync

Time information is passed from a TSP to the TBR. Implementation details as well as the interaction of such a TSP with the TBR are outside of the scope of this specifica-

Nevertheless, it might be necessary, that the TBRs provide an interface, based on an updateCounter, to allow the TSP Binding Entity to detect if a TBR has been updated or not and thus may perform an immediate transmission of Timesync messages in

**[SWS\_TS\_00035]**{DRAFT} dThe updateCounter of a TBR shall have the value range

<span id="page-31-7"></span>**[SWS\_TS\_00036]**{DRAFT} dOn a valid invocation of SetTime(), or a valid update of the Time Base, the TBR shall increment its updateCounter by 1. At 255 it shall wrap

User Data is part of each Time Base. User Data is set by the Global Time Master of

User Data can be used to characterize the Time Base, e.g., regarding the quality of the

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

each Time Base and distributed as part of the Timesync messages.

underlying clock source or regarding the progress of time.

<span id="page-31-2"></span>chronization loss with the master.c*[\(RS\\_TS\\_00009\)](#page-17-2)*

chronization status flag shall be set.c*[\(RS\\_TS\\_00009\)](#page-17-2)*

<span id="page-31-3"></span>update of the Time Base.c*[\(RS\\_TS\\_00009\)](#page-17-2)*

<span id="page-31-0"></span>**7.4.6 Immediate Time Synchronization**

tion(, for protocol specification please refer to [\[1\]](#page-13-3)).

<span id="page-31-6"></span>order to speed up re-synchronization.

around to 0.c*[\(RS\\_TS\\_00009\)](#page-17-2)*

<span id="page-31-1"></span>**7.4.7 User Data**

32 of 97

0 to 255.c*[\(RS\\_TS\\_00009,](#page-17-2) [RS\\_TS\\_00021\)](#page-19-0)*

messages on the bus).

setting the Synchronized to Gateway status flag.c*[\(RS\\_TS\\_00009\)](#page-17-2)*

Time Gateway and it should be cleared otherwise.c*[\(RS\\_TS\\_00009\)](#page-17-2)*

Note: Once the Synchronization status flag is set, it will never be cleared.

Platform

User Data consists of a vector of bytes. Due to the frame format of various Timesync messages it might not be possible to transmit the complete vector on every bus system. It is the responsibility of the system designer to use only those User Data bytes in the

TS provides the ability for Time Slaves to perform Rate and Offset Correction of the

For Global Time Masters, the TS provides the ability to perform Rate Correction of their

Rate Correction detects and eliminates rate deviations of local instances of Time Bases and of Offset Time Bases. Rate Correction determines the rate deviation in the scope of a measurement. This rate deviation is used as correction factor which the TBR uses

**[SWS\_TS\_00037]**{DRAFT} dThe TBR shall not perform Rate Correction if the measurement duration parameter 'RateDevMeasurementDuration' is *false*.c*[\(RS\\_TS\\_-](#page-17-6)*

**[SWS\_TS\_00038]**{DRAFT} dFor Rate Correction measurements, the TBR shall evaluate state changes of the kTimeLeapFuture and the kTimeLeapPast status flags during measurements. The TBR shall discard the measurement if any of these flags

<span id="page-32-2"></span>**[SWS\_TS\_00029]**{DRAFT} dFor Rate Correction measurements, the TBR shall evaluate state changes of the kSyncToGateway flag during measurements. The TBR shall discard the measurement if the state of this flag changes.c*[\(RS\\_TS\\_00002,](#page-17-6) [RS\\_TS\\_-](#page-18-6)*

**[SWS\_TS\_00039]**{DRAFT} dFor Rate Correction measurements, the TBR shall evaluate state changes of the kTimeOut status flag during measurements. The TBR shall discard the measurement if the flag state changes.c*[\(RS\\_TS\\_00002,](#page-17-6) [RS\\_TS\\_00018\)](#page-18-6)*

<span id="page-32-6"></span>**[SWS\_TS\_00040]**{DRAFT} dFor Rate Correction measurements, the TBR shall evaluate the kTimeLeapFuture and the kTimeLeapPast status flags during the start of a measurement. The TBR shall not start a Rate Correction measurement when any of

**[SWS\_TS\_00041]**{DRAFT} dThe TBR shall perform Rate Correction measurements

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-32-3"></span>to correct the Time Base's time whenever it is read (e.g. in the scope of now()).

vector that can be distributed inside the vehicle network.

Synchronized TBR and Rate Correction of an Offset Time Base.

Time correction can be configured individually for each Time Base.

<span id="page-32-1"></span>**7.4.8.1 Rate Correction for Time Slaves**

<span id="page-32-4"></span>*[00002,](#page-17-6) [RS\\_TS\\_00007,](#page-17-5) [RS\\_TS\\_00018\)](#page-18-6)*

state changes.c*[\(RS\\_TS\\_00002,](#page-17-6) [RS\\_TS\\_00018\)](#page-18-6)*

<span id="page-32-7"></span>these status flags are set.c*[\(RS\\_TS\\_00002,](#page-17-6) [RS\\_TS\\_00018\)](#page-18-6)*

<span id="page-32-8"></span>to determine its rate deviation.c*[\(RS\\_TS\\_00002,](#page-17-6) [RS\\_TS\\_00018\)](#page-18-6)*

<span id="page-32-0"></span>**7.4.8 Time Correction**

Time Base(s).

<span id="page-32-5"></span>*[00018\)](#page-18-6)*

33 of 97

Platform

**[SWS\_TS\_00042]**{DRAFT} dThe TBR shall perform Rate Correction measurements continuously. The end of a measurement marks the start of the next measurement.

The start and end of measurements is always triggered by (and aligned to) the reception of time values for Synchronized or Offset Time Bases.c*[\(RS\\_TS\\_00002,](#page-17-6) [RS\\_TS\\_-](#page-17-5)*

**Figure 7.2: Visualization of two parallel measurements.**

<span id="page-33-0"></span>**[SWS\_TS\_00043]**{DRAFT} dDuring runtime, the Synchronized TBR shall determine the timespan of a Rate Correction measurement on the basis of its own clock.c*[\(RS\\_-](#page-18-6)*

**[SWS\_TS\_00142]**{DRAFT} dDuring runtime, the Offset TBR shall determine the timespan of a Rate Correction measurement on the basis of its associated Synchro-

<span id="page-33-1"></span>**[SWS\_TS\_00044]**{DRAFT} dThe TBR shall perform as many simultaneous Rate Correction measurements as configured by the parameter 'RateCorrectionsPerMeasure-

**[SWS\_TS\_00045]**{DRAFT} dSimultaneous Rate Correction measurements shall be started with a defined offset (ton) to yield Rate Corrections evenly distributed over the measurement duration. The value will be calculated according to the following formula: to<sup>n</sup> = n \* (rateDevMeasurementDuration / RateCorrectionPerMeasurementDuration) (where 'n' is the zero-based index of the current measure-

<span id="page-33-3"></span>**[SWS\_TS\_00046]**{DRAFT} dAt the start of a Rate Correction measurement, the Synchronized TBR shall take the following time-snapshots in the scope of TSP:c*[\(RS\\_TS\\_-](#page-18-6)*

• TVStart - Current time of the Virtual Local Time of the associated Time Base.

<span id="page-33-4"></span>**[SWS\_TS\_00047]**{DRAFT} dAt the start of a Rate correction measurement, the Offset TBR, shall take the following time-snapshots in the scope of TSP:c*[\(RS\\_TS\\_00018\)](#page-18-6)*

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

• TGStart - Current time of the global Time Base Time Master

*[00007,](#page-17-5) [RS\\_TS\\_00018,](#page-18-6) [RS\\_TS\\_00019\)](#page-19-4)*

nized TBR's clock.c*[\(RS\\_TS\\_00018\)](#page-18-6)*

<span id="page-33-2"></span>mentDuration'.c*[\(RS\\_TS\\_00018\)](#page-18-6)*

ment)c*[\(RS\\_TS\\_00018,](#page-18-6) [RS\\_TS\\_00019\)](#page-19-4)*

<span id="page-33-5"></span>*[TS\\_00018\)](#page-18-6)*

*[00018\)](#page-18-6)*

34 of 97

Platform

• TSStart - Current corrected time provided by the local instance of the associated

• TOStart - Current Offset of the Offset Time Base given as function parameter.

<span id="page-34-1"></span>**[SWS\_TS\_00048]**{DRAFT} dAt the end of the Rate Correction measurement, the Synchronized TBR shall take the following time-snapshots in the scope TSP:c*[\(RS\\_TS\\_-](#page-18-6)*

• TVStop - Current time of the Virtual Local Time of the associated Time Base.

<span id="page-34-2"></span>**[SWS\_TS\_00049]**{DRAFT} dAt the end of the Rate Correction measurement, the Offset TBR shall take the following time-snapshots in the scope TSP:c*[\(RS\\_TS\\_00018\)](#page-18-6)*

• TSStop - Current corrected time provided by the local instance of the associated

• TOStop - Current Offset of the Offset Time Base given as function parameter.

<span id="page-34-3"></span>**[SWS\_TS\_00050]**{DRAFT} dAt the end of a Rate Correction measurement, the Synchronized TBR shall calculate the resulting correction rate (rrc) according to the follow-

**Note:** To determine the resulting rate deviation the value 1 has to be subtracted from

**[SWS\_TS\_00051]**{DRAFT} dThe last rrc value has to be used until a new value is

**[SWS\_TS\_00052]**{DRAFT} dOffset TBRs shall not perform yet another rate correction, because this is done by the underlying TBR already.c*[\(RS\\_TS\\_00018,](#page-18-6) [RS\\_TS\\_-](#page-19-4)*

**[SWS\_TS\_00053]**{DRAFT} dOn invocation of getRateDeviation() the TBR shall return

<span id="page-34-8"></span>**[SWS\_TS\_00070]**{DRAFT} dIf no rate deviation has yet been calculated, getRateDe-

**[SWS\_TS\_00054]**{DRAFT} dIf a valid correction rate (rrc) has been calculated, the Synchronized TBR shall apply a Rate Correction.c*[\(RS\\_TS\\_00018,](#page-18-6) [RS\\_TS\\_00019\)](#page-19-4)*

<span id="page-34-9"></span>**[SWS\_TS\_00071]**{DRAFT} dIf a valid correction rate (rorc) has been calculated, the

Offset Correction eliminates time offsets of local instances of Synchronized Time Bases. This correction takes place whenever the current time is read (e.g. in the

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Offset TBR shall apply a Rate Correction.c*[\(RS\\_TS\\_00018,](#page-18-6) [RS\\_TS\\_00019\)](#page-19-4)*

rrc = (TGStop - TGStart) / (TVStop- TVStart)c*[\(RS\\_TS\\_00018,](#page-18-6) [RS\\_TS\\_00019\)](#page-19-4)*

• TGStop - Current time of the Global Time Base Time Master

Time Base

Time Base

<span id="page-34-5"></span>calculated.c*[\(RS\\_TS\\_00018,](#page-18-6) [RS\\_TS\\_00019\)](#page-19-4)*

<span id="page-34-7"></span>viation() shall return 0.0.c*[\(RS\\_TS\\_00018\)](#page-18-6)*

<span id="page-34-0"></span>**7.4.8.2 Offset Correction for Time Slaves**

the calculated rate deviation (i.e. rrc-1).c*[\(RS\\_TS\\_00018\)](#page-18-6)*

ing formula:

<span id="page-34-4"></span>rrc.

<span id="page-34-6"></span>*[00019\)](#page-19-4)*

35 of 97

*[00018\)](#page-18-6)*

Platform

scope of now()). The offset is measured when the local instance of the Time Base is

**[SWS\_TS\_00055]**{DRAFT} dFor Synchronized TBRs, it shall be measured the offset between its local instance of the Time Base and the Global Time Base whenever the Time Base is synchronized in the scope of the function TSP by taking a snapshot of

• TLSync = Value of the local instance of the Time Base before the new value of the

<span id="page-35-1"></span>**[SWS\_TS\_00056]**{DRAFT} dIf the absolute value of the time offset between Global Time Base and local instance of the Time Base (abs(TG - TLSync)) is equal or greater than 'OffsetCorrectionJumpThreshold', the TBR shall calculate the corrected time (TL) of its local instance of the Time Base according to the following formula:

- rrc = Most current rate for correcting the local instance of the Time Basec*[\(RS\\_TS\\_-](#page-18-3)*

This correction shall be done whenever the time is read in the scope of the now()

This correction shall be done when the TBR needs to determine the time of the local

**[SWS\_TS\_00057]**{DRAFT} dThe TBR shall correct absolute time offsets between the Global Time Base and the local instance of the Time Base (abs(TG - TLSync)), which are smaller than the value given by 'OffsetCorrectionJumpThreshold' by temporarily applying an additional rate (roc) to rrc. This rate shall be used for the duration defined by parameter 'OffsetCorrectionAdaptionInterval'. roc is calculated according

- TLSync = Value of the local instance of the Time Base before the new value of the

<span id="page-35-3"></span>**[SWS\_TS\_00058]**{DRAFT} dIf the absolute time offset between Global Time Base and local instance of the Time Base (abs(TG - TLSync)) is smaller

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

- TG = Received value of the Global Timec*[\(RS\\_TS\\_00013,](#page-18-3) [RS\\_TS\\_00019\)](#page-19-4)*

<span id="page-35-0"></span>synchronized in the scope of TSP.

the following values:c*[\(RS\\_TS\\_00013\)](#page-18-3)*

• TVSync = Value of the Virtual Local Time

Global Time is applied

TL = TG + (TV - TVSync) \* rrc

*[00013,](#page-18-3) [RS\\_TS\\_00019\)](#page-19-4)*

<span id="page-35-2"></span>instance of the Time Base.

to the following formula:

Global Time is applied

36 of 97

roc = (TG - TLSync) / (TCorrInt) + 1

- TCorrInt = OffsetCorrectionAdaptionInterval

**Note:**

**Note:**

method.

- TV = Current value of the Virtual Local Time

- TVSync = Value of the Virtual Local Time

- TG = Received value of the Global Time

Platform

than 'OffsetCorrectionJumpThreshold', the TBR shall calculate the corrected time (TL) of its local instance of the Time Base **within** the period of

- roc = Rate for time offset elimination via Rate Adaptionc*[\(RS\\_TS\\_00013,](#page-18-3) [RS\\_TS\\_-](#page-19-4)*

This correction shall be done whenever the time is read in the scope of these function

This correction shall be done when the TBR needs to determine the time of the local

**[SWS\_TS\_00059]**{DRAFT} dIf the absolute time offset between the Global Time Base and the local instance of the Time Base (abs(TG - TL)) is smaller than OffsetCorrectionJumpThreshold, the TBR shall calculate the corrected time (TL) of its local instance of the Time Base **after** the period of OffsetCorrectionAdaptionInterval as specified in

**[SWS\_TS\_00060]**{DRAFT} dIf OffsetCorrectionJumpThreshold is set to 0, Off-

Rate correction in Global Time Masters can be applied to Synchronized and Offset

Rate correction is applied by setting a correction factor which the TBR uses to correct the Time Base's time whenever it is transmitted over the network. This happens

**[SWS\_TS\_00061]**{DRAFT} dIf 'AllowMasterRateCorrection' equals *true*, an invocation of SetRateCorrection() shall set the rate correction value. Otherwise SetRate-

<span id="page-36-4"></span>**[SWS\_TS\_00062]**{DRAFT} dThe TBR shall apply rate correction, if AllowMaster-RateCorrection equals TRUE and a valid rate correction value has been set by

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Correction() shall do nothing and throw an exception.c*[\(RS\\_TS\\_00018\)](#page-18-6)*

set Correction shall be performed by Jump Correction only.c*[\(RS\\_TS\\_00013\)](#page-18-3)*

'OffsetCorrectionAdaptionInterval' according to the following formula:

- TLSync = Corrected current value of the local instance of the Time Base

- TV = Current value of the Virtual Local Time of the Time Base

- rrc = Actual rate for correcting the local instance of the Time Base

TL = TLSync + (rrc \* (TV - TVSync) \* roc )

- TVSync = Value of the Virtual Local Time

*[00019\)](#page-19-4)*

**Note:**

now().

**Note:**

<span id="page-36-1"></span>instance of the Time Base.

Time Bases Resources.

37 of 97

<span id="page-36-2"></span>[\[SWS\\_TS\\_00056\]](#page-35-1)c*[\(RS\\_TS\\_00013\)](#page-18-3)*

<span id="page-36-0"></span>**7.4.8.3 Rate Correction for Global Time Masters**

<span id="page-36-3"></span>independent of the rate correction done by the slave.

<span id="page-36-5"></span>SetRateCorrection().c*[\(RS\\_TS\\_00018\)](#page-18-6)*

Platform

**[SWS\_TS\_00063]**{DRAFT} dIf the absolute value of the rate correction parameter rateCorrection, which is passed to SetRateCorrection(), is greater than MasterRateDeviationMax, SetRateCorrection() shall set the actually applied rate correction value to either (MasterRateDeviationMax) or (- MasterRateDeviationMax)(depending on sign of rateCorrection).c*[\(RS\\_TS\\_-](#page-18-6)*

**Note:** The actual applied resulting rate will be the passed deviation value + 1. If aligning the rate of one Time Base to the rate of another one, it is possible to use GetRateDeviation() and pass the value as argument to SetRateCorrection().

*The Application might either request to be notified of status change events for a specific TBR, or request to be notified when a timer, which has been previously set by the*

*Note: Notifications to Application about changes in the status of the Time Base Re-*

TS offers the possibility to be notified after a certain timespan has elapsed. This so called Timer can be used by the applications and is offered by every TB. A timer can be created by passing a duration and a call-identifier to the corresponding API of any TB. The ID is used to tell, which of the possibly multiple timers, set by the Application,

This API will return a future, referring to the shared state that will contain the call-

Application TimeBase

StartTimer(std::chrono::duration<Rep,Period>,std::uint32 t) ara::core::Future<std::uint32 t>

**Figure 7.3: Mechanism of Time Notification.**

<span id="page-37-2"></span>**[SWS\_TS\_00064]**{DRAFT} dEvery TB shall offer the possibility to create a timer, which notifies the caller after a given timeframe.c*[\(RS\\_TS\\_00016,](#page-18-0) [RS\\_TS\\_00017\)](#page-18-7)*

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

identifier once the promise is fulfilled after the given duration.

*sources is a feature considered to be offered in future version/releases of TS.*

*[00018\)](#page-18-6)*

<span id="page-37-0"></span>**7.4.9 Notification of Applications**

*Application, expires.*

has expired.

38 of 97

<span id="page-37-1"></span>**7.4.9.1 Time Notifications**

Platform

*Note: Notification to Application about changes in the status of the Time Base Re-*

*It is considered to offer Triggering Application functionality in a future version / release*

*It is considered to offer Global Time Precision Measurement Support in a future version*

A Time Slave collects information on the time synchronization process, to predict e.g. the Sync Ingress based on its local instance of Global Time and check whether Master and Slave agree upon the current time. The prediction itself will be locally analyzed by a separate Adaptive Application to detect any existing impairments. Furthermore, information on the time synchronization process from Time Masters and Slaves is also shared with a Validator Adaptive Application which may run anywhere in the network,

The Validator uses the information on the time synchronization process received from the Time Master and Time Slave Entities via a user defined feedback channel to reconstruct the whole synchronization process and check that a coherent time base is

The Time Validation feature only provides API to the Adaptive Application. The feedback channel and the actual validation performed by the respective Adaptive Application is not standardized in AUTOSAR. It is done in a user defined way on application

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*sources is a feature considered to be offered in future version/releases of TS.*

<span id="page-38-2"></span>**7.4.11 Global Time Precision Measurement Support**

Figure [7.4](#page-39-4) outlines the basic concept of the Time Validation feature.

<span id="page-38-0"></span>**7.4.9.2 Status Notifications**

<span id="page-38-1"></span>**7.4.10 Triggering Application**

*of TS.*

*/ release of TS.*

<span id="page-38-3"></span>**7.4.12 Time Validation**

e.g. on the owner of Global Time.

established among all peers.

level.

39 of 97

Platform

Responder/Master Initiator/Slave Slave Application

Follow\_Up message

Pdelay\_Resp\_Follow\_Up SetPdelayInitiatorData SetPdelayResponderData

pDelayRequest pDelayResponse User defined Feedback Message

Sync message

Master Application

SetMasterTimingData

<span id="page-39-4"></span>**Figure 7.4: Time Validation mechanism**

For an optional validation of the Timesync and Pdelay mechanisms, the Time Synchro-

<span id="page-39-0"></span>**[SWS\_TS\_00424]**{DRAFT} dEverytime a Follow\_Up message is received, all parameters defined by TimeSlaveMeasurementType shall be updated and the func-

**[SWS\_TS\_00425]**{DRAFT} dEverytime a Sync message is transmitted, all parameters defined by TimeMasterMeasurementType shall be updated and the function

<span id="page-39-2"></span>**[SWS\_TS\_00426]**{DRAFT} dAfter the current Pdelay measurement is finished, i.e., upon reception of the Pdelay\_Resp\_Follow\_Up message, all parameters defined by PdelayInitiatorMeasurementType shall be updated and the function Set-

<span id="page-39-3"></span>**[SWS\_TS\_00427]**{DRAFT} dAfter the current Pdelay measurement is finished, i.e., upon transmission of the Pdelay\_Resp\_Follow\_Up, all parameters defined by PdelayResponderMeasurementType shall be updated and the function SetPde-

**Note:** Please note that there is a decoupling between reception and transmission of

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

the respective PTP event messages and the forwarding of measurement data.

nization functional cluster provides the following functionality.

<span id="page-39-1"></span>tion SetSlaveTimingData shall be invoked.c*[\(RS\\_TS\\_00034\)](#page-20-2)*

SetMasterTimingData shall be invoked.c*[\(RS\\_TS\\_00034\)](#page-20-2)*

PdelayInitiatorData shall be invoked.c*[\(RS\\_TS\\_00034\)](#page-20-2)*

layResponderData shall be invoked.c*[\(RS\\_TS\\_00034\)](#page-20-2)*

40 of 97

/ Valdiator

Platform

AUTOSAR AP R19-11

SetSlaveTimingData

<span id="page-40-3"></span>**[SWS\_TS\_00065]**{DRAFT} dIf no TBR could be found for a TB, an exception shall be fired. This can happen, because either no such TB was configured or due to internal

<span id="page-40-4"></span>**[SWS\_TS\_00072]**{DRAFT} dAn exception shall be fired, if the TimeBaseType of the resource does not match the one of the TB. E.g. trying to use a SynchSlaveTBR to

*It is considered to offer a Version Check feature in future version / release of TS.*

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-40-0"></span>**7.5 Error Handling**

communication errors.c*[\(RS\\_TS\\_00026\)](#page-19-3)*

configure a PureLocalTB.c*[\(RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-40-1"></span>**7.6 Error Classification**

<span id="page-40-2"></span>**7.7 Version Check**

41 of 97

Platform

TS defines several enumeration classes. One enumeration for the Adaptive Application to identify the type of TBRs and one enumeration to classify the status flags of the TBRs. Furthermore there is a specific Identity-enum for every TB to enable

> kSynchMasterTBType= 0 Synchronized Master Time Base. kSynchSlaveTBType= 1 Synchronized Slave Time Base. kOffsetMasterTBType= 2 Offset Master Time Base. kOffsetSlaveTBType= 3 Offset Slave Time Base.

enumeration lets the application know which type of TB it is working with or which type of TB

frame.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

kPureLocalTBType= 4 Pure Local Time Base.

*Description:* Enum that is used to distinguish between different types of time bases. Each value of this

*Values:* kTimeOut= 0x0 TB was not synchronized within a certain time

5

— AUTOSAR CONFIDENTIAL —

distinction between multiple manifestations of the same clock type.

*Syntax:* enum class TimeBaseType : std::uint8\_t {...};

reference a particular handle contains. .

*Syntax:* enum class StatusFlag : std::uint8\_t {...};

<span id="page-41-0"></span>**8 API specification**

<span id="page-41-1"></span>**8.1 Type definitions**

<span id="page-41-2"></span>**8.1.1 TimebaseType**

<span id="page-41-5"></span>**[SWS\_TS\_00066]**{DRAFT} d

*Kind:* enumeration

*Underlying type:* std::uint8\_t

*Values:*

c*[\(RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-41-3"></span>**8.1.2 StatusFlag**

42 of 97

<span id="page-41-4"></span>**[SWS\_TS\_00067]**{DRAFT} d

*Kind:* enumeration

*Underlying type:* std::uint8\_t

*Symbol:* ara::tsync::StatusFlag *Scope:* namespace ara::tsync

*Symbol:* ara::tsync::TimeBaseType *Scope:* namespace ara::tsync

*Header file:* #include "ara/tsync/time\_base\_type.h"

Platform

4

*Description:* Enumeration that is used to express the state of a time base. Each enumeral represents a flag

Time Base Identities are used to locally distinguish between multiple manifestations of the same clock type. Otherwise having for instance two Synch-SlaveTBs would be potentially harmful, because the developer could confuse them. By default there is only two enumerals defined. More identities can be defined by static\_casting an integer to the identity (e.g. static\_cast<std::underlying\_type<SynchSlaveIdentity>::type>(2))

*Header file:* #include "ara/tsync/time\_base\_status.h"

c*[\(RS\\_TS\\_00009\)](#page-17-2)*

<span id="page-42-0"></span>**8.1.3 Identities**

<span id="page-42-2"></span>**[SWS\_TS\_00374]**{DRAFT} d

*Kind:* enumeration

*Underlying type:* std::uint8\_t

<span id="page-42-1"></span>**[SWS\_TS\_00373]**{DRAFT} d

*Kind:* enumeration

c*[\(RS\\_TS\\_00005\)](#page-17-4)*

43 of 97

*Symbol:* ara::tsync::PureLocalIdentity *Scope:* namespace ara::tsync

*Values:* k0= 0 –

*Header file:* #include "ara/tsync/time\_base\_type.h"

TBs. .

*Symbol:* ara::tsync::SynchMasterIdentity

*Scope:* namespace ara::tsync

*Syntax:* enum class PureLocalIdentity : std::uint8\_t {...};

k1= 1 –

*Description:* PureLocalIdentity is used to locally distinguish between multiple manifestations of PureLocal

5

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

in the status of a TBR. .

kSynchronized= 0x1 The TB was synchronized at least once. kSynchToGateway= 0x2 The TB is in sync with the gateway.

kHasDLS= 0x5 Daylight saving time is supported. kDLSActive= 0x6 Daylight saving time is enabled.

kTimeLeapFuture= 0x3 An adjustment greater than a certain threshold has been made. kTimeLeapPast= 0x4 An adjustment back in time greater than a certain

threshold has been made.

Platform

4

*Description:* SynchMasterIdentity is used to locally distinguish between multiple manifestations of Synch

*Syntax:* enum class SynchMasterIdentity : std::uint8\_t {...};

k1= 1 –

*Syntax:* enum class SynchSlaveIdentity : std::uint8\_t {...};

k1= 1 –

*Syntax:* enum class OffsetMasterIdentity : std::uint8\_t {...};

k1= 1 –

*Description:* OffsetMasterIdentity is used to locally distinguish between multiple manifestations of Offset

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Description:* SynchSlaveIdentity is used to locally distinguish between multiple manifestations of SynchSlave

*Values:* k0= 0 –

MasterTBs. .

*Values:* k0= 0 –

*Header file:* #include "ara/tsync/time\_base\_type.h"

TBs. .

*Symbol:* ara::tsync::OffsetMasterIdentity

*Values:* k0= 0 –

MasterTBs. .

*Header file:* #include "ara/tsync/time\_base\_type.h"

*Scope:* namespace ara::tsync

*Header file:* #include "ara/tsync/time\_base\_type.h"

*Underlying type:* std::uint8\_t

**[SWS\_TS\_00375]**{DRAFT} d

*Kind:* enumeration

*Underlying type:* std::uint8\_t

**[SWS\_TS\_00376]**{DRAFT} d

*Kind:* enumeration

*Underlying type:* std::uint8\_t

**[SWS\_TS\_00377]**{DRAFT} d

*Symbol:* ara::tsync::SynchSlaveIdentity *Scope:* namespace ara::tsync

<span id="page-43-0"></span>c*[\(RS\\_TS\\_00005\)](#page-17-4)*

<span id="page-43-1"></span>c*[\(RS\\_TS\\_00005\)](#page-17-4)*

<span id="page-43-2"></span>c*[\(RS\\_TS\\_00005\)](#page-17-4)*

44 of 97

Platform

*Kind:* enumeration

*Underlying type:* std::uint8\_t

<span id="page-44-0"></span>**8.1.4 Chrono Clock Paradigm**

<span id="page-44-1"></span>**8.1.5 TimeMasterMeasurementType**

*Scope:* namespace ara::tsync *Syntax:* template <typename TB>

*Symbol:* ara::tsync::TimeMasterMeasurementType

*Header file:* #include "ara/tsync/measurement\_types.h"

*Scope:* struct ara::tsync::TimeMasterMeasurementType

<span id="page-44-3"></span>**[SWS\_TS\_00414]**{DRAFT} d

<span id="page-44-4"></span>**[SWS\_TS\_14140]**{DRAFT} d

*Kind:* variable

*Kind:* struct

c*[\(RS\\_TS\\_00034\)](#page-20-2)*

45 of 97

c*[\(RS\\_TS\\_00005\)](#page-17-4)*

<span id="page-44-2"></span>declaratives.

*Symbol:* ara::tsync::OffsetSlaveIdentity *Scope:* namespace ara::tsync

*Values:* k0= 0 –

*Header file:* #include "ara/tsync/time\_base\_type.h"

TBs. .

*Syntax:* enum class OffsetSlaveIdentity : std::uint8\_t {...};

k1= 1 –

*Description:* OffsetSlaveIdentity is used to locally distinguish between multiple manifestations of OffsetSlave

In order to be able to rely on std::chrono functionality, the clocks need to be compatible to the std::chrono::clock paradigm. This can be achieved by four member using

**[SWS\_TS\_00078]**{DRAFT} dMember type aliases duration, rep, period,

struct TimeMasterMeasurementType final {...};

5

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

time\_point shall be defined.c*[\(RS\\_TS\\_00022,](#page-19-1) [RS\\_TS\\_00023\)](#page-19-2)*

*Template param:* typename TB Time Base resource

*Description:* Structure with detailed data for validation of the Time Master.

*Symbol:* ara::tsync::TimeMasterMeasurementType::preciseOriginTimestamp

Platform

4

*Syntax:* std::chrono::time\_point<TB, std::chrono::nanoseconds> ara::tsync::Time MasterMeasurementType< TB >::preciseOriginTimestamp;

*Syntax:* std::uint64\_t ara::tsync::TimeMasterMeasurementType< TB >::syncEgress

*Syntax:* std::uint16\_t ara::tsync::TimeMasterMeasurementType< TB >::sequenceId;

struct TimeSlaveMeasurementType final {...}; 5

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Type:* std::chrono::time\_point< TB, std::chrono::nanoseconds >

*Symbol:* ara::tsync::TimeMasterMeasurementType::syncEgressTimestamp

*Header file:* #include "ara/tsync/measurement\_types.h" *Description:* egress timestamp of Sync frame in Global Time

*Scope:* struct ara::tsync::TimeMasterMeasurementType

*Symbol:* ara::tsync::TimeMasterMeasurementType::sequenceId *Scope:* struct ara::tsync::TimeMasterMeasurementType

*Header file:* #include "ara/tsync/measurement\_types.h" *Description:* sequence Id of sent Ethernet frame

*Symbol:* ara::tsync::TimeSlaveMeasurementType

Timestamp; *Header file:* #include "ara/tsync/measurement\_types.h"

*Description:* egress timestamp of Sync frame

<span id="page-45-2"></span>c*[\(RS\\_TS\\_00034\)](#page-20-2)*

<span id="page-45-3"></span>c*[\(RS\\_TS\\_00034\)](#page-20-2)*

c*[\(RS\\_TS\\_00034\)](#page-20-2)*

46 of 97

**[SWS\_TS\_14141]**{DRAFT} d

*Type:* std::uint64\_t

**[SWS\_TS\_14142]**{DRAFT} d

*Type:* std::uint16\_t

<span id="page-45-0"></span>**8.1.6 TimeSlaveMeasurementType**

*Scope:* namespace ara::tsync *Syntax:* template <typename TB>

<span id="page-45-1"></span>**[SWS\_TS\_00415]**{DRAFT} d

*Kind:* struct

*Kind:* variable

*Kind:* variable

Platform

4

*Syntax:* std::chrono::time\_point<TB, std::chrono::nanoseconds> ara::tsync::Time SlaveMeasurementType< TB >::preciseOriginTimestamp;

*Syntax:* std::chrono::time\_point<TB, std::chrono::nanoseconds> ara::tsync::Time SlaveMeasurementType< TB >::referenceGlobalTimestamp;

*Syntax:* std::uint64\_t ara::tsync::TimeSlaveMeasurementType< TB >::syncIngress

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Template param:* typename TB Time Base resource

*Symbol:* ara::tsync::TimeSlaveMeasurementType::preciseOriginTimestamp

*Description:* preciseOriginTimestamp taken from the received Follow\_Up frame

*Symbol:* ara::tsync::TimeSlaveMeasurementType::referenceGlobalTimestamp

*Symbol:* ara::tsync::TimeSlaveMeasurementType::syncIngressTimestamp

*Description:* ingress timestamp of Sync frame converted to Virtual Local Time

*Description:* Structure with detailed data for validation of the Time Slave.

*Header file:* #include "ara/tsync/measurement\_types.h"

*Scope:* struct ara::tsync::TimeSlaveMeasurementType

*Header file:* #include "ara/tsync/measurement\_types.h"

*Scope:* struct ara::tsync::TimeSlaveMeasurementType

*Header file:* #include "ara/tsync/measurement\_types.h" *Description:* SyncLocal Time Tuple (Global Time part) .

*Scope:* struct ara::tsync::TimeSlaveMeasurementType

Timestamp; *Header file:* #include "ara/tsync/measurement\_types.h"

*Type:* std::chrono::time\_point< TB, std::chrono::nanoseconds >

*Type:* std::chrono::time\_point< TB, std::chrono::nanoseconds >

<span id="page-46-0"></span>c*[\(RS\\_TS\\_00034\)](#page-20-2)*

<span id="page-46-1"></span>c*[\(RS\\_TS\\_00034\)](#page-20-2)*

<span id="page-46-2"></span>c*[\(RS\\_TS\\_00034\)](#page-20-2)*

<span id="page-46-3"></span>c*[\(RS\\_TS\\_00034\)](#page-20-2)*

47 of 97

**[SWS\_TS\_14150]**{DRAFT} d

**[SWS\_TS\_14151]**{DRAFT} d

**[SWS\_TS\_14152]**{DRAFT} d

*Type:* std::uint64\_t

**[SWS\_TS\_14153]**{DRAFT} d

*Kind:* variable

*Kind:* variable

*Kind:* variable

Platform

*Kind:* variable

*Type:* std::int64\_t

<span id="page-47-0"></span>**[SWS\_TS\_14154]**{DRAFT} d

*Type:* std::uint64\_t

<span id="page-47-1"></span>**[SWS\_TS\_14155]**{DRAFT} d

*Type:* std::uint32\_t

<span id="page-47-2"></span>**[SWS\_TS\_14156]**{DRAFT} d

*Type:* std::uint16\_t

*Kind:* variable

*Kind:* variable

*Kind:* variable

c*[\(RS\\_TS\\_00034\)](#page-20-2)*

c*[\(RS\\_TS\\_00034\)](#page-20-2)*

c*[\(RS\\_TS\\_00034\)](#page-20-2)*

48 of 97

*Symbol:* ara::tsync::TimeSlaveMeasurementType::correctionField

*Description:* correctionField taken from the received Follow\_Up frame

*Symbol:* ara::tsync::TimeSlaveMeasurementType::referenceLocalTimestamp

*Syntax:* std::int64\_t ara::tsync::TimeSlaveMeasurementType< TB >::correction

*Syntax:* std::uint64\_t ara::tsync::TimeSlaveMeasurementType< TB >::reference

*Syntax:* std::uint32\_t ara::tsync::TimeSlaveMeasurementType< TB >::pDelay;

*Syntax:* std::uint16\_t ara::tsync::TimeSlaveMeasurementType< TB >::sequenceId;

5

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Scope:* struct ara::tsync::TimeSlaveMeasurementType

*Scope:* struct ara::tsync::TimeSlaveMeasurementType

LocalTimestamp; *Header file:* #include "ara/tsync/measurement\_types.h" *Description:* SyncLocal Time Tuple (Virtual Local Time part) .

*Symbol:* ara::tsync::TimeSlaveMeasurementType::pDelay *Scope:* struct ara::tsync::TimeSlaveMeasurementType

*Header file:* #include "ara/tsync/measurement\_types.h"

*Symbol:* ara::tsync::TimeSlaveMeasurementType::sequenceId *Scope:* struct ara::tsync::TimeSlaveMeasurementType

*Header file:* #include "ara/tsync/measurement\_types.h"

*Description:* currently valid pDelay value

Field; *Header file:* #include "ara/tsync/measurement\_types.h" Platform

4

*Description:* sequence Id of received Sync frame

<span id="page-48-0"></span>**8.1.7 PdelayInitiatorMeasurementType**

*Symbol:* ara::tsync::PdelayInitiatorMeasurementType

*Header file:* #include "ara/tsync/measurement\_types.h"

*Syntax:* struct PdelayInitiatorMeasurementType final {...};

*Symbol:* ara::tsync::PdelayInitiatorMeasurementType::requestOriginTimestamp

*Symbol:* ara::tsync::PdelayInitiatorMeasurementType::responseReceiptTimestamp

*Syntax:* std::uint64\_t ara::tsync::PdelayInitiatorMeasurementType::response

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Syntax:* std::uint64\_t ara::tsync::PdelayInitiatorMeasurementType::request

*Description:* Structure with detailed timing data for the pDelay Initiator .

*Scope:* struct ara::tsync::PdelayInitiatorMeasurementType

OriginTimestamp;

*Description:* egress timestamp of Pdelay\_Req in Virtual Local Time

*Scope:* struct ara::tsync::PdelayInitiatorMeasurementType

ReceiptTimestamp;

*Description:* ingress timestamp of Pdelay\_Resp in Virtual Local Time

*Header file:* #include "ara/tsync/measurement\_types.h"

*Header file:* #include "ara/tsync/measurement\_types.h"

<span id="page-48-1"></span>**[SWS\_TS\_00416]**{DRAFT} d

<span id="page-48-2"></span>**[SWS\_TS\_14160]**{DRAFT} d

*Type:* std::uint64\_t

<span id="page-48-3"></span>**[SWS\_TS\_14161]**{DRAFT} d

*Type:* std::uint64\_t

<span id="page-48-4"></span>**[SWS\_TS\_14162]**{DRAFT} d

*Kind:* variable

*Kind:* variable

*Scope:* namespace ara::tsync

*Kind:* struct

c*[\(RS\\_TS\\_00034\)](#page-20-2)*

c*[\(RS\\_TS\\_00034\)](#page-20-2)*

c*[\(RS\\_TS\\_00034\)](#page-20-2)*

c*[\(RS\\_TS\\_00034\)](#page-20-2)*

49 of 97

Platform

*Kind:* variable

*Type:* std::uint64\_t

**[SWS\_TS\_14163]**{DRAFT} d

*Type:* std::uint64\_t

<span id="page-49-1"></span>**[SWS\_TS\_14164]**{DRAFT} d

*Type:* std::uint64\_t

**[SWS\_TS\_14165]**{DRAFT} d

*Type:* std::uint64\_t

*Kind:* variable

*Kind:* variable

*Kind:* variable

<span id="page-49-0"></span>c*[\(RS\\_TS\\_00034\)](#page-20-2)*

c*[\(RS\\_TS\\_00034\)](#page-20-2)*

<span id="page-49-2"></span>c*[\(RS\\_TS\\_00034\)](#page-20-2)*

50 of 97

*Symbol:* ara::tsync::PdelayInitiatorMeasurementType::requestReceiptTimestamp

*Symbol:* ara::tsync::PdelayInitiatorMeasurementType::responseOriginTimestamp

*Symbol:* ara::tsync::PdelayInitiatorMeasurementType::referenceLocalTimestamp

*Description:* value of the Virtual Local Time of the reference Global Time Tuple

*Symbol:* ara::tsync::PdelayInitiatorMeasurementType::referenceGlobalTimestamp

*Syntax:* std::uint64\_t ara::tsync::PdelayInitiatorMeasurementType::request

*Description:* ingress timestamp of Pdelay\_Req in Global Time taken from the received Pdelay\_Resp

*Syntax:* std::uint64\_t ara::tsync::PdelayInitiatorMeasurementType::response

*Description:* egress timestamp of Pdelay\_Resp in Global Time taken from the received Pdelay\_Resp\_

*Syntax:* std::uint64\_t ara::tsync::PdelayInitiatorMeasurementType::reference

*Syntax:* std::uint64\_t ara::tsync::PdelayInitiatorMeasurementType::reference

5

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Scope:* struct ara::tsync::PdelayInitiatorMeasurementType

ReceiptTimestamp;

*Scope:* struct ara::tsync::PdelayInitiatorMeasurementType

OriginTimestamp;

*Scope:* struct ara::tsync::PdelayInitiatorMeasurementType

LocalTimestamp; *Header file:* #include "ara/tsync/measurement\_types.h"

*Scope:* struct ara::tsync::PdelayInitiatorMeasurementType

GlobalTimestamp;

*Header file:* #include "ara/tsync/measurement\_types.h"

Follow\_Up

*Header file:* #include "ara/tsync/measurement\_types.h"

Platform

4

*Description:* value of the local instance of the Global Time of the reference Global Time Tuple

*Syntax:* std::uint32\_t ara::tsync::PdelayInitiatorMeasurementType::pDelay;

*Syntax:* std::uint16\_t ara::tsync::PdelayInitiatorMeasurementType::sequenceId;

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Header file:* #include "ara/tsync/measurement\_types.h"

*Symbol:* ara::tsync::PdelayInitiatorMeasurementType::pDelay *Scope:* struct ara::tsync::PdelayInitiatorMeasurementType

*Symbol:* ara::tsync::PdelayInitiatorMeasurementType::sequenceId *Scope:* struct ara::tsync::PdelayInitiatorMeasurementType

*Header file:* #include "ara/tsync/measurement\_types.h"

*Header file:* #include "ara/tsync/measurement\_types.h" *Description:* sequence Id of sent Pdelay\_Req frame

<span id="page-50-0"></span>**8.1.8 PdelayResponderMeasurementType**

*Symbol:* ara::tsync::PdelayResponderMeasurementType

*Header file:* #include "ara/tsync/measurement\_types.h"

*Syntax:* struct PdelayResponderMeasurementType final {...};

*Description:* Structure with detailed timing data for the pDelay Responder .

*Description:* currently valid pDelay value

c*[\(RS\\_TS\\_00034\)](#page-20-2)*

<span id="page-50-3"></span>c*[\(RS\\_TS\\_00034\)](#page-20-2)*

c*[\(RS\\_TS\\_00034\)](#page-20-2)*

<span id="page-50-4"></span>c*[\(RS\\_TS\\_00034\)](#page-20-2)*

51 of 97

<span id="page-50-2"></span>**[SWS\_TS\_14166]**{DRAFT} d

*Type:* std::uint32\_t

**[SWS\_TS\_14167]**{DRAFT} d

*Type:* std::uint16\_t

<span id="page-50-1"></span>**[SWS\_TS\_00417]**{DRAFT} d

**[SWS\_TS\_14170]**{DRAFT} d

*Scope:* namespace ara::tsync

*Kind:* struct

*Kind:* variable

*Kind:* variable

Platform

*Kind:* variable

*Type:* std::uint64\_t

**[SWS\_TS\_14171]**{DRAFT} d

*Type:* std::uint64\_t

**[SWS\_TS\_14172]**{DRAFT} d

*Type:* std::uint64\_t

**[SWS\_TS\_14173]**{DRAFT} d

*Type:* std::uint64\_t

*Kind:* variable

*Kind:* variable

*Kind:* variable

<span id="page-51-0"></span>c*[\(RS\\_TS\\_00034\)](#page-20-2)*

<span id="page-51-1"></span>c*[\(RS\\_TS\\_00034\)](#page-20-2)*

<span id="page-51-2"></span>c*[\(RS\\_TS\\_00034\)](#page-20-2)*

52 of 97

*Symbol:* ara::tsync::PdelayResponderMeasurementType::requestReceiptTimestamp

*Symbol:* ara::tsync::PdelayResponderMeasurementType::responseOriginTimestamp

*Syntax:* std::uint64\_t ara::tsync::PdelayResponderMeasurementType::response

*Syntax:* std::uint64\_t ara::tsync::PdelayResponderMeasurementType::request

*Scope:* struct ara::tsync::PdelayResponderMeasurementType

ReceiptTimestamp;

*Scope:* struct ara::tsync::PdelayResponderMeasurementType

OriginTimestamp;

*Scope:* struct ara::tsync::PdelayResponderMeasurementType

LocalTimestamp; *Header file:* #include "ara/tsync/measurement\_types.h"

*Scope:* struct ara::tsync::PdelayResponderMeasurementType

GlobalTimestamp;

*Description:* egress timestamp of Pdelay\_Resp converted to Virtual Local Time

*Symbol:* ara::tsync::PdelayResponderMeasurementType::referenceLocalTimestamp

*Symbol:* ara::tsync::PdelayResponderMeasurementType::referenceGlobalTimestamp

*Syntax:* std::uint64\_t ara::tsync::PdelayResponderMeasurementType::reference

*Description:* value of the Virtual Local Time of the reference Global Time Tuple used to convert request ReceiptTimestamp and responseOriginTimestamp into Global Time

*Syntax:* std::uint64\_t ara::tsync::PdelayResponderMeasurementType::reference

5

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Header file:* #include "ara/tsync/measurement\_types.h"

*Description:* ingress timestamp of Pdelay\_Req converted to Virtual Local Time

*Header file:* #include "ara/tsync/measurement\_types.h"

Platform

4

*Syntax:* std::uint16\_t ara::tsync::PdelayResponderMeasurementType::sequenceId;

The TS covers the complete set of interfaces of the TBRs that are described below.

The function definitions in this chapter are to be implemented by every Master Time

Every TB implements the possibility to obtain the rate deviation between the local and

**[SWS\_TS\_00085]**{DRAFT} dThe Pure Local TBRs shall not implement this method.c

<span id="page-52-4"></span>**[SWS\_TS\_00099]**{DRAFT} dThis method shall have its own implementation in class PureLocalTB, SynchMasterTB and in class OffsetMasterTB.c*[\(RS\\_TS\\_00010,](#page-18-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

convert requestReceiptTimestamp and responseOriginTimestamp into Global Time

*Description:* value of the local instance of the Global Time of the reference Global Time Tuple used to

*Header file:* #include "ara/tsync/measurement\_types.h"

*Header file:* #include "ara/tsync/measurement\_types.h" *Description:* sequence Id of received Pdelay\_Req frame

*Symbol:* ara::tsync::PdelayResponderMeasurementType::sequenceId *Scope:* struct ara::tsync::PdelayResponderMeasurementType

<span id="page-52-1"></span>**8.2.1 Common Function Definition of Master Time Bases**

<span id="page-52-7"></span>c*[\(RS\\_TS\\_00034\)](#page-20-2)*

c*[\(RS\\_TS\\_00034\)](#page-20-2)*

Base

**[SWS\_TS\_14174]**{DRAFT} d

*Type:* std::uint16\_t

<span id="page-52-0"></span>**8.2 Callable definitions**

<span id="page-52-2"></span>**8.2.1.1 GetRateDeviation**

*[\(RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-52-3"></span>**8.2.1.2 SetTime**

<span id="page-52-5"></span>*[RS\\_TS\\_00026\)](#page-19-3)*

53 of 97

<span id="page-52-6"></span>the foreign clock, except for the PureLocalTB.

*Kind:* variable

Platform

**[SWS\_TS\_00100]**{DRAFT} dImplementation of SetTime() method in the Offset-MasterTB shall check if the TBR is configured to act as Global Time Base and in case it is, it shall calculate the Offset Time by obtaining the actual Time Base value of the underlying Synchronized Time Base and subtract that from the Absolute Time value

<span id="page-53-3"></span>**[SWS\_TS\_00101]**{DRAFT} dImplementation of SetTime() method in the Offset-MasterTB and in the SynchMasterTB shall check if the TBR is configured to act as a Global Time Base and in case it is not, it shall return to the application without any

**[SWS\_TS\_00102]**{DRAFT} dImplementation of SetTime() method in the Synch-MasterTB shall check, if the TBR is configured to act as Global Time Base and in case it is, it shall update its internal clock according to the value which is passed as

<span id="page-53-2"></span>**[SWS\_TS\_00108]**{DRAFT} dImplementation of SetTime() in the PureLocalTB shall update the internal clock according to the value which is passed as parameter

<span id="page-53-4"></span>**[SWS\_TS\_00104]**{DRAFT} dThis method shall be implemented in class Offset-MasterTB, SynchMasterTB and in class PureLocalTB.c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_-](#page-18-8)*

<span id="page-53-5"></span>**[SWS\_TS\_00105]**{DRAFT} dImplementation of UpdateTime() method in the OffsetMasterTB shall check if the TBR is configured to act as Global Time Base and in case it is, it shall calculate the Offset Time by obtaining the actual Time Base value of the underlying Synchronized Time Base and subtract that from the Absolute Time value which is passed as parameter in this Method.c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00011,](#page-18-8)*

**[SWS\_TS\_00106]**{DRAFT} dImplementation of UpdateTime() method in the OffsetMasterTB and in the SynchMasterTB shall check if the TBR is configured to act as a Global Time Base and in case it is not, it shall return to the application without any

**[SWS\_TS\_00107]**{DRAFT} dImplementation of UpdateTime() method in the SynchMasterTB shall check if the TBR is configured to act as Global Time Base and in case it is, it shall update its internal clock according to the value which is passed as parameter in this Method.c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00011,](#page-18-8) [RS\\_TS\\_00029,](#page-20-0) [RS\\_-](#page-19-3)*

**[SWS\_TS\_00110]**{DRAFT} dImplementation of UpdateTime() method in the Pure-LocalTB shall update its internal clock according to the value which is passed as

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-53-7"></span>return type.c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00011,](#page-18-8) [RS\\_TS\\_00029,](#page-20-0) [RS\\_TS\\_00026\)](#page-19-3)*

parameter in this Method.c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00011,](#page-18-8) [RS\\_TS\\_00026\)](#page-19-3)*

which is passed as parameter in this method.c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00010\)](#page-18-2)*

parameter in this Method.c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00002\)](#page-17-6)*

in this method.c*[\(RS\\_TS\\_00002,](#page-17-6) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00010\)](#page-18-2)*

<span id="page-53-1"></span>return type.c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00010\)](#page-18-2)*

<span id="page-53-0"></span>**8.2.1.3 UpdateTime**

*[00011,](#page-18-8) [RS\\_TS\\_00029,](#page-20-0) [RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-53-6"></span>*[RS\\_TS\\_00029,](#page-20-0) [RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-53-8"></span>*[TS\\_00026\)](#page-19-3)*

54 of 97

Platform

ID : PureLocalIdentity ReferenceClock

between different manifestations of the PureLocalTB

The clock that is internally used to measure

progress in time. Defaults to the std::chrono::steady\_clock.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

<span id="page-54-0"></span>**8.2.2 Specific Function Definition of Time Bases**

now() : std::chrono::time point<PureLocalTB, Duration>

GetTimeBaseStatus() : TimeBaseStatus<PureLocalTB> FindResource(instanceSpecifier : ara::core::InstanceSpecifier) : bool SetUserData(userData : ara::core::Vector<std::uint8 t>&) : void

<span id="page-54-1"></span>**8.2.2.1 PureLocalTB::PureLocalTB**

GetType() : TimeBaseType

<span id="page-54-2"></span>**[SWS\_TS\_00384]**{DRAFT} d

*Symbol:* ara::tsync::PureLocalTB *Scope:* namespace ara::tsync

*Header file:* #include "ara/tsync/pure\_local\_tb.h"

*Symbol:* ara::tsync::PureLocalTB::duration *Scope:* struct ara::tsync::PureLocalTB *Derived from:* std::chrono::nanoseconds

*Kind:* struct

*Template param:*

<span id="page-54-3"></span>c*[\(RS\\_TS\\_00002\)](#page-17-6)*

55 of 97

**[SWS\_TS\_00364]**{DRAFT} d

*Kind:* type alias

The function definitions on this chapter are those of the different Time Base classes.

**Figure 8.1: Class Diagram of the PureLocalTB.**

*Description:* PureLocalTBs can be used to provide clock information through a local clock resource that is

5

— AUTOSAR CONFIDENTIAL —

PureLocalIdentity ID The PureLocalIdentity used to locally distinguish

not synced to a foreign clock. In order to be able to use any type of PureLocalTB, they need to be configured by calling the FindResource() method with an instanceSpecifier that allows the

For more information on the design of the Time Base please refer to [section](#page-21-1) [7.1.](#page-21-1)

PureLocalTB

*Syntax:* template <PureLocalIdentity ID, typename ReferenceClock =

mapping to the locally configured resource.

std::chrono::steady\_clock> struct PureLocalTB {...};

typename ReferenceClock = std::chrono::steady\_clock

UpdateTime(timePoint : std::chrono::time point<PureLocalTB, Duration>) : void

StartTimer(dur : Duration, callID : std::uint32 t) : ara::core::Future<std::uint32 t>

Platform

4

*Syntax:* using ara::tsync::PureLocalTB< ID, ReferenceClock >::duration =

*Description:* Member type alias to express the default unit of durations used by this clock. .

*Syntax:* using ara::tsync::PureLocalTB< ID, ReferenceClock >::period =

*Description:* Member type alias to express the default period of durations used by this clock. .

*Syntax:* using ara::tsync::PureLocalTB< ID, ReferenceClock >::referenceClock =

*Syntax:* using ara::tsync::PureLocalTB< ID, ReferenceClock >::rep =

*Description:* Member type alias to express the default type of durations used by this clock. .

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

std::chrono::nanoseconds;

*Header file:* #include "ara/tsync/pure\_local\_tb.h"

*Symbol:* ara::tsync::PureLocalTB::period *Scope:* struct ara::tsync::PureLocalTB

*Header file:* #include "ara/tsync/pure\_local\_tb.h"

*Symbol:* ara::tsync::PureLocalTB::referenceClock

ReferenceClock;

*Description:* Member type alias to store the ReferenceClock type .

*Scope:* struct ara::tsync::PureLocalTB

*Header file:* #include "ara/tsync/pure\_local\_tb.h"

c*[\(RS\\_TS\\_00009,](#page-17-2) [RS\\_TS\\_00002,](#page-17-6) [RS\\_TS\\_00026\)](#page-19-3)*

duration::rep;

*Header file:* #include "ara/tsync/pure\_local\_tb.h"

*Symbol:* ara::tsync::PureLocalTB::rep *Scope:* struct ara::tsync::PureLocalTB

duration::period;

<span id="page-55-3"></span>c*[\(RS\\_TS\\_00023\)](#page-19-2)*

<span id="page-55-0"></span>c*[\(RS\\_TS\\_00023\)](#page-19-2)*

**[SWS\_TS\_00366]**{DRAFT} d

*Kind:* type alias

*Derived from:* duration::period

**[SWS\_TS\_00344]**{DRAFT} d

*Kind:* type alias

*Derived from:* ReferenceClock

<span id="page-55-2"></span>**[SWS\_TS\_00365]**{DRAFT} d

*Kind:* type alias

*Derived from:* duration::rep

<span id="page-55-1"></span>**[SWS\_TS\_00337]**{DRAFT} d

c*[\(RS\\_TS\\_00023\)](#page-19-2)*

56 of 97

Platform

*Kind:* type alias

<span id="page-56-1"></span>**[SWS\_TS\_00341]**{DRAFT} d

*Kind:* function

c*[\(RS\\_TS\\_00023\)](#page-19-2)*

c*[\(RS\\_TS\\_00005\)](#page-17-4)*

c*[\(RS\\_TS\\_00021\)](#page-19-0)*

57 of 97

<span id="page-56-0"></span>**[SWS\_TS\_00338]**{DRAFT} d

<span id="page-56-2"></span>**[SWS\_TS\_00340]**{DRAFT} d

*Kind:* function

*Symbol:* ara::tsync::PureLocalTB::time\_point *Scope:* struct ara::tsync::PureLocalTB

*Header file:* #include "ara/tsync/pure\_local\_tb.h"

*Scope:* struct ara::tsync::PureLocalTB

*Header file:* #include "ara/tsync/pure\_local\_tb.h"

*Symbol:* ara::tsync::PureLocalTB::GetTimeBaseStatus()

*Scope:* struct ara::tsync::PureLocalTB

*Header file:* #include "ara/tsync/pure\_local\_tb.h"

*Derived from:* std::chrono::time\_point<PureLocalTB, duration>

*Syntax:* using ara::tsync::PureLocalTB< ID, ReferenceClock >::time\_point = std::chrono::time\_point<PureLocalTB, duration>;

*Symbol:* ara::tsync::PureLocalTB::FindResource(ara::core::InstanceSpecifier instanceSpecifier)

*Syntax:* static bool ara::tsync::PureLocalTB< ID, ReferenceClock >::Find

*Parameters (in):* instanceSpecifier An ID that enables querying for a PureLocalTB

*Return value:* bool True if the resource, belonging to the instance

*Description:* Method that can be used to map a PureLocalTB to a TBR using the instance specifier.

*Syntax:* static TimeBaseStatus<PureLocalTB> ara::tsync::PureLocalTB< ID, ReferenceClock >::GetTimeBaseStatus ();

configuration and the actual time value.

*Return value:* TimeBaseStatus< PureLocalTB > A clock specific TimeBaseStatus that contains all

*Description:* Method to obtain a snapshot of the current state of the clock. This includes status flags, clock

— AUTOSAR CONFIDENTIAL —

Resource (ara::core::InstanceSpecifier instanceSpecifier);

configuration.

the relevant clock information.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

false.

specifier, could be successfully obtained, otherwise

*Description:* Member type alias to express the time\_point type used by this clock. .

Platform

for PureLocalTBs.

static std::chrono::time\_point<PureLocalTB, Duration> ara::tsync::Pure

The current time as clock specific time point.

*Kind:* function

<span id="page-57-0"></span>c*[\(RS\\_TS\\_00002,](#page-17-6) [RS\\_TS\\_00022\)](#page-19-1)*

**[SWS\_TS\_00128]**{DRAFT} d

<span id="page-57-3"></span>**[SWS\_TS\_00413]**{DRAFT} d

*Kind:* function

*Return value:* None

<span id="page-57-2"></span>**[SWS\_TS\_00339]**{DRAFT} d

58 of 97

*Kind:* function

*Symbol:* ara::tsync::PureLocalTB::GetType() *Scope:* struct ara::tsync::PureLocalTB

*Header file:* #include "ara/tsync/pure\_local\_tb.h" *Description:* Method to obtain the TimeBaseType.

*Symbol:* ara::tsync::PureLocalTB::now() *Scope:* struct ara::tsync::PureLocalTB

*Return value:* std::chrono::time\_point< PureLocalTB, Duration >

*Header file:* #include "ara/tsync/pure\_local\_tb.h" *Description:* Method to obtain the clocks current time.

*Scope:* struct ara::tsync::PureLocalTB

*Header file:* #include "ara/tsync/pure\_local\_tb.h" *Description:* Method that can be used to set user data.

c*[\(RS\\_TS\\_00002,](#page-17-6) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00015\)](#page-18-5)*

Clock >::GetType ();

*Syntax:* static constexpr TimeBaseType ara::tsync::PureLocalTB< ID, Reference

*Return value:* TimeBaseType Always returns TimeBaseType::kPureLocalTBType

*Syntax:* template <typename Duration = std::chrono::nanoseconds>

c*[\(RS\\_TS\\_00002,](#page-17-6) [RS\\_TS\\_00002,](#page-17-6) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00005\)](#page-17-4)*

PureLocalTB, from which this method is called.c*[\(RS\\_TS\\_00002\)](#page-17-6)*

*Parameters (in):* userData The user data to be set.

LocalTB< ID, ReferenceClock >::now ();

<span id="page-57-1"></span>**[SWS\_TS\_00150]**{DRAFT} dThe time point offered shall be relative to the clock of the

*Symbol:* ara::tsync::PureLocalTB::SetUserData(const ara::core::Vector< std::uint8\_t > &userData)

*Syntax:* static void ara::tsync::PureLocalTB< ID, ReferenceClock >::SetUserData (const ara::core::Vector< std::uint8\_t > &userData);

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Platform

*Symbol:* ara::tsync::PureLocalTB::UpdateTime(std::chrono::time\_point< PureLocalTB, Duration > time

*Template param:* Duration The duration type of the time point passed as

c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00011,](#page-18-8) [RS\\_TS\\_00002,](#page-17-6) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00009,](#page-17-2)*

*Parameters (in):* dur The duration after which the result will be ready.

*Return value:* ara::core::Future< std::uint32\_t > A future referring to the shared state created by this

*Parameters (in):* timePoint The time information to be set.

*Description:* A method that can be used to set a new time value for the clock.

*Symbol:* ara::tsync::PureLocalTB::StartTimer(Duration dur, std::uint32\_t callID)

*Description:* Method that can be used to asynchronously wait for a timer event.

SynchMasterTB

**Figure 8.2: Class Diagram of the SynchMasterTB.**

— AUTOSAR CONFIDENTIAL —

SetTime(timePoint : std::chrono::time point<SynchMasterTB, Duration>) : void UpdateTime(timePoint : std::chrono::time point<SynchMasterTB, Duration>) : void

StartTimer(dur : Duration, callID : std::uint32 t) : ara::core::Future<std::uint32 t>

*Syntax:* template <typename Duration = duration>

static void ara::tsync::PureLocalTB< ID, ReferenceClock >::UpdateTime

parameter.

static ara::core::Future<std::uint32\_t> ara::tsync::PureLocalTB< ID, ReferenceClock >::StartTimer (Duration dur, std::uint32\_t callID);

callID An ID that helps to identify, which timer returned.

call. : API signature

ID : SynchMasterIdentity

ReferenceClock

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

(std::chrono::time\_point< PureLocalTB, Duration > timePoint);

*Kind:* function

*Return value:* None

**[SWS\_TS\_00391]**{DRAFT} d

*Kind:* function

<span id="page-58-1"></span>*[RS\\_TS\\_00002\)](#page-17-6)*

Point) *Scope:* struct ara::tsync::PureLocalTB

*Header file:* #include "ara/tsync/pure\_local\_tb.h"

*Scope:* struct ara::tsync::PureLocalTB

*Header file:* #include "ara/tsync/pure\_local\_tb.h"

<span id="page-58-0"></span>**8.2.2.2 SynchMasterTB::SynchMasterTB**

now() : std::chrono::time point<SynchMasterTB, Duration>

GetTimeBaseStatus() : TimeBaseStatus<SynchMasterTB> FindResource(instanceSpecifier : ara::core::InstanceSpecifier) : bool SetUserData(userData : ara::core::Vector<std::uint8 t>&) : void

SetRateCorrection(rateCorrection : double) : void

c*[\(RS\\_TS\\_00016,](#page-18-0) [RS\\_TS\\_00017\)](#page-18-7)*

GetType() : TimeBaseType

GetRateDeviation() : double

59 of 97

*Syntax:* template <typename Duration = duration>

Platform

between different manifestations of the Synch

The clock that is internally used to measure

progress of time. Defaults to the std::chrono::steady\_clock.

SynchMasterIdentity ID The SynchMasterIdentity used to locally distinguish

MasterTB

distributed to foreign clocks. In order to be able to use any type of SynchMasterTB, they need to be configured by calling the FindResource() method with an appropriate InstanceSpecifier.

<span id="page-59-3"></span>**[SWS\_TS\_00385]**{DRAFT} d

*Symbol:* ara::tsync::SynchMasterTB *Scope:* namespace ara::tsync

*Syntax:* template <SynchMasterIdentity ID, typename ReferenceClock =

*Description:* SynchMasterTBs can be used to provide clock information via clock resources that are

*Syntax:* using ara::tsync::SynchMasterTB< ID, ReferenceClock >::duration =

*Syntax:* using ara::tsync::SynchMasterTB< ID, ReferenceClock >::period =

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Description:* Member type alias to express the default period of durations used by this clock. .

*Description:* Member type alias to express the default unit of durations used by this clock. .

std::chrono::nanoseconds;

std::chrono::steady\_clock> struct SynchMasterTB {...};

typename ReferenceClock = std::chrono::steady\_clock

*Header file:* #include "ara/tsync/synch\_master\_tb.h"

*Symbol:* ara::tsync::SynchMasterTB::duration *Scope:* struct ara::tsync::SynchMasterTB *Derived from:* std::chrono::nanoseconds

*Header file:* #include "ara/tsync/synch\_master\_tb.h"

*Symbol:* ara::tsync::SynchMasterTB::period *Scope:* struct ara::tsync::SynchMasterTB

*Header file:* #include "ara/tsync/synch\_master\_tb.h"

duration::period;

*Kind:* struct

*Template param:*

<span id="page-59-1"></span>c*[\(RS\\_TS\\_00029\)](#page-20-0)*

c*[\(RS\\_TS\\_00023\)](#page-19-2)*

<span id="page-59-0"></span>c*[\(RS\\_TS\\_00023\)](#page-19-2)*

60 of 97

**[SWS\_TS\_00370]**{DRAFT} d

*Kind:* type alias

<span id="page-59-2"></span>**[SWS\_TS\_00372]**{DRAFT} d

*Kind:* type alias

*Derived from:* duration::period

**[SWS\_TS\_00345]**{DRAFT} d

Platform

*Kind:* type alias

<span id="page-60-2"></span>c*[\(RS\\_TS\\_00022\)](#page-19-1)*

<span id="page-60-1"></span>c*[\(RS\\_TS\\_00023\)](#page-19-2)*

c*[\(RS\\_TS\\_00023\)](#page-19-2)*

61 of 97

*Derived from:* ReferenceClock

**[SWS\_TS\_00371]**{DRAFT} d

*Kind:* type alias

*Derived from:* duration::rep

**[SWS\_TS\_00343]**{DRAFT} d

*Kind:* type alias

<span id="page-60-0"></span>**[SWS\_TS\_00352]**{DRAFT} d

*Kind:* function

*Symbol:* ara::tsync::SynchMasterTB::referenceClock

*Header file:* #include "ara/tsync/synch\_master\_tb.h"

= ReferenceClock;

*Description:* Member type alias to store the ReferenceClock type .

duration::rep;

*Header file:* #include "ara/tsync/synch\_master\_tb.h"

*Symbol:* ara::tsync::SynchMasterTB::time\_point *Scope:* struct ara::tsync::SynchMasterTB

*Header file:* #include "ara/tsync/synch\_master\_tb.h"

*Scope:* struct ara::tsync::SynchMasterTB

*Derived from:* std::chrono::time\_point<SynchMasterTB, duration>

*Description:* Member type alias to express the time\_point type used by this clock. .

*Syntax:* using ara::tsync::SynchMasterTB< ID, ReferenceClock >::referenceClock

*Syntax:* using ara::tsync::SynchMasterTB< ID, ReferenceClock >::rep =

*Description:* Member type alias to express the default type of durations used by this clock. .

*Syntax:* using ara::tsync::SynchMasterTB< ID, ReferenceClock >::time\_point = std::chrono::time\_point<SynchMasterTB, duration>;

*Symbol:* ara::tsync::SynchMasterTB::FindResource(ara::core::InstanceSpecifier instanceSpecifier)

*Syntax:* static bool ara::tsync::SynchMasterTB< ID, ReferenceClock >::Find

*Parameters (in):* instanceSpecifier An ID that allow querying for a SynchMasterTB

5

— AUTOSAR CONFIDENTIAL —

Resource (ara::core::InstanceSpecifier instanceSpecifier);

configuration.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Scope:* struct ara::tsync::SynchMasterTB

*Symbol:* ara::tsync::SynchMasterTB::rep *Scope:* struct ara::tsync::SynchMasterTB Platform

specifier, could be successfully obtained, otherwise

4 *Return value:* bool True if the resource, belonging to the instance

*Syntax:* static double ara::tsync::SynchMasterTB< ID, ReferenceClock >::GetRate

*Syntax:* static TimeBaseStatus<SynchMasterTB> ara::tsync::SynchMasterTB< ID, ReferenceClock >::GetTimeBaseStatus ();

*Return value:* TimeBaseStatus< SynchMasterTB > A clock specific TimeBaseStatus that contains all

*Description:* Method to obtain a snapshot of the current state of the clock. This includes status flags, clock

*Syntax:* static constexpr TimeBaseType ara::tsync::SynchMasterTB< ID, Reference

5

— AUTOSAR CONFIDENTIAL —

*Return value:* TimeBaseType Always returns TimeBaseType::kSynchMaster

configuration and the actual time value.

the relevant clock information.

TBType for SynchMasterTBs.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Header file:* #include "ara/tsync/synch\_master\_tb.h"

<span id="page-61-0"></span>c*[\(RS\\_TS\\_00005\)](#page-17-4)*

c*[\(RS\\_TS\\_00018\)](#page-18-6)*

<span id="page-61-2"></span>c*[\(RS\\_TS\\_00021\)](#page-19-0)*

62 of 97

**[SWS\_TS\_00346]**{DRAFT} d

*Kind:* function

**[SWS\_TS\_00350]**{DRAFT} d

<span id="page-61-1"></span>**[SWS\_TS\_00351]**{DRAFT} d

*Kind:* function

*Kind:* function

*Description:* Method that can be used to configure a SynchMasterTB.

*Symbol:* ara::tsync::SynchMasterTB::GetRateDeviation()

Deviation ();

*Description:* Method to obtain the current rate deviation of the clock.

*Symbol:* ara::tsync::SynchMasterTB::GetTimeBaseStatus()

*Scope:* struct ara::tsync::SynchMasterTB

*Header file:* #include "ara/tsync/synch\_master\_tb.h"

*Symbol:* ara::tsync::SynchMasterTB::GetType() *Scope:* struct ara::tsync::SynchMasterTB

*Header file:* #include "ara/tsync/synch\_master\_tb.h"

Clock >::GetType ();

*Header file:* #include "ara/tsync/synch\_master\_tb.h"

*Return value:* double The current rate deviation.

*Scope:* struct ara::tsync::SynchMasterTB

false.

Platform

The current time as clock specific time point.

slower, whilst 2.0 is 2 times faster.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

4

static std::chrono::time\_point<SynchMasterTB, Duration> ara::tsync::SynchMasterTB< ID, ReferenceClock >::now ();

<span id="page-62-0"></span>**[SWS\_TS\_00154]**{DRAFT} dThe time point offered shall be relative to the clock of the SynchMasterTB, from which this method is called.c*[\(RS\\_TS\\_00029,](#page-20-0) [RS\\_TS\\_00002\)](#page-17-6)*

*Syntax:* static void ara::tsync::SynchMasterTB< ID, ReferenceClock >::SetRate

*Parameters (in):* rateCorrection The rate correction to be applied. 0.5 is two times

*Symbol:* ara::tsync::SynchMasterTB::SetTime(std::chrono::time\_point< SynchMasterTB, Duration > time

5

— AUTOSAR CONFIDENTIAL —

static void ara::tsync::SynchMasterTB< ID, ReferenceClock >::SetTime (std::chrono::time\_point< SynchMasterTB, Duration > timePoint);

*Description:* This method can be used to set the rate correction that will be applied to time values.

*Symbol:* ara::tsync::SynchMasterTB::SetRateCorrection(double rateCorrection)

Correction (double rateCorrection);

*Description:* Method to obtain the TimeBaseType.

*Symbol:* ara::tsync::SynchMasterTB::now() *Scope:* struct ara::tsync::SynchMasterTB

*Return value:* std::chrono::time\_point< SynchMaster TB, Duration >

*Header file:* #include "ara/tsync/synch\_master\_tb.h" *Description:* Method to obtain the clocks current time.

*Scope:* struct ara::tsync::SynchMasterTB

*Header file:* #include "ara/tsync/synch\_master\_tb.h"

<span id="page-62-2"></span>c*[\(RS\\_TS\\_00029,](#page-20-0) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00018\)](#page-18-6)*

Point) *Scope:* struct ara::tsync::SynchMasterTB

*Syntax:* template <typename Duration = duration>

*Syntax:* template <typename Duration = duration>

<span id="page-62-1"></span>c*[\(RS\\_TS\\_00029,](#page-20-0) [RS\\_TS\\_00022\)](#page-19-1)*

c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00005\)](#page-17-4)*

<span id="page-62-3"></span>**[SWS\_TS\_00349]**{DRAFT} d

*Kind:* function

*Return value:* None

**[SWS\_TS\_00347]**{DRAFT} d

*Kind:* function

63 of 97

**[SWS\_TS\_00153]**{DRAFT} d

*Kind:* function

Platform

parameter.

4 *Template param:* Duration The duration type of the time point passed as

*Description:* A method that can be used to set a new time value for the clock. Setting a new time also

*Symbol:* ara::tsync::SynchMasterTB::SetUserData(const ara::core::Vector< std::uint8\_t > &userData)

*Syntax:* static void ara::tsync::SynchMasterTB< ID, ReferenceClock >::SetUser

*Symbol:* ara::tsync::SynchMasterTB::UpdateTime(std::chrono::time\_point< SynchMasterTB, Duration >

*Template param:* Duration The duration type of the time point passed as

*Description:* A method that can be used to set a new time value for the clock. The clock value is only

c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00011,](#page-18-8) [RS\\_TS\\_00029,](#page-20-0) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00009\)](#page-17-2)*

— AUTOSAR CONFIDENTIAL —

updated locally, transmission on the bus will happen in the next cycle.

*Parameters (in):* timePoint The time information to be set.

static void ara::tsync::SynchMasterTB< ID, ReferenceClock >::Update Time (std::chrono::time\_point< SynchMasterTB, Duration > timePoint);

parameter.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Data (const ara::core::Vector< std::uint8\_t > &userData);

*Parameters (in):* timePoint The time information to be set.

triggers transmission on the bus.

*Parameters (in):* userData The user data to be set.

*Return value:* None

c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-63-1"></span>**[SWS\_TS\_00353]**{DRAFT} d

*Kind:* function

*Return value:* None

<span id="page-63-0"></span>**[SWS\_TS\_00348]**{DRAFT} d

*Kind:* function

*Return value:* None

<span id="page-63-2"></span>**[SWS\_TS\_00392]**{DRAFT} d

64 of 97

*Header file:* #include "ara/tsync/synch\_master\_tb.h"

*Scope:* struct ara::tsync::SynchMasterTB

*Header file:* #include "ara/tsync/synch\_master\_tb.h" *Description:* Method that can be used to set user data.

c*[\(RS\\_TS\\_00029,](#page-20-0) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00015\)](#page-18-5)*

timePoint) *Scope:* struct ara::tsync::SynchMasterTB

*Header file:* #include "ara/tsync/synch\_master\_tb.h"

*Syntax:* template <typename Duration = duration>

Platform

static ara::core::Future<std::uint32\_t> ara::tsync::SynchMasterTB< ID, ReferenceClock >::StartTimer (Duration dur, std::uint32\_t callID);

callID An ID that helps to identify, which timer returned.

TimeBaseNotification (MasterTBProviderNotification< SynchMasterTB >

will be notified about the availability of a new data

ID : SynchSlaveIdentity ReferenceClock

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

block recorded for the Time Base

call. : API signature

*Kind:* function

*Scope:* struct ara::tsync::SynchMasterTB

*Header file:* #include "ara/tsync/synch\_master\_tb.h"

*Scope:* struct ara::tsync::SynchMasterTB

*Header file:* #include "ara/tsync/synch\_master\_tb.h"

c*[\(RS\\_TS\\_00016,](#page-18-0) [RS\\_TS\\_00017\)](#page-18-7)*

<span id="page-64-1"></span>**[SWS\_TS\_00429]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_TS\\_00034,](#page-20-2) [RS\\_TS\\_00029\)](#page-20-0)*

GetType() : TimeBaseType

GetRateDeviation() : double

<span id="page-64-2"></span>**[SWS\_TS\_00382]**{DRAFT} d

65 of 97

<span id="page-64-0"></span>**8.2.2.3 SynchSlaveTB::SynchSlaveTB**

now() : std::chrono::time point<SynchSlaveTB, Duration>

GetTimeBaseStatus() : TimeBaseStatus<SynchSlaveTB> FindResource(instanceSpecifier : ara::core::InstanceSpecifier) : bool

*Syntax:* template <typename Duration = duration>

*Symbol:* ara::tsync::SynchMasterTB::StartTimer(Duration dur, std::uint32\_t callID)

*Description:* Method that can be used to asynchronously wait for a timer event.

&timeBaseProviderNotification);

*Description:* Method that can be used by Master applications to receive time sync parameters.

SynchSlaveTB

**Figure 8.3: Class Diagram of the SynchSlaveTB.**

— AUTOSAR CONFIDENTIAL —

StartTimer(dur : Duration, callID : std::uint32 t) : ara::core::Future<std::uint32 t>

*Parameters (in):* dur The duration after which the result will be ready.

*Symbol:* ara::tsync::SynchMasterTB::RegisterTimeBaseNotification(MasterTBProviderNotification< SynchMasterTB > &timeBaseProviderNotification)

*Syntax:* static void ara::tsync::SynchMasterTB< ID, ReferenceClock >::Register

*Parameters (in):* timeBaseProviderNotification Master (Validator) Application notification object that

*Return value:* ara::core::Future< std::uint32\_t > A future referring to the shared state created by this

Platform

between different manifestations of the SynchSlave

The clock that is internally used to measure

progress of time. Defaults to the std::chrono::steady\_clock.

SynchSlaveIdentity ID The SynchSlaveIdentity used to locally distinguish

TB

to a foreign clock. In order to be able to use any type of SynchSlaveTB, they need to be configured by calling the FindResource() method with an appropriate InstanceSpecifier.

*Kind:* struct

*Template param:*

<span id="page-65-1"></span>c*[\(RS\\_TS\\_00030\)](#page-20-1)*

c*[\(RS\\_TS\\_00023\)](#page-19-2)*

<span id="page-65-0"></span>c*[\(RS\\_TS\\_00023\)](#page-19-2)*

66 of 97

**[SWS\_TS\_00367]**{DRAFT} d

*Kind:* type alias

<span id="page-65-2"></span>**[SWS\_TS\_00369]**{DRAFT} d

*Kind:* type alias

*Derived from:* duration::period

**[SWS\_TS\_00378]**{DRAFT} d

*Symbol:* ara::tsync::SynchSlaveTB *Scope:* namespace ara::tsync

*Syntax:* template <SynchSlaveIdentity ID, typename ReferenceClock =

*Description:* SynchSlaveTBs can be used to abstract clock information from clock resources that are synced

*Syntax:* using ara::tsync::SynchSlaveTB< ID, ReferenceClock >::duration =

*Description:* Member type alias to express the default unit of durations used by this clock. .

*Syntax:* using ara::tsync::SynchSlaveTB< ID, ReferenceClock >::period =

*Description:* Member type alias to express the default period of durations used by this clock. .

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

std::chrono::nanoseconds;

std::chrono::steady\_clock> struct SynchSlaveTB {...};

typename ReferenceClock = std::chrono::steady\_clock

*Header file:* #include "ara/tsync/synch\_slave\_tb.h"

*Symbol:* ara::tsync::SynchSlaveTB::duration *Scope:* struct ara::tsync::SynchSlaveTB *Derived from:* std::chrono::nanoseconds

*Header file:* #include "ara/tsync/synch\_slave\_tb.h"

*Symbol:* ara::tsync::SynchSlaveTB::period *Scope:* struct ara::tsync::SynchSlaveTB

*Header file:* #include "ara/tsync/synch\_slave\_tb.h"

duration::period;

Platform

*Kind:* type alias

<span id="page-66-1"></span>c*[\(RS\\_TS\\_00022\)](#page-19-1)*

<span id="page-66-2"></span>c*[\(RS\\_TS\\_00023\)](#page-19-2)*

c*[\(RS\\_TS\\_00023\)](#page-19-2)*

67 of 97

*Derived from:* ReferenceClock

**[SWS\_TS\_00368]**{DRAFT} d

*Kind:* type alias

*Derived from:* duration::rep

**[SWS\_TS\_00410]**{DRAFT} d

*Kind:* type alias

<span id="page-66-0"></span>**[SWS\_TS\_00381]**{DRAFT} d

*Kind:* function

*Symbol:* ara::tsync::SynchSlaveTB::referenceClock

ReferenceClock;

duration::rep;

*Header file:* #include "ara/tsync/synch\_slave\_tb.h"

*Symbol:* ara::tsync::SynchSlaveTB::time\_point *Scope:* struct ara::tsync::SynchSlaveTB

*Header file:* #include "ara/tsync/synch\_slave\_tb.h"

*Scope:* struct ara::tsync::SynchSlaveTB

*Derived from:* std::chrono::time\_point<SynchSlaveTB, duration>

*Description:* Member type alias to store the ReferenceClock type .

*Syntax:* using ara::tsync::SynchSlaveTB< ID, ReferenceClock >::referenceClock =

*Syntax:* using ara::tsync::SynchSlaveTB< ID, ReferenceClock >::rep =

*Description:* Member type alias to express the default type of durations used by this clock. .

*Syntax:* using ara::tsync::SynchSlaveTB< ID, ReferenceClock >::time\_point = std::chrono::time\_point<SynchSlaveTB, duration>;

*Symbol:* ara::tsync::SynchSlaveTB::FindResource(ara::core::InstanceSpecifier instanceSpecifier)

*Syntax:* static bool ara::tsync::SynchSlaveTB< ID, ReferenceClock >::Find

*Parameters (in):* instanceSpecifier An ID that allow querying for a SynchSlaveTB

5

— AUTOSAR CONFIDENTIAL —

Resource (ara::core::InstanceSpecifier instanceSpecifier);

configuration.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Description:* Member type alias to express the time\_point type used by this clock .

*Scope:* struct ara::tsync::SynchSlaveTB

*Symbol:* ara::tsync::SynchSlaveTB::rep *Scope:* struct ara::tsync::SynchSlaveTB

*Header file:* #include "ara/tsync/synch\_slave\_tb.h"

Platform

specifier, could be successfully obtained, otherwise

4 *Return value:* bool True if the resource, belonging to the instance

*Syntax:* static double ara::tsync::SynchSlaveTB< ID, ReferenceClock >::GetRate

*Syntax:* static TimeBaseStatus<SynchSlaveTB> ara::tsync::SynchSlaveTB< ID, ReferenceClock >::GetTimeBaseStatus ();

*Return value:* TimeBaseStatus< SynchSlaveTB > A clock specific TimeBaseStatus that contains all

*Description:* Method to obtain a snapshot of the current state of the clock. This includes status flags, clock

*Syntax:* static constexpr TimeBaseType ara::tsync::SynchSlaveTB< ID, Reference

*Return value:* TimeBaseType Always returns TimeBaseType::kSynchSlaveTBType

5

— AUTOSAR CONFIDENTIAL —

configuration and the actual time value.

the relevant clock information.

for SynchSlaveTBs.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Header file:* #include "ara/tsync/synch\_slave\_tb.h"

<span id="page-67-0"></span>c*[\(RS\\_TS\\_00005\)](#page-17-4)*

c*[\(RS\\_TS\\_00018\)](#page-18-6)*

<span id="page-67-2"></span>c*[\(RS\\_TS\\_00021\)](#page-19-0)*

68 of 97

**[SWS\_TS\_00411]**{DRAFT} d

*Kind:* function

**[SWS\_TS\_00379]**{DRAFT} d

<span id="page-67-1"></span>**[SWS\_TS\_00380]**{DRAFT} d

*Kind:* function

*Kind:* function

*Description:* Method that can be used to configure a SynchSlaveTB.

*Symbol:* ara::tsync::SynchSlaveTB::GetRateDeviation()

Deviation ();

*Symbol:* ara::tsync::SynchSlaveTB::GetTimeBaseStatus()

*Scope:* struct ara::tsync::SynchSlaveTB

*Header file:* #include "ara/tsync/synch\_slave\_tb.h"

*Symbol:* ara::tsync::SynchSlaveTB::GetType() *Scope:* struct ara::tsync::SynchSlaveTB

*Header file:* #include "ara/tsync/synch\_slave\_tb.h"

Clock >::GetType ();

*Description:* Method to obtain the current rate deviation of the clock.

*Return value:* double The current rate deviation.

*Scope:* struct ara::tsync::SynchSlaveTB

*Header file:* #include "ara/tsync/synch\_slave\_tb.h"

false.

Platform

The current time as clock specific time point.

4

static std::chrono::time\_point<SynchSlaveTB, Duration> ara::tsync::SynchSlaveTB< ID, ReferenceClock >::now ();

static ara::core::Future<std::uint32\_t> ara::tsync::SynchSlaveTB< ID, ReferenceClock >::StartTimer (Duration dur, std::uint32\_t callID);

callID An ID that helps to identify, which timer returned.

TimeBaseNotification (SlaveTBProviderNotification< SynchSlaveTB >

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

call. : API signature

*Description:* Method to obtain the TimeBaseType.

*Symbol:* ara::tsync::SynchSlaveTB::now() *Scope:* struct ara::tsync::SynchSlaveTB

*Return value:* std::chrono::time\_point< SynchSlave TB, Duration >

*Header file:* #include "ara/tsync/synch\_slave\_tb.h" *Description:* Method to obtain the clocks current time.

*Scope:* struct ara::tsync::SynchSlaveTB

*Header file:* #include "ara/tsync/synch\_slave\_tb.h"

*Scope:* struct ara::tsync::SynchSlaveTB

*Syntax:* template <typename Duration = duration>

*Symbol:* ara::tsync::SynchSlaveTB::StartTimer(Duration dur, std::uint32\_t callID)

*Description:* Method that can be used to asynchronously wait for a timer event.

SlaveTB > &timeBaseProviderNotification)

&timeBaseProviderNotification);

*Parameters (in):* dur The duration after which the result will be ready.

*Return value:* ara::core::Future< std::uint32\_t > A future referring to the shared state created by this

*Symbol:* ara::tsync::SynchSlaveTB::RegisterTimeBaseNotification(SlaveTBProviderNotification< Synch

*Syntax:* static void ara::tsync::SynchSlaveTB< ID, ReferenceClock >::Register

5

— AUTOSAR CONFIDENTIAL —

*Syntax:* template <typename Duration = duration>

<span id="page-68-0"></span>c*[\(RS\\_TS\\_00030,](#page-20-1) [RS\\_TS\\_00022\)](#page-19-1)*

c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00005\)](#page-17-4)*

<span id="page-68-2"></span>c*[\(RS\\_TS\\_00016,](#page-18-0) [RS\\_TS\\_00017\)](#page-18-7)*

**[SWS\_TS\_00418]**{DRAFT} d

*Kind:* function

69 of 97

<span id="page-68-1"></span>**[SWS\_TS\_00393]**{DRAFT} d

*Kind:* function

**[SWS\_TS\_00031]**{DRAFT} d

*Kind:* function

Platform

recorded for the Time Base

notified about the availability of a new data block

ID : OffsetMasterIdentity

between different manifestations of the OffsetMaster

progress in time. The offset value will be applied to

time\_points provided by this clock.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

ReferenceClock

4 *Parameters (in):* timeBaseProviderNotification Slave Application notification object that will be

**[SWS\_TS\_00091]**{DRAFT} dThe time point offered shall be relative to the epoch of the SynchSlaveTB, from which this method is called.c*[\(RS\\_TS\\_00030,](#page-20-1) [RS\\_TS\\_00002\)](#page-17-6)*

**Figure 8.4: Class Diagram of the OffsetMasterTB.**

5

— AUTOSAR CONFIDENTIAL —

OffsetMasterIdentity ID The OffsetMasterIdentity used to locally distinguish

TB

typename ReferenceClock The clock that is internally used to measure

*Syntax:* template <OffsetMasterIdentity ID, typename ReferenceClock>

struct OffsetMasterTB {...};

*Description:* Method that can be used by Slave applications to receive time sync parameters.

OffsetMasterTB

SetTime(timePoint : std::chrono::time point<SynchMasterTB, Duration>) : void UpdateTime(timePoint : std::chrono::time point<SynchMasterTB, Duration>) : void

StartTimer(dur : Duration, callID : std::uint32 t) : ara::core::Future<std::uint32 t>

*Return value:* None

<span id="page-69-1"></span>c*[\(RS\\_TS\\_00034,](#page-20-2) [RS\\_TS\\_00030\)](#page-20-1)*

GetType() : TimeBaseType

GetRateDeviation() : double

<span id="page-69-2"></span>**[SWS\_TS\_00386]**{DRAFT} d

*Symbol:* ara::tsync::OffsetMasterTB *Scope:* namespace ara::tsync

*Header file:* #include "ara/tsync/offset\_master\_tb.h"

*Kind:* struct

*Template param:*

70 of 97

GetOffset() : std::chrono::nanoseconds

SetRateCorrection(rateCorrection : double) : void

*Header file:* #include "ara/tsync/synch\_slave\_tb.h"

<span id="page-69-0"></span>**8.2.2.4 OffsetMasterTB::OffsetMasterTB**

now() : std::chrono::time point<SynchMasterTB, Duration> SetOffset(offsetDuration : std::chrono::nanoseconds) : void

GetTimeBaseStatus() : TimeBaseStatus<SynchMasterTB> FindResource(instanceSpecifier : ara::core::InstanceSpecifier) : bool SetUserData(userData : ara::core::Vector<std::uint8 t>&) : void

Platform

4 *Description:* OffsetMasterTBs can be used to provide clock information by adding an offset to an already

*Syntax:* using ara::tsync::OffsetMasterTB< ID, ReferenceClock >::duration =

*Syntax:* using ara::tsync::OffsetMasterTB< ID, ReferenceClock >::period =

*Syntax:* using ara::tsync::OffsetMasterTB< ID, ReferenceClock >::referenceClock

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Description:* Member type alias to express the default period of durations used by this clock. .

*Description:* Member type alias to express the default unit of durations used by this clock. .

std::chrono::nanoseconds;

<span id="page-70-3"></span>c*[\(RS\\_TS\\_00029\)](#page-20-0)*

c*[\(RS\\_TS\\_00023\)](#page-19-2)*

c*[\(RS\\_TS\\_00023\)](#page-19-2)*

**[SWS\_TS\_00360]**{DRAFT} d

*Kind:* type alias

<span id="page-70-1"></span>**[SWS\_TS\_00358]**{DRAFT} d

*Kind:* type alias

*Derived from:* duration::period

<span id="page-70-0"></span>**[SWS\_TS\_00115]**{DRAFT} d

*Kind:* type alias

*Derived from:* ReferenceClock

**[SWS\_TS\_00359]**{DRAFT} d

71 of 97

*Symbol:* ara::tsync::OffsetMasterTB::duration *Scope:* struct ara::tsync::OffsetMasterTB *Derived from:* std::chrono::nanoseconds

*Header file:* #include "ara/tsync/offset\_master\_tb.h"

*Symbol:* ara::tsync::OffsetMasterTB::period *Scope:* struct ara::tsync::OffsetMasterTB

*Header file:* #include "ara/tsync/offset\_master\_tb.h"

*Symbol:* ara::tsync::OffsetMasterTB::referenceClock

*Header file:* #include "ara/tsync/offset\_master\_tb.h"

<span id="page-70-2"></span>c*[\(RS\\_TS\\_00009,](#page-17-2) [RS\\_TS\\_00029,](#page-20-0) [RS\\_TS\\_00026\)](#page-19-3)*

= ReferenceClock;

*Description:* Member type alias to store the ReferenceClock type. .

*Scope:* struct ara::tsync::OffsetMasterTB

duration::period;

existing clock resource and and distributing the result to foreign clocks. In order to be able to use any type of OffsetMasterTB, they need to be configured by calling the FindResource() method with an instanceSpecifier that allows the mapping to the locally configured resource.

Platform

*Kind:* type alias

*Derived from:* duration::rep

<span id="page-71-2"></span>**[SWS\_TS\_00412]**{DRAFT} d

*Kind:* type alias

**[SWS\_TS\_00387]**{DRAFT} d

c*[\(RS\\_TS\\_00016,](#page-18-0) [RS\\_TS\\_00017\)](#page-18-7)*

<span id="page-71-0"></span>**[SWS\_TS\_00114]**{DRAFT} d

72 of 97

*Kind:* function

c*[\(RS\\_TS\\_00023\)](#page-19-2)*

<span id="page-71-1"></span>c*[\(RS\\_TS\\_00023\)](#page-19-2)*

*Symbol:* ara::tsync::OffsetMasterTB::rep *Scope:* struct ara::tsync::OffsetMasterTB

duration::rep;

*Header file:* #include "ara/tsync/offset\_master\_tb.h"

*Symbol:* ara::tsync::OffsetMasterTB::time\_point *Scope:* struct ara::tsync::OffsetMasterTB

*Header file:* #include "ara/tsync/offset\_master\_tb.h"

*Scope:* struct ara::tsync::OffsetMasterTB

*Header file:* #include "ara/tsync/offset\_master\_tb.h"

*Description:* Method that can be used to configure a OffsetMasterTB.

*Derived from:* std::chrono::time\_point<OffsetMasterTB, duration>

*Description:* Member type alias to express the time\_point type used by this clock. .

*Syntax:* using ara::tsync::OffsetMasterTB< ID, ReferenceClock >::rep =

*Syntax:* using ara::tsync::OffsetMasterTB< ID, ReferenceClock >::time\_point = std::chrono::time\_point<OffsetMasterTB, duration>;

*Symbol:* ara::tsync::OffsetMasterTB::FindResource(ara::core::InstanceSpecifier instanceSpecifier)

*Syntax:* static bool ara::tsync::OffsetMasterTB< ID, ReferenceClock >::Find

*Parameters (in):* instanceSpecifier An ID that allow querying for an OffsetMasterTB

*Return value:* bool True if the resource, belonging to the instance

— AUTOSAR CONFIDENTIAL —

Resource (ara::core::InstanceSpecifier instanceSpecifier);

configuration.

false. : API signature

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

specifier, could be successfully obtained, otherwise

*Description:* Member type alias to express the default type of durations used by this clock. .

Platform

*Kind:* function

<span id="page-72-0"></span>**[SWS\_TS\_00112]**{DRAFT} d

*Kind:* function

*Return value:* None

**[SWS\_TS\_00084]**{DRAFT} d

**[SWS\_TS\_00329]**{DRAFT} d

*Kind:* function

<span id="page-72-3"></span>c*[\(RS\\_TS\\_00018\)](#page-18-6)*

73 of 97

c*[\(RS\\_TS\\_00012\)](#page-18-4)*

*Symbol:* ara::tsync::OffsetMasterTB::GetOffset() *Scope:* struct ara::tsync::OffsetMasterTB

*Header file:* #include "ara/tsync/offset\_master\_tb.h"

*Scope:* struct ara::tsync::OffsetMasterTB

*Header file:* #include "ara/tsync/offset\_master\_tb.h" *Description:* Method to set a new offset value for the clock.

<span id="page-72-1"></span>c*[\(RS\\_TS\\_00013,](#page-18-3) [RS\\_TS\\_00029,](#page-20-0) [RS\\_TS\\_00026\)](#page-19-3)*

<span id="page-72-2"></span>TB.c*[\(RS\\_TS\\_00029,](#page-20-0) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00013\)](#page-18-3)*

*Symbol:* ara::tsync::OffsetMasterTB::GetRateDeviation()

RateDeviation ();

*Description:* Method to obtain the current rate deviation of the clock.

*Return value:* double The current rate deviation.

*Scope:* struct ara::tsync::OffsetMasterTB

*Header file:* #include "ara/tsync/offset\_master\_tb.h"

*Description:* Method to obtain the current offset value of the clock.

*Syntax:* static std::chrono::nanoseconds ara::tsync::OffsetMasterTB< ID,

*Return value:* std::chrono::nanoseconds The current offset value in nanoseconds.

*Symbol:* ara::tsync::OffsetMasterTB::SetOffset(std::chrono::nanoseconds offsetDuration)

*Parameters (in):* offsetDuration The offset value to be set.

*Syntax:* static void ara::tsync::OffsetMasterTB< ID, ReferenceClock >::Set Offset (std::chrono::nanoseconds offsetDuration);

**[SWS\_TS\_00113]**{DRAFT} dImplementation of SetOffset() method in the OffsetMasterTB shall check if the TBR is configured to act as Global Time Base and in case it is, it shall set the Offset which will be relative to the underlying Synchronized

*Syntax:* static double ara::tsync::OffsetMasterTB< ID, ReferenceClock >::Get

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

ReferenceClock >::GetOffset ();

Platform

*Kind:* function

*Return value:* None

**[SWS\_TS\_00330]**{DRAFT} d

*Kind:* function

<span id="page-73-0"></span>c*[\(RS\\_TS\\_00021\)](#page-19-0)*

**[SWS\_TS\_00327]**{DRAFT} d

*Kind:* function

*Return value:* None

**[SWS\_TS\_00326]**{DRAFT} d

74 of 97

*Scope:* struct ara::tsync::OffsetMasterTB

*Header file:* #include "ara/tsync/offset\_master\_tb.h"

<span id="page-73-1"></span>c*[\(RS\\_TS\\_00029,](#page-20-0) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00018\)](#page-18-6)*

*Scope:* struct ara::tsync::OffsetMasterTB

(); *Return value:* TimeBaseStatus< OffsetMasterTB,

*Symbol:* ara::tsync::OffsetMasterTB::GetTimeBaseStatus()

referenceClock >

*Header file:* #include "ara/tsync/offset\_master\_tb.h"

Point) *Scope:* struct ara::tsync::OffsetMasterTB

*Header file:* #include "ara/tsync/offset\_master\_tb.h"

*Syntax:* template <typename Duration = duration>

*Syntax:* static TimeBaseStatus<OffsetMasterTB, referenceClock>

configuration and the actual time value.

*Description:* Method to obtain a snapshot of the current state of the clock. This includes status flags, clock

*Symbol:* ara::tsync::OffsetMasterTB::SetTime(std::chrono::time\_point< OffsetMasterTB, Duration > time

*Template param:* Duration The duration type of the time point passed as

*Description:* A method that can be used to set a new time value for the clock. Setting a new time also

— AUTOSAR CONFIDENTIAL —

*Parameters (in):* timePoint The time information to be set.

triggers transmission on the bus.

<span id="page-73-2"></span>c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00007,](#page-17-5) [RS\\_TS\\_00009\)](#page-17-2)*

*Symbol:* ara::tsync::OffsetMasterTB::SetRateCorrection(double rateCorrection)

Correction (double rateCorrection); *Parameters (in):* rateCorrection The rate correction to be applied.

*Description:* This method can be used to set the rate correction that will be applied to time values.

*Syntax:* static void ara::tsync::OffsetMasterTB< ID, ReferenceClock >::SetRate

ara::tsync::OffsetMasterTB< ID, ReferenceClock >::GetTimeBaseStatus

static void ara::tsync::OffsetMasterTB< ID, ReferenceClock >::SetTime (std::chrono::time\_point< OffsetMasterTB, Duration > timePoint);

parameter.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

A clock specific TimeBaseStatus that contains all

the relevant clock information.

Platform

TBType for OffsetMasterTBs.

*Kind:* function

c*[\(RS\\_TS\\_00029,](#page-20-0) [RS\\_TS\\_00022\)](#page-19-1)*

<span id="page-74-1"></span>**[SWS\_TS\_00342]**{DRAFT} d

*Kind:* function

*Return value:* None

<span id="page-74-0"></span>**[SWS\_TS\_00151]**{DRAFT} d

<span id="page-74-2"></span>c*[\(RS\\_TS\\_00029,](#page-20-0) [RS\\_TS\\_00002\)](#page-17-6)*

**[SWS\_TS\_00389]**{DRAFT} d

*Kind:* function

75 of 97

*Kind:* function

*Symbol:* ara::tsync::OffsetMasterTB::GetType() *Scope:* struct ara::tsync::OffsetMasterTB

*Header file:* #include "ara/tsync/offset\_master\_tb.h" *Description:* Method to obtain the TimeBaseType.

*Scope:* struct ara::tsync::OffsetMasterTB

*Header file:* #include "ara/tsync/offset\_master\_tb.h" *Description:* Method that can be used to set user data.

c*[\(RS\\_TS\\_00029,](#page-20-0) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00015\)](#page-18-5)*

*Syntax:* template <typename Duration = duration>

*Symbol:* ara::tsync::OffsetMasterTB::StartTimer(Duration dur, std::uint32\_t callID)

5

— AUTOSAR CONFIDENTIAL —

*Symbol:* ara::tsync::OffsetMasterTB::now() *Scope:* struct ara::tsync::OffsetMasterTB

*Return value:* std::chrono::time\_point< OffsetMaster TB, Duration >

*Header file:* #include "ara/tsync/offset\_master\_tb.h" *Description:* Method to obtain the current time of the clock.

*Scope:* struct ara::tsync::OffsetMasterTB

*Syntax:* static constexpr TimeBaseType ara::tsync::OffsetMasterTB< ID,

*Return value:* TimeBaseType Always returns TimeBaseType::kOffsetMaster

*Symbol:* ara::tsync::OffsetMasterTB::SetUserData(const ara::core::Vector< std::uint8\_t > &userData)

*Syntax:* static void ara::tsync::OffsetMasterTB< ID, ReferenceClock >::SetUser

Data (const ara::core::Vector< std::uint8\_t > &userData);

static std::chrono::time\_point<OffsetMasterTB, Duration> ara::tsync::OffsetMasterTB< ID, ReferenceClock >::now ();

The current time as clock specific time point.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

ReferenceClock >::GetType ();

*Parameters (in):* userData The user data to be set.

Platform

4

*Parameters (in):* dur The duration after which the result will be ready.

*Return value:* ara::core::Future< std::uint32\_t > A future referring to the shared state created by this

<span id="page-75-1"></span>**[SWS\_TS\_00152]**{DRAFT} dThe time point offered shall be relative to the clock of the OffsetMasterTB, from which this method is called.c*[\(RS\\_TS\\_00029,](#page-20-0) [RS\\_TS\\_00002\)](#page-17-6)*

*Symbol:* ara::tsync::OffsetMasterTB::UpdateTime(std::chrono::time\_point< OffsetMasterTB, Duration >

*Template param:* Duration The duration type of the time point passed as

*Description:* A method that can be used to set a new time value for the clock. The clock value is only

OffsetSlaveTB

StartTimer(dur : Duration, callID : std::uint32 t) : ara::core::Future<std::uint32 t>

updated locally, transmission on the bus will happen in the next cycle.

c*[\(RS\\_TS\\_00010,](#page-18-2) [RS\\_TS\\_00011,](#page-18-8) [RS\\_TS\\_00029,](#page-20-0) [RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00007,](#page-17-5)*

**Figure 8.5: Class Diagram of the OffsetSlaveTB.**

— AUTOSAR CONFIDENTIAL —

*Parameters (in):* timePoint The time information to be set.

static ara::core::Future<std::uint32\_t> ara::tsync::OffsetMasterTB< ID, ReferenceClock >::StartTimer (Duration dur, std::uint32\_t callID);

callID An ID that helps to identify, which timer returned.

static void ara::tsync::OffsetMasterTB< ID, ReferenceClock >::Update Time (std::chrono::time\_point< OffsetMasterTB, Duration > timePoint);

parameter.

ID : OffsetSlaveIdentity

ReferenceClock

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

call. : API signature

*Syntax:* template <typename Duration = duration>

*Description:* Method that can be used to asynchronously wait for a timer event.

*Header file:* #include "ara/tsync/offset\_master\_tb.h"

timePoint) *Scope:* struct ara::tsync::OffsetMasterTB

*Header file:* #include "ara/tsync/offset\_master\_tb.h"

<span id="page-75-0"></span>**8.2.2.5 OffsetSlaveTB::OffsetSlaveTB**

now() : std::chrono::time point<OffsetSlaveTB, Duration> SetOffset(offsetDuration : std::chrono::nanoseconds) : void

GetTimeBaseStatus() : TimeBaseStatus<OffsetSlaveTB> FindResource(instanceSpecifier : ara::core::InstanceSpecifier) : bool

GetType() : TimeBaseType

GetOffset() : std::chrono::nanoseconds GetRateDeviation() : double

*Syntax:* template <typename Duration = duration>

c*[\(RS\\_TS\\_00016,](#page-18-0) [RS\\_TS\\_00017\)](#page-18-7)*

<span id="page-75-2"></span>**[SWS\_TS\_00328]**{DRAFT} d

*Kind:* function

*Return value:* None

*[RS\\_TS\\_00009\)](#page-17-2)*

76 of 97

Platform

between different manifestations of the OffsetSlave

progress in time. The offset value will be applied to

time\_points provided by this clock.

OffsetSlaveIdentity ID The OffsetSlaveIdentity used to locally distinguish

existing clock resource that is synced to a foreign clock. In order to be able to use any type of OffsetSlaveTB, they need to be configured by calling the FindResource() method with an

TB

typename ReferenceClock The clock that is internally used to measure

<span id="page-76-3"></span>**[SWS\_TS\_00383]**{DRAFT} d

*Symbol:* ara::tsync::OffsetSlaveTB *Scope:* namespace ara::tsync

*Header file:* #include "ara/tsync/offset\_slave\_tb.h"

*Symbol:* ara::tsync::OffsetSlaveTB::duration *Scope:* struct ara::tsync::OffsetSlaveTB *Derived from:* std::chrono::nanoseconds

*Header file:* #include "ara/tsync/offset\_slave\_tb.h"

*Symbol:* ara::tsync::OffsetSlaveTB::period *Scope:* struct ara::tsync::OffsetSlaveTB

*Header file:* #include "ara/tsync/offset\_slave\_tb.h"

duration::period;

*Syntax:* template <OffsetSlaveIdentity ID, typename ReferenceClock>

*Description:* OffsetSlaveTBs can be used to provide clock information by adding an offset to an already

*Syntax:* using ara::tsync::OffsetSlaveTB< ID, ReferenceClock >::duration =

*Syntax:* using ara::tsync::OffsetSlaveTB< ID, ReferenceClock >::period =

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Description:* Member type alias to express the default period of durations used by this clock. .

*Description:* Member type alias to express the default unit of durations used by this clock. .

std::chrono::nanoseconds;

instanceSpecifier that allows the mapping to the locally configured resource.

struct OffsetSlaveTB {...};

*Kind:* struct

*Template param:*

c*[\(RS\\_TS\\_00030\)](#page-20-1)*

<span id="page-76-2"></span>c*[\(RS\\_TS\\_00023\)](#page-19-2)*

c*[\(RS\\_TS\\_00023\)](#page-19-2)*

77 of 97

<span id="page-76-0"></span>**[SWS\_TS\_00361]**{DRAFT} d

*Kind:* type alias

**[SWS\_TS\_00363]**{DRAFT} d

*Kind:* type alias

*Derived from:* duration::period

<span id="page-76-1"></span>**[SWS\_TS\_00362]**{DRAFT} d

Platform

*Kind:* type alias

*Derived from:* duration::rep

<span id="page-77-0"></span>**[SWS\_TS\_0094]**{DRAFT} d

*Kind:* type alias

*Derived from:* ReferenceClock

**[SWS\_TS\_00331]**{DRAFT} d

*Kind:* type alias

<span id="page-77-1"></span>**[SWS\_TS\_00388]**{DRAFT} d

*Kind:* function

c*[\(RS\\_TS\\_00023\)](#page-19-2)*

78 of 97

c*[\(RS\\_TS\\_00023\)](#page-19-2)*

*Symbol:* ara::tsync::OffsetSlaveTB::rep *Scope:* struct ara::tsync::OffsetSlaveTB

duration::rep;

*Header file:* #include "ara/tsync/offset\_slave\_tb.h"

*Symbol:* ara::tsync::OffsetSlaveTB::referenceClock

= ReferenceClock;

*Description:* Member type alias to store the underlying time base. .

*Scope:* struct ara::tsync::OffsetSlaveTB

*Header file:* #include "ara/tsync/offset\_slave\_tb.h"

<span id="page-77-2"></span>c*[\(RS\\_TS\\_00004,](#page-17-3) [RS\\_TS\\_00030,](#page-20-1) [RS\\_TS\\_00026\)](#page-19-3)*

*Symbol:* ara::tsync::OffsetSlaveTB::time\_point *Scope:* struct ara::tsync::OffsetSlaveTB

*Header file:* #include "ara/tsync/offset\_slave\_tb.h"

*Scope:* struct ara::tsync::OffsetSlaveTB

*Derived from:* std::chrono::time\_point<OffsetSlaveTB, duration>

*Syntax:* using ara::tsync::OffsetSlaveTB< ID, ReferenceClock >::rep =

*Description:* Member type alias to express the default type of durations used by this clock. .

*Syntax:* using ara::tsync::OffsetSlaveTB< ID, ReferenceClock >::referenceClock

*Syntax:* using ara::tsync::OffsetSlaveTB< ID, ReferenceClock >::time\_point = std::chrono::time\_point<OffsetSlaveTB, duration>;

*Symbol:* ara::tsync::OffsetSlaveTB::FindResource(ara::core::InstanceSpecifier instanceSpecifier)

*Syntax:* static bool ara::tsync::OffsetSlaveTB< ID, ReferenceClock >::Find

*Parameters (in):* instanceSpecifier An ID that allow querying for a OffsetSlaveTB

5

— AUTOSAR CONFIDENTIAL —

Resource (ara::core::InstanceSpecifier instanceSpecifier);

configuration.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Description:* Member type alias to express the time\_point type used by this clock. .

Platform

false. : API signature

specifier, could be successfully obtained, otherwise

4 *Return value:* bool True if the resource, belonging to the instance

*Syntax:* static std::chrono::nanoseconds ara::tsync::OffsetSlaveTB< ID,

*Syntax:* static double ara::tsync::OffsetSlaveTB< ID, ReferenceClock >::GetRate

5

— AUTOSAR CONFIDENTIAL —

ara::tsync::OffsetSlaveTB< ID, ReferenceClock >::GetTimeBaseStatus ();

A clock specific TimeBaseStatus that contains all

the relevant clock information.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

ReferenceClock >::GetOffset (); *Return value:* std::chrono::nanoseconds The current offset value.

*Header file:* #include "ara/tsync/offset\_slave\_tb.h"

*Symbol:* ara::tsync::OffsetSlaveTB::GetOffset() *Scope:* struct ara::tsync::OffsetSlaveTB

*Header file:* #include "ara/tsync/offset\_slave\_tb.h"

*Description:* Method to obtain the current offset value of the clock.

*Symbol:* ara::tsync::OffsetSlaveTB::GetRateDeviation()

Deviation ();

*Symbol:* ara::tsync::OffsetSlaveTB::GetTimeBaseStatus()

referenceClock >

*Scope:* struct ara::tsync::OffsetSlaveTB

*Return value:* TimeBaseStatus< OffsetSlaveTB,

*Header file:* #include "ara/tsync/offset\_slave\_tb.h"

*Description:* Method to obtain the current rate deviation of the clock.

*Return value:* double The current rate deviation.

*Syntax:* static TimeBaseStatus<OffsetSlaveTB, referenceClock>

*Scope:* struct ara::tsync::OffsetSlaveTB

*Header file:* #include "ara/tsync/offset\_slave\_tb.h"

c*[\(RS\\_TS\\_00016,](#page-18-0) [RS\\_TS\\_00017\)](#page-18-7)*

<span id="page-78-0"></span>**[SWS\_TS\_00334]**{DRAFT} d

<span id="page-78-1"></span>**[SWS\_TS\_00335]**{DRAFT} d

<span id="page-78-2"></span>**[SWS\_TS\_00336]**{DRAFT} d

*Kind:* function

*Kind:* function

*Kind:* function

c*[\(RS\\_TS\\_00012\)](#page-18-4)*

c*[\(RS\\_TS\\_00018\)](#page-18-6)*

79 of 97

*Description:* Method that can be used to configure a OffsetSlaveTB.

Platform

4 *Description:* Method to obtain a snapshot of the current state of the clock. This includes status flags, clock

*Syntax:* static constexpr TimeBaseType ara::tsync::OffsetSlaveTB< ID, Reference

*Return value:* TimeBaseType Always returns TimeBaseType::kOffsetSlaveTBType

static std::chrono::time\_point<OffsetSlaveTB, Duration> ara::tsync::OffsetSlaveTB< ID, ReferenceClock >::now ();

static ara::core::Future<std::uint32\_t> ara::tsync::OffsetSlaveTB< ID, ReferenceClock >::StartTimer (Duration dur, std::uint32\_t callID);

callID An ID that helps to identify, which timer returned.

call. : API signature

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

for OffsetSlaveTBs.

The current time as clock specific time point.

configuration and the actual time value.

<span id="page-79-2"></span>c*[\(RS\\_TS\\_00021\)](#page-19-0)*

**[SWS\_TS\_00333]**{DRAFT} d

<span id="page-79-0"></span>c*[\(RS\\_TS\\_00030,](#page-20-1) [RS\\_TS\\_00022\)](#page-19-1)*

c*[\(RS\\_TS\\_00026,](#page-19-3) [RS\\_TS\\_00005\)](#page-17-4)*

<span id="page-79-1"></span>**[SWS\_TS\_00390]**{DRAFT} d

*Kind:* function

80 of 97

**[SWS\_TS\_00090]**{DRAFT} d

*Kind:* function

*Symbol:* ara::tsync::OffsetSlaveTB::GetType() *Scope:* struct ara::tsync::OffsetSlaveTB

*Header file:* #include "ara/tsync/offset\_slave\_tb.h" *Description:* Method to obtain the TimeBaseType.

*Symbol:* ara::tsync::OffsetSlaveTB::now() *Scope:* struct ara::tsync::OffsetSlaveTB

*Return value:* std::chrono::time\_point< OffsetSlave TB, Duration >

*Header file:* #include "ara/tsync/offset\_slave\_tb.h" *Description:* Method to obtain the clocks current time.

*Scope:* struct ara::tsync::OffsetSlaveTB

*Syntax:* template <typename Duration = duration>

*Symbol:* ara::tsync::OffsetSlaveTB::StartTimer(Duration dur, std::uint32\_t callID)

*Parameters (in):* dur The duration after which the result will be ready.

*Return value:* ara::core::Future< std::uint32\_t > A future referring to the shared state created by this

5

— AUTOSAR CONFIDENTIAL —

*Syntax:* template <typename Duration = duration>

Clock >::GetType ();

*Kind:* function

Platform

4

<span id="page-80-1"></span>**[SWS\_TS\_00092]**{DRAFT} dThe time point offered shall be relative to the epoch of the OffsetSlaveTB, from which this method is called.c*[\(RS\\_TS\\_00030,](#page-20-1) [RS\\_TS\\_00002\)](#page-17-6)*

*Syntax:* static void ara::tsync::OffsetSlaveTB< ID, ReferenceClock >::SetOffset (std::chrono::nanoseconds offsetDuration);

class MasterTBProviderNotification {...};

*Description:* Callback interface to notify Master (Validator) Application about the availability of a new data

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Template param:* typename TB Time Base resource

block recorded for the Time Base.

*Header file:* #include "ara/tsync/master\_tb\_provider\_notification.h"

*Symbol:* ara::tsync::OffsetSlaveTB::SetOffset(std::chrono::nanoseconds offsetDuration)

*Parameters (in):* offsetDuration The offset value to be set.

*Header file:* #include "ara/tsync/offset\_slave\_tb.h"

*Scope:* struct ara::tsync::OffsetSlaveTB

*Header file:* #include "ara/tsync/offset\_slave\_tb.h"

*Description:* Method to set a new offset value for the clock.

<span id="page-80-0"></span>**8.2.2.6 Master TimeBase Provider Notification**

*Symbol:* ara::tsync::MasterTBProviderNotification

c*[\(RS\\_TS\\_00016,](#page-18-0) [RS\\_TS\\_00017\)](#page-18-7)*

<span id="page-80-2"></span>**[SWS\_TS\_00195]**{DRAFT} d

*Kind:* function

*Return value:* None

<span id="page-80-3"></span>**[SWS\_TS\_00419]**{DRAFT} d

*Scope:* namespace ara::tsync *Syntax:* template <typename TB>

c*[\(RS\\_TS\\_00034,](#page-20-2) [RS\\_TS\\_00029\)](#page-20-0)*

<span id="page-80-4"></span>**[SWS\_TS\_00423]**{DRAFT} d

81 of 97

*Kind:* class

c*[\(RS\\_TS\\_00022\)](#page-19-1)*

*Description:* Method that can be used to asynchronously wait for a timer event.

Platform

*Symbol:* ara::tsync::MasterTBProviderNotification::SetPdelayResponderData(const PdelayResponder

*Syntax:* virtual void ara::tsync::MasterTBProviderNotification< TB >::SetPdelay

*Parameters (in):* measurementData Detailed timing data for the pDelay Responder

*Description:* Provide the recorded data block for the pPelay Responder of the Time Base.

*Symbol:* ara::tsync::MasterTBProviderNotification::SetMasterTimingData(const TimeMaster MeasurementType< TB > &measurementData)

*Syntax:* virtual void ara::tsync::MasterTBProviderNotification< TB >::SetMaster

*Parameters (in):* measurementData Detailed data for validation of the Time Master

class SlaveTBProviderNotification {...};

*Description:* Callback interface to notify Slave Application about the availability of a new data block recorded

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Template param:* typename TB Time Base resource

*Header file:* #include "ara/tsync/slave\_tb\_provider\_notification.h"

for the Time Base.

TimingData (const TimeMasterMeasurementType< TB > &measurementData)=0;

ResponderData (const PdelayResponderMeasurementType &measurement

MeasurementType &measurementData)

*Scope:* class ara::tsync::MasterTBProviderNotification

*Header file:* #include "ara/tsync/master\_tb\_provider\_notification.h"

*Scope:* class ara::tsync::MasterTBProviderNotification

<span id="page-81-0"></span>**8.2.2.7 Slave TimeBase Provider Notification**

*Symbol:* ara::tsync::SlaveTBProviderNotification

*Header file:* #include "ara/tsync/master\_tb\_provider\_notification.h"

*Description:* Provide the recorded data block for the Time Master of the Time Base.

Data)=0;

*Kind:* function

*Return value:* None

<span id="page-81-1"></span>c*[\(RS\\_TS\\_00034,](#page-20-2) [RS\\_TS\\_00029\)](#page-20-0)*

**[SWS\_TS\_00421]**{DRAFT} d

*Kind:* function

*Return value:* None

c*[\(RS\\_TS\\_00034,](#page-20-2) [RS\\_TS\\_00029\)](#page-20-0)*

<span id="page-81-3"></span>**[SWS\_TS\_00428]**{DRAFT} d

*Scope:* namespace ara::tsync *Syntax:* template <typename TB>

c*[\(RS\\_TS\\_00034,](#page-20-2) [RS\\_TS\\_00030\)](#page-20-1)*

<span id="page-81-2"></span>**[SWS\_TS\_00422]**{DRAFT} d

82 of 97

*Kind:* class

Platform

*Symbol:* ara::tsync::SlaveTBProviderNotification::SetPdelayInitiatorData(const PdelayInitiator

*Parameters (in):* measurementData Detailed timing data for the pDelay Initiator

*Syntax:* virtual void ara::tsync::SlaveTBProviderNotification< TB >::SetPdelay

*Symbol:* ara::tsync::SlaveTBProviderNotification::SetSlaveTimingData(const TimeSlaveMeasurement

*Syntax:* virtual void ara::tsync::SlaveTBProviderNotification< TB >::SetSlave

TimeBaseStatus is a templated class, that takes two template arguments. The first one, TB, is the TB-type that is creating the TimeBaseStatus. The second one, STB, is the type of the underlying TB. Both types need to follow the chrono clock paradigm

TimeBaseStatus

TimeBaseStatus(statusFlags : ara::core::Vector<StatusFlag>& statusFlags, updateCounter : std::uint8 t

**Figure 8.6: TimeBaseStatus and StatusFlags**

— AUTOSAR CONFIDENTIAL —

GetSynchStatus() : TimeBaseStatus<SynchronizedTimeBase,SynchronizedTimeBase> {isQuery}

*Parameters (in):* measurementData Detailed data for validation of the Time Slave

InitiatorData (const PdelayInitiatorMeasurementType &measurement

TimingData (const TimeSlaveMeasurementType< TB > &measurementData)=0;

MeasurementType &measurementData)

*Description:* Provide the recorded data block for the pPelay Initiator of the Time Base.

Type< TB > &measurementData)

*Description:* Provide the recorded data block for the Time Slave of the Time Base.

*Scope:* class ara::tsync::SlaveTBProviderNotification

IsStatusFlagActive(flag : StatusFlag) : bool {isQuery} GetUpdateCounter() : std::uint8 t {isQuery} GetCreationTime() TimeBase::time point {isQuery} operator() : TimeBase::time point {isQuery}

GetTimeLeap() : std::chrono::duration<Rep, Period> {isQuery} GetUserData() : ara::core::Vector<std::uint8 t> {isQuery} operator==(other : TimeBaseStatus&) : bool {isQuery}

*Header file:* #include "ara/tsync/slave\_tb\_provider\_notification.h"

*Scope:* class ara::tsync::SlaveTBProviderNotification

*Header file:* #include "ara/tsync/slave\_tb\_provider\_notification.h"

Data)=0;

*Kind:* function

*Return value:* None

<span id="page-82-1"></span>c*[\(RS\\_TS\\_00034,](#page-20-2) [RS\\_TS\\_00030\)](#page-20-1)*

**[SWS\_TS\_00420]**{DRAFT} d

*Kind:* function

*Return value:* None

<span id="page-82-0"></span>**8.2.3 TimeBaseStatus**

TimeBaseStatus()

[8.1.4.](#page-44-0)

83 of 97

c*[\(RS\\_TS\\_00034,](#page-20-2) [RS\\_TS\\_00030\)](#page-20-1)*

Platform

AUTOSAR AP R19-11

TimeBase

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

SynchronizedTimeBase

Time point is expressed in context of the clock that

created this object.

<span id="page-83-0"></span>**[SWS\_TS\_00122]**{DRAFT} d

*Symbol:* ara::tsync::TimeBaseStatus::GetCreationTime()

() const;

*Header file:* #include "ara/tsync/time\_base\_status.h"

*Description:* A method to obtain the creation time of this object.

*Symbol:* ara::tsync::TimeBaseStatus::GetSynchStatus()

SynchStatus () const;

obtained during construction of this object.

*Scope:* struct ara::tsync::TimeBaseStatus

this method belongs to.c*[\(RS\\_TS\\_00021\)](#page-19-0)*

<span id="page-83-2"></span>**[SWS\_TS\_00125]**{DRAFT} d

84 of 97

tatus object corresponds to.c*[\(RS\\_TS\\_00021\)](#page-19-0)*

*Header file:* #include "ara/tsync/time\_base\_status.h"

its TBR is based on as well as on its resolution.c*[\(RS\\_TS\\_00021\)](#page-19-0)*

*Syntax:* TB::time\_point ara::tsync::TimeBaseStatus< TB, STB >::GetCreationTime

*Return value:* TB::time\_point The point in time at which this object was created.

<span id="page-83-1"></span>**[SWS\_TS\_00123]**{DRAFT} dThe return *time\_point* value shall be based on the Clock

*Syntax:* TimeBaseStatus<STB, STB> ara::tsync::TimeBaseStatus< TB, STB >::Get

*Return value:* TimeBaseStatus< STB, STB > A copy of the inheriting TimeBaseStatus object.

*Description:* A method to obtain a copy of the time base status in case of a SynchronizedTB or , that was

**[SWS\_TS\_00127]**{DRAFT} dFor TimeBaseStatus objects that correspond to a Synchronized TBR, this method shall return a copy of the same TimeBaseStatus object

<span id="page-83-5"></span>**[SWS\_TS\_00129]**{DRAFT} dFor TimeBaseStatus objects that correspond to an Offset TBR, the TimeBaseStatus object returned by this method shall contain the related information of the Synchronized TBR associated to the Offset TBR this TimeBaseS-

<span id="page-83-6"></span>**[SWS\_TS\_00131]**{DRAFT} dThe creation time of the Offset TBR's TimeBaseStatus object and the creation time of the Synchronized TBR associated to the Offset TBR this

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

TimeBaseStatus object corresponds to, shall be identical.c*[\(RS\\_TS\\_00021\)](#page-19-0)*

*Scope:* struct ara::tsync::TimeBaseStatus

*Kind:* function

c*[\(RS\\_TS\\_00021\)](#page-19-0)*

<span id="page-83-4"></span>c*[\(RS\\_TS\\_00021\)](#page-19-0)*

<span id="page-83-3"></span>**[SWS\_TS\_00126]**{DRAFT} d

*Kind:* function

Platform

was present during creation of this object.

std::chrono::duration<Rep, Period> ara::tsync::TimeBaseStatus< TB, STB

this object.

during the creation of the status.

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Kind:* function

<span id="page-84-3"></span>c*[\(RS\\_TS\\_00021\)](#page-19-0)*

<span id="page-84-0"></span>c*[\(RS\\_TS\\_00021\)](#page-19-0)*

**[SWS\_TS\_00121]**{DRAFT} d

**[SWS\_TS\_00119]**{DRAFT} d

c*[\(RS\\_TS\\_00021,](#page-19-0) [RS\\_TS\\_00014\)](#page-18-1)*

<span id="page-84-2"></span>**[SWS\_TS\_00118]**{DRAFT} d

85 of 97

*Kind:* function

*Kind:* function

*Symbol:* ara::tsync::TimeBaseStatus::GetTimeLeap()

*Header file:* #include "ara/tsync/time\_base\_status.h"

*Symbol:* ara::tsync::TimeBaseStatus::GetUpdateCounter()

is set.

*Scope:* struct ara::tsync::TimeBaseStatus

() const;

*Header file:* #include "ara/tsync/time\_base\_status.h"

*Symbol:* ara::tsync::TimeBaseStatus::GetUserData()

*Header file:* #include "ara/tsync/time\_base\_status.h"

>::GetUserData () const;

*Description:* A method to return the user defined data of the clock.

vector shall be returned.c*[\(RS\\_TS\\_00014,](#page-18-1) [RS\\_TS\\_00021\)](#page-19-0)*

*Scope:* struct ara::tsync::TimeBaseStatus

*Syntax:* template <typename Rep, typename Period>

>::GetTimeLeap () const;

*Return value:* std::chrono::duration< Rep, Period > A duration object representing the time leap that

*Description:* A method to obtain the duration of the current time leap, if the corresponding leap threshold flag

*Syntax:* std::uint8\_t ara::tsync::TimeBaseStatus< TB, STB >::GetUpdateCounter

*Return value:* std::uint8\_t The update counter of the time base that created

*Description:* A method to obtain the update counter value of the time base at creation time of this object.

*Syntax:* ara::core::Vector<std::uint8\_t> ara::tsync::TimeBaseStatus< TB, STB

*Return value:* ara::core::Vector< std::uint8\_t > A vector of bytes holding the user data that was set

<span id="page-84-1"></span>**[SWS\_TS\_00120]**{DRAFT} dIn case the TBR has no User Data stored, an empty

— AUTOSAR CONFIDENTIAL —

*Scope:* struct ara::tsync::TimeBaseStatus

Platform

*Kind:* function

c*[\(RS\\_TS\\_00021\)](#page-19-0)*

c*[\(RS\\_TS\\_00021\)](#page-19-0)*

<span id="page-85-2"></span>c*[\(RS\\_TS\\_00021\)](#page-19-0)*

86 of 97

**[SWS\_TS\_00355]**{DRAFT} d

<span id="page-85-0"></span>**[SWS\_TS\_00130]**{DRAFT} d

*Kind:* function

<span id="page-85-1"></span>**[SWS\_TS\_00354]**{DRAFT} d

*Kind:* function

*Scope:* struct ara::tsync::TimeBaseStatus

*Header file:* #include "ara/tsync/time\_base\_status.h"

*Scope:* struct ara::tsync::TimeBaseStatus

*Header file:* #include "ara/tsync/time\_base\_status.h"

same values.

*Scope:* struct ara::tsync::TimeBaseStatus

*Header file:* #include "ara/tsync/time\_base\_status.h"

was obtained.

*Symbol:* ara::tsync::TimeBaseStatus::IsStatusFlagActive(StatusFlag flag)

Flag flag) const;

*Syntax:* bool ara::tsync::TimeBaseStatus< TB, STB >::IsStatusFlagActive (Status

*Description:* Method that can be used to check, if a certain flag was active during the time when the status

*Syntax:* bool ara::tsync::TimeBaseStatus< TB, STB >::operator== (const TimeBase

*Description:* Comparison operator to check, if two TimeBaseStatuses are equal. Two TimeBaseStatuses

*Syntax:* ara::tsync::TimeBaseStatus< TB, STB >::operator typename TB::time\_

*Return value:* TB::time\_point The point in time at which this object was created.

*Description:* Cast operator to enable implicit casting of TimeBaseStatuses to their underlying time\_points in

— AUTOSAR CONFIDENTIAL —

can be considered equal, if their addresses are the same, or if all the members are set to the

created this object.

Time point is expressed in context of the clock that

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Parameters (in):* other TimeBaseStatus that shall be compared *Return value:* bool True if the objects are equal, otherwise false.

*Parameters (in):* flag The StatusFlag that shall be checked. *Return value:* bool True if the flag was active, otherwise false.

*Symbol:* ara::tsync::TimeBaseStatus::operator==(const TimeBaseStatus &other)

Status &other) const;

*Symbol:* ara::tsync::TimeBaseStatus::operator typename TB::time\_point()

point () const;

order to improve usability.

Platform

*Symbol:* ara::tsync::TimeBaseStatus::TimeBaseStatus(const ara::core::Vector< StatusFlag > &status

*Parameters (in):* statusFlags - The status flags that shall be set for this status.

*Description:* Constructor that is available to SynchMasterTBs, SynchSlaveTBs and PureLocalTBs.

*Syntax:* ara::tsync::TimeBaseStatus< TB, STB >::TimeBaseStatus ();

*Symbol:* ara::tsync::TimeBaseStatus::TimeBaseStatus(std::uint8\_t updateCounter)

(std::uint8\_t updateCounter);

*Syntax:* explicit ara::tsync::TimeBaseStatus< TB, STB >::TimeBaseStatus

*Description:* Constructor that is available to OffsetMasterTBs. All member variables are filled by the

*Parameters (in):* updateCounter - The update counter value that shall be set for this

— AUTOSAR CONFIDENTIAL —

status.

underlying time base, except the update counter, which is handled separately by the Offset

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

*Description:* Constructor that is available to OffsetSlaveTBs. All member variables are filled by the

ara::core::Vector< StatusFlag > &statusFlags, std::uint8\_t update

updateCounter - The update counter that shall be set for this status.

*Syntax:* ara::tsync::TimeBaseStatus< TB, STB >::TimeBaseStatus (const

Flags, std::uint8\_t updateCounter)

*Kind:* function

c*[\(RS\\_TS\\_00021\)](#page-19-0)*

c*[\(RS\\_TS\\_00021\)](#page-19-0)*

c*[\(RS\\_TS\\_00021\)](#page-19-0)*

87 of 97

<span id="page-86-0"></span>**[SWS\_TS\_00356]**{DRAFT} d

<span id="page-86-1"></span>**[SWS\_TS\_00357]**{DRAFT} d

*Kind:* function

*Kind:* function

*Scope:* struct ara::tsync::TimeBaseStatus

Counter);

*Header file:* #include "ara/tsync/time\_base\_status.h"

*Symbol:* ara::tsync::TimeBaseStatus::TimeBaseStatus()

underlying time base. .

*Scope:* struct ara::tsync::TimeBaseStatus

*Scope:* struct ara::tsync::TimeBaseStatus

*Header file:* #include "ara/tsync/time\_base\_status.h"

MasterTB.

*Header file:* #include "ara/tsync/time\_base\_status.h"

Platform

The following diagrams intend to depict the usage of the TS API, specifically when it is required that some internal interaction between different Time Bases takes place.

The following diagram shows how the application finds a TBR, as well as how to then

**Figure 9.1: Application finds a TBR**

The following diagrams show how the application can make use of the timer feature

— AUTOSAR CONFIDENTIAL —

Application TimeBase TSyncDaemon TimeBaseResource

Query resource mapping via IPC resource location

> Query clock data via IPC clock data

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

These sequence diagrams should be taken as illustrational purposes only.

<span id="page-87-0"></span>**9 Sequence diagrams**

interact with it (i.e. starting a timer).

opt [ Start timer ]

opt [ Obtain clock value ]

<span id="page-87-1"></span>**9.1 Application "finds" a resource.**

FindResource("SomeShortName")

StartTimer(std::chrono::duration,uint32 t) ara::core::Future<uint32 t>

now()

TimeBase::time point

<span id="page-87-2"></span>**9.2 Application starts a Timer**

88 of 97

and how it then can be triggered, once the time has expired.

Platform

The figures below depict a use case in which the user polls for the Future object to inquire for the status of the timer. For more information about the Future Objects and the possibilities that they offer, to make their asynchronous value available, please refer

Diagram [9.2](#page-89-1) shows how the application can query for the status of the timer by means of the *wait\_for()* method of the future object. The duration specified in StartTimer is independent of the configured TBs and will potentially be using a different underlying clock. If the wait was successful, calling *valid()* on the future will return true and *get()*

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

to [\[10\]](#page-13-12).

89 of 97

<span id="page-88-0"></span>**9.2.1 Querying for the Future**

will return the CallID passed to the *StartTimer()* method.

Platform

Application Future Promise TimeBase

StartTimer(std::chrono::duration<Rep,Period>,uint32 t) ara::core::Future<std::uint32 t>

{std::chrono::duration}

{std::chrono::duration}

<span id="page-89-1"></span>**Figure 9.2: StartTimer - waiting for the future to be valid**

This diagram shows the mechanism used to provide the current time of an Offset TBR. It also shows how the Application can query for its underlying Synchronized TBR.

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

fulfill

set value(std::uint32 t)

wait for(std::chrono::duration)

alt depending on status of timer [ timer has not expired yet ]

false valid() false

wait for(std::chrono::duration)

true

valid() true

get() std::uint32 t

90 of 97

<span id="page-89-0"></span>**9.3 Interaction with Offset Time Bases**

[ timer has expired ]

Platform

AUTOSAR AP R19-11

std::chrono::duration

now() SynchSlaveTB::time point

Application OffsetSlaveTB SynchSlaveTB

apply Offset

now()

OffsetSlaveTB::time point

**takes information from such status.**

specifics of a TBR Status in the same way on any Type of TBR.

a copy of the same TimeBaseStatus object.

91 of 97

OffsetSlaveTB::SynchSlaveTimebase ::now()

alt [ Accessing the underlying SyncSlaveTB via the member typedef ]

SynchSlaveTB::time point

**Figure 9.3: Offset Time Base Handling.**

<span id="page-90-0"></span>**9.4 Application request status of a Synchronized TBR - and then**

This diagram shows how the application queries for the status of a Synchronized TBR and how it can then get specific status information. The application queries for the

For Synchronized Time Base resources, the method GetSynchStatus() will return

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

Platform

create

Application SynchSlaveTB TimeBaseStatus

GetCreationTime() SynchSlaveTB::time point

GetSynchStatus()

TimeBaseStatus<SynchSlaveTB>

**Figure 9.4: Request time base status of SynchTB.**

This diagram shows how the application queries for the status of an Offset TBR.

For Offset Time Base resources, the method GetSynchStatus() will return a copy of the underlying Synchronized TBR of the Offset TBR in question. The Application will then be able to query for specifics on both the TimeBaseStatus objects of the Offset

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

GetTimeBaseStatus()

TimeBaseStatus<SynchSlaveTB>

alt [ Obtain creation time of the status object ]

alt [ Obtain status of the underlying time base ]

<span id="page-91-0"></span>**9.5 Application request status of an Offset TBR**

TB as well as its underlying Synchronized TB.

92 of 97

Platform

AUTOSAR AP R19-11

<SynchSlaveTB>

return \*this

GetTimeBaseStatus()

TimeBaseStatus <SynchMasterTB2>

return

**Figure 9.5: Request time base status of OffsetTB**

5

— AUTOSAR CONFIDENTIAL —

<span id="page-92-0"></span>**A Specification Item History of this document**

**compared to AUTOSAR R19-03.**

<span id="page-92-1"></span>**A.1 Added Traceables in R19-11**

**Number Heading**

[\[SWS\\_TS\\_00031\]](#page-68-0) [\[SWS\\_TS\\_00084\]](#page-72-2) [\[SWS\\_TS\\_00090\]](#page-79-0) [\[SWS\\_TS\\_00112\]](#page-72-0)

93 of 97

TimeBaseStatus <SynchMasterTB2>

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

TimeBaseStatus <OffsetMasterTB1, synchMasterTimebase>

create

Application OffsetMasterTB1

GetTimeBaseStatus()

TimeBaseStatus <OffsetMasterTB1, synchMasterTimebase>

> GetCreationTime() OffsetMasterTB1::time point

> > GetSynchStatus()

TimeBaseStatus<SynchMasterTB2>

alt [ Obtain creation time of the status object ]

alt [ Obtain status of the underlying time base ]

Platform

<SynchMasterTB2>

AUTOSAR AP R19-11

SynchMasterTB2 TimeBaseStatus

create

4

5

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

**Number Heading**

[\[SWS\\_TS\\_00114\]](#page-71-0) [\[SWS\\_TS\\_00118\]](#page-84-2) [\[SWS\\_TS\\_00119\]](#page-84-0) [\[SWS\\_TS\\_00121\]](#page-84-3) [\[SWS\\_TS\\_00122\]](#page-83-0) [\[SWS\\_TS\\_00125\]](#page-83-2) [\[SWS\\_TS\\_00126\]](#page-83-3) [\[SWS\\_TS\\_00128\]](#page-57-0) [\[SWS\\_TS\\_00130\]](#page-85-0) [\[SWS\\_TS\\_00151\]](#page-74-0) [\[SWS\\_TS\\_00153\]](#page-62-1) [\[SWS\\_TS\\_00195\]](#page-80-2) [\[SWS\\_TS\\_00326\]](#page-73-2) [\[SWS\\_TS\\_00327\]](#page-73-0) [\[SWS\\_TS\\_00328\]](#page-75-2) [\[SWS\\_TS\\_00329\]](#page-72-3) [\[SWS\\_TS\\_00330\]](#page-73-1) [\[SWS\\_TS\\_00333\]](#page-79-2) [\[SWS\\_TS\\_00334\]](#page-78-0) [\[SWS\\_TS\\_00335\]](#page-78-1) [\[SWS\\_TS\\_00336\]](#page-78-2) [\[SWS\\_TS\\_00338\]](#page-56-0) [\[SWS\\_TS\\_00339\]](#page-57-2) [\[SWS\\_TS\\_00340\]](#page-56-2) [\[SWS\\_TS\\_00341\]](#page-56-1) [\[SWS\\_TS\\_00342\]](#page-74-1) [\[SWS\\_TS\\_00346\]](#page-61-2) [\[SWS\\_TS\\_00347\]](#page-62-2) [\[SWS\\_TS\\_00348\]](#page-63-0) [\[SWS\\_TS\\_00349\]](#page-62-3) [\[SWS\\_TS\\_00350\]](#page-61-0) [\[SWS\\_TS\\_00351\]](#page-61-1) [\[SWS\\_TS\\_00352\]](#page-60-0) [\[SWS\\_TS\\_00353\]](#page-63-1) [\[SWS\\_TS\\_00354\]](#page-85-1) [\[SWS\\_TS\\_00355\]](#page-85-2) [\[SWS\\_TS\\_00356\]](#page-86-0)

94 of 97

Platform

4

5

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

**Number Heading**

[\[SWS\\_TS\\_00357\]](#page-86-1) [\[SWS\\_TS\\_00379\]](#page-67-0) [\[SWS\\_TS\\_00380\]](#page-67-1) [\[SWS\\_TS\\_00381\]](#page-66-0) [\[SWS\\_TS\\_00387\]](#page-71-1) [\[SWS\\_TS\\_00388\]](#page-77-1) [\[SWS\\_TS\\_00389\]](#page-74-2) [\[SWS\\_TS\\_00390\]](#page-79-1) [\[SWS\\_TS\\_00391\]](#page-58-1) [\[SWS\\_TS\\_00392\]](#page-63-2) [\[SWS\\_TS\\_00393\]](#page-68-1) [\[SWS\\_TS\\_00411\]](#page-67-2) [\[SWS\\_TS\\_00413\]](#page-57-3) [\[SWS\\_TS\\_00414\]](#page-44-3) [\[SWS\\_TS\\_00415\]](#page-45-1) [\[SWS\\_TS\\_00416\]](#page-48-1) [\[SWS\\_TS\\_00417\]](#page-50-1) [\[SWS\\_TS\\_00418\]](#page-68-2) [\[SWS\\_TS\\_00419\]](#page-80-3) [\[SWS\\_TS\\_00420\]](#page-82-1) [\[SWS\\_TS\\_00421\]](#page-81-1) [\[SWS\\_TS\\_00422\]](#page-81-2) [\[SWS\\_TS\\_00423\]](#page-80-4) [\[SWS\\_TS\\_00424\]](#page-39-0) [\[SWS\\_TS\\_00425\]](#page-39-1) [\[SWS\\_TS\\_00426\]](#page-39-2) [\[SWS\\_TS\\_00427\]](#page-39-3) [\[SWS\\_TS\\_00428\]](#page-81-3) [\[SWS\\_TS\\_00429\]](#page-64-1) [\[SWS\\_TS\\_14140\]](#page-44-4) [\[SWS\\_TS\\_14141\]](#page-45-2) [\[SWS\\_TS\\_14142\]](#page-45-3) [\[SWS\\_TS\\_14150\]](#page-46-0) [\[SWS\\_TS\\_14151\]](#page-46-1) [\[SWS\\_TS\\_14152\]](#page-46-2) [\[SWS\\_TS\\_14153\]](#page-46-3) [\[SWS\\_TS\\_14154\]](#page-47-0)

95 of 97

Platform

4

**Table A.1: Added Traceables in R19-11**

5

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

**Number Heading**

<span id="page-95-0"></span>**A.2 Changed Traceables in R19-11**

**Number Heading**

[\[SWS\\_TS\\_00008\]](#page-28-9) [\[SWS\\_TS\\_00009\]](#page-28-10) [\[SWS\\_TS\\_00091\]](#page-69-1) [\[SWS\\_TS\\_00092\]](#page-80-1) [\[SWS\\_TS\\_00104\]](#page-53-4) [\[SWS\\_TS\\_00105\]](#page-53-5) [\[SWS\\_TS\\_00106\]](#page-53-6) [\[SWS\\_TS\\_00107\]](#page-53-7) [\[SWS\\_TS\\_00110\]](#page-53-8) [\[SWS\\_TS\\_00113\]](#page-72-1) [\[SWS\\_TS\\_00132\]](#page-23-7) [\[SWS\\_TS\\_00133\]](#page-29-10) [\[SWS\\_TS\\_00134\]](#page-29-11) [\[SWS\\_TS\\_00150\]](#page-57-1) [\[SWS\\_TS\\_00152\]](#page-75-1)

96 of 97

[\[SWS\\_TS\\_14155\]](#page-47-1) [\[SWS\\_TS\\_14156\]](#page-47-2) [\[SWS\\_TS\\_14160\]](#page-48-2) [\[SWS\\_TS\\_14161\]](#page-48-3) [\[SWS\\_TS\\_14162\]](#page-48-4) [\[SWS\\_TS\\_14163\]](#page-49-0) [\[SWS\\_TS\\_14164\]](#page-49-1) [\[SWS\\_TS\\_14165\]](#page-49-2) [\[SWS\\_TS\\_14166\]](#page-50-2) [\[SWS\\_TS\\_14167\]](#page-50-3) [\[SWS\\_TS\\_14170\]](#page-50-4) [\[SWS\\_TS\\_14171\]](#page-51-0) [\[SWS\\_TS\\_14172\]](#page-51-1) [\[SWS\\_TS\\_14173\]](#page-51-2) [\[SWS\\_TS\\_14174\]](#page-52-7) Platform

4

**Table A.2: Changed Traceables in R19-11**

— AUTOSAR CONFIDENTIAL —

Document ID 880: AUTOSAR\_SWS\_TimeSynchronization

**Number Heading**

<span id="page-96-0"></span>**A.3 Deleted Traceables in R19-11**

[\[SWS\\_TS\\_00154\]](#page-62-0)

none

97 of 97

Platform