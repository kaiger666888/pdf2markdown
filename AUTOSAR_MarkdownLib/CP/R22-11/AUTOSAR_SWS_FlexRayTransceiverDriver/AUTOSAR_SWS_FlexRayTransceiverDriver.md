No content changes

Header file cleanup

Faults

[CONC\_639]

types headers

introduced

Driver added

Final to published

FRTRCV\_E\_UNINIT

 Modeling of Development Errors, Runtime Errors, and Transient

 Improve the structure of the 'error sections' of the SWS documents

Incorporation of validation results for

Fix inconsistent renaming of general

 Bus-independent solution regarding channel states upon initialization

Periodic Error Detection in Bus

Changed Document Status from

MCALMulticoreDistribution (Draft) Renaming of initialization error to

Introduction of Default Error Tracer

Incorporation of concept 639

Introduction of runtime errors

1 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**Document Change History**

Transceiver Driver

**Document Title** Specification of FlexRay

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2022-11-24 R22-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 74

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

 Icu APIs are used to activate/deactivate the ISR that indicates a

Clarification in configuration of SPI

Correction of mainfunction period

 Redesigned extended production error chapter, updated to default

 Added a (dummy) configuration parameter to the initialization

Debugging support marked as

Removed chapter(s) on change

production errors according to the

Reworked development and

new SWS\_BSWGeneral

Supports multiple branch ids per

Adapted requirement identifier

specification items

Supports new busy wait time service

Deleted some redundant software

Simplified schedule to pre compile

Reduced run time configuration

Removed chapter(s) on change

 Improved interrupt support by ICU Improved production error concept

 Reworked according to the new SWS\_BSWGeneral

wakeup

sequence

error tracer

interface

obsolete

documentation

transceiver

prefixes

fixed cyclic

Editorial changes

documentation

checks

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

 Support of local wake up Timing based on OS timer

Support of error handling by

 Active star support added: a) Provided three new APIs:

FlexRay interface.

FlexRay interface:

Legal disclaimer revised

Legal disclaimer revised

Renamed API

UML Model

to

r

 c) Configuration support of of branches of active stars by FrTrcvBranchIdContainer

 d) Active stars can now be accessed as a single FlexRay transceiver by the FlexRay state manager via the

FrTrcv\_Cbk\_WakeupByTransceiver

FrTrcv\_CheckWakeupByTransceive

Chapter 9 regenerated from BSW

Fixed constraints of configuration

FrTrcv\_EnableTransceiverWakeup

FrTrcv\_DisableTransceiverWakeup

FrTrcv\_DisableTransceiverBranch(), FrTrcv\_EnableTransceiverBranch()) b) Active stars can now be accessed as a single FlexRay transceiver by the FlexRay state manager via the

FrTrcv\_GetTransceiverError(),

references

parameters Removed APIs

and

Complex Drivers

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

3 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

Administration

Administration

Converted FrTrcv999 into SWS

 Resolve improvement ambiguities Tables generated in Chapter 8 and

Document meta information

Added header file includes:

SchM\_<ModuleId>.h Renamed error codes

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

Initial release

Small layout adaptations made

MemMap\_<ModuleId>.h and

 FrTrcv API is only called via FrIf FlexRay Interface, which is

 Support of wake up interrupt sharing (callback only if wake up occurred)

transparent to the transceiver driver

Wakeup consolidation

**Document Change History**

items

10

extended

**Date Release Changed by Change Description**

Administration

Administration

Administration

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

4 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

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

5 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

FlexRay Transceiver Type Z

FlexRay Transceiver Driver Vendor C FrTrcv\_<VendorC>\_API

Channel A or B assigned by configuration

FlexRay Transceiver Branch 0

FlexRay Transceiver Type Z

Channel A or B assigned by configuration

FlexRay Transceiver Branch 0

<span id="page-7-0"></span>**1 Introduction and functional overview**

FlexRay transceivers on an ECU.

specification for FlexRay.

pin or very detailed via SPI.

FlexRay Transceiver Type X

FlexRay Transceiver Driver Vendor A FrTrcv\_<VendorA>\_API

Channel A or B assigned by configuration

FlexRay Transceiver Branch 0

collisions.

is optional.

Software

Hardware

This specification specifies the functionality, API and the configuration of the AUTOSAR Basic Software module FlexRay Transceiver Driver, which handles the

The FlexRay Transceiver is a hardware device, which mainly transforms the logical 1/0 signals of the µC ports to the bus compliant electrical levels, currents and timings.

Within an automotive environment, there is currently only one single physical layer

In addition, the transceivers could be able to detect electrical malfunctions like a break in the cable harness, ground offsets (a certain ground shift is tolerated), or bus

Depending on the interface, they flag the detected error summarized by a single port

The FlexRay Transceiver Driver has the capability of wake up via bus and the usage

Some transceivers also support power supply control. Future markets will probably

FrTrcv\_<VendorB>\_API

FlexRay Transceiver Driver Vendor B

FlexRay Interface

Channel A or B assigned by configuration

FlexRay Transceiver Type Y (active star)

see a lot of different wakeup/sleep and power supply concepts.

FlexRay Transceiver Type X

Channel A or B assigned by configuration

FlexRay Transceiver Branch 0

**Figure 1: Description of the basic structure of the FlexRay Stack**

8 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

FlexRay Physical Medium

FlexRay Transceiver Branch 0

FlexRay Transceiver Branch 1

One FlexRay Interface accesses several FlexRay Transceivers (FlexRay Transceiver

A zero based index (FrTrcv\_TrcvIdx) identifies the transceiver within the context of

E.g., FlexRay transceiver A of FlexRay transceiver type Z is addressed by the index

A zero based index (FrTrcv\_BranchIdx) identifies the branch within the context of the

This document specifies interfaces and sequence models, which apply to current and

The FlexRay transceiver driver abstracts the usage of FlexRay transceiver hardware

The FlexRay Transceiver Driver abstracts from the ECU layout by using the APIs of

The FlexRay Transceiver Driver software specification supports all transceivers

The FlexRay Transceiver driver supports active star topologies. The host disables

Configuration defines the timing of active stars according to [5] and provides topology

Type X .. Z) using one or several FlexRay Transceiver Driver(s) (FrTrcv Driver

0, FlexRay transceiver B by the index 1 in the example in the Figure above.

chips. It offers a hardware independent interface to the higher layers.

**1.2 Explicitly uncovered FlexRay Transceiver Functionality** 

<span id="page-8-1"></span>the MCAL layer to access FlexRay Transceiver hardware.

Vendor A…C) from different vendors.

**1.1 Goal of FlexRay transceiver driver** 

future FlexRay transceiver hardware devices.

the transceiver driver.

<span id="page-8-0"></span>transceiver.

<span id="page-8-2"></span>conformant to [5].

**1.3 Active Stars**

information of branches.

and enables branches of active stars.

9 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

Star topology networks consist of one ore more active central nodes which rebroadcast(s) all transmissions received from a branch to all other

On detection of the failure of a branch the active star will isolate its peripheral nodes from all other branches resulting in fault confinement

connected to) the same transmitter and receiver circuit on the physical

The failure of a branch will result in the isolation of its peripheral nodes by the active star from all other branches resulting in fault confinement.

Branch Element of an active star network topology sharing (i.e. electrically

EB Externally buffered channel. Buffers containing data to transfer are

FlexRay Node A logical entity connected to the FlexRay Network that is capable of

All peripheral nodes may thus communicate with all others by transmitting to, and receiving from, the central node(s) if they are located on another

<span id="page-9-0"></span>**2 Acronyms and abbreviations**

**Description:**

branch.

layer.

CC Communication Controller

DEM/Dem Diagnostic Event Manager

ECU Electronic Control Unit

EPL Electrical Physical Layer

GPIO General Purpose Input Output

ISR Interrupt Service Routine

MCAL Micro controller Abstraction Layer MCG Module Configuration Generator

FrIf FlexRay Interface FrTrcv FlexRay Transceiver

I/O Input/Output

ID/Id Identifier

DET/Det Default Error Tracer

ComM Communication Manager, See [8] for details

DIO/Dio Digital input output, one of the SPAL SW modules

outside the SPI Handler/Driver.

EcuM ECU State Manager, see [7] for details

ERRN ERRor output signal, Negated i.e. active LOW

the SPI Handler/Driver.

sending and/or receiving frames.

API Application Programming Interface AUTOSAR Automotive Open System Architecture

branches on the network.

µC Microcontroller

BD Bus Driver

BSW Basic Software

**Abbreviation / Acronym:**

Active Star (Network)

10 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

IB Internally buffered channel. Buffers containing data to transfer are inside

MISRA Motor Industry Software Reliability Association

SBC System Basis Chip; A device, which integrates e.g. CAN and/or FlexRay and/or LIN transceiver, watchdog and power control.

SPI/Spi Channel A channel is a software exchange medium for data that are defined with

SPI/Spi Job A job is composed of one or several channels with the same chip select.

specification of SPI driver for more details.

the same criteria: configuration parameters, number of data elements with

same size and data pointers (source & destination) or location. See

A job is considered to be atomic and therefore cannot be interrupted. A job has also an assigned priority. See specification of SPI driver for more

A sequence is a number of consecutive jobs to be transmitted. A sequence depends on a static configuration. See specification of SPI

Port Port, one of the SPAL SW modules

SPAL Standard Peripheral Abstraction Layer

driver for more details.

SRS Software Requirement Specification

RAM Random Access Memory

SPI/Spi Serial Peripheral Interface.

details.

SW-C Software-Component SWS Software Specification

XML eXtended Markup Language

SW Software

SPI/Spi Sequence

n/a Not applicable OS Operating System

RxD Receive Data RxEN Receive Enable

SchM Schedule Manager

11 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

<span id="page-11-0"></span>**3 Related documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

http://www.flexray.com/

http://www.flexray.com/

Specification of DIO Driver

Requirements on FlexRay AUTOSAR\_SRS\_FlexRay.pdf

AUTOSAR\_SWS\_DIODriver.pdf

Specification of SPI Handler/Driver AUTOSAR\_SWS\_SPIHandlerDriver.pdf

[3] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

**3.2 Related standards and norms**

Specification of Communication Manager AUTOSAR\_SWS\_COMManager.pdf

Specification of Communication Stack Types AUTOSAR\_SWS\_CommunicationStackTypes.pdf

Specification of Basic Software Scheduler AUTOSAR\_SWS\_BSW\_Scheduler.pdf

Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[4] General Requirements on Basic Software

<span id="page-11-3"></span>[5] FlexRay\_ EPL-Specification\_ V2.1\_Rev\_D2\_N010

FlexRay\_ EPL-Specification\_ V2.1\_Rev\_D2\_N010.pdf

FlexRay\_ EPL-Application Notes\_ V2.1\_Rev\_D\_N009

<span id="page-11-2"></span>FlexRay\_ EPL-Application Notes\_ V2.1\_Rev\_D\_N009.pdf

<span id="page-11-1"></span>**3.1 Input documents** 

12 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

Specification of Memory Mapping

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-12-0"></span>**3.3 Related specification**

AUTOSAR\_SWS\_MemoryMapping.pdf

Basic Software Module Description Template

General Specification of Basic Software Modules

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

General), which is also valid for FlexRay Transceiver Driver.

required specification for FlexRay Transceiver Driver.

AUTOSAR provides a General Specification on Basic Software modules (SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and

13 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

<span id="page-13-0"></span>**4 Constraints and assumptions**

7.1 AUTOSAR FlexRay Transceiver Operation Modes.

underlying DIO drivers synchronously. ⌋ (SRS\_Fr\_05138)

(Synchronous/Asynchronous) SPI Handler/Driver⌋ ( )

The FlexRay Transceiver must provide functionality and an interface, mapped to the operation mode model assumed for the AUTOSAR FlexRay Transceiver Driver. See

**[SWS\_FrTrcv\_00231]** ⌈The FlexRay Transceiver Driver shall use the APIs of

**[SWS\_FrTrcv\_00433]** ⌈The FlexRay Transceiver Driver should use the APIs of underlying SPI drivers synchronously if possible and asynchronously where required.

**[SWS\_FrTrcv\_00441]** ⌈The FlexRay transceiver requires a LEVEL 2, Enhanced

**[SWS\_FrTrcv\_00238]** ⌈The FlexRay Transceiver Driver shall handle the

The communication between the µC and the transceiver is performed via ports or SPI or both. If ports are used, applying values in a predefined sequence and with a given timing to the ports are used to communicate and change the hardware operation modes. These sequences and timings must be handled within the FlexRay

This driver shall be applicable in all car domains using FlexRay for communication.

transceiver-specific timing requirements internally. ⌋ (SRS\_Fr\_05152)

<span id="page-13-1"></span>**4.1 Limitations**

<span id="page-13-2"></span>Transceiver Driver.

**4.2 Applicability to car domains**

⌋ ( )

14 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

<span id="page-14-0"></span>**5 Dependencies to other modules**

FrIf The FlexRay Interface controls the state of the FlexRay

Det The FlexRay Transceiver Driver informs the Default Error

hardware connected via ports.

Dem Dem gets production error information from FlexRay Transceiver Driver.

Dio Dio module is used to access FlexRay transceiver

EcuM EcuM gets wake up event information from FlexRay

RTE The FlexRay Transceiver Driver main function may be scheduled by the by the RTE.

hardware connected via SPI.

Please be aware although this documentation of the FlexRay transceiver consumes more of 50 pages of paper, in the end it will still resolve to setting a few bits in RAM and transferring them via SPI or setting a few port pins. This can be VERY small

If an upper layer wants to call any FlexRay transceiver specific FlexRay API, knowledge which FlexRay transceiver driver it has to call for a specific communication FlexRay transceiver **is not required**. Only a mapping (=knowledge)

Spi Spi module is used to access FlexRay transceiver

code (e.g. inline functions) in case post build time configuration is not required.

"Set all transceivers of cluster C (within a single ECU) to state NORMAL"

Cluster C uses CC Y which is connected to Transceiver (Trcv) Xa (FlexRay

**FrTrcv** (has transceiver driver knowledge, assuming different drivers):

Tracer on errors

transceivers via the FlexRay Transceiver Driver

Transceiver Driver if supported by hardware.

*Module Dependencies*

generated by configuration is required!

transceiver A) and Xb (FlexRay transceiver B) *"Set transceivers Xa and Xb to state NORMAL"*

transceiver Xa is the 1st device within driver D1 transceiver Xb is the 3rd device within driver D2

*"set Xa to normal via D1(1st device)" "set Xb to normal via D2(3rd device)"*

Here is an example:

**FrIf** (has cluster knowledge):

**Upper layer:**

15 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**FlexRay Transceiver Driver** FrTrcv D1 (has Transceiver HW knowledge):

**ECU Abstraction** Layer (has ECU layout information):

configuration maps C7 to PORTs.PINn and C8 to PORTt.PINm

*set S1 to HIGH via PORTs.PINn (*(Dio\_WriteChannel(S1, Std\_High);) *set S2 to HIGH via PORTt.PINm (*(Dio\_WriteChannel(S2, Std\_High);)

<span id="page-15-1"></span>**5.1.1 Naming convention for transceiver driver implementation**

different FlexRay Transceiver hardware. ⌋ (SRS\_BSW\_00347)

First the module name has to be listed: <Module Abbreviation>

At last a vendor specific name follows <Vendor specific name>

implementation, not for the software specification):

All parts shall be separated by underscores "\_"

<span id="page-15-2"></span>Published parameters⌋ (SRS\_BSW\_00300)

The FrTrcv module consists of the following code files:

contain interrupt routines. ⌋ (SRS\_BSW\_00314)

**5.1.2 Code file structure**

**[SWS\_FrTrcv\_00059]** ⌈A FlexRay Transceiver Driver implementation may support

**[SWS\_FrTrcv\_00021]** ⌈The SRS\_BSW\_00347 is applied for the naming in a way

The following naming convention shall be used as mentioned in SRS\_BSW\_00347:

After that the vendor Id defined in the AUTOSAR vendor list has to be given <Vendor

This naming extension applies to the following externally visible elements of the

that no FlexRay transceiver hardware specific naming extensions are used.

Driver modules shall be named according to the following rules (only for

S2 to HIGH

*"DIO set S1 and S2 to HIGH"*

**DIO** (has port/pin knowledge)

<span id="page-15-0"></span>**5.1 File structure**

Id>

module: File names API names

*Signal S1 is mapped to DIO channel C7 Signal S2 is mapped to DIO channel C8*

NORMAL for 1st device is achieved by setting Dio signal S1 to HIGH and DIO Signal

16 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**[SWS\_FrTrcv\_00033]** ⌈FrTrcv.c is the implementation general C file. It does not

**[SWS\_FrTrcv\_00057]** ⌈Pre-compile-time configuration

Module specific configuration header file naming convention:

<span id="page-16-0"></span>Enable the use of different object files. ⌋ (SRS\_BSW\_00419)

functional requirements. ⌋ (SRS\_BSW\_00301)

explicitly needed by other modules. ⌋ (SRS\_BSW\_00302)

configuration data to configuration files.

<Module name>\_Cfg.c

**5.1.3 Header file structure**

configuration).

All modules of the AUTOSAR Basic Software, operating on Pre--compile--time configuration data (not to be modified after compile time), shall group and export the

Static configuration is decoupled from implementation. Separation of configuration dependent data at compile time furthermore enhances flexibility, readability and

Configuration parameters being stored in memory shall be placed into separate c--files (effected parameters are those from link--time configuration as well as those from post--build time

**[SWS\_FrTrcv\_00022]** ⌈All AUTOSAR Basic Software Modules shall only import the

**[SWS\_FrTrcv\_00023]** ⌈Limit exported information: All AUTOSAR Basic Software Modules shall export only that kind of information in their correspondent header--files

necessary information (i.e. header files) that is required to fulfill the modules

reduces version management as no source code is affected. ⌋ (SRS\_BSW\_00345)

**[SWS\_FrTrcv\_00117]** ⌈Separate C-Files for pre-compile time configuration parameters

17 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

<span id="page-17-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall provide version and identification information

SRS\_BSW\_00159 All modules of the AUTOSAR Basic Software shall support a tool based configuration

SRS\_BSW\_00101 The Basic Software Module shall be able to

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules shall

enable plausibility checks

SRS\_BSW\_00170 The AUTOSAR SW Components shall provide

signal qualities, driver demands

that is not required in the ECU shall be configurable at pre-compile-time

SRS\_BSW\_00171 Optional functionality of a Basic-SW component

SRS\_BSW\_00172 The scheduling strategy that is built inside the

the strategy used in the system

identified by an unambiguous name

export information needed by other modules

interrupt frame definition from the service routine

SRS\_BSW\_00327 Error values naming convention SWS\_FrTrcv\_00041

SRS\_BSW\_00335 Status values naming convention SWS\_FrTrcv\_00048

the enabling/disabling of detection and reporting

AUTOSAR Basic Software Modules shall be void

SRS\_BSW\_00300 All AUTOSAR Basic Software Modules shall be

SRS\_BSW\_00301 All AUTOSAR Basic Software Modules shall only import the necessary information

SRS\_BSW\_00302 All AUTOSAR Basic Software Modules shall only

SRS\_BSW\_00331 All Basic Software Modules shall strictly separate error and status information

SRS\_BSW\_00334 All Basic Software Modules shall provide an XML file that contains the meta data

SRS\_BSW\_00345 BSW Modules shall support pre-compile

SRS\_BSW\_00347 A Naming seperation of different instances of BSW drivers shall be in place

of development errors.

SRS\_BSW\_00357 For success/failure of an API call a standard return type shall be defined

SRS\_BSW\_00350 All AUTOSAR Basic Software Modules shall allow

SRS\_BSW\_00358 The return type of init() functions implemented by

configuration

SRS\_BSW\_00314 All internal driver modules shall separate the

initialization function

**Requirement Description Satisfied by**

initialize variables and hardware in a separate

provide configuration rules and constraints to

information about their dependency from faults,

Basic Software Modules shall be compatible with

18 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

AUTOSAR CP R22-11

SWS\_FrTrcv\_00001

SWS\_FrTrcv\_00008

SWS\_FrTrcv\_00010

SWS\_FrTrcv\_00016

SWS\_FrTrcv\_00018

SWS\_FrTrcv\_00019

SWS\_FrTrcv\_00020

SWS\_FrTrcv\_00021

SWS\_FrTrcv\_00022

SWS\_FrTrcv\_00023

SWS\_FrTrcv\_00033

SWS\_FrTrcv\_00045

SWS\_FrTrcv\_00047

SWS\_FrTrcv\_00057

SWS\_FrTrcv\_00059

SWS\_FrTrcv\_00061

SWS\_FrTrcv\_00064

SWS\_FrTrcv\_00065

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules shall not

SRS\_BSW\_00373 The main processing function of each AUTOSAR

the defined convention

SRS\_BSW\_00375 Basic Software Modules shall report wake-up

SRS\_BSW\_00377 A Basic Software Module can return a module

SRS\_BSW\_00390 Parameter content shall be unique within the

SRS\_BSW\_00394 The Basic Software Module specifications shall

SRS\_BSW\_00419 If a pre-compile time configuration parameter is

SRS\_BSW\_00424 BSW module main processing functions shall not be allowed to enter a wait state

conditions of schedulable objects

SRS\_BSW\_00428 A BSW module shall state if its main processing

SRS\_Fr\_05131 The transceiver driver package shall include a

SRS\_Fr\_05132 The FlexRay Transceiver Driver shall support the

SRS\_Fr\_05134 The FlexRay Transceiver Driver shall support the

SRS\_Fr\_05136 The FlexRay Transceiver Driver shall support the

SRS\_Fr\_05137 The FlexRay Transceiver Driver shall provide an API to initialize the driver internally.

SRS\_Fr\_05138 The FlexRay Transceiver Driver API shall be

by bus" events.

synchronous.

as well as for more than one Cluster

supported notifications.

SRS\_BSW\_00425 The BSW module description template shall

SRS\_BSW\_00414 Init functions shall have a pointer to a

separate c-file

or sequence

SRS\_BSW\_00395 The Basic Software Module specifications shall list

API

reasons

module

specific types

return specific development error codes via the

Basic Software Module shall be named according

SRS\_BSW\_00385 List possible error notifications SWS\_FrTrcv\_00084 SRS\_BSW\_00389 Containers shall have names SWS\_FrTrcv\_00088

SRS\_BSW\_00393 Parameters shall have a range SWS\_FrTrcv\_00092

specify the scope of the configuration parameters

all configuration parameter dependencies

configuration structure as single parameter

provide means to model the defined trigger

function(s) has to be executed in a specific order

description file with the basic information needed to configure the driver for a given bus and the

configuration for more than one transceiver type

configuration sequence of the AUTOSAR stack.

compile time configuration of one notification to a higher layer for change notification for "wake-up

implemented as const it should be placed into a

19 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

AUTOSAR CP R22-11

SWS\_FrTrcv\_00069

SWS\_FrTrcv\_00072

SWS\_FrTrcv\_00074

SWS\_FrTrcv\_00076

SWS\_FrTrcv\_00089

SWS\_FrTrcv\_00093

SWS\_FrTrcv\_00094

SWS\_FrTrcv\_00487

SWS\_FrTrcv\_00117

SWS\_FrTrcv\_00122

SWS\_FrTrcv\_00123

SWS\_FrTrcv\_00126

SWS\_FrTrcv\_00225

SWS\_FrTrcv\_00226

SWS\_FrTrcv\_00228

SWS\_FrTrcv\_00229

SWS\_FrTrcv\_00230

SWS\_FrTrcv\_00231

SRS\_Fr\_05144 The FlexRay Transceiver Wake-up Reason shall

SRS\_Fr\_05147 The FlexRay Transceiver Driver shall support a

SRS\_Fr\_05148 The FlexRay Transceiver Driver shall support

SRS\_Fr\_05151 The FlexRay Transceiver Driver shall check the

SRS\_Fr\_05152 The FlexRay Transceiver Driver shall handle the

SRS\_Fr\_05161 Pending Wake-up Events of a Transceiver shall be cleared if necessary

SRS\_Fr\_05166 It shall be possible to set the FlexRay Transceiver

SRS\_Fr\_05167 The FlexRay Transceiver Operation Mode shall be

SRS\_Fr\_05168 FlexRay Transceiver Error State shall be indicated

Operation Mode

Concept Reliability)

SRS\_Fr\_05203 The Error Information in Bus Driver shall be

SRS\_Fr\_05212 The Errors in Bus Driver shall be detected and

SRS\_Fr\_05213 The FlexRay Transceiver Driver's initialization

SRS\_Fr\_05214 FlexRay Transceiver Driver shall provide a

the hardware is working properly

provided

available

notified

executed by the driver.

notification to inform higher layers about the wake-

situations where a wake-up by bus occurs at the same moment the transition to standby/sleep is

control communication to the transceiver and the reaction of the transceiver for correctness.

transceiver-specific timing requirements internally.

(modify according to Monitoring Concept and

function shall check error status in BD to ensure

method that reinitializes BD's functionality

be provided

up by bus.

20 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

AUTOSAR CP R22-11

SWS\_FrTrcv\_00232

SWS\_FrTrcv\_00233

SWS\_FrTrcv\_00234

SWS\_FrTrcv\_00237, SWS\_FrTrcv\_00281, SWS\_FrTrcv\_00306

SWS\_FrTrcv\_00238

SWS\_FrTrcv\_00247

SWS\_FrTrcv\_00252

SWS\_FrTrcv\_00253

SWS\_FrTrcv\_00391

SWS\_FrTrcv\_00436

SWS\_FrTrcv\_00412

SWS\_FrTrcv\_00415

SWS\_FrTrcv\_00414

[SWS\_FrTrcv\_00485] ⌈The FlexRay Tranceiver Driver shall use the Time service

The FlexRay Transceiver operation modes are described in the state diagram below. The main idea behind this diagram is to support many currently available FlexRay Transceivers in a common model view. Depending on the transceiver device, the model may have one or two states more than necessary for a given device but this

**[SWS\_FrTrcv\_00227]** ⌈The FlexRay Transceiver Driver shall set each FlexRay Transceiver to SLEEP or STANDBY mode during the driver initialization, depending

<span id="page-20-1"></span>Tm\_BusyWait1us16bit to realize the wait time for transceiver state changes.⌋()

**7.1 AUTOSAR FlexRay Transceiver Operation Mode Model**

will clearly decouple the ComM and EcuM from the used hardware.

<span id="page-20-0"></span>**7 Functional specification**

on the configuration of FrTrcvInitState.⌋ ()

21 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

jump to configured operation mode e.g STANDBY Jump to configured mode: SLEEP or STANDBY

Power Off

FrTrcv\_SetTransceiverMode (FRTRCV\_TRCVMODE \_SLEEP)

FrTrcv\_SetTransceiverMode (FRTRCV\_TRCVMODE \_NORMAL)

POWER\_ON

NOT\_ACTIVE

ACTIVE

FrTrcv\_Init()

FrTrcv\_SetTransceiverMode (FRTRCV\_TRCVMODE\_RECEIVEONLY)

RECEIVEONLY NORMAL

FrTrcv\_SetTransceiverMode (FRTRCV\_TRCVMODE\_NORMAL)

STANDBY SLEEP

FrTrcv\_SetTransceiverMode (FRTRCV\_TRCVMODE \_STANDBY)

FrTrcv\_SetTransceiverMode (FRTRCV\_TRCVMODE \_RECEIVEONLY)

Power On

FrTrcv\_SetTransceiverMode

State Description

POWER\_ON ECU is fully powered.

FrTrcv\_SetTransceiverMode

(FRTRCV\_TRCVMODE\_STANDBY)

(FRTRCV\_TRCVMODE\_RECEIVEONLY)

FrTrcv\_SetTransceiverMode (FRTRCV\_TRCVMODE\_STANDBY)

FrTrcv\_SetTransceiverMode (FRTRCV\_TRCVMODE\_SLEEP)

22 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

ACTIVE The function FrTrcv\_Init() was called. This moves FlexRay

NOT\_ACTIVE State of FlexRay transceiver hardware depends on ECU

hardware and on SPAL driver configuration. FlexRay

Transceiver Driver to the active state selected by

Transceiver Driver is not initialized and therefore not active.

AUTOSAR CP R22-11

FrTrcv\_SetTransceiverMode

(FRTRCV\_TRCVMODE\_NORMAL)

FrTrcv\_SetTransceiverMode

(FRTRCV\_TRCVMODE\_SLEEP)

state. If FlexRay transceiver hardware controls ECU power supply, ECU is fully powered. The FlexRay Transceiver

FlexRay transceiver hardware controls ECU power supply. A wake up by bus or by a local wake up event is possible if

depending on responsibility to handle power supply. A wake

up by bus or by a local wake up event is possible if

Driver detects no further wake up information.

configuration.

NORMAL Full bus communication is possible depending on ComM

STANDBY No communication is possible. ECU is still powered if

SLEEP No communication is possible. ECU may be unpowered

**[SWS\_FrTrcv\_00291]** ⌈On initialization, the FrTrcv module shall switch all covered FlexRay transceivers into the state ACTIVE. This is observable, see

Only the states NORMAL and STANDBY are mandatory for FlexRay transceivers; all

If a state is optional according to [5] and NOT supported by the transceiver and ECU hardware (e.g. SLEEP or RECEIVEONLY), the transceiver driver substitutes an equivalent state (i.e. STANDBY instead of SLEEP; and NORMAL instead of RECEIVEONLY) and returns the state actually supported by the transceiver

The FlexRay transceiver hardware may support more mode transitions than shown in the state diagram above. The dependencies and the recommended implementation

The mode often referred to as "Go-to-sleep" is a temporary mode when switching from NORMAL to (optional) SLEEP. The FlexRay transceiver driver encapsulates such a temporary mode within one of the FlexRay transceiver driver software states. In addition, the FlexRay transceiver driver switches first from NORMAL to STANDBY and then with an additional (optional) API call from STANDBY to (optional) SLEEP. The transition from NORMAL to STANDBY is not affected and will be performed

supported by hardware.

supported by hardware.

RECEIVEONLY Similar to NORMAL, but only reception is possible.

In state ACTIVE each FlexRay transceiver may be in a different sub state.

<span id="page-22-0"></span>hardware by the FrTrcv\_GetTransceiverMode() function. ⌋ ( )

**7.2 FlexRay transceiver hardware operation modes**

SWS\_FrTrcv\_00277

other states are optional.

<span id="page-22-1"></span>are explained in this chapter.

directly.

**7.2.1 Temporary "Go-To-Sleep" Mode**

23 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**[SWS\_FrTrcv\_00352]** ⌈The FlexRay transceiver driver encapsulates transient or temporary modes within one of the static optional or mandatory FlexRay transceiver

**[SWS\_FrTrcv\_00451]** ⌈If a transceiver supports active star mode, do NOT assume it

[SWS\_FrTrcv\_00490]⌈ FrTrcv driver shall use the following APIs provided by ICU

FrTrcv driver shall enable/disable ICU channels only if reference is configured for the

[SWS\_FrTrcv\_00491] ⌈ It shall enable the ICU channels when the transceiver

[SWS\_FrTrcv\_00492] ⌈ It shall disable the ICU channels when the transceiver

Section 7.x "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, the following section specifies particular errors arranged in

FrTrcv driver shall ensure the following to avoid the loss of wakeup events:

<span id="page-23-0"></span>driver software states. ⌋ ( )

**7.2.2 "Active Star" Mode**

<span id="page-23-1"></span>**7.3 Enabling/Disabling wakeup notification**

driver, to enable and disable the wakeup event notification:

transitions to the Standby mode (FRTRCV\_STANDBY). ⌋()

<span id="page-23-2"></span>transitions to the Normal mode (FRTRCV\_NORMAL).⌋()

is in node mode. ⌋ ( )

- Icu\_EnableNotification - Icu\_DisableNotification

parameter FrTrcvIcuChannelRef.⌋()

**7.4 Error classification**

may occur in BSW modules.

**7.4.1 Development Errors**

**[SWS\_FrTrcv\_00085]**⌈

<span id="page-23-3"></span>the respective subsections below.

24 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

API service called with wrong parameter (FlexRay FRTRCV\_E\_FR\_INVALID\_ 0x01

*Type of error Related error code Error* 

AUTOSAR CP R22-11

*value*

FRTRCV\_E\_FR\_INVALID\_

FRTRCV\_E\_PARAM\_

BRANCHIDX 0x02

POINTER 0x15

transceiver index out of range) TRCVIDX

API Service used without initialization FRTRCV\_E\_UNINIT 0x10

Invalid configuration set selection FRTRCV\_E\_INIT\_FAILED 0x17

*Type of error Related error code Error* 

operation mode FRTRCV\_E\_FR\_TRCV\_NOT\_SLEEP 0x13

No/incorrect communication to transceiver FRTRCV\_E\_FR\_NO\_CONTROL\_

FRTRCV\_E\_FR\_TRCV\_NOT\_

FRTRCV\_E\_FR\_TRCV\_NOT\_

FRTRCV\_E\_FR\_TRCV\_NOT\_

STANDBY 0x11

NORMAL 0x12

RECEIVEONLY 0x14

TRCV 0x16

API service called with wrong parameter (FlexRay

API service called passing a NULL pointer as a

transceiver branch index out of range)

parameter

<span id="page-24-0"></span>**7.4.2 Runtime Errors**

**[SWS\_FrTrcv\_91001]**⌈

operation mode

operation mode

operation mode

**7.4.3 Transient Faults**

<span id="page-24-2"></span>There are no transient faults.

**7.4.4 Production Errors**

There are no production errors.

<span id="page-24-1"></span>⌋()

API service called in wrong transceiver

API service called in wrong transceiver

API service called in wrong transceiver

API service called in wrong transceiver

⌋()

25 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

AUTOSAR CP R22-11

*value*

<span id="page-25-0"></span>**7.4.5 Extended Production Errors**

[SWS\_FrTrcv\_00489]⌈

*Secondary Parameters:*

*Time Required:*

⌋()

*Monitor Frequency*

[SWS\_FrTrcv\_00488]⌈

*Detection Criteria:*

*Time Required:*

⌋()

*Monitor Frequency*

*Secondary Parameters:*

**7.4.5.1 FRTRCV\_E\_FR\_ERRN\_TRCV\_<TrcvIdx>**

*Error Name:* FRTRCV\_E\_FR\_ERRN\_TRCV\_<TrcvIdx>

*Detection Criteria:* Fail ERRN pin is active low

controller

**7.4.5.2 FRTRCV\_E\_FR\_BUSERROR\_TRCV\_<TrcvIdx>**

*Error Name:* FRTRCV\_E\_FR\_BUSERROR\_TRCV\_<TrcvIdx>

transceiver index.

*Short Description:* Error Status of Class A (GPIO) transceiver where TrcvIdx is the

controlled) transceiver where TrcvIdx is the transceiver index.

Fail: Unexpected HALT of the FlexRay communication controller. Pass: NORMAL\_ACTIVE of the FlexRay communication controller (e.g. FRIF\_ONLINE). In case of bus short circuit, non-cold start FlexRay nodes will not transmit, so in this case the pass information from the transceiver driver alone is not sufficient to ensure there is no short circuit.

On unexpected HALT of the FlexRay communication controller On achieving NORMAL\_ACTIVE of the FlexRay communication

The duration of the low signal level on the ERRN pin can be a short as one microsecond. Fault detection depends on hardware design and on

*Long Description:* Error Status of Class A general purpose input ouput port

Pass ERRN pin is inactive high

frame transmission, refer to [\[5\]](#page-11-3) for details.

*Short Description:* Error Status of Class B serial peripheral interface controlled

*Long Description:* Error Status of Class B serial peripheral interface controlled

transmission, refer to [\[5\]](#page-11-3) for details.

controller

transceiver where TrcvIdx is the transceiver index.

transceiver where TrcvIdx is the transceiver index.

Fail Bus error, i.e. if any of bit 1...9 is set for transceivers

Fail: Unexpected HALT of the FlexRay communication controller. Pass: NORMAL\_ACTIVE of the FlexRay communication controller (e.g. FRIF\_ONLINE). In case of bus short circuit, non-cold start FlexRay nodes will not transmit, so in this case the pass information from the transceiver driver alone is not sufficient to ensure there is no short circuit.

Consider the pipeline delay and schedule of the serial peripheral interface. Fault detection depends on hardware design and on frame

On unexpected HALT of the FlexRay communication controller On achieving NORMAL\_ACTIVE of the FlexRay communication

Pass No Bus error, i.e. all of bit 1...9 are cleared for transceivers

according to class B of [5], see also SWS\_FrTrcv\_00458

according to class B of [5], see also SWS\_FrTrcv\_00458

26 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**[SWS\_FrTrcv\_00084]** ⌈Production code errors and development errors of FlexRay Transceiver Driver are provided in the tables above. This list must be

**[SWS\_FrTrcv\_00041]** ⌈Error values naming convention

Error values shall have only CAPITAL LETTERS Naming convention: FRTRCV\_E\_<ERRORNAME>

supported by hardware. ⌋ (SRS\_Fr\_05151)

Transceiver Driver shall raise a runtime error FRTRCV\_E\_FR\_NO\_CONTROL\_TRCV. ⌋ ( )

DEM\_EVENT\_STATUS\_PREFAILED). ⌋ ( )

DEM\_EVENT\_STATUS\_PREPASSED). ⌋ ( )

corrupted SPI communication.

defect transceiver device.

them to DEM executing

be in the code). ⌋ (SRS\_BSW\_00385)

module by inclusion of Dem.h.

error values:

underscores

Error detection

mapped into the code (i.e. the respective function calls to the error notifications must

Note: The DEM module is configured to include these symbols, and the MCG of the DEM provides an header file with the symbols, which are then available to the FrTrcv

All AUTOSAR Basic Software Modules shall apply the following naming rules for all

**[SWS\_FrTrcv\_00237]** ⌈The FlexRay Transceiver Driver shall check the control communication to the transceiver and the reaction of the transceiver for correctness if

**[SWS\_FrTrcv\_00354]** ⌈In case of faults of the transceiver hardware, the FlexRay

Example: Depending on the supported transceiver device, the driver could check the correctness of the executed control communication and the operation mode of the

transceiver in order to detect defective or faulty transceiver hardware and/or

Dem\_SetEventStatus(FRTRCV\_E\_FR\_BUSERROR\_TRCV\_<TrcvIdx>,

Dem\_SetEventStatus(FRTRCV\_E\_FR\_BUSERROR\_TRCV\_<TrcvIdx>,

In the above descriptions, <TrcvIdx> represents the transceiver index.

**[SWS\_FrTrcv\_00472]** ⌈If a no bus error is detected, the module shall execute

This check only applies to errors within the transceiver or the transceiver control communication (ports or SPI), i.e. errors caused by malfunction of the µC, SW or a

**[SWS\_FrTrcv\_00295]** ⌈The FrTrcv module shall check for bus errors and report

If <ERRORNAME> consists of several words, they shall be separated by

The error shows to which module it belongs. ⌋ (SRS\_BSW\_00327)

27 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

Note on Host Software / ECU control (derived from [6])

**[SWS\_FrTrcv\_00391]** ⌈If the configuration parameter

detected the module shall execute Dem\_SetEventStatus(

FrTrcvErrorCheckDuringCommunication is set to true, the function

transceiver to the Diagnostic Event Manager. ⌋ (SRS\_Fr\_05168)

passive high) the module shall execute Dem\_SetEventStatus(

**7.5 Preconditions for driver initialization** 

control the FlexRay bus transceiver hardware. ⌋ ( )

FrTrcv\_MainFunction shall report periodically the error state of the FlexRay

In the above description, <TrcvIdx> represents the transceiver index. ⌋ ( )

In the above descriptions, <TrcvIdx> represents the transceiver index. ⌋ ( )

Note: It is possible that ERRN status is active only for a short time. There is a possibility that ERRN status has already vanished when the MainFunction is executed. In this case, ERRN could be connected to an interrupt pin in the actual hardware. This way the transceiver driver would detect any active transitions of the

**[SWS\_FrTrcv\_00384]** ⌈If an error (e.g. the state of the ERRN pin is active low) is

FRTRCV\_E\_FR\_ERRN\_TRCV\_<TrcvIdx>, DEM\_EVENT\_STATUS\_PREFAILED).

**[SWS\_FrTrcv\_00395]** ⌈If an error is not detected (e.g. the state of the ERRN pin is

FRTRCV\_E\_FR\_ERRN\_TRCV\_<TrcvIdx>, DEM\_EVENT\_STATUS\_PREPASSED).

POC:config, POC:ready, POC:halt).

with wakeup and startup.

Error notification

<span id="page-27-0"></span>ERRN status.

and RxEN

The application controller (host) has to ensure that the BD enters NORMAL (or

RECEIVEONLY) mode, before the CC enters one of its states where the CC starts to listen to the channel (e.g. POC:startup, POC:normal active, POC:normal passive). In case the BD cannot enter NORMAL (or RECEIVEONLY) due to low voltage

conditions, this low voltage will be signaled as error to the host. In this case the host shall force the CC to step back to a non listening state (e.g. POC:default config,

The reason for this is that as long as the BD is not in NORMAL (or RECEIVEONLY) mode, no information about the status of the channel is available via the signals RxD

When shutting down the ECU, the host shall command the BD into a low power mode before commanding the CC into a state, where the CC does not evaluate the RxD signal. This is to ensure that the CC does not miss any communication element on the channel. Mind that the BD does not necessarily react on traffic when in a low power mode. For more information see [PS08], especially those sections that deal

28 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**[SWS\_FrTrcv\_00296]** ⌈The FrTrcv module shall use drivers for SPI and Dio to

Note: The environment of the FrTrcv module ensures that all necessary BSW drivers (used by the FrTrcv module) have been initialized and are usable before FrTrcv\_Init

Thus, these drivers are assumed available and ready to operate before the FlexRay

**[SWS\_FrTrcv\_00358]** ⌈The FlexRay bus transceiver driver shall fulfill the FlexRay Transceiver hardware timing requirements also on initialization. ⌋ ( )

**[SWS\_FrTrcv\_00359]** ⌈The FlexRay transceiver driver initialization shall schedule before other BSW modules (e.g. the FlexRay State manager) access its

**[SWS\_FrTrcv\_00360]** ⌈The runtime of the underlying services used shall be short enough and synchronous in order to fulfill the requirements defined by the FlexRay EPL [5] and the timing requirements of the hardware device used.

**[SWS\_FrTrcv\_00361]** ⌈The FlexRay Transceiver Driver runtime shall support setup and hold times of the FlexRay Transceiver Hardware devices in all states

An ECU may contain multiple FlexRay transceivers. These transceivers can be of different types. Each transceiver type is handled by a dedicated FlexRay Transceiver

This issue is already resolved for Flexray Interface FrIf and the FlexRay

**[SWS\_FrTrcv\_00226]** ⌈Multiple FlexRay transceivers of the same type are

There is no need for multiple instances of this single FlexRay transceiver driver.

FrTrcv supports exactly one transceiver per CC and channel (i.e., it is not permitted

For your convenience, assume that any API call is not executed directly but is resolved by configuration to a zero based index into a function pointer table

handled by a single FlexRay transceiver driver. ⌋ (SRS\_Fr\_05132)

that two CCs of one ECU share one FlexRay transceiver)!

is called.

bus transceiver driver is initialized.

software services. ⌋ ( )

(SWS\_FrTrcv\_00231). ⌋ ( )

**7.6 Instance concept**

communication controller.

Driver.

(per driver).

<span id="page-28-0"></span>including low power states, e.g. sleep. ⌋ ( )

29 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

From the EcuM point of view, the FrTrcv only needs to detect and report passive wakeups if supported by hardware. An active wakeup or power-on is handled by the

EcuM is started and no wakeup source reports a passive wakeup. So EcuM does a full startup. Applications are started and if they request communication

EcuM wakes up and checks the wakeup sources. If it was a wakeup, the wakeup source reports the wakeup event. Since the wakeup source (here a port pin or similar) is \_not\_ a communication network, EcuM will not inform ComM. Instead, applications are started and if they request communication a

EcuM wakes up and checks the wakeup sources. If it was a wakeup, the wakeup source reports the wakeup event. Since the wakeup source (this time bus transceivers and/or controllers) is a communication network, EcuM will

So, EcuM only needs a wakeup event from FrTrcv in case of a passive wakeup.

an active wakeup of the corresponding busses is performed by ComM.

startup of the corresponding networks is performed by ComM.

inform ComM. ComM will perform a startup of this network.

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

<span id="page-29-1"></span>EcuM/ComM anyway and there is no need to ask FrTrcv.

<span id="page-29-0"></span>**7.7 Wake Up Support**

**7.7.1 Power-on:**

<span id="page-29-2"></span>**7.7.2 Active wakeup:**

<span id="page-29-3"></span>**7.7.3 Passive wakeup:**

**7.8 Version checking**

<span id="page-29-4"></span>Allother cases shall not be reported to EcuM.

30 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

<span id="page-30-0"></span>**8 API specification**

<span id="page-30-1"></span>**8.1 Imported types** 

**[SWS\_FrTrcv\_00321]**⌈

Dem

Dio

Spi

Std

<span id="page-30-2"></span>⌋()

**8.2 Type definitions** 

(SRS\_BSW\_00331)

In this chapter all types included from the following files are listed:

Rte\_Dem\_Type.h Dem\_EventIdType

Dio.h Dio\_ChannelType

Dio.h Dio\_PortLevelType

Spi.h Spi\_ChannelType

Spi.h Spi\_DataBufferType

Spi.h Spi\_SequenceType

Spi.h Spi\_StatusType

Std\_Types.h Std\_ReturnType

**[SWS\_FrTrcv\_00045]** ⌈Separation of error and status values

requirement applies to return values and also to internal variables. ⌋

Std\_Types.h Std\_VersionInfoType

Spi.h Spi\_NumberOfDataType

Dio.h Dio\_LevelType

Dio.h Dio\_PortType

EcuM EcuM.h EcuM\_WakeupSourceType

Icu Icu.h Icu\_ChannelType

Rte\_Dem\_Type.h Dem\_EventStatusType

Dio.h Dio\_ChannelGroupType

*Module Header File Imported Type*

31 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**[SWS\_FrTrcv\_00069]** ⌈Do not return development error codes via API

All Basic Software Modules shall strictly separate error and status information. This

All AUTOSAR Basic Software Modules shall not return specific development error codes via the API. In case of a detected development error the error shall only be reported to the DET. If the API-- function which detected the error has a return type it

If a Basic Software Module needs module specific return types, it shall use one of the

1. Use uint8 as return value, take the standard E\_OK value from Std\_Types.h

Hint: Within this enum, E\_OK cannot be used (because E\_OK is already

*Type* --

*Comment* --

FRTRCV\_TRCVMODE\_NORMAL -- Transceiver is in state NORMAL

FRTRCV\_TRCVMODE\_STANDBY -- Transceiver is in state STANDBY

FRTRCV\_TRCVMODE\_RECEIVEONLY -- Transceiver is in state RECEIVEONLY

FRTRCV\_TRCVMODE\_SLEEP -- Transceiver is in state SLEEP

shall return E\_NOT\_OK. ⌋ (SRS\_BSW\_00369)

following possibilities:

<span id="page-31-0"></span>⌋ (SRS\_BSW\_00377)

**8.2.1 FrTrcv\_ConfigType**

*Kind* Structure

*Available via* FrTrcv.h

**8.2.2 FrTrcv\_TrcvModeType**

*Name* FrTrcv\_TrcvModeType

*Description* Transceiver modes in state ACTIVE.

<span id="page-31-1"></span>⌋(SRS\_BSW\_00414)

**[SWS\_FrTrcv\_00481]**⌈

*Kind* Enumeration

*Name* FrTrcv\_ConfigType

**[SWS\_FrTrcv\_00487]**⌈

*Elements*

*Range*

**[SWS\_FrTrcv\_00076]** ⌈Module specific API return types

and define additional return values using #define. 2. Define a module specific return value with typedef enum.

implementation specific

*Description* Configuration data structure of the FrTrcv module.

#defined in Std\_Types.h and OSEK OS)

32 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

*Available via* Fr\_GeneralTypes.h

FRTRCV\_<STATUSNAME>

underscores. ⌋ (SRS\_BSW\_00335)

FR\_GENERAL\_TYPES define in order:

be included in the source tree⌋ ( )

• SLEEP (if supported by hardware)

**8.2.3 FrTrcv\_TrcvWUReasonType**

FR\_GENERAL\_TYPES define in order:

be included in the source tree. ⌋ ( )

*Name* FrTrcv\_TrcvWUReasonType

FRTRCV\_WU\_NOT\_ SUPPORTED --

FRTRCV\_WU\_BY\_ BUS --

FRTRCV\_WU\_

FRTRCV\_WU\_BY\_PIN --

INTERNALLY --

- to be included into the FrIf

**[SWS\_FrTrcv\_00074]**⌈

*Kind* Enumeration

*Range*

<span id="page-32-0"></span>other states are optional.

• RECEIVEONLY (if supported by hardware)

- to be included into the FrIf

• NORMAL • STANDBY

⌋() **[SWS\_FrTrcv\_00048]** ⌈Status values naming convention:

- to be shared between different FlexRay Transceiver Drivers

According to [5], at least these operation modes are defined:

- to be shared between different FlexRay Transceiver Drivers

The following naming rules apply for status values that are visible outside of the module: - Status values shall have only CAPITAL LETTERS - Naming convention:

If <STATUSNAME> consists of several words, they shall be separated by

**[SWS\_FrTrcv\_00434]** ⌈The type definition FrTrcv\_TrcvModeType shall be protected by a

If different FlexRay Transceiver Drivers are used, only one instance of this file has to

Note: According to [5] every FlexRay Transceiver has to support two mandatory states: FrTRCV\_TRCVMODE\_STANDBY and FrTRCV\_TRCVMODE\_NORMAL; all

**[SWS\_FrTrcv\_00435]** ⌈The type definition FrTrcv\_TrcvWUReasonType shall be protected by a

If different FlexRay Transceiver Drivers are used, only one instance of this file has to

wake up reason.

the wake up of the ECU.

The transceiver does not support any information for the

The transceiver has detected that the bus has caused

The transceiver has detected a wake-up event at one of

The transceiver has detected that the bus has woken up by the ECU via FrTrcv\_SetTransceiverMode() API call

the transceiver's pins (not at the FlexRay bus).

33 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

The transceiver has detected that the "wake up" is due

The transceiver has detected that the "wake up" is due

to an ECU reset.

*Description* This type to be used to specify the wake up reason detected by the FR transceiver in

**[SWS\_FrTrcv\_00089]** ⌈Parameter content shall be unique within the module The same intention, logical contents or semantic shall be placed in one parameter only (There must not be several parameters with the same intention, logical contents

Each parameter shall have a list of valid values or the minimum as well as maximum

A parameter may only be applicable for the module it is defined in. In this case, the parameter is marked as "local". Alternatively, the parameter may be shared with other modules (i.e. exported). In that case, the scope shall list the names of the other modules sharing this parameter. Each parameter shall only be defined once in one module. All other modules sharing the parameter must not define the parameter again. Instead, the parameter is to be imported. This is applicable for c--code as well

The Basic Software Module specifications must list configuration parameters of this or other modules this parameter relies on. A dependency is for example: the value of

to an ECU reset after power on.

FRTRCV\_WU\_RESET --

POWER\_ON --

FRTRCV\_WU\_

detail.

*via* Fr\_GeneralTypes.h

**8.3 Function definitions**

or semantic ). ⌋ (SRS\_BSW\_00390)

**[SWS\_FrTrcv\_00092]** ⌈Parameters shall have a range

**[SWS\_FrTrcv\_00093]** ⌈Specify the scope of the parameters

**[SWS\_FrTrcv\_00094]** ⌈List the required parameters (per parameter)

another parameter influences or invalidates the setting of this parameter. ⌋

values shall be specified. ⌋ (SRS\_BSW\_00393)

as for .XML configuration. ⌋ (SRS\_BSW\_00394)

<span id="page-33-0"></span>⌋(SRS\_BSW\_00375)

(SRS\_BSW\_00395)

<span id="page-33-1"></span>**8.3.1 FrTrcv\_Init**

**[SWS\_FrTrcv\_00322]**⌈

*Service Name* FrTrcv\_Init

*Syntax* void FrTrcv\_Init (

*Available* 

34 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

const FrTrcv\_ConfigType\* ConfigPtr

)

*Description* This service initializes the FrTrcv.

**[SWS\_FrTrcv\_00008]** ⌈Initialization interface

function. This function shall be named FrTrcv\_Init().

back (see 7.7.4.1 WAKEUP I). ⌋ (SRS\_BSW\_00101)

**[SWS\_FrTrcv\_00230]** ⌈Initialize the FlexRay Transceiver Driver

initialization, too. ⌋ (SRS\_Fr\_05137)

attached FlexRay Transceivers in their preselected operation modes.

power supply concept⌋ (SRS\_Fr\_05134)

ECU.

SPAL driver configuration.

)

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

The FlexRay transceiver driver initializes variables and hardware resources in a separate initialization

Note: According to SWS\_EcuM\_02562: Drivers which serve wakeup sources must be re-initialized in the restart block. The driver restart shall re-arm the trigger mechanism of the 'wakeup detected' call-

**[SWS\_FrTrcv\_00228]** ⌈Initialization Sequence for FlexRay Transceiver Driver

The FlexRay Transceiver Driver shall support the configuration sequence of the AUTOSAR stack. To start the ECU from power-up or reset, a fixed sequence of driver and manager initialization is necessary to reach the required startup times and to set the FlexRay stack into working state. The sequence itself depends on many requirements, partly dependent on the FlexRay controller and the

The FlexRay Transceiver Driver shall provide an API to initialize the driver internally and set then all

 Depending on the used drivers to control the transceivers (e.g. DIO, SPI), they must be already available and working when the FlexRay Transceiver Driver is initialized. The wake-up reason has to be detected and stored during the execution of the driver

**[SWS\_FrTrcv\_00270]** ⌈The function FrTrcv\_Init shall set all transceivers in the state defined by the configuration parameter FRTRCV\_INIT\_STATE, i.e. in any state defined by SWS\_FrTrcv\_00434. ⌋ (

Note that in the time span between power up and the call FrTrcv\_Init the FlexRay transceiver hardware may be in a different state. This depends on hardware and

The FlexRay Transceiver Driver must be initialized during the power-up/reset sequence of the

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* FrTrcv.h

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

35 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

The initialization sequence after reset (e.g. power up) is a critical phase for the FlexRay transceiver

Note: Before calling FrTrcv\_Init the environment insures that all SPAL drivers used by the FrTrcv

initialization process shall be restarted from the beginning. It shall be retried until the retry counter exceeds the number specified by FrTrcvRetryCountInInit. If the process

**[SWS\_FrTrcv\_00390]** ⌈If the configuration parameter FrTrcvErrorCheckInInit is set true, the function FrTrcv\_Init shall check state of ERRN to detect hardware

**[SWS\_FrTrcv\_00438]** ⌈The function FrTrcv\_Init shall check whether there has been a wake up due

**[SWS\_FrTrcv\_00363]** ⌈The driver has to detect a pending wakeup event during the initialization. ⌋ ( )

**[SWS\_FrTrcv\_00065]** ⌈The return type of init() functions implemented by AUTOSAR Basic Software

detected' call-back i. e. wake up events are enabled at driver initialization if configured accordingly and

**[SWS\_FrTrcv\_00366]** ⌈The driver restart shall re-arm the trigger mechanism of the 'wakeup

**[SWS\_FrTrcv\_00367]** ⌈The FlexRay Transceiver Driver driver shall support a wakeup ISR if

The FlexRay Transceiver Driver shall provide a method that reinitializes BD's

Hint: When trouble occurs in the hardware level, it is likely to fix the cause by

resetting the hardware. This function shall be executed when a configurable amount of errors are detected in by the FlexRay modules and have been reported to DEM. ⌋

**[SWS\_FrTrcv\_00414]** ⌈Hardware Resetting Function on Bus Driver

**[SWS\_FrTrcv\_00437]** ⌈In case of a fault during transceiver access, the

FRTRCV\_E\_FR\_NO\_CONTROL\_TRCV (see also SWS\_FrTrcv\_00237). ⌋ ( )

doesn't succeed, the function FrTrcv\_Init shall raise a runtime error

failure. If an error is detected, FrTrcv\_Init shall raise a production error

**[SWS\_FrTrcv\_00362]** ⌈The driver has to notify ECU State Manager by invoking the

to transceiver activity if supported by hardware and report this to the EcuM via

EcuM\_SetWakeupEvent service once only if a wakeup event is detected. ⌋ ( )

module to access the transceiver hardware are initialized and usable.

FRTRCV\_E\_FR\_ERRN\_TRCV\_<TrcvIdx>.⌋ ( )

EcuM\_SetWakeupEvent(event). ⌋ ( )

Modules shall be void. ⌋ (SRS\_BSW\_00358)

supported by hardware. ⌋ ( )

supported by hardware. ⌋ ( )

functionality

(SRS\_Fr\_05214)

branches on initialization. ⌋ ( )

driver.

36 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**[SWS\_FrTrcv\_00455]** ⌈If a transceiver is in active star mode and one or more branches have been disabled, the FlexRay Transceiver Driver shall re-enable all

This zero based index identifies the transceiver within the context of

Selects the state the transceiver will transit to (transitions to optional

E\_OK: will be returned if the transceiver state has been changed to

E\_NOT\_OK: will be returned if the transceiver state change has

failed. The previous state has not been changed.

the transceiver driver to which the API call has to be applied.

<span id="page-36-0"></span>**8.3.2 FrTrcv\_SetTransceiverMode**

*Service Name* FrTrcv\_SetTransceiverMode

FrTrcv\_Trcv

FrTrcv\_Trcv Mode

)

Std\_ReturnType FrTrcv\_SetTransceiverMode (

FrTrcv\_TrcvModeType FrTrcv\_TrcvMode

states may fail)

the requested mode.

**[SWS\_FrTrcv\_00252]** ⌈Set FlexRay Transceiver Operation Mode

The FlexRay Transceiver Driver shall provide a software interface to set the operation mode of a specific FlexRay Transceiver device. ⌋ (SRS\_Fr\_05166)

**[SWS\_FrTrcv\_00392]** ⌈Whenever FrTrcv\_SetTransceiverMode changes the state to STANDBY, it shall clear error history in transceiver as long as the hardware supports such a function. This modification has the same effect as introducing a new API FrTrcv\_ClearErrorHistory() and adding a call of the function in FrSm's sequence.

uint8 FrTrcv\_TrcvIdx,

**[SWS\_FrTrcv\_00323]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* FrTrcv.h

Type

*Description* This service sets the transceiver mode.

lead to an error even if DET is enabled. ⌋ ( )

**[SWS\_FrTrcv\_00064]** ⌈Standard API return type:

*(in)*

⌋()

⌋ ( )

*[hex]* 0x01

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Idx

37 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**[SWS\_FrTrcv\_00474]** ⌈A mode request of the current mode is allowed and shall not

The Std\_ReturnType shall normally be used with value E\_OK or E\_NOT\_OK. If

6 least specific bits. ⌋ (SRS\_BSW\_00357)

FrTrcv\_TrcvModeType is requested. ⌋ ( )

by FrTrcv\_TrcvMode. ⌋ ( )

equivalent state. ⌋ ( )

shall be synchronuous. ⌋ ( )

those return values are not sufficient user specific values can be defined by using the

**[SWS\_FrTrcv\_00272]** ⌈The function FrTrcv\_SetTransceiverMode shall switch the internal state of the transceiver identified by FrTrcv\_TrcvIdx to the state indicated

**[SWS\_FrTrcv\_00273]** ⌈The function FrTrcv\_SetTransceiverMode shall return E\_NOT\_OK and doesn't change the current state if a transition not defined in

**[SWS\_FrTrcv\_00274]** ⌈If an optional state is NOT supported by the transceiver and ECU hardware, the function FrTrcv\_SetTransceiverMode shall switch to an

**[SWS\_FrTrcv\_00440]** ⌈If the FlexRay transceiver and ECU hardware does not support a receive only state, FrTRCV\_TRCVMODE\_NORMAL shall be used. ⌋ ( )

**[SWS\_FrTrcv\_00236]** ⌈If the FlexRay transceiver and ECU hardware does not

(EcuM2486] The driver shall provide an explicit service to put the wakeup source to

**[SWS\_FrTrcv\_00278]** ⌈In case of a fault during transceiver access, the function

**[SWS\_FrTrcv\_00368]** ⌈The API function calls to the FlexRay Transceiver Driver

**[SWS\_FrTrcv\_00275]** ⌈If development error detection for the module FrTrcv is enabled: If the parameter FrTrcv\_TrcvIdx is not within the allowed range, the function

**[SWS\_FrTrcv\_00276]** ⌈ If the mode transition fails (SWS\_FrTrcv\_00452), the

function FrTrcv\_SetTransceiverMode shall raise the following runtime error:

sleep. This service shall put the wakeup source into a energy saving and inert

FRTRCV\_E\_FR\_NO\_CONTROL\_TRCV (see also SWS\_FrTrcv\_00237). ⌋ ( )

support a sleep state, FrTRCV\_TRCVMODE\_STANDBY shall be used.

operation mode and re-arm the wakeup notification mechanism.) ⌋ ( )

FrTrcv\_SetTransceiverMode shall raise runtime error

FrTrcv\_SetTransceiverMode shall raise development error

FRTRCV\_E\_FR\_INVALID\_TRCVIDX. ⌋ ( )

• FRTRCV\_E\_FR\_TRCV\_NOT\_STANDBY: Transition to FRTRCV\_TRCVMODE\_STANDBY failed

• FRTRCV\_E\_FR\_TRCV\_NOT\_NORMAL: Transition to FRTRCV\_TRCVMODE\_NORMAL failed

• FRTRCV\_E\_FR\_TRCV\_NOT\_SLEEP:

38 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

Transition to FRTRCV\_TRCVMODE\_SLEEP failed • FRTRCV\_E\_FR\_TRCV\_NOT\_RECEIVEONLY:

API service FrTrcv\_SetTransceiverMode().⌋ ( )

to ensure the hardware is working properly.

<span id="page-38-0"></span>**8.3.3 FrTrcv\_GetTransceiverMode**

*Service Name* FrTrcv\_GetTransceiverMode

FrTrcv\_Trcv

FrTrcv\_Trcv ModePtr

Idx

)

**[SWS\_FrTrcv\_00324]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

*(out)*

*[hex]* 0x05

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

Improvement of hardware reliability. ⌋ (SRS\_Fr\_05213)

Transition to FRTRCV\_TRCVMODE\_RECEIVEONLY failed⌋ ( )

enabled: if the transceiver has not been initialized, the function

**[SWS\_FrTrcv\_00415]** ⌈Hardware Checking Function on Bus Driver

This functionality ensures that the hardware is working as expected.

**[SWS\_FrTrcv\_00452]** ⌈A mode transition fails, if the mode returned by the API service FrTrcv\_GetTransceiverMode() would mismatch the mode requested by the

**[SWS\_FrTrcv\_00277]** ⌈If development error detection for the module FrTrcv is

FrTrcv\_SetTransceiverMode shall raise development error FRTRCV\_E\_UNINIT. ⌋ ( )

The FlexRay Transceiver Driver's initialization function shall check error status in BD

branches are disabled, the FlexRay Transceiver Driver shall avoid side effects of the

**[SWS\_FrTrcv\_00454]** ⌈If a transceiver is in active star mode and one or more

API service FrTrcv\_SetTransceiverMode() which re-enable any branches. ⌋ ( )

Std\_ReturnType FrTrcv\_GetTransceiverMode (

FrTrcv\_TrcvModeType\* FrTrcv\_TrcvModePtr

uint8 FrTrcv\_TrcvIdx,

39 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

*Return value* Std\_Return- E\_OK: will be returned if the transceiver state has been provided

This zero based index identifies the transceiver within the context of the transceiver driver to which the API call has to be applied.

Pointer to structure of current transceiver state; the FlexRay transceiver driver will write the transceiver state information there.

Type E\_NOT\_OK: will be returned if the parameter is out of range. Output parameters remain unchanged.

**[SWS\_FrTrcv\_00253]** ⌈The function FrTrcv\_GetTransceiverMode shall return the

**[SWS\_FrTrcv\_00281]** ⌈In case of a fault during transceiver access, the function

FRTRCV\_E\_FR\_NO\_CONTROL\_TRCV (see also SWS\_FrTrcv\_00237). ⌋

See FrTrcv\_Init (SWS\_FrTrcv\_00270) for the provided state after the FlexRay transceiver driver initialization until the first operation mode change request.

The number of supported FlexRay transceivers and their type is statically set in the

**[SWS\_FrTrcv\_00279]** ⌈If development error detection for the module FrTrcv is

**[SWS\_FrTrcv\_00280]** ⌈If development error detection for the module FrTrcv is

FrTrcv\_GetTransceiverMode shall raise the development error FRTRCV\_E\_UNINIT.

**[SWS\_FrTrcv\_00397]** ⌈When the caller provides a NULL pointer as a parameter

FrTrcv\_GetTransceiverMode, the return value shall be E\_NOT\_OK and the development error FRTRCV\_E\_PARAM\_POINTER shall be reported to DET if

enabled: if the parameter FrTrcv\_TrcvIdx is out of range, the function

FrTrcv\_GetTransceiverMode shall raise the development error

enabled: if the transceiver has not been initialized, the function

FRTRCV\_E\_FR\_INVALID\_TRCVIDX. ⌋ ( )

<span id="page-39-0"></span>development error detection is enabled. ⌋ ( )

**8.3.4 FrTrcv\_GetTransceiverWUReason**

*Service Name* FrTrcv\_GetTransceiverWUReason

uint8 FrTrcv\_TrcvIdx,

state of the transceiver identified by FrTrcv\_TrcvIdx. ⌋ (SRS\_Fr\_05167)

*Description* This function returns the actual state of the transceiver.

FrTrcv\_GetTransceiverMode shall raise the runtime error

*Available via* FrTrcv.h

(SRS\_Fr\_05151)

configuration phase.

⌋ ( )

*Syntax*

value to the API

**[SWS\_FrTrcv\_00325]**⌈

)

⌋()

40 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

Std\_ReturnType FrTrcv\_GetTransceiverWUReason (

FrTrcv\_TrcvWUReasonType\* FrTrcv\_TrcvWUReasonPtr

This zero based index identifies the transceiver within the context of the transceiver driver to which the API call has to be

Pointer to structure of least recent wakeup source, the FlexRay transceiver driver will write the transceiver wakeup reason

E\_OK: will be returned if the transceiver wake up source has

E\_NOT\_OK: will be returned if the transceiver wakeup reason is not defined in FrTrcv\_TrcvWUReasonType. Output parameters

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

bus.

*(inout)* None

*[hex]* 0x06

*Sync/Async* Synchronous

*(in)* FrTrcv\_TrcvIdx

*Return value* Std\_ReturnType

*Available via* FrTrcv.h

FrTrcv\_Trcv WUReasonPtr

*Description* This function returns the wakeup reason.

FrTrcv\_TrcvIdx has detected if supported by hardware.

on the FlexRay transceiver hardware. ⌋ (SRS\_Fr\_05144)

reported first in case of multiple concurrent events. ⌋ ( )

may state e.g. "FRTRCV\_WU\_RESET".

FrTrcv\_GetTransceiverWUReason shall raise runtime error

applied.

information.

been provided

remain unchanged.

⌋() **[SWS\_FrTrcv\_00232]** ⌈The function FrTrcv\_GetTransceiverWUReason shall

The ability to detect and differentiate the possible wake up reasons depends strongly

**[SWS\_FrTrcv\_00284]** ⌈In case of a fault during transceiver access, the function

**[SWS\_FrTrcv\_00453]** ⌈The FlexRay Transceiver Driver shall report the wake up reason in the order defined by SWS\_FrTrcv\_00074.Thus, FRTRCV\_WU\_BY\_BUS is

The FlexRay bus transceiver driver has a "per bus" view and does not vote the more

transceiver controls the power supply and the other is just powered or un-powered. Then one may be able to return "FRTRCV\_WU\_POWER\_ON" whereas the other

important reason or sequence internally. The same may be true if e.g. one

FRTRCV\_E\_FR\_NO\_CONTROL\_TRCV (see also SWS\_FrTrcv\_00237). ⌋ ( )

Please be aware, that if more than one bus is available, each bus may report a different wake up reason. E.g. if an ECU has FlexRay, a wake up by FlexRay may occur and the incoming data may cause an internal wake up for another FlexRay

return the reason for the wake up that the FlexRay transceiver identified by

*Reentrancy* Reentrant

41 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

It is up to the EcuM and the ComM, to decide what shall happen with that wake up

**[SWS\_FrTrcv\_00282]** ⌈If development error detection of the module FrTrcv is

**[SWS\_FrTrcv\_00283]** ⌈If development error detection of the module FrTrcv is

**[SWS\_FrTrcv\_00398]** ⌈When the caller provides a NULL pointer as a parameter value to the API FrTrcv\_GetTransceiverWUReason, the development error FRTRCV\_E\_PARAM\_POINTER shall be reported to DET if development error

void FrTrcv\_GetVersionInfo (

*Parameters (out)* versioninfo Pointer to structure with version information.

*Description* This service returns the version information of this module.

Std\_VersionInfoType\* versioninfo

enabled: if the parameter FrTrcv\_TrcvIdx is out of range, the function FrTrcv\_GetTransceiverWUReason shall raise the development error

enabled: if the transceiver has not been initialized, the function

FrTrcv\_GetTransceiverWUReason shall raise the development error

FRTRCV\_E\_FR\_INVALID\_TRCVIDX. ⌋ ( )

FRTRCV\_E\_UNINIT. ⌋ ( )

<span id="page-41-0"></span>detection is enabled. ⌋ ( )

**[SWS\_FrTrcv\_00326]**⌈

*Syntax*

⌋()

**8.3.5 FrTrcv\_GetVersionInfo**

*Service ID [hex]* 0x07

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* FrTrcv.h

information API. ⌋ (SRS\_BSW\_00003)

*Service Name* FrTrcv\_GetVersionInfo

)

information.

42 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**[SWS\_FrTrcv\_00001]** ⌈Version identification: The FlexRay transceiver driver shall support a version

**[SWS\_FrTrcv\_00285]** ⌈The function FrTrcv\_GetVersionInfo shall return the

hardware. ⌋ ( )

**[SWS\_FrTrcv\_00329]**⌈

*[hex]* 0x0c

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* FrTrcv.h

(SRS\_Fr\_05161)

of the higher layer .

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

FrTrcv\_ TrcvIdx

ReturnType

)

**8.3.6 FrTrcv\_ClearTransceiverWakeup**

*Service Name* FrTrcv\_ClearTransceiverWakeup

uint8 FrTrcv\_TrcvIdx

cleared

It may even be used if the wake up notification is disabled. ⌋ ( )

*Description* This function clears a pending wake up event.

<span id="page-42-0"></span>( )

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

version information of the FrTrcv module, NOT the version of the FlexRay transceiver

**[SWS\_FrTrcv\_00396]** ⌈When a NULL pointer is passed as a parameter value of FrTrcv\_GetVersionInfo, the development error FRTRCV\_E\_PARAM\_POINTER shall be reported to DETshall be reported to DET if development error detection is enabled. ⌋

Std\_ReturnType FrTrcv\_ClearTransceiverWakeup (

This zero based index identifies the transceiver within the context of

E\_OK: will be returned if the transceiver wake up source has been

E\_NOT\_OK: will be returned if the parameter FrTrcv\_TrcvIdx is out

of range. Wake up state remains unchanged.

the transceiver driver to which the API call has to be applied.

43 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

⌋() **[SWS\_FrTrcv\_00247]** ⌈The function FrTrcv\_ClearTransceiverWakeup shall clear

**[SWS\_FrTrcv\_00371]** ⌈The API shall clear all pending wake up events under control

a pending wake up event on the transceiver identified by FrTrcv\_TrcvIdx. ⌋

In order to keep the transceiver driver simple, this API refers to all kinds of wake up. Further differentiation of wakeup sources requires knowledge available only to higher

**[SWS\_FrTrcv\_00306]** ⌈In case of a fault during transceiver access, the function

**[SWS\_FrTrcv\_00304]** ⌈If development error detection is enabled for the module

**[SWS\_FrTrcv\_00305]** ⌈If development error detection is enabled for the module

FRTRCV\_E\_FR\_NO\_CONTROL\_TRCV (see also SWS\_FrTrcv\_00237). ⌋

FrTrcv: if the parameter FrTrcv\_TrcvIdx is out of range, the function FrTrcv\_ClearTransceiverWakeup shall raise the development error code

FrTrcv\_ClearTransceiverWakeup shall raise the development error code

void FrTrcv\_CheckWakeupByTransceiver (

FrTrcv: if the transceiver has not been initialized, the function

uint8 FrTrcv\_TrcvIdx

FRTRCV\_E\_FR\_INVALID\_TRCVIDX. ⌋ ( )

**8.3.7 FrTrcv\_CheckWakeupByTransceiver**

*Service Name* FrTrcv\_CheckWakeupByTransceiver

software layers and is out of scope of the transceiver driver.

FrTrcv\_ClearTransceiverWakeup shall raise the runtime error

(SRS\_Fr\_05151)

<span id="page-43-0"></span>FRTRCV\_E\_UNINIT. ⌋ ( )

**[SWS\_FrTrcv\_00331]**⌈

*[hex]* 0x0e

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* FrTrcv.h

*Description* --

)

FrTrcv\_ TrcvIdx

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

44 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

This zero based index identifies the transceiver within the context of

the transceiver driver to which the API call has to be applied

**[SWS\_FrTrcv\_00364]** ⌈The driver shall notify ECU State Manager of wakeup events if triggered by

The FlexRay Transceiver Driver shall support a notification to inform higher layers about the wake-up

The FlexRay Transceiver Driver shall call this notification when the transceiver detects a wake-up by

The FlexRay Transceiver Driver is notified by a notification from the underlying SPI or DIO driver in that case. The notification is executed in the context of the caller (may be interrupt context!). Because the delay from wake-up detection until the start of the necessary actions has a large influence on the startup time of an ECU, this event shall be processed internally and transferred immediately via this

The call context and the reaction time depend on the call context of the lower layer DIO or SPI. In case of interrupt it is very fast but data consistency issues must be covered in all layers. In case of

Use Case: The FlexRay Transceiver detects a wake-up condition on the bus and shows this to

Further handling depends on current ECU state. Assuming the ECU is halted, the change on the port may terminate the "HALT" statement and let the processor continue its work. The assigned port interrupt will be executed and this handler is called. Now, the FlexRay Transceiver Driver will store the wake-up reason and give the call via this notification to e.g. the NM to let the NM decide how to handle

**[SWS\_FrTrcv\_00262]** ⌈EcuM2483: The driver has to notify ECU State Manager by invoking the EcuM\_SetWakeupEvent service once when a wakeup event is detected. The same service should also be invoked during initialization of the driver if a pending wakeup event is detected during the initialization. Preferably, the invocation is done from a callout or function stub of the caller, to decouple

**[SWS\_FrTrcv\_00311]** ⌈The function FrTrcv\_CheckWakeupByTransceiver() shall call the API service

EcuM\_WakeupSourceType only in case a valid wakeup originated from the transceiver identified by FrTrcv\_TrcvIdx. Thus, shared interrupts are easily de-multiplexed: Drivers just return doing nothing if

**[SWS\_FrTrcv\_00374]** ⌈The function FrTrcv\_CheckWakeupByTransceiver() shall clear a pending

(EcuM\_SetWakeupEvent). Wake up by bus is always asynchronous to the transition to sleep and

**[SWS\_FrTrcv\_00375]** ⌈The FlexRay Transceiver Driver shall check for wake up events immediately

**[SWS\_FrTrcv\_00378]** ⌈If no wake up by bus is used this function need not be present in compiled code. See configuration parameters FRTRCV\_WAKEUP\_BY\_NODE\_USED in chapter 8.6.2 for more

**[SWS\_FrTrcv\_00379]** ⌈Calling FrTrcv\_CheckWakeupByTransceiver in an interrupt context shall be

EcuM\_SetWakeupEvent with the parameter value ECUM\_WKSOURCE\_FRTRCV\_FR of

wake up event on the transceiver identified by FrTrcv\_TrcvIdx after the last call of EcuM

standby. In worst case wake up occurs during transition to sleep. ⌋ ( )

after the API call FrTrcv\_SetTransceiverMode if supported by hardware. ⌋ ( )

supported. Hint: This has to be documented according to (SRS\_BSW\_00333).

by bus. It must be possible to support more than one bus within the ECU with this notification.

polling data consistency issues are reduced but reaction time may be too slow.

Rationale: Support wake-up by FlexRay Transceiver devices.

the API call FrTrcv\_CheckWakeupByTransceiver. ⌋ ( )

**[SWS\_FrTrcv\_00233]** ⌈Notification for Wake-up by Bus

⌋()

bus.

notification to the next layer.

the µC via e.g. a port pin.

the event. ⌋ (SRS\_Fr\_05147)

driver modules and ECU State Manager. ⌋ ( )

they did not trigger the interrupt. ⌋ ( )

details. ⌋ ( )

45 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

Hint: While the ECU is in SLEEP, the main function () is not scheduled.yet, but the wake up reason has to be identified by the FlexRay Transceiver Driver in the context of the wake up interrupt. ⌋ ( )

**[SWS\_FrTrcv\_00380]** ⌈Calling FrTrcv\_CheckWakeupByTransceiver by a polling process in sleep

**[SWS\_FrTrcv\_00312]** ⌈If development error detection of module FrTrcv is

**[SWS\_FrTrcv\_00313]** ⌈If development error detection of module FrTrcv is

**[SWS\_FrTrcv\_00229]** ⌈Configuration "Notification for Wake-up by Bus"

Efficient coupling between FlexRay Transceiver Driver and higher layer. ⌋

Wake-up by bus is always asynchronous to the internal transition to sleep.

**[SWS\_FrTrcv\_00234]** ⌈Support for Wake-up During Sleep Transition

In worst case, the wake-up occurs during the transition to sleep.

handle the wake-up immediately after requesting the standby/sleep.

<span id="page-45-0"></span>All busses with a wake-up by bus are affected. ⌋ (SRS\_Fr\_05148)

uint8 FrTrcv\_TrcvIdx, uint8 FrTrcv\_BranchIdx, uint32\* FrTrcv\_BusErrorState

enter the standby/sleep mode has finished.

Safe wake-up and sleep handling.

**8.3.8 FrTrcv\_GetTransceiverError**

*Name* FrTrcv\_GetTransceiverError

)

**[SWS\_FrTrcv\_00419]**⌈

*Service* 

*Syntax*

FrTrcv\_CheckWakeupByTransceiver shall raise development error FRTRCV\_E\_UNINIT. ⌋ ( )

The FlexRay Transceiver Driver shall support the compile time configuration of one notification to a higher layer for change notification for "wake-up by bus" events. One wake-up by bus event notification shall be supported to one higher layer.

If a transceiver device does not support "wake-up by bus", this notification is never

The FlexRay Transceiver Driver shall support situations where a wake-up by bus occurs at the same moment the transition to standby/sleep is executed by the driver.

This situation must be covered by the design and explicitly tested for each ECU. The driver shall create a wake-up notification by bus immediately after the API to

The calling/controlling component (NM or ECU state manager) must be capable to

enabled: if the parameter FrTrcv\_TrcvIdx is out of range, the function

FrTrcv\_CheckWakeupByTransceiver shall raise development error

enabled: if the FrTrcv module is not initialized, the function

mode shall be supported. ⌋ ( )

called for this bus.

(SRS\_Fr\_05136)

FRTRCV\_E\_FR\_INVALID\_TRCVIDX. ⌋ ( )

46 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

Std\_ReturnType FrTrcv\_GetTransceiverError (

This zero based index identifies the transceiver within the context of

the transceiver driver to which the API call has to be applied.

This zero based index identifies the branch of the (active star)

The transceiver driver will write the current transceiver error state information according to FrTrcv420 there, if the transceiver supports

E\_OK: will be returned if the transceiver error state has been provided E\_NOT\_OK: will be returned if the parameter FrTrcv\_TrcvIdx or Fr Trcv\_BranchIdx is out of range or the transceiver error state is not

transceiver to which the API call has to be applied.

Pointer to structure of detailed transceiver error state;

Parameter is reference to variable:

available. Output parameters remain unchanged.

The FlexRay Transceiver Driver shall provide an API that detects errors in the bus driver and

**[SWS\_FrTrcv\_00420]** ⌈The FlexRay Transceiver Driver shall support all mandatory

Availability Topology Description Bit

SWS\_FrTrcv\_00458

ground according to [5]

table, please see SWS\_FrTrcv\_00457,

Short circuit between positive bus line and

Short circuit between bus lines according to [5] 1

0

2

The FlexRay modules should provide information that only the modules can detect. ⌋

Mandatory Global error Any of the mandatory errors defined in this

All mandatory errors defined by the FlexRay EPL [5] which are supported by the Flex Ray transceiver hardware can be accessed via this API:In addition to errors on the physical layer and local to the ECU hardware, a global error flag is provided.

this information.

**[SWS\_FrTrcv\_00412]** ⌈Detect Error Information in Bus Driver

errors defined by the FlexRay EPL [5] if supported by hardware:

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(out)*

*(inout)* None

*Return value* Std\_Return-

*Available via* FrTrcv.h

notifies the application level.

Mandatory on the bus (i. e.

Mandatory on the bus (i. e.

ECU):

ECU):

external to the

external to the

(SRS\_Fr\_05212)

Type

*(in)*

*[hex]* 0x08

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Idx

FrTrcv\_ BranchIdx

FrTrcv\_Trcv

FrTrcv\_Bus ErrorState

47 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

Mandatory on the bus (i. e. Short circuit between positive bus line and 3

power supply according to [5]

power supply according to [5]

ground according to [5]

Mandatory Local error Under voltage of transceiver power supply

Mandatory Local error FlexRay transceiver is permanently enabled according to [5]

Mandatory Local error Over temperature of transceiver according to

**[SWS\_FrTrcv\_00421]** ⌈Additional transceiver errors, which are supported by

**[SWS\_FrTrcv\_00439]** ⌈When the caller provides a NULL pointer as a parameter value to the API FrTrcv\_GetTransceiverError the return value shall be E\_NOT\_OK and the development error FRTRCV\_E\_PARAM\_POINTER shall be reported to DET if

**[SWS\_FrTrcv\_00444]** ⌈The FlexRay Transceiver Driver shall identify bus faults

parameter FrTrcv\_BranchIdx in case the transceiver is not an active star device. ⌋ ( )

FrTrcv\_BusErrorState if the state of ERRN is active low for transceivers according to class A

FrTrcv\_BusErrorState if any of bit 1...9 is set for transceivers according to class B of [5]

**[SWS\_FrTrcv\_00449]** ⌈The FlexRay Transceiver Driver shall ignore the

**[SWS\_FrTrcv\_00457]** ⌈The FlexRay Transceiver Driver shall set bit 0 of

**[SWS\_FrTrcv\_00458]** ⌈The FlexRay Transceiver Driver shall set bit 0 of

**[SWS\_FrTrcv\_00459]** ⌈If development error detection of module FrTrcv is

enabled: if the FrTrcv module is not initialized, the function

[5]

hardware shall be appended to the table in SWS\_FrTrcv\_00420. ⌋ ( )

according to [5]

Short circuit between negative bus line and

Short circuit between negative bus line and

Any bus fault according to [5], which cannot be resolved according to the description of bit 1...5

external to the

external to the

external to the

external to the

development error detection is enabled. ⌋ ( )

per branch on active star transceivers. ⌋ ( )

ECU):

ECU):

ECU):

ECU):

Mandatory on the bus (i. e.

Mandatory on the bus (i. e.

Mandatory on the bus (i. e.

⌋ ( )

of [5] ⌋ ( )

⌋ ( )

48 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

FrTrcv\_GetTransceiverError shall raise development error FRTRCV\_E\_UNINIT. ⌋ ( )

AUTOSAR CP R22-11

4

5

6

7

8

9

**[SWS\_FrTrcv\_00460]** ⌈If development error detection of module FrTrcv is

**[SWS\_FrTrcv\_00461]** ⌈If development error detection of module FrTrcv is enabled: if the parameter FrTrcv\_BranchIdx is out of range [\(ECUC\\_FrTrcv\\_00357\)](#page-76-1),

The FlexRay Transceiver Driver shall disable the faulty branches of active stars

Std\_ReturnType FrTrcv\_DisableTransceiverBranch (

This zero based index identifies the transceiver within the context of

the transceiver driver to which the API call has to be applied.

This zero based index identifies the branch of the (active star)

E\_OK: will be returned if the transceiver branch has been disabled E\_NOT\_OK: will be returned if the parameter FrTrcv\_TrcvIdx or Fr Trcv\_BranchIdx is out of range. Branch state remains unchanged.

transceiver to which the API call has to be applied.

enabled: if the parameter FrTrcv\_TrcvIdx is out of range, the function

the function FrTrcv\_GetTransceiverError shall raise development error

FrTrcv\_GetTransceiverError shall raise development error

FRTRCV\_E\_FR\_INVALID\_TRCVIDX. ⌋ ( )

<span id="page-48-0"></span>FRTRCV\_E\_FR\_INVALID\_BRANCHIDX. ⌋ ( )

**8.3.9 FrTrcv\_DisableTransceiverBranch**

*Service Name* FrTrcv\_DisableTransceiverBranch

uint8 FrTrcv\_TrcvIdx, uint8 FrTrcv\_BranchIdx

**[SWS\_FrTrcv\_00442]**⌈

)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* FrTrcv.h

Type

transceiver.

*(in)*

⌋()

*[hex]* 0x0f

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Idx

FrTrcv\_ BranchIdx

FrTrcv\_Trcv

49 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

*Description* This function disables the specified branch on the addressed (active star)

**[SWS\_FrTrcv\_00462]** ⌈If development error detection of module FrTrcv is

enabled: if the FrTrcv module is not initialized, the function

FrTrcv\_DisableTransceiverBranch shall raise development error

**[SWS\_FrTrcv\_00463]** ⌈If development error detection of module FrTrcv is

**[SWS\_FrTrcv\_00464]** ⌈If development error detection of module FrTrcv is enabled: if the parameter FrTrcv\_BranchIdx is out of range [\(ECUC\\_FrTrcv\\_00357\)](#page-76-1),

the function FrTrcv\_DisableTransceiverBranch shall raise development error

The FlexRay Transceiver Driver shall enable the branches of active stars

Std\_ReturnType FrTrcv\_EnableTransceiverBranch (

This zero based index identifies the transceiver within the context of

the transceiver driver to which the API call has to be applied.

This zero based index identifies the branch of the (active star)

E\_OK: will be returned if the transceiver branch has been enabled E\_NOT\_OK: will be returned if the parameter FrTrcv\_TrcvIdx or Fr Trcv\_BranchIdx is out of range. Branch state remains unchanged.

transceiver to which the API call has to be applied.

enabled: if the parameter FrTrcv\_TrcvIdx is out of range, the function FrTrcv\_DisableTransceiverBranch shall raise development error

FRTRCV\_E\_UNINIT. ⌋ ( )

FRTRCV\_E\_FR\_INVALID\_TRCVIDX. ⌋ ( )

<span id="page-49-0"></span>FRTRCV\_E\_FR\_INVALID\_BRANCHIDX. ⌋ ( )

**8.3.10 FrTrcv\_EnableTransceiverBranch**

synchronously to the FlexRay bus schedule

*Service Name* FrTrcv\_EnableTransceiverBranch

FrTrcv\_Trcv

uint8 FrTrcv\_TrcvIdx, uint8 FrTrcv\_BranchIdx

**[SWS\_FrTrcv\_00443]**⌈

)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* FrTrcv.h

Type

transceiver.

*(in)*

*[hex]* 0x10

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Idx

FrTrcv\_ BranchIdx

50 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

*Description* This function enables the specified branch on the addressed (active star)

⌋()

FRTRCV\_E\_UNINIT. ⌋ ( )

FRTRCV\_E\_FR\_INVALID\_TRCVIDX. ⌋ ( )

<span id="page-50-0"></span>FRTRCV\_E\_FR\_INVALID\_BRANCHIDX. ⌋ ( )

*Service Name* FrTrcv\_MainFunction

**8.4 Scheduled functions**

**8.4.1 FrTrcv\_MainFunction**

*Service ID [hex]* 0x0d

*Available via* SchM\_FrTrcv.h

*Description* --

**[SWS\_FrTrcv\_00330]**⌈

(SRS\_BSW\_00172)

(SRS\_BSW\_00373)

*Syntax*

51 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**[SWS\_FrTrcv\_00465]** ⌈If development error detection of module FrTrcv is

**[SWS\_FrTrcv\_00466]** ⌈If development error detection of module FrTrcv is

**[SWS\_FrTrcv\_00467]** ⌈If development error detection of module FrTrcv is enabled: if the parameter FrTrcv\_BranchIdx is out of range [\(ECUC\\_FrTrcv\\_00357\)](#page-76-1),

the function FrTrcv\_EnableTransceiverBranch shall raise development error

<span id="page-50-1"></span>This section lists functions that are directly called by Basic Software Scheduler.

void

)

void FrTrcv\_MainFunction (

⌋() **[SWS\_FrTrcv\_00020]** ⌈Compatibility and documentation of scheduling strategy: The FlexRay bus transceiver driver may have cyclic jobs like polling for wake up events (if configured). The period of the main function is defined by configuration. ⌋

**[SWS\_FrTrcv\_00072]** ⌈Main processing function naming convention: The main function of the FlexRay transceiver driver shall be named FrTrcv\_MainFunction. ⌋

enabled: if the parameter FrTrcv\_TrcvIdx is out of range, the function FrTrcv\_EnableTransceiverBranch shall raise development error

enabled: if the FrTrcv module is not initialized, the function FrTrcv\_EnableTransceiverBranch shall raise development error

**[SWS\_FrTrcv\_00126]** ⌈Execution order dependencies of main processing functions: The main processing function of the FlexRay transceiver driver shall be

synchronous to the FlexRay bus schedule as well as asynchronous to the FlexRay

**[SWS\_FrTrcv\_00340]** ⌈The function FrTrcv\_MainFunction shall scan all busses

**[SWS\_FrTrcv\_00122]** ⌈The function FrTrcv\_MainFunction shall be implemented in such a way that it can run inside a basic task (scheduled by the AUTOSAR RTE).

FRTRCV\_MAIN\_FUNCTION\_CYCLE\_TIME. See ECUC\_FrTrcv\_00343 for more

FrTrcv\_MainFunction (multiplicity of FrTrcvMainFunctionCycleTime is 0) this function

The BSW module description template shall provide means to model the following

FrTrcv\_GetTransceiverError () periodically to detect error information in BD if

Note: The FlexRay modules should provide information that only the modules can

Applications could take actions to recover the failure cause like resetting the modules

is not executed by the Basic Software Scheduler and need not be present in

independent of the FlexRay bus schedule i. e. it may be scheduled either

in STANDBY and SLEEP for wake up events and store them internally. ⌋ ( )

**[SWS\_FrTrcv\_00372]** ⌈The Basic Software Scheduler shall execute

FrTrcv\_MainFunction with a period configured by the parameter

**[SWS\_FrTrcv\_00373]** ⌈If no cycle time is configured for the

compiled code. See ECUC\_FrTrcv\_00343 for more details. ⌋ ( )

Cyclic timings (fixed and selectable during runtime)

**[SWS\_FrTrcv\_00436]** ⌈The FrTrcv\_MainFunction shall call

This is a list of functions provided for lower layer modules.

FrTrcvErrorCheckDuringCommunication is enabled.⌋ (SRS\_Fr\_05203)

trigger conditions of schedulable objects:

<span id="page-51-0"></span>when they receive this error information.

**8.5 Call-back notifications**

Sporadic events

⌋ (SRS\_BSW\_00425)

(There are none).

detect.

**[SWS\_FrTrcv\_00123]** ⌈Trigger conditions for schedulable objects

bus schedule. ⌋ (SRS\_BSW\_00428)

⌋ (SRS\_BSW\_00424)

details. ⌋ ( )

52 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

E.g. the SPI driver might provide a call back whenever an transfer is finished.

53 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

<span id="page-52-0"></span>**8.6 Expected Interfaces**

In this chapter all interfaces required from other modules are listed.

Det\_ReportError

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«configurable»

«optional»

«optional»

«optional»

«optional»

«mandatory»

Dem\_SetEventStatus

Spi\_WriteIB

Spi\_GetStatus

Spi\_SyncTransmit

Dio\_ReadChannel

Dio\_ReadPort

Dio\_WriteChannelGroup

Dio\_ReadChannelGroup

EcuM\_SetWakeupEvent

Icu\_EnableNotification

Icu\_DisableNotification

Tm\_BusyWait1us16bit

<FrTrcvEnableInterruptCallout>

Det\_ReportRuntimeError

Dio\_WriteChannel

Dio\_WritePort

Spi\_ReadIB

Spi\_SetupEB

«module» FrTrcv

FrTrcv\_DisableTransceiverBranch

FrTrcv\_GetTransceiverError

FrTrcv\_ClearTransceiverWakeup

FrTrcv\_EnableTransceiverBranch

FrTrcv\_GetTransceiverMode

FrTrcv\_GetTransceiverWUReason

FrTrcv\_GetVersionInfo

FrTrcv\_Init

FrTrcv\_MainFunction

FrTrcv\_SetTransceiverMode

FrTrcv\_Types

FrTrcv\_CheckWakeupByTransceiver

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

54 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

55 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

ChannelGroup Dio.h Service to set a subset of the adjoining bits of a port to a specified level.

This chapter defines all interfaces that are required to fulfill the core functionality of

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then this callout shall be called.

This chapter defines all external interfaces which are required to fulfill an optional

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEventReportingType} ==

*File Description*

The FlexRay Transceiver Driver uses these optional Interfaces:

STANDARD\_REPORTING)

ChannelGroup Dio.h This Service reads a subset of the adjoining bits of a port.

*File Description*

Error Det.h Service to report development errors.

Channel Dio.h Returns the value of the specified DIO channel.

Dio\_ReadPort Dio.h Returns the level of all channels of that port.

Channel Dio.h Service to set a level of a channel.

Dio\_WritePort Dio.h Service to set a value of the port.

EcuM\_Set- EcuM.h Sets the wakeup event.

<span id="page-54-0"></span>**8.7 Mandatory Interfaces**

[SWS\_FrTrcv\_00493]⌈ **[]**⌈

*API Function Header* 

**8.8 Optional Interfaces**

functionality of the module.

**[SWS\_FrTrcv\_00334]**⌈

*API Function Header* 

EventStatus Dem.h

Dem\_Set-

Det\_Report-

Dio\_Read-

Dio\_Read-

Dio\_Write-

Dio\_Write-

the module.

Det\_Report-

<span id="page-54-1"></span>⌋()⌋()

WakeupEvent

Icu\_Disable-

Icu\_Enable-

Spi\_Sync-

Tm\_Busy-

Transceiver hardware

⌋()

Notification Icu.h This function disables the notification of a channel.

Transmit Spi.h Service to transmit data on the SPI bus

time.

specified by parameter.

Configuration of the container FrTrcvChannelDemEventParameterRefs

enables the FlexRay Transceiver Driver to use the API of the DIO module.

ATTENTION: Either SPI or DIO must be supported depending on FlexRay

Configuration of the container FlexRayTransceiverSPISequences FrTrcv427 enables the FlexRay Transceiver Driver to use the API of the SPI module.

Notification Icu.h This function enables the notification on the given channel.

Spi\_GetStatus Spi.h Service returns the SPI Handler/Driver software module status.

Spi\_ReadIB Spi.h Service for reading synchronously one or more data from an IB SPI

Spi\_SetupEB Spi.h Service to setup the buffers and the length of data for the EB SPI Handler/Driver Channel specified.

Handler/Driver Channel specified by parameter.

Spi\_WriteIB Spi.h Service for writing one or more data to an IB SPI Handler/Driver Channel

Wait1us16bit Tm.h Performs busy waiting by polling with a guaranteed minimum waiting

[ECUC\\_FrTrcv\\_00450](#page-75-1) enables extended production error report to the DEM module.

Configuration of the container FlexRayTransceiverDioAccess ECUC\_FrTrcv\_00145

56 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

EcucParamConfContainerDef

+parameter

DioPort: EcucParamConfContainerDef

DioChannel: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

+subContainer

upperMultiplicity = \* lowerMultiplicity = 1

upperMultiplicity = \* lowerMultiplicity = 0

+destination

+destination

+destination

+destination

SpiSequence: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FrTrcvSpiSequence: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> FrTrcvDioAccess: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-56-0"></span>**8.9 Configurable interfaces**

interfaces is not fixed because they are configurable.

**[SWS\_FrTrcv\_00475]** ⌈If the optional configuration parameter

shall be called instead of Dem\_SetEventStatus with the same

 The API to enable branches SWS\_FrTrcv\_00443 The API to disable branches SWS\_FrTrcv\_00442

+subContainer

signature. ⌋ ( )

Dem\_SetEventStatus()

configurable at pre--compile--time (on/off).

additional APIs shall be available:

FrTrcvDioChannelAccess: EcucParamConfContainerDef lowerMultiplicity = 1

FrTrcvSpiSequenceName: EcucReferenceDef requiresSymbolicNameValue = true

+reference

+parameter

+reference

FrTrcvHardwareInterfaceName: EcucStringParamDef

FrTrcvDioSymNameRef: EcucChoiceReferenceDef

upperMultiplicity = \* DioChannelGroup:

**[SWS\_FrTrcv\_00061]** ⌈If FRTRCV\_DEV\_ERROR\_DETECT is configured, the FlexRay Transceiver Driver uses the API of the DET module. ⌋ (SRS\_BSW\_00350)

In this chapter all interfaces are listed where the target function could be configured.

Transceiver Driver configuration, the function defined by this configuration parameter

E.g. FrTrcv\_ReportErrorStatus() could be configured and would be called instead of

The target function is usually a call-back function. The names of these kind of

FrTrcvDemReportErrorStatusConfiguration is provided in the global FlexRay

**[SWS\_FrTrcv\_00019]** ⌈Configurability of optional functionality. Optional functionality of a Basic--SW component that is not required in the ECU shall be

If branches of active stars using [ECUC\\_FrTrcv\\_00357](#page-76-1) are configured, these

57 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

The API to detect errors of branches SWS\_FrTrcv\_00419⌋ (SRS\_BSW\_00171)

AUTOSAR CP R22-11

SpiSequenceId: EcucIntegerParamDef symbolicNameValue = true max = 255

«mod... Icu

set/reset HW ports()

set/reset HW ports()

set/reset HW ports()

set/reset HW ports()

«module» Dio

«module» FrTrcv

Dio\_WriteChannel(Dio\_ChannelType,

Dio\_WriteChannel(Dio\_ChannelType,

FrTrcv\_SetTransceiverMode(Std\_ReturnType, uint8,

Dio\_WriteChannel()

Dio\_WriteChannel()

ATTENTION: These sequence charts are application examples only. They focus on interaction between the FlexRay transceiver driver (FrTrcv), FlexRay Interface (FrIf) and BSW module Dio. For details see [7] and [14]. Depending on FlexRay transceiver hardware one or more calls to Dio\_WriteChannels may be necessary.

For details on FlexRay Transceiver wakeup please refer to chapter 9 of [13].

Dio\_WriteChannel(Dio\_ChannelType,

Dio\_WriteChannel()

Dio\_WriteChannel()

Dio\_WriteChannel(Dio\_ChannelType,

FrTrcv\_SetTransceiverMode(Std\_ReturnType, uint8,

Dio\_LevelType)

FrTrcv\_SetTransceiverMode()

FrTrcv\_SetTransceiverMode()

Dio\_LevelType)

FrTrcv\_TrcvModeType)

Dio\_LevelType)

Dio\_LevelType)

FrTrcv\_TrcvModeType)

<span id="page-57-0"></span>**9 Sequence diagrams**

«module» FrIf

«module» EcuM

opt SLEEP optional

Status: proposed Comments:

58 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

AUTOSAR CP R22-11

«Peripheral» FlexRay Transceiver Hardware

> Comment: FlexRay transceiver hardware is now in STANDBY mode.

Comment: FlexRay transceiver hardware is now in SLEEP mode.

<span id="page-58-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

fundamentals.

*SWS\_BSWGeneral.*

FrTrcv.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter 10.1 describes

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

<span id="page-58-1"></span>Chapter 10.3 specifies published information of the module FrTrcv.

59 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

60 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

<span id="page-59-0"></span>**10.2Containers and configuration parameters**

**10.2.1 General configuration requirements**

data and code if any. ⌋ (SRS\_BSW\_00159)

information is part of files FrTrcv.h.

(SRS\_BSW\_00170)

(SRS\_BSW\_00334)

(SRS\_Fr\_05131)

implementation. ⌋()

<span id="page-59-1"></span>meanings of the parameters describe Chapters [7](#page-20-0) and Chapter 8.

The following chapters summarize all configuration parameters. The detailed

All following configuration is provided by a configuration tool. Configuration

**[SWS\_FrTrcv\_00010]** ⌈A configuration tool is used to generate the configuration

**[SWS\_FrTrcv\_00018]** ⌈Data for reconfiguration of AUTOSAR SW-Components⌋

contains the meta data which is required for the SW configuration and integration process. ⌋

**[SWS\_FrTrcv\_00047]** ⌈All Basic Software Modules shall provide an XML file that

**[SWS\_FrTrcv\_00016]** ⌈The configuration tool has to check the validity of the provided input data and the usability in the project context. ⌋ (SRS\_BSW\_00167)

The configuration of the transceiver is assembled in a container⌋ (SRS\_BSW\_00389)

**[SWS\_FrTrcv\_00497]** ⌈ The Flexray Transceiver Driver module shall reject

configurations with partition mappings which are not supported by the

**[SWS\_FrTrcv\_00225]** ⌈Configuration Data for FlexRay Transceiver⌋

**[SWS\_FrTrcv\_00088]** ⌈Containers shall have names.

+destination

+destination

FrTrcvAccess: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+reference

+reference

**Description** Configuration of the FrTrcv (FlexRay Transceiver driver) module.

+subContainer

FRTRCV\_E\_FR\_ERRN\_TRCV: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

FRTRCV\_E\_FR\_BUSERROR\_TRCV: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

Container gives FlexRay transceiver driver information about a single FlexRay transceiver channel. Any FlexRay transceiver driver has such

FrTrcv: EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

+container

+container

<span id="page-60-0"></span>**10.2.2 FrTrcv**

**Included Containers**

Channel 1..\*

**Container** 

FrTrcv-

FrTrcv-

FrTrcvGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTrcvChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FrTrcvChannelDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

**SWS Item** [ECUC\_FrTrcv\_00459]

**Supported Config Variants** VARIANT-PRE-COMPILE

**Name Multiplicity Scope / Dependency**

**Module Name** FrTrcv

**Post-Build Variant Support** false

61 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

FlexRay transceiver channels.

General <sup>1</sup> Container gives FlexRay transceiver driver basic information.

AUTOSAR CP R22-11

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

symbolicNameValue = true

+parameter

DemEventId: EcucIntegerParamDef max = 65535 min = 1

<span id="page-61-0"></span>**10.2.3 FrTrcvGeneral**

**Parent Container** FrTrcv

**Configuration Parameters**

**SWS Item** [ECUC\_FrTrcv\_00055]

**SWS Item** [ECUC\_FrTrcv\_00455]

**Type** EcucFunctionNameDef

**Parent Container** FrTrcvGeneral

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_FrTrcv\_00341]

**Parameter Name** FrTrcvDevErrorDetect

**Parent Container** FrTrcvGeneral

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description**

**Description** Container gives FlexRay transceiver driver basic information.

**Parameter Name** FrTrcvDemReportErrorStatusConfiguration

**Description** Name of a C function which substitutes Dem\_SetEventStatus.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Switches the development error detection and notification on or off.

true: detection and notification is enabled.

false: detection and notification is disabled.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Container Name** FrTrcvGeneral

62 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** FrTrcvGeneral

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** FrTrcvGeneral

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**SWS Item** [ECUC\_FrTrcv\_00446]

**Parameter Name** FrTrcvErrorCheckInInit

**Type** EcucBooleanParamDef

**SWS Item** [ECUC\_FrTrcv\_00447]

**Type** EcucBooleanParamDef

**Parameter Name** FrTrcvErrorCheckDuringCommunication

communication.

**Description** Enable a functionality to check transceiver's state during

**Value Configuration Class**

**Type** EcucBooleanParamDef

63 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**Description** Enable a functionality to check transceiver's state while initialization

process of FrTrcv.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Specifies the InstanceId of this module instance. If only one instance is

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

Cyclic call time for function FrTrcvMainFunction in seconds. A multiplicity of 0 indicates no calls for this function. In this case function need not be present in

present it shall have the Id 0.

**Value Configuration** 

**Scope / Dependency** scope: local

**Parameter Name** FrTrcvIndex

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**Parent Container** FrTrcvGeneral

**Type** EcucFloatParamDef

**SWS Item** [ECUC\_FrTrcv\_00343]

**Parameter Name** FrTrcvMainFunctionCycleTime

compiled code.

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Range** ]0 .. INF[

**Range** 0 .. 255

**Parent Container** FrTrcvGeneral

**SWS Item** [ECUC\_FrTrcv\_00268]

**Type** EcucIntegerParamDef

**Class**

64 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**Value Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Specifies the number of retry count when error occurs while initialization

**Link time** --

**Post-build time** --

**Description** Type of the Time Service Predefined Timer.

**Pre-compile time** X All Variants

None None

**Link time** --

Timer\_1us16bit 16 bit 1us timer

**Pre-compile time** X All Variants

**Configuration** 

**Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Range**

**Range** 0 .. 255

**SWS Item** [ECUC\_FrTrcv\_00445]

**Parameter Name** FrTrcvRetryCountInInit

**Type** EcucIntegerParamDef

process of FrTrcv.

**SWS Item** [ECUC\_FrTrcv\_00457]

**Type** EcucEnumerationParamDef

**Parameter Name** FrTrcvTimerType

**Parent Container** FrTrcvGeneral

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Parent Container** FrTrcvGeneral

**Class**

**Scope /** 

65 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Switches version information API on and off. If switched off, function need

**Link time** --

**Post-build time** --

**Description** Wait time for transceiver state changes in seconds.

**Pre-compile time** X All Variants

not be present in compiled code.

**Pre-compile time** X All Variants

**Value Configuration Class**

**Multiplicity** 1

**Default value** false

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_FrTrcv\_00458]

**Parameter Name** FrTrcvWaitTime

**Parent Container** FrTrcvGeneral

**Type** EcucFloatParamDef

**Range** [0 .. 2.55E-4]

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_FrTrcv\_00342]

**Parameter Name** FrTrcvVersionInfoApi

**Type** EcucBooleanParamDef

**Parent Container** FrTrcvGeneral

66 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Informs whether wake up is supported by polling or whether it is not supported. In case no wake up is supported by FlexRay transceiver hardware setting has to be always NO. Only in case wake up is supported by polling main function FlexRay Trcv\_main has to be present in source code. In case of support for wake up either by polling wake up ability may be switched on or off for each channel of one Flex

Ray transceiver channel independently by FrTrcvWakeupByBusUsed.

FRTRCV\_WAKEUP\_BY\_POLLING Wake up by polling

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

dependency: FrTrcvWakeupByBusUsed

FRTRCV\_WAKEUP\_NOT\_SUPPORTED Wake up is not supported

Maps the Flexray transceiver driver to zero or multiple ECUC partitions to make the modules API available in this partition. The Flexray transceiver driver

will operate as an independent instance in each of the partitions.

**Pre-compile time** X All Variants

**Value Configuration Class**

**Parameter** 

**Description**

**Range**

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Multiplicity** 0..\*

**Post-Build** 

**Configuration** 

**Multiplicity** 1

**Variant Value** false

**Parent** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_FrTrcv\_00352]

**Name** FrTrcvWakeUpSupport

**Type** EcucEnumerationParamDef

scope: local

**SWS Item** [ECUC\_FrTrcv\_00472]

**Parameter Name** FrTrcvEcucPartitionRef

**Type** Reference to EcucPartition

**Parent Container** FrTrcvGeneral

**Container** FrTrcvGeneral

67 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

[SWS\_FrTrcv\_00494] ⌈The module will operate as an independent instance in each

of the partitions, means the called API will only target the partition it is called in. ⌋()

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: ECU

**No Included Containers**

68 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

+literal

+literal

FrTrcvGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

69 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

FrTrcvDevErrorDetect: EcucBooleanParamDef defaultValue = false

FrTrcvIndex: EcucIntegerParamDef

max = 255

FrTrcvVersionInfoApi: EcucBooleanParamDef defaultValue = false

FrTrcvWakeUpSupport: EcucEnumerationParamDef

FrTrcvRetryCountInInit: EcucIntegerParamDef

FrTrcvErrorCheckInInit: EcucBooleanParamDef

FrTrcvErrorCheckDuringCommunication: EcucBooleanParamDef

FrTrcvMainFunctionCycleTime: EcucFloatParamDef

FrTrcvDemReportErrorStatusConfiguration: EcucFunctionNameDef

lowerMultiplicity = 0 upperMultiplicity = 1

FrTrcvTimerType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> FrTrcvWaitTime: EcucFloatParamDef

FrTrcvEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 0.000255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

max = 255

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R22-11

FRTRCV\_WAKEUP\_BY\_POLLING: EcucEnumerationLiteralDef

FRTRCV\_WAKEUP\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

None: EcucEnumerationLiteralDef

Timer\_1us16bit: EcucEnumerationLiteralDef

+literal

+literal

+destination

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Container gives FlexRay transceiver driver information about a single FlexRay transceiver channel. Any FlexRay transceiver driver has such FlexRay transceiver

<span id="page-69-0"></span>**10.2.4 FrTrcvChannel**

**Name** FrTrcvChannel

**Container** FrTrcv

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** true

**Post-Build Variant Value** false

**SWS Item** [ECUC\_FrTrcv\_00355]

**Type** EcucBooleanParamDef

**Parameter Name** FrTrcvChannelUsed

**Parent Container** FrTrcvChannel

**Range** 0 .. 255

**Container** 

**Description**

**Parent** 

**SWS Item** [ECUC\_FrTrcv\_00091]

channels.

**SWS Item** [ECUC\_FrTrcv\_00349]

**Description** Unique identifier of the FlexRay Transceiver Channel.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Parameter Name** FrTrcvChannelId

**Parent Container** FrTrcvChannel

70 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**Description** Shall the related FlexRay transceiver channel be used?

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

FRTRCV\_TRCVMODE\_SLEEP Sleep operation mode

**Pre-compile time** X All Variants

FRTRCV\_TRCVMODE\_STANDBY Standby operation mode

**Link time** --

**Post-build time** --

ImplementationType: FrTrcv\_TrcvModeType

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

71 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** FrTrcvChannel

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrTrcvInitState

**Parent Container** FrTrcvChannel

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range**

**SWS Item** [ECUC\_FrTrcv\_00347]

**Type** EcucEnumerationParamDef

**Description** State of FlexRay transceiver after power on.

**Value Configuration Class**

**SWS Item** [ECUC\_FrTrcv\_00346]

**Type** EcucBooleanParamDef

**Parameter Name** FrTrcvControlsPowerSupply

**Description** Is ECU power supply controlled by this transceiver?

Max baudrate for transceiver hardware type. Only used for validation purposes.

HARDWARE\_NAME and internal information about ability of this hardware typel.

Value shall be configured by configuration tool based on FRTRCV\_

FR\_10M 10.0 MBaud

FR\_2M5 2.5 MBaud

FR\_5M0 5.0 MBaud

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

Is wake up by node supported? If FlexRay transceiver hardware does not support wake up by node value is always FALSE. If FlexRay transceiver hardware supports wake up by node value is TRUE or FALSE depending

**SWS Item** [ECUC\_FrTrcv\_00348]

**Type** EcucEnumerationParamDef

**Parameter Name** FrTrcvMaxBaudrate

**Parent Container** FrTrcvChannel

**Description**

**Range**

**Value** 

**Class**

**Scope /** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Scope /** scope: local

**Post-Build** 

**Configuration** 

**Multiplicity** 1

**Variant Value** false

**Dependency** scope: local

**Parent Container** FrTrcvChannel

**SWS Item** [ECUC\_FrTrcv\_00350]

**Type** EcucBooleanParamDef

**Parameter Name** FrTrcvWakeupByBusUsed

whether it is used or not.

72 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

Maps one single Flexray transceiver channel to zero or one ECUC partitions. The ECUC partition referenced is a subset of the ECUC partitions where the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Dependency** dependency: FRTRCV\_WAKEUP\_POLLING

Flexray transceiver driver is mapped to.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_FrTrcv\_00473]

**Parent Container** FrTrcvChannel

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: ECU

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant Value** false

**Post-Build Variant** 

**Class**

**Multiplicity Configuration** 

**SWS Item** [ECUC\_FrTrcv\_00384]

**Parameter Name** FrTrcvIcuChannelRef

**Parent Container** FrTrcvChannel

**Description**

**Parameter Name** FrTrcvChannelEcucPartitionRef

**Type** Reference to EcucPartition

73 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**Link time** --

**Pre-compile time** X All Variants

**Description** Reference to the IcuChannel to enable/disable the interrupts for

wakeups.

**Type** Symbolic name reference to IcuChannel

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

Reference to a wakeup source in the EcuM configuration. If FrTrcvWakeUp Support is configured as FRTRCV\_WAKEUP\_NOT\_SUPPORTED the FrTrcv

Implementation Type: reference to EcuM\_WakeupSourceType

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

dependency: FrTrcvWakeUpSupport

scope: ECU

**Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_FrTrcv\_00269]

**Parent Container** FrTrcvChannel

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Container** 

FrTrcvBranch-

FrTrcvChannel-DemEvent-

**Configuration** 

**Included Containers**

FrTrcvAccess 1 --

**Description**

**Parameter Name** FrTrcvWakeupSourceRef

WakeupSourceRef is not needed.

**Type** Symbolic name reference to EcuMWakeupSource

74 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

IdContainer 1..\* Only one SymbolicNameValue can be defined per container.

Therefore this container is necessary.

0..1 Container for the references to DemEventParameter elements which

shall be invoked using the API Dem\_SetEventStatus in case the

referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be

> FRTRCV\_TRCVMODE\_SLEEP: EcucEnumerationLiteralDef

EcuMWakeupSource: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 32

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IcuChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination +parameter

FrTrcvBranchId: EcucIntegerParamDef symbolicNameValue = true max = 255

FR\_2M5: EcucEnumerationLiteralDef

+literal

+literal

FR\_5M0: EcucEnumerationLiteralDef

FR\_10M: EcucEnumerationLiteralDef

FRTRCV\_TRCVMODE\_STANDBY: EcucEnumerationLiteralDef

ParameterRefs corresponding error occurs. The EventId is taken from the

FrTrcvChannelId: EcucIntegerParamDef symbolicNameValue = true max = 255

+parameter

+parameter

defaultValue = true

FrTrcvWakeupByBusUsed: EcucBooleanParamDef

FrTrcvControlsPowerSupply: EcucBooleanParamDef defaultValue = false FrTrcvMaxBaudrate: EcucEnumerationParamDef

FrTrcvWakeupSourceRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference +destination

FrTrcvChannelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTrcvIcuChannelRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+subContainer

+subContainer

+parameter

+parameter

+parameter

+parameter

FrTrcvAccess: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

FrTrcvBranchIdContainer: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FrTrcvInitState: EcucEnumerationParamDef

FrTrcvChannelUsed: EcucBooleanParamDef

*A*

+literal

+literal

+literal

+parameter

FrTrcvChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

extended by vendor-specific error references.

75 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

+destination

AUTOSAR CP R22-11

EcuMWakeupSourceId: EcucIntegerParamDef min = 5 max = 31 symbolicNameValue = true

+parameter

IcuChannelId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Description** Reference to configured DEM event to report "Error Status of Class B (SPI)

transceiver bus errors where TrcvIdx is the transceiver index"

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

scope: ECU dependency: Dem

**Parameter Name** FRTRCV\_E\_FR\_ERRN\_TRCV

**Parent Container** FrTrcvChannelDemEventParameterRefs

**SWS Item** [ECUC\_FrTrcv\_00452]

<span id="page-75-0"></span>**10.2.5 FrTrcvChannelDemEventParameterRefs**

vendor-specific error references.

**Parameter Name** FRTRCV\_E\_FR\_BUSERROR\_TRCV

**Parent Container** FrTrcvChannelDemEventParameterRefs

**Type** Symbolic name reference to DemEventParameter

**SWS Item** [ECUC\_FrTrcv\_00453]

**Name** FrTrcvChannelDemEventParameterRefs

<span id="page-75-1"></span>**SWS Item** [ECUC\_FrTrcv\_00450]

**Container** FrTrcvChannel

**Configuration Parameters**

**Multiplicity** 0..1

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**Scope / Dependency**

**Container** 

**Description**

**Parent** 

76 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**Description** Reference to configured DEM event to report "Error Status of Class A

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

dependency: Dem

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

(GPIO) transceiver"

**Type** Symbolic name reference to DemEventParameter

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-76-0"></span>**10.2.6 FrTrcvBranchIdContainer**

<span id="page-76-1"></span>**SWS Item** [ECUC\_FrTrcv\_00357]

**Name** FrTrcvBranchIdContainer

container is necessary.

**SWS Item** [ECUC\_FrTrcv\_00356]

**Parent Container** FrTrcvBranchIdContainer

**Parameter Name** FrTrcvBranchId

**Container** FrTrcvChannel

**Configuration Parameters**

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**No Included Containers**

**Multiplicity** 

**Class**

**Container** 

**Parent** 

77 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

**Description** Unique branch id. It is used by CDDs and internally.

**Description** Only one SymbolicNameValue can be defined per container. Therefore this

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_FrTrcv\_00454]

no instance of this container.

**Choice Container Name** FrTrcvAccess

**Parent Container** FrTrcvChannel

container.

changes.

**Description** --

**Name Multiplicity Scope / Dependency**

**Pre-compile time** X All Variants

Container gives FR transceiver driver information about accessing ports and port pins. If a FR transceiver hardware has no Dio interface, there is

Container gives FlexRay transceiver driver information about one SPI sequence. One SPI sequence used by FlexRay transceiver driver is in exclusive use for it. No other driver is allowed to access this sequence. FlexRay transceiver driver may use one sequence to access n FlexRay transceiver hardwares chips of the same type or n sequences are used to access one single FlexRay transceiver hardware chip. If a FlexRay transceiver hardware has no SPI interface, there is no instance of this

Note: as ChannelIDs and JobIDs are hardlinked to the SequenceID through the SPI configuration, if the SPI configuration is modified (in particular the ChannelIDs associated to the SPI sequence FrTrcvSpi Sequence refers to), FrTrcv must be compiled again to reflect the latest

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**No Included Containers**

**Container Choices**

**Container** 

FrTrcvDio-Access 0..1

FrTrcvSpi-Sequence 0..1

<span id="page-77-0"></span>**10.2.7 FrTrcvAccess**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Range** 0 .. 255

78 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

Container gives FR transceiver driver information about accessing ports and port pins. If a FR transceiver hardware has no Dio interface, there is no instance of this

names and Dio port access information is given.

ChannelAccess 1..\* In this Container the relation between FR transceiver hardware pin

**Description** In this Container the relation between FR transceiver hardware pin names and Dio

79 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

FR transceiver hardware interface name. It is typically the name of a pin. From a

Dio point of view it is either a port, a single channel or a channel group. Depending on this fact either FRTRCV\_DIO\_PORT\_SYMBOLIC\_NAME or FRTRCV\_DIO\_CHANNEL\_SYMBOLIC\_NAME or FRTRCV\_DIO\_CHANNEL\_

<span id="page-78-0"></span>**10.2.8 FrTrcvDioAccess**

**Name** FrTrcvDioAccess

**Container** FrTrcvAccess

**Configuration Parameters**

**Included Containers**

**Container** 

**Description**

FrTrcvDio-

**Container** 

**Parameter** 

**Description**

**Parent** 

**Parent** 

**Parent** 

**SWS Item** [ECUC\_FrTrcv\_00145]

container.

**Container Name Multiplicity Scope / Dependency**

<span id="page-78-1"></span>**10.2.9 FrTrcvDioChannelAccess**

**SWS Item** [ECUC\_FrTrcv\_00471]

**Name** FrTrcvDioChannelAccess

**SWS Item** [ECUC\_FrTrcv\_00150]

**Container** FrTrcvDioChannelAccess

**Name** FrTrcvHardwareInterfaceName

port access information is given.

**Container** FrTrcvDioAccess

**Configuration Parameters**

GROUP\_SYMBOLIC\_NAME shall reference a Dio configuration. The FR transceiver driver implementation description shall list up this name for the

**Pre-compile time** X All Variants

Choice Reference to a DIO Port, DIO Channel or DIO Channel Group. This reference replaces the FRTRCV\_DIO\_PORT\_SYM\_NAME, FRTRCV\_DIO\_ CHANNEL\_SYM\_NAME and FRTRCV\_DIO\_GROUP\_SYM\_NAME references

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Type** Choice reference to [ DioChannel, DioChannelGroup, DioPort ]

**Link time** --

**Post-build time** --

appropriate FR transceiver hardware.

**Multiplicity** 1

**Default value** --

**Expression** --

**Variant Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_FrTrcv\_00149]

**Parameter Name** FrTrcvDioSymNameRef

**Container** FrTrcvDioChannelAccess

in the Fr Trcv SWS.

**Regular** 

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Parent** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Variant Value** false

**Dependency** scope: local

**No Included Containers**

**Type** EcucStringParamDef

80 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

Container gives FlexRay transceiver driver information about one SPI sequence. One SPI sequence used by FlexRay transceiver driver is in exclusive use for it. No other driver is allowed to access this sequence. FlexRay transceiver driver may use one sequence to access n FlexRay transceiver hardwares chips of the same type or n sequences are used to access one single FlexRay transceiver hardware chip. If a FlexRay transceiver hardware has no SPI interface, there is no instance of this

Note: as ChannelIDs and JobIDs are hardlinked to the SequenceID through the SPI configuration, if the SPI configuration is modified (in particular the ChannelIDs associated to the SPI sequence FrTrcvSpiSequence refers to), FrTrcv must be

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

dependency: SpiSequence

<span id="page-80-0"></span>**10.2.10 FrTrcvSpiSequence**

**SWS Item** [ECUC\_FrTrcv\_00144]

container.

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

compiled again to reflect the latest changes.

**Description** Reference to a Spi sequence configuration container.

**Type** Symbolic name reference to SpiSequence

**SWS Item** [ECUC\_FrTrcv\_00151]

**Parent Container** FrTrcvSpiSequence

**Parameter Name** FrTrcvSpiSequenceName

**Name** FrTrcvSpiSequence

**Container** FrTrcvAccess

**Configuration Parameters**

**Container** 

**Description**

**Parent** 

81 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

+parameter

+reference

FrTrcvDioChannelAccess: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+reference

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

FrTrcvSpiSequenceName: EcucReferenceDef requiresSymbolicNameValue = true

FrTrcvDioAccess: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

+choice

<span id="page-81-0"></span>**10.3Published Information**

FrTrcvSpiSequence: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTrcvAccess: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

82 of 82 Document ID 74: AUTOSAR\_SWS\_FlexRayTransceiverDriver

AUTOSAR CP R22-11

FrTrcvHardwareInterfaceName: EcucStringParamDef

FrTrcvDioSymNameRef: EcucChoiceReferenceDef