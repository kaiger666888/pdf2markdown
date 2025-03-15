1 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**Document Change History**

**Document Title** Requirements on FlexRay

Editorial changes

Editorial changes

Minor corrections

Editorial changes

Editorial changes

runtime checks Editorial changes

AUTOSAR TP

Editorial changes

15765-4 support

Reason

Removed non-implementable

Added support for ISO TP and

Extended Transport connection

Added requirement traceability

Added "Wake-pin" as wake-up

Update of ISO 15765-2 and ISO

properties ISO 15765-2 & 10681-2

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

2018-10-31 4.4.0 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 005

**Document Status** Final

**Part of Standard Release** 4.4.0

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

Added support for FlexRay 3.0

(error) information of the communications bus

Legal disclaimer revised

Legal disclaimer revised

Document meta information

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

expressive requirement

Closed all open requirements,

Added transceiver requirements

 Changed the allowed retry mechanism in [BSW05083]

Chapter "4.1.1 Functional

descriptions")

specification"

chapter 4.7

Initial Release

Small layout adaptations made

 Major rework of most requirements to enhance clarity (e.g. ensured

"descriptions" and only brief "short

rejected some requirements, and created some new requirements

Overview": "Support of the FlexRay Protocol 2.1 specification" instead of "Support of the FlexRay Protocol 2.0

removed

extended

 Bus Guardian support removed Support for cluster related APIs

hardware (CCs and transceivers) Added functionalities to get detailed

2 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

3 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

4 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work.

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

6 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**Known Limitations**

No requirements on FlexRay StateManager listed in this document.

7 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

The goal of this document is to define to what extent elements of the basic software have to be configurable and what preliminaries they have to comply with to meet the

existing elements of modules of automotive software. Only in case of "good reasons"

Nevertheless the information about basic software elements additionally required has

Data transmission accesses to the FlexRay Interface while FlexRay Communication

As far as possible, the set of basic software elements should consist of already

If such the definition of these new elements is not part of this work package.

The first scope for specification of requirements on basic software modules is systems which are not safety relevant. For this reason safety requirements are

Controllers are out of sync or in shutdown state shall not return an error.

integrate into an ongoing communication, resp.

Redundancy (in the time or spatial domain) is not supported by the FlexRay Interface; redundancy has to be explicitly modeled on a higher BSW layer.

There are functional restrictions imposed by the FlexRay Protocol Specification [FR\_PROT\_SPEC] concerning Wake-Up and Start-up. In both cases, it is not guaranteed by the FlexRay Protocol Specification that the intended result will be

 Start-up: It is not guaranteed that the start-up process will be successful, i.e. after initiating a start-up, it is not guaranteed that the FlexRay Communication Controller will successfully establish a communication on the Cluster, or

 Wake-up: It is not guaranteed that the wake-up process will be successful, i.e. after the FlexRay Communication Controller has sent a wake-up pattern on a specific FlexRay Channel, it is not guaranteed that all other FlexRay Communication Controllers connected to this Channel actually do wake up.

A higher AUTOSAR BSW module has to provide a supervision mechanism to ensure

that the intended result of these operations will be reached. This mechanism is

supported by features requested by the FlexRay Software Requirements

new elements of basic software should be part of the set.

<span id="page-6-0"></span>**1 Scope of document**

to be given to related work groups.

Constraints and restrictions

assigned to medium priority.

reached, i.e. in case of:

Specification documents in hand.

tailoring requirements.

8 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

Each module-specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

<span id="page-7-0"></span>**2 How to read this document**

<span id="page-7-1"></span>**2.1 Conventions used**

different course.

provides.)

described with this label.

<span id="page-7-2"></span>**2.2 Requirement structure**

under the following headlines (where applicable):

specified in [TPS\_STDT\_0078].

unique ID rather than chapter or page numbers!

In requirements, the following specific semantics are used

which they are used modifies the force of these words.

is an absolute requirement of the specification.

is an absolute prohibition of the specification.

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

The representation of requirements in AUTOSAR documents follows the table

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted . Note that the requirement level of the document in

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the definition

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the definition

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

9 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

Configuration (Which elements of the module need to be configurable?)

Dependencies on other SW modules (e.g. Description Templates, Tooling, ...)

Not each requirement in this SRS does necessarily map to exactly one API call of the respective AUTOSAR FlexRay SW module. It might be possible that one API call

It might also be possible that some requirements address internal features of the AUTOSAR FlexRay SW modules and do not require an API call at all in order to be

Implementations of the AUTOSAR FlexRay SW modules used in safety-critical environments might only be allowed to fulfill a subset of the requirements described

Apart from this safety-critical case, every requirement listed in this document is mandatory, i.e. each implementation of an AUTOSAR FlexRay SW module **MUST** fulfill all respective requirements in this document so if that SW module is being used with a hardware supporting the full feature set, the full functionality of the AUTOSAR

However, if the underlying hardware does NOT support a specific feature, the AUTOSAR FlexRay SW modules do NOT have to emulate this functionality if that

If a higher layer BSW module calls an API of the AUTOSAR FlexRay SW modules that operates on an optional feature of the FlexRay Specification, and this feature is not supported in the system in question, the respective FlexRay SW modules shall

In general, the FlexRay Interface has no knowledge of the origin of a PDU passed to

Therefore, throughout this document, unless stated otherwise, the term "PDU" is

requirement is explicitly marked as "**if supported by the FlexRay CC**".

Functional Requirements:

 Normal Operation Shutdown Operation

Fault Operation

Non-Functional Requirements: Timing Requirements

Resource Usage

fulfills multiple requirements.

FlexRay SW module is available.

raise an error in debug mode.

being used for PDUs originating or sent to:

AUTOSAR COM (I-PDU), or

it in an API call.

Usability

...

...

fulfilled.

herein.

Initialization

10 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

FlexRay TP (N-PDU), or

Throughout this document the term "**configuration**" is being used in several requirements. Unless otherwise noted, this term refers to the configuration of the respective software module that affects the **runtime behavior** but *not* the generated

**executable code** of this software module. The most prominent case of such a configuration is the FlexRay communication schedule. Enabling the development

Accordingly, the term "configuration data" in general refers to pure data (representing

Throughout this document, several scenarios for **changing configuration data** are

 "**pre compile time**" = carried out *before* compiling the code of the FlexRay Interface/Driver, since the code generation might or will depend on this setting.

 "**at system configuration time**" = static configuration parameters stored in the FlexRay Interface/Driver; may be defined *after* compilation of the code of the FlexRay Interface/Driver, but have to be defined *before* the first execution

 "**by a flashing process**" = data (not code!) manipulation carried out in a *flashing process* of a flashable memory (in general a Flash-EEPROM) e.g. in a garage, but *not* while the car is being driven. Usually used to *replace* a static

 "**during runtime**" = *dynamically switching* (in normal active mode of the FlexRay CC, if supported by the FlexRay CC) between different configuration

configuration *already stored* in the ECU, or a part thereof.

parameter sets *statically stored* in the FlexRay Interface.

error handling in the executable code is explicitly not meant.

a certain configuration) and not to any executable code.

mentioned. They are being used as follows:

of the FlexRay Interface/Driver code.

FlexRay NM

11 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

<span id="page-10-0"></span>**3 Acronyms and abbreviations**

DEM Diagnostic Event Manager BSW module ComM CommunicationManager BSW module CC (FlexRay) Communication Controller

e.g. [lat.] exempli gratia = [eng.] for example

*Acronym: Description:* SW Software BSW Basic Software

*Abbreviation: Description:*

i.e. [lat.] id est = [eng.] that is

The following acronyms and abbreviations are being used throughout this document

12 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

<span id="page-11-1"></span>**4.1 Common Requirements (FlexRay Interface and FlexRay Driver)**

Support of the FlexRay Protocol 3.0 specification, for details see chapter [6.1](#page-19-1)

Support of at least 4 (possibly different) FlexRay Controllers per ECU with up

Transmit and receive FlexRay Frames in the static and in the dynamic

Support of (with respect to the FlexRay global time) asynchronous and

Packing and unpacking of multiple PDU into/out of one or more FlexRay

Single/multiple sender Cycle Multiplexing for scalable efficient bandwidth

 Provision of basic network management functions: Transmit/detect wake-up patterns; start-up, shutdown, sleep mode, start and stop communication

Configuration of the complete FlexRay system at system configuration time

Provision of the FlexRay Controller state e.g. for usage by FlexRay NM

For an overview of the structure of AUTOSAR software modules please see the

The FlexRay Interface shall provide a standardized interface to access the FlexRay Communication system/hardware. The FlexRay Interface shall be independent of the

Driver(s). The FlexRay Interface shall give access to one or several FlexRay Drivers

specific FlexRay CC(s) being used and its/their access through the FlexRay

<span id="page-11-2"></span>current AUTOSAR Layered Software Architecture Specification [LSA].

Connect the communication interface to the specific FlexRay Controller

Support of the FlexRay Protocol 2.1 specification

Abstraction of FlexRay Controller type specific features

to 2 Channels each and data rates up to 10 MBit/s

synchronous operation of the communication stack

Interface: PDU-based API to upper software layer

Run time reconfiguration of FlexRay Controllers

Provision of FlexRay bus errors

Abstraction of FlexRay specific features

Support of multiple FlexRay Clusters

<span id="page-11-0"></span>**4 Functional Overview**

segment

Frames

exploitation

**4.2 FlexRay Interface**

via one uniform interface.

13 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

The FlexRay Driver module shall offer to the FlexRay Interface Module, the user of the API, a uniform interface to access a number of FlexRay Communication Controllers, usually of the same type. The FlexRay Driver is a software layer which maps abstract functional requests to sequences of CC specific hardware accesses. The hardware implementation of a CC will be hidden from the FlexRay Interface; e. g. the number of transmit/receive buffers will not be visible outside a FlexRay Driver.

The FlexRay Transport Layer supports the protocol handling according ISO 10681-2.

Provides FlexRay time services, synchronization to FlexRay global time, interrupt services based on FlexRay global time, and synchronization of FlexRay Clusters to

The FlexRay Transceiver Driver is responsible to handle the FlexRay transceivers on

The FlexRay Transceiver is a hardware device, which mainly transforms the logical 1/0 signals of the FlexRay Communication Controller's ports to the bus compliant electrical levels, currents and timings. Within an automotive environment, there is

In addition, the transceivers are often able to detect electrical malfunctions like wiring issues, ground offsets or collisions. Depending on the interface, they are capable of

Some transceivers also support power supply control and wake-up via the bus. A lot of different wake-up/sleep and power supply concepts are available on the market

flagging the detected errors by a single port pin or very detailed via SPI.

with focus on the best cost-optimized solution for a given task.

<span id="page-12-0"></span>**4.3 FlexRay Driver**

<span id="page-12-1"></span>**4.4 Transport Layer FlexRay**

<span id="page-12-2"></span>**4.5 FlexRay Time Service**

**4.6 FlexRay Transceiver Driver**

<span id="page-12-3"></span>external time references

Hence the FlexRay Transport Layer provides support for a) unsegmented unacknowledged 1:1 communication b) segmented unacknowledged 1:1 communication c) unsegmented acknowledged 1:1 communication d) segmented acknowledged 1:1 communication

e) unsegmented unacknowledged 1:n communication

an ECU according to the expected state of the bus specific NM.

currently only one physical layer specified for FlexRay.

14 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

FlexRay Transceivers are very different in their behavior and supported features. The range starts with very simple FlexRay Transceivers, which are "always on", includes transceivers with support for advanced limp-home-handling and error detection and ends with so called system basis chips (SBC) which internally contain multiple

Latest developments are so called System Basis Chips (SBC) where not only the FlexRay transceivers but also power-supply control and advanced watchdogs are

A typical FlexRay Transceiver device is the TJA1080 device for a 10 MBit FlexRay

 **Standby**: No communication is possible but ECU is still powered. In addition, a transition to Sleep is only valid from this mode. Wake-up by bus is possible, too. **Sleep**: No communication is possible and ECU may be un-powered. Wake-up by

In parallel to the transceiver operation modes, the transceiver provides status information for the bus. The status is only relevant for operation mode Normal:

**Error**: The transceiver has detected a serious error on the bus which does not

The transceiver driver is able to store the local view on who has requested the wake-

**Remote wake-up event**: A remote wake-up event is the reception of at least two

**Local wake-up event**: A pulse on the FlexRay Transceiver device's WAKE pin (if

**Power on wake-up:** The FlexRay Transceiver device has become sufficiently

**Good**: No error, bus physics work correctly without any drawbacks.

implemented in one housing and are controlled via one interface (e.g. via SPI).

**Un-powered**: Neither communication nor wake-up is possible

**Read Only**: Transmission is inhibited, reception is possible

<span id="page-13-0"></span>bus with support for wake-up via the bus.

**4.6.1 Transceiver Operation Modes**

<span id="page-13-1"></span>bus is possible, too.

**4.6.2 Transceiver Error Status**

<span id="page-13-2"></span>allow further communication.

**4.6.3 Transceiver Wake-up Reason**

present) has caused the wake-up.

supplied after being not powered.

consecutive wake-up symbols via the bus.

<span id="page-13-3"></span>**No wake-up**: No wake-up has been detected.

**4.6.4 Remarks to the FlexRay Transceiver Driver**

FlexRay Transceivers, watchdog, voltage regulators and more.

up:

Important transceiver operation modes are:

**Normal**: Full communication is possible

15 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

The target of this document is to specify interfaces and behavior, which are applicable to most current and future FlexRay Transceivers on the market for nearly all use cases. The target is that the "user" of the transceiver functionality, typically the AUTOSAR CommunicationManager (ComM) and the AUTOSAR ECU State

It will not be possible to cover all possible combinations of FlexRay Transceivers with

Some FlexRay Transceivers offer additional functionality to improve e.g. ECU self-

ECU self-test and enhanced error detection are not defined within AUTOSAR and requiring such functionality in general will lock out most currently used (and cheap) transceiver devices. Therefore, features like "ground shift detection", "selective wakeup", "slope control" and others are not supported within these requirements. A general and "open" API like IOControl() is not applicable (and accepted) within

A system basis chip (SBC) contains, beside the FlexRay Transceivers, additional hardware related to power control and safety (e.g. multiple voltage regulators and a

In the AUTOSAR concept, a separate manager/driver/handler (in AUTOSAR called: Interface) is responsible for each identified hardware device. Therefore, the additional manager/driver/handler covers the functionality inside a SBC beside the transceiver driver (e.g. Watchdog Manager, non-volatile memory manager, power control driver, etc.). Due to the shared communication access and the (security-related) restrictions within this communication, independent handling of each SBC-sub-functionality will

This will lead to the situation that either a SBC could not be used within an AUTOSAR compliant ECU or (the better solution) a specialized manager/driver/handler for the SBC functionality with all APIs of each single domain

Manager (EcuM), are bus independent and therefore reusable.

<span id="page-14-0"></span>all conceivable power concepts within one AUTOSAR implementation.

**4.6.5 Explicitly uncovered FlexRay Transceiver Functionality**

test or enhanced error detection capability for diagnostics.

**4.6.6 System Basis Chip and FlexRay Transceiver Driver**

watchdog) and even more features (e.g. persistent memory).

<span id="page-14-1"></span>AUTOSAR due to portability and reuse.

not be possible.

has to be used.

16 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

<span id="page-15-0"></span>**5 Requirements Tracing**

RS\_BRF\_01016 AUTOSAR shall provide a

RS\_BRF\_01024 AUTOSAR shall provide

symbols

appropriate

RS\_BRF\_01056 AUTOSAR BSW modules

interfaces

RS\_BRF\_01088 AUTOSAR shall offer

needs

RS\_BRF\_01096 AUTOSAR shall support

ECUs

RS\_BRF\_01104 AUTOSAR shall support

and buses

RS\_BRF\_01120 AUTOSAR shall support re-

data

RS\_BRF\_01136 AUTOSAR shall support

start-up

RS\_BRF\_01144 AUTOSAR shall support

runtime

RS\_BRF\_01152 AUTOSAR shall support

RS\_BRF\_01192 AUTOSAR shall document

and the BSW

RS\_BRF\_01208 AUTOSAR OS shall support

RS\_BRF\_01248 AUTOSAR OS shall support

OSApplications

limited dynamic reconfiguration

RS\_BRF\_01040 AUTOSAR shall allow

software layers

modular design inside

naming rules for public

multiple instantiation of Basic Software Modules where

shall provide standardized

interfaces which allow to express high level

application communication

start-up and shutdown of

sleep and wake-up of ECUs

flashing of configured BSW

variants of configured BSW data resolved after system

configuration parameters which allow to trade interrupt response time against

all architectural constraints which exist to use the RTE

to start lists of tasks regularly

to terminate and restart

**Requirement Description Satisfied by**

SRS\_Fr\_05039, SRS\_Fr\_05157

SRS\_Fr\_05010, SRS\_Fr\_05077

SRS\_Fr\_05007, SRS\_Fr\_05097

SRS\_Fr\_05109, SRS\_Fr\_05134

SRS\_Fr\_05160, SRS\_Fr\_05161

SRS\_Fr\_05116, SRS\_Fr\_05137

SRS\_Fr\_05055, SRS\_Fr\_05169

SRS\_Fr\_05218

SRS\_Fr\_05147

SRS\_Fr\_05123

SRS\_Fr\_15106

SRS\_Fr\_05131

SRS\_Fr\_05221

SRS\_Fr\_05114

SRS\_Fr\_05053, SRS\_Fr\_05156, SRS\_Fr\_05166, SRS\_Fr\_05167, SRS\_Fr\_05216, SRS\_Fr\_05217,

SRS\_Fr\_05018, SRS\_Fr\_05117, SRS\_Fr\_05136, SRS\_Fr\_05149, SRS\_Fr\_05158, SRS\_Fr\_05159,

SRS\_Fr\_05011, SRS\_Fr\_05012, SRS\_Fr\_05015, SRS\_Fr\_05031, SRS\_Fr\_05056, SRS\_Fr\_05088,

17 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

RS\_BRF\_01312 AUTOSAR RTE shall

RS\_BRF\_01320 AUTOSAR RTE shall

modules

RS\_BRF\_01424 AUTOSAR services shall

services

RS\_BRF\_01432 AUTOSAR services shall

RS\_BRF\_01448 AUTOSAR services shall

RS\_BRF\_01472 AUTOSAR shall support modes

RS\_BRF\_01488 AUTOSAR RTE and BSW

sleep

rules

data

RS\_BRF\_01544 AUTOSAR communication

RS\_BRF\_01560 AUTOSAR communication

RS\_BRF\_01584 AUTOSAR communication

gateway

RS\_BRF\_01616 AUTOSAR communication

RS\_BRF\_01632 AUTOSAR communication

shall support data consistency of groups of

signals

signals

RS\_BRF\_01640 AUTOSAR communication

RS\_BRF\_01688 AUTOSAR communication

RS\_BRF\_01528 AUTOSAR mode

management

support procedure-call

schedule SWC and BSW

RS\_BRF\_01332 - SRS\_Fr\_05138

support system time services

support communication

support mode and state

shall support standardized modes for ECU start up, ECU shut down with restart, and for putting an ECU to

management shall perform actions based on the evaluation of configured

shall define transmission and reception of communication

shall support mapping of signals into transferrable protocol data units

shall support an IPDU

shall support initial values for

shall support transmit and receive cancelation

shall support to put buses synchronously to sleep

SRS\_Fr\_05002

SRS\_Fr\_05115

SRS\_Fr\_05219

SRS\_Fr\_05150

SRS\_Fr\_05171

SRS\_Fr\_05170

SRS\_Fr\_05088

SRS\_Fr\_05126

SRS\_Fr\_05148

SRS\_Fr\_05058, SRS\_Fr\_05059

SRS\_Fr\_05006, SRS\_Fr\_05130

SRS\_Fr\_05004, SRS\_Fr\_05027, SRS\_Fr\_05170,

SRS\_Fr\_05011, SRS\_Fr\_05013, SRS\_Fr\_05031,

SRS\_Fr\_05093, SRS\_Fr\_05205, SRS\_Fr\_05215

SRS\_Fr\_05060, SRS\_Fr\_15060

SRS\_Fr\_05019, SRS\_Fr\_05044, SRS\_Fr\_05046, SRS\_Fr\_05047, SRS\_Fr\_05048, SRS\_Fr\_05049, SRS\_Fr\_05050, SRS\_Fr\_05051, SRS\_Fr\_05052

SRS\_Fr\_05061, SRS\_Fr\_05120, SRS\_Fr\_05121

communication

SRS\_Fr\_05016, SRS\_Fr\_05063

SRS\_Fr\_05000, SRS\_Fr\_05001, SRS\_Fr\_05002, SRS\_Fr\_05003, SRS\_Fr\_05004, SRS\_Fr\_05005, SRS\_Fr\_05006, SRS\_Fr\_05007, SRS\_Fr\_05008, SRS\_Fr\_05009, SRS\_Fr\_05010, SRS\_Fr\_05011, SRS\_Fr\_05012, SRS\_Fr\_05013, SRS\_Fr\_05015, SRS\_Fr\_05016, SRS\_Fr\_05018, SRS\_Fr\_05019, SRS\_Fr\_05022, SRS\_Fr\_05024, SRS\_Fr\_05027, SRS\_Fr\_05031, SRS\_Fr\_05033, SRS\_Fr\_05034, SRS\_Fr\_05039, SRS\_Fr\_05042, SRS\_Fr\_05044, SRS\_Fr\_05046, SRS\_Fr\_05047, SRS\_Fr\_05048, SRS\_Fr\_05049, SRS\_Fr\_05050, SRS\_Fr\_05051, SRS\_Fr\_05052, SRS\_Fr\_05053, SRS\_Fr\_05055, SRS\_Fr\_05056, SRS\_Fr\_05058, SRS\_Fr\_05059, SRS\_Fr\_05060, SRS\_Fr\_05061, SRS\_Fr\_05063, SRS\_Fr\_05064, SRS\_Fr\_05065, SRS\_Fr\_05066, SRS\_Fr\_05071, SRS\_Fr\_05072, SRS\_Fr\_05073, SRS\_Fr\_05074, SRS\_Fr\_05075, SRS\_Fr\_05076, SRS\_Fr\_05077, SRS\_Fr\_05088, SRS\_Fr\_05089, SRS\_Fr\_05090, SRS\_Fr\_05093, SRS\_Fr\_05095, SRS\_Fr\_05096, SRS\_Fr\_05098, SRS\_Fr\_05106, SRS\_Fr\_05109, SRS\_Fr\_05114, SRS\_Fr\_05115, SRS\_Fr\_05116, SRS\_Fr\_05117, SRS\_Fr\_05120, SRS\_Fr\_05121, SRS\_Fr\_05123, SRS\_Fr\_05125, SRS\_Fr\_05130, SRS\_Fr\_05131, SRS\_Fr\_05132, SRS\_Fr\_05133, SRS\_Fr\_05134, SRS\_Fr\_05135, SRS\_Fr\_05136, SRS\_Fr\_05137, SRS\_Fr\_05138, SRS\_Fr\_05144, SRS\_Fr\_05147, SRS\_Fr\_05148, SRS\_Fr\_05149, SRS\_Fr\_05150, SRS\_Fr\_05151, SRS\_Fr\_05152, SRS\_Fr\_05156, SRS\_Fr\_05157, SRS\_Fr\_05158, SRS\_Fr\_05159, SRS\_Fr\_05160, SRS\_Fr\_05161, SRS\_Fr\_05166, SRS\_Fr\_05167, SRS\_Fr\_05168, SRS\_Fr\_05169, SRS\_Fr\_05170, SRS\_Fr\_05171, SRS\_Fr\_05172, SRS\_Fr\_05174, SRS\_Fr\_05175, SRS\_Fr\_05200, SRS\_Fr\_05201, SRS\_Fr\_05202, SRS\_Fr\_05203, SRS\_Fr\_05204, SRS\_Fr\_05205, SRS\_Fr\_05206, SRS\_Fr\_05207, SRS\_Fr\_05208, SRS\_Fr\_05209, SRS\_Fr\_05210, SRS\_Fr\_05211, SRS\_Fr\_05212, SRS\_Fr\_05213, SRS\_Fr\_05214, SRS\_Fr\_05215, SRS\_Fr\_05216, SRS\_Fr\_05217, SRS\_Fr\_05218, SRS\_Fr\_05219, SRS\_Fr\_05221, SRS\_Fr\_05222, SRS\_Fr\_05223, SRS\_Fr\_05224, SRS\_Fr\_05225, SRS\_Fr\_05226, SRS\_Fr\_15006, SRS\_Fr\_15007, SRS\_Fr\_15009,

SRS\_Fr\_05211

18 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

RS\_BRF\_02144 AUTOSAR diagnostic shall SRS\_Fr\_05168, SRS\_Fr\_05207, SRS\_Fr\_05208,

SRS\_Fr\_15009

SRS\_Fr\_15060, SRS\_Fr\_15106

SRS\_Fr\_05008, SRS\_Fr\_05073, SRS\_Fr\_05090, SRS\_Fr\_05095, SRS\_Fr\_05098, SRS\_Fr\_05172, SRS\_Fr\_05206, SRS\_Fr\_05226, SRS\_Fr\_15006,

RS\_BRF\_01696 AUTOSAR communication

RS\_BRF\_01720 AUTOSAR communication

RS\_BRF\_01752 AUTOSAR communication

RS\_BRF\_01760 AUTOSAR communication

FlexRay

shall support the standardized transport protocol for Diagnostics on

CAN

shall support the standardized transport protocol for Diagnostics over

shall support FlexRay

shall support selective shutdown of nodes while bus communication is active

SRS\_Fr\_05209, SRS\_Fr\_05212

SRS\_Fr\_05210

SRS\_Fr\_05213

SRS\_Fr\_05175, SRS\_Fr\_05200, SRS\_Fr\_05201, SRS\_Fr\_05202, SRS\_Fr\_05203, SRS\_Fr\_05204,

19 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

provide standardized diagnostic services for

abnormal operative

time hardware tests

classification and handling of

RS\_BRF\_0241 - SRS\_Fr\_05003, SRS\_Fr\_05076

external testers

RS\_BRF\_02168 AUTOSAR diagnostics shall provide a central

conditions

RS\_BRF\_02224 AUTOSAR shall support run-

20 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**6.1.1.1.2 [SRS\_Fr\_05001] Asynchronous SW Modules shall be supported**

<span id="page-19-0"></span>**6 Requirements Specification**

Compatibility overview on supported FlexRay CC features

Feature FlexRay 2.1 FlexRay 3.0

WUDOP in SymbolWindow N/A not supported POC: deferred ready N/A not supported POC: deferred halt N/A supported FIFO support supported supported 2nd absolute timer N/A supported Message ID filtering supported supported TT-E, TT-M N/A supported

Static slot multiplexing N/A supported Baud rate 10 2.5, 5, 10 number of valid start-up frames N/A supported

NM Vector update supported added: early update

repetition cycle filtering values 1,2,4,8,16,32,64 1,2,4,5,8,10,16,20,32,40,50,64

**6.1.1.1.1 [SRS\_Fr\_05000] Synchronous SW Modules shall be supported**

the FlexRay global time.

transmission via FlexRay.

the Flexray cycle

Macrotick within the flexraycycle

*Dependencies:* [SRS\_Fr\_05001] Support of Asynchronous SW Modules

*Description:* The FlexRay-related BSW modules of the AUTOSAR communication stack

*Rationale:* An application (or software module) running synchronously to the FlexRay

*Use Case:* For some applications (e.g. chassis function as regulator) it is advantageous

the FlexRay bus, hence to the FlexRay global time.

shall support applications (or software modules) running synchronously to

global time (i.e. it is driven by the FlexRay global time) shall be able to efficiently communicate via FlexRay, since an application (or software module) running synchronously to the FlexRay global time allows an optimal adaptation of the data processing schedule to the schedule of the data

The sychronisation point of a sw module with FR can be set on each

to run the application synchronously to sensors and actuators connected to

It shall be possible to start an SW Module at a specific Flexray time within

<span id="page-19-1"></span>**6.1 Functional Requirements**

**6.1.1.1 General requirements**

*Type:* Valid

*Supporting Material:* --

⌋(RS\_BRF\_01752)

⌈

21 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Description:* The FlexRay-related BSW modules of the AUTOSAR communication stack

Frames being sent in this Slot from Cycle to Cycle.

*Description:* The FlexRay-related BSW modules of the AUTOSAR communication stack

*Rationale:* An application (or software module) running asynchronously to the FlexRay

*Use Case:* For some applications (e.g. body or gateway) it is advantageous to run the

**6.1.1.1.3 [SRS\_Fr\_05002] FlexRay Interface and FlexRay Driver shall operated** 

*Description:* The FlexRay-related BSW modules of the AUTOSAR communication stack

*Rationale:* The FlexRay Interface and the FlexRay Driver shall be synchronous to the

run asynchronously to the FlexRay global time.

*Use Case:* An ECU with all SW modules running asynchronously to the FlexRay global

synchronous SW modules.

**6.1.1.1.4 [SRS\_Fr\_05003] Slot/Cycle Multiplexing shall be supported**

time. *Dependencies:* [SRS\_Fr\_05000],[SRS\_Fr\_05001]

shall encapsulate all synchronous services to enable a completely

the FlexRay global time(s) of all involved FlexRay Communication Controllers by using services of the respective FlexRay Driver.

asynchronous usage of the FlexRay-related BSW modules by all upper-layer SW modules. Therefore, the FlexRay Interface shall operate synchronized to

FlexRay bus to support synchronous communication and to avoid buffering and queuing. Also, each upper-layer SW module shall have the possibility to

Note that (for example in case of asynchronous gateways) the global time of multiple FlexRay Controllers in a single ECU might be different, since they are connected to different FlexRay Clusters. In this case, the respective operations for each single Communication Controller are to be performed

shall support the FlexRay Slot/Cycle Multiplexing mechanism which is used to use a FlexRay Slot on a Channel more efficiently by alternating the

If [SRS\_Fr\_05001] applies to all other SW modules (i.e. all upper-layer software modules run completely asynchronously to any FlexRay global time), the FlexRay Interface and the FlexRay Driver(s) it controls are the only

synchronously to this Communication Controller's global time.

the FlexRay global time.

*Dependencies:* [SRS\_Fr\_05000] Support of Synchronous SW Modules

software design.

time.

**synchronized to the global time**

shall support applications (or software modules) running asynchronously to

global time (i.e. it has no "knowledge" about the FlexRay global time) shall be able to communicate via FlexRay, since an application (or software module) running asynchronously to the FlexRay global time allows a flexible

application event-triggered, hence asynchronously to the FlexRay global

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01752,RS\_BRF\_01312)

⌋( RS\_BRF\_01752)

⌈

In the static segment, the FlexRay Slot/Cycle Multiplexing mechanism allows an ECU to transmit different Frame contents in the same Slot in different

In the dynamic segment, the FlexRay Cycle Multiplexing mechanism allows several ECUs to share the same Slot by uniquely assigning certain Cycles (to be accurate: FlexRay Cells of the same Slot) to each ECU. This is called

Both kinds of Slot/Cycle Multiplexing mechanisms shall be supported by the

extensive and effective use of the Cycle Multiplexing mechanism.

Cycles. This is called "Single Sender Slot Multiplexing".

"Multiple Sender Slot Multiplexing".

*Rationale:* Optimal uses of the FlexRay bandwidth can only be reached with an

*Use Case:* In the following example, an ECU sends two different Frame contents in the same Slot and thus effectively uses this resource.

FlexRay-related BSW modules.

*Dependencies:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

⌋( RS\_BRF\_01752,RS\_BRF\_01144)

⌈

*Supporting Material:* [FR\_PROT\_SPEC]

⌋( RS\_BRF\_01752,RS\_BRF\_0241)

22 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**6.1.1.1.6 [SRS\_Fr\_05055] Timer Interrupts during Shutdown shall be avoided**

**6.1.1.1.5 [SRS\_Fr\_05169] Timer Interrupts during Start-up shall be avoided**

phase of the ECU.

cause problems.

*Dependencies:* [SRS\_Fr\_05055] Avoid Timer Interrupts during Shutdown

*Description:* The FlexRay-related BSW modules of the AUTOSAR communication stack

*Rationale:* Interrupts occurring before the entire ECU software has been initialized may

shall ensure that no timer interrupt raised from a FlexRay Communication Controller will be forwarded to other software modules during the start-up

23 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**6.1.1.1.8 [SRS\_Fr\_05217] An API to report FlexRay Status Data for number of Sync** 

*Rationale:* Status data contains number of sync frames received or transmitted for each

*Use Case:* Necessary for Diagnostic purposes to detect persistent asymmetry between applied clock correction terms of different nodes.

Useful to set DTC. Allows to service the nodes that are missing.

*Description:* It shall be possible to report FlexRay Status Data for number of Sync

*Description:* The FlexRay-related BSW modules of the AUTOSAR communication stack

*Rationale:* Interrupts occurring while the ECU software is being shut down may cause

**6.1.1.1.7 [SRS\_Fr\_05216] An API to query the FlexRay Rate and Offset Correction** 

*Description:* 1) It shall be possible to query rate and offset correction of a specific

*Rationale:* It could be useful to know the current drift rate and the offset of every

faults in the following components:

 communication components address, data and control buses *Use Case:* The monitoring of 'drift' of dedicated FlexRay controllers could shorten the

synchronization algorithm

peripheral devices

prediction of hardware errors.

FlexRay controller.

 CPU memory

error analysis.

Frames by an API

channel.

phase of the ECU.

*Dependencies:* [SRS\_Fr\_05169] Avoid Timer Interrupts during Start-up

problems.

shall ensure that no timer interrupt raised from a FlexRay Communication Controller will be forwarded to other software modules during the shutdown

FlexRay Communication Controller calculated by the clock

2) It shall be possible to send rate and offset correction on the bus

The valid feature is needed to fulfill the safety requirement OSR107

The monitoring of 'drift' of dedicated FlexRay controllers could allow the

AUTOSAR shall provide ECU hardware monitoring and testing to detect

⌈

⌈

⌈

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

⌋( RS\_BRF\_01752, RS\_BRF\_01056)

**Frames shall be created**

⌋(RS\_BRF\_01752, RS\_BRF\_01144)

**shall be created**

24 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Use Case:* Active NM only after controller transitions from Key Slot Mode to normal communication (i.e., all slots are activated).

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01752, RS\_BRF\_01472)

⌋( RS\_BRF\_01752, RS\_BRF\_01056)

⌈

⌈

⌋( RS\_BRF\_01752, RS\_BRF\_01056)

**Frame IDs shall be created**

by an API

channel.

**6.1.1.1.9 [SRS\_Fr\_05218] An API to report FlexRay Status Data for list of Sync** 

*Description:* It shall be possible to report FlexRay Status Data for list of Sync Frame IDs

*Rationale:* Status data contains list of Sync Frame IDs received or transmitted for each

*Use Case:* Necessary for Diagnostic purposes to detect persistent asymmetry between applied clock correction terms of different nodes.

*Description:* FlexRay includes a "Key Slot Mode" mode that can be configured for use as

**6.1.1.1.10[SRS\_Fr\_05219] FlexRay Key Slot Mode shall be supported**

integrate there are two possibilities.

transmissions to be enabled.

*Rationale:* FlexRay provides support for Key Slot Mode.

Useful to set DTC. Allows to service the nodes that are missing.

an extension of the startup process. During integration all FlexRay nodes only transmit one frame in the static segment (identified as the "key slot"). They do this to minimize the number of frames they might corrupt if their timing is incorrect and they transmit in the slots of other nodes. Once they

Nodes that do NOT use the Key Slot Mode allow their other frames (static and dynamic) to be automatically enabled as soon as they integrate. The underlying assumption is that the mere fact that they integrated is sufficient

Nodes that use the Key Slot Mode must enable the transmission of their other frames with an explicit host command. The underlying assumption in this case is that the host will first perform some sort of explicit confirmation that its transmitted frames are properly timed before it executes the command. This covers the scenario where only the transmission timing is flawed - in a way that does not impact the ability to integrate. The likely way to perform this confirmation is to configure another node to explicitly confirm the timing of the Key Slot frame(s) with a flag in a frame that it transmits. It simply sends a specified frame with the confirmation flag set if it receives the single frame from the node whose timing it is supervising. If the host sees receives this confirmation flag, it issues the command to the controller to

confirmation of their conformance to the schedule to allow these

disable Key Slot Mode and this causes all frames to be enabled.

node is sure that it is not interfering with transmission of normal

Slot Mode when it is sure that it is in a compatible system mode.

Key Slot Mode is used for Diagnostics to limit transmission of all slots until

communication messages by other nodes, i.e., the node transitions from Key

25 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**6.1.1.1.14[SRS\_Fr\_05224] Payload Preamble Indicator Bit shall be supported**

**6.1.1.1.11[SRS\_Fr\_05223] The number of Startup Frames shall be available**

*Description:* It shall be possible to detect the situation that no startup frames are present

*Use Case:* A network with 3 coldstart nodes and 2 sync nodes. If the 3 coldstart nodes

**6.1.1.1.12[SRS\_Fr\_05220] The buffer shall be immediatly accessible for read** 

*Description:* The FlexRay related BSW modules of the AUTOSAR communication stack

*Rationale:* If a PDU is received by the communication controller in every cycle, but

*Use Case:* To introduce functionality for direct read access to the CC is especially

event-driven protocol, e.g. CAN.

**6.1.1.1.13[SRS\_Fr\_05225] The CHI Command shall be called at any time** 

*Rationale:* Influencing factor of the start-up behavior of a FlexRay Cluster

*Description:* It shall be possible to call the CHI Command at an arbitrary point in time

*Use Case:* The start-up time of an ECU can be taken into consideration to ensure that start-up attempts are not missed on receiver side.

the network without a previous shutdown of all nodes.

*Rationale:* Every network consists of at least 2 Coldstart nodes and these coldstart

restart with all nodes.

nodes.

request.

but the FlexRay is still operating because of still available sync frames.

nodes send startup frames. All Coldstart nodes are shut down if no startup frame is present thus it is impossible for any node to integrate himself into

The indication could be used to "force a shutdown of all nodes" to allow for a

fall asleep/perform a restart because of an error (e.g. reset or low voltage) it is necessary to restart the FlexRay to allow the reintegration of all FlexRay

shall provide a method to allow immediate buffer access for read operations.

where the task is only acting on it occasionally, it does not make sense, that the FlexRay Driver and Interface transfers this PDU every time, but only on

useful, if the FlexRay is solely used as a high-bandwidth replacement for an

⌈

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**operations**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01752)

⌋( RS\_BRF\_01752,RS\_BRF\_01616,)

⌋( RS\_BRF\_01752)

26 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Use Case:* Systems, where not only the FlexRay stack, but also the applications are

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01752, RS\_BRF\_01208)

**synchronized task**

interrupt.

resources.

task directly.

⌋( RS\_BRF\_01752)

⌈

*Description:* It shall be possible to switch the Payload Preamble Indicator Bit

beginning of the payload.

preamble indicator indicates the

**6.1.1.1.15[SRS\_Fr\_05221] The Job list Execution shall be triggered by a** 

*Description:* The FlexRay related BSW modules of the AUTOSAR communication stack

*Rationale:* AUTOSAR allows letting event-driven tasks act on the time-triggered

*Rationale:* The payload preamble indicator indicates whether or not an optional vector

*Use Case:* If the frame is transmitted in the static segment the payload preamble

is contained within the payload segment of the frame transmitted

indicator indicates the presence of a network management vector at the

If the frame is transmitted in the dynamic segment the payload preamble indicator indicates the presence of a message ID at the beginning of the payload. If the frame is transmitted in the static segment the payload

presence of a network management vector at the beginning of the payload.

shall provide a method to trigger the functionality, usually implemented in the

Therefore, if the OS provides a method to synchronize a task to the FlexRay cycle, e.g. by using a Synchronized Rate Monotonous Scheduler, it can trigger the FlexRay protocol stack without wasting crucial interrupt

FlexRay system. This is done by synchronizing the FlexRay stack to the

In future systems, not only the FlexRay stack, but also the applications will be synchronized to use all advantages of time-triggered systems. When this happens, all transmit and receive operations by the task will already be synchronized to the FlexRay cycle. The internal synchronization mechanism

Therefore the synchronization using an interrupt service routine, as currently required by the AUTOSAR FlexRay documents (Requirements, Interface, Driver, …), shall not remain the only solution. There shall be an option to

synchronized. The method will reduce interrupt resource consumption.

FlexRay cycle (FlexRay Interrupt Service Routine, JobList, …).

of the FlexRay stack is then not necessary any more. The resource consumption (Memory, Processing Power, Runtime, Application jitter through interrupt load), currently a significant factor, can be dramatically reduced, when the Job List Execution can be triggered by a synchronized

provide the synchronization using a synchronized OS-task.

interrupt service routine by an OS-task, instead of using the FlexRay

27 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**6.1.2.1.1 [SRS\_Fr\_05004] The FlexRay Interface shall provide a PDU-based data** 

*Description:* The FlexRay Interface shall provide a PDU-based data API to all upper

*Rationale:* A PDU-based data API is needed in order to fulfill [SRS\_Fr\_05003] in an

the synchronous features of the FlexRay protocol.

identification of the most recently received value).

An ECU sends the following PDUs using a 5ms Cycle:

 Controller Status (C) with a 20ms period Fault Status (F) with a 80ms period

Acceleration (A) with a 2,5ms period

Status (S) with a 5ms period

In order to fulfill [SRS\_Fr\_05002], the FlexRay Interface needs to abstract

In order to fulfill [SRS\_Fr\_05003], a FlexRay Slot-based API is not possible. On the other hand, a FlexRay Cell-based API needs a lot of resources (one local memory space per FlexRay Cell) and performance (e.g. for the

Moreover, in the static segment of the FlexRay Cycle, all FlexRay Cells always have the same length, independent of the Cell contents. To obtain an optimal use of the FlexRay bandwidth, the FlexRay Interface shall allow transferring PDUs with different transmission periods in the same FlexRay

<span id="page-26-0"></span>**6.1.2 FlexRay Interface**

⌈

**6.1.2.1 General Requirement**

*Type:* Valid

**API to all upper layers.**

layers.

Cell. *Use Case:* The following series-relevant example:

optimal way.

28 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Rationale:* In certain configurations of the FlexRay Interface and the FlexRay CC, this

*Description:* The FlexRay Interface shall be configurable at system configuration time to

more than one bit in the FlexRay Frame.

for each FlexRay Frame.

Conclusion: Only half the bandwidth is required if multiple PDUs are

AUTOSAR Com stack to identify each single PDU and to decide on the handling of the respective PDU. Within the FlexRay Interface, independent sets of PDU-IDs may be used for independent types of operation (i.e.

Unlike with other communication systems – as for example CAN – the

generate, transmit, and (upon reception) handle PDU-based update/valid information where necessary. Per PDU, this information shall not consume

This feature shall be configurable at system configuration time independently

information is necessary in order for the receiving FlexRay Interface to be able to decide whether a specific PDU contained in a received FlexRay

Frame-ID is not sufficient for the identification of an PDU

*Use Case:* Interaction of the FlexRay Interface with higher layer BSW modules, e.g. the

**6.1.2.1.3 [SRS\_Fr\_05126] PDU Update/Valid Information shall be handled**

scheduled per FlexRay Cell.

*Description:* The FlexRay Interface shall identify each PDU with a unique PDU-ID, based on the operation to be carried out with this PDU. *Rationale:* Unique PDU-IDs are being used in each BSW module throughout the

**6.1.2.1.2 [SRS\_Fr\_05010] Each PDU shall have one PDU-ID** 

sending & receiving).

PDU-Router.

*Dependencies:* [SRS\_Fr\_05002],[SRS\_Fr\_05003]

*Supporting Material:* --

*Type:* Valid

⌈

⌈

⌋( RS\_BRF\_01752, RS\_BRF\_01560)

*Dependencies:* [SRS\_Fr\_05004]

⌋( RS\_BRF\_01752, RS\_BRF\_01024)

*Supporting Material:* --

*Type:* Valid

29 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Description:* The FlexRay Interface shall support PDU transmission buffer queues

**6.1.2.1.6 [SRS\_Fr\_05130] The FlexRay Interface shall support PDU transmission** 

Frame is up-to-date or outdated.

*Dependencies:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01040,RS\_BRF\_01752)

**buffer queues**

⌋( RS\_BRF\_01040)

⌋( RS\_BRF\_01632)

⌈

⌈

⌈

*Supporting Material:* Signal update information of COM

**at least four FlexRay Drivers**

supports.

Driver.

*Dependencies:* [SRS\_Fr\_05007],[SRS\_Fr\_05065]

ECU.

*Dependencies:* [SRS\_Fr\_05065], [SRS\_Fr\_05097]

*Use Case:* An ECU connected to two FlexRay Clusters.

*Use Case:* Assume two PDUs to be packed into the same FlexRay Frame. Assume

**6.1.2.1.4 [SRS\_Fr\_05097] The FlexRay Interface shall be able to communicate with** 

*Rationale:* Required in order to fulfill [SRS\_Fr\_05007] for four different types of FlexRay

**6.1.2.1.5 [SRS\_Fr\_05007] The FlexRay Interface shall be able to communicate with at least four FlexRay CCs via the appropriate FlexRay Driver(s)**

*Rationale:* Future network topologies might demand more than one FlexRay CC on one

*Description:* The FlexRay Interface shall be able to communicate with at least four

FlexRay Interface supports.

*Description:* The FlexRay Interface shall be able to communicate with at least four

further that only one of the two PDUs has been updated before the

scheduled sending of this Frame, and the other PDU has not. The receiver needs to be able to recognize which of the PDUs is valid (i.e. contains updated data) and which is not (i.e. contains invalid or old data). Therefore, this update information has to be generated by the sending FlexRay Interface and transmitted via the FlexRay bus to the receiving FlexRay Interface which evaluates it and acts according to this evaluation.

FlexRay Drivers. The actual number of FlexRay Drivers serviced by the FlexRay Interface shall be defined at system configuration time and shall be less or equal to the number of FlexRay Drivers this FlexRay Interface

Communication Controllers, each of them requiring their own FlexRay

FlexRay CCs via the appropriate FlexRay Driver(s). The actual number of

CCs operated by the FlexRay Interface shall be defined at system configuration time and shall be less or equal to the number of CCs this

(FIFOs) of configurable size located in a higher BSW module by queuing the

but might forward the transmission request to the FlexRay Interface faster (within a limited time interval) than this PDU can be transmitted via FlexRay.

buffer which is realized by calling an API provided by FlexRay Driver.

dynamic segment and its containing data becomes outdated, such a request

copy, by means of the corresponding FlexRay Driver, the data into/from the FlexRay CC's transmit/receive buffers at the desired point in the FlexRay

This copy operation shall be carried out in a task configured (i.e. scheduled)

at system configuration time. This task has to be synchronous to the communication schedule of the involved FlexRay CC. Together with the copy operation, a reconfiguration of a transmit/receive buffer during normal

active mode may be carried out, if supported by the FlexRay CC. The configuration of the copy operation (i.e. the schedule) shall be

transmit requests originating from this BSW module. *Rationale:* A higher BSW module might use a FIFO to queue PDUs to be transmitted,

**6.1.2.1.7 [SRS\_Fr\_05215] The FlexRay Interface shall provide an API that cancels** 

*Description:* The FlexRay Interface shall provide an API that cancels transmit request. *Rationale:* Cancellation API is a functionality to remove transmit request from CC's

should be cancelled by this API.

*Use Case:* When transmission of L-PDU is suspended due to the congested condition in

**6.1.2.1.9 [SRS\_Fr\_05060] Scheduling of Copy Operation into/from FlexRay CC shall** 

*Description:* The FlexRay Interface shall be configured at system configuration time to

changeable by a flashing process.

communication schedule.

*Rationale:* FlexRay Controllers have to be serviced synchronously to the FlexRay

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* [-- *Supporting Material:* --

**6.1.2.1.8 Configuration**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

⌋( RS\_BRF\_01752, RS\_BRF\_01320)

⌈

⌈

⌈

⌋( RS\_BRF\_01752, RS\_BRF\_01544)

**transmit request**

⌋( RS\_BRF\_01752, RS\_BRF\_01640)

**be possible**

global time.

*Dependencies:* [SRS\_Fr\_05058], [SRS\_Fr\_05034]

**Window Relief shall be available**

30 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**6.1.2.1.10[SRS\_Fr\_15060] FlexRay Network Management Scheduling Timing** 

31 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Description:* The timing window to schedule the NM task when using the Static segment

the Communication Cycle.

*Use Case:* 1. Network Management need not run every FlexRay communication

function and transmission slots.

*Description:* The NM Vector feature provided by the FlexRay Communication Controller

**6.1.2.1.12[SRS\_Fr\_05096] Communication controllers shall be assigned to FlexRay** 

Communication Controller is to be served by which FlexRay Driver. Thus a mapping between used FlexRay Drivers and available FlexRay Controllers is

made though the interface configuration at system configuration time.

invoke the correct Driver for a given FlexRay Controller on an ECU.

*Description:* The configuration of the FlexRay Interface shall specify which FlexRay

*Rationale:* This information has to be available to the FlexRay Interface in order to

*Dependencies:* [SRS\_Fr\_05056] Configuration of the FlexRay Interface at System

Configuration Time

*Rationale:* The NM Vector can be used by the FlexRay Network Management

cycle saving processing time and resources.

Cycle.

**6.1.2.1.11[SRS\_Fr\_05061] NM Vector feature shall be supported**

shall be supported

*Use Case:* Shutting down a FlexRay cluster synchronously

NM Vector hardware service is too constrained and a timing window relief is desired. Particularly, there is a dependence between when a NM task can be scheduled and when the NM message in transmitted in a slot in the same cycle. A timing window relief could aim at the following two windows:

a) The NM Task could be scheduled anywhere in the Communication

b) The NM Task could be scheduled anywhere in the Static segment of

2. Less stringent constraints on scheduling Network Management main

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01752, RS\_BRF\_01320)

⌋( RS\_BRF\_01752, RS\_BRF\_01448)

**Driver.**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

⌋( RS\_BRF\_01752)

*Rationale:*

⌈

32 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Use Case:* If e.g. the only modification in a configuration is the Frame-ID of a specific

the altered parameters need to be modified.

**6.1.2.2 Initialization**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Supporting Material:* --

**Process** 

*Type:* Valid

*Supporting Material:* --

⌋( RS\_BRF\_01752)

⌋( RS\_BRF\_01752, RS\_BRF\_01616)

*Use Case:* Initial configuration.

⌈

⌈

⌈

**6.1.2.2.1 [SRS\_Fr\_05013] The local Memory Space shall be initialized** 

properties.

used during runtime.

*Description:* The FlexRay Interface shall provide a software interface to initialize the local

*Rationale:* The initialization of the local memory space is necessary to store the transferred data from the FlexRay Controller.

**6.1.2.2.2 [SRS\_Fr\_05031] A FlexRay CC shall be initialized and configured**

*Dependencies:* [SRS\_Fr\_05116] , [SRS\_Fr\_05011], [SRS\_Fr\_05012]

⌋( RS\_BRF\_01752, RS\_BRF\_01616, RS\_BRF\_01136)

*Description:* The FlexRay Interface shall provide a software interface to initialize and

**6.1.2.2.3 [SRS\_Fr\_05034] The configuration data shall be modifiable by a Flashing** 

configuration time shall be modifiable by a flashing process.

buffers and the FlexRay Interface's local memory space.

and not during run-time (i.e. while the car is being driven).

These modifiable configuration data encompass (amongst other configuration items) the scheduling of the copy operation into/from the FlexRay CCs' transmit/receive buffers as well as the configuration of those

The modification shall be carried out in a specific mode (e.g. in the garage)

PDU (i.e. the FlexRay Frame in which this PDU is being sent), this shall not automatically implicate a valid compilation of the complete ECU code! Only

*Description:* All configuration data of the FlexRay Interface defined at system

*Rationale:* Re-flashing of a changed communication schedule.

*Dependencies:* [SRS\_Fr\_05060] ,[SRS\_Fr\_05012] ,[SRS\_Fr\_05013]

memory space used to store the PDU data and their corresponding

Usually, variables (e.g. pointers) have to be initialized before they are being

configure a specific FlexRay CC. Thereby, the transmit/receive buffers and

the low level parameters of the FlexRay CC shall be configured.

33 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**6.1.2.3.1 [SRS\_Fr\_05015] The FlexRay Interface shall provide a software interface** 

*Description:* The FlexRay Interface shall provide a software interface to start-up a specific

*Rationale:* Start-up of a specific FlexRay Controller after proper configuration.

**6.1.2.2.4 [SRS\_Fr\_05042] The FlexRay Interface shall allow switching from one** 

*Description:* The FlexRay Interface shall allow switching from one configuration of a

buffers connected to one Cluster.

normal active mode, if supported by this FlexRay CC.

for Slot Multiplexing set forth in [FR\_PROT\_SPEC].

specific FlexRay Communication Controller's transmit/receive buffers and the local memory space to another one, both stored in the ECU's memory space. This switching shall be possible during runtime, i.e. while the CC is in

It shall be ensured that none of the selectable configurations violate the rules

The switching of the configuration includes a reconfiguration of the FlexRay Communication Controller's transmit/receive buffers. Therefore the following

The FlexRay Interface shall support at least 4 different configurations. The actual number of configurations stored in the ECU's memory space shall be defined at system configuration time and shall be less or equal to the

For safety reasons it shall be possible to completely deactivate this feature

For safety reason such a switching operation shall not be carried out while

In order to increase the throughput of the gateway, and thus speed up the flashing process, transmit/receive buffers normally used for application data

the car is being driven, but only in the garage in a specific mode.

transmission could temporarily be used for the flashing process.

number of configurations this FlexRay Interface supports.

 In the dynamic segment any FlexRay Communication Controller's transmit/receive buffer shall be used maximally once per Cycle. This limits the reconfiguration possibilities and thus restricts the number of transmittable (sent and received) Frames per dynamic segment to the accumulated number (over all CCs on one ECU) of transmit/receive

**configuration to another one in Normal Active Mode**

restrictions apply:

pre compile time.

*Use Case:* Specific flash mode for the gateway:

*Dependencies:* [SRS\_Fr\_05012],[SRS\_Fr\_05013]

**to start-up a specific FlexRay CC**

FlexRay CC.

*Dependencies:* [SRS\_Fr\_05109],[SRS\_Fr\_05031]

⌈

*Type:* Valid

*Rationale:* --

*Supporting Material:* --

**6.1.2.3 Start-up Operation**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

⌋( RS\_BRF\_01752, RS\_BRF\_01136)

⌋( RS\_BRF\_01752)

34 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Description:* The FlexRay Interface shall provide a software interface to disable the wake-

**6.1.2.3.5 [SRS\_Fr\_05160] The FlexRay Interface shall provide a software interface to disable the wake-up indication of a specific FlexRay Transceiver** 

**6.1.2.3.2 [SRS\_Fr\_05018] The FlexRay Interface shall provide a software interface** 

*Description:* The FlexRay Interface shall provide a software interface to send a wake-up

header during own wake-up pattern sending attempts.

**6.1.2.3.3 [SRS\_Fr\_05158] The wake-up reason of a specific FlexRay Transceiver** 

*Description:* The FlexRay Interface shall provide a software interface to get the wake-up reason of a specific FlexRay Transceiver device.

**6.1.2.3.4 [SRS\_Fr\_05159] The FlexRay Interface shall provide a software interface** 

*Description:* The FlexRay Interface shall provide a software interface to enable the wakeup indication of a specific FlexRay Transceiver device.

**to enable the wake-up indication of a specific FlexRay Transceiver device**

*Rationale:* Provide EcuM with a possibility to find out the wake-up reason.

*Dependencies:* [SRS\_Fr\_05144] Get FlexRay Transceiver Wake-up Reason

*Rationale:* EcuM might be interested in a wake-up event via FlexRay.

*Dependencies:* [SRS\_Fr\_05160] Disable FlexRay Transceiver Wake-up Indication

on any one of the two FlexRay Channels.

pattern on a specific FlexRay Channel of a specific FlexRay CC.

The FlexRay Specification allows only a wake-up on one Channel at a time. However, the FlexRay Interface shall support the sending of a wake-up pattern

The FlexRay Interface shall observe the restrictions set forth in the FlexRay Protocol Specification concerning reception of a wake-up pattern or a Frame

**to send a wake-up pattern on a channel or CC**

*Rationale:* Enable waking up a FlexRay Cluster.

**device shall be available**

⌈

⌈

⌈

⌈

*Type:* Valid

*Use Case:* --

*Type:* Valid

*Use Case:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* [FR\_EPL\_SPEC] ⌋( RS\_BRF\_01752, RS\_BRF\_01104)

*Supporting Material:* [FR\_EPL\_SPEC] ⌋( RS\_BRF\_01752, RS\_BRF\_01104)

**device.**

*Type:* Valid

*Dependencies:* [SRS\_Fr\_05117] *Supporting Material:* [FR\_PROT\_SPEC] ⌋( RS\_BRF\_01752, RS\_BRF\_01104)

up indication of a specific FlexRay Transceiver device.

*Rationale:* EcuM might not be interested in a wake-up event via FlexRay.

*Dependencies:* [SRS\_Fr\_05159] Enable FlexRay Transceiver Wake-up Indication

**6.1.2.3.6 [SRS\_Fr\_05161] Pending Wake-up Events of a Transceiver shall be** 

*Description:* The FlexRay Interface shall provide a software interface to clear all pending

*Rationale:* EcuM needs to reset the wake-up events of FlexRay Transceiver devices.

wake-up events of a specific FlexRay Transceiver device.

*Use Case:* --

*Type:* Valid

*Dependencies:* --

⌈

*Supporting Material:* [FR\_EPL\_SPEC] ⌋( RS\_BRF\_01752, RS\_BRF\_01104)

*Supporting Material:* [FR\_EPL\_SPEC] ⌋( RS\_BRF\_01752, RS\_BRF\_01104)

**cleared if necessary**

*Use Case:* Wake-Up via FlexRay Communications Bus

35 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

36 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Rationale:* Provide FlexRay StateManager with a possibility to get the operation mode of a specific FlexRay Transceiver device.

**6.1.2.4 FlexRay Specific Information**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* [FR\_EPL\_SPEC] ⌋( RS\_BRF\_01752, RS\_BRF\_01016)

**available**

*Type:* Valid

*Use Case:* --

⌋( RS\_BRF\_01752)

⌈

⌈

⌈

This section includes all the FlexRay-specific requirements.

*Dependencies:* [SRS\_Fr\_05120] Get FlexRay CC POC Status

supported:

*Dependencies:* [SRS\_Fr\_05166], [SRS\_Fr\_05157]

supported:

 BD\_Normal BD\_Standby BD\_Receive\_only

BD\_Sleep

 BD\_Normal BD\_Standby BD\_Receive\_only BD\_Sleep

FlexRay Transceiver device.

**6.1.2.4.1 [SRS\_Fr\_05022] FlexRay CC POC Status shall be available**

*Description:* The FlexRay Interface shall provide a software interface to get the CC POC

*Rationale:* Software modules like Mode Manager, Network Management, or DCM might be interested in the FlexRay CC POC status.

**6.1.2.4.2 [SRS\_Fr\_05039] The Operation Mode of a FlexRay Transceiver shall be set**

*Description:* The FlexRay Interface shall provide a software interface to set the operation mode of a specific FlexRay Transceiver device.

*Rationale:* Provide ComM with a possibility to set the operation mode of a specific

**6.1.2.4.3 [SRS\_Fr\_05157] The Operation Mode of a FlexRay Transceiver shall be** 

*Description:* The FlexRay Interface shall provide a software interface to get the operation mode of a specific FlexRay Transceiver device.

[FR\_PROT\_SPEC] shall be returned.

structure as defined in chapter "2.2.1.3 POC status" of the

status of a specific FlexRay CC. All information contained in the vPOC

According to [FR\_EPL\_SPEC], at least these operation modes shall be

According to [FR\_EPL\_SPEC], at least these operation modes shall be

37 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Rationale:* As explained in the valid requirement, the FlexRay Interface API shall be

*Use Case:* An application needs to receive information from the FlexRay network.

FlexRay data.

⌋( RS\_BRF\_01752, RS\_BRF\_01560, RS\_BRF\_01584)

*Dependencies:* [SRS\_Fr\_05004] ,[SRS\_Fr\_05010],[SRS\_Fr\_05126]

*Dependencies:* [SRS\_Fr\_05167] ,[SRS\_Fr\_05039]

be provided:

*Dependencies:* [SRS\_Fr\_05125] Interrupt Handling

**6.1.2.4.4 [SRS\_Fr\_05174] The FlexRay Interface shall provide services to handle** 

*Description:* The FlexRay Interface shall provide services to handle interrupts of a

*Rationale:* The FlexRay Interface might use an alarm (absolute timer interrupt) of a

global time. This interrupt has to be serviced.

**6.1.2.5.1 [SRS\_Fr\_05170] PDUs received via the FlexRay communication system** 

*Description:* The FlexRay Interface shall retrieve PDUs received via the FlexRay

FlexRay Communication Controller. At least the following functionality shall

FlexRay Communication Controller to run synchronously to the FlexRay

communication system and indicate the reception to the appropriate higher-

Depending on static/dynamic configuration of the FlexRay Interface, it might be possible that one FlexRay Frame contains more than one PDU. In this case, the FlexRay Interface shall disassemble the FlexRay Frame and indicate the reception of each PDU to the appropriate higher BSW module.

If the use of PDU-based update/valid information has been configured for a FlexRay Frame, the reception indication shall consider this information.

PDU-based. The access via the PDU is the only possibility to access the

layer BSW module, allowing this module to retrieve the PDU data.

**interrupts of a FlexRay Communication Controller.**

 get interrupt source service interrupt enable interrupt disable interrupt acknowledge interrupt.

*Supporting Material:* [FR\_EPL\_SPEC] ⌋( RS\_BRF\_01752, RS\_BRF\_01016)

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

**6.1.2.5 Normal Operation**

*Type:* Valid

*Supporting Material:* --

**shall be retrieved**

⌋( RS\_BRF\_01752)

⌈

38 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Dependencies:* [SRS\_Fr\_05114] Abortion of FlexRay CC Communication

**6.1.2.5.2 [SRS\_Fr\_05027] A PDU shall be transmitted via the FlexRay** 

*Description:* The FlexRay Interface shall provide a software interface to transmit a PDU

*Rationale:* As explained in the valid requirement the FlexRay Interface API shall be

*Use Case:* An applications needs to send information over the FlexRay network.

**6.1.2.5.3 [SRS\_Fr\_05171] A PDU Transmit Confirmation shall be provided** 

*Description:* The FlexRay Interface shall be configurable to provide the appropriate

*Rationale:* In the dynamic segment, the transmission of a Frame is not guaranteed.

**6.1.2.6.1 [SRS\_Fr\_05016] A FlexRay CC Communication shall be aborted when** 

*Description:* The FlexRay Interface shall provide a software interface to immediately abort

Depending on static configuration of the FlexRay Interface, it might be possible that one FlexRay Frame contains more than one PDU. In this case,

If the use of PDU-based update/valid information has been configured for a

PDU-based. The access via the PDU is the only possibility to access the

higher-layer BSW module with a transmit confirmation for a PDU this BSW module has requested to be sent. At system configuration time it shall be configurable per PDU whether a transmit confirmation shall be provided.

Therefore, the application needs information whether a PDU has been sent.

the communication of a specific FlexRay CC by setting this FlexRay CC into

the "HALT" state. Thus, the FlexRay CC will stop participating in the communication and lose synchronicity with the FlexRay global time.

the FlexRay Interface shall assemble the FlexRay Frame of the

FlexRay Frame, the FlexRay Interface shall correctly generate this

corresponding PDUs before the Frame is transmitted.

via the FlexRay communication system

**communication system**

information.

FlexRay data.

*Dependencies:* [SRS\_Fr\_05004] PDU-Based API

*Dependencies:* [SRS\_Fr\_05004] ,[SRS\_Fr\_05010],[SRS\_Fr\_05126]

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

⌋( RS\_BRF\_01752, RS\_BRF\_01560)

**6.1.2.6 Shutdown Operation**

**wanted**

*Type:* Valid

*Rationale:* --

*Supporting Material:* --

*Use Case:* Error confinement

⌋( RS\_BRF\_01752, RS\_BRF\_01560)

⌈

⌈

39 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

⌋( RS\_BRF\_01752, RS\_BRF\_01696)

*Use Case:* Error confinement

*Supporting Material:* [FR\_PROT\_SPEC] ⌋( RS\_BRF\_01752, RS\_BRF\_01696)

**wanted**

*Type:* Valid

*Rationale:* --

**6.1.2.7 Fault Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01752, RS\_BRF\_02168)

**available**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

⌈

**6.1.2.6.2 [SRS\_Fr\_05063] A FlexRay CC Communication shall be halted when** 

*Description:* The FlexRay Interface shall provide a software interface to halt the

**6.1.2.7.1 [SRS\_Fr\_05175] The Error Informations shall be provided** 

aggregated channel status:

*Description:* The FlexRay Interface shall provide the DEM with error-related information

*Rationale:* Some error-related information is only known to the FlexRay Interface. *Use Case:* The following error-related information shall be derived using the using the

**6.1.2.7.2 [SRS\_Fr\_05200] The Error Information in Transmitted Frame shall be** 

*Description:* The FlexRay Interface shall call API of [BSW05207] periodically that detects

*Rationale:* The FlexRay modules should provide information that only the modules can

*Use Case:* Applications can use this information as an indicator of network quality.

error information in transmitted frames.

functionality is activated.

detect.

global time.

*Dependencies:* [SRS\_Fr\_05115] ,[SRS\_Fr\_05016]

Interface.

communication of a specific FlexRay CC at the end of the current

Communication Cycle by setting this FlexRay CC into the "HALT" state at the end of the current Communication Cycle. Thus, the FlexRay CC will stop participating in the communication and lose synchronicity with the FlexRay

using the aggregated channel status that is only known to the FlexRay

- TxConflict: Flag that reports a transmission conflict within a slot.

- SyntaxError: Flag that reports a syntax error within a slot. - ContentError: Flag that reports a content error within a slot.

- Bviolation: Flag that reports a boundary violation within a slot.

Pre-compile configuration parameter shall determine whether this

40 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**6.1.2.7.6 [SRS\_Fr\_05204] A Checking Function of L-PDU Length shall be** 

⌋( RS\_BRF\_01752, RS\_BRF\_02168)

**available**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01752, RS\_BRF\_02168)

**customizabled**

⌋( RS\_BRF\_01752, RS\_BRF\_02168)

⌋( RS\_BRF\_01752, RS\_BRF\_02168)

⌈

⌈

⌈

⌈

**6.1.2.7.3 [SRS\_Fr\_05201] The Error Information in Received Frame shall be** 

error information in received frames.

**6.1.2.7.4 [SRS\_Fr\_05202] The Error Information in NIT shall be available**

error information in NIT.

functionality is activated.

error information in BD.

functionality is activated.

functionality is activated.

detect.

detect.

detect.

*Description:* The FlexRay Interface shall call API of [BSW05208] periodically that detects

*Rationale:* The FlexRay modules should provide information that only the modules can

*Use Case:* Applications can be implemented with an indirect-NM functionality when the error information mentioned above is provided.

*Description:* The FlexRay Interface shall call API of [BSW05209] periodically that detects

*Rationale:* The FlexRay modules should provide information that only the modules can

*Use Case:* Application can use this information as an indicator of network quality.

**6.1.2.7.5 [SRS\_Fr\_05203] The Error Information in Bus Driver shall be available**

*Description:* The FlexRay Interface shall call API of [BSW05212] periodically that detects

*Rationale:* The FlexRay modules should provide information that only the modules can

*Use Case:* Applications could take actions to recover the failure cause like resetting the modules when they receive this error information.

Pre-compile configuration parameter shall determine whether this

Pre-compile configuration parameter shall determine whether this

Pre-compile configuration parameter shall determine whether this

41 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Description:* In the FlexRay Interface, pre-compile configuration parameter shall define a mode in checking function of L-PDU length.

*Rationale:* When using a dynamic segment, receivers would likely get L-PDUs with

version of ECU's software.

**6.1.3.1.1 [SRS\_Fr\_05064] Abstraction of FlexRay CC-specific Implementation shall** 

*Description:* The FlexRay Driver shall provide an abstraction from the FlexRay CC-

*Rationale:* All FlexRay Drivers should provide the same API semantics/signature.

*Use Case:* Several (different) FlexRay CCs (e.g. from different manufacturers) handled

**6.1.3.1.2 [SRS\_Fr\_05065] The FlexRay Driver shall be able to communicate with at** 

*Description:* The FlexRay Driver shall be able to communicate with at least four FlexRay

*Rationale:* Future network topologies might demand more than one FlexRay CC on one

equal to the number of CCs this FlexRay Driver supports.

software layer (FlexRay Interface).

independent.

by one FlexRay Interface.

**least four FlexRay CCs of the same type**

ECU.

*Dependencies:* [SRS\_Fr\_05007] ,[SRS\_Fr\_05097]

*Use Case:* An ECU connected to two FlexRay Clusters.

should be accepted.

for such a case.

nodes.

behavior. *Use Case:* (See the description in Rationale)

In a loose mode, L-PDU with expected length or longer length than expected

unexpected length. There are two requirements like follows on the behavior

 Longer L-PDU should be rejected because such an L-PDU would likely be an illegal one that has been mistakenly transmitted from other

 Longer L-PDU should be accepted. This mode is necessary when a user assumes that the length of L-PDU will be expanded in the future

To satisfy these use-cases, there should be two modes in the functionality's

specific implementation as well as a generic FlexRay Driver API to the upper

Upper layers should not depend on the concrete implementation of specific features (e.g. optional features) of the CC. They need to be hardware-

CCs of the same type. The actual number of CCs operated by one FlexRay Driver shall be defined at system configuration time and shall be less or

In a strict mode, only L-PDU with expected length should be accepted.

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-40-0"></span>**6.1.3 FlexRay Driver**

⌈

⌈

**6.1.3.1 Valid Requirements**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01752)

⌋( RS\_BRF\_01752, RS\_BRF\_02168)

**be provided**

42 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**6.1.3.1.3 [SRS\_Fr\_05005] The CC Hardware FIFO Mechanism shall be supported**

*Description:* The FlexRay Driver shall support the CC hardware FIFO mechanism, if

*Rationale:* In the future, a FlexRay CC could have a low number of transmit/receive

*Use Case:* The hardware FIFO could be configured for the dynamic segment and / or

**6.1.3.1.4 [SRS\_Fr\_15006] Hardware Message ID Filter Mechanism according to the** 

*Description:* Hardware filtering mechanism provided by the FlexRay Communication

**6.1.3.1.5 [SRS\_Fr\_15007] Time Triggered Master mode provided by FlexRay 3.0** 

*Description:* It shall be possible to use the Time Triggered Master mode provided by

- TT-L Time Triggered Local Master Sync - TT-E Time Triggered External Sync

*Rationale:* Setup up a network with two or more time synchronized clusters (e.g. a

FlexRay 3.0 Communication Controller. I. e. support of:

It is also possible to set up a TT-L/TT-E cluster with more than one master

Backbone is the timing source for multiple clusters, cascaded clusters)

the static segment of the FlexRay Communication Cycle.

mechanism is optional.

*Supporting Material:* FlexRay Protocol Specification 2.1

FIFO on the reception side.

FlexRay Protocol Specification 3.0

**FlexRay Protocol Specification 3.0 shall be supported**

*Rationale:* - Avoidance of unnecessary receive indications to upper layers - Dynamic bandwidth allocation

*Use Case:* Optimized usage of FlexRay Transport Protocol

**Communication Controller shall be available**

for increased robustness

*Supporting Material:* FlexRay Protocol Specification 3.0

supported by the FlexRay CC, and abstract its usage because this

Controller that can be used for selecting receive buffers based on a

message ID within the dynamic segment shall be supported

buffers to reduce its cost. Then the high number of different Slot-IDs – with slow communication requirements – in the dynamic segment requires a

*Supporting Material:* --

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

⌋( RS\_BRF\_01752)

⌋( RS\_BRF\_01752, RS\_BRF\_01760)

*Use Case:* Several Topologies

*Supporting Material:* FlexRay Protocol Specification 3.0

⌋( RS\_BRF\_01752)

⌋( RS\_BRF\_01752)

⌈

⌈

43 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Description:-* The FlexRay Driver shall provide an L-SDU-based data handling to all upper

an L-SDU-based data handling to all upper layers. *Rationale:* Payload contained in L-SDU is usually transferred into/out of a FlexRay Cell

**6.1.3.1.6 [SRS\_Fr\_05008] FlexRay 2.1 and 3.0 Hardware shall be supported**

supported

*Supporting Material:* FlexRay Protocol Specification 3.0

*Use Case:* SRS\_Fr\_05005, SRS\_Fr\_15006, SRS\_Fr\_15007

Length sent by a SW-C

*Supporting Material:* AUTOSAR FlexRay Transport Protocol

**of the CC buffers' configuration**

…) and their access.

**6.1.3.1.9 [SRS\_Fr\_05066] L-SDU-Based API shall be available**

*Description:* FlexRay 2.1 and 3.0 Communication Controllers and Transceivers shall be

*Rationale:* Valid FlexRay Hardware feature Support is required by several OEMs

FlexRay Electrical Physical Layer 3.0 FlexRay Protocol Specification 2.1 Rev. A FlexRay Electrical Physical Layer 2.1 Rev. A

**6.1.3.1.7 [SRS\_Fr\_15009] Dynamic LPdu payload length shall be supported**

*Description:* It shall be possible to transmit and receive dynamic LPdu payload length in

*Rationale:* This feature is required by the FlexRay Transport Protocol and can also be used by the AUTOSAR Communication Module. *Use Case:* Usage of ISO FlexRay Transport Protocol and Support of dynamic Signal

**6.1.3.1.8 [SRS\_Fr\_05024] The software interface of the Driver shall be independent** 

*Description:* The software interface of the FlexRay Driver shall be independent of the

*Rationale:* The FlexRay transmit/receive buffer configuration and properties shall not have any influence on the upper-layer software.

FlexRay CC transmit/receive buffers' configuration (transmit, receive, filtering

layers. Based on the unique L-SDU identifier (this is NOT the Frame-ID according to [FR\_PROT\_SPEC]) and according to rules defined at system configuration time, the FlexRay Interface assembles L-SDU for sending or extracts them for reception, resp. Therefore, the FlexRay Driver shall provide

the dynamic segment of a FlexRay Communication Cycle.

⌈

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01752)

⌋( RS\_BRF\_01752, RS\_BRF\_01760)

⌋( RS\_BRF\_01752, RS\_BRF\_01760)

via transmit/receive buffers allocated in the FlexRay Controller.

**6.1.3.1.10[SRS\_Fr\_05205] The FlexRay Driver shall provide an API that cancels** 

*Description:* The FlexRay Driver shall provide an API that cancels transmit request. *Rationale:* Cancellation API is a functionality to remove transmit request from CC's

should be cancelled by this API.

resetting the hardware.

FlexRay modules.

**at system configuration time.**

*Use Case:* When transmission of L-PDU is suspended due to the congested condition in

**6.1.3.1.11[SRS\_Fr\_05206] FlexRay Driver shall provide a method that reinitializes** 

*Description:* FlexRay Driver shall provide a method that reinitializes CC's functionality *Rationale:* When trouble occurs in the hardware level, it's likely to fix the cause by

**6.1.3.2.1 [SRS\_Fr\_05058] The configuration of the FlexRay Driver shall be defined** 

*Rationale:* The purpose of the FlexRay Driver is to carry out data processing that has

configuration time, i.e. before the execution of the FlexRay Driver code.

been configured at system configuration time, i.e. before the execution of the FlexRay Driver code. It shall not decide or calculate during runtime any communication parameters like the assignment of Slots to ECU or the

*Description:* The configuration of the FlexRay Driver shall be defined at system

packaging of PDUs into FlexRay Frames.

*Dependencies:* [SRS\_Fr\_05034] Configuration Modifiable by a Flashing Process

*Use Case:* This function shall be executed when so many errors are detected in

dynamic segment and its containing data becomes outdated, such a request

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**6.1.3.2 Configuration**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

⌋( RS\_BRF\_01752, RS\_BRF\_01528)

⌋( RS\_BRF\_01752, RS\_BRF\_01640)

⌋( RS\_BRF\_01752, RS\_BRF\_01760)

**CC's functionality**

**transmit request**

buffer.

⌋( RS\_BRF\_01752)

⌈

⌈

⌈

44 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

45 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**6.1.3.2.2 [SRS\_Fr\_05059] The Driver shall be configure the CC's transmit/receive** 

*Description:* The FlexRay Driver shall configure the FlexRay CC's transmit/receive

*Rationale:* The FlexRay CC's transmit/receive buffers need to be configured before the FlexRay CC can be used for communication.

*Dependencies:* [SRS\_Fr\_05058] Configuration of FlexRay Driver at System Configuration

**6.1.3.3.1 [SRS\_Fr\_05116] Initialization of FlexRay CC shall be available**

*Dependencies:* [SRS\_Fr\_05031] ,[SRS\_Fr\_05011] ,[SRS\_Fr\_05012]

interrupts).

specific.

⌋( RS\_BRF\_01752, RS\_BRF\_01136, RS\_BRF\_01616)

*Use Case:* Initialization of the FlexRay communication system. *Dependencies:* [SRS\_Fr\_05116] Initialization of FlexRay CC

*Description:* The FlexRay Driver shall provide a software interface to initialize and

**6.1.3.3.2 [SRS\_Fr\_05011] Initialization of the Low-Level Parameters shall be** 

*Description:* The FlexRay Driver shall provide a software interface to initialize the

*Rationale:* The initialization of the low-level parameters is necessary to communicate on

system configuration time.

Time

buffers according to the configuration of the FlexRay Driver defined at

configure a specific FlexRay CC. Thereby, the transmit/receive buffers and

the low level parameters of the FlexRay CC shall be configured.

FlexRay low-level parameters. The low-level parameters cover all the configurable parameters defined in the [FR\_PROT\_SPEC] and also the FlexRay CC-specific parameters or CC-specific services (e.g. concerning

the bus with a FlexRay Controller. The set of CC parameters is FlexRay CC-

**buffers** 

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

**6.1.3.3 Initialization**

*Type:* Valid

*Rationale:* --

*Supporting Material:* --

⌋( RS\_BRF\_01752, RS\_BRF\_01528)

*Use Case:* Initial configuration.

⌋( RS\_BRF\_01752, RS\_BRF\_01136)

**available**

*Type:* Valid

*Supporting Material:* --

⌈

⌈

46 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**6.1.3.3.3 [SRS\_Fr\_05012] Initialization of the FlexRay CC Transmit/Receive Buffers** 

*Rationale:* The initialization of the transmit/receive buffers is necessary to transfer data

and filtering mechanisms is FlexRay CC-specific.

**6.1.3.4.1 [SRS\_Fr\_05109] The FlexRay Driver shall provide a software interface to** 

*Description:* The FlexRay Driver shall provide a software interface to start-up a specific

**6.1.3.4.2 [SRS\_Fr\_05117] A Wake-Up Pattern shall be sent on a specific channel of** 

header during own wake-up pattern sending attempts.

pattern on a specific FlexRay Channel of a specific FlexRay CC.

The FlexRay Specification allows only a wake-up on one Channel at a time. However, the FlexRay Driver shall support the sending of a wake-up pattern

The FlexRay Driver shall observe the restrictions set forth in the FlexRay Protocol Specification concerning reception of a wake-up pattern or a Frame

*Description:* The FlexRay Driver shall provide a software interface to send a wake-up

on any one of the two FlexRay Channels.

*Rationale:* Start-up of a specific FlexRay Controller after proper configuration.

*Dependencies:* [SRS\_Fr\_05015] ,[SRS\_Fr\_05114], [SRS\_Fr\_05115]

transmit/receive buffers of a specific FlexRay CC with a default

with a FlexRay Controller. The configuration of the transmit/receive buffers

*Description:* The FlexRay Driver shall provide a software interface to initialize the

**shall be available**

configuration.

*Dependencies:* [SRS\_Fr\_05116] Initialization of FlexRay CC

**start-up a specific FlexRay CC**

FlexRay CC.

*Rationale:* Enable waking up a FlexRay Cluster.

*Dependencies:* [SRS\_Fr\_05018] Sending of a Wake-Up Pattern

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

**6.1.3.4 Start-up Operation**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

**a CC** 

*Type:* Valid

*Use Case:* --

*Supporting Material:* [FR\_PROT\_SPEC] ⌋( RS\_BRF\_01752, RS\_BRF\_01104)

⌋( RS\_BRF\_01752, RS\_BRF\_01096)

⌋( RS\_BRF\_01752, RS\_BRF\_01136)

⌈

⌈

47 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**6.1.3.6.1 [SRS\_Fr\_05106] The Buffer of a specific CC in Normal Active Mode shall** 

*Description:* The FlexRay Driver shall be able to reconfigure a specific transmit/receive

mode, if supported by the FlexRay CC.

**6.1.3.5 FlexRay Specific Information**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**6.1.3.6 Normal Operation**

*Type:* Valid

⌋( RS\_BRF\_01752, RS\_BRF\_01448)

**be reconfigurable**

⌋( RS\_BRF\_01752, RS\_BRF\_01448)

CC.

⌈

⌈

⌈

layer Software e.g. synchronization information, etc...

This section includes all the FlexRay-specific status information needed by the upper-

*Description:* The FlexRay Driver shall provide a software interface to get the CC POC

*Rationale:* Software modules like Mode Manager, Network Management, or DCM might be interested in the FlexRay CC POC status.

*Description:* The FlexRay Driver shall provide a software interface to get the sync state

*Rationale:* In order to be able to communicate via FlexRay, it is crucial that the FlexRay

the sync state of a specific FlexRay CC. *Use Case:* A distributed control might only be started once the communication via the

FlexRay CC is crucial

[FR\_PROT\_SPEC] shall be returned.

*Dependencies:* [SRS\_Fr\_05022] Get FlexRay CC POC Status

**6.1.3.5.2 [SRS\_Fr\_05121] FlexRay CC Sync State shall be provided**

status of a specific FlexRay CC. All information contained in the vPOC

("controller synchronous"/"controller asynchronous") of a specific FlexRay

CC be synchronous to the FlexRay Cluster's global time. Software modules like Mode Manager, Network Management, or DCM might be interested in

FlexRay bus in possible. Therefore, knowledge about the sync state of the

buffer of a specific FlexRay Communication Controller in normal active

The configuration tool of the FlexRay Driver shall schedule these

The reconfiguration of a transmit/receive buffer of a FlexRay CC in normal active mode allows providing to the FlexRay Interface a higher number of (virtual) transmit/receive buffers than this FlexRay CC actually has.

structure as defined in chapter "2.2.1.3 POC status" of the

**6.1.3.5.1 [SRS\_Fr\_05120] FlexRay CC POC Status shall be provided**

reconfiguration actions whenever it is necessary before/after the FlexRay

The reconfiguration of a transmit/receive buffer of a FlexRay CC in normal active mode means that the same buffer is being used for different buffer configurations (i.e. Frame-ID and filter configuration, transmitting/sending, Channel A/B) without leaving normal active mode (i.e. without setting the

In the dynamic segment, each transmit/receive buffer of a FlexRay CC shall

received) Frames per dynamic segment to the accumulated number (over all CCs on one ECU) of transmit/receive buffers connected to one Cluster.

For safety reasons it shall be possible to completely deactivate this feature

supplier offers low-cost controllers with a small number of transmit/receive buffers. And by using only dedicate transmit/receive buffer configurations, each small application would need a lot of buffer. Therefore, the buffer reconfiguration during normal active mode shall be supported by the

PDU with a period of 1.25ms in a 2.5 ms Cycle length scheduled in the Static Slot 5 and 45. The same buffer should be use to send (or receive) the Slot with the Frame-ID 5 and 45 with the buffer reconfiguration in normal active

be used maximally once per Cycle. This limits the reconfiguration possibilities and thus restricts the number of transmittable (sent and

Interface accesses a transmit/receive buffer of a FlexRay CC.

FlexRay CC into configuration mode).

*Rationale:* The number of transmit/receive buffers affects the HW cost, therefore, the

*Use Case:* For example, this can be used to send many PDUs with slow communication

**6.1.3.6.2 [SRS\_Fr\_15106] A CC Buffer reconfiguration shall be possible at runtime**

Direction: Transmission or Reception

Payload Length of FlexRay Frame

*Rationale:* - Dynamic bandwidth assignment to the XCP slaves by the XCP

*Use Case:* - Manipulation of parameters for adjustment purpose (e.g. chassis suspension, motor management,..)

(i.e. it is not being defined during system configuration time)

The set of hardware-independent configuration parameters consists of the

*Description:* It shall be possible to perform a CC Buffer reconfiguration at runtime

Identifier of the CC Buffer

 FlexRay Slot Number Cycle Counter Offset Cycle Counter Repetition

FlexRay Header CRC

FlexRay Channel

master.

requirements in the dynamic segment. Non-safety-critical use, in gateways, etc.

Another example (in the static segment):

pre compile time.

FlexRay Driver.

mode.

following items:

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

⌋( RS\_BRF\_01752)

⌈

48 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

49 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**6.1.3.7.2 [SRS\_Fr\_05115] The FlexRay CC Communication shall be halted when** 

*Description:* The FlexRay Driver shall provide a software interface to halt the

global time.

*Supporting Material:* http://www.asam.net/doc\_int/getfile/getfile.php?id=376

provided:

*Dependencies:* [SRS\_Fr\_05174] Interrupt Handling

**6.1.3.6.3 [SRS\_Fr\_05125] The FlexRay Driver shall provide services to handle** 

*Description:* The FlexRay Driver shall provide services to handle interrupts of a FlexRay

**6.1.3.7.1 [SRS\_Fr\_05114] A FlexRay CC Communication shall be aborted when** 

*Description:* The FlexRay Driver shall provide a software interface to immediately abort of

*Dependencies:* [SRS\_Fr\_05016] Abortion of a FlexRay CC Communication

the communication of a specific FlexRay CC by setting this FlexRay CC into

the "HALT" state. Thus, the FlexRay CC will stop participating in the communication and lose synchronicity with the FlexRay global time.

communication of a specific FlexRay CC at the end of the current

Communication Cycle by setting this FlexRay CC into the "HALT" state at the end of the current Communication Cycle. Thus, this FlexRay CC will stop participating in the communication and lose synchronicity with the FlexRay

Communication Controller. At least the following functionality shall be

**interrupts of a FlexRay Communication Controller.**

 get interrupt source service interrupt enable interrupt disable interrupt acknowledge interrupt. *Rationale:* Only the FlexRay Driver has knowledge on how to handle (e.g. enable/disable) a CC-specific interrupt.

⌋( RS\_BRF\_01752, RS\_BRF\_01152)

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

**6.1.3.7 Shutdown Operation**

**wanted** 

*Use Case:* Error confinement

⌋( RS\_BRF\_01752, RS\_BRF\_01248)

*Use Case:* Error confinement

**wanted** 

*Type:* Valid

*Rationale:* --

*Type:* Valid

*Rationale:* --

*Supporting Material:* --

⌋( RS\_BRF\_01752)

⌈

⌈

50 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Dependencies:* [SRS\_Fr\_05063] Halt of a FlexRay CC Communication

 vSS!SyntaxError vSS!ContentError vSS!BViolation

 vSS!SyntaxError vSS!ContentError vSS!BViolation

 vSS!SyntaxError vSS!BViolation

detect.

detect.

detect.

**6.1.3.7.3 [SRS\_Fr\_05207] An API to Detect Error Information in Transmitted Frame**

*Description:* The FlexRay Driver shall provide an API that detects the following error

*Rationale:* The FlexRay modules should provide information that only the modules can

**6.1.3.7.4 [SRS\_Fr\_05208] An API to Detect Error Information in Received Frame** 

*Description:* The FlexRay Driver shall provide an API that detects the following error

*Rationale:* The FlexRay modules should provide information that only the modules can

**6.1.3.7.5 [SRS\_Fr\_05209] An API to Detect Error Information in NIT shall be** 

*Description:* The FlexRay Driver shall provide an API that detects the following error

*Rationale:* The FlexRay modules should provide information that only the modules can

information in NIT and notifies them to application level.

status in transmitted frames and notifies them to application level.

information in received frames and notifies them to application level.

*Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01752, RS\_BRF\_02144)

**provided**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01752, RS\_BRF\_02144)

⌋( RS\_BRF\_01752, RS\_BRF\_02144)

**shall be provided**

⌈

⌈

⌈

⌋( RS\_BRF\_01752, RS\_BRF\_01424)

**shal be provided**

51 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

in its slots without having any collision on the bus.

*Rationale:* It should be possible to switch off the Tx path of an ECU to send

*Use Case:* Set a faulty ECU to "silent" to have the possibility to simulate the

**6.1.3.7.6 [SRS\_Fr\_05210] Criteria on Validness of Received Frame shall be** 

*Description:* The FlexRay Driver shall decide whether the received frame is valid in

true and all the other error statuses are false.

*Rationale:* The FlexRay Interface should provide a method to strictly check the error

**6.1.3.8.1 [SRS\_Fr\_05211] Hardware Checking Function on CC shall be available**

*Description:* FlexRay Driver shall check whether CC is working properly at its initialization

*Rationale:* This functionality ensures that the hardware is working as expected.

**6.1.3.8.2 [SRS\_Fr\_05222] The Transceiver Rx-Only Mode via FR State Manager** 

*Description:* This mode change should be visible to the Mode Management, but not to the

requests shall still be performed during ECU "silent" mode.

phase and notify error to application when illegal status is detected.

application. The application should still get FullCommunication indicated as if the ECU is able to send frames on the bus. TxConfirmation for send

The "silent" mode should persist even when the bus is shut down and woken up again. After a reset the ECU should be able to send frames on the bus

Tx path of the ECU while the connected actuators and sensors are still

accordance with a criteria setting in pre-compiled parameters.

When the criteria is set to a loose mode, the following state would be checked. The frame would be acknowledged as a valid one if ValidFrame is

When the criteria is set to a strict mode, the following states would be checked. The frame would be acknowledged as a valid one if ValidFrame is

**provided**

true.

*Use Case:* This ensures the network reliability.

*Use Case:* Improvement of hardware reliability.

again.

working.

vSS!ValidFrame

 vSS!ValidFrame vSS!SyntaxError vSS!ContentError vSS!BViolation

information in frames.

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**6.1.3.8 Fault Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01752, RS\_BRF\_02168)

⌋( RS\_BRF\_01752, RS\_BRF\_01720)

**shall be supported**

⌈

⌈

52 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Dependencies:* -- *Supporting Material:* --

<span id="page-51-0"></span>**6.1.4 Transport Layer FlexRay**

**6.1.4.1.1 [SRS\_Fr\_05077] Each N-SDU shall have a unique identifier**

value to simplify usage of the API.

**6.1.4.1.2 [SRS\_Fr\_05226] Transport Connection Properties "ISO 10681-2"**

*Description:* The FlexRay Transport Layer configuration shall be defined at system

Transmit cancellation ON/OFF

Connection type (1:1 or 1:n)

*Rationale:* At runtime the FlexRay Transport module must have all the information required to manage a Transport Layer connection.

*Use Case:* This information can be used at generation time to check the network

each N-SDU (i.e. for each connection): Associated N-PDU identifiers Size of the associated N-PDU(s)

Acknowledge type

 Target address Source address

underlying protocols.

*Use Case:* FlexRay – CAN TP gateway

*Supporting Material:* [ISO 15765-2] specification.

⌋( RS\_BRF\_01752, RS\_BRF\_01024)

*Description:* The FlexRay Transport Layer shall identify each N-SDU with a unique

*Rationale:* Independence of upper layer with the FlexRay Transport Layer addressing

identifier, so the upper layer can address an N-SDU without any assumption on the addressing mode configuration of the FlexRay Transport Layer. Furthermore, a symbolic name may be assigned for each N-SDU identifier

particularities, optimization. The PDU-Router routes all N-SDUs (FlexRay, CAN and LIN) regardless of the addressing mode particularities of the

configuration time and shall define the following properties individually for

Default values for Bandwidth Control Parameters

Timeout parameters according to ISO 10681-2

configuration with a FlexRay Transport Layer point of view.

⌋( RS\_BRF\_01752)

**6.1.4.1 Configuration**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Supporting Material:* ISO 10681-2 ⌋( RS\_BRF\_01752, RS\_BRF\_01760)

⌈

53 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**6.1.4.2.1 [SRS\_Fr\_05088] FlexRay Transport Layer's variables shall be initialized**

*Description:* The FlexRay Transport Layer shall implement an interface for initialization in

**6.1.4.2.2 [SRS\_Fr\_05089] The FlexRay Transport Layer services shall not be** 

*Description:* Before using the transmission capabilities of the Flex-Ray Transport Layer, it

*Use Case:* To avoid usage of the module without a complete initialization this could cause the transmission of corrupted Frames.

**6.1.4.3.1 [SRS\_Fr\_05090] The FlexRay Transport Layer shall support per** 

*Supporting Material:* ISO 10681-2 and ISO 15765-2 specifications.

**connection the ISO 10681-2 / ISO 15765-2 service N\_ChangeParameter**

*Description:* The FlexRay Transport Layer shall support per connection (i.e. per N-SDU)

possible to adapt the BC to the receiver's needs. *Rationale:* In the case of Inter-ECU communication it could be necessary to adapt the

the ISO 10681-2 / ISO 15765-2 service N\_ChangeParameter. Thus, it is

BandwidthControl parameter to the individual needs of the receiver.

order to initialize all global variables of the FlexRay Transport Layer module

shall be initialized. If this is not the case, the services have to raise an error

and set all Transport Layer connections in a default state (Idle).

**6.1.4.2 Initialization**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**6.1.4.3 Normal Operation**

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋( RS\_BRF\_01752, RS\_BRF\_01760)

⌋( RS\_BRF\_01752)

*Rationale:* Basic functionality.

*Rationale:* Basic functionality.

⌋( RS\_BRF\_01752, RS\_BRF\_01616, RS\_BRF\_01136)

**operational before initializing the module.**

in development mode.

⌈

⌈

54 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Description:* The FlexRay software modules shall provide a software interface to carry out

*Rationale:* The upper-layer SW module does not know the duration of the FlexRay

an API to carry out the conversion.

a conversion between FlexRay macroticks and nanoseconds in both

specific macrotick. Therefore, the FlexRay software modules shall provide

**6.1.4.3.2 [SRS\_Fr\_05093] A cancellation service of transmission shal be provided** 

*Description:* The FlexRay Transport Layer shall provide to the sender a cancellation service of transmission at any point in time

provided by the FlexRay Transport Layer.

*Use Case:* The higher layer can cancel a pending transmission by using this service.

**6.1.4.3.3 [SRS\_Fr\_05095] The FlexRay Transport Layer shall support the dynamic** 

*Description:* The FlexRay Transport Layer shall support the dynamic bandwidth control mechanism as described in the ISO 10681-2 *Rationale* Adapting the bandwidth control parameters as used in ISO-TP to FlexRay

It shall be configurable at system configuration time whether this feature is

**at any time**

⌋( RS\_BRF\_01752, RS\_BRF\_01640)

*Rationale:* Cancellation of pending transmission.

**bandwidth control mechanism**

circumstances.

**6.1.5.1.1 [SRS\_Fr\_05033] Tick Conversion shall be provided**

directions.

*Supporting Material:* ISO10681-2specification.

⌋( RS\_BRF\_01752, RS\_BRF\_01760)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

<span id="page-53-0"></span>**6.1.4.4 Fault Operation**

**6.1.5 FlexRay Time Service**

**6.1.5.1 Valid Requirements**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01752)

⌈

⌈

55 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Description:* The FlexRay software modules shall provide a software interface to set a

*Use Case:* Absolute alarms can be used to synchronize software modules to the global

FlexRay Communication Controller's absolute timer in order to program a timer interrupt ("alarm") at a defined point in (the FlexRay global) time specified by a pair of cycle time (in units of macroticks) and cycle count.

The scheduler of a time driven operating system can be triggered by an absolute alarm, thereby synchronizing the operating system to the global

**6.1.5.1.2 [SRS\_Fr\_05053] The FlexRay software modules shall provide a software** 

*Description:* The FlexRay software modules shall provide a software interface to apply

⌈

⌈

⌈

*Type:* Valid

*Rationale:* --

*Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Supporting Material:* --

**6.1.5.2 Configuration**

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01752, RS\_BRF\_01432)

⌋( RS\_BRF\_01752, RS\_BRF\_01056)

⌋( RS\_BRF\_01752, RS\_BRF\_01056)

Clusters.

Clusters.

**interface to apply rate and offset correction terms to a specific Cluster**

Communication Controllers connected to this Cluster.

*Use Case:* An application may need to maintain the synchronicity between two FlexRay

**6.1.5.1.3 [SRS\_Fr\_05156] The FlexRay software modules shall provide a software interface to apply rate and offset correction terms to a specific CC**

*Description:* The FlexRay software modules shall provide a software interface to apply

*Use Case:* An application may need to maintain the synchronicity between two FlexRay

rate and offset correction terms (according to chapter 8.6.5 of [FR\_PROT\_SPEC]) to a specific FlexRay Communication Controller.

*Dependencies:* [SRS\_Fr\_05156] Controller External Clock Synchronization

*Dependencies:* [SRS\_Fr\_05053] Cluster External Clock Synchronization

**6.1.5.2.1 [SRS\_Fr\_05044] CC's Absolute Timer shall be provided** 

time of a FlexRay node.

time of a FlexRay node.

rate and offset correction terms (according to chapter 8.6.5 of [FR\_PROT\_SPEC]) to a specific FlexRay Cluster, i.e. to all FlexRay

56 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Use Case:* Higher software layers may want to (re)-enable a relative alarm.

*Description:* The FlexRay software modules shall provide a software interface to enable

**6.1.5.3 Normal Operation**

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01752,RS\_BRF\_01432)

⌋( RS\_BRF\_01752,RS\_BRF\_01432)

⌋( RS\_BRF\_01752,RS\_BRF\_01432)

⌈

⌈

⌈

⌈

**6.1.5.3.1 [SRS\_Fr\_05046] Absolute Alarms of a CC shall be enabled**

*Description:* The FlexRay software modules shall provide a software interface to enable

*Description:* The FlexRay software modules shall provide a software interface to disable

*Use Case:* Higher software layers may want to disable an absolute alarm temporarily.

**6.1.5.3.3 [SRS\_Fr\_05048] Absolute Alarms of a CC shall be acknowledged**

*Description:* The FlexRay software modules shall provide a software interface to

*Rationale:* If in case of level-sensitive interrupts, an alarm is not acknowledged within

*Use Case:* Higher software layers may use this function to reset the absolute alarm

will be requested immediately again after leaving the ISR.

i.e. to clear the interrupt condition.

**6.1.5.3.4 [SRS\_Fr\_05049] Relative Alarms of a CC shall be enabled**

the FlexRay CC.

condition.

*Use Case:* Higher software layers may want to (re)-enable an absolute alarm.

**6.1.5.3.2 [SRS\_Fr\_05047] Absolute Alarms of a CC shall be disabled**

the absolute alarm(s) of a FlexRay Communication Controller.

the absolute alarm(s) of a FlexRay Communication Controller.

acknowledge the absolute alarm(s) of a FlexRay Communication Controller,

the ISR (i.e. the interrupt request flag is not being reset) an interrupt service

the relative alarm(s) of a FlexRay Communication Controller, if supported by

57 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Description:* The FlexRay software modules shall provide a software interface to get the

time (in units of macroticks) and cycle count. *Rationale:* The FlexRay global time may be used for the synchronization of the upper-

⌋( RS\_BRF\_01752, RS\_BRF\_01432)

⌋( RS\_BRF\_01752, RS\_BRF\_01432)

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01752, RS\_BRF\_01432)

⌋( RS\_BRF\_01752, RS\_BRF\_01432)

⌈

⌈

⌈

⌈

**6.1.5.3.5 [SRS\_Fr\_05050] Relative Alarms of a CC shall be disabled**

the FlexRay CC.

condition.

Cluster.

*Description:* The FlexRay software modules shall provide a software interface to disable

*Use Case:* Higher software layers may want to disable a relative alarm temporarily.

**6.1.5.3.6 [SRS\_Fr\_05051] Relative Alarms of a CC shall be acknowledged**

*Description:* The FlexRay software modules shall provide a software interface to

*Rationale:* If in case of level-sensitive interrupts, an alarm is not acknowledged within

*Description:* The FlexRay software modules shall provide a software interface to get the

*Use Case:* This is for example required to set up a (2**n** Cycles) repetitive relative alarm

*Use Case:* Higher software layers may use this function to reset the relative alarm

**6.1.5.3.7 [SRS\_Fr\_05052] Cycle Length in Macroticks shall be provided**

with the repetition rate of one Cycle.

**6.1.5.3.8 [SRS\_Fr\_05019] FlexRay Global Time shall be provided**

the relative alarm(s) of a FlexRay Communication Controller, if supported by

acknowledge the relative alarm(s) of a FlexRay Communication Controller, if

the ISR (i.e. the interrupt request flag is not being reset) an interrupt service

length of a Communication Cycle (in macroticks) of a specific FlexRay

FlexRay global time from a specific FlexRay CC, specified by a pair of cycle

layer software. It can also be read by an application running synchronously

supported by the FlexRay CC, i.e. to clear the interrupt condition.

will be requested immediately again after leaving the ISR.

58 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**description file with the basic information needed to configure the driver** 

**6.1.6.1.1 [SRS\_Fr\_05131] The transceiver driver package shall include a** 

**for a given bus and the supported notifications.**

or asynchronously to the FlexRay global time.

**6.1.5.4.1 [SRS\_Fr\_05071] The FlexRay Driver shall raise an error if the FlexRay** 

*Description:* If a time services function is called for a specific FlexRay CC after the

*Rationale:* Time service functions only make sense when the FlexRay global time is

**6.1.5.4.2 [SRS\_Fr\_05072] The FlexRay Driver shall raise an error if the FlexRay** 

*Description:* If a time services function is called for a specific FlexRay CC which is not

*Rationale:* Time service functions only make sense when the FlexRay global time is

available, thus when the FlexRay CC is synchronous.

**Time Services function is called after the communication of the CC is** 

available, thus when the FlexRay CC is not in "HALT" state.

**Time Services function is called after the communication of the CC is Out** 

synchronous to its Cluster, the FlexRay Driver shall raise an error.

communication of this FlexRay CC has been halted or aborted (i.e. the FlexRay CC is in "HALT" state), the FlexRay Driver shall raise an error.

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**6.1.5.4 Fault Operation**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**of Sync** 

**6.1.6 FlexRay Transceiver Driver**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

<span id="page-57-0"></span>⌋( RS\_BRF\_01752)

**6.1.6.1 Configuration**

*Type:* Valid

⌋( RS\_BRF\_01752)

⌈

⌈

⌈

⌋( RS\_BRF\_01752, RS\_BRF\_01432)

**halted or aborted** 

59 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**6.1.6.1.4 [SRS\_Fr\_05134] The FlexRay Transceiver Driver shall support the** 

*Description:* This file shall clarify whether the following features are supported:

 Transceiver control via SPI or port pin Which notifications are supported

**6.1.6.1.2 [SRS\_Fr\_05132] The FlexRay Transceiver Driver shall support the** 

*Description:* The driver shall be able to support multiple FlexRay Clusters on the ECU.

Clusters using different bus physics.

**6.1.6.1.3 [SRS\_Fr\_05133] The FlexRay Transceiver Driver shall support the** 

*Description:* Due to the different startup requirements on a multiple-FlexRay-Cluster-

during the driver initialization.

**configuration sequence of the AUTOSAR stack.**

*Use Case:* Basic functionality for transceiver configuration.

**configuration for more than one transceiver type as well as for more than** 

**independent configuration of the bus operation mode for each supported** 

It must be possible to configure the used transceiver device independently for each Cluster. This includes also mixed systems with e.g. two FlexRay

ECU, the FlexRay Transceiver Driver support the independent pre-selection of the bus operation mode to which each FlexRay Transceiver device is set

configuration errors Wake-up by bus

List of errors

return <good>)

*Use Case:* Basic functionality for transceiver configuration.

*Rationale:* Configuration

⌋( RS\_BRF\_01752, RS\_BRF\_01192)

**one Cluster** 

*Rationale:* Systems with two FlexRay Clusters.

*Use Case:* Basic functionality for transceiver configuration.

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**Cluster.**

*Rationale:* Multi-Cluster systems

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01752)

⌋( RS\_BRF\_01752)

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

⌈

Single and/or multiple instances of a given transceiver device

Control of power supply possible by the transceiver

Maximally supported baud rate of each bus to enable the detection of

 Call context of the notification functions (ISR, polling) to enable detection of necessary data consistency mechanisms during configuration time Transceiver supports bus error detection (if not, a state query will always

60 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Rationale:* Set FlexRay Transceivers and FlexRay Transceiver Driver in a pre-defined

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

**6.1.6.2 Initialization**

*Type:* Valid

⌈

⌈

⌋( RS\_BRF\_01752, RS\_BRF\_01096)

*Description:* To start the ECU from power-up or reset, a fix sequence of driver and

**6.1.6.1.5 [SRS\_Fr\_05136] The FlexRay Transceiver Driver shall support the compile time configuration of one notification to a higher layer for change** 

*Description:* One wake-up by bus event notification shall be supported to one higher

*Rationale:* Efficient coupling between FlexRay Transceiver Driver and higher layer.

**6.1.6.2.1 [SRS\_Fr\_05137] The FlexRay Transceiver Driver shall provide an API to initialize the driver internally and set then all attached FlexRay** 

*Description:* The FlexRay Transceiver Driver must be initialized during the power-up/reset

Depending on the used drivers to control the transceivers (e.g. DIO, SPI), they must be already available and working when the FlexRay Transceiver

The wake-up reason has to be detected and stored during the execution of

The FlexRay Transceiver Driver setup information must provide the

**Transceivers in their pre-selected operation modes.**

sequence of the ECU.

the driver initialization, too.

Driver is initialized.

and known state *Use Case:* Basic functionality for transceiver control.

[SRS\_Fr\_05144]

*Dependencies:* SPI and DIO driver initialization.

power supply concept.

*Use Case:* Basic functionality for transceiver configuration.

**notification for "wake-up by bus" events.**

never called for this bus.

layer.

*Use Case:* See [SRS\_Fr\_05147] *Dependencies:* [SRS\_Fr\_05147]

⌋( RS\_BRF\_01752, RS\_BRF\_01104)

*Rationale:* Correct ECU startup behavior

manager initialization is necessary to reach the required startup times and to set the FlexRay stack into working state. The sequence itself depends on a lot of requirements, partly dependent on the FlexRay controller and the

If a transceiver device does not support "wake-up by bus", this notification is

necessary configuration data to enable the generation tool to select the appropriate control mechanism (e.g. SPI, I/O ports) and to guarantee the

immediately and shall deliver the result state immediately to the caller.

This will ease up the implementation of wake-up and sleep concepts within

correct allocation of the necessary communication resources and

initialization sequences.

**6.1.6.3.1 [SRS\_Fr\_05138] The FlexRay Transceiver Driver API shall be** 

the AUTOSAR BSW stack.

environment.

supported:

 BD\_Normal BD\_Standby BD\_Receive\_only

BD\_Sleep

FlexRay Transceiver device.

*Dependencies:* [SRS\_Fr\_05039] Set FlexRay Transceiver Operation Mode

*Description:* The FlexRay Transceiver Driver API shall execute the requested action

*Rationale:* Better usage of transceiver functionality in the complex AUTOSAR BSW

**6.1.6.3.2 [SRS\_Fr\_05166] It shall be possible to set the FlexRay Transceiver** 

*Description:* The FlexRay Transceiver Driver shall provide a software interface to set the

*Rationale:* Provide ComM with a possibility to set the operation mode of a specific

operation mode of a specific FlexRay Transceiver device.

According to [FR\_EPL\_SPEC], at least these operation modes shall be

*Use Case:* Atomic transition to other operation mode; easier and better abstraction for

higher layers like the ECU state manager or ComManager. Improved testability compared to asynchronous handling.

*Supporting Material:* --

**6.1.6.3 Normal Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* [FR\_EPL\_SPEC] ⌋( RS\_BRF\_01752, RS\_BRF\_01056)

**provided**

⌋( RS\_BRF\_01752, RS\_BRF\_01332)

**Operation Mode** 

⌈

⌈

⌈

⌋( RS\_BRF\_01752, RS\_BRF\_01136)

**synchronous.**

61 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**6.1.6.3.3 [SRS\_Fr\_05167] The FlexRay Transceiver Operation Mode shall be**

62 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**notification to inform higher layers about the wake-up by bus.**

*Description:* The FlexRay Transceiver Driver shall provide a software interface to get the operation mode of a FlexRay Transceiver device.

*Rationale:* Provide ComM with a possibility to get the operation mode of a specific

**6.1.6.3.4 [SRS\_Fr\_05144] The FlexRay Transceiver Wake-up Reason shall be** 

*Description:* The FlexRay Transceiver Driver shall provide a software interface to get the

has requested the wake-up: bus or internally". **Bus**: The bus has caused the wake-up.

Normal and no wake-up has been occurred.

*Rationale:* Detection of wake-up reason during development and via diagnostic

*Dependencies:* [SRS\_Fr\_05158] Get FlexRay Transceiver Wake-up Reason

**6.1.6.3.5 [SRS\_Fr\_05147] The FlexRay Transceiver Driver shall support a** 

*Description:* The FlexRay Transceiver Driver shall call this notification when the transceiver detects a wake-up by bus.

wake-up reason of a specific FlexRay Transceiver device.

The FlexRay Transceiver Driver shall be able to store the local view "who

**Internally**: The wake-up has been caused by an internal request to the

**Sleep**: The transceiver is in operation mode sleep and no wake-up has

**Wake pin**: An edge on the wake pin of the transceiver (if present) has

The wake-up reason should be "sleep" when the operation mode is not

same time an internal wake-up, the wake-up reason is "bus".).

command. May also be used by the NM or ECU state manager.

When a wake-up has occurred, the API must always return the first detected wake-up reason (e.g. if a wake-up by bus occurs and than nearly at the

After leaving the operation mode Normal, the wake-up reason shall be set to

According to [FR\_EPL\_SPEC], at least these operation modes shall be

*Type:* Valid

*Use Case:* --

⌈

*Supporting Material:* [FR\_EPL\_SPEC] ⌋( RS\_BRF\_01752, RS\_BRF\_01056)

**provided**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01752)

⌈

supported:

 BD\_Normal BD\_Standby BD\_Receive\_only

BD\_Sleep

driver.

"sleep" again.

been occurred.

caused the wakeup.

FlexRay Transceiver device.

*Dependencies:* [SRS\_Fr\_05157] Get FlexRay Transceiver Operation Mode

The FlexRay Transceiver Driver is notified by a notification from the

transferred immediately via this notification to the next layer.

issues are reduced but reaction time may be to slow.

*Use Case:* The FlexRay Transceiver detects a wake-up condition on the bus and shows

*Dependencies:* DIO and SPI driver for notification, one of (bus specific) NM, diagnostics or

**6.1.6.3.6 [SRS\_Fr\_05148] The FlexRay Transceiver Driver shall support situations** 

*Description:* Wake-up by bus is always asynchronous to the internal transition to sleep. In

API to enter the standby/sleep mode has finished.

**where a wake-up by bus occurs at the same moment the transition to** 

worst case, the wake-up occurs during the transition to sleep. This situation

The driver shall create a wake-up notification by bus immediately after the

into its standby and/or sleep state, an additional API to disable and enable

The calling/controlling component (NM or ECU state manager) must be

must be covered by the design and explicitly tested for each ECU.

capable to handle the wake-up immediately after requesting the

*Rationale:* Support wake-up by FlexRay Transceiver devices.

See

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01752, RS\_BRF\_01688)

⌈

⌈

⌋( RS\_BRF\_01752, RS\_BRF\_01088)

this to the µC via e.g. a port pin.

NM decide how to handle the event.

[SRS\_Fr\_05136] for details, too.

ECU state manager as client.

[SRS\_Fr\_05136]

**standby/sleep is executed by the driver.**

standby/sleep.

*Use Case:* All busses with a wake-up by bus are affected.

*Rationale:* Safe wake-up and sleep handling.

underlying SPI or DIO driver in that case. The notification is executed in the context of the caller (may be interrupt context!). Due to the delay from wakeup detection till the start of the necessary actions have a large influence to the startup time of an ECU, this event shall be processed internally and

The call context and the reaction time depend on the call context of the lower layer DIO or SPI. In case of interrupt it is very fast but data consistency issues must be covered in all layers, in case of polling data consistency

Further handling depends on current ECU state. Assumed the ECU is halted, the change on the port may terminate the "HALT" statement and let the processor continue its work. The assigned port interrupt will be executed and this handler is called. Now, the FlexRay Transceiver Driver will store the wake-up reason and give the call via this notification to e.g. the NM to let the

63 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Description:* To enable higher layers to command the FlexRay Transceiver device safe

**6.1.6.3.7 [SRS\_Fr\_05149] The FlexRay Transceiver Driver shall support an API to**

**enable and disable the wake-up notification for each bus separately.**

64 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Rationale:* System startup and shutdown together with ECU state manager.

the wake-up notification is necessary.

shall then be processed immediately.

*Rationale:* Safe wake-up and sleep handling.

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

**6.1.6.4 Shutdown Operation**

*Type:* Valid

*Use Case:* -- *Dependencies:* --

**shutdown is possible.** 

⌋(RS\_BRF\_01752)

⌈

⌈

*Rationale:*

*Dependencies:*

⌋( RS\_BRF\_01104, RS\_BRF\_01752)

*Use Case:* All busses with a wake-up by bus are affected.

**6.1.6.3.8 [SRS\_Fr\_05135] Active FlexRay Stars shall be supported**

*Use Case:* 1. Active stars are required for electrical isolation of Branches.

disabling) of transceivers.

**6.1.6.4.1 [SRS\_Fr\_05150] The FlexRay Transceiver Driver shall support the** 

*Description:* The ECU state manager is under development in parallel to this

Transceiver Driver and the ECU state manager.

**AUTOSAR ECU state manager in a way that a safe system startup and** 

specification, therefore this requirement is added to check during

communication hardware and driver must not be enabled until the

For shutdown, the communication must be stopped according to the

transceivers may be set to standby/sleep, too. The correct sequence

transceiver is configured into its normal operation mode.

depends on the wake-up/sleep concept of AUTOSAR.

implementation and system test for correct interaction between the FlexRay

In valid, for startup the FlexRay Transceivers must not be enabled until the power supply is available and stable to prevent errors on the bus. Also the

AUTOSAR NM algorithm, the FlexRay drivers must be stopped and then the

*Description:* Active Stars are part of valid FlexRay topologies.

If the notification is disabled, driver shall not perform the notification but store the event internally until the notification is enabled again. The notification

It shall be possible to clear a pending wake-up event. If no further wake-up event occurs, no notification shall be performed after enabling the notification

2. Device drivers should read out status information to support diagnostics and selective control (and possibly enabling and

again. If a further wake-up event occurs it shall be notified.

65 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**6.1.6.5.1 [SRS\_Fr\_05151] The FlexRay Transceiver Driver shall check the control** 

*Description:* Depending on the supported transceiver device, the driver shall check the

2. Detection of corrupted SPI communication

**6.1.6.5.2 [SRS\_Fr\_05168] FlexRay Transceiver Error State shall be indicated** (modify according to Monitoring Concept and Concept Reliability)

*Description:* The FlexRay Transceiver Driver shall indicate error states of a FlexRay

**6.1.6.5.3 [SRS\_Fr\_05212] The Errors in Bus Driver shall be detected and notified**

*Description:* The FlexRay Transceiver Driver shall provide an API that detects errors in bus driver and notify them to application level. *Rationale:* The FlexRay modules should provide information that only the modules can

Transceiver device to the DEM. *Rationale:* The Transceiver error state is necessary for error handling.

a transceiver is in.

*Use Case:* 1. Detection of defect or misbehaving transceiver hardware

*Rationale:* Diagnostics and trouble shooting

**communication to the transceiver and the reaction of the transceiver for** 

correctness of the executed control communication and the operation mode

The check shall only be applied to errors within the transceiver or the transceiver control communication (ports or SPI), i.e. errors caused by

"Errors" caused by the "outer world" (e.g. disturbed communication Channels or ground offsets) are not in the scope of this API.

malfunction of the µC, SW or a defect transceiver device.

*Supporting Material:* --

**6.1.6.5 Fault Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Supporting Material:* [FR\_EPL\_SPEC] ⌋( RS\_BRF\_01752, RS\_BRF\_02144)

detect.

⌋( RS\_BRF\_01752)

⌈

⌈

⌈

⌋( RS\_BRF\_01752, RS\_BRF\_01488)

**correctness.**

66 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**6.1.6.5.4 [SRS\_Fr\_05213] The FlexRay Transceiver Driver's initialization function** 

*Description:* The FlexRay Transceiver Driver's initialization function shall check error

**6.1.6.5.5 [SRS\_Fr\_05214] FlexRay Transceiver Driver shall provide a method that** 

*Description:* FlexRay Transceiver Driver shall provide a method that reinitializes BD's

*Rationale:* When trouble occurs in the hardware level, it's likely to fix the cause by

*Use Case:* This function shall be executed when so many errors are detected in

**6.2.1.1.1 [SRS\_Fr\_05006] Abstraction of FlexRay-Specific Features shall be** 

*Description:* For data reception and sending, the FlexRay Interface shall provide to the

*Rationale:* All bus interfaces supported by the AUTOSAR BSW (e.g. CAN, FlexRay,

*Use Case:* Several bus interfaces (e.g. CAN, FlexRay, and LIN) on one ECU.

upper software layers an abstraction from the specific features of the

FlexRay communication system as well as a PDU-based API.

LIN) should provide the same API semantics/signature.

*Rationale:* This functionality ensures that the hardware is working as expected.

**shall check error status in BD to ensure the hardware is working properly**

status in BD to ensure the hardware is working properly.

⌋( RS\_BRF\_01752,RS\_BRF\_02144)

⌋( RS\_BRF\_01752, RS\_BRF\_02224)

*Use Case:* Improvement of hardware reliability.

**reinitializes BD's functionality**

functionality

<span id="page-65-0"></span>**6.2 Non-Functional Requirements** 

resetting the hardware.

FlexRay modules.

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-65-1"></span>**6.2.1 FlexRay Interface**

**6.2.1.1 Abstraction Requirements**

**provided**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01752, RS\_BRF\_01544)

⌋( RS\_BRF\_01752)

⌈

⌈

67 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

selected.(i.e using different sets of PDU#s)

**6.2.2.1 [SRS\_Fr\_05172] ISO 10681-2 or ISO 15765-2 or both Specifications shall** 

*Description:* It shall be possible to select at pre-compile time which AUTOSAR Transport

Protocol Module shall be used.

*Rationale:* Reuse of existing standards for AUTOSAR BSW.

**6.2.1.2.1 [SRS\_Fr\_05009] The FlexRay Interface shall allocate the needed memory space only once for a PDU sent multiple times in the FlexRay matrix**

*Description:* The FlexRay Interface shall allocate the needed memory space only once for a PDU sent multiple times in the FlexRay matrix. *Rationale:* The use of only one local memory space for each PDU, instead of one local

**6.2.1.3.1 [SRS\_Fr\_05056] Configuration of the FlexRay Interface shall be done at** 

*Description:* The FlexRay Interface configuration shall be done at system configuration

*Rationale:* The purpose of the FlexRay Interface is to execute data processing that has

packaging of PDUs into FlexRay Frames.

implicates a much better performance.

memory space for each occurrence of the PDU in the FlexRay matrix,

time, i.e. the configuration parameters have to be defined before the execution of the FlexRay Interface code (even prior to executing the

been configured at system configuration time, i.e. before the execution of the FlexRay Interface code. It shall not decide or calculate during runtime any communication parameters like the assignment of Slots to ECU or the

Either the AUTOSAR FlexRay Transport Layer compliant with ISO 10681-2 specification shall be selected (i.e. FlexRay ISO TP), or the AUTOSAR FlexRay Transport Layer compliant to ISO 15765-2 regarding PCI layout shall be selected (i.e. FlexRay AUTOSAR TP), or both protocol shall be

**6.2.1.2 Resource Usage**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

**6.2.1.3 Configuration**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

⌋( RS\_BRF\_01752, RS\_BRF\_01136)

<span id="page-66-0"></span>**6.2.2 Transport Layer FlexRay**

**be selected**

*Type:* Valid

⌋( RS\_BRF\_01752)

*Dependencies:* [SRS\_Fr\_05004] PDU-Based API

**System Configuration Time** 

initialization code).

*Dependencies:* [SRS\_Fr\_05042] Switch Configuration during Runtime

⌈

⌈

68 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Use Case:* Flashing, ECU diagnosis and transmission of large data blocks

*Supporting Material:* [ISO 15765-2] and ISO 10681-2 specifications.

**6.2.2.2 [SRS\_Fr\_05098] ISO 15765-2 specifications shall be used**

*Rationale:* Reuse of existing standards for AUTOSAR BSW.

configuration switch.

**compliant with the ISO 10681-2 specification**

*Supporting Material:* [ISO 15765-2] and ISO 10681-2 specifications.

*Rationale:* Design of AUTOSAR Software Architecture.

per ECU *Rationale:* Usage of an ISO standard for Flexray

*Supporting Material:* [ISO 15765-2] specification.

⌋( RS\_BRF\_01752, RS\_BRF\_01760)

⌋( RS\_BRF\_01752, RS\_BRF\_01760)

*Dependencies:* SRS\_Fr\_05073 shall be enabled per ECU at the same time.

**6.2.2.3 [SRS\_Fr\_05073] The FlexRay Transport Layer shall be configured to be** 

*Description:* It shall be possible to configure the AUTOSAR FlexRay Transport Layer at

*Dependencies:* Either SRS\_Fr\_05073 or SRS\_Fr\_05098 shall be enabled at the same time.

**6.2.2.4 [SRS\_Fr\_05074] The FlexRay Transport Layer software module shall be** 

*Description:* The FlexRay Transport Layer software module shall be located between the

PDU Router and the FlexRay Interface for FlexRay PDUs requiring

Transport Protocol functionalities. The FlexRay Transport Layer is used by the PDU Router to transmit and receive FlexRay PDUs coming from the Diagnostic Communication Manager (or from a SW-Component).

**located between the PDU Router and the FlexRay Interface**

automotive area.

*Description:* It shall be possible to select the AUTOSAR FlexRay Transport Layer pre-

active connection (i.e. for each N-SDU).

compile time to be compliant with ISO 15765-2 regarding the PCI layout. It shall be possible to configure this independently for each concurrently

The ISO 15765-2 specifications are the mostly used Transport Layer in

Although ISO 15765-2 have several drawbacks from the functional point of view (e.g., no acknowledgement on the last block of data), ISO compliance is an important issue for the sake of interoperability with legacy ECUs. – Thus the AUTOSAR FlexRay Transport Layer shall at least provide an ISO compliant mode that can be enforced at system configuration time via a

system configuration time to be compliant with the ISO 10681-2 specification

*Dependencies:* SRS\_Fr\_05073

⌋( RS\_BRF\_01752, RS\_BRF\_01760)

*Type:* Valid

*Use Case:* --

*Type:* Valid

*Use Case:* --

*Type:* Valid

⌈

⌈

69 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

**Process** 

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

**concurrently**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01752, RS\_BRF\_01120)

⌋( RS\_BRF\_01752)

⌋( RS\_BRF\_01752)

⌈

⌈

⌈

*Supporting Material:* AUTOSAR Layered Software Architecture [LSA]

**independent of the network configuration**

properties. *Rationale:* Design of AUTOSAR Software Architecture.

process.

time.

*Supporting Material:* AUTOSAR Layered Software Architecture [LSA]

**6.2.2.5 [SRS\_Fr\_05075] The FlexRay Transport Layer implementation shall be** 

*Description:* The FlexRay Transport Layer implementation shall be independent of the

**6.2.2.6 [SRS\_Fr\_05123] The Configuration shall be modifiable by a Flashing** 

*Description:* All post-builld configuration parameters of the FlexRay Transport Layer,

configuration of the FlexRay Transport Layer. *Rationale:* Change of FlexRay Transport Layer parameters without recompiling of the

**6.2.2.7 [SRS\_Fr\_05076] The FlexRay Transport Layer shall support at least 32 logical FlexRay Transport Layer active connections being used** 

*Description:* The FlexRay Transport Layer shall support at least 32 logical FlexRay

*Rationale:* Enable multiple concurrent FlexRay Transport Layer connections. *Use Case:* The FlexRay Transport Layer configuration may be specific for each

Transport Layer connection.

FlexRay Transport Layer software.

*Dependencies:* [SRS\_Fr\_05034] Configuration Modifiable by a Flashing Process

network configuration represented by the FlexRay communication matrix. The API just deals with universal identifiers and data units (N-SDU)

defined at system configuration time shall be modifiable by a flashing

This encompasses (amongst other configuration items) all connectionspecific parameters and also all global parameters required for the

Transport Layer active connections being used concurrently. The number of logical active connections shall be configurable at system configuration

70 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

The FlexRay Transceiver Driver has strong relations to the AUTOSAR NM and to the AUTOSAR ECU state manager since they control and use this BSW component. The requirements and needs of these two BSW components may have strong influence

The FlexRay Transceiver Driver itself will use the drivers for ports (DIO) or SPI. Therefore, the FlexRay Transceiver Driver will be a user for their services as it is. If the FlexRay Transceiver Driver uses other drivers for e.g. initialization access, they

must be available before the FlexRay Transceiver initialization is executed!

**6.2.3.1.1 [SRS\_Fr\_05152] The FlexRay Transceiver Driver shall handle the transceiver-specific timing requirements internally.**

*Description:* The communication between the µC and the transceiver is performed via

be handled within the FlexRay Transceiver Driver.

time depends on the used µC and e.g. system clock.

usage will be different for such a hardware device.

ports or SPI or both. If ports are used, applying values in a predefined sequence and with a given timing to the ports are used to communicate and change the hardware operation modes. These sequences and timings must

Small times may be implemented as a wait loop inside the driver.

Disadvantages are that this time is lost for the other software and the wait

Large wait times (e.g. >200µs) may require an asynchronous API of the FlexRay Transceiver Driver. Disadvantage is then that the complete API and

<span id="page-69-0"></span>⌋( RS\_BRF\_01752, RS\_BRF\_0241)

**6.2.3 FlexRay Transceiver Driver**

**6.2.3.1 Timing Requirements**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01752)

⌈

on this specification and maybe vice versa.

*Rationale:* Correct handling of used transceiver

71 of 71 Document ID 005: AUTOSAR\_SRS\_FlexRay - AUTOSAR confidential -

**[FR\_PROT\_SPEC]** FlexRay Communications System Protocol Specification Version

**[ISO\_10681-2] ISO/DIS 10681-2 , Road vehicles – Communication on FlexRay –**

**[FR\_EPL\_SPEC]** FlexRay Communications System Electrical Physical Layer

<span id="page-70-0"></span>**7 References**

**[GLOSSARY]** Glossary, AUTOSAR\_TR\_Glossary.pdf

**[VFB]** Virtual Function Bus, AUTOSAR\_EXP\_VFB.pdf

<span id="page-70-3"></span>**7.2.1 FlexRay**

2.1 Revision A,

<span id="page-70-4"></span>**7.2.2 ISO**

http://www.FlexRay.com

http://www.FlexRay.com

<span id="page-70-1"></span>**7.1 Deliverables of AUTOSAR**

**[LSA]** Layered Software Architecture,

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

**[TPS\_STDT\_0078]** Software Standardization Template

AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-70-2"></span>**7.2 Related Standards and Norms**

Specification Version 2.1 Revision A,

**Part 2: Communication Layer services**