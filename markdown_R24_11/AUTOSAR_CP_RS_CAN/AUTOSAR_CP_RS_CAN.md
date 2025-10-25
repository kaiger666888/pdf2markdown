**Document Title** Requirements on CAN

**Document Change History**

• Minor corrections / clarifications /

[\[SRS\\_Can\\_02001\]](#page-26-0), [\[SRS\\_Can\\_02002\]](#page-64-0),

• Introduced Deterministic Communication

[\[SRS\\_Can\\_01002\]](#page-33-0), [\[SRS\\_Can\\_01003\]](#page-34-0),

[\[SRS\\_Can\\_02004\]](#page-33-1), [\[SRS\\_Can\\_02005\]](#page-34-1), [\[SRS\\_Can\\_02006\]](#page-27-0), [\[SRS\\_Can\\_02007\]](#page-79-0)

• Minor corrections / clarifications /

• CanXL requirements were added

• Minor corrections / clarifications /

• Bus-independent solution regarding channel states upon initialization

• Changed Document Status from Final to

editorial changes

[\[SRS\\_Can\\_02003\]](#page-48-0)

with TSN :

• Modified from draf to valid

Obsolete requirements

[\[SRS\\_Can\\_01111\]](#page-78-0) Added Requirements

editorial changes

editorial changes

• Editorial changes

published

5

1 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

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

**Document Identification No** 1

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2020-11-30 R20-11

2019-11-28 R19-11

• Added requirements for BusMirroring

• Editorial changes

cancellation

BusOff"

• Editorial changes

networking

handling

layer CAN

added

5

2 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

padding configuration

• Added method to obtain error active/passive state of a CAN

• Removed half-duplex mode from CanTp

• Added requirements for CAN FD support

• Removed requirements for transmit

• Revised DLC checks depending on

• Support for 29bit Mixed Addressing

• Wakeup by bus callback shall be synchronous or asynchronous depending on the hardware

• Advanced transmit buffer handling

• Added high level requirements for partial

• Added improvement of transmit buffer

• Added full duplex support

• Legal disclaimer revised

• Legal disclaimer revised

• BSW01017 requirement for CAN polling/interrupt mode removed

• Additional requirements for transport

• Requirement for remote frame support

• Corrected requirement for: "Do not send WUF as First Message on the Bus after

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

2018-10-31 4.4.0

2016-12-08 4.3.1

2016-11-30 4.3.0

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-10-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2011-04-15 4.0.2 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

4

Administration • PDF file corrections made

CAN Interface

CAN Interface

cancellation)

values

parallel

Administration • Initial release

3 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

Driver added

[\[SRS\\_Can\\_01074\]](#page-57-0)

• Legal disclaimer revised

• CAN Driver, CAN Interface

• Optimized timing behavior for

Identifiers on one network

• Multiple connections mechanism,

• CAN Transport Layer

• Support of ISO-15765-4,

• CAN Transceiver Driver

• "Advice for users" revised

• "Revision Information" added

• Architecture design change: CAN

Transceiver Driver is now layered below

• Extended 11/29 bit Identifier support in

• Added N\_SA in [\[SRS\\_Can\\_01069\]](#page-55-0) and

transmission (multiplexed transmission, priority based transmission, transmission

• Support of Standard and Extended CAN

• Support of Connection specific time out

• Support of different addressing modes in

• Requirements for CAN Transceiver

Administration

Administration

Administration

2007-07-24 2.1.16 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-6-0) 7

[2 How to read this document](#page-7-0) 8

[3 Acronyms and Abbreviations](#page-8-0) 9

[4 Functional Overview](#page-10-0) 11

[5 Requirements Tracing](#page-11-0) 12

[6 Requirements Specification](#page-14-0) 15

5 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

[6.1 Remarks to the CAN Bus Transceiver Driver](#page-14-1) . . . . . . . . . . . . . . . . 15 [6.1.1 Explicitly uncovered CAN Bus Transceiver functionality](#page-14-2) . . . . 15 [6.1.2 System Basis Chip and CAN Bus Transceiver Driver](#page-14-3) . . . . . . 15 [6.2 Functional Requirements](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [6.2.1 CAN Driver](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [6.2.1.1 Configuration](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . 16 [6.2.1.2 Initialization](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20 [6.2.1.3 Normal Operation](#page-20-0) . . . . . . . . . . . . . . . . . . . . . 21 [6.2.1.4 Shutdown Operation](#page-28-0) . . . . . . . . . . . . . . . . . . . 29 [6.2.1.5 Fault Operation](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . 29 [6.2.2 CAN Interface \(Hardware Abstraction\)](#page-29-0) . . . . . . . . . . . . . . 30 [6.2.2.1 Configuration](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . 30 [6.2.2.2 Initialization](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32 [6.2.2.3 Normal Operation](#page-33-2) . . . . . . . . . . . . . . . . . . . . . 34 [6.2.2.4 Shutdown Operation](#page-49-0) . . . . . . . . . . . . . . . . . . . 50 [6.2.2.5 Fault Operation](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . 51 [6.2.3 CAN State Manager](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . 51 [6.2.3.1 Configuration](#page-50-2) . . . . . . . . . . . . . . . . . . . . . . . 51 [6.2.3.2 Initialization](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . 52 [6.2.3.3 Normal Operation](#page-51-1) . . . . . . . . . . . . . . . . . . . . . 52 [6.2.3.4 Shutdown Operation](#page-53-0) . . . . . . . . . . . . . . . . . . . 54 [6.2.3.5 Fault Operation](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . 54 [6.2.4 Transport Layer CAN](#page-53-2) . . . . . . . . . . . . . . . . . . . . . . . 54 [6.2.4.1 Configuration](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [6.2.4.2 Initialization](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . 59 [6.2.4.3 Normal Operation](#page-59-0) . . . . . . . . . . . . . . . . . . . . . 60 [6.2.5 CAN Bus Transceiver Driver](#page-63-0) . . . . . . . . . . . . . . . . . . . 64 [6.2.5.1 Configuration](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . 64 [6.2.5.2 Initialization](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . 67 [6.2.5.3 Normal Operation](#page-67-0) . . . . . . . . . . . . . . . . . . . . . 68 [6.2.5.4 Shutdown Operation](#page-72-0) . . . . . . . . . . . . . . . . . . . 73

[2.1 Document Conventions](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2 Requirements Structure](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

[6.2.5.5 Fault Operation](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . 74

[6.3 Non-Functional Requirements \(Qualities\)](#page-74-0) . . . . . . . . . . . . . . . . . . 75 [6.3.1 CAN Driver](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [6.3.2 CAN Interface \(Hardware Abstraction\)](#page-75-0) . . . . . . . . . . . . . . 76 [6.3.3 CAN State Manager](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . 77 [6.3.4 Transport Layer CAN](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . 78 [6.3.5 CAN Bus Transceiver Driver](#page-80-0) . . . . . . . . . . . . . . . . . . . 81 [6.3.5.1 Timing Requirements](#page-80-1) . . . . . . . . . . . . . . . . . . 81 [6.3.6 CAN Driver and Interface together](#page-80-2) . . . . . . . . . . . . . . . . 81

[7 References](#page-83-0) 84

[A Change history of AUTOSAR traceable items](#page-84-0) 85

6 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

[lease R24-11](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [A.1.1 Added Requirements in R24-11](#page-84-2) . . . . . . . . . . . . . . . . . 85 [A.1.2 Changed Requirements in R24-11](#page-84-3) . . . . . . . . . . . . . . . . 85 [A.1.3 Deleted Requirements in R24-11](#page-84-4) . . . . . . . . . . . . . . . . . 85

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-84-1)

<span id="page-6-0"></span>**1 Scope of Document**

(module names in brackets):

• CAN Driver (Can[\[1\]](#page-83-1))

• CAN Interface (CanIf[\[2\]](#page-83-2))

• CAN State Manager (CanSM[\[3\]](#page-83-3))

• CAN Transport Layer (CanTp[\[4\]](#page-83-4))

• CAN Bus Transceiver Driver (CanTrcv[\[5\]](#page-83-5))

This document specifies the requirements for the following Basic Software Modules

7 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

<span id="page-7-0"></span>**2 How to read this document**

unique ID rather than chapter or page numbers!

<span id="page-7-1"></span>**2.1 Document Conventions**

<span id="page-7-2"></span>**2.2 Requirements Structure**

Functional Requirements:

• Normal Operation

• Fault Operation

• ...

• Shutdown Operation

Non-Functional Requirements:

• Timing Requirements

• Resource Usage

• Usability

• ...

• Initialization

the following headlines (where applicable):

([\[6\]](#page-83-6)).

Traceability ([\[6\]](#page-83-6)).

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling,...)

8 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

<span id="page-8-0"></span>**3 Acronyms and Abbreviations**

Data (L-SDU).

L-PDU.

avoidance

"always on".

the N-PDU.

Build-Time

STmin Separation Time min

BS Block Size

Describes the complete CAN network:

• Source and Sinks for PDUs

• Definition of all CAN PDUs (Identifier, DLC)

Format is defined in other AUTOSAR workpackage Physical Channel A physical channel represents an interface to the CAN Network. Different

L-PDU CAN (Data Link Layer) Protocol Data Unit. Consists of Identifier, DLC and

L-SDU CAN (Data Link Layer) Service Data Unit. Data that is transported inside the

Hardware Object A Hardware Object is defined as message buffer inside the CAN RAM of the CAN Hardware Unit. Also often called Message Object

Typically each HOH represents a hardware object.

L-PDU Handle The L-PDU handle is defined and placed inside the CAN Interface Layer.

ing low-priority L-PDU in the same physical channel.

Bus A bus represents a CAN or LIN network. A bus has a given physical behavior

N-SDU Service Data Unit of the CAN Transport Layer. Data that is transported inside

static configuration Configuration, that is not changeable during runtime. This means that a con-

9 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

figuration is typically done once during startup phase of the ECU.

bus arbitration because it comes too late.

N-PDU Network Protocol Data Unit of the CAN Transport Layer

constant structure with information for Tx/Rx processing. CAN Controller A CAN controller serves exactly one physical channel. See Figure "Typical

read requests to the CAN Driver.

CAN HW Unit" in CAN Interface SWS.

physical channels of the CAN Hardware Unit may access different networks.

The hardware object handle (HOH) is defined and provided by the CAN Driver.

The HOH is used as parameter by the CAN Interface Layer for transmit and

Typically each handle represents a L-PDU or a range of L-PDUs, and is a

A CAN hardware unit may consist of one or multiple CAN controllers of the same type and one or multiple CAN RAM areas. The CAN hardware unit is either on-chip, or an external device. The CAN hardware unit is represented by one CAN Driver. See Figure "Typical CAN HW Unit" in CAN Interface SWS.

Usage of three TX HW objects, which are represented as one transmit entity (Hardware Object Handle) to the upper layer. Used for Outer Priority Inversion

Transmission of a high-priority L-PDU is prevented by the presence of a pend-

Occurs when a time gap is between two consecutive TX L-PDU transmissions. In this case a lower priority L-PDU from another node can prevent sending the next L-PDU because the higher priority L-PDU can't participate in the running

(e.g. CAN low-speed or high-speed). A bus may support wakeup via bus or is

This concern is independent from the possibilities to introduce the configuration parameters into the ECU itself: Pre-Compile-Time, Link-Time or Post-

• Participating nodes

**Acronym: Description:**

CAN Communica-

Hardware Object

CAN Hardware

Multiplexed Trans-

Inner Priority Inver-

Outer Priority In-

Handle

Unit

mission

sion

version

tion Matrix

**HTH** CAN hardware transmit handle

**Table 3.1: Acronyms and Abbreviations**

10 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

<span id="page-10-0"></span>**4 Functional Overview**

high-speed CAN but provide faster transmission rates.

focus to best-cost optimized solution for a given task.

**Transceiver Wakeup Reason**

**Bus:** The bus has caused the wakeup.

bus or software.

state of the whole ECU.

via SPI.

The CAN bus transceiver driver is responsible to handle the CAN transceivers on an ECU according to the expected state of the bus specific NM in relation to the current

The transceiver is a hardware device, which mainly transforms the logical on/off signal values of the µC ports to the bus compliant electrical levels, currents and timings. Within an automotive environment there are mainly three different CAN physics used. These physics are ISO11898 for high-speed CAN (up to 1Mbd), ISO11519 for low-speed CAN (up to 125kBd). Both are regarded in AUTOSAR, whereas SAE J2411 for single-wire CAN is not. CAN FD utilizes the same CAN physic as it is used for

In addition, the transceivers are often able to detect electrical malfunctions like wiring issues, ground offsets or transmission of too long dominant signals. Depending on the interface they flag the detected error summarized by a single port pin or very detailed

Some transceivers also support power supply control and wakeup via the bus. A lot of different wakeup/sleep and power supply concepts are available on the market with

Latest developments are so called SystemBasisChips (SBC) where not only the CAN and/or LIN transceivers but also power-supply control and advanced watchdogs are implemented in one housing and are controlled via one interface (typically an SPI).

A typical CAN transceiver is the TJA1054 for a low-speed CAN bus. The same state transition model is also used in TJA1041 (high-speed CAN with support for wakeup via CAN) and could be transferred also to a lot of other products on the market.

The transceiver driver is able to store the local view on who has requested the wakeup:

**Sleep:** The transceiver is in operation mode sleep and no wakeup has been occurred.

11 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

**Internally:** The wakeup has been caused by a software request to the driver.

[\[SRS\\_Can\\_01001\]](#page-76-1) [\[SRS\\_Can\\_01121\]](#page-75-1)

[\[SRS\\_Can\\_01014\]](#page-77-1) [\[SRS\\_Can\\_01045\]](#page-21-0) [\[SRS\\_Can\\_01106\]](#page-70-0) [\[SRS\\_Can\\_01138\]](#page-70-1)

[\[SRS\\_Can\\_01151\]](#page-40-0) [\[SRS\\_Can\\_01156\]](#page-71-0)

[\[SRS\\_Can\\_01021\]](#page-31-1) [\[SRS\\_Can\\_01022\]](#page-32-0) [\[SRS\\_Can\\_01023\]](#page-32-1) [\[SRS\\_Can\\_01041\]](#page-19-1) [\[SRS\\_Can\\_01090\]](#page-63-2) [\[SRS\\_Can\\_01139\]](#page-82-0)

[\[SRS\\_Can\\_01003\]](#page-34-0) [\[SRS\\_Can\\_01007\]](#page-36-0) [\[SRS\\_Can\\_01008\]](#page-37-0) [\[SRS\\_Can\\_01009\]](#page-37-1) [\[SRS\\_Can\\_01011\]](#page-38-0) [\[SRS\\_Can\\_01045\]](#page-21-0) [\[SRS\\_Can\\_01049\]](#page-21-1) [\[SRS\\_Can\\_01051\]](#page-22-0) [\[SRS\\_Can\\_01109\]](#page-73-1) [\[SRS\\_Can\\_01129\]](#page-44-0) [\[SRS\\_Can\\_01131\]](#page-43-0) [\[SRS\\_Can\\_02005\]](#page-34-1)

[\[SRS\\_Can\\_01001\]](#page-76-1) [\[SRS\\_Can\\_01034\]](#page-74-2)

[\[SRS\\_Can\\_01081\]](#page-60-0) [\[SRS\\_Can\\_01082\]](#page-60-1) [\[SRS\\_Can\\_01143\]](#page-50-3) [\[SRS\\_Can\\_01144\]](#page-51-2)

[\[SRS\\_Can\\_01059\]](#page-20-1) [\[SRS\\_Can\\_01114\]](#page-35-1)

[\[SRS\\_Can\\_01121\]](#page-75-1)

[\[SRS\\_Can\\_01121\]](#page-75-1)

[\[SRS\\_Can\\_01142\]](#page-76-2)

[\[SRS\\_Can\\_01154\]](#page-65-0)

[\[SRS\\_Can\\_01108\]](#page-72-1)

[\[SRS\\_Can\\_01155\]](#page-66-1)

[\[SRS\\_Can\\_01042\]](#page-19-2)

[\[SRS\\_Can\\_01154\]](#page-65-0)

[\[SRS\\_Can\\_01055\]](#page-28-2)

[\[SRS\\_Can\\_01146\]](#page-53-3)

[\[SRS\\_Can\\_01004\]](#page-35-0)

<span id="page-11-0"></span>**5 Requirements Tracing**

<span id="page-11-15"></span>**[RS\_BRF\_01008]** AUTOSAR shall organize the

<span id="page-11-16"></span>**[RS\_BRF\_01016]** AUTOSAR shall provide a modular

<span id="page-11-17"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-11-4"></span>**[RS\_BRF\_01064]** AUTOSAR BSW shall provide

<span id="page-11-11"></span>**[RS\_BRF\_01088]** AUTOSAR shall offer interfaces

<span id="page-11-12"></span>**[RS\_BRF\_01096]** AUTOSAR shall support start-up and

<span id="page-11-8"></span>**[RS\_BRF\_01104]** AUTOSAR shall support sleep and

<span id="page-11-1"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants of

<span id="page-11-2"></span>**[RS\_BRF\_01152]** AUTOSAR shall support limited

<span id="page-11-10"></span>**[RS\_BRF\_01184]** AUTOSAR shall support different

<span id="page-11-6"></span>**[RS\_BRF\_01408]** AUTOSAR shall provide a service

<span id="page-11-5"></span>**[RS\_BRF\_01544]** AUTOSAR communication shall

<span id="page-11-13"></span>**[RS\_BRF\_01552]** AUTOSAR communication shall

<span id="page-11-9"></span>**[RS\_BRF\_01600]** AUTOSAR communication shall

<span id="page-11-7"></span>**[RS\_BRF\_01608]** AUTOSAR communication shall

<span id="page-11-3"></span>**[RS\_BRF\_01632]** AUTOSAR communication shall

signals

functionality

<span id="page-11-14"></span>**[RS\_BRF\_01000]** AUTOSAR architecture shall organize

**Requirement Description Satisfied by**

the BSW in a hardware independent and a hardware dependent layer

hardware dependent layer in a microcontroller independent and a microcontroller dependent layer

design inside software layers

provide standardized interfaces

upper layer modules

shutdown of ECUs

system start-up

callback functions in order to access

which allow to express high level application communication needs

wake-up of ECUs and buses

dynamic reconfiguration

methods of degradation

basic software layer

communication data

separate bus independent functionality from bus dependent

support time-out handling

support to filter signals

support data consistency of groups of

5

12 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

layer that is accessible from each

define transmission and reception of

configured BSW data resolved after

[\[SRS\\_Can\\_01027\]](#page-39-0) [\[SRS\\_Can\\_01028\]](#page-40-1) [\[SRS\\_Can\\_01029\]](#page-50-4) [\[SRS\\_Can\\_01032\]](#page-41-0) [\[SRS\\_Can\\_01054\]](#page-23-0) [\[SRS\\_Can\\_01055\]](#page-28-2) [\[SRS\\_Can\\_01060\]](#page-28-3) [\[SRS\\_Can\\_01107\]](#page-71-1) [\[SRS\\_Can\\_01115\]](#page-72-2) [\[SRS\\_Can\\_01122\]](#page-24-0) [\[SRS\\_Can\\_01136\]](#page-43-1) [\[SRS\\_Can\\_01143\]](#page-50-3) [\[SRS\\_Can\\_01144\]](#page-51-2) [\[SRS\\_Can\\_01146\]](#page-53-3) [\[SRS\\_Can\\_01156\]](#page-71-0) [\[SRS\\_Can\\_01157\]](#page-73-2)

[\[SRS\\_Can\\_01006\]](#page-36-1) [\[SRS\\_Can\\_01013\]](#page-39-1) [\[SRS\\_Can\\_01032\]](#page-41-0) [\[SRS\\_Can\\_01106\]](#page-70-0) [\[SRS\\_Can\\_01107\]](#page-71-1) [\[SRS\\_Can\\_01115\]](#page-72-2) [\[SRS\\_Can\\_01136\]](#page-43-1) [\[SRS\\_Can\\_01138\]](#page-70-1) [\[SRS\\_Can\\_01151\]](#page-40-0) [\[SRS\\_Can\\_01153\]](#page-45-0) [\[SRS\\_Can\\_01156\]](#page-71-0) [\[SRS\\_Can\\_01157\]](#page-73-2)

[\[SRS\\_Can\\_01002\]](#page-33-0) [\[SRS\\_Can\\_01003\]](#page-34-0) [\[SRS\\_Can\\_01004\]](#page-35-0) [\[SRS\\_Can\\_01005\]](#page-35-2) [\[SRS\\_Can\\_01006\]](#page-36-1) [\[SRS\\_Can\\_01007\]](#page-36-0) [\[SRS\\_Can\\_01008\]](#page-37-0) [\[SRS\\_Can\\_01009\]](#page-37-1) [\[SRS\\_Can\\_01011\]](#page-38-0) [\[SRS\\_Can\\_01013\]](#page-39-1) [\[SRS\\_Can\\_01015\]](#page-29-2) [\[SRS\\_Can\\_01016\]](#page-30-0) [\[SRS\\_Can\\_01018\]](#page-30-1) [\[SRS\\_Can\\_01019\]](#page-31-2) [\[SRS\\_Can\\_01020\]](#page-31-3) [\[SRS\\_Can\\_01021\]](#page-31-1) [\[SRS\\_Can\\_01022\]](#page-32-0) [\[SRS\\_Can\\_01023\]](#page-32-1) [\[SRS\\_Can\\_01027\]](#page-39-0) [\[SRS\\_Can\\_01028\]](#page-40-1) [\[SRS\\_Can\\_01029\]](#page-50-4) [\[SRS\\_Can\\_01032\]](#page-41-0) [\[SRS\\_Can\\_01033\]](#page-74-3) [\[SRS\\_Can\\_01034\]](#page-74-2) [\[SRS\\_Can\\_01035\]](#page-75-2) [\[SRS\\_Can\\_01036\]](#page-15-3) [\[SRS\\_Can\\_01037\]](#page-16-0) [\[SRS\\_Can\\_01038\]](#page-16-1) [\[SRS\\_Can\\_01039\]](#page-17-0) [\[SRS\\_Can\\_01041\]](#page-19-1) [\[SRS\\_Can\\_01042\]](#page-19-2) [\[SRS\\_Can\\_01043\]](#page-20-2) [\[SRS\\_Can\\_01045\]](#page-21-0) [\[SRS\\_Can\\_01049\]](#page-21-1) [\[SRS\\_Can\\_01051\]](#page-22-0) [\[SRS\\_Can\\_01053\]](#page-23-1) [\[SRS\\_Can\\_01054\]](#page-23-0) [\[SRS\\_Can\\_01055\]](#page-28-2) [\[SRS\\_Can\\_01058\]](#page-17-1) [\[SRS\\_Can\\_01059\]](#page-20-1) [\[SRS\\_Can\\_01060\]](#page-28-3) [\[SRS\\_Can\\_01061\]](#page-41-1) [\[SRS\\_Can\\_01062\]](#page-18-0) [\[SRS\\_Can\\_01066\]](#page-54-1) [\[SRS\\_Can\\_01068\]](#page-54-2) [\[SRS\\_Can\\_01069\]](#page-55-0) [\[SRS\\_Can\\_01071\]](#page-55-1) [\[SRS\\_Can\\_01073\]](#page-56-0) [\[SRS\\_Can\\_01074\]](#page-57-0) [\[SRS\\_Can\\_01075\]](#page-58-1) [\[SRS\\_Can\\_01076\]](#page-58-2) [\[SRS\\_Can\\_01078\]](#page-59-1) [\[SRS\\_Can\\_01079\]](#page-59-2) [\[SRS\\_Can\\_01081\]](#page-60-0) [\[SRS\\_Can\\_01082\]](#page-60-1) [\[SRS\\_Can\\_01090\]](#page-63-2) [\[SRS\\_Can\\_01091\]](#page-64-1) [\[SRS\\_Can\\_01096\]](#page-66-2) [\[SRS\\_Can\\_01097\]](#page-67-1) [\[SRS\\_Can\\_01098\]](#page-67-2) [\[SRS\\_Can\\_01099\]](#page-68-0) [\[SRS\\_Can\\_01100\]](#page-68-1) [\[SRS\\_Can\\_01101\]](#page-68-2) [\[SRS\\_Can\\_01103\]](#page-69-0) [\[SRS\\_Can\\_01106\]](#page-70-0) [\[SRS\\_Can\\_01107\]](#page-71-1) [\[SRS\\_Can\\_01108\]](#page-72-1) [\[SRS\\_Can\\_01109\]](#page-73-1) [\[SRS\\_Can\\_01110\]](#page-80-3) [\[SRS\\_Can\\_01114\]](#page-35-1) [\[SRS\\_Can\\_01115\]](#page-72-2) [\[SRS\\_Can\\_01122\]](#page-24-0) [\[SRS\\_Can\\_01125\]](#page-81-0) [\[SRS\\_Can\\_01126\]](#page-81-1) [\[SRS\\_Can\\_01129\]](#page-44-0) [\[SRS\\_Can\\_01130\]](#page-42-0) [\[SRS\\_Can\\_01131\]](#page-43-0) [\[SRS\\_Can\\_01132\]](#page-24-1) [\[SRS\\_Can\\_01134\]](#page-25-0) [\[SRS\\_Can\\_01135\]](#page-18-1) [\[SRS\\_Can\\_01136\]](#page-43-1) [\[SRS\\_Can\\_01138\]](#page-70-1) [\[SRS\\_Can\\_01139\]](#page-82-0) [\[SRS\\_Can\\_01140\]](#page-44-1) [\[SRS\\_Can\\_01141\]](#page-45-1) [\[SRS\\_Can\\_01143\]](#page-50-3) [\[SRS\\_Can\\_01144\]](#page-51-2) [\[SRS\\_Can\\_01145\]](#page-51-3) [\[SRS\\_Can\\_01146\]](#page-53-3) [\[SRS\\_Can\\_01147\]](#page-25-1) [\[SRS\\_Can\\_01149\]](#page-57-1) [\[SRS\\_Can\\_01151\]](#page-40-0) [\[SRS\\_Can\\_01153\]](#page-45-0) [\[SRS\\_Can\\_01154\]](#page-65-0) [\[SRS\\_Can\\_01155\]](#page-66-1) [\[SRS\\_Can\\_01156\]](#page-71-0)

5

5

13 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

4

**Requirement Description Satisfied by**

support a state management of buses

support mechanism to keep a bus awake, and to be kept awake by a bus

support the CAN communication bus

<span id="page-12-1"></span>**[RS\_BRF\_01664]** AUTOSAR communication shall

<span id="page-12-2"></span>**[RS\_BRF\_01680]** AUTOSAR communication shall

<span id="page-12-0"></span>**[RS\_BRF\_01704]** AUTOSAR communication shall

4

[\[SRS\\_Can\\_01157\]](#page-73-2) [\[SRS\\_Can\\_01158\]](#page-47-0) [\[SRS\\_Can\\_01159\]](#page-42-1) [\[SRS\\_Can\\_02002\]](#page-64-0) [\[SRS\\_Can\\_02004\]](#page-33-1) [\[SRS\\_Can\\_02005\]](#page-34-1)

[\[SRS\\_Can\\_01073\]](#page-56-0) [\[SRS\\_Can\\_01095\]](#page-65-1) [\[SRS\\_Can\\_01160\]](#page-47-1) [\[SRS\\_Can\\_01161\]](#page-26-1) [\[SRS\\_Can\\_01162\]](#page-47-2) [\[SRS\\_Can\\_01163\]](#page-62-0) [\[SRS\\_Can\\_02001\]](#page-26-0) [\[SRS\\_Can\\_02003\]](#page-48-0)

[\[SRS\\_Can\\_01065\]](#page-77-2) [\[SRS\\_Can\\_01066\]](#page-54-1) [\[SRS\\_Can\\_01068\]](#page-54-2) [\[SRS\\_Can\\_01069\]](#page-55-0) [\[SRS\\_Can\\_01071\]](#page-55-1) [\[SRS\\_Can\\_01073\]](#page-56-0) [\[SRS\\_Can\\_01074\]](#page-57-0) [\[SRS\\_Can\\_01075\]](#page-58-1) [\[SRS\\_Can\\_01076\]](#page-58-2) [\[SRS\\_Can\\_01078\]](#page-59-1) [\[SRS\\_Can\\_01079\]](#page-59-2) [\[SRS\\_Can\\_01081\]](#page-60-0) [\[SRS\\_Can\\_01082\]](#page-60-1) [\[SRS\\_Can\\_01086\]](#page-60-2) [\[SRS\\_Can\\_01111\]](#page-78-0) [\[SRS\\_Can\\_01112\]](#page-79-1) [\[SRS\\_Can\\_01116\]](#page-61-0) [\[SRS\\_Can\\_01148\]](#page-61-1) [\[SRS\\_Can\\_01149\]](#page-57-1) [\[SRS\\_Can\\_02007\]](#page-79-0)

[\[SRS\\_Can\\_02006\]](#page-27-0)

[\[SRS\\_Can\\_01159\]](#page-42-1)

[\[SRS\\_Can\\_01159\]](#page-42-1)

[\[SRS\\_Can\\_01082\]](#page-60-1)

4

**Requirement Description Satisfied by**

support the adaptable speed offered

support the standardized transport protocol for Diagnostics over CAN

support J1939 transport protocol

central classification and handling of abnormal operative conditions

**Table 5.1: Requirements Tracing**

14 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

support dynamic allocation of addresses as requested by J1939

network management

<span id="page-13-0"></span>**[RS\_BRF\_01712]** AUTOSAR communication shall

<span id="page-13-3"></span>**[RS\_BRF\_01720]** AUTOSAR communication shall

<span id="page-13-1"></span>**[RS\_BRF\_01728]** AUTOSAR communication shall

<span id="page-13-2"></span>**[RS\_BRF\_01736]** AUTOSAR communication shall

<span id="page-13-4"></span>**[RS\_BRF\_02168]** AUTOSAR diagnostics shall provide a

by CAN FD

<span id="page-14-0"></span>**6 Requirements Specification**

<span id="page-14-1"></span>**6.1 Remarks to the CAN Bus Transceiver Driver**

bus transceivers, watchdog, voltage regulators and more.

and therefore reusable, will be great.

additional application notes for the devices are nearly countless.

conceivable power concepts within one AUTOSAR implementation.

<span id="page-14-2"></span>**6.1.1 Explicitly uncovered CAN Bus Transceiver functionality**

<span id="page-14-3"></span>**6.1.2 System Basis Chip and CAN Bus Transceiver Driver**

dog) and even more features (e.g. persistent memory).

or enhanced error detection capability for diagnostics.

AUTOSAR due to portability and reuse.

CAN bus transceivers are very different in their behavior and supported features. The range starts with very simple CAN transceivers, which are "always on", includes transceivers with support for advanced limp home handling and error detection and ends with so called system basis chips (SBC) which contain internally multiple CAN

The size of transceiver data sheets is from few pages to more than 80 pages and the

The target of this document is to specify interfaces and behavior, which is applicable to most current and future CAN bus transceivers on the market for nearly all use cases. If it could be reached that at least the "user" of the bus transceiver functionality, typically the AUTOSAR NM and the AUTOSAR Communication Manager, are bus independent

It will not be possible to cover all possible combinations of bus transceivers with all

Some CAN bus transceivers offer additional functionality to improve e.g. ECU self test

ECU self test and enhanced error detection are not defined within AUTOSAR and requiring such functionality in general will lock out most currently used (and cheap) transceiver devices. Therefore features like "ground shift detection", "selective wakeup", "slope control" and others are not supported within this requirement. A general and "open" API like IOControl() is not applicable (and accepted) within

A system basis chip (SBC) contains beside the CAN bus transceivers additional hardware related to power control and safety (e.g. multiple voltage regulators and a watch-

15 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

In the AUTOSAR concept, a separate manager/driver/handler (in AUTOSAR called: Interface) is responsible for each identified hardware device. Therefore additional manager/driver/handler covers the functionality inside a SBC beside the bus transceiver driver (e.g. Watchdog Manager, non-volatile memory manager, power control driver, ...). Due to the shared communication access and the (security-related) restrictions within this communication, independent handling of each SBC-sub-functionality will

This will lead to the situation that either a SBC could not be used within an AUTOSAR compliant ECU or (the better solution) a specialized manager/driver/handler for the

The CAN Driver offers uniform interfaces for the above user of this layer, the CAN Interface. The CAN Driver hides the hardware specific properties of the related CAN

For a detailed functional description and interface definition see CAN Driver Specifica-

<span id="page-15-3"></span>**[SRS\_Can\_01036] The Can Driver shall support Standard Identifier and Extended**

both identifier types if supported by CAN Hardware.

Pre-Compile-Time, Link-Time or Post-Build-Time

The configuration parameters shall be allowed to be of types

5

16 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

The CAN driver shall be able to operate with both standard and extended CAN

All L-PDUs sent and received over that CAN controller shall be conform this

The CAN Driver shall support reception and transmission of L-PDUs with Standard and Extended ID, including both at the same time on one Hardware

Identifiers on one CAN Controller if supported by CAN Hardware. Each hardware object shall be statically and individually configurable for one of the

SBC functionality with all APIs of each single domain has to be used.

not be possible.

<span id="page-15-1"></span>**6.2.1 CAN Driver**

tion [Can[\[1\]](#page-83-1)].

**Identifier**

*Description:*

d

<span id="page-15-2"></span>**6.2.1.1 Configuration**

<span id="page-15-0"></span>**6.2 Functional Requirements**

Controller as far as possible and reasonable.

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

configuration.

Object.

*Rationale:* CAN Standard Coverage

4

<span id="page-16-0"></span>**[SRS\_Can\_01037] The CAN driver shall allow the static configuration of the hard-**

normal operation shall only be possible in STOPPED mode.

*Use Case:* CAN controller allow filtering of messages inside hardware. That reduces the software load caused by messages not relevant for the ECU.

<span id="page-16-1"></span>**[SRS\_Can\_01038] The bit timing of each CAN Controller shall be configurable**

The configuration parameters shall be allowed to be of types

5

17 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

Pre-Compile-Time, Link-Time or Post-Build-Time

HW supported filtering of receive L-PDUs shall be configurable. The

configuration shall be done during initialization phase. Reconfiguration during

It shall be allowed for the configuration parameters to be of types Pre-Compile,

The bit timing and thus the Baud Rate of each CAN controller served by the

due to the lack of remaining StandardCAN IDs.

CAN Standard allows Standard and Extended Identifier. Different projects might require the usage of Extended CAN IDs in addition to Standard CAN IDs

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

**ware reception filter**

c

d

c

d

*Dependencies:* [\[SRS\\_Can\\_01016\]](#page-30-0)

–

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

*Dependencies:* [\[SRS\\_Can\\_01018\]](#page-30-1)

–

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

Link-Time or Post-Build

CAN Driver shall be configurable

• Propagation delay

• Tseg1 • Tseg2

• SJW

• Samples/bit

The following list describes typical attributes:

*Rationale:* Coverage of hardware capabilities

4

*Use Case:* CAN Standard doesn't specify one baud rate -> baud rate is project specific.

<span id="page-17-0"></span>**[SRS\_Can\_01039] Hardware Object Handles shall be provided for the CAN Inter-**

The configuration parameters shall be allowed to be of types

<span id="page-17-1"></span>**[SRS\_Can\_01058] shall be configurable whether Multiplex Transmission is used**

18 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

the configuration interface to the CAN Interface

Pre-Compile-Time, Link-Time or Post-Build-Time

hardware resources and their configuration.

*Rationale:* Coverage of hardware capabilities, configuration interface to CAN Interface

Possible configuration of the timing parameters is hardware dependent

All available hardware object handles shall be defined in the ECU configuration description. The syntax of the public part shall be standardized, because that is

For an optimized co-operation of software and hardware filtering and optimized usage of underlying hardware the CAN Interface needs to know the available

The Multiplexed Transmission feature shall be Pre-Compile-Time configurable. This feature shall only be supported if the underlying CAN Controller supports

*Rationale:* CAN Standards coverage, coverage of hardware capabilities

*Dependencies:* [\[SRS\\_Can\\_01139\]](#page-82-0)

–

**face in the static configuration file.** *Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

*Dependencies:* [\[SRS\\_Can\\_01016\]](#page-30-0)

–

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

*Dependencies:* [\[SRS\\_Can\\_01134\]](#page-25-0)

–

Multiplexed Transmission

*Use Case:* Outer priority inversion can be avoided

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

c

d

c

c

<span id="page-18-0"></span>**[SRS\_Can\_01062] Each event for each CAN Controller shall be configurable to**

configurable to be in one of the following two modes

or interrupt shall be done inside the driver

*Use Case:* Polling mode is required when a deterministic timing behavior (response time) is needed. For example for motor management systems.

<span id="page-18-1"></span>**[SRS\_Can\_01135] It shall be possible to configure one or several TX Hardware**

(Not to be mixed-up with multiplexed transmission)

It shall be possible to configure one or several TX Hardware Objects, where each Hardware Object is represented by it's own Hardware Object Handle.

The selection of the TX Hardware Object is done by the caller of the transmit request service, with a parameter that identifies the Hardware Object Handle This requires that the hardware allows configuration of several TX Hardware

The configuration shall be allowed to be of types Pre-Compile, Link-Time or

Full-CAN Transmit Objects and several Basic-CAN Transmit Objects as well as one Basic-CAN Transmit Object and several Full-CAN Transmit objects etc.

Support of typical CAN Controller capabilities: Configuration of several

5

19 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

Each possible event of each CAN Controller shall be Pre-Compile-Time

The CAN Driver represents at least one periodically called task. It polls the CAN Controller. The appropriate notifications are called based upon the events that occurred. It is optional for the CAN Driver to support multiple poll cycles.

The CAN Controller notifies the CAN Driver of detected HW events by way of

CAN Hardware Unit implementations may differ in regards to which events may be reported by interrupts or can only be polled -> The configuration for polling

The CAN interrupt for the appropriate event is disabled in that mode.

**be detected by polling or by an interrupt**

Polling:

Interrupt driven:

an interrupt.

*Rationale:* Coverage of hardware capabilities

–

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

Objects.

Post-Build

*Rationale:* Basic functionality

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

d

*Description:*

*Dependencies:* –

*Supporting Material:*

**Objects**

*Description:*

*Use Case:*

c

4

<span id="page-19-1"></span>**[SRS\_Can\_01041] The CAN Driver shall implement an interface for initialization**

The CAN Driver shall implement an interface for initialization.

<span id="page-19-2"></span>**[SRS\_Can\_01042] The CAN Driver shall support dynamic selection of configura-**

Refer to CAN Driver SWS[\[1\]](#page-83-1) for a detailed view of parameters.

way to incorporate the configuration sets into the ECU (Post-Build,

5

20 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

This function shall only be called once during startup

CAN Hardware Unit and its Controller(s).

This service shall initialize all module global variables and all Registers of the

A CAN Hardware Unit has registers that must be set according the static configuration. Some register values belong to one single CAN controller some

The CAN Driver shall support the dynamic selection of one static configuration set out of a list of configuration sets. This shall be done by a parameter passed

To switch to another configuration set shall only be possible if the CAN driver's

Hints: The selection of the appropriate configuration set itself as well as the

*Dependencies:* [\[SRS\\_Can\\_01058\]](#page-17-1), [\[SRS\\_Can\\_01049\]](#page-21-1)

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01136](#page-11-1)

influence the complete unit

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01152](#page-11-2)

via the initialization interface.

*Rationale:* Support of different configurations during runtime

state machine is in STOPPED mode.

Pre-Compile) are not affected by this requirement

–

*Rationale:* Basic functionality.

*Supporting Material:*

<span id="page-19-0"></span>**6.2.1.2 Initialization**

c

d

c

d

*Description:*

*Use Case:*

*Supporting Material:*

**tion sets**

*Description:*

*Dependencies:* –

4

<span id="page-20-2"></span>**[SRS\_Can\_01043] The CAN Driver shall provide a service to enable/disable inter-**

The CAN Driver shall offer services for enabling and disabling all interrupts

• Disabling means: Disable all interrupts of the related CAN Controller • Enabling means: Re-enable all interrupts which were disabled before

*Use Case:* Use different configuration sets with e.g. different CAN IDs depending on

different mounting positions of the ECU

generated by a CAN controller

*Use Case:* Used to disable asynchronous interruptions by a CAN Driver event.

<span id="page-20-1"></span>**[SRS\_Can\_01059] The CAN Driver shall guarantee data consistency of received**

*Description:* The CAN Driver shall guarantee that the data inside a Hardware Object is not

5

21 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

A newly arrived message may overwrite the CAN Hardware buffer during the data is read out of the CAN Controller. This may lead to inconsistent data. Therefore the Driver shall ensure that inconsistent data is not copied.

*Rationale:* Basic functionality, ensure data consistency

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01632](#page-11-3)

overwritten while it is copied

*Dependencies:* –

<span id="page-20-0"></span>**6.2.1.3 Normal Operation**

**rupts of the CAN Controller.**

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

–

*Rationale:* Basic functionality

*Supporting Material:*

c

d

c

d

**L-PDUs**

*Use Case:*

*Dependencies:* –

*Description:*

*Supporting Material:*

*Dependencies:* –

4

<span id="page-21-0"></span>**[SRS\_Can\_01045] The CAN Driver shall offer a reception indication service.**

The Notification includes the following information:

The CAN Driver shall notify the CAN Interface about a successful reception. The notification is done by call of a static callback function implemented inside

According the CAN Service primitive, the reception of a received CAN frame shall be indicated to the next upper layer. This Service here is used by the CAN Interface (on indication it notifies the L-SDU Router to route the notification to next upper layer and the destination upper layer copies the received data)

<span id="page-21-1"></span>**[SRS\_Can\_01049] The CAN Driver shall provide a dynamic transmission request**

The CAN Interface provides following parameters:

• CAN Hardware Object Handle (implies the CAN Controller)

5

22 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

The CAN Driver API shall provide a dynamic transmission request service (called by CAN Interface). The DLC and ID of the L-PDU are given as

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01064,](#page-11-4) [RS\\_BRF\\_01544](#page-11-5)

the CAN Interface.

• CAN Identifier

• CAN Hardware Object • Pointer to SDU data *Rationale:* Basic functionality, CAN Standards coverage

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01544](#page-11-5)

parameter.

• L-PDU:

**–** DLC

**–** Pointer L-SDU source

**–** CAN Identifier

• DLC

*Dependencies:* [\[SRS\\_Can\\_01003\]](#page-34-0)

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

d

**service**

*Description:*

c

d

–

4

<span id="page-22-0"></span>**[SRS\_Can\_01051] The CAN Driver shall provide a transmission confirmation ser-**

*Use Case:* According the CAN Service primitive, the transmission of a CAN frame shall be

23 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

ISO11898[\[7\]](#page-83-7) Section 6.3.3 'Recovery management

The CAN driver shall notify the CAN Interface about a successful transmission.

Successful transmission means in this case, that at least one receiver acknowledged the CAN frame and it has not been disturbed by an error. The notification is done by call of a static call-back function implemented inside

*Rationale:* Basic functionality, CAN Standards coverage

*Use Case:* Basic-CAN transmit hardware objects

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01544](#page-11-5)

the CAN Interface

confirmed.

*Dependencies:* [\[SRS\\_Can\\_01009\]](#page-37-1)

*Rationale:* Basic functionality, CAN Standards coverage

*Dependencies:* [\[SRS\\_Can\\_01008\]](#page-37-0)

–

*Supporting Material:*

*Description:*

*Supporting Material:*

c

**vice**

d

c

<span id="page-23-1"></span>**[SRS\_Can\_01053] The CAN Driver shall provide a service to change the CAN**

The CAN Driver shall provide a service to change the mode of the specified

• UNINIT - The CAN controller is not configured, typically the registers are in

• STOPPED - The CAN controller is configured but does not take part in the

The corresponding CAN Driver SWS describes the possible state transitions in

All necessary HW-initializations for the respective mode transition are done

The CAN controller may be initialized for low power consumption in sleep

In case of bus-off, the controller may be set in UNINIT state (typically reset of

The CAN driver module shall notify the Service Layer in case of a wake-up interrupt of the CAN controller. The notification is done by a call of a static callback function which is specified by ECU StateManager, but implemented by

This functionality shall only be implemented, if CAN Hardware unit supports

Even if the CAN Hardware supports it, this feature shall be Pre-Compile-Time

**controller mode.**

*Description:*

*Use Case:*

*Supporting Material:*

**up events**

*Description:*

c

d

d

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

CAN controller.

reset state

inside thisservice.

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01664](#page-12-1)

configurable.

*Rationale:* Basic functionality

detail.

*Rationale:* Basic functionality

*Dependencies:* [\[SRS\\_Can\\_01027\]](#page-39-0)

–

CAN communication

The following states shall be supported:

• STARTED - The CAN controller is up and running • SLEEP - The CAN controller is in sleep mode.

mode. This is done with this service for SLEEP transition.

<span id="page-23-0"></span>**[SRS\_Can\_01054] The CAN Driver shall provide a notification for controller wake-**

Complex Driver or so called "Integration Code".

sleep mode and a specific wakeup interrupt is available.

5

24 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

controller) and set to running later on.

4

<span id="page-24-0"></span>**[SRS\_Can\_01122] The CAN driver shall support the situation where a wakeup by bus occurs during the same time the transition to standby/sleep is in progress**

CAN Interface), which checks the wakeup source.

the system configuration to select one source

<span id="page-24-1"></span>**[SRS\_Can\_01132] The CAN driver shall be able to detect notification events mes-**

useful especially on messages with very short cycle times. 5

25 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

Dependent on configuration the detection of any reception, transmission or error event shall be done by release a CAN Interrupt and by Polling through the CAN driver. Both mechanisms shall be configurable for each message object if

Polling the CAN HW globally leads to the problem, that the polling rate belongs to the CAN message with the shortest cycle time, which may result in very high runtimes. Notification by interrupt offers the possibility to react real time. This is

Any wakeup source is notified to the ECU StateManager. The ECU

StateManager forwards this notification to the responsible module (typically the

Wakeup by bus is always asynchronous to the internal transition to sleep. In worst case, the wakeup occurs during the transition to sleep. This situation must be covered by the software design and explicitly tested for each ECU. Assuming this worst case, the driver shall raise the Wake-up Notification immediately after the API to enter the standby/sleep mode has finished.

Hint: In case the ECU hardware has the capability to notify one wakeup reason from different hardware components e.g. Transceiver and Controller, it's up to

*Use Case:*

*Supporting Material:*

*Description:*

*Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

c

d

c

d

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01664](#page-12-1)

*Rationale:* Safe wakeup and sleep handling.

–

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

*Use Case:* All busses with a wakeup by bus are affected.

**sage object specific by CAN-Interrupt and polling**

supported by CAN Hardware

4

reaction times and which shall ensure predictable behavior.

<span id="page-25-0"></span>**[SRS\_Can\_01134] The CAN Driver shall support multiplexed transmission**

gaps between consecutive sending of L-PDUs.

[The L-PDUs are sent out in the order of their priority]

<span id="page-25-1"></span>**[SRS\_Can\_01147] The CAN Driver shall not support remote frames**

*Rationale:* Remote transmission requests are not used in automotive area.

5

26 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

Gateway / CCP / Network Layer <=> Intersystem communication. Time triggered Complex Drivers, which have strong restrictions to guarantee fixed

The CAN Driver shall support multiplexed transmission if supported by the

Definition of 'multiplexed transmission': Three TX HW objects are represented as one Transmit entity (Hardware Object Handle) to the upper layer. This avoids

This feature option shall only be implemented when the CAN Hardware fulfills

The CAN driver shall not transmit messages triggered by remote transmission requests. The CAN driver shall initialize the CAN HW to ignore any remote

[The three HW objects are represented as single register set OR the hardware provides registers that identify a free buffer]

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

c

d

c

d

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

AND

*Dependencies:* [\[SRS\\_Can\\_01058\]](#page-17-1)

–

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

*Use Case:* See rational

*Dependencies:* –

underlying CAN Controller

the following requirements:

*Rationale:* Outer priority inversion can be avoided *Use Case:* Basic-CAN transmit hardware objects

transmission requests.

4

*Description:* The CAN driver shall be able to operate with both classic CAN and CAN FD frames on one CAN Controller if supported by CAN Hardware.

*Use Case:* CAN FD frames support up to 64 bytes per frame at a higher baud rate which

*Description:* The CAN driver shall support CAN XL besides CAN 2.0 and CAN FD.

*Rationale:* CAN XL provides higher bandwidth than CAN 2.0 or CAN FD and allows native

*Use Case:* Transmission and reception of CAN XL frames of all SDU types, handling of

*Dependencies:* Requires an extended CAN transceiver driver that supports the CAN XL baud

**[SRS\_Can\_01167] The CAN Driver shall provide a function to return the current**

5

27 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

*Description:* The function shall return the current driver state ACTIVE, PASSIVE and

<span id="page-26-1"></span>**[SRS\_Can\_01161] The CAN Driver shall not support remote frames**

might be required by some projects.

<span id="page-26-0"></span>**[SRS\_Can\_02001] The CAN Driver shall support CAN XL**

tunneling of Ethernet frames.

CAN and Ethernet bus states.

CiA 611 (see [\[1\]](#page-83-1))

BUSOFF.

rates and Ethernet link state handling.

*Rationale:* Setting DTC when entering CAN passive or bus-off state.

*Supporting Material:*

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

**CAN controller error state** d

c

d

c

d

c

–

*Upstream requirements:* [RS\\_BRF\\_01712](#page-13-0)

*Rationale:* CAN (FD) standard coverage

*Upstream requirements:* [RS\\_BRF\\_01712](#page-13-0)

ISO 11898-1[\[7\]](#page-83-7)

4 *Use Case:* User of the CAN driver require setting a DTC in case of CAN passive or bus-off

**[SRS\_Can\_01170] The CAN Driver shall provide a function to return the current**

*Description:* The CAN driver shall report the current Rx and Tx error counters via dedicated

*Rationale:* The error counters are available in most CAN controllers, and AUTOSAR should provide a standardized access to this information. *Use Case:* Provide information about current state of a CAN bus for diagnostic purposes.

state.

**CAN controller Rx and Tx error counters** d

functions.

Concept 634 "Bus Mirroring"

<span id="page-27-0"></span>**[SRS\_Can\_02006] CAN Driver Service for Fetching L-PDU Message**

which is added to the ACF header.

*Description:* The Can Driver shall provide an service to fetch the message state of an

*Rationale:* L-PDUs encapsulated with [\[8,](#page-83-8) IEEE1722] protocol require the message state

28 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

*Use Case:* Support for IEEE1722 tunneling of CAN frames as Time Synchronous and Non-Time Synchronous Control Frames Format

–

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Status:* DRAFT

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

L-PDU.

[\[8,](#page-83-8) IEEE1722]

*Supporting Material:*

c

d

c

*Supporting Material:*

c

<span id="page-28-0"></span>**6.2.1.4 Shutdown Operation**

*Rationale:* Basic Functionality

–

**initialization** d

*Dependencies:* –

<span id="page-28-1"></span>**6.2.1.5 Fault Operation**

*Rationale:* Basic Functionality

*Dependencies:* [\[SRS\\_Can\\_01029\]](#page-50-4)

–

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01664](#page-12-1)

*Supporting Material:*

c

d

c

d

*Description:*

*Supporting Material:*

*Description:*

**[SRS\_Can\_01166] The CAN Driver shall implement an interface for de-**

*Description:* The CAN Driver shall implement an interface for de-initialization. This service shall de-initialize the CAN Hardware Unit and its Controller(s).

*Use Case:* A CAN Hardware Unit shall be re-configured with a new configuration set

<span id="page-28-2"></span>**[SRS\_Can\_01055] CAN Driver shall provide a notification for bus-off state**

*Use Case:* Any state transition is notified to the CAN Interface. The CAN Interface forwards this notification to the responsible layer.

<span id="page-28-3"></span>**[SRS\_Can\_01060] The CAN driver shall not recover from bus-off automatically**

5

29 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

The CAN driver shall notify the CAN Interface if the CAN Controller goes in bus-off state. The notification is done by call of a static callback function

The bus-off recovery shall be software driven. If an automatic bus-off recovery is implemented in the hardware it has to be suppressed by software e.g. force

CAN controller to reset state within the bus off interrupt service routine

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01408,](#page-11-6) [RS\\_BRF\\_01664](#page-12-1)

implemented inside the CAN Interface.

without the need for an ECU reset.

4

*Use Case:* A software-controlled recovery allows other nodes to communicate without the damaged node disturbing the bus for some time period

The CAN Interface provides standardized interfaces to provide the communication with the CAN bus system of an ECU. The APIs are independent from the specific CAN Controllers and Transceivers and their access through the responsible Driver layer. The CAN Interface is able to access one or more CAN Drivers and CAN Transceiver

For a detailed functional description and interface definition see CAN Interface Speci-

<span id="page-29-2"></span>**[SRS\_Can\_01015] The CAN Interface configuration shall be able to import infor-**

extracted from the CAN communication matrix:

• RX L-PDU ranges for each CAN Controller

• TX L-PDU ranges for each CAN Controller • Upper layer client for each L-PDU (-range)

• DLC for each L-PDU (-range)

Link-Time or Post-Build

The static configuration of the CAN Interface shall be based on information from the CAN communication matrix. The following information shall be

• Individual RX L-PDUs for each CAN Controller - identified by CAN ID

The configuration parameters shall be allowed to be of types Pre-Compile,

• All TX L-PDUs for each CAN Controller - identified by CAN ID

5

30 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

*Rationale:* Basic Functionality

–

Drivers via one uniform interface.

<span id="page-29-0"></span>**6.2.2 CAN Interface (Hardware Abstraction)**

**mation from CAN communication matrix.**

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

*Dependencies:* –

*Supporting Material:*

fication [[\[2\]](#page-83-2)].

*Description:*

d

<span id="page-29-1"></span>**6.2.2.1 Configuration**

c

4

<span id="page-30-0"></span>**[SRS\_Can\_01016] The CAN Interface shall have an interface to the static config-**

*Description:* The CAN Interface and its code configurator/generator shall be able to read the CAN Driver configuration inside the ECU configuration description

<span id="page-30-1"></span>**[SRS\_Can\_01018] The CAN Interface shall have an interface to the static config-**

*Use Case:* Messages that shall not be received by the ECU, but could not be filtered by

31 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

*Dependencies:* [\[SRS\\_Can\\_01037\]](#page-16-0), [\[SRS\\_Can\\_01004\]](#page-35-0), [\[SRS\\_Can\\_01039\]](#page-17-0)

hardware filters, shall be filtered by software in the CAN Interface.

All L-PDUs that are not filtered by HW-Filters and are not defined as receive L-PDUs in the network database need to be rejected by a filter implemented in

*Use Case:* Optimization of software filtering according configured hardware filters

The communication matrix is used to describe all messages in a network and their sender and receiver. This information can be taken to configure the software filter algorithm, the DLC check and the notifications for the CAN

*Rationale:* Common Database for CAN Network

Interface.

–

**uration information of the CAN Driver** *Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

*Rationale:* Flexibility and scalability

–

**uration information of the CAN Driver** *Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

software.

*Rationale:* Basic functionality

–

*Dependencies:* [\[SRS\\_Can\\_01036\]](#page-15-3), [\[SRS\\_Can\\_01039\]](#page-17-0)

*Use Case:*

*Supporting Material:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

d

c

d

c

*Dependencies:* –

<span id="page-31-2"></span>**[SRS\_Can\_01019] It shall be Pre-Compile-Time configurable whether a DLC**

*Description:* It shall be Pre-Compile-Time configurable whether the DLC check global for

*Use Case:* Turning off the DLC check improves the exchangeability of older ECUs, where

*Description:* It shall be configurable Pre-Compile-Time, whether one or no buffer per L-PDU

<span id="page-31-1"></span>**[SRS\_Can\_01021] CAN The CAN Interface shall implement an interface for ini-**

*Description:* The CAN Interface shall implement an interface for initialization.

This service shall initialize all module global variables.

5

32 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

*Use Case:* Different properties are necessary to realize different variants of ECUs

each CAN controller is performed

IDs stay the same but SDU length differs

<span id="page-31-3"></span>**[SRS\_Can\_01020] The TX-Buffer shall be statically configurable**

**check is performed or not**

d

c

d

c

d

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

*Rationale:* Basic functionality

–

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

*Dependencies:* [\[SRS\\_Can\\_01011\]](#page-38-0)

*Rationale:* Basic functionality.

–

shall be available

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01136](#page-11-1)

*Dependencies:* –

*Rationale:* –

<span id="page-31-0"></span>**6.2.2.2 Initialization**

*Supporting Material:*

**tialization**

*Supporting Material:*

4 *Use Case:* A CAN Interface has static variables that need to be initialized, before the CAN

<span id="page-32-0"></span>**[SRS\_Can\_01022] The CAN Interface shall support the selection of configuration**

The CAN Interface shall support the selection of one configuration set out of a list of different static configuration sets. This shall be done by a parameter

Another module (independently from CanIf) checks the startup conditions e.g.

depending on the mounting position in the car, selects the appropriate

Interface can be used.

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01136](#page-11-1)

passed via the initialization interface. This is typically done once during startup

configuration set. This is then passed to the CanIf.

<span id="page-32-1"></span>**[SRS\_Can\_01023] The CAN Interface shall be initialized in a defined way.**

The CAN Interface shall be initialized in the following sequence:

33 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

This sequence has to be executed in this order, because the CAN Interface has

to be operable before CAN Driver (and thus the communication started)

*Rationale:* Support of different configurations during runtime

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01136](#page-11-1)

2. Reset flags

*Use Case:* Power on reset

–

*Dependencies:* –

1. Initialize global variables

*Rationale:* Defined initialization sequence without side effects.

*Dependencies:* –

–

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Dependencies:* –

–

c

**sets**

d

c

<span id="page-33-2"></span>**6.2.2.3 Normal Operation**

*Status:* OBSOLETE *Use instead:* [SRS\\_Can\\_02004](#page-33-1) *Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

*Rationale:* Basic functionality

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

*Rationale:* Basic functionality

according PDU ID

Router

[\[8,](#page-83-8) IEEE1722]

**the received PDUs**

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*Dependencies:* –

d

c

d

<span id="page-33-0"></span>**[SRS\_Can\_01002] The CAN Interface shall be responsible for the dispatching of**

CAN Interface can redirect sequential L-PDU to its destination

*Use Case:* Provide access to received CAN data by different upper layers

<span id="page-33-1"></span>**[SRS\_Can\_02004] CanIf Forwarding of L-PDUs to L-SDU Router**

The CanIf shall forward L-PDUs to the L-SDU Router.

Non-Time Synchronous Control Frames Format

34 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

Additional Information: The CanIf must have exactly one upper layer module which perform the PDU routing with frame specific information. Therefore a L-PDU must be split in frame specific information and payload. Frame specific information must be added to meta data and payload shall be assigned to the

• Provide access to received CAN data by different upper layers via the L-SDU

• Support for IEEE1722 tunneling of CAN frames as Time Synchronous and

The CAN Interface knows which upper layer is the addressee of a successfully received L-PDU and makes a decision to which layer it belongs. That's why the

<span id="page-34-0"></span>**[SRS\_Can\_01003] The appropriate higher communication stack shall be notified**

The CAN driver will indicate each successfully received L-PDU. The

An indication is only a notification, where no data is transferred.

*Use Case:* According the CAN Service primitive, the reception of a received CAN frame

<span id="page-34-1"></span>**[SRS\_Can\_02005] The appropriate higher communication stack shall be notified**

The CAN driver will indicate each successfully received L-PDU. The

An indication is only a notification, where no data is transferred.

*Use Case:* According the CAN Service primitive, the reception of a received CAN frame

35 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

appropriate higher communication stack shall be notified by the CAN Interface via the L-SDU Router about an occurred reception. This routing of an indication

The information which L-PDU has been received shall be part of the indication

**by the CAN Interface via the L-SDU Router about an occurred reception**

event is the task of the L-SDU Router.

shall be indicated to the L-SDU Router.

shall be indicated to the next upper layer.

appropriate higher communication stack shall be notified by the CAN Interface about an occurred reception. This routing of an indication event is the task of

The information which L-PDU has been received shall be part of the indication

**by the CAN Interface about an occurred reception**

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01544](#page-11-5)

the CAN Interface.

*Rationale:* Basic functionality, CAN Standards Coverage

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01544](#page-11-5)

*Rationale:* Basic functionality, CAN Standards Coverage

*Status:* OBSOLETE *Use instead:* [SRS\\_Can\\_02005](#page-34-1)

*Dependencies:* [\[SRS\\_Can\\_01045\]](#page-21-0)

*Status:* DRAFT

*Dependencies:* [\[SRS\\_Can\\_01045\]](#page-21-0)

–

–

d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

c

<span id="page-35-1"></span>**[SRS\_Can\_01114] Data Consistency of L-PDUs to transmit shall be guaranteed**

*Description:* During copying of transmit data it must be prevented that the corresponding

<span id="page-35-0"></span>**[SRS\_Can\_01004] Software filtering shall be implemented by the CAN Interface**

processed. The upper layer will not be notified

*Use Case:* Messages that shall not be received by the ECU, but could not be filtered by

*Dependencies:* [\[SRS\\_Can\\_01015\]](#page-29-2), [\[SRS\\_Can\\_01018\]](#page-30-1), [\[SRS\\_Can\\_01037\]](#page-16-0), [\[SRS\\_Can\\_01039\]](#page-17-0)

<span id="page-35-2"></span>**[SRS\_Can\_01005] The CAN Interface shall perform a check for correct DLC of**

5

36 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

hardware filters, shall be filtered by software in the CAN Interface.

Upper Layer writes to a data area that is at the same read out for a CAN transmission. This will lead to inconsistent data and therefore has to be

A L-PDU filtering based on the CAN Identifier shall be implemented by the CAN

In case the received L-PDU did not pass the software filter, it will not further be

The CAN Interface shall check the DLC of received L-PDUs that have passed the SW filter. The DLC shall be larger or equal to the configured L-PDU length. In case the received L-PDU did not pass the DLC check, it shall not be further

memory area is overwritten by upper layer

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01632](#page-11-3)

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01608](#page-11-7)

Interface.

*Rationale:* Basic functionality

–

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

*Rationale:* Basic functionality

processed

*Use Case:* Avoid data inconsistency because of incomplete L-SDU

*Rationale:* Data Consistency

–

prevented

d

c

d

c

d

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**received PDUs**

*Description:*

*Dependencies:* –

4

<span id="page-36-1"></span>**[SRS\_Can\_01006] The CAN Interface shall provide a service to enable/disable**

normally would cause a receive indication (and data copy).

This service is directly tunneled to the appropriate CAN driver

<span id="page-36-0"></span>**[SRS\_Can\_01007] The CAN Interface shall dispatch the transmission request by**

37 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

The API of the CAN Interface shall provide a service to enable/disable the reception of all incoming L-PDUs belonging to one CAN Controller, that

In case the received L-PDU is disabled, it will not further be processed. The

The COM Manager must be capable to suppress all reception event of the

It is the complementary functionality to switching on/off the transmission path.

In case the CAN Hardware Unit consists of more than one CAN controller the CAN Interface shall dispatch the transmission request by an upper layer

*Dependencies:* [\[SRS\\_Can\\_01015\]](#page-29-2)

–

**L-PDU reception per CAN Controller**

*Rationale:* Basic functionality

*Dependencies:* [\[SRS\\_Can\\_01013\]](#page-39-1)

*Rationale:* Basic functionality

–

–

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01680](#page-12-2)

upper layer will not be notified.

corresponding CAN network

**an upper layer module to the desired CAN controller** *Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01544](#page-11-5)

module to the desired CAN controller

*Use Case:* More than one on-chip CAN Controller on one ECU.

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c

d

c

c

<span id="page-37-0"></span>**[SRS\_Can\_01008] The CAN Interface shall provide a transmission request ser-**

The L-PDU is either forwarded to the CAN Driver or stored in the TX Buffer

The CAN Interface has to notify the appropriate upper layer modules about successful transmission. Therefore the CAN Interface has to dispatch the

It shall be statically configurable per PDU if the confirmation shall be forwarded

*Description:* The CAN Interface API shall provide a transmission request service.

*Use Case:* According the CAN Service primitive, a service for transmission shall be

<span id="page-37-1"></span>**[SRS\_Can\_01009] The CAN Interface shall provide a transmission confirmation**

transmit confirmation after confirmation of the CAN driver.

*Use Case:* According the CAN Service primitive, the transmission of a CAN frame shall be

38 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01544](#page-11-5)

*Rationale:* Basic functionality, CAN Standards Coverage

*Dependencies:* [\[SRS\\_Can\\_01011\]](#page-38-0), [\[SRS\\_Can\\_01020\]](#page-31-3)

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01544](#page-11-5)

to upper layer or not *Rationale:* Basic functionality, CAN Standards Coverage

confirmed.

*Dependencies:* [\[SRS\\_Can\\_01051\]](#page-22-0)

–

provided.

–

**vice**

*Supporting Material:*

**dispatcher**

*Description:*

*Supporting Material:*

d

c

d

c

<span id="page-38-0"></span>**[SRS\_Can\_01011] The CAN Interface shall provide a transmit buffer**

available hardware resources

The CAN Interface shall buffer pending transmit requests only:

The transmit buffer shall provide the following functionality:

• if the buffer size is 0 it means no CanIf buffering will be made

objects(HTH's) (which will be used for transmission)

in an own buffer and older ones shall be overwritten

39 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

• one HTH has exactly one reference to a buffer

• if the CAN driver rejected the preceded transmit request because of not

• in case that a pending transmit request was cancelled in the CAN Driver

• each transmit L-PDU shall have exactly one reference to a buffer container • the size of buffer container defines the number of L-PDU's which can be

• each Buffer container shall have 1...n references to logical hardware transmit

• the buffer shall be flushed only in case of reaching the "Tx Offline" state • the buffer shall have a priority order and shall not store more than one

• in case of buffer overflow the transmission service shall return "Not OK"

• There shall be a configuration option to define the buffer fixed to 8 Bytes.

It shall be Pre-Compile-Time configurable whether the CanIf provides transmit

A message might not be sent out immediately because messages with higher

Buffering of one instance per PDU is needed to ensure minimal delay times per

• During Tx confirmation the L-PDU with the highest priority shall be forwarded to the CAN driver. The priority is defined by the CAN Identifier that belongs to the transmit L-PDU. Only the newest instance of an L-PDU shall be stored

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01544](#page-11-5)

buffered

buffers or not.

L-PDU.

–

priority are pending.

*Dependencies:* [\[SRS\\_Can\\_01020\]](#page-31-3),[\[SRS\\_Can\\_01008\]](#page-37-0)

*Rationale:* Basic functionality, limited resources for Tx-buffering

instance of a L-PDU

d

*Description:*

*Use Case:*

*Supporting Material:*

c

<span id="page-39-1"></span>**[SRS\_Can\_01013] The CAN Interface shall provide a Tx-L-PDU enable/disable**

be placed in the CAN Interface. Decision by WP Architecture.

<span id="page-39-0"></span>**[SRS\_Can\_01027] The CAN Interface shall provide a service to change the CAN**

NMs require an additional software service to lock and unlock the transmission of outgoing L-PDUs belonging to one CAN Controller. This functionality has to

The CAN Interface shall provide a service to change the mode of the specified CAN controller. This service is typically called by the NM with respect on view of a physical channel. Restriction: a physical channel is only represented by

All necessary initializations for the respective mode transition is done inside the CAN Driver. Possible state transitions are described in the corresponding CAN

**service per CAN Controller**

*Rationale:* Basic functionality

*Dependencies:* [\[SRS\\_Can\\_01006\]](#page-36-1)

–

d

c

d

*Description:*

*Supporting Material:*

*Use Case:* –

**Controller mode.**

*Description:*

*Supporting Material:*

c

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01680](#page-12-2)

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01664](#page-12-1)

one CAN controller.

• UNINIT • STARTED • STOPPED

• SLEEP

Driver SWS

*Rationale:* Basic functionality

*Dependencies:* [\[SRS\\_Can\\_01053\]](#page-23-1)

–

The following modes shall be supported:

• BUSOFF (not reachable by software)

*Use Case:* This service represents the interface for the CAN Driver Mode Select service.

40 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

<span id="page-40-1"></span>**[SRS\_Can\_01028] The CAN Interface shall provide a service to query the CAN**

hardware state may differ in some situations for a certain time

<span id="page-40-0"></span>**[SRS\_Can\_01151] The CAN Interface shall provide a service to check for a CAN**

see figures 33-35 in document ECU StateManager.

41 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

*Use Case:* May be used if CAN Controller doesn't provide interrupt service.

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01104,](#page-11-8) [RS\\_BRF\\_01680](#page-12-2)

wake-up source.

*Rationale:* Basic functionality

*Dependencies:* [\[SRS\\_Can\\_01032\]](#page-41-0)

–

The CAN Interface shall provide a service to query the CAN controller state. Please refer to the CAN Interface SWS document for details of the possible

Hint: With this service the internal state of CAN Interface is polled. The actual

The CAN Interface module shall provide a service to check for a CAN wake-up

source in case of a CAN wake-up event. This service queries the CAN controllers and CAN transceivers by the Driver modules in order to find the

A wake up by CAN can be recognized by an ECU in different ways: polling, CAN Controller interrupt, CAN Transceiver interrupt. In each case the ECU StateManager will need this service to check the CAN interface for the

Wake-up Source that caused the Wake-up. For further details on the use case

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01664](#page-12-1)

states.

*Rationale:* Basic functionality

–

**controller state**

*Description:*

*Supporting Material:*

**Wake-up event.**

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

d

c

<span id="page-41-0"></span>**[SRS\_Can\_01032] The CAN Interface shall report a wake-up notification to the**

After the CAN Interface module checks the CAN controller and the CAN transceiver for wake-up events, it should notify the ECU StateManager about

A wake up by CAN can be recognized by an ECU in different ways. In each case the ECU StateManager will need this notification in order to activate the correct CAN Controller for Wake-up validation. For further details on the use

The CAN Interface shall provide dynamic TX Handles which can be allocated by the upper layers. It shall be possible to change the ID and DLC of a Dynamic

Dynamically calculated TX IDs. Only ranges of IDs are allowed that are known in the network. Typically used by TP, where the target address is coded within

It shall be Pre-Compile-Time configured whether to use this feature or not

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01664,](#page-12-1) [RS\\_BRF\\_01680](#page-12-2)

the event and source that caused the wake-up.

<span id="page-41-1"></span>**[SRS\_Can\_01061] The CAN Interface shall provide dynamic TX Handles**

*Rationale:* Communication with a blank or invalidL-PDU ID table or direct upper layer

the CAN Identifier. The target address can't be statically defined

42 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

TX Handle by the upper layers.

control of the CAN identifier.

case see figures 33-35 in document ECU StateManager.

**ECU StateManager**

*Rationale:* Basic functionality

–

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

–

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*Dependencies:* –

d

c

<span id="page-42-1"></span>**[SRS\_Can\_01159] The CAN Interface shall provide dynamic RX Handles**

The CAN Interface shall provide dynamic RX handles which can beallocated by the upper layers. The ID and DLC of a dynamic RX handle will be provided to

It shall be Pre-Compile-Time configured whether to use this feature or not.

*Use Case:* Dynamically evaluated RX IDs. Typically used by TP or J1939, where the target and/or source addresses are coded within the CAN Identifier.

*Description:* The CAN Interface shall additionally provide an Interface that the notification state of messages can be polled by upper layers

Deterministic behavior of upper layers for time triggered behavior

controller is defective) can be signalized via an error hook.

43 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

A fault occurred during the CAN transmit request (bus is blocked, CAN

The completion of a CAN transmit request command can be signaled not only by a callback function, now also by a status information, which is accessible via

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01728,](#page-13-1) [RS\\_BRF\\_01736](#page-13-2)

the upper layers.

*Rationale:* Access to the CAN identifier by upper layers.

<span id="page-42-0"></span>**[SRS\_Can\_01130] Receive Status Interface of CAN Interface**

Avoid strong coupling and dependencies

d

c

d

*Description:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

–

Flexible integration

the module interface.

<span id="page-43-0"></span>**[SRS\_Can\_01131] The CAN Interface module shall provide the possibility to have**

*Description:* Beside callback notification mechanisms at the same time a "Read Message Data" and "Read Message Status" API shall be able to be used.

> It shall be possible, that upper layers can adapt the access to new data and status of received CAN messages according to their needs and they are not

Different CAN Interface clients have different needs for latencies (notification mechanism provide a small latency time, a polling mechanism provides a big latency time). Thus it shall be possible, to differentiate the read data and notification mechanisms between the different CAN message to be received.

The CAN Interface module shall provide a service to check for validation of a

The Wake-up validation service should be called by the ECU Statemanager after the corresponding CAN Tranceiver was set to normal mode and the CAN Controller was started. During validation incoming messages must not be forwarded by the CAN Interface to upper layers, since the corresponding

CAN wake-up event (see [\[SRS\\_Can\\_01032\]](#page-41-0)). It notifies the ECU StateManager about a validated wake-up event, only if a message was received correctly on the CAN bus where the wake-up event was detected.

L-PDU channel groups should still be disabled (offline).

44 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

Gateway / CCP / Network Layer <=> Intersystem communication. Time triggered Complex Drivers, which have strong restrictions to guarantee fixed

reaction times and which shall ensure predictable behavior.

<span id="page-43-1"></span>**[SRS\_Can\_01136] The CAN Interface module shall provide a service to check for**

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01680,](#page-12-2) [RS\\_BRF\\_01664](#page-12-1)

**polling and callback notification mechanism in parallel**

dependent to the network traffic.

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01544](#page-11-5)

d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

c

d

*Dependencies:* –

–

**validation of a CAN wake-up event**

*Rationale:* Reduce power consumption

*Dependencies:* [\[SRS\\_Can\\_01032\]](#page-41-0)

–

<span id="page-44-0"></span>**[SRS\_Can\_01129] The CAN Interface module shall provide a procedural interface to read out data of single CAN messages by upper layers (Polling mechanism)**

The described function shall be Pre-Compile-Time selectable

data should be transferred (data flow is controlled by upper layer)) Avoid strong coupling and dependencies (see Rationale of BSW 157) There are applications with deterministic behavior inside time triggered software systems. Deterministic behavior can only be ensured if these

used to read out the data at point of time the upper layers needs it.

<span id="page-44-1"></span>**[SRS\_Can\_01140] The CAN Interface shall support both Standard (11bit) and**

45 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

read out data of received CAN messages.

applications aren't interrupted by bus events

After getting information about new received data (by call get status interface SRS\_SPAL\_00157) the upper layer must be able to read out data. Thus the CAN Interface shall provide a corresponding API ('ReadMessageData()') to

Flexibility (The layer above should have the possibility to decide when and if

The notification of the completion of a CAN message reception event can be

Using the API the data are accessed either from the CAN Hardware buffer or from the shadow buffer of the CAN driver. This intermediate buffer needed e.g. data normalization for the 'GetMessageData()' API shall be configurable for

The CAN Interface shall support Standard and Extended Identifiers. It shall be

configurable per network whether Standard or Extended Identifiers are

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01544](#page-11-5)

each CAN Rx Identifier.

d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* –

c

d

c

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

*Dependencies:* [\[SRS\\_Can\\_01141\]](#page-45-1)

–

supported *Rationale:* Standard CAN 2.0b functionality

**Extended (29bit) Identifiers**

<span id="page-45-1"></span>**[SRS\_Can\_01141] The CAN Interface shall support both Standard (11bit) and**

This requirement describes an implementation variant beyond

at same time on one network (=mixed mode support).

*Use Case:* Usage of cheap Basic CAN Controllers in CAN networks with both Identifier

<span id="page-45-0"></span>**[SRS\_Can\_01153] The Tx-Filter shall ensure, that the first message which is sent**

The Tx-Filter shall not be activated during Bus-Off mode. *Rationale:* If partial networking is used the ECU must secure that the first message on the

*Use Case:* Starting communication from BusSleep Mode, PrepareBusSleep Mode, BusOff

46 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

If a L-PDU gets activated for transmission the Tx-Filter shall be switched into

If a Tx-Filter is in blocking mode, then all L-PDUs shall be discarded, except the

If a L-PDU is in blocking mode and the Wakeup Frame (WUF) gets transmitted

If the Tx-Filter is in pass mode, then all L-PDUs shall be forwarded to the lower

If the CAN-Interface receives a transmit notification of the WUF, the Tx-Filter

**on the bus is a Wakeup Frame (WUF) in the case of partial networking**

The CAN Interface shall be able to support Standard and Extended Identifiers

Due to significant consequences on code efficiency and complexity, this feature

In case of not purchasing this feature, [\[SRS\\_Can\\_01140\]](#page-44-1) is still valid.

**Extended (29bit) Identifiers at same time on one network**

[\[SRS\\_Can\\_01140\]](#page-44-1):

shall be optional.

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01680](#page-12-2)

Wakeup Frame (WUF).

it shall be forwarded to the lower layer.

shall be switched into pass mode.

bus is the Wakeup Frame (WUF).

blocking mode.

layer.

–

types

*Dependencies:* [\[SRS\\_Can\\_01036\]](#page-15-3)

–

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

d

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

*Supporting Material:*

c

c

d

*Rationale:* –

**[SRS\_Can\_01181] If partial networking is used, the ECU shall secure that the first**

*Description:* If partial networking is used, the ECU shall secure that the first message on the

**[SRS\_Can\_01182] CanIf shall provide an optional channel-specific TX filter** d

shall pass every PDU transmitted by an upper layer.

**[SRS\_Can\_01183] CanIf shall provide the possibility to initiate clear and check**

*Description:* CanIf shall provide the possibility to initiate clear and check wake-up flags in

47 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

bus is the wakeup frame. This requirement will be implemented in CanIf.

If all ECUs on the bus use partial networking, they use the CAN transceiver with the partial networking extensions. These transceivers only wake up after

If a L-PDU gets activated for transmission the Tx-Filter shall be switched into

CanIf shall provide an optional channel-specific TX filter. In blocking mode, the filter shall only pass transmission of wakeup frames. In pass mode the filter

**message on the bus is the wakeup frame.** d

–

–

**wake-up flags in the transceiver** d

–

the transceiver.

blocking mode.

receiving the Wakeup Frame.

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

c

*Rationale:* – *Use Case:* – *Dependencies:* –

*Rationale:* – *Use Case:* – *Dependencies:* –

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

<span id="page-47-0"></span>**[SRS\_Can\_01158] The CAN stack shall provide a TX offline active mode for ECU**

*Description:* The CAN stack shall provide a tx offline active mode to allow ECU Passive

*Description:* Unused bytes caused by discrete DLC for CAN FD frames > 8 bytes shall be

configurable sizes the unused bytes shall be padded.

<span id="page-47-2"></span>**[SRS\_Can\_01162] CAN Interface shall support classic CAN and CAN FD frames**

*Description:* The CAN Interface shall support classic CAN and CAN FD L-PDUs. It shall be

5

48 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

CAN FD frames support up to 64 bytes by using only 4 bit DLC to indicate payload length. However, the length for frames > 8 bytes can be configured to 12, 16, 20, 24, 32, 48, and 64 bytes. If a PDU does not exactly match these

PDUs are declared to different sizes than the discrete DLC for CAN FD. Sizes up to next discrete DLC must be padded to avoid misinterpretation while

configurable per L-PDU whether classic CAN or CAN FD frames are assigned.

*Rationale:* ECU Passive Mode is used for disabling all Tx Requests by "simulating" successfull transmit requests towards applications.

*Use Case:* Diagnostics, switching all transmissions off temporarily

<span id="page-47-1"></span>**[SRS\_Can\_01160] Padding of bytes due to discrete CAN FD DLC**

**passive mode**

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

d

*Dependencies:* –

d

c

d

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

Mode.

–

*Upstream requirements:* [RS\\_BRF\\_01712](#page-13-0)

padded.

reception.

*Upstream requirements:* [RS\\_BRF\\_01712](#page-13-0)

*Rationale:* CAN (FD) standard functionality

ISO 11898-1[\[7\]](#page-83-7)

4

*Rationale:* CAN XL provides higher bandwidth than CAN 2.0 or CAN FD, and allows native

*Use Case:* Transmission and reception of all kinds of CAN XL frames apart from SDU Type

*Dependencies:* Requires an extended CAN driver and CAN bus transceiver that support CAN

**[SRS\_Can\_01169] The CAN interface shall provide a function to return the cur-**

*Use Case:* User of the CAN driver require setting a DTC in case of CAN passive or bus-off

49 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

*Description:* The function shall return the current driver state ACTIVE, PASSIVE and

*Rationale:* Setting DTC when entering CAN passive or bus-off state.

*Use Case:* CanIf has to differ between CAN and CAN FD L-PDUs to allow adequate

processing in upper layers e.g. CanTp.

<span id="page-48-0"></span>**[SRS\_Can\_02003] The CAN Interface shall support CAN XL frames**

5 (mapped Ethernet) and bus state handling.

*Description:* The CAN interface shall allow access to CAN XL drivers

tunneling of Ethernet frames.

*Dependencies:* [\[SRS\\_Can\\_01061\]](#page-41-1)

*Upstream requirements:* [RS\\_BRF\\_01712](#page-13-0)

XL.

**rent CAN controller error state** d

*Dependencies:* –

*Supporting Material:*

c

BUSOFF.

state.

–

CiA 611 (see [\[1\]](#page-83-1))

ISO 11898-1[\[7\]](#page-83-7)

*Supporting Material:*

*Supporting Material:*

c

d

c

**[SRS\_Can\_01171] The CAN Interface shall provide a function to return the cur-**

**[SRS\_Can\_01172] The CAN Interface shall provide a function to provide received**

*Description:* If enabled, the CAN interface shall report all frames received and transmitted

**[SRS\_Can\_01168] The CAN Interface shall implement an interface for de-**

*Use Case:* A CAN Stack shall be re-configured with a new configuration set without the

50 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

The CAN Interface shall implement an interface for de-initialization. This service shall put the module in a state that accepts a subsequent initialization

This functionality should reside in the CAN interface, because the CAN interface abstracts from the different CAN driver modules, and still has access

by one CAN controller to the Bus Mirroring.

to all CAN frames that the CAN driver handles.

*Use Case:* Mirroring of CAN bus traffic for diagnostic purposes.

Concept 634 "Bus Mirroring"

*Description:* The CAN interface shall report the current Rx and Tx error counters via

*Rationale:* The error counters are available in most CAN controllers, and AUTOSAR should provide a standardized access to this information. *Use Case:* Provide information about current state of a CAN bus for diagnostic purposes.

**rent CAN controller Rx and Tx error counters** d

**and transmitted frames to the Bus Mirroring** d

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**initialization** d

*Description:*

*Supporting Material:*

c

*Dependencies:* –

c

*Dependencies:* –

<span id="page-49-0"></span>**6.2.2.4 Shutdown Operation**

call. *Rationale:* Basic functionality

–

need for an ECU reset.

c

dedicated functions.

Concept 634 "Bus Mirroring"

<span id="page-50-0"></span>**6.2.2.5 Fault Operation**

*Rationale:* Basic functionality

*Dependencies:* [\[SRS\\_Can\\_01055\]](#page-28-2)

<span id="page-50-1"></span>**6.2.3 CAN State Manager**

*Rationale:* Basic functionality

–

disturbance.

<span id="page-50-2"></span>**6.2.3.1 Configuration**

**recovery time**

*Description:*

*Supporting Material:*

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01664](#page-12-1)

in CAN State Manager.

**upper layer**

*Description:*

*Supporting Material:*

d

c

d

c

<span id="page-50-4"></span>**[SRS\_Can\_01029] The CAN Interface shall report bus-off state of a device to an**

*Use Case:* Any state transition is notified by the CAN Interface. The bus-off notification is

<span id="page-50-3"></span>**[SRS\_Can\_01143] The CAN State Manager shall support a configurable BusOff**

*Use Case:* Delay of communication after BusOff detection to overcome temporay bus

51 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

The CAN State Manager shall control the BusOff recovery algorithm. The time between the CAN Controller detects a BusOff event and the restart of the

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01664,](#page-12-1) [RS\\_BRF\\_01600](#page-11-9)

communication shall configurable.

typically handled by the CAN State Manager.

When the CAN Interface detects a bus-off state (by CAN Driver state change notification) a notification call-back function shall be called that is implemented

<span id="page-51-0"></span>**6.2.3.2 Initialization**

**tialization.**

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Rationale:* Basic functionality

–

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

*Use Case:* Split of data and control flow

–

prepare them for sleep. *Rationale:* Complexity of CAN Interface is reduced

<span id="page-51-1"></span>**6.2.3.3 Normal Operation**

*Dependencies:* –

*Supporting Material:*

d

c

**vices**

d

c

<span id="page-51-2"></span>**[SRS\_Can\_01144] The CAN State Manager shall implement an interface for ini-**

The CAN State Manager shall provide an interface to initialize the

<span id="page-51-3"></span>**[SRS\_Can\_01145] The CAN State Manager shall control the assigned CAN De-**

52 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

*Description:* The CAN State Manager shall start and stop the CAN Devices and shall

communication mode at power-on. The communication mode for initialisation shall be configurable. It shall be possible to start up with full communication mode, with silent communication mode or with no communication mode.

Different kinds of communication behaviours of ECUs after power-on (listen only until application needs full communication capability or immediate full

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01664,](#page-12-1) [RS\\_BRF\\_01600](#page-11-9)

communication capability).

**[SRS\_Can\_01184] When full communication is requested, CanSm shall enable**

*Description:* When full communication is requested, CanSm shall enable pass mode on the

**[SRS\_Can\_01185] CanSm shall provide the possibility to initiate clear and check**

*Description:* CanSm shall provide the possibility to initiate clear and check wake-up flags in

**[SRS\_Can\_01186] CanSm shall support a valid PN shutdown sequence** d

TRCV STANBY -> CAN CC SLEEP)

*Description:* CanSm shall support a validPN shutdown sequence (CAN CC STOP -> CAN

53 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

**pass mode on the CanIf TX filter** d

–

**wake-up flags in the transceiver** d

–

–

*Rationale:* – *Use Case:* – *Dependencies:* –

*Rationale:* – *Use Case:* – *Dependencies:* –

*Rationale:* –

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

c

c

c

CanIf TX filter

the transceiver

<span id="page-53-0"></span>**6.2.3.4 Shutdown Operation**

call. *Rationale:* Basic functionality

–

**algorithm for each used CAN Controller**

need for an ECU reset.

**initialization.** d

*Description:*

*Supporting Material:*

c

d

c

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

<span id="page-53-1"></span>**6.2.3.5 Fault Operation**

*Use Case:* See Rationale

<span id="page-53-2"></span>**6.2.4 Transport Layer CAN**

15765-4[\[10\]](#page-83-10) specifications.

–

**[SRS\_Can\_01164] The CAN State Manager shall implement an interface for de-**

*Use Case:* A CAN Stack shall be re-configured with a new configuration set without the

<span id="page-53-3"></span>**[SRS\_Can\_01146] The CAN State Manager shall contain a CAN BusOff recovery**

The CAN State Manager shall control the CAN BusOff recovery by a algorithm. It shall report the production error "CAN BusOff" to the Diagnostic Event Manager. It shall report a specific "CAN BusOff"-production error for each configured CAN network, if recovery is not possible within a configurable time.

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01664,](#page-12-1) [RS\\_BRF\\_01600](#page-11-9)

*Rationale:* Network controller specific error and bus state management

This chapter describes the requirements for the CAN Transport Layer [[\[4\]](#page-83-4)].

The AUTOSAR CAN Transport Layer generally bases on the ISO 15765-2[\[9\]](#page-83-9) and ISO

54 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

The CAN State Manager shall implement an interface for de-initialization. This service shall put the module in a state that accepts a subsequent initialization

<span id="page-54-0"></span>**6.2.4.1 Configuration**

d

*Description:*

*Rationale:*

*Supporting Material:*

c

d

c

*Dependencies:* –

**unique identifier.**

*Description:*

*Supporting Material:*

*Dependencies:* –

–

<span id="page-54-1"></span>**[SRS\_Can\_01066] The AUTOSAR CAN Transport Layer shall be statically configurable to support either single or multiple connections in an optimizing way**

*Use Case:* The use case is to provide both single and multiple connections in an optimizing way to save runtime and code size.

<span id="page-54-2"></span>**[SRS\_Can\_01068] The CAN Transport Layer shall identify each N-SDU with a**

The AUTOSAR CAN Transport Layer shall be statically configurable to support either single or multiple connections in an optimizing way. This configuration is

When an ECU enables gateway capabilities, it must handle different message transmissions concurrently across distinct sub-networks. So the AUTOSAR Transport Layer allows concurrent connections. But, most ECU's will only need single connection for diagnostic, which has to be implemented in an optimizing

The CAN Transport Layer identifies each N-SDU with a unique identifier. So the upper layer can address a N-SDU without any assumption on the addressing mode configuration of the CAN-TP. Furthermore, a symbolic name may be assigned for each N-SDU identifier value to simplify usage of the API

regardless addressing mode particularity of its underlying protocols.

55 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01720](#page-13-3)

done Pre-Compile-Time

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01720](#page-13-3)

*Rationale:* Independence of upper layer with the CAN-TP configuration.

*Use Case:* The PDU-Router can manipulate all N-SDUs (FlexRay, CAN and LIN)

way.

–

<span id="page-55-0"></span>**[SRS\_Can\_01069] CAN address information and N-SDU identifier mapping**

An N-SDU represents either a specific connection defined by a set of address information (N\_AI, consisting of MType, N\_TAtype, N\_TA, N\_SA, and N\_AE) or a generic connection that represents a dedicated communication path to or from the upper layer for the possible combinations of address information excluding MType and N\_TAtype, which are always defined for a connection. Thus, for a specific connection there exists a 1:1 relation between N-SDU ID and address information, while a generic connection is just restricted tocertain addressing formats and functional/physical requests, and possibly to a certain

An N-SDU identifier is used to transmit or receive only one kind of applicative

information (specific connection) or with a set of address information (generic connection). On the other hand, CAN address information is either linked to just one specific connection or to a number of identical, generic connections.

• To transmit or receive an applicative message, the CAN Transport Layer only

• To receive and transmit diagnostic messages from different testers, the CAN Transport Layer shall handle the CAN ID directly, using dynamic TX and RX

• Partitioning of functions among multiple ECUs, therefore an ECU can belong

message. N-SDUs are either associated with only one CAN address

needs the data and the N-SDU identifier.

<span id="page-55-1"></span>**[SRS\_Can\_01071] The CAN Transport Layer shall identify each N-PDU (also**

*Rationale:* Each CAN identifier correspond to only one N-PDU identifier of the CAN

*Use Case:* For optimization reasons, the CAN N-PDU identifier may be different to the

5

56 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

The CAN Transport Layer identifies each N-PDU with a unique identifier. Because the CAN-TP uses the CAN Interface for transmission and reception of N-PDU, these handles shall be unique in both layers. So some common

Furthermore, a symbolic name may be assigned for each identifier value to

Transport Layer. So a N-PDU may be completely identified by an identifier.

handles of the CAN Interface.

to different functional groups.

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01720](#page-13-3)

local address.

d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

c

d

*Dependencies:* –

–

**called L-SDU) with a unique identifier**

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01720](#page-13-3)

configuration check is needed.

simplify the implementation

CAN identifier.

4

<span id="page-56-0"></span>**[SRS\_Can\_01073] The CAN Transport Layer shall be statically configured to pad**

*Rationale:* Fulfill requirements of legislated OBD communication (ISO 15765-4) and let this

57 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

The CAN Transport Layer shall be statically configurable per connection whether to pad unused bytes or not. This affects the last Consecutive Frame (CF), Single Frames (SF) and Flow Control (FC). In the case where CAN FD padding is mandatory for DLC values greater than eight when the length of the data to be transmitted is not equal to one of the discrete length values defined in the ISO 11898-1:2014 DLC table, pad bytes will be added. In case of padding the DLC will always be 8 (bytes) for classic CAN or 8, 12, 16, 20, 24,

The DLC check shall run on the used bytes only. If padding is configured or mandatory, the DLC check shall run over all bytes (DLC = 8, 12, 16, 20, 24, 32,

feature optional for OEM enhanced diagnostics and applicative communication.

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01720,](#page-13-3) [RS\\_BRF\\_01712](#page-13-0)

32, 48, or 64 (bytes) for CAN FD.

48, or 64)

–

*Use Case:* For a full compatibility with old ECUs. *Dependencies:* [\[SRS\\_Can\\_01005\]](#page-35-2), [\[SRS\\_Can\\_01086\]](#page-60-2)

*Dependencies:* –

**unused bytes of PDU**

–

*Supporting Material:*

*Description:*

*Supporting Material:*

c

c

<span id="page-57-0"></span>**[SRS\_Can\_01074] The Transport connection properties shall be statically con-**

• Physical (1 to 1 communication) or functional (1 to n communication)

• In case of an extended addressing mode connection: N\_TA and N\_SA values

• Communication direction: sender or receiver

• Addressing modes: refer to [\[SRS\\_Can\\_01078\]](#page-59-1)

*Rationale:* At runtime the CAN TP module must have all the needed information to

*Use Case:* This information can be used at generation time to check the network

<span id="page-57-1"></span>**[SRS\_Can\_01149] The CAN Transport Layer shall support full-duplex communi-**

The CAN Transport Layer shall support full-duplex communication for TP channels. That means the CAN Transport Layer shall be able to manage a

reception and a transmission at same time on the same channel.

58 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

*Use Case:* OEM specific non diagnostic applications which do require a full duplex implementation of the CAN transport protocol.

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01720](#page-13-3)

• Its unique identifier

addressing

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01720](#page-13-3)

• Minimum length of the N-SDU • Associated N-PDU identifier

manage a transport connection.

configuration with a TP point of view.

**figured**

*Description:*

*Dependencies:* –

**cation for TP channels**

–

*Rationale:* Save Can Identifiers.

–

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c

d

c

<span id="page-58-0"></span>**6.2.4.2 Initialization**

**tialization**

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Rationale:* Basic functionality

–

**before initializing the module**

*Rationale:* Basic functionality.

–

d

c

d

c

<span id="page-58-1"></span>**[SRS\_Can\_01075] The CAN Transport Layer shall implement an interface for ini-**

The CAN Transport Layer implements an interface for initialization. This service shall initialize all global variables of the module and set all

transport protocol connections in a default state (Idle)

<span id="page-58-2"></span>**[SRS\_Can\_01076] The CAN Transport Layer services shall not be operational**

*Use Case:* To avoid usage of the module without a complete initialization this could cause

59 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

Before using the transmission capabilities of the CAN Transport Layer, it shall be initialized. If it is not the case, the services have to return an error and a

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01720](#page-13-3)

*Use Case:* Set Transport Layer software to a defined state

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01720](#page-13-3)

development error shall be reported

the transmission of corrupted frames.

<span id="page-59-0"></span>**6.2.4.3 Normal Operation**

**15765-2 addressing formats**

*Rationale:* Basic functionality.

–

**Interface module notifications**

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

c

d

c

d

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01720](#page-13-3)

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01720](#page-13-3)

• Reception notification

• Tx confirmation

CAN Interface. *Dependencies:* [\[SRS\\_Can\\_01003\]](#page-34-0), [\[SRS\\_Can\\_01009\]](#page-37-1)

–

services concerning TP messages:

PDU Router and the CAN Interface.

<span id="page-59-1"></span>**[SRS\_Can\_01078] The AUTOSAR CAN Transport Layer shall support the ISO**

*Description:* The AUTOSAR CAN Transport Layer shall support the normal, extended,

<span id="page-59-2"></span>**[SRS\_Can\_01079] The CAN Transport Layer shall be compliant with the CAN**

*Use Case:* In addition to the normal and extended addressing format, the mixed

mixed 11 bit, mixed 29 bit and normal fixed addressing formats of ISO 15765-2.

addressing mode is required for remote diagnostics in automotive area.

The CAN Transport Layer shall only implement the CAN Interface notification

Hint: BusOff management is handled by the CAN State Manager

*Rationale:* In AUTOSAR architecture, the CAN Transport Layer is placed between the

*Use Case:* The CAN Transport Layer has to support the notification services called by the

60 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

<span id="page-60-0"></span>**[SRS\_Can\_01081] The value of CAN Transport protocol timeouts shall be stati-**

The configuration parameters shall be allowed to be of types

*Use Case:* The communication constraints may be totally different between a diagnostics connection and an applicative one (e.g. display data).

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_02168,](#page-13-4) [RS\\_BRF\\_01600,](#page-11-9) [RS\\_BRF\\_01720](#page-13-3)

*Use Case:* What happens when receiving the third CF frame instead of the second one?

*Description:* When the CAN Transport Layer is configured to have fixed data length (DLC = 8), the PDUs are sent without initializing the unused bytes *Rationale:* Setting unused data in the last frame to a specific value will result in increased

5

61 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

runtime and resources needs within the µC.

If an unexpected N-PDU is received by the CAN Transport Layer, it shall respect the behavior defined in chapter "unexpected arrival of network protocol data unit" of the ISO-15765-2 specification. For others errors, the CAN-TP just

Pre-Compile-Time, Link-Time or Post-Build-Time

All the defined timeout of the ISO 15765-2 specification are statically

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01600,](#page-11-9) [RS\\_BRF\\_01720](#page-13-3)

configurable for each connection

ISO 15765-2[\[9\]](#page-83-9) specification

aborts the segmentation session

ISO 15765-2[\[9\]](#page-83-9) specification

<span id="page-60-2"></span>**[SRS\_Can\_01086] Data padding value of unused bytes**

*Upstream requirements:* [RS\\_BRF\\_01720](#page-13-3)

*Rationale:* To define the layer behavior on error.

*Rationale:* To adapt the timeout value to the ECU application domain.

**cally configurable for each connection**

d

c

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

<span id="page-60-1"></span>**[SRS\_Can\_01082] Error handling**

4

and that unused data bytes of a CAN frame are undefined.

<span id="page-61-0"></span>**[SRS\_Can\_01116] The AUTOSAR CAN Transport Layer shall be able to manage**

*Rationale:* Do not constrain communication capabilities when concurrent connection is allowed. But let it as an OEM specific decision.

<span id="page-61-1"></span>**[SRS\_Can\_01148] The AUTOSAR CAN Transport Layer shall provide a service to**

protocol parameters according to ISO 15765-2 specification.

connected to networks with less performance gateways.

5

62 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

When the CAN Transport Layer is configured to support more than one connection, it should also be possible to configure if it has to deal with both normal and extended addressing mode in parallel or only one of the normal or

A CAN sub-network could mix connection with either normal or extended addressing mode e.g. usage of OBD (normal addressing) and UDS (extended

The AUTOSAR CAN Transport Layer shall provide a service to change BS and STmin parameters during run-time.This service enable the dynamic setting of

Slow down a flash reprogramming process in case high performance ECUs are

Modify the parameters in case a CAN stack is not post build configurable.

The ISO 15765-4 recommendation for OBD communication explicitly says that CAN DLC contained in every diagnostic CAN frame shall always be set to eight

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Dependencies:* –

c

d

*Dependencies:* –

c

d

*Dependencies:* –

ISO 15765-4[\[10\]](#page-83-10) §7

**both normal and extended modes in parallel**

extended addressing mode

addressing) in parallel

**enable dynamic setting of protocol parameters**

*Rationale:* Dynamic slow down of communication.

*Upstream requirements:* [RS\\_BRF\\_01720](#page-13-3)

–

*Upstream requirements:* [RS\\_BRF\\_01720](#page-13-3)

4

<span id="page-62-0"></span>**[SRS\_Can\_01163] The AUTOSAR CAN Transport Layer shall support classic CAN**

The CAN Transport Layer shall support classic CAN and CAN FD

extension of the maximum transmission length to 4GBytes, and the differentiation between classic CAN and CAN FD communication.

*Use Case:* Utilizing the extended payload and the increased baud rate of CAN FD

63 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

improves communication performance.

communication. This includes the support of N-PDUs up to 64 Bytes length, the

ISO 15765-2[\[9\]](#page-83-9) specification

**and CAN FD communication as specified by ISO 15765-2**

*Upstream requirements:* [RS\\_BRF\\_01712](#page-13-0)

*Rationale:* CAN FD capable transport protocol

*Dependencies:* [\[SRS\\_Can\\_01161\]](#page-26-1), [\[SRS\\_Can\\_01162\]](#page-47-2)

ISO 15765-2[\[9\]](#page-83-9) specification

*Supporting Material:*

*Description:*

*Supporting Material:*

c

d

c

<span id="page-63-0"></span>**6.2.5 CAN Bus Transceiver Driver**

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01136](#page-11-1)

Typical parameters are:

configuration errors

*Rationale:* Basic functionality for transceiver configuration.

• Transceiver control via SPI or port pin

• Wakeup by bus

view

–

<span id="page-63-2"></span>**[SRS\_Can\_01090] The bus transceiver driver package shall offer configuration parameters that are needed to configure the driver for a given bus and the sup-**

• Max. supported baudrate of each bus to enable the detection of

• Call context of the notification functions (ISR, polling) to enable detection of necessary data consistency mechanisms during configuration time

Please refer to the corresponding software specification for a more detailed

64 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

<span id="page-63-1"></span>**6.2.5.1 Configuration**

**ported notifications**

*Description:*

*Use Case:* – *Dependencies:* –

*Supporting Material:*

c

<span id="page-64-1"></span>**[SRS\_Can\_01091] The CAN bus transceiver driver shall support the configura-**

Only Pre-Compile-Time configuration shall be possible

increase the number of mailboxes. Two alternatives appear: **a)** These CAN controllers share the same bus transceiver

<span id="page-64-0"></span>**[SRS\_Can\_02002] The CAN bus transceiver driver shall support the configura-**

5

65 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

**b)** Each CAN controller has an own bus transceiver

and supported devices could be selected.

The driver shall be able to support multiple CAN busses on the ECU. It must be possible to configure the used transceiver type independently for each bus. This includes also mixed systems with e.g. two CANs using different

Transceiver handling depends strongly on the used device. Therefore each transceiver may need its own implementation within the driver and only known

A general solution for the transceiver driver for all use cases might not be

By default each CAN controller is attached to an own bus and needs therefore

In some cases more than one CAN controller is attached to the same bus to

Case a) is covered within this spec and shall be supported by this AUTOSAR

Case b) is a very rarely used setup and is therefore not covered by this driver

The CAN XL transceiver driver shall support the specialties of CAN XL besides CAN 2.0 and CAN FD. Partial Networking shall only be supported with CAN 2.0

**tion for more than one bus**

d

*Description:*

*Dependencies:* –

*Supporting Material:*

*Description:*

*Dependencies:* –

c

d

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

bus physics.

possible.

driver.

–

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

frames

*Rationale:* Basic functionality for transceiver configuration *Use Case:* Multi bus systems, e.g. CAN-CAN gateways

**tion for more than one bus**

an own bus transceiver.

*Rationale:* Basic functionality for transceiver configuration *Use Case:* Multi bus systems, e.g. CAN-CAN gateways

4

<span id="page-65-1"></span>**[SRS\_Can\_01095] The bus transceiver driver shall support the compile time configuration of one notification to an upper layer for change notification for**

*Rationale:* CAN XL provides higher bandwidth than CAN 2.0 or CAN FD and allows native

*Dependencies:* Requires an extended CAN Driver that supports CAN XL bus state handling.

<span id="page-65-0"></span>**[SRS\_Can\_01154] The bus transceiver driver package shall offer configuration**

**parameters that are required to configure the driver for partial networking**

• CAN ID of the Remote Wake-up Frame (RWUF)

66 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

*Upstream requirements:* [RS\\_BRF\\_01184,](#page-11-10) [RS\\_BRF\\_01088,](#page-11-11) [RS\\_BRF\\_01704](#page-12-0)

Typical parameters are: • Partial networking support

• SPI timeout parameter *Rationale:* To support partial networking tranceivers. *Use Case:* Partial network configurations are affected.

The CAN XL transceiver driver shall support the specialties of CAN XL besides CAN 2.0 and CAN FD. Partial Networking shall only be supported with CAN 2.0

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

–

c

d

c

d

c

–

*Upstream requirements:* [RS\\_BRF\\_01712](#page-13-0)

frames

tunneling of Ethernet frames *Use Case:* Bus transceiver state handling for CAN and Ethernet

CiA 611 (see [\[1\]](#page-83-1))

**"wakeup by bus" events**

<span id="page-66-0"></span>**6.2.5.2 Initialization**

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

–

*Dependencies:* [\[SRS\\_Can\\_01096\]](#page-66-2)

–

driver initialization, too

*Use Case:* Basic functionality for transceiver control.

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01136](#page-11-1)

passed via the initialization interface. This is typically done once during startup

*Rationale:* Support of different configurations during runtime

[\[SRS\\_Can\\_01103\]](#page-69-0)

*Rationale:* Set bus transceivers and driver in a pre-defined and known state

**driver internally**

*Description:*

*Dependencies:*

*Supporting Material:*

**figuration sets**

*Description:*

*Use Case:*

*Supporting Material:*

c

c

d

d

<span id="page-66-2"></span>**[SRS\_Can\_01096] The bus transceiver driver shall provide an API to initialize the**

The driver must be initialized during the power-up/reset sequence of the ECU. Depending on the used drivers to control the transceivers (e.g. DIO, SPI), they must be already available and working when the transceiver driver is initialized. The wakeup reason has to be detected and stored during the execution of the

The bus transceiver driver setup information must provide the necessary configuration data to enable the generation tool to select the appropriate control mechanism (e.g. SPI, I/O ports) and to guarantee the correct allocation of the

The CAN Interface shall support the selection of one configuration set out of a list of different static configuration sets. This shall be done by a parameter

Rationale of this request is that at the startup of the ECU some external condition could determine the ECU configuration, without needing coding through a tester or an EOL process (e.g. a coded connection plug, whichsignals through a digital code were an ECU is connected in a given

vehicle, hence determining the necessary configuration)

67 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

necessary communication resources and initialization sequences.

<span id="page-66-1"></span>**[SRS\_Can\_01155] The bus transceiver driver shall support the selection of con-**

<span id="page-67-0"></span>**6.2.5.3 Normal Operation**

d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

c

d

*Dependencies:* –

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

(SPI).

–

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

*Dependencies:* [\[SRS\\_Can\\_01099\]](#page-68-0)

–

environment.

**addressed transceiver into its Standby mode**

AUTOSAR BSW stack.

<span id="page-67-1"></span>**[SRS\_Can\_01097] CAN Bus Transceiver driver API shall be synchronous**

and shall deliver the result state immediately to the caller.

*Rationale:* Better usage of transceiver functionality in the complex AUTOSAR BSW

upper layers like the ECU state manager or ComManager. Improved testability compared to asynchronous handling.

<span id="page-67-2"></span>**[SRS\_Can\_01098] The bus transceiver driver shall support an API to send the**

set the transceiver to Standby only instead of Sleep mode.

68 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

the driver shall confirm the state transition with success *Rationale:* Implementation of ECU low power modes with wakeup via bus and internal.

for the current state of the ECU.

Many transceivers support the transition to the Sleep mode only via the

transition to Standby mode. In addition, some power concepts have the need to

Not all transceivers will support such a state. If this is true for a given device,

The upper service layers agreed together with other nodes to set the bus into the sleep mode. The transceiver shall be switched now to a state where the wakeup via bus is supported and the power consumption is as low as possible

The bus transceiver driver API shall execute the requested action immediately

This will ease up the implementation of wakeup and sleep concepts within the

Some API may require an asynchronous behaviour due to hardware limitations

Atomic transition to other operation mode; easier and better abstraction for

<span id="page-68-0"></span>**[SRS\_Can\_01099] The bus transceiver driver shall support an API to send the**

The transition to sleep mode will be requested with this API.

<span id="page-68-1"></span>**[SRS\_Can\_01100] The bus transceiver driver shall support an API to send the**

<span id="page-68-2"></span>**[SRS\_Can\_01101] The bus transceiver driver shall support an API to read out the current operation mode of the transceiver of a specified bus within the ECU**

the transceiver driver (this may be a locally stored state, too)

5

69 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

The current operation mode of the transceiver will be necessary for upper layers (e.g. diagnostics). The API shall always return the current state seen by

the drive shall confirm the state transition with success *Rationale:* Implementation of ECU low power modes with wakeup via bus and internal.

Sleep with lowest power consumption.

*Description:* All transceivers support this state due to it's the "working state"

*Use Case:* All communication must be enable to communicate.

"unpowered" of the ECU.

Not all transceivers will support such a state. If this is true for a given device,

The upper service layers agreed together with other nodes to set the bus into the sleep mode. The transceiver is already in StandBy and shall be switched to

Please note that the state sleep of the transceiver is often similar to the state

**addressed transceiver into its Sleep mode**

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

*Dependencies:* [\[SRS\\_Can\\_01098\]](#page-67-2)

–

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

*Rationale:* Communication!

–

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

*Rationale:* State access to transceiver driver

*Dependencies:* –

*Supporting Material:*

*Description:*

**addressed transceiver into its Normal mode**

d

*Description:*

*Use Case:*

*Supporting Material:*

c

d

c

4

<span id="page-69-0"></span>**[SRS\_Can\_01103] The bus transceiver driver shall support an API to read out the**

The transceiver driver shall be able to store the local view "who has requested

**Sleep:** The transceiver is in operation mode sleep and no wakeup has been

**Wake pin:** An edge on the wake pin of the transceiver (if present) has caused

The wakeup reason should be "sleep" when the operation mode is not Normal

When a wakeup has occurred, the API shall always return the first detected wakeup reason (e.g. if a wakeup by bus occurs and than nearly at the same

After leaving the operation mode Normal, the wakeup reason shall be set to

**Partial network wake-up:** If the transceiver hardware supports a Partial

**reason of the last wakeup of a specified bus within the ECU**

the wakeup: bus or internally".

occurred.

network wake-up

the wakeup.

"sleep" again

–

**Bus:** The bus has caused the wakeup.

and no wakeup has been occurred.

**Internally:** The wakeup has been caused by software

time an internal wakeup, the wakeup reason is "bus".).

*Rationale:* Detection of wakeup reason during development and via diagnostic command. May also be used by the NM or ECU state manager.

70 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

*Use Case:* Check for current operational mode during development and via diagnostic

command.

–

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

*Dependencies:* –

*Supporting Material:*

*Description:*

*Use Case:* – *Dependencies:* –

*Supporting Material:*

c

c

<span id="page-70-0"></span>**[SRS\_Can\_01106] The bus transceiver driver shall call the appropriate callback**

The CAN Bus Transceiver Driver gets a wake up by bus events either through a notification of a lower layer or through polling lower layers. In these cases bus transceiver driver will call appropriate API of EcuM to hand over the event. It shall be possible to support more than one bus within the ECU with this

This requirement only applies for transceivers with the appropriate wakeup

The bus transceiver detects a wakeup condition on the bus and shows this to

Further handling depends on current ECU state. Assumed the ECU is halted,

processor continue its work. The assigned port interrupt will be executed and this handler is called. Now, the transceiver driver will store the wakeup reason and give the call via this notification to e.g. the NM to let the NM decide how to

ICU driver shall call this API in case of wake up by bus events. One parameter of this function shall refer to the CAN bus which has caused the wakeup by bus

If support of wake up by bus is disabled or wake up by bus events are polled

This API shall be synchronous or asynchronous depending on the transceiver

This API shall be compile time configurable and only available if the

corresponding bus transceiver has wakeup capability.

5

71 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

*Rationale:* Efficient coupling between lower layers and bus transceiver driver.

the change on the port may terminate the HALT statement and let the

**function of EcuM in case a wakeup by bus event is detected** *Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01064,](#page-11-4) [RS\\_BRF\\_01680](#page-12-2)

*Rationale:* Efficient coupling between bus transceiver driver and upper layers.

See [\[SRS\\_Can\\_01095\]](#page-65-1) for details, too.

**function for lower layer ICU Driver for wake up by bus events** *Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01064,](#page-11-4) [RS\\_BRF\\_01680](#page-12-2)

this functions shall be removed.

*Use Case:* Notification of wake up by bus events by lower layer.

*Dependencies:* Upper layer, i.e. one of (bus specific) NM or ECU state manager. [\[SRS\\_Can\\_01095\]](#page-65-1), [\[SRS\\_Can\\_01138\]](#page-70-1)

<span id="page-70-1"></span>**[SRS\_Can\_01138] The CAN Bus Transceiver Driver shall provide one callback**

notification.

capability

the µC via e.g. a port pin.

handle the event.

–

event.

*Dependencies:* [\[SRS\\_Can\\_01106\]](#page-70-0)

communication.

d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

c

4

<span id="page-71-0"></span>**[SRS\_Can\_01156] The bus transceiver driver shall support wake up events by a Remote Wake-up Pattern (RWUP) or Remote Wake-up Frame (RWUF) if partial**

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01104,](#page-11-8) [RS\\_BRF\\_01680,](#page-12-2) [RS\\_BRF\\_01664](#page-12-1)

<span id="page-71-1"></span>**[SRS\_Can\_01107] The CAN Transceiver Driver shall support the situation where a wakeup by bus occurs during the same time the transition to standby/sleep is**

> Wakeup by bus is always asynchronous to the internal transition to sleep. In worst case, the wakeup occurs during the transition to sleep. This situation must be covered by the software design and explicitly tested for each ECU. The driver shall create a wakeup notification by bus immediately after the API

> The calling/controlling component (NM or ECU state manager) must be capable to handle the wakeup immediately after requesting the standby/sleep

72 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

supported by the bus transceiver driver. *Rationale:* Additional wake-up reasons for partial networking transceivers

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01680,](#page-12-2) [RS\\_BRF\\_01664](#page-12-1)

to enter the standby/sleep mode has finished.

If partial networking is supported by bus tranceiver hardware, then the wake-up reasons Wake-up Pattern (RWUP) or Remote Wake-up Frame (RWUF) shall be

*Supporting Material:*

*Description:*

*Supporting Material:*

**in progress**

*Description:*

*Supporting Material:*

c

*Dependencies:* –

c

d

c

d

–

*Dependencies:* [\[SRS\\_Can\\_01106\]](#page-70-0)

–

*Rationale:* Safe wakeup and sleep handling.

–

*Use Case:* All busses with a wakeup by bus are affected.

**networking is supported by the tranceiver hardware**

*Use Case:* Partial network configurations are affected.

<span id="page-72-2"></span>**[SRS\_Can\_01115] The bus transceiver driver shall support an API to enable and**

To enable upper layers to command the bus transceiver safe into its standby and/or sleep state, an additional API to disable and enable the wakeup

If the notification is disabled, driver shall not perform the notification but store the event internally until the notification is enabled again. The notification shall

It shall be possible to clear a pending wakeup event. If no further wakeup event occurs, no notification shall be performed after enabling the notification again.

**disable the wakeup notification for each bus separately**

notification is necessary.

*Use Case:* All busses with a wakeup by bus are affected.

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01096](#page-11-12)

*Rationale:* Safe system start up and shut down *Use Case:* Systems with support for wakeup by bus.

2005-01-11/12 for results.

*Rationale:* Safe wakeup and sleep handling.

–

<span id="page-72-0"></span>**6.2.5.4 Shutdown Operation**

then be processed immediately.

If a further wakeup event occurs it shall be notified

<span id="page-72-1"></span>**[SRS\_Can\_01108] The bus transceiver driver shall support the AUTOSAR ECU state manager in a way that a safe system startup and shutdown is possible**

In general, for startup the bus transceivers shall not be enabled until the power

communication hardware and driver must not be enabled until the transceiver is

For shutdown, the communication must be stopped according to the AUTOSAR NM algorithm, the CAN/LIN drivers must be stopped and then the transceivers may be set to standby/sleep, too. The correct sequence depends on the used

See joint work group meeting WP CAN/LIN and WP Mode Management on

73 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

supply is available and stable to prevent errors on the bus. Also the

configured into its normal operation mode.

bus and the wakeup sleep concept of AUTOSAR

d

*Description:*

*Dependencies:* –

*Supporting Material:*

c

d

*Description:*

*Supporting Material:*

c

*Dependencies:* –

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01680,](#page-12-2) [RS\\_BRF\\_01664](#page-12-1)

<span id="page-73-2"></span>**[SRS\_Can\_01157] The bus transceiver driver shall provide an API for clearing**

<span id="page-73-1"></span>**[SRS\_Can\_01109] The bus transceiver driver shall check the control communication to the transceiver and the reaction of the transceiver for correctness**

> Depending on the supported transceiver device, the driver shall check the correctness of the executed control communication and the operation mode a

A separation of errors according to SRS\_BSW\_00337 shall be done

The check shall only be applied to errors within the transceiver or the transceiver control communication (ports or SPI), i.e. errors caused by

"Errors" caused by the "outer world" (e.g. disturbed bus lines or ground offsets)

1. Detection of defect or misbehaving transceiver hardware

malfunction of the µC, SW or a defect transceiver device.

74 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

2. Detection of corrupted SPI communication

are not in the scope of this API.

This API is part of the shutdown flow of a CAN communication channel. The API clears the WUF flag in the transceiver hardware to be able to signal a following wake-up frame. For CAN transceivers supporting Partial Networking the detection of wake-up frames is also possible in transceiver normal mode. This ensures that no wake-up frame is lost during ECU transition to standby

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01680,](#page-12-2) [RS\\_BRF\\_01664](#page-12-1)

mode, after the WUF flag has been cleared.

**the WUF bit in the tranceiver hardware**

*Rationale:* Safe system start up and shut down

–

*Use Case:* Systems with support for partial networking.

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01544](#page-11-5)

transceiver is in.

*Rationale:* Diagnostics and trouble shooting

d

c

d

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

–

*Description:*

*Supporting Material:*

*Dependencies:* –

<span id="page-73-0"></span>**6.2.5.5 Fault Operation**

<span id="page-74-0"></span>**6.3 Non-Functional Requirements (Qualities)**

**Software Modules as specified in AUTOSAR\_SRS\_SPAL**

*Rationale:* Re-use of requirements validfor all Drivers

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-12-0) [RS\\_BRF\\_01552](#page-11-13)

configurable

from underlying hardware.

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

–

<span id="page-74-3"></span>**[SRS\_Can\_01033] The CAN Driver shall fulfill the general requirements for Basic**

*Description:* Based on Requirements in Document AUTOSAR\_SRS\_SPAL version 2.0.0

*Use Case:* CAN Driver is in the same layer as other Drivers (SCI, SPI). Therefore the CAN driver shall fulfill the general SPAL requirements also.

<span id="page-74-2"></span>**[SRS\_Can\_01034] The CAN Driver shall offer a Hardware independent interface.**

75 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

*Use Case:* Same CAN Interface implementation can be used for different µCs.

The Interface between CAN Driver and CAN Interface shall be independent

The implementation of the CAN Driver is hardware dependent and statically

<span id="page-74-1"></span>**6.3.1 CAN Driver**

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* Portability

*Dependencies:* [\[SRS\\_Can\\_01001\]](#page-76-1)

–

d

c

d

c

<span id="page-75-2"></span>**[SRS\_Can\_01035] The CAN Driver shall support multiple CAN controllers of the**

*Use Case:* Devices exist on the market that incorporate several CAN controller in one

<span id="page-75-1"></span>**[SRS\_Can\_01121] CAN Interface shall be the interface layer between the under-**

Different upper layers (as described in AUTOSAR\_WP

(internal and external) may exist in one ECU.

Network Management and CAN State Manager

AUTOSAR\_WP Architecture\_SoftwareArchitecture

76 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

The CAN Interface is the single interface for all upper Layers for CAN operation.

Architecture\_SoftwareArchitecture) may access the same CAN Hardware Unit. Also more than one CAN Hardware Unit with their corresponding drivers

Users of the CAN Interface may be the PDU Router, CAN Transport Layer,

The CAN Interface is the single user of the CAN Driver and the CAN

**lying CAN Driver(s) and CAN transceiver Driver(s) and Upper Layers**

*Upstream requirements:* [RS\\_BRF\\_01000,](#page-11-14) [RS\\_BRF\\_01008,](#page-11-15) [RS\\_BRF\\_01016](#page-11-16)

The CAN Driver shall support multiple CAN controllers inside one CAN

It shall be possible Pre-Compile-Time to de-select an unused CAN Controller

**same CAN hardware unit**

d

c

d

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*Description:*

*Supporting Material:*

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

Hardware unit.

*Rationale:* Coverage of hardware capabilities

<span id="page-75-0"></span>**6.3.2 CAN Interface (Hardware Abstraction)**

Transceiver Driver.

*Rationale:* Interfaces and interaction

device.

*Dependencies:* [\[SRS\\_Can\\_01053\]](#page-23-1)

–

<span id="page-76-1"></span>**[SRS\_Can\_01001] The CAN Interface implementation and interface shall be in-**

encapsulates different mechanisms of hardware access.

*Use Case:* Encapsulate implementation details of a specific CAN controller from higher

<span id="page-76-2"></span>**[SRS\_Can\_01142] The CAN State Manager shall offer a network abstract API to**

The interface of CAN State Manager to the upper layer (ComM) shall be a

network. It shall perform following actions to control the states of the

peripherals CAN controller(s) and CAN Transceiver(s):

*Use Case:* The bus state manager controls the states of the network specific peripherals of

5

77 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

The CAN State Manager shall handle the states of peripherals assigned to a

The implementation may depend on the amount of available resources of the underlying hardware (i.e. number of CAN Controllers, Hardware Object Handles, HW cancellation allowed) but the Hardware Abstraction Layer

**dependent from underlying CAN Controller and CAN Transceiver**

*Upstream requirements:* [RS\\_BRF\\_01000,](#page-11-14) [RS\\_BRF\\_01552](#page-11-13)

*Rationale:* Portability and reusability.

*Dependencies:* [\[SRS\\_Can\\_01034\]](#page-74-2)

<span id="page-76-0"></span>**6.3.3 CAN State Manager**

–

*Upstream requirements:* [RS\\_BRF\\_01056](#page-11-17)

• Init • Start • Stop • WakeUp • Sleep

network abstract interface.

• BusOff Recovery

each network.

*Rationale:* Abstraction between Com Manager and networks

software layers.

d

c

d

*Description:*

*Supporting Material:*

**upper layer**

*Description:*

*Dependencies:* –

4

<span id="page-77-1"></span>**[SRS\_Can\_01014] The CAN State Manager shall offer a network configuration**

*Description:* The interface of the CAN State Manager to upper layers shall be independent

*Use Case:* Encapsulation of hardware dependencies within CAN Driver and Interface.

<span id="page-77-2"></span>**[SRS\_Can\_01065] The AUTOSAR CAN Transport Layer shall be based on ISO**

for on-board diagnostics (OBD) communication

Layer in automotive area.

Reuse of existing standards for AUTOSAR BSW.

5

78 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

If no requirement is explicitly added or excluded, the implementation of the AUTOSAR CAN Transport Layer shall follow the ISO 15765-2 specification for OEM enhanced (diagnostics or applicative) communication and ISO 15765-4

The ISO 15765-2 and 15765-4 specifications are the most used CAN Transport

Modules accessing the CAN State Manager don't need to be hardware specific

from the network configuration.

*Supporting Material:*

*Dependencies:* –

*Supporting Material:*

c

d

c

d

*Description:*

*Rationale:*

–

**independent interface for upper layers** *Upstream requirements:* [RS\\_BRF\\_01064](#page-11-4)

–

**15765-2 and 15765-4 specifications** *Upstream requirements:* [RS\\_BRF\\_01720](#page-13-3)

<span id="page-77-0"></span>**6.3.4 Transport Layer CAN**

*Rationale:* Layer Concept. Information hiding.

4

• Detection of errors (message loss/doubling/sequence)

The network layer described in ISO 15765-4 specification is in accordance with

Refer to the AUTOSAR CAN Transport Protocol software specification for the

The CAN Transport Layer is used by the PDU Router to transmit and receive CAN messages coming from the Diagnostic Communication Manager.

Because the PDU Router communicates through both CAN Transport and CAN Interface, their two interfaces shall be coherent (i.e. if they provide a similar primitive, for example Transmit, parameters of those primitives must be as

To process transmission the CAN Transport module uses services of the CAN

Transport protocol on CAN according to ISO 15765-2:

• Segmentation of data in transmit direction

ISO 15765-2 with some restrictions/additions.

ISO 15765-2[\[9\]](#page-83-9) and ISO 15765-4[\[10\]](#page-83-10) specifications

<span id="page-78-0"></span>**[SRS\_Can\_01111] The CAN Transport Layer shall be the interface layer between PDU Router and CAN Interface for CAN messages needing transport protocol**

*Use Case:* By using coherent API (homogeneity of service parameters and so on) the readability and maintainability of source code are improved.

AUTOSAR\_WP Architecture\_SoftwareArchitecture

79 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

• Collection of data in receive direction

• Control of data flow

appropriate version

similar as possible).

Interface *Rationale:* Interfaces and interaction

*Dependencies:* BSW01118

*Use Case:*

*Supporting Material:*

**functionalities**

*Description:*

*Supporting Material:*

c

*Status:* OBSOLETE *Use instead:* [SRS\\_Can\\_02007](#page-79-0) *Upstream requirements:* [RS\\_BRF\\_01720](#page-13-3)

c

d

*Dependencies:* –

<span id="page-79-0"></span>**[SRS\_Can\_02007] The CAN Transport Layer shall be the interface layer between PDU Router and L-SDU Router for CAN messages needing transport protocol**

primitives must be as similar as possible).

Router, which forward the calls to the CAN Interface

*Use Case:* By using coherent API (homogeneity of service parameters and so on) the readability and maintainability of source code are improved.

AUTOSAR\_WP Architecture\_SoftwareArchitecture

<span id="page-79-1"></span>**[SRS\_Can\_01112] The CAN Transport Layer interface shall be independent of its**

*Rationale:* Layered Software Architecture. Information hiding. Common interface for all

80 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

The CAN Transport Layer shall offer the PDU Router an interface that is completely independent to its internal communication configuration (N\_TA value, extended or normal addressing mode, functional or physical addressing,

The interface shall just deal with PDU identifiers and data units (N-SDU)

The CAN Transport Layer is used by the PDU Router to transmit and receive CAN messages coming from the Diagnostic Communication Manager. The PDU Router communicates through CAN Transport Layer and L-SDU Router with the CAN interface. Therefore two interfaces shall be coherent (i.e. if they provide a similar primitive, for example Transmit, parameters of those

To process transmission the CAN Transport module uses services L-SDU

**functionalities**

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Use Case:* –

c

d

d

*Status:* DRAFT

*Upstream requirements:* [RS\\_BRF\\_01720](#page-13-3)

*Rationale:* Interfaces and interaction

**internal communication configuration** *Upstream requirements:* [RS\\_BRF\\_01720](#page-13-3)

properties

applications

*Dependencies:* [\[SRS\\_Can\\_01014\]](#page-77-1)

–

etc.) and implementation.

*Dependencies:* BSW01118

<span id="page-80-0"></span>**6.3.5 CAN Bus Transceiver Driver**

**cific timing requirements internally** *Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

<span id="page-80-3"></span>**[SRS\_Can\_01110] CAN Bus Transceiver driver shall handle the transceiver spe-**

within the bus transceiver driver.

be different for such a hardware device

µC and e.g. system clock.

*Rationale:* Correct handling of used transceiver

–

<span id="page-80-2"></span>**6.3.6 CAN Driver and Interface together**

The communication between the µC and the transceiver is performed via ports or SPI or both. If ports are used, applying values in a predefined sequence and with a given timing to the ports are used to communicate and change the hardware operation modes. These sequences and timings must be handled

Small times like the 50µs for TJA1054 "reaction time of go-to-sleep command" may be implemented as a wait loop inside the driver. Disadvantages are that this time is lost for the other software and the wait time depends on the used

Large wait times (e.g. >200µs) may require an asynchronous API of the bus transceiver driver. Disadvantage is then that the complete API and usage will

E.g. toggling a port pin performs the transition from StandBy to Sleep for the TJA1054. The port value must be kept for at least 50µs to guarantee the

transceiver has detected and handled the request in hardware.

This chapter describes requirements that shall be fulfilled by the CAN Driver and CAN

81 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

<span id="page-80-1"></span>**6.3.5.1 Timing Requirements**

d

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

Interface together.

<span id="page-81-0"></span>**[SRS\_Can\_01125] The CAN stack shall ensure not to lose messages in receive**

*Description:* The CAN stack shall ensure that the HW receive buffer is read out in a time

<span id="page-81-1"></span>**[SRS\_Can\_01126] The CAN stack shall be able to produce 100% bus load**

frame that no message is lost for a bus load of 100% with a payload of 1 byte

Hint: Of course this doesn't imply that the general usage of 0 Byte messages is

The CAN stack shall be able to produce 100% bus load (except gaps resulting

Hint: Of course this doesn't imply that the general usage of 0 Byte messages is

due to not using multiplexed HW transmit buffers). This requirement intentionally uses CAN frames with 1 byte payload. They produce more overhead to process them than longer ones. 0 byte messages are seldom

82 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

It shall be possible to work with message bursts without loss of data. This requirement intentionally uses CAN frames with 1 byte payload. They produce more overhead to process them than longer ones. 0 byte messages are seldom

**direction**

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

c

d

d

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

used.

–

*Upstream requirements:* [RS\\_BRF\\_01704](#page-12-0)

used.

*Use Case:* See rationale

–

*Dependencies:* –

forbidden

*Rationale:* Service the maximum speed of the used CAN bus.

*Use Case:* See rationale

*Dependencies:* –

forbidden

<span id="page-82-0"></span>**[SRS\_Can\_01139] The CAN Interface and Driver shall offer a CAN Controller**

parameters concerning Baud Rate [\[SRS\\_Can\\_01038\]](#page-16-1).

83 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

This service shall initialize the CAN Controller specific configuration like e.g.

This service is typically used for re-initialization after e.g. BusOff, but not

This function call shall only return without error if the CAN driver's state machine is in STOPPED mode. The selection of one out of several configuration sets shall be supported by passing a parameter with the API

**specific interface for initialization**

*Rationale:* Basic functionality.

–

*Dependencies:* See description

d

*Description:*

*Supporting Material:*

c

*Use Case:* –

*Upstream requirements:* [RS\\_BRF\\_01136,](#page-11-1) [RS\\_BRF\\_01704](#page-12-0)

explicitly restricted to that case.

<span id="page-83-0"></span>**7 References**

<span id="page-83-1"></span>[1] Specification of CAN Driver

<span id="page-83-6"></span>[6] Standardization Template

<span id="page-83-2"></span>[2] Specification of CAN Interface

AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-83-3"></span>[3] Specification of CAN State Manager

<span id="page-83-4"></span>[4] Specification of CAN Transport Layer

<span id="page-83-5"></span>[5] Specification of CAN Transceiver Driver

– Part2: Network layer services

AUTOSAR\_CP\_SWS\_CANInterface

AUTOSAR\_CP\_SWS\_CANStateManager

AUTOSAR\_CP\_SWS\_CANTransportLayer

AUTOSAR\_CP\_SWS\_CANTransceiverDriver

AUTOSAR\_FO\_TPS\_StandardizationTemplate

Sensitive Applications in Bridged Local Area Networks

ments for emission-related systems (Release 2005 01-04)

<span id="page-83-8"></span><span id="page-83-7"></span>[7] ISO 11898-1:2015 – Road vehicles – Controller area network (CAN)

[8] IEEE Standard 1722-2016 - IEEE Standard for a Transport Protocol for Time-

<span id="page-83-9"></span>[9] ISO 15765-2 – Road vehicles – Diagnostics on Controller Area Networks (CAN)

<span id="page-83-10"></span>[10] ISO 15765-4 – Diagnostics on controller area network (CAN) – Part 4: Require-

84 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN

<span id="page-84-0"></span>**A Change history of AUTOSAR traceable items**

[\[SRS\\_Can\\_02004\]](#page-33-1) [\[SRS\\_Can\\_02005\]](#page-34-1) [\[SRS\\_Can\\_02006\]](#page-27-0) [\[SRS\\_Can\\_02007\]](#page-79-0)

**AUTOSAR Release R24-11**

<span id="page-84-2"></span>**A.1.1 Added Requirements in R24-11**

<span id="page-84-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-84-4"></span>**A.1.3 Deleted Requirements in R24-11**

none

[Can\\_02001\]](#page-26-0) [\[SRS\\_Can\\_02002\]](#page-64-0) [\[SRS\\_Can\\_02003\]](#page-48-0)

<span id="page-84-1"></span>**A.1 Traceable item history of this document according to**

[\[SRS\\_Can\\_01002\]](#page-33-0) [\[SRS\\_Can\\_01003\]](#page-34-0) [\[SRS\\_Can\\_01045\]](#page-21-0) [\[SRS\\_Can\\_01111\]](#page-78-0) [\[SRS\\_-](#page-26-0)

85 of 85 Document ID 1: AUTOSAR\_CP\_RS\_CAN