Layered Software Architecture

AUTOSAR Classic Platform

R22

2 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 53

**Document Title** Layered Software Architecture

Management ➢ Editorial changes

**Date Release Changed by Change Description**

Release

Release

Release

Release

Release

Release

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

**Document Change HistoryM**

Management ➢ Incorporated draft concept for new Memory Driver and Memory Access

Management ➢ Removed Pretended Networking ➢ Added caveats for E2E Protection Wrapper ➢ Layer Interaction Matrix: Allow Crypto Driver to access Memory Services

➢ Changed Document Status from Final to published

Management ➢ Adopting LIN Slave Support, LinNm removed ➢ New Concepts: Key Management, 1s t draft of MCAL Multicore Distribution ➢ Editorial changes

NV data handling enhancement

➢ Editorial changes

Management ➢ Incorporated new concepts for Vehicle-2-X Data Manager, MACsec, CAN XL, DDS, Secured Time Synchronization, Vehicle-2-X Support for China

➢ Incorporated new concepts for Intrusion Detection System Manager, CP Software Clusters

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

R22

3 of 193

-11 Document ID 53 :

Management ➢ Incorporated new concepts for Atomic multicore safe operations, Signal-service-translation,

**Date Release Changed by Change Description**

Release

Release

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

**Document Change History**

Transport Protocol, DLT rework ➢ Removed obsolete Dbg module

➢ Editorial changes

Management ➢ Editorial changes

Management ➢ Incorporated new 4.3 concepts for Crypto Stack, Vehicle-2-X Communication, SOME/IP

R22

4 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Date Release Changed by Change Description**

Release

Release

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

**Document Change History**

➢ Introduction of new error classification

Administration ➢ Clarification of partial network support for CAN/LIN slave. ➢ New Ethernet stack extensions

➢ Changed handling of Production Errors

➢ Fixed minor typography issues

➢ Fixed various typography and layout issues

➢ Added Crypto Service Manager to System Services

➢ Corrected examples regarding DEM symbol generation

➢ Corrected CDD access description for EcuM on slide "11123"

➢ Clarification of term AUTOSAR-ECU on slide "94jt1"

➢ Revised presentation of J1939 and added new J1939 modules

➢ Added new modules: "Output Compare Unit Driver" and " ime Service"

Administration ➢ Added a note for the R3-compatibility FlexRay Transport Layer FrArTp on slide "ki890". ➢ Added an overview chapter for energy management and partial networking

➢ Editorial changes

Management ➢ Editorial changes

Management ➢ Incorporated new 4.2 concepts for: Switch Configuration; Sender-Receiver-Serialization;

build ECU-Configuration; Secure-Onboard-Communication; ASIL/QM-Protection

➢ Added new energy management concepts: "Pretended Networking", "ECU Degradation"

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

R22

5 of 193

-11 Document ID 53 :

CAN-FD; Large-Data-COM; E2E-Extension; Global Time Synchronization; Support for Post-

**Date Release Changed by Change Description**

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

**Document Change History**

➢ Corrected DBG description on slide "11231"

◼ Integration and Runtime Aspects

Administration ➢ Updates based on new wakeup/startup concepts ➢ Detailed explanation for post-build time configuration

➢ "Slimming" of LIN stack description

➢ Small layout adaptations made

➢ Document meta information extended

◼ Configuration

➢ Legal disclaimer revised

Administration ➢ Legal disclaimer revised

➢ ICC2 figure

Administration ➢ Added a note regarding support for System Basis Chips on slide "94juq" ➢ Clarification of DBG and DLT text on slide "3edfg"

Administration ➢ The document has been newly structured. There are now 3 main parts: <sup>◼</sup> Architecture

➢ The whole content has been updated to reflect the content of the R 4.0 specifications. ➢ Topics which have bee newly introduced or heavily extended in release 4.0 have been added. E.g.,. Multi-Core Systems, Partitioning, Mode Management, Error Handling,

Reporting and Diagnostic, Debugging, Measurement and Calibration, Functional Safety etc

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

R22

6 of 193

-11 Document ID 53 :

**Date Release Changed by Change Description**

Administration

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1.1 AUTOSAR

2006-01-02 1.0.1 AUTOSAR

2005-05-31 1.0.0 AUTOSAR

**Document Change History**

➢ More updates according to architectural decisions in R2.0

R22

7 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Administration ➢ ICC clustering added. ➢ Document contents harmonized

Rework Of:

Administration ➢ Correct version released

Administration ➢ Initial release

➢ Error Handling

➢ Legal disclaimer revised ➢ Release Notes added

➢ "Advice for users" revised ➢ "Revision Information" added

➢ Scheduling Mechanisms

of the material contained in this work requires a license to such intellectual property rights.

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

**Disclaimer**

publisher.

applications.

**Disclaimer**

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in writing from the

R22

8 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

The work has been developed for automotive applications only. It has neither been developed, nor tested for non-automotive

of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work.

**1. Overview of Software Layers**

3. Content of Software Layers in Multi-Core Systems

4. Content of Software Layers in Mixed-Critical Systems

<sup>19</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

19 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

2. Content of Software Layers

5. Overview of Modules

6. Interfaces: General Rules

3 . Integration and Runtime Aspects

7. Interfaces: Interaction of Layers

8. Overview of CP Software Clusters

*Table of contents* **1 . Architecture**

page id: toc01

2 . Configuration

**Inputs**

*Introduction*

page id: 94jt2

**Purpose and Inputs**

**Purpose of this document**

➢ shows their relationship.

interface descriptions,

themselves.

not meant to be complete in all respects.

Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

20 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

This document is based on specification and requirement documents of AUTOSAR.

The **Layered Software Architecture** describes the software architecture of AUTOSAR:

This document focuses on static views of a conceptual layered software architecture:

➢ it describes in a n top-down approach the hierarchical structure of AUTOSAR software and ➢ maps the Basic Software Modules to software layers and

This document does not contain requirements and is informative only. The examples given are

➢ it does not specify a structural software architecture (design) with detailed static and dynamic

◼ these information are included in the specifications of the basic software modules

*Introduction* 

page id: 94jt1

**Scope and Extensibility**

**Application scope of AUTOSAR**

with enterprise solutions),

➢ Real Time System and

AUTOSAR-ECU instance.

**AUTOSAR extensibility**

➢ further layers cannot be added.

➢ strong interaction with hardware (sensors and actuators),

➢ program execution from internal or external flash memory.

The AUTOSAR Software Architecture is a generic approach:

➢ standard modules can be extended in functionality, while still being compliant,

➢ connection to vehicle networks like CAN, LIN, FlexRay or Ethernet,

Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

➢ non-standard modules can be integrated into AUTOSAR-based systems as Complex Drivers and

AUTOSAR is dedicated for Automotive ECUs. Such ECUs have the following properties:

➢ microcontrollers (typically 16 or 32 bit) with limited resources of computing power and memory (compared

NOTE: In the AUTOSAR sense an ECU means one microcontroller plus peripherals and the according

one microcontroller in arranged in a housing, then each microcontroller requires its own description of an

◼ still, their configuration has to be considered in the automatic Basic SW configuration process!

R22

21 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

software/configuration. The mechanical design is not in the scope of AUTOSAR. This means that if more than

*Architecture – Overview of Software Layers*

**Top view**

**Microcontroller.**

page id: 94qu9

<sup>22</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Microcontroller**

R22

22 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Application Layer**

**The AUTOSAR Architecture distinguishes on the highest abstraction level between three** 

**software layers: Application, Runtime Environment and Basic Software which run on a** 

**Runtime Environment (RTE)**

**Basic Software (BSW)**

*Architecture – Overview of Software Layers*

**Microcontroller Abstraction and Complex Drivers.**

**Coarse view**

page id: 94ju3

<sup>23</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Microcontroller**

**Microcontroller Abstraction Layer**

**ECU Abstraction Layer**

**Services Layer**

**Application Layer**

**The AUTOSAR Basic Software is further divided in the layers: Services**, **ECU Abstraction,** 

**Runtime Environment**

**Complex Drivers**

> 23 of 193

R22

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Microcontroller Drivers**

**Onboard Device Abstraction**

**System Services**

*Architecture – Overview of Software Layers*

**Detailed view**

page id: 94ju4

<sup>24</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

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

-11 Document ID 53 :

R22

24 of 193

**Communication Hardware Abstraction**

**Communication Services**

**Communication Drivers**

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**I/O Hardware Abstraction**

*Architecture – Overview of Software Layers*

The **Microcontroller Abstraction Layer** is the

It contains internal drivers, which are software

modules with direct access to the µC and

**Co mpl e x**

**Driv ers**

25 of 193

**Microcontroller**

R22

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Microcontroller Abstraction Layer**

**ECU Abstraction Layer**

**Application Layer**

**RTE**

Make higher software layers independent of µC

lowest software layer of the Basic Software.

**Microcontroller Abstraction Layer**

internal peripherals.

Implementation: µC dependent

Upper Interface: standardized and µC

**Task**

page id: 94ju6

**Properties**

independent

Upper Interface: µC and ECU hardware

*Architecture – Overview of Software Layers*

The **ECU Abstraction Layer** interfaces the

drivers of the Microcontroller Abstraction

Layer. It also contains drivers for external

It offers an API for access to peripherals and

devices regardless of their location (µC

Make higher software layers independent of

Implementation: µC independent, ECU hardware

µC (port pins, type of interface)

ECU hardware layout

internal/external) and their connection to the

**Co mpl e x**

**Driv ers**

26 of 193

**Microcontroller**

R22

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Microcontroller Abstraction Layer**

**ECU Abstraction Layer**

**Application Layer**

**RTE**

**ECU Abstraction Layer**

devices.

**Task**

page id: 94ju7

**Properties**

dependent

independent

*Architecture – Overview of Software Layers*

The **Complex Drivers Layer** spans from the

functionality, e.g. drivers for devices:

➢ with very high timing constrains or

➢ for migration purposes etc.

hardware dependent

hardware dependent

➢ which are not specified within AUTOSAR,

Provide the possibility to integrate special purpose

Implementation: might be application, µC and ECU

Upper Interface: might be application, µC and ECU

**Complex Drivers**

**Task**

page id: 94jw

e

**Properties**

hardware to the RTE.

<sup>27</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Microcontroller**

R22

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Microcontroller Abstraction Layer**

**ECU Abstraction Layer**

**Complex**

27 of 193

**Drivers**

**Services Layer**

**Application Layer**

**RTE**

*Architecture – Overview of Software Layers*

The **Services Layer** is the highest layer of the Basic Software which also applies for its relevance for

signals is covered by the ECU Abstraction Layer,

**Complex**

28 of 193

**Drivers**

**Microcontroller**

R22

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Microcontroller Abstraction Layer**

**ECU Abstraction Layer**

**Services Layer**

**Application Layer**

**RTE**

➢ Diagnostic Services (including UDS communication, error

the application software: while access to I/O

➢ Vehicle network communication and management

➢ Logical and temporal program flow monitoring (Wdg

Provide basic services for applications, RTE and

Implementation: mostly µC and ECU hardware

Upper Interface: µC and ECU hardware independent

➢ Memory services (NVRAM management)

➢ ECU state management, mode management

the Services Layer offers:

➢ Operating system functionality

memory and fault treatment)

basic software modules.

**Services Layer**

page id: 94ju8

services

manager)

**Properties**

independent

**Task**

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

<sup>29</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Microcontroller**

R22

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Microcontroller Abstraction Layer**

**ECU Abstraction Layer**

**Complex**

**Drivers**

29 of 193

**Services Layer**

**Application Layer**

**AUTOSAR Runtime Environment (RTE)**

ECU off-board communication systems

*Architecture – Overview of Software Layers*

The **Basic Software** can be subdivided into the following types of services:

Standardized access to sensors, actuators and ECU onboard peripherals

Standardized access to internal/external memory (non volatile memory)

Standardized access to cryptographic primitives including internal/external hardware

Standardized access to: vehicle network systems, ECU onboard communication systems and

Standardized access to: Vehicle-to-X communication, in vehicle wireless network systems,

Provision of standardizeable (operating system, timers, error memory) and ECU specific (ECU

R22

30 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Introduction to types of services**

➢ **Input/Output (I/O)**

accelerators

➢ **Communication**

ECU internal SW

➢ **Off-board Communication**

➢ **Memory**

page id: 94j33

➢ **Crypto**

➢ **System**

<sup>30</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

state management, watchdog manager) services and library functions

**Driver (internal)**

page id: 94jui

➢ Internal EEPROM

➢ Internal ADC

➢ Internal CAN controller

Abstraction Layer.

Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

31 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

A **driver** contains the functionality to control and access an internal or an external device.

**Internal** devices are located inside the microcontroller. Examples for internal devices are:

A driver for an internal device is called **internal driver** and is located in the Microcontroller

*Architecture – Introduction to Basic Software Module Types*

watchdogs are supported by AUTOSAR.

EEPROM via the handler/driver for the SPI bus.

Layer because they are microcontroller dependent.

<sup>32</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

*Architecture – Introduction to Basic Software Module Types*

**External** devices are located on the ECU hardware outside the microcontroller. Examples for

A driver for an external device is called **external driver** and is located in the ECU Abstraction

This way also components integrated in System Basis Chips (SBCs) like transceivers and

➢ Example: a driver for an external EEPROM with SPI interface accesses the external

Layer. It accesses the external device via drivers of the Microcontroller Abstraction Layer.

The drivers for memory mapped external devices (e.g. external flash memory) may access the

microcontroller directly. Those external drivers are located in the Microcontroller Abstraction

R22

32 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Driver (external)**

page id: 94juq

external devices are:

➢ External EEPROM

➢ External watchdog

➢ External flash

**Exception:**

<sup>33</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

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

R22

33 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

architecturally placed below them. E.g., an interface module which abstracts from the

**Interface**

page id: 94jw

x

<sup>34</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

*Architecture – Introduction to Basic Software Module Types*

The handler does not change the content of the data.

A **handler** is a specific interface which controls the concurrent, multiple and asynchronous

access of one or multiple clients to one or more drivers. I.e. it performs buffering, queuing,

Handler functionality is often incorporated in the driver or interface (e.g. SPIHandlerDriver, ADC

R22

34 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Handler**

page id: 94jw

w

Driver).

arbitration, multiplexing.

<sup>35</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

data storage, data checking, provision of default values etc.

*Architecture – Introduction to Basic Software Module Types*

In general, managers are located in the **Services Layer**

handler functionality is not enough to abstract from multiple clients.

A **manager** offers specific services for multiple clients. It is needed in all cases where pure

Besides handler functionality, a manager can evaluate and change or adapt the content of the

Example: The NVRAM manager manages the concurrent access to internal and/or external

memory devices like flash and EEPROM memory. It also performs distributed and reliable

R22

35 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Manager**

page id: 94j22

data.

*Architecture – Overview of Software Layers*

**Libraries** are a collection of functions for

➢ can be called by BSW modules (that

➢ run in the context of the caller in the

same protection environment

including the RTE), SW-Cs, libraries

**Introduction to Libraries**

related purposes

or integration code

➢ can only call libraries

➢ do not have internal states

**The following libraries are** 

➢ Fixed point mathematical,

➢ Floating point mathematical,

➢ Interpolation for fixed point data,

➢ do not require any initialization

**specified within AUTOSAR:**

➢ are synchronous, i.e. they do not have

➢ are re-entrant

wait points

Libraries:

page id: 99j22

<sup>36</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

➢ Interpolation for floating point data, ➢ Extended functions (e.g. 64bits

**AUTOSAR Libraries**

calculation, filtering, etc.)

➢ Bit handling,

**Basic Software**

**ECU Hardware**

R22

36 of 193

-11 Document ID 53 :

➢ E2E communication, ➢ CRC calculation, ➢ Atomic multicore safe operations

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Runtime Environment (RTE)**

**Application Layer**

1. Overview of Software Layers

**2. Content of Software Layers**

5. Overview of Modules

6. Interfaces: General Rules

3 . Integration and Runtime Aspects

7. Interfaces: Interaction of Layers

8. Overview of CP Software Clusters

3. Content of Software Layers in Multi-Core Systems

4. Content of Software Layers in Mixed-Critical Systems

<sup>37</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

37 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

*Table of contents* **1 . Architecture**

page id: toc01

2 . Configuration

**Microcontroller** 

FLASH

internal Flash Driver

EEPROM

internal EEPROM Driver

*Architecture – Content of Software Layers*

Functions with direct µC access (e.g. Core test)

The **µC Abstraction Layer** consists of the following module groups:

Drivers for analog and digital I/O (e.g. ADC, PWM, DIO)

RAM Test

Flash Test

➢ **Crypto Drivers** Drivers for on-chip crypto devices like SHE or HSM

Microcontroller Drivers Memory Drivers Communication Drivers

Crypto Drivers

Crypto Driver

SHE/HSM

Drivers for internal peripherals (e.g. Watchdog, General Purpose Timer)

Drivers for ECU onboard (e.g. SPI) and vehicle communication (e.g. CAN).

Drivers for on-chip memory devices (e.g. internal Flash, internal EEPROM) and memory mapped external memory devices

CCU

ICU Driver

OCU Driver

OCU

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

ADC

ADC Driver

PWM Driver

PWM DIO Driver PORT Driver

DIO

-11 Document ID 53 :

**Microcontroller (µC)**

RTE

Application Layer

module

Group of Software modules of similar type

internal peripheral device

> 38 of 193

R22

I/O Drivers

➢ **Wireless Communication Drivers**: Drivers for wireless network systems (in-vehicle or off-board communication)

LIN Driver

SPI Handler Driver

SPI SCI

CAN Driver FlexRay Driver

LIN or CAN

Software

Wireless Comm. Drivers

Wireless Ethernet Driver

Ethernet Driver

**Microcontroller Abstraction Layer**

➢ **Microcontroller Drivers**

➢ **Communication Drivers**

(e.g. external Flash)

➢ **Memory Drivers**

➢ **I/O Drivers:** 

page id: oiu42

GPT

GPT Driver

WDT

Watchdog Driver

MCU Driver

Core Test

MCU Clock Unit

er &

Pow

OSI-Layer: Part of Data Link Layer

*Architecture – Content of Software Layers*

The **SPIHandlerDriver** allows concurrent

busses.

page id: sw

r42

in DIO Driver.

**Microcontroller Abstraction Layer: SPIHandlerDriver**

access of several clients to one or more SPI

To abstract all features of a SPI microcontroller

pins dedicated to Chip Select, those shall

directly be handled by the SPIHandlerDriver.

That means those pins shall not be available

<sup>39</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Example:**

Onboard Device Abstraction

External Watchdog Driver **Microcontroller (µC)**

Driver for ext. ADC ASIC

Communication Drivers

I/O Hardw are Abstraction

R22

39 of 193

-11 Document ID 53 :

Driver for ext. I/O ASIC

COM HW Abstr.

RTE

Application Layer

Memory HW Abstr.

Onboard Dev. Abstr.

Memory Hardw are

Abstraction

External EEPROM Driver

**µC** SPI

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Communication Drivers

SPIHandlerDriver

*Architecture – Content of Software Layers*

**An example is to** implement complex sensor

µC peripherals (like PCP, TPU), e.g.

A **Complex Driver** is a module which implements non-

standardized functionality within the basic software

evaluation and actuator control with direct access to the µC using specific interrupts and/or complex

Fulfill the special functional and timing requirements for handling complex sensors and actuators

Implementation: highly µC, ECU and application

Upper Interface to SW-Cs: specified and implemented according to AUTOSAR (AUTOSAR interface)

Lower interface: restricted access to Standardized

**Complex Drivers**

➢ Injection control

**Task**:

**Properties**:

dependent

Interfaces

➢ Electric valve control

➢ Incremental position detection

stack.

page id: 21112

<sup>40</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Complex Drivers

**Microcontroller (µC)**

RTE

Application Layer

Incremental Position Detection

Complex Driver XY

**Example:**

e.g. TPU

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**µC**

-11 Document ID 53 :

Electric Valve Control

Injection Control

Complex Drivers

e.g. CCU

R22

40 of 193

e.g. PCP

*Architecture – Content of Software Layers*

**ECU Abstraction***: I/O Hardware Abstraction*

The **I/O Hardware Abstraction** is a group of modules

*hardware layout*(e.g. µC pin connections and

The different I/O devices might be accessed via an I/O

Represent I/O signals as they are connected to the

Implementation: µC independent, ECU hardware

dependent on signal type specified and

Upper Interface: µC and ECU hardware independent,

implemented according to AUTOSAR (AUTOSAR

ECU hardware (e.g. current, voltage, frequency).

Hide ECU hardware and layout properties from higher

devices (on-chip or on-board) and the *ECU* 

signal level inversions). The I/O Hardware

Abstraction does not abstract from the

sensors/actuators!

signal interface.

software layers.

**Task**:

page id: ddeaq

**Properties**:

dependent

interface)

which abstracts from the *location*of peripheral I/O

<sup>41</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Example:**

COM Drivers

Driver for ext. ADC ASIC

> SPIHandler

SPI

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Driver **Microcontroller (µC)**

I/O Hardw are Abstraction

I/O Signal Interface

**µC**

-11 Document ID 53 :

Driver for ext. I/O ASIC

I/O Drivers

ADC Driver

> ADC

> > 41 of 193

DIO Driver

DIO

R22

Communication Drivers

I/O Drivers

I/O HW Abstraction

RTE

Application Layer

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

*location*of communication controllers and the *ECU hardware layout*. For all communication systems a

*specific*Communication Hardware Abstraction is

Example: An ECU has a microcontroller with 2 internal CAN channels and an additional on-board ASIC

**ECU Abstraction***: Communication Hardware Abstraction*

<sup>42</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Example:**

I/O Drivers

CAN Transceiver Driver

> DIO Driver

> > DIO

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Microcontroller (µC)**

Communication Hardw are Abstraction

CAN Interface

Driver for ext. CAN ASIC

Communication Drivers

SPI

R22

SPIHandler

Driver

**µC** 

-11 Document ID 53 :

Communication Drivers

I/O Drivers

CAN

42 of 193

CAN Driver

COM HW Abstr.

RTE

Application Layer

*Architecture – Content of Software Layers*

The **Memory Hardware Abstraction** is a group of modules which abstracts from the *location* of peripheral memory devices (on-chip or on-board)

Example: on-chip EEPROM and external EEPROM

The memory drivers are accessed via memory specific abstraction/emulation modules (e.g. EEPROM

By emulating an EEPROM abstraction on top of Flash hardware units a common access via Memory Abstraction Interface to both types of hardware is

Provide equal mechanisms to access internal (on-chip)

memory devices and type of memory hardware

Implementation: µC independent, external device

Upper Interface: µC, ECU hardware and memory

devices are accessible via the same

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

page id: w

 wwaa

<sup>43</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Example:**

COM Drivers

External EEPROM Driver

EEPROM Abstraction

Driver SPIHandler

SPI

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**µC** 

-11 Document ID 53 :

**Microcontroller (µC)**

Memory Hardw are Abstraction

Memory Abstraction Interface

Memory Drivers

External Flash Driver

Flash EEPROM Emulation

Internal Flash Driver

Flash

> 43 of 193

EEPROM Driver

> EEPROM

> > R22

Communication Drivers

RTE

Application Layer

Memory Drivers

Memory HW Abstr.

*Architecture – Content of Software Layers*

The **Memory Hardware Abstraction** is a group of modules which abstracts from the *location* of peripheral memory devices (on-chip or on-board)

Example: on-chip EEPROM and external EEPROM

The memory drivers are accessed via memory specific abstraction/emulation modules (e.g. EEPROM

By emulating an EEPROM abstraction on top of Flash hardware units a common access via Memory Abstraction Interface to both types of hardware is

Provide equal mechanisms to access internal (on-chip)

memory devices and type of memory hardware

Implementation: µC independent, external device

Upper Interface: µC, ECU hardware and memory

devices are accessible via the same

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

page id: w

 wwad

**Scope: Memory Hardware Abstraction {DRAFT}**

<sup>44</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Example:**

COM Drivers

External Memory Driver

EEPROM Abstraction

> SPIHandler

SPI

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Driver

**µC** 

-11 Document ID 53 :

Driver Memory 1

> EEPROM

> > R22

**Microcontroller (µC)**

Memory Hardw are Abstraction

Memory Abstraction Interface

Memory Access

Communication Drivers

Memory Drivers

Driver Memory 2

> Flash

> > 44 of 193

Flash EEPROM Emulation

RTE

Application Layer

Memory Drivers

Memory HW Abstr.

*Architecture – Content of Software Layers*

The **Onboard Device Abstraction** contains

drivers for ECU onboard devices which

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

<sup>45</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Example:**

COM Drivers

External Watchdog Driver

> SPIHandler

Driver

> SPI

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Microcontroller Drivers

Onboard Dev. Abstr.

**Microcontroller (µC)**

Onboard Device Abstraction

Watchdog Interface

Microcontroller Drivers

atchdog driver

Wdg

45 of 193

R22

internal w

**µC**

Communication Drivers

RTE

Application Layer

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

page id: w

chaa

<sup>46</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Example:**

Crypto Hardw are Abstraction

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

46 of 193

R22

Crypto Drivers

Driver

SHE

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Driver Crypto Crypto HSM

**µC** 

-11 Document ID 53 :

*Architecture – Content of Software Layers*

➢ the Crypto Service Manager is responsible for the

➢ the Key Manager interacts with the key provisioning

manages the storage and verification of certificate

responsible for handling security events reported

Provide cryptographic primitives, IDS services and key

Abstract from hardware devices and properties.

Implementation: µC and ECU hardware independent,

Upper Interface: µC and ECU hardware independent

specified and implemented according to AUTOSAR

storage to the application in a uniform way.

master (either in NVM or Crypto Driver) and

➢ The Intrusion Detection System Manager is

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

<sup>47</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Example:**

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Key Manager

**Microcontroller (µC)**

Crypto Services

Crypto Service Manager

R22

-11 Document ID 53 :

Intrusion Detection System Manager

> 47 of 193

RTE

Application Layer

Crypto Drivers

Crypto HW Abstr.

Crypto Services

*Architecture – Content of Software Layers*

modules for vehicle network communication (CAN, LIN, FlexRay and Ethernet). They interface with the communication drivers via the communication

Provide a uniform interface to the vehicle network for

Provide uniform services for network management

Provide uniform interface to the vehicle network for

Implementation: µC and ECU HW independent, partly

The communication services will be detailed for each

relevant vehicle network system on the following

Upper Interface: µC, ECU hardware and bus type

Hide protocol and message properties from the

**Communication Services – General**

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

The **Communication Services** are a group of

<sup>48</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Example:**

SOME/IP Transformer

Transformer

Com Based

E2E Transformer

**Microcontroller (µC)**

Communication Services

AUTOSAR COM

IPDU Multiplexer

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Secure Onboard Diagnostic Com. Manager

Large Data COM

Communication

*<Bus specific>* Transport Protocol

-11 Document ID 53 :

Diagnostic Log and Trace

PDU Router

*<Bus specific>* NM

Bus specific modules

48 of 193

*<Bus specific>* State Manager

R22

Generic NM Interface

RTE

Application Layer

Communication Services

*Architecture – Content of Software Layers*

Communication Services

Communication Hardw are Abstraction

CAN Transport Protocol

Diagnostic Log Large Data and Trace

CAN Interface

Driver for ext. CAN ASIC

SPIHandler Driver

**µC** SPI CAN

External CAN Controller

**Communication Stack – CAN**

**Example:**

page id: ppopp

I/O Drivers

Driver CAN XL

CAN Transceiver

IPDU Multiplexer

Communication

PDU Router

AUTOSAR COM

Secure Onboard Diagnostic Com. Manager

COM

DIO Driver

<sup>49</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

CAN Driver CAN XL

CAN NM

Generic NM Interface

Communication Drivers

CAN State Manager

The **CAN Communication Services** are a group of

➢ Provide a uniform interface to the CAN network.

The **CAN Communication Stack** supports:

➢ Classic CAN communication (CAN 2.0)

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Hide protocol and message properties from the

➢ CAN FD communication, if supported by hardware

➢ CAN XL communication, if supported by hardware

communication system CAN.

**Task**:

application.

modules for vehicle network communication with the

**Microcontroller (µC)**

Communication Drivers

R22

49 of 193

-11 Document ID 53 :

I/O Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

*Architecture – Content of Software Layers*

➢ Implementation: µC and ECU HW independent, partly

➢ AUTOSAR COM, Generic NM (Network Management)

➢ Generic NM Interface contains only a dispatcher. No

➢ CAN NM is specific for CAN networks and will be instantiated per CAN vehicle network system.

same for all vehicle network systems and exist as one

Interface and Diagnostic Communication Manager are the

**Microcontroller (µC)**

Communication Drivers

R22

50 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

I/O Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

further functionality is included. In case of gateway ECUs it

same or different types) to synchronously wake them up or

can also include the NM coordinator functionality which allows to synchronize multiple different networks (of the

➢ The communication system specific Can State Manager

and Shutdown features. Furthermore it controls the

handles the communication system dependent Start-up

different options of COM to send PDUs and to monitor

**Communication Stack – CAN**

dependent on CAN.

instance per ECU.

shut them down.

signal timeouts.

**Properties**:

page id: bbnnh

External CAN XL Controller Communication Drivers

CAN Driver CAN XL

SPI CAN XL

*Architecture – Content of Software Layers*

**Communication Stack – Ethernet/CAN XL**

Communication Services

Communication Hardw are Abstraction TCP/IP Communication Services Socket Adaptor

PDU Router

CAN Transceiver Driver CAN XL

AUTOSAR COM

Diagnostic Log Large Data and Trace

Secure Onboard Diagnostic Com. Manager

COM

Ethernet Interface

Handler / Driver

**CAN XL** supports to directly tunnel **IEEE 802.3** 

**Microcontroller (µC)**

Communication Drivers

R22

51 of 193

Communication Services COM HW Abstr.

RTE

Application Layer

➢ Provide vehicle wide communication with

communication paradigm (Signal- and

Service-based communication).

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

same semantic used everywhere regardless

physical connection (CAN XL / Ethernet) or

-11 Document ID 53 :

**Ethernet frames** for participation of IP

communication.

**Task**:

51

**Example:**

page id: bbnxm

IPDU Multiplexer

Communication

I/O Drivers

DIO Driver

**µC**

*Architecture – Content of Software Layers*

**Communication Stack Extension – CAN XL**

true for CAN with CAN XL functionality.

➢ CAN XL is an absolute superset to CAN, i.e. a CAN stack

which need extensions to serve CAN XL communication.

➢ The properties of the communication stack CAN are also

➢ CanIf, CanTrcvDrv and CanDrv are the only modules

which supports CAN XL can serve both a CAN and a CAN

**Microcontroller (µC)**

Communication Drivers

R22

52 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

I/O Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

52

**Properties**:

page id: bbnxp

XL bus.

*Architecture – Content of Software Layers*

**Communication Stack Extension – TTCAN**

Communication Services

Communication Hardw are Abstraction

CAN Transport Protocol

Diagnostic Log Large Data and Trace

Driver for ext. CAN ASIC

CAN Interface

SPIHandler Driver

**µC** SPI TTCAN

External TTCAN Controller

**Example:**

page id: qw

wwe

I/O Drivers

IPDU Multiplexer

Communication

DIO Driver

CAN Transceiver Driver

PDU Router

AUTOSAR COM

Secure Onboard Diagnostic Com. Manager

COM

<sup>53</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Communication Drivers

CAN State Manager

CAN Driver

CAN NM

TTCAN

TTCAN

Generic NM Interface

**Task**:

application.

**Please Note**:

The **TTCAN Communication Services** are the

optional extensions of the plain CAN Interface and

**Microcontroller (µC)**

Communication Drivers

R22

53 of 193

-11 Document ID 53 :

I/O Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

CAN Driver module for vehicle network communi-

cation with the communication system TTCAN.

➢ Provide a uniform interface to the TTCAN network.

Hide protocol and message properties from the

➢ The CAN Interface with TTCAN can serve both a

plain CAN Driver and a CAN Driver TTCAN.

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

*Architecture – Content of Software Layers*

**Communication Stack Extension – TTCAN**

➢ TTCAN is an absolute superset to CAN, i.e. a CAN stack

**Microcontroller (µC)**

Communication Drivers

R22

54 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

I/O Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

➢ The properties of the communication stack CAN are also

which supports TTCAN can serve both a CAN and a

➢ CanIf and CanDrv are the only modules which need

extensions to serve TTCAN communication.

true for CAN with TTCAN functionality.

**Properties**:

page id: ggghh

TTCAN bus.

*Architecture – Content of Software Layers*

J1939 Diagnostic Com. Manager

**Communication Stack Extension – J1939**

Communication Services

Communication Hardw are Abstraction

J1939 Transport Protocol

CAN Transport Protocol

AUTOSAR COM Diagnostic Log Large Data and Trace

COM

PDU Router

Diagnostic Com. Manager

CAN Interface

Driver for ext. CAN ASIC

> SPIHandler Driver

**µC** SPI CAN

External CAN Controller

**Example:**

Communication

Secure Onboard IPDU Multiplexer

page id: ppjfb

I/O Drivers

DIO Driver

CAN Transceiver Driver

<sup>55</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

CAN Driver

J1939 NM

CAN State Manager

J1939 Request Manager

Generic NM Interface

Communication Drivers

The **J1939 Communication Services** extend the plain CAN

➢ Provide the protocol services required by J1939. Hide

heavy duty vehicles.

on standard CAN bus

J1939 driven CAN bus

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

not required.

**Please Note**:

**Task**:

communication stack for vehicle network communication in

**Microcontroller (µC)**

Communication Drivers

R22

55 of 193

I/O Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

protocol and message properties from the application where

➢ There are two transport protocol modules in the CAN stack (CanTp and J1939Tp) which can be used alternatively or in

parallel on different channels:. They are used as follows:

◼ CanTp: ISO Diagnostics (DCM), large PDU transport

◼ J1939Tp: J1939 Diagnostics, large PDU transport on

-11 Document ID 53 :

*Architecture – Content of Software Layers*

➢ Implementation: µC and ECU HW independent, based on

same for all vehicle network systems and exist as one

➢ Supports dynamic frame identifiers that are not known at

addresses to each ECU but does not support

➢ Provides J1939 diagnostics and request handling.

➢ J1939 network management handles assignment of unique

sleep/wakeup handling and related concepts like partial

Interface and Diagnostic Communication Manager are the

**Microcontroller (µC)**

Communication Drivers

R22

56 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

I/O Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

➢ AUTOSAR COM, Generic NM (Network Management)

**Communication Stack Extension – J1939**

**Properties**:

page id: bbjfb

CAN.

instance per ECU.

configuration time.

networking.

*Architecture – Content of Software Layers*

LIN State Manager

Generic NM Interface

**Communication Stack – LIN**

Communication Hardw are Abstraction

Communication Services

Communication Drivers

Driver for ext. LIN ASIC

LIN Interface

LIN Driver

**µC** SCI

PDU Router

Diagnostic Com. Manager

**Example:**

page id: 87z66

AUTOSAR COM

LIN Transceiver Driver

<sup>57</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Task:**

**Properties:**

hardware

The **LIN Communication Services** are a group of modules for vehicle

Provide a uniform interface to the LIN network. Hide protocol and

**Microcontroller (µC)**

Communication Drivers

R22

57 of 193

-11 Document ID 53 :

Communication Services COM HW Abstr.

RTE

Application Layer

◼ Schedule table manager to handle requests to switch to other

◼ Supporting both simple UART and complex frame based LIN

◼ Communication handling of different LIN frame types

<sup>◼</sup> A WakeUp and Sleep Interface ➢ An underlying LIN Driver: <sup>◼</sup> Implementing LIN protocol and accessing the specific hardware

network communication with the communication system LIN.

message properties from the application.

➢ An ISO 17987 compliant communication stack with

schedule tables (for LIN master nodes)

◼ Transport protocol, used for diagnostics

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

The **LIN Communication Services** contain:

*Architecture – Content of Software Layers*

**Note: Integration of LIN into AUTOSAR:**

Manager handles the communication

➢ LIN Interface controls the WakeUp/Sleep API

➢ The communication system specific LIN State

dependent Start-up and Shutdown features.

Furthermore it controls the communication

mode requests from the Communication

controls the I-PDU groups by interfacing

➢ When sending a LIN frame, the LIN Interface

requests the data for the frame (I-PDU) from

the PDU Router at the point in time when it

requires the data (i.e. right before sending

Manager. The LIN State Manager also

and allows the slaves to keep the bus awake

**Microcontroller (µC)**

Communication Drivers

R22

58 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Communication Services COM HW Abstr.

RTE

Application Layer

**Communication Stack – LIN**

(decentralized approach).

COM.

page id: 66766

the LIN frame).

External FlexRay Transceiver (e.g. TJA 1080)

**Host µC** Internal FlexRay Controller

DIO Driver SPIHandlerDriver

*Architecture – Content of Software Layers*

**Communication Stack – FlexRay**

Communication Services

Communication Hardw are Abstraction

FlexRay Interface

Driver for external FlexRay Controller

FlexRay Transport Protocol

Diagnostic Log Large Data and Trace

**Example:**

IPDU Multiplexer

Communication

PDU Router

AUTOSAR COM

Secure Onboard Diagnostic Com. Manager

COM

page id: ki890

I/O Drivers

Driver for FlexRay Transceiver

External FlexRay Controller (e.g. MFR 4200)

<sup>59</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Driver for internal FlexRay Controller

**Data lines**

**Control/status lines**

FlexRay NM

Generic NM Interface

Communication Drivers

FlexRay State Manager

The **FlexRay Communication Services** are a group

➢ Provide a uniform interface to the FlexRay network. Hide protocol and message properties from the

➢ There are two transport protocol modules in the FlexRay stack which can be used alternatively

◼ FrTp: FlexRay ISO Transport Layer

◼ FrArTp: FlexRay AUTOSAR Transport Layer, provides bus compatibility to AUTOSAR R3.x

-11 Document ID 53 :

R22

59 of 193

the communication system FlexRay.

**Task**:

application.

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Please Note**:

of modules for vehicle network communication with

**Microcontroller (µC)**

Communication Drivers

Communication Services COM HW Abstr.

RTE

Application Layer

*Architecture – Content of Software Layers*

➢ Implementation: µC and ECU HW independent,

Diagnostic Communication Manager are the same

**Microcontroller (µC)**

Communication Drivers

R22

60 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Communication Services COM HW Abstr.

RTE

Application Layer

for all vehicle network systems and exist as one

➢ Generic NM Interface contains only a dispatcher. No further functionality is included. In case of

➢ AUTOSAR COM, Generic NM Interface and

gateway ECUs, it is replaced by the NM

Coordinator which in addition provides the

functionality to synchronize multiple different networks (of the same or different types) to

synchronously wake them up or shut them down.

➢ FlexRay NM is specific for FlexRay networks and is instantiated per FlexRay vehicle network system.

➢ The communication system specific FlexRayState Manager handles the communication system dependent Start-up and Shutdown features.

to send PDUs and to monitor signal timeouts.

Furthermore it controls the different options of COM

**Communication Stack – FlexRay**

partly dependent on FlexRay.

instance per ECU.

**Properties**:

page id: 42432

*Architecture – Content of Software Layers*

Communication Services

Communication Hardw are Abstraction

Ethernet Interface

Ethernet Sw itch Driver

PDU Router

AUTOSAR COM

Diagnostic Log Large Data and Trace

Handler / Driver

**µC** MII Ethernet

External Ethernet Controller

TCP/IP Communication Services Socket Adaptor

**Communication Stack – TCP/IP**

page id: 44566

**Example:**

IPDU Multiplexer

Communication

I/O Drivers

Ethernet Transceiver Driver

Secure Onboard Diagnostic Com. Manager

COM

DIO Driver

<sup>61</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Communication Drivers

UDP NM

Generic NM Interface

Ethernet Driver

Ethernet State Manager

The **TCP/IP Communication Services** are a

**Microcontroller (µC)**

Communication Drivers

R22

61 of 193

-11 Document ID 53 :

Communication Services COM HW Abstr.

RTE

Application Layer

communication with the communication

➢ Provide a uniform interface to the TCP/IP

network. Hide protocol and message

properties from the application.

group of modules for vehicle network

system TCP/IP.

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Task**:

*Architecture – Content of Software Layers*

➢ The TcpIp module implements the main

and provides dynamic, socket based

➢ The Socket Adaptor module (SoAd) is the

sole upper layer module of the TcpIp

protocols of the TCP/IP protocol family

(TCP, UDP, IPv4, IPv6, ARP, ICMP, DHCP)

**Microcontroller (µC)**

Communication Drivers

R22

62 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Communication Services COM HW Abstr.

RTE

Application Layer

**Communication Stack – TCP/IP**

communication via Ethernet.

**Properties**:

page id: qqeet

module.

*Architecture – Content of Software Layers*

Communication Services

Communication Hardw are Abstraction

Ethernet Interface

Ethernet Sw itch Driver

PDU Router

AUTOSAR COM

Diagnostic Log Large Data and Trace

Handler / Driver

**µC** MII Ethernet

External Ethernet Controller

TCP/IP Communication Services Socket Adaptor

**Communication Stack – DDS**

page id: 4dd66

**Example:**

IPDU Multiplexer

Communication

I/O Drivers

Ethernet Transceiver Driver

Secure Onboard Diagnostic Com. Manager

Data Distribution Service

COM

DIO Driver

<sup>63</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Communication Drivers

UDP NM

Generic NM Interface

Ethernet Driver

Ethernet State Manager

The **Data Distribution Services** is a module

**Microcontroller (µC)**

Communication Drivers

R22

63 of 193

-11 Document ID 53 :

Communication Services COM HW Abstr.

RTE

Application Layer

for data-oriented vehicle network

➢ Provide the DDS standard interfaces.

➢ Signal Base Publisher/Subscriber

communication.

The DDS module supports:

communication path

➢ Full static configuration

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

➢ QoS handling

**Task**:

*Architecture – Content of Software Layers*

➢ The DDS module relies on unserialized data

of the Object Management Group (OMG)

➢ The Socket Adaptor module (SoAd) is the

by means of the PDU Router (PduR).

sole module able to handle the DDS-PDUs

➢ The DDS module provides E2E features and

as input, so it can implement all the features

**Microcontroller (µC)**

Communication Drivers

R22

64 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Communication Services COM HW Abstr.

RTE

Application Layer

**Communication Stack – DDS**

**Properties**:

page id: 4dd68

DDS standard.

security services itself.

*Architecture – Content of Software Layers*

**General communication stack properties**:

➢ PDU based Gateway is part of PDU router.

contents but same IDs on the bus).

➢ IPDU multiplexing provides the possibility to add

to be transmitted in one (bus specific) frame.

➢ For refinement of GW architecture please refer to

➢ Upper Interface: µC, ECU hardware and network type

➢ A signal gateway is part of AUTOSAR COM to route

information to enable the multiplexing of I-PDUs (different

**Microcontroller (µC)**

Communication Drivers

R22

65 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Communication Services COM HW Abstr.

RTE

Application Layer

➢ Multi I-PDU to container mapping provides the possibility to

combine several I-PDUs into one larger (container-)I-PDU

**Communication Stack – General**

signals.

page id: bbnnq

independent.

"Example Communication"

**µC** SPI Wireless Ethernet

External Wireless Ethernet Controller

*Architecture – Content of Software Layers*

Off-board Communication Services

[Wireless / Wired] Communication Hardw are Abstraction

V2X Management

Ethernet Interface

Wireless Ethernet Transceiver Driver

page id: 4w

**Example:**

I/O Drivers

DIO Driver

cs6

**Off-board Communication Stack – European Vehicle-2-X**

V2X Data Manager

The **European Vehicle-2-X Communication** 

network.

own Ether-Type)

**Task**:

X communication via an ad-hoc wireless

➢ Facilities: implement the functionality for reception and transmission of standardized V2X messages, build the

interface for vehicle specific SW-C s ➢ Basic Transport Protocol = Layer 4 ➢ Geo-Networking = Layer 3 (Addressing based on

➢ V2X Data Manager: manages the receiving and

properties from the application.

➢ Provide a uniform interface to the Wireless

RTE to SW-Cs or via SOME/IP

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Services** are a group of modules for Vehicle-t o-

Wireless Comm.Drivers

Wireless Comm. Hw A

Off-board Comm. Services

**Microcontroller (µC)**

RTE

Application Layer

COM HW Abstr.

> I/O Drivers

geographic areas, the respective Ethernet frames have their

➢ V2X Management: manages cross-layer functionality (like dynamic congestion control, security, position and time)

transformation of V2X messages and sends them through

Ethernet network. Hide protocol and message

-11 Document ID 53 :

R22

66 of 193

<sup>66</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Wireless Communication Drivers

V2X Geo Netw orking

V2X Basic Transport Protocol

V2X Facilities

Handler / Driver Wireless Ethernet Driver

**µC** E.g. SPI Cellular V2X

<sup>67</sup> Document ID 053 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Wireless Communication Drivers

Chinese V2X

V2X Data Manager

Cellular V2X Driver (For Internal Controller)

Communication Driv ers

Cellular V2X Driver (For External Controller)

**External Cellular V2X**

Management

E.g. SPI Driver

*Architecture – Content of Software Layers*

Off-board Communication Services

Wireless Communication Hardw are Abstraction

Chinese V2X Netw ork

Security Chinese V2X

Chinese V2X Message

Ethernet Interface

page id: 4w

**Example:**

I/O Drivers

E.g. DIO Driver

cn2

**Off-board Communication Stack – Chinese Vehicle-2-X**

The **Chinese Vehicle-2-X Communication Services**

Wireless Comm.Drivers

Wireless Comm. Hw A

Off-board Comm. Services

**Microcontroller (µC)**

Communication Drivers

R22

67 of 193

I/O Drivers

RTE

Application Layer

are a group of modules based on cellular based V2X technology following Chinese V2X standards.

transmission of standardized Chinese V2X message, build the interface for vehicle specific SW-Cs; implement management functionalities related to Message Layer(sending frequency,

➢ Security: implement the functionality of message encapsulation,

➢ Network: message reception and transmission,Layer-2 IDs

➢ Provide a uniform interface to the cellular

based V2X network. Hide protocol and

message properties from the application.

-11 Document ID 53 :

➢ Management: manage cross-Layer functionality(such as

➢ Message: implement the functionality for reception and

Position and Time, message Identifiers)

Dedicated Service Advertisement, etc.)

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

settings, etc.

**Task**:

decapsulation and pseudonym management

*Architecture – Content of Software Layers*

The **Memory Services** consist of one module,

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

the NVRAM Manager. It is responsible for

(read/write from different memory drivers).

application in a uniform way. Abstract from

memory locations and properties. Provide

management like saving, loading, checksum

protection and verification, reliable storage

**Services: Memory Services**

<sup>68</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Example:**

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Microcontroller (µC)**

Memory Services

NVRAM Manager

-11 Document ID 53 :

R22

68 of 193

RTE

Application Layer

Memory Services

Upper Interface: µC and ECU hardware

*Architecture – Content of Software Layers*

The **System Services** are a group of modules

of all layers. Examples are Real Time

services) and Error Manager.

µC capabilities (like Time Service),

Some of these services are:

(like ECU State Manager) or

➢ hardware and µC independent.

basic software modules.

application specific

independent

**Task**:

page id: qw

ehg

**Properties**:

Operating System (which includes timer

➢ µC dependent (like OS), and may support special

➢ partly ECU hardware and application dependent

Provide basic services for application and

Implementation: partly µC, ECU hardware and

and functions which can be used by modules

**Example:**

System Services

Function Inhibition Manager (FiM)

Manager (Dem)

ECU State Manager (EcuM)

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

AUTOSAR OS

Default Error Tracer (Det)

**Microcontroller (µC)**

Time Service

(Tm)

Watchdog Manager (WdgM)

R22

69 of 193

-11 Document ID 53 :

Basic Softw

are Mode Manager (Bsw

M)

System Services

Diagnostic Event Communication Manager (ComM)

Synchronized Time-

base Manager (StbM)

RTE

Application Layer

**Services: System Services**

**Microcontroller Drivers**

Watchdog Driver

Watchdog Interface

**Onboard Device Abstraction**

Function Inhibition Manager

Default Error Tracer Diagnostic Event Manager

Watchdog Manager

**Microcontroller**

*Architecture – Content of Software Layers*

**Error Handling, Reporting and Diagnostic**

**AUTOSAR Runtime Environment (RTE)**

**Application Layer**

page id: 3edfg

**System Services**

➢ etc.

<sup>70</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Communication Drivers**

➢ All detected development errors in the Basic Software are reported to **Default Error Tracer**.

➢ The **Diagnostic Communication Manager** provides a common API for diagnostic services

**Communication Hardware Abstraction**

**Communication Services**

Diagnostic Communication Manager Diagnostic Log and Trace XCP

There are dedicated modules for different aspects

**Microcontroller (µC)**

RTE

Application Layer

Communication Services

➢ The **Diagnostic Event Manager** is responsible

for processing and storing diagnostic events

supports logging and tracing of applications. It

collects user defined log messages and converts

-11 Document ID 53 :

R22

70 of 193

(errors) and associated FreezeFrame data.

of error handling in AUTOSAR. E.g.:

Microcontroller Drivers

Onboard Dev. Abstr.

System Services

➢ The module **Diagnostic Log and Trace**

them into a standardized format.

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Task**:

page id: xsji8

**Properties**:

Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Example:**

**Microcontroller (µC)**

**Application Layer**

**RTE**

**Basic Software**

-11 Document ID 53 :

• I/O HW Abstraction (access to I/O signals) • Memory Services (access to calibration data) • System Services (access to Error Manager)

**Sensor Software Component**

R22

71 of 193

**Actuator Software Component**

Interfaces to (e.g.)

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

RTE

Application Layer

*Architecture – Content of Software Layers*

The **Sensor/Actuator AUTOSAR Software** 

to the AUTOSAR Basic Software, it is

the RTE for integration reasons

relocatability is restricted.

**Component** is a specific type of AUTOSAR Software Component for sensor evaluation and actuator control. Though not belonging

described here due to its strong relationship to local signals. It has been decided to locate the Sensor/Actuator SW Components above

(standardized interface implementation and

physical properties of hardware sensors and

actuators, which are connected to an ECU.

Implementation: µC and ECU HW independent,

interface description). Because of their strong interaction with raw local signals,

Provide an abstraction from the specific

sensor and actuator dependent

**Application Layer: Sensor/Actuator Software Components**

1. Overview of Software Layers

**3. Content of Software Layers in Multi-Core Systems**

4. Content of Software Layers in Mixed-Critical Systems

<sup>72</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

72 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

2. Content of Software Layers

5. Overview of Modules

6. Interfaces: General Rules

3 . Integration and Runtime Aspects

7. Interfaces: Interaction of Layers

8. Overview of CP Software Clusters

*Table of contents* **1 . Architecture**

page id: toc01

2 . Configuration

Memory Drivers (e.g. Flash, RAM test, EEPROM)

Memory HW Abstraction

Memory Services

Microcontroller Drivers (e.g. MCU, Core test, GPT)

Onboard Dev. Abstraction

System Services

ECU

**Application Layer**

**RTE**

Operating System

ECU State Manager

BSW Mode Manager

> Microcontroller Drivers (e.g. MCU, Core test, GPT)

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Microcontroller (µC)**

Complex Drivers

I/O Drivers (e.g. Master or direct access for DIO)

I/O HW Abstraction

partition 0 : partition 1 :

Communication Services (Satellite)

COM HW Abstraction (e.g. CAN, FR)

Communication Drivers (e.g. CAN, FR)

-11 Document ID 53 :

R22

Memory Drivers (e.g. RAM test)

Complex Drivers

73 of 193

I/O Drivers (e.g. Satellite or direct access for DIO)

I/O HW Abstraction

core 0: core 1:

**Example of a Layered Software Architecture for Multi-Core Microcontroller** 

*Architecture – Content of Software Layers*

page id: w

**Example: an ECU with a two core microcontroller**

111b

<sup>73</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Communication Drivers (e.g. ETH)

COM HW Abstraction (e.g. ETH)

Communication Services (Master)

*Architecture – Content of Software Layers*

**Detailed View of Distributed BSW Modules** 

several partitions and cores. All partitions

➢ Modules can either be completely identical on

each partition, as shown for the DIO driver out

➢ BSW modules can be distributed across

dependent branching to realize different

a call to the master from the according

➢ The arrows indicate which components are

involved in the handling of a service call,

depending on the approach to distribution and

behavior. Com service and PWM driver use

master-satellite communication for processing

◼ The communication between master and

satellite is not standardized. For example,

it can be based on functions provided by

the BSW scheduler or on shared memory.

➢ As an alternative, they can use core-

share the same code.

of I/O stack in the figure.

satellites.

page id: w

**Example: an ECU with a two core microcontroller**

111e

<sup>74</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

on the origin of the call. **Microcontroller (µC)**

ECU

**RTE**

**Application Layer**

partition 0 : partition 1 :

Communication Services

R22

-11 Document ID 53 :

(Satellite) I/O HW

Abstraction

I/O Driver

PWM Master

I/O Driver

DIO

74 of 193

core 0: core 1:

Communication Drivers

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

I/O Driver

I/O HW Abstraction

> I/O Driver

PWM Satellite

DIO

Communication Services (Master)

COM HW Abstraction

◼ all these partitions are trusted

Other BSW modules

➢ One EcuM per core (each in a trusted partition)

◼ Master EcuM starts all Satellite EcuMs

75

page id: w

111f

OS

EcuM

*Architecture – Content of Software Layers*

**Overview of BSW Modules, OS, BswM and EcuM on Multiple Partitions**

➢ Basic Software Mode Manager (BswM) in every partition that runs BSW modules

Other BSW modules

➢ EcuM on that core that gets started via the boot-loader is the master EcuM

ECU

partition 0 : partition 1 : partition 2 : partition 3 : partition 4 :

core 0: core 1:

**Application Layer**

**RTE**

BswM BswM BswM BswM

O S EcuM

Other BSW modules

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Other BSW modules

Other BSW modules

R22

75 of 193

-11 Document ID 53 :

BswM

**Microcontroller (µC)**

AUTOSAR OS iOC

communication

**Example: an ECU with a two core microcontroller**

 Inter OsApplication

*Architecture – Content of Software Layers*

the same ECU. The IOC is part of the OS.

**Scope: Multi-Core System Services**

a service is determined at runtime.

**core 0:**

page id: w

111c

<sup>76</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

System Services

➢ The IOC, as shown in the figure, provides communication

…

Diagnostic Event Manager

Function Inhibition Manager

Default Error Tracer

services which can be accessed by clients which need to communicate across OS-Application boundaries on

➢ BSW modules can be executable on several cores, such

as the ComM in the figure. The core responsible for executing

ECU State Manager

➢ Every core runs a kind of ECU state management.

Core 0

Microcontroller

Basic Softw

are Mode Manager **core 1:**

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

System Services

System Services

**Microcontroller (µC)**

RTE

Application Layer

Communication Manager

R22

76 of 193

AUTOSAR OS ECU state management Core 1

iOC Inter OsApplication

communication

-11 Document ID 53 :

Communication Manager

1. Overview of Software Layers

3. Content of Software Layers in Multi-Core Systems

**4. Content of Software Layers in Mixed-Critical Systems** 

<sup>77</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

77 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

2. Content of Software Layers

5. Overview of Modules

6. Interfaces: General Rules

3 . Integration and Runtime Aspects

7. Interfaces: Interaction of Layers

8. Overview of CP Software Clusters

*Table of contents* **1 . Architecture**

page id: toc01

2 . Configuration

Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

BSW modules

OS

MCU

**S W-C S W-C S W-C S W-C**

**RTE**

Other BSW module s

BSW modules

**Hardware** 

Example for usage of method (1)

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

QM Application

BSW modules

R22

78 of 193

-11 Document ID 53 :

BSW modules

QM Application ASIL Application

BSW partition – all modules ASIL

BSW modules

78➢ AUTOSAR offers a flexible

modules are

separated into

Note: The partitions are based on OS-Applications. The TRUSTED attribute of the OS-Application is not related to ASIL/non-ASIL.

approach to support

page id: w

xy8f

methods can be used:

safety relevant ECUs. Two

1. All BSW modules

are developed

required ASIL

2. Selected modules

are developed

according to ASIL.

ASIL and non-ASIL

different partitions

(BSW distribution)

according to the

*Architecture – Content of Software Layers*

**Overview of AUTOSAR safety handling** 

Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

MCU

**S W-C S W-C S W-C S W-C**

**RTE**

Other BSW modules

QM BSW partition ASIL BSW partition

Other BSW modul es

**Hardware** 

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

QM Application

WdgIf

WdgM

Wdg

R22

79 of 193

-11 Document ID 53 :

QM Application ASIL Application

79➢ Example of using different

in own partition

WdgM via RTE

BSW partitions

page id: w

xy9f

partition

◼ Watchdog stack is

placed in a own

◼ ASIL and non-ASIL

SW-Cs can access

◼ Rest of BSW is placed

*Architecture – Content of Software Layers*

**AUTOSAR BSW distribution for safety systems**

OS

**Other BSW modules**

**Other BSW modules**

**Other BSW modules** Other BSW modules

1. Overview of Software Layers

3. Content of Software Layers in Multi-Core Systems

4. Content of Software Layers in Mixed-Critical Systems

<sup>80</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

80 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

2. Content of Software Layers

**5. Overview of Modules**

3 . Integration and Runtime Aspects

6. Interfaces: General Rules

7. Interfaces: Interaction of Layers

8. Overview of CP Software Clusters

*Table of contents* **1 . Architecture**

page id: toc01

2 . Configuration

**Onboard Device Abstraction**

ComM BswM

WdgM

WdgIf

Wdg

Gpt Mcu CorTst

*Architecture*

AUTOSAR OS

EcuM

Dem

FiM Det StbM

page id: 9dfc8

<sup>81</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

FlsTst RamTst

TmSecOC

**System Services Memory Services**

**Microcontroller**

Spi

**Communication Drivers**

Can

Fr

Eth

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Nm

SM Nm If

Lin

Trcv. ext. Drv

**Communication Hardware Abstraction**

xxx Interface

Tp

PduR

DcmDlt

**Communication Services**

Com

IpduM

**Microcontroller Drivers Memory Drivers I/O Drivers**

Eep

Fls

**Memory Hardware Abstraction**

NvM

MemIf

MemAcc Fee Ea

> Mem

**AUTOSAR Runtime Environment (RTE)**

Xf

**Application Layer**

**Overview of Modules – Implementation Conformance Class 3 - ICC3**

This figure shows the mapping of basic software modules to AUTOSAR layers

**Not all modules are shown here**

81 of 193

R22

**Complex Drivers**

**I/O Hardware Abstraction**

I/O Signal Interface

Pw

Adc

-11 Document ID 53 :

Driver for ext. I/O ASIC

> Dio

Port

m

Icu

Ocu

Driver for ext. ADC ASIC

*Architecture*

**CAN**

CAN

CAN St Mgr …

CAN Driver

CAN Interface

CAN TP

**Com Services**

defined approach for ICC2 compliance.

COM

PDU Router

**… … OS \***

NM **…**

..

page id: 92jc9

<sup>82</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Overview of Modules – Implementation Conformance Classes – ICC2**

**AUTOSAR Runtime Environment**

**ECU Hardware**

… ICC3 module ICC2 clusters

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

R22

82 of 193

**Application Layer**

The clustering shown in this document is the one defined by the project so far. AUTOSAR is currently not restricting the clustering

clusterings. There might be different AUTOSAR ICC2 clusterings against which compliancy can be stated based on a to be

on ICC2 level to dedicated clusters as many different constraint and optimization criteria might lead to different ICC2

*Architecture*

page id: 94t21

<sup>83</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Overview of Modules – Implementation Conformance Classes – ICC1**

In a basic software which is compliant to ICC1 no modules or clusters are required.

The inner structure of this proprietary basic software is not specified.

**Proprietary software**

**ECU Hardware**

R22

83 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**AUTOSAR Runtime Environment**

**Application Layer**

*Architecture*

➢ buses,

➢ boot loaders and

➢ Applications

module specification.

For example the behavior towards:

page id: 94p21

<sup>84</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Overview of Modules – Implementation Conformance Classes – behavior to the outside**

Additionally, the ICC1/2 configuration shall be compatible regarding the system description as in ICC3.

Basic software (including the RTE) which is AUTOSAR compliant (ICC1-3) has to behave to the outside as specified by the ICC3

**Basic Software**

**ECU Hardware**

ICC 3 compliant

84 of 193

behavior

R22

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**AUTOSAR Runtime Environment**

**Application Layer**

1. Overview of Software Layers

3. Content of Software Layers in Multi-Core Systems

4. Content of Software Layers in Mixed-Critical Systems

<sup>85</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

85 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

2. Content of Software Layers

**6. Interfaces: General Rules**

7. Interfaces: Interaction of Layers

8. Overview of CP Software Clusters

5. Overview of Modules

3 . Integration and Runtime Aspects

*Table of contents* **1 . Architecture**

page id: toc01

2 . Configuration

*Interfaces*

page id: tz76a

Interface

**Type of Interfaces in AUTOSAR**

AUTOSAR Interface

Standardized AUTOSAR

Standardized Interface

<sup>86</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

An "AUTOSAR Interface" defines the information exchanged between

software-components and/or BSW modules can communicate with each other (send or receive information or invoke services). AUTOSAR makes

A "Standardized AUTOSAR Interface" is an "AUTOSAR Interface" whose syntax and semantics are standardized in AUTOSAR. The "Standardized AUTOSAR Interfaces" are typically used to define AUTOSAR Services,

software components and/or BSW modules. This description is

it possible to implement this communication between Software-Components and/or BSW modules either locally or via a network.

which are standardized services provided by the AUTOSAR Basic

A "Standardized Interface" is an API which is standardized within

language (like "C"). Because of this, "standardized interfaces" are

AUTOSAR without using the "AUTOSAR Interface" technique. These

"Standardized Interfaces" are typically defined for a specific programming

typically used between software-modules which are always on the same

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

R22

86 of 193

-11 Document ID 53 :

ECU. When software modules communicate through a "standardized

interface", it is NOT possible any more to route the communication

Software to the application Software-Components.

between the software-modules through a network.

independent of a specific programming language, ECU or network technology. AUTOSAR Interfaces are used in defining the ports of software-components and/or BSW modules. Through these ports

**Components and interfaces view (simplified)**

**AUTOSAR Interface**

**Standardized Interface**

> **Operating System**

**Application Software Component**

**Actuator Software Component**

**AUTOSAR Interface**

**Standardized AUTOSAR Interface**

**Services**

**Standardized Interface**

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

<sup>87</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Note: This figure is incomplete with respect to the possible interactions between the layers.

**Standardized**

**Interface**

ECU-Hardware

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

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

> 87 of 193

R22

**AUTOSAR Interface**

**..............**

**Standardized Interface**

**ECU Abstraction**

**Standardized Interface**

**AUTOSAR Interface**

**Microcontroller Abstraction**

-11 Document ID 53 :

AUTOSAR

Software

**Microcontroller (µC)**

*Interfaces: General Rules*

**General Interfacing Rules**

NVRAM manager

Services Layer: horizontal interfaces are allowed Example: Error Manager saves fault data using the **Vertical Interfaces**

below

allowed

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

One Layer may access all interfaces of the SW layer

Bypassing of one software layer should be avoided

Bypassing of two or more software layers is not

A module may access a lower layer module of

All layers may interact with system services.

Bypassing of the µC Abstraction Layer is not allowed

another layer group (e.g. SPI for external hardware)

-11 Document ID 53 :

R22

88 of 193

ECU Abstraction Layer: horizontal interfaces are

A complex driver may use selected other BSW

allowed due to performance reasons.

AUTOSAR SW Comp 3

µC Abstraction Layer: horizontal interfaces are not allowed. Exception: configurable notifications are

> AUTOSAR SW Comp 4

AUTOSAR SW Comp 5

**Horizontal Interfaces**

page id: a6ztr

allowed

modules

AUTOSAR SW Comp 1

*Interfaces: General Rules*

This normative matrix shows the allowed

AUTOSAR Basic Software layers

**Layer Interaction Matrix**

interactions between

✓ allowed to use not allowed to

restricted use

(callback only)

The matrix is read

*Example:*"I/O

allowed to use System Services

and Hardware, but no other

(gray background indicates "non-Basic Software"

use

**row-wise**:

Drivers are

layers".

layers)

page id: 1xdfr

<sup>89</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

SW Components / RTE

uses

System Services / OS

Communication Services

Off-board Comm. Services

I/O Hardware Abstraction

Memory HW Abstraction

Comm. HW Abstraction\*

Crypto HW Abstraction

Microcontroller Drivers

Communication Drivers\*

\*: includes w ired and w ireless communication

Memory Drivers

Crypto Drivers

I/O Drivers

Onboard Device Abstr.

Memory Services

Crypto Services

System Services / OS

✓

✓

✓

✓

✓

✓

✓

✓

✓

Memory Services

✓

✓

✓

✓

✓

✓

✓

✓ ✓

Crypto Services

✓

✓

✓

✓

Complex Drivers restricted access -> see the following two slides

✓

✓

✓

✓

✓ ✓ ✓

 Communication Services

Off-board Comm. Services

✓

Complex Drivers

✓

✓ ✓

✓ ✓ ✓

✓ ✓

 I/O Hardware Abstraction

Onboard Device Abstr.

✓

Memory HW Abstraction

✓

Crypto HW Abstraction

✓

✓ ✓

✓ ✓

✓ ✓

✓ ✓ ✓ ✓

✓ ✓ ✓ ✓

✓ ✓

✓ ✓

✓ ✓

✓ ✓

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

✓ ✓

Comm. HW Abstraction\*

✓

✓ ✓

✓ ✓

Microcontroller Drivers

✓

✓

Memory Drivers

✓

✓ ✓

✓ ✓

✓ ✓ ✓ ✓

-11 Document ID 53 :

Crypto Drivers

✓

Communication Drivers\*

✓

I/O Drivers

✓

✓

✓

✓

✓

89 of 193

R22

Microcontroller Hardware

✓

without being noticed by the upper module)

➢ The respective interfaces are defined to be re-entrant.

➢ If call back routines are used, the names are configurable

*Interfaces*

page id: 11122

**Interfacing with Complex Drivers (1)**

to a Complex Driver. If this is the case,

the following rules apply:

AUTOSAR module.

Complex Drivers may need to interface to other modules in the layered software architecture, or modules in

the layered software architecture may need to interface

**1 . Interfacing from modules of the layered software architecture to Complex Drivers**

**2 . Interfacing from a Complex Driver to modules of the layered software architecture**

This is only allowed if the Complex Driver offers an interface which can be generically configured by the accessing

Complex Drivers

**Microcontroller (µC)**

R22

90 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

RTE

Application Layer

A typical example is the PDU Router: a Complex Driver may implement the interface module of a new bus system.

Again, this is only allowed if the respective modules of the layered software architecture offer the interfaces, and are

➢ No upper module exists which does a management of states of the module (parallel access would change states

<sup>90</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

This is already taken care of within the configuration of the PDU Router.

prepared to be accessed by a Complex Driver. Usually this means that

*Interfaces*

page id: 11123

➢ The SPI driver

➢ The GPT driver

➢ Det, Dem and Dlt

**Interfacing with Complex Drivers (2)**

**In general, it is possible to access the following modules:**

as exclusive access points to state management

➢ The I/O drivers with the restriction that re-entrancy often only exists for

➢ The NVRAM Manager as exclusive access point to the memory stack

➢ The Watchdog Manager as exclusive access point to the watchdog stack

group/channel/etc. is mostly not allowed. This has to be taken care of during configuration.

➢ The Communication Manager (only from upper layer) and the Basic Software Mode Manager

➢ The NM Interface Module as exclusive access point to the network management stack

➢ The PDU Router as exclusive bus and protocol independent access point to the communication stack

➢ The bus specific interface modules as exclusive bus specific access point to the communication stack

➢ The OS as long as the used OS objects are not used by a module of the layered software architecture

Still, for each module it is necessary to check if the respective function is marked as being re-entrant. For example, 'init' functions are usually not re-entrant and should only be called by the ECU State Manager.

Complex Drivers

**Microcontroller (µC)**

R22

91 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

RTE

Application Layer

separate groups/channels/etc. Parallel access to the same

*Interfaces*

page id: q1123

core.

different core.

**Interfacing with Complex Drivers (3)**

**In case of multi-core architectures, there are additional rules:**

➢ Crossing partition and core boundaries is permitted for module

responsible for executing a call to a BSW service is determined

internal communication only, using a master/satellite implementation.

➢ Consequently, if the CDD needs to access standardized interfaces of the BSW, it needs to reside on the same

➢ In case a CDD resides on a different core, it can use the normal port mechanism to access AUTOSAR interfaces and standardized AUTOSAR interfaces. This invokes the RTE, which uses the IOC mechanism of the operating

➢ However, if the CDD needs to access standardized interfaces of the BSW and does not reside on the same core,

◼ or a stub part of the CDD needs to be implemented on the other core, and communication needs to be organized CDD-local using the IOC mechanism of the operating system similar to what the RTE does.

➢ Additionally, in the latter case the initialization part of the CDD also needs to reside in the stub part on the

◼ either a satellite providing the standardized interface can run on the core where the CDD resides and forward

Complex Drivers

**Microcontroller (µC)**

R22

92 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

RTE

Application Layer

➢ The BSW can be distributed across several cores. The core

by the task mapping of its BswOperationInvokedEvent.

system to transfer requests to the other core.

the call to the other core

1. Overview of Software Layers

3. Content of Software Layers in Multi-Core Systems

4. Content of Software Layers in Mixed-Critical Systems

<sup>93</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

93 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

2. Content of Software Layers

5. Overview of Modules

6. Interfaces: General Rules

3 . Integration and Runtime Aspects

**7. Interfaces: Interaction of Layers**

8. Overview of CP Software Clusters

*Table of contents* **1 . Architecture**

page id: toc01

2 . Configuration

➢ How do the software layers interact?

➢ How do the software interfaces look like?

➢ What is inside the ECU Abstraction Layer?

➢ How can abstraction layers be implemented efficiently?

<sup>94</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

94 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

*Interfaces: Interaction of Layers – Example "Memory"*

**The following pages explain using the example "memory":**

➢ What are the features / difference of the available memory service modules?

**Introduction**

page id: 2w

fr5

(manager) • Storage of model specific car data/code • Very few users, typically only one

• Typical size in MiB

hardware impact their design and how access is realized.

**NvM** • Storage of module data (e.g. Error information,

diagnostic data, ...)

in parallel.

**BndM** • Storage of car specific data

**FOTA**

page id: 2w

f66

➢ The following table lists the properties of the modules and related NV memory.

special configuration info, status information,

• Supports many reader/writer (BSW and SW-C)

shutdown, but intermediate reads/writes during

• Mostly read during start-up and written in

• (Very rare) Writes via diagnostics, only in "controlled environment" (e.g. repair shop) • Supports many readers (SW-C) in parallel

• Write new data in the background e.g. over several driving cycles (interruptible and

• Users have direct access via pointer

normal operation are also supported

<sup>95</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

*Background: Comparison between memory service modules and memory types*

➢ The different service modules (memory managers) abstract from the used non-volatile (NV) memory, but the properties of the

**Module Use cases, features Supported NV memory properties Example hardware**

indirect (e.g. via SPI) NV access

not work → NvM always buffer the

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

data) • Internal data flash

• Parallel read of NV data is required • Internal data flash • Internal code flash

abstraction/partitioning) • Internal and

(via Flash eeprom

external code flash

R22

95 of 193

-11 Document ID 53 :

• External eeprom /

emulation)

data flash

write-i n-same-HW-segment may

• Serialized access (read-while-

pointer) is required

➢ There are constraints on the use of the different listed modules depending on the properties of the used NV hardware.

• Typical data size per user is bytes to some KiB • Direct (memory mapped) and

• Typical size many KiB • Direct access of NV data (via

preemptable update procedure) • Read-While-Write (e.g. via memory

<sup>96</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

*Interfaces: Interaction of Layers – Example "Memory"*

Memory Hardw are Abstraction

Memory Services

NVRAM Manager

MemIf\_Read( ) MemIf\_Write( )

> Memory Drivers Internal Flash Driver

Flash EEPROM Emulation

Fls\_Read( ) Fls\_Write( )

> 96 of 193

Fee\_Read( ) Fee\_Write( )

Flash

Memory Abstraction Interface

Spi\_ReadIB( ) Spi\_WriteIB( )

COM Drivers

External EEPROM Driver

EEPROM Abstraction

SPIHandlerDriver

SPI

CS SPI CS SPI

-11 Document ID 53 :

External EEPROM

R22

**µC** 

Onboard Device Abstraction

Watchdog Interface

Wdg\_Trigger( )

WdgIf\_Trigger( )

System Services

Watchdog Manager

External Watchdog Driver

> External Watchdog

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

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

➢ routing during runtime based on device index (int/ext) ➢ routing during runtime based on the block index (e.g. >

➢ routing during configuration time via ROM tables with

function pointers inside the NVRAM Manager (in this case the emory Abstraction Interface only exists "virtually")

used in parallel to the external EEPROM. The EEPROM Abstraction and the Flash EEPROM Emulation have an

higher priority than the EEPROM access.

API that is semantically identical.

0x01FF = external EEPROM)

Watchdog Manager interact with drivers on an assumed

external watchdog connected to the microcontroller via the

<sup>97</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

*Interfaces: Interaction of Layers – Example "Memory"*

Memory Hardw are Abstraction

MemIf\_Read( ) MemIf\_Write( )

> Memory Drivers Internal Memory Driver

Flash EEPROM Emulation

Mem\_Read( )

Fee\_Read( )

Fee\_Write()

MemAcc\_Read( )

MemAcc\_Write()

Mem\_Write()

97 of 193

Flash

Memory Services NVRAM Manager

Memory Abstraction Interface

Memory Access

COM Drivers

EEPROM Abstraction

External Mem Driver

Spi\_ReadIB( ) Spi\_WriteIB( )

SPIHandlerDriver

SPI

CS SPI SPI <sup>1</sup> CS<sup>2</sup>

-11 Document ID 53 :

External EEPROM

R22

**µC** 

Onboard Device Abstraction

Watchdog Interface

Wdg\_Trigger( )

WdgIf\_Trigger( )

System Services Watchdog Manager

External Watchdog Driver

> External Watchdog

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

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

➢ routing during runtime based on device index (int/ext) ➢ routing during runtime based on the block index (e.g. >

➢ routing during configuration time via ROM tables with

function pointers inside the NVRAM Manager (in this case the emory Abstraction Interface only exists "virtually")

used in parallel to the external EEPROM. The EEPROM Abstraction and the Flash EEPROM Emulation have an

higher priority than the EEPROM access.

API that is semantically identical.

0x01FF = external EEPROM)

Watchdog Manager interact with drivers on an assumed

external watchdog connected to the microcontroller via the

Use-case NVRAM Manager (NvM):

External diagnostic request

(WriteDataByIdentifier)

*Diagnostic serialized data*

or small in its size

Persistent data which is high frequently updated

<sup>98</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Memory Hardw are Abstraction

Memory Drivers

Flash Driver

Flash

-11 Document ID 53 :

Memory Services

**RTE**

Application Layer

**NvBlock S W-C**

BndM\_GetBlockPtr() (C-func)

BulkNvData Manager

**µC** 

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Memory Abstraction Interface

Flash EEPROM Emulation

R22

MemIf\_Read() MemIf\_Write()

Fls\_Read() Fls\_Write( )

> 98 of 193

Fee\_Read() Fee\_Write( )

NVRAM Manager

*Interfaces: Interaction of Layers – Example "Memory"*

*ImplementationDataPrototype*

BndM\_WriteStart( )

BndM\_WriteFinalize( )

BndM\_WriteBlock\_shortname()

**Bulk NV Data Manager**

and additionally huge in size.

Use-case Bulk NV Data Manager (BndM):

Persistent data which is very infrequently written

DCM

Transfomer\_Inv

page id: 664b1

<sup>100</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Nv

ob inish

*Interfaces: Interaction of Layers – Example "Memory"*

➢ Use-case: large data blocks frequently written with only small local changes

Nv

◼ The actual algorithm is vendor-specific (block split, compression, delta,…)

riteBlock

irrorCallback

continue in

Nv main function

vendor specific compression

emIf rite

obEndNotification

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

R22

100 of 193

-11 Document ID 53 :

Nv

 **lo ompression**

S C Nv emIf

**NvM Block Compression**

page id: 664c1

<sup>101</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Memory Hardw are Abstraction

Memory Services

NVRAM Manager

Memory Abstraction Interface

BlockNumber, DataBufferPtr)

Ea\_Write(

EEPROM Abstaction

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Flash EEPROM Emulation

R22

101 of 193

-11 Document ID 53 :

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

uint16 BlockNumber,

uint8 \*DataBufferPtr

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

<sup>102</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

*Interfaces: Interaction of Layers – Example "Memory"*

This is the usual use case. In this situation, the Memory Abstraction can, in case of source code availability, be implemented as a simple macro which neglects the DeviceIndexparameter. The following example shows

No additional code at runtime, the NVRAM Manager virtually accesses the EEPROM Abstraction or the Flash

R22

102 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

#include "Ea.h" /\* for providing access to the EEPROM Abstraction \*/

#define MemIf\_Write(DeviceIndex, BlockNumber, DataBufferPtr) \

**Implementation of Memory Abstraction Interface**

Ea\_Write(BlockNumber, DataBufferPtr)

**Situation 1: only one NV device type used**

the write function only:

File MemIf.h:

File MemIf.c:

Does not exist

Emulation directly.

**Result:**

...

page id: w

fgz7

The Memory Abstraction Interface causes no overhead.

<sup>103</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

*Interfaces: Interaction of Layers – Example "Memory"*

**Implementation of Memory Abstraction Interface**

only:

page id: 12345

File MemIf.h:

File MemIf.c:

**Result:**

**Situation 2: two or more different types of NV devices used**

extern const WriteFctPtrType WriteFctPtr[2];

WriteFctPtr[DeviceIndex](BlockNumber, DataBufferPtr)

#define MemIf\_Write(DeviceIndex, BlockNumber, DataBufferPtr) \

#include "Ea.h" /\* for getting the API function addresses \*/ #include "Fee.h" /\* for getting the API function addresses \*/ #include "MemIf.h" /\* for getting the WriteFctPtrType \*/

const WriteFctPtrType WriteFctPtr[2] = {Ea\_Write, Fee\_Write};

In this case the DeviceIndexhas to be used for selecting the correct NV device. The implementation can also be very efficient by using an array of pointers to function. The following example shows the write function

The same code and runtime is needed as if the function pointer tables would be inside the NVRAM Manager.

R22

103 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

<sup>104</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

*Interfaces: Interaction of Layers – Example "Memory"*

➢ Abstraction Layers can be implemented very efficiently

➢ The Memory Abstraction Interface eases the access of the NVRAM Manager to one or more

R22

104 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

➢ Abstraction Layers can be scaled

EEPROM and Flash devices

**Conclusion**

page id: w

 wwee

**Conclusions:**

The PDU contains SDU and PCI.

<sup>105</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

*Interfaces: Interaction of Layers – Example "Communication"*

Layer N-1

TP

CAN IF

Layer N+1

data structure PDU

LayerN\_Tx(\*PDU);

void LayerN\_Tx(\*SDU);

LayerN+1\_Tx(\*PDU);

R22

105 of 193

void LayerN+1\_Tx(\*SDU);

PCI data structure SDU

PCI data structure

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

PCI data structure SDU

-11 Document ID 53 :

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

Information". his Information is needed to pass a SDU from one instance of a specific protocol layer to another instance. E.g. it contains source and

➢ **Explanation of terms:**

A SDU is part of a PDU.

target information.

this PDU as its SDU.

receiving side.

➢ **SDU**

page id: 10zow

➢ **PCI**

➢ **PDU**

**Examples**:

page id: 94j42

➢I-PDU or I-SDU

**Layer 6:**

**Layer 3:**

**Layer 2:**

**Presentation** 

➢CAN FF N-PDU or FR CF N-SDU

**ISO Layer Layer** 

➢LIN L-PDU or FR L-SDU

*Interfaces: Interaction of Layers*

**SDU and PDU Naming Conventions**

For PDU: <*bus prefix*> <*layer prefix*> - PDU

For SDU: <*bus prefix*> <*layer prefix*> - SDU

**Prefix**

The naming of PDUs and SDUs respects the following rules:

The *bus prefix* and *layer prefix* are described in the following table:

**(Interaction)** <sup>I</sup> COM, DCM I-PDU N/A <sup>I</sup> PDU router, PDU

**Network Layer** <sup>N</sup> TP Layer N-PDU CAN SF

**AUTOSAR Modules**

**PDU Name CAN /** 

multiplexer I-PDU N/A

**Data Link Layer** <sup>L</sup> Driver, Interface L-PDU CAN LIN F R

**TTCAN prefix**

CAN FF CAN CF CAN FC

**Example "Communi ation" (1)**

<sup>106</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

For details on the frame types, please refer to the

AUTOSAR Transport Protocol specifications for CAN,TTCAN, LIN and FlexRay.

LIN SF LIN FF LIN CF LIN FC

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Microcontroller (µC)**

**LIN prefix FlexRay** 

**prefix**

FR SF FR FF FR CF FR FC Communication Drivers

**S F**:

**F F**:

**C F**:

**F C**:

R22

-11 Document ID 53 :

Single Frame

First Frame

Consecutive

Flow Control

106 of 193

Frame

Communication Services COM HW Abstr.

RTE

Application Layer

*Interfaces: Interaction of Layers*

◼ Provides routing of PDUs between different abstract communication controllers and upper layers

◼ Provides TP routing on-the-fly. Transfer of TP data is started before full TP data is buffered

◼ Provides routing of individual signals or groups of signals between different I-PDUs

◼ Start and Shutdown the hardware units of the communication systems via the interfaces

network managements handled by the NM Coordinator

<sup>107</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

◼ Scale of the Router is ECU specific (down to no size if e.g. only one communication controller exists)

◼ Synchronization of Network States of different communication channels connected to an ECU via the

R22

107 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Example "Communi ation" (2)**

➢ Communication State Managers:

◼ Control PDU groups

**Components**

page id: 5udw

1

➢ PDU Router:

➢ NM Coordinator:

➢ COM:

*Interfaces: Interaction of Layers*

**Example "Communi ation" (3)**

page id: 3hd8w

XCP

paths.

Ethernet Protocol

Secure Onboard Communication

SOME/IP TP

I-PDU

I-PDU

*See description on next slide*

**Note**: This image is not complete with respect to all internal communication

<sup>108</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Eth Driver FlexRay Driver

L-PDU L-PDU

Eth Interface FlexRay Interface Abstraction

<sup>1</sup>The Interface between PduR and Tp differs significantly compared to the interface between PduR and the Ifs.

In case of TP involvement a handshake mechanism is implemented allowing the transmission of I-Pdus > Frame size. <sup>2</sup> CanIf with TTCAN serves both CanDrv with or without TTCAN. CanIf without TTCAN cannot serve CanDrv with TTCAN.

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

CAN Interface<sup>2</sup>

I-PDU I-PDU<sup>1</sup> I-PDU I-PDU

N-PDU I-PDU

CAN Tp

PDU Router

I-PDU

Diagnostic Log and Trace

N-PDU

FlexRay Tp I-PDU

Diagnostic Communication Manager

**RTE**

Manager Signals

Eth State Manager

FlexRay State Manager Communication

CAN State Manager

Module I-PDU<sup>1</sup>

-11 Document ID 53 :

CAN Driver<sup>2</sup> LIN Low Level Driver L-PDU L-PDU

TTCAN State Manager

J1939Tp I-PDU<sup>1</sup>

N-PDU

Communication

NM

NM Coordinator

> NM Module

NM Module NM

Generic NM interface

LIN State Manager

LIN Interface (incl. LIN TP)

R22

Communication Drivers

HW

108 of 193

AUTOSAR COM

IPDU Multiplexer

I-PDU

<sup>109</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

*Interfaces: Interaction of Layers*

of and inside the Ethernet

protocol stack.

page id: eed8w

**Example "Communi ation" (4) – Ethernet Protocol**

Communication HW

UDP NM

TCP/IP Communication Services

109 of 193

Communication Drivers

Eth Interface Abstraction

R22

Eth Driver

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

UDP TCP

Datagram I-PDUs

Messages Streams

Packet Segment

IPv4/v6

ARP/ND ICMP

Socket Adaptor

DoIP

BswMI-PDUs I-PDUs

DHCP

➢ This figure shows the interaction

S d

Eth. Frame

-11 Document ID 53 :

PDU Router

**Note**: This image is not complete with respect to all internal communication

CAN XL Transceiver

paths.

*Interfaces: Interaction of Layers*

Secure Onboard Communication

SOME/IP TP

page id: xmd8w

I-PDU

I-PDU

<sup>110</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Eth Interface

Ethernet Protocol

L-PDU

Diagnostic Log and Trace

I-PDU

PDU Router

Diagnostic Communication Manager

AUTOSAR COM

IPDU Multiplexer

I-PDU

I-PDU

**Example "Communi ation" (5) - Ethernet and CAN communication using CAN XL**

**RTE**

Manager Signals

Complex Drivers

CDD

User-Def ined-I-PDU

110 of 193

R22

Communication HW Abstraction

-11 Document ID 53 :

NM Coordinator

> NM Module

Generic NM interface

Communication

CAN State Manager

Communication Drivers I-PDU

N-PDU

J1939Tp I-PDU

CAN Interface

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

CAN Tp

CAN XL Driver L-PDU I-PDU N-PDU I-PDU

*Interfaces: Interaction of Layers* 

page id: srs11

➢ How do the software layers interact?

➢ How do the software interfaces look like?

**Example "Data Transformation" (1) – Introduction**

**The following pages explain communication with Data Transformation:**

<sup>111</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

111 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

*Interfaces: Interaction of Layers* 

used for inter-ECU communication.

**Functionality**

page id: srs12

RTE.

used.

transformer.

the COM module.

This example shows the data flow if data transformation is

A SW-C sends data configured to be transmitted to a remote

ECU and subject to data transformation. This data transformation doesn't use in-place buffer handling.

➢ The RTE calls the SOME/IP transformer as the first

➢ Afterwards, the RTE executes the Safety transformer which is second in the transformer chain. The Safety transformer's input is the output of the SO E/IP

➢ The Safety transformer protects the data and writes the output into another buffer provided by the RTE. A new buffer is required because in-place buffer handling is not

➢ The RTE transfers the final output data as a byte array to

transformer in the chain and transfers the data from the

writes the output (byte array) to a buffer provided by the

S W-C . ➢ The SOME/IP transformer executes the transformation and

<sup>112</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

AUTOSAR COM

> 112 of 193

**RTE** Transformer Coordination

**S W-C Application Layer**

R22

-11 Document ID 53 :

E2E Transformer

Buffer 1 Buffer 2

SOME/IP Transformer

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Example "Data Transformation" (2) – Example and First Look**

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

<sup>113</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

AUTOSAR COM

> 113 of 193

R22

-11 Document ID 53 :

**RTE**

Com\_SendDynSignal

Signal1, buffer2, buffer2Length

(

)

**Example "Data Transformation" (3) – Closer Look at Interfaces**

**S W-C**

Rte\_Write(data**)**

(

)

buffer2, &buffer2Length, buffer1, buffer1Length

SafetyXf\_Safety\_Signal1

Transformer Coordination

Buffer 1 Buffer 2

E2E Transformer SOME/IP

Transformer

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

SomeIpXf\_SOMEIP\_Signal1

(

buffer1, &buffer1Length,

data )

CRCs and sequence counters (SC).

*Interfaces: Interaction of Layers* 

communication matrix.

The *COM Based Transformer* provides serialization

functionality to the transformer chain based on a fixed

➢ The *COM Based Transformer* is the first transformer (serializer) and gets the data from the application via the

➢ Based on the COM configuration (communication matrix)

➢ The transformer payload is passed to the COM module as

one array of byte via the Com\_SendSignalGroupArrayAPI.

transmission mode selection based on the communication

➢ Other transformers may enhance the payload to have

➢ The COM module can be configured to perform

the data is serialized exactly in the same way as the COM module would have done it (endianess, sign extension).

The fixed communication matrix allows an optimized placement

of signals into PDUs (e.g. a booleandata can be configured to only occupy one bit in the PDU). This enables the usage of transformer chains in low payload networks like Can or

**Goal**

page id: srs14

Lin.

**Functionality**

RTE.

matrix definition.

<sup>114</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

CRC D1

Signal Pdu

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Com Based Transformer

S C D2 D3 D4

-11 Document ID 53 :

R22

Other Transformer

Buffer 1 Buffer 2

**RTE** Transformer Coordination

**S W-C Application Layer**

AUTOSAR COM

> 114 of 193

**Example "Data Transformation" (4) – COM Based Transformation**

SOME/IP Serialized Bytes

*Interfaces: Interaction of Layers* 

**Signal-Service-Translation (1)**

**Goal**

page id: sst01

**Functionality**

<sup>115</sup> Document ID 053 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Service Interface - Events

Adaptive Platform restricts communication to Service-oriented communication, the rest of the vehicle however

still uses Signal-based communication means - therefore a translation of these two approaches has to be

➢ The definition and implementation of the Classic platform signal-service-translation shall be done inside an

➢ The **Translation Software Component** has Ports defined and the payload is described using **PortInterfaces**

Adaptive Application Classic SW-C

Service oriented communication Signal based communication

Translation

Application SW-C

a b c d a d c b

S/R Interface - Data Elements

Com Pdu

R22

115 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

performed in order to allow an interaction between Classic and Adaptive Platform.

Application Software Component, the so called **Translation Software Component**.

◼ Signal-to-service: Ports for incoming signals and Ports for outgoing events

◼ Service-to-signal: Ports for incoming events and Ports for outgoing signals

SOME/IP Serializer

E2E Transformer

*Interfaces: Interaction of Layers* 

and the ISignalIPdus may be safety and security protected.

for the control path using BswM and ServiceDiscovery.

transported to the service-oriented side, and vice versa.

**Signal-Service-Translation (2)**

**Functionality**

page id: sst02

<sup>116</sup> Document ID 053 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

SOME/IP Header

➢ For the signal-based part the full functionality of the Classic platform **COM-Stack**is available and may be

configured such that the signal-based ISignalIPdus may originate from a variety of sources (Can, Lin, Flexray)

➢ For the service-oriented part it has to be guaranteed that the defined SOME/IP Service actually is compatible to the Adaptive platform. This applies for the payload part (e.g. the SOME/IP serializer has to be used) as well as

➢ The behavioral part of the Translation Software Component itself defines how the data from signal-based side is

Translation Application SW-C

Signal Service Mapping

**RTE**

**COM-Stack**

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

SOME/IP Serialized Bytes

a b c d

a d c b

-11 Document ID 53 :

Com Pdu

COM Based Transformer

E2E Transformer

116 of 193

R22

1. Overview of Software Layers

3. Content of Software Layers in Multi-Core Systems

4. Content of Software Layers in Mixed-Critical Systems

<sup>117</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

117 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

2. Content of Software Layers

5. Overview of Modules

6. Interfaces: General Rules

3 . Integration and Runtime Aspects

7. Interfaces: Interaction of Layers

**8. Overview of CP Software Clusters**

*Table of contents* **1 . Architecture**

page id: toc01

2 . Configuration

*Overview of CP Software Clusters*

**Concept overview**

**Runtime Environment**

**Runtime Env ironment**

**AUTOSAR Interface**

**Software Cluster Connection**

**Services**

**AUTOSAR Interface**

**Application Software Component**

**Application Layer**

**Application Software Component**

> **AUTOSAR Interface**

**Application Software Component**

**Binary Manifest**

**CDDs**

**Application Software Cluster**

**Runtime Env ironment**

**AUTOSAR Interface**

**Software Cluster Connection**

**Services**

**Application Layer**

**Application Software Component**

**AUTOSAR Interface**

**Application Software Component**

**AUTOSAR Interface**

**Application Software Component**

**AUTOSAR Interface**

**Application Software Component**

page id: 7jkf1

Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Software Cluster Connection**

**Microcontroller Microcontroller Abstraction Layer**

**ECU Abstraction Layer**

**Services Layer** 

**Runtime Env ironment**

**Software Cluster Connection**

**AUTOSAR Interface**

**Binary Manifest**

**Services**

**CDDs**

**Application Software Cluster**

**Application Software Component**

**AUTOSAR Interface**

**Application Software Component**

**Binary Manifest**

**CDDs**

**AUTOSAR Interface**

**Application Software Component**

**Application Layer**

**Application Software Cluster**

**CDD**

**Binary Manifest**

**Services**

**AUTOSAR Interface**

**CDDs**

**Binary Manifest**

**Application Software Component**

**Host Software Cluster**

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Application Software Cluster**

**The approach in a nutshell** ➢ Software Cluster enable to split the

**Runtime Env ironment**

**Software Cluster Connection**

**AUTOSAR Interface**

**Application Software Component**

**Application Layer**

monolithic Classic Platform Architecture

➢ Each CP Software Cluster is separately

➢ Software Clusters can be independently

➢ Connections between Software Clusters

➢ Considers the limitation of current micro

➢ In an *Application Software Cluster*,

(with limitations) can be integrated

➢ The *Host Software Cluster* contains the

micro controller dependent modules

including the **Operating System**.

-11 Document ID 53 :

major part of the BSW Stack, especially

R22

118 of 193

controller architectures, e.g. no address

Application SW-Cs and BSW modules

are created on basis of Binary Objects and the information hold in the Binary

into smaller units

buildable

updated

Manifest

virtualization

**Microcontroller Microcontroller Abstraction Layer**

**ECU Abstraction Layer**

**NvM Low Proxy**

**Services Layer** 

**Dem Low Proxy**

*Overview of CP Software Clusters*

**Runtime Environment**

**SwCluC Services CDDs**

**Dem High Proxy**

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

<sup>119</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Dcm Low Proxy** **Host Software Cluster**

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

**xxx Low Proxy** **Application Software Cluster**

**Application Software Component** The module **Software Cluster Connection (SwCluC**) has 3 parts:

based on binary manifest

corresponding **proxy modules**

provide the according APIs

software clusters

Classic Platform

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

➢ **Cross Software Cluster Communication** (SwCluC\_Xcc) provides the features in

◼ to enable the connection of software clusters

◼ for cross interaction and communication of

◼ High Proxies substitute non-local BSW and

BSW modules of the Host Software Cluster

binary meta information for interfaces to be

-11 Document ID 53 :

R22

119 of 193

◼ Lower Proxy modules connect to regular

➢ The **Binary Manifest** (BManif) provides

able to connect software clusters.

➢ Abstraction of non-software cluster-local BSW modules and their APIs in the

<sup>120</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Runtime Env ironment**

**Software Cluster Connection**

**AUTOSAR Interface**

**Binary Manifest**

**Application Software Component**

**RTE**

**SwCluC**

4

**Binary Manifest**

**Services**

**CDDs**

**Application Software Cluster**

**Application Software Cluster**

**Application Software Component**

**AUTOSAR Interface**

**Application Layer**

**Application Software Component**

**SwCluC\_Xcc**

**Application Software Component**

**Application Layer**

➢ **Software Cluster Connection (SwCluC**) enables a flexible handling of interfaces

◼ Interfaces will be connected in a link

◼ If a match is found the connection is

established

with interface changes

➢ **Cross Software Cluster Communication**

pattern and the interface to the RTE

◼ RTE interface: RIPS-Plugin

open

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

RTE-Plugin <sup>1</sup> <sup>1</sup> <sup>2</sup> <sup>2</sup> <sup>3</sup> <sup>3</sup>

process, based on Binary Manifest and match of required and provided entries

◼ If no requester is found the interface stays

◼ If no provider is found, the interface stays open, and default values are provided

◼ This enables update of Software Clusters

(SwCluC\_Xcc) implements the communication

-11 Document ID 53 :

4

R22

120 of 193

**Runtime Env ironment**

**Software Cluster Connection**

**AUTOSAR Interface**

**Services**

**CDDs**

**Application Software Cluster**

*Overview of CP Software Clusters*

**Software Cluster Connection (2)**

**Application Software Component**

**AUTOSAR Interface**

**Application Software Component**

page id: 7jnf3

**Application Layer**

**Binary Manifest** *<*

1. Overview of Software Layers

2 . Interaction of Layers (Examples)

2. Content of Software Layers

5. Overview of Modules

3 . Integration and Runtime Aspects

6. Interfaces

**2 . Configuration**

1 . General

*Table of contents* 1 . Architecture

page id: toc02

<sup>121</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

121 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

3. Content of Software Layers in Multi-Core Systems

4. Content of Software Layers in Mixed-Critical Systems

that are Pre-compile time configurable.

**The AUTOSAR Basic Software supports the following configuration classes:**

set is to be chosen at runtime in case the variation points are bound at run-time.

<sup>122</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

◼ Constant data outside the module; the data can be configured after the module has been

◼ Loadable constant data outside the module. Very similar to [2], but the data is located in a specific memory segment that allows reloading (e.g. reflashing in ECU production line)

Independent of the configuration class, single or multiple configuration sets can be provided by means of variation points. In case that multiple configuration sets are provided, the actually used configuration

In many cases, the configuration parameters of one module will be of different configuration classes.

Example: a module providing Post-build time configuration parameters will still have some parameters

Note: Multiple configuration sets were modeled as a sub class of the Post-build time configuration class

R22

122 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

*Configuration*

**1. Pre-compile time**

compiled

**3. Post-build time**

up to AUTOSAR 4.1.x.

◼ Preprocessor instructions

◼ Code generation (selection or synthetization)

**Overview**

page id: 9000a

**2. Link time**

the module has to be recompiled.

**Required implementation**

*Configuration*

**Use cases**

page id: 9000b

**Restrictions**

**Pre-compile time (1)**

Pre-compile time configuration would be chosen for

This allows to exclude parts of the source code that are not needed

Using #defines results in most cases in more efficient code than

configuration sets identified by means of variation points. To update any configuration set (e.g. change the value of certain parameters),

configuration files (\* \_Cfg.h, \* \_Cfg.c) and/or by code generation: <sup>◼</sup> \* \_Cfg.h stores e.g. macros and/or #defines <sup>◼</sup> \* \_Cfg.c stores e.g. constants

Nm.c

includes

123 of 193

Nm\_Cfg.h

Nm\_Cfg.c

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

uses

(optional)R22

access to constants or even access to constants via pointers.

➢ The configuration is static and it may consist of one or more

Generated code avoids code and runtime overhead.

➢ Enabling/disabling optional functionality

➢ Optimization of performance and code size

➢ The module must be available as source code

<sup>123</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Pre-compile time configuration shall be done via the module's two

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

<sup>124</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

#include "Spi\_Cfg.h" /\* for importing the configuration parameters \*/

Note: The Memory Abstraction (as specified by AUTOSAR) is not used to keep the example simple.

Det\_ReportError(Spi\_ModuleId, 0U, 3U, SPI\_E\_PARAM\_LENGTH); /\* only one instance available \*/

R22

124 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

*Configuration*

page id: 9000d

...

File Dem.h:

**Pre-compile time (3)**

**Example 2: Event IDs reported to the Dem** XML configuration file of the NVRAM Manager:

File NvM.c (available as source code):

File Dem\_Cfg.h (generated by Dem configuration tool):

<sup>125</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

#include "Dem\_Cfg.h" /\* for providing access to event symbols \*/

#include "Dem.h" /\* for reporting production errors \*/

Specifies that it needs the event symbol NVM\_E\_REQ\_FAILED for production error reporting.

#define DemConf\_DemEventParameter\_FLS\_E\_ERASE\_FAILED\_0 1U #define DemConf\_DemEventParameter\_FLS\_E\_ERASE\_FAILED\_1 2U #define DemConf\_DemEventParameter\_FLS\_E\_WRITE\_FAILED\_0 3U #define DemConf\_DemEventParameter\_FLS\_E\_WRITE\_FAILED\_1 4U #define DemConf\_DemEventParameter\_NVM\_E\_REQ\_FAILED 5U #define DemConf\_DemEventParameter\_CANSM\_E\_BUS\_OFF 6U

typedef uint8 Dem\_EventIdType; /\* total number of events = 46 => uint8 sufficient \*/

Example for a multiple

instance driver (e.g. internal and external flash module)

R22

125 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Dem\_SetEventStatus(DemConf\_DemEventParameter\_NVM\_E\_REQ\_FAILED, DEM\_EVENT\_STATUS\_PASSED);

Link time configuration would be chosen for

**Required implementation**

initialization.

(e.g. IP protection or warranty reasons)

1 . One configuration set, no runtime selection

2 . 2..n configuration sets, runtime selection possible

*Configuration*

**Link time (1)**

page id: 9000e

**Use cases**

<sup>126</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

➢ Configuration of modules that are only available as object code

Configuration data shall be captured in external constants. These external constants are

Configuration data shall be captured within external constant structs. The module gets a

R22

126 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

pointer to one of those structs at initialization time. The struct can be selected at each

located in a separate file. The module has direct access to these external constants.

➢ Creation of configuration after compilation but before linking.

*Configuration*

XML configuration file of the Flash Driver:

File Fls.c (available as object code):

File Dem\_Cfg.h (generated by Dem configuration tool):

**Link time (2)**

page id: 9000f

...

File Fls\_Lcfg.c:

<sup>127</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

#include "Dem\_Cfg.h" /\* for providing access to event symbols \*/

#include "Dem.h" /\* for reporting production errors \*/

Dem\_SetEventStatus(Fls\_WriteFailed[instance], DEM\_EVENT\_STATUS\_FAILED);

**Note:** the complete include file structure with all forward declarations is not shown here to keep the example simple.

DemConf\_DemEventParameter\_FLS\_E\_WRITE\_FAILED\_2};

extern const Dem\_EventIdType Fls\_WriteFailed[];

Specifies that it needs the event symbol FLS\_E\_WRITE\_FAILED for production error reporting.

#define DemConf\_DemEventParameter\_FLS\_E\_ERASE\_FAILED\_0 1U #define DemConf\_DemEventParameter\_FLS\_E\_ERASE\_FAILED\_1 2U #define DemConf\_DemEventParameter\_FLS\_E\_WRITE\_FAILED\_0 3U #define DemConf\_DemEventParameter\_FLS\_E\_WRITE\_FAILED\_1 4U #define DemConf\_DemEventParameter\_NVM\_E\_REQ\_FAILED 5U #define DemConf\_DemEventParameter\_CANSM\_E\_BUS\_OFF 6U

**Example 1: Event IDs reported to the Dem by a multiple instantiated module (Flash Driver) only available as object code**

const Dem\_EventIdType Fls\_WriteFailed[2] = {DemConf\_DemEventParameter\_FLS\_E\_WRITE\_FAILED\_1,

R22

127 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

typedef uint16 Dem\_EventIdType; /\* total number of events = 380 => uint16 required \*/

*Configuration*

**Link time (3)**

**Problem**

page id: y000g

**Solution**

using the correct types.

<sup>128</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

as uint16. The Flash Driver uses this type, but is only available as object code.

**Example 2: Event IDs reported to the Dem by a module (Flash Driver) that is available as object code only**

Dem\_EventIdType is also generated depending of the total number of event IDs on this ECU. In this example it is represented

In the contract phase of the ECU development, a bunch of variable types (including Dem\_EventIdType) have to be fixed and

distributed for each ECU. The object code suppliers have to use those types for their compilation and deliver the object code

R22

128 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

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

<sup>129</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

➢ Configuration of data where only the structure is defined but the contents not known during ECU-build time

➢ Reusability of ECUs across different car versions (same application, different configuration), e.g. ECU in a low-cost car

➢ Implementation requires storing all possibly relevant configuration items in a flashable area and requires pointer dereferencing upon config access. Implementation precludes generation of code, which has impact on performance, code and data size.

Configuration data shall be captured in external constant structs. These external structs are located in a separate memory

Configuration data shall be captured within external constant structs. These external structs are located in a separate memory segment that can be individually reloaded. The module gets a pointer to one of several base structs at initialization time. The

R22

129 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

segment that can be individually reloaded. The module gets a pointer to a base struct at initialization time.

➢ Configuration of data that is likely to change or has to be adapted after ECU-build time

version may transmit less signals on the bus than the same ECU in a luxury car version.

*Configuration*

**Example 1**

page id: y000i

**Post-build time (2)**

PduR.c

PduR\_PBcfg.c

<sup>130</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Compiler Linker

If the configuration data is fix in memory size and position, the module has direct access to these external structs.

Compiler Linker PduR.o

Linker control file

PduR\_PBcfg.o

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Direct access

(via reference as given by the pointer parameter of

PduR's initialization function)

R22

130 of 193

-11 Document ID 53 :

/\* write the init data to the CAN HW \*/

*Configuration*

**File Can\_PBcfg.c:**

} ,

{ … }

Can\_Init( &MySimpleCanConfig[0]);

**File Can.c (available as object code):**

void Can\_Init(Can\_ConfigType\* Config)

{{

} ;

{

} ;

**File EcuM.c:**

page id: y000k

**Post-build time (3)**

<sup>131</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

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

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

R22

131 of 193

*Configuration*

provided:

➢ VARIANT-PRE-COMPILE

➢ VARIANT-LINK-TIME

➢ VARIANT-POST-BUILD

**Example use cases:**

specified:

required)

classes

configurable).

**Variants**

page id: y000m

<sup>132</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Different use cases require different kinds of configurability. Therefore the following configuration variants are

Parameters with "Pre-compile time", "Link time" and "Post-build time" are allowed in this variant.

➢ Reprogrammable PDU routing tables in gateway (Post-build time configurable PDU Router required)

➢ Statically configured PDU routing with no overhead (Pre-compile time configuration of PDU Router

➢ A variant is a dedicated assignment of the configuration parameters of a module to configuration

➢ Within a variant a configuration class for different configuration parameters can be different (e.g. Pre-

configuration class for all variants (e.g. development error detection is in general Pre-compile time

R22

132 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Compile for development error detection and post-build for reprogrammable PDU routing tables

Only parameters with "Pre-compile time" configuration are allowed in this variant.

Only parameters with "Pre-compile time" and "Link time" are allowed in this variant.

To allow the implementation of such different use cases in each BSW module, up to 3 variants can be

➢ Within a variant a configuration parameter can be assigned to only ONE configuration class

➢ It is possible and intended that specific configuration parameters are assigned to the same

*Configuration*

EcuM defines the index:

…

…

…

page id: y000n

<sup>133</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Memory Layout Example: Post-build configuration**

Description where to find what is an overall agreement:

3 . The start addresses might be dynamic i.e. changes

with new configuration

its own configuration

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

2 . The modules (xx, yy, zz) need to know their own

start address: in this case: 0x4710, 0x4720 …

4 . When initializing a module (e.g. xx, yy, zz), EcuM

variable sizes of the configuration data.

The module data is agreed locally (in the module) only

2 . Only the module (xx, yy) knows the internals of

(to enable the implementer to allocate data section)

R22

133 of 193

-11 Document ID 53 :

1 . The module (xx, yy) knows its own start address

passes the base address of the configuration data (e.g. 0x4710, 0x4720, 0x4730) to the module to allow for

1 . EcuM needs to know all addresses including index

0x4710 &the\_real\_xx\_configuration

0x8000 &xx\_configuration = 0x4710

0x8002 &yy\_configuration = 0x4720

0x8004 &zz\_configuration = 0x4730

0x4720 &the\_real\_yy\_configuration

0x4710 lower = 2

Xx defines the modules configuration data:

0x8000 &index (=0x8000)

0x4712 upper =7

0x4714 more\_data

0x4720 Xx\_data1=0815

Yy defines the modules configuration data:

0x4722 Yy\_data2=4711

0x4724 more\_data

*Configuration*

…

…

…

page id: axcvb

F L

F R

RL

<sup>134</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Memory Layout Example: Multiple configuration sets**

As before, the description where to find what is an

selector = CheckPinCombination()

1 . The index contains more than one description (FL,

(here the size of an array element is agreed to be

2 . There is an agreed variable containing the position

3 . Instead of passing the pointer directly there is one

(struct EcuM\_ConfigType \*) &index[selector];

R22

134 of 193

-11 Document ID 53 :

4 . Everything else works as in conventional single

overall agreement

FR,..) in an array

of one description

configuration case.

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

indirection:

8 )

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

*Table of contents* 1 . Architecture

2. Partitioning

3. Scheduling

8. Security

**3 . Integration and Runtime Aspects**

**1. Mapping of Runnables**

6. Measurement and Calibration

10. Global Time Synchronization

5. Error Handling, Reporting and Diagnostic

4. Mode Management

7. Functional Safety

9. Energy Management

2 . Configuration

page id: toc03

<sup>135</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

135 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

*Integration and Runtime Aspects* 

**Mapping of Runnables**

page id: 11eer

➢ Runnables are the

Software Components

further entities like OS-

applications, Partitions,

Resources which have

µC-Cores and BSW-

to be considered for

➢ They can be executed

concurrently, by

mapping them to

different Tasks.

➢ The figure shows

this mapping.

active parts of

<sup>136</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

VFB-

view SW-C

0..\*

Task

1

<sup>1</sup> 0..\*

Runnable

0..\*

0..\*

0..\*

R22

O S-Application

1

Implementation/ECU-view

136 of 193

µC-Core

1

-11 Document ID 53 :

BSW-Ressource

Partition

0..\* <sup>1</sup> <sup>1</sup> <sup>1</sup>

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

1

(E.g., NV-block)

*Table of contents* 1 . Architecture

**3 . Integration and Runtime Aspects**

1. Mapping of Runnables

4. Mode Management

7. Functional Safety

9. Energy Management

5. Error Handling, Reporting and Diagnostic

6. Measurement and Calibration

10. Global Time Synchronization

**2. Partitioning**

3. Scheduling

8. Security

2 . Configuration

page id: toc03

<sup>137</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

137 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

◼ Memory access violation

◼ Time budget violation

mapping)

*Integration and Runtime Aspects - Partitioning* 

➢ OS-Applications are used as error containment regions:

◼ Permit logical grouping of SW-Cs and resources

➢ Partitioning is implemented by using OS-Applications within the OS

◼ Recovery policies defined individually for each OS-Application

◼ Further actions required: see example on following slides

◼ All BSW modules are placed in privileged OS-Applications

◼ An OS-Application can be configured as restartable or not

➢ Communication across OS-Application boundaries is realized by the IOC

➢ OS-Applications are configured in the ECU configuration:

◼ These OS-Applications should not be restarted or terminated

➢ OS-Application consistency is ensured by the system/platform, for instance for:

➢ OS-Applications can be terminated or restarted during run-time as a result of a detected error:

◼ SW-Cs are mapped to OS-Applications (Consequence: restricts runnable to task

R22

138 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Introduction**

page id: w

 weev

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

Decision (by integrator code) to restart the OS-Application

The OS-Application is terminated by the OS, cleanup possible

Communication from the OS-Application is stopped (e.g., default

The OS-Application is restarting (integrator code), initial environment for OS-Application setup (init runnables, port values etc)

Other OS-Applications remain unaffected

Communication to the OS-Application is stopped

Communication to the OS-Application is stopped

Communication from the OS-Application is stopped

The OS-Application is restarted and up and running

OS-Application internally handles state consistency

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

R22

139 of 193

-11 Document ID 53 :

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

page id: w

SW-C SW-C

SW-C SW-C

SW-C SW-C

SW-C SW-C

SW-C

SW-C

SW-C

SW-C

 weeu

APPLICATION\_TERMINATED)

*Integration and Runtime Aspects - Partitioning* 

◼ Executed on protection violation (memory or timing)

◼ Started by OS in case Protection Hook returns Restart

◼ Triggers init runnables for restarted OS-Application

◼ OS acts on decision by inspecting return value

▪ Stopping communication (ComM)

▪ Informing Watchdog, CDDs etc.

◼ Decides what the action is (Terminate, Restart, Shutdown, Nothing)

◼ Functions for performing cleanup and restart of RTE in OS-Application

<sup>◼</sup> Handles communication consistency for restarting/terminated O S-Applications ➢ Operating System

◼ OS-Applications have states (APPLICATION\_ACCESSIBLE, APPLICATION\_RESTART,

◼ OS provides API to terminate other OS-Applications (for other errors than memory/timing)

R22

140 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

◼ Runs in the OS-Application's context and initiates necessary cleanup and restart activities, such as:

**Involved components**

◼ Provided by integrator

◼ Provided by integrator

▪ Updating NvM

➢ Protection Hook

page id: w

 weet

➢ OsRestartTask

➢ RTE

*Integration and Runtime Aspects - Partitioning R***estart example**

ProtectionHook

page id: w

**sd TerminateRestartPartition**

Os-Application state for the considered Partition.

**APPLICATION\_ACTIVE**

**APPLICATION\_RESTARTING**

**APPLICATION\_ACTIVE**

 wees

<sup>141</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

ActivateTask

AllowAccess

TerminateTask

**O S ProtectionHook OSRestartTask RTE BSW modules**

inform the RTE

Trigger cleanup in the BSW partition

Polling end of asynchronous cleanups

R22

141 of 193

-11 Document ID 53 :

request a restart of the partition to the RTE

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

*Integration and Runtime Aspects - Partitioning* 

◼ An OS-Application can be terminated directly

same way as when restarting an OS-Application

◼ Also for termination, some cleanup may be needed, and this shall be performed in the

R22

142 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

◼ SW-Cs may require restart for other reasons than memory or timing violation

◼ A termination/restart can be triggered from a SW-C using the OS service

◼ Example: a distributed application requires restart on multiple ECUs

**Other examples**

page id: w

 weer

➢ Termination

➢ Error detection in applications

TerminateApplication()

*Table of contents* 1 . Architecture

**3 . Integration and Runtime Aspects**

1. Mapping of Runnables

4. Mode Management

7. Functional Safety

9. Energy Management

5. Error Handling, Reporting and Diagnostic

6. Measurement and Calibration

10. Global Time Synchronization

2. Partitioning

**3. Scheduling**

8. Security

2 . Configuration

page id: toc03

<sup>143</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

143 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

*Integration and Runtime Aspects - Scheduling* 

▪ to optimize the resource consumption

same External Trigger Occurred Event.

➢ Basic Software Scheduler and the RTE are generated together.

◼ that the same OS Task schedules BSW Main Functions and Runnable Entities of

▪ to configure interlaced execution sequences of Runnable Entities and BSW Main functions.

◼ a coordinated switching of a Mode affecting BSW Modules and Application Software

◼ the synchronized triggering of both, Runnable Entities and BSW Main Functions by the

R22

144 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**General Architectural Aspects**

Software Components

Components

➢ This enables

page id: y331a

*Integration and Runtime Aspects - Scheduling*

➢ Assure correct timing behavior of the BSW, i.e., correct interaction of all BSW modules with respect to time

➢ Applied data consistency mechanisms shall be **configured by the ECU/BSW integrator dependent from the configured** 

**Centralize the BSW schedule in the BSW Scheduler configured by the ECU/BSW integrator and generated by the RTE** 

(exceptions: EcuM, Complex Drivers and services: GetCounterValue and GetElapsedCounterValue of OS; MCAL

R22

145 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Basic Scheduling Concepts of the BSW**

**BSW Scheduling shall**

page id: y331b

**scheduling.**

**Data consistency mechanisms**

➢ ECU wide timing dependencies

➢ Scheduling implications

➢ Eases the integration task

➢ Rationale:

**Single BSW modules do not know about**

**generator together with the RTE**

**Restrict the usage of OS functionality**

◼ Preemptive, non-preemptive, ...

modules may enable/disable interrupts )

➢ Enables applying different data consistency mechanisms

➢ Enables reducing resources (e.g., minimize the number of tasks)

◼ Enables re-using modules in different environments

➢ Most efficient way to implement data consistency

➢ Enables applying different scheduling strategies to schedulable objects

➢ Only the BSW Scheduler and the RTE shall use OS objects or OS services

<sup>145</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

◼ Scheduling of the BSW shall be transparent to the system (integrator) ◼ Enables reducing the usage of OS resources (Tasks, Resources,...)

➢ Enables interlaced execution sequences of Runnable Entities and BSW Main functions

➢ The scheduling of Main functions can be

*Integration and Runtime Aspects - Scheduling*

**BSW Scheduling objects**

◼ n per module

◼ located in all layers

➢ Main functions

page id: y331c

**BSW Events**

**Triggers**

➢ BswTimingEvent

➢ BswBackgroundEvent

➢ BswModeSwitchEvent

➢ BswModeSwitchedAckEvent

➢ BswOperationInvokedEvent

the listed BSW Events

**Mode Disabling Dependencies**

disabled in particular modes.

➢ BswInternalTriggerOccuredEvent

➢ BswExternalTriggerOccuredEvent

➢ Main functions can be triggered in all layers by

**Scheduling Objects, Triggers and Mode Disabling Dependencies**

Yyy\_MainFunction\_Aaa

Zzz\_MainFunction\_Aaa

Microcontroller

-11 Document ID 53 :

R22

146 of 193

Xxx\_Isr\_Yyy

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**RTE**

*Integration and Runtime Aspects - Scheduling*

➢ Only real data dependencies ➢ Restricted concurrency ➢ Restricted resources ➢ Real data dependencies

Logical Architecture (Model) Technical Architecture (Implementation)

➢ Mapping of scheduling objects to OS Tasks ➢ Specification of sequences of scheduling objects within tasks ➢ Specification of task sequences ➢ Specification of a scheduling strategy

**Transformation**

➢ ... ➢ Scheduling objects ➢ Trigger <sup>◼</sup> BSW Events ➢ Sequences of scheduling objects ➢ Scheduling Conditions ➢ ... ➢ OS objects <sup>◼</sup> Tasks <sup>◼</sup> ISRs <sup>◼</sup> Alarms <sup>◼</sup> Resources <sup>◼</sup> OS services ➢ Sequences of scheduling objects within tasks ➢ Sequences of tasks ➢ ...

➢ Dependencies given by restrictions

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

R22

147 of 193

-11 Document ID 53 :

**Transformation Process**

➢ Ideal concurrency

➢ Unrestricted resources

page id: y331d

*Integration and Runtime Aspects - Scheduling*

Yyy\_MainFunction\_Aaa();

Zzz\_MainFunction\_Bbb();

Xxx\_MainFunction\_Aaa();

Logical Architecture (Model) Technical Architecture (Schedule Module)

Task1 {

}

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

...

R22

148 of 193

-11 Document ID 53 :

Yyy\_MainFunction\_Aaa();

Zzz\_MainFunction\_Bbb();

Xxx\_MainFunction\_Aaa();

glue code

glue code

➢ Mapping of scheduling objects to OS Tasks ➢ Specification of sequences of scheduling objects within tasks

**Transformation**

**Transformation Process – Example 1**

page id: yqqq1

*Integration and Runtime Aspects - Scheduling*

Xxx\_MainFunction\_Bbb();

Yyy\_MainFunction\_Bbb();

Logical Architecture (Model) Technical Architecture (Schedule Module)

Task2 {

Task3 {

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

}

}

...

...

...

Yyy\_MainFunction\_Bbb();

...

R22

149 of 193

-11 Document ID 53 :

Xxx\_MainFunction\_Bbb();

➢ Mapping of scheduling objects to OS Tasks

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

Data consistency strategy to be used: ➢ Sequence, Interrupt blocking, Cooperative Behavior, Semaphores (OSEK Resources), Copies of ...

R22

150 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Transformation** ➢ Access to resources by different and concurrent entities of the implemented technical architecture

Yyy\_ AccessResource(); ?

(e.g., main functions and/or other functions of the same module out of different task contexts)

**Data Consistency – Motivation**

page id: yqqq3

Task2

Task1

*Integration and Runtime Aspects - Scheduling*

Logical Architecture (Model)/

Technical Architecture (Schedule Module)

Xxx\_MainFunction();

Xxx\_Module

Yyy\_MainFunction();

XYZ resource

Yyy\_ AccessResource();

page id: yqqq4

**Data Consistency – Example 1 – "Criti al Se tions" Approa h**

Implementation of Schedule Module

DisableAllInterrupts

EnableAllInterrupts

R22

151 of 193

-11 Document ID 53 :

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

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

}

}

<sup>151</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Data consistency is ensured by: ➢ Interrupt blocking

**Transformation**

Task2

Task1

*Integration and Runtime Aspects - Scheduling*

Logical Architecture (Model)/

Technical Architecture (Schedule Module)

Xxx\_MainFunction();

Xxx\_Module

Yyy\_MainFunction();

XYZ resource

Yyy\_ AccessResource();

page id: yqqq5

**Data Consistency – Example 1 – "Criti al Se tions" Approa h**

Implementation of Schedule Module

/\* nothing required \*/

/\* nothing required \*/

R22

152 of 193

-11 Document ID 53 :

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

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

}

}

<sup>152</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Data consistency is ensured by: ➢ Sequence

**Transformation**

*Integration and Runtime Aspects*

active mode

page id: y331e

**Mode Communication / Mode Dependent Scheduling**

scheduling of runnables of software components.

switch requests to the BSW Scheduler

➢ The mode dependent scheduling of BSW Modules is identical to the mode dependent

➢ A mode manager defines a Provide ModeDeclarationGroupPrototype in its Basic

Software Module Description, and the BSW Scheduler provides an API to communicate mode

➢ A mode user defines a Required ModeDeclarationGroupPrototype in its Basic Software

R22

153 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Module Description. On demand the BSW Scheduler provides an API to read the current

➢ If the Basic Software Module Description defines Mode Disabling Dependencies, the BSW

Scheduler suppresses the scheduling of BSW Main functions in particular modes.

*Table of contents* 1 . Architecture

**3 . Integration and Runtime Aspects**

1. Mapping of Runnables

**4. Mode Management**

7. Functional Safety

9. Energy Management

6. Measurement and Calibration

10. Global Time Synchronization

5. Error Handling, Reporting and Diagnostic

2. Partitioning

3. Scheduling

8. Security

2 . Configuration

page id: toc03

<sup>154</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

154 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

may change into a limp-home mode.

*Integration and Runtime Aspects* 

➢ Every system contains Modes at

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

➢ Modes at all this levels influence each

<sup>155</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

BSW Modes

➢ Depending on vehicle modes, applications may be active or inactive and thus be in different

➢ Vice versa, the operational state of certain applications may cause vehicle mode changes.

➢ Depending on vehicle and application modes, the BSW modes may change, e.g. the

communication needs of an application may cause a change in the BSW mode of a

➢ Vice versa, BSW modes may influence the modes of applications and even the whole

vehicle, e.g. when a communication network is unavailable, applications that depend on it

Vehicle Modes

Application Modes

Influence each other

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

1 2

155 of 193

Influence each other Influence each other

R22

-11 Document ID 53 :

*Integration and Runtime Aspects* 

**Processing of Mode Requests**

page id: q222e

**Vehicle and application mode management (2)** 

control the BSW locally based on the results.

managers that switch different Modes.

switch always a local service.

The basic idea of vehicle mode management is to distribute and arbitrate mode requests and to

for its local mode users and controls the BSW. Of course there can also be multiple mode

he mode request is a "normal" sender/receiver communication (system wide) while the mode

Mode Requester

This implies that in each OS-Application, there has to be a mode manager that switches the modes

Mode Request

Mode Manager

Mode Manager

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Mode Switch

Mode Switch

-11 Document ID 53 :

Mode User

Mode User

R22

156 of 193

the handling of mode switches.

*Integration and Runtime Aspects* 

**Layer Functionality per module**

Mode Arbitration SW-C

Mode Arbitration

page id: q222c

**RTE**

**BSW**

**App**

**Vehicle and application mode management (3)** 

<sup>157</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Receiver communication (SchMWrite, SchMRead).

SW-Cs may only communicate to local BSW.

BswM

Mode Control

➢ The distribution of mode requests is performed by the RTE and the RTE also implements

➢ E.g. for vehicle modes, a mode request originates from one central mode requestor SW-C

➢ BswMs running in different OS-Applications can propagate mode requests by Sender-

and has to be received by the BswMs in many ECUs. This is an exception of the rule that

Mode Request Distribution + Mode Handling ➢ The major part of the needed functionality is

**Microcontroller (µC)**

R22

157 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

placed in the Basic Software Mode Manager (BswM for short). Since the BswM is located

Application and local to the mode users as

in the BSW, it is present in every OS-

well as the controlled BSW modules.

RTE

Application Layer

System Services

*Integration and Runtime Aspects* 

**Mode Processing Cycle**

action list.

page id: q222d

**Vehicle and application mode management (4)** 

➢ The mode requester SW-C requests mode

rule triggers, it executes the corresponding

A through its sender port. The RTE

receives it through its receiver port.

➢ The BswM evaluates its rules and if a

distributes the request and the BswM

➢ When executing the action list, the BswM

to inform the mode users about the

requester can register to receive the

➢ The mode requests can originate from

➢ Note that the mode requestor can only

sent out to multiple OS-Applications.

➢ Any SW-C, especially the mode

mode switch indication.

may issue a (configurable optional) RTE

call to the mode switch API as a last action

arbitration result, e.g. the resulting mode A'.

local and remote ECUs or OS-Applications.

receive the mode switch indications from the local BswM, even if the requests are

<sup>158</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

BswM

A with mode A´. **3**: switch

action list Action list

**Mode Arbitration**

Mode arbitration

overrides the

request for mode

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Mode request distribution

mode A

**2**: execute associated

Mode requesting

mode A´ **<sup>1</sup>**: request

S W-C

RTE

Applications

**Mode Control**

Local mode handling

RteSwitch(mode A´)

158 of 193

Action 1

Action 2

R22

…

-11 Document ID 53 :

Mode using

S W-C

*Table of contents* 1 . Architecture

**3 . Integration and Runtime Aspects**

1. Mapping of Runnables

4. Mode Management

7. Functional Safety

9. Energy Management

6. Measurement and Calibration

10. Global Time Synchronization

2. Partitioning

3. Scheduling

8. Security

2 . Configuration

page id: toc03

<sup>159</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

159 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**5. Error Handling, Reporting and Diagnostic**

◼ Example 2: Using not initialized data

◼ Example 1: CAN receive buffer overflow

◼ Example 2: time-out for receive messages

**Error Classification (1)**

Hardware errors / failures

**Types of errors**

page id: 09op0

Software errors

System errors

<sup>160</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

◼ Example 1: EEPROM cell is not writable any more

◼ Example 2: Output voltage of sensor out of specified range

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic* 

◼ Root cause: Damage, failure or 'value out of range', detected by software

◼ Example 1: wrong API parameter (EEPROM target address out of range)

◼ Root cause: Wrong software or system design, because software itself can never fail.

R22

160 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Error Classification (2)**

➢ Development Errors

to specific needs.

of these errors can be done optionally in integrator code.

alternatives selectable by this integrator code.

➢ Production Errors / Extended Production Errors

➢ Runtime Errors

➢ Transient Faults

**Error Classes**

page id: nji99

Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic*

Development errors are software errors. They shall be detected like assertions and fixed during

Runtime errors are systematic software errors. They indicate severe exceptions that hinder correct

these faults can be done optionally in integrator code. The detecting module may offer behavioral

development phase. The detection of errors that shall only occur during development can be switched off per module for production code (by static configuration namely preprocessor switches). The according API is specified within AUTOSAR, but the functionality can be chosen/implemented by the developer according

execution of the code. The monitors may stay in code even for a deployed systems. Synchronous handling

Transient faults occur in hardware e. g. by passage of particles or thermal noise. Synchronous handling of

Those errors are stored in fault memory for repair actions in garages. Their occurrence can be anticipated

R22

161 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

and cannot be avoided in production code. Production errors have a detection and a healing condition.

**Error Reporting – Alternatives**

**Via API**

page id: g7zre

<sup>162</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Via central Error Function (AUTOSAR Diagnostic Event Manager)**

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic* 

For logging and tracing errors during product development. Can be switched off for production code.

**Each application software component (SW-C) can report errors to Diagnostic Event Manager (Dem).**

R22

162 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**There are several alternatives to report an error (detailed on the following slides):**

Inform the caller about success/failure of an operation.

**Via central Error Hooks (Default Error Tracer, Det)**

**Via central Callouts (Default Error Tracer, Det)**

For error reaction and logging in series (production code)

For handling errors during product life time.

Inform the caller about failure of an operation

**Via statically definable callback function (notification)**

Default

(Det)

Diagnostic

and Trace (Dlt)

Watchdog

(Wdg)

Log

Error Tracer

<sup>163</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Life cycle: development production After production

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic* 

**Basic Software**

**ECU Hardware**

**AUTOSAR Runtime Environment (RTE)**

**Application Layer**

End to End

(E2E)

Communication

Diagnostic Event Manger (Dem) and Function Inhibition

Manager (FiM)

163 of 193

R22

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Mechanism in relation to AUTOSAR layers and system life time**

page id: tegz7

Example: services of EEPROM driver

**Error Reporting via API**

**Error reporting via API**

Success: E\_OK (value: 0)

Failure: E\_NOT\_OK (value: 1)

**Basic return type**

page id: yaq12

**Specific return type**

Error Tracer (Det).

Success: EEP\_E\_OK

<sup>164</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Write Operation to EEPROM was not successful: EEP\_E\_WRITE\_FAILED

General error (service not accepted): EEP\_E\_NOT\_OK

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic* 

If different errors have to be distinguished for production code, own return types have to be

defined. Different errors shall only be used if the caller can really handle these. Specific

development errors shall not be returned via the API. They can be reported to the Default

R22

164 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Informs the caller about failure of an operation by returning an error status.

Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic* 

The Diagnostic Event Manager is a standard AUTOSAR module which is always available in production code

The Default Error Tracer is mainly intended for handling errors during development time but also for handling systematic errors in production code. Within the Default Error Tracer many mechanisms are possible, e.g.:

The detection and reporting of development errors to the Default Error Tracer can be statically switched on/off per module (preprocessor switch or different object code builds of the module) but not for Runtime errors.

R22

165 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Those errors have a defined reaction depending on the configuration of this ECU, e.g.:

**Error Reporting – Introduction**

For reporting production / series errors.

➢ Writing to error memory

➢ Notification of SW-C s

page id: oiuzt

➢ Count errors

➢ Infinite Loop, Breakpoint

**Error reporting via Diagnostic Event Manager (Dem)**

➢ Disabling of ECU functions (e.g. via Function Inhibition Manager)

and whose functionality is specified within AUTOSAR.

➢ Send error information via serial interface to external logger

**Error reporting via Default Error Tracer (Det)**

➢ Write error information to ring buffer in RAM

For reporting development/runtime errors.

**API**

page id: fghjk

ROM arrays.

*Properties:*

*Process:*

Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

◼ Each BS odule declares all production code relevant error variables it needs as "extern"

const Dem\_EventIdType DemConf\_DemEventParameter\_CANSM\_E\_BUS\_OFF=7U; o r

file with global constant variables that are expected by the SW modules (e.g.

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic* 

**Problem**: the error IDs passed with this API have to be ECU wide defined, have to be statically defined and have to occupy a

compact range of values for efficiency reasons. Reason: The Diagnostic Event Manager uses this ID as index for accessing

◼ Consecutive error numbers → Error manager can easily access ROM arrays where handling and reaction of errors is

◼ Each BSW Module stores all error variables that it needs in the ECU configuration description (e.g. CANSM\_E\_BUS\_OFF) ◼ The configuration tool of the Diagnostic Event Manager parses the ECU configuration description and generates a single

R22

166 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

#define DemConf\_DemEventParameter\_CANSM\_E\_BUS\_OFF ( (Dem\_EventIdType)7)) <sup>◼</sup> The reaction to the errors is also defined in the Error Manager configuration tool. This configuration is project specific.

**Diagnostic Event Manager – Diagnostic Error Reporting**

The **Diagnostic Event Manager** has the following API:

◼ Source and object code compatible

◼ Tool support required

defined

**Error numbering concept: XML based error number generation**

◼ Single name space for all production relevant errors

Dem\_SetEventStatus(EventId, EventStatus)

All Error-IDs have to be specified in the BSW description.

**API**

page id: ki87z

APIs with different names):

uses only the range from 0..255.

module it shall pass 0 as an instance ID.

defined in the module starting with 0.

**Error numbering concept** 

ModuleId (uint16)

InstanceId (uint8)

ApiId (uint8)

ErrorId (uint8)

module's header file.

<sup>167</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

software specification, they have to be documented in the module documentation.

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic* 

Det\_ReportError(uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId)

The Module ID contains the AUTOSAR module ID from the Basic Software Module List.

The **Default Error Tracer** has the following API for reporting development errors (runtime errors and transient faults use identical

As the range is 16 Bit, future extensions for development error reporting of application SW-C are possible. The Basic SW

The Instance ID represents the identifier of an indexed based module starting from 0. If the module is a single instance

The API-IDs are specified within the software specifications of the BSW modules. They can be #defines or constants

The Error IDs are specified within the software specifications of the BSW modules. They can be #defines defined in the

If there are more errors detected by a particular software module which are not specified within the AUTOSAR module

R22

167 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Default Error Tracer – Example: Development Error Reporting**

**Diagnostic Log and Trace (1)**

➢ Logging

page id: yecvb

➢ Tracing

➢ Control

➢ Generic

configured communications bus.

Therefore the Dlt provides the following functionalities:

AUTOSAR service component (Dlt) in the BSW,

standardized AUTOSAR interface,

◼ logging of messages from Det and

◼ logging of messages from Dem.

◼ of RTE activities

<sup>168</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

◼ individual log and trace messages can be enabled/disabled and

◼ Log levels can be controlled individually by back channel.

◼ Dlt is available during development and production phase,

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic* 

The module **Diagnostic Log and Trace (Dlt)** collects log messages and converts them into a standardized format. The Dlt module forwards the data to the PduR, which sends it to the

◼ logging of errors, warnings and info messages from AUTOSAR SW-Cs, providing a

◼ gathering all log and trace messages from all AUTOSAR SW-Cs in a centralized

◼ access over standard diagnosis or platform specific test interface is possible and

R22

168 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

◼ security mechanisms to prevent misuse in production phase are provided.

**Diagnostic Log and Trace (2)**

(1) A **SW-C** is generating a log

provided by Dlt

page id: dxcvb

analysis

**The Dlt communication module is** 

**enabled by an external client.**

to Dlt by calling the Interface

(2) Dlt implements the Dlt protocol

to the communication bus

(3) Dlt sends the encoded log message

(4) An external Dlt client collects the log

message and provides it for later

message. The log message is sent

<sup>169</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic* 

4

**RTE**

**S W-C Application Layer**

CAN / Flexray / Ethernet / Serial

-11 Document ID 53 :

R22

169 of 193

Diagnostic Log and Trace <sup>1</sup> <sup>2</sup>

3

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Diagnostic Log and Trace (3)**

**Log message identification :**

uint16 **log\_data\_length**)

**log\_info contains:**

characters.

**Message ID**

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

<sup>170</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

message ID is statically fixed at development or configuration time.

*Integration and Runtime Aspects - Error Handling, Reporting and Diagnostic* 

Dlt\_SendLogMessage(Dlt\_SessionIDType **session\_id**, Dlt\_MessageLogInfoType **log\_info**, uint8 \***log\_data**,

Session ID is the identification number of a log or trace session. A session is the logical entity of the source of log or trace messages. If a SW-C is instantiated several times or opens several ports to Dlt, a new session with a new Session ID for every instance is used. A SW-C additionally can have several log or trace sessions if it has several ports opened

Application ID is a short name of the SW-C. It identifies the SW-C in the log and trace message. Context ID is a user defined ID to group log and trace messages produced by a SW-C to distinguish functionality. Each Application ID can

Messaged ID is the ID to characterize the information, which is transported by the message itself. It can be used for identifying the source (in source code) of a message and shall be used for characterizing the payload of a message. A

R22

170 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

own several Context IDs. Context ID's are grouped by Application ID's. Both are composed by four 8 bit ASCII

Contain the log or trace data it self. The content and the structure of this provided buffer is specified by the Dlt

Normally the **log\_data** contains only contents of not fixed variables or information (e.g. no static strings are transmitted). Additionally a description file shall be provided. Within this file the same information for a log messages associated with the Message ID are posted. These are information how to interpret the **log\_data** buffer and what fixed entries belonging to a log

*Table of contents* 1 . Architecture

**3 . Integration and Runtime Aspects**

1. Mapping of Runnables

4. Mode Management

7. Functional Safety

9. Energy Management

5. Error Handling, Reporting and Diagnostic

**6. Measurement and Calibration**

10. Global Time Synchronization

2. Partitioning

3. Scheduling

8. Security

2 . Configuration

page id: toc03

<sup>171</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

171 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

*XCP*

**XCP** within AUTOSAR provides

the following basic **features**:

➢ Synchronous data acquisition

➢ Synchronous data stimulation

➢ Flash Programming for ECU

development purposes

access)

switching

➢ Online memory calibration (read / write

➢ Calibration data page initialization and

page id: y0099

<sup>172</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

*Integration and Runtime Aspects - Measurement and Calibration*

AUTOSAR COM

**XCP Protocol** I-PDU

AUTOSAR Tp I-PDU

I-PDU

I-PDU

**RTE**

Signals

PDU Router

Diagnostic Communication Manager

Diagnostic Log and Trace

Bus Interface(s) (or Socket Adaptor on ethernet)

IPDU Multiplexer

**XCPonFr / XCPonCAN/ XCPonTCP/IP / Interfaces**

I-PDU

Bus Driver(s)

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

N-PDU

L-PDU

I-PDU<sup>1</sup>

Communication HW Abstraction

N-PDU

R22

-11 Document ID 53 :

Communication Drivers

172 of 193

NM Module

**XCP is an ASAM standard for calibration** purpose of an ECU.

*Table of contents* 1 . Architecture

**3 . Integration and Runtime Aspects**

1. Mapping of Runnables

4. Mode Management

**7. Functional Safety**

9. Energy Management

5. Error Handling, Reporting and Diagnostic

6. Measurement and Calibration

10. Global Time Synchronization

2. Partitioning

3. Scheduling

8. Security

2 . Configuration

page id: toc03

<sup>173</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

173 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Microcontroller Drivers**

**Onboard Device Abstraction**

**System Services Memory Services**

H3

IOC

Receiver 1

E2E protection wrapper

**Libraries**

E2E Lib

page id: yxcvb

**Wrapper Approach – Overview**

Direct function call

**OS-Application 2**

S4

**RTE**

<sup>174</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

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

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**CDD**

S2 communication betw een cores

Receiver 2

H1

-11 Document ID 53 :

RTE int. wrapper

**Microcontroller 2 / ECU 2**

> 174 of 193

**Typical sources of interferences, causing errors detected by E2E** 

S1. Error in mostly generated RTE, S2. Error in partially generated and

S4. Error in generated IOC or OS

H3. Microcontroller failure during

**protection:**

SW-related sources:

HW-related sources:

context sw itch or on the

interference

H2

R22

partially hand-coded COM S3. Error in netw ork stack

H1. Failure of HW netw ork H2. Netw ork electromagnetic

**I/O Hardware Abstraction**

Direct function call

S1

internally the RTE function.

corresponding E2E protection wrapper function.

➢ The wrapper function invokes AUTOSAR E2E Library.

arrays are put without any alterations in COM I-PDUs.

**Wrapper Approach – Logic**

Receiver 1

E2E protection wrapper

page id: yx3vb

**Libraries**

E2E Lib

Notes:

8. Call E2E check on array - E2E\_P0xCheck()

<sup>175</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

➢ The wrapper function is a part of Software Component and is preferably generated.

or local in RTE

7. Invoke RTE read - RTE\_Read\_<p>\_<o>() to get

**OS-Application 2**

9. Consume safe data elements

6. Invoke safe read do get the

E2EWRP\_Read\_<p>\_<o>()

the data element

data element -

*Integration and Runtime Aspects – Safety End to End (E2E) Communication Protection*

Application logic Application logic

**AUTOSAR Runtime Environment (RTE)**

3. Call E2E protect on array – E2E\_P0x\_Protect()

5. RTE communication (intra or inter ECU), either through COM, IOC,

➢ For each RTE Write or Read function that transmits safety-related data (like Rte\_Write\_<p>\_<o>()), there is the

➢ The wrapper function has the same signature as the corresponding RTE function, just instead of Rte\_ there is E2EPW\_.

➢ The E2EPW\_ function is called by Application logic of SW-Cs, and the wrapper does the protection/checks and calls

➢ For inter-ECU communication, the data elements sent through E2E Protection wrapper are be byte arrays. The byte

**OS-Application 1**

request -

transmit the data element

1. Produce safe data elements

2. Invoke safe transmission

E2EWRP\_Write\_<p>\_<o>()

4. Invoke RTE - RTE\_Write\_<p>\_<o>() to

R22

175 of 193

-11 Document ID 53 :

Sender 1

E2E protection wrapper

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

<sup>176</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**Wrapper Approach – Caveat**

NOTE:

page id: yx3vc

*Integration and Runtime Aspects – Safety End to End (E2E) Communication Protection*

➢ The E2E wrapper approach involves technologies that are not subjected to the AUTOSAR

standardized by AUTOSAR). Hence, new projects (without legacy constraints due to carry-

R22

176 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

standard and is superseded by the superior E2E transformer approach (which is fully

over parts) shall use the fully standardized E2E transformer approach.

*Table of contents* 1 . Architecture

**3 . Integration and Runtime Aspects**

1. Mapping of Runnables

4. Mode Management

7. Functional Safety

9. Energy Management

5. Error Handling, Reporting and Diagnostic

6. Measurement and Calibration

10. Global Time Synchronization

2. Partitioning

3. Scheduling

**8. Security**

2 . Configuration

page id: toc03

<sup>177</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

177 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**counter FV**

**Authentic I-PDU**

**FV** **MAC**

<sup>178</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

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

**FV** **MAC**

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Last rcv counter**

**Monotonic counter sync**

**MAC verification** 

**FV**

**OK**

**NOK**

**Authentic I-PDU**

> 178 of 193

R22

-11 Document ID 53 :

**Secret key K**

**Truncation**

**Secret key K**

page id: soc72

**Sender**

**RTE**

**Input data (arbitrary** 

**Application Layer**

**Monotonic** 

MAC: Message Authentication Code FV: Freshness Counter Value

**length)**

**Authentic I-PDU**

Communication Services

**Integration as communication service**

AUTOSAR COM

page id: soc73

PDU Router

TP FrTp CanTp

**Routing Table**

FrIf CanIf

<sup>179</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

SecOC BSW

*Integration and Runtime Aspects – Secure Onboard Communication*

SecOC BSW:

(for/from lower layer)

layer modules

configuration

secured I-PDUs

**Upper Layer SW Module (e.g. COM)**

**PDUR**

**Lower Layer Communication Modules (e.g. CanIf, CanTp)**

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

➢ adds/verifies authentication information

➢ realizes interface of upper and lower

➢ maintains buffers to store and modify

Secured I-PDU

R22

-11 Document ID 53 :

Inf ormation Authentic I-PDU

**SecOC (Secure Onboard Communication)**

Authentication

179 of 193

Authentic I-PDU

➢ is addressed by PduR routing

**Crypto Services**

SecOC BSW

Crypto Service Manager

**Key & Counter Management SW-C**

**RTE**

**System Services**

PDU-Routing

Cryptographic Services

Key & Counter Management Services

Key Management

Error Reporting

(optional)

R22

180 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Diagnostic

Event Manager

*Integration and Runtime Aspects – Secure Onboard Communication*

<sup>180</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Communication Services

**Integration with other services**

**SW-C**

AUTOSAR COM

page id: soc74

PDU Router

TP FrTp CanTp

**Routing Table**

FrIf CanIf

**Crypto Services**

Ethernet State Manager **RTE**

MKA

**System Services**

Diagnostic Event Manager

Data Path

Services

Key & Counter Management Services

**Memory Services**

NvM

Error Reporting

181 of 193

R22

-11 Document ID 53 :

Crypto Service Manager

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Key & Counter Management SW-C**

<sup>181</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

➢ Uses Crypto Services to generate and validate ICVs of MKPDUs

➢ Configures the MACsec entities to enable MACsec protected traffic

*Integration and Runtime Aspects – MACsec Key Agreement*

Communication Services

Communication Hardw are Abstraction

UDP NM

Generic NM Interface

TCP/IP Communication Services Socket Adaptor

Ethernet Interface

Ethernet Sw itch Driver

➢ Generates and processes MKPDUs

PDU Router

AUTOSAR COM

Diagnostic Log Large Data and Trace

Ethernet Transceiver Driver

MACsec Key Agreement:

Secure Onboard Diagnostic Com. Manager

COM

**Integration with other services**

IPDU Multiplexer

Communication

**SW-C**

page id: mka23

*Table of contents* 1 . Architecture

**3 . Integration and Runtime Aspects**

1. Mapping of Runnables

4. Mode Management

7. Functional Safety

**9. Energy Management**

5. Error Handling, Reporting and Diagnostic

6. Measurement and Calibration

10. Global Time Synchronization

2. Partitioning

3. Scheduling

8. Security

2 . Configuration

page id: toc03

<sup>182</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

182 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

<sup>183</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

communicate on the same bus channel.

cluster between the participating ECUs.

➢ Allows to switch of peripherals.

*Energy Management*

**Partial Networking** 

**ECU Degradation**

The goal of efficient energy management in AUTOSAR is to provide mechanisms for power

➢ Allows for turning off network communication across multiple ECUs in case their provided

➢ Uses NM messages to communicate the request/release information of a partial network

R22

183 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**functions** are not required under certain conditions. Other ECUs can continue to

AUTOSAR R3.2 and R4.0.3 support only Partial Networking.

saving, especially while **bus communication is active** (e.g. charging or clamp 15 active)**.**

**Introduction**

page id: eep2q

**Physical CAN Bus**

**ECU A**

page id: eep3e

**ECU B**

**ECU D 1221**

**2**

**ECU C**

**Partial Network Cluster 1**

**Partial Network Cluster 2**

*Energy Management – Partial Networking*

**Example scenario of a partial network going to sleep**

**Initial situation:**

➢ Both PNCs are active.

**This is what happens:**

associated with PNC 2.

➢ ECU "A" is not affected at all.

be shutdown.

PNC 1.

<sup>184</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

➢ PNC 2 is only requested by ECU "C".

ECU "C" can release PNC 2.

➢ ECUs "A" and "B" are members of Partial Network Cluster (PNC) 1.

➢ All functions of the ECUs are organized either in PNC 1 or PNC 2.

➢ he function requiring PNC 2 on ECU "C" is terminated, therefore

➢ ECUs "C" and "D" are no longer participating in any PNC and can

➢ ECU "B" still participates in PNC 1. hat means it remains awake

and continues to transmit and receive all signals associated with

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

R22

184 of 193

-11 Document ID 53 :

➢ ECU "B" ceases transmission and reception of all signals

ECUs "B", "C" and "D" are members of PNC 2.

➢ ECU "C" stops requesting PNC 2 to be active.

*Energy Management – Partial Networking*

➢ A significant part of energy management is about mode handling. For the terms

components that are required to realize one or more vehicle functions.

a given time and requests or releases communication accordingly.

<sup>185</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

➢ **Virtual Function Cluster (VFC):** groups the communication on port level between SW-

➢ **VFC-Controller:** Special SW-component that decides if the functions of a VFC are required at

R22

185 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

➢ **Partial Network Cluster (PNC):** is a group of system signals necessary to support one or

more vehicle functions that are distributed across multiple ECUs in the vehicle network.

This represents the system view of mapping a group of buses to one ore more VFCs.

This is the logical view and allows for a reusable bus/ECU independent design.

**Conceptual terms**

page id: eep3c

◼ **Vehicle Mode**,

◼ **Application Mode** and

◼ **Basic Software Mode**

see chapter 3.4 of this document.

*Energy Management – Partial Networking*

releases is still supported.

communication after a wake-up.

bus as described above

➢ Partial Networking (PN) is currently supported on CAN and FlexRay buses.

➢ A VFC can be mapped to any number of PNCs (including zero)

◼ FlexRay is only supported for requesting and releasing PNCs.

<sup>186</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

\* All nodes connected to the slave buses are always activated. It is not possible only to activate a subset of the nodes.

➢ LIN and CAN slave buses (i.e. CAN buses without network management) can be activated\* using

◼ The standard wake-up without special transceiver HW known from previous AUTOSAR

internal channel type in ComM as there is no bus communication and no physical PNC

◼ J1939 and PN exclude each other, due to address claiming and J1939 start-up behaviour

◼ J1939 need to register first their address in the network before they are allowed to start

◼ FlexRay nodes cannot be shut down since there is no HW available which supports PN.

◼ A J1939 bus not using address claiming can however be activated using PN as a CAN slave

R22

186 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

➢ To wake-up a PN ECU, a special transceiver HW is required as specified in ISO 11898-5.

PN but no wake-up or communication of NM messages (including a PNC bit vector) are supported

◼ The concept of PN considers a VFC with only ECU-internal communication by mapping it to the

**Restrictions**

page id: eep3r

on those buses

➢ Restrictions for CAN

➢ Restrictions on FlexRay

**CAN Bus**

**ECU Hardware**

**Basic Software**

**RTE**

SW-C2

SW-C1

<sup>187</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

**ECU Hardware**

**PNC1 PNC2**

**Basic Software**

**RTE**

SW-C4

ECU A ECU B ECU C

SW-C5

SW-C3

*Energy Management – Partial Networking*

SW-C2

SW-C1

page id: eep3m

**Mapping of Virtual Function Cluster to Partial Network Cluster**

SW-C3

SW-C4

> SW-C5

SW-C6

SW-Component of VFC1

SW-Component of VFC2

SW-Component of VFC3

VFC1 VFC2 VFC3

PNC1 PNC2

map to one CAN bus.

PNC1 PNC2

R22

187 of 193

CAN • Here both Partial Networks

-11 Document ID 53 :

• One Partial Network can also span more than one bus.

SW-C7

Communication Port CompositionType

**ECU Hardware**

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Basic Software**

**RTE**

SW-C7

**Mapping of VFC on PNC**

SW-C6

<sup>188</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

startup

**RTE ComM\_User**

**Mode**

Trigger Transmit I-PDU GroupSwitch

• Filter incoming NM messages

• Collect internal and external PNC requests

• Send out PNC request infocmation in NM user data • Spontaneous sending of NM messages on PNC

**Communication Hardware Abstraction**

**Application Layer**

page id: eep3b

*Energy Management – Partial Networking*

**S W-C S W-C**

**BswM ComM**

• Indication of PNC states • Coordination of I-PDU

**or**

ComM\_UserRequest

PNC states

information

**COM NmIf**

PNC request/release

**Request**

**request** • VFC to PNC to channel

**PduR CanNm CanSM**

**CanIf**

Network

Request Request

translation

release of PNCs)

• PNC management (request /

ComMode

R22

188 of 193

-11 Document ID 53 :

**CanTrcv**

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**Involved modules – Solution for CAN**

group switching

• Start / stop I-PDU-groups

**System Services**

**Communication Services**

• Exchange PNC request / release information between NM and ComM via NM user data • Enable / disable I-PDU-groups

**Complex** 

Prepare / Enter power state Notify power state ready

Switch power state

**Adc**

**IOHwA**

**Pwm**

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**S W-C S W-C**

**Mode request**

**Application Layer**

page id: eep5b

**System Services**

**RTE**

**I/O Hardware Abstraction**

**I/O Drivers**

**OS BswM** Control core HALT

<sup>189</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

*Energy Management – ECU Degradation*

**Involved modules – Solution for I/O Drivers**

**Drivers**

R22

189 of 193

-11 Document ID 53 :

<sup>190</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

*Energy Management – ECU Degradation*

➢ ECU Degradation is currently supported only on MCAL drivers Pwm and Adc.

concept (but still remain available as specific MCU driver configurations).

➢ Clock modifications as a means of reducing power consumption are not in the scope of the

R22

190 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

➢ Core HALT and ECU sleep are considered mutually exclusive modes.

**Restrictions**

page id: eep5r

*Table of contents* 1 . Architecture

**3 . Integration and Runtime Aspects**

1. Mapping of Runnables

4. Mode Management

7. Functional Safety

9. Energy Management

5. Error Handling, Reporting and Diagnostic

6. Measurement and Calibration

**10. Global Time Synchronization**

2. Partitioning

3. Scheduling

8. Security

2 . Configuration

page id: toc03

<sup>191</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

R22

191 of 193

-11 Document ID 53 :

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

networks.

➢ Time provision

➢ Time gateway

protocol.

➢ Time base status

Use-case examples:

➢ Sensor data fusion

**StbM** provides the following **features**:

**CanTSyn / FrTSyn / EthTSyn** provides

EthTSyn provides additionally a rate-

correction and latency calculation.

the network-specific time synchronization

page id: gtsc5

<sup>192</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

*Integration and Runtime Aspects – Global Time Synchronization* 

**Global Time Synchronization** provides synchronized time base(s) over multiple in-vehicle

Can Driver GeneralPurpose-PDU

CanIf FrIf EthIf

Fr Driver

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

➢ Cross-ECU logging N-PDU

OS

AUTOSAR COM

Signals

Diagnostic Communication Manager

NM

**RTE**

**Sychronized Timebase Manager**

PDU Router

I-PDU

R22

Tp I-PDU

I-PDU

N-PDU

I-PDU<sup>1</sup>

AUTOSAR

GPT Driver

-11 Document ID 53 :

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

192 of 193

**Authentic global time**

**F V Authentic** 

services Crypto

**ICV**

**global time**

base(s) over in-vehicle networks.

**F V**

page id: gtsc6

**Master**

**RTE**

**Application Layer**

Synchronized Time-

COM

base Manager

EthTSyn

ICV: Integrity Check Value FV: Freshness Value

FVM: Freshness Value Manager

FrTSyn

CanTSyn

<sup>193</sup> Document ID 53 : AUTOSAR\_EXP\_LayeredSoftw areArchitecture

Crypto Service Manager

KeyM

services

Secured Global Time Secured Global Time

Truncated Truncated

**FVICV**

*Integration and Runtime Aspects – Secure Global Time Synchronization* 

**Secure Global Time Synchronization** ensures integrity and authenticity of synchronized time

**FVM FVM**

**Master - SWC Slave - SWC Authentic global time Authentic global time**

**Application Layer**

Crypto Service Manager

KeyM

**RTE**

Crypto services

> **Authentic global time**

**FVICV**

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

**F V Authentic** 

**global time ICV**

**OK NOK** **F V**

**Slave**

Synchronized Time-

COM services

EthTSyn

FrTSyn

-11 Document ID 53 :

CanTSyn

R22

193 of 193

base Manager