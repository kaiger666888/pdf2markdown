Updated LinTrcv\_CheckWakeup

return values

(CONC\_639)

Final to published

Restricted initial state to

Editorial changes

function

Cleaned error codes

Cleaned error classification

MCALMulticoreDistribution

Changed Document Status from

Minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

LINTRCV\_TRCV\_MODE\_SLEEP

changes; For details please refer to

Development Error Tracer replaced

transceiver state change waits

 Change in GetVersionInfo API minor corrections / editorial

the ChangeDocumentation

with Default Error Tracer Standardized the initialization

Supports Time service for

**Document Title** Specification of LIN

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 257

Transceiver Driver

**Document Change History**

1 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

Added intimation to LinIf for wakeup

Modified header file structure and

Removed SWS\_LinTrcv\_00160

Removed chapter(s) on change

Removed SWS\_LinTrcv\_00141 and

LINTRCV\_E\_PARAM\_TRCV\_WAK

LINTRCV\_E\_PARAM\_TRCV\_OPM

Editorial Changes

by transceiver

Editorial changes

documentation

DET Errors

mandatory interfaces

SWS\_LinTrcv\_00118

EUP\_MODE and

ODE removed from SWS\_LinTrcv\_00050

 LINIF\_TRCV\_WU changed to LINTRCV\_WUMODE for LINIF\_TRCV\_WU\_ENABLE, LINIF\_TRCV\_WU\_DISABLE and

LINIF\_TRCV\_WU\_CLEAR

 Rework of header file structure Removal of specification items covered by the new SWS BSW

Update of wake-up validation

Several minor corrections (typos

to "local" or "ECU"

General Formal rework

(power-up)

and wordings)

 Rework of configuration parameter LinTrcvDioAccess and changed scope of configuration parameters

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

Literals changed names:

are introduced.

Y

Initial release

1. the imported LIN interface

parameters (from LINInterface) are removed, instead 3 local parameters

 LINIF\_TRCV\_MODE\_NORMAL -> LINTRCV\_TRCV\_MODE\_NORMAL LINIF\_TRCV\_MODE\_STANDBY -> LINTRCV\_TRCV\_MODE\_STANDB

 LINIF\_TRCV\_MODE\_SLEEP -> LINTRCV\_TRCV\_MODE\_SLEEP

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

3 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

**Disclaimer**

in writing from the publisher.

work.

4 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

<span id="page-6-0"></span>**1 Introduction**

ECU.

7 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

This specification specifies functionality, API and configuration of the module LIN transceiver driver. It is responsible to handle the LIN transceiver hardware on an

A LIN bus transceiver is a hardware device. It is the interface between LIN protocol controller and physical LIN bus. On one hand the transmit data stream of a LIN protocol controller is converted into LIN physical layer compliant bus signals. On the other hand LIN bus data streams are converted into protocol controller input signals.

Most LIN transceivers support power supply control and wakeup via the bus. A lot of

In addition so called system basis chips (SBC) are available. Beside LIN transceiver functionalities these devices provide additional features, e.g. detection of electrical malfunctions (e.g. short-circuit to dominant level (GND)), power supply control,

The target of this document is to specify interfaces and behaviour, which are

**[SWS\_LinTrcv\_00042]** ⌈ The LIN transceiver driver abstracts the applied LIN transceiver hardware and covers hardware independent interfaces to the higher layers. It abstracts also from ECU layout by using APIs of MCAL layer to access LIN

different wakeup/sleep and power supply concepts are available on the market.

A LIN protocol controller is typically a microcontroller implementation.

applicable to most current LIN transceiver hardware implementations.

advanced watchdogs, LIN transceiver, SPI etc.

<span id="page-6-1"></span>**1.1 Goal of LIN transceiver driver** 

transceiver hardware.⌋(SRS\_BSW\_00162)

<span id="page-7-0"></span>**1.2 Explicitly uncovered LIN transceiver functionality**

detection capability for diagnostics.

control" and others are not supported.

Some LIN bus transceivers offer additional functionality like ECU self test or error

ECU self test and error detection are not defined within AUTOSAR and requiring such functionality in general would lock out most currently used transceiver hardware chips. Therefore, features like "ground shift detection", "selective wakeup", "slope

8 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

API Application Program Interface

Dio/DIO Digital input output, one of the SPAL SW modules

criteria. ComM Communication Manager

Det Default Error Tracer

EcuM ECU State Manager ECU Electronic Control Unit Frt Free Running Timer Gpt General purpose Timer ICU Interrupt Control Unit

ISR Interrupt Service Routine LinTrcv Lin Transceiver Driver

SPI Serial Peripheral Interface

more details.

n/a Not applicable

SW Software

PDU Protocol Data Unit

MCAL Micro Controller Abstraction Layer

SPAL Standard Peripheral Abstraction Layer

watchdog and power control.

Channel A channel is a software exchange medium for data that are defined with the same

SBC System Basis Chip; a device, which integrates e.g. LIN and/or LIN transceiver,

SPI Channel A channel is a software exchange medium for data that are defined with the same

SPI Job A job is composed of one or several channels with the same chip select. A job is

SPI Sequence A sequence is a number of consecutive jobs to be transmitted. A sequence

assigned priority. See specification of SPI driver for more details.

criteria: configuration parameters, number of data elements with same size and data pointers (source & destination) or location. See specification of SPI driver for

considered to be atomic and therefore cannot be interrupted. A job has also an

depends on a static configuration. See specification of SPI driver for more details.

*Abbreviation Description*

9 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

<span id="page-9-0"></span>**3 Related documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[5] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[7] Specification of LIN Driver AUTOSAR\_SWS\_LINDriver.pdf

[8] Specification of LIN Interface AUTOSAR\_SWS\_LINInterface.pdf

[9] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager.pdf

[11] Specification of Communication Stack Types AUTOSAR\_SWS\_CommunicationStackTypes.pdf

[12] Basic Software Module Description Template AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

BSW General), which is also valid for LIN Transceiver Driver.

[10] Specification of Standard Types AUTOSAR\_SWS\_StandardTypes.pdf

<span id="page-9-3"></span>**3.3 Related specification**

<span id="page-9-2"></span>**3.2 Related standards and norms**

[4] Requirements on LIN AUTOSAR\_SRS\_LIN.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

<span id="page-9-4"></span>[6] General Specification of Basic Software Modules

<span id="page-9-1"></span>**3.1 Input documents** 

10 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

AUTOSAR provides a General Specification on Basic Software modules [\[6\]](#page-9-4) (SWS

11 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

Thus, the specification SWS BSW General shall be considered as additional and

required specification for LIN Transceiver Driver.

<span id="page-11-0"></span>**4 Constraints and assumptions**

cannot be used together with LIN transceiver driver.

<span id="page-11-2"></span>**4.2 Applicability to car domains**

The used APIs of underlying drivers like DIO or SPI shall be synchronous.

Implementations of underlying drivers, which do not support synchronous behavior,

This driver might be applicable in all car domains using LIN for communication.

<span id="page-11-1"></span>**4.1 Limitations**

12 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

<span id="page-12-0"></span>**5 Dependencies to other modules**

LinIf All LIN transceiver drivers are arranged below LinIf.

ComM ComM steers LIN transceiver driver communication modes via LinIf. Independent

steering of each single LIN transceiver channel is possible.

Dio Dio module is used to access LIN transceiver hardware connected via ports.

Spi Spi module is used to access LIN transceiver hardware connected via Spi

Det Det gets development error information from LIN transceiver driver.

EcuM EcuM gets wakeup information from LIN transceiver driver via LinIf.

<span id="page-12-2"></span>**5.1.1 Naming convention for transceiver driver implementation**

**[SWS\_LinTrcv\_00070]** ⌈In case different LIN transceiver hardware implementations are used in one ECU the function names of the different LIN transceiver drivers must be modified such that no two functions with the same names are generated. The

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

names may be extended with a vendor ID or a type ID.⌋(SRS\_BSW\_00347)

Icu Icu module might perform LIN transceiver hardware interrupts.

*Module Dependencies*

<span id="page-12-1"></span>**5.1 File structure**

<span id="page-12-3"></span>**5.1.2 Code file structure**

[\[6\].](#page-9-4)

13 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

<span id="page-13-0"></span>**5.1.3 Header file structure**

control the LIN bus transceiver hardware)

⌋(SRS\_BSW\_00301, SRS\_BSW\_00409)

interrupts)

operation modes)

**[SWS\_LinTrcv\_00067]** ⌈The include file structure shall be as follows

development error detection for the module LinTrcv is enabled.

LinTrcv.c shall include Det.h (needed to notify about development errors) if

LinTrcv.c shall include Dio.h (DIO APIs needed to access Transceiver pins)

LinTrcv.c shall include Tm.h (needed for wait states for changing transceiver

LinTrcv.c shall include Icu.h (if ICU APIs needed to perform LIN transceiver hardware

LinTrcv.c shall include Spi.h (if the LIN bus transceiver driver use drivers for Spi to

14 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_00001

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_00042

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

<span id="page-14-0"></span>**6 Requirements Traceability**

SRS\_BSW\_00005 Modules of the \mu C Abstraction

SRS\_BSW\_00006 The source code of software

dependent.

SRS\_BSW\_00009 All Basic SW Modules shall be

standard.

platforms.

function

SRS\_BSW\_00101 The Basic Software Module shall be

SRS\_BSW\_00159 All modules of the AUTOSAR Basic

SRS\_BSW\_00161 The AUTOSAR Basic Software shall

SRS\_BSW\_00162 The AUTOSAR Basic Software shall

SRS\_BSW\_00164 The Implementation of interrupt

or modules

SRS\_BSW\_00167 All AUTOSAR Basic Software

plausibility checks

SRS\_BSW\_00168 SW components shall be tested by a

the Basis-SW

SRS\_BSW\_00170 The AUTOSAR SW Components

configuration

SRS\_BSW\_00010 The memory consumption of all

SRS\_BSW\_00007 All Basic SW Modules written in C

**Requirement Description Satisfied by**

Layer (MCAL) may not have hard coded horizontal interfaces

Abstraction Layer (MCAL) shall not

documented according to a common

modules above the \mu C

be processor and compiler

language shall conform to the MISRA C 2012 Standard.

Basic SW Modules shall be documented for a defined configuration for all supported

able to initialize variables and hardware in a separate initialization

Software shall support a tool based

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

service routines shall be done by the Operating System, complex drivers

Modules shall provide configuration rules and constraints to enable

function defined in a common API in

shall provide information about their dependency from faults, signal qualities, driver demands

SRS\_BSW\_00301 All AUTOSAR Basic Software SWS\_LinTrcv\_00067

15 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_00002, SWS\_LinTrcv\_00005, SWS\_LinTrcv\_00007,

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_00008, SWS\_LinTrcv\_00012

Modules shall only import the

Modules shall use only AUTOSAR data types instead of native C data

shall be compiler and platform

shall not define global data in their header files, but in the C file

Modules shall indicate all global data with read-only purposes by explicitly

SRS\_BSW\_00310 API naming convention SWS\_LinTrcv\_00001,

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_LinTrcv\_NA\_00999

Basic Software Modules shall be enumerated according specific rules

routines and functions that are running in interrupt context shall be

SRS\_BSW\_00327 Error values naming convention SWS\_LinTrcv\_00050

Modules shall avoid the duplication

instead of functions where source code is used and runtime is critical

strictly separate error and status

specified if it is called from interrupt

provide an XML file that contains the

SRS\_BSW\_00335 Status values naming convention SWS\_LinTrcv\_NA\_00999

assigning the const keyword

SRS\_BSW\_00305 Data types naming convention SWS\_LinTrcv\_NA\_00999

SRS\_BSW\_00307 Global variables naming convention SWS\_LinTrcv\_NA\_00999

necessary information

SRS\_BSW\_00304 All AUTOSAR Basic Software

SRS\_BSW\_00306 AUTOSAR Basic Software Modules

SRS\_BSW\_00308 AUTOSAR Basic Software Modules

SRS\_BSW\_00321 The version numbers of AUTOSAR

SRS\_BSW\_00325 The runtime of interrupt service

kept short

SRS\_BSW\_00328 All AUTOSAR Basic Software

SRS\_BSW\_00330 It shall be allowed to use macros

SRS\_BSW\_00331 All Basic Software Modules shall

SRS\_BSW\_00333 For each callback function it shall be

context or not

SRS\_BSW\_00334 All Basic Software Modules shall

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

meta data

information

of code

independent

SRS\_BSW\_00309 All AUTOSAR Basic Software

types

16 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

SWS\_LinTrcv\_00016, SWS\_LinTrcv\_00070

SWS\_LinTrcv\_00008, SWS\_LinTrcv\_00012

SWS\_LinTrcv\_00005, SWS\_LinTrcv\_00007

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_00002

SWS\_LinTrcv\_00001

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_00002, SWS\_LinTrcv\_00005, SWS\_LinTrcv\_00007,

SWS\_LinTrcv\_00012

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_00050

SWS\_LinTrcv\_NA\_00999

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00342 It shall be possible to create an

even mixed

SRS\_BSW\_00347 A Naming seperation of different

SRS\_BSW\_00357 For success/failure of an API call a

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00359 All AUTOSAR Basic Software

possible

SRS\_BSW\_00369 All AUTOSAR Basic Software

SRS\_BSW\_00360 AUTOSAR Basic Software Modules

have parameters

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons

SRS\_BSW\_00377 A Basic Software Module can return a module specific types

SRS\_BSW\_00378 AUTOSAR shall provide a boolean

type

SRS\_BSW\_00383 The Basic Software Module

description

they require

detecting an error

SRS\_BSW\_00384 The Basic Software Module

SRS\_BSW\_00386 The BSW shall specify the

SRS\_BSW\_00398 The link-time configuration is

linking

place

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

contains all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

instances of BSW drivers shall be in

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions shall avoid return types other than void if

callback functions are allowed to

Modules shall not return specific development error codes via the API

specifications shall specify which other configuration files from other modules they use at least in the

specifications shall specify at least in the description which other modules

SRS\_BSW\_00385 List possible error notifications SWS\_LinTrcv\_00050

configuration and conditions for

achieved on object code basis in the stage after compiling and before

17 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_00008, SWS\_LinTrcv\_00012

SWS\_LinTrcv\_00172, SWS\_LinTrcv\_00173

SWS\_LinTrcv\_00002, SWS\_LinTrcv\_00007,

SWS\_LinTrcv\_00008

SWS\_LinTrcv\_00067

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_00016

SWS\_LinTrcv\_00001,

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SRS\_BSW\_00399 Parameter-sets shall be located in a

SRS\_BSW\_00400 Parameter shall be selected from

SRS\_BSW\_00401 Documentation of multiple instances

available

SRS\_BSW\_00404 BSW Modules shall support postbuild configuration

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00406 A static status variable denoting if a

SRS\_BSW\_00407 Each BSW module shall provide a

implementation

SRS\_BSW\_00410 Compiler switches shall have defined values

done

SRS\_BSW\_00413 An index-based accessing of the

SRS\_BSW\_00414 Init functions shall have a pointer to

parameter

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00417 Software which is not part of the

SRS\_BSW\_00422 Pre-de-bouncing of error status

SRS\_BSW\_00423 BSW modules with AUTOSAR

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined and

between BSW modules

description template

SRS\_BSW\_00409 All production code error ID symbols

loaded after the code

separate segment and shall be

multiple sets of parameters after code has been loaded and started

of configuration parameters shall be

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration

instances of BSW modules shall be

a configuration structure as single

SW-C shall report error events only after the Dem is fully operational.

information is done within the Dem

interfaces shall be describable with the means of the SW-C Template

consistency of data which is shared

documented in the BSW module

SRS\_BSW\_00429 Access to OS is restricted SWS\_LinTrcv\_NA\_00999

initialized shall be configurable

18 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

SWS\_LinTrcv\_00007, SWS\_LinTrcv\_00012

SWS\_LinTrcv\_00002, SWS\_LinTrcv\_00055

SWS\_LinTrcv\_00002, SWS\_LinTrcv\_00055

SWS\_LinTrcv\_00002, SWS\_LinTrcv\_00055

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_00001

SWS\_LinTrcv\_00001, SWS\_LinTrcv\_00002, SWS\_LinTrcv\_00005,

SWS\_LinTrcv\_00005

SWS\_LinTrcv\_00007

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_00066

SRS\_BSW\_00432 Modules should have separate main

SRS\_BSW\_00433 Main processing functions are only

SRS\_Can\_01096 The bus transceiver driver shall

SRS\_Can\_01097 CAN Bus Transceiver driver API

SRS\_Can\_01098 The bus transceiver driver shall

Standby mode

SRS\_Can\_01099 The bus transceiver driver shall

SRS\_Can\_01100 The bus transceiver driver shall

Normal mode

SRS\_Can\_01101 The bus transceiver driver shall

the ECU

SRS\_Can\_01103 The bus transceiver driver shall

SRS\_Can\_01115 The bus transceiver driver shall

separately

buffers.

SRS\_Lin\_01504 The usage of AUTOSAR

cluster

SRS\_Lin\_01502 The LIN Interface shall support an

SRS\_Lin\_01503 An API shall exist that enables the

LIN master nodes

SRS\_Lin\_01514 The LIN Interface shall inform an

SRS\_Lin\_01515 The LIN Interface shall provide an

mode

shall be synchronous

support an API to send the addressed transceiver into its

support an API to send the

support an API to send the addressed transceiver into its

support an API to read out the current operation mode of the transceiver of a specified bus within

support an API to read out the reason of the last wakeup of a specified bus within the ECU

API for RX/TX notifications.

LIN driver to directly copy up to 8 byte directly from/to the frame

architecture shall be applicable for

upper layer about wake-up events

API to wake-up a LIN channel

support an API to enable and disable the wakeup notification for each bus

addressed transceiver into its Sleep

internally

processing functions for read/receive

allowed to be called from task bodies provided by the BSW Scheduler

provide an API to initialize the driver

and write/transmit data path

19 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

SWS\_LinTrcv\_00002, SWS\_LinTrcv\_00055

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_00066

SRS\_Lin\_01522 LIN-SDU shall be copied

consistently for transfer

the LIN hardware to a reduced power operation mode if needed

shall support half-duplex physical

shall be statically configured.

provide an API for initialization.

shall not be operational before

Schedule Table Handler for LIN

standard UART and LIN optimized

timer service for scheduling for LIN

Hardware independent interface.

SPAL requirements for Basic

interface to retrieve transmit /

handle more than one LIN channel

to sleep-mode, this channel shall go

successful data transfer for LIN

back to the running mode

notification for wake-up events

available for LIN master nodes.

initializing the module.

SRS\_Lin\_01544 Errors shall be handled SWS\_LinTrcv\_NA\_00999

SRS\_Lin\_01523 There shall be an API call to set the LIN bus to sleep-mode.

SRS\_Lin\_01524 The LIN Driver shall be able to put

SRS\_Lin\_01534 The AUTOSAR LIN Transport Layer

SRS\_Lin\_01539 The Transport connection properties

connections.

SRS\_Lin\_01540 The LIN Transport Layer shall

SRS\_Lin\_01545 The LIN Transport Layer services

SRS\_Lin\_01546 The LIN Interface shall contain a

master nodes.

SRS\_Lin\_01549 The LIN Interface needs to use a

master nodes

SRS\_Lin\_01552 The LIN Driver shall offer a

SRS\_Lin\_01555 The LIN driver shall have an

SRS\_Lin\_01556 One LIN driver shall be able to

SRS\_Lin\_01558 The LIN Interface shall check for

master nodes

SRS\_Lin\_01563 The LIN Driver shall provide a

SRS\_Lin\_01560 If a wakeup occurs during transition

SRS\_Lin\_01564 A Schedule Table Manager shall be

SRS\_Lin\_01551 One LIN Interface shall support one or more LIN Drivers.

SRS\_Lin\_01553 The LIN Driver shall fulfill the general

Software Modules.

receive notifications.

SRS\_Lin\_01547 The LIN Driver shall support

HW

20 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

SWS\_LinTrcv\_00002, SWS\_LinTrcv\_00055

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_NA\_00999

SWS\_LinTrcv\_00074, SWS\_LinTrcv\_00075

SRS\_Lin\_01566 Transition to sleep-mode shall be handled

SRS\_Lin\_01568 The LIN Interface implementation

SRS\_Lin\_01569 The LIN Interface shall support

separately

SRS\_Lin\_01571 Transmission request service shall be provided

SRS\_Lin\_01572 The LIN Driver shall support the

separately

SRS\_Lin\_01574 It shall be possible to have one

SRS\_Lin\_01576 The ISO 17987 specifications shall

SRS\_Lin\_01577 It shall be compatible to LIN protocol specification

SRS\_Lin\_01579 The AUTOSAR LIN Transport Layer

parameters per bus

SRS\_Lin\_01580 The LIN Transceiver Driver shall

and interface shall be independent from underlying LIN hardware.

initialization of each LIN channel

initialization of each LIN channel

instance of the TP for each channel

shall be based on the Diagnostic Transport Layer for ISO 17987.

support separate configuration

be reused as far as possible

21 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

<span id="page-21-0"></span>**7 Functional specification**

SRS\_Can\_01099, SRS\_Can\_01100)

used hardware.

optional LinTrcvSetOpMode (LinTRCV\_TRCV\_MODE\_STANDBY)

Lin Transceiver Operation Modes 7-1

<span id="page-21-1"></span>**7.1 LIN transceiver driver operation modes**

**[SWS\_LinTrcv\_00055]** ⌈The LIN transceiver driver operation modes are described

in the state diagram below.⌋(SRS\_Lin\_01566, SRS\_Lin\_01524, SRS\_Can\_01098,

The main idea behind this diagram is to support the majority of available LIN bus transceivers in a common model view. Depending on the LIN transceiver hardware,

transceiver hardware, but this will clearly decouple the ComM and EcuM from the

Power On Power Off

POWER\_ON NOT\_ACTIVE [Power Off]

ACTIVE

LINTRCV\_TRCV\_MODE\_SLEEP LINTRCV\_TRCV\_MODE\_NORMAL

LinTrcvSetOpMode

[Power On]

LinTrcv\_Init()

[LinTrcvSetOpMode

optional LinTrcvSetOpMode (LinTRCV\_TRCV\_MODE\_SLEEP)

(LinTRCV\_TRCV\_MODE\_NORMAL)

(LinTRCV\_TRCV\_MODE\_SLEEP)]

LINTRCV\_TRCV\_MODE\_STANDBY

optional LinTrcvSetOpMode (LinTRCV\_TRCV\_MODE\_STANDBY)

optional LinTrcvSetOpMode (LinTRCV\_TRCV\_MODE\_NORMAL)

the model may have one or two states more than necessary for a given LIN

22 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

Hint: There are several optional interfaces that might not be needed for current LIN transceiver hardware. E.g. the mode "LINTRCV\_TRCV\_MODE\_STANDBY" might be

"LINTRCV\_TRCV\_MODE\_SLEEP" and "LINTRCV\_TRCV\_MODE\_NORMAL" are of

only an internal state that is used for internal hardware transitions. Especially if

NOT\_ACTIVE State of LIN transceiver hardware depend on

ACTIVE The function LinTrcv\_Init() was called. It carries

ECU hardware and on Dio and Port driver configuration. LIN transceiver driver is not

LIN transceiver driver to active state. LIN

Full bus communication. If LIN transceiver hardware controls MCU power supply, MCU is fully powered. The LIN transceiver driver detects

No communication is possible. If LIN transceiver hardware controls MCU power supply, the MCU is still powered. A wakeup by bus or by a local

No communication is possible. If LIN transceiver hardware controls MCU power supply, the MCU is not powered. A wakeup by bus or by a local

initialized and therefore not active.

transceiver driver enters state LINTRCV\_TRCV\_MODE\_SLEEP.

no further wakeup information.

wakeup event is possible. Note: This is an optional state.

wakeup event is possible.

If a LIN transceiver driver covers more than one LIN channel, all channels are either in state NOT\_ACTIVE or in state ACTIVE. In state ACTIVE each channel may be in a

The LIN transceiver hardware may support more mode transitions than the software. The dependencies and the recommended implementations behaviour are explained

It is up to the implementation to decide which LIN transceiver hardware state is covered by which LIN transceiver driver software state. An implementation has to guarantee that whole functionality of described LIN transceiver driver is given by the

<span id="page-22-0"></span>**7.2 LIN transceiver hardware operation modes**

There are four different scenarios, which are often called wakeup:

<span id="page-22-1"></span>**7.3 LIN transceiver wakeup types**

functionality of "inhibit pin" is used to control the uC only the states

State Description

LINTRCV\_TRCV\_MODE\_NOR

LINTRCV\_TRCV\_MODE\_STA

LINTRCV\_TRCV\_MODE\_SLEE

different sub state.

in this chapter.

implementation.

POWER\_ON MCU is fully powered.

interest.

MAL

NDBY

P

23 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

1) MCU is not powered, parts of ECU including LIN transceiver hardware are

LINTRCV\_TRCV\_MODE\_SLEEP. A wakeup event on LIN is detected by LIN

transceiver hardware. LIN transceiver hardware causes powering of MCU (e.g. via pin "inhibit"). In terms of AUTOSAR this is kept as a cold start and not as a

2) MCU is in low power mode, parts of ECU including LIN transceiver hardware are powered. Depending on the hardware implementation the considered LIN transceiver hardware is either in mode LINTRCV\_TRCV\_MODE\_STANDBY or LINTRCV\_TRCV\_MODE\_SLEEP. A wakeup event on LIN is detected by LIN

transceiver hardware. LIN transceiver hardware is informing MCU about wakeup. In terms of AUTOSAR this is kept as a wakeup of the LIN channel and of the

3) MCU is in full power mode, at least parts of the ECU including LIN transceiver hardware are powered. Depending on the hardware implementation the

4) MCU is in full power mode, at least parts of the ECU including LIN transceiver hardware are powered. Depending on the hardware implementation the

LINTRCV\_TRCV\_MODE\_STANDBY or LINTRCV\_TRCV\_MODE\_SLEEP. A wakeup event on LIN is detected by LIN transceiver hardware. LIN transceiver hardware is

informing MCU about wakeup or is polled cyclically for wakeup events. In terms of

LINTRCV\_TRCV\_MODE\_STANDBY or LINTRCV\_TRCV\_MODE\_SLEEP. The MCU is now setting the LIN transceiver hardware to mode LINTRCV\_TRCV\_MODE\_NORMAL and is waking up the LIN channel. In terms of AUTOSAR this is kept as an internal

**[SWS\_LinTrcv\_00066]** ⌈Wakeup notification must be supported by Lin Transceiver driver, therefore LIN transceiver driver covers 2 wakeup modes, internal wakeup by

An internal wakeup is initiated by an upper layer, e.g. by calling LinTrcv\_Init() or

an upper layer or external wakeup by LIN channel.⌋(SRS\_Lin\_01514,

considered LIN transceiver hardware is either in mode

AUTOSAR this is kept as a wakeup of a LIN channel.

considered LIN transceiver hardware is either in mode

wakeup of a LIN channel (through MCU).

<span id="page-23-0"></span>**7.4 LIN transceiver wakeup modes**

powered. The considered LIN transceiver hardware is in mode

wakeup.

MCU.

SRS\_Lin\_01563)

1) Internal wakeup

2) External wakeup

possible through ICU.

LinTrcv\_SetOpMode.

24 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

Hint: WakeUp through ISR is not supported by the Lin Transceiver Driver but is only

Wakeup detected by LIN transceiver driver is forwarded to the upper layer through the API LinTrcv\_CheckWakeup which has to be called by the LinIf.

25 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

API service used without initialization LINTRCV\_E\_UNINIT 0x11

**[SWS\_LinTrcv\_00074]** ⌈Selection of wakeup mode shall be done by configuration

**[SWS\_LinTrcv\_00075]** ⌈Support of wakeup shall be switched on and off for each

**[SWS\_LinTrcv\_00161]** ⌈LinTrcv driver shall use the following APIs provided by ICU

**[SWS\_LinTrcv\_00162]** ⌈LinTrcv driver shall enable the ICU channels when the

**[SWS\_LinTrcv\_00163]** ⌈LinTrcv driver shall disable the ICU channels when the

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error* 

API called with wrong parameter for LIN network LINTRCV\_E\_INVALID\_LIN\_

API called with null pointer parameter LINTRCV\_E\_PARAM\_

parameter LinTrcvWakeUpSupport.⌋**(**SRS\_Lin\_01580**)**

LinTrcvWakeupByBusUsed.⌋**(**SRS\_Lin\_01580**)**

- Icu\_EnableNotification

<span id="page-24-0"></span>**7.5 Error classification**

may occur in BSW modules.

**7.5.1 Development Errors**

**[SWS\_LinTrcv\_00050]**⌈

<span id="page-24-1"></span>the respective subsections below.

- Icu\_DisableNotification⌋()

LIN transceiver channel individually by configuration parameter

driver, to enable and disable the wakeup event notification:

transceiver transmits to standby mode (LINTRCV\_STANDBY)⌋()

transceiver transmits to Normal mode (LINTRCV\_NORMAL)⌋()

Rationale: LinTrcv driver shall avoid the loss of wakeup events.

AUTOSAR CP R22-11

*value*

NETWORK 0x01

POINTER 0x02

SLEEP 0x21

NORMAL 0x22

LINTRCV\_E\_INVALID\_TRCV\_ OPMODE 0x25

API service called in wrong transceiver operation mode LINTRCV\_E\_TRCV\_NOT\_

API service called in wrong transceiver operation mode LINTRCV\_E\_TRCV\_NOT\_

API service called with invalid mode because optional

<span id="page-25-0"></span>⌋(SRS\_BSW\_00327, SRS\_BSW\_00385, SRS\_BSW\_00386)

transition is not enabled

**7.5.2 Runtime Errors**

**7.5.3 Transient Faults**

<span id="page-25-1"></span>There are no runtime errors.

<span id="page-25-2"></span>There are no transient faults.

**7.5.4 Production Errors**

<span id="page-25-3"></span>There are no production errors.

**7.5.5 Extended Production Errors**

There are no extended production errors.

26 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

<span id="page-26-0"></span>**7.6 Preconditions for driver initialization** 

used underlying drivers.

specific state, e.g. sleep.

<span id="page-26-1"></span>**7.7 Instance concept**

<span id="page-26-2"></span>**7.8 Wait states**

wait states.

The timing requirements might be that

hardware in time for all other users within the ECU.

the same type. ⌋(SRS\_BSW\_00347, SRS\_BSW\_00413)

**[SWS\_LinTrcv\_00099]** ⌈The LIN bus transceiver driver might use drivers for Dio or Spi to control the LIN bus transceiver hardware. Thus these drivers must be available

sequence and the access to the transceiver device, which must be fulfilled by these

The call of the LIN bus transceiver driver initialization has to be performed very early after power up to be able to read all necessary information out of the transceiver

The runtime of the used underlying services is very short and synchronous to enable the driver to keep his own timing requirements limited by the used hardware device. The runtime of the driver may be enlarged, as some hardware devices have the need

to have the port pin level valid for e.g. 50µs before changing it again to reach a

**[SWS\_LinTrcv\_00016]** ⌈For each LIN transceiver hardware type an ECU has one LIN transceiver driver instance. One instance serves all LIN transceiver hardware of

For changing operation modes, the LIN transceiver hardware may have to perform

**[SWS\_LinTrcv\_00171]**⌈ The LIN Transceiver Driver shall use the Time service

Tm\_BusyWait1us16bit to realize the wait time for transceiver state changes.⌋()

and ready to operate before the LIN bus transceiver driver is initialized.⌋()

The LIN transceiver driver may have timing requirements for the initialization

27 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

<span id="page-27-0"></span>**8 API specification**

*Module Header File Imported Type*

Dio.h Dio\_ChannelGroupType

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

<span id="page-27-1"></span>**8.1 Imported types [SWS\_LinTrcv\_91001]**⌈

Dio

Spi

Std

⌋()

<span id="page-27-2"></span>**8.2 Type definitions**

<span id="page-27-3"></span>**8.2.1 LinTrcv\_ConfigType**

*Kind* Structure

*Name* LinTrcv\_ConfigType

implementation specific

*Description* Configuration data structure of the LinTrcv module.

**[SWS\_LinTrcv\_00172]**⌈

*Elements*

28 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

*Type* --

*Comment* --

The notification for wakeup events is enabled on the

The notification for wakeup events is disabled on the

A stored wakeup event is cleared on the addressed

*Available via* LinTrcv.h

**8.2.2 LinTrcv\_TrcvModeType**

*Name* LinTrcv\_TrcvModeType

*Available via* Lin\_GeneralTypes.h

**[SWS\_LinTrcv\_00169]**⌈

*Kind* Enumeration

*via* Lin\_GeneralTypes.h

**[SWS\_LinTrcv\_00170]**⌈

**8.2.3 LinTrcv\_TrcvWakeupModeType**

*Name* LinTrcv\_TrcvWakeupModeType

LINTRCV\_WUMODE\_ ENABLE --

LINTRCV\_WUMODE\_ DISABLE --

LINTRCV\_WUMODE\_ CLEAR --

<span id="page-28-2"></span>**8.2.4 LinTrcv\_TrcvWakeupReasonType**

*Name* LinTrcv\_TrcvWakeupReasonType

*Description* Wake up operating modes of the LIN Transceiver Driver.

*Description* Operating modes of the LIN Transceiver Driver

<span id="page-28-0"></span>⌋(SRS\_BSW\_00414)

**[SWS\_LinTrcv\_00168]**⌈

*Kind* Enumeration

*Range*

<span id="page-28-1"></span>⌋()

*Range*

*Available* 

⌋()

29 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

LINTRCV\_TRCV\_MODE\_NORMAL -- Transceiver mode NORMAL

LINTRCV\_TRCV\_MODE\_STANDBY -- Transceiver mode STANDBY

addressed network.

addressed network.

network.

LINTRCV\_TRCV\_MODE\_SLEEP -- Transceiver mode SLEEP

The transceiver does not support any information for the

The transceiver has detected a wake-up event at one of

The transceiver has detected, that the network has been woken up by the ECU via a request to NORMAL mode.

The transceiver has detected, that the wake up is due to

The transceiver has detected, that the wake up is due to

The transceiver has detected, that the network has

ERROR -- Due to an error wake up reason was not detected.

caused the wake up of the ECU.

an ECU reset after power on.

the transceiver's pins (not at the LIN bus).

wake up reason.

an ECU reset.

*Description* This type denotes the wake up reason detected by the LIN transceiver in detail.

*Kind* Enumeration

LINTRCV\_WU\_

LINTRCV\_WU\_NOT\_ SUPPORTED --

LINTRCV\_WU\_BY\_ BUS --

LINTRCV\_WU\_BY\_ PIN --

INTERNALLY --

LINTRCV\_WU\_RESET --

POWER\_ON --

LINTRCV\_WU\_

LINTRCV\_WU\_

*via* Lin\_GeneralTypes.h

*Range*

*Available* 

⌋()

30 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

<span id="page-30-0"></span>**8.3 Function definitions**

*Service Name* LinTrcv\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* LinTrcv.h

SRS\_Can\_01096, SRS\_Can\_01097)

NULL\_PTR value⌋(SRS\_BSW\_00414)

NULL\_PTR value.

⌋()

Caveats:

usable before.

**[SWS\_LinTrcv\_00119]** ⌈

LINTRCV\_TRCV\_MODE\_SLEEP.

)

void LinTrcv\_Init (

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

⌋(SRS\_BSW\_00310, SRS\_BSW\_00358, SRS\_BSW\_00414, SRS\_BSW\_00101,

**[SWS\_LinTrcv\_00173**]⌈ The Configuration pointer configPtr shall always have a

The Configuration pointer configPtr is currently not used and shall therefore be set

The function LinTrcv\_Init shall set the LIN transceiver hardware to the state

The initialization sequence after reset (e.g. power up) is a critical phase for the LIN

transceiver hardware. Therefore all necessary BSW drivers must be initialized and

transceiver driver. The driver will use SPAL functionality (DIO) to access the

*Description* Initializes the Lin Transceiver Driver module.

const LinTrcv\_ConfigType\* ConfigPtr

<span id="page-30-1"></span>**8.3.1 LinTrcv\_Init**

*Syntax*

**[SWS\_LinTrcv\_00001]**⌈

31 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

32 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

channel LinNetwork to the value of LINTRCV\_TRCV\_MODE\_STANDBY if one of

<span id="page-31-0"></span>**8.3.2 LinTrcv\_SetOpMode**

*Service Name* LinTrcv\_SetOpMode

)

Std\_ReturnType LinTrcv\_SetOpMode (

LinNetwork LIN network to wich API call has to be applied

OpMode The parameter says to which operation mode the change shall be

E\_OK: will be returned if the transceiver state has been changed to

E\_NOT\_OK: will be returned if the transceiver state change is not accepted or has failed or the parameter is out of the allowed range.

LinTrcv\_TrcvModeType OpMode

performed.

the requested mode.

*Description* The internal state of the LIN transceiver driver is switched to mode given in the

⌋(SRS\_BSW\_00310, SRS\_BSW\_00357, SRS\_BSW\_00369, SRS\_BSW\_00406,

state of channel LinNetwork to the value of the parameter OpMode which can be LINTRCV\_TRCV\_MODE\_NORMAL, LINTRCV\_TRCV\_MODE\_STANDBY or

**[SWS\_LinTrcv\_00108]** ⌈The function LinTrcv\_SetOpMode shall switch the internal

SRS\_Lin\_01566, SRS\_Lin\_01524, SRS\_Can\_01097, SRS\_Can\_01098,

The function LinTrcv\_SetOpMode shall switch the internal state of

uint8 LinNetwork,

**[SWS\_LinTrcv\_00002]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* LinTrcv.h

**[SWS\_LinTrcv\_00109]** ⌈

ReturnType

SRS\_Can\_01099, SRS\_Can\_01100)

LINTRCV\_TRCV\_MODE\_SLEEP.⌋()

the follwing conditions is fullfilled:

parameter OpMode.

*(in)*

*[hex]* 0x01

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

a) the channel LinNetwork is in mode LINTRCV\_TRCV\_MODE\_SLEEP and the optional transition from this mode to LINTRCV\_TRCV\_MODE\_STANDBY is enabled. b) the channel LinNetwork is in mode LINTRCV\_TRCV\_MODE\_NORMAL and the optional transition from this mode to LINTRCV\_TRCV\_MODE\_STANDBY is enabled.

channel LinNetwork to the value of LINTRCV\_TRCV\_MODE\_SLEEP if one of

b) the channel LinNetwork is in mode LINTRCV\_TRCV\_MODE\_STANDBY and the optional transition from this mode to LINTRCV\_TRCV\_MODE\_SLEEP is enabled.

channel LinNetwork to the value of LINTRCV\_TRCV\_MODE\_NORMAL if one of

b) the channel LinNetwork is in mode LINTRCV\_TRCV\_MODE\_STANDBY and the optional transition from this mode to LINTRCV\_TRCV\_MODE\_NORMAL is enabled.

**[SWS\_LinTrcv\_00111]** ⌈This API is applicable to each transceiver with each value for parameter LinTrcv\_SetOpMode regardless of whether the transceiver hardware supports these modes or not. This is to simplify the view of the LinIf to the assigned

**[SWS\_LinTrcv\_00112]** ⌈If the requested mode is not supported by the underlying transceiver hardware, the function LinTrcv\_SetOpMode shall return E\_NOT\_OK.

**[SWS\_LinTrcv\_00113]** ⌈If there is no/incorrect communication to the transceiver, the

**[SWS\_LinTrcv\_00114]** ⌈If development error detection for the module LinTrcv is

LINTRCV\_TRCV\_MODE\_STANDBY and the channel LinNetwork is in mode

LINTRCV\_SLEEP but the optional transition from LINTRCV\_SLEEP to

a) the channel LinNetwork is in mode LINTRCV\_TRCV\_MODE\_NORMAL

The function LinTrcv\_SetOpMode shall switch the internal state of

The function LinTrcv\_SetOpMode shall switch the internal state of

function LinTrcv\_SetOpMode shall return E\_NOT\_OK.⌋()

If the function LinTrcv\_SetOpMode is called with OpMode ==

the development error LINTRCV\_E\_INVALID\_TRCV\_OPMODE.⌋()

a) the channel LinNetwork is in mode LINTRCV\_TRCV\_MODE\_SLEEP

⌋()

⌋()

⌋()

bus. ⌋()

⌋()

enabled:

enabled:

**[SWS\_LinTrcv\_00110]** ⌈

**[SWS\_LinTrcv\_00147]** ⌈

the follwing conditions is fullfilled:

the follwing conditions is fullfilled:

33 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

LINTRCV\_STANDBY is not enabled, the function LinTrcv\_SetOpMode shall report

**[SWS\_LinTrcv\_00148]** ⌈If development error detection for the module LinTrcv is

If the function LinTrcv\_SetOpMode is called with OpMode ==

the development error LINTRCV\_E\_INVALID\_TRCV\_OPMODE.⌋()

and the function LinTrcv\_SetOpMode is called with OpMode ==

the development error LINTRCV\_E\_TRCV\_NOT\_NORMAL.⌋()

the development error LINTRCV\_E\_TRCV\_NOT\_SLEEP.⌋()

If called before the LinTrcv module has been initialized, the function

If called with an invalid network number LinNetwork, the function

LinTrcv\_SetOpMode shall report the development error

LINTRCV\_E\_INVALID\_LIN\_NETWORK.⌋()

not lead to an error even if DET is enabled.⌋()

enabled:

enabled:

enabled:

enabled:

LINTRCV\_TRCV\_MODE\_STANDBY and the channel LinNetwork is in mode LINTRCV\_NORMAL but the optional transition from LINTRCV\_NORMAL to

LINTRCV\_STANDBY is not enabled, the function LinTrcv\_SetOpMode shall report

**[SWS\_LinTrcv\_00115]** ⌈If development error detection for the module LinTrcv is

If optional transition from LINTRCV\_STANDBY to LINTRCV\_SLEEP is not enabled

LINTRCV\_TRCV\_MODE\_NORMAL, the function LinTrcv\_SetOpMode shall report

**[SWS\_LinTrcv\_00149]** ⌈If development error detection for the module LinTrcv is

**[SWS\_LinTrcv\_00116]** ⌈If development error detection for the module LinTrcv is

LinTrcv\_SetOpMode shall report the development error LINTRCV\_E\_UNINIT.⌋()

**[SWS\_LinTrcv\_00117]** ⌈If development error detection for the module LinTrcv is

**[SWS\_LinTrcv\_00157]** ⌈A mode request of the current mode is allowed and shall

If optional transition from LINTRCV\_STANDBY to LINTRCV\_NORMAL is not enabled and the function LinTrcv\_SetOpMode is called with OpMode == LINTRCV\_TRCV\_MODE\_NORMAL and the channel LinNetwork is not in mode LINTRCV\_TRCV\_MODE\_SLEEP, the function LinTrcv\_SetOpMode shall report

LINTRCV\_TRCV\_MODE\_SLEEP and the channel LinNetwork is not in mode

34 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

35 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

<span id="page-34-0"></span>**8.3.3 LinTrcv\_GetOpMode**

*Service Name* LinTrcv\_GetOpMode

)

Std\_ReturnType LinTrcv\_GetOpMode (

LinTrcv\_TrcvModeType\* OpMode

*Parameters (in)* LinNetwork LIN network to which API call has to be applied

*Description* API detects the actual software state of LIN transceiver driver.

state of the LIN transceiver driver in the parameter OpMode.⌋()

If called before the LinTrcv module has been initialized, the function

function LinTrcv\_GetOpMode shall return E\_NOT\_OK.⌋()

*(out)* OpMode Pointer to operation mode of the bus the API is applied to.

⌋(SRS\_BSW\_00310, SRS\_BSW\_00369, SRS\_BSW\_00377, SRS\_Can\_01097,

**[SWS\_LinTrcv\_00121]** ⌈The function LinTrcv\_GetOpMode shall return the actual

**[SWS\_LinTrcv\_00122]** ⌈If there is no/incorrect communication to the transceiver, the

**[SWS\_LinTrcv\_00123]** ⌈If development error detection for the module LinTrcv is

LinTrcv\_GetOpMode shall report the development error LINTRCV\_E\_UNINIT.⌋()

**[SWS\_LinTrcv\_00124]** ⌈If development error detection for the module LinTrcv is

operation mode is not detected.

E\_OK: will be returned if the operation mode is detected E\_NOT\_OK: will be returned, if service request is failed due to

uint8 LinNetwork,

**[SWS\_LinTrcv\_00005]**⌈

*Service ID [hex]* 0x02

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Return value* Std\_Return-

*Available via* LinTrcv.h

SRS\_Can\_01101)

enabled:

enabled:

Type

*Syntax*

*Parameters* 

*Parameters* 

If called with an invalid network number LinNetwork, the function

**[SWS\_LinTrcv\_00125]** ⌈If development error detection for the module LinTrcv is

<span id="page-35-0"></span>The number of supported busses is statically set in the configuration phase.

Std\_ReturnType LinTrcv\_GetBusWuReason (

LinTrcv\_TrcvWakeupReasonType\* Reason

*(in)* LinNetwork LIN network to which API call has to be applied

*(out)* Reason Pointer to wakeup reason of the bus the API is applied to.

reasons depends strongly on the LIN transceiver hardware.

⌋(SRS\_BSW\_00310, SRS\_BSW\_00369, SRS\_BSW\_00377, SRS\_BSW\_00406,

wakeup reason is not detected.

E\_OK: will be returned if the wake up reason is detected E\_NOT\_OK: will be returned, if service request is failed due to

This API provides the reason for the wakeup that the LIN transceiver has detected in the parameter "Reason". The ability to detect and differentiate the possible wakeup

If called with OpMode == NULL, the function LinTrcv\_GetOpMode shall report the

LinTrcv\_GetOpMode shall report the development error

development error LINTRCV\_E\_PARAM\_POINTER.⌋()

uint8 LinNetwork,

LINTRCV\_E\_INVALID\_LIN\_NETWORK.⌋()

**8.3.4 LinTrcv\_GetBusWuReason**

*Name* LinTrcv\_GetBusWuReason

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

**[SWS\_LinTrcv\_00007]**⌈

enabled:

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*Return value* Std\_ReturnType

SRS\_Can\_01097, SRS\_Can\_01103)

*Available via* LinTrcv.h

*[hex]* 0x03

Configuration:

36 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

**[SWS\_LinTrcv\_00126]** ⌈The function LinTrcv\_GetBusWuReason shall return the

**[SWS\_LinTrcv\_00127]** ⌈If there is no/incorrect communication to the transceiver, the

**[SWS\_LinTrcv\_00128]** ⌈If development error detection for the module LinTrcv is

LinTrcv\_GetBusWuReason shall report development error LINTRCV\_E\_UNINIT.⌋

**[SWS\_LinTrcv\_00129]** ⌈If development error detection for the module LinTrcv is

**[SWS\_LinTrcv\_00130]** ⌈If development error detection for the module LinTrcv is

If called with Reason == NULL, the function LinTrcv\_GetBusWuReason shall

The number of supported busses is statically set in the configuration phase.

Be aware that if more than one bus is available each bus may report a different wakeup reason. E.g. if an ECU has LIN, a wakeup by LIN may occur and the

The LIN transceiver driver has a "per bus" view and does not vote the more important reason or sequence internally. The same may be true if e.g. one transceiver controls

reason for the wake up that the LIN transceiver has detected in the parameter

function LinTrcv\_GetBusWuReason shall return E\_NOT\_OK.⌋()

If called before the LinTrcv module has been initialized, the function

If called with an invalid network number LinNetwork, the function LinTrcv\_GetBusWuReason shall report development error

report the development error LINTRCV\_E\_PARAM\_POINTER.⌋()

incoming data may cause an internal wakeup for another LIN bus.

void LinTrcv\_GetVersionInfo (

Std\_VersionInfoType\* versioninfo

<span id="page-36-0"></span>the power supply and the other is just powered or un-powered.

LINTRCV\_E\_INVALID\_LIN\_NETWORK.⌋()

Reason⌋()

enabled:

enabled:

enabled:

Caveats:

*Syntax*

Configuration:

**8.3.5 LinTrcv\_GetVersionInfo**

*Service Name* LinTrcv\_GetVersionInfo

)

**[SWS\_LinTrcv\_00008]**⌈

*Service ID [hex]* 0x04

()

37 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

*Sync/Async* Synchronous

*Parameters (out)* versioninfo Pointer to version information of this module.

parameter "versioninfo".

in Std\_VersionInfoType in "AUTOSAR\_SWS\_StandardTypes".⌋()

<span id="page-37-0"></span>report development error LINTRCV\_E\_PARAM\_POINTER.⌋()

uint8 LinNetwork

*Return value* Std\_ReturnType E\_OK: API call has been accepted

*Description* Notifies the calling function if a wakeup is detected.

*Description* This service provides the version information of this module through the

⌋(SRS\_BSW\_00310, SRS\_BSW\_00369, SRS\_BSW\_00406, SRS\_BSW\_00407)

**[SWS\_LinTrcv\_00134]** ⌈If development error detection for the module LinTrcv is

If called with VersionInfo == NULL, the function LinTrcv\_GetVersionInfo shall

Std\_ReturnType LinTrcv\_CheckWakeup (

*Parameters (in)* LinNetwork LIN network to which API call has to be applied.

**[SWS\_LinTrcv\_00131]** ⌈The function LinTrcv\_GetVersionInfo shall return the version information of this module. The version information contains all data defined

*Reentrancy* Reentrant

*Parameters (in)* None

*(inout)* None

*Return value* None

*Available via* LinTrcv.h

**8.3.6 LinTrcv\_CheckWakeup**

*Service Name* LinTrcv\_CheckWakeup

)

**[SWS\_LinTrcv\_00012]**⌈

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Parameters (out)* None

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters* 

enabled:

*Syntax*

38 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

E\_NOT\_OK: API call has not been accepted

*Available via* LinTrcv.h

SRS\_Can\_01097)

enabled:

enabled:

()

39 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

LinTrcv\_TrcvWakeupModeType TrcvWakupMode

Std\_ReturnType LinTrcv\_SetWakeupMode (

⌋(SRS\_BSW\_00310, SRS\_BSW\_00369, SRS\_BSW\_00375, SRS\_BSW\_00406,

**[SWS\_LinTrcv\_00144]** ⌈If development error detection for the module LinTrcv is

LinTrcv\_CheckWakeup shall report the development error LINTRCV\_E\_UNINIT.⌋

**[SWS\_LinTrcv\_00145]** ⌈If development error detection for the module LinTrcv is

**[SWS\_LinTrcv\_00166]** ⌈The function LinTrcv\_CheckWakeup shall evaluate the

network is detected (e.g. dominant bus state or negative edge at wakeup pin), the

function LinTrcv\_CheckWakeup shall notify the ECU State Manager module

**[SWS\_LinTrcv\_00167]** ⌈If development error detection for the module LinTrcv is

the function LinTrcv\_CheckWakeup shall report the development error

enabled: If the addressed LIN network is not in mode LINTRCV\_TRCV\_MODE\_SLEEP,

wakeup on the addressed LIN network. When a wake-up event on the addressed LIN

If called before the LinTrcv module has been initialized, the function

If called with an invalid network number LinNetwork, the function LinTrcv\_CheckWakeup shall report the development error

immediately via the EcuM\_SetWakeupEvent and LinIf via

LinIf\_WakeupConfirmation callback function.⌋()

See configuration parameter LinTrcvWakeUpSupport.

uint8 LINNetwork,

LINTRCV\_E\_TRCV\_NOT\_SLEEP.⌋()

<span id="page-38-0"></span>**8.3.7 LinTrcv\_SetWakeupMode**

*Service Name* LinTrcv\_SetWakeupMode

)

**[SWS\_LinTrcv\_00009]**⌈

Configuration:

*Syntax*

LINTRCV\_E\_INVALID\_LIN\_NETWORK.⌋()

*Service ID [hex]* 0x05

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* LinTrcv.h

Type

(depending on the implementation).⌋()

notification is enabled again.⌋()

under control of the higher layer.⌋()

addressed network.

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Reentrancy* non Reentrant

TrcvWakup

40 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

**[SWS\_LinTrcv\_00138]** ⌈If there is no/incorrect communication to the transceiver, the

function LinTrcv\_SetWakeupMode shall return E\_NOT\_OK.⌋()

LINNetwork LIN network to which API call has to be applied

changed to the requested mode.

wakeup mode is not set.

*Description* This API enables, disables and clears the notification for wakeup events on the

**[SWS\_LinTrcv\_00135]** ⌈**Enabled:** If the function LinTrcv\_SetWakeupMode is called with TrcvWakeupMode == LINTRCV\_WUMODE\_ENABLE and if the LinTrcv module has a stored wakeup event pending for the addressed bus, the LinTrcv module shall execute the notification within the API call or immediately after

**[SWS\_LinTrcv\_00136]** ⌈**Disabled:** If the function LinTrcv\_SetWakeupMode is

notifications for wakeup events are disabled on the addressed network. It is required by the transceiver device and the underlying communication driver to detect the wakeup events and store it internally in order to raise the event when the wakeup

**[SWS\_LinTrcv\_00137]** ⌈**Clear:** If the function LinTrcv\_SetWakeupMode is called

with TrcvWakeupMode == LINTRCV\_WUMODE\_CLEAR, then a stored wakeup event is cleared on the addressed network. Clearing of wakeup events have to be used when the wake up notification is disabled to clear all stored wake up events

called with TrcvWakeupMode == LINTRCV\_WUMODE\_DISABLE, then the

E\_OK will be returned if the transceiver state has been

E\_NOT\_OK will be returned, if service request is failed due to

Mode Requested transceiver wakup reason.

**[SWS\_LinTrcv\_00139]** ⌈If development error detection for the module LinTrcv is

LinTrcv\_SetWakeupMode shall report development error LINTRCV\_E\_UNINIT.⌋()

This chapter lists all functions provided by the LinTrcv module and called directly by the Basic Software Module Scheduler. There are no cyclical called functions provided

This chapter defines all interfaces which are required to fulfill the core functionality of

during CheckWakeup or after power on by bus.

The LIN Driver or LIN Transceiver Driver will call this function to report the wake up source after the successful wakeup detection

**[SWS\_LinTrcv\_00140]** ⌈If development error detection for the module LinTrcv is

If called before the LinTrcv has been initialized, the function

If called with an invalid network number LinNetwork, the function LinTrcv\_SetWakeupMode shall report development error

There are no callback notifications provided by Lin Transceiver Driver.

In this chapter all interfaces required from other modules are listed.

*File Description*

LINTRCV\_E\_INVALID\_LIN\_NETWORK.⌋()

<span id="page-40-0"></span>**8.4 Scheduled functions**

<span id="page-40-1"></span>**8.5 Call-back notifications**

<span id="page-40-2"></span>**8.6 Expected Interfaces**

<span id="page-40-3"></span>**8.6.1 Mandatory Interfaces**

**[SWS\_LinTrcv\_91002]**⌈

*API Function Header* 

Confirmation LinIf.h

**8.6.2 Optional Interfaces**

the module.

LinIf\_Wakeup-

of the module.

<span id="page-40-4"></span>⌋()

by Lin Transceiver Driver.

enabled:

enabled:

41 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

This chapter defines all interfaces which are required to fulfill an optional functionality

**[SWS\_LinTrcv\_91003]**⌈

Dio\_Read-

EcuM\_Set-

Icu\_Disable-

Icu\_Enable-

Tm\_Busy-

<span id="page-41-0"></span>**8.6.3 Configurable interfaces**

⌋()

Dio\_WriteChannel-

*API Function Header* 

*File*

*Description*

Dio\_ReadChannel Dio.h Returns the value of the specified DIO channel.

Dio\_ReadPort Dio.h Returns the level of all channels of that port.

Dio\_WriteChannel Dio.h Service to set a level of a channel.

Dio\_WritePort Dio.h Service to set a value of the port.

WakeupEvent EcuM.h Sets the wakeup event.

level.

Spi\_SyncTransmit Spi.h Service to transmit data on the SPI bus

waiting time.

reference is configured for the parameter LinTrcvIcuChannelRef.⌋()

There are no configurable interfaces for LIN transceiver driver.

Notification Icu.h This function disables the notification of a channel.

Notification Icu.h This function enables the notification on the given channel.

Spi\_GetStatus Spi.h Service returns the SPI Handler/Driver software module status.

Spi\_ReadIB Spi.h Service for reading synchronously one or more data from an IB SPI

Spi\_SetupEB Spi.h Service to setup the buffers and the length of data for the EB SPI Handler/Driver Channel specified.

Spi\_WriteIB Spi.h Service for writing one or more data to an IB SPI Handler/Driver Channel specified by parameter.

Wait1us16bit Tm.h Performs busy waiting by polling with a guaranteed minimum

[SWS\_LinTrcv\_00165] ⌈ LinTrcv driver shall enable/disable ICU channels only if

Handler/Driver Channel specified by parameter.

ChannelGroup Dio.h This Service reads a subset of the adjoining bits of a port.

Group Dio.h Service to set a subset of the adjoining bits of a port to a specified

Det\_ReportError Det.h Service to report development errors.

42 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

<span id="page-42-0"></span>**9 Sequence diagrams**

Manager.

For all wakeup related sequence diagrams please refer to chapter 9 of ECU State

43 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

<span id="page-43-0"></span>**10 Configuration specification**

<span id="page-43-1"></span>**10.1 How to read this chapter**

fundamentals.

*SWS\_BSWGeneral.*

implementation.⌋()

LinTrcv.

In general this chapter defines configuration parameters and their clustering into

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

**[SWS\_LinTrcv\_00174]** ⌈The LIN Transceiver Driver module shall reject configurations with partition mappings which are not supported by the

containers. In order to support the specification Chapter 10.1 describes

Chapter 10.3 specifies published information of the module LinTrcv.

44 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

<span id="page-44-0"></span>**10.2 Containers and configuration parameters**

<span id="page-44-1"></span>**10.2.1 Variants**

<span id="page-44-2"></span>**10.2.2 LinTrcv**

**Included Containers**

Channel 1..\*

**Container** 

LinTrcv-

LinTrcv-

meanings of the parameters are described in preceding chapters.

meanings of the parameters describe Chapters 7 and Chapter 8.

**SWS Item** [ECUC\_LinTrcv\_00161]

**Supported Config Variants** VARIANT-PRE-COMPILE

**Module Name** LinTrcv

**Post-Build Variant Support** false

**Name Multiplicity Scope / Dependency**

The following chapters summarize all configuration parameters. The detailed

The following chapters summarize all configuration parameters. The detailed

**Description** Configuration of LIN Transceiver Driver module

transceiver channels.

General <sup>1</sup> Container gives LIN transceiver driver basic information.

Container gives LIN transceiver driver information about a single LIN

transceiver channel. Any LIN transceiver driver has such LIN

45 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

LinTrcvDevErrorDetect: EcucBooleanParamDef defaultValue = false

LinTrcvWakeUpSupport: EcucBooleanParamDef

LinTrcvVersionInfoApi: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+destination

+destination

LinTrcvIndex: EcucIntegerParamDef min = 0 max = 255

LinTrcvTimerType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> LinTrcvWaitTime: EcucFloatParamDef min = 0 max = 0.000255 lowerMultiplicity = 0 upperMultiplicity = 1

LinTrcvAccess: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

LinTrcv: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

LinTrcvGeneral: EcucParamConfContainerDef

LinTrcvChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+reference

<span id="page-45-0"></span>**10.2.3 LinTrcvGeneral**

**Parent Container** LinTrcv

**Configuration Parameters**

**SWS Item** [ECUC\_LinTrcv\_00090]

**SWS Item** [ECUC\_LinTrcv\_00001]

**Parameter Name** LinTrcvDevErrorDetect

**Container Name** LinTrcvGeneral

+container +subContainer

**Description** Container gives LIN transceiver driver basic information.

LinTrcvEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \* LinTrcvChannelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+container

46 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

AUTOSAR CP R22-11

None: EcucEnumerationLiteralDef

Timer\_1us16bit: EcucEnumerationLiteralDef

+literal

+literal

LinTrcvDioAccess: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

+choice

LinTrcvSpiSequence: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

Switches the development error detection and notification on or off.

true: detection and notification is enabled.

false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Specifies the InstanceId of this module instance. If only one instance is

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_LinTrcv\_00159]

**Parameter Name** LinTrcvTimerType

**Parent Container** LinTrcvGeneral

present it shall have the Id 0.

**Parent Container** LinTrcvGeneral

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** LinTrcvIndex

**Parent Container** LinTrcvGeneral

**SWS Item** [ECUC\_LinTrcv\_00153]

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Range** 0 .. 255

**Description**

47 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

**Description** Type of the Time Service Predefined Timer.

**Pre-compile time** X All Variants

None None

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Switches version information API on and off. If switched off, function need

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

Timer\_1us16bit 16 bit 1us timer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

not be present in compiled code. True: Is used False: Is not used

**SWS Item** [ECUC\_LinTrcv\_00003]

**Parameter Name** LinTrcvVersionInfoApi

**Type** EcucBooleanParamDef

**Parent Container** LinTrcvGeneral

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description**

**Multiplicity** 1

**Default value** false

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_LinTrcv\_00160]

**Parameter Name** LinTrcvWaitTime

**Parent Container** LinTrcvGeneral

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Range**

**Type** EcucEnumerationParamDef

48 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Informs whether wake up is supported or not. In case wake up is not supported by LIN transceiver hardware the setting shall be false. The wake up ability may be switched on or off for each channel of one LIN transceiver by LinTrcvWakeup

**Description** Wait time for transceiver state changes in seconds.

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Type** EcucFloatParamDef

**Range** [0 .. 2.55E-4]

**Scope / Dependency** scope: local

SourceRef.

scope: local

**Type** EcucBooleanParamDef

True: Is used False: Is not used

**SWS Item** [ECUC\_LinTrcv\_00107]

**Parameter Name** LinTrcvWakeUpSupport

**Container** LinTrcvGeneral

49 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

dependency: LinTrcvWakeupByBusUsed

Maps the Lin transceiver driver to zero or multiple ECUC partitions to make the modules API available in this partition. The Lin transceiver driver will

operate as an independent instance in each of the partitions.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**[SWS\_LinTrcv\_00175]** ⌈The module will operate as an independent instance in each of the partitions, means the called API will only target the partition it is called in.⌋()

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_LinTrcv\_00162]

**Parameter Name** LinTrcvEcucPartitionRef

**Type** Reference to EcucPartition

**Parent Container** LinTrcvGeneral

**Description**

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Container** 

**Parent** 

**Configuration** 

**Dependency** scope: ECU

<span id="page-49-0"></span>**10.2.4 LinTrcvChannel**

**Name** LinTrcvChannel

**Container** LinTrcv

**Configuration Parameters**

**SWS Item** [ECUC\_LinTrcv\_00091]

**No Included Containers**

50 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

**Description** Container gives LIN transceiver driver information about a single LIN transceiver channel. Any LIN transceiver driver has such LIN transceiver channels.

**SWS Item** [ECUC\_LinTrcv\_00011]

**Description** Unique identifier of the LIN Transceiver Channel.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

True: Is used False Is not used

**Link time** --

**Post-build time** --

wake up by bus value is always FALSE. If LIN transceiver hardware supports

**Pre-compile time** X All Variants

**Description** Shall the related LIN transceiver channel be used?

**Pre-compile time** X All Variants

**Parameter Name** LinTrcvChannelId

**Parent Container** LinTrcvChannel

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** true

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_LinTrcv\_00006]

**Parent Container** LinTrcvChannel

**Parameter Name** LinTrcvWakeupByBusUsed

**Value Configuration Class**

**SWS Item** [ECUC\_LinTrcv\_00004]

**Type** EcucBooleanParamDef

**Parameter Name** LinTrcvChannelUsed

**Parent Container** LinTrcvChannel

**Range** 0 .. 255

51 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

**Description** Is wake up by bus supported? If LIN transceiver hardware does not support

wake up by bus value is TRUE or FALSE depending whether it is used or not.

Maps one single Lin transceiver channel to zero or one ECUC partitions. The ECUC partition referenced is a subset of the ECUC partitions where the Lin

**Pre-compile time** X All Variants

TRUE = Is used. FALSE = Is not used.

**Link time** --

**Post-build time** --

dependency: LinTrcvWakeUpSupport

transceiver driver is mapped to.

**Multiplicity** 1

**Default value** false

**Variant Value** false

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: ECU

**SWS Item** [ECUC\_LinTrcv\_00157]

**Type** EcucBooleanParamDef

scope: local

**Parameter Name** LinTrcvChannelEcucPartitionRef

**SWS Item** [ECUC\_LinTrcv\_00163]

**Type** Reference to EcucPartition

**Parent Container** LinTrcvChannel

52 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Parameter Name** LinTrcvIcuChannelRef

**Description** Reference to the IcuChannel to enable/disable the interrupts for

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Reference to a wakeup source in the EcuM configuration. This reference is only needed if LinTrcvWakeupByBusUsed is true. Implementation Type:

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

reference to EcuM\_WakeupSourceType.

**Link time** --

**Post-build time** --

**Link time** --

**Type** Symbolic name reference to EcuMWakeupSource

wakeups.

**Type** Symbolic name reference to IcuChannel

**Parent Container** LinTrcvChannel

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_LinTrcv\_00012]

**Parent Container** LinTrcvChannel

**Parameter Name** LinTrcvWakeupSourceRef

**Post-Build Variant** 

**Class**

**Description**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Configuration** 

**Class**

**Value** 

**Multiplicity Configuration** 

**Value Configuration Class**

53 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Container gives LIN transceiver driver access about a single LIN

**Class Post-build time** --

dependency: LinTrcvWakeupByBusUsed

transceiver channel.

LinTrcvChannelEcucPartitionRef shall be a subset of the ECUC partitions referenced

**[SWS\_LinTrcv\_00178]** ⌈If LinTrcvEcucPartitionRef references one or more ECUC partitions, LinTrcvChannelEcucPartitionRef shall have a multiplicity of one and

**[SWS\_LinTrcv\_00177]** ⌈LinTrcvChannel and LinChannel of one communication

**[SWS\_LinTrcv\_00176]** ⌈The ECUC partitions referenced by

scope: ECU

**Name Multiplicity Scope / Dependency**

reference one of these ECUC partitions as well.⌋()

channel shall all reference the same ECUC partition.⌋()

**Scope / Dependency**

**Container** 

**Included Containers**

LinTrcvAccess 1

by LinTrcvEcucPartitionRef .()

54 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

LinTrcvChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> LinTrcvChannelUsed: EcucBooleanParamDef defaultValue = true

min = 0 max = 255

+parameter

+parameter

+parameter

+reference

+subContainer

+reference

+reference

**SWS Item** [ECUC\_LinTrcv\_00154]

**Choice Container** LinTrcvAccess

<span id="page-54-0"></span>**10.2.5 LinTrcvAccess**

LinTrcvChannelId: EcucIntegerParamDef symbolicNameValue = true

LinTrcvWakeupByBusUsed: EcucBooleanParamDef defaultValue = false

> EcuMWakeupSource: EcucParamConfContainerDef

LinTrcvWakeupSourceRef: EcucReferenceDef

requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 32

LinTrcvAccess: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

> LinTrcvIcuChannelRef: EcucReferenceDef

requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

+destination

IcuChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

LinTrcvChannelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+destination

55 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

AUTOSAR CP R22-11

EcuMWakeupSourceId: EcucIntegerParamDef

symbolicNameValue = true

min = 5 max = 31

IcuChannelId: EcucIntegerParamDef

symbolicNameValue = true

min = 0 max = 65535

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

+destination

+choice

+choice

LinTrcvDioAccess: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

LinTrcvSpiSequence: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

Container gives LIN transceiver driver information about accessing ports and port pins. In addition relation between LIN transceiver hardware pin names and Dio port access information is given. If a LIN transceiver hardware has no Dio interface, there is no instance of this container.

Container gives LIN transceiver driver information about one SPI sequence. One SPI sequence used by LIN transceiver driver is in exclusive use for it. No other driver is allowed to access this sequence.

LIN transceiver driver may use one sequence to access n LIN

transceiver hardwares chips of the same type or n sequences are used to access one single LIN transceiver hardware chip. If a LIN transceiver hardware has no SPI interface, there is no instance of this container.

> LinTrcvSpiSequenceName: EcucReferenceDef requiresSymbolicNameValue = true

SpiSequence: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

**Name**

**Container Choices**

**Container** 

LinTrcvDio-Access 0..1

LinTrcvSpi-Sequence 0..1

> LinTrcvAccess: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

**Container** 

**Description**

**Parent** 

**Parent Container** LinTrcvChannel

**Name Multiplicity Scope / Dependency**

**Description** Container gives LIN transceiver driver access about a single LIN

transceiver channel.

LinTrcvSpiSequence: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice +reference

LinTrcvDioAccess: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

<span id="page-55-0"></span>**10.2.6 LinTrcvDioAccess**

**SWS Item** [ECUC\_LinTrcv\_00094]

**Name** LinTrcvDioAccess

**Container** LinTrcvAccess

56 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

Container gives LIN transceiver driver information about accessing ports and port pins. In addition relation between LIN transceiver hardware pin names and Dio port access information is given. If a LIN transceiver hardware has no Dio interface, there

AUTOSAR CP R22-11

SpiSequenceId: EcucIntegerParamDef symbolicNameValue = true max = 255

+parameter

is no instance of this container.

**Container Name Multiplicity Scope / Dependency**

<span id="page-56-0"></span>**10.2.7 LinTrcvDioChannelAccess**

**SWS Item** [ECUC\_LinTrcv\_00158]

**Parent Container** LinTrcvDioAccess

**SWS Item** [ECUC\_LinTrcv\_00009]

**Container** LinTrcvDioChannelAccess

**Type** EcucStringParamDef

**Name** LinTrcvHardwareInterfaceName

**Configuration Parameters**

**Parameter** 

**Description**

**Multiplicity** 1

**Default value** --

**Expression** --

**Variant Value** false

**Regular** 

**Post-Build** 

**Parent** 

**Container Name** LinTrcvDioChannelAccess

Access 1..\* Container gives DIO channel access by single Lin

**Description** Container gives DIO channel access by single Lin transceiver channel.

appropriate LIN transceiver hardware.

LIN transceiver hardware interface name. It is typically the name of a pin. From a

Dio point of view it is either a port, a single channel or a channel group. Depending on this fact either LINTRCV\_DIO\_PORT\_SYMBOLIC\_NAME or LINTRCV\_DIO\_CHANNEL\_SYMBOLIC\_NAME or LINTRCV\_DIO\_CHANNEL\_ GROUP\_SYMBOLIC\_NAME shall reference a Dio configuration. The LIN transceiver driver implementation description shall list up this name for the

transceiver channel.

**Configuration Parameters**

**Included Containers**

LinTrcvDioChannel-

57 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

**Value Pre-compile time** X All Variants

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_LinTrcv\_00102]

**Parameter Name** LinTrcvDioSymRefName

**Container** LinTrcvDioChannelAccess

in the Lin Trcv SWS.

**Link time** --

**Post-build time** --

**Type** Choice reference to [ DioChannel, DioChannelGroup, DioPort ]

**Link time** --

**Post-build time** --

Choice Reference to a DIO Port, DIO Channel or DIO Channel Group. This reference replaces the LINTRCV\_DIO\_PORT\_SYM\_NAME, LINTRCV\_DIO\_ CHANNEL\_SYM\_NAME and LINTRCV\_DIO\_GROUP\_SYM\_NAME references

**Pre-compile time** X All Variants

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

58 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

+subContainer

+subContainer

+destination

+destination

+destination

LinTrcvHardwareInterfaceName: EcucStringParamDef lowerMultiplicity = 1 upperMultiplicity = 1

Container gives LIN transceiver driver information about one SPI sequence. One SPI sequence used by LIN transceiver driver is in exclusive use for it. No other driver is allowed to access this sequence. LIN transceiver driver may use one sequence to access n LIN transceiver hardwares chips of the same type or n sequences are used to access one single LIN transceiver hardware chip. If a LIN transceiver hardware has

+parameter

no SPI interface, there is no instance of this container.

**Description** Reference to a Spi sequence configuration container.

**Value Configuration Class Pre-compile time** X All Variants

**Type** Symbolic name reference to SpiSequence

**SWS Item** [ECUC\_LinTrcv\_00156]

**Parent Container** LinTrcvSpiSequence

**Parameter Name** LinTrcvSpiSequenceName

+reference

LinTrcvDioSymRefName: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

LinTrcvDioChannelAccess: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

<span id="page-58-0"></span>**10.2.8 LinTrcvSpiSequence**

**SWS Item** [ECUC\_LinTrcv\_00155]

**Name** LinTrcvSpiSequence

**Container** LinTrcvAccess

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Container** 

**Description**

**Parent** 

LinTrcvDioAccess: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

59 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

AUTOSAR CP R22-11

DioChannelGroup: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

DioPort: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

DioChannel: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 0

**Link time** --

**Post-build time** --

dependency: SpiSequence

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

**Scope / Dependency** scope: local

<span id="page-59-0"></span>**10.3 Published Information**

**No Included Containers**

60 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver

<span id="page-60-0"></span>**11 Not applicable requirements**

**[SWS\_LinTrcv\_NA\_00999]** ⌈These requirements are not applicable to this

specification. ⌋(SRS\_BSW\_00304, SRS\_BSW\_00305, SRS\_BSW\_00306,

SRS\_Lin\_01576, SRS\_Lin\_01504, SRS\_Lin\_01522, SRS\_Lin\_01560, SRS\_Lin\_01577, SRS\_Lin\_01551, SRS\_Lin\_01568, SRS\_Lin\_01569, SRS\_Lin\_01564, SRS\_Lin\_01546, SRS\_Lin\_01549, SRS\_Lin\_01571, SRS\_Lin\_01515, SRS\_Lin\_01502, SRS\_Lin\_01558, SRS\_Lin\_01523, SRS\_Lin\_01553, SRS\_Lin\_01552, SRS\_Lin\_01503, SRS\_Lin\_01555, SRS\_Lin\_01547, SRS\_Lin\_01572, SRS\_Lin\_01556, SRS\_Lin\_01579, SRS\_Lin\_01540, SRS\_Lin\_01545, SRS\_Lin\_01534, SRS\_Lin\_01574,

SRS\_Lin\_01539, SRS\_Lin\_01544, SRS\_Can\_01115)

SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00312, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00336, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00344, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00378, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00401, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00410, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00159, SRS\_BSW\_00161, SRS\_BSW\_00164, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00170,

61 of 61 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver