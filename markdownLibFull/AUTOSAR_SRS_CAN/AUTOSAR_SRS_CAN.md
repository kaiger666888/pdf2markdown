AUTOSAR CP Release 4.4.0

1 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

**Document Change History**

Added requirements for

Removed half-duplex mode from

 Added method to obtain error active/passive state of a CAN

Added requirements for CAN FD

Removed requirements for transmit

Revised DLC checks depending on

 Corrected requirement for: "Do not send WUF as First Message on the

 Support for 29bit Mixed Addressing Wakeup by bus callback shall be synchronous or asynchronous depending on the hardware Advanced transmit buffer handling

Added high level requirements for

Added improvement of transmit

padding configuration

Bus after BusOff" Editorial changes

partial networking

buffer handling

Added full duplex support

BusMirroring

Editorial changes

CanTp

support

cancellation

**Date Release Changed by Change Description**

Document Title Requirements on CAN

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

**Document Identification No** 001

**Document Status** Final

**Part of Standard Release** 4.4.0

2016-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

AUTOSAR CP Release 4.4.0

 BSW01017 requirement for CAN polling/interrupt mode removed

Requirement for remote frame

layer CAN

support added

Legal disclaimer revised

Legal disclaimer revised

 "Advice for users" revised "Revision Information" added

PDF file corrections made

below CAN Interface

and SRS\_Can\_01074 Legal disclaimer revised

in CAN Interface

 Architecture design change: CAN Transceiver Driver is now layered

Extended 11/29 bit Identifier support

Added N\_SA in SRS\_Can\_01069

Additional requirements for transport

2 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

2011-04-15 4.0.2 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-07-24 2.1.16 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

AUTOSAR CP Release 4.4.0

 CAN Driver, CAN Interface Optimized timing behavior for transmission (multiplexed transmission, priority based transmission, transmission

 Support of Standard and Extended CAN Identifiers on one network

Multiple connections mechanism,

Support of different addressing

Support of Connection specific time

Requirements for CAN Transceiver

cancellation)

out values

CAN Transport Layer

modes in parallel

Driver added

Initial release

CAN Transceiver Driver

Support of ISO-15765-4,

3 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

AUTOSAR CP Release 4.4.0

4 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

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

AUTOSAR CP Release 4.4.0

6 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

This document specifies the requirements for the following Basic Software Modules

<span id="page-5-0"></span>**1 Scope of document**

(module names in brackets):

 CAN Driver [\(Can\)](#page-62-5) CAN Interface [\(CanIf\)](#page-62-6)

 CAN State Manager [\(CanSM\)](#page-62-7) CAN Transport Layer [\(CanTp\)](#page-62-8)

CAN Bus Transceiver Driver [\(CanTrcv\)](#page-62-9)

AUTOSAR CP Release 4.4.0

7 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

<span id="page-6-0"></span>**2 How to read this document**

specified in [TPS\_STDT\_00078].

choosing a different course.

feature the option provides.)

any behavior described with this label.

<span id="page-6-1"></span>**2.1 Conventions used**

unique ID rather than chapter or page numbers!

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

The representation of requirements in AUTOSAR documents follows the table

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted . Note that the requirement level of the document in

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

In requirements, the following specific semantics are used

definition is an absolute requirement of the specification.

definition is an absolute prohibition of the specification.

which they are used modifies the force of these words.

AUTOSAR CP Release 4.4.0

8 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling,...)

<span id="page-7-0"></span>**2.2 Requirements structure**

Functional Requirements:

Non-Functional Requirements:

- Timing Requirements - Resource Usage

- Initialization

- ...

- ...

- Usability

- Normal Operation - Shutdown Operation - Fault Operation

under the following headlines (where applicable):

AUTOSAR CP Release 4.4.0

9 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

<span id="page-8-0"></span>**3 Acronyms and abbrevations**

(L-SDU).

avoidance

"always on".

N-PDU.

HTH CAN hardware transmit handle

STmin Separation Time min

BS Block Size

PDU.

Describes the complete CAN network: Participating nodes

Source and Sinks for PDUs

Definition of all CAN PDUs (Identifier, DLC)

L-PDU CAN (Data Link Layer) Protocol Data Unit. Consists of Identifier, DLC and Data

L-SDU CAN (Data Link Layer) Service Data Unit. Data that is transported inside the L-

Hardware Object A Hardware Object is defined as message buffer inside the CAN RAM of the CAN Hardware Unit. Also often called Message Object

Typically each HOH represents a hardware object.

L-PDU Handle The L-PDU handle is defined and placed inside the CAN Interface Layer.

low-priority L-PDU in the same physical channel.

Bus A bus represents a CAN or LIN network. A bus has a given physical behavior

N-SDU Service Data Unit of the CAN Transport Layer. Data that is transported inside the

configuration is typically done once during startup phase of the ECU.

static configuration Configuration, that is not changeable during runtime. This means that a

arbitration because it comes too late.

N-PDU Network Protocol Data Unit of the CAN Transport Layer

constant structure with information for Tx/Rx processing. CAN Controller A CAN controller serves exactly one physical channel. See Figure "Typical CAN

requests to the CAN Driver.

HW Unit" in CAN Interface SWS.

physical channels of the CAN Hardware Unit may access different networks.

The hardware object handle (HOH) is defined and provided by the CAN Driver.

The HOH is used as parameter by the CAN Interface Layer for transmit and read

A CAN hardware unit may consist of one or multiple CAN controllers of the same type and one or multiple CAN RAM areas. The CAN hardware unit is either onchip, or an external device. The CAN hardware unit is represented by one CAN

Usage of three TX HW objects, which are represented as one transmit entity (Hardware Object Handle) to the upper layer. Used for Outer Priority Inversion

Transmission of a high-priority L-PDU is prevented by the presence of a pending

Occurs when a time gap is between two consecutive TX L-PDU transmissions. In this case a lower priority L-PDU from another node can prevent sending the next L-PDU because the higher priority L-PDU can't participate in the running bus

(e.g. CAN low-speed or high-speed). A bus may support wakeup via bus or is

This concern is independent from the possibilities to introduce the configuration parameters into the ECU itself: Pre-Compile-Time, Link-Time or Post-Build-Time

Typically each handle represents a L-PDU or a range of L-PDUs, and is a

Driver. See Figure "Typical CAN HW Unit" in CAN Interface SWS.

Format is defined in other AUTOSAR workpackage Physical Channel A physical channel represents an interface to the CAN Network. Different

*Acronym: Description:*

CAN

Matrix

Communication

Hardware Object

CAN Hardware

Multiplexed Transmission

Inner Priority Inversion

Outer Priority Inversion

Handle

Unit

AUTOSAR CP Release 4.4.0

10 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

The CAN bus transceiver driver is responsible to handle the CAN transceivers on an ECU according to the expected state of the bus specific NM in relation to the current

The transceiver is a hardware device, which mainly transforms the logical on/off signal values of the µC ports to the bus compliant electrical levels, currents and timings. Within an automotive environment there are mainly three different CAN physics used. These physics are ISO11898 for high-speed CAN (up to 1Mbd), ISO11519 for low-speed CAN (up to 125kBd). Both are regarded in AUTOSAR, whereas SAE J2411 for single-wire CAN is not. CAN FD utilizes the same CAN

In addition, the transceivers are often able to detect electrical malfunctions like wiring issues, ground offsets or transmission of too long dominant signals. Depending on the interface they flag the detected error summarized by a single port pin or very

Some transceivers also support power supply control and wakeup via the bus. A lot of different wakeup/sleep and power supply concepts are available on the market

Latest developments are so called SystemBasisChips (SBC) where not only the CAN and/or LIN transceivers but also power-supply control and advanced watchdogs are implemented in one housing and are controlled via one interface (typically an SPI).

A typical CAN transceiver is the TJA1054 for a low-speed CAN bus. The same state transition model is also used in TJA1041 (high-speed CAN with support for wakeup

The transceiver driver is able to store the local view on who has requested the

- **Sleep**: The transceiver is in operation mode sleep and no wakeup has been

via CAN) and could be transferred also to a lot of other products on the market.

- **Internally**: The wakeup has been caused by a software request to the driver.

physic as it is used for high-speed CAN but provide faster transmission rates.

with focus to best-cost optimized solution for a given task.

<span id="page-9-0"></span>**4 Functional Overview**

state of the whole ECU.

detailed via SPI.

**Transceiver Wakeup Reason**

- **Bus**: The bus has caused the wakeup.

wakeup: bus or software.

occurred.

AUTOSAR CP Release 4.4.0

SRS\_Can\_01001, SRS\_Can\_01121

SRS\_Can\_01014, SRS\_Can\_01045, SRS\_Can\_01106, SRS\_Can\_01138

SRS\_Can\_01151, SRS\_Can\_01156

SRS\_Can\_01021, SRS\_Can\_01022, SRS\_Can\_01023, SRS\_Can\_01041,

SRS\_Can\_01003, SRS\_Can\_01007, SRS\_Can\_01008, SRS\_Can\_01009, SRS\_Can\_01011, SRS\_Can\_01045,

SRS\_Can\_01090, SRS\_Can\_01139, SRS\_Can\_01155

SRS\_Can\_01121

SRS\_Can\_01121

SRS\_Can\_01142

SRS\_Can\_01154

SRS\_Can\_01108

SRS\_Can\_01042

SRS\_Can\_01154

SRS\_Can\_01055

11 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

<span id="page-10-0"></span>**5 Requirements Tracing**

RS\_BRF\_01000 AUTOSAR architecture

layer

layer

RS\_BRF\_01016 AUTOSAR shall provide a

RS\_BRF\_01056 AUTOSAR BSW modules

interfaces

layer modules

RS\_BRF\_01064 AUTOSAR BSW shall

RS\_BRF\_01088 AUTOSAR shall offer

needs

RS\_BRF\_01096 AUTOSAR shall support

ECUs

RS\_BRF\_01104 AUTOSAR shall support

RS\_BRF\_01136 AUTOSAR shall support

start-up

RS\_BRF\_01152 AUTOSAR shall support

RS\_BRF\_01184 AUTOSAR shall support

degradation

software layer

and reception of

RS\_BRF\_01408 AUTOSAR shall provide a

RS\_BRF\_01544 AUTOSAR communication

limited dynamic reconfiguration

different methods of

service layer that is

accessible from each basic

shall define transmission

software layers

RS\_BRF\_01008 AUTOSAR shall organize

shall organize the BSW in a hardware independent and a hardware dependent

the hardware dependent layer in a microcontroller independent and a microcontroller dependent

modular design inside

shall provide standardized

provide callback functions in order to access upper

interfaces which allow to express high level

application communication

start-up and shutdown of

sleep and wake-up of ECUs and buses

variants of configured BSW data resolved after system

**Requirement Description Satisfied by**

AUTOSAR CP Release 4.4.0

SRS\_Can\_01109, SRS\_Can\_01129, SRS\_Can\_01131

SRS\_Can\_01143, SRS\_Can\_01144, SRS\_Can\_01146

SRS\_Can\_01001, SRS\_Can\_01034

SRS\_Can\_01081, SRS\_Can\_01082,

SRS\_Can\_01059, SRS\_Can\_01114

SRS\_Can\_01027, SRS\_Can\_01028, SRS\_Can\_01029, SRS\_Can\_01032, SRS\_Can\_01054, SRS\_Can\_01055, SRS\_Can\_01060, SRS\_Can\_01107, SRS\_Can\_01115, SRS\_Can\_01122, SRS\_Can\_01136, SRS\_Can\_01143, SRS\_Can\_01144, SRS\_Can\_01146, SRS\_Can\_01156, SRS\_Can\_01157

SRS\_Can\_01006, SRS\_Can\_01013, SRS\_Can\_01032, SRS\_Can\_01106, SRS\_Can\_01107, SRS\_Can\_01115, SRS\_Can\_01136, SRS\_Can\_01138, SRS\_Can\_01151, SRS\_Can\_01153, SRS\_Can\_01156, SRS\_Can\_01157

SRS\_Can\_01002, SRS\_Can\_01003, SRS\_Can\_01004, SRS\_Can\_01005, SRS\_Can\_01006, SRS\_Can\_01007, SRS\_Can\_01008, SRS\_Can\_01009, SRS\_Can\_01011, SRS\_Can\_01013, SRS\_Can\_01015, SRS\_Can\_01016, SRS\_Can\_01018, SRS\_Can\_01020, SRS\_Can\_01021, SRS\_Can\_01022, SRS\_Can\_01023, SRS\_Can\_01027, SRS\_Can\_01028, SRS\_Can\_01029, SRS\_Can\_01032, SRS\_Can\_01033, SRS\_Can\_01034, SRS\_Can\_01035, SRS\_Can\_01036, SRS\_Can\_01037, SRS\_Can\_01038, SRS\_Can\_01039, SRS\_Can\_01041, SRS\_Can\_01042, SRS\_Can\_01043, SRS\_Can\_01045, SRS\_Can\_01049, SRS\_Can\_01051, SRS\_Can\_01053, SRS\_Can\_01054, SRS\_Can\_01055, SRS\_Can\_01058, SRS\_Can\_01059, SRS\_Can\_01060, SRS\_Can\_01061, SRS\_Can\_01062, SRS\_Can\_01066, SRS\_Can\_01068, SRS\_Can\_01069, SRS\_Can\_01071, SRS\_Can\_01073, SRS\_Can\_01074, SRS\_Can\_01075, SRS\_Can\_01076,

12 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

communication data SRS\_Can\_01049, SRS\_Can\_01051,

SRS\_Can\_01004

RS\_BRF\_01552 AUTOSAR communication

functionality

RS\_BRF\_01600 AUTOSAR communication

handling

RS\_BRF\_01608 AUTOSAR communication

RS\_BRF\_01632 AUTOSAR communication

signals

signals

RS\_BRF\_01664 AUTOSAR communication

RS\_BRF\_01680 AUTOSAR communication

RS\_BRF\_01704 AUTOSAR communication

shall separate bus independent functionality from bus dependent

shall support time-out

shall support to filter

shall support data consistency of groups of

shall support a state management of buses

shall support mechanism to keep a bus awake, and to be kept awake by a bus

shall support the CAN communication bus

AUTOSAR CP Release 4.4.0

SRS\_Can\_01078, SRS\_Can\_01079, SRS\_Can\_01081, SRS\_Can\_01082, SRS\_Can\_01090, SRS\_Can\_01091, SRS\_Can\_01092, SRS\_Can\_01095, SRS\_Can\_01096, SRS\_Can\_01097, SRS\_Can\_01098, SRS\_Can\_01099, SRS\_Can\_01100, SRS\_Can\_01101, SRS\_Can\_01103, SRS\_Can\_01106, SRS\_Can\_01107, SRS\_Can\_01108, SRS\_Can\_01109, SRS\_Can\_01110, SRS\_Can\_01114, SRS\_Can\_01115, SRS\_Can\_01122, SRS\_Can\_01125, SRS\_Can\_01126, SRS\_Can\_01129, SRS\_Can\_01130, SRS\_Can\_01131, SRS\_Can\_01132, SRS\_Can\_01134, SRS\_Can\_01135, SRS\_Can\_01136, SRS\_Can\_01138, SRS\_Can\_01139, SRS\_Can\_01140, SRS\_Can\_01141, SRS\_Can\_01143, SRS\_Can\_01144, SRS\_Can\_01145, SRS\_Can\_01146, SRS\_Can\_01147, SRS\_Can\_01149, SRS\_Can\_01151, SRS\_Can\_01153, SRS\_Can\_01154, SRS\_Can\_01155, SRS\_Can\_01156, SRS\_Can\_01157, SRS\_Can\_01158, SRS\_Can\_01159

SRS\_Can\_01073, SRS\_Can\_01160,

SRS\_Can\_01065, SRS\_Can\_01066, SRS\_Can\_01068, SRS\_Can\_01069, SRS\_Can\_01071, SRS\_Can\_01073, SRS\_Can\_01074, SRS\_Can\_01075, SRS\_Can\_01076, SRS\_Can\_01078, SRS\_Can\_01079, SRS\_Can\_01081, SRS\_Can\_01082, SRS\_Can\_01086, SRS\_Can\_01111, SRS\_Can\_01112,

SRS\_Can\_01159

SRS\_Can\_01159

SRS\_Can\_01082

SRS\_Can\_01161, SRS\_Can\_01162, SRS\_Can\_01163

SRS\_Can\_01116, SRS\_Can\_01148, SRS\_Can\_01149

13 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

RS\_BRF\_01712 AUTOSAR communication

RS\_BRF\_01720 AUTOSAR communication

over CAN

RS\_BRF\_01728 AUTOSAR communication

RS\_BRF\_01736 AUTOSAR communication

RS\_BRF\_02168 AUTOSAR diagnostics

conditions

shall support J1939 transport protocol

shall support dynamic allocation of addresses as requested by J1939 network management

shall provide a central classification and handling of abnormal operative

shall support the standardized transport protocol for Diagnostics

shall support the adaptable speed offered by CAN FD

AUTOSAR CP Release 4.4.0

14 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

This will lead to the situation that either a SBC could not be used within an AUTOSAR compliant ECU or (the better solution) a specialized

<span id="page-13-0"></span>**6 Requirements Specification**

<span id="page-13-1"></span>**6.1 Remarks to the CAN Bus Transceiver Driver** 

bus transceivers, watchdog, voltage regulators and more.

additional application notes for the devices are nearly countless.

Manager, are bus independent and therefore reusable, will be great.

conceivable power concepts within one AUTOSAR implementation.

<span id="page-13-2"></span>**6.1.1 Explicitly uncovered CAN Bus Transceiver functionality** 

test or enhanced error detection capability for diagnostics.

<span id="page-13-3"></span>**6.1.2 System Basis Chip and CAN Bus Transceiver Driver**

watchdog) and even more features (e.g. persistent memory).

AUTOSAR due to portability and reuse.

sub-functionality will not be possible.

CAN bus transceivers are very different in their behavior and supported features. The range starts with very simple CAN transceivers, which are "always on", includes transceivers with support for advanced limp home handling and error detection and ends with so called system basis chips (SBC) which contain internally multiple CAN

The size of transceiver data sheets is from few pages to more than 80 pages and the

The target of this document is to specify interfaces and behavior, which is applicable to most current and future CAN bus transceivers on the market for nearly all use cases. If it could be reached that at least the "user" of the bus transceiver functionality, typically the AUTOSAR NM and the AUTOSAR Communication

It will not be possible to cover all possible combinations of bus transceivers with all

Some CAN bus transceivers offer additional functionality to improve e.g. ECU self

ECU self test and enhanced error detection are not defined within AUTOSAR and requiring such functionality in general will lock out most currently used (and cheap) transceiver devices. Therefore features like "ground shift detection", "selective wakeup", "slope control" and others are not supported within this requirement. A general and "open" API like IOControl() is not applicable (and accepted) within

A system basis chip (SBC) contains beside the CAN bus transceivers additional hardware related to power control and safety (e.g. multiple voltage regulators and a

In the AUTOSAR concept, a separate manager/driver/handler (in AUTOSAR called: Interface) is responsible for each identified hardware device. Therefore additional manager/driver/handler covers the functionality inside a SBC beside the bus transceiver driver (e.g. Watchdog Manager, non-volatile memory manager, power control driver, …). Due to the shared communication access and the (securityrelated) restrictions within this communication, independent handling of each SBC-

AUTOSAR CP Release 4.4.0

15 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

*Use Case:* CAN controller allow filtering of messages inside hardware. That reduces

manager/driver/handler for the SBC functionality with all APIs of each single domain

The CAN Driver offers uniform interfaces for the above user of this layer, the CAN Interface. The CAN Driver hides the hardware specific properties of the related CAN

**6.2.1.1.1 [SRS\_Can\_01036] The Can Driver shall support Standard Identifier** 

*Description:* The CAN driver shall be able to operate with both standard and extended

CAN Identifiers on one CAN Controller if supported by CAN Hardware. Each hardware object shall be statically and individually configurable for

All L-PDUs sent and received over that CAN controller shall be conform

The CAN Driver shall support reception and transmission of L-PDUs with Standard and Extended ID, including both at the same time on one

The configuration parameters shall be allowed to be of types Pre-Compile-

might require the usage of Extended CAN IDs in addition to Standard CAN

configuration shall be done during initialization phase. Reconfiguration during normal operation shall only be possible in STOPPED mode. It shall be allowed for the configuration parameters to be of types Pre-

one of the both identifier types if supported by CAN Hardware.

For a detailed functional description and interface definition see CAN Driver

has to be used.

<span id="page-14-1"></span>**6.2.1 CAN Driver**

Specification [\[Can\]](#page-62-5).

⌈

**6.2.1.1 Configuration**

*Type:* valid

<span id="page-14-0"></span>**6.2 Functional Requirements**

Controller as far as possible and reasonable.

**and Extended Identifier** 

this configuration.

Hardware Object.

*Rationale:* CAN Standard Coverage

*Dependencies:* [SRS\_Can\_01016]

*Supporting Material:* --

*Type:* valid

⌋(RS\_BRF\_01704)

⌈

Time, Link-Time or Post-Build-Time

**6.2.1.1.2 [SRS\_Can\_01037] The CAN driver shall allow the static configuration of the hardware reception filter**

*Description:* HW supported filtering of receive L-PDUs shall be configurable. The

Compile, Link-Time or Post-Build

*Rationale:* Coverage of hardware capabilities

*Use Case:* CAN Standard allows Standard and Extended Identifier. Different projects

IDs due to the lack of remaining StandardCAN IDs.

AUTOSAR CP Release 4.4.0

the software load caused by messages not relevant for the ECU.

The configuration parameters shall be allowed to be of types Pre-Compile-

specific. Possible configuration of the timing parameters is hardware

**6.2.1.1.3 [SRS\_Can\_01038] The bit timing of each CAN Controller shall be** 

*Description:* The bit timing and thus the Baud Rate of each CAN controller served by the

The following list describes typical attributes:

CAN Driver shall be configurable

Time, Link-Time or Post-Build-Time *Rationale:* CAN Standards coverage, coverage of hardware capabilities

*Use Case:* CAN Standard doesn't specify one baud rate -> baud rate is project

**the CAN Interface in the static configuration file.**

*Description:* All available hardware object handles shall be defined in the ECU

Time, Link-Time or Post-Build-Time

*Rationale:* Coverage of hardware capabilities, configuration interface to CAN Interface *Use Case:* For an optimized co-operation of software and hardware filtering and

the available hardware resources and their configuration.

**6.2.1.1.4 [SRS\_Can\_01039] Hardware Object Handles shall be provided for** 

configuration description. The syntax of the public part shall be standardized, because that is the configuration interface to the CAN

The configuration parameters shall be allowed to be of types Pre-Compile-

optimized usage of underlying hardware the CAN Interface needs to know

Propagation delay

 Tseg1 Tseg2 Samples/bit SJW

dependent

Interface

**Transmission is used**

*Dependencies:* [SRS\_Can\_01139]

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

⌋( RS\_BRF\_01704)

*Dependencies:* SRS\_Can\_01016

⌋( RS\_BRF\_01704)

*Dependencies:* [SRS\_Can\_01018]

**configurable**

*Supporting Material:* --

*Type:* valid

⌋( RS\_BRF\_01704)

⌈

⌈

⌈

16 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

**6.2.1.1.5 [SRS\_Can\_01058] It shall be configurable whether Multiplex** 

AUTOSAR CP Release 4.4.0

17 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

(Not to be mixed-up with multiplexed transmission)

*Description:* It shall be possible to configure one or several TX Hardware Objects,

*Type:* valid

*Rationale:* --

*Supporting Material:* --

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

*Type:* valid

⌋( RS\_BRF\_01704)

⌈

⌋( RS\_BRF\_01704)

⌈

*Dependencies:* [SRS\_Can\_01134]

*Description:* The Multiplexed Transmission feature shall be Pre-Compile-Time

*Use Case:* Outer priority inversion can be avoided

Polling:

poll cycles.

Interrupt driven:

of an interrupt.

*Rationale:* Coverage of hardware capabilities

**TX Hardware Objects**

Handle.

Object Handle

Controller supports Multiplexed Transmission

**6.2.1.1.6 [SRS\_Can\_01062] Each event for each CAN Controller shall be configurable to be detected by polling or by an interrupt**

*Description:* Each possible event of each CAN Controller shall be Pre-Compile-Time

configurable to be in one of the following two modes

polling or interrupt shall be done inside the driver

**6.2.1.1.7 [SRS\_Can\_01135] It shall be possible to configure one or several** 

time) is needed. For example for motor management systems.

*Use Case:* Polling mode is required when a deterministic timing behavior (response

configurable. This feature shall only be supported if the underlying CAN

The CAN Driver represents at least one periodically called task. It polls the CAN Controller. The appropriate notifications are called based upon the events that occurred. It is optional for the CAN Driver to support multiple

The CAN Controller notifies the CAN Driver of detected HW events by way

CAN Hardware Unit implementations may differ in regards to which events may be reported by interrupts or can only be polled -> The configuration for

where each Hardware Object is represented by it's own Hardware Object

The selection of the TX Hardware Object is done by the caller of the transmit request service, with a parameter that identifies the Hardware

The CAN interrupt for the appropriate event is disabled in that mode.

AUTOSAR CP Release 4.4.0

This requires that the hardware allows configuration of several TX

*Use Case:* Support of typical CAN Controller capabilities: Configuration of several Full-

**6.2.1.2.1 [SRS\_Can\_01041] The CAN Driver shall implement an interface for** 

*Description:* The CAN Driver shall implement an interface for initialization.

some influence the complete unit

*Description:* The CAN Driver shall support the dynamic selection of one static

parameter passed via the initialization interface.

driver's state machine is in STOPPED mode.

Compile) are not affected by this requirement

*Use Case:* Use different configuration sets with e.g. different CAN IDs depending on different mounting positions of the ECU

*Rationale:* Support of different configurations during runtime

Refer to [CAN Driver SWS](#page-62-5) for a detailed view of parameters.

the CAN Hardware Unit and its Controller(s).

*Use Case:* A CAN Hardware Unit has registers that must be set according the static

This function shall only be called once during startup

**6.2.1.2.2 [SRS\_Can\_01042] The CAN Driver shall support dynamic selection** 

The configuration shall be allowed to be of types Pre-Compile, Link-Time or

CAN Transmit Objects and several Basic-CAN Transmit Objects as well as one Basic-CAN Transmit Object and several Full-CAN Transmit objects

This service shall initialize all module global variables and all Registers of

configuration. Some register values belong to one single CAN controller

configuration set out of a list of configuration sets. This shall be done by a

To switch to another configuration set shall only be possible if the CAN

Hints: The selection of the appropriate configuration set itself as well as the way to incorporate the configuration sets into the ECU (Post-Build, Pre-

Hardware Objects.

Post-Build

*Dependencies:* [SRS\_Can\_01058], [SRS\_Can\_01049]

etc.

*Rationale:* Basic functionality

**initialization**

*Rationale:* Basic functionality

⌋( RS\_BRF\_01704, RS\_BRF\_01136)

**of configuration sets**

*Supporting Material:* --

⌋( RS\_BRF\_01704)

**6.2.1.2 Initialization**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

18 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

19 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

The Notification includes the following information:

⌋( RS\_BRF\_01704,RS\_BRF\_01152)

**6.2.1.3.1 [SRS\_Can\_01043] The CAN Driver shall provide a service to enable/disable interrupts of the CAN Controller.**

*Description:* The CAN Driver shall offer services for enabling and disabling all interrupts

Disabling means: Disable all interrupts of the related CAN

Enabling means: Re-enable all interrupts which were disabled

the data is read out of the CAN Controller. This may lead to inconsistent data. Therefore the Driver shall ensure that inconsistent data is not copied.

The notification is done by call of a static callback function implemented

generated by a CAN controller

*Use Case:* Used to disable asynchronous interruptions by a CAN Driver event.

**6.2.1.3.2 [SRS\_Can\_01059] The CAN Driver shall guarantee data** 

not overwritten while it is copied

*Description:* The CAN Driver shall guarantee that the data inside a Hardware Object is

*Use Case:* A newly arrived message may overwrite the CAN Hardware buffer during

**6.2.1.3.3 [SRS\_Can\_01045] The CAN Driver shall offer a reception** 

*Description:* The CAN Driver shall notify the CAN Interface about a successful

inside the CAN Interface.

CAN Identifier

 CAN Hardware Object Pointer to SDU data

DLC

Controller

before *Rationale:* Basic functionality, ensure data consistency

**consistency of received L-PDUs**

**6.2.1.3 Normal Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* Basic functionality

⌋( RS\_BRF\_01704, RS\_BRF\_01632)

**indication service.**

reception.

⌋(RS\_BRF\_01704)

⌈

⌈

AUTOSAR CP Release 4.4.0

20 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

**6.2.1.3.6 [SRS\_Can\_01053] The CAN Driver shall provide a service to** 

*Rationale:* Basic functionality, CAN Standards coverage

⌋( RS\_BRF\_01704, RS\_BRF\_01064,RS\_BRF\_01544)

**transmission request service**

parameter.

L-PDU:

*Rationale:* Basic functionality, CAN Standards coverage

*Use Case:* Basic-CAN transmit hardware objects

**confirmation service**

error.

*Dependencies:* [SRS\_Can\_01009]

⌋( RS\_BRF\_01704, RS\_BRF\_01544)

*Dependencies:* [SRS\_Can\_01008]

⌋( RS\_BRF\_01704, RS\_BRF\_01544)

*Supporting Material:* --

*Type:* Valid

*Dependencies:* [SRS\_Can\_01003]

*Supporting Material:* --

*Type:* Valid

⌈

⌈

copies the received data)

*Use Case:* According the CAN Service primitive, the reception of a received CAN

**6.2.1.3.4 [SRS\_Can\_01049] The CAN Driver shall provide a dynamic** 

*Description:* The CAN Driver API shall provide a dynamic transmission request service

The CAN Interface provides following parameters:

o Pointer L-SDU source

o CAN Identifier

**6.2.1.3.5 [SRS\_Can\_01051] The CAN Driver shall provide a transmission** 

*Description:* The CAN driver shall notify the CAN Interface about a successful

*Use Case:* According the CAN Service primitive, the transmission of a CAN frame

inside the CAN Interface

*Rationale:* Basic functionality, CAN Standards coverage

shall be confirmed.

*Supporting Material:* ISO11898 Section 6.3.3 'Recovery management

**change the CAN controller mode.**

o DLC

frame shall be indicated to the next upper layer. This Service here is used by the CAN Interface (on indication it notifies the next upper layer and

(called by CAN Interface). The DLC and ID of the L-PDU are given as

CAN Hardware Object Handle (implies the CAN Controller)

transmission. Successful transmission means in this case, that at least one receiver acknowledged the CAN frame and it has not been disturbed by an

The notification is done by call of a static call-back function implemented

AUTOSAR CP Release 4.4.0

21 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

**6.2.1.3.8 [SRS\_Can\_01122] The CAN driver shall support the situation** 

*Description:* The CAN Driver shall provide a service to change the mode of the specified

part in the CAN communication

*Use Case:* The CAN controller may be initialized for low power consumption in sleep

**6.2.1.3.7 [SRS\_Can\_01054] The CAN Driver shall provide a notification for** 

*Description:* The CAN driver module shall notify the Service Layer in case of a wake-up

*Use Case:* Any wakeup source is notified to the ECU StateManager. The ECU

of controller) and set to running later on.

mode. This is done with this service for SLEEP transition.

UNINIT – The CAN controller is not configured, typically the

 STARTED – The CAN controller is up and running SLEEP – The CAN controller is in sleep mode.

The corresponding CAN Driver SWS describes the possible state

STOPPED – The CAN controller is configured but does not take

All necessary HW-initializations for the respective mode transition are done

In case of bus-off, the controller may be set in UNINIT state (typically reset

interrupt of the CAN controller. The notification is done by a call of a static

This functionality shall only be implemented, if CAN Hardware unit supports

StateManager forwards this notification to the responsible module (typically

Even if the CAN Hardware supports it, this feature shall be Pre-Compile-

callback function which is specified by ECU StateManager, but implemented by Complex Driver or so called "Integration Code".

sleep mode and a specific wakeup interrupt is available.

the CAN Interface), which checks the wakeup source.

**where a wakeup by bus occurs during the same time the transition** 

The following states shall be supported:

registers are in reset state

CAN controller.

transitions in detail

inside thisservice.

**controller wake-up events**

Time configurable.

**to standby/sleep is in progress**

*Rationale:* Basic functionality

*Dependencies:* [SRS\_Can\_01027]

*Rationale:* Basic functionality

⌋( RS\_BRF\_01704, RS\_BRF\_01664)

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01704)

⌈

⌈

⌈

*Type:* Valid

AUTOSAR CP Release 4.4.0

22 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

*Description:* The CAN Driver shall support multiplexed transmission if supported by the

Definition of 'multiplexed transmission': Three TX HW objects are

layer. This avoids gaps between consecutive sending of L-PDUs.

represented as one Transmit entity (Hardware Object Handle) to the upper

This feature option shall only be implemented when the CAN Hardware

underlying CAN Controller

*Description:* Wakeup by bus is always asynchronous to the internal transition to sleep.

**6.2.1.3.9 [SRS\_Can\_01132] The CAN driver shall be able to detect** 

object if supported by CAN Hardware *Rationale:* Polling the CAN HW globally leads to the problem, that the polling rate

*Description:* Dependent on configuration the detection of any reception, transmission or

*Use Case:* Gateway / CCP / Network Layer <=> Intersystem communication. Time

**6.2.1.3.10 [SRS\_Can\_01134] The CAN Driver shall support multiplexed** 

each ECU.

*Rationale:* Safe wakeup and sleep handling.

*Use Case:* All busses with a wakeup by bus are affected.

In worst case, the wakeup occurs during the transition to sleep. This situation must be covered by the software design and explicitly tested for

Assuming this worst case, the driver shall raise the Wake-up Notification immediately after the API to enter the standby/sleep mode has finished.

Hint: In case the ECU hardware has the capability to notify one wakeup reason from different hardware components e.g. Transceiver and Controller, it's up to the system configuration to select one source

**notification events message object specific by CAN-Interrupt and** 

error event shall be done by release a CAN Interrupt and by Polling through the CAN driver. Both mechanisms shall be configurable for each message

belongs to the CAN message with the shortest cycle time, which may result in very high runtimes. Notification by interrupt offers the possibility to react real time. This is useful especially on messages with very short cycle times.

triggered Complex Drivers, which have strong restrictions to guarantee fixed reaction times and which shall ensure predictable behavior.

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

⌋( RS\_BRF\_01704, RS\_BRF\_01664)

**polling**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

**transmission**

⌋( RS\_BRF\_01704)

AUTOSAR CP Release 4.4.0

23 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

*Description:* The function shall return the current driver state ACTIVE, PASSIVE and

*Use Case:* User of the CAN driver require setting a DTC in case of CAN passive or

fulfills the following requirements:

AND

*Dependencies:* [SRS\_Can\_01058]

**frames**

*Use Case:* See rational

**and CAN FD**

*Rationale:* CAN (FD) standard coverage

BUSOFF.

bus-off state.

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* New

*Dependencies:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01712)

*Supporting Material:* ISO 11898-1

⌋( RS\_BRF\_01704)

*Supporting Material:* --

⌋( RS\_BRF\_01704)

⌈

⌈

⌈

⌋()

*Rationale:* Outer priority inversion can be avoided *Use Case:* Basic-CAN transmit hardware objects

[The three HW objects are represented as single register set OR the hardware provides registers that identify a free buffer]

transmission requests. The CAN driver shall initialize the CAN HW to

FD frames on one CAN Controller if supported by CAN Hardware.

[The L-PDUs are sent out in the order of their priority]

**6.2.1.3.11 [SRS\_Can\_01147] The CAN Driver shall not support remote** 

*Description:* The CAN driver shall not transmit messages triggered by remote

ignore any remote transmission requests. *Rationale:* Remote transmission requests are not used in automotive area.

**6.2.1.3.12 [SRS\_Can\_01161] The CAN Driver shall support classic CAN** 

*Description:* The CAN driver shall be able to operate with both classic CAN and CAN

*Use Case:* CAN FD frames support up to 64 bytes per frame at a higher baud rate which might be required by some projects.

**return the current CAN controller error state**

*Rationale:* Setting DTC when entering CAN passive or bus-off state.

**6.2.1.3.13 [SRS\_Can\_01167] The CAN Driver shall provide a function to** 

AUTOSAR CP Release 4.4.0

**6.2.1.3.14 [SRS\_Can\_01170] The CAN Driver shall provide a function to return the current CAN controller Rx and Tx error counters**

*Description:* The CAN driver shall report the current Rx and Tx error counters via

*Use Case:* Provide information about current state of a CAN bus for diagnostic

*Rationale:* The error counters are available in most CAN controllers, and AUTOSAR

should provide a standardized access to this information.

**6.2.1.4.1 [SRS\_Can\_01166] The CAN Driver shall implement an interface for** 

service shall de-initialize the CAN Hardware Unit and its Controller(s).

bus-off state. The notification is done by call of a static callback function

*Description:* The CAN Driver shall implement an interface for de-initialization. This

without the need for an ECU reset.

*Use Case:* A CAN Hardware Unit shall be re-configured with a new configuration set

**6.2.1.5.1 [SRS\_Can\_01055] The CAN Driver shall provide a notification for** 

*Description:* The CAN driver shall notify the CAN Interface if the CAN Controller goes in

implemented inside the CAN Interface.

*Use Case:* Any state transition is notified to the CAN Interface. The CAN Interface forwards this notification to the responsible layer.

dedicated functions.

purposes.

*Supporting Material:* Concept 634 "Bus Mirroring"

**de-initialization**⌈

*Rationale:* Basic Functionality

**bus-off state**

*Rationale:* Basic functionality

*Dependencies:* [SRS\_Can\_01029]

⌋( RS\_BRF\_01704, RS\_BRF\_01408,RS\_BRF\_01664)

⌈

⌋()

⌋()

⌈

*Type:* Valid

*Dependencies:* --

**6.2.1.4 Shutdown Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**6.2.1.5 Fault Operation**

*Type:* Valid

*Supporting Material:* --

24 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

25 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

*Use Case:* The communication matrix is used to describe all messages in a network

**6.2.1.5.2 [SRS\_Can\_01060] The CAN driver shall not recover from bus-off** 

recovery is implemented in the hardware it has to be suppressed by software e.g. force CAN controller to reset state within the bus off interrupt

*Description:* The bus-off recovery shall be software driven. If an automatic bus-off

*Use Case:* A software-controlled recovery allows other nodes to communicate without

The CAN Interface provides standardized interfaces to provide the communication with the CAN bus system of an ECU. The APIs are independent from the specific CAN Controllers and Transceivers and their access through the responsible Driver layer. The CAN Interface is able to access one or more CAN Drivers and CAN

For a detailed functional description and interface definition see CAN Interface

**6.2.2.1.1 [SRS\_Can\_01015] The CAN Interface configuration shall be able to** 

**import information from CAN communication matrix.**

*Description:* The static configuration of the CAN Interface shall be based on information

extracted from the CAN communication matrix:

DLC for each L-PDU (-range)

RX L-PDU ranges for each CAN Controller

 TX L-PDU ranges for each CAN Controller Upper layer client for each L-PDU (-range)

ID

Link-Time or Post-Build

*Rationale:* Common Database for CAN Network

CAN Interface.

from the CAN communication matrix. The following information shall be

All TX L-PDUs for each CAN Controller – identified by CAN ID

The configuration parameters shall be allowed to be of types Pre-Compile,

and their sender and receiver. This information can be taken to configure the software filter algorithm, the DLC check and the notifications for the

Individual RX L-PDUs for each CAN Controller – identified by CAN

the damaged node disturbing the bus for some time period

**automatically**

*Rationale:* Basic functionality

⌋( RS\_BRF\_01704, RS\_BRF\_01664)

<span id="page-24-0"></span>**6.2.2 CAN Interface (Hardware Abstraction)**

Transceiver Drivers via one uniform interface.

service routine

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

Specification [\[CanIf\]](#page-62-6).

**6.2.2.1 Configuration**

*Type:* Valid

⌈

AUTOSAR CP Release 4.4.0

26 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

**6.2.2.1.5 [SRS\_Can\_01020] The TX-Buffer shall be statically configurable**

**6.2.2.1.2 [SRS\_Can\_01016] The CAN Interface shall have an interface to the** 

*Description:* The CAN Interface and its code configurator/generator shall be able to read

**6.2.2.1.3 [SRS\_Can\_01018] The CAN Interface shall allow the configuration** 

**of its software reception filter Pre-Compile-Time as well as Link-**

*Use Case:* Optimization of software filtering according configured hardware filters

*Description:* All L-PDUs that are not filtered by HW-Filters and are not defined as

*Use Case:* Messages that shall not be received by the ECU, but could not be filtered

**6.2.2.1.4 [SRS\_Can\_01019] It shall be Pre-Compile-Time configurable** 

*Description:* It shall be Pre-Compile-Time configurable whether the DLC check – global

*Use Case:* Turning off the DLC check improves the exchangeability of older ECUs, where IDs stay the same but SDU length differs

for each CAN controller – is performed

implemented in software.

*Dependencies:* [SRS\_Can\_01037], [SRS\_Can\_01004], [SRS\_Can\_01039]

**whether a DLC check is performed or not**

the CAN Driver configuration inside the ECU configuration description

receive L-PDUs in the network database need to be rejected by a filter

by hardware filters, shall be filtered by software in the CAN Interface.

**static configuration information of the CAN Driver**

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01704)

⌈

⌋( RS\_BRF\_01704)

*Rationale:* Basic functionality

*Rationale:* Basic Functionality

⌋( RS\_BRF\_01704)

*Rationale:* Flexibility and scalability

*Dependencies:* [SRS\_Can\_01036], [SRS\_Can\_01039]

**Time and Post-Build-Time**

⌋( RS\_BRF\_01704)

⌈

AUTOSAR CP Release 4.4.0

27 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

*Description:* The CAN Interface shall be initialized in the following sequence:

**6.2.2.2.3 [SRS\_Can\_01023] The CAN Interface shall be initialized in a** 

*Description:* It shall be configurable Pre-Compile-Time, whether one or no buffer per L-

*Use Case:* Different properties are necessary to realize different variants of ECUs

**6.2.2.2.1 [SRS\_Can\_01021] CAN The CAN Interface shall implement an** 

This service shall initialize all module global variables.

**6.2.2.2.2 [SRS\_Can\_01022] The CAN Interface shall support the selection of** 

*Description:* The CAN Interface shall support the selection of one configuration set out

parameter passed via the initialization interface. This is typically done once during startup

*Use Case:* Another module (independently from CanIf) checks the startup conditions

configuration set. This is then passed to the CanIf

of a list of different static configuration sets. This shall be done by a

e.g. depending on the mounting position in the car, selects the appropriate

*Use Case:* A CAN Interface has static variables that need to be initialized, before the

*Description:* The CAN Interface shall implement an interface for initialization.

CAN Interface can be used.

*Rationale:* Support of different configurations during runtime

PDU shall be available

*Type:* Valid

*Dependencies:* [SRS\_Can\_01011]

**interface for initialization**

*Rationale:* --

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01704, RS\_BRF\_01136)

**defined way.**

*Rationale:* Basic functionality.

⌋( RS\_BRF\_01704, RS\_BRF\_01136)

**configuration sets**

⌋( RS\_BRF\_01704)

**6.2.2.2 Initialization**

⌈

⌈

AUTOSAR CP Release 4.4.0

28 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

**6.2.2.3.3 [SRS\_Can\_01114] Data Consistency of L-PDUs to transmit shall be** 

1. Initialize global variables

**6.2.2.3.1 [SRS\_Can\_01002] The CAN Interface shall be responsible for the** 

*Description:* The CAN Interface knows which upper layer is the addressee of a

*Use Case:* Provide access to received CAN data by different upper layers

**6.2.2.3.2 [SRS\_Can\_01003] The appropriate higher communication stack** 

*Description:* The CAN driver will indicate each successfully received L-PDU. The

*Use Case:* According the CAN Service primitive, the reception of a received CAN frame shall be indicated to the next upper layer.

the task of the CAN Interface.

indication

*Dependencies:* [SRS\_Can\_01045]

⌋( RS\_BRF\_01704, RS\_BRF\_01544)

**guaranteed**

*Rationale:* Basic functionality, CAN Standards Coverage

**shall be notified by the CAN Interface about an occurred reception**

appropriate higher communication stack shall be notified by the CAN Interface about an occurred reception. This routing of an indication event is

An indication is only a notification, where no data is transferred. The information which L-PDU has been received shall be part of the

This sequence has to be executed in this order, because the CAN Interface

has to be operable before CAN Driver (and thus the communication

successfully received L-PDU and makes a decision to which layer it belongs. That's why the CAN Interface can redirect sequential L-PDU to its

2. Reset flags

*Rationale:* Defined initialization sequence without side effects.

**dispatching of the received PDUs**

destination

started)

*Use Case:* Power on reset

⌋( RS\_BRF\_01704, RS\_BRF\_01136)

*Rationale:* Basic functionality

*Dependencies:* -- *Supporting Material:* --

**6.2.2.3 Normal Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

⌋( RS\_BRF\_01704)

⌈

⌈

AUTOSAR CP Release 4.4.0

29 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

normally would cause a receive indication (and data copy).

*Description:* The API of the CAN Interface shall provide a service to enable/disable the

**6.2.2.3.6 [SRS\_Can\_01006] The CAN Interface shall provide a service to enable/disable L-PDU reception per CAN Controller**

*Description:* During copying of transmit data it must be prevented that the corresponding memory area is overwritten by upper layer

**6.2.2.3.4 [SRS\_Can\_01004] Software filtering shall be implemented by the** 

*Description:* A L-PDU filtering based on the CAN Identifier shall be implemented by the

be processed. The upper layer will not be notified

*Use Case:* Messages that shall not be received by the ECU, but could not be filtered

**6.2.2.3.5 [SRS\_Can\_01005] The CAN Interface shall perform a check for** 

*Description:* The CAN Interface shall check the DLC of received L-PDUs that have

shall not be further processed

*Use Case:* Avoid data inconsistency because of incomplete L-SDU

*Dependencies:* [SRS\_Can\_01015], [SRS\_Can\_01018], [SRS\_Can\_01037],

transmission. This will lead to inconsistent data and therefore has to be

In case the received L-PDU did not pass the software filter, it will not further

by hardware filters, shall be filtered by software in the CAN Interface.

passed the SW filter. The DLC shall be larger or equal to the configured L-PDU length. In case the received L-PDU did not pass the DLC check, it

reception of all incoming L-PDUs belonging to one CAN Controller, that

*Use Case:* Upper Layer writes to a data area that is at the same read out for a CAN

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01704)

⌈

⌈

⌈

*Rationale:* Data Consistency

⌋( RS\_BRF\_01704, RS\_BRF\_01632)

**CAN Interface**

*Rationale:* Basic functionality

⌋( RS\_BRF\_01704, RS\_BRF\_01608)

*Rationale:* Basic functionality

*Dependencies:* [SRS\_Can\_01015]

prevented

CAN Interface.

[SRS\_Can\_01039]

**correct DLC of received PDUs**

AUTOSAR CP Release 4.4.0

In case the received L-PDU is disabled, it will not further be processed. The

It is the complementary functionality to switching on/off the transmission

This service is directly tunneled to the appropriate CAN driver

**transmission request by an upper layer module to the desired CAN** 

the CAN Interface shall dispatch the transmission request by an upper

The L-PDU is either forwarded to the CAN Driver or stored in the TX Buffer

successful transmission. Therefore the CAN Interface has to dispatch the

It shall be statically configurable per PDU if the confirmation shall be

*Use Case:* The COM Manager must be capable to suppress all reception event of the

upper layer will not be notified.

corresponding CAN network

**6.2.2.3.7 [SRS\_Can\_01007] The CAN Interface shall dispatch the** 

*Description:* In case the CAN Hardware Unit consists of more than one CAN controller

**6.2.2.3.8 [SRS\_Can\_01008] The CAN Interface shall provide a transmission** 

*Description:* The CAN Interface API shall provide a transmission request service.

*Use Case:* According the CAN Service primitive, a service for transmission shall be

**6.2.2.3.9 [SRS\_Can\_01009] The CAN Interface shall provide a transmission** 

layer module to the desired CAN controller

*Use Case:* More than one on-chip CAN Controller on one ECU.

*Rationale:* Basic functionality, CAN Standards Coverage

provided. *Dependencies:* [SRS\_Can\_01011], [SRS\_Can\_01020]

**confirmation dispatcher**

*Rationale:* Basic functionality

*Dependencies:* [SRS\_Can\_01013]

⌋( RS\_BRF\_01704,RS\_BRF\_01680)

**controller**

*Rationale:* Basic functionality

⌋( RS\_BRF\_01704, RS\_BRF\_01544)

**request service**

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01704, RS\_BRF\_01544)

⌈

⌈

⌈

path.

30 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

*Description:* The CAN Interface has to notify the appropriate upper layer modules about

transmit confirmation after confirmation of the CAN driver.

AUTOSAR CP Release 4.4.0

31 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

**PDU enable/disable service per CAN Controller**

**6.2.2.3.11 [SRS\_Can\_01013] The CAN Interface shall provide a Tx-L-**

forwarded to upper layer or not

*Use Case:* According the CAN Service primitive, the transmission of a CAN frame

**6.2.2.3.10 [SRS\_Can\_01011] The CAN Interface shall provide a** 

*Description:* The CAN Interface shall buffer pending transmit requests only:

Driver

container

can be buffered

transmission)

one instance of a L-PDU

ones shall be overwritten

*Use Case:* A message might not be sent out immediately because messages with

state

OK"

Bytes.

transmit buffers or not. *Rationale:* Basic functionality, limited resources for Tx-buffering

per L-PDU. *Dependencies:* [SRS\_Can\_01020], [SRS\_Can\_01008]

*Supporting Material:* --

⌋( RS\_BRF\_01704, RS\_BRF\_01544)

higher priority are pending.

of not available hardware resources

The transmit buffer shall provide the following functionality:

one HTH has exactly one reference to a buffer

if the CAN driver rejected the preceded transmit request because

in case that a pending transmit request was cancelled in the CAN

each transmit L-PDU shall have exactly one reference to a buffer

the size of buffer container defines the number of L-PDU's which

the buffer shall be flushed only in case of reaching the "Tx Offline"

the buffer shall have a priority order and shall not store more than

in case of buffer overflow the transmission service shall return "Not

 During Tx confirmation the L-PDU with the highest priority shall be forwarded to the CAN driver. The priority is defined by the CAN Identifier that belongs to the transmit L-PDU. Only the newest instance of an L-PDU shall be stored in an own buffer and older

There shall be a configuration option to define the buffer fixed to 8

Buffering of one instance per PDU is needed to ensure minimal delay times

It shall be Pre-Compile-Time configurable whether the CanIf provides

 if the buffer size is 0 it means no CanIf buffering will be made each Buffer container shall have 1...n references to logical hardware transmit objects(HTH's) (which will be used for

*Rationale:* Basic functionality, CAN Standards Coverage

shall be confirmed.

*Dependencies:* [SRS\_Can\_01051]

⌋( RS\_BRF\_01704, RS\_BRF\_01544)

**transmit buffer**

*Supporting Material:* --

*Type:* Valid

AUTOSAR CP Release 4.4.0

32 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

*Description:* The CAN Interface shall provide a service to query the CAN controller

*Use Case:* May be used if CAN Controller doesn't provide interrupt service.

⌈

⌈

⌈

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Rationale:* Basic functionality

*Dependencies:* [SRS\_Can\_01006]

⌋( RS\_BRF\_01704,RS\_BRF\_01680)

*Rationale:* Basic functionality

*Dependencies:* [SRS\_Can\_01053]

⌋( RS\_BRF\_01704, RS\_BRF\_01664)

*Rationale:* Basic functionality

*Supporting Material:* --

*Type:* Valid

*Dependencies:* --

*Description:* NMs require an additional software service to lock and unlock the

**6.2.2.3.12 [SRS\_Can\_01027] The CAN Interface shall provide a service** 

*Description:* The CAN Interface shall provide a service to change the mode of the

only represented by one CAN controller. The following modes shall be supported:

BUSOFF (not reachable by software)

**6.2.2.3.13 [SRS\_Can\_01028] The CAN Interface shall provide a service** 

Architecture.

**to change the CAN Controller mode.**

 UNINIT STARTED STOPPED

SLEEP

**to query the CAN controller state**

possible states.

service.

corresponding CAN Driver SWS

*Use Case:* This service represents the interface for the CAN Driver Mode Select

transmission of outgoing L-PDUs belonging to one CAN Controller. This functionality has to be placed in the CAN Interface. Decision by WP

specified CAN controller. This service is typically called by the NM with respect on view of a physical channel. Restriction: a physical channel is

All necessary initializations for the respective mode transition is done inside

state. Please refer to the CAN Interface SWS document for details of the

Hint: With this service the internal state of CAN Interface is polled. The actual hardware state may differ in some situations for a certain time

the CAN Driver. Possible state transitions are described in the

AUTOSAR CP Release 4.4.0

33 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

*Rationale:* Communication with a blank or invalidL-PDU ID table or direct upper layer

of a Dynamic TX Handle by the upper layers.

*Description:* The CAN Interface shall provide dynamic TX Handles which can be

control of the CAN identifier.

**6.2.2.3.14 [SRS\_Can\_01151] The CAN Interface shall provide a service** 

wake-up source in case of a CAN wake-up event. This service queries the CAN controllers and CAN transceivers by the Driver modules in order to

CAN Controller interrupt, CAN Transceiver interrupt. In each case the ECU StateManager will need this service to check the CAN interface for the Wake-up Source that caused the Wake-up. For further details on the use

transceiver for wake-up events, it should notify the ECU StateManager

case the ECU StateManager will need this notification in order to activate the correct CAN Controller for Wake-up validation. For further details on the

allocated by the upper layers. It shall be possible to change the ID and DLC

It shall be Pre-Compile-Time configured whether to use this feature or not

*Description:* The CAN Interface module shall provide a service to check for a CAN

*Use Case:* A wake up by CAN can be recognized by an ECU in different ways: polling,

case see figures 33-35 in document ECU StateManager.

**6.2.2.3.15 [SRS\_Can\_01032] The CAN Interface shall report a wake-up** 

*Description:* After the CAN Interface module checks the CAN controller and the CAN

*Use Case:* A wake up by CAN can be recognized by an ECU in different ways. In each

**6.2.2.3.16 [SRS\_Can\_01061] The CAN Interface shall provide dynamic** 

about the event and source that caused the wake-up.

use case see figures 33-35 in document ECU StateManager.

**to check for a CAN Wake-up event.**

find the wake-up source.

**notification to the ECU StateManager**

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Dependencies:*

⌈

⌈

⌈

⌋( RS\_BRF\_01704, RS\_BRF\_01664)

*Rationale:* Basic functionality

*Dependencies:* [SRS\_Can\_01032]

*Rationale:* Basic functionality

**TX Handles**

⌋( RS\_BRF\_01704, RS\_BRF\_01104,RS\_BRF\_01680)

⌋( RS\_BRF\_01704, RS\_BRF\_01664,RS\_BRF\_01680)

AUTOSAR CP Release 4.4.0

34 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

*Description:* Beside callback notification mechanisms at the same time a "Read

**6.2.2.3.19 [SRS\_Can\_01131] The CAN Interface module shall provide** 

*Use Case:* Dynamically calculated TX IDs. Only ranges of IDs are allowed that are

**6.2.2.3.17 [SRS\_Can\_01159] The CAN Interface shall provide dynamic** 

*Description:* The CAN Interface shall provide dynamic RX handles which can be

*Use Case:* Dynamically evaluated RX IDs. Typically used by TP or J1939, where the

**6.2.2.3.18 [SRS\_Can\_01130] Receive Status Interface of CAN Interface**

notification state of messages can be polled by upper layers

controller is defective) can be signalized via an error hook.

**the possibility to have polling and callback notification mechanism** 

Message Data" and "Read Message Status" API shall be able to be used.

Deterministic behavior of upper layers for time triggered behavior

only by a callback function, now also by a status information, which is

A fault occurred during the CAN transmit request (bus is blocked, CAN

*Description:* The CAN Interface shall additionally provide an Interface that the

accessible via the module interface.

Avoid strong coupling and dependencies

*Use Case:* The completion of a CAN transmit request command can be signaled not

be provided to the upper layers.

*Rationale:* Access to the CAN identifier by upper layers.

⌋( RS\_BRF\_01704,RS\_BRF\_01728,RS\_BRF\_01736)

defined

**RX Handles**

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:*

*Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01704)

*Rationale:* Flexible integration

**in parallel**

⌋( RS\_BRF\_01704)

⌈

⌈

⌈

known in the network. Typically used by TP, where the target address is coded within the CAN Identifier. The target address can't be statically

allocated by the upper layers. The ID and DLC of a dynamic RX handle will

It shall be Pre-Compile-Time configured whether to use this feature or not.

target and/or source addresses are coded within the CAN Identifier.

AUTOSAR CP Release 4.4.0

35 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

applications aren't interrupted by bus events *Use Case:* The notification of the completion of a CAN message reception event can

*Rationale:* Flexibility (The layer above should have the possibility to decide when and

*Rationale:* It shall be possible, that upper layers can adapt the access to new data and

*Use Case:* Gateway / CCP / Network Layer <=> Intersystem communication. Time

**6.2.2.3.20 [SRS\_Can\_01136] The CAN Interface module shall provide a service to check for validation of a CAN wake-up event**

*Description:* The CAN Interface module shall provide a service to check for validation of

*Use Case:* The Wake-up validation service should be called by the ECU Statemanager

**6.2.2.3.21 [SRS\_Can\_01129] The CAN Interface module shall provide a** 

*Description:* After getting information about new received data (by call get status

not dependent to the network traffic.

message to be received.

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌈

⌈

⌋( RS\_BRF\_01704, RS\_BRF\_01544)

*Rationale:* Reduce power consumption

⌋( RS\_BRF\_01704,RS\_BRF\_01680,RS\_BRF\_01664)

**upper layers (Polling mechanism)**

*Dependencies:* [SRS\_Can\_01032]

status of received CAN messages according to their needs and they are

(notification mechanism provide a small latency time, a polling mechanism provides a big latency time). Thus it shall be possible, to differentiate the read data and notification mechanisms between the different CAN

triggered Complex Drivers, which have strong restrictions to guarantee fixed reaction times and which shall ensure predictable behavior.

a CAN wake-up event (see SRS\_Can\_01032). It notifies the ECU StateManager about a validated wake-up event, only if a message was received correctly on the CAN bus where the wake-up event was detected.

be forwarded by the CAN Interface to upper layers, since the

**procedural interface to read out data of single CAN messages by** 

after the corresponding CAN Tranceiver was set to normal mode and the CAN Controller was started. During validation incoming messages must not

corresponding L-PDU channel groups should still be disabled (offline).

interface SRS\_SPAL\_00157) the upper layer must be able to read out data. Thus the CAN Interface shall provide a corresponding API ('ReadMessageData()') to read out data of received CAN messages. The described function shall be Pre-Compile-Time selectable

if data should be transferred /(data flow is controlled by upper layer Avoid strong coupling and dependencies (see Rationale of BSW 157) There are applications with deterministic behavior inside time triggered software systems. Deterministic behavior can only be ensured if these

be used to read out the data at point of time the upper layers needs it.

Different CAN Interface clients have different needs for latencies

AUTOSAR CP Release 4.4.0

Using the API the data are accessed either from the CAN Hardware buffer or from the shadow buffer of the CAN driver. This intermediate buffer needed e.g. data normalization for the 'GetMessageData()' API shall be

be configurable per network whether Standard or Extended Identifiers are

configurable for each CAN Rx Identifier.

**6.2.2.3.22 [SRS\_Can\_01140] The CAN Interface shall support both** 

*Description:* The CAN Interface shall support Standard and Extended Identifiers. It shall

**6.2.2.3.23 [SRS\_Can\_01141] The CAN Interface shall support both** 

*Use Case:* Usage of cheap Basic CAN Controllers in CAN networks with both Identifier

**6.2.2.3.24 [SRS\_Can\_01153] The Tx-Filter shall ensure, that the first** 

*Description:* This requirement describes an implementation variant beyond

SRS\_Can\_01140:

types

**case of partial networking**

into blocking mode.

*Dependencies:* [SRS\_Can\_01036]

feature shall be optional.

**Standard (11bit) and Extended (29bit) Identifiers at same time on** 

The CAN Interface shall be able to support Standard and Extended Identifiers at same time on one network (=mixed mode support).

In case of not purchasing this feature, SRS\_Can\_01140 is still valid.

**message which is sent on the bus is a Wakeup Frame (WUF) in the** 

Due to significant consequences on code efficiency and complexity, this

**Standard (11bit) and Extended (29bit) Identifiers**

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01704)

⌋( RS\_BRF\_01704)

⌈

⌈

⌈

*Use Case:*

⌋( RS\_BRF\_01704, RS\_BRF\_01544)

*Dependencies:* [SRS\_Can\_01141]

**one network**

supported *Rationale:* Standard CAN 2.0b functionality

36 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

*Description:* If a L-PDU gets activated for transmission the Tx-Filter shall be switched

AUTOSAR CP Release 4.4.0

If a Tx-Filter is in blocking mode, then all L-PDUs shall be discarded,

If a L-PDU is in blocking mode and the Wakeup Frame (WUF) gets

If the CAN-Interface receives a transmit notification of the WUF, the Tx-

If the Tx-Filter is in pass mode, then all L-PDUs shall be forwarded to the

except the Wakeup Frame (WUF).

lower layer.

BusOff

Mode.

be padded.

while reception.

**CAN and CAN FD frames**

**active mode for ECU passive mode**

*Use Case:* Diagnostics, switching all transmissions off temporarily

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**DLC**

*Type:* New

*Dependencies:* --

*Type:* New

⌋(RS\_BRF\_01712)

*Supporting Material:* ISO 11898-1

⌋(RS\_BRF\_01704)

⌈

⌈

⌈

⌋( RS\_BRF\_01704, RS\_BRF\_01680)

Filter shall be switched into pass mode.

the bus is the Wakeup Frame (WUF). *Use Case:* Starting communication from BusSleep Mode, PrepareBusSleep Mode,

transmitted it shall be forwarded to the lower layer.

*Rationale:* If partial networking is used the ECU must secure that the first message on

**6.2.2.3.25 [SRS\_Can\_01158] The CAN stack shall provide a TX offline** 

*Description:* The CAN stack shall provide a tx offline active mode to allow ECU Passive

**6.2.2.3.26 [SRS\_Can\_01160] Padding of bytes due to discrete CAN FD** 

*Description:* Unused bytes caused by discrete DLC for CAN FD frames > 8 bytes shall

*Rationale:* CAN FD frames support up to 64 bytes by using only 4 bit DLC to indicate

*Use Case:* PDUs are declared to different sizes than the discrete DLC for CAN FD.

these configurable sizes the unused bytes shall be padded.

payload length. However, the length for frames > 8 bytes can be configured to 12, 16, 20, 24, 32, 48, and 64 bytes. If a PDU does not exactly match

Sizes up to next discrete DLC must be padded to avoid misinterpretation

*Rationale:* ECU Passive Mode is used for disabling all Tx Requests by "simulating" successfull transmit requests towards applications.

The Tx-Filter shall not be activated during Bus-Off mode.

37 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

**6.2.2.3.27 [SRS\_Can\_01162] The CAN Interface shall support classic** 

AUTOSAR CP Release 4.4.0

38 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

*Description:* The CAN Interface shall support classic CAN and CAN FD L-PDUs. It shall

*Use Case:* CanIf has to differ between CAN and CAN FD L-PDUs to allow adequate processing in upper layers e.g. CanTp.

**6.2.2.3.28 [SRS\_Can\_01169] The CAN interface shall provide a** 

**function to return the current CAN controller error state**

*Description:* The function shall return the current driver state ACTIVE, PASSIVE and

*Use Case:* User of the CAN driver require setting a DTC in case of CAN passive or

**6.2.2.3.29 [SRS\_Can\_01171] The CAN Interface shall provide a** 

*Description:* The CAN interface shall report the current Rx and Tx error counters via

*Rationale:* The error counters are available in most CAN controllers, and AUTOSAR

*Use Case:* Provide information about current state of a CAN bus for diagnostic

**6.2.2.3.30 [SRS\_Can\_01172] The CAN Interface shall provide a** 

*Description:* If enabled, the CAN interface shall report all frames received and

*Use Case:* Mirroring of CAN bus traffic for diagnostic purposes.

*Rationale:* This functionality should reside in the CAN interface, because the CAN

**function to return the current CAN controller Rx and Tx error** 

should provide a standardized access to this information.

**function to provide received and transmitted frames to the Bus** 

transmitted by one CAN controller to the Bus Mirroring.

access to all CAN frames that the CAN driver handles.

interface abstracts from the different CAN driver modules, and still has

*Rationale:* Setting DTC when entering CAN passive or bus-off state.

assigned. *Rationale:* CAN (FD) standard functionality

BUSOFF.

bus-off state.

dedicated functions.

purposes.

*Supporting Material:* Concept 634 "Bus Mirroring"

*Supporting Material:* Concept 634 "Bus Mirroring"

*Dependencies:* [SRS\_Can\_01061] *Supporting Material:* ISO 11898-1

⌋(RS\_BRF\_01712)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**counters**

**Mirroring**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

⌈

⌋()

⌈

⌋()

⌈

⌋()

be configurable per L-PDU whether classic CAN or CAN FD frames are

AUTOSAR CP Release 4.4.0

39 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

*Use Case:* Delay of communication after BusOff detection to overcome temporay bus

*Description:* The CAN State Manager shall control the BusOff recovery algorithm. The

the communication shall configurable.

**6.2.2.4.1 [SRS\_Can\_01168] The CAN Interface shall implement an interface** 

*Description:* The CAN Interface shall implement an interface for de-initialization. This

*Use Case:* A CAN Stack shall be re-configured with a new configuration set without

**6.2.2.5.1 [SRS\_Can\_01029] The CAN Interface shall report bus-off state of a** 

*Description:* When the CAN Interface detects a bus-off state (by CAN Driver state

**6.2.3.1.1 [SRS\_Can\_01143] The CAN State Manager shall support a** 

**configurable BusOff recovery time**

disturbance.

*Use Case:* Any state transition is notified by the CAN Interface. The bus-off notification is typically handled by the CAN State Manager.

implemented in CAN State Manager.

service shall put the module in a state that accepts a subsequent

change notification) a notification call-back function shall be called that is

time between the CAN Controller detects a BusOff event and the restart of

**6.2.2.4 Shutdown Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**6.2.2.5 Fault Operation**

*Type:* Valid

*Supporting Material:* --

<span id="page-38-0"></span>**6.2.3 CAN State Manager**

*Type:* Valid

*Dependencies:* --

*Rationale:* Basic functionality

**6.2.3.1 Configuration**

*Rationale:* Basic functionality

*Dependencies:* [SRS\_Can\_01055]

⌋( RS\_BRF\_01704, RS\_BRF\_01664)

*Rationale:* Basic functionality

⌈

⌋()

⌈

⌈

**for de-initialization**

initialization call.

**device to an upper layer**

the need for an ECU reset.

AUTOSAR CP Release 4.4.0

40 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

*Use Case:* A CAN Stack shall be re-configured with a new configuration set without

[SRS\_Can\_01164]⌈ The CAN State Manager shall implement an interface for de-

*Description:* The CAN State Manager shall implement an interface for de-initialization.

This service shall put the module in a state that accepts a subsequent

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**6.2.3.3 Normal Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**6.2.3.4 Shutdown Operation**

*Type:* Valid

*Rationale:* Basic Functionality

⌋( RS\_BRF\_01704)

initialization.⌋ ()

*Rationale:* Basic functionality

**6.2.3.2 Initialization**

⌈

⌈

⌋( RS\_BRF\_01704, RS\_BRF\_01664, RS\_BRF\_01600)

**configurable BusOff recovery time**

communication mode.

⌋( RS\_BRF\_01704, RS\_BRF\_01664, RS\_BRF\_01600)

**assigned CAN Devices**

communication capability).

prepare them for sleep.

*Rationale:* Complexity of CAN Interface is reduced

initialization call.

the need for an ECU reset.

*Use Case:* Split of data and control flow

**6.2.3.2.1 [SRS\_Can\_01144] The CAN State Manager shall support a** 

*Description:* The CAN State Manager shall provide an interface to initialize the

*Use Case:* Different kinds of communication behaviours of ECUs after power-on (listen

**6.2.3.3.1 [SRS\_Can\_01145] The CAN State Manager shall control the** 

*Description:* The CAN State Manager shall start and stop the CAN Devices and shall

communication mode at power-on. The communication mode for initialisation shall be configurable. It shall be possible to start up with full communication mode, with silent communication mode or with no

only until application needs full communication capability or immediate full

AUTOSAR CP Release 4.4.0

41 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

**6.2.3.5.1 [SRS\_Can\_01146] The CAN State Manager shall contain a CAN BusOff recovery algorithm for each used CAN Controller**

*Description:* The CAN State Manager shall control the CAN BusOff recovery by a

possible within a configurable time. *Rationale:* Network controller specific error and bus state management

This chapter describes the requirements for the CAN Transport Layer [CanTp].

The AUTOSAR CAN Transport Layer generally bases on the [ISO 15765-2](#page-62-10) and [ISO](#page-62-11) 

**6.2.4.1.1 [SRS\_Can\_01066] The AUTOSAR CAN Transport Layer shall be statically configurable to support either single or multiple** 

*Description:* The AUTOSAR CAN Transport Layer shall be statically configurable to

configuration is done Pre-Compile-Time *Rationale:* When an ECU enables gateway capabilities, it must handle different

to be implemented in an optimizing way. *Use Case:* The use case is to provide both single and multiple connections in an optimizing way to save runtime and code size.

support either single or multiple connections in an optimizing way. This

message transmissions concurrently across distinct sub-networks. So the

But, most ECU's will only need single connection for diagnostic, which has

AUTOSAR Transport Layer allows concurrent connections.

algorithm. It shall report the production error "CAN BusOff" to the Diagnostic Event Manager. It shall report a specific "CAN BusOff" production error for each configured CAN network, if recovery is not

*Dependencies:* -- *Supporting Material:* --

**6.2.3.5 Fault Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

[15765-4](#page-62-11) specifications.

**6.2.4.1 Configuration**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01704, RS\_BRF\_01720)

<span id="page-40-0"></span>**6.2.4 Transport Layer CAN**

*Use Case:* See Rationale

⌋( RS\_BRF\_01704, RS\_BRF\_01664, RS\_BRF\_01600)

**connections in an optimizing way**

⌈

AUTOSAR CP Release 4.4.0

42 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

**PDU (also called L-SDU) with a unique identifier**

**6.2.4.1.4 [SRS\_Can\_01071] The CAN Transport Layer shall identify each N-**

**6.2.4.1.2 [SRS\_Can\_01068] The CAN Transport Layer shall identify each N-**

*Description:* The CAN Transport Layer identifies each N-SDU with a unique identifier.

*Use Case:* The PDU-Router can manipulate all N-SDUs (FlexRay, CAN and LIN)

**6.2.4.1.3 [SRS\_Can\_01069] CAN address information and N-SDU identifier** 

*Description:* An N-SDU represents either a specific connection defined by a set of

which are always defined for a connection.

*Rationale:* An N-SDU identifier is used to transmit or receive only one kind of

*Use Case:* To transmit or receive an applicative message, the CAN Transport

to a certain local address.

identical, generic connections.

*Rationale:* Independence of upper layer with the CAN-TP configuration.

So the upper layer can address a N-SDU without any assumption on the addressing mode configuration of the CAN-TP. Furthermore, a symbolic name may be assigned for each N-SDU identifier value to simplify usage of

regardless addressing mode particularity of its underlying protocols.

address information (N\_AI, consisting of MType, N\_TAtype, N\_TA, N\_SA,

combinations of address information excluding MType and N\_TAtype,

Thus, for a specific connection there exists a 1:1 relation between N-SDU ID and address information, while a generic connection is just restricted to certain addressing formats and functional/physical requests, and possibly

applicative message. N-SDUs are either associated with only one CAN address information (specific connection) or with a set of address information (generic connection). On the other hand, CAN address

Layer only needs the data and the N-SDU identifier.

dynamic TX and RX handles of the CAN Interface.

can belong to different functional groups.

information is either linked to just one specific connection or to a number of

 To receive and transmit diagnostic messages from different testers, the CAN Transport Layer shall handle the CAN ID directly, using

Partitioning of functions among multiple ECUs, therefore an ECU

and N\_AE) or a generic connection that represents a dedicated communication path to or from the upper layer for the possible

**SDU with a unique identifier.**

the API

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01704, RS\_BRF\_01720)

⌋( RS\_BRF\_01704, RS\_BRF\_01720)

**mapping**

AUTOSAR CP Release 4.4.0

43 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

communication) addressing

- Communication direction: sender or receiver

- Physical (1 to 1 communication) or functional (1 to n

- Addressing modes: refer to [\[SRS\\_Can\\_01078\]](#page-44-0)

*Description:* The CAN Transport Layer identifies each N-PDU with a unique identifier.

*Rationale:* Each CAN identifier correspond to only one N-PDU identifier of the CAN

*Use Case:* For optimization reasons, the CAN N-PDU identifier may be different to the

**6.2.4.1.5 [SRS\_Can\_01073] The CAN Transport Layer shall be statically** 

*Description:* The CAN Transport Layer shall be statically configurable per connection

or 8, 12, 16, 20, 24, 32, 48, or 64 (bytes) for CAN FD.

*Rationale:* Fulfill requirements of legislated OBD communication (ISO 15765-4) and let

**6.2.4.1.6 [SRS\_Can\_01074] The Transport connection properties shall be** 

*Description:* The CAN Transport connection configuration shall statically assign

- Minimum length of the N-SDU - Associated N-PDU identifier

properties of each N-SDU: - Its unique identifier

common configuration check is needed.

simplify the implementation

**configured to pad unused bytes of PDU**

CAN identifier.

32, 48, or 64))

communication. *Use Case:* For a full compatibility with old ECUs. *Dependencies:* [SRS\_Can\_01005] [SRS\_Can\_01086]

⌋( RS\_BRF\_01704, RS\_BRF\_01720, RS\_BRF\_01712)

**statically configured**

Because the CAN-TP uses the CAN Interface for transmission and

reception of N-PDU, these handles shall be unique in both layers. So some

Furthermore, a symbolic name may be assigned for each identifier value to

Transport Layer. So a N-PDU may be completely identified by an identifier.

whether to pad unused bytes or not. This affects the last Consecutive Frame (CF), Single Frames (SF) and Flow Control (FC). In the case where CAN FD padding is mandatory for DLC values greater than eight when the length of the data to be transmitted is not equal to one of the discrete length values defined in the ISO 11898-1:2014 DLC table, pad bytes will be added. In case of padding the DLC will always be 8 (bytes) for classic CAN

The DLC check shall run on the used bytes only. If padding is configured or mandatory, the DLC check shall run over all bytes (DLC = 8, 12, 16, 20, 24,

this feature optional for OEM enhanced diagnostics and applicative

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌈

⌈

⌋( RS\_BRF\_01704, RS\_BRF\_01720)

AUTOSAR CP Release 4.4.0

- In case of an extended addressing mode connection: N\_TA and

channels. That means the CAN Transport Layer shall be able to manage a

This service shall initialize all global variables of the module and set all

shall be initialized. If it is not the case, the services have to return an error

reception and a transmission at same time on the same channel.

N\_SA values

manage a transport connection.

**duplex communication for TP channels**

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**6.2.4.2 Initialization**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌈

⌈

⌈

⌋( RS\_BRF\_01704, RS\_BRF\_01720)

*Rationale:* Save Can Identifiers.

⌋( RS\_BRF\_01704, RS\_BRF\_01720)

*Rationale:* Basic functionality.

⌋( RS\_BRF\_01704, RS\_BRF\_01720)

*Rationale:* Basic functionality.

**interface for initialization**

*Use Case:* Set Transport Layer software to a defined state

**operational before initializing the module**

*Rationale:* At runtime the CAN TP module must have all the needed information to

*Use Case:* This information can be used at generation time to check the network configuration with a TP point of view.

**6.2.4.1.7 [SRS\_Can\_01149] The CAN Transport Layer shall support full-**

*Description:* The CAN Transport Layer shall support full-duplex communication for TP

*Use Case:* OEM specific non diagnostic applications which do require a full duplex implementation of the CAN transport protocol.

**6.2.4.2.1 [SRS\_Can\_01075] The CAN Transport Layer shall implement an** 

transport protocol connections in a default state (Idle)

**6.2.4.2.2 [SRS\_Can\_01076] The CAN Transport Layer services shall not be** 

*Description:* The CAN Transport Layer implements an interface for initialization.

44 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

*Use Case:* To avoid usage of the module without a complete initialization this could

*Description:* Before using the transmission capabilities of the CAN Transport Layer, it

and a development error shall be reported

AUTOSAR CP Release 4.4.0

45 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

cause the transmission of corrupted frames.

**6.2.4.3.1 [SRS\_Can\_01078] The AUTOSAR CAN Transport Layer shall** 

extended, mixed 11 bit, mixed 29 bit and normal fixed addressing formats

addressing mode is required for remote diagnostics in automotive area.

**support the ISO 15765-2 addressing formats**

*Description:* The AUTOSAR CAN Transport Layer shall support the normal,

*Use Case:* In addition to the normal and extended addressing format, the mixed

**6.2.4.3.2 [SRS\_Can\_01079] The CAN Transport Layer shall be compliant** 

notification services concerning TP messages:

*Rationale:* In AUTOSAR architecture, the CAN Transport Layer is placed between the

*Use Case:* The CAN Transport Layer has to support the notification services called by

**6.2.4.3.3 [SRS\_Can\_01081] The value of CAN Transport protocol timeouts** 

**shall be statically configurable for each connection**

*Description:* All the defined timeout of the ISO 15765-2 specification are statically

configurable for each connection

Time, Link-Time or Post-Build-Time *Rationale:* To adapt the timeout value to the ECU application domain.

*Use Case:* The communication constraints may be totally different between a

Hint: BusOff management is handled by the CAN State Manager

The configuration parameters shall be allowed to be of types Pre-Compile-

**with the CAN Interface module notifications**

*Description:* The CAN Transport Layer shall only implement the CAN Interface

- Reception notification - Tx confirmation

PDU Router and the CAN Interface.

the CAN Interface. *Dependencies:* [SRS\_Can\_01003], [SRS\_Can\_01009]

of ISO 15765-2.

*Dependencies:* -- *Supporting Material:* --

<span id="page-44-0"></span>**6.2.4.3 Normal Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01704,RS\_BRF\_01720)

⌈

⌈

⌈

⌋( RS\_BRF\_01704, RS\_BRF\_01720)

*Rationale:* Basic functionality.

⌋( RS\_BRF\_01704, RS\_BRF\_01720)

AUTOSAR CP Release 4.4.0

diagnostics connection and an applicative one (e.g. display data).

respect the behavior defined in chapter "unexpected arrival of network protocol data unit" of the ISO-15765-2 specification. For others errors, the

(DLC = 8), the PDUs are sent without initializing the unused bytes

to eight and that unused data bytes of a CAN frame are undefined.

that CAN DLC contained in every diagnostic CAN frame shall always be set

connection, it should also be possible to configure if it has to deal with both normal and extended addressing mode in parallel or only one of the normal

addressing mode e.g. usage of OBD (normal addressing) and UDS

increased runtime and resources needs within the µC.

*Description:* If an unexpected N-PDU is received by the CAN Transport Layer, it shall

CAN-TP just aborts the segmentation session

*Use Case:* What happens when receiving the third CF frame instead of the second

⌋( RS\_BRF\_01704, RS\_BRF\_02168, RS\_BRF\_01600,RS\_BRF\_01720)

**6.2.4.3.5 [SRS\_Can\_01086] Data padding value of unused bytes**

*Description:* When the CAN Transport Layer is configured to have fixed data length

*Rationale:* Setting unused data in the last frame to a specific value will result in

*Use Case:* The ISO 15765-4 recommendation for OBD communication explicitly says

**6.2.4.3.6 [SRS\_Can\_01116] The AUTOSAR CAN Transport Layer shall be able to manage both normal and extended modes in parallel**

*Description:* When the CAN Transport Layer is configured to support more than one

or extended addressing mode

(extended addressing) in parallel

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01720)

*Supporting Material:* [ISO 15765-4](#page-62-11) §7

⌈

⌈

⌈

*Supporting Material:* [ISO 15765-2](#page-62-10) specification

⌋( RS\_BRF\_01704, RS\_BRF\_01600,RS\_BRF\_01720)

**6.2.4.3.4 [SRS\_Can\_01082] Error handling**

*Rationale:* To define the layer behavior on error.

one?

*Supporting Material:* [ISO 15765-2](#page-62-10) specification

46 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

*Rationale:* Do not constrain communication capabilities when concurrent connection is allowed. But let it as an OEM specific decision. *Use Case:* A CAN sub-network could mix connection with either normal or extended

AUTOSAR CP Release 4.4.0

47 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

**6.2.5.1.1 [SRS\_Can\_01090] The bus transceiver driver package shall offer** 

**for a given bus and the supported notifications**

**configuration parameters that are needed to configure the driver** 

**6.2.4.3.7 [SRS\_Can\_01148] The AUTOSAR CAN Transport Layer shall provide a service to enable dynamic setting of protocol** 

*Description:* The AUTOSAR CAN Transport Layer shall provide a service to change BS

*Use Case:* Slow down a flash reprogramming process in case high performance ECUs

**6.2.4.3.1 [SRS\_Can\_01163] The AUTOSAR CAN Transport Layer shall** 

*Description:* The CAN Transport Layer shall support classic CAN and CAN FD

*Use Case:* Utilizing the extended payload and the increased baud rate of CAN FD improves communication performance.

are connected to networks with less performance gateways.

**support classic CAN and CAN FD communication as specified by** 

and STmin parameters during run-time.This service enable the dynamic setting of protocol parameters according to ISO 15765-2 specification.

Modify the parameters in case a CAN stack is not post build configurable.

communication. This includes the support of N-PDUs up to 64 Bytes length, the extension of the maximum transmission length to 4GBytes, and the differentiation between classic CAN and CAN FD communication.

*Supporting Material:* --

*Type:* Valid

*Dependencies:* --

*Type:* New

⌋(RS\_BRF\_01712)

**6.2.5.1 Configuration**

*Type:* Valid

*Description:* Typical parameters are:

⌋(RS\_BRF\_01720)

**parameters**

*Rationale:* Dynamic slow down of communication.

*Supporting Material:* [ISO 15765-2](#page-62-10) specification

**ISO 15765-2**

*Rationale:* CAN FD capable transport protocol

*Supporting Material:* [ISO 15765-2](#page-62-10) specification

<span id="page-46-0"></span>**6.2.5 CAN Bus Transceiver Driver**

*Dependencies:* [SRS\_CAN\_01161] [SRS\_CAN\_01162]

⌋(RS\_BRF\_01720)

⌈

⌈

AUTOSAR CP Release 4.4.0

- Max. supported baudrate of each bus to enable the detection of

- Call context of the notification functions (ISR, polling) to enable detection of necessary data consistency mechanisms during configuration time Please refer to the corresponding software specification for a more detailed

It must be possible to configure the used transceiver type independently for each bus. This includes also mixed systems with e.g. two CANs using

Transceiver handling depends strongly on the used device. Therefore each transceiver may need its own implementation within the driver and only

A general solution for the transceiver driver for all use cases might not be

In some cases more than one CAN controller is attached to the same bus

Case b) is a very rarely used setup and is therefore not covered by this

By default each CAN controller is attached to an own bus and needs

to increase the number of mailboxes. Two alternatives appear: a) These CAN controllers share the same bus transceiver b) Each CAN controller has an own bus transceiver Case a) is covered within this spec and shall be supported by this

configuration errors - Wakeup by bus

*Rationale:* Basic functionality for transceiver configuration.

**the configuration for more than one bus**

different bus physics.

possible.

AUTOSAR driver.

*Rationale:* Basic functionality for transceiver configuration *Use Case:* Multi bus systems, e.g. CAN-CAN gateways

driver

**supported bus.**

view

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01704)

⌈

⌈

⌋( RS\_BRF\_01704, RS\_BRF\_01136)

- Transceiver control via SPI or port pin

**6.2.5.1.2 [SRS\_Can\_01091] The CAN bus transceiver driver shall support** 

*Description:* The driver shall be able to support multiple CAN busses on the ECU.

Only Pre-Compile-Time configuration shall be possible

known and supported devices could be selected.

therefore an own bus transceiver.

48 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

**6.2.5.1.3 [SRS\_Can\_01092] The bus transceiver driver shall support the** 

**independent configuration of the bus operation mode for each** 

AUTOSAR CP Release 4.4.0

49 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

**transceivers in their pre-selected operation modes**

**6.2.5.2.1 [SRS\_Can\_01096] The bus transceiver driver shall provide an API to initialize the driver internally and set then all attached** 

*Description:* Due to the different startup requirements on a multiple CAN bus ECU, the

**6.2.5.1.4 [SRS\_Can\_01095] The bus transceiver driver shall support the** 

**change notification for "wakeup by bus" events**

*Description:* One wakeup by bus event notification shall be supported to one higher

*Rationale:* Efficient coupling between bus transceiver driver and upper layers.

- Partial networking support

- SPI timeout parameter

*Rationale:* To support partial networking tranceivers. *Use Case:* Partial network configurations are affected.

⌋( RS\_BRF\_01184, RS\_BRF\_01088,RS\_BRF\_01704)

**6.2.5.1.5 [SRS\_Can\_01154] The bus transceiver driver package shall offer** 

- CAN ID of the Remote Wake-up Frame (RWUF)

**configuration parameters that are required to configure the driver** 

**compile time configuration of one notification to an upper layer for** 

layer. The upper layer shall be configurable during compile time.

If a transceiver does not support "wakeup by bus", this notification is never

initialization *Rationale:* Basic functionality for transceiver configuration

called for this bus

CAN transceiver driver shall support the independent pre-selection of the bus operation mode to which each transceiver is set during the driver

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

**6.2.5.2 Initialization**

⌋(RS\_BRF\_01704)

*Dependencies:*

*Use Case:* See SRS\_Can\_01106 *Dependencies:* [SRS\_Can\_01106]

**for partial networking**

*Description:* Typical parameters are:

<span id="page-48-0"></span>⌋(RS\_BRF\_01704)

⌈

⌈

*Use Case:* Multi bus systems

AUTOSAR CP Release 4.4.0

50 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

*Description:* The driver must be initialized during the power-up/reset sequence of the

**6.2.5.2.2 [SRS\_Can\_01155] The bus transceiver driver shall support the** 

*Description:* The CAN Interface shall support the selection of one configuration set out

parameter passed via the initialization interface. This is typically done once during startup

hence determining the necessary configuration)

**6.2.5.3.1 [SRS\_Can\_01097] CAN Bus Transceiver driver API shall be** 

*Description:* The bus transceiver driver API shall execute the requested action

the AUTOSAR BSW stack.

*Use Case:* Rationale of this request is that at the startup of the ECU some external

of a list of different static configuration sets. This shall be done by a

condition could determine the ECU configuration, without needing coding through a tester or an EOL process (e.g. a coded connection plug, which signals through a digital code were an ECU is connected in a given vehicle,

immediately and shall deliver the result state immediately to the caller.

This will ease up the implementation of wakeup and sleep concepts within

Depending on the used drivers to control the transceivers (e.g. DIO, SPI), they must be already available and working when the transceiver driver is

The wakeup reason has to be detected and stored during the execution of

The bus transceiver driver setup information must provide the necessary configuration data to enable the generation tool to select the appropriate control mechanism (e.g. SPI, I/O ports) and to guarantee the correct allocation of the necessary communication resources and initialization

⌈

⌈

⌈

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

**6.2.5.3 Normal Operation**

*Type:* Valid

*Dependencies:* [SRS\_Can\_01096]

⌋( RS\_BRF\_01704, RS\_BRF\_01136)

**synchronous**

⌋( RS\_BRF\_01704)

ECU.

initialized.

*Use Case:* Basic functionality for transceiver control.

sequences.

**selection of configuration sets**

*Rationale:* Support of different configurations during runtime

*Dependencies:* [SRS\_Can\_01103]

the driver initialization, too

*Rationale:* Set bus transceivers and driver in a pre-defined and known state

AUTOSAR CP Release 4.4.0

Some API may require an asynchronous behaviour due to hardware

transition to Standby mode. In addition, some power concepts have the need to set the transceiver to Standby only instead of Sleep mode.

Not all transceivers will support such a state. If this is true for a given device, the driver shall confirm the state transition with success

into the sleep mode. The transceiver shall be switched now to a state where the wakeup via bus is supported and the power consumption is as

Not all transceivers will support such a state. If this is true for a given device, the drive shall confirm the state transition with success

into the sleep mode. The transceiver is already in StandBy and shall be

Please note that the state sleep of the transceiver is often similar to the

*Rationale:* Better usage of transceiver functionality in the complex AUTOSAR BSW

*Use Case:* Atomic transition to other operation mode; easier and better abstraction for

**6.2.5.3.2 [SRS\_Can\_01098] The bus transceiver driver shall support an API to send the addressed transceiver into its Standby mode**

*Description:* Many transceivers support the transition to the Sleep mode only via the

*Rationale:* Implementation of ECU low power modes with wakeup via bus and internal. *Use Case:* The upper service layers agreed together with other nodes to set the bus

low as possible for the current state of the ECU.

**6.2.5.3.3 [SRS\_Can\_01099] The bus transceiver driver shall support an API to send the addressed transceiver into its Sleep mode**

*Rationale:* Implementation of ECU low power modes with wakeup via bus and internal. *Use Case:* The upper service layers agreed together with other nodes to set the bus

switched to Sleep with lowest power consumption.

*Description:* The transition to sleep mode will be requested with this API.

state "unpowered" of the ECU.

upper layers like the ECU state manager or ComManager. Improved testability compared to asynchronous handling.

limitations (SPI).

environment.

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

⌋( RS\_BRF\_01704)

⌋( RS\_BRF\_01704)

*Dependencies:* [SRS\_Can\_01099]

*Dependencies:* [SRS\_Can\_01098]

⌋( RS\_BRF\_01704)

⌈

⌈

51 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

**6.2.5.3.4 [SRS\_Can\_01100] The bus transceiver driver shall support an API to send the addressed transceiver into its Normal mode**

**6.2.5.3.5 [SRS\_Can\_01101] The bus transceiver driver shall support an API to read out the current operation mode of the transceiver of a** 

*Description:* The current operation mode of the transceiver will be necessary for upper

*Use Case:* Check for current operational mode during development and via diagnostic

**6.2.5.3.6 [SRS\_Can\_01103] The bus transceiver driver shall support an API** 

*Description:* The transceiver driver shall be able to store the local view "who has requested the wakeup: bus or internally". - Bus: The bus has caused the wakeup.

been occurred.

network wake-up

"sleep" again

caused the wakeup.

layers (e.g. diagnostics). The API shall always return the current state seen

by the transceiver driver (this may be a locally stored state, too)

**to read out the reason of the last wakeup of a specified bus within** 

- Internally: The wakeup has been caused by software

- Sleep: The transceiver is in operation mode sleep and no wakeup has

- Partial network wake-up: If the transceiver hardware supports a Partial

- Wake pin: An edge on the wake pin of the transceiver (if present) has

When a wakeup has occurred, the API shall always return the first detected wakeup reason (e.g. if a wakeup by bus occurs and than nearly at the

After leaving the operation mode Normal, the wakeup reason shall be set to

The wakeup reason should be "sleep" when the operation mode is not

same time an internal wakeup, the wakeup reason is "bus".).

*Description:* All transceivers support this state due to it's the "working state"

*Use Case:* All communication must be enable to communicate.

**specified bus within the ECU**

*Rationale:* State access to transceiver driver

command.

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**the ECU**

*Type:* Valid

⌋( RS\_BRF\_01704)

⌋( RS\_BRF\_01704)

*Rationale:* Communication!

52 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

Normal and no wakeup has been occurred.

AUTOSAR CP Release 4.4.0

53 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

corresponding bus transceiver has wakeup capability.

*Description:* ICU driver shall call this API in case of wake up by bus events. One

wakeup by bus event.

**6.2.5.3.8 [SRS\_Can\_01138] The CAN Bus Transceiver Driver shall provide** 

**one callback function for lower layer ICU Driver for wake up by** 

parameter of this function shall refer to the CAN bus which has caused the

This API shall be compile time configurable and only available if the

If support of wake up by bus is disabled or wake up by bus events are

*Rationale:* Detection of wakeup reason during development and via diagnostic

**6.2.5.3.7 [SRS\_Can\_01106] The bus transceiver driver shall call the** 

*Description:* The CAN Bus Transceiver Driver gets a wake up by bus events either

*Rationale:* Efficient coupling between bus transceiver driver and upper layers.

the NM decide how to handle the event.

to the µC via e.g. a port pin.

See ⌋[\(RS\\_BRF\\_01704\)](#page-48-0)

[\[SRS\\_Can\\_01095\]](#page-48-0) for details, too. *Dependencies:* Upper layer, i.e. one of (bus specific) NM or ECU state manager. [SRS\_Can\_01095], [SRS\_Can\_01138]

*Use Case:* The bus transceiver detects a wakeup condition on the bus and shows this

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

**bus events**

**event is detected**

over the event.

notification.

capability

⌋( RS\_BRF\_01704, RS\_BRF\_01064, RS\_BRF\_01680)

⌋( RS\_BRF\_01704)

⌈

⌈

command. May also be used by the NM or ECU state manager.

**appropriate callback function of EcuM in case a wakeup by bus** 

through a notification of a lower layer or through polling lower layers. In these cases bus transceiver driver will call appropriate API of EcuM to hand

It shall be possible to support more than one bus within the ECU with this

This requirement only applies for transceivers with the appropriate wakeup

Further handling depends on current ECU state. Assumed the ECU is halted, the change on the port may terminate the HALT statement and let the processor continue its work. The assigned port interrupt will be executed and this handler is called. Now, the transceiver driver will store the wakeup reason and give the call via this notification to e.g. the NM to let

AUTOSAR CP Release 4.4.0

54 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

polled this functions shall be removed.

*Rationale:* Efficient coupling between lower layers and bus transceiver driver.

**6.2.5.3.9 [SRS\_Can\_01156] The bus transceiver driver shall support wake** 

*Description:* If partial networking is supported by bus tranceiver hardware, then the

*Rationale:* Additional wake-up reasons for partial networking transceivers

⌋( RS\_BRF\_01704, RS\_BRF\_01104,RS\_BRF\_01680,RS\_BRF\_01664)

**the transition to standby/sleep is in progress**

*Use Case:* Partial network configurations are affected.

each ECU.

standby/sleep

*Use Case:* All busses with a wakeup by bus are affected.

*Rationale:* Safe wakeup and sleep handling.

⌋( RS\_BRF\_01704, RS\_BRF\_01680,RS\_BRF\_01664)

**up events by a Remote Wake-up Pattern (RWUP) or Remote Wake-up Frame (RWUF) if partial networking is supported by the tranceiver** 

(RWUF) shall be supported by the bus transceiver driver.

**6.2.5.3.10 [SRS\_Can\_01107] The CAN Transceiver Driver shall support** 

*Description:* Wakeup by bus is always asynchronous to the internal transition to sleep.

API to enter the standby/sleep mode has finished.

**the situation where a wakeup by bus occurs during the same time** 

In worst case, the wakeup occurs during the transition to sleep. This situation must be covered by the software design and explicitly tested for

The driver shall create a wakeup notification by bus immediately after the

The calling/controlling component (NM or ECU state manager) must be

capable to handle the wakeup immediately after requesting the

wake-up reasons Wake-up Pattern (RWUP) or Remote Wake-up Frame

transceiver communication.

*Use Case:* Notification of wake up by bus events by lower layer.

⌋( RS\_BRF\_01704, RS\_BRF\_01064, RS\_BRF\_01680)

*Dependencies:* [SRS\_Can\_01106]

*Supporting Material:* --

**hardware**

*Dependencies:* [SRS\_Can\_01106]

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

This API shall be synchronous or asynchronous depending on the

AUTOSAR CP Release 4.4.0

55 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

*Description:* This API is part of the shutdown flow of a CAN communication channel.

**6.2.5.3.11 [SRS\_Can\_01115] The bus transceiver driver shall support an API** 

*Description:* To enable upper layers to command the bus transceiver safe into its

notification shall then be processed immediately.

**6.2.5.4.1 [SRS\_Can\_01108] The bus transceiver driver shall support the** 

*Description:* In general, for startup the bus transceivers shall not be enabled until the

*Supporting Material:* See joint work group meeting WP CAN/LIN and WP Mode Management on

**6.2.5.4.2 [SRS\_Can\_01157] The bus transceiver driver shall provide an API** 

**for clearing the WUF bit in the tranceiver hardware**

**AUTOSAR ECU state manager in a way that a safe system startup** 

power supply is available and stable to prevent errors on the bus. Also the

communication hardware and driver must not be enabled until the

For shutdown, the communication must be stopped according to the AUTOSAR NM algorithm, the CAN/LIN drivers must be stopped and then the transceivers may be set to standby/sleep, too. The correct sequence depends on the used bus and the wakeup sleep concept of AUTOSAR

The API clears the WUF flag in the transceiver hardware to be able to

transceiver is configured into its normal operation mode.

wakeup notification is necessary.

*Rationale:* Safe wakeup and sleep handling.

⌋( RS\_BRF\_01704, RS\_BRF\_01680,RS\_BRF\_01664)

**and shutdown is possible**

*Rationale:* Safe system start up and shut down *Use Case:* Systems with support for wakeup by bus.

2005-01-11/12 for results.

*Use Case:* All busses with a wakeup by bus are affected.

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**6.2.5.4 Shutdown Operation**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

⌋( RS\_BRF\_01704, RS\_BRF\_01096)

**to enable and disable the wakeup notification for each bus separately**

standby and/or sleep state, an additional API to disable and enable the

If the notification is disabled, driver shall not perform the notification but store the event internally until the notification is enabled again. The

It shall be possible to clear a pending wakeup event. If no further wakeup

event occurs, no notification shall be performed after enabling the notification again. If a further wakeup event occurs it shall be notified

AUTOSAR CP Release 4.4.0

signal a following wake-up frame. For CAN transceivers supporting Partial Networking the detection of wake-up frames is also possible in transceiver normal mode. This ensures that no wake-up frame is lost during ECU transition to standby mode, after the WUF flag has been cleared.

*Rationale:* Safe system start up and shut down

⌋( RS\_BRF\_01704, RS\_BRF\_01680,RS\_BRF\_01664)

**transceiver for correctness**

a transceiver is in.

*Rationale:* Diagnostics and trouble shooting

*Dependencies:*

⌈

*Supporting Material:* --

**6.2.5.5 Fault Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-55-1"></span>**6.3.1 CAN Driver**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01704)

⌈

⌋( RS\_BRF\_01704, RS\_BRF\_01544)

<span id="page-55-0"></span>**6.3 Non functional requirements**

2.0.0

*Rationale:* Re-use of requirements validfor all Drivers

*Use Case:* Systems with support for partial networking.

**6.2.5.5.1 [SRS\_Can\_01109] The bus transceiver driver shall check the** 

*Description:* Depending on the supported transceiver device, the driver shall check the

2) Detection of corrupted SPI communication

malfunction of the µC, SW or a defect transceiver device.

*Use Case:* 1) Detection of defect or misbehaving transceiver hardware

offsets) are not in the scope of this API.

**control communication to the transceiver and the reaction of the** 

correctness of the executed control communication and the operation mode

A separation of errors according to [SRS\_BSW\_00337] shall be done

The check shall only be applied to errors within the transceiver or the transceiver control communication (ports or SPI), i.e. errors caused by

"Errors" caused by the "outer world" (e.g. disturbed bus lines or ground

56 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

*Use Case:* CAN Driver is in the same layer as other Drivers (SCI, SPI). Therefore the

CAN driver shall fulfill the general SPAL requirements also.

**6.3.1.1 [SRS\_Can\_01033] The CAN Driver shall fulfill the general requirements for Basic Software Modules as specified in [AUTOSAR\\_SRS\\_SPAL](#page-62-12)**

*Description:* Based on Requirements in Document AUTOSAR\_SRS\_SPAL version

AUTOSAR CP Release 4.4.0

57 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

Network Management and CAN State Manager

drivers (internal and external) may exist in one ECU.

**6.3.1.2 [SRS\_Can\_01034] The CAN Driver shall offer a Hardware independent** 

*Description:* The Interface between CAN Driver and CAN Interface shall be independent

*Use Case:* Same CAN Interface implementation can be used for different µCs.

**6.3.1.3 [SRS\_Can\_01035] The CAN Driver shall support multiple CAN** 

*Description:* The CAN Driver shall support multiple CAN controllers inside one CAN

*Use Case:* Devices exist on the market that incorporate several CAN controller in one

**6.3.2.1 [SRS\_Can\_01121] CAN Interface shall be the interface layer between** 

*Description:* The CAN Interface is the single interface for all upper Layers for CAN

**the underlying CAN Driver(s) and CAN transceiver Driver(s) and Upper** 

The CAN Interface is the single user of the CAN Driver and the CAN

Architecture\_SoftwareArchitecture) may access the same CAN Hardware Unit. Also more than one CAN Hardware Unit with their corresponding

Users of the CAN Interface may be the PDU Router, CAN Transport Layer,

It shall be possible Pre-Compile-Time to de-select an unused CAN

The implementation of the CAN Driver is hardware dependent and statically

from underlying hardware.

configurable

**controllers of the same CAN hardware unit**

Hardware unit.

Controller *Rationale:* Coverage of hardware capabilities

device.

operation.

*Rationale:* Interfaces and interaction

Transceiver Driver.

*Use Case:* Different upper layers (as described in AUTOSAR\_WP

*Supporting Material:* AUTOSAR\_WP Architecture\_SoftwareArchitecture

<span id="page-56-0"></span>**6.3.2 CAN Interface (Hardware Abstraction)**

*Dependencies:* [SRS\_Can\_01053]

**interface.**

*Type:* Valid

*Rationale:* Portability

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

**Layers**

*Type:* Valid

*Dependencies:* --

⌋( RS\_BRF\_01704)

*Dependencies:* [SRS\_Can\_01001]

⌋( RS\_BRF\_01704, RS\_BRF\_01552)

⌈

⌈

AUTOSAR CP Release 4.4.0

58 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

*Use Case:* Encapsulation of hardware dependencies within CAN Driver and Interface.

Modules accessing the CAN State Manager don't need to be hardware

⌋( RS\_BRF\_01000, RS\_BRF\_01008, RS\_BRF\_01016)

*Rationale:* Portability and reusability.

**abstract API to upper layer**

*Dependencies:* [SRS\_Can\_01034]

⌋(RS\_BRF\_01000,RS\_BRF\_01552)

software layers.

⌈

⌈

⌈

*Type:* Valid

*Supporting Material:* --

<span id="page-57-0"></span>**6.3.3 CAN State Manager**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01056)

**6.3.2.2 [SRS\_Can\_01001] The CAN Interface implementation and interface shall be independent from underlying CAN Controller and CAN Transceiver**

*Description:* The implementation may depend on the amount of available resources of

*Use Case:* Encapsulate implementation details of a specific CAN controller from higher

**6.3.3.1 [SRS\_Can\_01142] The CAN State Manager shall offer a network** 

network abstract interface.

BusOff Recovery

peripherals of each network.

*Use Case:* The bus state manager controls the states of the network specific

**6.3.3.2 [SRS\_Can\_01014] The CAN State Manager shall offer a network configuration independent interface for upper layers**

*Description:* The interface of the CAN State Manager to upper layers shall be independent from the network configuration.

*Rationale:* Abstraction between Com Manager and networks

*Rationale:* Layer Concept. Information hiding.

specific

 Init Start Stop WakeUp Sleep

*Description:* The interface of CAN State Manager to the upper layer (ComM) shall be a

peripherals CAN controller(s) and CAN Transceiver(s):

encapsulates different mechanisms of hardware access.

the underlying hardware (i.e. number of CAN Controllers, Hardware Object Handles, HW cancellation allowed) but the Hardware Abstraction Layer

The CAN State Manager shall handle the states of peripherals assigned to a network. It shall perform following actions to control the states of the

AUTOSAR CP Release 4.4.0

59 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

*Use Case:* By using coherent API (homogeneity of service parameters and so on) the

readability and maintainability of source code are improved.

**6.3.4.1 [SRS\_Can\_01065] The AUTOSAR CAN Transport Layer shall be based** 

*Description:* If no requirement is explicitly added or excluded, the implementation of the

15765-4 for on-board diagnostics (OBD) communication

- Segmentation of data in transmit direction - Collection of data in receive direction

with ISO 15765-2 with some restrictions/additions.

**6.3.4.2 [SRS\_Can\_01111] The CAN Transport Layer shall be the interface layer between PDU Router and CAN Interface for CAN messages needing** 

*Description:* The CAN Transport Layer is used by the PDU Router to transmit and

AUTOSAR CAN Transport Layer shall follow the ISO 15765-2 specification for OEM enhanced (diagnostics or applicative) communication and ISO

The ISO 15765-2 and 15765-4 specifications are the most used CAN

- Detection of errors (message loss/doubling/sequence)

receive CAN messages coming from the Diagnostic Communication

Because the PDU Router communicates through both CAN Transport and CAN Interface, their two interfaces shall be coherent (i.e. if they provide a similar primitive, for example Transmit, parameters of those primitives must

To process transmission the CAN Transport module uses services of the

The network layer described in ISO 15765-4 specification is in accordance

Refer to the AUTOSAR CAN Transport Protocol software specification for

**on ISO 15765-2 and 15765-4 specifications**

*Rationale:* Reuse of existing standards for AUTOSAR BSW.

*Use Case:* Transport protocol on CAN according to ISO 15765-2:

the appropriate version

*Supporting Material:* [ISO 15765-2](#page-62-10) and [ISO 15765-4](#page-62-11) specifications

**transport protocol functionalities**

Manager.

CAN Interface

*Rationale:* Interfaces and interaction

*Dependencies:* BSW01118--

⌋(RS\_BRF\_01720)

be as similar as possible).

*Supporting Material:* AUTOSAR\_WP Architecture\_SoftwareArchitecture

Transport Layer in automotive area.

- Control of data flow

*Dependencies:* -- *Supporting Material:* --

<span id="page-58-0"></span>**6.3.4 Transport Layer CAN**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

⌋( RS\_BRF\_01720)

⌈

⌋( RS\_BRF\_01064)

AUTOSAR CP Release 4.4.0

60 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

This chapter describes requirements that shall be fulfilled by the CAN Driver and

**6.3.4.3 [SRS\_Can\_01112] The CAN Transport Layer interface shall be independent of its internal communication configuration**

*Description:* The CAN Transport Layer shall offer the PDU Router an interface that is

*Rationale:* Layered Software Architecture. Information hiding. Common interface for all

**6.3.5.1.1 [SRS\_Can\_01110] CAN Bus Transceiver driver shall handle the transceiver specific timing requirements internally**

*Description:* The communication between the µC and the transceiver is performed via

must be handled within the bus transceiver driver.

time depends on the used µC and e.g. system clock.

usage will be different for such a hardware device

*Use Case:* E.g. toggling a port pin performs the transition from StandBy to Sleep for

ports or SPI or both. If ports are used, applying values in a predefined sequence and with a given timing to the ports are used to communicate and change the hardware operation modes. These sequences and timings

Small times like the 50µs for TJA1054 "reaction time of go-to-sleep command" may be implemented as a wait loop inside the driver.

Disadvantages are that this time is lost for the other software and the wait

Large wait times (e.g. >200µs) may require an asynchronous API of the bus transceiver driver. Disadvantage is then that the complete API and

the TJA1054. The port value must be kept for at least 50µs to guarantee the transceiver has detected and handled the request in hardware.

addressing, etc.) and implementation.

properties

applications

*Rationale:* Correct handling of used transceiver

<span id="page-59-1"></span>**6.3.6 CAN Driver and Interface together**

completely independent to its internal communication configuration (N\_TA

The interface shall just deal with PDU identifiers and data units (N-SDU)

value, extended or normal addressing mode, functional or physical

⌈

⌈

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

⌋(RS\_BRF\_01720)

*Dependencies:* [SRS\_Can\_01014]

<span id="page-59-0"></span>**6.3.5 CAN Bus Transceiver Driver**

**6.3.5.1 Timing Requirements**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

CAN Interface together.

⌋(RS\_BRF\_01704)

AUTOSAR CP Release 4.4.0

61 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

**6.3.6.1 [SRS\_Can\_01125] The CAN stack shall ensure not to lose messages in** 

*Description:* The CAN stack shall ensure that the HW receive buffer is read out in a time

*Rationale:* It shall be possible to work with message bursts without loss of data. This

**6.3.6.2 [SRS\_Can\_01126] The CAN stack shall be able to produce 100% bus** 

*Description:* The CAN stack shall be able to produce 100% bus load (except gaps

**6.3.6.3 [SRS\_Can\_01139] The CAN Interface and Driver shall offer a CAN** 

*Description:* This service shall initialize the CAN Controller specific configuration like

explicitly restricted to that case.

e.g. parameters concerning Baud Rate (SRS\_Can\_01038).

This service is typically used for re-initialization after e.g. BusOff, but not

This function call shall only return without error if the CAN driver's state machine is in STOPPED mode. The selection of one out of several configuration sets shall be supported by passing a parameter with the API

messages are seldom used.

messages is forbidden *Rationale:* Service the maximum speed of the used CAN bus.

**Controller specific interface for initialization**

messages are seldom used.

messages is forbidden

frame that no message is lost for a bus load of 100% with a payload of 1

requirement intentionally uses CAN frames with 1 byte payload. They produce more overhead to process them than longer ones. 0 byte

Hint: Of course this doesn't imply that the general usage of 0 Byte

resulting due to not using multiplexed HW transmit buffers). This requirement intentionally uses CAN frames with 1 byte payload. They produce more overhead to process them than longer ones. 0 byte

Hint: Of course this doesn't imply that the general usage of 0 Byte

**receive direction**

*Use Case:* See rationale

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01704)

**load**

*Type:* Valid

*Use Case:* See rationale

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Rationale:* Basic functionality.

*Dependencies:* See description

⌋( RS\_BRF\_01136,RS\_BRF\_01704)

⌋(RS\_BRF\_01704)

byte

*Type:* Valid

⌈

⌈

AUTOSAR CP Release 4.4.0

62 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

63 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

<span id="page-62-0"></span>**7 References**

<span id="page-62-1"></span>**7.1 Deliverables of AUTOSAR** 

<span id="page-62-6"></span>**[CanIf]** Specification of CAN Interface AUTOSAR\_SWS\_CANInterface.pdf

<span id="page-62-7"></span>**[CanSM]** Specification of CAN State Manager AUTOSAR\_SWS\_CANStateManager.pdf

<span id="page-62-8"></span>**[CanTp]** Specification of CAN Transport Layer AUTOSAR\_SWS\_CANTransportLayer.pdf

AUTOSAR\_SWS\_CANTransceiverDriver.pdf

<span id="page-62-12"></span>**[SrsSpal]** General Requirements on SPAL

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

<span id="page-62-9"></span>**[CanTrcv]** Specification of CAN Transceiver Driver

**[SrsGeneral]** General Requirements on Basic Software Modules

<span id="page-62-10"></span>ISO 15765-2(2004-10-12), Road vehicles *—* Diagnostics on Controller Area

ISO 15765-3(2004-10-06), Road vehicles *—* Diagnostics on Controller Area

<span id="page-62-11"></span>ISO 15765-4(2005-01-04), Road vehicles *—* Diagnostics on Controller Area

Networks (CAN) *—* Part4: Requirements for emissions-related systems

Networks (CAN) *—* Part3: Implementation of diagnostic services

<span id="page-62-4"></span>**7.3 Related Example Transceiver Data Sheets**

**[TPS\_STDT\_0078]** Software Standardization Template

AUTOSAR\_TPS\_StandardizationTemplate.pdf

Networks (CAN) *—* Part2: Network layer services

<span id="page-62-2"></span>**7.2 Related standard and norms**

<span id="page-62-3"></span>**7.2.1 ISO**

<span id="page-62-5"></span>**[Can]** Specification of CAN Driver AUTOSAR\_SWS\_CANDriver.pdf

AUTOSAR CP Release 4.4.0

64 of 64 Document ID 001:AUTOSAR\_SRS\_CAN - AUTOSAR confidential -

See current data sheets for e.g. ST L9669, Freescale MC33389, Philips TJA1054

(CAN LowSpeed), TJA1041 (CAN HighSpeed)