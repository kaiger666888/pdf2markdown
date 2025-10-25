**Document Title** Requirements on FlexRay

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

published

• Editorial changes

• Editorial changes

• Minor corrections

5

1 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

• Modification of initialization requirements

• Changed Document Status from Final to

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 5

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

4

• Editorial changes

• Editorial changes

• Editorial changes

• Editorial changes

AUTOSAR TP

• Editorial changes

15765-4 support

10681-2

bus

• Correction in E2E variant 1C

• Added support for ISO TP and

• Extended Transport connection properties ISO 15762-2 and ISO

• Added requirements traceability

• Update of ISO 15765-2 and ISO

• Added support for FlexRay 3.0

• Bus Guardian support removed

• Legal disclaimer revised

• Legal disclaimer revised

• Added functionalities to get detailed

(error) information of the communication

• Support for cluster related APIs removed

• Document meta information extended

• Small layout adaptations made

• "Revision Information" added

• "Advice for users" revised

• Added "Wake-pin" as wake-up reason

• Various minor corrections

checks

• Removed non-implementable runtime

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

5

2 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

4

3 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

• Legal disclaimer revised

Administration

2006-11-28 2.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-6-0) 7

[2 Conventions to be used](#page-7-0) 8

[3 Acronyms and abbreviations](#page-11-0) 12

[4 Requirements Specification](#page-12-0) 13

[4.1 Functional Overview](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.1.1 Common Requirements \(FlexRay Interface and FlexRay Driver\)](#page-12-2) 13 [4.1.2 FlexRay Interface](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.1.3 FlexRay Driver](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.1.4 Transport Layer FlexRay](#page-13-2) . . . . . . . . . . . . . . . . . . . . 14 [4.1.5 FlexRay Time Service](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . 14 [4.1.6 FlexRay Transceiver Driver](#page-13-4) . . . . . . . . . . . . . . . . . . . 14 [4.1.6.1 Transceiver Operation Modes](#page-14-0) . . . . . . . . . . . . . 15 [4.1.6.2 Transceiver Error Status](#page-14-1) . . . . . . . . . . . . . . . . 15 [4.1.6.3 Transceiver Wake-up Reason](#page-15-0) . . . . . . . . . . . . . 16 [4.1.6.4 Remarks to the FlexRay Transceiver Driver](#page-15-1) . . . . . 16 [4.1.6.5 Explicitly uncovered FlexRay Transceiver Functionality](#page-15-2) 16 [4.1.7 System Basis Chip and FlexRay Transceiver Driver](#page-16-0) . . . . . 17 [4.2 Functional Requirements](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.2.1 General requirements](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . 18 [4.2.1.1 FlexRay Interface](#page-26-0) . . . . . . . . . . . . . . . . . . . . 27 [4.2.1.2 FlexRay Driver](#page-44-0) . . . . . . . . . . . . . . . . . . . . . 45 [4.2.1.3 Transport Layer FlexRay](#page-59-0) . . . . . . . . . . . . . . . . 60 [4.2.1.4 FlexRay Time Service](#page-63-0) . . . . . . . . . . . . . . . . . 64 [4.2.1.5 FlexRay Transceiver Driver](#page-69-0) . . . . . . . . . . . . . . 70

[4.3 Non-Functional Requirements \(Qualities\)](#page-79-0) . . . . . . . . . . . . . . . . . 80 [4.3.1 FlexRay Interface](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . 80 [4.3.1.1 Abstraction Requirements](#page-79-2) . . . . . . . . . . . . . . . 80 [4.3.1.2 Resource Usage](#page-80-0) . . . . . . . . . . . . . . . . . . . . 81 [4.3.1.3 Configuration](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . 81 [4.3.2 Transport Layer FlexRay](#page-81-0) . . . . . . . . . . . . . . . . . . . . 82 [4.3.3 FlexRay Transceiver Driver](#page-84-0) . . . . . . . . . . . . . . . . . . . 85 [4.3.3.1 Timing Requirements](#page-84-1) . . . . . . . . . . . . . . . . . 85

[5 Requirements Tracing](#page-85-0) 86

[6 References](#page-88-0) 89

[A Change history of AUTOSAR traceable items](#page-89-0) 90

5 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

[lease R22-11](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-89-1)

[2.1 Document Conventions](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2 Requirements structure](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[A.1.1 Added Traceables in R22-11](#page-89-2) . . . . . . . . . . . . . . . . . . 90 [A.1.2 Changed Traceables in R22-11](#page-93-0) . . . . . . . . . . . . . . . . . 94 [A.1.3 Deleted Traceables in R22-11](#page-93-1) . . . . . . . . . . . . . . . . . 94

[lease R23-11](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [A.2.1 Added Requirements in R23-11](#page-94-1) . . . . . . . . . . . . . . . . 95 [A.2.2 Changed Requirements in R23-11](#page-98-0) . . . . . . . . . . . . . . . 99 [A.2.3 Deleted Requirements in R23-11](#page-98-1) . . . . . . . . . . . . . . . . 99

[lease R24-11](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [A.3.1 Added Requirements in R24-11](#page-99-1) . . . . . . . . . . . . . . . . 100 [A.3.2 Changed Requirements in R24-11](#page-99-2) . . . . . . . . . . . . . . . 100 [A.3.3 Deleted Requirements in R24-11](#page-99-3) . . . . . . . . . . . . . . . . 100

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-94-0)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-99-0)

6 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

<span id="page-6-0"></span>**1 Scope of Document**

elements of basic software should be part of the set.

tailoring requirements.

given to related work groups.

Constraints and restrictions

medium priority.

i.e. in case of:

uments in hand.

The goal of this document is to define to what extent elements of the basic software have to be configurable and what preliminaries they have to comply with to meet the

As far as possible, the set of basic software elements should consist of already existing elements of modules of automotive software. Only in case of "good reasons" new

If such the definition of these new elements is not part of this work package. Nevertheless the information about basic software elements additionally required has to be

The first scope for specification of requirements on basic software modules is systems which are not safety relevant. For this reason safety requirements are assigned to

Data transmission accesses to the FlexRay Interface while FlexRay Communication

Redundancy (in the time or spatial domain) is not supported by the FlexRay Interface;

There are functional restrictions imposed by the FlexRay Protocol Specification [FR\_PROT\_SPEC] concerning Wake-Up and Start-up. In both cases, it is not guaranteed by the FlexRay Protocol Specification that the intended result will be reached,

• Start-up: It is not guaranteed that the start-up process will be successful, i.e. after initiating a start-up, it is not guaranteed that the FlexRay Communication Controller will successfully establish a communication on the Cluster, or integrate

• Wake-up: It is not guaranteed that the wake-up process will be successful, i.e. after the FlexRay Communication Controller has sent a wake-up pattern on a specific FlexRay Channel, it is not guaranteed that all other FlexRay Communication

A higher AUTOSAR BSW module has to provide a supervision mechanism to ensure that the intended result of these operations will be reached. This mechanism is supported by features requested by the FlexRay Software Requirements Specification doc-

7 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

Controllers are out of sync or in shutdown state shall not return an error.

Controllers connected to this Channel actually do wake up.

redundancy has to be explicitly modeled on a higher BSW layer.

into an ongoing communication, resp.

<span id="page-7-0"></span>**2 Conventions to be used**

document are to be interpreted as follows.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

another vendor may omit the same item.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implemen-

8 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

<span id="page-7-1"></span>**2.1 Document Conventions**

([\[1\]](#page-88-1)).

Traceability ([\[1\]](#page-88-1)).

force of these words.

the specification.

different course.

this label.

tation, which does not include the option (except, of course, for the feature the option

Each module-specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (Which elements of the module need to be configurable?)

• Dependencies on other SW modules (e.g. Description Templates, Tooling, ...)

Not each requirement in this SRS does necessarily map to exactly one API call of the respective AUTOSAR FlexRay SW module. It might be possible that one API call fulfills

It might also be possible that some requirements address internal features of the AU-TOSAR FlexRay SW modules and do not require an API call at all in order to be fulfilled.

Implementations of the AUTOSAR FlexRay SW modules used in safety-critical environments might only be allowed to fulfill a subset of the requirements described herein.

Apart from this safety-critical case, every requirement listed in this document is mandatory, i.e. each implementation of an AUTOSAR FlexRay SW module MUST fulfill all respective requirements in this document so if that SW module is being used with a

9 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

provides.)

<span id="page-8-0"></span>**2.2 Requirements structure**

**Functional Requirements:**

• Normal Operation

• Fault Operation

• ...

• Shutdown Operation

**Non-Functional Requirements:**

• Timing Requirements

• Resource Usage

• Usability

multiple requirements.

• ...

• Initialization

the following headlines (where applicable):

hardware supporting the full feature set, the full functionality of the AUTOSAR FlexRay

However, if the underlying hardware does NOT support a specific feature, the AU-TOSAR FlexRay SW modules do NOT have to emulate this functionality if that require-

If a higher layer BSW module calls an API of the AUTOSAR FlexRay SW modules that operates on an optional feature of the FlexRay Specification, and this feature is not supported in the system in question, the respective FlexRay SW modules shall raise

In general, the FlexRay Interface has no knowledge of the origin of a PDU passed to it

Therefore, throughout this document, unless stated otherwise, the term "PDU" is being

Throughout this document the term "configuration" is being used in several requirements. Unless otherwise noted, this term refers to the configuration of the respective software module that affects the runtime behavior but not the generated executable code of this software module. The most prominent case of such a configuration is the FlexRay communication schedule. Enabling the development error handling in the

Accordingly, the term "configuration data" in general refers to pure data (representing

Throughout this document, several scenarios for changing configuration data are men-

• **"pre compile time"** = carried out before compiling the code of the FlexRay Interface/Driver, since the code generation might or will depend on this setting.

• **"at system configuration time"** = static configuration parameters stored in the FlexRay Interface/Driver; may be defined after compilation of the code of the FlexRay Interface/Driver, but have to be defined before the first execution of the

• **"by a flashing process"** = data (not code!) manipulation carried out in a flashing process of a flashable memory (in general a Flash-EEPROM) e.g. in a garage, but not while the car is being driven. Usually used to replace a static configuration

10 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

ment is explicitly marked as "if supported by the FlexRay CC".

SW module is available.

an error in debug mode.

• FlexRay NM

used for PDUs originating or sent to:

• AUTOSAR COM (I-PDU), or

executable code is explicitly not meant.

tioned. They are being used as follows:

FlexRay Interface/Driver code.

a certain configuration) and not to any executable code.

already stored in the ECU, or a part thereof.

• FlexRay TP (N-PDU), or

in an API call.

• **"during runtime"** = dynamically switching (in normal active mode of the FlexRay CC, if supported by the FlexRay CC) between different configuration parameter

11 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

sets statically stored in the FlexRay Interface.

<span id="page-11-0"></span>**3 Acronyms and abbreviations**

DEM Diagnostic Event Manager BSW module ComM CommunicationManager BSW module CC (FlexRay) Communication Controller

e.g. [lat.] exempli gratia = [engl.] for example

**Acronym: Description:** SW Software BSW Basic Software

**Abbreviation: Description:**

i.e. [lat.] id est = [engl.] that is

The glossary below includes acronyms and abbreviations relevant to SRS FlexRay that

**Table 3.1: Acronyms used in the scope of this Document**

**Table 3.2: Abbreviations used in the scope of this Document**

12 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

are not included in the AUTOSAR Glossary [\[2,](#page-88-2) AUTOSAR\_TR\_Glossary].

<span id="page-12-0"></span>**4 Requirements Specification**

<span id="page-12-1"></span>**4.1 Functional Overview**

This chapter describes all requirements driving the work to define the FlexRay.

<span id="page-12-2"></span>**4.1.1 Common Requirements (FlexRay Interface and FlexRay Driver)**

• Support of the FlexRay Protocol 3.0 specification, for details see chapter 6.1

• Support of at least 4 (possibly different) FlexRay Controllers per ECU with up to

• Transmit and receive FlexRay Frames in the static and in the dynamic segment

• Support of (with respect to the FlexRay global time) asynchronous and syn-

• Packing and unpacking of multiple PDU into/out of one or more FlexRay Frames

• Single/multiple sender Cycle Multiplexing for scalable efficient bandwidth ex-

• Provision of basic network management functions: Transmit/detect wake-up pat-

For an overview of the structure of AUTOSAR software modules please see the current

13 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

• Configuration of the complete FlexRay system at system configuration time

terns; start-up, shutdown, sleep mode, start and stop communication

• Provision of the FlexRay Controller state e.g. for usage by FlexRay NM

• Connect the communication interface to the specific FlexRay Controller

• Support of the FlexRay Protocol 2.1 specification

• Abstraction of FlexRay Controller type specific features

2 Channels each and data rates up to 10 MBit/s

chronous operation of the communication stack

• Interface: PDU-based API to upper software layer

• Run time reconfiguration of FlexRay Controllers

AUTOSAR Layered Software Architecture Specification [LSA].

• Provision of FlexRay bus errors

• Abstraction of FlexRay specific features

• Support of multiple FlexRay Clusters

ploitation

<span id="page-13-0"></span>**4.1.2 FlexRay Interface**

uniform interface.

<span id="page-13-1"></span>**4.1.3 FlexRay Driver**

<span id="page-13-2"></span>**4.1.4 Transport Layer FlexRay**

<span id="page-13-3"></span>**4.1.5 FlexRay Time Service**

<span id="page-13-4"></span>**4.1.6 FlexRay Transceiver Driver**

nal time references

The FlexRay Interface shall provide a standardized interface to access the FlexRay Communication system/hardware. The FlexRay Interface shall be independent of the specific FlexRay CC(s) being used and its/their access through the FlexRay Driver(s). The FlexRay Interface shall give access to one or several FlexRay Drivers via one

The FlexRay Driver module shall offer to the FlexRay Interface Module, the user of the API, a uniform interface to access a number of FlexRay Communication Controllers, usually of the same type. The FlexRay Driver is a software layer which maps abstract functional requests to sequences of CC specific hardware accesses. The hardware implementation of a CC will be hidden from the FlexRay Interface; e. g. the number of

The FlexRay Transport Layer supports the protocol handling according ISO 10681-2.

Provides FlexRay time services, synchronization to FlexRay global time, interrupt services based on FlexRay global time, and synchronization of FlexRay Clusters to exter-

The FlexRay Transceiver Driver is responsible to handle the FlexRay transceivers on

14 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

transmit/receive buffers will not be visible outside a FlexRay Driver.

Hence the FlexRay Transport Layer provides support for

• unsegmented unacknowledged 1:1 communication

• segmented unacknowledged 1:1 communication

• unsegmented acknowledged 1:1 communication

• unsegmented unacknowledged 1:n communication

an ECU according to the expected state of the bus specific NM.

• segmented acknowledged 1:1 communication

The FlexRay Transceiver is a hardware device, which mainly transforms the logical 1/0 signals of the FlexRay Communication Controller's ports to the bus compliant electrical levels, currents and timings. Within an automotive environment, there is currently only

In addition, the transceivers are often able to detect electrical malfunctions like wiring issues, ground offsets or collisions. Depending on the interface, they are capable of

Some transceivers also support power supply control and wake-up via the bus. A lot of different wake-up/sleep and power supply concepts are available on the market with

Latest developments are so called System Basis Chips (SBC) where not only the FlexRay transceivers but also power-supply control and advanced watchdogs are im-

A typical FlexRay Transceiver device is the TJA1080 device for a 10 MBit FlexRay bus

• Standby: No communication is possible but ECU is still powered. In addition, a transition to Sleep is only valid from this mode. Wake-up by bus is possible, too.

• Sleep: No communication is possible and ECU may be un-powered. Wake-up by

In parallel to the transceiver operation modes, the transceiver provides status informa-

• Error: The transceiver has detected a serious error on the bus which does not

15 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

plemented in one housing and are controlled via one interface (e.g. via SPI).

• Un-powered: Neither communication nor wake-up is possible

• Read Only: Transmission is inhibited, reception is possible

tion for the bus. The status is only relevant for operation mode Normal:

• Good: No error, bus physics work correctly without any drawbacks.

flagging the detected errors by a single port pin or very detailed via SPI.

focus on the best cost-optimized solution for a given task.

one physical layer specified for FlexRay.

with support for wake-up via the bus.

bus is possible, too.

<span id="page-14-1"></span>**4.1.6.2 Transceiver Error Status**

allow further communication.

<span id="page-14-0"></span>**4.1.6.1 Transceiver Operation Modes**

Important transceiver operation modes are:

• Normal: Full communication is possible

<span id="page-15-0"></span>**4.1.6.3 Transceiver Wake-up Reason**

consecutive wake-up symbols via the bus.

• No wake-up: No wake-up has been detected.

<span id="page-15-1"></span>**4.1.6.4 Remarks to the FlexRay Transceiver Driver**

Transceivers, watchdog, voltage regulators and more.

or enhanced error detection capability for diagnostics.

present) has caused the wake-up.

plied after being not powered.

bus independent and therefore reusable.

to portability and reuse.

The transceiver driver is able to store the local view on who has requested the wake-up:

• Remote wake-up event: A remote wake-up event is the reception of at least two

• Local wake-up event: A pulse on the FlexRay Transceiver device's WAKE pin (if

• Power on wake-up: The FlexRay Transceiver device has become sufficiently sup-

FlexRay Transceivers are very different in their behavior and supported features. The range starts with very simple FlexRay Transceivers, which are "always on", includes transceivers with support for advanced limp-home-handling and error detection and ends with so called system basis chips (SBC) which internally contain multiple FlexRay

The target of this document is to specify interfaces and behavior, which are applicable to most current and future FlexRay Transceivers on the market for nearly all use cases. The target is that the "user" of the transceiver functionality, typically the AUTOSAR CommunicationManager (ComM) and the AUTOSAR ECU State Manager (EcuM), are

It will not be possible to cover all possible combinations of FlexRay Transceivers with

Some FlexRay Transceivers offer additional functionality to improve e.g. ECU self-test

ECU self-test and enhanced error detection are not defined within AUTOSAR and requiring such functionality in general will lock out most currently used (and cheap) transceiver devices. Therefore, features like "ground shift detection", "selective wakeup", "slope control" and others are not supported within these requirements. A general and "open" API like IOControl() is not applicable (and accepted) within AUTOSAR due

16 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

all conceivable power concepts within one AUTOSAR implementation.

<span id="page-15-2"></span>**4.1.6.5 Explicitly uncovered FlexRay Transceiver Functionality**

<span id="page-16-0"></span>**4.1.7 System Basis Chip and FlexRay Transceiver Driver**

dog) and even more features (e.g. persistent memory).

<span id="page-16-1"></span>**4.2 Functional Requirements**

be possible.

A system basis chip (SBC) contains, beside the FlexRay Transceivers, additional hardware related to power control and safety (e.g. multiple voltage regulators and a watch-

In the AUTOSAR concept, a separate manager/driver/handler (in AUTOSAR called: Interface) is responsible for each identified hardware device. Therefore, the additional manager/driver/handler covers the functionality inside a SBC beside the transceiver driver (e.g. Watchdog Manager, non-volatile memory manager, power control driver, etc.). Due to the shared communication access and the (security-related) restrictions within this communication, independent handling of each SBC-sub-functionality will not

This will lead to the situation that either a SBC could not be used within an AUTOSAR compliant ECU or (the better solution) a specialized manager/driver/handler for the

SBC functionality with all APIs of each single domain has to be used.

Feature FlexRay 2.1 FlexRay 3.0

Static slot multiplexing N/A supported Baud rate 10 2.5, 5, 10 number of valid start-up frames N/A supported

NM Vector update supported added: early update WUDOP in SymbolWindow N/A not supported POC: deferred ready N/A not supported POC: deferred halt N/A supported FIFO support supported supported 2nd absolute timer N/A supported Message ID filtering supported supported TT-E, TT-M N/A supported

repetition cycle filtering values 1,2,4,8,16,32,64 1,2,4,5,8,10,16,20,32,40,50,64

17 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

Compatibility overview on supported FlexRay CC features

<span id="page-17-0"></span>**4.2.1 General requirements**

d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

c

d

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

–

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

design.

–

FlexRay global time.

FlexRay global time.

Macrotick within the flexraycycle

*Dependencies:* [\[SRS\\_Fr\\_05001\]](#page-17-1) Support of Asynchronous SW Modules

<span id="page-17-1"></span>**[SRS\_Fr\_05001] Asynchronous SW Modules shall be supported**

<span id="page-17-2"></span>**[SRS\_Fr\_05000] Synchronous SW Modules shall be supported**

The FlexRay-related BSW modules of the AUTOSAR communication stack shall support applications (or software modules) running synchronously to the

An application (or software module) running synchronously to the FlexRay global time (i.e. it is driven by the FlexRay global time) shall be able to

efficiently communicate via FlexRay, since an application (or software module) running synchronously to the FlexRay global time allows an optimal adaptation of the data processing schedule to the schedule of the data transmission via FlexRay. The sychronisation point of a sw module with FR can be set on each

For some applications (e.g. chassis function as regulator) it is advantageous to run the application synchronously to sensors and actuators connected to the FlexRay bus, hence to the FlexRay global time. It shall be possible to start an

The FlexRay-related BSW modules of the AUTOSAR communication stack shall support applications (or software modules) running asynchronously to the

An application (or software module) running asynchronously to the FlexRay global time (i.e. it has no "knowledge" about the FlexRay global time) shall be able to communicate via FlexRay, since an application (or software module) running asynchronously to the FlexRay global time allows a flexible software

application event-triggered, hence asynchronously to the FlexRay global time.

*Use Case:* For some applications (e.g. body or gateway) it is advantageous to run the

18 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

*Dependencies:* [\[SRS\\_Fr\\_05000\]](#page-17-2) Support of Synchronous SW Modules

SW Module at a specific Flexray time within the Flexray cycle

<span id="page-18-0"></span>**[SRS\_Fr\_05002] FlexRay Interface and FlexRay Driver shall operated synchro-**

The FlexRay-related BSW modules of the AUTOSAR communication stack

asynchronous usage of the FlexRay-related BSW modules by all upper-layer SW modules. Therefore, the FlexRay Interface shall operate synchronized to the FlexRay global time(s) of all involved FlexRay Communication Controllers

The FlexRay Interface and the FlexRay Driver shall be synchronous to the FlexRay bus to support synchronous communication and to avoid buffering and queuing. Also, each upper-layer SW module shall have the possibility to run

If [\[SRS\\_Fr\\_05001\]](#page-17-1) applies to all other SW modules (i.e. all upper-layer

the FlexRay Interface and the FlexRay Driver(s) it controls are the only

software modules run completely asynchronously to any FlexRay global time),

Note that (for example in case of asynchronous gateways) the global time of multiple FlexRay Controllers in a single ECU might be different, since they are connected to different FlexRay Clusters. In this case, the respective operations for each single Communication Controller are to be performed synchronously

shall encapsulate all synchronous services to enable a completely

by using services of the respective FlexRay Driver.

asynchronously to the FlexRay global time.

to this Communication Controller's global time.

*Use Case:* An ECU with all SW modules running asynchronously to the FlexRay global

19 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

synchronous SW modules.

time.

–

*Dependencies:* [\[SRS\\_Fr\\_05000\]](#page-17-2), [\[SRS\\_Fr\\_05001\]](#page-17-1)

**nized to the global time**

d

*Description:*

*Rationale:*

*Supporting Material:*

c

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01312](#page-85-1)

<span id="page-19-1"></span>**[SRS\_Fr\_05003] Slot/Cycle Multiplexing shall be supported**

being sent in this Slot from Cycle to Cycle.

"Multiple Sender Slot Multiplexing".

FlexRay-related BSW modules.

FlexRay Protocol Specification[\[3\]](#page-88-3)

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01144](#page-85-2)

phase of the ECU.

cause problems.

–

<span id="page-19-0"></span>**[SRS\_Fr\_05169] Timer Interrupts during Start-up shall be avoided**

*Dependencies:* [\[SRS\\_Fr\\_05055\]](#page-20-0) Avoid Timer Interrupts during Shutdown

Cycles. This is called "Single Sender Slot Multiplexing".

*Rationale:* Optimal uses of the FlexRay bandwidth can only be reached with an extensive and effective use of the Cycle Multiplexing mechanism. *Use Case:* In the following example, an ECU sends two different Frame contents in the same Slot and thus effectively uses this resource.

The FlexRay-related BSW modules of the AUTOSAR communication stack shall support the FlexRay Slot/Cycle Multiplexing mechanism which is used to use a FlexRay Slot on a Channel more efficiently by alternating the Frames

In the static segment, the FlexRay Slot/Cycle Multiplexing mechanism allows an ECU to transmit different Frame contents in the same Slot in different

In the dynamic segment, the FlexRay Cycle Multiplexing mechanism allows several ECUs to share the same Slot by uniquely assigning certain Cycles (to be accurate: FlexRay Cells of the same Slot) to each ECU. This is called

Both kinds of Slot/Cycle Multiplexing mechanisms shall be supported by the

The FlexRay-related BSW modules of the AUTOSAR communication stack shall ensure that no timer interrupt raised from a FlexRay Communication Controller will be forwarded to other software modules during the start-up

*Rationale:* Interrupts occurring before the entire ECU software has been initialized may

20 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

d

*Description:*

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* –

c

d

c

<span id="page-20-0"></span>**[SRS\_Fr\_05055] Timer Interrupts during Shutdown shall be avoided**

*Rationale:* Interrupts occurring while the ECU software is being shut down may cause

<span id="page-20-1"></span>**[SRS\_Fr\_05216] An API to query the FlexRay Rate and Offset Correction shall be**

1. It shall be possible to query rate and offset correction of a specific FlexRay Communication Controller calculated by the clock synchronization algorithm

It could be useful to know the current drift rate and the offset of every FlexRay

AUTOSAR shall provide ECU hardware monitoring and testing to detect faults

The monitoring of 'drift' of dedicated FlexRay controllers could shorten the error

The monitoring of 'drift' of dedicated FlexRay controllers could allow the

21 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

2. It shall be possible to send rate and offset correction on the bus

The valid feature is needed to fulfill the safety requirement OSR107

The FlexRay-related BSW modules of the AUTOSAR communication stack shall ensure that no timer interrupt raised from a FlexRay Communication Controller will be forwarded to other software modules during the shutdown

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01144](#page-85-2)

phase of the ECU.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01056](#page-85-3)

in the following components:

• communication components • address, data and control buses

prediction of hardware errors.

• peripheral devices

controller.

• CPU • memory

analysis.

–

*Dependencies:* [\[SRS\\_Fr\\_05169\]](#page-19-0) Avoid Timer Interrupts during Start-up

problems.

–

d

c

d

**created**

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*Description:*

*Supporting Material:*

*Use Case:* –

<span id="page-21-0"></span>**[SRS\_Fr\_05217] An API to report FlexRay Status Data for number of Sync Frames**

*Description:* It shall be possible to report FlexRay Status Data for number of Sync Frames

*Rationale:* Status data contains number of sync frames received or transmitted for each

Useful to set DTC. Allows to service the nodes that are missing.

<span id="page-21-1"></span>**[SRS\_Fr\_05218] An API to report FlexRay Status Data for list of Sync Frame IDs**

*Description:* It shall be possible to report FlexRay Status Data for list of Sync Frame IDs by

*Rationale:* Status data contains list of Sync Frame IDs received or transmitted for each

Useful to set DTC. Allows to service the nodes that are missing.

22 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

applied clock correction terms of different nodes.

Necessary for Diagnostic purposes to detect persistent asymmetry between

applied clock correction terms of different nodes.

Necessary for Diagnostic purposes to detect persistent asymmetry between

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01056](#page-85-3)

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01056](#page-85-3)

an API

channel.

–

by an API

channel.

–

**shall be created**

*Use Case:*

*Supporting Material:*

*Dependencies:* –

**shall be created**

*Use Case:*

*Supporting Material:*

*Dependencies:* –

d

c

d

c

<span id="page-22-0"></span>**[SRS\_Fr\_05219] FlexRay Key Slot Mode shall be supported**

FlexRay includes a "Key Slot Mode" mode that can be configured for use as an extension of the startup process. During integration all FlexRay nodes only transmit one frame in the static segment (identified as the "key slot"). They do this to minimize the number of frames they might corrupt if their timing is incorrect and they transmit in the slots of other nodes. Once they integrate

Nodes that do NOT use the Key Slot Mode allow their other frames (static and dynamic) to be automatically enabled as soon as they integrate. The underlying assumption is that the mere fact that they integrated is sufficient confirmation of their conformance to the schedule to allow these transmissions to be enabled. Nodes that use the Key Slot Mode must enable the transmission of their other frames with an explicit host command. The underlying assumption in this case is that the host will first perform some sort of explicit confirmation that its transmitted frames are properly timed before it executes the command. This covers the scenario where only the transmission timing is flawed - in a way that

does not impact the ability to integrate. The likely way to perform this

the node whose timing it is supervising. If the host sees receives this confirmation flag, it issues the command to the controller to disable Key Slot

Active NM only after controller transitions from Key Slot Mode to normal

Key Slot Mode is used for Diagnostics to limit transmission of all slots until node is sure that it is not interfering with transmission of normal communication messages by other nodes, i.e., the node transitions from Key Slot Mode when it

Mode and this causes all frames to be enabled.

communication (i.e., all slots are activated).

is sure that it is in a compatible system mode.

23 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

confirmation is to configure another node to explicitly confirm the timing of the Key Slot frame(s) with a flag in a frame that it transmits. It simply sends a specified frame with the confirmation flag set if it receives the single frame from

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01472](#page-85-4)

there are two possibilities.

*Rationale:* FlexRay provides support for Key Slot Mode.

d

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

–

<span id="page-23-1"></span>**[SRS\_Fr\_05223] The number of Startup Frames shall be available**

without a previous shutdown of all nodes.

restart with all nodes.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01616](#page-86-1)

protocol, e.g. CAN.

–

*Description:* It shall be possible to detect the situation that no startup frames are present but the FlexRay is still operating because of still available sync frames.

<span id="page-23-0"></span>**[SRS\_Fr\_05220] The buffer shall be immediatly accessible for read operations**

*Description:* The FlexRay related BSW modules of the AUTOSAR communication stack

24 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

Every network consists of at least 2 Coldstart nodes and these coldstart nodes send startup frames. All Coldstart nodes are shut down if no startup frame is present thus it is impossible for any node to integrate himself into the network

The indication could be used to "force a shutdown of all nodes" to allow for a

shall provide a method to allow immediate buffer access for read operations.

If a PDU is received by the communication controller in every cycle, but where the task is only acting on it occasionally, it does not make sense, that the FlexRay Driver and Interface transfers this PDU every time, but only on request.

To introduce functionality for direct read access to the CC is especially useful, if the FlexRay is solely used as a high-bandwidth replacement for an event-driven

A network with 3 coldstart nodes and 2 sync nodes. If the 3 coldstart nodes fall asleep/perform a restart because of an error (e.g. reset or low voltage) it is necessary to restart the FlexRay to allow the reintegration of all FlexRay nodes.

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

–

d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c

d

c

*Dependencies:* –

<span id="page-24-1"></span>**[SRS\_Fr\_05225] The CHI Command shall be called at any time**

*Description:* It shall be possible to call the CHI Command at an arbitrary point in time

*Use Case:* The start-up time of an ECU can be taken into consideration to ensure that start-up attempts are not missed on receiver side.

*Rationale:* Influencing factor of the start-up behavior of a FlexRay Cluster

<span id="page-24-0"></span>**[SRS\_Fr\_05224] Payload Preamble Indicator Bit shall be supported**

*Description:* It shall be possible to switch the Payload Preamble Indicator Bit

*Rationale:* The payload preamble indicator indicates whether or not an optional vector is contained within the payload segment of the frame transmitted

25 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

If the frame is transmitted in the static segment the payload preamble indicator indicates the presence of a network management vector at the beginning of the

If the frame is transmitted in the dynamic segment the payload preamble indicator indicates the presence of a message ID at the beginning of the payload. If the frame is transmitted in the static segment the payload preamble indicator indicates the presence of a network management vector at the

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

–

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

payload.

–

beginning of the payload.

d

c

d

*Dependencies:* –

*Supporting Material:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

<span id="page-25-0"></span>**[SRS\_Fr\_05221] The Job list Execution shall be triggered by a synchronized task**

The FlexRay related BSW modules of the AUTOSAR communication stack shall provide a method to trigger the functionality, usually implemented in the interrupt service routine by an OS-task, instead of using the FlexRay interrupt. Therefore, if the OS provides a method to synchronize a task to the FlexRay cycle, e.g. by using a Synchronized Rate Monotonous Scheduler, it can trigger

the FlexRay protocol stack without wasting crucial interrupt resources.

(FlexRay Interrupt Service Routine, JobList, ...).

Execution can be triggered by a synchronized task directly.

provide the synchronization using a synchronized OS-task.

26 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

*Use Case:* Systems, where not only the FlexRay stack, but also the applications are

AUTOSAR allows letting event-driven tasks act on the time-triggered FlexRay system. This is done by synchronizing the FlexRay stack to the FlexRay cycle

In future systems, not only the FlexRay stack, but also the applications will be synchronized to use all advantages of time-triggered systems. When this happens, all transmit and receive operations by the task will already be

synchronized to the FlexRay cycle. The internal synchronization mechanism of the FlexRay stack is then not necessary any more. The resource consumption (Memory, Processing Power, Runtime, Application jitter through interrupt load), currently a significant factor, can be dramatically reduced, when the Job List

Therefore the synchronization using an interrupt service routine, as currently required by the AUTOSAR FlexRay documents (Requirements, Interface, Driver, ...), shall not remain the only solution. There shall be an option to

synchronized. The method will reduce interrupt resource consumption.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01208](#page-85-5)

d

*Description:*

*Rationale:*

*Dependencies:* –

–

*Supporting Material:*

c

<span id="page-26-0"></span>**4.2.1.1 FlexRay Interface**

**upper layers.**

*Rationale:*

*Use Case:*

*Supporting Material:*

c

d

**4.2.1.1.1 General Requirement**

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01560](#page-86-2)

optimal way.

<span id="page-26-1"></span>**[SRS\_Fr\_05004] The FlexRay Interface shall provide a PDU-based data API to all**

*Description:* The FlexRay Interface shall provide a PDU-based data API to all upper layers.

synchronous features of the FlexRay protocol.

the most recently received value).

The following series-relevant example:

• Acceleration (A) with a 2,5ms period

• Fault Status (F) with a 80ms period

• Controller Status (C) with a 20ms period

• Status (S) with a 5ms period

per FlexRay Cell. *Dependencies:* [\[SRS\\_Fr\\_05002\]](#page-18-0), [\[SRS\\_Fr\\_05003\]](#page-19-1)

–

A PDU-based data API is needed in order to fulfill [\[SRS\\_Fr\\_05003\]](#page-19-1) in an

In order to fulfill [\[SRS\\_Fr\\_05002\]](#page-18-0), the FlexRay Interface needs to abstract the

In order to fulfill [\[SRS\\_Fr\\_05003\]](#page-19-1), a FlexRay Slot-based API is not possible. On the other hand, a FlexRay Cell-based API needs a lot of resources (one local memory space per FlexRay Cell) and performance (e.g. for the identification of

Moreover, in the static segment of the FlexRay Cycle, all FlexRay Cells always have the same length, independent of the Cell contents. To obtain an optimal use of the FlexRay bandwidth, the FlexRay Interface shall allow transferring

Conclusion: Only half the bandwidth is required if multiple PDUs are scheduled

PDUs with different transmission periods in the same FlexRay Cell.

An ECU sends the following PDUs using a 5ms Cycle:

27 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

<span id="page-27-0"></span>**[SRS\_Fr\_05010] Each PDU shall have one PDU-ID** *Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01024](#page-85-6)

receiving).

PDU-Router.

*Dependencies:* [\[SRS\\_Fr\\_05004\]](#page-26-1)

–

*Upstream requirements:* [RS\\_BRF\\_01632](#page-86-3)

*Description:* The FlexRay Interface shall identify each PDU with a unique PDU-ID, based on

Unique PDU-IDs are being used in each BSW module throughout the AUTOSAR Com stack to identify each single PDU and to decide on the

handling of the respective PDU. Within the FlexRay Interface, independent sets of PDU-IDs may be used for independent types of operation (i.e. sending &

Unlike with other communication systems - as for example CAN - the Frame-ID

The FlexRay Interface shall be configurable at system configuration time to generate, transmit, and (upon reception) handle PDU-based update/valid information where necessary. Per PDU, this information shall not consume

This feature shall be configurable at system configuration time independently

Assume two PDUs to be packed into the same FlexRay Frame. Assume further that only one of the two PDUs has been updated before the scheduled sending of this Frame, and the other PDU has not. The receiver needs to be able to recognize which of the PDUs is valid (i.e. contains updated data) and which is not (i.e. contains invalid or old data). Therefore, this update information has to be generated by the sending FlexRay Interface and transmitted via the FlexRay bus to the receiving FlexRay Interface which evaluates it and acts according to

In certain configurations of the FlexRay Interface and the FlexRay CC, this information is necessary in order for the receiving FlexRay Interface to be able to decide whether a specific PDU contained in a received FlexRay Frame is

the operation to be carried out with this PDU.

is not sufficient for the identification of an PDU

<span id="page-27-1"></span>**[SRS\_Fr\_05126] PDU Update/Valid Information shall be handled**

more than one bit in the FlexRay Frame.

for each FlexRay Frame.

up-to-date or outdated.

this evaluation.

Signal update information of COM

28 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

*Use Case:* Interaction of the FlexRay Interface with higher layer BSW modules, e.g. the

d

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

c

d

<span id="page-28-1"></span>**[SRS\_Fr\_05097] The FlexRay Interface shall be able to communicate with at least**

*Rationale:* Required in order to fulfill [\[SRS\\_Fr\\_05007\]](#page-28-0) for four different types of FlexRay

<span id="page-28-0"></span>**[SRS\_Fr\_05007] The FlexRay Interface shall be able to communicate with at least**

*Rationale:* Future network topologies might demand more than one FlexRay CC on one

<span id="page-28-2"></span>**[SRS\_Fr\_05130] The FlexRay Interface shall support PDU transmission buffer**

5

29 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

requests originating from this BSW module.

The FlexRay Interface shall be able to communicate with at least four FlexRay Drivers. The actual number of FlexRay Drivers serviced by the FlexRay Interface shall be defined at system configuration time and shall be less or equal to the number of FlexRay Drivers this FlexRay Interface supports.

Communication Controllers, each of them requiring their own FlexRay Driver.

The FlexRay Interface shall be able to communicate with at least four FlexRay CCs via the appropriate FlexRay Driver(s). The actual number of CCs operated by the FlexRay Interface shall be defined at system configuration time and shall

The FlexRay Interface shall support PDU transmission buffer queues (FIFOs) of configurable size located in a higher BSW module by queuing the transmit

be less or equal to the number of CCs this FlexRay Interface supports.

**four FlexRay Drivers**

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* –

d

c

d

c

d

**queues**

*Description:*

*Upstream requirements:* [RS\\_BRF\\_01040](#page-85-7)

*Dependencies:* [\[SRS\\_Fr\\_05007\]](#page-28-0), [\[SRS\\_Fr\\_05065\]](#page-44-1)

**four FlexRay CCs via the appropriate FlexRay Driver(s)**

*Upstream requirements:* [RS\\_BRF\\_01040,](#page-85-7) [RS\\_BRF\\_01752](#page-86-0)

*Use Case:* An ECU connected to two FlexRay Clusters.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01544](#page-86-4)

*Dependencies:* [\[SRS\\_Fr\\_05065\]](#page-44-1), [\[SRS\\_Fr\\_05097\]](#page-28-1)

–

ECU.

–

4

<span id="page-29-1"></span>**[SRS\_Fr\_05215] The FlexRay Interface shall provide an API that cancels transmit**

*Description:* The FlexRay Interface shall provide an API that cancels transmit request.

*Rationale:* Cancellation API is a functionality to remove transmit request from CC's buffer which is realized by calling an API provided by FlexRay Driver.

<span id="page-29-0"></span>**[SRS\_Fr\_05060] Scheduling of Copy Operation into/from FlexRay CC shall be**

When transmission of L-PDU is suspended due to the congested condition in dynamic segment and its containing data becomes outdated, such a request

The FlexRay Interface shall be configured at system configuration time to copy, by means of the corresponding FlexRay Driver, the data into/from the FlexRay CC's transmit/receive buffers at the desired point in the FlexRay global time. This copy operation shall be carried out in a task configured (i.e. scheduled) at

communication schedule of the involved FlexRay CC. Together with the copy operation, a reconfiguration of a transmit/receive buffer during normal active

The configuration of the copy operation (i.e. the schedule) shall be changeable

system configuration time. This task has to be synchronous to the

mode may be carried out, if supported by the FlexRay CC.

5

30 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

*Rationale:* FlexRay Controllers have to be serviced synchronously to the FlexRay

limited time interval) than this PDU can be transmitted via FlexRay.

A higher BSW module might use a FIFO to queue PDUs to be transmitted, but might forward the transmission request to the FlexRay Interface faster (within a

*Rationale:*

*Supporting Material:*

c

d

c

d

**request**

*Use Case:*

*Supporting Material:*

**possible**

*Description:*

*Dependencies:* –

–

*Use Case:* – *Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01640](#page-86-5)

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01320](#page-85-8)

by a flashing process.

communication schedule.

should be cancelled by this API.

4

<span id="page-30-0"></span>**[SRS\_Fr\_15060] FlexRay Network Management Scheduling Timing Window Re-**

The timing window to schedule the NM task when using the Static segment NM

• The NM Task could be scheduled anywhere in the Communication Cycle. • The NM Task could be scheduled anywhere in the Static segment of the

1. Network Management need not run every FlexRay communication cycle

2. Less stringent constraints on scheduling Network Management main

*Description:* The NM Vector feature provided by the FlexRay Communication Controller shall

31 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

*Rationale:* The NM Vector can be used by the FlexRay Network Management

Vector hardware service is too constrained and a timing window relief is desired. Particularly, there is a dependence between when a NM task can be scheduled and when the NM message in transmitted in a slot in the same cycle. A timing window relief could aim at the following two windows:

*Use Case:* –

**lief shall be available**

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

d

c

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

–

c

d

*Dependencies:* [\[SRS\\_Fr\\_05058\]](#page-49-0), [\[SRS\\_Fr\\_05034\]](#page-32-0)

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01320](#page-85-8)

Communication Cycle.

<span id="page-30-1"></span>**[SRS\_Fr\_05061] NM Vector feature shall be supported**

*Use Case:* Shutting down a FlexRay cluster synchronously

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01448](#page-85-9)

be supported

–

saving processing time and resources.

function and transmission slots.

–

<span id="page-31-1"></span>**[SRS\_Fr\_05096] Communication controllers shall be assigned to FlexRay Driver.**

*Rationale:* This information has to be available to the FlexRay Interface in order to invoke the correct Driver for a given FlexRay Controller on an ECU.

*Description:* The FlexRay Interface shall provide a software interface to initialize the local

32 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

transferred data from the FlexRay Controller.

memory space used to store the PDU data and their corresponding properties.

Usually, variables (e.g. pointers) have to be initialized before they are being

The initialization of the local memory space is necessary to store the

*Dependencies:* [\[SRS\\_Fr\\_05056\]](#page-80-2) Configuration of the FlexRay Interface at System

<span id="page-31-0"></span>**[SRS\_Fr\_05013] The local Memory Space shall be initialized**

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01616](#page-86-1)

used during runtime.

Configuration Time

The configuration of the FlexRay Interface shall specify which FlexRay Communication Controller is to be served by which FlexRay Driver. Thus a mapping between used FlexRay Drivers and available FlexRay Controllers is made though the interface configuration at system configuration time.

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

–

d

c

d

c

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

–

*Description:*

*Supporting Material:*

*Use Case:* –

**4.2.1.1.2 Initialization**

<span id="page-32-1"></span>**[SRS\_Fr\_05031] A FlexRay CC shall be initialized and configured** *Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01616,](#page-86-1) [RS\\_BRF\\_01136](#page-85-10)

*Dependencies:* [\[SRS\\_Fr\\_05116\]](#page-50-0), [\[SRS\\_Fr\\_05011\]](#page-50-1), [\[SRS\\_Fr\\_05012\]](#page-51-0)

The FlexRay Interface shall provide a software interface to initialize and configure a specific FlexRay CC. Thereby, the transmit/receive buffers and the

low level parameters of the FlexRay CC shall be configured.

<span id="page-32-0"></span>**[SRS\_Fr\_05034] The configuration data shall be modifiable by a Flashing Pro-**

time shall be modifiable by a flashing process.

not during run-time (i.e. while the car is being driven).

33 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

FlexRay Interface's local memory space.

altered parameters need to be modified.

*Rationale:* Re-flashing of a changed communication schedule.

*Dependencies:* [\[SRS\\_Fr\\_05060\]](#page-29-0), [\[SRS\\_Fr\\_05012\]](#page-51-0), [\[SRS\\_Fr\\_05013\]](#page-31-0)

All configuration data of the FlexRay Interface defined at system configuration

These modifiable configuration data encompass (amongst other configuration items) the scheduling of the copy operation into/from the FlexRay CCs' transmit/receive buffers as well as the configuration of those buffers and the

The modification shall be carried out in a specific mode (e.g. in the garage) and

If e.g. the only modification in a configuration is the Frame-ID of a specific PDU (i.e. the FlexRay Frame in which this PDU is being sent), this shall not automatically implicate a valid compilation of the complete ECU code! Only the

d

c

d

**cess**

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

*Rationale:* –

*Use Case:* Initial configuration.

–

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

–

<span id="page-33-0"></span>**[SRS\_Fr\_05042] The FlexRay Interface shall allow switching from one configura-**

mode, if supported by this FlexRay CC.

for Slot Multiplexing set forth in [FR\_PROT\_SPEC].

configurations this FlexRay Interface supports.

Specific flash mode for the gateway:

The FlexRay Interface shall allow switching from one configuration of a specific FlexRay Communication Controller's transmit/receive buffers and the local memory space to another one, both stored in the ECU's memory space. This switching shall be possible during runtime, i.e. while the CC is in normal active

It shall be ensured that none of the selectable configurations violate the rules

The switching of the configuration includes a reconfiguration of the FlexRay Communication Controller's transmit/receive buffers. Therefore the following

transmit/receive buffer shall be used maximally once per Cycle. This limits the reconfiguration possibilities and thus restricts the number of transmittable

(sent and received) Frames per dynamic segment to the accumulated number (over all CCs on one ECU) of transmit/receive buffers connected to

The FlexRay Interface shall support at least 4 different configurations. The actual number of configurations stored in the ECU's memory space shall be defined at system configuration time and shall be less or equal to the number of

For safety reasons it shall be possible to completely deactivate this feature pre

For safety reason such a switching operation shall not be carried out while the

• In order to increase the throughput of the gateway, and thus speed up the flashing process, transmit/receive buffers normally used for application data

transmission could temporarily be used for the flashing process.

car is being driven, but only in the garage in a specific mode.

34 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

• In the dynamic segment any FlexRay Communication Controller's

**tion to another one in Normal Active Mode**

restrictions apply:

one Cluster.

compile time.

*Dependencies:* [\[SRS\\_Fr\\_05012\]](#page-51-0), [\[SRS\\_Fr\\_05013\]](#page-31-0)

–

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

d

*Description:*

*Rationale:* –

*Use Case:*

*Supporting Material:*

c

**4.2.1.1.3 Start-up Operation**

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01136](#page-85-10)

FlexRay CC.

*Dependencies:* [\[SRS\\_Fr\\_05109\]](#page-51-1), [\[SRS\\_Fr\\_05031\]](#page-32-1)

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01104](#page-85-11)

*Rationale:* Enable waking up a FlexRay Cluster.

[FR\_PROT\_SPEC]

–

**a wake-up pattern on a channel or CC**

**up a specific FlexRay CC**

*Use Case:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Use Case:* –

*Dependencies:* [\[SRS\\_Fr\\_05117\]](#page-52-0)

d

c

d

<span id="page-34-0"></span>**[SRS\_Fr\_05015] The FlexRay Interface shall provide a software interface to start-**

*Description:* The FlexRay Interface shall provide a software interface to start-up a specific

<span id="page-34-1"></span>**[SRS\_Fr\_05018] The FlexRay Interface shall provide a software interface to send**

The FlexRay Interface shall provide a software interface to send a wake-up

The FlexRay Specification allows only a wake-up on one Channel at a time. However, the FlexRay Interface shall support the sending of a wake-up pattern

The FlexRay Interface shall observe the restrictions set forth in the FlexRay Protocol Specification concerning reception of a wake-up pattern or a Frame

pattern on a specific FlexRay Channel of a specific FlexRay CC.

on any one of the two FlexRay Channels.

header during own wake-up pattern sending attempts.

35 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

*Rationale:* Start-up of a specific FlexRay Controller after proper configuration.

<span id="page-35-2"></span>**[SRS\_Fr\_05158] The wake-up reason of a specific FlexRay Transceiver device**

*Description:* The FlexRay Interface shall provide a software interface to get the wake-up reason of a specific FlexRay Transceiver device.

<span id="page-35-1"></span>**[SRS\_Fr\_05159] The FlexRay Interface shall provide a software interface to en-**

*Description:* The FlexRay Interface shall provide a software interface to enable the wake-up indication of a specific FlexRay Transceiver device.

<span id="page-35-0"></span>**[SRS\_Fr\_05160] The FlexRay Interface shall provide a software interface to dis-**

*Description:* The FlexRay Interface shall provide a software interface to disable the wake-up indication of a specific FlexRay Transceiver device.

36 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

*Rationale:* Provide EcuM with a possibility to find out the wake-up reason.

**able the wake-up indication of a specific FlexRay Transceiver device**

*Rationale:* EcuM might be interested in a wake-up event via FlexRay.

*Dependencies:* [\[SRS\\_Fr\\_05160\]](#page-35-0) Disable FlexRay Transceiver Wake-up Indication

**able the wake-up indication of a specific FlexRay Transceiver device.**

*Rationale:* EcuM might not be interested in a wake-up event via FlexRay.

*Dependencies:* [\[SRS\\_Fr\\_05159\]](#page-35-1) Enable FlexRay Transceiver Wake-up Indication

*Dependencies:* [\[SRS\\_Fr\\_05144\]](#page-73-0) Get FlexRay Transceiver Wake-up Reason

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01104](#page-85-11)

[FR\_EPL\_SPEC]

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01104](#page-85-11)

[FR\_EPL\_SPEC]

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01104](#page-85-11)

[FR\_EPL\_SPEC]

**shall be available**

*Use Case:* –

*Use Case:* –

*Use Case:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

d

c

d

c

d

c

<span id="page-36-1"></span>**[SRS\_Fr\_05161] Pending Wake-up Events of a Transceiver shall be cleared if**

*Description:* The FlexRay Interface shall provide a software interface to clear all pending wake-up events of a specific FlexRay Transceiver device. *Rationale:* EcuM needs to reset the wake-up events of FlexRay Transceiver devices.

> The FlexRay Interface shall provide a software interface to get the CC POC status of a specific FlexRay CC. All information contained in the vPOC structure as defined in chapter "2.2.1.3 POC status" of the [FR\_PROT\_SPEC] shall be

*Rationale:* Software modules like Mode Manager, Network Management, or DCM might be

37 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

interested in the FlexRay CC POC status.

*Dependencies:* [\[SRS\\_Fr\\_05120\]](#page-52-1) Get FlexRay CC POC Status

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01104](#page-85-11)

*Use Case:* Wake-Up via FlexRay Communications Bus

This section includes all the FlexRay-specific requirements.

<span id="page-36-0"></span>**[SRS\_Fr\_05022] FlexRay CC POC Status shall be available**

[FR\_EPL\_SPEC]

**4.2.1.1.4 FlexRay Specific Information**

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

returned.

–

**necessary**

*Dependencies:* –

*Supporting Material:*

d

c

d

c

*Description:*

*Supporting Material:*

*Use Case:* –

<span id="page-37-1"></span>**[SRS\_Fr\_05039] The Operation Mode of a FlexRay Transceiver shall be set**

mode of a specific FlexRay Transceiver device.

The FlexRay Interface shall provide a software interface to set the operation

According to [FR\_EPL\_SPEC], at least these operation modes shall be

*Rationale:* Provide ComM with a possibility to set the operation mode of a specific FlexRay

<span id="page-37-0"></span>**[SRS\_Fr\_05157] The Operation Mode of a FlexRay Transceiver shall be available**

*Rationale:* Provide FlexRay StateManager with a possibility to get the operation mode of a

38 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

mode of a specific FlexRay Transceiver device.

The FlexRay Interface shall provide a software interface to get the operation

According to [FR\_EPL\_SPEC], at least these operation modes shall be

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01016](#page-85-12)

• BD\_Receive\_only

Transceiver device.

supported: • BD\_Normal • BD\_Standby

• BD\_Sleep

*Dependencies:* [\[SRS\\_Fr\\_05166\]](#page-72-0), [\[SRS\\_Fr\\_05157\]](#page-37-0)

[FR\_EPL\_SPEC]

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01016](#page-85-12)

• BD\_Receive\_only

specific FlexRay Transceiver device.

supported: • BD\_Normal • BD\_Standby

• BD\_Sleep

*Dependencies:* [\[SRS\\_Fr\\_05167\]](#page-73-1), [\[SRS\\_Fr\\_05039\]](#page-37-1)

[FR\_EPL\_SPEC]

d

*Description:*

*Use Case:* –

*Supporting Material:*

*Description:*

*Use Case:* –

*Supporting Material:*

c

c

d

<span id="page-38-0"></span>**[SRS\_Fr\_05174] The FlexRay Interface shall provide services to handle interrupts**

The FlexRay Interface shall provide services to handle interrupts of a FlexRay Communication Controller. At least the following functionality shall be provided:

The FlexRay Interface might use an alarm (absolute timer interrupt) of a FlexRay Communication Controller to run synchronously to the FlexRay global

<span id="page-38-1"></span>**[SRS\_Fr\_05170] PDUs received via the FlexRay communication system shall be**

The FlexRay Interface shall retrieve PDUs received via the FlexRay communication system and indicate the reception to the appropriate higher-layer BSW module, allowing this module to retrieve the PDU data.

reception of each PDU to the appropriate higher BSW module.

5

39 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

Depending on static/dynamic configuration of the FlexRay Interface, it might be possible that one FlexRay Frame contains more than one PDU. In this case, the FlexRay Interface shall disassemble the FlexRay Frame and indicate the

If the use of PDU-based update/valid information has been configured for a FlexRay Frame, the reception indication shall consider this information.

As explained in the valid requirement, the FlexRay Interface API shall be PDU-based. The access via the PDU is the only possibility to access the

**of a FlexRay Communication Controller.**

• get interrupt source • service interrupt • enable interrupt • disable interrupt

• acknowledge interrupt.

*Dependencies:* [\[SRS\\_Fr\\_05125\]](#page-55-0) Interrupt Handling

FlexRay data.

–

**4.2.1.1.5 Normal Operation**

time. This interrupt has to be serviced.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01560,](#page-86-2) [RS\\_BRF\\_01584](#page-86-6)

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

d

*Description:*

*Rationale:*

*Supporting Material:*

**retrieved**

*Description:*

*Rationale:*

d

c

*Use Case:* –

4

<span id="page-39-0"></span>**[SRS\_Fr\_05027] A PDU shall be transmitted via the FlexRay communication sys-**

The FlexRay Interface shall provide a software interface to transmit a PDU via

Depending on static configuration of the FlexRay Interface, it might be possible that one FlexRay Frame contains more than one PDU. In this case, the FlexRay Interface shall assemble the FlexRay Frame of the corresponding PDUs before

If the use of PDU-based update/valid information has been configured for a FlexRay Frame, the FlexRay Interface shall correctly generate this information.

As explained in the valid requirement the FlexRay Interface API shall be PDU-based. The access via the PDU is the only possibility to access the

The FlexRay Interface shall be configurable to provide the appropriate higher-layer BSW module with a transmit confirmation for a PDU this BSW module has requested to be sent. At system configuration time it shall be configurable per PDU whether a transmit confirmation shall be provided.

Therefore, the application needs information whether a PDU has been sent.

*Use Case:* An application needs to receive information from the FlexRay network.

*Dependencies:* [\[SRS\\_Fr\\_05004\]](#page-26-1), [\[SRS\\_Fr\\_05010\]](#page-27-0), [\[SRS\\_Fr\\_05126\]](#page-27-1)

the FlexRay communication system

*Use Case:* An applications needs to send information over the FlexRay network.

*Rationale:* In the dynamic segment, the transmission of a Frame is not guaranteed.

5

40 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01560](#page-86-2)

the Frame is transmitted.

*Dependencies:* [\[SRS\\_Fr\\_05004\]](#page-26-1), [\[SRS\\_Fr\\_05010\]](#page-27-0), [\[SRS\\_Fr\\_05126\]](#page-27-1)

<span id="page-39-1"></span>**[SRS\_Fr\_05171] A PDU Transmit Confirmation shall be provided**

FlexRay data.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01560](#page-86-2)

*Dependencies:* [\[SRS\\_Fr\\_05004\]](#page-26-1) PDU-Based API

–

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:* –

c

d

c

**tem**

d

–

4

<span id="page-40-0"></span>**[SRS\_Fr\_05016] A FlexRay CC Communication shall be aborted when wanted**

The FlexRay Interface shall provide a software interface to immediately abort the communication of a specific FlexRay CC by setting this FlexRay CC into the

"HALT" state. Thus, the FlexRay CC will stop participating in the communication and lose synchronicity with the FlexRay global time.

<span id="page-40-1"></span>**[SRS\_Fr\_05063] A FlexRay CC Communication shall be halted when wanted**

The FlexRay Interface shall provide a software interface to halt the communication of a specific FlexRay CC at the end of the current

41 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

Communication Cycle by setting this FlexRay CC into the "HALT" state at the end of the current Communication Cycle. Thus, the FlexRay CC will stop participating in the communication and lose synchronicity with the FlexRay

*Supporting Material:*

c

d

c

d

c

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

*Rationale:* –

–

**4.2.1.1.6 Shutdown Operation**

*Use Case:* Error confinement

–

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01696](#page-86-7)

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01696](#page-86-7)

global time.

*Dependencies:* [\[SRS\\_Fr\\_05115\]](#page-56-0), [\[SRS\\_Fr\\_05016\]](#page-40-0)

[FR\_PROT\_SPEC]

*Use Case:* Error confinement

*Dependencies:* [\[SRS\\_Fr\\_05114\]](#page-55-1) Abortion of FlexRay CC Communication

**4.2.1.1.7 Fault Operation**

d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c

d

c

*Dependencies:* –

<span id="page-41-0"></span>**[SRS\_Fr\_05175] The Error Informations shall be provided**

aggregated channel status:

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_02168](#page-87-0)

is activated.

detect.

–

error information in transmitted frames.

The FlexRay Interface shall provide the DEM with error-related information using the aggregated channel status that is only known to the FlexRay

The following error-related information shall be derived using the using the

The FlexRay Interface shall call API of [BSW05207] periodically that detects

Pre-compile configuration parameter shall determine whether this functionality

*Rationale:* Some error-related information is only known to the FlexRay Interface.

• SyntaxError: Flag that reports a syntax error within a slot. • ContentError: Flag that reports a content error within a slot.

<span id="page-41-1"></span>**[SRS\_Fr\_05200] The Error Information in Transmitted Frame shall be available**

*Rationale:* The FlexRay modules should provide information that only the modules can

42 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

*Use Case:* Applications can use this information as an indicator of network quality.

• TxConflict: Flag that reports a transmission conflict within a slot. • Bviolation: Flag that reports a boundary violation within a slot.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_02168](#page-87-0)

Interface.

–

<span id="page-42-0"></span>**[SRS\_Fr\_05201] The Error Information in Received Frame shall be available**

*Rationale:* The FlexRay modules should provide information that only the modules can

*Use Case:* Applications can be implemented with an indirect-NM functionality when the

*Rationale:* The FlexRay modules should provide information that only the modules can

*Use Case:* Application can use this information as an indicator of network quality.

<span id="page-42-2"></span>**[SRS\_Fr\_05203] The Error Information in Bus Driver shall be available**

error information mentioned above is provided.

The FlexRay Interface shall call API of [BSW05208] periodically that detects

Pre-compile configuration parameter shall determine whether this functionality

The FlexRay Interface shall call API of [BSW05209] periodically that detects

Pre-compile configuration parameter shall determine whether this functionality

The FlexRay Interface shall call API of [BSW05212] periodically that detects

Pre-compile configuration parameter shall determine whether this functionality

5

43 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_02168](#page-87-0)

is activated.

detect.

–

error information in received frames.

<span id="page-42-1"></span>**[SRS\_Fr\_05202] The Error Information in NIT shall be available**

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_02168](#page-87-0)

error information in NIT.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_02168](#page-87-0)

error information in BD.

is activated.

is activated.

detect.

–

d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

c

d

c

d

*Dependencies:* –

4

*Rationale:* The FlexRay modules should provide information that only the modules can

*Use Case:* Applications could take actions to recover the failure cause like resetting the modules when they receive this error information.

<span id="page-43-0"></span>**[SRS\_Fr\_05204] A Checking Function of L-PDU Length shall be customizabled**

mode in checking function of L-PDU length.

In the FlexRay Interface, pre-compile configuration parameter shall define a

In a loose mode, L-PDU with expected length or longer length than expected

• Longer L-PDU should be rejected because such an L-PDU would likely be an illegal one that has been mistakenly transmitted from other nodes. • Longer L-PDU should be accepted. This mode is necessary when a user assumes that the length of L-PDU will be expanded in the future version of

To satisfy these use-cases, there should be two modes in the functionality's

44 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

In a strict mode, only L-PDU with expected length should be accepted.

When using a dynamic segment, receivers would likely get L-PDUs with unexpected length. There are two requirements like follows on the behavior for

detect.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_02168](#page-87-0)

should be accepted.

ECU's software.

such a case.

behavior. *Use Case:* (See the description in Rationale)

–

–

*Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:* –

*Supporting Material:*

c

c

d

<span id="page-44-0"></span>**4.2.1.2 FlexRay Driver**

**vided**

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

d

c

*Dependencies:* –

d

**4.2.1.2.1 Valid Requirements**

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

–

**four FlexRay CCs of the same type** *Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

ECU.

–

*Use Case:* An ECU connected to two FlexRay Clusters.

*Dependencies:* [\[SRS\\_Fr\\_05007\]](#page-28-0), [\[SRS\\_Fr\\_05097\]](#page-28-1)

layer (FlexRay Interface).

hardware-independent.

one FlexRay Interface.

<span id="page-44-2"></span>**[SRS\_Fr\_05064] Abstraction of FlexRay CC-specific Implementation shall be pro-**

The FlexRay Driver shall provide an abstraction from the FlexRay CC-specific implementation as well as a generic FlexRay Driver API to the upper software

All FlexRay Drivers should provide the same API semantics/signature.

features (e.g. optional features) of the CC. They need to be

*Use Case:* Several (different) FlexRay CCs (e.g. from different manufacturers) handled by

<span id="page-44-1"></span>**[SRS\_Fr\_05065] The FlexRay Driver shall be able to communicate with at least**

to the number of CCs this FlexRay Driver supports.

*Rationale:* Future network topologies might demand more than one FlexRay CC on one

45 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

Upper layers should not depend on the concrete implementation of specific

The FlexRay Driver shall be able to communicate with at least four FlexRay CCs of the same type. The actual number of CCs operated by one FlexRay Driver shall be defined at system configuration time and shall be less or equal

<span id="page-45-0"></span>**[SRS\_Fr\_05005] The CC Hardware FIFO Mechanism shall be supported**

The FlexRay Driver shall support the CC hardware FIFO mechanism, if

to reduce its cost. Then the high number of different Slot-IDs - with slow communication requirements - in the dynamic segment requires a FIFO on the

*Use Case:* The hardware FIFO could be configured for the dynamic segment and / or the static segment of the FlexRay Communication Cycle.

<span id="page-45-1"></span>**[SRS\_Fr\_15006] Hardware Message ID Filter Mechanism according to the**

ID within the dynamic segment shall be supported

Hardware filtering mechanism provided by the FlexRay Communication Controller that can be used for selecting receive buffers based on a message

• Avoidance of unnecessary receive indications to upper layers

46 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

• FlexRay Protocol Specification 2.1 • FlexRay Protocol Specification 3.0

**FlexRay Protocol Specification 3.0 shall be supported**

• Dynamic bandwidth allocation

FlexRay Protocol Specification 3.0

*Use Case:* Optimized usage of FlexRay Transport Protocol

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01760](#page-87-1)

supported by the FlexRay CC, and abstract its usage because this mechanism

In the future, a FlexRay CC could have a low number of transmit/receive buffers

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

is optional.

reception side.

d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c

d

c

*Dependencies:* –

<span id="page-46-0"></span>**[SRS\_Fr\_15007] Time Triggered Master mode provided by FlexRay 3.0 Commu-**

FlexRay 3.0 Communication Controller. I. e. support of:

*Rationale:* Setup up a network with two or more time synchronized clusters (e.g. a

• TT-L Time Triggered Local Master Sync

• TT-E Time Triggered External Sync

FlexRay Protocol Specification 3.0

<span id="page-46-1"></span>**[SRS\_Fr\_05008] FlexRay 2.1 and 3.0 Hardware shall be supported**

*Description:* FlexRay 2.1 and 3.0 Communication Controllers and Transceivers shall be

*Rationale:* Valid FlexRay Hardware feature Support is required by several OEMs

*Use Case:* [\[SRS\\_Fr\\_05005\]](#page-45-0), [\[SRS\\_Fr\\_15006\]](#page-45-1), [\[SRS\\_Fr\\_15007\]](#page-46-0)

• FlexRay Protocol Specification 3.0 • FlexRay Electrical Physical Layer 3.0

• FlexRay Protocol Specification 2.1 Rev. A • FlexRay Electrical Physical Layer 2.1 Rev. A

47 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

increased robustness

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01760](#page-87-1)

supported

It shall be possible to use the Time Triggered Master mode provided by

It is also possible to set up a TT-L/TT-E cluster with more than one master for

Backbone is the timing source for multiple clusters, cascaded clusters)

**nication Controller shall be available** *Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

*Use Case:* Several Topologies

d

*Description:*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

c

d

c

<span id="page-47-2"></span>**[SRS\_Fr\_15009] Dynamic LPdu payload length shall be supported**

used by the AUTOSAR Communication

AUTOSAR FlexRay Transport Protocol

*Description:* It shall be possible to transmit and receive dynamic LPdu payload length in the dynamic segment of a FlexRay Communication Cycle. *Rationale:* This feature is required by the FlexRay Transport Protocol and can also be

<span id="page-47-0"></span>**[SRS\_Fr\_05024] The software interface of the Driver shall be independent of the**

*Rationale:* The FlexRay transmit/receive buffer configuration and properties shall not have

any influence on the upper-layer software.

an L-SDU-based data handling to all upper layers.

5

48 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

The software interface of the FlexRay Driver shall be independent of the FlexRay CC transmit/receive buffers' configuration (transmit, receive, filtering

The FlexRay Driver shall provide an L-SDU-based data handling to all upper layers. Based on the unique L-SDU identifier (this is NOT the Frame-ID according to [FR\_PROT\_SPEC]) and according to rules defined at system configuration time, the FlexRay Interface assembles L-SDU for sending or extracts them for reception, resp. Therefore, the FlexRay Driver shall provide

*Use Case:* Usage of ISO FlexRay Transport Protocol and Support of dynamic Signal

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01760](#page-87-1)

Length sent by a SW-C

...) and their access.

<span id="page-47-1"></span>**[SRS\_Fr\_05066] L-SDU-Based API shall be available**

d

c

d

c

d

*Dependencies:* –

**CC buffers' configuration**

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

–

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Use Case:* – *Dependencies:* –

4 *Rationale:* Payload contained in L-SDU is usually transferred into/out of a FlexRay Cell via transmit/receive buffers allocated in the FlexRay Controller.

<span id="page-48-0"></span>**[SRS\_Fr\_05205] The FlexRay Driver shall provide an API that cancels transmit**

*Description:* The FlexRay Driver shall provide an API that cancels transmit request.

*Rationale:* Cancellation API is a functionality to remove transmit request from CC's buffer.

<span id="page-48-1"></span>**[SRS\_Fr\_05206] FlexRay Driver shall provide a method that reinitializes CC's**

*Description:* FlexRay Driver shall provide a method that reinitializes CC's functionality *Rationale:* When trouble occurs in the hardware level, it's likely to fix the cause by

*Use Case:* This function shall be executed when so many errors are detected in FlexRay

49 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

When transmission of L-PDU is suspended due to the congested condition in dynamic segment and its containing data becomes outdated, such a request

*Use Case:* – *Dependencies:* –

–

–

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01640](#page-86-5)

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01760](#page-87-1)

resetting the hardware.

modules.

–

should be cancelled by this API.

*Supporting Material:*

c

d

c

d

c

**request**

*Use Case:*

*Supporting Material:*

**functionality**

*Dependencies:* –

*Supporting Material:*

*Dependencies:* –

**4.2.1.2.2 Configuration**

**tem configuration time.**

d

c

d

c

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* –

*Use Case:* –

–

–

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01528](#page-86-8)

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01528](#page-86-8)

configuration time.

<span id="page-49-0"></span>**[SRS\_Fr\_05058] The configuration of the FlexRay Driver shall be defined at sys-**

*Description:* The configuration of the FlexRay Driver shall be defined at system configuration time, i.e. before the execution of the FlexRay Driver code.

<span id="page-49-1"></span>**[SRS\_Fr\_05059] The Driver shall be configure the CC's transmit/receive buffers**

*Rationale:* The FlexRay CC's transmit/receive buffers need to be configured before the

*Dependencies:* [\[SRS\\_Fr\\_05058\]](#page-49-0) Configuration of FlexRay Driver at System Configuration Time

50 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

FlexRay CC can be used for communication.

packaging of PDUs into FlexRay Frames.

*Dependencies:* [\[SRS\\_Fr\\_05034\]](#page-32-0) Configuration Modifiable by a Flashing Process

The purpose of the FlexRay Driver is to carry out data processing that has been configured at system configuration time, i.e. before the execution of the FlexRay Driver code. It shall not decide or calculate during runtime any communication parameters like the assignment of Slots to ECU or the

The FlexRay Driver shall configure the FlexRay CC's transmit/receive buffers according to the configuration of the FlexRay Driver defined at system

**4.2.1.2.3 Initialization**

d

c

d

c

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:* –

*Use Case:* Initial configuration.

–

CC-specific.

–

<span id="page-50-0"></span>**[SRS\_Fr\_05116] Initialization of FlexRay CC shall be available**

*Dependencies:* [\[SRS\\_Fr\\_05031\]](#page-32-1), [\[SRS\\_Fr\\_05011\]](#page-50-1), [\[SRS\\_Fr\\_05012\]](#page-51-0)

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01136,](#page-85-10) [RS\\_BRF\\_01616](#page-86-1)

*Use Case:* Initialization of the FlexRay communication system.

*Dependencies:* [\[SRS\\_Fr\\_05116\]](#page-50-0) Initialization of FlexRay CC

parameters of the FlexRay CC shall be configured.

<span id="page-50-1"></span>**[SRS\_Fr\_05011] Initialization of the Low-Level Parameters shall be available**

The FlexRay Driver shall provide a software interface to initialize and configure a specific FlexRay CC. Thereby, the transmit/receive buffers and the low level

The FlexRay Driver shall provide a software interface to initialize the FlexRay low-level parameters. The low-level parameters cover all the configurable parameters defined in the [FR\_PROT\_SPEC] and also the FlexRay CC-specific

The initialization of the low-level parameters is necessary to communicate on the bus with a FlexRay Controller. The set of CC parameters is FlexRay

parameters or CC-specific services (e.g. concerning interrupts).

51 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01136](#page-85-10)

<span id="page-51-0"></span>**[SRS\_Fr\_05012] Initialization of the FlexRay CC Transmit/Receive Buffers shall**

<span id="page-51-1"></span>**[SRS\_Fr\_05109] The FlexRay Driver shall provide a software interface to start-up**

*Description:* The FlexRay Driver shall provide a software interface to start-up a specific

52 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

*Rationale:* Start-up of a specific FlexRay Controller after proper configuration.

*Dependencies:* [\[SRS\\_Fr\\_05015\]](#page-34-0), [\[SRS\\_Fr\\_05114\]](#page-55-1), [\[SRS\\_Fr\\_05115\]](#page-56-0)

transmit/receive buffers of a specific FlexRay CC with a default configuration.

The initialization of the transmit/receive buffers is necessary to transfer data with a FlexRay Controller. The configuration of the transmit/receive buffers and

*Description:* The FlexRay Driver shall provide a software interface to initialize the

filtering mechanisms is FlexRay CC-specific.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01136](#page-85-10)

*Dependencies:* [\[SRS\\_Fr\\_05116\]](#page-50-0) Initialization of FlexRay CC

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01096](#page-85-13)

FlexRay CC.

–

**be available**

*Rationale:*

*Supporting Material:*

*Use Case:* –

–

**4.2.1.2.4 Start-up Operation**

**a specific FlexRay CC**

*Use Case:* –

*Supporting Material:*

d

c

d

c

<span id="page-52-0"></span>**[SRS\_Fr\_05117] A Wake-Up Pattern shall be sent on a specific channel of a CC**

The FlexRay Driver shall provide a software interface to send a wake-up

The FlexRay Specification allows only a wake-up on one Channel at a time. However, the FlexRay Driver shall support the sending of a wake-up pattern on

The FlexRay Driver shall observe the restrictions set forth in the FlexRay Protocol Specification concerning reception of a wake-up pattern or a Frame

pattern on a specific FlexRay Channel of a specific FlexRay CC.

header during own wake-up pattern sending attempts.

This section includes all the FlexRay-specific status information needed by the upper-

*Rationale:* Software modules like Mode Manager, Network Management, or DCM might be

53 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

interested in the FlexRay CC POC status.

The FlexRay Driver shall provide a software interface to get the CC POC status of a specific FlexRay CC. All information contained in the vPOC structure as defined in chapter "2.2.1.3 POC status" of the [FR\_PROT\_SPEC] shall be

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01104](#page-85-11)

*Rationale:* Enable waking up a FlexRay Cluster.

[FR\_PROT\_SPEC]

layer Software e.g. synchronization information, etc...

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01448](#page-85-9)

*Dependencies:* [\[SRS\\_Fr\\_05022\]](#page-36-0) Get FlexRay CC POC Status

<span id="page-52-1"></span>**[SRS\_Fr\_05120] FlexRay CC POC Status shall be provided**

**4.2.1.2.5 FlexRay Specific Information**

returned.

–

*Dependencies:* [\[SRS\\_Fr\\_05018\]](#page-34-1) Sending of a Wake-Up Pattern

any one of the two FlexRay Channels.

d

*Description:*

*Supporting Material:*

c

d

c

*Description:*

*Supporting Material:*

*Use Case:* –

*Use Case:* –

<span id="page-53-0"></span>**[SRS\_Fr\_05121] FlexRay CC Sync State shall be provided**

state of a specific FlexRay CC.

supported by the FlexRay CC.

FlexRay CC into configuration mode).

FlexRay CC is crucial

*Description:* The FlexRay Driver shall provide a software interface to get the sync state

<span id="page-53-1"></span>**[SRS\_Fr\_05106] The Buffer of a specific CC in Normal Active Mode shall be**

The FlexRay Driver shall be able to reconfigure a specific transmit/receive buffer of a specific FlexRay Communication Controller in normal active mode, if

The reconfiguration of a transmit/receive buffer of a FlexRay CC in normal active mode allows providing to the FlexRay Interface a higher number of (virtual) transmit/receive buffers than this FlexRay CC actually has. The configuration tool of the FlexRay Driver shall schedule these

reconfiguration actions whenever it is necessary before/after the FlexRay

The reconfiguration of a transmit/receive buffer of a FlexRay CC in normal active mode means that the same buffer is being used for different buffer configurations (i.e. Frame-ID and filter configuration, transmitting/sending, Channel A/B) without leaving normal active mode (i.e. without setting the

In the dynamic segment, each transmit/receive buffer of a FlexRay CC shall be used maximally once per Cycle. This limits the reconfiguration possibilities and 5

Interface accesses a transmit/receive buffer of a FlexRay CC.

5

54 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

("controller synchronous"/"controller asynchronous") of a specific FlexRay CC.

In order to be able to communicate via FlexRay, it is crucial that the FlexRay CC be synchronous to the FlexRay Cluster's global time. Software modules like Mode Manager, Network Management, or DCM might be interested in the sync

A distributed control might only be started once the communication via the FlexRay bus in possible. Therefore, knowledge about the sync state of the

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01448](#page-85-9)

d

*Rationale:*

*Use Case:*

*Supporting Material:*

**reconfigurable**

*Description:*

c

d

*Dependencies:* –

–

**4.2.1.2.6 Normal Operation**

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

4

transmit/receive buffers connected to one Cluster.

requirements in the dynamic segment. Non-safety-critical use, in gateways, etc. Another example (in the static segment):

<span id="page-54-0"></span>**[SRS\_Fr\_15106] A CC Buffer reconfiguration shall be possible at runtime**

compile time.

Driver.

–

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01152](#page-85-14)

• Identifier of the CC Buffer

• Cycle Counter Repetition

• FlexRay Slot Number • Cycle Counter Offset

• FlexRay Channel

• FlexRay Header CRC

• Direction: Transmission or Reception

• Payload Length of FlexRay Frame

*Rationale:* Dynamic bandwidth assignment to the XCP slaves by the XCP master.

5

55 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

c

d

*Dependencies:* –

4 thus restricts the number of transmittable (sent and received) Frames per dynamic segment to the accumulated number (over all CCs on one ECU) of

For safety reasons it shall be possible to completely deactivate this feature pre

The number of transmit/receive buffers affects the HW cost, therefore, the supplier offers low-cost controllers with a small number of transmit/receive buffers. And by using only dedicate transmit/receive buffer configurations, each

reconfiguration during normal active mode shall be supported by the FlexRay

For example, this can be used to send many PDUs with slow communication

PDU with a period of 1.25ms in a 2.5 ms Cycle length scheduled in the Static Slot 5 and 45. The same buffer should be use to send (or receive) the Slot with the Frame-ID 5 and 45 with the buffer reconfiguration in normal active mode.

It shall be possible to perform a CC Buffer reconfiguration at runtime (i.e. it is

hardware-independent configuration parameters consists of the following items:

not being defined during system configuration time) The set of

small application would need a lot of buffer. Therefore, the buffer

4

*Use Case:* Manipulation of parameters for adjustment purpose (e.g. chassis suspension,

http://www.asam.net/doc\_int/getfile/getfile.php?id=376

<span id="page-55-0"></span>**[SRS\_Fr\_05125] The FlexRay Driver shall provide services to handle interrupts**

*Rationale:* Only the FlexRay Driver has knowledge on how to handle (e.g. enable/disable)

<span id="page-55-1"></span>**[SRS\_Fr\_05114] A FlexRay CC Communication shall be aborted when wanted**

The FlexRay Driver shall provide a software interface to immediately abort of the communication of a specific FlexRay CC by setting this FlexRay CC into the

"HALT" state. Thus, the FlexRay CC will stop participating in the communication and lose synchronicity with the FlexRay global time.

5

56 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

The FlexRay Driver shall provide services to handle interrupts of a FlexRay Communication Controller. At least the following functionality shall be provided:

motor management,..)

• get interrupt source • service interrupt • enable interrupt • disable interrupt

• acknowledge interrupt.

a CC-specific interrupt.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01248](#page-85-15)

*Dependencies:* [\[SRS\\_Fr\\_05174\]](#page-38-0) Interrupt Handling

–

**4.2.1.2.7 Shutdown Operation**

**of a FlexRay Communication Controller.**

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

*Dependencies:* –

*Supporting Material:*

*Description:*

*Use Case:* –

*Supporting Material:*

c

d

*Description:*

c

d

4

<span id="page-56-0"></span>**[SRS\_Fr\_05115] The FlexRay CC Communication shall be halted when wanted**

<span id="page-56-1"></span>**[SRS\_Fr\_05207] An API to Detect Error Information in Transmitted Frame shal be**

in transmitted frames and notifies them to application level.

*Rationale:* The FlexRay modules should provide information that only the modules can

57 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

The FlexRay Driver shall provide a software interface to halt the communication of a specific FlexRay CC at the end of the current Communication Cycle by setting this FlexRay CC into the "HALT" state at the end of the current Communication Cycle. Thus, this FlexRay CC will stop participating in the communication and lose synchronicity with the FlexRay global time.

The FlexRay Driver shall provide an API that detects the following error status

*Dependencies:* [\[SRS\\_Fr\\_05016\]](#page-40-0) Abortion of a FlexRay CC Communication

*Rationale:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

**provided**

*Description:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

*Rationale:* –

*Use Case:* Error confinement

–

c

d

c

d

*Use Case:* Error confinement

–

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01424](#page-85-16)

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_02144](#page-87-2)

• vSS!SyntaxError • vSS!ContentError • vSS!BViolation

detect.

–

*Dependencies:* [\[SRS\\_Fr\\_05063\]](#page-40-1) Halt of a FlexRay CC Communication

<span id="page-57-0"></span>**[SRS\_Fr\_05208] An API to Detect Error Information in Received Frame shall be**

*Rationale:* The FlexRay modules should provide information that only the modules can

<span id="page-57-1"></span>**[SRS\_Fr\_05209] An API to Detect Error Information in NIT shall be provided**

information in NIT and notifies them to application level.

*Rationale:* The FlexRay modules should provide information that only the modules can

58 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

The FlexRay Driver shall provide an API that detects the following error

The FlexRay Driver shall provide an API that detects the following error information in received frames and notifies them to application level.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_02144](#page-87-2)

• vSS!SyntaxError • vSS!ContentError • vSS!BViolation

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_02144](#page-87-2)

• vSS!SyntaxError • vSS!BViolation

detect.

–

detect.

–

**provided**

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c

d

c

*Use Case:* – *Dependencies:* –

d

<span id="page-58-1"></span>**[SRS\_Fr\_05210] Criteria on Validness of Received Frame shall be provided**

*Rationale:* The FlexRay Interface should provide a method to strictly check the error

<span id="page-58-0"></span>**[SRS\_Fr\_05211] Hardware Checking Function on CC shall be available**

*Rationale:* This functionality ensures that the hardware is working as expected.

*Description:* FlexRay Driver shall check whether CC is working properly at its initialization

59 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

phase and notify error to application when illegal status is detected.

The FlexRay Driver shall decide whether the received frame is valid in

The frame would be acknowledged as a valid one if ValidFrame is true.

When the criteria is set to a loose mode, the following state would be checked.

When the criteria is set to a strict mode, the following states would be checked. The frame would be acknowledged as a valid one if ValidFrame is true and all

accordance with a criteria setting in pre-compiled parameters.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_02168](#page-87-0)

• vSS!ValidFrame

• vSS!ValidFrame • vSS!SyntaxError • vSS!ContentError • vSS!BViolation

information in frames.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01720](#page-86-9)

*Use Case:* Improvement of hardware reliability.

–

*Use Case:* This ensures the network reliability.

–

the other error statuses are false.

d

*Description:*

*Dependencies:* –

**4.2.1.2.8 Fault Operation**

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

c

d

c

<span id="page-59-2"></span>**[SRS\_Fr\_05222] The Transceiver Rx-Only Mode via FR State Manager shall be**

shall still be performed during ECU "silent" mode.

without having any collision on the bus.

<span id="page-59-1"></span>**[SRS\_Fr\_05077] Each N-SDU shall have a unique identifier**

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01024](#page-85-6)

usage of the API.

[ISO 15765-2] specification.

protocols. *Use Case:* FlexRay - CAN TP gateway

*Rationale:* It should be possible to switch off the Tx path of an ECU to send in its slots

*Use Case:* Set a faulty ECU to "silent" to have the possibility to simulate the Tx path of the ECU while the connected actuators and sensors are still working.

This mode change should be visible to the Mode Management, but not to the application. The application should still get FullCommunication indicated as if the ECU is able to send frames on the bus. TxConfirmation for send requests

The "silent" mode should persist even when the bus is shut down and woken up again. After a reset the ECU should be able to send frames on the bus again.

The FlexRay Transport Layer shall identify each N-SDU with a unique identifier, so the upper layer can address an N-SDU without any assumption on the addressing mode configuration of the FlexRay Transport Layer. Furthermore, a symbolic name may be assigned for each N-SDU identifier value to simplify

Independence of upper layer with the FlexRay Transport Layer addressing particularities, optimization. The PDU-Router routes all N-SDUs (FlexRay, CAN and LIN) regardless of the addressing mode particularities of the underlying

60 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

**supported**

*Description:*

*Dependencies:* –

*Supporting Material:*

c

d

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

d

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

–

<span id="page-59-0"></span>**4.2.1.3 Transport Layer FlexRay**

**4.2.1.3.1 Configuration**

<span id="page-60-1"></span>**[SRS\_Fr\_05226] Transport Connection Properties "ISO 10681-2"**

N-SDU (i.e. for each connection): • Associated N-PDU identifiers • Size of the associated N-PDU(s)

• Transmit cancellation ON/OFF

• Connection type (1:1 or 1:n)

• Default values for Bandwidth Control Parameters

• Timeout parameters according to ISO 10681-2

*Use Case:* This information can be used at generation time to check the network

<span id="page-60-0"></span>**[SRS\_Fr\_05088] FlexRay Transport Layer's variables shall be initialized**

set all Transport Layer connections in a default state (Idle).

5

61 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

The FlexRay Transport Layer shall implement an interface for initialization in order to initialize all global variables of the FlexRay Transport Layer module and

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01616,](#page-86-1) [RS\\_BRF\\_01136](#page-85-10)

to manage a Transport Layer connection.

*Rationale:* At runtime the FlexRay Transport module must have all the information required

configuration with a FlexRay Transport Layer point of view.

The FlexRay Transport Layer configuration shall be defined at system

configuration time and shall define the following properties individually for each

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01760](#page-87-1)

• Acknowledge type

• Target address • Source address

ISO 10681-2

d

*Description:*

*Dependencies:* –

**4.2.1.3.2 Initialization**

*Rationale:* Basic functionality.

*Supporting Material:*

c

d

*Description:*

*Use Case:* – *Dependencies:* –

4

<span id="page-61-0"></span>**[SRS\_Fr\_05089] The FlexRay Transport Layer services shall not be operational**

*Use Case:* To avoid usage of the module without a complete initialization this could cause

<span id="page-61-1"></span>**[SRS\_Fr\_05090] The FlexRay Transport Layer shall support per connection the**

*Rationale:* In the case of Inter-ECU communication it could be necessary to adapt the

62 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

BandwidthControl parameter to the individual needs of the receiver.

The FlexRay Transport Layer shall support per connection (i.e. per N-SDU) the ISO 10681-2 / ISO 15765-2 service N\_ChangeParameter. Thus, it is possible

the transmission of corrupted Frames.

**ISO 10681-2 / ISO 15765-2 service N\_ChangeParameter**

to adapt the BC to the receiver's needs.

ISO 10681-2 and ISO 15765-2 specifications.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01760](#page-87-1)

Before using the transmission capabilities of the Flex-Ray Transport Layer, it shall be initialized. If this is not the case, the services have to raise an error in

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c

d

c

d

c

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

–

**before initializing the module.**

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

*Rationale:* Basic functionality.

–

**4.2.1.3.3 Normal Operation**

development mode.

<span id="page-62-0"></span>**[SRS\_Fr\_05093] A cancellation service of transmission shal be provided at any**

The FlexRay Transport Layer shall provide to the sender a cancellation service

It shall be configurable at system configuration time whether this feature is

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01640](#page-86-5)

*Rationale:* Cancellation of pending transmission.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01760](#page-87-1)

circumstances.

ISO10681-2specification.

–

of transmission at any point in time

provided by the FlexRay Transport Layer.

*Use Case:* The higher layer can cancel a pending transmission by using this service.

<span id="page-62-1"></span>**[SRS\_Fr\_05095] The FlexRay Transport Layer shall support the dynamic band-**

*Description:* The FlexRay Transport Layer shall support the dynamic bandwidth control

*Rationale:* Adapting the bandwidth control parameters as used in ISO-TP to FlexRay

63 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

mechanism as described in the ISO 10681-2

**time**

*Description:*

*Supporting Material:*

*Dependencies:* –

**width control mechanism**

*Use Case:* – *Dependencies:* –

*Supporting Material:*

d

c

d

c

**4.2.1.3.4 Fault Operation**

d

c

d

c

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

*Use Case:* – *Dependencies:* –

<span id="page-63-0"></span>**4.2.1.4 FlexRay Time Service**

**4.2.1.4.1 Valid Requirements**

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

–

<span id="page-63-2"></span>**[SRS\_Fr\_05033] Tick Conversion shall be provided**

carry out the conversion.

**to apply rate and offset correction terms to a specific Cluster**

*Dependencies:* [\[SRS\\_Fr\\_05156\]](#page-64-0) Controller External Clock Synchronization

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01056](#page-85-3)

connected to this Cluster.

Clusters.

–

*Description:* The FlexRay software modules shall provide a software interface to carry out a

<span id="page-63-1"></span>**[SRS\_Fr\_05053] The FlexRay software modules shall provide a software interface**

*Use Case:* An application may need to maintain the synchronicity between two FlexRay

64 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

conversion between FlexRay macroticks and nanoseconds in both directions.

The upper-layer SW module does not know the duration of the FlexRay specific macrotick. Therefore, the FlexRay software modules shall provide an API to

The FlexRay software modules shall provide a software interface to apply rate and offset correction terms (according to chapter 8.6.5 of [FR\_PROT\_SPEC]) to a specific FlexRay Cluster, i.e. to all FlexRay Communication Controllers

<span id="page-64-0"></span>**[SRS\_Fr\_05156] The FlexRay software modules shall provide a software interface**

to a specific FlexRay Communication Controller

*Dependencies:* [\[SRS\\_Fr\\_05053\]](#page-63-1) Cluster External Clock Synchronization

<span id="page-64-1"></span>**[SRS\_Fr\_05044] CC's Absolute Timer shall be provided**

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01432](#page-85-17)

time of a FlexRay node.

of a FlexRay node.

–

*Use Case:* An application may need to maintain the synchronicity between two FlexRay

The FlexRay software modules shall provide a software interface to apply rate and offset correction terms (according to chapter 8.6.5 of [FR\_PROT\_SPEC])

The FlexRay software modules shall provide a software interface to set a FlexRay Communication Controller's absolute timer in order to program a timer interrupt ("alarm") at a defined point in (the FlexRay global) time specified by a

Absolute alarms can be used to synchronize software modules to the global

The scheduler of a time driven operating system can be triggered by an absolute alarm, thereby synchronizing the operating system to the global time

pair of cycle time (in units of macroticks) and cycle count.

65 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

**to apply rate and offset correction terms to a specific CC**

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01056](#page-85-3)

Clusters.

–

d

c

d

*Description:*

*Use Case:*

*Supporting Material:*

c

*Rationale:* –

*Dependencies:* –

*Description:*

*Supporting Material:*

*Rationale:* –

**4.2.1.4.2 Configuration**

**4.2.1.4.3 Normal Operation**

*Rationale:* –

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:* –

–

–

*Supporting Material:*

d

c

d

c

d

<span id="page-65-0"></span>**[SRS\_Fr\_05046] Absolute Alarms of a CC shall be enabled**

<span id="page-65-1"></span>**[SRS\_Fr\_05047] Absolute Alarms of a CC shall be disabled**

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01432](#page-85-17)

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01432](#page-85-17)

condition.

to clear the interrupt condition.

*Description:* The FlexRay software modules shall provide a software interface to enable the absolute alarm(s) of a FlexRay Communication Controller.

*Description:* The FlexRay software modules shall provide a software interface to disable the absolute alarm(s) of a FlexRay Communication Controller.

The FlexRay software modules shall provide a software interface to

acknowledge the absolute alarm(s) of a FlexRay Communication Controller, i.e.

If in case of level-sensitive interrupts, an alarm is not acknowledged within the ISR (i.e. the interrupt request flag is not being reset) an interrupt service will be

*Use Case:* Higher software layers may want to disable an absolute alarm temporarily.

<span id="page-65-2"></span>**[SRS\_Fr\_05048] Absolute Alarms of a CC shall be acknowledged**

requested immediately again after leaving the ISR. *Use Case:* Higher software layers may use this function to reset the absolute alarm

5

66 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

*Use Case:* Higher software layers may want to (re)-enable an absolute alarm.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01432](#page-85-17)

4

The FlexRay software modules shall provide a software interface to enable the relative alarm(s) of a FlexRay Communication Controller, if supported by the

The FlexRay software modules shall provide a software interface to disable the relative alarm(s) of a FlexRay Communication Controller, if supported by the

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:* –

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

c

d

c

d

c

d

–

<span id="page-66-0"></span>**[SRS\_Fr\_05049] Relative Alarms of a CC shall be enabled**

<span id="page-66-1"></span>**[SRS\_Fr\_05050] Relative Alarms of a CC shall be disabled**

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01432](#page-85-17)

FlexRay CC.

–

*Use Case:* Higher software layers may want to (re)-enable a relative alarm.

*Use Case:* Higher software layers may want to disable a relative alarm temporarily.

The FlexRay software modules shall provide a software interface to

supported by the FlexRay CC, i.e. to clear the interrupt condition. 5

67 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

acknowledge the relative alarm(s) of a FlexRay Communication Controller, if

<span id="page-66-2"></span>**[SRS\_Fr\_05051] Relative Alarms of a CC shall be acknowledged**

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01432](#page-85-17)

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01432](#page-85-17)

FlexRay CC.

–

4

requested immediately again after leaving the ISR. *Use Case:* Higher software layers may use this function to reset the relative alarm

*Description:* The FlexRay software modules shall provide a software interface to get the

*Use Case:* This is for example required to set up a (2n Cycles) repetitive relative alarm

<span id="page-67-1"></span>**[SRS\_Fr\_05052] Cycle Length in Macroticks shall be provided**

with the repetition rate of one Cycle.

<span id="page-67-0"></span>**[SRS\_Fr\_05019] FlexRay Global Time shall be provided**

time (in units of macroticks) and cycle count.

asynchronously to the FlexRay global time.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01432](#page-85-17)

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01432](#page-85-17)

If in case of level-sensitive interrupts, an alarm is not acknowledged within the ISR (i.e. the interrupt request flag is not being reset) an interrupt service will be

length of a Communication Cycle (in macroticks) of a specific FlexRay Cluster.

The FlexRay software modules shall provide a software interface to get the FlexRay global time from a specific FlexRay CC, specified by a pair of cycle

software. It can also be read by an application running synchronously or

68 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

The FlexRay global time may be used for the synchronization of the upper-layer

*Rationale:*

*Supporting Material:*

c

d

c

d

c

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

condition.

–

–

–

**4.2.1.4.4 Fault Operation**

d

c

d

c

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

–

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

–

<span id="page-68-0"></span>**[SRS\_Fr\_05071] The FlexRay Driver shall raise an error if the FlexRay Time Services function is called after the communication of the CC is halted or aborted**

If a time services function is called for a specific FlexRay CC after the

CC is in "HALT" state), the FlexRay Driver shall raise an error.

<span id="page-68-1"></span>**[SRS\_Fr\_05072] The FlexRay Driver shall raise an error if the FlexRay Time Ser-**

**vices function is called after the communication of the CC is Out of Sync**

*Description:* If a time services function is called for a specific FlexRay CC which is not

*Rationale:* Time service functions only make sense when the FlexRay global time is available, thus when the FlexRay CC is synchronous.

69 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

synchronous to its Cluster, the FlexRay Driver shall raise an error.

*Rationale:* Time service functions only make sense when the FlexRay global time is available, thus when the FlexRay CC is not in "HALT" state.

communication of this FlexRay CC has been halted or aborted (i.e. the FlexRay

<span id="page-69-0"></span>**4.2.1.5 FlexRay Transceiver Driver**

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01192](#page-85-18)

configuration errors

• Wake-up by bus

return <good>)

*Use Case:* Basic functionality for transceiver configuration.

using different bus physics.

*Rationale:* Systems with two FlexRay Clusters.

*Rationale:* Configuration

–

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

*Dependencies:* –

*Supporting Material:*

*Description:*

c

d

• List of errors

<span id="page-69-1"></span>**[SRS\_Fr\_05131] The transceiver driver package shall include a description file with the basic information needed to configure the driver for a given bus and the**

> This file shall clarify whether the following features are supported: • Single and/or multiple instances of a given transceiver device

• Control of power supply possible by the transceiver

<span id="page-69-2"></span>**[SRS\_Fr\_05132] The FlexRay Transceiver Driver shall support the configuration**

5

70 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

The driver shall be able to support multiple FlexRay Clusters on the ECU.

It must be possible to configure the used transceiver device independently for each Cluster. This includes also mixed systems with e.g. two FlexRay Clusters

**for more than one transceiver type as well as for more than one Cluster**

• Transceiver control via SPI or port pin

• Which notifications are supported

• Maximally supported baud rate of each bus to enable the detection of

• Call context of the notification functions (ISR, polling) to enable detection of necessary data consistency mechanisms during configuration time • Transceiver supports bus error detection (if not, a state query will always

**4.2.1.5.1 Configuration**

**supported notifications.**

d

*Description:*

4

<span id="page-70-1"></span>**[SRS\_Fr\_05134] The FlexRay Transceiver Driver shall support the configuration**

<span id="page-70-0"></span>**[SRS\_Fr\_05136] The FlexRay Transceiver Driver shall support the compile time configuration of one notification to a higher layer for change notification for**

*Rationale:* Efficient coupling between FlexRay Transceiver Driver and higher layer.

71 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

One wake-up by bus event notification shall be supported to one higher layer. If a transceiver device does not support "wake-up by bus", this notification is

To start the ECU from power-up or reset, a fix sequence of driver and manager initialization is necessary to reach the required startup times and to set the FlexRay stack into working state. The sequence itself depends on a lot of requirements, partly dependent on the FlexRay controller and the power supply

*Use Case:* Basic functionality for transceiver configuration.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01096](#page-85-13)

*Use Case:* Basic functionality for transceiver configuration.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01104](#page-85-11)

never called for this bus.

*Dependencies:* –

–

**sequence of the AUTOSAR stack.**

concept. *Rationale:* Correct ECU startup behavior

–

*Use Case:* See [\[SRS\\_Fr\\_05147\]](#page-74-0) *Dependencies:* [\[SRS\\_Fr\\_05147\]](#page-74-0)

–

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

**"wake-up by bus" events.**

c

d

c

d

c

**4.2.1.5.2 Initialization**

**the driver internally.**

*Description:*

*Dependencies:*

*Supporting Material:*

c

d

*Description:*

d

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01136](#page-85-10)

sequence of the ECU.

driver initialization, too.

*Use Case:* Basic functionality for transceiver control.

initialized.

known state

–

**4.2.1.5.3 Normal Operation**

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

AUTOSAR BSW stack.

environment.

<span id="page-71-0"></span>**[SRS\_Fr\_05137] The FlexRay Transceiver Driver shall provide an API to initialize**

*Rationale:* Set FlexRay Transceivers and FlexRay Transceiver Driver in a pre-defined and

SPI and DIO driver initialization. [\[SRS\\_Fr\\_05144\]](#page-73-0)

<span id="page-71-1"></span>**[SRS\_Fr\_05138] The FlexRay Transceiver Driver API shall be synchronous.**

*Rationale:* Better usage of transceiver functionality in the complex AUTOSAR BSW

5

72 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

The FlexRay Transceiver Driver API shall execute the requested action immediately and shall deliver the result state immediately to the caller.

This will ease up the implementation of wake-up and sleep concepts within the

The FlexRay Transceiver Driver must be initialized during the power-up/reset

Depending on the used drivers to control the transceivers (e.g. DIO, SPI), they must be already available and working when the FlexRay Transceiver Driver is

The wake-up reason has to be detected and stored during the execution of the

The FlexRay Transceiver Driver setup information must provide the necessary configuration data to enable the generation tool to select the appropriate control mechanism (e.g. SPI, I/O ports) and to guarantee the correct allocation of the

necessary communication resources and initialization sequences.

4

higher layers like the ECU state manager or ComManager. Improved testability compared to asynchronous handling.

<span id="page-72-0"></span>**[SRS\_Fr\_05166] It shall be possible to set the FlexRay Transceiver Operation**

operation mode of a specific FlexRay Transceiver device.

*Rationale:* Provide ComM with a possibility to set the operation mode of a specific FlexRay

73 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

Atomic transition to other operation mode; easier and better abstraction for

The FlexRay Transceiver Driver shall provide a software interface to set the

According to [FR\_EPL\_SPEC], at least these operation modes shall be

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:* –

*Supporting Material:*

c

c

d

**Mode**

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01056](#page-85-3)

• BD\_Receive\_only

Transceiver device.

[FR\_EPL\_SPEC]

*Dependencies:* [\[SRS\\_Fr\\_05039\]](#page-37-1) Set FlexRay Transceiver Operation Mode

supported: • BD\_Normal • BD\_Standby

• BD\_Sleep

<span id="page-73-1"></span>**[SRS\_Fr\_05167] The FlexRay Transceiver Operation Mode shall be provided**

operation mode of a FlexRay Transceiver device.

*Rationale:* Provide ComM with a possibility to get the operation mode of a specific

<span id="page-73-0"></span>**[SRS\_Fr\_05144] The FlexRay Transceiver Wake-up Reason shall be provided**

wake-up reason of a specific FlexRay Transceiver device.

time an internal wake-up, the wake-up reason is "bus".).

5

74 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

requested the wake-up: bus or internally". • Bus: The bus has caused the wake-up.

and no wake-up has been occurred.

The FlexRay Transceiver Driver shall provide a software interface to get the

The FlexRay Transceiver Driver shall be able to store the local view "who has

• Internally: The wake-up has been caused by an internal request to the driver. • Sleep: The transceiver is in operation mode sleep and no wake-up has been

• Wake pin: An edge on the wake pin of the transceiver (if present) has caused

The wake-up reason should be "sleep" when the operation mode is not Normal

When a wake-up has occurred, the API must always return the first detected wake-up reason (e.g. if a wake-up by bus occurs and than nearly at the same

After leaving the operation mode Normal, the wake-up reason shall be set to

The FlexRay Transceiver Driver shall provide a software interface to get the

According to [FR\_EPL\_SPEC], at least these operation modes shall be

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01056](#page-85-3)

• BD\_Receive\_only

FlexRay Transceiver device.

*Dependencies:* [\[SRS\\_Fr\\_05157\]](#page-37-0) Get FlexRay Transceiver Operation Mode

supported: • BD\_Normal • BD\_Standby

• BD\_Sleep

[FR\_EPL\_SPEC]

occurred.

the wakeup.

"sleep" again.

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

d

*Description:*

*Use Case:* –

*Supporting Material:*

*Description:*

c

d

4 *Rationale:* Detection of wake-up reason during development and via diagnostic command. May also be used by the NM or ECU state manager.

<span id="page-74-0"></span>**[SRS\_Fr\_05147] The FlexRay Transceiver Driver shall support a notification to**

The FlexRay Transceiver Driver shall call this notification when the transceiver

The FlexRay Transceiver Driver is notified by a notification from the underlying SPI or DIO driver in that case. The notification is executed in the context of the caller (may be interrupt context!). Due to the delay from wake-up detection till the start of the necessary actions have a large influence to the startup time of an ECU, this event shall be processed internally and transferred immediately

The call context and the reaction time depend on the call context of the lower layer DIO or SPI. In case of interrupt it is very fast but data consistency issues must be covered in all layers, in case of polling data consistency issues are

The FlexRay Transceiver detects a wake-up condition on the bus and shows

Further handling depends on current ECU state. Assumed the ECU is halted, the change on the port may terminate the "HALT" statement and let the processor continue its work. The assigned port interrupt will be executed and this handler is called. Now, the FlexRay Transceiver Driver will store the wake-up reason and give the call via this notification to e.g. the NM to let the

*Dependencies:* [\[SRS\\_Fr\\_05158\]](#page-35-2) Get FlexRay Transceiver Wake-up Reason

*Use Case:* –

–

**inform higher layers about the wake-up by bus.** *Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01088](#page-85-19)

detects a wake-up by bus.

via this notification to the next layer.

*Rationale:* Support wake-up by FlexRay Transceiver devices.

this to the µC via e.g. a port pin.

NM decide how to handle the event. See [\[SRS\\_Fr\\_05136\]](#page-70-0) for details, too.

*Dependencies:* DIO and SPI driver for notification, one of (bus specific) NM, diagnostics or ECU state manager as client. [\[SRS\\_Fr\\_05136\]](#page-70-0)

75 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

reduced but reaction time may be to slow.

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

–

c

d

<span id="page-75-1"></span>**[SRS\_Fr\_05148] The FlexRay Transceiver Driver shall support situations where a wake-up by bus occurs at the same moment the transition to standby/sleep is**

> Wake-up by bus is always asynchronous to the internal transition to sleep. In worst case, the wake-up occurs during the transition to sleep. This situation

The driver shall create a wake-up notification by bus immediately after the API

capable to handle the wake-up immediately after requesting the standby/sleep.

To enable higher layers to command the FlexRay Transceiver device safe into its standby and/or sleep state, an additional API to disable and enable the

If the notification is disabled, driver shall not perform the notification but store the event internally until the notification is enabled again. The notification shall

It shall be possible to clear a pending wake-up event. If no further wake-up event occurs, no notification shall be performed after enabling the notification

The calling/controlling component (NM or ECU state manager) must be

must be covered by the design and explicitly tested for each ECU.

<span id="page-75-0"></span>**[SRS\_Fr\_05149] The FlexRay Transceiver Driver shall support an API to enable**

again. If a further wake-up event occurs it shall be notified.

76 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

to enter the standby/sleep mode has finished.

**executed by the driver.**

d

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

*Supporting Material:*

c

c

d

*Dependencies:* –

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01688](#page-86-10)

*Rationale:* Safe wake-up and sleep handling.

–

*Use Case:* All busses with a wake-up by bus are affected.

**and disable the wake-up notification for each bus separately.**

wake-up notification is necessary.

then be processed immediately.

*Use Case:* All busses with a wake-up by bus are affected.

*Upstream requirements:* [RS\\_BRF\\_01104,](#page-85-11) [RS\\_BRF\\_01752](#page-86-0)

*Rationale:* Safe wake-up and sleep handling.

–

<span id="page-76-1"></span>**[SRS\_Fr\_05135] Active FlexRay Stars shall be supported**

*Description:* Active Stars are part of valid FlexRay topologies.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01488](#page-86-11)

state manager.

configured into its normal operation mode.

wake-up/sleep concept of AUTOSAR.

*Rationale:* System startup and shutdown together with ECU state manager.

77 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

1. Active stars are required for electrical isolation of Branches.

<span id="page-76-0"></span>**[SRS\_Fr\_05150] The FlexRay Transceiver Driver shall support the AUTOSAR ECU state manager in a way that a safe system startup and shutdown is possible.**

2. Device drivers should read out status information to support diagnostics and selective control (and possibly enabling and disabling) of transceivers.

The ECU state manager is under development in parallel to this specification, therefore this requirement is added to check during implementation and system test for correct interaction between the FlexRay Transceiver Driver and the ECU

In valid, for startup the FlexRay Transceivers must not be enabled until the power supply is available and stable to prevent errors on the bus. Also the communication hardware and driver must not be enabled until the transceiver is

For shutdown, the communication must be stopped according to the AUTOSAR NM algorithm, the FlexRay drivers must be stopped and then the transceivers may be set to standby/sleep, too. The correct sequence depends on the

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

–

**4.2.1.5.4 Shutdown Operation**

d

c

d

*Description:*

*Use Case:* – *Dependencies:* –

–

*Supporting Material:*

c

*Use Case:*

*Supporting Material:*

**4.2.1.5.5 Fault Operation**

d

*Description:*

*Use Case:*

*Supporting Material:*

c

d

c

*Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

–

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

transceiver is in. *Rationale:* Diagnostics and trouble shooting

<span id="page-77-0"></span>**[SRS\_Fr\_05151] The FlexRay Transceiver Driver shall check the control communication to the transceiver and the reaction of the transceiver for correctness.**

1. Detection of defect or misbehaving transceiver hardware

malfunction of the µC, SW or a defect transceiver device.

<span id="page-77-1"></span>**[SRS\_Fr\_05168] FlexRay Transceiver Error State shall be indicated (modify ac-**

78 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

*Description:* The FlexRay Transceiver Driver shall indicate error states of a FlexRay

or ground offsets) are not in the scope of this API.

**cording to Monitoring Concept and Concept Reliability)**

Transceiver device to the DEM.

*Rationale:* The Transceiver error state is necessary for error handling.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_02144](#page-87-2)

[FR\_EPL\_SPEC]

2. Detection of corrupted SPI communication

Depending on the supported transceiver device, the driver shall check the correctness of the executed control communication and the operation mode a

The check shall only be applied to errors within the transceiver or the transceiver control communication (ports or SPI), i.e. errors caused by

"Errors" caused by the "outer world" (e.g. disturbed communication Channels

<span id="page-78-0"></span>**[SRS\_Fr\_05212] The Errors in Bus Driver shall be detected and notified**

driver and notify them to application level.

**check error status in BD to ensure the hardware is working properly**

*Description:* The FlexRay Transceiver Driver shall provide an API that detects errors in bus

*Rationale:* The FlexRay modules should provide information that only the modules can

<span id="page-78-1"></span>**[SRS\_Fr\_05213] The FlexRay Transceiver Driver's initialization function shall**

*Description:* The FlexRay Transceiver Driver's initialization function shall check error status in BD to ensure the hardware is working properly. *Rationale:* This functionality ensures that the hardware is working as expected.

<span id="page-78-2"></span>**[SRS\_Fr\_05214] FlexRay Transceiver Driver shall provide a method that reinitial-**

*Description:* FlexRay Transceiver Driver shall provide a method that reinitializes BD's

*Rationale:* When trouble occurs in the hardware level, it's likely to fix the cause by

*Use Case:* This function shall be executed when so many errors are detected in FlexRay

5

79 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_02144](#page-87-2)

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_02224](#page-87-3)

*Use Case:* Improvement of hardware reliability.

–

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

functionality

modules.

resetting the hardware.

detect.

–

*Use Case:* – *Dependencies:* –

*Dependencies:* –

**izes BD's functionality**

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

d

c

d

c

d

4

<span id="page-79-3"></span>**[SRS\_Fr\_05006] Abstraction of FlexRay-Specific Features shall be provided**

communication system as well as a PDU-based API.

*Rationale:* All bus interfaces supported by the AUTOSAR BSW (e.g. CAN, FlexRay, LIN) should provide the same API semantics/signature. *Use Case:* Several bus interfaces (e.g. CAN, FlexRay, and LIN) on one ECU.

80 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

For data reception and sending, the FlexRay Interface shall provide to the upper software layers an abstraction from the specific features of the FlexRay

*Supporting Material:*

c

d

c

*Description:*

*Supporting Material:*

*Dependencies:* –

–

<span id="page-79-2"></span>**4.3.1.1 Abstraction Requirements**

–

<span id="page-79-1"></span>**4.3.1 FlexRay Interface**

<span id="page-79-0"></span>**4.3 Non-Functional Requirements (Qualities)**

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01544](#page-86-4)

<span id="page-80-0"></span>**4.3.1.2 Resource Usage**

d

c

d

*Rationale:*

*Supporting Material:*

*Use Case:* –

<span id="page-80-1"></span>**4.3.1.3 Configuration**

**Configuration Time**

*Description:*

*Rationale:*

*Supporting Material:*

c

*Use Case:* –

–

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

*Dependencies:* [\[SRS\\_Fr\\_05004\]](#page-26-1) PDU-Based API

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01136](#page-85-10)

packaging of PDUs into FlexRay Frames.

*Dependencies:* [\[SRS\\_Fr\\_05042\]](#page-33-0) Switch Configuration during Runtime

–

<span id="page-80-3"></span>**[SRS\_Fr\_05009] The FlexRay Interface shall allocate the needed memory space**

*Description:* The FlexRay Interface shall allocate the needed memory space only once for a

<span id="page-80-2"></span>**[SRS\_Fr\_05056] Configuration of the FlexRay Interface shall be done at System**

81 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

The FlexRay Interface configuration shall be done at system configuration time, i.e. the configuration parameters have to be defined before the execution of the

The purpose of the FlexRay Interface is to execute data processing that has been configured at system configuration time, i.e. before the execution of the FlexRay Interface code. It shall not decide or calculate during runtime any communication parameters like the assignment of Slots to ECU or the

FlexRay Interface code (even prior to executing the initialization code).

The use of only one local memory space for each PDU, instead of one local memory space for each occurrence of the PDU in the FlexRay matrix,

PDU sent multiple times in the FlexRay matrix.

implicates a much better performance.

**only once for a PDU sent multiple times in the FlexRay matrix**

<span id="page-81-0"></span>**4.3.2 Transport Layer FlexRay**

*Dependencies:* [\[SRS\\_Fr\\_05073\]](#page-82-0)

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01760](#page-87-1)

Protocol Module shall be used.

using different sets of PDU#s) *Rationale:* Reuse of existing standards for AUTOSAR BSW.

<span id="page-81-1"></span>**[SRS\_Fr\_05098] ISO 15765-2 specifications shall be used**

connection (i.e. for each N-SDU).

Reuse of existing standards for AUTOSAR BSW.

*Dependencies:* [\[SRS\\_Fr\\_05073\]](#page-82-0) shall be enabled per ECU at the same time.

82 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

[ISO 15765-2] specification.

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01760](#page-87-1)

automotive area.

switch.

*Use Case:* Flashing, ECU diagnosis and transmission of large data blocks

[ISO 15765-2] and ISO 10681-2 specifications.

**lected**

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Use Case:* –

c

d

d

<span id="page-81-2"></span>**[SRS\_Fr\_05172] ISO 10681-2 or ISO 15765-2 or both Specifications shall be se-**

It shall be possible to select at pre-compile time which AUTOSAR Transport

Either the AUTOSAR FlexRay Transport Layer compliant with ISO 10681-2 specification shall be selected (i.e. FlexRay ISO TP), or the AUTOSAR FlexRay

Transport Layer compliant to ISO 15765-2 regarding PCI layout shall be selected (i.e. FlexRay AUTOSAR TP), or both protocol shall be selected.(i.e

It shall be possible to select the AUTOSAR FlexRay Transport Layer

The ISO 15765-2 specifications are the mostly used Transport Layer in

Although ISO 15765-2 have several drawbacks from the functional point of view (e.g., no acknowledgement on the last block of data), ISO compliance is an important issue for the sake of interoperability with legacy ECUs. - Thus the AUTOSAR FlexRay Transport Layer shall at least provide an ISO compliant mode that can be enforced at system configuration time via a configuration

pre-compile time to be compliant with ISO 15765-2 regarding the PCI layout. It shall be possible to configure this independently for each concurrently active

<span id="page-82-0"></span>**[SRS\_Fr\_05073] The FlexRay Transport Layer shall be configured to be compliant**

*Dependencies:* Either [\[SRS\\_Fr\\_05073\]](#page-82-0) or [\[SRS\\_Fr\\_05098\]](#page-81-1) shall be enabled at the same time.

<span id="page-82-1"></span>**[SRS\_Fr\_05074] The FlexRay Transport Layer software module shall be located**

Communication Manager (or from a SW-Component).

<span id="page-82-2"></span>**[SRS\_Fr\_05075] The FlexRay Transport Layer implementation shall be indepen-**

5

83 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

The FlexRay Transport Layer implementation shall be independent of the network configuration represented by the FlexRay communication matrix. The API just deals with universal identifiers and data units (N-SDU) properties.

AUTOSAR Layered Software Architecture [LSA]

[ISO 15765-2] and ISO 10681-2 specifications.

It shall be possible to configure the AUTOSAR FlexRay Transport Layer at system configuration time to be compliant with the ISO 10681-2 specification

The FlexRay Transport Layer software module shall be located between the PDU Router and the FlexRay Interface for FlexRay PDUs requiring Transport Protocol functionalities. The FlexRay Transport Layer is used by the PDU Router to transmit and receive FlexRay PDUs coming from the Diagnostic

**with the ISO 10681-2 specification**

per ECU

*Rationale:* Usage of an ISO standard for Flexray

**between the PDU Router and the FlexRay Interface**

*Rationale:* Design of AUTOSAR Software Architecture.

*Rationale:* Design of AUTOSAR Software Architecture.

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

**dent of the network configuration** *Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

d

c

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Use Case:* –

*Use Case:* – *Dependencies:* –

*Use Case:* –

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01760](#page-87-1)

4

<span id="page-83-0"></span>**[SRS\_Fr\_05123] The Configuration shall be modifiable by a Flashing Process**

*Rationale:* Change of FlexRay Transport Layer parameters without recompiling of the

<span id="page-83-1"></span>**[SRS\_Fr\_05076] The FlexRay Transport Layer shall support at least 32 logical**

connections shall be configurable at system configuration time.

*Use Case:* The FlexRay Transport Layer configuration may be specific for each Transport

84 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

All post-builld configuration parameters of the FlexRay Transport Layer, defined

This encompasses (amongst other configuration items) all connection-specific parameters and also all global parameters required for the configuration of the

The FlexRay Transport Layer shall support at least 32 logical FlexRay Transport Layer active connections being used concurrently. The number of logical active

at system configuration time shall be modifiable by a flashing process.

AUTOSAR Layered Software Architecture [LSA]

*Upstream requirements:* [RS\\_BRF\\_01752,](#page-86-0) [RS\\_BRF\\_01120](#page-85-20)

FlexRay Transport Layer.

FlexRay Transport Layer software.

*Dependencies:* [\[SRS\\_Fr\\_05034\]](#page-32-0) Configuration Modifiable by a Flashing Process

**FlexRay Transport Layer active connections being used concurrently**

*Rationale:* Enable multiple concurrent FlexRay Transport Layer connections.

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c

d

c

*Use Case:* –

–

*Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

–

Layer connection.

c

d

<span id="page-84-0"></span>**4.3.3 FlexRay Transceiver Driver**

this specification and maybe vice versa.

<span id="page-84-1"></span>**4.3.3.1 Timing Requirements**

d

*Description:*

*Use Case:* – *Dependencies:* –

*Supporting Material:*

c

**specific timing requirements internally.** *Upstream requirements:* [RS\\_BRF\\_01752](#page-86-0)

*Rationale:* Correct handling of used transceiver

–

The FlexRay Transceiver Driver has strong relations to the AUTOSAR NM and to the AUTOSAR ECU state manager since they control and use this BSW component. The requirements and needs of these two BSW components may have strong influence on

The FlexRay Transceiver Driver itself will use the drivers for ports (DIO) or SPI. Therefore, the FlexRay Transceiver Driver will be a user for their services as it is. If the FlexRay Transceiver Driver uses other drivers for e.g. initialization access, they must

<span id="page-84-2"></span>**[SRS\_Fr\_05152] The FlexRay Transceiver Driver shall handle the transceiver-**

Small times may be implemented as a wait loop inside the driver.

The communication between the µC and the transceiver is performed via ports or SPI or both. If ports are used, applying values in a predefined sequence and with a given timing to the ports are used to communicate and change the hardware operation modes. These sequences and timings must be handled

Disadvantages are that this time is lost for the other software and the wait time

Large wait times (e.g. >200µs) may require an asynchronous API of the FlexRay Transceiver Driver. Disadvantage is then that the complete API and

be available before the FlexRay Transceiver initialization is executed!

within the FlexRay Transceiver Driver.

depends on the used µC and e.g. system clock.

usage will be different for such a hardware device.

85 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

<span id="page-85-0"></span>**5 Requirements Tracing**

<span id="page-85-12"></span>**[RS\_BRF\_01016]** AUTOSAR shall provide a modular

<span id="page-85-7"></span>**[RS\_BRF\_01040]** AUTOSAR shall allow multiple

<span id="page-85-3"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-85-19"></span>**[RS\_BRF\_01088]** AUTOSAR shall offer interfaces

<span id="page-85-13"></span>**[RS\_BRF\_01096]** AUTOSAR shall support start-up and

<span id="page-85-11"></span>**[RS\_BRF\_01104]** AUTOSAR shall support sleep and

<span id="page-85-20"></span>**[RS\_BRF\_01120]** AUTOSAR shall support re-flashing

<span id="page-85-10"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants of

<span id="page-85-2"></span>**[RS\_BRF\_01144]** AUTOSAR shall support configuration

runtime

<span id="page-85-5"></span>**[RS\_BRF\_01208]** AUTOSAR OS shall support to start

<span id="page-85-8"></span>**[RS\_BRF\_01320]** AUTOSAR RTE shall schedule SWC

<span id="page-85-16"></span>**[RS\_BRF\_01424]** AUTOSAR services shall support

<span id="page-85-17"></span>**[RS\_BRF\_01432]** AUTOSAR services shall support

<span id="page-85-9"></span>**[RS\_BRF\_01448]** AUTOSAR services shall support

<span id="page-85-14"></span>**[RS\_BRF\_01152]** AUTOSAR shall support limited

<span id="page-85-18"></span>**[RS\_BRF\_01192]** AUTOSAR shall document all

<span id="page-85-15"></span>**[RS\_BRF\_01248]** AUTOSAR OS shall support to

<span id="page-85-1"></span>**[RS\_BRF\_01312]** AUTOSAR RTE shall support

system start-up

shutdown of ECUs

<span id="page-85-6"></span>**[RS\_BRF\_01024]** AUTOSAR shall provide naming rules for public symbols

**Requirement Description Satisfied by**

design inside software layers

instantiation of Basic Software Modules where appropriate

provide standardized interfaces

which allow to express high level application communication needs

wake-up of ECUs and buses

configured BSW data resolved after

parameters which allow to trade interrupt response time against

architectural constraints which exist to use the RTE and the BSW

terminate and restart OSApplications

procedure-call communication

of configured BSW data

dynamic reconfiguration

lists of tasks regularly

and BSW modules

communication services

mode and state management

<span id="page-85-4"></span>**[RS\_BRF\_01472]** AUTOSAR shall support modes [\[SRS\\_Fr\\_05219\]](#page-22-0)

5

86 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

system time services

of these.

The following table references the features specified in [\[4\]](#page-88-4) and links to the fulfillments

[\[SRS\\_Fr\\_05039\]](#page-37-1) [\[SRS\\_Fr\\_05157\]](#page-37-0)

[\[SRS\\_Fr\\_05010\]](#page-27-0) [\[SRS\\_Fr\\_05077\]](#page-59-1)

[\[SRS\\_Fr\\_05007\]](#page-28-0) [\[SRS\\_Fr\\_05097\]](#page-28-1)

[\[SRS\\_Fr\\_05109\]](#page-51-1) [\[SRS\\_Fr\\_05134\]](#page-70-1)

[\[SRS\\_Fr\\_05160\]](#page-35-0) [\[SRS\\_Fr\\_05161\]](#page-36-1)

[\[SRS\\_Fr\\_05116\]](#page-50-0) [\[SRS\\_Fr\\_05137\]](#page-71-0)

[\[SRS\\_Fr\\_05055\]](#page-20-0) [\[SRS\\_Fr\\_05169\]](#page-19-0)

[\[SRS\\_Fr\\_05060\]](#page-29-0) [\[SRS\\_Fr\\_15060\]](#page-30-0)

[\[SRS\\_Fr\\_05019\]](#page-67-0) [\[SRS\\_Fr\\_05044\]](#page-64-1) [\[SRS\\_Fr\\_05046\]](#page-65-0) [\[SRS\\_Fr\\_05047\]](#page-65-1) [\[SRS\\_Fr\\_05048\]](#page-65-2) [\[SRS\\_Fr\\_05049\]](#page-66-0) [\[SRS\\_Fr\\_05050\]](#page-66-1) [\[SRS\\_Fr\\_05051\]](#page-66-2) [\[SRS\\_Fr\\_05052\]](#page-67-1)

[\[SRS\\_Fr\\_05061\]](#page-30-1) [\[SRS\\_Fr\\_05120\]](#page-52-1) [\[SRS\\_Fr\\_05121\]](#page-53-0)

[\[SRS\\_Fr\\_05218\]](#page-21-1)

[\[SRS\\_Fr\\_05147\]](#page-74-0)

[\[SRS\\_Fr\\_05123\]](#page-83-0)

[\[SRS\\_Fr\\_15106\]](#page-54-0)

[\[SRS\\_Fr\\_05131\]](#page-69-1)

[\[SRS\\_Fr\\_05221\]](#page-25-0)

[\[SRS\\_Fr\\_05114\]](#page-55-1)

[\[SRS\\_Fr\\_05002\]](#page-18-0)

[\[SRS\\_Fr\\_05115\]](#page-56-0)

[\[SRS\\_Fr\\_05053\]](#page-63-1) [\[SRS\\_Fr\\_05156\]](#page-64-0) [\[SRS\\_Fr\\_05166\]](#page-72-0) [\[SRS\\_Fr\\_05167\]](#page-73-1) [\[SRS\\_Fr\\_05216\]](#page-20-1) [\[SRS\\_Fr\\_05217\]](#page-21-0)

[\[SRS\\_Fr\\_05018\]](#page-34-1) [\[SRS\\_Fr\\_05117\]](#page-52-0) [\[SRS\\_Fr\\_05136\]](#page-70-0) [\[SRS\\_Fr\\_05149\]](#page-75-0) [\[SRS\\_Fr\\_05158\]](#page-35-2) [\[SRS\\_Fr\\_05159\]](#page-35-1)

[\[SRS\\_Fr\\_05011\]](#page-50-1) [\[SRS\\_Fr\\_05012\]](#page-51-0) [\[SRS\\_Fr\\_05015\]](#page-34-0) [\[SRS\\_Fr\\_05031\]](#page-32-1) [\[SRS\\_Fr\\_05056\]](#page-80-2) [\[SRS\\_Fr\\_05088\]](#page-60-0)

4

[\[SRS\\_Fr\\_05150\]](#page-76-0)

[\[SRS\\_Fr\\_05171\]](#page-39-1)

[\[SRS\\_Fr\\_05170\]](#page-38-1)

[\[SRS\\_Fr\\_05126\]](#page-27-1)

[\[SRS\\_Fr\\_05148\]](#page-75-1)

[\[SRS\\_Fr\\_05211\]](#page-58-0)

[\[SRS\\_Fr\\_05058\]](#page-49-0) [\[SRS\\_Fr\\_05059\]](#page-49-1)

[\[SRS\\_Fr\\_05006\]](#page-79-3) [\[SRS\\_Fr\\_05130\]](#page-28-2)

[\[SRS\\_Fr\\_05088\]](#page-60-0) [\[SRS\\_Fr\\_05220\]](#page-23-0)

[\[SRS\\_Fr\\_05016\]](#page-40-0) [\[SRS\\_Fr\\_05063\]](#page-40-1)

[\[SRS\\_Fr\\_05004\]](#page-26-1) [\[SRS\\_Fr\\_05027\]](#page-39-0) [\[SRS\\_Fr\\_05170\]](#page-38-1)

[\[SRS\\_Fr\\_05011\]](#page-50-1) [\[SRS\\_Fr\\_05013\]](#page-31-0) [\[SRS\\_Fr\\_05031\]](#page-32-1)

[\[SRS\\_Fr\\_05093\]](#page-62-0) [\[SRS\\_Fr\\_05205\]](#page-48-0) [\[SRS\\_Fr\\_05215\]](#page-29-1)

[\[SRS\\_Fr\\_05000\]](#page-17-2) [\[SRS\\_Fr\\_05001\]](#page-17-1) [\[SRS\\_Fr\\_05002\]](#page-18-0) [\[SRS\\_Fr\\_05003\]](#page-19-1) [\[SRS\\_Fr\\_05004\]](#page-26-1) [\[SRS\\_Fr\\_05005\]](#page-45-0) [\[SRS\\_Fr\\_05006\]](#page-79-3) [\[SRS\\_Fr\\_05007\]](#page-28-0) [\[SRS\\_Fr\\_05008\]](#page-46-1) [\[SRS\\_Fr\\_05009\]](#page-80-3) [\[SRS\\_Fr\\_05010\]](#page-27-0) [\[SRS\\_Fr\\_05011\]](#page-50-1) [\[SRS\\_Fr\\_05012\]](#page-51-0) [\[SRS\\_Fr\\_05013\]](#page-31-0) [\[SRS\\_Fr\\_05015\]](#page-34-0) [\[SRS\\_Fr\\_05016\]](#page-40-0) [\[SRS\\_Fr\\_05018\]](#page-34-1) [\[SRS\\_Fr\\_05019\]](#page-67-0) [\[SRS\\_Fr\\_05022\]](#page-36-0) [\[SRS\\_Fr\\_05024\]](#page-47-0) [\[SRS\\_Fr\\_05027\]](#page-39-0) [\[SRS\\_Fr\\_05031\]](#page-32-1) [\[SRS\\_Fr\\_05033\]](#page-63-2) [\[SRS\\_Fr\\_05034\]](#page-32-0) [\[SRS\\_Fr\\_05039\]](#page-37-1) [\[SRS\\_Fr\\_05042\]](#page-33-0) [\[SRS\\_Fr\\_05044\]](#page-64-1) [\[SRS\\_Fr\\_05046\]](#page-65-0) [\[SRS\\_Fr\\_05047\]](#page-65-1) [\[SRS\\_Fr\\_05048\]](#page-65-2) [\[SRS\\_Fr\\_05049\]](#page-66-0) [\[SRS\\_Fr\\_05050\]](#page-66-1) [\[SRS\\_Fr\\_05051\]](#page-66-2) [\[SRS\\_Fr\\_05052\]](#page-67-1) [\[SRS\\_Fr\\_05053\]](#page-63-1) [\[SRS\\_Fr\\_05055\]](#page-20-0) [\[SRS\\_Fr\\_05056\]](#page-80-2) [\[SRS\\_Fr\\_05058\]](#page-49-0) [\[SRS\\_Fr\\_05059\]](#page-49-1) [\[SRS\\_Fr\\_05060\]](#page-29-0) [\[SRS\\_Fr\\_05061\]](#page-30-1) [\[SRS\\_Fr\\_05063\]](#page-40-1) [\[SRS\\_Fr\\_05064\]](#page-44-2) [\[SRS\\_Fr\\_05065\]](#page-44-1) [\[SRS\\_Fr\\_05066\]](#page-47-1) [\[SRS\\_Fr\\_05071\]](#page-68-0) [\[SRS\\_Fr\\_05072\]](#page-68-1) [\[SRS\\_Fr\\_05073\]](#page-82-0) [\[SRS\\_Fr\\_05074\]](#page-82-1) [\[SRS\\_Fr\\_05075\]](#page-82-2) [\[SRS\\_Fr\\_05076\]](#page-83-1) [\[SRS\\_Fr\\_05077\]](#page-59-1) [\[SRS\\_Fr\\_05088\]](#page-60-0) [\[SRS\\_Fr\\_05089\]](#page-61-0) [\[SRS\\_Fr\\_05090\]](#page-61-1) [\[SRS\\_Fr\\_05093\]](#page-62-0) [\[SRS\\_Fr\\_05095\]](#page-62-1) [\[SRS\\_Fr\\_05096\]](#page-31-1) [\[SRS\\_Fr\\_05098\]](#page-81-1) [\[SRS\\_Fr\\_05106\]](#page-53-1) [\[SRS\\_Fr\\_05109\]](#page-51-1) [\[SRS\\_Fr\\_05114\]](#page-55-1) [\[SRS\\_Fr\\_05115\]](#page-56-0) [\[SRS\\_Fr\\_05116\]](#page-50-0) [\[SRS\\_Fr\\_05117\]](#page-52-0) [\[SRS\\_Fr\\_05120\]](#page-52-1) [\[SRS\\_Fr\\_05121\]](#page-53-0) [\[SRS\\_Fr\\_05123\]](#page-83-0) [\[SRS\\_Fr\\_05125\]](#page-55-0) [\[SRS\\_Fr\\_05130\]](#page-28-2) [\[SRS\\_Fr\\_05131\]](#page-69-1) [\[SRS\\_Fr\\_05132\]](#page-69-2) [\[SRS\\_Fr\\_05134\]](#page-70-1) [\[SRS\\_Fr\\_05135\]](#page-76-1) [\[SRS\\_Fr\\_05136\]](#page-70-0) [\[SRS\\_Fr\\_05137\]](#page-71-0) [\[SRS\\_Fr\\_05138\]](#page-71-1) [\[SRS\\_Fr\\_05144\]](#page-73-0) 5

**Requirement Description Satisfied by**

perform actions based on the evaluation of configured rules

communication data

support standardized modes for ECU start up, ECU shut down with restart, and for putting an ECU to sleep

define transmission and reception of

support mapping of signals into transferrable protocol data units

support initial values for signals

support transmit and receive

support data consistency of groups of

support to put buses synchronously

support selective shutdown of nodes while bus communication is active

support the standardized transport protocol for Diagnostics over CAN

5

87 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

support an IPDU gateway

<span id="page-86-11"></span>**[RS\_BRF\_01488]** AUTOSAR RTE and BSW shall

<span id="page-86-8"></span>**[RS\_BRF\_01528]** AUTOSAR mode management shall

<span id="page-86-4"></span>**[RS\_BRF\_01544]** AUTOSAR communication shall

<span id="page-86-2"></span>**[RS\_BRF\_01560]** AUTOSAR communication shall

<span id="page-86-6"></span>**[RS\_BRF\_01584]** AUTOSAR communication shall

<span id="page-86-1"></span>**[RS\_BRF\_01616]** AUTOSAR communication shall

<span id="page-86-3"></span>**[RS\_BRF\_01632]** AUTOSAR communication shall

<span id="page-86-5"></span>**[RS\_BRF\_01640]** AUTOSAR communication shall

<span id="page-86-10"></span>**[RS\_BRF\_01688]** AUTOSAR communication shall

<span id="page-86-7"></span>**[RS\_BRF\_01696]** AUTOSAR communication shall

<span id="page-86-9"></span>**[RS\_BRF\_01720]** AUTOSAR communication shall

<span id="page-86-0"></span>**[RS\_BRF\_01752]** AUTOSAR communication shall

support FlexRay

to sleep

signals

cancelation

4 [\[SRS\\_Fr\\_05147\]](#page-74-0) [\[SRS\\_Fr\\_05148\]](#page-75-1) [\[SRS\\_Fr\\_05149\]](#page-75-0) [\[SRS\\_Fr\\_05150\]](#page-76-0) [\[SRS\\_Fr\\_05151\]](#page-77-0) [\[SRS\\_Fr\\_05152\]](#page-84-2) [\[SRS\\_Fr\\_05156\]](#page-64-0) [\[SRS\\_Fr\\_05157\]](#page-37-0) [\[SRS\\_Fr\\_05158\]](#page-35-2) [\[SRS\\_Fr\\_05159\]](#page-35-1) [\[SRS\\_Fr\\_05160\]](#page-35-0) [\[SRS\\_Fr\\_05161\]](#page-36-1) [\[SRS\\_Fr\\_05166\]](#page-72-0) [\[SRS\\_Fr\\_05167\]](#page-73-1) [\[SRS\\_Fr\\_05168\]](#page-77-1) [\[SRS\\_Fr\\_05169\]](#page-19-0) [\[SRS\\_Fr\\_05170\]](#page-38-1) [\[SRS\\_Fr\\_05171\]](#page-39-1) [\[SRS\\_Fr\\_05172\]](#page-81-2) [\[SRS\\_Fr\\_05174\]](#page-38-0) [\[SRS\\_Fr\\_05175\]](#page-41-0) [\[SRS\\_Fr\\_05200\]](#page-41-1) [\[SRS\\_Fr\\_05201\]](#page-42-0) [\[SRS\\_Fr\\_05202\]](#page-42-1) [\[SRS\\_Fr\\_05203\]](#page-42-2) [\[SRS\\_Fr\\_05204\]](#page-43-0) [\[SRS\\_Fr\\_05205\]](#page-48-0) [\[SRS\\_Fr\\_05206\]](#page-48-1) [\[SRS\\_Fr\\_05207\]](#page-56-1) [\[SRS\\_Fr\\_05208\]](#page-57-0) [\[SRS\\_Fr\\_05209\]](#page-57-1) [\[SRS\\_Fr\\_05210\]](#page-58-1) [\[SRS\\_Fr\\_05211\]](#page-58-0) [\[SRS\\_Fr\\_05212\]](#page-78-0) [\[SRS\\_Fr\\_05213\]](#page-78-1) [\[SRS\\_Fr\\_05214\]](#page-78-2) [\[SRS\\_Fr\\_05215\]](#page-29-1) [\[SRS\\_Fr\\_05216\]](#page-20-1) [\[SRS\\_Fr\\_05217\]](#page-21-0) [\[SRS\\_Fr\\_05218\]](#page-21-1) [\[SRS\\_Fr\\_05219\]](#page-22-0) [\[SRS\\_Fr\\_05220\]](#page-23-0) [\[SRS\\_Fr\\_05221\]](#page-25-0) [\[SRS\\_Fr\\_05222\]](#page-59-2) [\[SRS\\_Fr\\_05223\]](#page-23-1) [\[SRS\\_Fr\\_05224\]](#page-24-0) [\[SRS\\_Fr\\_05225\]](#page-24-1) [\[SRS\\_Fr\\_05226\]](#page-60-1) [\[SRS\\_Fr\\_15006\]](#page-45-1) [\[SRS\\_Fr\\_15007\]](#page-46-0) [\[SRS\\_Fr\\_15009\]](#page-47-2)

[\[SRS\\_Fr\\_15060\]](#page-30-0) [\[SRS\\_Fr\\_15106\]](#page-54-0)

[\[SRS\\_Fr\\_05209\]](#page-57-1) [\[SRS\\_Fr\\_05212\]](#page-78-0)

[\[SRS\\_Fr\\_15009\]](#page-47-2)

[\[SRS\\_Fr\\_05210\]](#page-58-1)

[\[SRS\\_Fr\\_05213\]](#page-78-1)

**Table 5.1: Requirements Tracing**

88 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

[\[SRS\\_Fr\\_05008\]](#page-46-1) [\[SRS\\_Fr\\_05073\]](#page-82-0) [\[SRS\\_Fr\\_05090\]](#page-61-1) [\[SRS\\_Fr\\_05095\]](#page-62-1) [\[SRS\\_Fr\\_05098\]](#page-81-1) [\[SRS\\_Fr\\_05172\]](#page-81-2) [\[SRS\\_Fr\\_05206\]](#page-48-1) [\[SRS\\_Fr\\_05226\]](#page-60-1) [\[SRS\\_Fr\\_15006\]](#page-45-1)

[\[SRS\\_Fr\\_05168\]](#page-77-1) [\[SRS\\_Fr\\_05207\]](#page-56-1) [\[SRS\\_Fr\\_05208\]](#page-57-0)

[\[SRS\\_Fr\\_05175\]](#page-41-0) [\[SRS\\_Fr\\_05200\]](#page-41-1) [\[SRS\\_Fr\\_05201\]](#page-42-0) [\[SRS\\_Fr\\_05202\]](#page-42-1) [\[SRS\\_Fr\\_05203\]](#page-42-2) [\[SRS\\_Fr\\_05204\]](#page-43-0)

4

**Requirement Description Satisfied by**

<span id="page-87-1"></span>**[RS\_BRF\_01760]** AUTOSAR communication shall

<span id="page-87-2"></span>**[RS\_BRF\_02144]** AUTOSAR diagnostic shall provide

<span id="page-87-0"></span>**[RS\_BRF\_02168]** AUTOSAR diagnostics shall provide a

<span id="page-87-3"></span>**[RS\_BRF\_02224]** AUTOSAR shall support run-time

external testers

hardware tests

support the standardized transport protocol for Diagnostics on FlexRay

standardized diagnostic services for

central classification and handling of abnormal operative conditions

<span id="page-88-0"></span>**6 References**

<span id="page-88-2"></span>[2] Glossary

<span id="page-88-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-88-4"></span>[4] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

<span id="page-88-3"></span>[3] FlexRay Protocol Specification <http://www.flexray.com>

AUTOSAR\_FO\_TPS\_StandardizationTemplate

89 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

<span id="page-89-0"></span>**A Change history of AUTOSAR traceable items**

[\[SRS\\_Fr\\_05000\]](#page-17-2) Synchronous SW Modules shall be supported [\[SRS\\_Fr\\_05001\]](#page-17-1) Asynchronous SW Modules shall be supported

global time

layers.

[\[SRS\\_Fr\\_05010\]](#page-27-0) Each PDU shall have one PDU-ID

[\[SRS\\_Fr\\_05013\]](#page-31-0) The local Memory Space shall be initialized

FlexRay CC

[\[SRS\\_Fr\\_05019\]](#page-67-0) FlexRay Global Time shall be provided [\[SRS\\_Fr\\_05022\]](#page-36-0) FlexRay CC POC Status shall be available

configuration

[\[SRS\\_Fr\\_05033\]](#page-63-2) Tick Conversion shall be provided

[\[SRS\\_Fr\\_05031\]](#page-32-1) A FlexRay CC shall be initialized and configured

[\[SRS\\_Fr\\_05003\]](#page-19-1) Slot/Cycle Multiplexing shall be supported

[\[SRS\\_Fr\\_05005\]](#page-45-0) The CC Hardware FIFO Mechanism shall be supported [\[SRS\\_Fr\\_05006\]](#page-79-3) Abstraction of FlexRay-Specific Features shall be provided

[\[SRS\\_Fr\\_05011\]](#page-50-1) Initialization of the Low-Level Parameters shall be available

[\[SRS\\_Fr\\_05016\]](#page-40-0) A FlexRay CC Communication shall be aborted when wanted

[\[SRS\\_Fr\\_05027\]](#page-39-0) A PDU shall be transmitted via the FlexRay communication system

[\[SRS\\_Fr\\_05034\]](#page-32-0) The configuration data shall be modifiable by a Flashing Process

[\[SRS\\_Fr\\_05039\]](#page-37-1) The Operation Mode of a FlexRay Transceiver shall be set

another one in Normal Active Mode

5

90 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

pattern on a channel or CC

[\[SRS\\_Fr\\_05008\]](#page-46-1) FlexRay 2.1 and 3.0 Hardware shall be supported

**TOSAR Release R22-11**

<span id="page-89-2"></span>**A.1.1 Added Traceables in R22-11**

**Number Heading**

[\[SRS\\_Fr\\_05002\]](#page-18-0)

[\[SRS\\_Fr\\_05004\]](#page-26-1)

[\[SRS\\_Fr\\_05007\]](#page-28-0)

[\[SRS\\_Fr\\_05009\]](#page-80-3)

[\[SRS\\_Fr\\_05015\]](#page-34-0)

[\[SRS\\_Fr\\_05018\]](#page-34-1)

[\[SRS\\_Fr\\_05024\]](#page-47-0)

[\[SRS\\_Fr\\_05042\]](#page-33-0)

<span id="page-89-1"></span>**A.1 Traceable item history of this document according to AU-**

FlexRay Interface and FlexRay Driver shall operated synchronized to the

The FlexRay Interface shall provide a PDU-based data API to all upper

The FlexRay Interface shall be able to communicate with at least four

The FlexRay Interface shall allocate the needed memory space only once

The FlexRay Interface shall provide a software interface to start-up a specific

The FlexRay Interface shall provide a software interface to send a wake-up

The software interface of the Driver shall be independent of the CC buffers'

The FlexRay Interface shall allow switching from one configuration to

FlexRay CCs via the appropriate FlexRay Driver(s)

for a PDU sent multiple times in the FlexRay matrix

[\[SRS\\_Fr\\_05012\]](#page-51-0) Initialization of the FlexRay CC Transmit/Receive Buffers shall be available

4

rate and offset correction terms to a specific Cluster

The FlexRay software modules shall provide a software interface to apply

Configuration of the FlexRay Interface shall be done at System Configuration

The FlexRay Driver shall be able to communicate with at least four FlexRay

The FlexRay Driver shall raise an error if the FlexRay Time Services function

The FlexRay Driver shall raise an error if the FlexRay Time Services function

The FlexRay Transport Layer shall be configured to be compliant with the

The FlexRay Transport Layer software module shall be located between the

The FlexRay Transport Layer implementation shall be independent of the

The FlexRay Transport Layer shall support at least 32 logical FlexRay

The FlexRay Transport Layer services shall not be operational before

The FlexRay Transport Layer shall support per connection the ISO 10681-2 /

Transport Layer active connections being used concurrently

is called after the communication of the CC is halted or aborted

is called after the communication of the CC is Out of Sync

The configuration of the FlexRay Driver shall be defined at system

**Number Heading**

[\[SRS\\_Fr\\_05053\]](#page-63-1)

[\[SRS\\_Fr\\_05056\]](#page-80-2)

[\[SRS\\_Fr\\_05058\]](#page-49-0)

[\[SRS\\_Fr\\_05065\]](#page-44-1)

[\[SRS\\_Fr\\_05071\]](#page-68-0)

[\[SRS\\_Fr\\_05072\]](#page-68-1)

[\[SRS\\_Fr\\_05073\]](#page-82-0)

[\[SRS\\_Fr\\_05074\]](#page-82-1)

[\[SRS\\_Fr\\_05075\]](#page-82-2)

[\[SRS\\_Fr\\_05076\]](#page-83-1)

[\[SRS\\_Fr\\_05089\]](#page-61-0)

[\[SRS\\_Fr\\_05090\]](#page-61-1)

[\[SRS\\_Fr\\_05044\]](#page-64-1) CC's Absolute Timer shall be provided [\[SRS\\_Fr\\_05046\]](#page-65-0) Absolute Alarms of a CC shall be enabled [\[SRS\\_Fr\\_05047\]](#page-65-1) Absolute Alarms of a CC shall be disabled

[\[SRS\\_Fr\\_05048\]](#page-65-2) Absolute Alarms of a CC shall be acknowledged

[\[SRS\\_Fr\\_05051\]](#page-66-2) Relative Alarms of a CC shall be acknowledged [\[SRS\\_Fr\\_05052\]](#page-67-1) Cycle Length in Macroticks shall be provided

[\[SRS\\_Fr\\_05055\]](#page-20-0) Timer Interrupts during Shutdown shall be avoided

[\[SRS\\_Fr\\_05059\]](#page-49-1) The Driver shall be configure the CC's transmit/receive buffers

[\[SRS\\_Fr\\_05063\]](#page-40-1) A FlexRay CC Communication shall be halted when wanted

[\[SRS\\_Fr\\_05060\]](#page-29-0) Scheduling of Copy Operation into/from FlexRay CC shall be possible

[\[SRS\\_Fr\\_05064\]](#page-44-2) Abstraction of FlexRay CC-specific Implementation shall be provided

configuration time.

CCs of the same type

ISO 10681-2 specification

network configuration

initializing the module.

[\[SRS\\_Fr\\_05088\]](#page-60-0) FlexRay Transport Layer's variables shall be initialized

[\[SRS\\_Fr\\_05077\]](#page-59-1) Each N-SDU shall have a unique identifier

PDU Router and the FlexRay Interface

ISO 15765-2 service N\_ChangeParameter

5

91 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

[\[SRS\\_Fr\\_05061\]](#page-30-1) NM Vector feature shall be supported

[\[SRS\\_Fr\\_05066\]](#page-47-1) L-SDU-Based API shall be available

[\[SRS\\_Fr\\_05049\]](#page-66-0) Relative Alarms of a CC shall be enabled [\[SRS\\_Fr\\_05050\]](#page-66-1) Relative Alarms of a CC shall be disabled

Time

4

[\[SRS\\_Fr\\_05106\]](#page-53-1) The Buffer of a specific CC in Normal Active Mode shall be reconfigurable

The FlexRay Transport Layer shall support the dynamic bandwidth control

The FlexRay Driver shall provide a software interface to start-up a specific

The FlexRay Driver shall provide services to handle interrupts of a FlexRay

The transceiver driver package shall include a description file with the basic information needed to configure the driver for a given bus and the supported

The FlexRay Transceiver Driver shall support the configuration for more than

The FlexRay Transceiver Driver shall support the configuration sequence of

The FlexRay Transceiver Driver shall support the compile time configuration of one notification to a higher layer for change notification for "wake-up by

The FlexRay Transceiver Driver shall provide an API to initialize the driver

The FlexRay Transceiver Driver shall support a notification to inform higher

The FlexRay Transceiver Driver shall support situations where a wake-up by bus occurs at the same moment the transition to standby/sleep is executed

The FlexRay Transceiver Driver shall support an API to enable and disable

The FlexRay Interface shall be able to communicate with at least four

[\[SRS\\_Fr\\_05093\]](#page-62-0) A cancellation service of transmission shal be provided at any time

[\[SRS\\_Fr\\_05096\]](#page-31-1) Communication controllers shall be assigned to FlexRay Driver.

[\[SRS\\_Fr\\_05114\]](#page-55-1) A FlexRay CC Communication shall be aborted when wanted [\[SRS\\_Fr\\_05115\]](#page-56-0) The FlexRay CC Communication shall be halted when wanted

[\[SRS\\_Fr\\_05117\]](#page-52-0) A Wake-Up Pattern shall be sent on a specific channel of a CC

[\[SRS\\_Fr\\_05123\]](#page-83-0) The Configuration shall be modifiable by a Flashing Process

[\[SRS\\_Fr\\_05130\]](#page-28-2) The FlexRay Interface shall support PDU transmission buffer queues

one transceiver type as well as for more than one Cluster

Communication Controller. [\[SRS\\_Fr\\_05126\]](#page-27-1) PDU Update/Valid Information shall be handled

**Number Heading**

mechanism

FlexRay Drivers [\[SRS\\_Fr\\_05098\]](#page-81-1) ISO 15765-2 specifications shall be used

FlexRay CC

[\[SRS\\_Fr\\_05116\]](#page-50-0) Initialization of FlexRay CC shall be available

[\[SRS\\_Fr\\_05120\]](#page-52-1) FlexRay CC POC Status shall be provided [\[SRS\\_Fr\\_05121\]](#page-53-0) FlexRay CC Sync State shall be provided

notifications.

bus" events.

by the driver.

internally.

the AUTOSAR stack. [\[SRS\\_Fr\\_05135\]](#page-76-1) Active FlexRay Stars shall be supported

[\[SRS\\_Fr\\_05138\]](#page-71-1) The FlexRay Transceiver Driver API shall be synchronous. [\[SRS\\_Fr\\_05144\]](#page-73-0) The FlexRay Transceiver Wake-up Reason shall be provided

layers about the wake-up by bus.

the wake-up notification for each bus separately. 5

92 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

[\[SRS\\_Fr\\_05095\]](#page-62-1)

[\[SRS\\_Fr\\_05097\]](#page-28-1)

[\[SRS\\_Fr\\_05109\]](#page-51-1)

[\[SRS\\_Fr\\_05125\]](#page-55-0)

[\[SRS\\_Fr\\_05131\]](#page-69-1)

[\[SRS\\_Fr\\_05132\]](#page-69-2)

[\[SRS\\_Fr\\_05134\]](#page-70-1)

[\[SRS\\_Fr\\_05136\]](#page-70-0)

[\[SRS\\_Fr\\_05137\]](#page-71-0)

[\[SRS\\_Fr\\_05147\]](#page-74-0)

[\[SRS\\_Fr\\_05148\]](#page-75-1)

[\[SRS\\_Fr\\_05149\]](#page-75-0)

4

rate and offset correction terms to a specific CC

[\[SRS\\_Fr\\_05161\]](#page-36-1) Pending Wake-up Events of a Transceiver shall be cleared if necessary [\[SRS\\_Fr\\_05166\]](#page-72-0) It shall be possible to set the FlexRay Transceiver Operation Mode

Monitoring Concept and Concept Reliability)

[\[SRS\\_Fr\\_05172\]](#page-81-2) ISO 10681-2 or ISO 15765-2 or both Specifications shall be selected

FlexRay Communication Controller.

[\[SRS\\_Fr\\_05200\]](#page-41-1) The Error Information in Transmitted Frame shall be available [\[SRS\\_Fr\\_05201\]](#page-42-0) The Error Information in Received Frame shall be available

[\[SRS\\_Fr\\_05204\]](#page-43-0) A Checking Function of L-PDU Length shall be customizabled

[\[SRS\\_Fr\\_05209\]](#page-57-1) An API to Detect Error Information in NIT shall be provided [\[SRS\\_Fr\\_05210\]](#page-58-1) Criteria on Validness of Received Frame shall be provided [\[SRS\\_Fr\\_05211\]](#page-58-0) Hardware Checking Function on CC shall be available [\[SRS\\_Fr\\_05212\]](#page-78-0) The Errors in Bus Driver shall be detected and notified

[\[SRS\\_Fr\\_05205\]](#page-48-0) The FlexRay Driver shall provide an API that cancels transmit request [\[SRS\\_Fr\\_05206\]](#page-48-1) FlexRay Driver shall provide a method that reinitializes CC's functionality [\[SRS\\_Fr\\_05207\]](#page-56-1) An API to Detect Error Information in Transmitted Frame shal be provided [\[SRS\\_Fr\\_05208\]](#page-57-0) An API to Detect Error Information in Received Frame shall be provided

5

93 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

[\[SRS\\_Fr\\_05170\]](#page-38-1) PDUs received via the FlexRay communication system shall be retrieved

[\[SRS\\_Fr\\_05167\]](#page-73-1) The FlexRay Transceiver Operation Mode shall be provided

[\[SRS\\_Fr\\_05169\]](#page-19-0) Timer Interrupts during Start-up shall be avoided

[\[SRS\\_Fr\\_05171\]](#page-39-1) A PDU Transmit Confirmation shall be provided

[\[SRS\\_Fr\\_05175\]](#page-41-0) The Error Informations shall be provided

[\[SRS\\_Fr\\_05202\]](#page-42-1) The Error Information in NIT shall be available

[\[SRS\\_Fr\\_05203\]](#page-42-2) The Error Information in Bus Driver shall be available

[\[SRS\\_Fr\\_05157\]](#page-37-0) The Operation Mode of a FlexRay Transceiver shall be available

requirements internally.

available

The FlexRay Transceiver Driver shall support the AUTOSAR ECU state manager in a way that a safe system startup and shutdown is possible.

transceiver and the reaction of the transceiver for correctness.

The FlexRay Transceiver Driver shall check the control communication to the

The FlexRay Transceiver Driver shall handle the transceiver-specific timing

The FlexRay software modules shall provide a software interface to apply

The wake-up reason of a specific FlexRay Transceiver device shall be

The FlexRay Interface shall provide a software interface to enable the

The FlexRay Interface shall provide a software interface to disable the

FlexRay Transceiver Error State shall be indicated (modify according to

The FlexRay Interface shall provide services to handle interrupts of a

wake-up indication of a specific FlexRay Transceiver device

wake-up indication of a specific FlexRay Transceiver device.

**Number Heading**

[\[SRS\\_Fr\\_05150\]](#page-76-0)

[\[SRS\\_Fr\\_05151\]](#page-77-0)

[\[SRS\\_Fr\\_05152\]](#page-84-2)

[\[SRS\\_Fr\\_05156\]](#page-64-0)

[\[SRS\\_Fr\\_05158\]](#page-35-2)

[\[SRS\\_Fr\\_05159\]](#page-35-1)

[\[SRS\\_Fr\\_05160\]](#page-35-0)

[\[SRS\\_Fr\\_05168\]](#page-77-1)

[\[SRS\\_Fr\\_05174\]](#page-38-0)

4

[\[SRS\\_Fr\\_05215\]](#page-29-1) The FlexRay Interface shall provide an API that cancels transmit request [\[SRS\\_Fr\\_05216\]](#page-20-1) An API to query the FlexRay Rate and Offset Correction shall be created

[\[SRS\\_Fr\\_05222\]](#page-59-2) The Transceiver Rx-Only Mode via FR State Manager shall be supported

**Table A.1: Added Traceables in R22-11**

94 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

status in BD to ensure the hardware is working properly

The FlexRay Transceiver Driver's initialization function shall check error

FlexRay Transceiver Driver shall provide a method that reinitializes BD's

An API to report FlexRay Status Data for number of Sync Frames shall be

An API to report FlexRay Status Data for list of Sync Frame IDs shall be

Hardware Message ID Filter Mechanism according to the FlexRay Protocol

Time Triggered Master mode provided by FlexRay 3.0 Communication

FlexRay Network Management Scheduling Timing Window Relief shall be

**Number Heading**

functionality

created

created

available

<span id="page-93-0"></span>**A.1.2 Changed Traceables in R22-11**

<span id="page-93-1"></span>**A.1.3 Deleted Traceables in R22-11**

[\[SRS\\_Fr\\_05219\]](#page-22-0) FlexRay Key Slot Mode shall be supported

[\[SRS\\_Fr\\_05223\]](#page-23-1) The number of Startup Frames shall be available [\[SRS\\_Fr\\_05224\]](#page-24-0) Payload Preamble Indicator Bit shall be supported [\[SRS\\_Fr\\_05225\]](#page-24-1) The CHI Command shall be called at any time [\[SRS\\_Fr\\_05226\]](#page-60-1) Transport Connection Properties "ISO 10681-2"

[\[SRS\\_Fr\\_05220\]](#page-23-0) The buffer shall be immediatly accessible for read operations [\[SRS\\_Fr\\_05221\]](#page-25-0) The Job list Execution shall be triggered by a synchronized task

Specification 3.0 shall be supported

Controller shall be available [\[SRS\\_Fr\\_15009\]](#page-47-2) Dynamic LPdu payload length shall be supported

[\[SRS\\_Fr\\_15106\]](#page-54-0) A CC Buffer reconfiguration shall be possible at runtime

[\[SRS\\_Fr\\_05213\]](#page-78-1)

[\[SRS\\_Fr\\_05214\]](#page-78-2)

[\[SRS\\_Fr\\_05217\]](#page-21-0)

[\[SRS\\_Fr\\_05218\]](#page-21-1)

[\[SRS\\_Fr\\_15006\]](#page-45-1)

[\[SRS\\_Fr\\_15007\]](#page-46-0)

[\[SRS\\_Fr\\_15060\]](#page-30-0)

none

none

<span id="page-94-0"></span>**A.2 Traceable item history of this document according to AU-**

FlexRay Interface and FlexRay Driver shall operated synchronized to the

The FlexRay Interface shall provide a PDU-based data API to all upper

The FlexRay Interface shall be able to communicate with at least four

The FlexRay Interface shall allocate the needed memory space only once

The FlexRay Interface shall provide a software interface to start-up a specific

The FlexRay Interface shall provide a software interface to send a wake-up

The software interface of the Driver shall be independent of the CC buffers'

The FlexRay Interface shall allow switching from one configuration to

FlexRay CCs via the appropriate FlexRay Driver(s)

for a PDU sent multiple times in the FlexRay matrix

[\[SRS\\_Fr\\_05012\]](#page-51-0) Initialization of the FlexRay CC Transmit/Receive Buffers shall be available

**TOSAR Release R23-11**

[\[SRS\\_Fr\\_05000\]](#page-17-2) Synchronous SW Modules shall be supported [\[SRS\\_Fr\\_05001\]](#page-17-1) Asynchronous SW Modules shall be supported

global time

layers.

[\[SRS\\_Fr\\_05010\]](#page-27-0) Each PDU shall have one PDU-ID

[\[SRS\\_Fr\\_05013\]](#page-31-0) The local Memory Space shall be initialized

FlexRay CC

[\[SRS\\_Fr\\_05019\]](#page-67-0) FlexRay Global Time shall be provided [\[SRS\\_Fr\\_05022\]](#page-36-0) FlexRay CC POC Status shall be available

configuration

[\[SRS\\_Fr\\_05044\]](#page-64-1) CC's Absolute Timer shall be provided

[\[SRS\\_Fr\\_05033\]](#page-63-2) Tick Conversion shall be provided

[\[SRS\\_Fr\\_05031\]](#page-32-1) A FlexRay CC shall be initialized and configured

[\[SRS\\_Fr\\_05003\]](#page-19-1) Slot/Cycle Multiplexing shall be supported

[\[SRS\\_Fr\\_05005\]](#page-45-0) The CC Hardware FIFO Mechanism shall be supported [\[SRS\\_Fr\\_05006\]](#page-79-3) Abstraction of FlexRay-Specific Features shall be provided

[\[SRS\\_Fr\\_05011\]](#page-50-1) Initialization of the Low-Level Parameters shall be available

[\[SRS\\_Fr\\_05016\]](#page-40-0) A FlexRay CC Communication shall be aborted when wanted

[\[SRS\\_Fr\\_05027\]](#page-39-0) A PDU shall be transmitted via the FlexRay communication system

[\[SRS\\_Fr\\_05034\]](#page-32-0) The configuration data shall be modifiable by a Flashing Process

[\[SRS\\_Fr\\_05039\]](#page-37-1) The Operation Mode of a FlexRay Transceiver shall be set

another one in Normal Active Mode

5

95 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

pattern on a channel or CC

[\[SRS\\_Fr\\_05008\]](#page-46-1) FlexRay 2.1 and 3.0 Hardware shall be supported

<span id="page-94-1"></span>**A.2.1 Added Requirements in R23-11**

**Number Heading**

[\[SRS\\_Fr\\_05002\]](#page-18-0)

[\[SRS\\_Fr\\_05004\]](#page-26-1)

[\[SRS\\_Fr\\_05007\]](#page-28-0)

[\[SRS\\_Fr\\_05009\]](#page-80-3)

[\[SRS\\_Fr\\_05015\]](#page-34-0)

[\[SRS\\_Fr\\_05018\]](#page-34-1)

[\[SRS\\_Fr\\_05024\]](#page-47-0)

[\[SRS\\_Fr\\_05042\]](#page-33-0)

4

rate and offset correction terms to a specific Cluster

The FlexRay software modules shall provide a software interface to apply

Configuration of the FlexRay Interface shall be done at System Configuration

The FlexRay Driver shall be able to communicate with at least four FlexRay

The FlexRay Driver shall raise an error if the FlexRay Time Services function

The FlexRay Driver shall raise an error if the FlexRay Time Services function

The FlexRay Transport Layer shall be configured to be compliant with the

The FlexRay Transport Layer software module shall be located between the

The FlexRay Transport Layer implementation shall be independent of the

The FlexRay Transport Layer shall support at least 32 logical FlexRay

The FlexRay Transport Layer services shall not be operational before

The FlexRay Transport Layer shall support per connection the ISO 10681-2 /

Transport Layer active connections being used concurrently

is called after the communication of the CC is halted or aborted

is called after the communication of the CC is Out of Sync

The configuration of the FlexRay Driver shall be defined at system

**Number Heading**

[\[SRS\\_Fr\\_05053\]](#page-63-1)

[\[SRS\\_Fr\\_05056\]](#page-80-2)

[\[SRS\\_Fr\\_05058\]](#page-49-0)

[\[SRS\\_Fr\\_05065\]](#page-44-1)

[\[SRS\\_Fr\\_05071\]](#page-68-0)

[\[SRS\\_Fr\\_05072\]](#page-68-1)

[\[SRS\\_Fr\\_05073\]](#page-82-0)

[\[SRS\\_Fr\\_05074\]](#page-82-1)

[\[SRS\\_Fr\\_05075\]](#page-82-2)

[\[SRS\\_Fr\\_05076\]](#page-83-1)

[\[SRS\\_Fr\\_05089\]](#page-61-0)

[\[SRS\\_Fr\\_05090\]](#page-61-1)

[\[SRS\\_Fr\\_05046\]](#page-65-0) Absolute Alarms of a CC shall be enabled [\[SRS\\_Fr\\_05047\]](#page-65-1) Absolute Alarms of a CC shall be disabled

[\[SRS\\_Fr\\_05049\]](#page-66-0) Relative Alarms of a CC shall be enabled [\[SRS\\_Fr\\_05050\]](#page-66-1) Relative Alarms of a CC shall be disabled

Time

[\[SRS\\_Fr\\_05048\]](#page-65-2) Absolute Alarms of a CC shall be acknowledged

[\[SRS\\_Fr\\_05051\]](#page-66-2) Relative Alarms of a CC shall be acknowledged [\[SRS\\_Fr\\_05052\]](#page-67-1) Cycle Length in Macroticks shall be provided

[\[SRS\\_Fr\\_05055\]](#page-20-0) Timer Interrupts during Shutdown shall be avoided

[\[SRS\\_Fr\\_05059\]](#page-49-1) The Driver shall be configure the CC's transmit/receive buffers

[\[SRS\\_Fr\\_05063\]](#page-40-1) A FlexRay CC Communication shall be halted when wanted

[\[SRS\\_Fr\\_05060\]](#page-29-0) Scheduling of Copy Operation into/from FlexRay CC shall be possible

[\[SRS\\_Fr\\_05064\]](#page-44-2) Abstraction of FlexRay CC-specific Implementation shall be provided

configuration time.

CCs of the same type

ISO 10681-2 specification

network configuration

initializing the module.

[\[SRS\\_Fr\\_05088\]](#page-60-0) FlexRay Transport Layer's variables shall be initialized

[\[SRS\\_Fr\\_05077\]](#page-59-1) Each N-SDU shall have a unique identifier

PDU Router and the FlexRay Interface

ISO 15765-2 service N\_ChangeParameter [\[SRS\\_Fr\\_05093\]](#page-62-0) A cancellation service of transmission shal be provided at any time

5

96 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

[\[SRS\\_Fr\\_05061\]](#page-30-1) NM Vector feature shall be supported

[\[SRS\\_Fr\\_05066\]](#page-47-1) L-SDU-Based API shall be available

4

[\[SRS\\_Fr\\_05106\]](#page-53-1) The Buffer of a specific CC in Normal Active Mode shall be reconfigurable

[\[SRS\\_Fr\\_05096\]](#page-31-1) Communication controllers shall be assigned to FlexRay Driver.

[\[SRS\\_Fr\\_05114\]](#page-55-1) A FlexRay CC Communication shall be aborted when wanted [\[SRS\\_Fr\\_05115\]](#page-56-0) The FlexRay CC Communication shall be halted when wanted

[\[SRS\\_Fr\\_05117\]](#page-52-0) A Wake-Up Pattern shall be sent on a specific channel of a CC

[\[SRS\\_Fr\\_05123\]](#page-83-0) The Configuration shall be modifiable by a Flashing Process

[\[SRS\\_Fr\\_05130\]](#page-28-2) The FlexRay Interface shall support PDU transmission buffer queues

one transceiver type as well as for more than one Cluster

Communication Controller. [\[SRS\\_Fr\\_05126\]](#page-27-1) PDU Update/Valid Information shall be handled

The FlexRay Transport Layer shall support the dynamic bandwidth control

The FlexRay Driver shall provide a software interface to start-up a specific

The FlexRay Driver shall provide services to handle interrupts of a FlexRay

The transceiver driver package shall include a description file with the basic information needed to configure the driver for a given bus and the supported

The FlexRay Transceiver Driver shall support the configuration for more than

The FlexRay Transceiver Driver shall support the configuration sequence of

The FlexRay Transceiver Driver shall support the compile time configuration of one notification to a higher layer for change notification for "wake-up by

The FlexRay Transceiver Driver shall provide an API to initialize the driver

The FlexRay Transceiver Driver shall support a notification to inform higher

The FlexRay Transceiver Driver shall support situations where a wake-up by bus occurs at the same moment the transition to standby/sleep is executed

The FlexRay Transceiver Driver shall support an API to enable and disable

The FlexRay Interface shall be able to communicate with at least four

**Number Heading**

mechanism

FlexRay Drivers [\[SRS\\_Fr\\_05098\]](#page-81-1) ISO 15765-2 specifications shall be used

FlexRay CC

[\[SRS\\_Fr\\_05116\]](#page-50-0) Initialization of FlexRay CC shall be available

[\[SRS\\_Fr\\_05120\]](#page-52-1) FlexRay CC POC Status shall be provided [\[SRS\\_Fr\\_05121\]](#page-53-0) FlexRay CC Sync State shall be provided

notifications.

bus" events.

by the driver.

internally.

the AUTOSAR stack. [\[SRS\\_Fr\\_05135\]](#page-76-1) Active FlexRay Stars shall be supported

[\[SRS\\_Fr\\_05138\]](#page-71-1) The FlexRay Transceiver Driver API shall be synchronous. [\[SRS\\_Fr\\_05144\]](#page-73-0) The FlexRay Transceiver Wake-up Reason shall be provided

layers about the wake-up by bus.

the wake-up notification for each bus separately. 5

97 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

[\[SRS\\_Fr\\_05095\]](#page-62-1)

[\[SRS\\_Fr\\_05097\]](#page-28-1)

[\[SRS\\_Fr\\_05109\]](#page-51-1)

[\[SRS\\_Fr\\_05125\]](#page-55-0)

[\[SRS\\_Fr\\_05131\]](#page-69-1)

[\[SRS\\_Fr\\_05132\]](#page-69-2)

[\[SRS\\_Fr\\_05134\]](#page-70-1)

[\[SRS\\_Fr\\_05136\]](#page-70-0)

[\[SRS\\_Fr\\_05137\]](#page-71-0)

[\[SRS\\_Fr\\_05147\]](#page-74-0)

[\[SRS\\_Fr\\_05148\]](#page-75-1)

[\[SRS\\_Fr\\_05149\]](#page-75-0)

4

rate and offset correction terms to a specific CC

[\[SRS\\_Fr\\_05161\]](#page-36-1) Pending Wake-up Events of a Transceiver shall be cleared if necessary [\[SRS\\_Fr\\_05166\]](#page-72-0) It shall be possible to set the FlexRay Transceiver Operation Mode

Monitoring Concept and Concept Reliability)

[\[SRS\\_Fr\\_05172\]](#page-81-2) ISO 10681-2 or ISO 15765-2 or both Specifications shall be selected

FlexRay Communication Controller.

[\[SRS\\_Fr\\_05200\]](#page-41-1) The Error Information in Transmitted Frame shall be available [\[SRS\\_Fr\\_05201\]](#page-42-0) The Error Information in Received Frame shall be available

[\[SRS\\_Fr\\_05204\]](#page-43-0) A Checking Function of L-PDU Length shall be customizabled

[\[SRS\\_Fr\\_05209\]](#page-57-1) An API to Detect Error Information in NIT shall be provided [\[SRS\\_Fr\\_05210\]](#page-58-1) Criteria on Validness of Received Frame shall be provided [\[SRS\\_Fr\\_05211\]](#page-58-0) Hardware Checking Function on CC shall be available [\[SRS\\_Fr\\_05212\]](#page-78-0) The Errors in Bus Driver shall be detected and notified

[\[SRS\\_Fr\\_05205\]](#page-48-0) The FlexRay Driver shall provide an API that cancels transmit request [\[SRS\\_Fr\\_05206\]](#page-48-1) FlexRay Driver shall provide a method that reinitializes CC's functionality [\[SRS\\_Fr\\_05207\]](#page-56-1) An API to Detect Error Information in Transmitted Frame shal be provided [\[SRS\\_Fr\\_05208\]](#page-57-0) An API to Detect Error Information in Received Frame shall be provided

5

98 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

[\[SRS\\_Fr\\_05170\]](#page-38-1) PDUs received via the FlexRay communication system shall be retrieved

[\[SRS\\_Fr\\_05167\]](#page-73-1) The FlexRay Transceiver Operation Mode shall be provided

[\[SRS\\_Fr\\_05169\]](#page-19-0) Timer Interrupts during Start-up shall be avoided

[\[SRS\\_Fr\\_05171\]](#page-39-1) A PDU Transmit Confirmation shall be provided

[\[SRS\\_Fr\\_05175\]](#page-41-0) The Error Informations shall be provided

[\[SRS\\_Fr\\_05202\]](#page-42-1) The Error Information in NIT shall be available

[\[SRS\\_Fr\\_05203\]](#page-42-2) The Error Information in Bus Driver shall be available

[\[SRS\\_Fr\\_05157\]](#page-37-0) The Operation Mode of a FlexRay Transceiver shall be available

requirements internally.

available

The FlexRay Transceiver Driver shall support the AUTOSAR ECU state manager in a way that a safe system startup and shutdown is possible.

transceiver and the reaction of the transceiver for correctness.

The FlexRay Transceiver Driver shall check the control communication to the

The FlexRay Transceiver Driver shall handle the transceiver-specific timing

The FlexRay software modules shall provide a software interface to apply

The wake-up reason of a specific FlexRay Transceiver device shall be

The FlexRay Interface shall provide a software interface to enable the

The FlexRay Interface shall provide a software interface to disable the

FlexRay Transceiver Error State shall be indicated (modify according to

The FlexRay Interface shall provide services to handle interrupts of a

wake-up indication of a specific FlexRay Transceiver device

wake-up indication of a specific FlexRay Transceiver device.

**Number Heading**

[\[SRS\\_Fr\\_05150\]](#page-76-0)

[\[SRS\\_Fr\\_05151\]](#page-77-0)

[\[SRS\\_Fr\\_05152\]](#page-84-2)

[\[SRS\\_Fr\\_05156\]](#page-64-0)

[\[SRS\\_Fr\\_05158\]](#page-35-2)

[\[SRS\\_Fr\\_05159\]](#page-35-1)

[\[SRS\\_Fr\\_05160\]](#page-35-0)

[\[SRS\\_Fr\\_05168\]](#page-77-1)

[\[SRS\\_Fr\\_05174\]](#page-38-0)

4

[\[SRS\\_Fr\\_05215\]](#page-29-1) The FlexRay Interface shall provide an API that cancels transmit request [\[SRS\\_Fr\\_05216\]](#page-20-1) An API to query the FlexRay Rate and Offset Correction shall be created

[\[SRS\\_Fr\\_05222\]](#page-59-2) The Transceiver Rx-Only Mode via FR State Manager shall be supported

**Table A.2: Added Requirements in R23-11**

99 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

status in BD to ensure the hardware is working properly

The FlexRay Transceiver Driver's initialization function shall check error

FlexRay Transceiver Driver shall provide a method that reinitializes BD's

An API to report FlexRay Status Data for number of Sync Frames shall be

An API to report FlexRay Status Data for list of Sync Frame IDs shall be

Hardware Message ID Filter Mechanism according to the FlexRay Protocol

Time Triggered Master mode provided by FlexRay 3.0 Communication

FlexRay Network Management Scheduling Timing Window Relief shall be

**Number Heading**

functionality

created

created

available

<span id="page-98-0"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-98-1"></span>**A.2.3 Deleted Requirements in R23-11**

[\[SRS\\_Fr\\_05219\]](#page-22-0) FlexRay Key Slot Mode shall be supported

[\[SRS\\_Fr\\_05223\]](#page-23-1) The number of Startup Frames shall be available [\[SRS\\_Fr\\_05224\]](#page-24-0) Payload Preamble Indicator Bit shall be supported [\[SRS\\_Fr\\_05225\]](#page-24-1) The CHI Command shall be called at any time [\[SRS\\_Fr\\_05226\]](#page-60-1) Transport Connection Properties "ISO 10681-2"

[\[SRS\\_Fr\\_05220\]](#page-23-0) The buffer shall be immediatly accessible for read operations [\[SRS\\_Fr\\_05221\]](#page-25-0) The Job list Execution shall be triggered by a synchronized task

Specification 3.0 shall be supported

Controller shall be available [\[SRS\\_Fr\\_15009\]](#page-47-2) Dynamic LPdu payload length shall be supported

[\[SRS\\_Fr\\_15106\]](#page-54-0) A CC Buffer reconfiguration shall be possible at runtime

[\[SRS\\_Fr\\_05213\]](#page-78-1)

[\[SRS\\_Fr\\_05214\]](#page-78-2)

[\[SRS\\_Fr\\_05217\]](#page-21-0)

[\[SRS\\_Fr\\_05218\]](#page-21-1)

[\[SRS\\_Fr\\_15006\]](#page-45-1)

[\[SRS\\_Fr\\_15007\]](#page-46-0)

[\[SRS\\_Fr\\_15060\]](#page-30-0)

none

none

<span id="page-99-0"></span>**A.3 Traceable item history of this document according to AU-**

The FlexRay Transport Layer shall support at least 32 logical FlexRay

Transport Layer active connections being used concurrently

**Table A.3: Changed Requirements in R24-11**

100 of 100 Document ID 5: AUTOSAR\_CP\_RS\_FlexRay

**TOSAR Release R24-11**

<span id="page-99-2"></span>**A.3.2 Changed Requirements in R24-11**

<span id="page-99-3"></span>**A.3.3 Deleted Requirements in R24-11**

[\[SRS\\_Fr\\_05003\]](#page-19-1) Slot/Cycle Multiplexing shall be supported

**Number Heading**

[\[SRS\\_Fr\\_05076\]](#page-83-1)

<span id="page-99-1"></span>**A.3.1 Added Requirements in R24-11**

none

none