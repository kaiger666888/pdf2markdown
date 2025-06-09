**Layered Software Architecture**

**Document Title** Layered Software Architecture

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 53

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

**Document Change History**

Removed Pretended Networking

NV data handling enhancement

Transport Protocol, DLT rework Removed obsolete Dbg module

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Added caveats for E2E Protection Wrapper

Changed Document Status from Final to published

Adopting LIN Slave Support, LinNm removed

Incorporated draft concept for new Memory Driver and Memory Access

Layer Interaction Matrix: Allow Crypto Driver to access Memory Services

New Concepts: Key Management, 1st draft of MCAL Multicore Distribution

Incorporated new concepts for Intrusion Detection System Manager, CP Software Clusters

Incorporated new concepts for Atomic multicore safe operations, Signal-service-translation,

Incorporated new 4.3 concepts for Crypto Stack, Vehicle-2-X Communication, SOME/IP

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

**Document Change History**

Clarification of partial network support for CAN/LIN slave.

Revised presentation of J1939 and added new J1939 modules

Added new modules: "Output Compare Unit Driver" and "Time Service"

Added an overview chapter for energy management and partial networking

Added Crypto Service Manager to System Services

Corrected examples regarding DEM symbol generation

Corrected CDD access description for EcuM on slide "11123"

Clarification of term AUTOSAR-ECU on slide "94jt1"

Introduction of new error classification

New Ethernet stack extensions

Fixed minor typography issues

 Changed handling of Production Errors Fixed various typography and layout issues

Editorial changes

Editorial changes

Incorporated new 4.2 concepts for: Switch Configuration; Sender-Receiver-Serialization;

Added new energy management concepts: "Pretended Networking", "ECU Degradation"

Added a note for the R3-compatibility FlexRay Transport Layer FrArTp on slide "ki890".

build ECU-Configuration; Secure-Onboard-Communication; ASIL/QM-Protection

CAN-FD; Large-Data-COM; E2E-Extension; Global Time Synchronization; Support for Post-

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

**Document Change History**

Clarification of DBG and DLT text on slide "3edfg"

 Updates based on new wakeup/startup concepts Detailed explanation for post-build time configuration

Corrected DBG description on slide "11231"

Integration and Runtime Aspects

 Architecture Configuration

Legal disclaimer revised

Legal disclaimer revised

ICC2 figure

"Slimming" of LIN stack description

Small layout adaptations made

Document meta information extended

Added a note regarding support for System Basis Chips on slide "94juq"

The document has been newly structured. There are now 3 main parts:

 The whole content has been updated to reflect the content of the R 4.0 specifications. Topics which have bee newly introduced or heavily extended in release 4.0 have been added. E.g.,. Multi-Core Systems, Partitioning, Mode Management, Error Handling,

Reporting and Diagnostic, Debugging, Measurement and Calibration, Functional Safety etc

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1.1 AUTOSAR

2006-01-02 1.0.1 AUTOSAR

2005-05-31 1.0.0 AUTOSAR

**Document Change History**

More updates according to architectural decisions in R2.0

ICC clustering added.

Rework Of:

Error Handling

Initial release

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

Scheduling Mechanisms

Correct version released

Document contents harmonized

of the material contained in this work requires a license to such intellectual property rights.

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

**Disclaimer**

publisher.

applications.

**Disclaimer**

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in writing from the

The work has been developed for automotive applications only. It has neither been developed, nor tested for non-automotive

of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work.

*Table of contents*

page id: toc01

**1. Architecture**

2. Configuration

**1. Overview of Software Layers**

3. Content of Software Layers in Multi-Core Systems

4. Content of Software Layers in Mixed-Critical Systems

18 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

2. Content of Software Layers

5. Overview of Modules

6. Interfaces: General Rules

3. Integration and Runtime Aspects

7. Interfaces: Interaction of Layers

8. Overview of CP Software Clusters

maps the Basic Software Modules to software layers and

not meant to be complete in all respects.

The **Layered Software Architecture** describes the software architecture of AUTOSAR:

This document focuses on static views of a conceptual layered software architecture:

This document is based on specification and requirement documents of AUTOSAR.

it describes in an top-down approach the hierarchical structure of AUTOSAR software and

This document does not contain requirements and is informative only. The examples given are

it does not specify a structural software architecture (design) with detailed static and dynamic

these information are included in the specifications of the basic software modules

*Introduction*

page id: 94jt2

**Purpose and Inputs**

**Purpose of this document**

shows their relationship.

interface descriptions,

themselves.

**Inputs**

standard modules can be extended in functionality, while still being compliant,

AUTOSAR is dedicated for Automotive ECUs. Such ECUs have the following properties:

microcontrollers (typically 16 or 32 bit) with limited resources of computing power and memory (compared

NOTE: In the AUTOSAR sense an ECU means one microcontroller plus peripherals and the according

one microcontroller in arranged in a housing, then each microcontroller requires its own description of an

still, their configuration has to be considered in the automatic Basic SW configuration process!

non-standard modules can be integrated into AUTOSAR-based systems as Complex Drivers and

software/configuration. The mechanical design is not in the scope of AUTOSAR. This means that if more than

*Introduction* 

page id: 94jt1

**Scope and Extensibility**

**Application scope of AUTOSAR**

with enterprise solutions),

Real Time System and

AUTOSAR-ECU instance.

**AUTOSAR extensibility**

further layers cannot be added.

strong interaction with hardware (sensors and actuators),

program execution from internal or external flash memory.

The AUTOSAR Software Architecture is a generic approach:

connection to vehicle networks like CAN, LIN, FlexRay or Ethernet,

**Microcontroller**

**Application Layer**

**The AUTOSAR Architecture distinguishes on the highest abstraction level between three** 

**software layers: Application, Runtime Environment and Basic Software which run on a** 

**Runtime Environment (RTE)**

**Basic Software (BSW)**

*Architecture – Overview of Software Layers*

**Top view**

**Microcontroller.**

page id: 94qu9

**Microcontroller**

**Microcontroller Abstraction Layer**

**ECU Abstraction Layer**

**Services Layer**

**Application Layer**

**The AUTOSAR Basic Software is further divided in the layers: Services**, **ECU Abstraction,** 

**Runtime Environment**

**Complex Drivers**

*Architecture – Overview of Software Layers*

**Microcontroller Abstraction and Complex Drivers.**

**Coarse view**

page id: 94ju3

**Memory Drivers**

**Memory Hardware Abstraction**

**Memory Services**

**are System, Memory and Communication Services.**

**Microcontroller**

**Crypto Drivers**

**Crypto Hardware Abstraction**

**Crypto Services**

> **Wireless Communication Drivers**

> **Wireless Communication HW Abstraction**

> **Off-board Communication Services**

**Runtime Environment**

**Application Layer**

**The Basic Software Layers are further divided into functional groups. Examples of Services** 

**Complex Drivers**

**I/O Drivers**

**Communication Hardware Abstraction**

**Communication Services**

**Communication Drivers**

**I/O Hardware Abstraction**

*Architecture – Overview of Software Layers*

**Microcontroller Drivers**

**Onboard Device Abstraction**

**System Services**

**Detailed view**

page id: 94ju4

*Architecture – Overview of Software Layers*

The **Microcontroller Abstraction Layer** is the

It contains internal drivers, which are software modules with direct access to the µC and

Make higher software layers independent of µC

lowest software layer of the Basic Software.

**Co mpl ex Driv ers**

**Microcontroller**

**Microcontroller Abstraction Layer**

**ECU Abstraction Layer**

**Application Layer**

**RTE**

**Microcontroller Abstraction Layer**

internal peripherals.

Implementation: µC dependent

Upper Interface: standardized and µC

**Task**

page id: 94ju6

**Properties**

independent

*Architecture – Overview of Software Layers*

The **ECU Abstraction Layer** interfaces the

drivers of the Microcontroller Abstraction Layer. It also contains drivers for external

It offers an API for access to peripherals and devices regardless of their location (µC

Make higher software layers independent of

Implementation: µC independent, ECU hardware

Upper Interface: µC and ECU hardware

µC (port pins, type of interface)

ECU hardware layout

internal/external) and their connection to the

**Co mpl ex Driv ers**

**Microcontroller**

**Microcontroller Abstraction Layer**

**ECU Abstraction Layer ECU Abstraction Layer**

**Application Layer**

**RTE**

**ECU Abstraction Layer**

devices.

**Task**

page id: 94ju7

**Properties**

dependent

independent

**Microcontroller**

**Microcontroller Abstraction Layer**

**ECU Abstraction Layer**

**Complex**

**Drivers**

**ECU Abstraction Layer**

**Application Layer**

**RTE**

**Services Layer**

*Architecture – Overview of Software Layers*

The **Complex Drivers Layer** spans from the

functionality, e.g. drivers for devices:

with very high timing constrains or

for migration purposes etc.

hardware dependent

hardware dependent

which are not specified within AUTOSAR,

Provide the possibility to integrate special purpose

Implementation: might be application, µC and ECU

Upper Interface: might be application, µC and ECU

**Complex Drivers**

**Task**

page id: 94jwe

**Properties**

hardware to the RTE.

*Architecture – Overview of Software Layers*

The **Services Layer** is the highest layer of the Basic Software which also applies for its relevance for

signals is covered by the ECU Abstraction Layer,

**Complex**

**Drivers**

**Microcontroller**

**Microcontroller Abstraction Layer**

**ECU Abstraction Layer**

**ECU Abstraction Layer**

**Application Layer**

**RTE**

**Services Layer**

Diagnostic Services (including UDS communication, error

the application software: while access to I/O

Vehicle network communication and management

Logical and temporal program flow monitoring (Wdg

Provide basic services for applications, RTE and

Implementation: mostly µC and ECU hardware

Upper Interface: µC and ECU hardware independent

Memory services (NVRAM management)

ECU state management, mode management

the Services Layer offers:

Operating system functionality

memory and fault treatment)

basic software modules.

**Services Layer**

page id: 94ju8

services

manager)

**Properties**

independent

**Task**

**Microcontroller**

**Microcontroller Abstraction Layer**

**ECU Abstraction Layer**

**Complex**

**Drivers**

**ECU Abstraction Layer**

**Application Layer**

**AUTOSAR Runtime Environment (RTE)**

**Services Layer**

*Architecture – Overview of Software Layers*

The **RTE** is a layer providing communication services to the application software (AUTOSAR Software Components and/or AUTOSAR Sensor/Actuator

**AUTOSAR Runtime Environment (RTE)**

Above the RTE the software architecture style

and/or services via the RTE.

changes from "layered" to "component style".

The AUTOSAR Software Components communicate with other components (inter and/or intra ECU)

Make AUTOSAR Software Components independent

from the mapping to a specific ECU.

Implementation: ECU and application specific (generated individually for each ECU)

Upper Interface: completely ECU independent

components).

**Task**

page id: 94ju9

**Properties**

state management, watchdog manager) services and library functions

*Architecture – Overview of Software Layers*

The **Basic Software** can be subdivided into the following types of services:

Standardized access to sensors, actuators and ECU onboard peripherals

Standardized access to internal/external memory (non volatile memory)

Standardized access to cryptographic primitives including internal/external hardware

Standardized access to: vehicle network systems, ECU onboard communication systems and

Standardized access to: Vehicle-to-X communication, in vehicle wireless network systems,

Provision of standardizeable (operating system, timers, error memory) and ECU specific (ECU

**Introduction to types of services**

**Input/Output (I/O)**

accelerators

**Communication**

ECU internal SW

**Off-board Communication**

ECU off-board communication systems

**Memory**

page id: 94j33

**Crypto**

**System**

*Architecture – Introduction to Basic Software Module Types*

A **driver** contains the functionality to control and access an internal or an external device.

**Internal** devices are located inside the microcontroller. Examples for internal devices are:

A driver for an internal device is called **internal driver** and is located in the Microcontroller

**Driver (internal)**

page id: 94jui

Internal EEPROM

Internal ADC

Internal CAN controller

Abstraction Layer.

*Architecture – Introduction to Basic Software Module Types*

**External** devices are located on the ECU hardware outside the microcontroller. Examples for

A driver for an external device is called **external driver** and is located in the ECU Abstraction Layer. It accesses the external device via drivers of the Microcontroller Abstraction Layer.

The drivers for memory mapped external devices (e.g. external flash memory) may access the

microcontroller directly. Those external drivers are located in the Microcontroller Abstraction

This way also components integrated in System Basis Chips (SBCs) like transceivers and

Example: a driver for an external EEPROM with SPI interface accesses the external

**Driver (external)**

page id: 94juq

external devices are:

watchdogs are supported by AUTOSAR.

EEPROM via the handler/driver for the SPI bus.

Layer because they are microcontroller dependent.

External EEPROM

External watchdog

External flash

**Exception:**

*Architecture – Introduction to Basic Software Module Types*

hardware realization of the different devices.

The interface does not change the content of the data.

In general, interfaces are located in the **ECU Abstraction Layer.**

independent of the hardware realization (on chip, off chip).

An **Interface (interface module)** contains the functionality to abstract from modules which are

hardware realization of a specific device. It provides a generic API to access a specific type of

device independent on the number of existing devices of that type and independent on the

Example: an interface for a CAN communication system provides a generic API to access CAN

communication networks independent on the number of CAN Controllers within an ECU and

architecturally placed below them. E.g., an interface module which abstracts from the

**Interface**

page id: 94jwx

*Architecture – Introduction to Basic Software Module Types*

The handler does not change the content of the data.

A **handler** is a specific interface which controls the concurrent, multiple and asynchronous

access of one or multiple clients to one or more drivers. I.e. it performs buffering, queuing,

Handler functionality is often incorporated in the driver or interface (e.g. SPIHandlerDriver, ADC

**Handler**

page id: 94jww

Driver).

arbitration, multiplexing.

data storage, data checking, provision of default values etc.

*Architecture – Introduction to Basic Software Module Types*

In general, managers are located in the **Services Layer**

handler functionality is not enough to abstract from multiple clients.

A **manager** offers specific services for multiple clients. It is needed in all cases where pure

Besides handler functionality, a manager can evaluate and change or adapt the content of the

Example: The NVRAM manager manages the concurrent access to internal and/or external

memory devices like flash and EEPROM memory. It also performs distributed and reliable

**Manager**

page id: 94j22

data.

**AUTOSAR Libraries**

 Extended functions (e.g. 64bits calculation, filtering, etc.)

Bit handling,

E2E communication,

**Basic Software**

**ECU Hardware**

CRC calculation,

Atomic multicore safe operations

**Runtime Environment (RTE)**

**Application Layer**

*Architecture – Overview of Software Layers*

**Libraries** are a collection of functions for

can be called by BSW modules (that

run in the context of the caller in the

same protection environment

including the RTE), SW-Cs, libraries

**Introduction to Libraries**

related purposes

or integration code

can only call libraries

do not have internal states

**The following libraries are** 

Fixed point mathematical,

Floating point mathematical,

 Interpolation for fixed point data, Interpolation for floating point data,

do not require any initialization

**specified within AUTOSAR:**

are synchronous, i.e. they do not have

are re-entrant

wait points

Libraries:

page id: 99j22

*Table of contents*

page id: toc01

**1. Architecture**

2. Configuration

1. Overview of Software Layers

**2. Content of Software Layers**

5. Overview of Modules

6. Interfaces: General Rules

3. Integration and Runtime Aspects

7. Interfaces: Interaction of Layers

8. Overview of CP Software Clusters

3. Content of Software Layers in Multi-Core Systems

4. Content of Software Layers in Mixed-Critical Systems

36 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

EEPROM

internal EEPROM Driver

FLASH

internal Flash Driver

*Architecture – Content of Software Layers*

Functions with direct µC access (e.g. Core test)

**Microcontroller** 

The **µC Abstraction Layer** consists of the following module groups:

Drivers for analog and digital I/O (e.g. ADC, PWM, DIO)

RAM Test

Flash Test

**Crypto Drivers** Drivers for on-chip crypto devices like SHE or HSM

Microcontroller Drivers Memory Drivers Communication Drivers

Crypto Drivers

Crypto Driver

SHE/HSM

Drivers for internal peripherals (e.g. Watchdog, General Purpose Timer)

Drivers for ECU onboard (e.g. SPI) and vehicle communication (e.g. CAN).

Drivers for on-chip memory devices (e.g. internal Flash, internal EEPROM) and memory mapped external memory devices

CCU

ICU Driver

PWM Driver

PWM

OCU Driver

Wireless Comm. Drivers

Wireless Ethernet Driver

OCU

ADC

ADC Driver

DIO Driver

DIO

PORT Driver

**Microcontroller (µC)**

RTE Application Layer

> Software module

Group of Software modules of similar type

internal peripheral device

I/O Drivers

**Wireless Communication Drivers**: Drivers for wireless network systems (in-vehicle or off-board communication)

LIN Driver

SPI Handler Driver

SPI

SCI

CAN Driver

FlexRay Driver Ethernet Driver

LIN or

CAN

**Microcontroller Abstraction Layer**

**Microcontroller Drivers**

**Communication Drivers**

(e.g. external Flash)

**Memory Drivers**

**I/O Drivers:** 

page id: oiu42

WDT

Watchdog Driver

MCU Driver

MCU

Power &

Clock Unit

Core Test

GPT

GPT Driver

OSI-Layer: Part of Data Link Layer

**Example:**

Onboard Device Abstraction

External Watchdog Driver **Microcontroller (µC)**

Driver for ext. ADC ASIC

Communication Drivers

I/O Hardware Abstraction

Driver for ext. I/O ASIC

COM HW Abstr.

RTE

Application Layer

Memory HW Abstr.

Onboard Dev. Abstr.

Memory Hardware Abstraction

> External EEPROM Driver

**µC** SPI

Communication Drivers

SPIHandlerDriver

*Architecture – Content of Software Layers*

The **SPIHandlerDriver** allows concurrent

busses.

page id: swr42

in DIO Driver.

access of several clients to one or more SPI

To abstract all features of a SPI microcontroller pins dedicated to Chip Select, those shall

directly be handled by the SPIHandlerDriver. That means those pins shall not be available

**Microcontroller Abstraction Layer: SPIHandlerDriver**

Complex Drivers

**Microcontroller (µC)**

RTE Application Layer

Incremental Position Detection

**µC**

e.g. PCP

e.g. CCU

Complex Driver XY

**Example:**

e.g. TPU

Electric Valve Control

Injection Control

Complex Drivers

*Architecture – Content of Software Layers*

A **Complex Driver** is a module which implements nonstandardized functionality within the basic software

evaluation and actuator control with direct access to the µC using specific interrupts and/or complex

Fulfill the special functional and timing requirements for handling complex sensors and actuators

Implementation: highly µC, ECU and application

Upper Interface to SW-Cs: specified and implemented according to AUTOSAR (AUTOSAR interface) Lower interface: restricted access to Standardized

**An example is to** implement complex sensor

µC peripherals (like PCP, TPU), e.g.

**Complex Drivers**

stack.

page id: 21112

**Task**:

**Properties**:

dependent

Interfaces

Injection control

Electric valve control

Incremental position detection

**Example:**

COM Drivers

Driver for ext. ADC ASIC

SPIHandler

SPI

Driver

**Microcontroller (µC)**

I/O Hardware Abstraction I/O Signal Interface

**µC**

Driver for ext. I/O ASIC

I/O Drivers

ADC Driver

ADC

DIO Driver

DIO

Communication Drivers

I/O Drivers

I/O HW Abstraction

RTE

Application Layer

*Architecture – Content of Software Layers* **ECU Abstraction***: I/O Hardware Abstraction*

The **I/O Hardware Abstraction** is a group of modules which abstracts from the *location* of peripheral I/O

The different I/O devices might be accessed via an I/O

Represent I/O signals as they are connected to the

Implementation: µC independent, ECU hardware

dependent on signal type specified and

Upper Interface: µC and ECU hardware independent,

implemented according to AUTOSAR (AUTOSAR

ECU hardware (e.g. current, voltage, frequency). Hide ECU hardware and layout properties from higher

devices (on-chip or on-board) and the *ECU hardware layout* (e.g. µC pin connections and

signal level inversions). The I/O Hardware Abstraction does not abstract from the

sensors/actuators!

signal interface.

software layers.

**Task**:

page id: ddeaq

**Properties**:

dependent

interface)

*Architecture – Content of Software Layers*

The **Communication Hardware Abstraction** is a group of modules which abstracts from the

required (e.g. for LIN, CAN, FlexRay).

with 4 CAN controllers. The CAN-ASIC is connected to the microcontroller via SPI.

The communication drivers are accessed via bus

Provide equal mechanisms to access a bus channel regardless of it's location (on-chip / on-board)

Implementation: µC independent, ECU hardware dependent and external device dependent

Upper Interface: bus dependent, µC and ECU

hardware independent

specific interfaces (e.g. CAN Interface).

**Task**:

page id: zzttz

**Properties**:

*location* of communication controllers and the *ECU hardware layout*. For all communication systems a *specific* Communication Hardware Abstraction is

Example: An ECU has a microcontroller with 2 internal CAN channels and an additional on-board ASIC

**ECU Abstraction***: Communication Hardware Abstraction*

**Example:**

I/O Drivers

CAN Transceiver Driver

> DIO Driver

> > DIO

**Microcontroller (µC)**

Communication Hardware Abstraction

CAN Interface

**µC** 

Driver for ext. CAN ASIC

Communication Drivers

SPI

SPIHandler

Driver

Communication Drivers

I/O Drivers

CAN

CAN Driver

COM HW Abstr.

RTE

Application Layer

*Architecture – Content of Software Layers*

The **Memory Hardware Abstraction** is a group of modules which abstracts from the *location* of peripheral memory devices (on-chip or on-board)

Example: on-chip EEPROM and external EEPROM devices are accessible via the same

The memory drivers are accessed via memory specific abstraction/emulation modules (e.g. EEPROM

**Example:**

COM Drivers

External EEPROM Driver

EEPROM Abstraction

Driver

SPIHandler

SPI

**µC** 

**Microcontroller (µC)**

Memory Hardware Abstraction

Memory Abstraction Interface

Memory Drivers

External Flash Driver

Flash EEPROM Emulation

Internal

Flash Driver

Flash

EEPROM

Driver

EEPROM

Communication Drivers

RTE

Application Layer

Memory Drivers

Memory HW Abstr.

By emulating an EEPROM abstraction on top of Flash hardware units a common access via Memory Abstraction Interface to both types of hardware is

Provide equal mechanisms to access internal (on-chip)

memory devices and type of memory hardware

Implementation: µC independent, external device

Upper Interface: µC, ECU hardware and memory

**Scope: Memory Hardware Abstraction**

and the *ECU hardware layout*.

mechanism.

Abstraction).

and external (on-board)

(EEPROM, Flash).

device independent

enabled.

**Properties**:

dependent

**Task**:

page id: wwwaa

*Architecture – Content of Software Layers*

The **Memory Hardware Abstraction** is a group of modules which abstracts from the *location* of peripheral memory devices (on-chip or on-board)

Example: on-chip EEPROM and external EEPROM devices are accessible via the same

The memory drivers are accessed via memory specific abstraction/emulation modules (e.g. EEPROM

**Example:**

COM Drivers

External Memory Driver

EEPROM Abstraction

SPIHandler

SPI

Driver

**µC** 

**Microcontroller (µC)**

Memory Hardware Abstraction

Memory Abstraction Interface

Memory Access

Driver

1

Memory

EEPROM

Memory Drivers

Driver Memory

2

Flash

Flash EEPROM Emulation

Communication Drivers

RTE

Application Layer

Memory Drivers

Memory HW Abstr.

By emulating an EEPROM abstraction on top of Flash hardware units a common access via Memory Abstraction Interface to both types of hardware is

Provide equal mechanisms to access internal (on-chip)

memory devices and type of memory hardware

Implementation: µC independent, external device

Upper Interface: µC, ECU hardware and memory

and the *ECU hardware layout*.

mechanism.

Abstraction).

and external (on-board)

(EEPROM, Flash).

device independent

enabled.

**Properties**:

dependent

**Task**:

page id: wwwad

**Scope: Memory Hardware Abstraction {DRAFT}**

**Example:**

COM Drivers

External Watchdog Driver

SPIHandler

Driver

SPI

Microcontroller Drivers

Onboard Dev. Abstr.

**Microcontroller (µC)**

Onboard Device Abstraction

Watchdog Interface

Microcontroller Drivers

watchdog

Wdg

driver internal

**µC**

Communication Drivers

RTE

Application Layer

*Architecture – Content of Software Layers*

The **Onboard Device Abstraction** contains drivers for ECU onboard devices which

internal or external watchdogs. Those

Abstract from ECU specific onboard devices.

Implementation: µC independent, external

Upper Interface: µC independent, partly ECU

cannot be seen as sensors or actuators like

drivers access the ECU onboard devices via

**Onboard Device Abstraction**

the µC Abstraction Layer.

**Task**:

page id: xxdxx

**Properties**:

device dependent

hardware dependent

**Example:**

Crypto Drivers

Driver

Crypto

HSM

SHE

Driver Crypto

**µC** 

Crypto Hardware Abstraction

Communication Drivers

**Microcontroller (µC)**

RTE

Application Layer

Cryptor Drivers

Crypto HW Abstr.

Crypto Services

Crypto Interface

External Crypto Driver

Crypto Driver (SW-based)

Communication Drivers

SPIHandlerDriver

SPI

*Architecture – Content of Software Layers*

The **Crypto Hardware Abstraction** is a group of modules which abstracts from the *location* of cryptographic primitives (internal- or external

Example: AES primitive is realized in SHE or provided

Provide equal mechanisms to access internal (on-chip)

Upper Interface: µC, ECU hardware and crypto device

**Scope: Crypto Hardware Abstraction**

hardware or software-based).

as software library

cryptographic devices.

Implementation: µC independent

and software

independent

**Properties**:

**Task**:

page id: wchaa

**Example:**

Key Manager

**Microcontroller (µC)**

Crypto Services

Crypto Service Manager

Intrusion Detection System Manager

RTE

Application Layer

Crypto Drivers

Crypto HW Abstr.

Crypto Services

*Architecture – Content of Software Layers*

the Crypto Service Manager is responsible for the

the Key Manager interacts with the key provisioning

manages the storage and verification of certificate

responsible for handling security events reported

Provide cryptographic primitives, IDS services and key

Abstract from hardware devices and properties.

Implementation: µC and ECU hardware independent,

Upper Interface: µC and ECU hardware independent

specified and implemented according to AUTOSAR

storage to the application in a uniform way.

master (either in NVM or Crypto Driver) and

The Intrusion Detection System Manager is

The **Crypto Services** consist of three modules

management of cryptographic jobs

**Services: Crypto Services**

by BSW modules or SW-C

chains

**Task**:

page id: 9csff

**Properties**:

highly configurable

(AUTOSAR interface)

**Example:**

SOME/IP

Transformer

E2E Transformer

Com Based

Transformer

**Microcontroller (µC)**

Communication Services

AUTOSAR

COM

Large Data

COM

IPDU Multiplexer

Communication

Secure Onboard

*<Bus specific>* Transport Protocol

Diagnostic

Diagnostic Log

and Trace

Com. Manager

PDU Router

*<Bus specific>* NM

Bus specific modules

*<Bus specific>* State Manager

Generic NM Interface

RTE

Application Layer

Communication Services

*Architecture – Content of Software Layers*

modules for vehicle network communication (CAN, LIN, FlexRay and Ethernet). They interface with the communication drivers via the communication

Provide a uniform interface to the vehicle network for

Provide uniform services for network management Provide uniform interface to the vehicle network for

Hide protocol and message properties from the

Implementation: µC and ECU HW independent, partly

The communication services will be detailed for each relevant vehicle network system on the following

Upper Interface: µC, ECU hardware and bus type

**Communication Services – General**

The **Communication Services** are a group of

hardware abstraction.

diagnostic communication

dependent on bus type

communication.

application.

independent

pages.

**Properties**:

**Task**:

page id: yyxyy

CAN Driver

CAN NM

Generic NM Interface

Communication Drivers

CAN State Manager

The **CAN Communication Services** are a group of

Provide a uniform interface to the CAN network.

The **CAN Communication Stack** supports:

Classic CAN communication (CAN 2.0)

Hide protocol and message properties from the

CAN FD communication, if supported by hardware

communication system CAN.

**Task**:

application.

modules for vehicle network communication with the

**Microcontroller (µC)**

Communication Drivers

I/O Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

*Architecture – Content of Software Layers*

Communication Services

Diagnostic Log

and Trace

Communication Hardware Abstraction

CAN Interface

Driver for ext. CAN ASIC

CAN Transport Protocol

Diagnostic

Com. Manager

AUTOSAR

COM

Large Data

COM

PDU Router

SPIHandler Driver

**µC** SPI CAN

External CAN Controller

**Communication Stack – CAN**

**Example:**

page id: ppopp

I/O Drivers

DIO Driver

CAN Transceiver Driver

IPDU Multiplexer

Communication

Secure Onboard

*Architecture – Content of Software Layers*

Implementation: µC and ECU HW independent, partly

AUTOSAR COM, Generic NM (Network Management)

Generic NM Interface contains only a dispatcher. No

 CAN NM is specific for CAN networks and will be instantiated per CAN vehicle network system.

same for all vehicle network systems and exist as one

Interface and Diagnostic Communication Manager are the

**Microcontroller (µC)**

Communication Drivers

I/O Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

further functionality is included. In case of gateway ECUs it

same or different types) to synchronously wake them up or

can also include the NM coordinator functionality which allows to synchronize multiple different networks (of the

 The communication system specific Can State Manager handles the communication system dependent Start-up

and Shutdown features. Furthermore it controls the

different options of COM to send PDUs and to monitor

**Communication Stack – CAN**

dependent on CAN.

instance per ECU.

shut them down.

signal timeouts.

**Properties**:

page id: bbnnh

Communication Drivers

CAN State Manager

CAN Driver

CAN NM

TTCAN

TTCAN

Generic NM Interface

The **TTCAN Communication Services** are the

**Task**:

application.

**Please Note**:

optional extensions of the plain CAN Interface and CAN Driver module for vehicle network communi-

**Microcontroller (µC)**

Communication Drivers

I/O Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

cation with the communication system TTCAN.

 Provide a uniform interface to the TTCAN network. Hide protocol and message properties from the

The CAN Interface with TTCAN can serve both a

plain CAN Driver and a CAN Driver TTCAN.

*Architecture – Content of Software Layers* **Communication Stack Extension – TTCAN**

Communication Services

Diagnostic Log

and Trace

Communication Hardware Abstraction

CAN Transport Protocol

Diagnostic

Com. Manager

AUTOSAR

COM

Large Data

COM

PDU Router

CAN Interface

Driver for ext. CAN ASIC

SPIHandler Driver

**µC** SPI TTCAN

External TTCAN Controller

**Example:**

page id: qwwwe

I/O Drivers

IPDU Multiplexer

Communication

Secure Onboard

DIO Driver

CAN Transceiver Driver

*Architecture – Content of Software Layers* **Communication Stack Extension – TTCAN**

TTCAN is an absolute superset to CAN, i.e. a CAN stack

**Microcontroller (µC)**

Communication Drivers

I/O Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

The properties of the communication stack CAN are also

which supports TTCAN can serve both a CAN and a

CanIf and CanDrv are the only modules which need

extensions to serve TTCAN communication.

true for CAN with TTCAN functionality.

**Properties**:

page id: ggghh

TTCAN bus.

CAN Driver

J1939 NM

CAN

State Manager

J1939

Request Manager

Generic NM Interface

Communication Drivers

The **J1939 Communication Services** extend the plain CAN

Provide the protocol services required by J1939. Hide

heavy duty vehicles.

on standard CAN bus

J1939 driven CAN bus

not required.

**Please Note**:

**Task**:

communication stack for vehicle network communication in

**Microcontroller (µC)**

Communication Drivers

I/O Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

protocol and message properties from the application where

There are two transport protocol modules in the CAN stack

(CanTp and J1939Tp) which can be used alternatively or in parallel on different channels:. They are used as follows:

CanTp: ISO Diagnostics (DCM), large PDU transport

J1939Tp: J1939 Diagnostics, large PDU transport on

*Architecture – Content of Software Layers* **Communication Stack Extension – J1939**

J1939 Diagnostic Com. Manager

Communication Services

Diagnostic Log

and Trace

Communication Hardware Abstraction

J1939 Transport Protocol

CAN Interface

Driver for ext. CAN ASIC

CAN Transport Protocol

PDU Router

Diagnostic

Com. Manager

AUTOSAR

COM

Large Data

COM

SPIHandler Driver

**µC** SPI CAN

External CAN Controller

**Example:**

Communication

Secure Onboard

IPDU Multiplexer

page id: ppjfb

I/O Drivers

DIO Driver

CAN Transceiver Driver

*Architecture – Content of Software Layers* **Communication Stack Extension – J1939**

Implementation: µC and ECU HW independent, based on

Interface and Diagnostic Communication Manager are the

**Microcontroller (µC)**

Communication Drivers

I/O Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

AUTOSAR COM, Generic NM (Network Management)

same for all vehicle network systems and exist as one

Supports dynamic frame identifiers that are not known at

addresses to each ECU but does not support

Provides J1939 diagnostics and request handling.

J1939 network management handles assignment of unique

sleep/wakeup handling and related concepts like partial

**Properties**:

page id: bbjfb

CAN.

instance per ECU.

configuration time.

networking.

**Task:**

**Properties:**

The **LIN Communication Services** are a group of modules for vehicle network communication with the communication system LIN.

message properties from the application.

An ISO 17987 compliant communication stack with

schedule tables (for LIN master nodes)

Transport protocol, used for diagnostics

The **LIN Communication Services** contain:

A WakeUp and Sleep Interface

An underlying LIN Driver:

hardware

Provide a uniform interface to the LIN network. Hide protocol and

**Microcontroller (µC)**

Communication Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

Schedule table manager to handle requests to switch to other

 Implementing LIN protocol and accessing the specific hardware Supporting both simple UART and complex frame based LIN

Communication handling of different LIN frame types

*Architecture – Content of Software Layers*

LIN State Manager

Generic NM Interface

**Communication Stack – LIN**

Communication Hardware Abstraction

Communication Services

Communication Drivers

Driver for ext. LIN ASIC

LIN Interface

LIN Driver

**µC** SCI

PDU Router

Diagnostic

Com. Manager

**Example:**

page id: 87z66

AUTOSAR COM

LIN Transceiver Driver

*Architecture – Content of Software Layers*

**Note: Integration of LIN into AUTOSAR:**

LIN Interface controls the WakeUp/Sleep API

The communication system specific LIN State

dependent Start-up and Shutdown features. Furthermore it controls the communication

mode requests from the Communication

controls the I-PDU groups by interfacing

When sending a LIN frame, the LIN Interface

requests the data for the frame (I-PDU) from

the PDU Router at the point in time when it requires the data (i.e. right before sending

Manager. The LIN State Manager also

Manager handles the communication

and allows the slaves to keep the bus awake

**Microcontroller (µC)**

Communication Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

**Communication Stack – LIN**

(decentralized approach).

COM.

page id: 66766

the LIN frame).

**Data lines**

**Control/status lines**

Driver for internal FlexRay Controller

Communication Drivers

FlexRay State Manager

FlexRay NM

Generic NM Interface

The **FlexRay Communication Services** are a group

 Provide a uniform interface to the FlexRay network. Hide protocol and message properties from the

 There are two transport protocol modules in the FlexRay stack which can be used alternatively

FrTp: FlexRay ISO Transport Layer

 FrArTp: FlexRay AUTOSAR Transport Layer, provides bus compatibility to AUTOSAR R3.x

the communication system FlexRay.

**Task**:

application.

**Please Note**:

of modules for vehicle network communication with

**Microcontroller (µC)**

Communication Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

*Architecture – Content of Software Layers*

Diagnostic Log

and Trace

**Communication Stack – FlexRay**

Diagnostic

Com. Manager

AUTOSAR

COM

Large Data

COM

Communication Services

Communication Hardware Abstraction

FlexRay Interface

Driver for external FlexRay Controller

**Host µC** Internal FlexRay Controller

DIO Driver SPIHandlerDriver

External FlexRay Transceiver (e.g. TJA 1080)

FlexRay Transport Protocol

PDU Router

**Example:**

IPDU Multiplexer

Communication

Secure Onboard

page id: ki890

I/O Drivers

Driver for FlexRay Transceiver

External FlexRay Controller (e.g. MFR 4200)

*Architecture – Content of Software Layers*

Implementation: µC and ECU HW independent,

Diagnostic Communication Manager are the same for all vehicle network systems and exist as one

**Microcontroller (µC)**

Communication Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

 Generic NM Interface contains only a dispatcher. No further functionality is included. In case of

synchronously wake them up or shut them down.

 FlexRay NM is specific for FlexRay networks and is instantiated per FlexRay vehicle network system.

 The communication system specific FlexRay State Manager handles the communication system dependent Start-up and Shutdown features.

to send PDUs and to monitor signal timeouts.

Furthermore it controls the different options of COM

AUTOSAR COM, Generic NM Interface and

gateway ECUs, it is replaced by the NM Coordinator which in addition provides the functionality to synchronize multiple different networks (of the same or different types) to

**Communication Stack – FlexRay**

partly dependent on FlexRay.

instance per ECU.

**Properties**:

page id: 42432

Communication Drivers

UDP NM

Generic NM Interface

Ethernet Driver

Ethernet State Manager

The **TCP/IP Communication Services** are a

**Microcontroller (µC)**

Communication Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

communication with the communication

Provide a uniform interface to the TCP/IP

network. Hide protocol and message

properties from the application.

group of modules for vehicle network

system TCP/IP.

**Task**:

*Architecture – Content of Software Layers*

Communication Services

Diagnostic Log

and Trace

Communication Hardware Abstraction

Ethernet Interface

Ethernet Switch Driver

PDU Router

Handler / Driver

**µC** MII Ethernet

External Ethernet Controller

TCP/IP Communication Services Socket Adaptor

**Communication Stack – TCP/IP**

Diagnostic

Com. Manager

AUTOSAR

COM

Large Data

COM

page id: 44566

**Example:**

IPDU Multiplexer

Communication

Secure Onboard

I/O Drivers

Ethernet Transceiver Driver

DIO Driver

*Architecture – Content of Software Layers*

The TcpIp module implements the main

and provides dynamic, socket based

The Socket Adaptor module (SoAd) is the

sole upper layer module of the TcpIp

protocols of the TCP/IP protocol family

(TCP, UDP, IPv4, IPv6, ARP, ICMP, DHCP)

**Microcontroller (µC)**

Communication Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

**Communication Stack – TCP/IP**

communication via Ethernet.

**Properties**:

page id: qqeet

module.

*Architecture – Content of Software Layers*

**General communication stack properties**:

PDU based Gateway is part of PDU router.

contents but same IDs on the bus).

IPDU multiplexing provides the possibility to add

to be transmitted in one (bus specific) frame.

For refinement of GW architecture please refer to

Upper Interface: µC, ECU hardware and network type

A signal gateway is part of AUTOSAR COM to route

information to enable the multiplexing of I-PDUs (different

**Microcontroller (µC)**

Communication Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

Multi I-PDU to container mapping provides the possibility to

combine several I-PDUs into one larger (container-)I-PDU

**Communication Stack – General**

signals.

page id: bbnnq

independent.

"Example Communication"

Wireless Communication Drivers

V2X Geo Networking

V2X Basic Transport Protocol

V2X Facilities

Handler / Driver Wireless Ethernet Driver

The **Off-board Communication Services** are

Wireless Comm.Drivers

Wireless Comm. HwA

Off-board Comm. Services

**Microcontroller (µC)**

RTE

Application Layer

COM HW Abstr.

> I/O Drivers

 Facilities: implement the functionality for reception and transmission of standardized V2X messages, build the

geographic areas, the respective Ethernet frames have

(like dynamic congestion control, security, position and

a group of modules for Vehicle-to-X communication via an ad-hoc wireless

Geo-Networking = Layer 3 (Addressing based on

V2X Management: manages cross-layer functionality

Provide a uniform interface to the Wireless

message properties from the application.

Ethernet network. Hide protocol and

interface for vehicle specific SW-Cs

Basic Transport Protocol = Layer 4

their own Ether-Type)

network.

time)

**Task**:

*Architecture – Content of Software Layers*

Off-board Communication Services

V2X Management

[Wireless / Wired] Communication Hardware Abstraction

Ethernet Interface

Wireless Ethernet Transceiver Driver

**µC** SPI Wireless Ethernet

External Wireless Ethernet Controller

page id: 4wcs6

**Example:**

I/O Drivers

DIO Driver

**Off-board Communication Stack – Vehicle-2-X**

**Example:**

**Microcontroller (µC)**

Memory Services

NVRAM Manager

RTE

Application Layer

Memory Services

*Architecture – Content of Software Layers*

The **Memory Services** consist of one module, the NVRAM Manager. It is responsible for

(read/write from different memory drivers).

application in a uniform way. Abstract from memory locations and properties. Provide

management like saving, loading, checksum

protection and verification, reliable storage

the management of non volatile data

**Task**: Provide non volatile data to the

mechanisms for non volatile data

Implementation: µC and ECU hardware

Upper Interface: µC and ECU hardware

independent specified and implemented

independent, highly configurable

according to AUTOSAR

(AUTOSAR interface)

etc.

page id: 9ddff

**Properties**:

**Services: Memory Services**

*Architecture – Content of Software Layers*

The **System Services** are a group of modules

of all layers. Examples are Real Time

services) and Error Manager.

µC capabilities (like Time Service),

Some of these services are:

(like ECU State Manager) or

hardware and µC independent.

basic software modules.

application specific

independent

**Task**:

page id: qwehg

**Properties**:

Operating System (which includes timer

µC dependent (like OS), and may support special

partly ECU hardware and application dependent

Provide basic services for application and

Implementation: partly µC, ECU hardware and

Upper Interface: µC and ECU hardware

and functions which can be used by modules

**Example:**

AUTOSAR OS

System Services

Function Inhibition

Default Error Tracer

(Det)

Manager (FiM)

Manager (Dem)

Diagnostic Event

ECU State Manager

(EcuM)

**Microcontroller (µC)**

Watchdog Manager

Communication

Basic Software Mode

Manager (BswM)

Manager (ComM)

(WdgM)

Time Service

(Tm)

System Services

Synchronized Time-

base Manager (StbM)

RTE

Application Layer

**Services: System Services**

**Communication Drivers**

 All detected development errors in the Basic Software are reported to **Default Error Tracer**. The **Diagnostic Communication Manager** provides a common API for diagnostic services

**Communication Hardware Abstraction**

**Communication Services**

Diagnostic Communication Manager Diagnostic Log and Trace XCP

**Microcontroller**

**Microcontroller Drivers**

Watchdog Driver

Watchdog Interface

**Onboard Device Abstraction**

Function Inhibition Manager

Default Error Tracer Diagnostic Event Manager

Watchdog Manager

There are dedicated modules for different aspects

**Microcontroller (µC)**

RTE

Application Layer

Communication Services

 The **Diagnostic Event Manager** is responsible for processing and storing diagnostic events (errors) and associated FreezeFrame data.

supports logging and tracing of applications. It

collects user defined log messages and converts

of error handling in AUTOSAR. E.g.:

Microcontroller Drivers

Onboard Dev. Abstr.

System Services

The module **Diagnostic Log and Trace**

them into a standardized format.

*Architecture – Content of Software Layers* **Error Handling, Reporting and Diagnostic**

**AUTOSAR Runtime Environment (RTE)**

**Application Layer**

page id: 3edfg

**System Services**

etc.

*Architecture – Content of Software Layers*

The **Sensor/Actuator AUTOSAR Software** 

to the AUTOSAR Basic Software, it is

the RTE for integration reasons

relocatability is restricted.

**Task**:

page id: xsji8

**Properties**:

**Component** is a specific type of AUTOSAR Software Component for sensor evaluation and actuator control. Though not belonging

described here due to its strong relationship to local signals. It has been decided to locate the Sensor/Actuator SW Components above

(standardized interface implementation and

physical properties of hardware sensors and actuators, which are connected to an ECU.

Implementation: µC and ECU HW independent,

interface description). Because of their strong interaction with raw local signals,

Provide an abstraction from the specific

sensor and actuator dependent

**Application Layer: Sensor/Actuator Software Components**

**Example:**

**Microcontroller (µC)**

**Application Layer**

**RTE**

**Basic Software**

• I/O HW Abstraction (access to I/O signals) • Memory Services (access to calibration data) • System Services (access to Error Manager)

**Sensor Software Component**

**Actuator Software Component**

Interfaces to (e.g.)

RTE Application Layer *Table of contents*

page id: toc01

**1. Architecture**

2. Configuration

1. Overview of Software Layers

**3. Content of Software Layers in Multi-Core Systems**

4. Content of Software Layers in Mixed-Critical Systems

66 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

2. Content of Software Layers

5. Overview of Modules

6. Interfaces: General Rules

3. Integration and Runtime Aspects

7. Interfaces: Interaction of Layers

8. Overview of CP Software Clusters

ECU

**Application Layer**

**RTE**

Operating System

ECU State Manager

BSW Mode Manager

> Microcontroller Drivers (e.g. MCU, Core test, GPT)

**Microcontroller (µC)**

Complex Drivers

I/O Drivers (e.g. Master or direct access for DIO)

I/O HW Abstraction

partition 0: partition 1:

Communication Services (Satellite)

COM HW Abstraction (e.g. CAN, FR)

Communication Drivers (e.g. CAN, FR)

Memory Drivers (e.g. RAM test)

Complex Drivers

I/O Drivers (e.g. Satellite or direct access for DIO)

I/O HW Abstraction

core 0: core 1:

**Example of a Layered Software Architecture for Multi-Core Microcontroller** 

*Architecture – Content of Software Layers*

page id: w111b

**Example: an ECU with a two core microcontroller**

Microcontroller Drivers (e.g. MCU, Core test, GPT)

Onboard Dev. Abstraction

System Services

Memory Drivers (e.g. Flash, RAM test, EEPROM)

Memory HW Abstraction

Memory Services

67 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Communication Drivers (e.g. ETH)

COM HW Abstraction (e.g. ETH)

Communication Services (Master)

ECU

**RTE**

**Application Layer**

partition 0: partition 1:

Communication Services

(Satellite) I/O HW

Abstraction

I/O Driver PWM Master

I/O Driver DIO

core 0: core 1:

Communication Drivers

I/O Driver DIO

I/O HW Abstraction

> I/O Driver PWM Satellite

Communication Services (Master)

COM HW Abstraction

68 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

on the origin of the call. **Microcontroller (µC)**

*Architecture – Content of Software Layers* **Detailed View of Distributed BSW Modules** 

BSW modules can be distributed across

share the same code.

of I/O stack in the figure.

satellites.

As an alternative, they can use core-

several partitions and cores. All partitions

Modules can either be completely identical on

dependent branching to realize different

a call to the master from the according

 The arrows indicate which components are involved in the handling of a service call,

behavior. Com service and PWM driver use

master-satellite communication for processing

The communication between master and

depending on the approach to distribution and

satellite is not standardized. For example, it can be based on functions provided by the BSW scheduler or on shared memory.

each partition, as shown for the DIO driver out

page id: w111e

**Example: an ECU with a two core microcontroller**

*Architecture – Content of Software Layers*

69

page id: w111f

OS

all these partitions are trusted

Other BSW modules

One EcuM per core (each in a trusted partition)

Master EcuM starts all Satellite EcuMs

EcuM

**Overview of BSW Modules, OS, BswM and EcuM on Multiple Partitions**

Basic Software Mode Manager (BswM) in every partition that runs BSW modules

Other BSW modules

EcuM on that core that gets started via the boot-loader is the master EcuM

ECU

core 0: core 1:

**Application Layer**

**RTE**

BswM BswM BswM BswM

partition 0: partition 1: partition 2: partition 3: partition 4:

OS

Other BSW modules

Other BSW modules

Other BSW modules

EcuM

BswM

**Microcontroller (µC)**

Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

System Services

…

Diagnostic Event

Manager

Function Inhibition Manager

Default Error Tracer

 The IOC, as shown in the figure, provides communication services which can be accessed by clients which need to communicate across OS-Application boundaries on

BSW modules can be executable on several cores, such

Every core runs a kind of ECU state management.

as the ComM in the figure. The core responsible for executing

ECU State Manager

Core 0

AUTOSAR OS

iOC

Inter OsApplication

communication

*Architecture – Content of Software Layers*

the same ECU. The IOC is part of the OS.

**Scope: Multi-Core System Services**

a service is determined at runtime.

**core 0:**

**Example: an ECU with a two core microcontroller**

page id: w111c

Microcontroller

**core 1:**

System Services

AUTOSAR OS

iOC

Inter OsApplication

communication

System Services

**Microcontroller (µC)**

RTE

Application Layer

ECU state

Communication

Manager

management Core 1

Communication

Basic Software Mode

Manager

Manager

*Table of contents*

page id: toc01

**1. Architecture**

2. Configuration

1. Overview of Software Layers

3. Content of Software Layers in Multi-Core Systems

71 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**4. Content of Software Layers in Mixed-Critical Systems** 

2. Content of Software Layers

5. Overview of Modules

6. Interfaces: General Rules

3. Integration and Runtime Aspects

7. Interfaces: Interaction of Layers

8. Overview of CP Software Clusters

*Architecture – Content of Software Layers*

**Overview of AUTOSAR safety handling** 

AUTOSAR offers a flexible

safety relevant ECUs. Two

1. All BSW modules are developed

according to the

required ASIL

2. Selected modules are developed

modules are

separated into

Note: The partitions are based on OS-Applications. The TRUSTED attribute of the OS-Application is not related to ASIL/non-ASIL.

different partitions (BSW distribution)

Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

OS

BSW modules MCU

**RTE**

**SW-C SW-C SW-C SW-C**

Other BSW module s

BSW modules

**Hardware** 

Example for usage of method (1)

QM Application

BSW modules

BSW modules

QM Application ASIL Application

BSW partition – all modules ASIL

BSW modules

according to ASIL. ASIL and non-ASIL

approach to support

methods can be used:

72

page id: wxy8f

*Architecture – Content of Software Layers*

Example of using different

 Watchdog stack is placed in a own

ASIL and non-ASIL

WdgM via RTE

in own partition

SW-Cs can access

Rest of BSW is placed

BSW partitions

page id: wxy9f

partition

73

**AUTOSAR BSW distribution for safety systems**

OS

**Other BSW modules**

**Other BSW modules**

**Other BSW modules** Other BSW modules

Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

MCU

**RTE**

**SW-C SW-C SW-C SW-C**

Other BSW modules

QM BSW partition ASIL BSW partition

Other BSW modul es

**Hardware** 

QM Application

WdgIf

WdgM

Wdg

QM Application ASIL Application

*Table of contents*

page id: toc01

**1. Architecture**

2. Configuration

1. Overview of Software Layers

3. Content of Software Layers in Multi-Core Systems

4. Content of Software Layers in Mixed-Critical Systems

74 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

2. Content of Software Layers

**5. Overview of Modules**

3. Integration and Runtime Aspects

6. Interfaces: General Rules

7. Interfaces: Interaction of Layers

8. Overview of CP Software Clusters

**Microcontroller**

Spi

**Communication Drivers**

Can

Fr

Eth

Nm

Nm If

Lin

Trcv. ext. Drv

**Communication Hardware Abstraction**

xxx Interface

Tp

PduR

Dcm

Dlt

SM

**Communication Services**

Com

IpduM

SecOC

**Microcontroller Drivers Memory Drivers I/O Drivers**

Eep

Fls

**Memory Hardware Abstraction**

NvM

MemIf

MemAcc Fee Ea

Mem

RamTst

FlsTst

**AUTOSAR Runtime Environment (RTE)**

Xf

**Application Layer**

**Overview of Modules – Implementation Conformance Class 3 - ICC3**

This figure shows the mapping of basic software modules to AUTOSAR layers

**System Services Memory Services**

**Onboard Device Abstraction**

ComM

BswM

WdgM

Tm

WdgIf

Wdg

Gpt

Mcu

CorTst

*Architecture*

AUTOSAR OS

EcuM

Dem

FiM

Det

StbM

page id: 9dfc8

**Not all modules are shown here**

**Complex Drivers**

**I/O Hardware Abstraction**

I/O Signal Interface

Pwm

Icu

Ocu

Driver for ext. ADC ASIC

Adc

Driver for ext. I/O ASIC

Dio

Port

**\***

**…**

**Overview of Modules – Implementation Conformance Classes – ICC2**

**AUTOSAR Runtime Environment**

**ECU Hardware**

… ICC3 module ICC2 clusters

**Application Layer**

The clustering shown in this document is the one defined by the project so far. AUTOSAR is currently not restricting the clustering

clusterings. There might be different AUTOSAR ICC2 clusterings against which compliancy can be stated based on a to be

on ICC2 level to dedicated clusters as many different constraint and optimization criteria might lead to different ICC2

*Architecture*

**CAN**

CAN Driver

CAN Interface

CAN NM

CAN St Mgr …

CAN TP

**S**

**Com Services**

defined approach for ICC2 compliance.

COM

PDU Router

**<sup>O</sup> … …**

..

page id: 92jc9

**Overview of Modules – Implementation Conformance Classes – ICC1**

In a basic software which is compliant to ICC1 no modules or clusters are required.

The inner structure of this proprietary basic software is not specified.

**Proprietary software**

**ECU Hardware**

**AUTOSAR Runtime Environment**

**Application Layer**

*Architecture*

page id: 94t21

**Overview of Modules – Implementation Conformance Classes – behavior to the outside**

Additionally, the ICC1/2 configuration shall be compatible regarding the system description as in ICC3.

Basic software (including the RTE) which is AUTOSAR compliant (ICC1-3) has to behave to the outside as specified by the ICC3

**Basic Software**

**ECU Hardware**

ICC 3 compliant

behavior

**AUTOSAR Runtime Environment**

**Application Layer**

*Architecture*

buses,

 boot loaders and Applications

module specification.

For example the behavior towards:

page id: 94p21

*Table of contents*

page id: toc01

**1. Architecture**

2. Configuration

1. Overview of Software Layers

3. Content of Software Layers in Multi-Core Systems

4. Content of Software Layers in Mixed-Critical Systems

79 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

2. Content of Software Layers

**6. Interfaces: General Rules**

7. Interfaces: Interaction of Layers

8. Overview of CP Software Clusters

5. Overview of Modules

3. Integration and Runtime Aspects

An "AUTOSAR Interface" defines the information exchanged between

software-components and/or BSW modules can communicate with each other (send or receive information or invoke services). AUTOSAR makes

A "Standardized AUTOSAR Interface" is an "AUTOSAR Interface" whose syntax and semantics are standardized in AUTOSAR. The "Standardized AUTOSAR Interfaces" are typically used to define AUTOSAR Services,

software components and/or BSW modules. This description is independent of a specific programming language, ECU or network technology. AUTOSAR Interfaces are used in defining the ports of software-components and/or BSW modules. Through these ports

it possible to implement this communication between Software-Components and/or BSW modules either locally or via a network.

which are standardized services provided by the AUTOSAR Basic

A "Standardized Interface" is an API which is standardized within

language (like "C"). Because of this, "standardized interfaces" are

AUTOSAR without using the "AUTOSAR Interface" technique. These

"Standardized Interfaces" are typically defined for a specific programming

typically used between software-modules which are always on the same ECU. When software modules communicate through a "standardized interface", it is NOT possible any more to route the communication

Software to the application Software-Components.

between the software-modules through a network.

*Interfaces*

page id: tz76a

Interface

**Type of Interfaces in AUTOSAR**

AUTOSAR Interface

Standardized AUTOSAR

Standardized Interface

Note: This figure is incomplete with respect to the possible interactions between the layers.

**Standardized**

**Interface**

ECU-Hardware

Basic Software

**AUTOSAR Runtime Environment (RTE)**

**Standardized Interface**

**Communication**

**Standardized Interface**

**Sensor Software Component**

**AUTOSAR Interface**

**Application Software Component**

**AUTOSAR Interface**

**Complex Drivers**

**AUTOSAR Interface**

**..............**

**Standardized Interface**

**ECU Abstraction**

**Standardized Interface**

**AUTOSAR Interface**

**Microcontroller Abstraction**

AUTOSAR

Software

*Interfaces*

**AUTOSAR Software Component**

page id: 94ju5

**Standard Software**

**Interface**

**relevant**

**Interfaces:**

**RTE relevant**

**BSW relevant**

**Possible interfaces inside Basic Software (which are not specified within AUTOSAR)**

**VFB & RTE** 

**Components and interfaces view (simplified)**

**AUTOSAR Interface**

**Standardized Interface**

> **Operating System**

**Application Software Component**

**Actuator Software Component**

**AUTOSAR Interface**

> **Standardized AUTOSAR Interface**

> > **Services**

**Standardized Interface**

*Interfaces: General Rules* **General Interfacing Rules**

NVRAM manager

Services Layer: horizontal interfaces are allowed Example: Error Manager saves fault data using the **Vertical Interfaces**

below

allowed

One Layer may access all interfaces of the SW layer

Bypassing of one software layer should be avoided

Bypassing of two or more software layers is not

A module may access a lower layer module of another layer group (e.g. SPI for external hardware)

All layers may interact with system services.

Bypassing of the µC Abstraction Layer is not allowed

ECU Abstraction Layer: horizontal interfaces are

A complex driver may use selected other BSW

allowed due to performance reasons.

AUTOSAR SW Comp 3

**Microcontroller (µC)**

µC Abstraction Layer: horizontal interfaces are not allowed. Exception: configurable notifications are

> AUTOSAR SW Comp 4

AUTOSAR SW Comp 5

**Horizontal Interfaces**

page id: a6ztr

allowed

modules

AUTOSAR SW Comp 1

\*: includes wired and wireless communication

*Interfaces: General Rules*

This normative matrix shows the allowed

AUTOSAR Basic Software layers

**Layer Interaction Matrix**

interactions between

 allowed to use not allowed to

 restricted use (callback only)

The matrix is read

*Example:* "I/O Drivers are allowed to use System Services and Hardware, but no other

(gray background indicates "non-Basic Software"

use

**row-wise**:

layers".

layers)

page id: 1xdfr

System Services / OS

uses

Memory Services

Crypto Services

Complex Drivers restricted access -> see the following two slides

Communication Services

Off-board Comm. Services

Complex Drivers

SW Components / RTE System Services / OS Memory Services Crypto Services Communication Services Off-board Comm. Services

I/O Hardware Abstraction Onboard Device Abstr. Memory HW Abstraction Crypto HW Abstraction Comm. HW Abstraction\* Microcontroller Drivers Memory Drivers Crypto Drivers Communication Drivers\* I/O Drivers

I/O Hardware Abstraction

Onboard Device Abstr.

Memory HW Abstraction

Crypto HW Abstraction

Comm. HW Abstraction\*

Microcontroller Drivers

Memory Drivers

Crypto Drivers

Communication Drivers\*

I/O Drivers

Microcontroller Hardware

*Interfaces*

page id: 11122

**Interfacing with Complex Drivers (1)**

to a Complex Driver. If this is the case,

the following rules apply:

AUTOSAR module.

Complex Drivers may need to interface to other modules in the layered software architecture, or modules in

The respective interfaces are defined to be re-entrant.

without being noticed by the upper module)

If call back routines are used, the names are configurable

the layered software architecture may need to interface

**1. Interfacing from modules of the layered software architecture to Complex Drivers**

**2. Interfacing from a Complex Driver to modules of the layered software architecture**

This is already taken care of within the configuration of the PDU Router.

prepared to be accessed by a Complex Driver. Usually this means that

This is only allowed if the Complex Driver offers an interface which can be generically configured by the accessing

Complex Drivers

**Microcontroller (µC)**

RTE Application Layer

A typical example is the PDU Router: a Complex Driver may implement the interface module of a new bus system.

Again, this is only allowed if the respective modules of the layered software architecture offer the interfaces, and are

No upper module exists which does a management of states of the module (parallel access would change states

*Interfaces*

page id: 11123

 The SPI driver The GPT driver

Det, Dem and Dlt

**Interfacing with Complex Drivers (2)**

**In general, it is possible to access the following modules:**

as exclusive access points to state management

The I/O drivers with the restriction that re-entrancy often only exists for

The NVRAM Manager as exclusive access point to the memory stack

The Watchdog Manager as exclusive access point to the watchdog stack

group/channel/etc. is mostly not allowed. This has to be taken care of during configuration.

The Communication Manager (only from upper layer) and the Basic Software Mode Manager

The NM Interface Module as exclusive access point to the network management stack

 The PDU Router as exclusive bus and protocol independent access point to the communication stack The bus specific interface modules as exclusive bus specific access point to the communication stack

The OS as long as the used OS objects are not used by a module of the layered software architecture

'init' functions are usually not re-entrant and should only be called by the ECU State Manager.

Still, for each module it is necessary to check if the respective function is marked as being re-entrant. For example,

Complex Drivers

**Microcontroller (µC)**

RTE Application Layer

separate groups/channels/etc. Parallel access to the same

*Interfaces*

page id: q1123

core.

different core.

**Interfacing with Complex Drivers (3)**

**In case of multi-core architectures, there are additional rules:** The BSW can be distributed across several cores. The core

Crossing partition and core boundaries is permitted for module

by the task mapping of its BswOperationInvokedEvent.

system to transfer requests to the other core.

the call to the other core

responsible for executing a call to a BSW service is determined

internal communication only, using a master/satellite implementation.

Consequently, if the CDD needs to access standardized interfaces of the BSW, it needs to reside on the same

 In case a CDD resides on a different core, it can use the normal port mechanism to access AUTOSAR interfaces and standardized AUTOSAR interfaces. This invokes the RTE, which uses the IOC mechanism of the operating

However, if the CDD needs to access standardized interfaces of the BSW and does not reside on the same core,

 or a stub part of the CDD needs to be implemented on the other core, and communication needs to be organized CDD-local using the IOC mechanism of the operating system similar to what the RTE does.

Additionally, in the latter case the initialization part of the CDD also needs to reside in the stub part on the

either a satellite providing the standardized interface can run on the core where the CDD resides and forward

Complex Drivers

**Microcontroller (µC)**

RTE Application Layer *Table of contents*

page id: toc01

**1. Architecture**

2. Configuration

1. Overview of Software Layers

3. Content of Software Layers in Multi-Core Systems

4. Content of Software Layers in Mixed-Critical Systems

87 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

2. Content of Software Layers

5. Overview of Modules

6. Interfaces: General Rules

3. Integration and Runtime Aspects

**7. Interfaces: Interaction of Layers**

8. Overview of CP Software Clusters

*Interfaces: Interaction of Layers – Example "Memory"*

How do the software layers interact?

How do the software interfaces look like?

What is inside the ECU Abstraction Layer?

How can abstraction layers be implemented efficiently?

**The following pages explain using the example "memory":**

What are the features / difference of the available memory service modules?

**Introduction**

page id: 2wfr5

hardware impact their design and how access is realized.

**NvM** • Storage of module data (e.g. Error information,

diagnostic data, ...)

in parallel.

**BndM** • Storage of car specific data

**FOTA** (manager) • Typical size many KiB

• Typical size in MiB

page id: 2wf66

The following table lists the properties of the modules and related NV memory.

special configuration info, status information,

• Supports many reader/writer (BSW and SW-C)

shutdown, but intermediate reads/writes during

• Typical data size per user is bytes to some KiB

• Mostly read during start-up and written in

normal operation are also supported

• (Very rare) Writes via diagnostics, only in "controlled environment" (e.g. repair shop) • Supports many readers (SW-C) in parallel

• Users have direct access via pointer

• Very few users, typically only one

preemptable update procedure)

• Storage of model specific car data/code

• Write new data in the background e.g. over several driving cycles (interruptible and

*Background: Comparison between memory service modules and memory types*

The different service modules (memory managers) abstract from the used non-volatile (NV) memory, but the properties of the

**Module Use cases, features Supported NV memory properties Example hardware**

data)

• Direct (memory mapped) and indirect (e.g. via SPI) NV access • Serialized access (read-while-

• Direct access of NV data (via

• Parallel read of NV data is required

• Read-While-Write (e.g. via memory

abstraction/partitioning)

pointer) is required

write-in-same-HW-segment may not work NvM always buffer the • Internal data flash (via Flash eeprom

• External eeprom /

• Internal data flash • Internal code flash

• Internal and

external code flash

emulation)

data flash

There are constraints on the use of the different listed modules depending on the properties of the used NV hardware.

*Interfaces: Interaction of Layers – Example "Memory"*

Memory Hardware Abstraction Memory Abstraction Interface

MemIf\_Read() MemIf\_Write()

> Memory Drivers Internal Flash Driver

Flash EEPROM Emulation

> Fls\_Read() Fls\_Write()

> Fee\_Read() Fee\_Write()

Flash

Memory Services

NVRAM Manager

COM Drivers

External EEPROM Driver

EEPROM Abstraction

SPIHandlerDriver

SPI

CS SPI CS SPI

External EEPROM

Spi\_ReadIB() Spi\_WriteIB()

**µC** 

Onboard Device Abstraction

Watchdog Interface

System Services

Watchdog Manager

External Watchdog Driver

Wdg\_Trigger()

WdgIf\_Trigger()

External Watchdog

**Example and First Look**

hardware configuration:

same SPI.

page id: 99876

following ways:

This example shows how the NVRAM Manager and the

The ECU hardware includes an external EEPROM and an

The SPIHandlerDriver controls the concurrent access to the SPI hardware and has to give the watchdog access a

The microcontroller includes also an internal flash which is

The Memory Abstraction Interface can be realized in the

 routing during runtime based on device index (int/ext) routing during runtime based on the block index (e.g. >

routing during configuration time via ROM tables with

function pointers inside the NVRAM Manager (in this case the Memory Abstraction Interface only exists "virtually")

used in parallel to the external EEPROM. The EEPROM Abstraction and the Flash EEPROM Emulation have an

higher priority than the EEPROM access.

API that is semantically identical.

0x01FF = external EEPROM)

Watchdog Manager interact with drivers on an assumed

external watchdog connected to the microcontroller via the

*Interfaces: Interaction of Layers – Example "Memory"*

Memory Hardware Abstraction Memory Abstraction Interface

Memory Access

MemIf\_Read() MemIf\_Write()

> Memory Drivers Internal Memory Driver

Flash EEPROM Emulation

> Mem\_Read() Mem\_Write()

> Fee\_Read() Fee\_Write()

MemAcc\_Read() MemAcc\_Write()

Flash

Memory Services NVRAM Manager

COM Drivers

EEPROM Abstraction

External Mem Driver

> Spi\_ReadIB() Spi\_WriteIB()

SPIHandlerDriver

SPI

CS SPI SPI <sup>1</sup> CS<sup>2</sup>

External EEPROM

**µC** 

Onboard Device Abstraction

Watchdog Interface

System Services Watchdog Manager

External Watchdog Driver

Wdg\_Trigger()

WdgIf\_Trigger()

External Watchdog

**Example and First Look {DRAFT}**

hardware configuration:

same SPI.

page id: 9987d

following ways:

This example shows how the NVRAM Manager and the

The ECU hardware includes an external EEPROM and an

The SPIHandlerDriver controls the concurrent access to the SPI hardware and has to give the watchdog access a

The microcontroller includes also an internal flash which is

The Memory Abstraction Interface can be realized in the

 routing during runtime based on device index (int/ext) routing during runtime based on the block index (e.g. >

routing during configuration time via ROM tables with

function pointers inside the NVRAM Manager (in this case the Memory Abstraction Interface only exists "virtually")

used in parallel to the external EEPROM. The EEPROM Abstraction and the Flash EEPROM Emulation have an

higher priority than the EEPROM access.

API that is semantically identical.

0x01FF = external EEPROM)

Watchdog Manager interact with drivers on an assumed

external watchdog connected to the microcontroller via the

*Interfaces: Interaction of Layers – Example "Memory"*

*ImplementationDataPrototype*

BndM\_WriteStart()

BndM\_WriteBlock\_shortname() BndM\_WriteFinalize()

92 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Memory Hardware Abstraction

Memory Drivers

Flash Driver

Flash

Memory Services

**RTE**

Application Layer

BndM\_GetBlockPtr() (C-func)

BulkNvData Manager

**NvBlock SW-C**

**µC** 

Memory Abstraction Interface

Flash EEPROM Emulation

MemIf\_Read() MemIf\_Write()

Fls\_Read() Fls\_Write()

Fee\_Read() Fee\_Write()

NVRAM Manager

**Bulk NV Data Manager**

and additionally huge in size.

Use-case Bulk NV Data Manager (BndM):

Persistent data which is very infrequently written

DCM

Transfomer\_Inv

Use-case NVRAM Manager (NvM):

External diagnostic request (WriteDataByIdentifier)

or small in its size

*Diagnostic serialized data*

Persistent data which is high frequently updated

page id: 664b1

*Interfaces: Interaction of Layers – Example "Memory"*

94 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Use-case: large data blocks frequently written with only small local changes

The actual algorithm is vendor-specific (block split, compression, delta,…)

**NvM Block Compression**

page id: 664c1

Memory Hardware Abstraction

Memory Services

NVRAM Manager

Memory Abstraction Interface

BlockNumber, DataBufferPtr)

Ea\_Write(

EEPROM Abstaction

Flash EEPROM Emulation

Fee\_Write(

BlockNumber, DataBufferPtr)

MemIf\_Write(

DeviceIndex, BlockNumber, DataBufferPtr)

NvM\_Write(BlockIndex**)**

*Interfaces: Interaction of Layers – Example "Memory"*

**Closer Look at Memory Hardware Abstraction**

The NVRAM Manager accesses drivers via the Memory Abstraction Interface. It addresses different memory devices using a device index.

The Memory Abstraction Interface could have the following interface (e.g. for the write function):

uint8 DeviceIndex, uint16 BlockNumber, uint8 \*DataBufferPtr

The EEPROM Abstraction as well as the Flash

interface (e.g. for the write function):

uint16 BlockNumber, uint8 \*DataBufferPtr

EEPROM Emulation could have the following

**Architecture Description**

**Interface Description**

(

page id: 1ase4

)

(

)

Std\_ReturnType MemIf\_Write

Std\_ReturnType Ea\_Write

*Interfaces: Interaction of Layers – Example "Memory"*

This is the usual use case. In this situation, the Memory Abstraction can, in case of source code availability, be implemented as a simple macro which neglects the DeviceIndex parameter. The following example shows

No additional code at runtime, the NVRAM Manager virtually accesses the EEPROM Abstraction or the Flash

#include "Ea.h" /\* for providing access to the EEPROM Abstraction \*/

#define MemIf\_Write(DeviceIndex, BlockNumber, DataBufferPtr) \

**Implementation of Memory Abstraction Interface**

Ea\_Write(BlockNumber, DataBufferPtr)

**Situation 1: only one NV device type used**

the write function only:

File MemIf.h:

File MemIf.c:

**Result:**

Does not exist

Emulation directly.

...

page id: wfgz7

*Interfaces: Interaction of Layers – Example "Memory"*

**Implementation of Memory Abstraction Interface**

only:

page id: 12345

File MemIf.h:

File MemIf.c:

**Result:**

**Situation 2: two or more different types of NV devices used**

extern const WriteFctPtrType WriteFctPtr[2];

The Memory Abstraction Interface causes no overhead.

WriteFctPtr[DeviceIndex](BlockNumber, DataBufferPtr)

#define MemIf\_Write(DeviceIndex, BlockNumber, DataBufferPtr) \

#include "Ea.h" /\* for getting the API function addresses \*/ #include "Fee.h" /\* for getting the API function addresses \*/ #include "MemIf.h" /\* for getting the WriteFctPtrType \*/

const WriteFctPtrType WriteFctPtr[2] = {Ea\_Write, Fee\_Write};

In this case the DeviceIndex has to be used for selecting the correct NV device. The implementation can also be very efficient by using an array of pointers to function. The following example shows the write function

The same code and runtime is needed as if the function pointer tables would be inside the NVRAM Manager.

*Interfaces: Interaction of Layers – Example "Memory"*

Abstraction Layers can be implemented very efficiently

The Memory Abstraction Interface eases the access of the NVRAM Manager to one or more

Abstraction Layers can be scaled

EEPROM and Flash devices

**Conclusion**

page id: wwwee

**Conclusions:**

*Interfaces: Interaction of Layers – Example "Communication"*

Layer N-1

TP

CAN IF

Layer N+1

data structure PDU

LayerN\_Tx(\*PDU);

void LayerN\_Tx(\*SDU);

LayerN+1\_Tx(\*PDU);

void LayerN+1\_Tx(\*SDU);

PCI data structure SDU

PCI data structure

PCI data structure SDU

PCI data structure SDU

PCI data structure PDU

PCI data structure PDU

Layer N

**PDU Flow through the Layered Architecture**

SDU is the abbreviation of "Service Data Unit". It is the data passed by an upper layer, with the request to transmit the data. It is as well the data which is extracted after reception by the lower

layer and passed to the upper layer.

PCI is the abbreviation of "Protocol Control

The PCI is added by a protocol layer on the transmission side and is removed again on the

PDU is the abbreviation of "Protocol Data Unit".

On the transmission side the PDU is passed from the upper layer to the lower layer, which interprets

The PDU contains SDU and PCI.

Information". This Information is needed to pass a SDU from one instance of a specific protocol layer to another instance. E.g. it contains source and

**Explanation of terms:**

A SDU is part of a PDU.

target information.

this PDU as its SDU.

receiving side.

**SDU**

page id: 10zow

**PCI**

**PDU**

For details on the frame types, please refer to the

AUTOSAR Transport Protocol specifications for CAN,TTCAN, LIN and FlexRay.

LIN SF LIN FF LIN CF LIN FC

**LIN prefix FlexRay** 

**prefix**

FR SF FR FF FR CF FR FC

**Microcontroller (µC)**

Communication Drivers

**SF**:

**FF**:

**CF**:

Frame **FC**:

Single Frame

First Frame

Consecutive

Flow Control

Communication Services COM HW Abstr.

RTE

Application Layer

*Interfaces: Interaction of Layers*

**SDU and PDU Naming Conventions**

For PDU: <*bus prefix*> <*layer prefix*> - PDU

For SDU: <*bus prefix*> <*layer prefix*> - SDU

**Prefix**

The naming of PDUs and SDUs respects the following rules:

The *bus prefix* and *layer prefix* are described in the following table:

I PDU router, PDU

**AUTOSAR Modules**

multiplexer

I COM, DCM I-PDU N/A

N TP Layer N-PDU CAN SF

**PDU Name CAN /** 

I-PDU N/A

L Driver, Interface L-PDU CAN LIN FR

**TTCAN prefix**

CAN FF CAN CF CAN FC

**Example "Communication" (1)**

**Examples**:

page id: 94j42

I-PDU or I-SDU

**Layer 6:**

**Layer 3:**

**Layer 2:**

**Presentation (Interaction)**

**Network Layer**

**Data Link Layer**

CAN FF N-PDU or FR CF N-SDU

**ISO Layer Layer** 

LIN L-PDU or FR L-SDU

*Interfaces: Interaction of Layers*

Provides routing of PDUs between different abstract communication controllers and upper layers

Provides TP routing on-the-fly. Transfer of TP data is started before full TP data is buffered

Provides routing of individual signals or groups of signals between different I-PDUs

Start and Shutdown the hardware units of the communication systems via the interfaces

network managements handled by the NM Coordinator

101 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Scale of the Router is ECU specific (down to no size if e.g. only one communication controller exists)

Synchronization of Network States of different communication channels connected to an ECU via the

**Example "Communication" (2)**

Communication State Managers:

Control PDU groups

**Components**

PDU Router:

NM Coordinator:

COM:

page id: 5udw1

Eth Driver FlexRay Driver

L-PDU L-PDU

Eth Interface FlexRay Interface Abstraction

CAN Interface<sup>2</sup>

<sup>1</sup>The Interface between PduR and Tp differs significantly compared to the interface between PduR and the Ifs. In case of TP involvement a handshake mechanism is implemented allowing the transmission of I-Pdus > Frame size. <sup>2</sup> CanIf with TTCAN serves both CanDrv with or without TTCAN. CanIf without TTCAN cannot serve CanDrv with TTCAN.

I-PDU I-PDU<sup>1</sup> I-PDU

I-PDU

PDU Router

Diagnostic Log and Trace

I-PDU

N-PDU

I-PDU

Diagnostic Communication Manager

FlexRay Tp

**RTE**

Manager Signals

Eth State Manager

FlexRay State Manager

I-PDU<sup>1</sup>

CAN Tp

N-PDU

J1939Tp

I-PDU<sup>1</sup>

N-PDU

Communication

CAN State Manager

CAN Driver<sup>2</sup> LIN Low Level Driver

L-PDU L-PDU

TTCAN State Manager

Communication

NM Module

NM Coordinator

> NM Module

NM Module NM Module

Generic NM interface

LIN State Manager

LIN Interface (incl. LIN TP)

Communication Drivers

HW

AUTOSAR COM

IPDU Multiplexer

I-PDU

I-PDU

*Interfaces: Interaction of Layers*

**Example "Communication" (3)**

page id: 3hd8w

XCP

paths.

Ethernet Protocol *See description on next slide*

Secure Onboard Communication

SOME/IP TP

I-PDU

I-PDU

**Note**: This image is not complete with respect to all internal communication

*Interfaces: Interaction of Layers*

This figure shows the interaction

of and inside the Ethernet

protocol stack.

page id: eed8w

**Example "Communication" (4) – Ethernet Protocol**

103 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Communication HW

UDP NM

TCP/IP Communication Services

Communication Drivers

Eth Interface Abstraction

Eth Driver

UDP TCP

Messages Streams

Packet Segment

Datagram

IPv4/v6

ARP/ND ICMP

Socket Adaptor

DoIP

I-PDUs I-PDUs

I-PDUs

DHCP

Sd

BswM

Eth. Frame

PDU Router

*Interfaces: Interaction of Layers* 

page id: srs11

How do the software layers interact?

How do the software interfaces look like?

**Example "Data Transformation" (1) – Introduction**

**The following pages explain communication with Data Transformation:**

AUTOSAR COM

**RTE** Transformer Coordination

**SW-C Application Layer**

E2E Transformer

Buffer 1 Buffer 2

SOME/IP Transformer

**Example "Data Transformation" (2) – Example and First Look**

*Interfaces: Interaction of Layers* 

used for inter-ECU communication.

**Functionality**

page id: srs12

SW-C.

RTE.

used.

transformer.

the COM module.

This example shows the data flow if data transformation is

A SW-C sends data configured to be transmitted to a remote

ECU and subject to data transformation. This data transformation doesn't use in-place buffer handling.

The RTE calls the SOME/IP transformer as the first

 Afterwards, the RTE executes the Safety transformer which is second in the transformer chain. The Safety transformer's input is the output of the SOME/IP

 The Safety transformer protects the data and writes the output into another buffer provided by the RTE. A new buffer is required because in-place buffer handling is not

The RTE transfers the final output data as a byte array to

transformer in the chain and transfers the data from the

 The SOME/IP transformer executes the transformation and writes the output (byte array) to a buffer provided by the

AUTOSAR COM

**RTE**

Com\_SendDynSignal

Signal1, buffer2, buffer2Length

(

)

**SW-C**

Rte\_Write(data**)**

(

)

buffer2, &buffer2Length, buffer1, buffer1Length

SafetyXf\_Safety\_Signal1

Transformer Coordination

Buffer 1 Buffer 2

E2E Transformer SOME/IP

Transformer

SomeIpXf\_SOMEIP\_Signal1

(

buffer1, &buffer1Length,

data )

**Example "Data Transformation" (3) – Closer Look at Interfaces**

*Interfaces: Interaction of Layers* 

The RTE uses the transformer which are located in

The transformers in this example have the following

**Architecture Description**

**Interface Description**

SomeIpXf\_SOMEIP\_Signal1

<type> data

SafetyXf\_Safety\_Signal1

uint8 \*buffer1,

uint8 \*buffer2,

uint8 \*buffer1,

uint16 \*buffer1Length,

uint16 \*buffer2Length,

uint16 buffer1Length

interfaces:

(

page id: srs13

)

(

)

the System Service Layer.

CRC D

Signal Pdu

Com Based Transformer

> 1 SC D

Other Transformer

Buffer 1 Buffer 2

2

**RTE** Transformer Coordination

**SW-C Application Layer**

D 3

D 4

AUTOSAR COM

**Example "Data Transformation" (4) – COM Based Transformation**

*Interfaces: Interaction of Layers* 

communication matrix.

The *COM Based Transformer* provides serialization

functionality to the transformer chain based on a fixed

The *COM Based Transformer* is the first transformer

(serializer) and gets the data from the application via the

the data is serialized exactly in the same way as the COM module would have done it (endianess, sign extension).

Based on the COM configuration (communication matrix)

 The transformer payload is passed to the COM module as one array of byte via the Com\_SendSignalGroupArray API.

transmission mode selection based on the communication

Other transformers may enhance the payload to have

The COM module can be configured to perform

CRCs and sequence counters (SC).

The fixed communication matrix allows an optimized placement of signals into PDUs (e.g. a boolean data can be configured to only occupy one bit in the PDU). This enables the usage of transformer chains in low payload networks like Can or

**Goal**

page id: srs14

Lin.

**Functionality**

RTE.

matrix definition.

Service Interface - Events

Adaptive Platform restricts communication to Service-oriented communication, the rest of the vehicle however

still uses Signal-based communication means - therefore a translation of these two approaches has to be

The definition and implementation of the Classic platform signal-service-translation shall be done inside an

The **Translation Software Component** has Ports defined and the payload is described using **PortInterfaces**

Adaptive Application Classic SW-C

Service oriented communication Signal based communication

Translation Application SW-C

a b c d a d c b

S/R Interface - Data Elements

Com Pdu

performed in order to allow an interaction between Classic and Adaptive Platform.

Application Software Component, the so called **Translation Software Component**.

Signal-to-service: Ports for incoming signals and Ports for outgoing events

Service-to-signal: Ports for incoming events and Ports for outgoing signals

*Interfaces: Interaction of Layers* 

SOME/IP Serialized Bytes

**Signal-Service-Translation (1)**

**Goal**

page id: sst01

**Functionality**

SOME/IP Header

For the signal-based part the full functionality of the Classic platform **COM-Stack** is available and may be

configured such that the signal-based ISignalIPdus may originate from a variety of sources (Can, Lin, Flexray)

 For the service-oriented part it has to be guaranteed that the defined SOME/IP Service actually is compatible to the Adaptive platform. This applies for the payload part (e.g. the SOME/IP serializer has to be used) as well as

The behavioral part of the Translation Software Component itself defines how the data from signal-based side is

Translation Application SW-C

Signal Service Mapping

**RTE**

**COM-Stack**

SOME/IP Serialized Bytes

a b c d

a d c b

Com Pdu

COM Based Transformer

E2E Transformer

*Interfaces: Interaction of Layers* 

and the ISignalIPdus may be safety and security protected.

for the control path using BswM and ServiceDiscovery.

transported to the service-oriented side, and vice versa.

SOME/IP Serializer

E2E Transformer

**Signal-Service-Translation (2)**

**Functionality**

page id: sst02

*Table of contents*

page id: toc01

**1. Architecture**

2. Configuration

1. Overview of Software Layers

3. Content of Software Layers in Multi-Core Systems

4. Content of Software Layers in Mixed-Critical Systems

110 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

2. Content of Software Layers

5. Overview of Modules

6. Interfaces: General Rules

3. Integration and Runtime Aspects

7. Interfaces: Interaction of Layers

**8. Overview of CP Software Clusters**

**Microcontroller Microcontroller Abstraction Layer**

**ECU Abstraction Layer**

**Services Layer** 

**Runtime Environment**

**Software Cluster Connection**

**AUTOSAR Interface**

**Binary Manifest**

**Services**

**CDDs**

**Applicative Software Cluster**

**Application Software Component**

**AUTOSAR Interface**

**Application Software Component**

**Binary Manifest**

**CDDs**

**AUTOSAR Interface**

**Application Software Component**

**Application Layer**

**Applicative Software Cluster**

**Software Cluster Connection**

**The approach in a nutshell** Software Cluster enable to split the

**CDD**

**Binary Manifest**

**Services**

**AUTOSAR Interface**

**CDDs**

**Binary Manifest**

**Application Software Component**

**Runtime Environment**

**Software Cluster Connection**

**AUTOSAR Interface**

**Application Software Component**

**Application Layer**

**Host Software Cluster**

**Applicative Software Cluster**

monolithic Classic Platform Architecture

Each CP Software Cluster is separately

Software Clusters can be independently

 Connections between Software Clusters are created on basis of Binary Objects and the information hold in the Binary

Considers the limitation of current micro

In an *Applicative Software Cluster*,

(with limitations) can be integrated

The *Host Software Cluster* contains the

micro controller dependent modules including the **Operating System**.

major part of the BSW Stack, especially

controller architectures, e.g. no address

Application SW-Cs and BSW modules

into smaller units

buildable

updated

Manifest

virtualization

*Overview of CP Software Clusters*

**Concept overview**

**Runtime Environment**

**Runtime Environment**

**AUTOSAR Interface**

**Services**

**AUTOSAR Interface**

**Application Software Component**

**Software Cluster Connection**

**Application Layer**

**Application Software Component**

> **AUTOSAR Interface**

**Application Software Component**

**Binary Manifest**

**CDDs**

**Applicative Software Cluster**

**Runtime Environment**

**AUTOSAR Interface**

**Services**

**Software Cluster Connection**

**Application Layer**

**Application Software Component**

**AUTOSAR Interface**

**Application Software Component**

**AUTOSAR Interface**

**Application Software Component**

**AUTOSAR Interface**

**Application Software Component**

page id: 7jkf1

**Host Software Cluster**

**Cross SwCluC**

**communication**

**CDD**

**Host Software Cluster**

**Binary Manifest**

**Cross SwCluC**

**communication**

**AUTOSAR Interface**

**xxx High Proxy**

**Binary Manifest**

**xxx Low Proxy**

**Dcm Low Proxy** **Applicative Software Cluster**

**Application Software Component** The module **Software Cluster Connection** 

 **Cross Software Cluster Communication** (SwCluC\_Xcc) provides the features in

based on binary manifest

corresponding **proxy modules**

provide the according APIs

software clusters

to enable the connection of software clusters

for cross interaction and communication of

High Proxies substitute non-local BSW and

 Lower Proxy modules connect to regular BSW modules of the Host Software Cluster

binary meta information for interfaces to be

The **Binary Manifest** (BManif) provides

able to connect software clusters.

 Abstraction of non-software cluster-local BSW modules and their APIs in the

**(SwCluC**) has 3 parts:

Classic Platform

*Overview of CP Software Clusters*

**Runtime Environment**

**SwCluC Services CDDs**

**Dem High Proxy**

**Microcontroller Microcontroller Abstraction Layer**

**ECU Abstraction Layer**

**NvM Low Proxy**

**Services Layer** 

**Dem Low Proxy**

**Dcm High Proxy**

**AUTOSAR Interface**

**Application Layer**

**Application Software Component**

**Software Cluster Connection (1)**

**AUTOSAR Interface**

**Cross SwCluC**

**communication**

**Runtime Environment**

**AUTOSAR Interface**

**Application Software Component**

**AUTOSAR Interface**

**Application Software Component**

**OS High Proxy**

**NvM High Proxy**

**OS Low Proxy**

**Application Software Component**

page id: 7jmf2

**Runtime Environment**

**Software Cluster Connection**

**AUTOSAR Interface**

**Binary Manifest**

**Services**

**CDDs**

**Applicative Software Cluster**

1

2

*Overview of CP Software Clusters*

**Software Cluster Connection (2)**

113 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Runtime Environment**

**Software Cluster Connection**

**AUTOSAR Interface**

**Binary Manifest**

**Application Software Component**

**Binary Manifest**

**RTE**

**SwCluC**

**Services**

**CDDs**

**Applicative Software Cluster**

**Applicative Software Cluster**

**Application Software Component**

**AUTOSAR Interface**

**Application Layer**

**SwCluC\_Xcc**

RTE-Plugin

4

**Application Software Component**

**Application Software Component**

3

**Application Layer**

 **Software Cluster Connection (SwCluC**) enables a flexible handling of interfaces

Interfaces will be connected in a link

If a match is found the connection is

established

open

process, based on Binary Manifest and match of required and provided entries

If no requester is found the interface stays

1

4

2

3

 If no provider is found, the interface stays open, and default values are provided

This enables update of Software Clusters

(SwCluC\_Xcc) implements the communication

with interface changes

**Cross Software Cluster Communication**

pattern and the interface to the RTE

RTE interface: RIPS-Plugin

**Application Software Component**

**AUTOSAR Interface**

**Application Software Component**

*<*

page id: 7jnf3

**Application Layer**

3. Content of Software Layers in Multi-Core Systems

4. Content of Software Layers in Mixed-Critical Systems

*Table of contents*

1. Overview of Software Layers

2. Interaction of Layers (Examples)

2. Content of Software Layers

5. Overview of Modules

3. Integration and Runtime Aspects

6. Interfaces

**2. Configuration**

1. General

1. Architecture

page id: toc02

*Configuration*

**1. Pre-compile time**

compiled

**3. Post-build time**

up to AUTOSAR 4.1.x.

Preprocessor instructions

that are Pre-compile time configurable.

Code generation (selection or synthetization)

**The AUTOSAR Basic Software supports the following configuration classes:**

set is to be chosen at runtime in case the variation points are bound at run-time.

115 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Constant data outside the module; the data can be configured after the module has been

 Loadable constant data outside the module. Very similar to [2], but the data is located in a specific memory segment that allows reloading (e.g. reflashing in ECU production line)

Independent of the configuration class, single or multiple configuration sets can be provided by means of variation points. In case that multiple configuration sets are provided, the actually used configuration

In many cases, the configuration parameters of one module will be of different configuration classes. Example: a module providing Post-build time configuration parameters will still have some parameters

Note: Multiple configuration sets were modeled as a sub class of the Post-build time configuration class

**Overview**

page id: 9000a

**2. Link time**

Pre-compile time configuration shall be done via the module's two

\*\_Cfg.h stores e.g. macros and/or #defines

*Configuration*

**Use cases**

page id: 9000b

**Restrictions**

**Pre-compile time (1)**

Pre-compile time configuration would be chosen for

This allows to exclude parts of the source code that are not needed

Using #defines results in most cases in more efficient code than

configuration sets identified by means of variation points. To update any configuration set (e.g. change the value of certain parameters),

configuration files (\*\_Cfg.h, \*\_Cfg.c) and/or by code generation:

Nm.c

includes

Nm\_Cfg.h

Nm\_Cfg.c

uses (optional)

access to constants or even access to constants via pointers.

The configuration is static and it may consist of one or more

Generated code avoids code and runtime overhead.

Enabling/disabling optional functionality

Optimization of performance and code size

The module must be available as source code

the module has to be recompiled.

\*\_Cfg.c stores e.g. constants

**Required implementation**

#include "Spi\_Cfg.h" /\* for importing the configuration parameters \*/

Det\_ReportError(Spi\_ModuleId, 0U, 3U, SPI\_E\_PARAM\_LENGTH); /\* only one instance available \*/

Note: The Compiler Abstraction and Memory Abstraction (as specified by AUTOSAR) are not used to keep the example simple.

*Configuration*

File Spi\_Cfg.h:

page id: 9000c

File Spi\_Cfg.c:

#endif

**Pre-compile time (2)**

**Example 1: Enabling/disabling functionality**

#define SPI\_DEV\_ERROR\_DETECT ON

const uint8 myconstant = 1U;

File Spi.c (available as source code):

extern const uint8 myconstant;

#if (SPI\_DEV\_ERROR\_DETECT == ON)

Specifies that it needs the event symbol NVM\_E\_REQ\_FAILED for production error reporting.

#define DemConf\_DemEventParameter\_FLS\_E\_ERASE\_FAILED\_0 1U #define DemConf\_DemEventParameter\_FLS\_E\_ERASE\_FAILED\_1 2U #define DemConf\_DemEventParameter\_FLS\_E\_WRITE\_FAILED\_0 3U #define DemConf\_DemEventParameter\_FLS\_E\_WRITE\_FAILED\_1 4U #define DemConf\_DemEventParameter\_NVM\_E\_REQ\_FAILED 5U #define DemConf\_DemEventParameter\_CANSM\_E\_BUS\_OFF 6U

#include "Dem\_Cfg.h" /\* for providing access to event symbols \*/

#include "Dem.h" /\* for reporting production errors \*/

typedef uint8 Dem\_EventIdType; /\* total number of events = 46 => uint8 sufficient \*/

Example for a multiple

instance driver (e.g. internal and external flash module)

Dem\_SetEventStatus(DemConf\_DemEventParameter\_NVM\_E\_REQ\_FAILED, DEM\_EVENT\_STATUS\_PASSED);

*Configuration*

page id: 9000d

...

File Dem.h:

**Pre-compile time (3)**

**Example 2: Event IDs reported to the Dem** XML configuration file of the NVRAM Manager:

File NvM.c (available as source code):

File Dem\_Cfg.h (generated by Dem configuration tool):

Configuration of modules that are only available as object code

Configuration data shall be captured in external constants. These external constants are

Configuration data shall be captured within external constant structs. The module gets a

pointer to one of those structs at initialization time. The struct can be selected at each

located in a separate file. The module has direct access to these external constants.

Creation of configuration after compilation but before linking.

*Configuration* **Link time (1)**

Link time configuration would be chosen for

**Required implementation**

initialization.

(e.g. IP protection or warranty reasons)

1. One configuration set, no runtime selection

2. 2..n configuration sets, runtime selection possible

**Use cases**

page id: 9000e

#include "Dem\_Cfg.h" /\* for providing access to event symbols \*/

#include "Dem.h" /\* for reporting production errors \*/

Dem\_SetEventStatus(Fls\_WriteFailed[instance], DEM\_EVENT\_STATUS\_FAILED);

DemConf\_DemEventParameter\_FLS\_E\_WRITE\_FAILED\_2};

extern const Dem\_EventIdType Fls\_WriteFailed[];

**Example 1: Event IDs reported to the Dem by a multiple instantiated module (Flash Driver) only available as object code**

const Dem\_EventIdType Fls\_WriteFailed[2] = {DemConf\_DemEventParameter\_FLS\_E\_WRITE\_FAILED\_1,

**Note:** the complete include file structure with all forward declarations is not shown here to keep the example simple.

typedef uint16 Dem\_EventIdType; /\* total number of events = 380 => uint16 required \*/

Specifies that it needs the event symbol FLS\_E\_WRITE\_FAILED for production error reporting.

#define DemConf\_DemEventParameter\_FLS\_E\_ERASE\_FAILED\_0 1U #define DemConf\_DemEventParameter\_FLS\_E\_ERASE\_FAILED\_1 2U #define DemConf\_DemEventParameter\_FLS\_E\_WRITE\_FAILED\_0 3U #define DemConf\_DemEventParameter\_FLS\_E\_WRITE\_FAILED\_1 4U #define DemConf\_DemEventParameter\_NVM\_E\_REQ\_FAILED 5U #define DemConf\_DemEventParameter\_CANSM\_E\_BUS\_OFF 6U

*Configuration* **Link time (2)**

page id: 9000f

...

File Fls\_Lcfg.c:

XML configuration file of the Flash Driver:

File Fls.c (available as object code):

File Dem\_Cfg.h (generated by Dem configuration tool):

as uint16. The Flash Driver uses this type, but is only available as object code.

**Example 2: Event IDs reported to the Dem by a module (Flash Driver) that is available as object code only**

Dem\_EventIdType is also generated depending of the total number of event IDs on this ECU. In this example it is represented

In the contract phase of the ECU development, a bunch of variable types (including Dem\_EventIdType) have to be fixed and

distributed for each ECU. The object code suppliers have to use those types for their compilation and deliver the object code

*Configuration* **Link time (3)**

**Problem**

page id: y000g

**Solution**

using the correct types.

Configuration of data where only the structure is defined but the contents not known during ECU-build time

Reusability of ECUs across different car versions (same application, different configuration), e.g. ECU in a low-cost car

 Implementation requires storing all possibly relevant configuration items in a flashable area and requires pointer dereferencing upon config access. Implementation precludes generation of code, which has impact on performance, code and data size.

Configuration data shall be captured in external constant structs. These external structs are located in a separate memory

Configuration data shall be captured within external constant structs. These external structs are located in a separate memory segment that can be individually reloaded. The module gets a pointer to one of several base structs at initialization time. The

segment that can be individually reloaded. The module gets a pointer to a base struct at initialization time.

Configuration of data that is likely to change or has to be adapted after ECU-build time

version may transmit less signals on the bus than the same ECU in a luxury car version.

*Configuration*

**Use cases**

page id: y000h

**Restrictions**

**Post-build time (1)**

**Required implementation**

Post-build time configuration would be chosen for

(e.g. end of line, during test & calibration)

1. One configuration set, no runtime selection

2. 2..n configuration sets, runtime selection possible

struct can be selected at each initialization.

Compiler Linker

If the configuration data is fix in memory size and position, the module has direct access to these external structs.

Compiler Linker PduR.o

Linker control file

PduR\_PBcfg.o

Direct access

(via reference as given by the pointer parameter of PduR's initialization function)

*Configuration*

**Example 1**

page id: y000i

**Post-build time (2)**

PduR.c

PduR\_PBcfg.c

**selected out of multiple configuration sets during initialization time.**

#include "Can.h" /\* for getting Can\_ConfigType \*/

const Can\_ConfigType MySimpleCanConfig [2] =

Can\_BitTiming = 0xDF,

Can\_AcceptanceMask1 = 0xFFFFFFFF, Can\_AcceptanceMask2 = 0xFFFFFFFF, Can\_AcceptanceMask3 = 0x00034DFF, Can\_AcceptanceMask4 = 0x00FF0000

#include "Can.h" /\* for initializing the CAN Driver \*/

#include "Can.h" /\* for getting Can\_ConfigType \*/

**Required implementation 2: Configuration of CAN Driver that is available as object code only; a configuration set can be** 

Compiler

Linker

Binary file

*Configuration*

**File Can\_PBcfg.c:**

},

{ … }

Can\_Init(&MySimpleCanConfig[0]);

**File Can.c (available as object code):**

void Can\_Init(Can\_ConfigType\* Config)

/\* write the init data to the CAN HW \*/

{ {

};

{

};

**File EcuM.c:**

page id: y000k

**Post-build time (3)**

Different use cases require different kinds of configurability. Therefore the following configuration variants are

Only parameters with "Pre-compile time" configuration are allowed in this variant.

Only parameters with "Pre-compile time" and "Link time" are allowed in this variant.

To allow the implementation of such different use cases in each BSW module, up to 3 variants can be

Within a variant a configuration parameter can be assigned to only ONE configuration class

It is possible and intended that specific configuration parameters are assigned to the same

Parameters with "Pre-compile time", "Link time" and "Post-build time" are allowed in this variant.

 Reprogrammable PDU routing tables in gateway (Post-build time configurable PDU Router required) Statically configured PDU routing with no overhead (Pre-compile time configuration of PDU Router

A variant is a dedicated assignment of the configuration parameters of a module to configuration

 Within a variant a configuration class for different configuration parameters can be different (e.g. Pre-Compile for development error detection and post-build for reprogrammable PDU routing tables

configuration class for all variants (e.g. development error detection is in general Pre-compile time

*Configuration*

provided:

VARIANT-PRE-COMPILE

VARIANT-LINK-TIME

VARIANT-POST-BUILD

**Example use cases:**

specified:

required)

classes

configurable).

**Variants**

page id: y000m

**Memory Layout Example: Post-build configuration**

Description where to find what is an overall agreement:

1. EcuM needs to know all addresses including index

2. The modules (xx, yy, zz) need to know their own start address: in this case: 0x4710, 0x4720 …

3. The start addresses might be dynamic i.e. changes

4. When initializing a module (e.g. xx, yy, zz), EcuM

The module data is agreed locally (in the module) only 1. The module (xx, yy) knows its own start address

2. Only the module (xx, yy) knows the internals of

(to enable the implementer to allocate data section)

variable sizes of the configuration data.

passes the base address of the configuration data (e.g. 0x4710, 0x4720, 0x4730) to the module to allow for

with new configuration

its own configuration

0x4710 &the\_real\_xx\_configuration

0x8000 &xx\_configuration = 0x4710 0x8002 &yy\_configuration = 0x4720 0x8004 &zz\_configuration = 0x4730

0x4720 &the\_real\_yy\_configuration

0x4710 lower = 2 0x4712 upper =7

Xx defines the modules configuration data:

0x8000 &index (=0x8000)

0x4714 more\_data

0x4720 Xx\_data1=0815 0x4722 Yy\_data2=4711

Yy defines the modules configuration data:

0x4724 more\_data

*Configuration*

EcuM defines the index:

…

…

…

page id: y000n

**Memory Layout Example: Multiple configuration sets**

As before, the description where to find what is an

1. The index contains more than one description (FL,

2. There is an agreed variable containing the position

3. Instead of passing the pointer directly there is one

(struct EcuM\_ConfigType \*) &index[selector];

4. Everything else works as in conventional single

selector = CheckPinCombination()

(here the size of an array element is agreed to be

overall agreement

FR,..) in an array

of one description

configuration case.

indirection:

8)

0x8000 &index[] (=0x8000)

0x8000 &xx\_configuration = 0x4710

0x8002 &yy\_configuration = 0x4720

0x8004 &zz\_configuration = 0x4730

0x8008 &xx\_configuration = 0x5000

0x800a &yy\_configuration = 0x5400

0x800c &zz\_configuration = 0x5200

0x8010 &xx\_configuration = …

0x8012 &yy\_configuration = …

0x8014 &zz\_configuration = …

*Configuration*

…

…

…

page id: axcvb

FL

FR

RL

*Table of contents*

1. Architecture

page id: toc03

2. Configuration

2. Partitioning

3. Scheduling

8. Security

**3. Integration and Runtime Aspects**

**1. Mapping of Runnables**

6. Measurement and Calibration

10. Global Time Synchronization

5. Error Handling, Reporting and Diagnostic

4. Mode Management

7. Functional Safety

9. Energy Management

VFB

view

- SW-C

0..\*

Task

1

Implementation/ECU

-view

Runnable

0..\*

0..\*

0..\*

1 0..\*

1 1

OS-Application

1

µC-Core

1

BSW-Ressource (E.g., NV-block)

0..\*

Partition

1

1

*Integration and Runtime Aspects* 

**Mapping of Runnables**

page id: 11eer

 Runnables are the active parts of

Software Components

further entities like OSapplications, Partitions,

Resources which have

µC-Cores and BSW-

to be considered for

They can be executed

concurrently, by mapping them to

different Tasks.

The figure shows

this mapping.

*Table of contents*

1. Architecture

page id: toc03

2. Configuration

**3. Integration and Runtime Aspects**

6. Measurement and Calibration

10. Global Time Synchronization

5. Error Handling, Reporting and Diagnostic

1. Mapping of Runnables

4. Mode Management

7. Functional Safety

9. Energy Management

**2. Partitioning**

3. Scheduling

8. Security

*Integration and Runtime Aspects - Partitioning* 

Memory access violation

Time budget violation

mapping)

Partitioning is implemented by using OS-Applications within the OS

Recovery policies defined individually for each OS-Application

 Further actions required: see example on following slides All BSW modules are placed in privileged OS-Applications

An OS-Application can be configured as restartable or not

Communication across OS-Application boundaries is realized by the IOC

OS-Applications are configured in the ECU configuration:

These OS-Applications should not be restarted or terminated

OS-Application consistency is ensured by the system/platform, for instance for:

OS-Applications can be terminated or restarted during run-time as a result of a detected error:

SW-Cs are mapped to OS-Applications (Consequence: restricts runnable to task

OS-Applications are used as error containment regions:

Permit logical grouping of SW-Cs and resources

**Introduction**

page id: wweev

*Integration and Runtime Aspects - Partitioning* 

SW-C SW-C

SW-C SW-C

SW-C SW-C

SW-C SW-C

SW-C

SW-C

SW-C

SW-C

A violation (error) has occurred in the system (e.g., memory or

The OS-Application is terminated by the OS, cleanup possible

Communication from the OS-Application is stopped (e.g., default

The OS-Application is restarting (integrator code), initial environment for OS-Application setup (init runnables, port values etc)

Decision (by integrator code) to restart the OS-Application

Other OS-Applications remain unaffected

Communication to the OS-Application is stopped

Communication to the OS-Application is stopped

Communication from the OS-Application is stopped

The OS-Application is restarted and up and running

OS-Application internally handles state consistency

timing violation)

values for ports used)

Communication is restored

**Example of restarting OS-Application**

SW-C SW-C

**RTE**

SW-C SW-C

**RTE**

SW-C SW-C

**RTE**

SW-C SW-C

**RTE**

SW-C

SW-C

SW-C

SW-C

page id: wweeu

SW-C SW-C

SW-C SW-C

SW-C SW-C

SW-C SW-C

SW-C

SW-C

SW-C

SW-C

*Integration and Runtime Aspects - Partitioning* 

Executed on protection violation (memory or timing)

Started by OS in case Protection Hook returns Restart

Triggers init runnables for restarted OS-Application

OS acts on decision by inspecting return value

Stopping communication (ComM)

Informing Watchdog, CDDs etc.

APPLICATION\_TERMINATED)

Decides what the action is (Terminate, Restart, Shutdown, Nothing)

Functions for performing cleanup and restart of RTE in OS-Application

Handles communication consistency for restarting/terminated OS-Applications

OS-Applications have states (APPLICATION\_ACCESSIBLE, APPLICATION\_RESTART,

OS provides API to terminate other OS-Applications (for other errors than memory/timing)

Runs in the OS-Application's context and initiates necessary cleanup and restart activities, such as:

**Involved components**

Provided by integrator

Provided by integrator

Updating NvM

Protection Hook

page id: wweet

OsRestartTask

Operating System

RTE

*Integration and Runtime Aspects - Partitioning* 

ProtectionHook

ActivateTask

AllowAccess

TerminateTask

**O S ProtectionHook OSRestartTask RTE BSW modules**

inform the RTE

Trigger cleanup in the BSW partition

Polling end of asynchronous cleanups

request a restart of the partition to the RTE

*R***estart example**

**sd TerminateRestartPartition**

Os-Application state for the considered Partition.

**APPLICATION\_ACTIVE**

**APPLICATION\_RESTARTING**

**APPLICATION\_ACTIVE**

page id: wwees

*Integration and Runtime Aspects - Partitioning* 

An OS-Application can be terminated directly

same way as when restarting an OS-Application

Also for termination, some cleanup may be needed, and this shall be performed in the

SW-Cs may require restart for other reasons than memory or timing violation

A termination/restart can be triggered from a SW-C using the OS service

Example: a distributed application requires restart on multiple ECUs

**Other examples**

page id: wweer

Termination

Error detection in applications

TerminateApplication()

*Table of contents*

1. Architecture

page id: toc03

2. Configuration

2. Partitioning

**3. Scheduling**

8. Security

**3. Integration and Runtime Aspects**

6. Measurement and Calibration

10. Global Time Synchronization

5. Error Handling, Reporting and Diagnostic

1. Mapping of Runnables

4. Mode Management

7. Functional Safety

9. Energy Management

*Integration and Runtime Aspects - Scheduling* 

to optimize the resource consumption

same External Trigger Occurred Event.

Basic Software Scheduler and the RTE are generated together.

that the same OS Task schedules BSW Main Functions and Runnable Entities of

to configure interlaced execution sequences of Runnable Entities and BSW Main functions.

a coordinated switching of a Mode affecting BSW Modules and Application Software

the synchronized triggering of both, Runnable Entities and BSW Main Functions by the

**General Architectural Aspects**

Software Components

Components

This enables

page id: y331a

 Scheduling of the BSW shall be transparent to the system (integrator) Enables reducing the usage of OS resources (Tasks, Resources,...)

Enables interlaced execution sequences of Runnable Entities and BSW Main functions

*Integration and Runtime Aspects - Scheduling*

Assure correct timing behavior of the BSW, i.e., correct interaction of all BSW modules with respect to time

Applied data consistency mechanisms shall be **configured by the ECU/BSW integrator dependent from the configured** 

**Centralize the BSW schedule in the BSW Scheduler configured by the ECU/BSW integrator and generated by the RTE** 

(exceptions: EcuM, Complex Drivers and services: GetCounterValue and GetElapsedCounterValue of OS; MCAL

**Basic Scheduling Concepts of the BSW**

**BSW Scheduling shall**

page id: y331b

**scheduling.**

**Data consistency mechanisms**

ECU wide timing dependencies

Scheduling implications

Eases the integration task

Rationale:

**Single BSW modules do not know about**

**generator together with the RTE**

**Restrict the usage of OS functionality**

Preemptive, non-preemptive, ...

modules may enable/disable interrupts )

Enables applying different data consistency mechanisms

Enables reducing resources (e.g., minimize the number of tasks)

Enables re-using modules in different environments

Most efficient way to implement data consistency

Enables applying different scheduling strategies to schedulable objects

Only the BSW Scheduler and the RTE shall use OS objects or OS services

*Integration and Runtime Aspects - Scheduling*

**BSW Scheduling objects**

n per module

BswTimingEvent

BswBackgroundEvent

BswModeSwitchEvent

the listed BSW Events

**Mode Disabling Dependencies**

disabled in particular modes.

BswModeSwitchedAckEvent

BswOperationInvokedEvent

BswInternalTriggerOccuredEvent

BswExternalTriggerOccuredEvent

The scheduling of Main functions can be

Main functions can be triggered in all layers by

located in all layers

Main functions

page id: y331c

**BSW Events**

**Triggers**

**Scheduling Objects, Triggers and Mode Disabling Dependencies**

Yyy\_MainFunction\_Aaa

Zzz\_MainFunction\_Aaa

Microcontroller

Xxx\_Isr\_Yyy

**RTE**

*Integration and Runtime Aspects - Scheduling*

Logical Architecture (Model) Technical Architecture (Implementation)

 Mapping of scheduling objects to OS Tasks Specification of sequences of scheduling objects within tasks Specification of task sequences Specification of a scheduling strategy ...

**Transformation**

 Restricted concurrency Restricted resources Real data dependencies

OS objects

 Tasks ISRs Alarms

 Resources OS services

Sequences of tasks

...

Dependencies given by restrictions

Sequences of scheduling objects within tasks

**Transformation Process**

Ideal concurrency

Scheduling objects

BSW Events

Scheduling Conditions

Sequences of scheduling objects

Trigger

...

Unrestricted resources

Only real data dependencies

page id: y331d

*Integration and Runtime Aspects - Scheduling*

Yyy\_MainFunction\_Aaa();

Zzz\_MainFunction\_Bbb();

Xxx\_MainFunction\_Aaa();

Logical Architecture (Model) Technical Architecture (Schedule Module)

Task1 {

}

...

Yyy\_MainFunction\_Aaa();

Zzz\_MainFunction\_Bbb();

Xxx\_MainFunction\_Aaa();

glue code

glue code

 Mapping of scheduling objects to OS Tasks Specification of sequences of scheduling objects within tasks

**Transformation**

**Transformation Process – Example 1**

page id: yqqq1

*Integration and Runtime Aspects - Scheduling*

Xxx\_MainFunction\_Bbb();

Yyy\_MainFunction\_Bbb();

Logical Architecture (Model) Technical Architecture (Schedule Module)

Task2 {

Task3 {

}

}

...

...

...

Yyy\_MainFunction\_Bbb();

...

Xxx\_MainFunction\_Bbb();

Mapping of scheduling objects to OS Tasks

**Transformation**

**Transformation Process – Example 2**

page id: yqqq2

*Integration and Runtime Aspects - Scheduling*

Xxx\_Module

Xxx\_MainFunction();

Yyy\_Module

Yyy\_MainFunction();

XYZ resource

Logical Architecture (Model) Technical Architecture (Schedule Module)

 Access to resources by different and concurrent entities of the implemented technical architecture (e.g., main functions and/or other functions of the same module out of different task contexts)

Yyy\_ AccessResource(); ?

Data consistency strategy to be used: Sequence, Interrupt blocking, Cooperative Behavior, Semaphores (OSEK Resources), Copies of ...

**Transformation**

**Data Consistency – Motivation**

page id: yqqq3

Data consistency is ensured by: Interrupt blocking

**Transformation**

*Integration and Runtime Aspects - Scheduling*

Logical Architecture (Model)/

Technical Architecture (Schedule Module)

Xxx\_MainFunction();

Xxx\_Module

Yyy\_MainFunction();

Task2

Task1

XYZ resource

Yyy\_ AccessResource();

page id: yqqq4

**Data Consistency – Example 1 – "Critical Sections" Approach**

Implementation of Schedule Module

DisableAllInterrupts

EnableAllInterrupts

#define SchM\_Enter\_<mod>\_<name> \

#define SchM\_Exit\_<mod>\_<name> \

<access\_to\_shared\_resource>

<access\_to\_shared\_resource>

SchM\_Enter\_Xxx\_XYZ();

SchM\_Exit\_Xxx\_XYZ();

SchM\_Enter\_Yyy\_XYZ();

SchM\_Exit\_Yyy\_XYZ();

Yyy\_AccessResource() {

Yyy\_MainFunction() {

...

...

...

...

}

}

Data consistency is ensured by: Sequence

**Transformation**

*Integration and Runtime Aspects - Scheduling*

Logical Architecture (Model)/

Technical Architecture (Schedule Module)

Xxx\_MainFunction();

Xxx\_Module

Yyy\_MainFunction();

Task2

Task1

XYZ resource

Yyy\_ AccessResource();

page id: yqqq5

**Data Consistency – Example 1 – "Critical Sections" Approach**

Implementation of Schedule Module

/\* nothing required \*/

/\* nothing required \*/

#define SchM\_Enter\_<mod>\_<name> \

#define SchM\_Exit\_<mod>\_<name> \

SchM\_Enter\_Xxx\_XYZ();

SchM\_Exit\_Xxx\_XYZ();

SchM\_Enter\_Yyy\_XYZ();

SchM\_Exit\_Yyy\_XYZ();

<access\_to\_shared\_resource>

<access\_to\_shared\_resource>

Yyy\_AccessResource() {

Yyy\_MainFunction() {

...

...

...

...

}

}

*Integration and Runtime Aspects*

active mode

page id: y331e

**Mode Communication / Mode Dependent Scheduling**

scheduling of runnables of software components.

switch requests to the BSW Scheduler

The mode dependent scheduling of BSW Modules is identical to the mode dependent

A mode manager defines a Provide ModeDeclarationGroupPrototype in its Basic

Software Module Description, and the BSW Scheduler provides an API to communicate mode

A mode user defines a Required ModeDeclarationGroupPrototype in its Basic Software

Module Description. On demand the BSW Scheduler provides an API to read the current

If the Basic Software Module Description defines Mode Disabling Dependencies, the BSW

Scheduler suppresses the scheduling of BSW Main functions in particular modes.

*Table of contents*

1. Architecture

page id: toc03

2. Configuration

2. Partitioning

3. Scheduling

8. Security

**3. Integration and Runtime Aspects**

1. Mapping of Runnables

**4. Mode Management**

7. Functional Safety

9. Energy Management

6. Measurement and Calibration

10. Global Time Synchronization

5. Error Handling, Reporting and Diagnostic

BSW Modes

Depending on vehicle modes, applications may be active or inactive and thus be in different

Vice versa, the operational state of certain applications may cause vehicle mode changes.

Depending on vehicle and application modes, the BSW modes may change, e.g. the

communication needs of an application may cause a change in the BSW mode of a

Vice versa, BSW modes may influence the modes of applications and even the whole

vehicle, e.g. when a communication network is unavailable, applications that depend on it

Vehicle Modes

Application Modes

Influence each other

1 2 3

1 2 3

1 2 3

1 2 3

1 2 3

1 2 3

Influence each other Influence each other

1 2 3

*Integration and Runtime Aspects* 

Every system contains Modes at

ECUs with local BSW modes.

**Relation of Modes:**

other.

Therefore:

application modes.

communication network.

page id: q222b

**Vehicle and application mode management (1)** 

different levels of granularity. As shown

and several applications with modes and

in the figure, there are vehicle modes

Modes at all this levels influence each

may change into a limp-home mode.

*Integration and Runtime Aspects* 

**Processing of Mode Requests**

page id: q222e

**Vehicle and application mode management (2)** 

control the BSW locally based on the results.

managers that switch different Modes.

switch always a local service.

The basic idea of vehicle mode management is to distribute and arbitrate mode requests and to

for its local mode users and controls the BSW. Of course there can also be multiple mode

The mode request is a "normal" sender/receiver communication (system wide) while the mode

Mode Requester

This implies that in each OS-Application, there has to be a mode manager that switches the modes

Mode Request

Mode Manager

Mode Manager

Mode Switch

Mode Switch Mode User

Mode User

Receiver communication (SchMWrite, SchMRead).

SW-Cs may only communicate to local BSW.

BswM

Mode Request Distribution + Mode Handling

Mode Control

The distribution of mode requests is performed by the RTE and the RTE also implements

**Microcontroller (µC)**

The major part of the needed functionality is

in the BSW, it is present in every OS-

well as the controlled BSW modules.

placed in the Basic Software Mode Manager (BswM for short). Since the BswM is located

Application and local to the mode users as

RTE

Application Layer

System Services

 E.g. for vehicle modes, a mode request originates from one central mode requestor SW-C and has to be received by the BswMs in many ECUs. This is an exception of the rule that

BswMs running in different OS-Applications can propagate mode requests by Sender-

*Integration and Runtime Aspects* 

**Layer Functionality per module**

Mode Arbitration SW-C

Mode Arbitration

page id: q222c

**RTE**

**BSW**

**App**

**Vehicle and application mode management (3)** 

the handling of mode switches.

BswM

**Mode Arbitration**

> Mode arbitration overrides the request for mode A with mode A´.

action list Action list

Mode request distribution

Mode requesting SW-C

**1**: request mode A

**2**: execute associated RTE

**3**: switch mode A´

Applications

**Mode Control**

Local mode handling

RteSwitch(mode A´)

Action 1

Action 2

…

Mode using SW-C

*Integration and Runtime Aspects* 

**Mode Processing Cycle**

action list.

page id: q222d

**Vehicle and application mode management (4)** 

The mode requester SW-C requests mode

rule triggers, it executes the corresponding

A through its sender port. The RTE distributes the request and the BswM receives it through its receiver port.

The BswM evaluates its rules and if a

When executing the action list, the BswM

to inform the mode users about the

requester can register to receive the

The mode requests can originate from

Note that the mode requestor can only

sent out to multiple OS-Applications.

Any SW-C, especially the mode

mode switch indication.

may issue a (configurable optional) RTE call to the mode switch API as a last action

arbitration result, e.g. the resulting mode A'.

local and remote ECUs or OS-Applications.

receive the mode switch indications from the local BswM, even if the requests are

**5. Error Handling, Reporting and Diagnostic**

*Table of contents*

1. Architecture

page id: toc03

2. Configuration

2. Partitioning

3. Scheduling

8. Security

**3. Integration and Runtime Aspects**

6. Measurement and Calibration

10. Global Time Synchronization

1. Mapping of Runnables

4. Mode Management

7. Functional Safety

9. Energy Management

Example 1: EEPROM cell is not writable any more

Example 2: Using not initialized data

Example 1: CAN receive buffer overflow

Example 2: time-out for receive messages

Example 2: Output voltage of sensor out of specified range

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic* 

Root cause: Damage, failure or 'value out of range', detected by software

Example 1: wrong API parameter (EEPROM target address out of range)

Root cause: Wrong software or system design, because software itself can never fail.

**Error Classification (1)**

Hardware errors / failures

**Types of errors**

page id: 09op0

Software errors

System errors

of these errors can be done optionally in integrator code.

alternatives selectable by this integrator code.

Production Errors / Extended Production Errors

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic*

Development errors are software errors. They shall be detected like assertions and fixed during

Runtime errors are systematic software errors. They indicate severe exceptions that hinder correct

these faults can be done optionally in integrator code. The detecting module may offer behavioral

development phase. The detection of errors that shall only occur during development can be switched off per module for production code (by static configuration namely preprocessor switches). The according API is specified within AUTOSAR, but the functionality can be chosen/implemented by the developer according

execution of the code. The monitors may stay in code even for a deployed systems. Synchronous handling

Transient faults occur in hardware e. g. by passage of particles or thermal noise. Synchronous handling of

Those errors are stored in fault memory for repair actions in garages. Their occurrence can be anticipated and cannot be avoided in production code. Production errors have a detection and a healing condition.

**Error Classification (2)**

Development Errors

to specific needs.

Runtime Errors

Transient Faults

**Error Classes**

page id: nji99

**Via central Error Function (AUTOSAR Diagnostic Event Manager)**

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic* 

For logging and tracing errors during product development. Can be switched off for production code.

**Each application software component (SW-C) can report errors to Diagnostic Event Manager (Dem).**

**There are several alternatives to report an error (detailed on the following slides):**

Inform the caller about success/failure of an operation.

**Via central Error Hooks (Default Error Tracer, Det)**

**Via central Callouts (Default Error Tracer, Det)**

For error reaction and logging in series (production code)

For handling errors during product life time.

Inform the caller about failure of an operation

**Via statically definable callback function (notification)**

**Error Reporting – Alternatives**

**Via API**

page id: g7zre

Life cycle: development production After production

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic* 

**Basic Software**

**ECU Hardware**

**AUTOSAR Runtime Environment (RTE)**

**Application Layer**

End to End Communication

Diagnostic Event Manger (Dem) and Function Inhibition

Manager (FiM)

(E2E)

**Mechanism in relation to AUTOSAR layers and system life time**

Default Error Tracer

(Det)

Diagnostic

and Trace

Watchdog (Wdg)

Log

(Dlt)

page id: tegz7

Write Operation to EEPROM was not successful: EEP\_E\_WRITE\_FAILED

General error (service not accepted): EEP\_E\_NOT\_OK

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic* 

If different errors have to be distinguished for production code, own return types have to be

defined. Different errors shall only be used if the caller can really handle these. Specific

development errors shall not be returned via the API. They can be reported to the Default

Informs the caller about failure of an operation by returning an error status.

**Error Reporting via API**

**Error reporting via API**

Success: E\_OK (value: 0)

Failure: E\_NOT\_OK (value: 1)

**Basic return type**

page id: yaq12

**Specific return type**

Error Tracer (Det).

Success: EEP\_E\_OK

Example: services of EEPROM driver

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic* 

The Diagnostic Event Manager is a standard AUTOSAR module which is always available in production code

The Default Error Tracer is mainly intended for handling errors during development time but also for handling systematic errors in production code. Within the Default Error Tracer many mechanisms are possible, e.g.:

The detection and reporting of development errors to the Default Error Tracer can be statically switched on/off per module (preprocessor switch or different object code builds of the module) but not for Runtime errors.

Those errors have a defined reaction depending on the configuration of this ECU, e.g.:

**Error Reporting – Introduction**

For reporting production / series errors.

Writing to error memory

Notification of SW-Cs

page id: oiuzt

Count errors

Infinite Loop, Breakpoint

**Error reporting via Diagnostic Event Manager (Dem)**

Disabling of ECU functions (e.g. via Function Inhibition Manager)

and whose functionality is specified within AUTOSAR.

Send error information via serial interface to external logger

**Error reporting via Default Error Tracer (Det)**

Write error information to ring buffer in RAM

For reporting development/runtime errors.

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic* 

Each BSW Module declares all production code relevant error variables it needs as "extern"

const Dem\_EventIdType DemConf\_DemEventParameter\_CANSM\_E\_BUS\_OFF=7U; or #define DemConf\_DemEventParameter\_CANSM\_E\_BUS\_OFF ((Dem\_EventIdType)7))

file with global constant variables that are expected by the SW modules (e.g.

**Problem**: the error IDs passed with this API have to be ECU wide defined, have to be statically defined and have to occupy a

compact range of values for efficiency reasons. Reason: The Diagnostic Event Manager uses this ID as index for accessing

Consecutive error numbers Error manager can easily access ROM arrays where handling and reaction of errors is

 Each BSW Module stores all error variables that it needs in the ECU configuration description (e.g. CANSM\_E\_BUS\_OFF) The configuration tool of the Diagnostic Event Manager parses the ECU configuration description and generates a single

The reaction to the errors is also defined in the Error Manager configuration tool. This configuration is project specific.

**Diagnostic Event Manager – Diagnostic Error Reporting**

The **Diagnostic Event Manager** has the following API: Dem\_SetEventStatus(EventId, EventStatus)

Source and object code compatible

Tool support required

defined

**Error numbering concept: XML based error number generation**

Single name space for all production relevant errors

**API**

page id: fghjk

ROM arrays.

*Properties:*

*Process:*

All Error-IDs have to be specified in the BSW description.

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic* 

Det\_ReportError(uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId)

The Module ID contains the AUTOSAR module ID from the Basic Software Module List.

software specification, they have to be documented in the module documentation.

The **Default Error Tracer** has the following API for reporting development errors (runtime errors and transient faults use identical

As the range is 16 Bit, future extensions for development error reporting of application SW-C are possible. The Basic SW

The Instance ID represents the identifier of an indexed based module starting from 0. If the module is a single instance

The API-IDs are specified within the software specifications of the BSW modules. They can be #defines or constants

The Error IDs are specified within the software specifications of the BSW modules. They can be #defines defined in the

If there are more errors detected by a particular software module which are not specified within the AUTOSAR module

**Default Error Tracer – Example: Development Error Reporting**

**API**

page id: ki87z

APIs with different names):

uses only the range from 0..255.

module it shall pass 0 as an instance ID.

defined in the module starting with 0.

**Error numbering concept**  ModuleId (uint16)

InstanceId (uint8)

ApiId (uint8)

ErrorId (uint8)

module's header file.

individual log and trace messages can be enabled/disabled and

Log levels can be controlled individually by back channel.

Dlt is available during development and production phase,

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic* 

The module **Diagnostic Log and Trace (Dlt)** collects log messages and converts them into a standardized format. The Dlt module forwards the data to the PduR, which sends it to the

logging of errors, warnings and info messages from AUTOSAR SW-Cs, providing a

gathering all log and trace messages from all AUTOSAR SW-Cs in a centralized

access over standard diagnosis or platform specific test interface is possible and

security mechanisms to prevent misuse in production phase are provided.

**Diagnostic Log and Trace (1)**

Logging

page id: yecvb

Tracing

Control

Generic

configured communications bus.

Therefore the Dlt provides the following functionalities:

AUTOSAR service component (Dlt) in the BSW,

standardized AUTOSAR interface,

logging of messages from Det and

logging of messages from Dem.

of RTE activities

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic* 

4

**RTE**

**SW-C Application Layer**

2

CAN / Flexray / Ethernet / Serial

Diagnostic Log and Trace

3

1

**Diagnostic Log and Trace (2)**

page id: dxcvb

(1) A **SW-C** is generating a log

provided by Dlt

analysis

**The Dlt communication module is enabled by an external client.**

to Dlt by calling the Interface

(2) Dlt implements the Dlt protocol

to the communication bus

(3) Dlt sends the encoded log message

(4) An external Dlt client collects the log message and provides it for later

message. The log message is sent

message ID is statically fixed at development or configuration time.

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic* 

Dlt\_SendLogMessage(Dlt\_SessionIDType **session\_id**, Dlt\_MessageLogInfoType **log\_info**, uint8

Session ID is the identification number of a log or trace session. A session is the logical entity of the source of log or trace messages. If a SW-C is instantiated several times or opens several ports to Dlt, a new session with a new Session ID for every instance is used. A SW-C additionally can have several log or trace sessions if it has several ports opened

Application ID is a short name of the SW-C. It identifies the SW-C in the log and trace message. Context ID is a user defined ID to group log and trace messages produced by a SW-C to distinguish functionality. Each Application ID can

Messaged ID is the ID to characterize the information, which is transported by the message itself. It can be used for identifying the source (in source code) of a message and shall be used for characterizing the payload of a message. A

own several Context IDs. Context ID's are grouped by Application ID's. Both are composed by four 8 bit ASCII

Contain the log or trace data it self. The content and the structure of this provided buffer is specified by the Dlt

Normally the **log\_data** contains only contents of not fixed variables or information (e.g. no static strings are transmitted). Additionally a description file shall be provided. Within this file the same information for a log messages associated with the Message ID are posted. These are information how to interpret the **log\_data** buffer and what fixed entries belonging to a log

**Diagnostic Log and Trace (3)**

**Log message identification :**

uint16 **log\_data\_length**)

**log\_info contains:**

characters. **Message ID**

**log\_data**

**Description File**

message.

**Application ID / Context ID**

transmission protocol.

**session\_id**

to Dlt.

The **Diagnostic Log and Trace** has syntactically the following API:

**API**

page id: k387z

\***log\_data**,

*Table of contents*

1. Architecture

page id: toc03

2. Configuration

2. Partitioning

3. Scheduling

8. Security

**3. Integration and Runtime Aspects**

5. Error Handling, Reporting and Diagnostic

**6. Measurement and Calibration**

10. Global Time Synchronization

1. Mapping of Runnables

4. Mode Management

7. Functional Safety

9. Energy Management

*Integration and Runtime Aspects - Measurement and Calibration*

AUTOSAR COM

**XCP Protocol** I-PDU

**RTE**

Signals

PDU Router

I-PDU

I-PDU

I-PDU

Diagnostic Log and Trace

Diagnostic Communication Manager

Bus Interface(s) (or Socket Adaptor on ethernet)

AUTOSAR Tp

I-PDU

IPDU Multiplexer

**XCPonFr / XCPonCAN / XCPonTCP/IP / Interfaces**

Bus Driver(s)

N-PDU

L-PDU

I-PDU<sup>1</sup>

Communication HW Abstraction

N-PDU

Communication Drivers

NM Module

**XCP is an ASAM standard for calibration** purpose of an ECU.

*XCP*

access)

switching

**XCP** within AUTOSAR provides

Synchronous data acquisition

Synchronous data stimulation

Flash Programming for ECU

development purposes

Online memory calibration (read / write

Calibration data page initialization and

the following basic **features**:

page id: y0099

*Table of contents*

1. Architecture

page id: toc03

2. Configuration

2. Partitioning

3. Scheduling

8. Security

**3. Integration and Runtime Aspects**

6. Measurement and Calibration

10. Global Time Synchronization

5. Error Handling, Reporting and Diagnostic

1. Mapping of Runnables

4. Mode Management

**7. Functional Safety**

9. Energy Management

**Microcontroller Drivers**

**Onboard Device Abstraction**

**System Services Memory Services**

H3

IOC

Receiver 1

E2E protection wrapper

*Integration and Runtime Aspects – Safety End to End (E2E) Communication Protection*

Direct function call

**Microcontroller 1 / ECU 1**

**Memory Hardware Abstraction**

**Memory Drivers I/O Drivers**

**Communication Drivers**

**Communication Hardware Abstraction**

**Communication Services**

**OS-Application 1** Sender

> E2E protection wrapper

> > S3

**CDD**

S2 communication between cores

Receiver 2

H1

RTE int. wrapper

**Microcontroller 2 / ECU 2**

**Typical sources of interferences, causing errors detected by E2E** 

S1. Error in mostly generated RTE, S2. Error in partially generated and partially hand-coded COM S3. Error in network stack S4. Error in generated IOC or OS

H3. Microcontroller failure during context switch or on the

**protection:**

SW-related sources:

HW-related sources: H1. Failure of HW network H2. Network electromagnetic

interference

H2

**I/O Hardware Abstraction**

Direct function call

S1

**Libraries**

Lib

E2E

page id: yxcvb

**Wrapper Approach – Overview**

Direct function call

**OS-Application 2**

S4

**RTE**

The wrapper function is a part of Software Component and is preferably generated.

or local in RTE

7. Invoke RTE read - RTE\_Read\_<p>\_<o>() to get

**OS-Application 2**

9. Consume safe data elements

6. Invoke safe read do get the

E2EWRP\_Read\_<p>\_<o>()

the data element

corresponding E2E protection wrapper function. The wrapper function invokes AUTOSAR E2E Library.

arrays are put without any alterations in COM I-PDUs.

data element -

**Wrapper Approach – Logic**

Receiver 1

E2E protection wrapper

internally the RTE function.

page id: yx3vb

**Libraries**

E2E

Lib

Notes:

8. Call E2E check on array - E2E\_P0xCheck()

*Integration and Runtime Aspects – Safety End to End (E2E) Communication Protection*

Application logic Application logic

**AUTOSAR Runtime Environment (RTE)**

3. Call E2E protect on array – E2E\_P0x\_Protect()

5. RTE communication (intra or inter ECU), either through COM, IOC,

For each RTE Write or Read function that transmits safety-related data (like Rte\_Write\_<p>\_<o>()), there is the

The wrapper function has the same signature as the corresponding RTE function, just instead of Rte\_ there is E2EPW\_.

The E2EPW\_ function is called by Application logic of SW-Cs, and the wrapper does the protection/checks and calls

For inter-ECU communication, the data elements sent through E2E Protection wrapper are be byte arrays. The byte

**OS-Application 1**

request -

transmit the data element

1. Produce safe data elements

2. Invoke safe transmission

E2EWRP\_Write\_<p>\_<o>()

4. Invoke RTE - RTE\_Write\_<p>\_<o>() to

Sender 1

E2E protection wrapper

*Integration and Runtime Aspects – Safety End to End (E2E) Communication Protection*

The E2E wrapper approach involves technologies that are not subjected to the AUTOSAR

standardized by AUTOSAR). Hence, new projects (without legacy constraints due to carry-

standard and is superseded by the superior E2E transformer approach (which is fully

over parts) shall use the fully standardized E2E transformer approach.

169 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Wrapper Approach – Caveat**

NOTE:

page id: yx3vc

*Table of contents*

1. Architecture

page id: toc03

2. Configuration

2. Partitioning

3. Scheduling

**8. Security**

**3. Integration and Runtime Aspects**

6. Measurement and Calibration

10. Global Time Synchronization

5. Error Handling, Reporting and Diagnostic

1. Mapping of Runnables

4. Mode Management

7. Functional Safety

9. Energy Management

*Integration and Runtime Aspects – Secure Onboard Communication*

**Overview - Message Authentication and Freshness Verification**

**MAC generation** 

**full MAC (128 Bit)**

**MAC**

Secured I-PDU Secured I-PDU

**Authentic I-PDU**

**Receiver**

**RTE**

**Application Layer**

**FV**

**MAC**

**Last rcv counter**

**Monotonic counter sync**

**MAC verification** 

**FV**

**OK**

**NOK**

**Authentic I-PDU**

**Secret key K**

**Truncation**

**Secret key K**

page id: soc72

**Sender**

**RTE**

**Authentic I-PDU**

**Input data (arbitrary length)**

**Application Layer**

**Monotonic** 

MAC: Message Authentication Code FV: Freshness Counter Value

**counter FV**

**Authentic I-PDU**

**FV**

**MAC**

171 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

SecOC BSW

*Integration and Runtime Aspects – Secure Onboard Communication*

Communication Services

**Integration as communication service**

AUTOSAR COM

page id: soc73

PDU Router

TP FrTp CanTp

**Routing Table**

FrIf CanIf

SecOC BSW:

(for/from lower layer)

layer modules

configuration

secured I-PDUs

**Upper Layer SW Module (e.g. COM)**

**PDUR**

**Lower Layer Communication Modules (e.g. CanIf, CanTp)**

adds/verifies authentication information

realizes interface of upper and lower

maintains buffers to store and modify

Secured I-PDU

Information Authentic I-PDU

**SecOC (Secure Onboard Communication)**

Authentication

Authentic I-PDU

is addressed by PduR routing

**Crypto Services**

**Key & Counter Management SW-C**

Crypto Service Manager **System Services**

Diagnostic Event Manager

PDU-Routing

Cryptographic Services

Key & Counter Management Services

Key Management

Error Reporting

(optional)

173 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

SecOC BSW

**RTE**

*Integration and Runtime Aspects – Secure Onboard Communication*

Communication Services

**Integration with other services**

**SW-C**

AUTOSAR COM

page id: soc74

PDU Router

TP FrTp CanTp

**Routing Table**

FrIf CanIf

*Table of contents*

1. Architecture

page id: toc03

2. Configuration

2. Partitioning

3. Scheduling

8. Security

**3. Integration and Runtime Aspects**

6. Measurement and Calibration

10. Global Time Synchronization

5. Error Handling, Reporting and Diagnostic

1. Mapping of Runnables

4. Mode Management

7. Functional Safety

**9. Energy Management**

*Energy Management*

**Partial Networking** 

**ECU Degradation**

The goal of efficient energy management in AUTOSAR is to provide mechanisms for power

Allows for turning off network communication across multiple ECUs in case their provided

Uses NM messages to communicate the request/release information of a partial network

**functions** are not required under certain conditions. Other ECUs can continue to

AUTOSAR R3.2 and R4.0.3 support only Partial Networking.

175 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

communicate on the same bus channel.

cluster between the participating ECUs.

Allows to switch of peripherals.

saving, especially while **bus communication is active** (e.g. charging or clamp 15 active)**.**

**Introduction**

page id: eep2q

**Physical CAN Bus**

**ECU A**

**1**

page id: eep3e

**1**

**2**

**ECU B**

**ECU C**

**2**

**2**

**ECU D**

**Partial Network Cluster 1**

**Partial Network Cluster 2**

**Example scenario of a partial network going to sleep**

**Initial situation:**

Both PNCs are active.

**This is what happens:**

associated with PNC 2.

ECU "A" is not affected at all.

be shutdown.

PNC 1.

176 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

PNC 2 is only requested by ECU "C".

ECU "C" can release PNC 2.

ECUs "A" and "B" are members of Partial Network Cluster (PNC) 1.

All functions of the ECUs are organized either in PNC 1 or PNC 2.

The function requiring PNC 2 on ECU "C" is terminated, therefore

ECUs "C" and "D" are no longer participating in any PNC and can

ECU "B" still participates in PNC 1. That means it remains awake

and continues to transmit and receive all signals associated with

ECU "B" ceases transmission and reception of all signals

ECUs "B", "C" and "D" are members of PNC 2.

ECU "C" stops requesting PNC 2 to be active.

A significant part of energy management is about mode handling. For the terms

components that are required to realize one or more vehicle functions.

a given time and requests or releases communication accordingly.

177 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Virtual Function Cluster (VFC):** groups the communication on port level between SW-

**VFC-Controller:** Special SW-component that decides if the functions of a VFC are required at

 **Partial Network Cluster (PNC):** is a group of system signals necessary to support one or more vehicle functions that are distributed across multiple ECUs in the vehicle network.

This represents the system view of mapping a group of buses to one ore more VFCs.

This is the logical view and allows for a reusable bus/ECU independent design.

**Conceptual terms**

page id: eep3c

**Vehicle Mode**,

**Application Mode** and

**Basic Software Mode**

see chapter 3.4 of this document.

releases is still supported.

communication after a wake-up.

slave bus as described above

Partial Networking (PN) is currently supported on CAN and FlexRay buses.

A VFC can be mapped to any number of PNCs (including zero)

FlexRay is only supported for requesting and releasing PNCs.

178 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

LIN and CAN slave buses (i.e. CAN buses without network management) can be activated\*

To wake-up a PN ECU, a special transceiver HW is required as specified in ISO 11898-5.

using PN but no wake-up or communication of PN information are supported on those buses

The standard wake-up without special transceiver HW known from previous AUTOSAR

 The concept of PN considers a VFC with only ECU-internal communication by mapping it to the internal channel type in ComM as there is no bus communication and no physical

J1939 and PN exclude each other, due to address claiming and J1939 start-up behaviour

J1939 need to register first their address in the network before they are allowed to start

A J1939 bus not using address claiming can however be activated using PN as a CAN

FlexRay nodes cannot be shut down since there is no HW available which supports PN.

\* All nodes connected to the slave buses are always activated. It is not possible only to activate a subset of the nodes.

**Restrictions**

page id: eep3r

PNC

Restrictions for CAN

Restrictions on FlexRay

SW-C 2

SW-C 1

page id: eep3m

**ECU Hardware**

**Basic Software**

**RTE**

SW-C 2

SW-C 1

**Mapping of Virtual Function Cluster to Partial Network Cluster**

SW-C 3

SW-C 4

> SW-C 5

SW-C 6

SW-Component of VFC1

SW-Component of VFC2

SW-Component of VFC3

VFC1 VFC2 VFC3

PNC1 PNC2

• Here both Partial Networks map to one CAN bus.

• One Partial Network can also span more than one bus.

PNC1 PNC2

CAN

SW-C 7

Communication Port CompositionType

**ECU Hardware**

**RTE**

SW-C 7

**Mapping of VFC on PNC**

SW-C 6

**Basic Software**

179 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**ECU Hardware**

**PNC1 PNC2**

**Basic Software**

**RTE**

SW-C 4

ECU A ECU B ECU C

SW-C 5

SW-C 3

**CAN Bus**

**Application Layer**

page id: eep3b

*Energy Management – Partial Networking*

I-PDU GroupSwitch

**Involved modules – Solution for CAN**

• Coordination of I-PDU group switching • Start / stop I-PDU-groups

**System Services**

**Communication Services**

• Exchange PNC request / release information between NM and ComM via NM user data • Enable / disable I-PDU-groups

**Communication Hardware Abstraction**

180 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

startup

**RTE ComM\_User**

**Mode request**

• Filter incoming NM messages

• Collect internal and external PNC requests

• Send out PNC request infocmation in NM user data • Spontaneous sending of NM messages on PNC

**SW-C SW-C**

**or**

**BswM ComM**

ComM\_UserRequest

PNC states

information

**COM NmIf**

PNC request/release

Trigger Transmit

**Request**

**PduR CanNm CanSM**

**CanIf**

Network

Request Request

• VFC to PNC to channel

release of PNCs) • Indication of PN states

• PNC management (request /

translation

ComMode

**CanTrcv**

**Complex Drivers**

**Application Layer**

page id: eep5b

**System Services**

**RTE**

**I/O Hardware Abstraction**

**I/O Drivers**

**OS BswM** Control core HALT

181 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

*Energy Management – ECU Degradation*

**Involved modules – Solution for I/O Drivers**

**SW-C SW-C**

**Mode request**

**IOHwA**

Prepare / Enter power state Notify power state ready

Switch power state

**Adc**

**Pwm**

*Energy Management – ECU Degradation*

ECU Degradation is currently supported only on MCAL drivers Pwm and Adc.

concept (but still remain available as specific MCU driver configurations).

Clock modifications as a means of reducing power consumption are not in the scope of the

Core HALT and ECU sleep are considered mutually exclusive modes.

182 Document ID 53 : AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Restrictions**

page id: eep5r

*Table of contents*

1. Architecture

page id: toc03

2. Configuration

2. Partitioning

3. Scheduling

8. Security

**3. Integration and Runtime Aspects**

6. Measurement and Calibration

**10. Global Time Synchronization**

5. Error Handling, Reporting and Diagnostic

1. Mapping of Runnables

4. Mode Management

7. Functional Safety

9. Energy Management

*Integration and Runtime Aspects – Global Time Synchronization* 

networks.

Time provision

Time gateway

protocol.

Time base status

Use-case examples:

Sensor data fusion

Cross-ECU logging

**StbM** provides the following **features**:

**CanTSyn / FrTSyn / EthTSyn** provides the network-specific time synchronization

EthTSyn provides additionally a rate-

correction and latency calculation.

page id: gtsc5

**Global Time Synchronization** provides synchronized time base(s) over multiple in-vehicle

OS

Can Driver

GeneralPurpose-PDU

CanIf FrIf EthIf

Fr Driver AUTOSAR COM

Signals

**RTE**

**StbM**

PDU Router

I-PDU

I-PDU

N-PDU

I-PDU<sup>1</sup>

AUTOSAR Tp

GPT Driver

I-PDU

IPDU Multiplexer

L-PDU

Eth Driver

**CanTSyn** Module

Datagram

TcpIp

SoAd

**FrTSyn EthTSyn**

GeneralPurpose-PDU

Communication HW Abstraction

Communication Drivers

N-PDU

I-PDU

Diagnostic Communication Manager

NM