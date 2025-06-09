Added support for CanXL

CanTrcv\_Init Editorial changes

ing is added.

encies corrected.

tion functionality.

nal to published

un-initialized state.

the APIs

Faults.

Updated state machine behavior for

 Modeling of Development Errors, Runtime Errors, and Transient

SOME/IP transformation props miss-

 Clean up of APIs with return type void, that specify a return value. CanTrcv Operation Mode Inconsist-

 Sequence diagram De-Initialization (SPI Synchronous) and De-

Initialization (SPI Asynchronous)

Minor correction in CanTrcv initializa-

Changed Document Status from Fi-

Removed DET reporting behavior for

CanTrcv\_MainFunctionDiagnostics and CanTrcv\_MainFunction during

split into different pages.

1 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**Document Change History**

**Document Title** Specification of CAN Trans-

ceiver Driver

**Date Release Changed by Change Description**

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

**Document Identification No** 71

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

CanTrcv\_DeInit API added in state

Editorial changes 'Runtime errors'

CanTrcvGetVersionInfo renamed to

Updated Configuration class for con-

Minor corrections in the MainFunc-

Revised the configuration of CAN

Minor corrections in wait state func-

Clarification regarding the wakeup

Revised configuration for SPI inter-

Removed 'Timing' row from sched-

Removed chapter(s) on change doc-

 Added support for Partial Networking Implemented Production error con-

Updated Baud rate configuration pa-

 Added support to detect that poweron was caused by CAN communica-

Reentrancy attribute is corrected for

 Corrections in few requirements Optional Interfaces Table is correct-

Revised naming convention for

uled functions API table.

 Updated sequence diagrams Reworked according to the new

SWS\_BSWGeneral

rameter handling

transceiver driver

Editorial changes

umentation

cept

tion

APIs

ed

 Added CanTrcv\_DeInit API Sequence diagram updated

CanTrcvVersionInfoApi

figuration parameters

tion periods

Transceiver.

tionality.

sources.

face.

machine diagram

added

**Document Change History**

**Date Release Changed by Change Description**

Release Management

lease Management

Release Management

Release Management

Release Management

Administration

Administration

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR Re-

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

CanTrcv state names changed and

Mode switch requests to the current

CanIf\_TrcvModeIndication after each mode switch request, when the requested mode has been reached

CanTrcv\_CheckWakeup() periodical-

Usage of SBCs are no longer re-

CanTrvc driver has to invoke

 Wakeup event reporting: In R4.0, CanTrcv stores wakeup events.

ly to check for wakeup events. Wakeup modes: In R4.0, wakeup through interrupt mechanism is not supported. Only POLLING and NOT\_SUPPORTED wakeup modes

CanIf invokes function

are available in CanTrcv.

Legal disclaimer revised

Legal disclaimer revised

CanIf\_TrcvWakeupByBus to CanIf\_SetWakeupEvent

EUP\_MODE has been added. Output parameter in the API's CanTrcv\_GetOpMode,

CanTrcv\_GetBusWuReason and CanTrcv\_GetVersionInfo is changed

API CanTrcv\_CB\_WakeupByBus

Document meta information extend-

Small layout adaptations made

CANTRCV\_E\_PARAM\_TRCV\_WAK

Changed API name

New error code

to pointer type.

ed

has been modified

 Sleep Wait Count added: Wait count for transitioning into sleep mode (CanTrcvSleepWaitCount) added.

state diagram modified

mode are allowed

stricted

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

3 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

 CAN transceiver driver is below CAN interface. All API access from higher layers are routed through CAN inter-

 One CAN transceiver driver used per CAN transceiver hardware type. For different CAN transceiver hardware types different CAN transceiver drivers are used. One CAN transceiver driver supports all CAN transceiver

hardware of same type Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

**Document Change History**

face.

Initial release

**Date Release Changed by Change Description**

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

4 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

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

5 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

<span id="page-7-0"></span>**1 Introduction**

port pin or very detailed by SPI.

troller.

the CAN transceiver hardware chips on an ECU.

8 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

This specification describes the functionality, APIs and configuration of CAN Transceiver Driver module. The CAN Transceiver Driver module is responsible for handling

The CAN Transceiver is a hardware device, which adapts the signal levels that are used on the CAN bus to the logical (digital) signal levels recognised by a microcon-

In addition, the transceivers are able to detect electrical malfunctions like wiring issues, ground offsets or transmission of long dominant signals. Depending on the interfacing with the microcontroller, they flag the detected error summarized by a single

Some transceivers support power supply control and wake up via the CAN bus. Dif-

Within the automotive environment, there are mainly three different CAN bus physics used. These are ISO11898 for high-speed CAN (up to 1Mbits/s), ISO11519 for low-

Latest developments include System Basis Chips (SBCs) where power supply control and advanced watchdogs are implemented in addition to CAN. These are en-

ferent wake up/sleep and power supply concepts are usual on the market.

closed in one housing and controlled through single interface (e.g. via SPI).

speed CAN (up to 125Kbits/s) and SAE J2411 for single-wire CAN.

<span id="page-8-0"></span>**1.1 Goal of CAN Transceiver Driver** 

or error detection capability for diagnostics.

are not supported.

cable to most current and future CAN transceiver devices.

by using APIs of MCAL layer to access the CAN transceiver hardware.

<span id="page-8-1"></span>**1.2 Explicitly uncovered CAN transceiver functionality** 

<span id="page-8-2"></span>**1.3 Single wire CAN transceivers according SAE J2411**

Single wire CAN according SAE J2411 is not supported by AUTOSAR.

The target of this document is to specify the interfaces and behavior which are appli-

The CAN transceiver driver abstracts the CAN transceiver hardware. It offers a hardware independent interface to the higher layers. It abstracts from the ECU layout

Some CAN bus transceivers offer additional functionality, for example, ECU self test

ECU self test and error detection are not defined within AUTOSAR and requiring such functionality would lock out most currently used transceiver hardware chips. Therefore, features like "ground shift detection", "selective wake up", "slope control"

9 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

<span id="page-9-0"></span>**2 Acronyms and abbreviations**

DIO Digital Input Output (SPAL module)

Handler/Driver.

MCAL Micro Controller Abstraction Layer

SPAL Standard Peripheral Abstraction Layer

more details.

API Application Programming Interface

watchdog and power control.

through a CAN transceiver.

SPI Handler/Driver.

EB Externally Buffered channels. Buffers containing data to transfer are outside the

IB Internally Buffered channels. Buffers containing data to transfer are inside the SPI

SBC System Basis Chip; a device, which integrates e.g. CAN and/or LIN transceiver,

assigned priority. See specification of SPI driver for more details.

CAN Channel A physical channel which is connected to a CAN network from a CAN controller

A channel is a software exchange medium for data that are defined with the same criteria: configuration parameters, number of data elements with same size and data pointers (source & destination) or location. See specification of SPI driver for

A job is composed of one or several channels with the same chip select. A job is considered to be atomic and therefore cannot be interrupted. A job has also an

A sequence is a number of consecutive jobs to be transmitted. A sequence depends on a static configuration. See specification of SPI driver for more details.

*Abbreviation Description*

ComM Communication Manager DEM Diagnostic Event Manager

DET Default Error Tracer

EcuM ECU State Manager

n/a Not Applicable

SPI Channel

SPI Job

SPI

Sequence

ISR Interrupt Service Routine

Port Port module (SPAL module)

10 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

<span id="page-10-0"></span>**3 Related documentation**

[1] List of Basic Software Modules

[2] Layered Software Architecture

[3] Specification of ECU Configuration

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

[5] Specification of Specification of CAN Interface AUTOSAR\_SWS\_CANInterface.pdf

[6] Basic Software Module Description Template,

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-10-2"></span>**3.2 Related standards and norms**

<span id="page-10-3"></span>**3.3 Related specification**

Specification

[8] Specification of CAN XL Transceiver Driver

[7] General Specification of Basic Software Modules

AUTOSAR\_SWS\_CANXLTransceiverDriver.pdf

[11] CiA 611-1, SDU types, Draft Specification Proposal

BSW General), which is also valid for CAN Transceiver Driver.

quired specification for CAN Transceiver Driver.

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

[9] ISO11898 – Road vehicles - Controller area network (CAN)

[10] CiA 610-1, Data link layer and physical coding sub-layer requirements, Draft

AUTOSAR provides a General Specification on Basic Software modules [7] (SWS

Thus, the specification SWS BSW General shall be considered as additional and re-

[4] General Requirements on Basic Software AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-10-1"></span>**3.1 Input documents** 

11 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

<span id="page-11-0"></span>**4 Constraints and assumptions**

<span id="page-11-2"></span>**4.2 Applicability to car domains**

AUTOSAR CAN transceiver driver. ⌋(SRS\_BSW\_00172)

**[SWS\_CanTrcv\_00098]** ⌈ The CAN bus transceiver hardware shall provide the functionality and an interface which can be mapped to the operation mode model of the

This driver might be applicable in all car domains using CAN for communication.

<span id="page-11-1"></span>**4.1 Limitations**

See also Chapter [7.1.](#page-20-1)

12 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

<span id="page-12-0"></span>**5 Dependencies to other modules**

CanIf All CAN transceiver drivers are arranged below CanIf.

DET DET gets development error information from CAN transceiver driver. DEM DEM gets production error information from CAN transceiver driver.

DIO DIO module is used to access CAN transceiver device connected via ports.

SPI SPI module is used to access CAN transceiver device connected via SPI.

plied to all files of the CanTrcv module. ⌋(SRS\_BSW\_00300)

*File name Requirements Description*

CanTrcv.h SWS\_CanTrcv\_00052

EcuM EcuM gets information about wake up events from CAN transceiver driver via CanIf.

**[SWS\_CanTrcv\_00064]** ⌈ The naming convention prescribed by AUTOSAR is ap-

CanTrcv.c SWS\_CanTrcv\_00069 The implementation general c file. It does not contain

interrupt routines.

figuration are encapsulated.

It contains only information relevant for other BSW modules (API). Differences in API depending in con-

**[SWS\_CanTrcv\_00065]** ⌈ The CanTrcv module consists of the following files:

ceiver driver is steered independently.

ComM ComM steers CAN transceiver driver communication modes via CanIf. Each CAN trans-

**Module Dependencies**

<span id="page-12-1"></span>**5.1 File structure**

<span id="page-12-2"></span>**5.1.1 Code file structure**

13 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_00001

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_00013

SWS\_CanTrcv\_00064

SWS\_CanTrcv\_00090, SWS\_CanTrcv\_00091, SWS\_CanTrcv\_00093, SWS\_CanTrcv\_00095

SWS\_CanTrcv\_00001, SWS\_CanTrcv\_00013, SWS\_CanTrcv\_00090, SWS\_CanTrcv\_00091, SWS\_CanTrcv\_00098, SWS\_CanTrcv\_00099

<span id="page-13-0"></span>**6 Requirements Traceability**

SRS\_BSW\_00005 Modules of the \mu C Abstraction

SRS\_BSW\_00006 The source code of software mo-

SRS\_BSW\_00007 All Basic SW Modules written in

SRS\_BSW\_00009 All Basic SW Modules shall be

SRS\_BSW\_00010 The memory consumption of all

SRS\_BSW\_00101 The Basic Software Module shall

tion function

SRS\_BSW\_00160 Configuration files of AUTOSAR

SRS\_BSW\_00161 The AUTOSAR Basic Software

software layers

drivers or modules

SRS\_BSW\_00164 The Implementation of interrupt

SRS\_BSW\_00168 SW components shall be tested

SRS\_BSW\_00171 Optional functionality of a Basic-

SRS\_BSW\_00172 The scheduling strategy that is

SRS\_BSW\_00300 All AUTOSAR Basic Software

forms.

common standard.

dent.

**Requirement Description Satisfied by**

Layer (MCAL) may not have hard coded horizontal interfaces

dules above the \mu C Abstraction Layer (MCAL) shall not be processor and compiler depen-

C language shall conform to the MISRA C 2012 Standard.

documented according to a

Basic SW Modules shall be documented for a defined configuration for all supported plat-

be able to initialize variables and hardware in a separate initializa-

Basic SW module shall be readable for human beings

shall provide a microcontroller abstraction layer which provides a standardized interface to higher

service routines shall be done by the Operating System, complex

by a function defined in a common API in the Basis-SW

SW component that is not required in the ECU shall be configurable at pre-compile-time

built inside the Basic Software Modules shall be compatible with the strategy used in the system

Modules shall be identified by an

14 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_00013

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_00227

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_91001, SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_00206, SWS\_CanTrcv\_00227

SWS\_CanTrcv\_00005, SWS\_CanTrcv\_00007, SWS\_CanTrcv\_00008, SWS\_CanTrcv\_00009,

unambiguous name

Modules shall use only AUTO-SAR data types instead of native

dules shall be compiler and plat-

dules shall not define global data in their header files, but in the C

Modules shall indicate all global data with read-only purposes by explicitly assigning the const

SAR Basic Software Modules shall be enumerated according

routines and functions that are running in interrupt context shall

Modules shall avoid the duplica-

strictly separate error and status

be specified if it is called from

provide an XML file that contains

interrupt context or not

instead of functions where source code is used and runtime

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_CanTrcv\_NA\_00999

SRS\_BSW\_00310 API naming convention SWS\_CanTrcv\_00001, SWS\_CanTrcv\_00002,

SRS\_BSW\_00327 Error values naming convention SWS\_CanTrcv\_00050, SWS\_CanTrcv\_00206,

SRS\_BSW\_00305 Data types naming convention SWS\_CanTrcv\_NA\_00999

SRS\_BSW\_00304 All AUTOSAR Basic Software

C data types

SRS\_BSW\_00306 AUTOSAR Basic Software Mo-

SRS\_BSW\_00307 Global variables naming conven-

SRS\_BSW\_00308 AUTOSAR Basic Software Mo-

SRS\_BSW\_00309 All AUTOSAR Basic Software

keyword

SRS\_BSW\_00321 The version numbers of AUTO-

specific rules

SRS\_BSW\_00325 The runtime of interrupt service

be kept short

SRS\_BSW\_00328 All AUTOSAR Basic Software

tion of code

is critical

SRS\_BSW\_00330 It shall be allowed to use macros

SRS\_BSW\_00331 All Basic Software Modules shall

SRS\_BSW\_00333 For each callback function it shall

SRS\_BSW\_00334 All Basic Software Modules shall

the meta data

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

information

tion

file

form independent

15 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

SWS\_CanTrcv\_00206, SWS\_CanTrcv\_00227

SWS\_CanTrcv\_00228

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_00112

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_00016

SWS\_CanTrcv\_00050

SWS\_CanTrcv\_00002

SWS\_CanTrcv\_00001

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_91005

SWS\_CanTrcv\_00013

SWS\_CanTrcv\_00007

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_00001, SWS\_CanTrcv\_00002, SWS\_CanTrcv\_00005, SWS\_CanTrcv\_00007, SWS\_CanTrcv\_00008, SWS\_CanTrcv\_00009, SWS\_CanTrcv\_00013, SWS\_CanTrcv\_91004,

SWS\_CanTrcv\_00005, SWS\_CanTrcv\_00007

SRS\_BSW\_00337 Classification of development errors

SRS\_BSW\_00339 Reporting of production relevant error status

SRS\_BSW\_00341 Module documentation shall con-

SRS\_BSW\_00342 It shall be possible to create an

SRS\_BSW\_00343 The unit of time for specification

SRS\_BSW\_00344 BSW Modules shall support linktime configuration

SRS\_BSW\_00347 A Naming seperation of different

be in place

SRS\_BSW\_00350 All AUTOSAR Basic Software

SRS\_BSW\_00357 For success/failure of an API call

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00359 All AUTOSAR Basic Software

if possible

SRS\_BSW\_00360 AUTOSAR Basic Software Mo-

SRS\_BSW\_00369 All AUTOSAR Basic Software

SRS\_BSW\_00373 The main processing function of

SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00377 A Basic Software Module can

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type

API

defined

void

code, even mixed

physical time unit

tains all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object

and configuration of Basic SW modules shall be preferably in

instances of BSW drivers shall

Modules shall allow the enabling/disabling of detection and reporting of development errors.

a standard return type shall be

implemented by AUTOSAR Basic Software Modules shall be

Modules callback functions shall avoid return types other than void

dules callback functions are allo-

Modules shall not return specific development error codes via the

each AUTOSAR Basic Software Module shall be named according the defined convention

wed to have parameters

report wake-up reasons

return a module specific types

16 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

SWS\_CanTrcv\_00227, SWS\_CanTrcv\_00228

SWS\_CanTrcv\_00090, SWS\_CanTrcv\_00091, SWS\_CanTrcv\_00093, SWS\_CanTrcv\_00095

SWS\_CanTrcv\_00093, SWS\_CanTrcv\_00095

SWS\_CanTrcv\_00090, SWS\_CanTrcv\_00091, SWS\_CanTrcv\_00093, SWS\_CanTrcv\_00095

SWS\_CanTrcv\_00093, SWS\_CanTrcv\_00095

SWS\_CanTrcv\_00093, SWS\_CanTrcv\_00095

SWS\_CanTrcv\_00090, SWS\_CanTrcv\_00091, SWS\_CanTrcv\_00093, SWS\_CanTrcv\_00095

SWS\_CanTrcv\_00091, SWS\_CanTrcv\_00093,

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_00050

SWS\_CanTrcv\_00095

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_00002, SWS\_CanTrcv\_00005, SWS\_CanTrcv\_00007, SWS\_CanTrcv\_00008, SWS\_CanTrcv\_00009, SWS\_CanTrcv\_00013

SRS\_BSW\_00383 The Basic Software Module spe-

SRS\_BSW\_00384 The Basic Software Module spe-

SRS\_BSW\_00386 The BSW shall specify the confi-

ting an error

SRS\_BSW\_00388 Containers shall be used to

object

SRS\_BSW\_00390 Parameter content shall be uni-

SRS\_BSW\_00394 The Basic Software Module spe-

SRS\_BSW\_00395 The Basic Software Module spe-

SRS\_BSW\_00398 The link-time configuration is

before linking

SRS\_BSW\_00399 Parameter-sets shall be located

SRS\_BSW\_00400 Parameter shall be selected from

started

SRS\_BSW\_00401 Documentation of multiple in-

SRS\_BSW\_00404 BSW Modules shall support postbuild configuration

SRS\_BSW\_00405 BSW Modules shall support mul-

SRS\_BSW\_00406 A static status variable denoting

que within the module

in the description

dules they require

cifications shall specify which other configuration files from other modules they use at least

cifications shall specify at least in the description which other mo-

guration and conditions for detec-

group configuration parameters that are defined for the same

cifications shall specify the scope of the configuration parameters

cifications shall list all configuration parameter dependencies

achieved on object code basis in the stage after compiling and

in a separate segment and shall

multiple sets of parameters after code has been loaded and

stances of configuration parame-

be loaded after the code

ters shall be available

tiple configuration sets

if a BSW module is initialized shall be initialized with value 0

SRS\_BSW\_00385 List possible error notifications SWS\_CanTrcv\_00050, SWS\_CanTrcv\_00206,

SRS\_BSW\_00389 Containers shall have names SWS\_CanTrcv\_00090, SWS\_CanTrcv\_00091,

SRS\_BSW\_00392 Parameters shall have a type SWS\_CanTrcv\_00090, SWS\_CanTrcv\_00091,

SRS\_BSW\_00393 Parameters shall have a range SWS\_CanTrcv\_00090, SWS\_CanTrcv\_00091,

17 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

SWS\_CanTrcv\_00090, SWS\_CanTrcv\_00091, SWS\_CanTrcv\_00093, SWS\_CanTrcv\_00095

SWS\_CanTrcv\_00008

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_00008

SWS\_CanTrcv\_00016

SWS\_CanTrcv\_00001

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_00013

SWS\_CanTrcv\_00090

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_00013

before any APIs of the BSW mo-

a function to read out the version information of a dedicated modu-

Modules configuration parameters shall be named according to

Modules shall apply a naming rule for enabling/disabling the

instances of BSW modules shall

to a configuration structure as

initialized shall be configurable

SW-C shall report error events only after the Dem is fully opera-

information is done within the

interfaces shall be describable with the means of the SW-C

functions shall not be allowed to

template shall provide means to model the defined trigger conditions of schedulable objects

consistency of data which is shared between BSW modules

and documented in the BSW module description template

main processing function(s) has to be executed in a specific order

SRS\_BSW\_00429 Access to OS is restricted SWS\_CanTrcv\_NA\_00999

dule is called SRS\_BSW\_00407 Each BSW module shall provide

le implementation

a specific naming rule

existence of the API

SRS\_BSW\_00408 All AUTOSAR Basic Software

SRS\_BSW\_00410 Compiler switches shall have defined values

SRS\_BSW\_00411 All AUTOSAR Basic Software

SRS\_BSW\_00413 An index-based accessing of the

SRS\_BSW\_00414 Init functions shall have a pointer

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00417 Software which is not part of the

SRS\_BSW\_00422 Pre-de-bouncing of error status

SRS\_BSW\_00423 BSW modules with AUTOSAR

Template

SRS\_BSW\_00424 BSW module main processing

SRS\_BSW\_00425 The BSW module description

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined

SRS\_BSW\_00428 A BSW module shall state if its

or sequence

enter a wait state

tional.

Dem

single parameter

be done

18 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

SWS\_CanTrcv\_00090, SWS\_CanTrcv\_00091, SWS\_CanTrcv\_00093, SWS\_CanTrcv\_00095

SWS\_CanTrcv\_00002, SWS\_CanTrcv\_00005, SWS\_CanTrcv\_00007, SWS\_CanTrcv\_00009,

SWS\_CanTrcv\_00001, SWS\_CanTrcv\_00002, SWS\_CanTrcv\_00005, SWS\_CanTrcv\_00007, SWS\_CanTrcv\_00009, SWS\_CanTrcv\_00013

SWS\_CanTrcv\_00002, SWS\_CanTrcv\_00055

SWS\_CanTrcv\_00002, SWS\_CanTrcv\_00055

SWS\_CanTrcv\_00002, SWS\_CanTrcv\_00055

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_00016

SWS\_CanTrcv\_00007

SWS\_CanTrcv\_00001

SWS\_CanTrcv\_00005

SWS\_CanTrcv\_00007

SWS\_CanTrcv\_00007

SWS\_CanTrcv\_NA\_00999

SRS\_BSW\_00432 Modules should have separate

data path

SRS\_BSW\_00433 Main processing functions are

Scheduler

SRS\_Can\_01090 The bus transceiver driver pack-

SRS\_Can\_01091 The CAN bus transceiver driver

SRS\_Can\_01095 The bus transceiver driver shall

SRS\_Can\_01096 The bus transceiver driver shall

driver internally

shall be synchronous

support an API to send the addressed transceiver into its

support an API to send the addressed transceiver into its

support an API to send the addressed transceiver into its

support an API to read out the current operation mode of the transceiver of a specified bus

support an API to read out the reason of the last wakeup of a specified bus within the ECU

call the appropriate callback function of EcuM in case a wakeup by bus event is detected

shall support the situation where a wakeup by bus occurs during

SRS\_Can\_01097 CAN Bus Transceiver driver API

SRS\_Can\_01098 The bus transceiver driver shall

Standby mode

SRS\_Can\_01099 The bus transceiver driver shall

Sleep mode

SRS\_Can\_01100 The bus transceiver driver shall

Normal mode

SRS\_Can\_01101 The bus transceiver driver shall

within the ECU

SRS\_Can\_01103 The bus transceiver driver shall

SRS\_Can\_01106 The bus transceiver driver shall

SRS\_Can\_01107 The CAN Transceiver Driver

more than one bus

main processing functions for read/receive and write/transmit

only allowed to be called from task bodies provided by the BSW

age shall offer configuration parameters that are needed to configure the driver for a given bus and the supported notifications

shall support the configuration for

support the compile time configuration of one notification to an upper layer for change notification for "wakeup by bus" events

provide an API to initialize the

19 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

SWS\_CanTrcv\_00001, SWS\_CanTrcv\_00002, SWS\_CanTrcv\_91001, SWS\_CanTrcv\_91002,

SWS\_CanTrcv\_00001, SWS\_CanTrcv\_00002, SWS\_CanTrcv\_00005, SWS\_CanTrcv\_00007, SWS\_CanTrcv\_00009, SWS\_CanTrcv\_00013

SWS\_CanTrcv\_00001, SWS\_CanTrcv\_00002, SWS\_CanTrcv\_00005, SWS\_CanTrcv\_00007, SWS\_CanTrcv\_00009, SWS\_CanTrcv\_00013

SWS\_CanTrcv\_91003

SWS\_CanTrcv\_00009

SWS\_CanTrcv\_NA\_00999

SWS\_CanTrcv\_00214

the same time the transition to standby/sleep is in progress

support the AUTOSAR ECU state manager in a way that a safe system startup and shutdown is

check the control communication to the transceiver and the reaction of the transceiver for cor-

handle the transceiver specific timing requirements internally

support an API to enable and disable the wakeup notification

shall provide one callback function for lower layer ICU Driver for

provide an API for clearing the WUF bit in the tranceiver hard-

for each bus separately

wake up by bus events

SRS\_Can\_01108 The bus transceiver driver shall

possible

rectness

SRS\_Can\_01110 CAN Bus Transceiver driver shall

SRS\_Can\_01115 The bus transceiver driver shall

SRS\_Can\_01138 The CAN Bus Transceiver Driver

SRS\_Can\_01157 The bus transceiver driver shall

ware

SRS\_Can\_01109 The bus transceiver driver shall

20 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

<span id="page-20-0"></span>**7 Functional specification**

SRS\_Can\_01099, SRS\_Can\_01100)

*Legend:*

used hardware.

3(a)

1 - CanTrcv\_SetOpMode(CANTRCV\_TRCVMODE\_NORMAL) 2 - CanTrcv\_SetOpMode(CANTRCV\_TRCVMODE\_STANDBY) 3 - CanTrcv\_SetOpMode(CANTRCV\_TRCVMODE\_SLEEP)

3(b)

CanTrcv\_Init() [CFG1]

<span id="page-20-1"></span>**7.1 CAN transceiver driver operation modes**

**[SWS\_CanTrcv\_00055]** ⌈ The CanTrcv module shall implement the state diagram

shown below, independently for each configured transceiver. ⌋(SRS\_Can\_01098,

POWER\_ON

ACTIVE

CANTRCV\_TRCVMODE\_SLEEP CANTRCV\_TRCVMODE\_NORMAL

1(c)

CanTrcv\_Init()

CANTRCV\_TRCVMODE\_STANDBY

2(a)

[CFG2] 2(b)

CanTrcv\_DeInit()

CANTRCV\_NORMAL

Power on Power off

CanTrcv\_DeInit()

21 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

The main idea intended by this diagram, is to support a lot of up to now available CAN bus transceivers in a generic view. Depending on the CAN transceiver hardware, the model may have one or two states more than necessary for a given CAN transceiver hardware but this will clearly decouple the ComM and EcuM from the

AUTOSAR CP R22-11

1(a)

1(b)

State of CAN transceiver hardware depends on ECU hardware and on Dio and Port driver configuration. CAN transceiver driv-

The function CanTrcv\_Init has been called. It carries CAN

Depending on configuration CAN transceiver driver enters the

Full bus communication. If CAN transceiver hardware controls ECU power supply, ECU is fully powered. The CAN transceiver

No communication is possible. ECU is still powered if CAN transceiver hardware controls ECU power supply. A transition to CANTRCV\_TRCVMODE\_SLEEP is only valid from this mode. A wake up by bus or by a local wake up event is possi-

No communication is possible. ECU may be unpowered depending on responsibility to handle power supply. A wake up

er is not initialized and therefore not active.

state CANTRCV\_TRCVMODE\_SLEEP or CANTRCV\_TRCVMODE\_STANDBY.

driver detects no further wake up information.

by bus or by a local wake up event is possible.

transceiver driver to active state.

ble.

In state ACTIVE, each transceiver may be in a different sub state.

shall not lead to an error, even if DET is enabled. ⌋()

If a CAN transceiver driver covers more than one CAN transceiver (configured as channels), all transceivers (channels) are either in the state NOT\_ACTIVE or in the

A mode switch is requested with a call to the function CanTrcv\_SetOpMode.

corresponding CAN transceiver with the abstract CanIf TransceiverId.⌋()

<span id="page-21-1"></span>**7.2 CAN transceiver hardware operation modes**

**[SWS\_CanTrcv\_00161]** ⌈ A mode switch request to the current mode is allowed and

**[SWS\_CanTrcv\_00158]** ⌈ The CanTrcv module shall invoke the callback function CanIf\_TrcvModeIndication, for each mode switch request with call to CanTrcv\_SetOpMode, after the requested mode has been reached referring to the

**[SWS\_CanTrcv\_00148]** ⌈ The function CanTrcv\_Init causes a state change to either CANTRCV\_TRCVMODE\_SLEEP or CANTRCV\_TRCVMODE \_STANDBY. This depends on the configuration and is independently configurable for each trans-

ceiver. ⌋()

NOT\_ACTIVE

ACTIVE

State Description

CANTRCV\_TRCVMODE\_NORMAL

CANTRCV\_TRCVMODE\_STANDBY

CANTRCV\_TRCVMODE\_SLEEP

<span id="page-21-0"></span>**7.1.1 Operation mode switching**

state ACTIVE.

POWER\_ON ECU is fully powered.

22 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

The CAN transceiver hardware may support more mode transitions than shown in the state diagram above. The dependencies and the recommended implementations

It is implementation specific to decide which CAN transceiver hardware state is covered by which CAN transceiver driver software state. An implementation has to guarantee that the whole functionality of the described CAN transceiver driver software

The mode often referred to as "Go-to-sleep" is a temporary mode when switching from Normal to Sleep. The driver encapsulates such a temporary mode within one of the CAN transceiver driver software states. In addition, the CAN transceiver driver switches first from Normal to Standby and then with an additional API call from

The mode often referred to as "PowerOn" or "ListenOnly" is a mode where the CAN transceiver hardware is only able to receive messages but not able to send messages. Also, transmission of the acknowledge bit during reception of a message is suppressed. This mode is not supported because it is outside of the CAN standard and

behaviour are explained in this chapter.

state is realized by the implementation.

Standby to Sleep.

**Scenario 1:**

**Scenario 2:**

**Scenario 3:**

MCU.

<span id="page-22-0"></span>**7.2.1 Example for temporary "Go-To-Sleep" mode**

<span id="page-22-1"></span>**7.2.2 Example for "PowerOn/ListenOnly" mode**

not supported by all CAN transceiver hardware chips.

There are three different scenarios which are often called wake up:

The considered CAN transceiver is in SLEEP mode.

The CAN transceiver hardware causes powering of MCU.

In terms of AUTOSAR, this is kept as a cold start and NOT as a wake up.

Parts of ECU including CAN transceiver hardware are powered.

 A wake up event on CAN bus is detected by CAN transceiver hardware. The CAN transceiver hardware causes a SW interrupt for waking up.

In terms of AUTOSAR, this is kept as a wake up of the CAN channel and of the

The considered CAN transceiver is in STANDBY mode.

The considered CAN transceiver is in STANDBY mode.

Parts of ECU including CAN transceiver hardware are powered.

A wake up event on CAN bus is detected by CAN transceiver hardware.

<span id="page-22-2"></span>**7.3 CAN transceiver wake up types**

MCU is not powered.

MCU is in low power mode.

MCU is in full power mode.

23 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

At least parts of ECU including CAN transceiver hardware are powered.

A wake up event on CAN is detected by CAN transceiver hardware.

In terms of AUTOSAR, this is kept as a wake up of the CAN channel.

ICU driver, to enable and disable the wakeup event notification:

transitions to the Standby mode (CANTRCV\_STANDBY). ⌋()

transitions to the Normal mode (CANTRCV\_NORMAL). ⌋()

This mode is supported by all CAN transceiver hardware types.

requires function CanTrcv\_CheckWakeup and main function CanTrcv\_MainFunction to be present in source code.

<span id="page-23-1"></span>**7.5 CAN transceiver wake up modes**

SRS\_BSW\_00172, SRS\_Can\_01090)

and CanTrcv\_CheckWakeup by CanIf.

SRS\_Can\_01090)

ByBusUsed.

CAN transceiver driver offers two wake up modes:

is polled cyclically for wake up events.

<span id="page-23-0"></span>**7.4 Enabling/Disabling wakeup notification**

- Icu\_EnableNotification - Icu\_DisableNotification

the parameter CanTrcvIcuChannelRef.⌋()

The CAN transceiver hardware either causes a SW interrupt for waking up or

**[SWS\_CanTrcv\_00171]** ⌈ CanTrcv driver shall use the following APIs provided by

CanTrcv driver shall enable/disable ICU channels only if reference is configured for

CanTrcv driver shall ensure the following to avoid the loss of wakeup events:

**[SWS\_CanTrcv\_00172]** ⌈ It shall enable the ICU channels when the transceiver

**[SWS\_CanTrcv\_00173]** ⌈ It shall disable the ICU channels when the transceiver

**[SWS\_CanTrcv\_00090]** ⌈ **NOT\_SUPPORTED mode** ⌋(SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00408, SRS\_BSW\_00425, SRS\_BSW\_00160,

In mode NOT\_SUPPORTED, no wake ups are generated by CAN transceiver driver.

**[SWS\_CanTrcv\_00091]** ⌈ **POLLING mode** ⌋(SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00408, SRS\_BSW\_00160, SRS\_BSW\_00172,

In mode POLLING, wake ups generated by CAN transceiver driver may cause CAN channel wake ups. In this mode, no MCU wake ups are possible. This mode presumes a support by used CAN transceiver hardware type. Wake up mode POLLING

The main function CanTrcv\_MainFunction shall be called by BSW scheduler

24 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

The selection of the wake up mode is done by the configuration parameter CanTrcvWakeUpSupport. The support of wake ups may be switched on and off for each CAN transceiver individually by the configuration parameter CanTrcvWakeup-

Note: In both modes the function CanTrcv\_CheckWakeup shall be present, but the functionality shall be based on the configured wakeup mode (NOT\_SUPPORTED

If a CAN transceiver needs a specific state transition (e.g. Sleep -> Normal) initiated by the software after detection of a wake-up, this may be accomplished by the CanTrcv module, during the execution of CanTrcv\_CheckWakeup. This behaviour

It has to be assured by configuration of modules, which are involved in wake-up process (EcuM, CanIf, ICU etc…) that CanTrcv\_CheckWakeup is called, when a trans-

Section 7.6 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error* 

API service used without initialization CANTRCV\_E\_UNINIT 11

API service called with invalid parameter for OpMode CANTRCV\_E\_PARAM\_TRCV\_

⌋(SRS\_BSW\_00327, SRS\_BSW\_00350, SRS\_BSW\_00385, SRS\_BSW\_00386)

API called with null pointer parameter CANTRCV\_E\_PARAM\_

CANTRCV\_E\_INVALID\_

CANTRCV\_E\_TRCV\_NOT\_

CANTRCV\_E\_TRCV\_NOT\_

CANTRCV\_E\_PARAM\_TRCV\_ WAKEUP\_MODE <sup>23</sup>

CANTRCV\_E\_BAUDRATE\_

TRANSCEIVER <sup>1</sup>

POINTER <sup>2</sup>

STANDBY <sup>21</sup>

NORMAL <sup>22</sup>

OPMODE <sup>24</sup>

NOT\_SUPPORTED <sup>25</sup>

OR POLLING).

BSW modules.

transceiver

Implementation Hint:

is implementation specific.

<span id="page-24-0"></span>**7.6 Error classification**

the respective subsections below.

API called with wrong parameter for the CAN

API service called in wrong transceiver operation

API service called in wrong transceiver operation

API service called with invalid parameter for Trcv

Configured baud rate is not supported by the

Module initialization has failed, e.g. CanTrcv\_Init()

<span id="page-24-1"></span>**7.6.1 Development Errors**

**[SWS\_CanTrcv\_00050]**⌈

mode (STANDBY expected)

mode (NORMAL expected)

WakeupMode

transceiver

ceiver needs a specific state transition.

25 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

called with an invalid pointer in postbuild. CANTRCV\_E\_INIT\_FAILED <sup>27</sup>

AUTOSAR CP R22-11

*value*

<span id="page-25-0"></span>**7.6.2 Runtime Errors**

**[SWS\_CanTrcv\_91006]**⌈

<span id="page-25-1"></span>**7.6.3 Transient Faults**

There are no transient faults.

There are no production errors.

<span id="page-25-3"></span>**7.6.5 Extended Production Errors**

*Error Name:* CANTRCV\_E\_BUS\_ERROR

*Short Description:* A CAN bus error occured during communication

*Long Description:* This Extended Production Error shall be issued when a bus failure is de-

tected by the transceiver during the CAN communication..

Fail When the flag corresponding to bus failure is set,

[SWS\\_CanTrcv\\_00206,](#page-49-4) [SWS\\_CanTrcv\\_00229](#page-25-5)

[SWS\\_CanTrcv\\_00227,](#page-49-5) [SWS\\_CanTrcv\\_00229](#page-25-5)

Pass When the flag corresponding to bus failure is not set,

DEM\_EVENT\_STATUS\_FAILED.

DEM\_EVENT\_STATUS\_PASSED.

Dem\_SetEventStatus shall be reported with parameters EventId as CANTRCV\_E\_BUS\_ERROR and EventStatus as

Dem\_SetEventStatus shall be reported with parameters EventId as CANTRCV\_E\_BUS\_ERROR and EventStatus as

<span id="page-25-2"></span>**7.6.4 Production Errors**

**[SWS\_CanTrcv\_00228]**

*Detection Criteria:*

by hardware. ⌋()

*Secondary Parameters:* N/A *Time Required:* N/A *Monitor Frequency* continuous

⌋(SRS\_BSW\_00339, SRS\_BSW\_00385)

<span id="page-25-4"></span>**7.7 Preconditions for driver initialization** 

⌋()

⌈

26 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

<span id="page-25-5"></span>**[SWS\_CanTrcv\_00229]** ⌈The extended production error CANTRCV\_E\_BUS\_ERROR (value assigned by DEM) shall be detectable by the CAN tranceiver module when Bus Error (BUSERR) flag is set, depending on whether it is configured and supported

*Type of error Related error code Error value*

No/incorrect communication to transceiver. CANTRCV\_E\_NO\_TRCV\_CONTROL 26

<span id="page-26-3"></span>**[SWS\_CanTrcv\_00099]** ⌈ The environment of the CanTrcv module shall make sure that all necessary BSW drivers (used by the CanTrcv module) have been initialized

The CAN bus transceiver driver uses drivers for Spi and Dio to control the CAN bus transceiver hardware. Thus, these drivers must be available and ready to operate be-

The CAN transceiver driver may have timing requirements for the initialization sequence and the access to the transceiver device which must be fulfilled by these

1) The call of the CAN bus transceiver driver initialization has to be performed very early after power up to be able to read all necessary information out of

2) The runtime of the used underlying services is very short and synchronous to enable the driver to keep his own timing requirements limited by the used

3) The runtime of the driver may be enlarged due to some hardware devices configuring the port pin level to be valid for e.g. 50µs before changing it again to

**[SWS\_CanTrcv\_00016]** ⌈ For each different CAN transceiver hardware type, an ECU has one CAN transceiver driver instance. One instance serves all CAN transceiver hardware of same type. ⌋(SRS\_BSW\_00347, SRS\_BSW\_00413,

For changing operation modes, the CAN transceiver hardware may have to perform

**[SWS\_CanTrcv\_00230]** ⌈The CAN Tranceiver Driver shall use the Time service

This section describes requirements for CAN transceivers with selective wakeup

Partial Networking is a state in a CAN system where some nodes are in low power mode while other nodes are communicating. This reduces the power consumption by the entire network. Nodes in the low-power modes are woken up by pre-defined

Transceivers which support selective wakeup can be woken up by Wake Up Frame/ Frames (WUF), in addition to the wakeup by Wake Up Pattern (WUP) offered by

<span id="page-26-2"></span>Tm\_BusyWait1us16bit to realize the wait time for transceiver state changes.⌋()

**7.10Transceivers with selective wakeup functionality**

the transceiver hardware in time for all other users within the ECU.

and are usable before CanTrcv\_Init is called. ⌋(SRS\_BSW\_00172)

fore the CAN bus transceiver driver is initialized.

reach a specific state (e.g. sleep).

The timing requirements might be that

used underlying drivers.

hardware device.

<span id="page-26-0"></span>**7.8 Instance concept**

SRS\_Can\_01091)

<span id="page-26-1"></span>**7.9 Wait states**

wait states.

functionality.

wakeup frames.

normal transceivers.

27 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**[SWS\_CanTrcv\_00174]** ⌈ If selective wakeup is supported by the transceiver hardware, it shall be indicated with the configuration parameter CanTrcvHwPnSupport.

**[SWS\_CanTrcv\_00175]** ⌈ The configuration container for selective wakeup function-

**[SWS\_CanTrcv\_00177]** ⌈ If selective wakeup is supported, CAN transceivers shall be configured to wake up on a particular CAN frame or a group of CAN frames using the parameters CanTrcvPnFrameCanId, CanTrcvPnFrameCanIdMask and

**[SWS\_CanTrcv\_00178]** ⌈ If the transceiver has the ability to identify bus failures (and distinguish between bus failures and other hardware failures), it shall be indicated using the configuration parameter CanTrcvBusErrFlag for bus diagnostic pur-

For CAN transceivers supporting selective wakeup functionality, detection of wakeup frames is possible during Normal mode (CANTRCV\_TRCVMODE\_NORMAL). Detected wakeup frames are signaled by the transceiver WUF flag. This ensures that no

The CAN XL Transceiver Driver is implemented as an extension for the existing CAN Transceiver Driver (with new document [8]), non CAN XL hardware will still use basic

The CAN XL Transceiver Driver is an extension of CAN Transceiver Driver and introduces an additional API to support Ethernet interface and provides a mode interface

ality (CanTrcvPartialNetwork) and for the following APIs: - 8.4.7 CanTrcv\_GetTrcvSystemData, - 8.4.8 CanTrcv\_ClearTrcvWufFlag, - 8.4.9 CanTrcv\_ReadTrcvTimeoutFlag, - 8.4.10 CanTrcv\_ClearTrcvTimeoutFlag and

- 8.4.11 CanTrcv\_ReadTrcvSilenceFlag

shall exist only if CanTrcvHwPnSupport = TRUE. ⌋()

wakeup frame is lost during a transition to Standby mode

to CAN XL Transceiver Driver (see [8] for further details).

CanTrcvPnFrameDataMask. ⌋()

(CANTRCV\_TRCVMODE\_STANDBY).

CAN Transceiver Driver implementation.

<span id="page-27-0"></span>**7.11CAN XL Extension**

⌋()

poses. ⌋()

Note:

28 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

<span id="page-28-0"></span>**8 API specification**

In this chapter all types included from the following files are listed:

Rte\_Dem\_Type.h Dem\_EventIdType

Dio.h Dio\_ChannelType

Dio.h Dio\_PortLevelType

Spi.h Spi\_ChannelType

Spi.h Spi\_DataBufferType

Spi.h Spi\_SequenceType

Spi.h Spi\_StatusType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Spi.h Spi\_NumberOfDataType

Dio.h Dio\_LevelType

Dio.h Dio\_PortType

EcuM EcuM.h EcuM\_WakeupSourceType

Icu Icu.h Icu\_ChannelType

Rte\_Dem\_Type.h Dem\_EventStatusType

Dio.h Dio\_ChannelGroupType

*Module Header File Imported Type*

<span id="page-28-1"></span>**8.1 Imported types** 

**[SWS\_CanTrcv\_00084]**⌈

Dem

Dio

Spi

Std

⌋()

<span id="page-28-2"></span>**8.2 Type definitions**

**[SWS\_CanTrcv\_00209]**⌈

*Kind* Structure

*Elements*

*Name* CanTrcv\_ConfigType

Implementation specific

29 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

*Type* --

*Comment* --

This is the type of the external data structure containing the overall initialization data for the CAN transceiver driver and settings affecting all transceivers. Furthermore it contains pointers to transceiver configuration structures. The contents of the

initialization data structure are CAN transceiver hardware specific.

PN\_ENABLED -- PN wakeup functionality in CanTrcv is enabled.

PN\_DISABLED -- PN wakeup functionality in CanTrcv is disabled.

CANTRCV\_FLAG\_SET -- The flag is set in the transceiver hardware.

CANTRCV\_TRCVMODE\_SLEEP -- Transceiver mode SLEEP

CANTRCV\_TRCVMODE\_STANDBY -- Transceiver mode STANDBY

CANTRCV\_TRCVMODE\_NORMAL 0x00 Transceiver mode NORMAL

CANTRCV\_FLAG\_CLEARED -- The flag is cleared in the transceiver hardware.

*Description* Datatype used for describing whether PN wakeup functionality in CanTrcv is enabled

*Description*

*Available* 

⌋()

*Range*

*Available* 

⌋()

*Range*

⌋() .

*Range*

*via* CanTrcv.h

**[SWS\_CanTrcv\_00210]**⌈

*Kind* Enumeration

*via* CanTrcv.h

**[SWS\_CanTrcv\_00211]**⌈

*Kind* Enumeration

*Available via* CanTrcv.h

**[SWS\_CanTrcv\_00163]**⌈

*Kind* Enumeration

*Name* CanTrcv\_TrcvModeType

*Available via* Can\_GeneralTypes.h

*Name* CanTrcv\_PNActivationType

or disabled.

*Name* CanTrcv\_TrcvFlagStateType

*Description* Provides the state of a flag in the transceiver hardware.

*Description* Operating modes of the CAN Transceiver Driver.

30 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

ENABLE 0x00 The notification for wakeup events is enabled on

DISABLE 0x01 The notification for wakeup events is disabled on

CLEAR 0x02 A stored wakeup event is cleared on the addressed transceiver.

reported to DEM before.

NOT\_SUPPORTED 0x01 The transceiver does not support any information for the wake up reason.

BUS 0x02 The transceiver has detected, that the network has

RESET 0x04 The transceiver has detected, that the "wake up" is due to an ECU reset.

POWER\_ON 0x05 The transceiver has detected, that the "wake up" is

PIN 0x06 The transceiver has detected a wake-up event at one

SYSERR 0x07 The transceiver has detected, that the wake up of the

caused the wake up of the ECU.

due to an ECU reset after power on.

of the transceiver's pins (not at the CAN bus).

ECU was caused by a HW related device failure.

*Description* This type shall be used to control the CAN transceiver concerning wake up events

the addressed transceiver.

the addressed transceiver.

Due to an error wake up reason was not detected. This value may only be reported when error was

The transceiver has detected, that the network has woken up by the ECU via a request to NORMAL

⌋()

*Range*

*Available* 

⌋()

*Range*

**[SWS\_CanTrcv\_00164]**⌈

*Kind* Enumeration

*Name* CanTrcv\_TrcvWakeupModeType

CANTRCV\_WUMODE\_

CANTRCV\_WUMODE\_

CANTRCV\_WUMODE\_

and wake up notifications.

*Name* CanTrcv\_TrcvWakeupReasonType

CANTRCV\_WU\_

CANTRCV\_WU\_

CANTRCV\_WU\_

CANTRCV\_WU\_

CANTRCV\_WU\_

CANTRCV\_WU\_BY\_

CANTRCV\_WU\_BY\_

CANTRCV\_WU\_BY\_

ERROR 0x00

INTERNALLY 0x03

*via* Can\_GeneralTypes.h

**[SWS\_CanTrcv\_00165]**⌈

*Kind* Enumeration

31 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

*Description* This type denotes the wake up reason detected by the CAN transceiver in detail.

mode.

*Available* 

⌋()

*Syntax*

*via* Can\_GeneralTypes.h

<span id="page-31-0"></span>**8.3 Function definitions**

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

SRS\_Can\_01108)

*Available via* CanTrcv.h

sequence of the AUTOSAR stack also. ⌋()

See also requirement [SWS\\_CanTrcv\\_00099.](#page-26-3)

and SPAL driver configuration.

transceiver driver.

*Service Name* CanTrcv\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

*Description* Initializes the CanTrcv module.

void CanTrcv\_Init (

*Parameters (in)* ConfigPtr Pointer to driver configuration.

const CanTrcv\_ConfigType\* ConfigPtr

<span id="page-31-1"></span>**8.3.1 CanTrcv\_Init**

**[SWS\_CanTrcv\_00001]**⌈

32 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**[SWS\_CanTrcv\_00167]** ⌈ If supported by hardware, CanTrcv\_Init shall validate whether there has been a wake up due to transceiver activity and if TRUE, reporting

⌋(SRS\_BSW\_00310, SRS\_BSW\_00358, SRS\_BSW\_00369, SRS\_BSW\_00414, SRS\_BSW\_00101, SRS\_BSW\_00172, SRS\_Can\_01096, SRS\_Can\_01097, SRS\_Can\_01109, SRS\_Can\_01110,

**[SWS\_CanTrcv\_00180]** ⌈ The function CanTrcv\_Init shall initialize all the connected CAN transceivers based on their initialization sequences and configuration (provided by parameter ConfigPtr). Meanwhile, it shall support the configuration

Note that in the time span between power up and the call to CanTrcv\_Init, the CAN transceiver hardware may be in a different state. This depends on hardware

The initialization sequence after reset (e.g. power up) is a critical phase for the CAN

This API shall store the wake up event, if any, during initialization time.

shall be done to EcuM via API EcuM\_SetWakeupEvent with the wakeup source ref-

**[SWS\_CanTrcv\_00182]** ⌈ If the POR flag or SYSERR flag is set, transceiver shall be

If the POR flag or SYSERR flag is not set, the configuration stored in the transceiver

**[SWS\_CanTrcv\_00183]** ⌈ If the POR flag is set, wakeup shall be reported to EcuM through API EcuM\_SetWakeupEvent with a wakeup source value, which has a "1" at the bit position according to the symbolic name value referred by CanTrcvPor-

**[SWS\_CanTrcv\_00184]** ⌈ If the SYSERR flag is set, wakeup shall be reported to

a "1" at the bit position according to the symbolic name value referred by

CanTrcvSyserrWakeupSourceRef, and "0" on all others. ⌋()

CANTRCV\_E\_NO\_TRCV\_CONTROL to the Default Error Trace.

EcuM through API EcuM\_SetWakeupEvent with a wakeup source value, which has

**[SWS\_CanTrcv\_00113]** ⌈ If there is no/incorrect communication towards the transceiver, the function CanTrcv\_Init shall report the runtime error code

For Eg., there are different transceiver types and different access ways (port connection, SPI). This development error should be signalled if you detect any miscommunication with your hardware. Depending on connection type and depending on your transceiver hardware you may not run in situations where you have to signal this er-

**[SWS\_CanTrcv\_00168]** ⌈ If development error detection is enabled for CanTrcv module: the function CanTrcv\_Init shall raise the development error CANTRCV\_E\_BAUDRATE\_NOT\_SUPPORTED, if the configured baud rate is not sup-

**[SWS\_CanTrcv\_00226]** ⌈ In order to implement the AUTOSAR Partial Networking mechanism CAN transceivers shall support the definition of a data mask for the Wake Up Frame (the configuration structure of CanTrcvPnFrameDataMask is

**[SWS\_CanTrcv\_00181]** ⌈ If selective wakeup is enabled and supported by hard-

ware: POR and SYSERR flags of the transceiver status shall be checked by

re-configured for selective wakeup functionality by running the configuration se-

memory will be still valid and re-configuration is not necessary. ⌋()

erenced in CanTrcvWakeupSourceRef. ⌋()

WakeupsourceRef, and "0" on all others. ⌋()

CanTrcv\_Init API. ⌋()

quence.

ror. ⌋()

ported by the transceiver. ⌋()

<span id="page-32-0"></span>**8.3.2 CanTrcv\_SetOpMode**

*Service Name* CanTrcv\_SetOpMode

**[SWS\_CanTrcv\_00002]**⌈

mandatory). ⌋()

*Syntax*

33 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

Std\_ReturnType CanTrcv\_SetOpMode (

CanTrcv\_TrcvModeType OpMode

uint8 Transceiver,

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant for different transceivers

Transceiver CAN transceiver to which API call has to be applied.

OpMode This parameter contains the desired operating mode

⌋(SRS\_BSW\_00310, SRS\_BSW\_00357, SRS\_BSW\_00369, SRS\_BSW\_00406, SRS\_Can\_01091, SRS\_Can\_01097, SRS\_Can\_01098, SRS\_Can\_01099, SRS\_Can\_01100, SRS\_Can\_01109,

**[SWS\_CanTrcv\_00102]** ⌈ The function CanTrcv\_SetOpMode shall switch the internal state of Transceiver to the value of the parameter OpMode, which can be CANTRCV\_TRCVMODE\_NORMAL, CANTRCV\_TRCVMODE\_STANDBY or

Note: The user of the CanTrcv module may call the function CanTrcv\_SetOpMode with OpMode = CANTRCV\_TRCVMODE\_STANDBY or CANTRCV\_TRCVMODE\_NORMAL, if the Transceiver is in mode

Note: The user of the CanTrcv module may call the function CanTrcv\_SetOpMode with OpMode = CANTRCV\_TRCVMODE\_SLEEP, CANTRCV\_TRCVMODE\_STANDBY or CANTRCV\_TRCVMODE\_NORMAL, if the

This API is applicable to each transceiver with each value for parameter CanTrcv\_SetOpMode, regardless of whether the transceiver hardware supports

**[SWS\_CanTrcv\_00105]** ⌈ If the requested mode is not supported by the underlying transceiver hardware, the function CanTrcv\_SetOpMode shall return E\_NOT\_OK.

these modes or not. This is to simplify the view of the CanIf to the assigned bus.

The number of supported busses is set up in the configuration phase.

allowed range.

*Description* Sets the mode of the Transceiver to the value OpMode.

Transceiver is in mode CANTRCV\_TRCVMODE\_STANDBY.

E\_OK: will be returned if the request for transceiver mode change has been accepted. E\_NOT\_OK: will be returned if the request for transceiver mode change has not been accepted or any parameter is out of the

*Service ID [hex]* 0x01

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* CanTrcv.h

SRS\_Can\_01110, SRS\_Can\_01108)

CANTRCV\_TRCVMODE\_SLEEP. ⌋()

CANTRCV\_TRCVMODE\_NORMAL.

Type

*(in)*

⌋()

34 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**[SWS\_CanTrcv\_00186]** ⌈ If selective wakeup is supported by hardware: the flags

**[SWS\_CanTrcv\_00187]** ⌈ If the POR flag is set, transceiver shall be re-initialized to

**[SWS\_CanTrcv\_00188]** ⌈ If the SYSERR flag is NOT set and the requested mode is

**[SWS\_CanTrcv\_00114]** ⌈ If there is no/incorrect communication to the transceiver, the function CanTrcv\_SetOpMode shall report runtime error code CANTRCV\_E\_NO\_TRCV\_CONTROL to the Default Error Tracer and return

**[SWS\_CanTrcv\_00120]** ⌈ If development error detection for the module CanTrcv is

If the function CanTrcv\_SetOpMode is called with OpMode = CANTRCV\_TRCVMODE\_STANDBY, and the Transceiver is not in mode CANTRCV\_TRCVMODE\_NORMAL or CANTRCV\_TRCVMODE\_STANDBY, the function CanTrcv\_SetOpMode shall raise the development error CANTRCV\_E\_TRCV\_NOT\_NORMAL otherwise (if DET is disabled) return E\_NOT\_OK.

**[SWS\_CanTrcv\_00121]** ⌈ If development error detection for the module CanTrcv is

If the function CanTrcv\_SetOpMode is called with OpMode = CANTRCV\_TRCVMODE\_SLEEP, and the Transceiver is not in mode CANTRCV\_TRCVMODE\_STANDBY or CANTRCV\_TRCVMODE\_SLEEP, the function CanTrcv\_SetOpMode shall raise the development error CANTRCV\_E\_TRCV\_NOT\_STANDBY otherwise (if DET is disabled) return E\_NOT\_OK.

**[SWS\_CanTrcv\_00122]** ⌈ If development error detection for the module CanTrcv is

If called before the CanTrcv module has been initialized, the function CanTrcv\_SetOpMode shall raise the development error CANTRCV\_E\_UNINIT oth-

**[SWS\_CanTrcv\_00123]** ⌈ If development error detection for the module CanTrcv is enabled: If called with an invalid Transceiver number, the function CanTrcv\_SetOpMode shall raise the development error CANTRCV\_E\_INVALID\_TRANSCEIVER otherwise (if DET is disabled) return

CanIf\_ConfirmPnAvailability() for the corresponding abstract CanIf TransceiverId. CanIf\_ConfirmPnAvailability informs CanNm (through CanIf and

POR and SYSERR of the transceiver status shall be checked by

run the transceiver's configuration sequence.⌋ ()

CANTRCV\_NORMAL, transceiver shall call the API

CanSm) that selective wakeup is enabled.⌋()

erwise (if DET is disabled) return E\_NOT\_OK. ⌋()

CanTrcv\_SetOpMode API. ⌋()

E\_NOT\_OK. ⌋()

enabled:

enabled:

⌋()

⌋()

enabled:

E\_NOT\_OK. ⌋()

35 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**[SWS\_CanTrcv\_00087]** ⌈ If development error detection for the module CanTrcv is enabled: If called with an invalid OpMode, the function CanTrcv\_SetOpMode shall raise the development error CANTRCV\_E\_PARAM\_TRCV\_OPMODE otherwise (if DET is

Std\_ReturnType CanTrcv\_GetOpMode (

*Parameters (in)* Transceiver CAN transceiver to which API call has to be applied.

detected.

*Description* Gets the mode of the Transceiver and returns it in OpMode.

⌋(SRS\_BSW\_00310, SRS\_BSW\_00369, SRS\_BSW\_00377, SRS\_BSW\_00406,

tual state of the CAN transceiver driver in the out parameter OpMode. ⌋()

The number of supported busses is statically set in the configuration phase.

initialization till the first operation mode change request.

erwise (if DET is disabled) return E\_NOT\_OK. ⌋()

*Parameters (out)* OpMode Pointer to operation mode of the bus the API is applied to.

SRS\_Can\_01091, SRS\_Can\_01097, SRS\_Can\_01101, SRS\_Can\_01109, SRS\_Can\_01110) **[SWS\_CanTrcv\_00106]** ⌈ The function CanTrcv\_GetOpMode shall collect the ac-

See function CanTrcv\_Init for the provided state after the CAN transceiver driver

**[SWS\_CanTrcv\_00115]** ⌈ If there is no/incorrect communication to the transceiver, the function CanTrcv\_GetOpMode shall report the runtime error code CANTRCV\_E\_NO\_TRCV\_CONTROL to the Default Error Tracer and return E\_NOT\_OK.

**[SWS\_CanTrcv\_00124]** ⌈ If development error detection for the module CanTrcv is enabled: If called before the CanTrcv module has been initialized, the function CanTrcv\_GetOpMode shall raise the development error CANTRCV\_E\_UNINIT oth-

E\_OK: will be returned if the operation mode was detected. E\_NOT\_OK: will be returned if the operation mode was not

CanTrcv\_TrcvModeType\* OpMode

uint8 Transceiver,

disabled) return E\_NOT\_OK. ⌋()

<span id="page-35-0"></span>**8.3.3 CanTrcv\_GetOpMode**

*Service Name* CanTrcv\_GetOpMode

)

**[SWS\_CanTrcv\_00005]**⌈

*Service ID [hex]* 0x02

*(inout)* None

*Return value* Std\_Return-

*Available via* CanTrcv.h

Type

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

⌋()

36 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**[SWS\_CanTrcv\_00129]** ⌈ If development error detection for the module CanTrcv is enabled: If called with an invalid Transceiver number, the function CanTrcv\_GetOpMode shall raise the development error CANTRCV\_E\_INVALID\_TRANSCEIVER otherwise (if DET is disabled) return

**[SWS\_CanTrcv\_00132]** ⌈ If development error detection for the module CanTrcv is enabled: If called with OpMode = NULL, the function CanTrcv\_GetOpMode shall raise the development error CANTRCV\_E\_PARAM\_POINTER otherwise (if DET is dis-

Std\_ReturnType CanTrcv\_GetBusWuReason (

CanTrcv\_TrcvWakeupReasonType\* reason

*(in)* Transceiver CAN transceiver to which API call has to be applied.

*(out)* reason Pointer to wake up reason of the bus the API is applied to.

*Description* Gets the wakeup reason for the Transceiver and returns it in parameter Reason.

SRS\_BSW\_00406, SRS\_Can\_01091, SRS\_Can\_01095, SRS\_Can\_01097, SRS\_Can\_01103,

**[SWS\_CanTrcv\_00107]** ⌈ The function CanTrcv\_GetBusWuReason shall collect the reason for the wake up that the CAN transceiver has detected in the parameter

provided.

⌋(SRS\_BSW\_00310, SRS\_BSW\_00369, SRS\_BSW\_00375, SRS\_BSW\_00377,

E\_OK: will be returned if the transceiver wakeup reason was

E\_NOT\_OK: will be returned if no wake up reason is available or if

the service request failed due to development errors.

E\_NOT\_OK. ⌋()

abled) return E\_NOT\_OK. ⌋()

**[SWS\_CanTrcv\_00007]**⌈

*Syntax*

*Service ID [hex]* 0x03

*Parameters* 

*Parameters* 

*Parameters* 

Reason. ⌋()

<span id="page-36-0"></span>**8.3.4 CanTrcv\_GetBusWuReason**

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Return value* Std\_Return-

*Available via* CanTrcv.h

Type

on the CAN transceiver hardware.

SRS\_Can\_01106, SRS\_Can\_01109, SRS\_Can\_01110)

*Service Name* CanTrcv\_GetBusWuReason

uint8 Transceiver,

37 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

The ability to detect and differentiate the possible wake up reasons depends strongly

Be aware if more than one bus is available, each bus may report a different wake up reason. E.g. if an ECU has CAN, a wake up by CAN may occur and the incoming da-

The CAN transceiver driver has a "per bus" view and does not vote the more important reason or sequence internally. The same may be true if e.g. one transceiver

**[SWS\_CanTrcv\_00116]** ⌈ If there is no/incorrect communication to the transceiver, the function CanTrcv\_GetBusWuReason shall report the runtime error code

**[SWS\_CanTrcv\_00125]** ⌈ If development error detection for the module CanTrcv is enabled: If called before the CanTrcv module has been initialized, the function CanTrcv\_GetBusWuReason shall raise development error CANTRCV\_E\_UNINIT

**[SWS\_CanTrcv\_00130]** ⌈ If development error detection for the module CanTrcv is enabled: If called with an invalid Transceiver number, the function CanTrcv\_GetBusWuReason shall raise development error CANTRCV\_E\_INVALID\_TRANSCEIVER POINTER otherwise (if DET is disabled) re-

**[SWS\_CanTrcv\_00133]** ⌈ If development error detection for the module CanTrcv is enabled: If called with Reason = NULL, the function CanTrcv\_GetBusWuReason shall raise the development error CANTRCV\_E\_PARAM\_POINTER POINTER otherwise

> void CanTrcv\_GetVersionInfo ( Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to version information of this module.

*Description* Gets the version of the module and returns it in VersionInfo.

CANTRCV\_E\_NO\_TRCV\_CONTROL to the Default Error Tracer and return E\_OK. ⌋()

controls the power supply and the other is just powered or un-powered. The number of supported busses is statically set in the configuration phase.

ta may cause an internal wake up for another CAN bus.

POINTER otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

turn E\_NOT\_OK. ⌋()

(if DET is disabled) return E\_NOT\_OK. ⌋()

*Service Name* CanTrcv\_GetVersionInfo

)

<span id="page-37-0"></span>**8.3.5 CanTrcv\_VersionInfo**

**[SWS\_CanTrcv\_00008]**⌈

*Service ID [hex]* 0x04

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* CanTrcv.h

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

38 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

⌋(SRS\_BSW\_00310, SRS\_BSW\_00369, SRS\_BSW\_00406, SRS\_BSW\_00407,

Std\_ReturnType CanTrcv\_SetWakeupMode (

CanTrcv\_TrcvWakeupModeType TrcvWakeupMode

Mode Requested transceiver wakeup reason

state has not been changed.

**[SWS\_CanTrcv\_00111]** ⌈ **Enabled:** If the function CanTrcv\_SetWakeupMode is called with TrcvWakupMode = CANTRCV\_ WUMODE\_ENABLE and if the CanTrcv module has a stored wakeup event pending for the addressed bus, the CanTrcv

**[SWS\_CanTrcv\_00093]** ⌈ **Disabled:** If the function CanTrcv\_SetWakeupMode is called with TrcvWakeupMode = CANTRCV\_ WUMODE\_DISABLE, the wakeup events are disabled on the addressed transceiver. It is required by the transceiver device and the transceiver driver to detect the wakeup events and store it internally,

in order to raise the wakeup events when the wakeup mode is enabled again. ⌋(SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00408,

⌋(SRS\_BSW\_00310, SRS\_BSW\_00369, SRS\_BSW\_00406, SRS\_Can\_01091, SRS\_Can\_01097, SRS\_Can\_01109, SRS\_Can\_01110, SRS\_Can\_01115)

*Description* Enables, disables or clears wake-up events of the Transceiver according to Trcv

Transceiver CAN transceiver to which API call has to be applied.

E\_OK: Will be returned, if the wakeup state has been changed to the requested mode. E\_NOT\_OK: Will be returned, if the wakeup state change has failed or the parameter is out of the allowed range. The previous

SRS\_BSW\_00411)

*Syntax*

*Service ID [hex]* 0x05

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* CanTrcv.h

Type

WakeupMode.

SRS\_BSW\_00160, SRS\_Can\_01090)

module shall update its wakeup event as 'present'. ⌋()

*(in)*

<span id="page-38-0"></span>**8.3.6 CanTrcv\_ SetWakeupMode**

*Service Name* CanTrcv\_SetWakeupMode

)

*Sync/Async* Synchronous

uint8 Transceiver,

*Reentrancy* Reentrant for different transceivers

TrcvWakeup

**[SWS\_CanTrcv\_00009]**⌈

39 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**[SWS\_CanTrcv\_00094]** ⌈ **Clear:** If the function CanTrcv\_SetWakeupMode is called with TrcvWakeupMode = CANTRCV\_ WUMODE\_CLEAR, then a stored

**[SWS\_CanTrcv\_00150]** ⌈ Clearing of wakeup events have to be used when the wake up notification is disabled to clear all stored wake up events under control of

**[SWS\_CanTrcv\_00095]** ⌈ The implementation can enable, disable or clear wake up events from the last communication cycle. It is very important not to lose wake up events during the disabled period. ⌋(SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394,

**[SWS\_CanTrcv\_00117]** ⌈ If there is no/incorrect communication to the transceiver, the function CanTrcv\_SetWakeupMode shall report the runtime error code CANTRCV\_E\_NO\_TRCV\_CONTROL to the Default Error Tracer and return E\_NOT\_OK.

**[SWS\_CanTrcv\_00127]** ⌈ If development error detection for the module CanTrcv is enabled: If called before the CanTrcv has been initialized, the function CanTrcv\_SetWakeupMode shall raise development error CANTRCV\_E\_UNINIT

**[SWS\_CanTrcv\_00131]** ⌈ If development error detection for the module CanTrcv is enabled: If called with an invalid Transceiver number, the function CanTrcv\_SetWakeupMode shall raise development error CANTRCV\_E\_INVALID\_TRANSCEIVER POINTER otherwise (if DET is disabled) re-

**[SWS\_CanTrcv\_00089]** ⌈ If development error detection for the module CanTrcv is enabled: If called with an invalid TrcvWakeupMode, the function CanTrcv\_SetWakeupMode shall raise the development error

SRS\_BSW\_00395, SRS\_BSW\_00408, SRS\_BSW\_00160, SRS\_Can\_01090) The number of supported busses is statically set in the configuration phase.

wakeup event is cleared on the addressed transceiver. ⌋()

POINTER otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

POINTER otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

CANTRCV\_E\_PARAM\_TRCV\_WAKEUP\_MODE

 uint8 Transceiver, uint32\* TrcvSysData

<span id="page-39-0"></span>**8.3.7 CanTrcv\_GetTrcvSystemData**

*Service Name* CanTrcv\_GetTrcvSystemData

**[SWS\_CanTrcv\_00213]**⌈

)

*Sync/Async* Synchronous

*Syntax*

*Service ID [hex]* 0x09

the higher layer. ⌋()

turn E\_NOT\_OK. ⌋()

⌋()

40 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

Std\_ReturnType CanTrcv\_GetTrcvSystemData (

E\_OK: will be returned if the transceiver status is successfully

E\_NOT\_OK: will be returned if the transceiver status data is not

available or a development error occurs.

*Description* Reads the transceiver configuration/status data and returns it through parameter TrcvSysData. This API shall exist only if CanTrcvHwPnSupport = TRUE.

**[SWS\_CanTrcv\_00189]** ⌈ The function CanTrcv\_GetTrcvSystemData shall read the configuration/status of the CAN transceiver and store the read data in the out pa-

Hint: This API can be invoked through diagnostic services or during initialization to

Note: Currently an agreement on the parameter set for the transceiver HW specification has not been reached. For this reason, the diagnostic data is now returned as a uint32 (as stored in the transceiver registers). When a definitive and standard parameter set is defined, a data structure may be defined for abstracting the diagnostic

**[SWS\_CanTrcv\_00190]** ⌈If there is no/incorrect communication to the transceiver, the function CanTrcv\_GetTrcvSystemData shall report the runtime error code CANTRCV\_E\_NO\_TRCV\_CONTROL to the default Error Tracer and return E\_NOT\_OK.

**[SWS\_CanTrcv\_00191]** ⌈ If development error detection is enabled for the CanTrcv module: if called before the CanTrcv has been initialized, the function CanTrcv\_GetTrcvSystemData shall raise development error

**[SWS\_CanTrcv\_00192]** ⌈ If development error detection is enabled for the CanTrcv module: if called with an invalid transceiver ID for parameter Transceiver, function CanTrcv\_GetTrcvSystemData shall raise the development error CANTRCV\_E\_INVALID\_TRANSCEIVER otherwise (if DET is disabled) return

CANTRCV\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

*Reentrancy* Non Reentrant

*(in)* Transceiver CAN transceiver ID.

*(out)* TrcvSysData Configuration/Status data of the transceiver.

read.

rameter TrcvSysData. If this is successful, E\_OK shall be returned.

determine the transceiver status and its availability.

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

data. ⌋()

E\_NOT\_OK. ⌋()

⌋()

*(inout)* None

*Return value* Std\_Return-

*Available via* CanTrcv.h

Type

41 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

CANTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

**[SWS\_CanTrcv\_00193]** ⌈ If development error detection is enabled for the CanTrcv module: if called with NULL pointer for parameter TrcvSysData, function CanTrcv\_GetTrcvSystemData shall raise the development error

E\_OK: will be returned if the WUF flag has been cleared. E\_NOT\_OK: will be returned if the WUF flag has not been

cleared or a development error occurs.

*Description* Clears the WUF flag in the transceiver hardware. This API shall exist only if Can

**[SWS\_CanTrcv\_00194]** ⌈ The function CanTrcv\_ClearTrcvWufFlag shall clear

This API shall be used by the CanSM module for ensuring that no frame wakeup

The CAN transceiver shall be shall be put into Standby mode (CANTRCV\_STANDBY)

If a system error (SYSERR, e.g. configuration error) occurs while selective wakeup functionality is being enabled, transceiver will disable the functionality. Transceiver

In case of any other hardware error (e.g. frame detection error), transceiver will wake

**[SWS\_CanTrcv\_00195]** ⌈CanTrcv shall inform CanIf that the wakeup flag has been cleared for the requested Transceiver, through the callback notification CanIf\_ClearTrcvWufFlagIndication referring to the corresponding CAN

the wakeup flag in the CAN transceiver. If successful, E\_OK shall be returned.

event is lost, during entering a low-power mode. This API clears the WUF flag.

<span id="page-41-0"></span>**8.3.8 CanTrcv\_ClearTrcvWufFlag**

)

*Service Name* CanTrcv\_ClearTrcvWufFlag

*Reentrancy* Reentrant for different transceivers

*Parameters (in)* Transceiver CAN Transceiver ID.

TrcvHwPnSupport = TRUE.

will wake up on the next CAN wake pattern (WUP).

transceiver with the abstract CanIf TransceiverId. ⌋()

up if the error counter inside the transceiver overflows. ⌋()

uint8 Transceiver

Std\_ReturnType CanTrcv\_ClearTrcvWufFlag (

**[SWS\_CanTrcv\_00214]**⌈

*Service ID [hex]* 0x0a

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* CanTrcv.h

⌋(SRS\_Can\_01157)

Implementation Hints:

after clearing of the WUF flag.

Type

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

*Parameters* 

42 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**[SWS\_CanTrcv\_00196]** ⌈⌈ If there is no/incorrect communication to the transceiver, the function CanTrcv\_ClearTrcvWufFlag shall report the runtime error

CANTRCV\_E\_NO\_TRCV\_CONTROL to the Default Error Tracer and return E\_NOT\_OK.

**[SWS\_CanTrcv\_00197]** ⌈ If development error detection is enabled for the CanTrcv module: if called before the CanTrcv has been initialized, the function CanTrcv\_ClearTrcvWufFlag shall raise development error CANTRCV\_E\_UNINIT

**[SWS\_CanTrcv\_00198]** ⌈ If development error detection is enabled for the CanTrcv module: if called with an invalid transceiver ID for parameter Transceiver, function CanTrcv\_ClearTrcvWufFlag shall raise the development error CANTRCV\_E\_INVALID\_TRANSCEIVER otherwise (if DET is disabled) return

Std\_ReturnType CanTrcv\_ReadTrcvTimeoutFlag (

CanTrcv\_TrcvFlagStateType\* FlagState

otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

<span id="page-42-0"></span>**8.3.9 CanTrcv\_ReadTrcvTimeoutFlag**

*Service Name* CanTrcv\_ReadTrcvTimeoutFlag

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* Std\_ReturnType

*Available via* CanTrcv.h

E\_NOT\_OK. ⌋()

uint8 Transceiver,

*Parameters (in)* Transceiver CAN transceiver ID.

*(out)* FlagState State of the timeout flag.

⌋()

E\_NOT\_OK. ⌋()

*Syntax*

*Service ID [hex]* 0x0b

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

**[SWS\_CanTrcv\_00215]**⌈

43 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

could not be read.

exist only if CanTrcvHwPnSupport = TRUE.

*Description* Reads the status of the timeout flag from the transceiver hardware. This API shall

**[SWS\_CanTrcv\_00199]** ⌈ If development error detection is enabled for the module CanTrcv: If called with an invalid transceiver ID Transceiver, the function CanTrcv\_ReadTrcvTimeoutFlag shall raise the development error CANTRCV\_E\_INVALID\_TRANSCEIVER otherwise (if DET is disabled) return

E\_OK: Will be returned, if status of the timeout flag is success-fully read. E\_NOT\_OK: Will be returned, if status of the timeout flag

E\_OK: Will be returned, if the timeout flag is successfully

E\_NOT\_OK: Will be returned, if the timeout flag could not be

**[SWS\_CanTrcv\_00200]** ⌈ If development error detection is enabled for the module CanTrcv: If called with FlagState = NULL, the function CanTrcv\_ReadTrcvTimeoutFlag shall raise the development error

CANTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

Std\_ReturnType CanTrcv\_ClearTrcvTimeoutFlag (

cleared.

cleared.

exist only if CanTrcvHwPnSupport = TRUE.

*Description* Clears the status of the timeout flag in the transceiver hardware. This API shall

**[SWS\_CanTrcv\_00201]** ⌈ If development error detection is enabled for the module CanTrcv: If called with an invalid transceiver ID Transceiver, the function CanTrcv\_ClearTrcvTimeoutFlag shall raise the development error CANTRCV\_E\_INVALID\_TRANSCEIVER otherwise (if DET is disabled) return

<span id="page-43-0"></span>**8.3.10 CanTrcv\_ClearTrcvTimeoutFlag**

*Service Name* CanTrcv\_ClearTrcvTimeoutFlag

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* Std\_ReturnType

*Available via* CanTrcv.h

**[SWS\_CanTrcv\_00217]**⌈

<span id="page-43-1"></span>**8.3.11 CanTrcv\_ReadTrcvSilenceFlag**

*Service Name* CanTrcv\_ReadTrcvSilenceFlag

E\_NOT\_OK. ⌋()

uint8 Transceiver

*Parameters (in)* Transceiver CAN transceiver ID.

**[SWS\_CanTrcv\_00216]**⌈

*Syntax*

*Service ID [hex]* 0x0c

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

44 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

*Syntax* Std\_ReturnType CanTrcv\_ReadTrcvSilenceFlag (

E\_OK: Will be returned, if status of the silence flag is successfully read. E\_NOT\_OK: Will be returned, if status of the silence flag

uint8 Transceiver,

*Parameters (in)* Transceiver CAN transceiver ID.

*(out)* FlagState State of the silence flag.

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* Std\_ReturnType

*Available via* CanTrcv.h

<span id="page-44-0"></span>**8.3.12 CanTrcv\_CheckWakeup**

*Service Name* CanTrcv\_CheckWakeup

)

**[SWS\_CanTrcv\_00143]**⌈

*Service ID [hex]* 0x07

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

E\_NOT\_OK. ⌋()

*Service ID [hex]* 0x0d

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

CanTrcv\_TrcvFlagStateType\* FlagState

could not be read.

exist only if CanTrcvHwPnSupport = TRUE.

*Description* Reads the status of the silence flag from the transceiver hardware. This API shall

**[SWS\_CanTrcv\_00202]** ⌈ If development error detection is enabled for the module CanTrcv: If called with an invalid transceiver ID Transceiver, the function CanTrcv\_ReadTrcvSilenceFlag shall raise the development error CANTRCV\_E\_INVALID\_TRANSCEIVER otherwise (if DET is disabled) return

**[SWS\_CanTrcv\_00203]** ⌈ If development error detection is enabled for the module CanTrcv: If called with FlagState = NULL, the function CanTrcv\_ReadTrcvSilenceFlag shall raise the development error

CANTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

Std\_ReturnType CanTrcv\_CheckWakeup (

uint8 Transceiver

45 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

*Parameters (in)* Transceiver CAN transceiver to which API call has to be applied.

*Parameters (inout)* None

*Parameters (out)* None

*Available via* CanTrcv.h

otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

source referenced in CanTrcvWakeupSourceRef.⌋()

<span id="page-45-0"></span>**8.3.13 CanTrcv\_SetPNActivationState** 

*Name* CanTrcv\_SetPNActivationState

**[SWS\_CanTrcv\_00219]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Activation State

⌋()

E\_NOT\_OK. ⌋()

*Service* 

*Syntax*

*Service ID [hex]* 0x0f

*Parameters* 

*Parameters* 

*(inout)* None

*Parameters* None

*(in)*

46 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

PN\_ENABLED: PN wakeup functionality in CanTrcv shall be enabled. PN\_DIABLED: PN wakeup functionality in CanTrcv shall

*Return value* Std\_ReturnType E\_OK: API call has been accepted

*Description* Service is called by underlying CANIF in case a wake up interrupt is detected.

**[SWS\_CanTrcv\_00144]** ⌈ If development error detection for the module CanTrcv is enabled: If called before the CanTrcv module has been initialized, the function CanTrcv\_CheckWakeup shall raise the development error CANTRCV\_E\_UNINIT

**[SWS\_CanTrcv\_00145]** ⌈ If development error detection for the module CanTrcv is enabled: If called with an invalid Transceiver number, the function CanTrcv\_CheckWakeup shall raise the development error CANTRCV\_E\_INVALID\_TRANSCEIVER otherwise (if DET is disabled) return

**[SWS\_CanTrcv\_00146]** ⌈ If supported by hardware, CanTrcv\_CheckWakeup shall validate whether there has been a wake up due to transceiver activity and if TRUE, reporting shall be done to EcuM via API EcuM\_SetWakeupEvent with the wakeup

> Std\_ReturnType CanTrcv\_SetPNActivationState ( CanTrcv\_PNActivationType ActivationState

> > be disabled.

E\_NOT\_OK: API call has not been accepted

E\_OK: Will be returned, if the PN has been changed to the requested configuration. E\_NOT\_OK: Will be returned, if the PN configuration change has

failed. The previous configuration has not been changed.

The API configures the wake-up of the transceiver for Standby and Sleep Mode: Either the CAN transceiver is woken up by a remote wake-up pattern (standard CAN

wake-up) or by the configured remote wake-up frame.

CANTRCV\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

Std\_ReturnType CanTrcv\_CheckWakeFlag (

**[SWS\_CanTrcv\_00220]** ⌈ If development error detection for the module CanTrcv is enabled: If called before the CanTrcv module has been initialized, the function CanTrcv\_SetPNActivationState shall raise the development error

**[SWS\_CanTrcv\_00221]** ⌈ CanTrcv shall enable the PN wakeup functionality when function CanTrcv\_SetPNActivationState is called with ActivationState=

**[SWS\_CanTrcv\_00222]** ⌈ CanTrcv shall disable the PN wakeup functionality when function CanTrcv\_SetPNActivationState is called with ActivationState=

*(out)*

*Description*

⌋()

*Return value* Std\_Return-

*Available via* CanTrcv.h

Type

PN\_ENABLED and return E\_OK. ⌋()

PN\_DISABLED and return E\_OK. ⌋()

<span id="page-46-0"></span>**8.3.14 CanTrcv\_CheckWakeFlag** 

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Service Name* CanTrcv\_CheckWakeFlag

uint8 Transceiver

*Parameters (in)* Transceiver CAN transceiver ID.

**[SWS\_CanTrcv\_00223]**⌈

*Service ID [hex]* 0x0e

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

*Syntax*

*Parameters* 

*Parameters* 

47 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

*Description* Requests to check the status of the wakeup flag from the transceiver hardware.

wakeup flag has not been accepted.

E\_OK: Will be returned, if the request for checking the wakeup flag has been accepted. E\_NOT\_OK: Will be returned, if the request for checking the

*Available via* CanTrcv.h

⌋()

E\_NOT\_OK.⌋()

*Syntax*

<span id="page-47-0"></span>**8.3.15 CanTrcv\_DeInit**

**[SWS\_CanTrcv\_91001]**⌈

*Service Name* CanTrcv\_DeInit

*Service ID [hex]* 0x10

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* CanTrcv.h

⌋(SRS\_Can\_01108, SRS\_BSW\_00336)

with a new configuration sequence

es.⌋(SRS\_Can\_01108)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Description* De-initializes the CanTrcv module.

nected CAN transceivers based on their de-initialization sequenc-

hardware to the state NOT\_ACTIVE.⌋(SRS\_Can\_01108)

48 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**[SWS\_CanTrcv\_91002]** ⌈The function CanTrcv\_DeInit shall de-initialize all the con-

**[SWS\_CanTrcv\_91003]** ⌈The function CanTrcv\_DeInit shall set the CAN transceiver

In the state NOT\_ACTIVE, the CAN transceiver hardware allows to be re-configured

**[SWS\_CanTrcv\_00224]** ⌈ CanTrcv shall inform the CanIf with the callback notification CanIf\_CheckTrcvWakeFlagIndication, that the wake flag of the CAN

**[SWS\_CanTrcv\_00225]** ⌈ If development error detection is enabled for the module CanTrcv: If called with an invalid transceiver ID Transceiver, the function CanTrcv\_CheckWakeFlag shall raise the development error CANTRCV\_E\_INVALID\_TRANSCEIVER otherwise (if DET is disabled) return

void CanTrcv\_DeInit (

Transceiver with the corresponding TransceiverId has been checked.⌋()

 void )

**[SWS\_CanTrcv\_91004]** ⌈ If there is no/incorrect communication towards the trans-

For Eg., there are different transceiver types and different access ways (port connection, SPI). This development error should be signaled if you detect any miscommunication with your hardware. Depending on connection type and depending on your transceiver hardware you may not run in situations where you have to signal this er-

**[SWS\_CanTrcv\_91005]** ⌈ If development error detection for the CanTrcv module is

This chaper lists all functions provided by the CanTrcv module and called directly by

ceiver, the function CanTrcv\_DeInit shall report the runtime error

enabled: The function CanTrcv\_DeInit shall raise the error

ror. ⌋(SRS\_BSW\_00369)

⌋(SRS\_BSW\_00369)

<span id="page-48-0"></span>**8.4 Scheduled functions**

<span id="page-48-1"></span>**8.4.1 CanTrcv\_MainFunction**

**[SWS\_CanTrcv\_00013]**⌈

*Service ID [hex]* 0x06

(if configured).

⌋(SRS\_BSW\_00343)

Software Scheduler.

*Syntax*

the Basic Software Module Scheduler.

*Service Name* CanTrcv\_MainFunction

*Available via* SchM\_CanTrcv.h

SRS\_Can\_01109, SRS\_Can\_01110)

 void )

STANDBY and SLEEP for wake up events.

See configuration parameter CanTrcvWakeUpSupport.

CANTRCV\_E\_NO\_TRCV\_CONTROL code to the Default Error Tracer.

CANTRCV\_E\_TRCV\_NOT\_STANDBY if the transceiver is not in mode CANTRCV\_TRCVMODE\_STANDBY or CANTRCV\_TRCVMODE\_SLEEP.

void CanTrcv\_MainFunction (

⌋(SRS\_BSW\_00310, SRS\_BSW\_00369, SRS\_BSW\_00373, SRS\_BSW\_00406,

*Description* Service to scan all busses for wake up events and perform these event.

SRS\_BSW\_00424, SRS\_BSW\_00428, SRS\_BSW\_00171, SRS\_BSW\_00172, SRS\_Can\_01097,

The CAN bus transceiver driver may have cyclic jobs like polling for wake up events

**[SWS\_CanTrcv\_00112]** ⌈ The CanTrcv\_MainFunction shall scan all busses in

This function shall set a wake-up event flag to perform these events.

According to [SRS\_BSW\_00424], main processing functions shall be allocated by basic tasks. No special call order to be kept. This function is directly called by Basic

49 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

<span id="page-49-0"></span>**8.4.2 CanTrcv\_MainFunctionDiagnostics**

*Service Name* CanTrcv\_MainFunctionDiagnostics

 void )

accordingly.

*Available via* SchM\_CanTrcv.h

<span id="page-49-1"></span>**8.5 Call-back notifications**

<span id="page-49-2"></span>**8.6 Expected Interfaces**

<span id="page-49-3"></span>**8.6.1 Mandatory Interfaces**

lower layer modules.

the module.

void CanTrcv\_MainFunctionDiagnostics (

*Description* Reads the transceiver diagnostic status periodically and sets product/development

**[SWS\_CanTrcv\_00204]** ⌈ The cyclic function CanTrcv\_MainFunctionDiagnostics shall read the transceiver status periodi-

**[SWS\_CanTrcv\_00205]** ⌈ The cyclic function CanTrcv\_MainFunctionDiagnostics shall exist only if CanTrcvBusErrFlag

<span id="page-49-4"></span>**[SWS\_CanTrcv\_00206]** ⌈If configured and supported by hardware: if the BUSERR flag reported from BSW is set, function CanTrcv\_MainFunctionDiagnostics shall call the API Dem\_SetEventStatus with parameters EventId as CANTRCV\_E\_BUS\_ERROR and EventStatus as DEM\_EVENT\_STATUS\_FAILED.

<span id="page-49-5"></span>**[SWS\_CanTrcv\_00227]** ⌈If configured and supported by hardware: if the BUSERR flag reported from BSW is reset, function CanTrcv\_MainFunctionDiagnostics shall call the API Dem\_SetEventStatus with parameters EventId as CANTRCV\_E\_BUS\_ERROR and EventStatus as DEM\_EVENT\_STATUS\_PASSED.⌋

Since the CanTrcv is a driver module, it doesn't provide any callback functions for

⌋(SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

(SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

This chapter lists all functions the module CanTrcv requires from other modules.

cally and report production/development errors accordingly. ⌋()

**[SWS\_CanTrcv\_00218]**⌈

*Syntax*

⌋()

= TRUE. ⌋()

*Service ID [hex]* 0x08

50 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

This chapter defines all interfaces which are required to fulfill the core functionality of

This service indicates a transceiver state transition referring to the corresponding CAN transceiver with the abstract CanIf Transceiver

This service indicates that the check of the transceiver's wake-up flag has been finished by the corresponding CAN transceiver with the abstract CanIf TransceiverId. This indication is used to cope with the

This service indicates that the transceiver has cleared the WufFlag referring to the corresponding CAN transceiver with the abstract Can

This service indicates that the transceiver is running in PN communication mode referring to the corresponding CAN transceiver

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/DemConfigSet/DemEventParameter/DemEventReporting

**[SWS\_CanTrcv\_00085]**⌈

*API Function Header* 

<span id="page-50-0"></span>**8.6.2 Optional Interfaces**

**[SWS\_CanTrcv\_00086]**⌈

*API Function Header* 

CanIf\_Trcv-ModeIndication

Det\_Report-

of the module.

CanIf\_Check-TrcvWakeFlag-Indication

CanIf\_ClearTrcv-

CanIf\_Confirm-PnAvailability

Dem\_SetEvent-

Dio\_Read-

Dio\_Read-

Dio\_Write-

Dio\_Write-

Status Dem.h

WufFlag-Indication

⌋()

*File Description*

Id.

*File Description*

If TransceiverId.

Det\_ReportError Det.h Service to report development errors.

Channel Dio.h Returns the value of the specified DIO channel.

Dio\_ReadPort Dio.h Returns the level of all channels of that port.

Channel Dio.h Service to set a level of a channel.

level.

Dio\_WritePort Dio.h Service to set a value of the port.

EcuM\_Set- EcuM.h Sets the wakeup event.

ChannelGroup Dio.h This Service reads a subset of the adjoining bits of a port.

CanIf\_ Can Trcv.h

CanIf\_ Can Trcv.h

CanIf\_ Can Trcv.h

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then this callout shall be called.

This chapter defines all interfaces which are required to fulfill an optional functionality

asynchronous transceiver communication.

with the abstract CanIf TransceiverId.

Type} == STANDARD\_REPORTING)

CanIf\_Can Trcv.h

51 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

ChannelGroup Dio.h Service to set a subset of the adjoining bits of a port to a specified

WakeupEvent

Icu\_Disable-

Icu\_Enable-

Spi\_Sync-

Tm\_Busy-

⌋()

Notification Icu.h This function disables the notification of a channel.

Transmit Spi.h Service to transmit data on the SPI bus

time.

instances of the container CanTrcvSpiSequence.

There are no configurable interfaces for CAN transceiver driver.

instances of the container CanTransceiverDIOAccess.

the asynchronous transceiver communication.

actly shall not be detailed further in this specification

<span id="page-51-0"></span>**8.6.3 Configurable interfaces**

Notification Icu.h This function enables the notification on the given channel.

Spi\_GetStatus Spi.h Service returns the SPI Handler/Driver software module status.

Spi\_ReadIB Spi.h Service for reading synchronously one or more data from an IB SPI

Spi\_SetupEB Spi.h Service to setup the buffers and the length of data for the EB SPI Handler/Driver Channel specified.

Spi\_WriteIB Spi.h Service for writing one or more data to an IB SPI Handler/Driver Channel specified by parameter.

Wait1us16bit Tm.h Performs busy waiting by polling with a guaranteed minimum waiting

check of the transceiver's wake-up flag has been finished by the corresponding CAN transceiver with the abstract CanIf TransceiverId. This indication is used to cope with

1. The interfaces of the SPI module are used by the CanTrcv module if there are

2. The interfaces of the DIO module are used by the CanTrcv module if there are

Note: If the Can transceiver is controlled via Dio/Spi, the Dio/Spi interfaces are required to fulfill the core functionality of the module. Which interfaces are needed ex-

Handler/Driver Channel specified by parameter.

52 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

<span id="page-52-0"></span>**9 Sequence diagram**

<span id="page-52-1"></span>**9.1 Wake up with valid validation**

sary.

transitions.

Manager.

53 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

The focus of the following diagrams is on the interaction between the CAN transceiver driver and the BSW modules CanIf, ComM, EcuM and Dio. Depending on the CAN transceiver hardware, one or more calls to Dio\_WriteChannels may be neces-

Depending on the transceiver hardware, there may be a need of wait states for some

For all wakeup related sequence diagrams please refer to chapter 9 of ECU State

<span id="page-53-0"></span>**9.2 Interaction with DIO module**

54 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

alt

[Start CAN Network]

«module» Dio

«module» CanTrcv

CanTrcv\_SetOpMode(CANIF\_TRCV\_MODE\_NORMAL)

alt

CanTrcv\_SetOpMode(CANIF\_TRCV\_MODE\_STANDBY)

Dio\_WriteChannel(Dio\_ChannelType, Dio\_LevelType)

Dio\_WriteChannel()

Dio\_WriteChannel(Dio\_ChannelType, Dio\_LevelType)

Dio\_WriteChannel()

Dio\_WriteChannel(Dio\_ChannelType, Dio\_LevelType)

Dio\_WriteChannel(Dio\_ChannelType, Dio\_LevelType)

Dio\_WriteChannel()

Dio\_WriteChannel()

Dio\_WriteChannel()

Dio\_WriteChannel(Dio\_ChannelType, Dio\_LevelType)

Dio\_WriteChannel()

Dio\_WriteChannel(Dio\_ChannelType, Dio\_LevelType)

CanTrcv\_SetOpMode(CANIF\_TRCV\_MODE\_SLEEP)

CanTrcv\_SetOpMode()

CanTrcv\_SetOpMode()

[Stop & Sleep CAN Network]

«module» CanIf

CanTrcv\_SetOpMode()

«module» EcuM

EcuM\_AL\_SwitchOff()

EcuM\_AL\_SwitchOff()

CanIf\_SetTrcvMode()

CanIf\_SetTrcvMode(CANIF\_TRCV\_MODE\_SLEEP)

CanSM\_RequestComMode()

ComM\_EcuM\_WakeUpIndication()

Integration Code

«module» ComM

ComM\_EcuM\_WakeUpIndication(NetworkHandleType)

«module» CanSM

CanSM\_RequestComMode(COMM\_FULL\_COMMUNICATION)

CanSM\_RequestComMode()

CanSM\_RequestComMode(COMM\_NO\_COMMUNICATION)

55 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

CanIf\_SetTrcvMode()

CanIf\_SetTrcvMode(CANIF\_TRCV\_MODE\_STANDBY)

CanIf\_SetTrcvMode()

CanIf\_SetTrcvMode(CANIF\_TRCV\_MODE\_NORMAL)

AUTOSAR CP R22-11

Comment:

set/reset HW ports()

set/reset HW ports()

Comment:

set/reset HW ports()

set/reset HW ports()

Comment:

set/reset HW ports()

set/reset HW ports()

CAN transceiver hardware is now in SLEEP mode. No transmitting or receiving possible. It's ready to wake up again

CAN transceiver hardware is now in STANDBY mode. No transmitting or receiving possible. It's ready to wake up again.

CAN transceiver hardware is now in NORMAL mode. It's ready to operate.

«Peripheral» ETH Hardware (PHY)

«module» Can

Ctrl == STARTED

SPI request is processed synchronously

Spi\_SyncTransmit(Sequence)

CanTrcv\_SetOpMode(Transceiver, CANIF\_TRCV\_MODE\_STANDBY): Std\_ReturnType

CanIf\_TrcvModeIndication(TransceiverId, CANIF\_TRCV\_MODE\_STANDBY)

Spi\_SyncTransmit(Sequence)

«module» CanTrcv

Trcv == NORMAL

CanTrcv\_ClearTrcvWufFlag(Transceiver)

CanIf\_ClearTrcvWufFlagIndication(TransceiverId)

Can\_SetControllerMode(Controller, CAN\_T\_STOP)

CanSM\_TransceiverModeIndication(TransceiverId, CANIF\_TRCV\_MODE\_STANDBY)

CanIf\_SetTrcvMode(TransceiverId, CANIF\_TRCV\_MODE\_STANDBY)

«module» CanIf

CanIf\_ClearTrcvWufFlag(TransceiverId)

CanSM\_MainFunction()

CanSM\_ClearTrcvWufFlagIndication(Transceiver)

CanIf\_SetControllerMode(ControllerId, CAN\_CS\_STOPPED)

<span id="page-55-0"></span>**9.3 De-Initialization (SPI Synchronous)**

«module» CanSM

CanSM mode == SilentCom

In CanSM buffered CtrlMode = CAN\_CS\_STOPPED

alt CanSM\_ClearTrcvWufFlagIndication() was called

see note [1]

(Please ignore everything below this Note. This i just for display purposes only.)

This diagram will be continued on the next page...

«module» EcuM

CanSM\_RequestComMode(NetworkA, NoCom)

[1] CanSm\_MainFunction() shall not return if response indication was called during request function. The next step in Shutdown sequence

-> Here CanSM\_ClearWufFlagIndication was called during CanSM\_ClearTrcvWufFlag -> next step in sequence

(CanIf\_SetControllerMode) shall be performed

shall directly be performed.

«module» ComM

ComM state == NoCom

56 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

AUTOSAR CP R22-11

«module» Can

«module» CanTrcv

If CanIf\_SetControllerMode(ControllerId, CANIF\_CS\_SLEEP) returns E\_NOT\_OK, the buffered CC state in CanSM is not changed to CANIF\_CS\_SLEEP

:CAN\_OK / CAN\_NOT\_OK

Can\_SetControllerMode(Controller, CAN\_T\_SLEEP)

CanTrcv\_CheckWakeFlag(Transceiver)

CanSM\_CheckTransceiverWakeFlagIndication(Transceiver)

CanSM\_CheckTransceiverWakeFlagIndication(Transceiver)

see note [1]

CanIf\_CheckTrcvWakeFlagIndication(TransceiverId)

see note [1] If Wake Flags are cleared, the

requirement

Clear Wake Flag via Spi\_SyncTransmit()

Read Wake Flag via Spi\_SyncTransmit()

see note [1]

CanIf\_CheckTrcvWakeFlagIndication(TransceiverId)

dominant level on RxD has to be cleared. -> OEM HW

«module» CanIf

alt CanSM\_TransceiverModeIndication was called with TransceiverMode == STANDBY

CanIf\_SetControllerMode(ControllerId, CANIF\_CS\_SLEEP)

CanIf\_CheckTrcvWakeFlag(TransceiverId)

«module» EcuM

This diagram is the continuation of the diagram on the previous page. (Please ignore everything above this Note. This is just for display purposes only.)

«module» CanSM

In CanSM buffered CtrlMode = CANIF\_CS\_SLEEP if E\_OK has been returned

[optional]:EcuM\_SetWakeupEvent(WuSourcePin)

EcuM\_SetWakeupEvent(WuSourceBus)

:E\_OK / E\_NOT\_OK

«module» ComM

alt Wakeup Source [bus (priority\_high)]

[pin (prio\_medium)]

[no wakeup (prio\_low)]

[E\_OK]

[E\_NOT\_OK]

[E\_NOT\_OK]

[E\_OK]

alt return value of SetCtrlMode (SLEEP)

alt return value of SetCtrlMode (SLEEP)

ComM\_BusSM\_ModeIndication(NetworkA, NoCom)

ComM\_CanSM\_ModeIndication(NetworkA, NoCom)

57 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

AUTOSAR CP R22-11

«module» Can

Spi\_AsyncTransmit(Sequence): Std\_ReturnType

Trcv == NORMAL Ctrl == STARTED

CanTrcv\_ClearTrcvWufFlag(Transceiver): Std\_ReturnType

CanIf\_ClearTrcvWufFlagIndication(TransceiverId)

see note [1]

Can\_SetControllerMode(Controller, CAN\_T\_STOP)

CanIf\_SetTrcvMode(TransceiverId, CANIF\_TRCV\_MODE\_STANDBY): Std\_ReturnType

CanSM\_TransceiverModeIndication(TransceiverId, CANIF\_TRCV\_MODE\_STANDBY)

see note [1]

CanIf\_TrcvModeIndication(TransceiverId, CANIF\_TRCV\_MODE\_STANDBY)

CanTrcv\_SetOpMode(Transceiver, CANIF\_TRCV\_MODE\_STANDBY): Std\_ReturnType

Spi\_AsyncTransmit(Sequence): Std\_ReturnType

«module» CanTrcv

«module» CanIf

CanSM\_MainFunction()

CanSM\_ClearTrcvWufFlagIndication(Transceiver)

CanIf\_ClearTrcvWufFlag(TransceiverId): Std\_ReturnType

CanIf\_SetControllerMode(ControllerId, CAN\_CS\_STOPPED)

CanSM\_MainFunction()

<span id="page-57-0"></span>**9.4 De-Initialization (SPI Asynchronous)**

CanSM\_RequestComMode(NetworkA, NoCom): Std\_ReturnType

«module» CanSM

CanSM mode == SilentCom

alt CanSM\_ClearTrcvWufFlagIndication() was called

In CanSM buffered CtrlMode = CAN\_CS\_STOPPED

In CanSM buffered Trcv Mode = CANIF\_TRCV\_MODE\_STANDBY

«module» EcuM

«module» ComM

ComM state == NoCom

[1] It could be checked via - Spi\_JobEndNotification() callback or - Spi\_GetSequenceResult() or - Spi\_ReadIB()

CanTrcv\_MainFunction().

SPI lines.

whether SPI request was successfully transmitted via

This could either be done in interrupt context or in

This diagram will be continued on the next page...

(Please ignore everything below this Note. This i just for display purposes only.)

58 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

AUTOSAR CP R22-11

«module» Can

«module» CanTrcv

If CanIf\_SetControllerMode(ControllerId, CANIF\_CS\_SLEEP) returns E\_NOT\_OK, the buffered CC state in CanSM is not

CanTrcv\_CheckWakeFlag(Transceiver): Std\_ReturnType

Can\_SetControllerMode(Controller, CAN\_T\_SLEEP)

:CAN\_OK / CAN\_NOT\_OK

see note [1]

see note [1] If Wake Flags are cleared, the

Clear Wake Flag via Spi\_AsyncTransmit()

Read Wake Flag via Spi\_AsyncTransmit()

see note [1]

CanIf\_CheckTrcvWakeFlagIndication(TransceiverId)

CanIf\_CheckTrcvWakeFlagIndication(TransceiverId)

dominant level on RxD has to be cleared. -> OEM HW requirement

changed to CANIF\_CS\_SLEEP

CanIf\_CheckTrcvWakeFlag(TransceiverId): Std\_ReturnType

CanSM\_CheckTransceiverWakeFlagIndication(Transceiver)

CanSM\_CheckTransceiverWakeFlagIndication(Transceiver)

«module» CanIf

alt CanSM\_TransceiverModeIndication was called with TransceiverMode == STANDBY

CanIf\_SetControllerMode(ControllerId, CANIF\_CS\_SLEEP)

«module» CanSM

In CanSM buffered CtrlMode = CANIF\_CS\_SLEEP if E\_OK has been returned

:E\_OK / E\_NOT\_OK

[optional]:EcuM\_SetWakeupEvent(WuSourcePin)

EcuM\_SetWakeupEvent(WuSourceBus)

«module» EcuM

This diagram is the continuation of the diagram on the previous page. (Please ignore everything above this Note. This is just for display purposes only.)

«module» ComM

alt Wakeup Source [bus (priority\_high)]

[pin (prio\_medium)]

[no wakeup (prio\_low)]

[E\_OK]

[E\_NOT\_OK]

[E\_OK]

[E\_NOT\_OK]

alt return value of SetCtrlMode (SLEEP)

alt return value of SetCtrlMode (SLEEP)

ComM\_BusSM\_ModeIndication(NetworkA, NoCom)

ComM\_CanSM\_ModeIndication(NetworkA, NoCom)

59 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

AUTOSAR CP R22-11

<span id="page-59-0"></span>**10 Configuration specification**

<span id="page-59-1"></span>**10.1 How to read this chapter**

CanTrcv.

*SWS\_BSWGeneral*

In general this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter 10.1 describes fundamentals.

Chapter [10.2](#page-60-0) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

**[SWS\_CanTrcv\_00231]** ⌈The Can Transceiver Driver module shall reject configurations with partition mappings which are not supported by the implementation. ⌋()

Chapter [10.2.1](#page-60-1) specifies published information of the module CanTrcv.

60 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

<span id="page-60-0"></span>**10.2Containers and configuration parameters**

ings of the parameters are described in preceding chapters.

COMPILE

CanTrcvGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

> CanTrcvConfigSet: EcucParamConfContainerDef

**SWS Item** [ECUC\_CanTrcv\_00192]

**Name Multiplicity Scope / Dependency**

+container

+container

**SWS Item** [ECUC\_CanTrcv\_00090]

<span id="page-60-2"></span>**10.2.2 CanTrcvGeneral**

**Module Name** CanTrcv

**Post-Build Variant Support** true

**Supported Config** 

**Included Containers**

ConfigSet <sup>1</sup>

CanTrcv: EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

**Variants**

**Container** 

CanTrcv-

CanTrcv-

<span id="page-60-1"></span>**10.2.1 CanTrcv**

The following chapters summarize all configuration parameters. The detailed mean-

**Description** Configuration of the CanTrcv (CAN Transceiver driver) module.

General <sup>1</sup> Container gives CAN transceiver driver basic information.

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

This container contains the configuration parameters and sub

CanTrcvChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanTrcvSPICommTimeout: EcucIntegerParamDef

CanTrcvSPICommRetries: EcucIntegerParamDef

min = 0 max = 100 defaultValue = 0

+parameter

+parameter

+subContainer

min = 0 max = 255 defaultValue = 0

containers of the AUTOSAR CanTrcv module.

61 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

AUTOSAR CP R22-11

CanTrcvAccess: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

+subContainer

CanTrcvPartialNetwork: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Specifies the InstanceId of this module instance. If only one instance is

present it shall have the Id 0.

**Container Name** CanTrcvGeneral

**SWS Item** [ECUC\_CanTrcv\_00152]

**Parameter Name** CanTrcvDevErrorDetect

**Type** EcucBooleanParamDef

**Parent Container** CanTrcvGeneral

**Description** Container gives CAN transceiver driver basic information.

**Parent Container** CanTrcv

**Configuration Parameters**

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanTrcvIndex

**Parent Container** CanTrcvGeneral

**Type** EcucIntegerParamDef

**SWS Item** [ECUC\_CanTrcv\_00184]

**Value Configuration Class**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Value Configuration** 

**Class**

**Range** 0 .. 255

**Description**

62 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**Link time** --

**Pre-compile time** X All Variants

**Post-build time** --

**Description** This parameter describes the period for cyclic call to CanTrcv\_Main FunctionDiagnostics. Unit is seconds.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** This parameter describes the period for cyclic call to CanTrcv\_Main

Function. Unit is seconds.

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanTrcv\_00187]

**Parent Container** CanTrcvGeneral

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Post-Build Variant Multiplicity** false

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanTrcv\_00186]

**Parent Container** CanTrcvGeneral

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Post-Build Variant Multiplicity** false

**Range** ]0 .. INF[

**Parameter Name** CanTrcvMainFunctionPeriod

**Range** ]0 .. INF[

**Parameter Name** CanTrcvMainFunctionDiagnosticsPeriod

63 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

None None

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Timer\_1us16bit 16 bit 1us timer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Type of the Time Service Predefined Timer.

**Multiplicity Configuration** 

**Value Configuration** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanTrcv\_00190]

**Type** EcucEnumerationParamDef

**Parameter Name** CanTrcvTimerType

**Parent Container** CanTrcvGeneral

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanTrcv\_00153]

**Parameter Name** CanTrcvVersionInfoApi

**Type** EcucBooleanParamDef

**Parent Container** CanTrcvGeneral

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Class**

**Class**

**Range**

64 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**Description** Switches version information API on and off. If switched off, function need

not be present in compiled code.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Informs whether wake up is supported by polling or not supported. In case no wake up is supported by the hardware, setting has to be NOT\_SUPPORTED. Only in the case of wake up supported by polling, function CanTrcv\_Main

**Link time** --

**Post-build time** --

**Description** Wait time for transceiver state changes in seconds.

**SWS Item** [ECUC\_CanTrcv\_00191]

**Parameter Name** CanTrcvWaitTime

**Parent Container** CanTrcvGeneral

**Type** EcucFloatParamDef

**Range** [0 .. 2.55E-4]

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanTrcv\_00154]

**Name** CanTrcvWakeUpSupport

**Container** CanTrcvGeneral

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter** 

**Description**

**Parent** 

**Default value** false

**Post-Build Variant Value** false

**Value Configuration** 

**Scope / Dependency** scope: local

**Class**

65 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

Function has to be present and to be invoked by the scheduler.

CANTRCV\_WAKEUP\_BY\_POLLING Wake up by polling

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

independent instance in each of the partitions.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: CanTrcvWakeupByBusUsed

CANTRCV\_WAKEUP\_NOT\_SUPPORTED Wake up is not supported

Maps the CAN transceiver driver to zero or multiple ECUC partitions to make the modules API available in this partition. The module will operate as an

**Multiplicity** 1

**Variant Value** false

**Range**

**Value** 

**Class**

**Post-Build** 

**Configuration** 

**Scope / Dependency**

**Description**

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Configuration** 

**Scope /** 

**No Included Containers**

**Dependency** scope: ECU

**Type** EcucEnumerationParamDef

scope: local

**SWS Item** [ECUC\_CanTrcv\_00193]

**Parameter Name** CanTrcvEcucPartitionRef

**Type** Reference to EcucPartition

**Parent Container** CanTrcvGeneral

66 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

+literal

+literal

CanTrcvDevErrorDetect: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

CanTrcvWakeUpSupport: EcucEnumerationParamDef

CanTrcvVersionInfoApi: EcucBooleanParamDef defaultValue = false

CanTrcvIndex: EcucIntegerParamDef min = 0 max = 255

> min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

CanTrcvTimerType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> CanTrcvWaitTime: EcucFloatParamDef

CanTrcvEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 0.000255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+reference

<span id="page-66-0"></span>**10.2.3 CanTrcvConfigSet**

**Parent** CanTrcv

**Container** 

**SWS Item** [ECUC\_CanTrcv\_00173]

**Name** CanTrcvConfigSet

CanTrcvMainFunctionPeriod: EcucFloatParamDef

CanTrcvMainFunctionDiagnosticsPeriod: EcucFloatParamDef

CanTrcvGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

> EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+literal

+literal

None: EcucEnumerationLiteralDef

Timer\_1us16bit: EcucEnumerationLiteralDef

67 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

AUTOSAR CP R22-11

CANTRCV\_WAKEUP\_BY\_POLLING: EcucEnumerationLiteralDef

CANTRCV\_WAKEUP\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

**Description** This container contains the configuration parameters and sub containers of the

Indicates the maximum number of communication retries in case of a failed SPI communication (applies both to timed out communication and to errors/NACK in the response data). If configured value is '0', no retry is allowed (communication

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter exists only if atleast one SPI Sequence is

Indicates the maximum time allowed to the CanTrcv for replying (either positively or negatively) to a SPI command. Timeout is configured in milliseconds. Timeout value of '0' means that no specific timeout is to be used by CanTrcv and the

AUTOSAR CanTrcv module.

is expected to succeed at first try).

referenced in CanTrcvSpiSequence.

**Container**

**Parameter** 

**Description**

**Multiplicity** 1

**Default value** 0

**Variant Value** true

**Post-Build** 

**Configuration** 

**Scope / Dependency**

**Parameter** 

**Description**

**Multiplicity** 1

**Range** 0 .. 100

**Parent** 

**Value** 

**Class**

**Range** 0 .. 255

**Parent** 

**Configuration Parameters**

**SWS Item** [ECUC\_CanTrcv\_00175]

**Name** CanTrcvSPICommRetries

**Container** CanTrcvConfigSet

**Type** EcucIntegerParamDef

scope: local

**SWS Item** [ECUC\_CanTrcv\_00174]

**Name** CanTrcvSPICommTimeout

**Container** CanTrcvConfigSet

**Type** EcucIntegerParamDef

68 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

communication is executed at the best of the SPI HW capacity.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Channel 1..\* Container gives CAN transceiver driver information about a single

**Description** Container gives CAN transceiver driver information about a single CAN

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

transceiver (channel).

**Description** Unique identifier of the CAN Transceiver Channel.

CAN transceiver (channel).

dependency: This parameter exists only if atleast one SPI Sequence is

**Default value** 0

**Variant Value** true

**Post-Build** 

**Configuration** 

**Scope / Dependency**

**Included Containers**

<span id="page-68-0"></span>**10.2.4 CanTrcvChannel**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration** 

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 255

**Class**

**Container** 

CanTrcv-

scope: local

**Name Multiplicity Scope / Dependency**

**SWS Item** [ECUC\_CanTrcv\_00143]

**SWS Item** [ECUC\_CanTrcv\_00155]

**Parameter Name** CanTrcvChannelId

**Parent Container** CanTrcvChannel

**Container Name** CanTrcvChannel

**Parent Container** CanTrcvConfigSet

referenced in CanTrcvSpiSequence.

**Value** 

**Class**

69 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Shall the related CAN transceiver channel be used?

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** true

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanTrcv\_00097]

**Type** EcucBooleanParamDef

**Parent Container** CanTrcvChannel

**Parameter Name** CanTrcvControlsPowerSupply

**Value Configuration Class**

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Value Configuration** 

**Scope /** scope: local

**Class**

**SWS Item** [ECUC\_CanTrcv\_00096]

**Parameter Name** CanTrcvChannelUsed

**Type** EcucBooleanParamDef

**Parent Container** CanTrcvChannel

70 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Description** Is ECU power supply controlled by this transceiver? TRUE = Controlled by transceiver. FALSE = Not controlled by transceiver.

Indicates whether the HW supports the selective wake-up function

Selective wakeup functionality is not available in transceiver

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

dependency: CanTrcvWakeUpSupport

**Description** State of CAN transceiver after call to CanTrcv\_Init.

TRUE = Selective wakeup feature is supported by the transceiver FALSE =

CANTRCV\_OP\_MODE\_SLEEP Sleep operation mode

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

CANTRCV\_OP\_MODE\_STANDBY Standby operation mode

**Dependency**

**Description**

**Value** 

**Class**

**Range**

**Configuration** 

**Dependency**

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope /** 

**SWS Item** [ECUC\_CanTrcv\_00160]

**Parameter Name** CanTrcvHwPnSupport

**Type** EcucBooleanParamDef

scope: local

**SWS Item** [ECUC\_CanTrcv\_00146]

**Type** EcucEnumerationParamDef

**Parameter Name** CanTrcvInitState

**Parent Container** CanTrcvChannel

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanTrcv\_00147]

**Parameter Name** CanTrcvMaxBaudrate

**Value Configuration Class**

**Parent Container** CanTrcvChannel

71 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

Indicates the data transfer rate in kbps. Maximum data transfer rate in kbps for transceiver hardware type. Only used for validation purposes. This value can be

Is wake up by bus supported? If CAN transceiver hardware does not support wake up by bus value is always FALSE. If CAN transceiver hardware supports wake up by bus value is TRUE or FALSE depending whether it is used or not.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

TRUE = Is used. FALSE = Is not used.

**Parent Container** CanTrcvChannel

**Type** EcucIntegerParamDef

used by configuration tools.

**Description**

**Post-Build** 

**Configuration** 

**Description**

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Configuration** 

**Multiplicity** 0..1

**Default value** false

**Variant Value** false

**Scope /** 

**Dependency** scope: local

**SWS Item** [ECUC\_CanTrcv\_00148]

**Type** EcucBooleanParamDef

false

**Parent Container** CanTrcvChannel

**Parameter Name** CanTrcvWakeupByBusUsed

**Value** 

**Class**

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Range** 0 .. 20000

72 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Maps the CAN transceiver channel to zero or one ECUC partitions. The ECUC partition referenced is a subset of the ECUC partitions where the CAN

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Scope / Dependency**

**Description**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Class**

**Configuration** 

**Scope /** 

**Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration** 

**SWS Item** [ECUC\_CanTrcv\_00185]

**Parameter Name** CanTrcvIcuChannelRef

wakeups.

**Type** Symbolic name reference to IcuChannel

**Parent Container** CanTrcvChannel

scope: local

**Parameter Name** CanTrcvChannelEcucPartitionRef

**SWS Item** [ECUC\_CanTrcv\_00194]

**Type** Reference to EcucPartition

**Parent Container** CanTrcvChannel

dependency: CanTrcvWakeUpSupport

transceiver driver is mapped to.

73 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**Link time** --

**Pre-compile time** X All Variants

**Description** Reference to the IcuChannel to enable/disable the interrupts for

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

Symbolic name reference to specify the wakeup sources that should be used in the calls to EcuM\_SetWakeupEvent as specified in SWS\_CanTrcv\_00183

This reference is mandatory if the HW supports POR or SYSERR flags

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Symbolic name reference to specify the wakeup sources that should be used in the calls to EcuM\_SetWakeupEvent as specified in SWS\_CanTrcv\_00183

This reference is mandatory if the HW supports POR or SYSERR flags

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Value Configuration Class**

**SWS Item** [ECUC\_CanTrcv\_00181]

**Parent Container** CanTrcvChannel

**Parameter Name** CanTrcvPorWakeupSourceRef

and SWS\_CanTrcv\_00184.

**Type** Symbolic name reference to EcuMWakeupSource

**Scope / Dependency**

**Description**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Configuration** 

**Description**

**Multiplicity** 0..1

**Scope /** 

**Dependency** scope: ECU

**SWS Item** [ECUC\_CanTrcv\_00182]

**Parent Container** CanTrcvChannel

**Parameter Name** CanTrcvSyserrWakeupSourceRef

and SWS\_CanTrcv\_00184

**Type** Symbolic name reference to EcuMWakeupSource

74 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Reference to a wakeup source in the EcuM configuration.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

dependency: CanTrcvWakeupByBusUsed

This reference is only needed if CanTrcvWakeupByBusUsed is

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Configuration** 

**Description**

**Class**

**Scope /** 

**Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Name Multiplicity Scope / Dependency**

**Multiplicity Configuration** 

**Value Configuration Class**

**Included Containers**

**Container** 

**SWS Item** [ECUC\_CanTrcv\_00177]

**Parent Container** CanTrcvChannel

**Parameter Name** CanTrcvWakeupSourceRef

true.

**Type** Symbolic name reference to EcuMWakeupSource

75 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

CanTrcv- 1 Container gives CanTrcv Driver information about access to a single

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

This container is specified in the SWS CAN XL Transceiver Driver and represents a CAN XL transceiver channel. If this container is present, the CAN transceiver will provide the extended CanXLTrcv

Access CAN transceiver.

specific error references.

**[SWS\_CanTrcv\_00233]** ⌈ The ECUC partitions referenced by CanTrcvChannelEcucPartitionRef shall be a subset of the ECUC partitions referenced by

[**SWS\_CanTrcv\_CONSTR\_00235**]⌈ If CanTrcvEcucPartitionRef references one or more ECUC partitions, CanTrcvChannelEcucPartitionRef shall have a multiplicity of

**[SWS\_CanTrcv\_00234]** ⌈ CanTrcvChannel and CanController of one communication

API.

one and reference one of these ECUC partitions as well.⌋()

channel shall all reference the same ECUC partition.⌋()

PartialNetwork 0..1 Container gives CAN transceiver driver information about the configuration of Partial Networking functionality.

0..1

CanTrcvDem-

Event-Parameter-Refs

CanTrcv-

CanXLTrcv-

Channel 0..1

CanTrcvEcucPartitionRef.⌋()

76 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

CANTRCV\_OP\_MODE\_STANDBY: EcucEnumerationLiteralDef

EcuMWakeupSource: EcucParamConfContainerDef

+destination

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 32

IcuChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

+destination

CANTRCV\_E\_BUS\_ERROR: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanTrcvWakeupByBusUsed: EcucBooleanParamDef

CanTrcvControlsPowerSupply: EcucBooleanParamDef

CanTrcvMaxBaudrate: EcucIntegerParamDef

CanTrcvAccess: EcucChoiceContainerDef

CanTrcvPartialNetwork: EcucParamConfContainerDef

CanTrcvWakeupSourceRef: EcucReferenceDef

+reference +destination

CanTrcvPorWakeupSourceRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true CanTrcvSyserrWakeupSourceRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true CanTrcvIcuChannelRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

CanTrcvDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination +reference

CanTrcvChannelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CanXLTrcvChannel: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTrcvInitState: EcucEnumerationParamDef

CanTrcvChannelUsed: EcucBooleanParamDef

CanTrcvChannelId: EcucIntegerParamDef symbolicNameValue = true max = 255

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = true

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

defaultValue = false

upperMultiplicity = 1 lowerMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+subContainer

+subContainer

+reference

+subContainer

+subContainer

min = 0 max = 20000 CANTRCV\_OP\_MODE\_SLEEP: EcucEnumerationLiteralDef

+literal

+literal

CanTrcvChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

77 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

+reference

+destination

<span id="page-77-0"></span>**10.2.5 CanTrcvAccess**

**Choice Container** 

**Container Choices**

DioAccess 0..1

SpiAccess 0..1

CanTrcvAccess: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

**Container** 

CanTrcv-

CanTrcv-

**SWS Item** [ECUC\_CanTrcv\_00101]

**Name Multiplicity Scope / Dependency**

transceiver.

container.

CanTrcvDioAccess: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

+choice

<span id="page-77-1"></span>**10.2.6 CanTrcvDioAccess**

**Name** CanTrcvDioAccess

**Container** CanTrcvAccess

**Container** 

**Description**

**Parent** 

**SWS Item** [ECUC\_CanTrcv\_00145]

CanTrcvSpiAccess: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

of this container.

**Name** CanTrcvAccess

**Parent Container** CanTrcvChannel

78 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**Description** Container gives CanTrcv Driver information about access to a single CAN

Container gives CAN transceiver driver information about accessing ports and port pins. In addition relation between CAN transceiver hardware pin names and Dio port access information is given. If a CAN transceiver hardware has no Dio interface, there is no instance of this

Container gives CAN transceiver driver information about accessing Spi. If a CAN transceiver hardware has no Spi interface, there is no instance

+reference

+reference

+parameter

+parameter

CanTrcvSpiSequence: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

Container gives CAN transceiver driver information about accessing ports and port pins. In addition relation between CAN transceiver hardware pin names and Dio port access information is given. If a CAN transceiver hardware has no Dio interface,

+subContainer

+subContainer

CanTrcvDioChannelAccess: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R22-11

CanTrcvSpiSequenceName: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \* requiresSymbolicNameValue = true

CanTrcvSpiAccessSynchronous: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CanTrcvHardwareInterfaceName: EcucStringParamDef

CanTrcvDioSymNameRef: EcucChoiceReferenceDef

there is no instance of this container.

**Container Name Multiplicity Scope / Dependency**

<span id="page-78-0"></span>**10.2.7 CanTrcvDioChannelAccess**

**Parent Container** CanTrcvDioAccess

**SWS Item** [ECUC\_CanTrcv\_00150]

**Container** CanTrcvDioChannelAccess

**Type** EcucStringParamDef

**Name** CanTrcvHardwareInterfaceName

**Configuration Parameters**

**Parameter** 

**Description**

**Multiplicity** 1

**Default value** --

**Expression** --

**Variant Value** false

**Scope /** scope: local

**Regular** 

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Parent** 

**SWS Item** [ECUC\_CanTrcv\_00157]

**Container Name** CanTrcvDioChannelAccess

Access 1..\* Container gives DIO channel access by single Can transceiver channel.

**Description** Container gives DIO channel access by single Can transceiver channel.

appropriate CAN transceiver hardware.

CAN transceiver hardware interface name. It is typically the name of a pin. From a Dio point of view it is either a port, a single channel or a channel group. Depending on this fact either CANTRCV\_DIO\_PORT\_SYMBOLIC\_NAME or CANTRCV\_DIO\_CHANNEL\_SYMBOLIC\_NAME or CANTRCV\_DIO\_CHANNEL\_ GROUP\_SYMBOLIC\_NAME shall reference a Dio configuration. The CAN transceiver driver implementation description shall list up this name for the

**Configuration Parameters**

**Included Containers**

CanTrcvDioChannel-

79 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

Choice Reference to a DIO Port, DIO Channel or DIO Channel Group. This reference replaces the CANTRCV\_DIO\_PORT\_SYM\_NAME, CANTRCV\_DIO\_ CHANNEL\_SYM\_NAME and CANTRCV\_DIO\_GROUP\_SYM\_NAME references

**Dependency**

**Parent** 

**Description**

**Post-Build** 

**Configuration** 

**Scope / Dependency**

**Container** 

**Parent** 

**No Included Containers**

<span id="page-79-0"></span>**10.2.8 CanTrcvSpiAccess**

**Name** CanTrcvSpiAccess

**Container** CanTrcvAccess

**Configuration Parameters**

1..\*

**Included Containers**

**Container** 

CanTrcv-Spi-Sequence

**SWS Item** [ECUC\_CanTrcv\_00183]

**Name Multiplicity Scope / Dependency**

**Value** 

**Class**

**Multiplicity** 1

**Variant Value** false

**SWS Item** [ECUC\_CanTrcv\_00149]

**Parameter Name** CanTrcvDioSymNameRef

**Container** CanTrcvDioChannelAccess

in the Can Trcv SWS.

**Type** Choice reference to [ DioChannel, DioChannelGroup, DioPort ]

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

80 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**Description** Container gives CAN transceiver driver information about accessing Spi. If a CAN

transceiver hardware has no Spi interface, there is no instance of this container.

Container gives CAN transceiver driver information about one SPI sequence. One SPI sequence used by CAN transceiver driver is in exclusive use for it. No other driver is allowed to access this sequence. CAN transceiver driver may use one sequence to access n CAN

transceiver hardwares chips of the same type or n sequences are used to access one single CAN transceiver hardware chip. If a CAN transceiver hardware has no SPI interface, there is no instance of this

Container gives CAN transceiver driver information about one SPI sequence. One SPI sequence used by CAN transceiver driver is in exclusive use for it. No other driver is allowed to access this sequence. CAN transceiver driver may use one sequence to access n CAN transceiver hardwares chips of the same type or n sequences are used to access one single CAN transceiver hardware chip. If a CAN transceiver hardware has no SPI interface, there is no instance of this container.

This parameter is used to define whether the access to the Spi sequence

true: SPI access is synchronous. false: SPI access is asynchronous.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

container.

<span id="page-80-0"></span>**10.2.9 CanTrcvSpiSequence**

**Container** 

**Description**

**Description**

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Parent** 

**SWS Item** [ECUC\_CanTrcv\_00144]

**Name** CanTrcvSpiSequence

**Container** CanTrcvSpiAccess

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** false

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**SWS Item** [ECUC\_CanTrcv\_00176]

**Parent Container** CanTrcvSpiSequence

**Type** EcucBooleanParamDef

**Parameter Name** CanTrcvSpiAccessSynchronous

is synchronous or asynchronous.

81 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

dependency: SpiSequence

**SWS Item** [ECUC\_CanTrcv\_00151]

**Parent Container** CanTrcvSpiSequence

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

.

**Parameter Name** CanTrcvSpiSequenceName

**Description** Reference to a Spi sequence configuration container.

**Type** Symbolic name reference to SpiSequence

82 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

CanTrcvSpiSequenceName: EcucReferenceDef

+reference +destination

requiresSymbolicNameValue = true

CanTrcvDioSymNameRef: EcucChoiceReferenceDef

+reference

<span id="page-82-0"></span>**10.2.10 CanTrcvDemEventParameterRefs**

vendor-specific error references.

**SWS Item** [ECUC\_CanTrcv\_00189]

**Parameter Name** CANTRCV\_E\_BUS\_ERROR

**Parent Container** CanTrcvDemEventParameterRefs

error has occurred.

**Type** Symbolic name reference to DemEventParameter

**Name** CanTrcvDemEventParameterRefs

**SWS Item** [ECUC\_CanTrcv\_00188]

**Container** CanTrcvChannel

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant** false

lowerMultiplicity = 0 upperMultiplicity = \*

CanTrcvDioAccess: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

**Container** 

**Description**

**Parent** 

CanTrcvDioChannelAccess: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanTrcvSpiSequence: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

83 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**Description** Reference to the DemEventParameter which shall be issued when bus

AUTOSAR CP R22-11

SpiSequence: EcucParamConfContainerDef

DioChannelGroup: EcucParamConfContainerDef

DioPort: EcucParamConfContainerDef

DioChannel: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 0

upperMultiplicity = \* lowerMultiplicity = 1

upperMultiplicity = \* lowerMultiplicity = 0

+destination

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

+subContainer

+subContainer

+destination

+destination

upperMultiplicity = \* lowerMultiplicity = 1

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Container gives CAN transceiver driver information about the configuration of

dependency: DEM

Partial Networking functionality.

**Description** Indicates the data transfer rate in kbps.

**SWS Item** [ECUC\_CanTrcv\_00169]

**Parent Container** CanTrcvPartialNetwork

**Type** EcucIntegerParamDef

**Parameter Name** CanTrcvBaudRate

**Multiplicity**

**Class**

**Class**

**Container** 

**Parent** 

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration** 

**No Included Containers**

**Scope / Dependency** scope: ECU

<span id="page-83-0"></span>**10.2.11 CanTrcvPartialNetwork SWS Item** [ECUC\_CanTrcv\_00161]

**Name** CanTrcvPartialNetwork

**Container** CanTrcvChannel

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**Range** 0 .. 12000

84 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**Value Configuration Pre-compile time** X VARIANT-PRE-COMPILE

**Class Link time** X VARIANT-LINK-TIME

scope: local

**SWS Item** [ECUC\_CanTrcv\_00171]

**Parameter Name** CanTrcvBusErrFlag

**Parent Container** CanTrcvPartialNetwork

**Type** EcucBooleanParamDef

explicitly not wanted.

**Scope / Dependency**

**Description**

**Post-Build** 

**Configuration** 

**Scope /** 

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** true

**Value** 

**Class**

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_CanTrcv\_00164]

**Parent Container** CanTrcvPartialNetwork

**Type** EcucBooleanParamDef

**Parameter Name** CanTrcvPnCanIdIsExtended

**Value** 

**Class**

**Multiplicity** 1

**Default value** false

**Variant Value** true

**Post-build time** X VARIANT-POST-BUILD

dependency: Although WUF with DLC=0 is technically possible, it is

Indicates if the Bus Error (BUSERR) flag is managed by the BSW. This flag is set if a bus failure is detected by the transceiver. TRUE = Supported by

transceiver and managed by BSW. FALSE = Not managed by BSW.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** Indicates whether extended or standard ID is used. TRUE = Extended Can identifier is used. FALSE = Standard Can identifier is used

**Post-build time** X VARIANT-POST-BUILD

85 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Indicates whether the selective wake-up function is enabled or disabled in

TRUE = Selective wakeup feature is enabled in the transceiver hardware FALSE = Selective wakeup feature is disabled in the transceiver hardware

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope /** 

**Description**

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** true

**Scope /** 

**Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanTrcv\_00162]

**SWS Item** [ECUC\_CanTrcv\_00163]

**Parameter Name** CanTrcvPnFrameCanId

**Parent Container** CanTrcvPartialNetwork

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Description** CAN ID of the Wake-up Frame (WUF).

**Value** 

**Class**

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_CanTrcv\_00172]

**Parameter Name** CanTrcvPnEnabled

**Parent Container** CanTrcvPartialNetwork

**Type** EcucBooleanParamDef

HW.

86 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** CanTrcvPnFrameCanIdMask

**Description** ID Mask for the selective activation of the transceiver. It is used to enable

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

Description: Indicates if the Power On Reset (POR) flag is available and is

TRUE = Supported by Hardware. FALSE = Not supported by Hardware

**Post-build time** X VARIANT-POST-BUILD

Frame Wake-up (WUF) on a group of IDs.

**Parent Container** CanTrcvPartialNetwork

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 8

**Default value** --

**Value Configuration Class**

**Description**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanTrcv\_00170]

**Parameter Name** CanTrcvPowerOnFlag

**Parent Container** CanTrcvPartialNetwork

**SWS Item** [ECUC\_CanTrcv\_00168]

**Parameter Name** CanTrcvPnFrameDlc

**Parent Container** CanTrcvPartialNetwork

**Type** EcucIntegerParamDef

**Description** Data Length of the Wake-up Frame (WUF).

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**Value Configuration** 

**Class**

87 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

managed by the transceiver.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

received Wake-up Frame (WUF).

**Post-build time** X VARIANT-POST-BUILD

Defines data payload mask to be used on the received payload in order to determine if the transceiver must be woken up by the

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** true

**Value Configuration** 

**Included Containers**

CanTrcvPnFrame-DataMaskSpec 0..8

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**Class**

**Type** EcucBooleanParamDef

88 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

CanTrcvPnFrameCanIdMask: EcucIntegerParamDef

CanTrcvPnFrameCanId: EcucIntegerParamDef

CanTrcvPnCanIdIsExtended: EcucBooleanParamDef

CanTrcvPnFrameDataMaskSpec: EcucParamConfContainerDef

> CanTrcvPnFrameDlc: EcucIntegerParamDef

CanTrcvBaudRate: EcucIntegerParamDef

CanTrcvPowerOnFlag: EcucBooleanParamDef

CanTrcvBusErrFlag: EcucBooleanParamDef

CanTrcvPnEnabled: EcucBooleanParamDef

defaultValue = false

defaultValue = false

defaultValue = false

min = 0 max = 8

+parameter

+parameter

<span id="page-88-0"></span>**10.2.12 CanTrcvPnFrameDataMaskSpec**

**Name** CanTrcvPnFrameDataMaskSpec

**SWS Item** [ECUC\_CanTrcv\_00165]

**Container** CanTrcvPartialNetwork

**Container** 

**Parent** 

+parameter

+parameter

+parameter

+subContainer

min = 0 max = 12000

defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 8

min = 0 max = 4294967295

min = 0 max = 4294967295

+parameter

+parameter

+parameter

CanTrcvPartialNetwork: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

89 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**Description** Defines data payload mask to be used on the received payload in order to

determine if the transceiver must be woken up by the received Wake-up Frame

AUTOSAR CP R22-11

CanTrcvPnFrameDataMask: EcucIntegerParamDef

CanTrcvPnFrameDataMaskIndex: EcucIntegerParamDef

min = 0 max = 255

min = 0 max = 7

+parameter

+parameter

Defines the n byte (Byte0 = LSB) of the data payload mask to be used on the received payload in order to determine if the transceiver must be woken up by

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

(WUF).

**SWS Item** [ECUC\_CanTrcv\_00166]

**Type** EcucIntegerParamDef

**Parameter Name** CanTrcvPnFrameDataMask

**Parent Container** CanTrcvPnFrameDataMaskSpec

the received Wake-up Frame (WUF).

**Configuration Parameters**

**Description**

**Post-Build** 

**Configuration** 

**Scope /** 

**Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 7

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanTrcv\_00167]

**Type** EcucIntegerParamDef

**Parameter Name** CanTrcvPnFrameDataMaskIndex

**Parent Container** CanTrcvPnFrameDataMaskSpec

**Description** holds the position n in frame of the mask-part

**Value** 

**Class**

**Multiplicity** 1

**Default value** --

**Variant Value** true

**Range** 0 .. 255

90 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**No Included Containers**

<span id="page-90-0"></span>**10.3Published Information**

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral*

91 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver

<span id="page-91-0"></span>**11 Not applicable requirements**

SRS\_Can\_01138)

**[SWS\_CanTrcv\_NA\_00999]** ⌈ These requirements are not applicable to this specifi-

cation. ⌋ (SRS\_BSW\_00304, SRS\_BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00312, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00336, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00344, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00378, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00401, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00410, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00161, SRS\_BSW\_00164, SRS\_BSW\_00168, SRS\_Can\_01107,

92 of 92 Document ID 71: AUTOSAR\_SWS\_CANTransceiverDriver